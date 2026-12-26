005ac310  push ebp 
005ac311  mov ebp, esp 
005ac313  sub esp, 0xc 
005ac316  push 0x402376 
005ac31b  mov eax, dword ptr fs:[0] 
005ac321  push eax 
005ac322  mov dword ptr fs:[0], esp 
005ac329  sub esp, 0x104 
005ac32f  push ebx 
005ac330  mov ebx, dword ptr [ebp + 0xc] 
005ac333  mov ecx, dword ptr [ebx] 
005ac335  push esi 
005ac336  xor esi, esi 
005ac338  push edi 
005ac339  mov edi, dword ptr [0x5ea4b8] 
005ac33f  mov dword ptr [ebp - 0xc], esp 
005ac342  lea eax, [ebp - 0x2c] 
005ac345  push eax 
005ac346  push 1 
005ac348  push esi 
005ac349  push ecx 
005ac34a  lea edx, [ebp - 0x58] 
005ac34d  push edx 
005ac34e  mov dword ptr [ebp - 8], 0x401da8 
005ac355  mov dword ptr [ebp - 0x18], esi 
005ac358  mov dword ptr [ebp - 0x28], esi 
005ac35b  mov dword ptr [ebp - 0x2c], esi 
005ac35e  mov dword ptr [ebp - 0x3c], esi 
005ac361  mov dword ptr [ebp - 0x40], esi 
005ac364  mov dword ptr [ebp - 0x50], esi 
005ac367  mov dword ptr [ebp - 0x54], esi 
005ac36a  mov dword ptr [ebp - 0x58], esi 
005ac36d  mov dword ptr [ebp - 0x5c], esi 
005ac370  mov dword ptr [ebp - 0x60], esi 
005ac373  mov dword ptr [ebp - 0x70], esi 
005ac376  mov dword ptr [ebp - 0x80], esi 
005ac379  mov dword ptr [ebp - 0x90], esi 
005ac37f  mov dword ptr [ebp - 0xa0], esi 
005ac385  mov dword ptr [ebp - 0xb0], esi 
005ac38b  mov dword ptr [ebp - 0xc0], esi 
005ac391  mov dword ptr [ebp - 0xd0], esi 
005ac397  mov dword ptr [ebp - 0xe0], esi 
005ac39d  mov dword ptr [ebp - 0x104], esi 
005ac3a3  call edi 
005ac3a5  push eax 
005ac3a6  mov eax, dword ptr [ebp + 8] 
005ac3a9  mov ecx, dword ptr [eax] 
005ac3ab  push ecx 
005ac3ac  call 0x40c834 
005ac3b1  mov dword ptr [ebp - 0x104], eax 
005ac3b7  call dword ptr [0x5ea320] __vbaSetSystemError
005ac3bd  mov edx, dword ptr [ebp - 0x58] 
005ac3c0  push edx 
005ac3c1  push ebx 
005ac3c2  mov ebx, dword ptr [0x5ea420] 
005ac3c8  call ebx 
005ac3ca  mov eax, dword ptr [ebp - 0x104] 
005ac3d0  lea ecx, [ebp - 0xc0] 
005ac3d6  push ecx 
005ac3d7  lea edx, [ebp - 0x3c] 
005ac3da  push edx 
005ac3db  mov dword ptr [ebp - 0xb8], eax 
005ac3e1  mov dword ptr [ebp - 0xc0], 0x8003 
005ac3eb  call dword ptr [0x5ea3c0] __vbaVarTstEq
005ac3f1  lea ecx, [ebp - 0x58] 
005ac3f4  mov word ptr [ebp - 0x10c], ax 
005ac3fb  call dword ptr [0x5ea510] __vbaFreeStr
005ac401  cmp word ptr [ebp - 0x10c], si 
005ac408  je 0x5ac674 
005ac40e  push 0xff 
005ac413  lea eax, [ebp - 0x70] 
005ac416  push eax 
005ac417  call dword ptr [0x5ea3a0] rtcSpaceVar
005ac41d  lea ecx, [ebp - 0x70] 
005ac420  push ecx 
005ac421  call dword ptr [0x5ea2e8] __vbaStrVarMove
005ac427  mov edx, eax 
005ac429  lea ecx, [ebp - 0x40] 
005ac42c  call dword ptr [0x5ea4e8] __vbaStrMove
005ac432  lea ecx, [ebp - 0x70] 
005ac435  call dword ptr [0x5ea2d8] __vbaFreeVar
005ac43b  mov edx, dword ptr [ebp - 0x40] 
005ac43e  push edx 
005ac43f  call dword ptr [0x5ea2dc] __vbaLenBstr
005ac445  mov dword ptr [ebp - 0x18], eax 
005ac448  lea eax, [ebp - 0x28] 
005ac44b  push eax 
005ac44c  call dword ptr [0x5ea4a0] __vbaI4Var
005ac452  mov edx, dword ptr [ebp - 0x40] 
005ac455  lea ecx, [ebp - 0x18] 
005ac458  push ecx 
005ac459  mov dword ptr [ebp - 0x104], eax 
005ac45f  push edx 
005ac460  lea eax, [ebp - 0x5c] 
005ac463  push eax 
005ac464  call edi 
005ac466  mov edx, dword ptr [ebp + 0x10] 
005ac469  push eax 
005ac46a  mov eax, dword ptr [edx] 
005ac46c  lea ecx, [ebp - 0x104] 
005ac472  push ecx 
005ac473  push esi 
005ac474  push eax 
005ac475  lea ecx, [ebp - 0x58] 
005ac478  push ecx 
005ac479  call edi 
005ac47b  mov edx, dword ptr [ebp - 0x2c] 
005ac47e  push eax 
005ac47f  push edx 
005ac480  call 0x40c878 
005ac485  mov edi, eax 
005ac487  call dword ptr [0x5ea320] __vbaSetSystemError
005ac48d  mov eax, dword ptr [ebp - 0x58] 
005ac490  mov ecx, dword ptr [ebp + 0x10] 
005ac493  push eax 
005ac494  push ecx 
005ac495  call ebx 
005ac497  mov edx, dword ptr [ebp - 0x104] 
005ac49d  mov dword ptr [ebp - 0xb8], edx 
005ac4a3  lea edx, [ebp - 0xc0] 
005ac4a9  lea ecx, [ebp - 0x28] 
005ac4ac  mov dword ptr [ebp - 0xc0], 3 
005ac4b6  call dword ptr [0x5ea4d0] __vbaVarCopy
005ac4bc  mov eax, dword ptr [ebp - 0x5c] 
005ac4bf  push eax 
005ac4c0  lea ecx, [ebp - 0x40] 
005ac4c3  push ecx 
005ac4c4  call ebx 
005ac4c6  lea edx, [ebp - 0xd0] 
005ac4cc  push edx 
005ac4cd  lea eax, [ebp - 0x3c] 
005ac4d0  push eax 
005ac4d1  mov dword ptr [ebp - 0xc8], edi 
005ac4d7  mov dword ptr [ebp - 0xd0], 0x8003 
005ac4e1  call dword ptr [0x5ea3c0] __vbaVarTstEq
005ac4e7  lea ecx, [ebp - 0x5c] 
005ac4ea  push ecx 
005ac4eb  lea edx, [ebp - 0x58] 
005ac4ee  push edx 
005ac4ef  push 2 
005ac4f1  mov di, ax 
005ac4f4  call dword ptr [0x5ea484] __vbaFreeStrList
005ac4fa  add esp, 0xc 
005ac4fd  cmp di, si 
005ac500  je 0x5ac564 
005ac502  mov eax, dword ptr [ebp - 0x18] 
005ac505  cmp eax, 1 
005ac508  jle 0x5ac674 
005ac50e  sub eax, 1 
005ac511  jo 0x5ac704 
005ac517  push eax 
005ac518  lea edx, [ebp - 0xc0] 
005ac51e  push edx 
005ac51f  lea eax, [ebp - 0x70] 
005ac522  lea ecx, [ebp - 0x40] 
005ac525  push eax 
005ac526  mov dword ptr [ebp - 0xb8], ecx 
005ac52c  mov dword ptr [ebp - 0xc0], 0x4008 
005ac536  call dword ptr [0x5ea4d8] rtcLeftCharVar
005ac53c  lea ecx, [ebp - 0x70] 
005ac53f  push ecx 
005ac540  call dword ptr [0x5ea2e8] __vbaStrVarMove
005ac546  mov edx, eax 
005ac548  lea ecx, [ebp - 0x54] 
005ac54b  call dword ptr [0x5ea4e8] __vbaStrMove
005ac551  lea ecx, [ebp - 0x70] 
005ac554  call dword ptr [0x5ea2d8] __vbaFreeVar
005ac55a  push 0x5ac6ee 
005ac55f  jmp 0x5ac6cf 
005ac564  call dword ptr [0x5ea494] rtcErrObj
005ac56a  push eax 
005ac56b  lea edx, [ebp - 0x60] 
005ac56e  push edx 
005ac56f  call dword ptr [0x5ea358] __vbaObjSet
005ac575  mov ebx, dword ptr [0x5ea4b4] 
005ac57b  mov ecx, 0x80020004 
005ac580  mov edi, eax 
005ac582  mov eax, 0xa 
005ac587  mov dword ptr [ebp - 0xa8], ecx 
005ac58d  mov dword ptr [ebp - 0x98], ecx 
005ac593  lea edx, [ebp - 0xe0] 
005ac599  lea ecx, [ebp - 0x90] 
005ac59f  mov dword ptr [ebp - 0xb0], eax 
005ac5a5  mov dword ptr [ebp - 0xa0], eax 
005ac5ab  mov dword ptr [ebp - 0xd8], 0x411990 
005ac5b5  mov dword ptr [ebp - 0xe0], 8 
005ac5bf  call ebx 
005ac5c1  lea edx, [ebp - 0xd0] 
005ac5c7  lea ecx, [ebp - 0x80] 
005ac5ca  mov dword ptr [ebp - 0xc8], 0x411970 
005ac5d4  mov dword ptr [ebp - 0xd0], 8 
005ac5de  call ebx 
005ac5e0  lea eax, [ebp - 0xb0] 
005ac5e6  push eax 
005ac5e7  lea ecx, [ebp - 0xa0] 
005ac5ed  push ecx 
005ac5ee  lea edx, [ebp - 0x90] 
005ac5f4  push edx 
005ac5f5  lea eax, [ebp - 0x80] 
005ac5f8  push eax 
005ac5f9  lea ecx, [ebp - 0x50] 
005ac5fc  push ecx 
005ac5fd  lea edx, [ebp - 0xc0] 
005ac603  push edx 
005ac604  lea eax, [ebp - 0x70] 
005ac607  mov dword ptr [ebp - 0xb8], 1 
005ac611  mov dword ptr [ebp - 0xc0], 2 
005ac61b  mov ebx, dword ptr [edi] 
005ac61d  push eax 
005ac61e  call dword ptr [0x5ea4b0] __vbaVarAdd
005ac624  push eax 
005ac625  call dword ptr [0x5ea4a0] __vbaI4Var
005ac62b  push eax 
005ac62c  push edi 
005ac62d  call dword ptr [ebx + 0x44] 
005ac630  cmp eax, esi 
005ac632  jge 0x5ac643 
005ac634  push 0x44 
005ac636  push 0x4119c0 
005ac63b  push edi 
005ac63c  push eax 
005ac63d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ac643  lea ecx, [ebp - 0x60] 
005ac646  call dword ptr [0x5ea514] __vbaFreeObj
005ac64c  lea ecx, [ebp - 0xb0] 
005ac652  push ecx 
005ac653  lea edx, [ebp - 0xa0] 
005ac659  push edx 
005ac65a  lea eax, [ebp - 0x90] 
005ac660  push eax 
005ac661  lea ecx, [ebp - 0x80] 
005ac664  push ecx 
005ac665  lea edx, [ebp - 0x70] 
005ac668  push edx 
005ac669  push 5 
005ac66b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ac671  add esp, 0x18 
005ac674  push 0x5ac6ee 
005ac679  jmp 0x5ac6cf 
005ac67b  test byte ptr [ebp - 4], 4 
005ac67f  je 0x5ac68a 
005ac681  lea ecx, [ebp - 0x54] 
005ac684  call dword ptr [0x5ea510] __vbaFreeStr
005ac68a  lea eax, [ebp - 0x5c] 
005ac68d  push eax 
005ac68e  lea ecx, [ebp - 0x58] 
005ac691  push ecx 
005ac692  push 2 
005ac694  call dword ptr [0x5ea484] __vbaFreeStrList
005ac69a  add esp, 0xc 
005ac69d  lea ecx, [ebp - 0x60] 
005ac6a0  call dword ptr [0x5ea514] __vbaFreeObj
005ac6a6  lea edx, [ebp - 0xb0] 
005ac6ac  push edx 
005ac6ad  lea eax, [ebp - 0xa0] 
005ac6b3  push eax 
005ac6b4  lea ecx, [ebp - 0x90] 
005ac6ba  push ecx 
005ac6bb  lea edx, [ebp - 0x80] 
005ac6be  push edx 
005ac6bf  lea eax, [ebp - 0x70] 
005ac6c2  push eax 
005ac6c3  push 5 
005ac6c5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ac6cb  add esp, 0x18 
005ac6ce  ret  
005ac6cf  mov esi, dword ptr [0x5ea2d8] 
005ac6d5  lea ecx, [ebp - 0x28] 
005ac6d8  call esi 
005ac6da  lea ecx, [ebp - 0x3c] 
005ac6dd  call esi 
005ac6df  lea ecx, [ebp - 0x40] 
005ac6e2  call dword ptr [0x5ea510] __vbaFreeStr
005ac6e8  lea ecx, [ebp - 0x50] 
005ac6eb  jmp esi 
005ac6ed  ret  
005ac6ee  mov ecx, dword ptr [ebp - 0x14] 
005ac6f1  mov eax, dword ptr [ebp - 0x54] 
005ac6f4  pop edi 
005ac6f5  pop esi 
005ac6f6  mov dword ptr fs:[0], ecx 
005ac6fd  pop ebx 
005ac6fe  mov esp, ebp 
005ac700  pop ebp 
005ac701  ret 0xc 
005ac704  call dword ptr [0x5ea458] __vbaErrorOverflow
005ac70a  nop  
005ac70b  nop  
005ac70c  nop  
005ac70d  nop  
005ac70e  nop  
005ac70f  nop  
