005d91a0  push ebp 
005d91a1  mov ebp, esp 
005d91a3  sub esp, 0xc 
005d91a6  push 0x402376 
005d91ab  mov eax, dword ptr fs:[0] 
005d91b1  push eax 
005d91b2  mov dword ptr fs:[0], esp 
005d91b9  sub esp, 0x18 
005d91bc  push ebx 
005d91bd  push esi 
005d91be  mov esi, dword ptr [ebp + 8] 
005d91c1  push edi 
005d91c2  mov eax, esi 
005d91c4  and esi, 0xfffffffe 
005d91c7  mov ecx, dword ptr [esi] 
005d91c9  mov dword ptr [ebp - 0xc], esp 
005d91cc  and eax, 1 
005d91cf  mov dword ptr [ebp - 8], 0x402288 
005d91d6  push esi 
005d91d7  mov dword ptr [ebp - 4], eax 
005d91da  mov dword ptr [ebp + 8], esi 
005d91dd  call dword ptr [ecx + 4] 
005d91e0  mov eax, dword ptr [0x5e0024] 
005d91e5  lea ecx, [ebp - 0x1c] 
005d91e8  push ecx 
005d91e9  mov dword ptr [ebp - 0x18], 0 
005d91f0  mov dword ptr [ebp - 0x1c], 0 
005d91f7  mov edx, dword ptr [eax] 
005d91f9  push eax 
005d91fa  call dword ptr [edx + 0x24] 
005d91fd  test eax, eax 
005d91ff  jge 0x5d9216 
005d9201  mov edx, dword ptr [0x5e0024] 
005d9207  push 0x24 
005d9209  push 0x411c68 
005d920e  push edx 
005d920f  push eax 
005d9210  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9216  cmp word ptr [ebp - 0x1c], -1 
005d921b  jne 0x5d925c 
005d921d  call 0x5af7b0 
005d9222  mov eax, dword ptr [esi] 
005d9224  push esi 
005d9225  call dword ptr [eax + 0x2fc] 
005d922b  push eax 
005d922c  lea ecx, [ebp - 0x18] 
005d922f  push ecx 
005d9230  call dword ptr [0x5ea358] __vbaObjSet
005d9236  mov esi, eax 
005d9238  mov edx, dword ptr [esi] 
005d923a  push 0 
005d923c  push esi 
005d923d  call dword ptr [edx + 0x5c] 
005d9240  test eax, eax 
005d9242  jge 0x5d9253 
005d9244  push 0x5c 
005d9246  push 0x40e0fc 
005d924b  push esi 
005d924c  push eax 
005d924d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9253  lea ecx, [ebp - 0x18] 
005d9256  call dword ptr [0x5ea514] __vbaFreeObj
005d925c  mov dword ptr [ebp - 4], 0 
005d9263  push 0x5d9275 
005d9268  jmp 0x5d9274 
005d926a  lea ecx, [ebp - 0x18] 
005d926d  call dword ptr [0x5ea514] __vbaFreeObj
005d9273  ret  
005d9274  ret  
005d9275  mov eax, dword ptr [ebp + 8] 
005d9278  mov ecx, dword ptr [eax] 
005d927a  push eax 
005d927b  call dword ptr [ecx + 8] 
005d927e  mov ecx, dword ptr [ebp - 0x14] 
005d9281  mov eax, dword ptr [ebp - 4] 
005d9284  pop edi 
005d9285  pop esi 
005d9286  mov dword ptr fs:[0], ecx 
005d928d  pop ebx 
005d928e  mov esp, ebp 
005d9290  pop ebp 
005d9291  ret 4 
005d9294  nop  
005d9295  nop  
005d9296  nop  
005d9297  nop  
005d9298  nop  
005d9299  nop  
005d929a  nop  
005d929b  nop  
005d929c  nop  
005d929d  nop  
005d929e  nop  
005d929f  nop  
