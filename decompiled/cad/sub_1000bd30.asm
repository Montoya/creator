1000bd30  sub esp, 0x38
1000bd33  push ebx
1000bd34  push ebp
1000bd35  mov ebp, dword ptr [esp + 0x44]
1000bd39  push esi
1000bd3a  xor esi, esi
1000bd3c  push edi
1000bd3d  test ebp, ebp
1000bd3f  mov dword ptr [esp + 0x10], esi
1000bd43  je 0x1000bf11
1000bd49  mov ax, word ptr [ebp]
1000bd4d  push esi
1000bd4e  push eax
1000bd4f  call 0x10001370
1000bd54  add esp, 8
1000bd57  mov dword ptr [esp + 0x24], eax
1000bd5b  test eax, eax
1000bd5d  je 0x1000bf11
1000bd63  cmp dword ptr [ebp + 0x4c], 1
1000bd67  jne 0x1000bea9
1000bd6d  mov edx, dword ptr [ebp + 0x58]
1000bd70  test edx, edx
1000bd72  jle 0x1000bea9
1000bd78  mov eax, dword ptr [ebp + 0x64]
1000bd7b  mov ebp, dword ptr [ebp + 0x70]
1000bd7e  mov dword ptr [esp + 0x14], ebp
1000bd82  mov dword ptr [esp + 0x18], 0
1000bd8a  mov edi, dword ptr [eax + 0xc]
1000bd8d  mov ebx, dword ptr [eax + 0x14]
1000bd90  mov ecx, dword ptr [eax + 0x10]
1000bd93  mov esi, dword ptr [eax + 0x18]
1000bd96  add ebx, edi
1000bd98  add esi, ecx
1000bd9a  test edx, edx
1000bd9c  mov dword ptr [esp + 0x28], edi
1000bda0  mov dword ptr [esp + 0x30], ecx
1000bda4  mov dword ptr [esp + 0x34], esi
1000bda8  jle 0x1000bea1
1000bdae  mov ecx, dword ptr [ebp]
1000bdb1  mov edx, dword ptr [0x1001bc58]
1000bdb7  mov eax, dword ptr [edx + ecx*4]
1000bdba  test eax, eax
1000bdbc  je 0x1000bdf5
1000bdbe  xor ecx, ecx
1000bdc0  mov cl, byte ptr [eax + 6]
1000bdc3  shr ecx, 3
1000bdc6  sub ecx, 2
1000bdc9  cmp ecx, 0xf
1000bdcc  jge 0x1000be78
1000bdd2  test eax, eax
1000bdd4  je 0x1000bdf5
1000bdd6  mov dx, word ptr [eax]
1000bdd9  push 0
1000bddb  push edx
1000bddc  call 0x10001370
1000bde1  add esp, 8
1000bde4  test eax, eax
1000bde6  je 0x1000bdf5
1000bde8  test dword ptr [eax + 0x3e], 0x80000000
1000bdef  jne 0x1000be78
1000bdf5  mov ecx, dword ptr [ebp + 0xc]
1000bdf8  mov eax, dword ptr [ebp + 0x14]
1000bdfb  mov edx, dword ptr [ebp + 0x10]
1000bdfe  mov ebp, dword ptr [ebp + 0x18]
1000be01  add eax, ecx
1000be03  add ebp, edx
1000be05  cmp ecx, edi
1000be07  mov dword ptr [esp + 0x1c], ecx
1000be0b  mov dword ptr [esp + 0x20], edx
1000be0f  mov dword ptr [esp + 0x44], ebp
1000be13  jg 0x1000be23
1000be15  cmp eax, ebx
1000be17  jl 0x1000be23
1000be19  cmp edx, dword ptr [esp + 0x30]
1000be1d  jg 0x1000be23
1000be1f  cmp ebp, esi
1000be21  jge 0x1000be99
1000be23  xor ecx, ecx
1000be25  mov edx, edi
1000be27  mov edi, dword ptr [esp + 0x30]
1000be2b  cmp eax, ebx
1000be2d  mov ebp, ebx
1000be2f  jge 0x1000be38
1000be31  mov edx, eax
1000be33  mov ecx, 1
1000be38  mov eax, dword ptr [esp + 0x1c]
1000be3c  cmp eax, edx
1000be3e  jle 0x1000be43
1000be40  mov ebp, eax
1000be42  inc ecx
1000be43  mov eax, dword ptr [esp + 0x44]
1000be47  cmp eax, esi
1000be49  jge 0x1000be4e
1000be4b  mov edi, eax
1000be4d  inc ecx
1000be4e  mov eax, dword ptr [esp + 0x20]
1000be52  cmp eax, edi
1000be54  jle 0x1000be59
1000be56  mov esi, eax
1000be58  inc ecx
1000be59  cmp ecx, 1
1000be5c  jne 0x1000be6c
1000be5e  mov dword ptr [esp + 0x28], edx
1000be62  mov ebx, ebp
1000be64  mov dword ptr [esp + 0x30], edi
1000be68  mov dword ptr [esp + 0x34], esi
1000be6c  mov esi, dword ptr [esp + 0x34]
1000be70  mov ebp, dword ptr [esp + 0x14]
1000be74  mov edi, dword ptr [esp + 0x28]
1000be78  mov ecx, dword ptr [esp + 0x4c]
1000be7c  mov eax, dword ptr [esp + 0x18]
1000be80  inc eax
1000be81  add ebp, 0x20
1000be84  mov edx, dword ptr [ecx + 0x58]
1000be87  mov dword ptr [esp + 0x18], eax
1000be8b  cmp eax, edx
1000be8d  mov dword ptr [esp + 0x14], ebp
1000be91  jl 0x1000bdae
1000be97  jmp 0x1000bea1
1000be99  mov dword ptr [esp + 0x10], 1
1000bea1  mov ebp, dword ptr [esp + 0x4c]
1000bea5  mov esi, dword ptr [esp + 0x10]
1000bea9  test esi, esi
1000beab  mov edi, 0x4000000
1000beb0  je 0x1000bebe
1000beb2  test dword ptr [ebp + 0x84], edi
1000beb8  jne 0x1000bf11
1000beba  test esi, esi
1000bebc  jne 0x1000bed0
1000bebe  test dword ptr [ebp + 0x84], edi
1000bec4  jne 0x1000bed0
1000bec6  xor eax, eax
1000bec8  pop edi
1000bec9  pop esi
1000beca  pop ebp
1000becb  pop ebx
1000becc  add esp, 0x38
1000becf  ret 
1000bed0  mov edx, dword ptr [esp + 0x24]
1000bed4  push esi
1000bed5  push ebp
1000bed6  push edx
1000bed7  call 0x1000bf20
1000bedc  mov eax, dword ptr [ebp + 0x84]
1000bee2  add esp, 0xc
1000bee5  test esi, esi
1000bee7  je 0x1000befc
1000bee9  or eax, edi
1000beeb  mov dword ptr [ebp + 0x84], eax
1000bef1  or eax, 0xffffffff
1000bef4  pop edi
1000bef5  pop esi
1000bef6  pop ebp
1000bef7  pop ebx
1000bef8  add esp, 0x38
1000befb  ret 
1000befc  and eax, 0xfbffffff
1000bf01  mov dword ptr [ebp + 0x84], eax
1000bf07  xor eax, eax
1000bf09  pop edi
1000bf0a  pop esi
1000bf0b  pop ebp
1000bf0c  pop ebx
1000bf0d  add esp, 0x38
1000bf10  ret 
1000bf11  pop edi
1000bf12  pop esi
1000bf13  pop ebp
1000bf14  or eax, 0xffffffff
1000bf17  pop ebx
1000bf18  add esp, 0x38
1000bf1b  ret 
