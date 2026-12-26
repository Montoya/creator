005c9e30  push ebp 
005c9e31  mov ebp, esp 
005c9e33  sub esp, 0xc 
005c9e36  push 0x402376 
005c9e3b  mov eax, dword ptr fs:[0] 
005c9e41  push eax 
005c9e42  mov dword ptr fs:[0], esp 
005c9e49  sub esp, 0x44 
005c9e4c  push ebx 
005c9e4d  push esi 
005c9e4e  push edi 
005c9e4f  mov edi, dword ptr [ebp + 8] 
005c9e52  mov eax, edi 
005c9e54  and edi, 0xfffffffe 
005c9e57  mov ecx, dword ptr [edi] 
005c9e59  mov dword ptr [ebp - 0xc], esp 
005c9e5c  and eax, 1 
005c9e5f  mov dword ptr [ebp - 8], 0x402008 
005c9e66  push edi 
005c9e67  mov dword ptr [ebp - 4], eax 
005c9e6a  mov dword ptr [ebp + 8], edi 
005c9e6d  call dword ptr [ecx + 4] 
005c9e70  xor esi, esi 
005c9e72  push 0x5e017c 
005c9e77  lea edx, [ebp - 0x3c] 
005c9e7a  mov dword ptr [ebp - 0x3c], esi 
005c9e7d  push edx 
005c9e7e  mov dword ptr [ebp - 0x18], esi 
005c9e81  mov dword ptr [ebp - 0x1c], esi 
005c9e84  mov dword ptr [ebp - 0x2c], esi 
005c9e87  mov dword ptr [ebp - 0x40], esi 
005c9e8a  mov dword ptr [ebp - 0x34], 1 
005c9e91  mov dword ptr [ebp - 0x3c], 0x8002 
005c9e98  call dword ptr [0x5ea3c0] __vbaVarTstEq
005c9e9e  test ax, ax 
005c9ea1  je 0x5c9ec8 
005c9ea3  mov edx, 0x413060 
005c9ea8  lea ecx, [ebp - 0x18] 
005c9eab  call dword ptr [0x5ea474] __vbaStrCopy
005c9eb1  lea eax, [ebp - 0x18] 
005c9eb4  push eax 
005c9eb5  call 0x5b0550 
005c9eba  lea ecx, [ebp - 0x18] 
005c9ebd  call dword ptr [0x5ea510] __vbaFreeStr
005c9ec3  jmp 0x5ca0d2 
005c9ec8  mov ecx, dword ptr [ebp + 0xc] 
005c9ecb  mov ax, word ptr [ecx] 
005c9ece  xor edx, edx 
005c9ed0  cmp ax, 1 
005c9ed4  sete dl 
005c9ed7  xor ebx, ebx 
005c9ed9  cmp ax, 2 
005c9edd  sete bl 
005c9ee0  or edx, ebx 
005c9ee2  jne 0x5c9ee9 
005c9ee4  mov word ptr [ecx], 1 
005c9ee9  push 0x5e0488 
005c9eee  call dword ptr [0x5ea4a0] __vbaI4Var
005c9ef4  mov dword ptr [ebp - 0x34], eax 
005c9ef7  mov eax, dword ptr [0x5e0574] 
005c9efc  cmp eax, esi 
005c9efe  mov dword ptr [ebp - 0x3c], 3 
005c9f05  jne 0x5c9f1c 
005c9f07  push 0x5e0574 
005c9f0c  push 0x402f1c 
005c9f11  call dword ptr [0x5ea460] __vbaNew2
005c9f17  mov eax, dword ptr [0x5e0574] 
005c9f1c  mov edx, dword ptr [ebp - 0x3c] 
005c9f1f  sub esp, 0x10 
005c9f22  mov ecx, esp 
005c9f24  mov dword ptr [ecx], edx 
005c9f26  mov edx, dword ptr [ebp - 0x38] 
005c9f29  mov dword ptr [ecx + 4], edx 
005c9f2c  mov edx, dword ptr [ebp - 0x34] 
005c9f2f  mov dword ptr [ecx + 8], edx 
005c9f32  mov edx, dword ptr [ebp - 0x30] 
005c9f35  push 1 
005c9f37  push 0x14 
005c9f39  mov dword ptr [ecx + 0xc], edx 
005c9f3c  mov ecx, dword ptr [eax] 
005c9f3e  push eax 
005c9f3f  call dword ptr [ecx + 0x2fc] 
005c9f45  mov ebx, dword ptr [0x5ea358] 
005c9f4b  push eax 
005c9f4c  lea edx, [ebp - 0x1c] 
005c9f4f  push edx 
005c9f50  call ebx 
005c9f52  push eax 
005c9f53  lea eax, [ebp - 0x2c] 
005c9f56  push eax 
005c9f57  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c9f5d  add esp, 0x20 
005c9f60  push eax 
005c9f61  call dword ptr [0x5ea37c] __vbaBoolVar
005c9f67  xor esi, esi 
005c9f69  mov si, ax 
005c9f6c  neg si 
005c9f6f  lea ecx, [ebp - 0x1c] 
005c9f72  sbb esi, esi 
005c9f74  inc esi 
005c9f75  neg esi 
005c9f77  call dword ptr [0x5ea514] __vbaFreeObj
005c9f7d  lea ecx, [ebp - 0x2c] 
005c9f80  call dword ptr [0x5ea2d8] __vbaFreeVar
005c9f86  test si, si 
005c9f89  je 0x5c9fe4 
005c9f8b  mov eax, dword ptr [0x5e0574] 
005c9f90  test eax, eax 
005c9f92  jne 0x5c9fa4 
005c9f94  push 0x5e0574 
005c9f99  push 0x402f1c 
005c9f9e  call dword ptr [0x5ea460] __vbaNew2
005c9fa4  mov esi, dword ptr [0x5e0574] 
005c9faa  mov edx, 0x5e0488 
005c9faf  lea ecx, [ebp - 0x2c] 
005c9fb2  call dword ptr [0x5ea4d0] __vbaVarCopy
005c9fb8  mov ecx, dword ptr [esi] 
005c9fba  lea edx, [ebp - 0x2c] 
005c9fbd  push edx 
005c9fbe  push esi 
005c9fbf  call dword ptr [ecx + 0x6fc] 
005c9fc5  test eax, eax 
005c9fc7  jge 0x5c9fdb 
005c9fc9  push 0x6fc 
005c9fce  push 0x40cbb8 
005c9fd3  push esi 
005c9fd4  push eax 
005c9fd5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c9fdb  lea ecx, [ebp - 0x2c] 
005c9fde  call dword ptr [0x5ea2d8] __vbaFreeVar
005c9fe4  mov eax, dword ptr [edi] 
005c9fe6  push edi 
005c9fe7  call dword ptr [eax + 0x314] 
005c9fed  push eax 
005c9fee  lea ecx, [ebp - 0x1c] 
005c9ff1  push ecx 
005c9ff2  call ebx 
005c9ff4  mov esi, eax 
005c9ff6  mov edx, dword ptr [esi] 
005c9ff8  lea eax, [ebp - 0x40] 
005c9ffb  push eax 
005c9ffc  push esi 
005c9ffd  call dword ptr [edx + 0x58] 
005ca000  test eax, eax 
005ca002  jge 0x5ca013 
005ca004  push 0x58 
005ca006  push 0x40e0fc 
005ca00b  push esi 
005ca00c  push eax 
005ca00d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca013  xor ecx, ecx 
005ca015  cmp word ptr [ebp - 0x40], cx 
005ca019  sete cl 
005ca01c  neg ecx 
005ca01e  mov esi, ecx 
005ca020  lea ecx, [ebp - 0x1c] 
005ca023  call dword ptr [0x5ea514] __vbaFreeObj
005ca029  test si, si 
005ca02c  je 0x5ca0d0 
005ca032  mov edx, dword ptr [ebp + 0xc] 
005ca035  movsx eax, word ptr [edx] 
005ca038  dec eax 
005ca039  je 0x5ca047 
005ca03b  dec eax 
005ca03c  jne 0x5ca061 
005ca03e  mov dword ptr [ebp - 0x34], 0 
005ca045  jmp 0x5ca04e 
005ca047  mov dword ptr [ebp - 0x34], 0xffffffff 
005ca04e  lea edx, [ebp - 0x3c] 
005ca051  lea ecx, [edi + 0x64] 
005ca054  mov dword ptr [ebp - 0x3c], 0xb 
005ca05b  call dword ptr [0x5ea2cc] __vbaVarMove
005ca061  mov eax, dword ptr [edi] 
005ca063  push edi 
005ca064  call dword ptr [eax + 0x314] 
005ca06a  push eax 
005ca06b  lea ecx, [ebp - 0x1c] 
005ca06e  push ecx 
005ca06f  call ebx 
005ca071  mov esi, eax 
005ca073  mov edx, dword ptr [esi] 
005ca075  push 0x40ebe0 
005ca07a  push esi 
005ca07b  call dword ptr [edx + 0x74] 
005ca07e  test eax, eax 
005ca080  jge 0x5ca091 
005ca082  push 0x74 
005ca084  push 0x40e0fc 
005ca089  push esi 
005ca08a  push eax 
005ca08b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca091  lea ecx, [ebp - 0x1c] 
005ca094  call dword ptr [0x5ea514] __vbaFreeObj
005ca09a  mov eax, dword ptr [edi] 
005ca09c  push edi 
005ca09d  call dword ptr [eax + 0x314] 
005ca0a3  push eax 
005ca0a4  lea ecx, [ebp - 0x1c] 
005ca0a7  push ecx 
005ca0a8  call ebx 
005ca0aa  mov esi, eax 
005ca0ac  mov edx, dword ptr [esi] 
005ca0ae  push -1 
005ca0b0  push esi 
005ca0b1  call dword ptr [edx + 0x5c] 
005ca0b4  test eax, eax 
005ca0b6  jge 0x5ca0c7 
005ca0b8  push 0x5c 
005ca0ba  push 0x40e0fc 
005ca0bf  push esi 
005ca0c0  push eax 
005ca0c1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca0c7  lea ecx, [ebp - 0x1c] 
005ca0ca  call dword ptr [0x5ea514] __vbaFreeObj
005ca0d0  xor esi, esi 
005ca0d2  mov dword ptr [ebp - 4], esi 
005ca0d5  push 0x5ca0f9 
005ca0da  jmp 0x5ca0f8 
005ca0dc  lea ecx, [ebp - 0x18] 
005ca0df  call dword ptr [0x5ea510] __vbaFreeStr
005ca0e5  lea ecx, [ebp - 0x1c] 
005ca0e8  call dword ptr [0x5ea514] __vbaFreeObj
005ca0ee  lea ecx, [ebp - 0x2c] 
005ca0f1  call dword ptr [0x5ea2d8] __vbaFreeVar
005ca0f7  ret  
005ca0f8  ret  
005ca0f9  mov eax, dword ptr [ebp + 8] 
005ca0fc  mov ecx, dword ptr [eax] 
005ca0fe  push eax 
005ca0ff  call dword ptr [ecx + 8] 
005ca102  mov ecx, dword ptr [ebp - 0x14] 
005ca105  mov eax, dword ptr [ebp - 4] 
005ca108  pop edi 
005ca109  pop esi 
005ca10a  mov dword ptr fs:[0], ecx 
005ca111  pop ebx 
005ca112  mov esp, ebp 
005ca114  pop ebp 
005ca115  ret 0x14 
005ca118  nop  
005ca119  nop  
005ca11a  nop  
005ca11b  nop  
005ca11c  nop  
005ca11d  nop  
005ca11e  nop  
005ca11f  nop  
