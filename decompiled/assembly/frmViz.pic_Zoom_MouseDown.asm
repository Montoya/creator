005d4f10  push ebp 
005d4f11  mov ebp, esp 
005d4f13  sub esp, 0xc 
005d4f16  push 0x402376 
005d4f1b  mov eax, dword ptr fs:[0] 
005d4f21  push eax 
005d4f22  mov dword ptr fs:[0], esp 
005d4f29  sub esp, 0x94 
005d4f2f  push ebx 
005d4f30  mov ebx, dword ptr [ebp + 8] 
005d4f33  push esi 
005d4f34  push edi 
005d4f35  mov eax, ebx 
005d4f37  and ebx, 0xfffffffe 
005d4f3a  mov ecx, dword ptr [ebx] 
005d4f3c  mov dword ptr [ebp - 0xc], esp 
005d4f3f  and eax, 1 
005d4f42  mov dword ptr [ebp - 8], 0x4021b8 
005d4f49  push ebx 
005d4f4a  mov dword ptr [ebp - 4], eax 
005d4f4d  mov dword ptr [ebp + 8], ebx 
005d4f50  call dword ptr [ecx + 4] 
005d4f53  xor esi, esi 
005d4f55  push 0x5e017c 
005d4f5a  lea edx, [ebp - 0x64] 
005d4f5d  mov dword ptr [ebp - 0x64], esi 
005d4f60  push edx 
005d4f61  mov dword ptr [ebp - 0x18], esi 
005d4f64  mov dword ptr [ebp - 0x1c], esi 
005d4f67  mov dword ptr [ebp - 0x20], esi 
005d4f6a  mov dword ptr [ebp - 0x24], esi 
005d4f6d  mov dword ptr [ebp - 0x28], esi 
005d4f70  mov dword ptr [ebp - 0x2c], esi 
005d4f73  mov dword ptr [ebp - 0x30], esi 
005d4f76  mov dword ptr [ebp - 0x34], esi 
005d4f79  mov dword ptr [ebp - 0x44], esi 
005d4f7c  mov dword ptr [ebp - 0x54], esi 
005d4f7f  mov dword ptr [ebp - 0x74], esi 
005d4f82  mov dword ptr [ebp - 0x5c], 1 
005d4f89  mov dword ptr [ebp - 0x64], 0x8002 
005d4f90  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d4f96  test ax, ax 
005d4f99  je 0x5d4fc0 
005d4f9b  mov edx, 0x413278 
005d4fa0  lea ecx, [ebp - 0x18] 
005d4fa3  call dword ptr [0x5ea474] __vbaStrCopy
005d4fa9  lea eax, [ebp - 0x18] 
005d4fac  push eax 
005d4fad  call 0x5b0550 
005d4fb2  lea ecx, [ebp - 0x18] 
005d4fb5  call dword ptr [0x5ea510] __vbaFreeStr
005d4fbb  jmp 0x5d54cb 
005d4fc0  mov ecx, dword ptr [ebp + 0xc] 
005d4fc3  movsx eax, word ptr [ecx] 
005d4fc6  sub eax, esi 
005d4fc8  je 0x5d521e 
005d4fce  dec eax 
005d4fcf  jne 0x5d54cb 
005d4fd5  push 0x5e0498 
005d4fda  call dword ptr [0x5ea4a0] __vbaI4Var
005d4fe0  mov dword ptr [ebp - 0x5c], eax 
005d4fe3  mov eax, dword ptr [0x5e0574] 
005d4fe8  cmp eax, esi 
005d4fea  mov dword ptr [ebp - 0x64], 3 
005d4ff1  jne 0x5d5008 
005d4ff3  push 0x5e0574 
005d4ff8  push 0x402f1c 
005d4ffd  call dword ptr [0x5ea460] __vbaNew2
005d5003  mov eax, dword ptr [0x5e0574] 
005d5008  mov ecx, dword ptr [ebp - 0x64] 
005d500b  sub esp, 0x10 
005d500e  mov edx, esp 
005d5010  mov dword ptr [edx], ecx 
005d5012  mov ecx, dword ptr [ebp - 0x60] 
005d5015  mov dword ptr [edx + 4], ecx 
005d5018  mov ecx, dword ptr [ebp - 0x5c] 
005d501b  mov dword ptr [edx + 8], ecx 
005d501e  mov ecx, dword ptr [ebp - 0x58] 
005d5021  push 1 
005d5023  push 0x14 
005d5025  mov dword ptr [edx + 0xc], ecx 
005d5028  mov edx, dword ptr [eax] 
005d502a  push eax 
005d502b  call dword ptr [edx + 0x2fc] 
005d5031  mov edi, dword ptr [0x5ea358] 
005d5037  push eax 
005d5038  lea eax, [ebp - 0x1c] 
005d503b  push eax 
005d503c  call edi 
005d503e  push eax 
005d503f  lea ecx, [ebp - 0x44] 
005d5042  push ecx 
005d5043  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d5049  add esp, 0x20 
005d504c  push eax 
005d504d  call dword ptr [0x5ea37c] __vbaBoolVar
005d5053  xor esi, esi 
005d5055  mov si, ax 
005d5058  neg si 
005d505b  lea ecx, [ebp - 0x1c] 
005d505e  sbb esi, esi 
005d5060  inc esi 
005d5061  neg esi 
005d5063  call dword ptr [0x5ea514] __vbaFreeObj
005d5069  lea ecx, [ebp - 0x44] 
005d506c  call dword ptr [0x5ea2d8] __vbaFreeVar
005d5072  test si, si 
005d5075  je 0x5d50d0 
005d5077  mov eax, dword ptr [0x5e0574] 
005d507c  test eax, eax 
005d507e  jne 0x5d5090 
005d5080  push 0x5e0574 
005d5085  push 0x402f1c 
005d508a  call dword ptr [0x5ea460] __vbaNew2
005d5090  mov esi, dword ptr [0x5e0574] 
005d5096  mov edx, 0x5e0498 
005d509b  lea ecx, [ebp - 0x44] 
005d509e  call dword ptr [0x5ea4d0] __vbaVarCopy
005d50a4  mov edx, dword ptr [esi] 
005d50a6  lea eax, [ebp - 0x44] 
005d50a9  push eax 
005d50aa  push esi 
005d50ab  call dword ptr [edx + 0x6fc] 
005d50b1  test eax, eax 
005d50b3  jge 0x5d50c7 
005d50b5  push 0x6fc 
005d50ba  push 0x40cbb8 
005d50bf  push esi 
005d50c0  push eax 
005d50c1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d50c7  lea ecx, [ebp - 0x44] 
005d50ca  call dword ptr [0x5ea2d8] __vbaFreeVar
005d50d0  mov ecx, dword ptr [ebx] 
005d50d2  push ebx 
005d50d3  call dword ptr [ecx + 0x344] 
005d50d9  push eax 
005d50da  lea edx, [ebp - 0x2c] 
005d50dd  push edx 
005d50de  call edi 
005d50e0  lea ecx, [ebp - 0x30] 
005d50e3  push ecx 
005d50e4  mov esi, eax 
005d50e6  mov eax, dword ptr [esi] 
005d50e8  push 1 
005d50ea  push esi 
005d50eb  call dword ptr [eax + 0x40] 
005d50ee  test eax, eax 
005d50f0  jge 0x5d5101 
005d50f2  push 0x40 
005d50f4  push 0x40dadc 
005d50f9  push esi 
005d50fa  push eax 
005d50fb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5101  mov edx, dword ptr [ebp - 0x30] 
005d5104  mov eax, dword ptr [ebx] 
005d5106  push 0x40c928 
005d510b  push 0 
005d510d  push 4 
005d510f  push ebx 
005d5110  mov dword ptr [ebp - 0x90], edx 
005d5116  call dword ptr [eax + 0x36c] 
005d511c  push eax 
005d511d  lea ecx, [ebp - 0x1c] 
005d5120  push ecx 
005d5121  call edi 
005d5123  push eax 
005d5124  lea edx, [ebp - 0x44] 
005d5127  push edx 
005d5128  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d512e  add esp, 0x10 
005d5131  push eax 
005d5132  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d5138  push eax 
005d5139  lea eax, [ebp - 0x20] 
005d513c  push eax 
005d513d  call edi 
005d513f  mov esi, eax 
005d5141  lea edx, [ebp - 0x24] 
005d5144  push edx 
005d5145  lea eax, [ebp - 0x54] 
005d5148  push eax 
005d5149  mov dword ptr [ebp - 0x4c], 0x1e 
005d5150  mov dword ptr [ebp - 0x54], 2 
005d5157  mov ecx, dword ptr [esi] 
005d5159  push esi 
005d515a  call dword ptr [ecx + 0x24] 
005d515d  test eax, eax 
005d515f  jge 0x5d5170 
005d5161  push 0x24 
005d5163  push 0x40c928 
005d5168  push esi 
005d5169  push eax 
005d516a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5170  mov eax, dword ptr [ebp - 0x24] 
005d5173  mov ecx, dword ptr [eax] 
005d5175  lea edx, [ebp - 0x28] 
005d5178  push edx 
005d5179  push eax 
005d517a  mov esi, eax 
005d517c  call dword ptr [ecx + 0x34] 
005d517f  test eax, eax 
005d5181  jge 0x5d5192 
005d5183  push 0x34 
005d5185  push 0x40c970 
005d518a  push esi 
005d518b  push eax 
005d518c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5192  mov eax, dword ptr [ebp - 0x28] 
005d5195  mov esi, dword ptr [ebp - 0x90] 
005d519b  push eax 
005d519c  lea eax, [ebp - 0x34] 
005d519f  mov dword ptr [ebp - 0x28], 0 
005d51a6  mov ebx, dword ptr [esi] 
005d51a8  push eax 
005d51a9  call edi 
005d51ab  push eax 
005d51ac  push esi 
005d51ad  call dword ptr [ebx + 0x5c] 
005d51b0  test eax, eax 
005d51b2  jge 0x5d51c3 
005d51b4  push 0x5c 
005d51b6  push 0x40c980 
005d51bb  push esi 
005d51bc  push eax 
005d51bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d51c3  lea ecx, [ebp - 0x30] 
005d51c6  push ecx 
005d51c7  lea edx, [ebp - 0x34] 
005d51ca  push edx 
005d51cb  lea eax, [ebp - 0x2c] 
005d51ce  push eax 
005d51cf  lea ecx, [ebp - 0x24] 
005d51d2  push ecx 
005d51d3  lea edx, [ebp - 0x20] 
005d51d6  push edx 
005d51d7  lea eax, [ebp - 0x1c] 
005d51da  push eax 
005d51db  push 6 
005d51dd  call dword ptr [0x5ea300] __vbaFreeObjList
005d51e3  add esp, 0x1c 
005d51e6  lea ecx, [ebp - 0x54] 
005d51e9  push ecx 
005d51ea  lea edx, [ebp - 0x44] 
005d51ed  push edx 
005d51ee  mov ebx, 2 
005d51f3  push ebx 
005d51f4  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d51fa  mov eax, dword ptr [0x5e0588] 
005d51ff  add esp, 0xc 
005d5202  test eax, eax 
005d5204  mov dword ptr [ebp - 0x5c], 6 
005d520b  mov dword ptr [ebp - 0x64], ebx 
005d520e  mov esi, 3 
005d5213  jne 0x5d5470 
005d5219  jmp 0x5d545b 
005d521e  push 0x5e0498 
005d5223  call dword ptr [0x5ea4a0] __vbaI4Var
005d5229  mov dword ptr [ebp - 0x5c], eax 
005d522c  mov eax, dword ptr [0x5e0574] 
005d5231  cmp eax, esi 
005d5233  mov dword ptr [ebp - 0x64], 3 
005d523a  jne 0x5d5251 
005d523c  push 0x5e0574 
005d5241  push 0x402f1c 
005d5246  call dword ptr [0x5ea460] __vbaNew2
005d524c  mov eax, dword ptr [0x5e0574] 
005d5251  mov edx, dword ptr [ebp - 0x64] 
005d5254  sub esp, 0x10 
005d5257  mov ecx, esp 
005d5259  mov dword ptr [ecx], edx 
005d525b  mov edx, dword ptr [ebp - 0x60] 
005d525e  mov dword ptr [ecx + 4], edx 
005d5261  mov edx, dword ptr [ebp - 0x5c] 
005d5264  mov dword ptr [ecx + 8], edx 
005d5267  mov edx, dword ptr [ebp - 0x58] 
005d526a  push 1 
005d526c  push 0x14 
005d526e  mov dword ptr [ecx + 0xc], edx 
005d5271  mov ecx, dword ptr [eax] 
005d5273  push eax 
005d5274  call dword ptr [ecx + 0x2fc] 
005d527a  mov edi, dword ptr [0x5ea358] 
005d5280  push eax 
005d5281  lea edx, [ebp - 0x1c] 
005d5284  push edx 
005d5285  call edi 
005d5287  push eax 
005d5288  lea eax, [ebp - 0x44] 
005d528b  push eax 
005d528c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d5292  add esp, 0x20 
005d5295  push eax 
005d5296  call dword ptr [0x5ea37c] __vbaBoolVar
005d529c  xor esi, esi 
005d529e  mov si, ax 
005d52a1  neg si 
005d52a4  lea ecx, [ebp - 0x1c] 
005d52a7  sbb esi, esi 
005d52a9  inc esi 
005d52aa  neg esi 
005d52ac  call dword ptr [0x5ea514] __vbaFreeObj
005d52b2  lea ecx, [ebp - 0x44] 
005d52b5  call dword ptr [0x5ea2d8] __vbaFreeVar
005d52bb  test si, si 
005d52be  je 0x5d5319 
005d52c0  mov eax, dword ptr [0x5e0574] 
005d52c5  test eax, eax 
005d52c7  jne 0x5d52d9 
005d52c9  push 0x5e0574 
005d52ce  push 0x402f1c 
005d52d3  call dword ptr [0x5ea460] __vbaNew2
005d52d9  mov esi, dword ptr [0x5e0574] 
005d52df  mov edx, 0x5e0498 
005d52e4  lea ecx, [ebp - 0x44] 
005d52e7  call dword ptr [0x5ea4d0] __vbaVarCopy
005d52ed  mov ecx, dword ptr [esi] 
005d52ef  lea edx, [ebp - 0x44] 
005d52f2  push edx 
005d52f3  push esi 
005d52f4  call dword ptr [ecx + 0x6fc] 
005d52fa  test eax, eax 
005d52fc  jge 0x5d5310 
005d52fe  push 0x6fc 
005d5303  push 0x40cbb8 
005d5308  push esi 
005d5309  push eax 
005d530a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5310  lea ecx, [ebp - 0x44] 
005d5313  call dword ptr [0x5ea2d8] __vbaFreeVar
005d5319  mov eax, dword ptr [ebx] 
005d531b  push ebx 
005d531c  call dword ptr [eax + 0x344] 
005d5322  push eax 
005d5323  lea ecx, [ebp - 0x2c] 
005d5326  push ecx 
005d5327  call edi 
005d5329  mov esi, eax 
005d532b  mov edx, dword ptr [esi] 
005d532d  lea eax, [ebp - 0x30] 
005d5330  push eax 
005d5331  push 0 
005d5333  push esi 
005d5334  call dword ptr [edx + 0x40] 
005d5337  test eax, eax 
005d5339  jge 0x5d534a 
005d533b  push 0x40 
005d533d  push 0x40dadc 
005d5342  push esi 
005d5343  push eax 
005d5344  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d534a  mov ecx, dword ptr [ebp - 0x30] 
005d534d  mov edx, dword ptr [ebx] 
005d534f  push 0x40c928 
005d5354  push 0 
005d5356  push 4 
005d5358  push ebx 
005d5359  mov dword ptr [ebp - 0x90], ecx 
005d535f  call dword ptr [edx + 0x36c] 
005d5365  push eax 
005d5366  lea eax, [ebp - 0x1c] 
005d5369  push eax 
005d536a  call edi 
005d536c  push eax 
005d536d  lea ecx, [ebp - 0x44] 
005d5370  push ecx 
005d5371  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d5377  add esp, 0x10 
005d537a  push eax 
005d537b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d5381  push eax 
005d5382  lea edx, [ebp - 0x20] 
005d5385  push edx 
005d5386  call edi 
005d5388  lea ecx, [ebp - 0x24] 
005d538b  push ecx 
005d538c  lea edx, [ebp - 0x54] 
005d538f  mov esi, eax 
005d5391  push edx 
005d5392  mov dword ptr [ebp - 0x4c], 0x20 
005d5399  mov dword ptr [ebp - 0x54], 2 
005d53a0  mov eax, dword ptr [esi] 
005d53a2  push esi 
005d53a3  call dword ptr [eax + 0x24] 
005d53a6  test eax, eax 
005d53a8  jge 0x5d53b9 
005d53aa  push 0x24 
005d53ac  push 0x40c928 
005d53b1  push esi 
005d53b2  push eax 
005d53b3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d53b9  mov eax, dword ptr [ebp - 0x24] 
005d53bc  mov ecx, dword ptr [eax] 
005d53be  lea edx, [ebp - 0x28] 
005d53c1  push edx 
005d53c2  push eax 
005d53c3  mov esi, eax 
005d53c5  call dword ptr [ecx + 0x34] 
005d53c8  test eax, eax 
005d53ca  jge 0x5d53db 
005d53cc  push 0x34 
005d53ce  push 0x40c970 
005d53d3  push esi 
005d53d4  push eax 
005d53d5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d53db  mov eax, dword ptr [ebp - 0x28] 
005d53de  mov esi, dword ptr [ebp - 0x90] 
005d53e4  push eax 
005d53e5  lea eax, [ebp - 0x34] 
005d53e8  mov dword ptr [ebp - 0x28], 0 
005d53ef  mov ebx, dword ptr [esi] 
005d53f1  push eax 
005d53f2  call edi 
005d53f4  push eax 
005d53f5  push esi 
005d53f6  call dword ptr [ebx + 0x5c] 
005d53f9  test eax, eax 
005d53fb  jge 0x5d540c 
005d53fd  push 0x5c 
005d53ff  push 0x40c980 
005d5404  push esi 
005d5405  push eax 
005d5406  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d540c  lea ecx, [ebp - 0x30] 
005d540f  push ecx 
005d5410  lea edx, [ebp - 0x34] 
005d5413  push edx 
005d5414  lea eax, [ebp - 0x2c] 
005d5417  push eax 
005d5418  lea ecx, [ebp - 0x24] 
005d541b  push ecx 
005d541c  lea edx, [ebp - 0x20] 
005d541f  push edx 
005d5420  lea eax, [ebp - 0x1c] 
005d5423  push eax 
005d5424  push 6 
005d5426  call dword ptr [0x5ea300] __vbaFreeObjList
005d542c  add esp, 0x1c 
005d542f  lea ecx, [ebp - 0x54] 
005d5432  push ecx 
005d5433  lea edx, [ebp - 0x44] 
005d5436  push edx 
005d5437  mov ebx, 2 
005d543c  push ebx 
005d543d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d5443  mov eax, dword ptr [0x5e0588] 
005d5448  add esp, 0xc 
005d544b  test eax, eax 
005d544d  mov dword ptr [ebp - 0x5c], 6 
005d5454  mov dword ptr [ebp - 0x64], ebx 
005d5457  mov esi, ebx 
005d5459  jne 0x5d5470 
005d545b  push 0x5e0588 
005d5460  push 0x4090f8 
005d5465  call dword ptr [0x5ea460] __vbaNew2
005d546b  mov eax, dword ptr [0x5e0588] 
005d5470  mov edx, dword ptr [ebp - 0x64] 
005d5473  sub esp, 0x10 
005d5476  mov ecx, esp 
005d5478  mov dword ptr [ecx], edx 
005d547a  mov edx, dword ptr [ebp - 0x60] 
005d547d  mov dword ptr [ecx + 4], edx 
005d5480  mov edx, dword ptr [ebp - 0x5c] 
005d5483  mov dword ptr [ecx + 8], edx 
005d5486  mov edx, dword ptr [ebp - 0x58] 
005d5489  mov dword ptr [ecx + 0xc], edx 
005d548c  mov edx, dword ptr [ebp - 0x70] 
005d548f  sub esp, 0x10 
005d5492  mov ecx, esp 
005d5494  mov dword ptr [ecx], ebx 
005d5496  mov dword ptr [ecx + 4], edx 
005d5499  mov edx, dword ptr [ebp - 0x68] 
005d549c  push 2 
005d549e  mov dword ptr [ecx + 8], esi 
005d54a1  push 5 
005d54a3  mov dword ptr [ecx + 0xc], edx 
005d54a6  mov ecx, dword ptr [eax] 
005d54a8  push eax 
005d54a9  call dword ptr [ecx + 0x34c] 
005d54af  push eax 
005d54b0  lea edx, [ebp - 0x1c] 
005d54b3  push edx 
005d54b4  call edi 
005d54b6  push eax 
005d54b7  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d54bd  add esp, 0x2c 
005d54c0  lea ecx, [ebp - 0x1c] 
005d54c3  call dword ptr [0x5ea514] __vbaFreeObj
005d54c9  xor esi, esi 
005d54cb  mov dword ptr [ebp - 4], esi 
005d54ce  push 0x5d551a 
005d54d3  jmp 0x5d5519 
005d54d5  lea ecx, [ebp - 0x18] 
005d54d8  call dword ptr [0x5ea510] __vbaFreeStr
005d54de  lea eax, [ebp - 0x34] 
005d54e1  push eax 
005d54e2  lea ecx, [ebp - 0x30] 
005d54e5  push ecx 
005d54e6  lea edx, [ebp - 0x2c] 
005d54e9  push edx 
005d54ea  lea eax, [ebp - 0x28] 
005d54ed  push eax 
005d54ee  lea ecx, [ebp - 0x24] 
005d54f1  push ecx 
005d54f2  lea edx, [ebp - 0x20] 
005d54f5  push edx 
005d54f6  lea eax, [ebp - 0x1c] 
005d54f9  push eax 
005d54fa  push 7 
005d54fc  call dword ptr [0x5ea300] __vbaFreeObjList
005d5502  add esp, 0x20 
005d5505  lea ecx, [ebp - 0x54] 
005d5508  push ecx 
005d5509  lea edx, [ebp - 0x44] 
005d550c  push edx 
005d550d  push 2 
005d550f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d5515  add esp, 0xc 
005d5518  ret  
005d5519  ret  
005d551a  mov eax, dword ptr [ebp + 8] 
005d551d  mov ecx, dword ptr [eax] 
005d551f  push eax 
005d5520  call dword ptr [ecx + 8] 
005d5523  mov ecx, dword ptr [ebp - 0x14] 
005d5526  mov eax, dword ptr [ebp - 4] 
005d5529  pop edi 
005d552a  pop esi 
005d552b  mov dword ptr fs:[0], ecx 
005d5532  pop ebx 
005d5533  mov esp, ebp 
005d5535  pop ebp 
005d5536  ret 0x18 
005d5539  nop  
005d553a  nop  
005d553b  nop  
005d553c  nop  
005d553d  nop  
005d553e  nop  
005d553f  nop  
