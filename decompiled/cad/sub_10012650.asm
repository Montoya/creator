10012650  mov eax, dword ptr [esp + 4]
10012654  sub esp, 0x24
10012657  mov ecx, eax
10012659  push ebx
1001265a  mov bl, byte ptr [esp + 0x3c]
1001265e  mov edx, dword ptr [ecx]
10012660  push ebp
10012661  push esi
10012662  push edi
10012663  test bl, 1
10012666  jne 0x10012696
10012668  mov dword ptr [esp + 0x10], edx
1001266c  mov edx, dword ptr [ecx + 4]
1001266f  add eax, 0x54
10012672  mov dword ptr [esp + 0x14], edx
10012676  mov ecx, dword ptr [ecx + 8]
10012679  mov edx, dword ptr [eax]
1001267b  mov dword ptr [esp + 0x18], ecx
1001267f  mov dword ptr [esp + 0x1c], edx
10012683  mov ecx, dword ptr [eax + 4]
10012686  mov dword ptr [esp + 0x20], ecx
1001268a  mov edx, dword ptr [eax + 8]
1001268d  mov dword ptr [esp + 0x24], edx
10012691  jmp 0x10012726
10012696  mov dword ptr [esp + 0x1c], edx
1001269a  mov edx, dword ptr [ecx + 4]
1001269d  mov dword ptr [esp + 0x20], edx
100126a1  mov edx, eax
100126a3  mov ecx, dword ptr [ecx + 8]
100126a6  mov dword ptr [esp + 0x24], ecx
100126aa  mov ecx, dword ptr [edx]
100126ac  mov dword ptr [esp + 0x10], ecx
100126b0  mov ecx, dword ptr [edx + 4]
100126b3  mov dword ptr [esp + 0x14], ecx
100126b7  lea ecx, [eax + 0xc]
100126ba  mov ax, word ptr [esp + 0x3c]
100126bf  mov edx, dword ptr [edx + 8]
100126c2  cmp ax, 1
100126c6  mov dword ptr [esp + 0x18], edx
100126ca  jle 0x10012726
100126cc  movsx edx, ax
100126cf  dec edx
100126d0  mov eax, dword ptr [ecx]
100126d2  mov esi, dword ptr [esp + 0x10]
100126d6  cmp eax, esi
100126d8  jge 0x100126e0
100126da  mov dword ptr [esp + 0x10], eax
100126de  jmp 0x100126ea
100126e0  cmp eax, dword ptr [esp + 0x1c]
100126e4  jle 0x100126ea
100126e6  mov dword ptr [esp + 0x1c], eax
100126ea  mov eax, dword ptr [ecx + 4]
100126ed  mov esi, dword ptr [esp + 0x14]
100126f1  cmp eax, esi
100126f3  jge 0x100126fb
100126f5  mov dword ptr [esp + 0x14], eax
100126f9  jmp 0x10012705
100126fb  cmp eax, dword ptr [esp + 0x20]
100126ff  jle 0x10012705
10012701  mov dword ptr [esp + 0x20], eax
10012705  mov eax, dword ptr [ecx + 8]
10012708  mov esi, dword ptr [esp + 0x18]
1001270c  cmp eax, esi
1001270e  jge 0x10012716
10012710  mov dword ptr [esp + 0x18], eax
10012714  jmp 0x10012720
10012716  cmp eax, dword ptr [esp + 0x24]
1001271a  jle 0x10012720
1001271c  mov dword ptr [esp + 0x24], eax
10012720  add ecx, 0xc
10012723  dec edx
10012724  jne 0x100126d0
10012726  mov eax, dword ptr [esp + 0x40]
1001272a  test bl, 2
1001272d  mov ecx, eax
1001272f  jne 0x1001274a
10012731  mov edx, dword ptr [ecx]
10012733  add eax, 0x54
10012736  mov ebx, dword ptr [eax]
10012738  mov esi, dword ptr [ecx + 4]
1001273b  mov ebp, dword ptr [eax + 4]
1001273e  mov edi, dword ptr [ecx + 8]
10012741  mov eax, dword ptr [eax + 8]
10012744  mov dword ptr [esp + 0x30], eax
10012748  jmp 0x100127c4
1001274a  mov ebx, dword ptr [ecx]
1001274c  mov ebp, dword ptr [ecx + 4]
1001274f  mov dword ptr [esp + 0x2c], ebp
10012753  mov edx, dword ptr [ecx + 8]
10012756  mov ecx, eax
10012758  mov dword ptr [esp + 0x30], edx
1001275c  mov edx, dword ptr [ecx]
1001275e  mov esi, dword ptr [ecx + 4]
10012761  mov edi, dword ptr [ecx + 8]
10012764  lea ecx, [eax + 0xc]
10012767  mov ax, word ptr [esp + 0x44]
1001276c  cmp ax, 1
10012770  jle 0x100127c4
10012772  movsx eax, ax
10012775  dec eax
10012776  mov dword ptr [esp + 0x48], eax
1001277a  mov eax, dword ptr [ecx]
1001277c  cmp eax, edx
1001277e  jge 0x10012784
10012780  mov edx, eax
10012782  jmp 0x1001278a
10012784  cmp eax, ebx
10012786  jle 0x1001278a
10012788  mov ebx, eax
1001278a  mov eax, dword ptr [ecx + 4]
1001278d  cmp eax, esi
1001278f  jge 0x10012795
10012791  mov esi, eax
10012793  jmp 0x1001279d
10012795  cmp eax, ebp
10012797  jle 0x1001279d
10012799  mov dword ptr [esp + 0x2c], eax
1001279d  mov eax, dword ptr [ecx + 8]
100127a0  cmp eax, edi
100127a2  jge 0x100127a8
100127a4  mov edi, eax
100127a6  jmp 0x100127b2
100127a8  cmp eax, dword ptr [esp + 0x30]
100127ac  jle 0x100127b2
100127ae  mov dword ptr [esp + 0x30], eax
100127b2  mov eax, dword ptr [esp + 0x48]
100127b6  mov ebp, dword ptr [esp + 0x2c]
100127ba  add ecx, 0xc
100127bd  dec eax
100127be  mov dword ptr [esp + 0x48], eax
100127c2  jne 0x1001277a
100127c4  cmp dword ptr [esp + 0x10], ebx
100127c8  jge 0x100127fb
100127ca  cmp edx, dword ptr [esp + 0x1c]
100127ce  jge 0x100127fb
100127d0  cmp dword ptr [esp + 0x14], ebp
100127d4  jge 0x100127fb
100127d6  cmp esi, dword ptr [esp + 0x20]
100127da  jge 0x100127fb
100127dc  mov edx, dword ptr [esp + 0x30]
100127e0  mov eax, dword ptr [esp + 0x18]
100127e4  cmp eax, edx
100127e6  jge 0x100127fb
100127e8  cmp edi, dword ptr [esp + 0x24]
100127ec  jge 0x100127fb
100127ee  mov eax, 1
100127f3  pop edi
100127f4  pop esi
100127f5  pop ebp
100127f6  pop ebx
100127f7  add esp, 0x24
100127fa  ret 
100127fb  pop edi
100127fc  pop esi
100127fd  pop ebp
100127fe  xor eax, eax
10012800  pop ebx
10012801  add esp, 0x24
10012804  ret 
