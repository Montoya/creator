005d6f70  push ebp 
005d6f71  mov ebp, esp 
005d6f73  sub esp, 8 
005d6f76  push 0x402376 
005d6f7b  mov eax, dword ptr fs:[0] 
005d6f81  push eax 
005d6f82  mov dword ptr fs:[0], esp 
005d6f89  sub esp, 0xd8 
005d6f8f  push ebx 
005d6f90  xor ebx, ebx 
005d6f92  push esi 
005d6f93  mov esi, dword ptr [ebp + 8] 
005d6f96  mov eax, dword ptr [esi] 
005d6f98  push edi 
005d6f99  mov dword ptr [ebp - 8], esp 
005d6f9c  push esi 
005d6f9d  mov dword ptr [ebp - 4], 0x402218 
005d6fa4  mov dword ptr [ebp - 0x20], ebx 
005d6fa7  mov dword ptr [ebp - 0x24], ebx 
005d6faa  mov dword ptr [ebp - 0x28], ebx 
005d6fad  mov dword ptr [ebp - 0x2c], ebx 
005d6fb0  mov dword ptr [ebp - 0x30], ebx 
005d6fb3  mov dword ptr [ebp - 0x40], ebx 
005d6fb6  mov dword ptr [ebp - 0x50], ebx 
005d6fb9  mov dword ptr [ebp - 0x60], ebx 
005d6fbc  mov dword ptr [ebp - 0x70], ebx 
005d6fbf  mov dword ptr [ebp - 0x80], ebx 
005d6fc2  mov dword ptr [ebp - 0x90], ebx 
005d6fc8  mov dword ptr [ebp - 0xa0], ebx 
005d6fce  mov dword ptr [ebp - 0xb0], ebx 
005d6fd4  mov dword ptr [ebp - 0xb4], ebx 
005d6fda  call dword ptr [eax + 0x308] 
005d6fe0  mov edi, dword ptr [0x5ea358] 
005d6fe6  push eax 
005d6fe7  lea ecx, [ebp - 0x24] 
005d6fea  push ecx 
005d6feb  call edi 
005d6fed  mov edx, dword ptr [eax] 
005d6fef  lea ecx, [ebp - 0xb4] 
005d6ff5  push ecx 
005d6ff6  push eax 
005d6ff7  mov dword ptr [ebp - 0xb8], eax 
005d6ffd  call dword ptr [edx + 0x80] 
005d7003  cmp eax, ebx 
005d7005  jge 0x5d701f 
005d7007  mov edx, dword ptr [ebp - 0xb8] 
005d700d  push 0x80 
005d7012  push 0x40d8e0 
005d7017  push edx 
005d7018  push eax 
005d7019  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d701f  fld dword ptr [ebp - 0xb4] 
005d7025  mov dword ptr [ebp - 0x90], 0x8004 
005d702f  cmp dword ptr [0x5e0000], 0 
005d7036  jne 0x5d7040 
005d7038  fdiv dword ptr [0x402078] 
005d703e  jmp 0x5d704b 
005d7040  push dword ptr [0x402078] 
005d7046  call 0x402388 
005d704b  fstp dword ptr [ebp - 0x88] 
005d7051  fnstsw ax 
005d7053  test al, 0xd 
005d7055  jne 0x5d77a2 
005d705b  lea eax, [esi + 0xec] 
005d7061  push eax 
005d7062  lea eax, [ebp - 0x40] 
005d7065  push eax 
005d7066  call dword ptr [0x5ea3b0] __vbaVarAbs
005d706c  push eax 
005d706d  lea ecx, [ebp - 0x90] 
005d7073  push ecx 
005d7074  call dword ptr [0x5ea2ac] __vbaVarTstGt
005d707a  lea ecx, [ebp - 0x24] 
005d707d  mov dword ptr [ebp - 0xc0], eax 
005d7083  call dword ptr [0x5ea514] __vbaFreeObj
005d7089  cmp word ptr [ebp - 0xc0], bx 
005d7090  je 0x5d7163 
005d7096  mov edx, dword ptr [esi] 
005d7098  push esi 
005d7099  call dword ptr [edx + 0x308] 
005d709f  push eax 
005d70a0  lea eax, [ebp - 0x24] 
005d70a3  push eax 
005d70a4  call edi 
005d70a6  mov ecx, dword ptr [eax] 
005d70a8  lea edx, [ebp - 0xb4] 
005d70ae  push edx 
005d70af  push eax 
005d70b0  mov dword ptr [ebp - 0xb8], eax 
005d70b6  call dword ptr [ecx + 0x80] 
005d70bc  cmp eax, ebx 
005d70be  jge 0x5d70d8 
005d70c0  mov ecx, dword ptr [ebp - 0xb8] 
005d70c6  push 0x80 
005d70cb  push 0x40d8e0 
005d70d0  push ecx 
005d70d1  push eax 
005d70d2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d70d8  lea eax, [esi + 0xec] 
005d70de  push eax 
005d70df  call dword ptr [0x5ea48c] __vbaR8Var
005d70e5  sub esp, 8 
005d70e8  fstp qword ptr [esp] 
005d70eb  call dword ptr [0x5ea304] __vbaR8Sgn
005d70f1  movsx edx, ax 
005d70f4  mov dword ptr [ebp - 0xcc], edx 
005d70fa  lea edx, [ebp - 0x90] 
005d7100  lea ecx, [esi + 0xec] 
005d7106  fild dword ptr [ebp - 0xcc] 
005d710c  mov dword ptr [ebp - 0x90], 4 
005d7116  fstp dword ptr [ebp - 0xd0] 
005d711c  fld dword ptr [ebp - 0xb4] 
005d7122  cmp dword ptr [0x5e0000], 0 
005d7129  jne 0x5d7133 
005d712b  fdiv dword ptr [0x402078] 
005d7131  jmp 0x5d713e 
005d7133  push dword ptr [0x402078] 
005d7139  call 0x402388 
005d713e  fmul dword ptr [ebp - 0xd0] 
005d7144  fstp dword ptr [ebp - 0x88] 
005d714a  fnstsw ax 
005d714c  test al, 0xd 
005d714e  jne 0x5d77a2 
005d7154  call dword ptr [0x5ea2cc] __vbaVarMove
005d715a  lea ecx, [ebp - 0x24] 
005d715d  call dword ptr [0x5ea514] __vbaFreeObj
005d7163  mov eax, dword ptr [esi] 
005d7165  push esi 
005d7166  call dword ptr [eax + 0x308] 
005d716c  push eax 
005d716d  lea ecx, [ebp - 0x24] 
005d7170  push ecx 
005d7171  call edi 
005d7173  mov edx, dword ptr [eax] 
005d7175  lea ecx, [ebp - 0xb4] 
005d717b  push ecx 
005d717c  push eax 
005d717d  mov dword ptr [ebp - 0xb8], eax 
005d7183  call dword ptr [edx + 0x88] 
005d7189  cmp eax, ebx 
005d718b  jge 0x5d71a5 
005d718d  mov edx, dword ptr [ebp - 0xb8] 
005d7193  push 0x88 
005d7198  push 0x40d8e0 
005d719d  push edx 
005d719e  push eax 
005d719f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d71a5  mov ecx, dword ptr [esi + 0xfc] 
005d71ab  call dword ptr [0x5ea350] __vbaI4Abs
005d71b1  mov dword ptr [ebp - 0xd4], eax 
005d71b7  fild dword ptr [ebp - 0xd4] 
005d71bd  fstp qword ptr [ebp - 0xdc] 
005d71c3  fld dword ptr [ebp - 0xb4] 
005d71c9  cmp dword ptr [0x5e0000], 0 
005d71d0  jne 0x5d71da 
005d71d2  fdiv dword ptr [0x402078] 
005d71d8  jmp 0x5d71e5 
005d71da  push dword ptr [0x402078] 
005d71e0  call 0x402388 
005d71e5  fnstsw ax 
005d71e7  test al, 0xd 
005d71e9  jne 0x5d77a2 
005d71ef  call dword ptr [0x5ea384] __vbaFpR8
005d71f5  fcomp qword ptr [ebp - 0xdc] 
005d71fb  mov dword ptr [ebp - 0xe0], 1 
005d7205  fnstsw ax 
005d7207  test ah, 1 
005d720a  jne 0x5d7212 
005d720c  mov dword ptr [ebp - 0xe0], ebx 
005d7212  lea ecx, [ebp - 0x24] 
005d7215  call dword ptr [0x5ea514] __vbaFreeObj
005d721b  mov eax, dword ptr [ebp - 0xe0] 
005d7221  neg eax 
005d7223  test ax, ax 
005d7226  je 0x5d72d6 
005d722c  mov eax, dword ptr [esi] 
005d722e  push esi 
005d722f  call dword ptr [eax + 0x308] 
005d7235  push eax 
005d7236  lea ecx, [ebp - 0x24] 
005d7239  push ecx 
005d723a  call edi 
005d723c  mov edx, dword ptr [eax] 
005d723e  lea ecx, [ebp - 0xb4] 
005d7244  push ecx 
005d7245  push eax 
005d7246  mov dword ptr [ebp - 0xb8], eax 
005d724c  call dword ptr [edx + 0x88] 
005d7252  cmp eax, ebx 
005d7254  jge 0x5d726e 
005d7256  mov edx, dword ptr [ebp - 0xb8] 
005d725c  push 0x88 
005d7261  push 0x40d8e0 
005d7266  push edx 
005d7267  push eax 
005d7268  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d726e  mov ecx, dword ptr [esi + 0xfc] 
005d7274  call dword ptr [0x5ea310] __vbaI4Sgn
005d727a  movsx eax, ax 
005d727d  mov dword ptr [ebp - 0xe4], eax 
005d7283  fild dword ptr [ebp - 0xe4] 
005d7289  fstp dword ptr [ebp - 0xe8] 
005d728f  fld dword ptr [ebp - 0xb4] 
005d7295  cmp dword ptr [0x5e0000], 0 
005d729c  jne 0x5d72a6 
005d729e  fdiv dword ptr [0x402078] 
005d72a4  jmp 0x5d72b1 
005d72a6  push dword ptr [0x402078] 
005d72ac  call 0x402388 
005d72b1  fmul dword ptr [ebp - 0xe8] 
005d72b7  fnstsw ax 
005d72b9  test al, 0xd 
005d72bb  jne 0x5d77a2 
005d72c1  call dword ptr [0x5ea4cc] __vbaFpI4
005d72c7  lea ecx, [ebp - 0x24] 
005d72ca  mov dword ptr [esi + 0xfc], eax 
005d72d0  call dword ptr [0x5ea514] __vbaFreeObj
005d72d6  mov ebx, dword ptr [0x5ea2a8] 
005d72dc  lea ecx, [esi + 0x124] 
005d72e2  push ecx 
005d72e3  lea eax, [esi + 0xec] 
005d72e9  push eax 
005d72ea  lea edx, [ebp - 0x40] 
005d72ed  push edx 
005d72ee  call ebx 
005d72f0  push eax 
005d72f1  call dword ptr [0x5ea450] __vbaI2Var
005d72f7  mov edx, dword ptr [ebp - 0x8c] 
005d72fd  sub esp, 0x10 
005d7300  mov word ptr [ebp - 0x88], ax 
005d7307  mov ecx, esp 
005d7309  mov eax, 2 
005d730e  mov dword ptr [ecx], eax 
005d7310  mov dword ptr [ebp - 0x90], eax 
005d7316  mov eax, dword ptr [ebp - 0x88] 
005d731c  mov dword ptr [ecx + 4], edx 
005d731f  mov edx, dword ptr [ebp - 0x84] 
005d7325  mov dword ptr [ecx + 8], eax 
005d7328  mov eax, dword ptr [esi] 
005d732a  push 4 
005d732c  push esi 
005d732d  mov dword ptr [ecx + 0xc], edx 
005d7330  call dword ptr [eax + 0x35c] 
005d7336  push eax 
005d7337  lea ecx, [ebp - 0x24] 
005d733a  push ecx 
005d733b  call edi 
005d733d  push eax 
005d733e  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d7344  lea ecx, [ebp - 0x24] 
005d7347  call dword ptr [0x5ea514] __vbaFreeObj
005d734d  mov edx, dword ptr [esi + 0xfc] 
005d7353  lea eax, [esi + 0x134] 
005d7359  push eax 
005d735a  lea ecx, [ebp - 0x90] 
005d7360  mov dword ptr [ebp - 0x88], edx 
005d7366  push ecx 
005d7367  lea edx, [ebp - 0x40] 
005d736a  push edx 
005d736b  mov dword ptr [ebp - 0x90], 3 
005d7375  call ebx 
005d7377  push eax 
005d7378  call dword ptr [0x5ea450] __vbaI2Var
005d737e  mov edx, dword ptr [ebp - 0x9c] 
005d7384  sub esp, 0x10 
005d7387  mov word ptr [ebp - 0x98], ax 
005d738e  mov ecx, esp 
005d7390  mov eax, 2 
005d7395  mov dword ptr [ecx], eax 
005d7397  mov dword ptr [ebp - 0xa0], eax 
005d739d  mov eax, dword ptr [ebp - 0x98] 
005d73a3  mov dword ptr [ecx + 4], edx 
005d73a6  mov edx, dword ptr [ebp - 0x94] 
005d73ac  mov dword ptr [ecx + 8], eax 
005d73af  mov eax, dword ptr [esi] 
005d73b1  push 5 
005d73b3  push esi 
005d73b4  mov dword ptr [ecx + 0xc], edx 
005d73b7  call dword ptr [eax + 0x35c] 
005d73bd  push eax 
005d73be  lea ecx, [ebp - 0x24] 
005d73c1  push ecx 
005d73c2  call edi 
005d73c4  push eax 
005d73c5  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d73cb  lea ecx, [ebp - 0x24] 
005d73ce  call dword ptr [0x5ea514] __vbaFreeObj
005d73d4  mov edx, dword ptr [esi] 
005d73d6  push 0x40c928 
005d73db  push 0 
005d73dd  push 4 
005d73df  push esi 
005d73e0  call dword ptr [edx + 0x364] 
005d73e6  push eax 
005d73e7  lea eax, [ebp - 0x24] 
005d73ea  push eax 
005d73eb  call edi 
005d73ed  push eax 
005d73ee  lea ecx, [ebp - 0x40] 
005d73f1  push ecx 
005d73f2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d73f8  add esp, 0x10 
005d73fb  push eax 
005d73fc  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d7402  push eax 
005d7403  lea edx, [ebp - 0x28] 
005d7406  push edx 
005d7407  call edi 
005d7409  lea ecx, [ebp - 0x50] 
005d740c  mov ebx, eax 
005d740e  push ecx 
005d740f  mov dword ptr [ebp - 0x48], 3 
005d7416  mov dword ptr [ebp - 0x50], 2 
005d741d  mov eax, dword ptr [ebx] 
005d741f  push ebx 
005d7420  call dword ptr [eax + 0x3c] 
005d7423  test eax, eax 
005d7425  jge 0x5d7436 
005d7427  push 0x3c 
005d7429  push 0x40c928 
005d742e  push ebx 
005d742f  push eax 
005d7430  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d7436  lea edx, [ebp - 0x28] 
005d7439  push edx 
005d743a  lea eax, [ebp - 0x24] 
005d743d  push eax 
005d743e  push 2 
005d7440  call dword ptr [0x5ea300] __vbaFreeObjList
005d7446  add esp, 0xc 
005d7449  lea ecx, [ebp - 0x50] 
005d744c  push ecx 
005d744d  lea edx, [ebp - 0x40] 
005d7450  push edx 
005d7451  push 2 
005d7453  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d7459  mov eax, dword ptr [esi] 
005d745b  add esp, 0xc 
005d745e  push 0 
005d7460  push 0xe 
005d7462  push esi 
005d7463  call dword ptr [eax + 0x35c] 
005d7469  push eax 
005d746a  lea ecx, [ebp - 0x24] 
005d746d  push ecx 
005d746e  call edi 
005d7470  mov ebx, dword ptr [0x5ea3e4] 
005d7476  push eax 
005d7477  lea edx, [ebp - 0x40] 
005d747a  push edx 
005d747b  call ebx 
005d747d  mov eax, dword ptr [esi] 
005d747f  add esp, 0x10 
005d7482  push 0x40c928 
005d7487  push 0 
005d7489  push 4 
005d748b  push esi 
005d748c  call dword ptr [eax + 0x364] 
005d7492  push eax 
005d7493  lea ecx, [ebp - 0x28] 
005d7496  push ecx 
005d7497  call edi 
005d7499  push eax 
005d749a  lea edx, [ebp - 0x50] 
005d749d  push edx 
005d749e  call ebx 
005d74a0  add esp, 0x10 
005d74a3  push eax 
005d74a4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d74aa  push eax 
005d74ab  lea eax, [ebp - 0x2c] 
005d74ae  push eax 
005d74af  call edi 
005d74b1  push 0x41138c 
005d74b6  lea ecx, [ebp - 0x40] 
005d74b9  push ecx 
005d74ba  mov ebx, eax 
005d74bc  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d74c2  mov dword ptr [ebp - 0x78], eax 
005d74c5  lea eax, [ebp - 0x30] 
005d74c8  push eax 
005d74c9  lea ecx, [ebp - 0x80] 
005d74cc  push ecx 
005d74cd  lea eax, [ebp - 0x70] 
005d74d0  push eax 
005d74d1  lea ecx, [ebp - 0x60] 
005d74d4  push ecx 
005d74d5  mov dword ptr [ebp - 0x80], 9 
005d74dc  mov dword ptr [ebp - 0x68], 0x80020004 
005d74e3  mov dword ptr [ebp - 0x70], 0xa 
005d74ea  mov dword ptr [ebp - 0x58], 3 
005d74f1  mov dword ptr [ebp - 0x60], 2 
005d74f8  mov edx, dword ptr [ebx] 
005d74fa  push ebx 
005d74fb  call dword ptr [edx + 0x2c] 
005d74fe  test eax, eax 
005d7500  jge 0x5d7511 
005d7502  push 0x2c 
005d7504  push 0x40c928 
005d7509  push ebx 
005d750a  push eax 
005d750b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d7511  mov eax, dword ptr [ebp - 0x30] 
005d7514  push eax 
005d7515  lea edx, [ebp - 0x20] 
005d7518  push edx 
005d7519  mov dword ptr [ebp - 0x30], 0 
005d7520  call dword ptr [0x5ea478] __vbaVarSetObj
005d7526  lea eax, [ebp - 0x2c] 
005d7529  push eax 
005d752a  lea ecx, [ebp - 0x28] 
005d752d  push ecx 
005d752e  lea edx, [ebp - 0x24] 
005d7531  push edx 
005d7532  push 3 
005d7534  call dword ptr [0x5ea300] __vbaFreeObjList
005d753a  add esp, 0x10 
005d753d  lea eax, [ebp - 0x80] 
005d7540  push eax 
005d7541  lea ecx, [ebp - 0x70] 
005d7544  push ecx 
005d7545  lea edx, [ebp - 0x60] 
005d7548  push edx 
005d7549  lea eax, [ebp - 0x50] 
005d754c  push eax 
005d754d  lea ecx, [ebp - 0x40] 
005d7550  push ecx 
005d7551  push 5 
005d7553  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d7559  mov edx, dword ptr [esi] 
005d755b  add esp, 0x18 
005d755e  push esi 
005d755f  call dword ptr [edx + 0x308] 
005d7565  push eax 
005d7566  lea eax, [ebp - 0x2c] 
005d7569  push eax 
005d756a  call edi 
005d756c  push 0x41138c 
005d7571  mov dword ptr [ebp - 0xb8], eax 
005d7577  mov edx, 2 
005d757c  mov dword ptr [ebp - 0xa0], edx 
005d7582  mov dword ptr [ebp - 0x90], edx 
005d7588  sub esp, 0x10 
005d758b  mov ecx, 1 
005d7590  mov dword ptr [ebp - 0x88], ecx 
005d7596  mov dword ptr [ebp - 0x98], 3 
005d75a0  mov ebx, dword ptr [eax] 
005d75a2  mov eax, esp 
005d75a4  mov dword ptr [eax], edx 
005d75a6  mov edx, dword ptr [ebp - 0x8c] 
005d75ac  mov dword ptr [eax + 4], edx 
005d75af  mov dword ptr [eax + 8], ecx 
005d75b2  mov ecx, dword ptr [ebp - 0x84] 
005d75b8  mov dword ptr [eax + 0xc], ecx 
005d75bb  mov eax, dword ptr [ebp - 0xa0] 
005d75c1  mov ecx, dword ptr [ebp - 0x9c] 
005d75c7  sub esp, 0x10 
005d75ca  mov edx, esp 
005d75cc  mov dword ptr [edx], eax 
005d75ce  mov eax, dword ptr [ebp - 0x98] 
005d75d4  mov dword ptr [edx + 4], ecx 
005d75d7  mov ecx, dword ptr [ebp - 0x94] 
005d75dd  push 2 
005d75df  mov dword ptr [edx + 8], eax 
005d75e2  push 6 
005d75e4  mov dword ptr [edx + 0xc], ecx 
005d75e7  mov edx, dword ptr [esi] 
005d75e9  push esi 
005d75ea  call dword ptr [edx + 0x364] 
005d75f0  push eax 
005d75f1  lea eax, [ebp - 0x24] 
005d75f4  push eax 
005d75f5  call edi 
005d75f7  push eax 
005d75f8  lea ecx, [ebp - 0x40] 
005d75fb  push ecx 
005d75fc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d7602  add esp, 0x30 
005d7605  push eax 
005d7606  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d760c  push eax 
005d760d  lea edx, [ebp - 0x28] 
005d7610  push edx 
005d7611  call edi 
005d7613  mov edi, dword ptr [ebp - 0xb8] 
005d7619  push eax 
005d761a  push edi 
005d761b  call dword ptr [ebx + 0x64] 
005d761e  test eax, eax 
005d7620  jge 0x5d7631 
005d7622  push 0x64 
005d7624  push 0x40d8e0 
005d7629  push edi 
005d762a  push eax 
005d762b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d7631  lea eax, [ebp - 0x2c] 
005d7634  push eax 
005d7635  lea ecx, [ebp - 0x28] 
005d7638  push ecx 
005d7639  lea edx, [ebp - 0x24] 
005d763c  push edx 
005d763d  push 3 
005d763f  call dword ptr [0x5ea300] __vbaFreeObjList
005d7645  add esp, 0x10 
005d7648  lea ecx, [ebp - 0x40] 
005d764b  call dword ptr [0x5ea2d8] __vbaFreeVar
005d7651  mov ebx, dword ptr [0x5ea2a8] 
005d7657  mov eax, 2 
005d765c  mov dword ptr [ebp - 0xb0], eax 
005d7662  mov dword ptr [ebp - 0x90], eax 
005d7668  lea eax, [esi + 0xec] 
005d766e  push eax 
005d766f  lea eax, [ebp - 0xb0] 
005d7675  push eax 
005d7676  push 0x5e00bc 
005d767b  lea ecx, [ebp - 0x90] 
005d7681  push ecx 
005d7682  lea edx, [ebp - 0x40] 
005d7685  push edx 
005d7686  mov dword ptr [ebp - 0xa8], 0xfffffe70 
005d7690  mov dword ptr [ebp - 0x88], 0x32 
005d769a  mov dword ptr [ebp - 0x98], 0x33333333 
005d76a4  mov dword ptr [ebp - 0x94], 0x3fe33333 
005d76ae  mov dword ptr [ebp - 0xa0], 5 
005d76b8  call ebx 
005d76ba  mov edi, dword ptr [0x5ea414] 
005d76c0  push eax 
005d76c1  lea eax, [ebp - 0xa0] 
005d76c7  push eax 
005d76c8  lea ecx, [ebp - 0x50] 
005d76cb  push ecx 
005d76cc  call edi 
005d76ce  push eax 
005d76cf  lea edx, [ebp - 0x60] 
005d76d2  push edx 
005d76d3  call ebx 
005d76d5  push eax 
005d76d6  lea eax, [ebp - 0x70] 
005d76d9  push eax 
005d76da  call edi 
005d76dc  mov ebx, dword ptr [0x5ea2cc] 
005d76e2  mov edx, eax 
005d76e4  lea ecx, [esi + 0x148] 
005d76ea  call ebx 
005d76ec  mov ecx, dword ptr [esi + 0xfc] 
005d76f2  lea edx, [ebp - 0x90] 
005d76f8  push edx 
005d76f9  push 0x5e00bc 
005d76fe  lea eax, [ebp - 0x40] 
005d7701  push eax 
005d7702  mov dword ptr [ebp - 0x88], ecx 
005d7708  mov dword ptr [ebp - 0x90], 3 
005d7712  mov dword ptr [ebp - 0x98], 0xffffffff 
005d771c  mov dword ptr [ebp - 0xa0], 2 
005d7726  call edi 
005d7728  push eax 
005d7729  lea ecx, [ebp - 0xa0] 
005d772f  push ecx 
005d7730  lea edx, [ebp - 0x50] 
005d7733  push edx 
005d7734  call edi 
005d7736  mov edx, eax 
005d7738  lea ecx, [esi + 0x178] 
005d773e  call ebx 
005d7740  wait  
005d7741  push 0x5d778d 
005d7746  jmp 0x5d7783 
005d7748  lea eax, [ebp - 0x30] 
005d774b  push eax 
005d774c  lea ecx, [ebp - 0x2c] 
005d774f  push ecx 
005d7750  lea edx, [ebp - 0x28] 
005d7753  push edx 
005d7754  lea eax, [ebp - 0x24] 
005d7757  push eax 
005d7758  push 4 
005d775a  call dword ptr [0x5ea300] __vbaFreeObjList
005d7760  add esp, 0x14 
005d7763  lea ecx, [ebp - 0x80] 
005d7766  push ecx 
005d7767  lea edx, [ebp - 0x70] 
005d776a  push edx 
005d776b  lea eax, [ebp - 0x60] 
005d776e  push eax 
005d776f  lea ecx, [ebp - 0x50] 
005d7772  push ecx 
005d7773  lea edx, [ebp - 0x40] 
005d7776  push edx 
005d7777  push 5 
005d7779  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d777f  add esp, 0x18 
005d7782  ret  
005d7783  lea ecx, [ebp - 0x20] 
005d7786  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005d778c  ret  
005d778d  mov ecx, dword ptr [ebp - 0x10] 
005d7790  pop edi 
005d7791  pop esi 
005d7792  xor eax, eax 
005d7794  mov dword ptr fs:[0], ecx 
005d779b  pop ebx 
005d779c  mov esp, ebp 
005d779e  pop ebp 
005d779f  ret 4 
005d77a2  jmp 0x40237c 
005d77a7  nop  
005d77a8  nop  
005d77a9  nop  
005d77aa  nop  
005d77ab  nop  
005d77ac  nop  
005d77ad  nop  
005d77ae  nop  
005d77af  nop  
