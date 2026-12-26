00566640  push ebp 
00566641  mov ebp, esp 
00566643  sub esp, 0xc 
00566646  push 0x402376 
0056664b  mov eax, dword ptr fs:[0] 
00566651  push eax 
00566652  mov dword ptr fs:[0], esp 
00566659  sub esp, 0x38 
0056665c  push ebx 
0056665d  push esi 
0056665e  push edi 
0056665f  mov edi, dword ptr [ebp + 8] 
00566662  mov eax, edi 
00566664  and edi, 0xfffffffe 
00566667  mov ecx, dword ptr [edi] 
00566669  mov dword ptr [ebp - 0xc], esp 
0056666c  and eax, 1 
0056666f  mov dword ptr [ebp - 8], 0x4012d0 
00566676  push edi 
00566677  mov dword ptr [ebp - 4], eax 
0056667a  mov dword ptr [ebp + 8], edi 
0056667d  call dword ptr [ecx + 4] 
00566680  xor esi, esi 
00566682  push 0x5e017c 
00566687  lea edx, [ebp - 0x3c] 
0056668a  mov dword ptr [ebp - 0x3c], esi 
0056668d  push edx 
0056668e  mov dword ptr [ebp - 0x18], esi 
00566691  mov dword ptr [ebp - 0x1c], esi 
00566694  mov dword ptr [ebp - 0x2c], esi 
00566697  mov dword ptr [ebp - 0x34], 1 
0056669e  mov dword ptr [ebp - 0x3c], 0x8002 
005666a5  call dword ptr [0x5ea3c0] __vbaVarTstEq
005666ab  test ax, ax 
005666ae  je 0x5666d5 
005666b0  mov edx, 0x40ea30 
005666b5  lea ecx, [ebp - 0x18] 
005666b8  call dword ptr [0x5ea474] __vbaStrCopy
005666be  lea eax, [ebp - 0x18] 
005666c1  push eax 
005666c2  call 0x5b0550 
005666c7  lea ecx, [ebp - 0x18] 
005666ca  call dword ptr [0x5ea510] __vbaFreeStr
005666d0  jmp 0x56680e 
005666d5  call 0x5abb80 
005666da  mov eax, dword ptr [0x5e0574] 
005666df  cmp eax, esi 
005666e1  mov word ptr [0x5e0072], si 
005666e8  jne 0x5666ff 
005666ea  push 0x5e0574 
005666ef  push 0x402f1c 
005666f4  call dword ptr [0x5ea460] __vbaNew2
005666fa  mov eax, dword ptr [0x5e0574] 
005666ff  mov ecx, dword ptr [eax] 
00566701  push esi 
00566702  push 8 
00566704  push eax 
00566705  call dword ptr [ecx + 0x2fc] 
0056670b  mov ebx, dword ptr [0x5ea358] 
00566711  push eax 
00566712  lea edx, [ebp - 0x1c] 
00566715  push edx 
00566716  call ebx 
00566718  push eax 
00566719  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056671f  add esp, 0xc 
00566722  lea ecx, [ebp - 0x1c] 
00566725  call dword ptr [0x5ea514] __vbaFreeObj
0056672b  cmp dword ptr [0x5e0574], esi 
00566731  jne 0x566743 
00566733  push 0x5e0574 
00566738  push 0x402f1c 
0056673d  call dword ptr [0x5ea460] __vbaNew2
00566743  mov esi, dword ptr [0x5e0574] 
00566749  mov edx, 0x5e04e8 
0056674e  lea ecx, [ebp - 0x2c] 
00566751  call dword ptr [0x5ea4d0] __vbaVarCopy
00566757  mov eax, dword ptr [esi] 
00566759  lea ecx, [ebp - 0x2c] 
0056675c  push ecx 
0056675d  push esi 
0056675e  call dword ptr [eax + 0x6fc] 
00566764  test eax, eax 
00566766  jge 0x56677a 
00566768  push 0x6fc 
0056676d  push 0x40cbb8 
00566772  push esi 
00566773  push eax 
00566774  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056677a  lea ecx, [ebp - 0x2c] 
0056677d  call dword ptr [0x5ea2d8] __vbaFreeVar
00566783  mov edx, dword ptr [edi] 
00566785  push edi 
00566786  call dword ptr [edx + 0x31c] 
0056678c  push eax 
0056678d  lea eax, [ebp - 0x1c] 
00566790  push eax 
00566791  call ebx 
00566793  mov esi, eax 
00566795  mov ebx, dword ptr [esi] 
00566797  push 0 
00566799  call dword ptr [0x5ea2b8] __vbaStrI2
0056679f  mov edx, eax 
005667a1  lea ecx, [ebp - 0x18] 
005667a4  call dword ptr [0x5ea4e8] __vbaStrMove
005667aa  push eax 
005667ab  push esi 
005667ac  call dword ptr [ebx + 0x74] 
005667af  test eax, eax 
005667b1  jge 0x5667c2 
005667b3  push 0x74 
005667b5  push 0x40e0fc 
005667ba  push esi 
005667bb  push eax 
005667bc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005667c2  lea ecx, [ebp - 0x18] 
005667c5  call dword ptr [0x5ea510] __vbaFreeStr
005667cb  mov ebx, dword ptr [0x5ea514] 
005667d1  lea ecx, [ebp - 0x1c] 
005667d4  call ebx 
005667d6  mov ecx, dword ptr [edi] 
005667d8  push edi 
005667d9  call dword ptr [ecx + 0x31c] 
005667df  push eax 
005667e0  lea edx, [ebp - 0x1c] 
005667e3  push edx 
005667e4  call dword ptr [0x5ea358] __vbaObjSet
005667ea  mov esi, eax 
005667ec  mov eax, dword ptr [esi] 
005667ee  push -1 
005667f0  push esi 
005667f1  call dword ptr [eax + 0x5c] 
005667f4  test eax, eax 
005667f6  jge 0x566807 
005667f8  push 0x5c 
005667fa  push 0x40e0fc 
005667ff  push esi 
00566800  push eax 
00566801  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566807  lea ecx, [ebp - 0x1c] 
0056680a  call ebx 
0056680c  xor esi, esi 
0056680e  mov dword ptr [ebp - 4], esi 
00566811  push 0x566835 
00566816  jmp 0x566834 
00566818  lea ecx, [ebp - 0x18] 
0056681b  call dword ptr [0x5ea510] __vbaFreeStr
00566821  lea ecx, [ebp - 0x1c] 
00566824  call dword ptr [0x5ea514] __vbaFreeObj
0056682a  lea ecx, [ebp - 0x2c] 
0056682d  call dword ptr [0x5ea2d8] __vbaFreeVar
00566833  ret  
00566834  ret  
00566835  mov eax, dword ptr [ebp + 8] 
00566838  mov ecx, dword ptr [eax] 
0056683a  push eax 
0056683b  call dword ptr [ecx + 8] 
0056683e  mov ecx, dword ptr [ebp - 0x14] 
00566841  mov eax, dword ptr [ebp - 4] 
00566844  pop edi 
00566845  pop esi 
00566846  mov dword ptr fs:[0], ecx 
0056684d  pop ebx 
0056684e  mov esp, ebp 
00566850  pop ebp 
00566851  ret 4 
00566854  nop  
00566855  nop  
00566856  nop  
00566857  nop  
00566858  nop  
00566859  nop  
0056685a  nop  
0056685b  nop  
0056685c  nop  
0056685d  nop  
0056685e  nop  
0056685f  nop  
