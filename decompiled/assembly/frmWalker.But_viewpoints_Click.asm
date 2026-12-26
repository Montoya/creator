005a2ee0  push ebp 
005a2ee1  mov ebp, esp 
005a2ee3  sub esp, 0xc 
005a2ee6  push 0x402376 
005a2eeb  mov eax, dword ptr fs:[0] 
005a2ef1  push eax 
005a2ef2  mov dword ptr fs:[0], esp 
005a2ef9  sub esp, 0xd8 
005a2eff  push ebx 
005a2f00  push esi 
005a2f01  mov esi, dword ptr [ebp + 8] 
005a2f04  push edi 
005a2f05  mov eax, esi 
005a2f07  and esi, 0xfffffffe 
005a2f0a  mov ecx, dword ptr [esi] 
005a2f0c  mov dword ptr [ebp - 0xc], esp 
005a2f0f  and eax, 1 
005a2f12  mov dword ptr [ebp - 8], 0x401c98 
005a2f19  push esi 
005a2f1a  mov dword ptr [ebp - 4], eax 
005a2f1d  mov dword ptr [ebp + 8], esi 
005a2f20  call dword ptr [ecx + 4] 
005a2f23  xor edi, edi 
005a2f25  push 0x5e017c 
005a2f2a  lea edx, [ebp - 0x64] 
005a2f2d  mov dword ptr [ebp - 0x64], edi 
005a2f30  push edx 
005a2f31  mov dword ptr [ebp - 0x18], edi 
005a2f34  mov dword ptr [ebp - 0x1c], edi 
005a2f37  mov dword ptr [ebp - 0x20], edi 
005a2f3a  mov dword ptr [ebp - 0x24], edi 
005a2f3d  mov dword ptr [ebp - 0x28], edi 
005a2f40  mov dword ptr [ebp - 0x2c], edi 
005a2f43  mov dword ptr [ebp - 0x30], edi 
005a2f46  mov dword ptr [ebp - 0x34], edi 
005a2f49  mov dword ptr [ebp - 0x44], edi 
005a2f4c  mov dword ptr [ebp - 0x54], edi 
005a2f4f  mov dword ptr [ebp - 0x74], edi 
005a2f52  mov dword ptr [ebp - 0x84], edi 
005a2f58  mov dword ptr [ebp - 0x5c], 1 
005a2f5f  mov dword ptr [ebp - 0x64], 0x8002 
005a2f66  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a2f6c  test ax, ax 
005a2f6f  je 0x5a2ff0 
005a2f71  mov ebx, dword ptr [ebp + 0xc] 
005a2f74  cmp word ptr [ebx], di 
005a2f77  jne 0x5a2f9f 
005a2f79  mov esi, dword ptr [0x5ea474] 
005a2f7f  mov edx, 0x4113e4 
005a2f84  lea ecx, [ebp - 0x18] 
005a2f87  call esi 
005a2f89  lea eax, [ebp - 0x18] 
005a2f8c  push eax 
005a2f8d  call 0x5b0550 
005a2f92  mov edi, dword ptr [0x5ea510] 
005a2f98  lea ecx, [ebp - 0x18] 
005a2f9b  call edi 
005a2f9d  jmp 0x5a2fab 
005a2f9f  mov esi, dword ptr [0x5ea474] 
005a2fa5  mov edi, dword ptr [0x5ea510] 
005a2fab  cmp word ptr [ebx], 1 
005a2faf  jne 0x5a2fc9 
005a2fb1  mov edx, 0x4113f4 
005a2fb6  lea ecx, [ebp - 0x18] 
005a2fb9  call esi 
005a2fbb  lea ecx, [ebp - 0x18] 
005a2fbe  push ecx 
005a2fbf  call 0x5b0550 
005a2fc4  lea ecx, [ebp - 0x18] 
005a2fc7  call edi 
005a2fc9  cmp word ptr [ebx], 2 
005a2fcd  jne 0x5a3af1 
005a2fd3  mov edx, 0x411404 
005a2fd8  lea ecx, [ebp - 0x18] 
005a2fdb  call esi 
005a2fdd  lea edx, [ebp - 0x18] 
005a2fe0  push edx 
005a2fe1  call 0x5b0550 
005a2fe6  lea ecx, [ebp - 0x18] 
005a2fe9  call edi 
005a2feb  jmp 0x5a3af1 
005a2ff0  cmp dword ptr [0x5e0574], edi 
005a2ff6  jne 0x5a3008 
005a2ff8  push 0x5e0574 
005a2ffd  push 0x402f1c 
005a3002  call dword ptr [0x5ea460] __vbaNew2
005a3008  mov ebx, dword ptr [0x5e0574] 
005a300e  mov edx, 0x5e0438 
005a3013  lea ecx, [ebp - 0x44] 
005a3016  call dword ptr [0x5ea4d0] __vbaVarCopy
005a301c  mov eax, dword ptr [ebx] 
005a301e  lea ecx, [ebp - 0x44] 
005a3021  push ecx 
005a3022  push ebx 
005a3023  call dword ptr [eax + 0x6fc] 
005a3029  cmp eax, edi 
005a302b  jge 0x5a303f 
005a302d  push 0x6fc 
005a3032  push 0x40cbb8 
005a3037  push ebx 
005a3038  push eax 
005a3039  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a303f  lea ecx, [ebp - 0x44] 
005a3042  call dword ptr [0x5ea2d8] __vbaFreeVar
005a3048  mov edx, dword ptr [ebp + 0xc] 
005a304b  movsx eax, word ptr [edx] 
005a304e  mov dword ptr [ebp - 0x7c], eax 
005a3051  mov eax, dword ptr [0x5e0588] 
005a3056  test eax, eax 
005a3058  mov ebx, 8 
005a305d  mov dword ptr [ebp - 0x5c], 0x410d14 
005a3064  mov dword ptr [ebp - 0x64], ebx 
005a3067  mov edi, 0x40ff38 
005a306c  jne 0x5a3083 
005a306e  push 0x5e0588 
005a3073  push 0x4090f8 
005a3078  call dword ptr [0x5ea460] __vbaNew2
005a307e  mov eax, dword ptr [0x5e0588] 
005a3083  mov edx, dword ptr [ebp - 0x64] 
005a3086  sub esp, 0x10 
005a3089  mov ecx, esp 
005a308b  mov dword ptr [ecx], edx 
005a308d  mov edx, dword ptr [ebp - 0x60] 
005a3090  mov dword ptr [ecx + 4], edx 
005a3093  mov edx, dword ptr [ebp - 0x5c] 
005a3096  mov dword ptr [ecx + 8], edx 
005a3099  mov edx, dword ptr [ebp - 0x58] 
005a309c  mov dword ptr [ecx + 0xc], edx 
005a309f  mov edx, dword ptr [ebp - 0x70] 
005a30a2  sub esp, 0x10 
005a30a5  mov ecx, esp 
005a30a7  mov dword ptr [ecx], ebx 
005a30a9  mov dword ptr [ecx + 4], edx 
005a30ac  mov edx, dword ptr [ebp - 0x68] 
005a30af  mov dword ptr [ecx + 8], edi 
005a30b2  mov dword ptr [ecx + 0xc], edx 
005a30b5  sub esp, 0x10 
005a30b8  mov edx, esp 
005a30ba  mov ecx, 3 
005a30bf  mov dword ptr [edx], ecx 
005a30c1  mov ecx, dword ptr [ebp - 0x80] 
005a30c4  mov dword ptr [edx + 4], ecx 
005a30c7  mov ecx, dword ptr [ebp - 0x7c] 
005a30ca  mov dword ptr [edx + 8], ecx 
005a30cd  mov ecx, dword ptr [ebp - 0x78] 
005a30d0  push 3 
005a30d2  push 0x1d 
005a30d4  mov dword ptr [edx + 0xc], ecx 
005a30d7  mov edx, dword ptr [eax] 
005a30d9  push eax 
005a30da  call dword ptr [edx + 0x34c] 
005a30e0  mov edi, dword ptr [0x5ea358] 
005a30e6  push eax 
005a30e7  lea eax, [ebp - 0x1c] 
005a30ea  push eax 
005a30eb  call edi 
005a30ed  push eax 
005a30ee  call dword ptr [0x5ea2e4] __vbaLateIdCall
005a30f4  add esp, 0x3c 
005a30f7  lea ecx, [ebp - 0x1c] 
005a30fa  call dword ptr [0x5ea514] __vbaFreeObj
005a3100  mov ecx, dword ptr [ebp + 0xc] 
005a3103  movsx eax, word ptr [ecx] 
005a3106  sub eax, 0 
005a3109  je 0x5a375e 
005a310f  dec eax 
005a3110  je 0x5a340a 
005a3116  dec eax 
005a3117  jne 0x5a3af1 
005a311d  mov edx, dword ptr [esi] 
005a311f  push esi 
005a3120  call dword ptr [edx + 0x33c] 
005a3126  push eax 
005a3127  lea eax, [ebp - 0x2c] 
005a312a  push eax 
005a312b  call edi 
005a312d  lea edx, [ebp - 0x30] 
005a3130  push edx 
005a3131  mov ebx, eax 
005a3133  mov ecx, dword ptr [ebx] 
005a3135  push 1 
005a3137  push ebx 
005a3138  call dword ptr [ecx + 0x40] 
005a313b  test eax, eax 
005a313d  jge 0x5a314e 
005a313f  push 0x40 
005a3141  push 0x40dadc 
005a3146  push ebx 
005a3147  push eax 
005a3148  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a314e  mov eax, dword ptr [ebp - 0x30] 
005a3151  mov ecx, dword ptr [esi] 
005a3153  push 0x40c928 
005a3158  push 0 
005a315a  push 4 
005a315c  push esi 
005a315d  mov dword ptr [ebp - 0xa0], eax 
005a3163  call dword ptr [ecx + 0x350] 
005a3169  push eax 
005a316a  lea edx, [ebp - 0x1c] 
005a316d  push edx 
005a316e  call edi 
005a3170  push eax 
005a3171  lea eax, [ebp - 0x44] 
005a3174  push eax 
005a3175  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a317b  add esp, 0x10 
005a317e  push eax 
005a317f  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a3185  push eax 
005a3186  lea ecx, [ebp - 0x20] 
005a3189  push ecx 
005a318a  call edi 
005a318c  mov ebx, eax 
005a318e  lea eax, [ebp - 0x24] 
005a3191  push eax 
005a3192  lea ecx, [ebp - 0x54] 
005a3195  push ecx 
005a3196  mov dword ptr [ebp - 0x4c], 1 
005a319d  mov dword ptr [ebp - 0x54], 2 
005a31a4  mov edx, dword ptr [ebx] 
005a31a6  push ebx 
005a31a7  call dword ptr [edx + 0x24] 
005a31aa  test eax, eax 
005a31ac  jge 0x5a31bd 
005a31ae  push 0x24 
005a31b0  push 0x40c928 
005a31b5  push ebx 
005a31b6  push eax 
005a31b7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a31bd  mov eax, dword ptr [ebp - 0x24] 
005a31c0  mov edx, dword ptr [eax] 
005a31c2  lea ecx, [ebp - 0x28] 
005a31c5  push ecx 
005a31c6  push eax 
005a31c7  mov ebx, eax 
005a31c9  call dword ptr [edx + 0x34] 
005a31cc  test eax, eax 
005a31ce  jge 0x5a31df 
005a31d0  push 0x34 
005a31d2  push 0x40c970 
005a31d7  push ebx 
005a31d8  push eax 
005a31d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a31df  mov eax, dword ptr [ebp - 0x28] 
005a31e2  mov edx, dword ptr [ebp - 0xa0] 
005a31e8  push eax 
005a31e9  lea eax, [ebp - 0x34] 
005a31ec  mov dword ptr [ebp - 0x28], 0 
005a31f3  mov ebx, dword ptr [edx] 
005a31f5  push eax 
005a31f6  call edi 
005a31f8  mov dword ptr [ebp - 0xd8], ebx 
005a31fe  mov ebx, dword ptr [ebp - 0xa0] 
005a3204  mov ecx, dword ptr [ebp - 0xd8] 
005a320a  push eax 
005a320b  push ebx 
005a320c  call dword ptr [ecx + 0x5c] 
005a320f  test eax, eax 
005a3211  jge 0x5a3222 
005a3213  push 0x5c 
005a3215  push 0x40c980 
005a321a  push ebx 
005a321b  push eax 
005a321c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3222  lea edx, [ebp - 0x30] 
005a3225  push edx 
005a3226  lea eax, [ebp - 0x34] 
005a3229  push eax 
005a322a  lea ecx, [ebp - 0x2c] 
005a322d  push ecx 
005a322e  lea edx, [ebp - 0x24] 
005a3231  push edx 
005a3232  lea eax, [ebp - 0x20] 
005a3235  push eax 
005a3236  lea ecx, [ebp - 0x1c] 
005a3239  push ecx 
005a323a  push 6 
005a323c  call dword ptr [0x5ea300] __vbaFreeObjList
005a3242  add esp, 0x1c 
005a3245  lea edx, [ebp - 0x54] 
005a3248  push edx 
005a3249  lea eax, [ebp - 0x44] 
005a324c  push eax 
005a324d  push 2 
005a324f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a3255  mov ecx, dword ptr [esi] 
005a3257  add esp, 0xc 
005a325a  push esi 
005a325b  call dword ptr [ecx + 0x33c] 
005a3261  push eax 
005a3262  lea edx, [ebp - 0x2c] 
005a3265  push edx 
005a3266  call edi 
005a3268  lea ecx, [ebp - 0x30] 
005a326b  push ecx 
005a326c  mov ebx, eax 
005a326e  mov eax, dword ptr [ebx] 
005a3270  push 0 
005a3272  push ebx 
005a3273  call dword ptr [eax + 0x40] 
005a3276  test eax, eax 
005a3278  jge 0x5a3289 
005a327a  push 0x40 
005a327c  push 0x40dadc 
005a3281  push ebx 
005a3282  push eax 
005a3283  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3289  mov edx, dword ptr [ebp - 0x30] 
005a328c  mov eax, dword ptr [esi] 
005a328e  push 0x40c928 
005a3293  push 0 
005a3295  push 4 
005a3297  push esi 
005a3298  mov dword ptr [ebp - 0xa0], edx 
005a329e  call dword ptr [eax + 0x350] 
005a32a4  push eax 
005a32a5  lea ecx, [ebp - 0x1c] 
005a32a8  push ecx 
005a32a9  call edi 
005a32ab  push eax 
005a32ac  lea edx, [ebp - 0x44] 
005a32af  push edx 
005a32b0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a32b6  add esp, 0x10 
005a32b9  push eax 
005a32ba  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a32c0  push eax 
005a32c1  lea eax, [ebp - 0x20] 
005a32c4  push eax 
005a32c5  call edi 
005a32c7  mov ebx, eax 
005a32c9  lea edx, [ebp - 0x24] 
005a32cc  push edx 
005a32cd  lea eax, [ebp - 0x54] 
005a32d0  push eax 
005a32d1  mov dword ptr [ebp - 0x4c], 3 
005a32d8  mov dword ptr [ebp - 0x54], 2 
005a32df  mov ecx, dword ptr [ebx] 
005a32e1  push ebx 
005a32e2  call dword ptr [ecx + 0x24] 
005a32e5  test eax, eax 
005a32e7  jge 0x5a32f8 
005a32e9  push 0x24 
005a32eb  push 0x40c928 
005a32f0  push ebx 
005a32f1  push eax 
005a32f2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a32f8  mov eax, dword ptr [ebp - 0x24] 
005a32fb  mov ecx, dword ptr [eax] 
005a32fd  lea edx, [ebp - 0x28] 
005a3300  push edx 
005a3301  push eax 
005a3302  mov ebx, eax 
005a3304  call dword ptr [ecx + 0x34] 
005a3307  test eax, eax 
005a3309  jge 0x5a331a 
005a330b  push 0x34 
005a330d  push 0x40c970 
005a3312  push ebx 
005a3313  push eax 
005a3314  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a331a  mov eax, dword ptr [ebp - 0x28] 
005a331d  mov ecx, dword ptr [ebp - 0xa0] 
005a3323  push eax 
005a3324  lea edx, [ebp - 0x34] 
005a3327  mov dword ptr [ebp - 0x28], 0 
005a332e  mov ebx, dword ptr [ecx] 
005a3330  push edx 
005a3331  call edi 
005a3333  push eax 
005a3334  mov dword ptr [ebp - 0xdc], ebx 
005a333a  mov ebx, dword ptr [ebp - 0xa0] 
005a3340  mov eax, dword ptr [ebp - 0xdc] 
005a3346  push ebx 
005a3347  call dword ptr [eax + 0x5c] 
005a334a  test eax, eax 
005a334c  jge 0x5a335d 
005a334e  push 0x5c 
005a3350  push 0x40c980 
005a3355  push ebx 
005a3356  push eax 
005a3357  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a335d  lea ecx, [ebp - 0x30] 
005a3360  push ecx 
005a3361  lea edx, [ebp - 0x34] 
005a3364  push edx 
005a3365  lea eax, [ebp - 0x2c] 
005a3368  push eax 
005a3369  lea ecx, [ebp - 0x24] 
005a336c  push ecx 
005a336d  lea edx, [ebp - 0x20] 
005a3370  push edx 
005a3371  lea eax, [ebp - 0x1c] 
005a3374  push eax 
005a3375  push 6 
005a3377  call dword ptr [0x5ea300] __vbaFreeObjList
005a337d  add esp, 0x1c 
005a3380  lea ecx, [ebp - 0x54] 
005a3383  push ecx 
005a3384  lea edx, [ebp - 0x44] 
005a3387  push edx 
005a3388  push 2 
005a338a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a3390  mov eax, dword ptr [esi] 
005a3392  add esp, 0xc 
005a3395  push esi 
005a3396  call dword ptr [eax + 0x33c] 
005a339c  push eax 
005a339d  lea ecx, [ebp - 0x2c] 
005a33a0  push ecx 
005a33a1  call edi 
005a33a3  mov ebx, eax 
005a33a5  mov edx, dword ptr [ebx] 
005a33a7  lea eax, [ebp - 0x30] 
005a33aa  push eax 
005a33ab  push 2 
005a33ad  push ebx 
005a33ae  call dword ptr [edx + 0x40] 
005a33b1  test eax, eax 
005a33b3  jge 0x5a33c4 
005a33b5  push 0x40 
005a33b7  push 0x40dadc 
005a33bc  push ebx 
005a33bd  push eax 
005a33be  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a33c4  mov ecx, dword ptr [esi] 
005a33c6  mov ebx, dword ptr [ebp - 0x30] 
005a33c9  push 0x40c928 
005a33ce  push 0 
005a33d0  push 4 
005a33d2  push esi 
005a33d3  call dword ptr [ecx + 0x350] 
005a33d9  push eax 
005a33da  lea edx, [ebp - 0x1c] 
005a33dd  push edx 
005a33de  call edi 
005a33e0  push eax 
005a33e1  lea eax, [ebp - 0x44] 
005a33e4  push eax 
005a33e5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a33eb  add esp, 0x10 
005a33ee  push eax 
005a33ef  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a33f5  push eax 
005a33f6  lea ecx, [ebp - 0x20] 
005a33f9  push ecx 
005a33fa  call edi 
005a33fc  mov esi, eax 
005a33fe  mov dword ptr [ebp - 0x4c], 6 
005a3405  jmp 0x5a36ef 
005a340a  mov edx, dword ptr [esi] 
005a340c  push esi 
005a340d  call dword ptr [edx + 0x33c] 
005a3413  push eax 
005a3414  lea eax, [ebp - 0x2c] 
005a3417  push eax 
005a3418  call edi 
005a341a  lea edx, [ebp - 0x30] 
005a341d  push edx 
005a341e  mov ebx, eax 
005a3420  mov ecx, dword ptr [ebx] 
005a3422  push 1 
005a3424  push ebx 
005a3425  call dword ptr [ecx + 0x40] 
005a3428  test eax, eax 
005a342a  jge 0x5a343b 
005a342c  push 0x40 
005a342e  push 0x40dadc 
005a3433  push ebx 
005a3434  push eax 
005a3435  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a343b  mov eax, dword ptr [ebp - 0x30] 
005a343e  mov ecx, dword ptr [esi] 
005a3440  push 0x40c928 
005a3445  push 0 
005a3447  push 4 
005a3449  push esi 
005a344a  mov dword ptr [ebp - 0xa0], eax 
005a3450  call dword ptr [ecx + 0x350] 
005a3456  push eax 
005a3457  lea edx, [ebp - 0x1c] 
005a345a  push edx 
005a345b  call edi 
005a345d  push eax 
005a345e  lea eax, [ebp - 0x44] 
005a3461  push eax 
005a3462  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a3468  add esp, 0x10 
005a346b  push eax 
005a346c  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a3472  push eax 
005a3473  lea ecx, [ebp - 0x20] 
005a3476  push ecx 
005a3477  call edi 
005a3479  mov ebx, eax 
005a347b  mov eax, 2 
005a3480  mov dword ptr [ebp - 0x4c], eax 
005a3483  mov dword ptr [ebp - 0x54], eax 
005a3486  mov edx, dword ptr [ebx] 
005a3488  lea eax, [ebp - 0x24] 
005a348b  push eax 
005a348c  lea ecx, [ebp - 0x54] 
005a348f  push ecx 
005a3490  push ebx 
005a3491  call dword ptr [edx + 0x24] 
005a3494  test eax, eax 
005a3496  jge 0x5a34a7 
005a3498  push 0x24 
005a349a  push 0x40c928 
005a349f  push ebx 
005a34a0  push eax 
005a34a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a34a7  mov eax, dword ptr [ebp - 0x24] 
005a34aa  mov edx, dword ptr [eax] 
005a34ac  lea ecx, [ebp - 0x28] 
005a34af  push ecx 
005a34b0  push eax 
005a34b1  mov ebx, eax 
005a34b3  call dword ptr [edx + 0x34] 
005a34b6  test eax, eax 
005a34b8  jge 0x5a34c9 
005a34ba  push 0x34 
005a34bc  push 0x40c970 
005a34c1  push ebx 
005a34c2  push eax 
005a34c3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a34c9  mov eax, dword ptr [ebp - 0x28] 
005a34cc  mov edx, dword ptr [ebp - 0xa0] 
005a34d2  push eax 
005a34d3  lea eax, [ebp - 0x34] 
005a34d6  mov dword ptr [ebp - 0x28], 0 
005a34dd  mov ebx, dword ptr [edx] 
005a34df  push eax 
005a34e0  call edi 
005a34e2  mov dword ptr [ebp - 0xe0], ebx 
005a34e8  mov ebx, dword ptr [ebp - 0xa0] 
005a34ee  mov ecx, dword ptr [ebp - 0xe0] 
005a34f4  push eax 
005a34f5  push ebx 
005a34f6  call dword ptr [ecx + 0x5c] 
005a34f9  test eax, eax 
005a34fb  jge 0x5a350c 
005a34fd  push 0x5c 
005a34ff  push 0x40c980 
005a3504  push ebx 
005a3505  push eax 
005a3506  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a350c  lea edx, [ebp - 0x30] 
005a350f  push edx 
005a3510  lea eax, [ebp - 0x34] 
005a3513  push eax 
005a3514  lea ecx, [ebp - 0x2c] 
005a3517  push ecx 
005a3518  lea edx, [ebp - 0x24] 
005a351b  push edx 
005a351c  lea eax, [ebp - 0x20] 
005a351f  push eax 
005a3520  lea ecx, [ebp - 0x1c] 
005a3523  push ecx 
005a3524  push 6 
005a3526  call dword ptr [0x5ea300] __vbaFreeObjList
005a352c  add esp, 0x1c 
005a352f  lea edx, [ebp - 0x54] 
005a3532  push edx 
005a3533  lea eax, [ebp - 0x44] 
005a3536  push eax 
005a3537  push 2 
005a3539  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a353f  mov ecx, dword ptr [esi] 
005a3541  add esp, 0xc 
005a3544  push esi 
005a3545  call dword ptr [ecx + 0x33c] 
005a354b  push eax 
005a354c  lea edx, [ebp - 0x2c] 
005a354f  push edx 
005a3550  call edi 
005a3552  lea ecx, [ebp - 0x30] 
005a3555  push ecx 
005a3556  mov ebx, eax 
005a3558  mov eax, dword ptr [ebx] 
005a355a  push 0 
005a355c  push ebx 
005a355d  call dword ptr [eax + 0x40] 
005a3560  test eax, eax 
005a3562  jge 0x5a3573 
005a3564  push 0x40 
005a3566  push 0x40dadc 
005a356b  push ebx 
005a356c  push eax 
005a356d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3573  mov edx, dword ptr [ebp - 0x30] 
005a3576  mov eax, dword ptr [esi] 
005a3578  push 0x40c928 
005a357d  push 0 
005a357f  push 4 
005a3581  push esi 
005a3582  mov dword ptr [ebp - 0xa0], edx 
005a3588  call dword ptr [eax + 0x350] 
005a358e  push eax 
005a358f  lea ecx, [ebp - 0x1c] 
005a3592  push ecx 
005a3593  call edi 
005a3595  push eax 
005a3596  lea edx, [ebp - 0x44] 
005a3599  push edx 
005a359a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a35a0  add esp, 0x10 
005a35a3  push eax 
005a35a4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a35aa  push eax 
005a35ab  lea eax, [ebp - 0x20] 
005a35ae  push eax 
005a35af  call edi 
005a35b1  mov ebx, eax 
005a35b3  lea edx, [ebp - 0x24] 
005a35b6  push edx 
005a35b7  lea eax, [ebp - 0x54] 
005a35ba  push eax 
005a35bb  mov dword ptr [ebp - 0x4c], 3 
005a35c2  mov dword ptr [ebp - 0x54], 2 
005a35c9  mov ecx, dword ptr [ebx] 
005a35cb  push ebx 
005a35cc  call dword ptr [ecx + 0x24] 
005a35cf  test eax, eax 
005a35d1  jge 0x5a35e2 
005a35d3  push 0x24 
005a35d5  push 0x40c928 
005a35da  push ebx 
005a35db  push eax 
005a35dc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a35e2  mov eax, dword ptr [ebp - 0x24] 
005a35e5  mov ecx, dword ptr [eax] 
005a35e7  lea edx, [ebp - 0x28] 
005a35ea  push edx 
005a35eb  push eax 
005a35ec  mov ebx, eax 
005a35ee  call dword ptr [ecx + 0x34] 
005a35f1  test eax, eax 
005a35f3  jge 0x5a3604 
005a35f5  push 0x34 
005a35f7  push 0x40c970 
005a35fc  push ebx 
005a35fd  push eax 
005a35fe  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3604  mov eax, dword ptr [ebp - 0x28] 
005a3607  mov ecx, dword ptr [ebp - 0xa0] 
005a360d  push eax 
005a360e  lea edx, [ebp - 0x34] 
005a3611  mov dword ptr [ebp - 0x28], 0 
005a3618  mov ebx, dword ptr [ecx] 
005a361a  push edx 
005a361b  call edi 
005a361d  push eax 
005a361e  mov dword ptr [ebp - 0xe4], ebx 
005a3624  mov ebx, dword ptr [ebp - 0xa0] 
005a362a  mov eax, dword ptr [ebp - 0xe4] 
005a3630  push ebx 
005a3631  call dword ptr [eax + 0x5c] 
005a3634  test eax, eax 
005a3636  jge 0x5a3647 
005a3638  push 0x5c 
005a363a  push 0x40c980 
005a363f  push ebx 
005a3640  push eax 
005a3641  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3647  lea ecx, [ebp - 0x30] 
005a364a  push ecx 
005a364b  lea edx, [ebp - 0x34] 
005a364e  push edx 
005a364f  lea eax, [ebp - 0x2c] 
005a3652  push eax 
005a3653  lea ecx, [ebp - 0x24] 
005a3656  push ecx 
005a3657  lea edx, [ebp - 0x20] 
005a365a  push edx 
005a365b  lea eax, [ebp - 0x1c] 
005a365e  push eax 
005a365f  push 6 
005a3661  call dword ptr [0x5ea300] __vbaFreeObjList
005a3667  add esp, 0x1c 
005a366a  lea ecx, [ebp - 0x54] 
005a366d  push ecx 
005a366e  lea edx, [ebp - 0x44] 
005a3671  push edx 
005a3672  push 2 
005a3674  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a367a  mov eax, dword ptr [esi] 
005a367c  add esp, 0xc 
005a367f  push esi 
005a3680  call dword ptr [eax + 0x33c] 
005a3686  push eax 
005a3687  lea ecx, [ebp - 0x2c] 
005a368a  push ecx 
005a368b  call edi 
005a368d  mov ebx, eax 
005a368f  mov edx, dword ptr [ebx] 
005a3691  lea eax, [ebp - 0x30] 
005a3694  push eax 
005a3695  push 2 
005a3697  push ebx 
005a3698  call dword ptr [edx + 0x40] 
005a369b  test eax, eax 
005a369d  jge 0x5a36ae 
005a369f  push 0x40 
005a36a1  push 0x40dadc 
005a36a6  push ebx 
005a36a7  push eax 
005a36a8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a36ae  mov ecx, dword ptr [esi] 
005a36b0  mov ebx, dword ptr [ebp - 0x30] 
005a36b3  push 0x40c928 
005a36b8  push 0 
005a36ba  push 4 
005a36bc  push esi 
005a36bd  call dword ptr [ecx + 0x350] 
005a36c3  push eax 
005a36c4  lea edx, [ebp - 0x1c] 
005a36c7  push edx 
005a36c8  call edi 
005a36ca  push eax 
005a36cb  lea eax, [ebp - 0x44] 
005a36ce  push eax 
005a36cf  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a36d5  add esp, 0x10 
005a36d8  push eax 
005a36d9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a36df  push eax 
005a36e0  lea ecx, [ebp - 0x20] 
005a36e3  push ecx 
005a36e4  call edi 
005a36e6  mov esi, eax 
005a36e8  mov dword ptr [ebp - 0x4c], 5 
005a36ef  lea eax, [ebp - 0x24] 
005a36f2  push eax 
005a36f3  lea ecx, [ebp - 0x54] 
005a36f6  push ecx 
005a36f7  mov dword ptr [ebp - 0x54], 2 
005a36fe  mov edx, dword ptr [esi] 
005a3700  push esi 
005a3701  call dword ptr [edx + 0x24] 
005a3704  test eax, eax 
005a3706  jge 0x5a3717 
005a3708  push 0x24 
005a370a  push 0x40c928 
005a370f  push esi 
005a3710  push eax 
005a3711  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3717  mov eax, dword ptr [ebp - 0x24] 
005a371a  mov edx, dword ptr [eax] 
005a371c  lea ecx, [ebp - 0x28] 
005a371f  push ecx 
005a3720  push eax 
005a3721  mov esi, eax 
005a3723  call dword ptr [edx + 0x34] 
005a3726  test eax, eax 
005a3728  jge 0x5a3739 
005a372a  push 0x34 
005a372c  push 0x40c970 
005a3731  push esi 
005a3732  push eax 
005a3733  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3739  mov eax, dword ptr [ebp - 0x28] 
005a373c  push eax 
005a373d  lea edx, [ebp - 0x34] 
005a3740  mov dword ptr [ebp - 0x28], 0 
005a3747  mov esi, dword ptr [ebx] 
005a3749  push edx 
005a374a  call edi 
005a374c  push eax 
005a374d  push ebx 
005a374e  call dword ptr [esi + 0x5c] 
005a3751  test eax, eax 
005a3753  jge 0x5a3abb 
005a3759  jmp 0x5a3aac 
005a375e  mov edx, dword ptr [esi] 
005a3760  push esi 
005a3761  call dword ptr [edx + 0x33c] 
005a3767  push eax 
005a3768  lea eax, [ebp - 0x2c] 
005a376b  push eax 
005a376c  call edi 
005a376e  lea edx, [ebp - 0x30] 
005a3771  push edx 
005a3772  mov ebx, eax 
005a3774  mov ecx, dword ptr [ebx] 
005a3776  push 1 
005a3778  push ebx 
005a3779  call dword ptr [ecx + 0x40] 
005a377c  test eax, eax 
005a377e  jge 0x5a378f 
005a3780  push 0x40 
005a3782  push 0x40dadc 
005a3787  push ebx 
005a3788  push eax 
005a3789  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a378f  mov eax, dword ptr [ebp - 0x30] 
005a3792  mov ecx, dword ptr [esi] 
005a3794  push 0x40c928 
005a3799  push 0 
005a379b  push 4 
005a379d  push esi 
005a379e  mov dword ptr [ebp - 0xa0], eax 
005a37a4  call dword ptr [ecx + 0x350] 
005a37aa  push eax 
005a37ab  lea edx, [ebp - 0x1c] 
005a37ae  push edx 
005a37af  call edi 
005a37b1  push eax 
005a37b2  lea eax, [ebp - 0x44] 
005a37b5  push eax 
005a37b6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a37bc  add esp, 0x10 
005a37bf  push eax 
005a37c0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a37c6  push eax 
005a37c7  lea ecx, [ebp - 0x20] 
005a37ca  push ecx 
005a37cb  call edi 
005a37cd  mov ebx, eax 
005a37cf  lea eax, [ebp - 0x24] 
005a37d2  push eax 
005a37d3  lea ecx, [ebp - 0x54] 
005a37d6  push ecx 
005a37d7  mov dword ptr [ebp - 0x4c], 1 
005a37de  mov dword ptr [ebp - 0x54], 2 
005a37e5  mov edx, dword ptr [ebx] 
005a37e7  push ebx 
005a37e8  call dword ptr [edx + 0x24] 
005a37eb  test eax, eax 
005a37ed  jge 0x5a37fe 
005a37ef  push 0x24 
005a37f1  push 0x40c928 
005a37f6  push ebx 
005a37f7  push eax 
005a37f8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a37fe  mov eax, dword ptr [ebp - 0x24] 
005a3801  mov edx, dword ptr [eax] 
005a3803  lea ecx, [ebp - 0x28] 
005a3806  push ecx 
005a3807  push eax 
005a3808  mov ebx, eax 
005a380a  call dword ptr [edx + 0x34] 
005a380d  test eax, eax 
005a380f  jge 0x5a3820 
005a3811  push 0x34 
005a3813  push 0x40c970 
005a3818  push ebx 
005a3819  push eax 
005a381a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3820  mov eax, dword ptr [ebp - 0x28] 
005a3823  mov edx, dword ptr [ebp - 0xa0] 
005a3829  push eax 
005a382a  lea eax, [ebp - 0x34] 
005a382d  mov dword ptr [ebp - 0x28], 0 
005a3834  mov ebx, dword ptr [edx] 
005a3836  push eax 
005a3837  call edi 
005a3839  mov dword ptr [ebp - 0xe8], ebx 
005a383f  mov ebx, dword ptr [ebp - 0xa0] 
005a3845  mov ecx, dword ptr [ebp - 0xe8] 
005a384b  push eax 
005a384c  push ebx 
005a384d  call dword ptr [ecx + 0x5c] 
005a3850  test eax, eax 
005a3852  jge 0x5a3863 
005a3854  push 0x5c 
005a3856  push 0x40c980 
005a385b  push ebx 
005a385c  push eax 
005a385d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3863  lea edx, [ebp - 0x30] 
005a3866  push edx 
005a3867  lea eax, [ebp - 0x34] 
005a386a  push eax 
005a386b  lea ecx, [ebp - 0x2c] 
005a386e  push ecx 
005a386f  lea edx, [ebp - 0x24] 
005a3872  push edx 
005a3873  lea eax, [ebp - 0x20] 
005a3876  push eax 
005a3877  lea ecx, [ebp - 0x1c] 
005a387a  push ecx 
005a387b  push 6 
005a387d  call dword ptr [0x5ea300] __vbaFreeObjList
005a3883  add esp, 0x1c 
005a3886  lea edx, [ebp - 0x54] 
005a3889  push edx 
005a388a  lea eax, [ebp - 0x44] 
005a388d  push eax 
005a388e  push 2 
005a3890  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a3896  mov ecx, dword ptr [esi] 
005a3898  add esp, 0xc 
005a389b  push esi 
005a389c  call dword ptr [ecx + 0x33c] 
005a38a2  push eax 
005a38a3  lea edx, [ebp - 0x2c] 
005a38a6  push edx 
005a38a7  call edi 
005a38a9  lea ecx, [ebp - 0x30] 
005a38ac  push ecx 
005a38ad  mov ebx, eax 
005a38af  mov eax, dword ptr [ebx] 
005a38b1  push 0 
005a38b3  push ebx 
005a38b4  call dword ptr [eax + 0x40] 
005a38b7  test eax, eax 
005a38b9  jge 0x5a38ca 
005a38bb  push 0x40 
005a38bd  push 0x40dadc 
005a38c2  push ebx 
005a38c3  push eax 
005a38c4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a38ca  mov edx, dword ptr [ebp - 0x30] 
005a38cd  mov eax, dword ptr [esi] 
005a38cf  push 0x40c928 
005a38d4  push 0 
005a38d6  push 4 
005a38d8  push esi 
005a38d9  mov dword ptr [ebp - 0xa0], edx 
005a38df  call dword ptr [eax + 0x350] 
005a38e5  push eax 
005a38e6  lea ecx, [ebp - 0x1c] 
005a38e9  push ecx 
005a38ea  call edi 
005a38ec  push eax 
005a38ed  lea edx, [ebp - 0x44] 
005a38f0  push edx 
005a38f1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a38f7  add esp, 0x10 
005a38fa  push eax 
005a38fb  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a3901  push eax 
005a3902  lea eax, [ebp - 0x20] 
005a3905  push eax 
005a3906  call edi 
005a3908  mov ebx, eax 
005a390a  lea edx, [ebp - 0x24] 
005a390d  push edx 
005a390e  lea eax, [ebp - 0x54] 
005a3911  push eax 
005a3912  mov dword ptr [ebp - 0x4c], 4 
005a3919  mov dword ptr [ebp - 0x54], 2 
005a3920  mov ecx, dword ptr [ebx] 
005a3922  push ebx 
005a3923  call dword ptr [ecx + 0x24] 
005a3926  test eax, eax 
005a3928  jge 0x5a3939 
005a392a  push 0x24 
005a392c  push 0x40c928 
005a3931  push ebx 
005a3932  push eax 
005a3933  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3939  mov eax, dword ptr [ebp - 0x24] 
005a393c  mov ecx, dword ptr [eax] 
005a393e  lea edx, [ebp - 0x28] 
005a3941  push edx 
005a3942  push eax 
005a3943  mov ebx, eax 
005a3945  call dword ptr [ecx + 0x34] 
005a3948  test eax, eax 
005a394a  jge 0x5a395b 
005a394c  push 0x34 
005a394e  push 0x40c970 
005a3953  push ebx 
005a3954  push eax 
005a3955  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a395b  mov eax, dword ptr [ebp - 0x28] 
005a395e  mov ecx, dword ptr [ebp - 0xa0] 
005a3964  push eax 
005a3965  lea edx, [ebp - 0x34] 
005a3968  mov dword ptr [ebp - 0x28], 0 
005a396f  mov ebx, dword ptr [ecx] 
005a3971  push edx 
005a3972  call edi 
005a3974  push eax 
005a3975  mov dword ptr [ebp - 0xec], ebx 
005a397b  mov ebx, dword ptr [ebp - 0xa0] 
005a3981  mov eax, dword ptr [ebp - 0xec] 
005a3987  push ebx 
005a3988  call dword ptr [eax + 0x5c] 
005a398b  test eax, eax 
005a398d  jge 0x5a399e 
005a398f  push 0x5c 
005a3991  push 0x40c980 
005a3996  push ebx 
005a3997  push eax 
005a3998  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a399e  lea ecx, [ebp - 0x30] 
005a39a1  push ecx 
005a39a2  lea edx, [ebp - 0x34] 
005a39a5  push edx 
005a39a6  lea eax, [ebp - 0x2c] 
005a39a9  push eax 
005a39aa  lea ecx, [ebp - 0x24] 
005a39ad  push ecx 
005a39ae  lea edx, [ebp - 0x20] 
005a39b1  push edx 
005a39b2  lea eax, [ebp - 0x1c] 
005a39b5  push eax 
005a39b6  push 6 
005a39b8  call dword ptr [0x5ea300] __vbaFreeObjList
005a39be  add esp, 0x1c 
005a39c1  lea ecx, [ebp - 0x54] 
005a39c4  push ecx 
005a39c5  lea edx, [ebp - 0x44] 
005a39c8  push edx 
005a39c9  push 2 
005a39cb  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a39d1  mov eax, dword ptr [esi] 
005a39d3  add esp, 0xc 
005a39d6  push esi 
005a39d7  call dword ptr [eax + 0x33c] 
005a39dd  push eax 
005a39de  lea ecx, [ebp - 0x2c] 
005a39e1  push ecx 
005a39e2  call edi 
005a39e4  mov ebx, eax 
005a39e6  mov edx, dword ptr [ebx] 
005a39e8  lea eax, [ebp - 0x30] 
005a39eb  push eax 
005a39ec  push 2 
005a39ee  push ebx 
005a39ef  call dword ptr [edx + 0x40] 
005a39f2  test eax, eax 
005a39f4  jge 0x5a3a05 
005a39f6  push 0x40 
005a39f8  push 0x40dadc 
005a39fd  push ebx 
005a39fe  push eax 
005a39ff  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3a05  mov ecx, dword ptr [esi] 
005a3a07  mov ebx, dword ptr [ebp - 0x30] 
005a3a0a  push 0x40c928 
005a3a0f  push 0 
005a3a11  push 4 
005a3a13  push esi 
005a3a14  call dword ptr [ecx + 0x350] 
005a3a1a  push eax 
005a3a1b  lea edx, [ebp - 0x1c] 
005a3a1e  push edx 
005a3a1f  call edi 
005a3a21  push eax 
005a3a22  lea eax, [ebp - 0x44] 
005a3a25  push eax 
005a3a26  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a3a2c  add esp, 0x10 
005a3a2f  push eax 
005a3a30  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a3a36  push eax 
005a3a37  lea ecx, [ebp - 0x20] 
005a3a3a  push ecx 
005a3a3b  call edi 
005a3a3d  mov esi, eax 
005a3a3f  lea eax, [ebp - 0x24] 
005a3a42  push eax 
005a3a43  lea ecx, [ebp - 0x54] 
005a3a46  push ecx 
005a3a47  mov dword ptr [ebp - 0x4c], 5 
005a3a4e  mov dword ptr [ebp - 0x54], 2 
005a3a55  mov edx, dword ptr [esi] 
005a3a57  push esi 
005a3a58  call dword ptr [edx + 0x24] 
005a3a5b  test eax, eax 
005a3a5d  jge 0x5a3a6e 
005a3a5f  push 0x24 
005a3a61  push 0x40c928 
005a3a66  push esi 
005a3a67  push eax 
005a3a68  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3a6e  mov eax, dword ptr [ebp - 0x24] 
005a3a71  mov edx, dword ptr [eax] 
005a3a73  lea ecx, [ebp - 0x28] 
005a3a76  push ecx 
005a3a77  push eax 
005a3a78  mov esi, eax 
005a3a7a  call dword ptr [edx + 0x34] 
005a3a7d  test eax, eax 
005a3a7f  jge 0x5a3a90 
005a3a81  push 0x34 
005a3a83  push 0x40c970 
005a3a88  push esi 
005a3a89  push eax 
005a3a8a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3a90  mov eax, dword ptr [ebp - 0x28] 
005a3a93  push eax 
005a3a94  lea edx, [ebp - 0x34] 
005a3a97  mov dword ptr [ebp - 0x28], 0 
005a3a9e  mov esi, dword ptr [ebx] 
005a3aa0  push edx 
005a3aa1  call edi 
005a3aa3  push eax 
005a3aa4  push ebx 
005a3aa5  call dword ptr [esi + 0x5c] 
005a3aa8  test eax, eax 
005a3aaa  jge 0x5a3abb 
005a3aac  push 0x5c 
005a3aae  push 0x40c980 
005a3ab3  push ebx 
005a3ab4  push eax 
005a3ab5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3abb  lea eax, [ebp - 0x30] 
005a3abe  push eax 
005a3abf  lea ecx, [ebp - 0x34] 
005a3ac2  push ecx 
005a3ac3  lea edx, [ebp - 0x2c] 
005a3ac6  push edx 
005a3ac7  lea eax, [ebp - 0x24] 
005a3aca  push eax 
005a3acb  lea ecx, [ebp - 0x20] 
005a3ace  push ecx 
005a3acf  lea edx, [ebp - 0x1c] 
005a3ad2  push edx 
005a3ad3  push 6 
005a3ad5  call dword ptr [0x5ea300] __vbaFreeObjList
005a3adb  add esp, 0x1c 
005a3ade  lea eax, [ebp - 0x54] 
005a3ae1  push eax 
005a3ae2  lea ecx, [ebp - 0x44] 
005a3ae5  push ecx 
005a3ae6  push 2 
005a3ae8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a3aee  add esp, 0xc 
005a3af1  mov dword ptr [ebp - 4], 0 
005a3af8  push 0x5a3b44 
005a3afd  jmp 0x5a3b43 
005a3aff  lea ecx, [ebp - 0x18] 
005a3b02  call dword ptr [0x5ea510] __vbaFreeStr
005a3b08  lea edx, [ebp - 0x34] 
005a3b0b  push edx 
005a3b0c  lea eax, [ebp - 0x30] 
005a3b0f  push eax 
005a3b10  lea ecx, [ebp - 0x2c] 
005a3b13  push ecx 
005a3b14  lea edx, [ebp - 0x28] 
005a3b17  push edx 
005a3b18  lea eax, [ebp - 0x24] 
005a3b1b  push eax 
005a3b1c  lea ecx, [ebp - 0x20] 
005a3b1f  push ecx 
005a3b20  lea edx, [ebp - 0x1c] 
005a3b23  push edx 
005a3b24  push 7 
005a3b26  call dword ptr [0x5ea300] __vbaFreeObjList
005a3b2c  add esp, 0x20 
005a3b2f  lea eax, [ebp - 0x54] 
005a3b32  push eax 
005a3b33  lea ecx, [ebp - 0x44] 
005a3b36  push ecx 
005a3b37  push 2 
005a3b39  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a3b3f  add esp, 0xc 
005a3b42  ret  
005a3b43  ret  
005a3b44  mov eax, dword ptr [ebp + 8] 
005a3b47  mov edx, dword ptr [eax] 
005a3b49  push eax 
005a3b4a  call dword ptr [edx + 8] 
005a3b4d  mov ecx, dword ptr [ebp - 0x14] 
005a3b50  mov eax, dword ptr [ebp - 4] 
005a3b53  pop edi 
005a3b54  pop esi 
005a3b55  mov dword ptr fs:[0], ecx 
005a3b5c  pop ebx 
005a3b5d  mov esp, ebp 
005a3b5f  pop ebp 
005a3b60  ret 8 
005a3b63  nop  
005a3b64  nop  
005a3b65  nop  
005a3b66  nop  
005a3b67  nop  
005a3b68  nop  
005a3b69  nop  
005a3b6a  nop  
005a3b6b  nop  
005a3b6c  nop  
005a3b6d  nop  
005a3b6e  nop  
005a3b6f  nop  
