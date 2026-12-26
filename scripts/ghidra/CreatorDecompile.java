// Recover native routines in the installed game and the VRT's CAD extension.
// Invoked by scripts/decompile.py in a local, temporary Ghidra project.
//@category Creator

import java.io.BufferedWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Base64;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;

import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileOptions;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.ParameterImpl;
import ghidra.program.model.listing.VariableStorage;
import ghidra.program.model.symbol.SourceType;

public class CreatorDecompile extends GhidraScript {
    private final Map<Long, String> labels = new TreeMap<>();

    private static String encode(String s) {
        return Base64.getEncoder().encodeToString(s.getBytes(StandardCharsets.UTF_8));
    }

    private DataType type(String name) {
        if (name.endsWith("*")) {
            return currentProgram.getDataTypeManager().getPointer(type(name.substring(0, name.length()-1)));
        }
        return switch (name) {
            case "int" -> IntegerDataType.dataType;
            case "uint" -> UnsignedIntegerDataType.dataType;
            case "short" -> ShortDataType.dataType;
            case "ushort" -> UnsignedShortDataType.dataType;
            case "byte" -> ByteDataType.dataType;
            case "float" -> FloatDataType.dataType;
            case "double" -> DoubleDataType.dataType;
            case "word32" -> Undefined4DataType.dataType;
            case "powerInput" -> {
                // The CRT's TEST dword ptr [esp+17h],80h reads three
                // bytes past the exponent. Keeping one stack object for
                // that span avoids overlapping inputs in the decompiler.
                var args = new StructureDataType("PowerInputs", 0);
                args.add(DoubleDataType.dataType, "base", null);
                args.add(DoubleDataType.dataType, "exponent", null);
                args.add(Undefined4DataType.dataType, "unused", "Not an argument");
                yield args;
            }
            case "void" -> VoidDataType.dataType;
            default -> throw new IllegalArgumentException("Unknown type: " + name);
        };
    }

    private void prototype(Function fn, String signature) throws Exception {
        if (signature.startsWith("noreturn ")) {
            fn.setNoReturn(true);
            signature = signature.substring("noreturn ".length());
        }
        String convention = "__cdecl";
        for (String abi : List.of("stdcall", "fastcall", "thiscall", "cdecl")) {
            if (signature.startsWith(abi + " ")) {
                convention = "__" + abi;
                signature = signature.substring(abi.length() + 1);
                break;
            }
        }
        String[] types = signature.split(" ");
        var params = new ArrayList<ParameterImpl>();
        for (int i = 1; i < types.length; i++) {
            String[] p = types[i].split(":");
            params.add(new ParameterImpl(p[0], type(p[1]), currentProgram));
        }
        fn.setCallingConvention(convention);
        fn.replaceParameters(params, Function.FunctionUpdateType.DYNAMIC_STORAGE_ALL_PARAMS,
            true, SourceType.USER_DEFINED);
        fn.setReturnType(type(types[0]), SourceType.USER_DEFINED);
    }

    private void identify(Path symbols) throws Exception {
        if (!Files.exists(symbols)) return;
        for (String line : Files.readAllLines(symbols, StandardCharsets.UTF_8)) {
            String[] fields = line.split("\t");
            long offset = Long.parseUnsignedLong(fields[0], 16);
            Address at = toAddr(offset);
            String name = fields[1];
            if (!currentProgram.getMemory().contains(at)) {
                throw new IllegalArgumentException("Address outside program " + at);
            }
            if (fields.length >= 3 && fields[2].equals("data")) {
                createLabel(at, name, true);
                continue;
            }
            labels.put(offset, name);
            Function fn = getFunctionAt(at);
            if (fn == null) {
                if (getInstructionAt(at) == null) disassemble(at);
                fn = createFunction(at, null);
            }
            if (fn == null) {
                printerr("Unresolved function " + name + " at " + at);
                continue;
            }
            if (!name.startsWith("sub_") && !name.equals(fn.getName())) {
                fn.setName(name, SourceType.USER_DEFINED);
            }
            if (fields.length >= 3) prototype(fn, fields[2]);
        }
    }

    // MSVC's x86 _ftol helper consumes the top of the x87 stack.
    // Without this argument decompilation drops entire expressions,
    // including the conversion from whole degrees to rotation words.
    private void configureRuntime() throws Exception {
        if (currentProgram.getExecutableFormat().contains("Portable Executable")) {
            for (Function fn : currentProgram.getFunctionManager().getExternalFunctions()) {
                if (!fn.getParentNamespace().getName().equalsIgnoreCase("MSVBVM50.DLL")) continue;
                // Calling conventions recovered from this disc's VB5 handlers.
                // Late binding and list helpers consume a variable argument count.
                String abi = switch (fn.getName()) {
                    case "ThunRTMain" -> "noreturn stdcall void project:byte*";
                    case "__vbaStrMove", "__vbaStrCopy" -> "fastcall ushort* target:ushort** value:ushort*";
                    case "__vbaVarMove", "__vbaVarCopy", "__vbaVarDup" -> "fastcall void* target:void* value:void*";
                    case "__vbaFreeStr", "__vbaFreeVar", "__vbaFreeObj" -> "fastcall void reference:void*";
                    case "__vbaI2I4", "__vbaUI1I2" -> "fastcall int value:int";
                    case "__vbaNew" -> "stdcall void* classInfo:void*";
                    case "__vbaObjSet", "__vbaObjSetAddref", "__vbaVarSetObj" -> "stdcall void* target:void* value:void*";
                    case "__vbaVarCat", "__vbaVarAdd", "__vbaVarSub", "__vbaVarMul", "__vbaVarDiv",
                         "__vbaVarOr", "__vbaVarAnd", "__vbaVarPow" -> "stdcall void* target:void* right:void* left:void*";
                    case "__vbaStrI2", "__vbaStrI4", "__vbaStrUI1" -> "stdcall ushort* value:int";
                    case "__vbaStrCmp", "__vbaVarTstGt", "__vbaVarTstEq", "__vbaVarTstNe", "__vbaVarTstLt" ->
                         "stdcall int a:void* b:void*";
                    case "__vbaStrCat" -> "stdcall ushort* right:ushort* left:ushort*";
                    case "__vbaI2Var", "__vbaI4Var", "__vbaBoolVar", "__vbaBoolVarNull",
                         "__vbaI2Str", "__vbaI4Str", "__vbaLenBstr" -> "stdcall int value:void*";
                    case "__vbaR4Var" -> "stdcall float value:void*";
                    case "__vbaR8Var", "rtcR8ValFromBstr" -> "stdcall double value:void*";
                    case "__vbaStrVarMove", "__vbaStrVarCopy", "__vbaStrVarVal", "__vbaStrErrVarCopy" ->
                         "stdcall ushort* value:void*";
                    case "rtcDoEvents" -> "stdcall int";
                    case "rtcGetSetting" -> "stdcall ushort* app:ushort* section:ushort* key:ushort* fallback:void*";
                    case "rtcSaveSetting" -> "stdcall void app:ushort* section:ushort* key:ushort* value:ushort*";
                    default -> null;
                };
                if (abi != null) prototype(fn, abi);
            }
        }
        for (Function fn : currentProgram.getFunctionManager().getFunctions(true)) {
            if (!fn.getName().matches("_*ftol") || fn.getBody().getNumAddresses() != 6) continue;
            var value = new ParameterImpl("value", Float10DataType.dataType,
                currentProgram.getRegister("ST0"), currentProgram);
            var result = new VariableStorage(currentProgram, currentProgram.getRegister("EDX"),
                currentProgram.getRegister("EAX"));
            fn.setCustomVariableStorage(true);
            fn.replaceParameters(List.of(value), Function.FunctionUpdateType.CUSTOM_STORAGE,
                true, SourceType.USER_DEFINED);
            fn.setReturn(LongLongDataType.dataType, result, SourceType.USER_DEFINED);
        }
    }

    private void emit(DecompInterface engine, Function fn, BufferedWriter out) throws Exception {
        String text = "";
        String warning = "";
        if (!fn.isThunk()) {
            DecompileResults result = engine.decompileFunction(fn, fn.getBody().getNumAddresses() > 8000 ? 300 : 45, monitor);
            if (result.decompileCompleted() && result.getDecompiledFunction() != null) {
                text = result.getDecompiledFunction().getC().strip();
            }
            if (result.getErrorMessage() != null) warning = result.getErrorMessage().strip();
        }
        var targets = new TreeSet<String>();
        for (Function callee : fn.getCalledFunctions(monitor)) {
            targets.add(callee.isExternal() ? "@" + callee.getName() : callee.getEntryPoint().toString());
        }
        var assembly = new StringBuilder();
        var instructions = currentProgram.getListing().getInstructions(fn.getBody(), true);
        while (instructions.hasNext()) {
            var ins = instructions.next();
            assembly.append(ins.getAddress()).append("  ").append(ins).append('\n');
        }
        out.write(String.join("\t", fn.getEntryPoint().toString(), fn.getName(),
            Long.toString(fn.getBody().getNumAddresses()), fn.isThunk() ? "1" : "0",
            String.join(",", targets), encode(text), encode(warning), encode(assembly.toString())));
        out.newLine();
    }

    @Override
    public void run() throws Exception {
        String[] options = getScriptArgs();
        Path root = Path.of(options[0]);
        String name = currentProgram.getName().toLowerCase(Locale.ROOT);
        // Headless -process accepts one filename. For a subset with
        // several names, only update those modules in a kept project.
        if (options.length > 2 && !List.of(options).subList(2, options.length).contains(name)) return;
        identify(root.resolve(name + ".names"));
        if (options.length == 1) return;
        configureRuntime();
        var config = new DecompileOptions();
        config.grabFromProgram(currentProgram);
        var engine = new DecompInterface();
        try (var out = Files.newBufferedWriter(root.resolve(name + ".tsv"), StandardCharsets.UTF_8)) {
            engine.setOptions(config);
            engine.toggleCCode(true);
            engine.toggleSyntaxTree(false);
            if (!engine.openProgram(currentProgram)) throw new IllegalStateException(engine.getLastMessage());
            out.write("image\t" + name + "\t" + currentProgram.getExecutableSHA256() + "\n");
            int n = 0;
            Iterator<Function> functions = currentProgram.getFunctionManager().getFunctions(true);
            while (functions.hasNext()) {
                monitor.checkCancelled();
                emit(engine, functions.next(), out);
                if (++n % 200 == 0) {
                    println(name + " exported " + n + " functions");
                    out.flush();
                }
            }
            out.write("complete\t" + n + "\n");
            println(name + " finished " + n + " functions");
        } finally {
            engine.dispose();
        }
    }
}
