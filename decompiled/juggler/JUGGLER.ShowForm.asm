004b8380  push ebp 
004b8381  mov ebp, esp 
004b8383  sub esp, 0xc 
004b8386  push 0x401096 
004b838b  mov eax, dword ptr fs:[0] 
004b8391  push eax 
004b8392  mov dword ptr fs:[0], esp 
004b8399  sub esp, 0x34 
004b839c  mov eax, dword ptr [ebp + 8] 
004b839f  mov ecx, dword ptr [eax] 
004b83a1  push ebx 
004b83a2  push esi 
004b83a3  push edi 
004b83a4  mov dword ptr [ebp - 0xc], esp 
004b83a7  xor esi, esi 
004b83a9  mov dword ptr [ebp - 8], 0x401058 
004b83b0  push eax 
004b83b1  mov dword ptr [ebp - 4], esi 
004b83b4  call dword ptr [ecx + 4] 
004b83b7  lea edx, [ebp - 0x18] 
004b83ba  push edx 
004b83bb  push 0x4019bc 
004b83c0  mov dword ptr [ebp - 0x18], esi 
004b83c3  call dword ptr [0x4ba16c] __vbaNew2
004b83c9  mov eax, dword ptr [ebp - 0x18] 
004b83cc  mov edi, dword ptr [eax] 
004b83ce  sub esp, 0x10 
004b83d1  mov ebx, esp 
004b83d3  mov edx, 0xa 
004b83d8  mov dword ptr [ebx], edx 
004b83da  mov dword ptr [ebp - 0x28], edx 
004b83dd  mov edx, dword ptr [ebp - 0x34] 
004b83e0  mov dword ptr [ebx + 4], edx 
004b83e3  mov ecx, 0x80020004 
004b83e8  mov dword ptr [ebx + 8], ecx 
004b83eb  mov esi, ecx 
004b83ed  mov ecx, dword ptr [ebp - 0x2c] 
004b83f0  mov dword ptr [ebx + 0xc], ecx 
004b83f3  mov ecx, dword ptr [ebp - 0x28] 
004b83f6  sub esp, 0x10 
004b83f9  mov edx, esp 
004b83fb  mov dword ptr [edx], ecx 
004b83fd  mov ecx, dword ptr [ebp - 0x24] 
004b8400  mov dword ptr [edx + 4], ecx 
004b8403  mov ecx, dword ptr [ebp - 0x1c] 
004b8406  mov dword ptr [edx + 8], esi 
004b8409  push eax 
004b840a  mov dword ptr [ebp - 0x3c], eax 
004b840d  mov dword ptr [edx + 0xc], ecx 
004b8410  call dword ptr [edi + 0x2b0] 
004b8416  test eax, eax 
004b8418  jge 0x4b842f 
004b841a  mov edx, dword ptr [ebp - 0x3c] 
004b841d  push 0x2b0 
004b8422  push 0x401fa8 
004b8427  push edx 
004b8428  push eax 
004b8429  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b842f  push 0x4b843e 
004b8434  lea ecx, [ebp - 0x18] 
004b8437  jmp dword ptr [0x4ba1a8] __vbaFreeObj
004b843d  ret  
004b843e  mov eax, dword ptr [ebp + 8] 
004b8441  mov ecx, dword ptr [eax] 
004b8443  push eax 
004b8444  call dword ptr [ecx + 8] 
004b8447  mov ecx, dword ptr [ebp - 0x14] 
004b844a  mov eax, dword ptr [ebp - 4] 
004b844d  pop edi 
004b844e  pop esi 
004b844f  mov dword ptr fs:[0], ecx 
004b8456  pop ebx 
004b8457  mov esp, ebp 
004b8459  pop ebp 
004b845a  ret 8 
004b845d  nop  
004b845e  nop  
004b845f  nop  
