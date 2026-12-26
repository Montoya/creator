005d31c0  push ebp 
005d31c1  mov ebp, esp 
005d31c3  sub esp, 0xc 
005d31c6  push 0x402376 
005d31cb  mov eax, dword ptr fs:[0] 
005d31d1  push eax 
005d31d2  mov dword ptr fs:[0], esp 
005d31d9  sub esp, 0x84 
005d31df  push ebx 
005d31e0  push esi 
005d31e1  mov esi, dword ptr [ebp + 8] 
005d31e4  push edi 
005d31e5  mov eax, esi 
005d31e7  and esi, 0xfffffffe 
005d31ea  mov ecx, dword ptr [esi] 
005d31ec  mov dword ptr [ebp - 0xc], esp 
005d31ef  and eax, 1 
005d31f2  mov dword ptr [ebp - 8], 0x402158 
005d31f9  push esi 
005d31fa  mov dword ptr [ebp - 4], eax 
005d31fd  mov dword ptr [ebp + 8], esi 
005d3200  call dword ptr [ecx + 4] 
005d3203  mov edx, dword ptr [esi] 
005d3205  xor ebx, ebx 
005d3207  push esi 
005d3208  mov dword ptr [ebp - 0x18], ebx 
005d320b  mov dword ptr [ebp - 0x1c], ebx 
005d320e  mov dword ptr [ebp - 0x20], ebx 
005d3211  mov dword ptr [ebp - 0x24], ebx 
005d3214  mov dword ptr [ebp - 0x28], ebx 
005d3217  mov dword ptr [ebp - 0x2c], ebx 
005d321a  mov dword ptr [ebp - 0x30], ebx 
005d321d  mov dword ptr [ebp - 0x34], ebx 
005d3220  mov dword ptr [ebp - 0x44], ebx 
005d3223  mov dword ptr [ebp - 0x54], ebx 
005d3226  mov dword ptr [ebp - 0x64], ebx 
005d3229  call dword ptr [edx + 0x314] 
005d322f  mov edi, dword ptr [0x5ea358] 
005d3235  push eax 
005d3236  lea eax, [ebp - 0x24] 
005d3239  push eax 
005d323a  call edi 
005d323c  mov ecx, dword ptr [esi] 
005d323e  push esi 
005d323f  mov dword ptr [ebp - 0x70], eax 
005d3242  call dword ptr [ecx + 0x314] 
005d3248  push eax 
005d3249  lea edx, [ebp - 0x20] 
005d324c  push edx 
005d324d  call edi 
005d324f  mov ecx, dword ptr [eax] 
005d3251  lea edx, [ebp - 0x18] 
005d3254  push edx 
005d3255  push eax 
005d3256  mov dword ptr [ebp - 0x68], eax 
005d3259  call dword ptr [ecx + 0x70] 
005d325c  cmp eax, ebx 
005d325e  jge 0x5d3272 
005d3260  mov ecx, dword ptr [ebp - 0x68] 
005d3263  push 0x70 
005d3265  push 0x40e0fc 
005d326a  push ecx 
005d326b  push eax 
005d326c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d3272  mov eax, dword ptr [ebp - 0x18] 
005d3275  mov edx, dword ptr [ebp - 0x70] 
005d3278  mov ebx, dword ptr [edx] 
005d327a  push eax 
005d327b  call dword ptr [0x5ea518] rtcR8ValFromBstr
005d3281  fsub qword ptr [0x402070] 
005d3287  sub esp, 8 
005d328a  fnstsw ax 
005d328c  test al, 0xd 
005d328e  jne 0x5d37af 
005d3294  fstp qword ptr [esp] 
005d3297  call dword ptr [0x5ea3ec] __vbaStrR8
005d329d  mov edx, eax 
005d329f  lea ecx, [ebp - 0x1c] 
005d32a2  call dword ptr [0x5ea4e8] __vbaStrMove
005d32a8  mov dword ptr [ebp - 0x90], ebx 
005d32ae  mov ebx, dword ptr [ebp - 0x70] 
005d32b1  mov ecx, dword ptr [ebp - 0x90] 
005d32b7  push eax 
005d32b8  push ebx 
005d32b9  call dword ptr [ecx + 0x74] 
005d32bc  test eax, eax 
005d32be  jge 0x5d32cf 
005d32c0  push 0x74 
005d32c2  push 0x40e0fc 
005d32c7  push ebx 
005d32c8  push eax 
005d32c9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d32cf  lea edx, [ebp - 0x1c] 
005d32d2  push edx 
005d32d3  lea eax, [ebp - 0x18] 
005d32d6  push eax 
005d32d7  push 2 
005d32d9  call dword ptr [0x5ea484] __vbaFreeStrList
005d32df  add esp, 0xc 
005d32e2  lea ecx, [ebp - 0x24] 
005d32e5  push ecx 
005d32e6  lea edx, [ebp - 0x20] 
005d32e9  push edx 
005d32ea  push 2 
005d32ec  call dword ptr [0x5ea300] __vbaFreeObjList
005d32f2  add esp, 0xc 
005d32f5  lea ebx, [esi + 0x64] 
005d32f8  push ebx 
005d32f9  lea eax, [ebp - 0x54] 
005d32fc  push eax 
005d32fd  mov dword ptr [ebp - 0x4c], 0xffffffff 
005d3304  mov dword ptr [ebp - 0x54], 0x800b 
005d330b  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d3311  test ax, ax 
005d3314  je 0x5d34a0 
005d331a  mov eax, dword ptr [0x5e0588] 
005d331f  test eax, eax 
005d3321  mov dword ptr [ebp - 0x4c], 6 
005d3328  mov dword ptr [ebp - 0x54], 2 
005d332f  mov ebx, 9 
005d3334  jne 0x5d334b 
005d3336  push 0x5e0588 
005d333b  push 0x4090f8 
005d3340  call dword ptr [0x5ea460] __vbaNew2
005d3346  mov eax, dword ptr [0x5e0588] 
005d334b  mov edx, dword ptr [ebp - 0x54] 
005d334e  sub esp, 0x10 
005d3351  mov ecx, esp 
005d3353  mov dword ptr [ecx], edx 
005d3355  mov edx, dword ptr [ebp - 0x50] 
005d3358  mov dword ptr [ecx + 4], edx 
005d335b  mov edx, dword ptr [ebp - 0x4c] 
005d335e  mov dword ptr [ecx + 8], edx 
005d3361  mov edx, dword ptr [ebp - 0x48] 
005d3364  mov dword ptr [ecx + 0xc], edx 
005d3367  sub esp, 0x10 
005d336a  mov edx, esp 
005d336c  mov ecx, 2 
005d3371  mov dword ptr [edx], ecx 
005d3373  mov ecx, dword ptr [ebp - 0x60] 
005d3376  mov dword ptr [edx + 4], ecx 
005d3379  mov ecx, dword ptr [ebp - 0x58] 
005d337c  push 2 
005d337e  mov dword ptr [edx + 8], ebx 
005d3381  push 5 
005d3383  mov dword ptr [edx + 0xc], ecx 
005d3386  mov edx, dword ptr [eax] 
005d3388  push eax 
005d3389  call dword ptr [edx + 0x34c] 
005d338f  push eax 
005d3390  lea eax, [ebp - 0x20] 
005d3393  push eax 
005d3394  call edi 
005d3396  push eax 
005d3397  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d339d  add esp, 0x2c 
005d33a0  lea ecx, [ebp - 0x20] 
005d33a3  call dword ptr [0x5ea514] __vbaFreeObj
005d33a9  mov ax, word ptr [esi + 0xc8] 
005d33b0  lea ebx, [esi + 0xc8] 
005d33b6  add ax, 1 
005d33ba  jo 0x5d37b4 
005d33c0  cmp ax, 0x11 
005d33c4  mov word ptr [ebx], ax 
005d33c7  jne 0x5d33ce 
005d33c9  mov word ptr [ebx], 1 
005d33ce  mov ecx, dword ptr [esi] 
005d33d0  push esi 
005d33d1  call dword ptr [ecx + 0x330] 
005d33d7  push eax 
005d33d8  lea edx, [ebp - 0x34] 
005d33db  push edx 
005d33dc  call edi 
005d33de  push 0x40c928 
005d33e3  push 0 
005d33e5  push 4 
005d33e7  mov dword ptr [ebp - 0x78], eax 
005d33ea  mov eax, dword ptr [esi] 
005d33ec  push esi 
005d33ed  call dword ptr [eax + 0x36c] 
005d33f3  push eax 
005d33f4  lea ecx, [ebp - 0x20] 
005d33f7  push ecx 
005d33f8  call edi 
005d33fa  push eax 
005d33fb  lea edx, [ebp - 0x44] 
005d33fe  push edx 
005d33ff  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d3405  add esp, 0x10 
005d3408  push eax 
005d3409  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d340f  push eax 
005d3410  lea eax, [ebp - 0x24] 
005d3413  push eax 
005d3414  call edi 
005d3416  lea edx, [ebp - 0x28] 
005d3419  push edx 
005d341a  lea edx, [ebp - 0x54] 
005d341d  push edx 
005d341e  mov dword ptr [ebp - 0x4c], ebx 
005d3421  mov dword ptr [ebp - 0x54], 0x4002 
005d3428  mov ecx, dword ptr [eax] 
005d342a  push eax 
005d342b  mov dword ptr [ebp - 0x68], eax 
005d342e  call dword ptr [ecx + 0x24] 
005d3431  test eax, eax 
005d3433  jge 0x5d3447 
005d3435  mov ecx, dword ptr [ebp - 0x68] 
005d3438  push 0x24 
005d343a  push 0x40c928 
005d343f  push ecx 
005d3440  push eax 
005d3441  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d3447  mov eax, dword ptr [ebp - 0x28] 
005d344a  mov edx, dword ptr [eax] 
005d344c  lea ecx, [ebp - 0x2c] 
005d344f  push ecx 
005d3450  push eax 
005d3451  mov ebx, eax 
005d3453  call dword ptr [edx + 0x34] 
005d3456  test eax, eax 
005d3458  jge 0x5d3469 
005d345a  push 0x34 
005d345c  push 0x40c970 
005d3461  push ebx 
005d3462  push eax 
005d3463  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d3469  mov eax, dword ptr [ebp - 0x2c] 
005d346c  mov edx, dword ptr [ebp - 0x78] 
005d346f  push eax 
005d3470  lea eax, [ebp - 0x30] 
005d3473  mov dword ptr [ebp - 0x2c], 0 
005d347a  mov ebx, dword ptr [edx] 
005d347c  push eax 
005d347d  call edi 
005d347f  mov dword ptr [ebp - 0x94], ebx 
005d3485  mov ebx, dword ptr [ebp - 0x78] 
005d3488  mov ecx, dword ptr [ebp - 0x94] 
005d348e  push eax 
005d348f  push ebx 
005d3490  call dword ptr [ecx + 0x64] 
005d3493  test eax, eax 
005d3495  jge 0x5d364d 
005d349b  jmp 0x5d363e 
005d34a0  push ebx 
005d34a1  lea ecx, [ebp - 0x54] 
005d34a4  push ecx 
005d34a5  mov dword ptr [ebp - 0x4c], 0 
005d34ac  mov dword ptr [ebp - 0x54], 0x800b 
005d34b3  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d34b9  test ax, ax 
005d34bc  je 0x5d3675 
005d34c2  mov eax, dword ptr [0x5e0588] 
005d34c7  test eax, eax 
005d34c9  mov dword ptr [ebp - 0x4c], 6 
005d34d0  mov dword ptr [ebp - 0x54], 2 
005d34d7  mov ebx, 8 
005d34dc  jne 0x5d34f3 
005d34de  push 0x5e0588 
005d34e3  push 0x4090f8 
005d34e8  call dword ptr [0x5ea460] __vbaNew2
005d34ee  mov eax, dword ptr [0x5e0588] 
005d34f3  mov ecx, dword ptr [ebp - 0x54] 
005d34f6  sub esp, 0x10 
005d34f9  mov edx, esp 
005d34fb  mov dword ptr [edx], ecx 
005d34fd  mov ecx, dword ptr [ebp - 0x50] 
005d3500  mov dword ptr [edx + 4], ecx 
005d3503  mov ecx, dword ptr [ebp - 0x4c] 
005d3506  mov dword ptr [edx + 8], ecx 
005d3509  mov ecx, dword ptr [ebp - 0x48] 
005d350c  mov dword ptr [edx + 0xc], ecx 
005d350f  sub esp, 0x10 
005d3512  mov edx, esp 
005d3514  mov ecx, 2 
005d3519  mov dword ptr [edx], ecx 
005d351b  mov ecx, dword ptr [ebp - 0x60] 
005d351e  mov dword ptr [edx + 4], ecx 
005d3521  mov ecx, dword ptr [ebp - 0x58] 
005d3524  push 2 
005d3526  mov dword ptr [edx + 8], ebx 
005d3529  push 5 
005d352b  mov dword ptr [edx + 0xc], ecx 
005d352e  mov edx, dword ptr [eax] 
005d3530  push eax 
005d3531  call dword ptr [edx + 0x34c] 
005d3537  push eax 
005d3538  lea eax, [ebp - 0x20] 
005d353b  push eax 
005d353c  call edi 
005d353e  push eax 
005d353f  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d3545  add esp, 0x2c 
005d3548  lea ecx, [ebp - 0x20] 
005d354b  call dword ptr [0x5ea514] __vbaFreeObj
005d3551  mov ax, word ptr [esi + 0xc8] 
005d3558  lea ebx, [esi + 0xc8] 
005d355e  sub ax, 1 
005d3562  jo 0x5d37b4 
005d3568  test ax, ax 
005d356b  mov word ptr [ebx], ax 
005d356e  jne 0x5d3575 
005d3570  mov word ptr [ebx], 0x10 
005d3575  mov ecx, dword ptr [esi] 
005d3577  push esi 
005d3578  call dword ptr [ecx + 0x330] 
005d357e  push eax 
005d357f  lea edx, [ebp - 0x34] 
005d3582  push edx 
005d3583  call edi 
005d3585  push 0x40c928 
005d358a  push 0 
005d358c  push 4 
005d358e  mov dword ptr [ebp - 0x78], eax 
005d3591  mov eax, dword ptr [esi] 
005d3593  push esi 
005d3594  call dword ptr [eax + 0x36c] 
005d359a  push eax 
005d359b  lea ecx, [ebp - 0x20] 
005d359e  push ecx 
005d359f  call edi 
005d35a1  push eax 
005d35a2  lea edx, [ebp - 0x44] 
005d35a5  push edx 
005d35a6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d35ac  add esp, 0x10 
005d35af  push eax 
005d35b0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d35b6  push eax 
005d35b7  lea eax, [ebp - 0x24] 
005d35ba  push eax 
005d35bb  call edi 
005d35bd  lea edx, [ebp - 0x28] 
005d35c0  push edx 
005d35c1  lea edx, [ebp - 0x54] 
005d35c4  push edx 
005d35c5  mov dword ptr [ebp - 0x4c], ebx 
005d35c8  mov dword ptr [ebp - 0x54], 0x4002 
005d35cf  mov ecx, dword ptr [eax] 
005d35d1  push eax 
005d35d2  mov dword ptr [ebp - 0x68], eax 
005d35d5  call dword ptr [ecx + 0x24] 
005d35d8  test eax, eax 
005d35da  jge 0x5d35ee 
005d35dc  mov ecx, dword ptr [ebp - 0x68] 
005d35df  push 0x24 
005d35e1  push 0x40c928 
005d35e6  push ecx 
005d35e7  push eax 
005d35e8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d35ee  mov eax, dword ptr [ebp - 0x28] 
005d35f1  mov edx, dword ptr [eax] 
005d35f3  lea ecx, [ebp - 0x2c] 
005d35f6  push ecx 
005d35f7  push eax 
005d35f8  mov ebx, eax 
005d35fa  call dword ptr [edx + 0x34] 
005d35fd  test eax, eax 
005d35ff  jge 0x5d3610 
005d3601  push 0x34 
005d3603  push 0x40c970 
005d3608  push ebx 
005d3609  push eax 
005d360a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d3610  mov eax, dword ptr [ebp - 0x2c] 
005d3613  mov edx, dword ptr [ebp - 0x78] 
005d3616  push eax 
005d3617  lea eax, [ebp - 0x30] 
005d361a  mov dword ptr [ebp - 0x2c], 0 
005d3621  mov ebx, dword ptr [edx] 
005d3623  push eax 
005d3624  call edi 
005d3626  mov dword ptr [ebp - 0x98], ebx 
005d362c  mov ebx, dword ptr [ebp - 0x78] 
005d362f  mov ecx, dword ptr [ebp - 0x98] 
005d3635  push eax 
005d3636  push ebx 
005d3637  call dword ptr [ecx + 0x64] 
005d363a  test eax, eax 
005d363c  jge 0x5d364d 
005d363e  push 0x64 
005d3640  push 0x40d8e0 
005d3645  push ebx 
005d3646  push eax 
005d3647  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d364d  lea edx, [ebp - 0x34] 
005d3650  push edx 
005d3651  lea eax, [ebp - 0x30] 
005d3654  push eax 
005d3655  lea ecx, [ebp - 0x28] 
005d3658  push ecx 
005d3659  lea edx, [ebp - 0x24] 
005d365c  push edx 
005d365d  lea eax, [ebp - 0x20] 
005d3660  push eax 
005d3661  push 5 
005d3663  call dword ptr [0x5ea300] __vbaFreeObjList
005d3669  add esp, 0x18 
005d366c  lea ecx, [ebp - 0x44] 
005d366f  call dword ptr [0x5ea2d8] __vbaFreeVar
005d3675  mov ecx, dword ptr [esi] 
005d3677  push esi 
005d3678  call dword ptr [ecx + 0x314] 
005d367e  push eax 
005d367f  lea edx, [ebp - 0x20] 
005d3682  push edx 
005d3683  call edi 
005d3685  lea ecx, [ebp - 0x18] 
005d3688  mov ebx, eax 
005d368a  mov eax, dword ptr [ebx] 
005d368c  push ecx 
005d368d  push ebx 
005d368e  call dword ptr [eax + 0x70] 
005d3691  test eax, eax 
005d3693  jge 0x5d36a4 
005d3695  push 0x70 
005d3697  push 0x40e0fc 
005d369c  push ebx 
005d369d  push eax 
005d369e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d36a4  mov edx, dword ptr [ebp - 0x18] 
005d36a7  push edx 
005d36a8  push 0x410c94 
005d36ad  call dword ptr [0x5ea3bc] __vbaStrCmp
005d36b3  mov ebx, eax 
005d36b5  neg ebx 
005d36b7  sbb ebx, ebx 
005d36b9  inc ebx 
005d36ba  lea ecx, [ebp - 0x18] 
005d36bd  neg ebx 
005d36bf  call dword ptr [0x5ea510] __vbaFreeStr
005d36c5  lea ecx, [ebp - 0x20] 
005d36c8  call dword ptr [0x5ea514] __vbaFreeObj
005d36ce  test bx, bx 
005d36d1  je 0x5d3740 
005d36d3  mov eax, dword ptr [esi] 
005d36d5  push esi 
005d36d6  call dword ptr [eax + 0x314] 
005d36dc  push eax 
005d36dd  lea ecx, [ebp - 0x20] 
005d36e0  push ecx 
005d36e1  call edi 
005d36e3  mov ebx, eax 
005d36e5  mov edx, dword ptr [ebx] 
005d36e7  push 0x40ebe0 
005d36ec  push ebx 
005d36ed  call dword ptr [edx + 0x74] 
005d36f0  test eax, eax 
005d36f2  jge 0x5d3703 
005d36f4  push 0x74 
005d36f6  push 0x40e0fc 
005d36fb  push ebx 
005d36fc  push eax 
005d36fd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d3703  mov ebx, dword ptr [0x5ea514] 
005d3709  lea ecx, [ebp - 0x20] 
005d370c  call ebx 
005d370e  mov eax, dword ptr [esi] 
005d3710  push esi 
005d3711  call dword ptr [eax + 0x314] 
005d3717  push eax 
005d3718  lea ecx, [ebp - 0x20] 
005d371b  push ecx 
005d371c  call edi 
005d371e  mov esi, eax 
005d3720  mov edx, dword ptr [esi] 
005d3722  push 0 
005d3724  push esi 
005d3725  call dword ptr [edx + 0x5c] 
005d3728  test eax, eax 
005d372a  jge 0x5d373b 
005d372c  push 0x5c 
005d372e  push 0x40e0fc 
005d3733  push esi 
005d3734  push eax 
005d3735  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d373b  lea ecx, [ebp - 0x20] 
005d373e  call ebx 
005d3740  mov dword ptr [ebp - 4], 0 
005d3747  wait  
005d3748  push 0x5d3790 
005d374d  jmp 0x5d378f 
005d374f  lea eax, [ebp - 0x1c] 
005d3752  push eax 
005d3753  lea ecx, [ebp - 0x18] 
005d3756  push ecx 
005d3757  push 2 
005d3759  call dword ptr [0x5ea484] __vbaFreeStrList
005d375f  add esp, 0xc 
005d3762  lea edx, [ebp - 0x34] 
005d3765  push edx 
005d3766  lea eax, [ebp - 0x30] 
005d3769  push eax 
005d376a  lea ecx, [ebp - 0x2c] 
005d376d  push ecx 
005d376e  lea edx, [ebp - 0x28] 
005d3771  push edx 
005d3772  lea eax, [ebp - 0x24] 
005d3775  push eax 
005d3776  lea ecx, [ebp - 0x20] 
005d3779  push ecx 
005d377a  push 6 
005d377c  call dword ptr [0x5ea300] __vbaFreeObjList
005d3782  add esp, 0x1c 
005d3785  lea ecx, [ebp - 0x44] 
005d3788  call dword ptr [0x5ea2d8] __vbaFreeVar
005d378e  ret  
005d378f  ret  
005d3790  mov eax, dword ptr [ebp + 8] 
005d3793  mov edx, dword ptr [eax] 
005d3795  push eax 
005d3796  call dword ptr [edx + 8] 
005d3799  mov ecx, dword ptr [ebp - 0x14] 
005d379c  mov eax, dword ptr [ebp - 4] 
005d379f  pop edi 
005d37a0  pop esi 
005d37a1  mov dword ptr fs:[0], ecx 
005d37a8  pop ebx 
005d37a9  mov esp, ebp 
005d37ab  pop ebp 
005d37ac  ret 4 
005d37af  jmp 0x40237c 
005d37b4  call dword ptr [0x5ea458] __vbaErrorOverflow
005d37ba  nop  
005d37bb  nop  
005d37bc  nop  
005d37bd  nop  
005d37be  nop  
005d37bf  nop  
