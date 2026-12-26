005d2680  push ebp 
005d2681  mov ebp, esp 
005d2683  sub esp, 0xc 
005d2686  push 0x402376 
005d268b  mov eax, dword ptr fs:[0] 
005d2691  push eax 
005d2692  mov dword ptr fs:[0], esp 
005d2699  sub esp, 0xa0 
005d269f  push ebx 
005d26a0  push esi 
005d26a1  mov esi, dword ptr [ebp + 8] 
005d26a4  push edi 
005d26a5  mov eax, esi 
005d26a7  and esi, 0xfffffffe 
005d26aa  mov ecx, dword ptr [esi] 
005d26ac  mov dword ptr [ebp - 0xc], esp 
005d26af  and eax, 1 
005d26b2  mov dword ptr [ebp - 8], 0x402138 
005d26b9  push esi 
005d26ba  mov dword ptr [ebp - 4], eax 
005d26bd  mov dword ptr [ebp + 8], esi 
005d26c0  call dword ptr [ecx + 4] 
005d26c3  xor edi, edi 
005d26c5  push 0x5e017c 
005d26ca  lea edx, [ebp - 0x60] 
005d26cd  mov dword ptr [ebp - 0x60], edi 
005d26d0  push edx 
005d26d1  mov dword ptr [ebp - 0x18], edi 
005d26d4  mov dword ptr [ebp - 0x1c], edi 
005d26d7  mov dword ptr [ebp - 0x20], edi 
005d26da  mov dword ptr [ebp - 0x24], edi 
005d26dd  mov dword ptr [ebp - 0x28], edi 
005d26e0  mov dword ptr [ebp - 0x2c], edi 
005d26e3  mov dword ptr [ebp - 0x30], edi 
005d26e6  mov dword ptr [ebp - 0x40], edi 
005d26e9  mov dword ptr [ebp - 0x50], edi 
005d26ec  mov dword ptr [ebp - 0x70], edi 
005d26ef  mov dword ptr [ebp - 0x80], edi 
005d26f2  mov dword ptr [ebp - 0x9c], edi 
005d26f8  mov dword ptr [ebp - 0x58], 1 
005d26ff  mov dword ptr [ebp - 0x60], 0x8002 
005d2706  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d270c  test ax, ax 
005d270f  je 0x5d2736 
005d2711  mov edx, 0x413238 
005d2716  lea ecx, [ebp - 0x18] 
005d2719  call dword ptr [0x5ea474] __vbaStrCopy
005d271f  lea eax, [ebp - 0x18] 
005d2722  push eax 
005d2723  call 0x5b0550 
005d2728  lea ecx, [ebp - 0x18] 
005d272b  call dword ptr [0x5ea510] __vbaFreeStr
005d2731  jmp 0x5d2cff 
005d2736  cmp dword ptr [0x5e0574], edi 
005d273c  jne 0x5d274e 
005d273e  push 0x5e0574 
005d2743  push 0x402f1c 
005d2748  call dword ptr [0x5ea460] __vbaNew2
005d274e  mov ebx, dword ptr [0x5e0574] 
005d2754  mov edx, 0x5e04a8 
005d2759  lea ecx, [ebp - 0x40] 
005d275c  call dword ptr [0x5ea4d0] __vbaVarCopy
005d2762  mov ecx, dword ptr [ebx] 
005d2764  lea edx, [ebp - 0x40] 
005d2767  push edx 
005d2768  push ebx 
005d2769  call dword ptr [ecx + 0x6fc] 
005d276f  cmp eax, edi 
005d2771  jge 0x5d2785 
005d2773  push 0x6fc 
005d2778  push 0x40cbb8 
005d277d  push ebx 
005d277e  push eax 
005d277f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2785  lea ecx, [ebp - 0x40] 
005d2788  call dword ptr [0x5ea2d8] __vbaFreeVar
005d278e  mov edx, dword ptr [0x5e0068] 
005d2794  lea ecx, [ebp - 0x9c] 
005d279a  call dword ptr [0x5ea474] __vbaStrCopy
005d27a0  mov eax, dword ptr [ebp - 0x9c] 
005d27a6  mov ebx, dword ptr [0x5ea3bc] 
005d27ac  push eax 
005d27ad  push 0x40ebe0 
005d27b2  call ebx 
005d27b4  test eax, eax 
005d27b6  jne 0x5d2b53 
005d27bc  sub esp, 0x10 
005d27bf  mov ebx, esp 
005d27c1  mov ecx, 8 
005d27c6  mov dword ptr [ebx], ecx 
005d27c8  mov dword ptr [ebp - 0x60], ecx 
005d27cb  mov edi, ecx 
005d27cd  mov ecx, dword ptr [ebp - 0x5c] 
005d27d0  mov dword ptr [ebx + 4], ecx 
005d27d3  mov eax, 0x4130c4 
005d27d8  mov dword ptr [ebx + 8], eax 
005d27db  sub esp, 0x10 
005d27de  mov dword ptr [ebp - 0x58], eax 
005d27e1  mov eax, dword ptr [ebp - 0x54] 
005d27e4  mov dword ptr [ebx + 0xc], eax 
005d27e7  mov eax, dword ptr [ebp - 0x6c] 
005d27ea  mov ecx, esp 
005d27ec  mov dword ptr [ecx], edi 
005d27ee  mov dword ptr [ecx + 4], eax 
005d27f1  mov eax, dword ptr [esi] 
005d27f3  push 2 
005d27f5  mov edx, 0x4130fc 
005d27fa  mov dword ptr [ecx + 8], edx 
005d27fd  mov edx, dword ptr [ebp - 0x64] 
005d2800  push 0x1c 
005d2802  push esi 
005d2803  mov dword ptr [ecx + 0xc], edx 
005d2806  call dword ptr [eax + 0x34c] 
005d280c  mov edi, dword ptr [0x5ea358] 
005d2812  push eax 
005d2813  lea ecx, [ebp - 0x1c] 
005d2816  push ecx 
005d2817  call edi 
005d2819  push eax 
005d281a  lea edx, [ebp - 0x40] 
005d281d  push edx 
005d281e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d2824  add esp, 0x30 
005d2827  push eax 
005d2828  call dword ptr [0x5ea4a0] __vbaI4Var
005d282e  mov ebx, eax 
005d2830  sub ebx, 2 
005d2833  neg ebx 
005d2835  sbb ebx, ebx 
005d2837  inc ebx 
005d2838  lea ecx, [ebp - 0x1c] 
005d283b  neg ebx 
005d283d  call dword ptr [0x5ea514] __vbaFreeObj
005d2843  lea ecx, [ebp - 0x40] 
005d2846  call dword ptr [0x5ea2d8] __vbaFreeVar
005d284c  test bx, bx 
005d284f  je 0x5d29f7 
005d2855  mov eax, dword ptr [esi] 
005d2857  push esi 
005d2858  call dword ptr [eax + 0x328] 
005d285e  push eax 
005d285f  lea ecx, [ebp - 0x30] 
005d2862  push ecx 
005d2863  call edi 
005d2865  mov edx, dword ptr [esi] 
005d2867  push 0x40c928 
005d286c  push 0 
005d286e  push 4 
005d2870  push esi 
005d2871  mov dword ptr [ebp - 0x94], eax 
005d2877  call dword ptr [edx + 0x358] 
005d287d  push eax 
005d287e  lea eax, [ebp - 0x1c] 
005d2881  push eax 
005d2882  call edi 
005d2884  push eax 
005d2885  lea ecx, [ebp - 0x40] 
005d2888  push ecx 
005d2889  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d288f  add esp, 0x10 
005d2892  push eax 
005d2893  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d2899  push eax 
005d289a  lea edx, [ebp - 0x20] 
005d289d  push edx 
005d289e  call edi 
005d28a0  lea ecx, [ebp - 0x24] 
005d28a3  push ecx 
005d28a4  lea edx, [ebp - 0x50] 
005d28a7  mov ebx, eax 
005d28a9  push edx 
005d28aa  mov dword ptr [ebp - 0x48], 6 
005d28b1  mov dword ptr [ebp - 0x50], 2 
005d28b8  mov eax, dword ptr [ebx] 
005d28ba  push ebx 
005d28bb  call dword ptr [eax + 0x24] 
005d28be  test eax, eax 
005d28c0  jge 0x5d28d1 
005d28c2  push 0x24 
005d28c4  push 0x40c928 
005d28c9  push ebx 
005d28ca  push eax 
005d28cb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d28d1  mov eax, dword ptr [ebp - 0x24] 
005d28d4  mov ecx, dword ptr [eax] 
005d28d6  lea edx, [ebp - 0x28] 
005d28d9  push edx 
005d28da  push eax 
005d28db  mov ebx, eax 
005d28dd  call dword ptr [ecx + 0x34] 
005d28e0  test eax, eax 
005d28e2  jge 0x5d28f3 
005d28e4  push 0x34 
005d28e6  push 0x40c970 
005d28eb  push ebx 
005d28ec  push eax 
005d28ed  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d28f3  mov eax, dword ptr [ebp - 0x28] 
005d28f6  mov ecx, dword ptr [ebp - 0x94] 
005d28fc  push eax 
005d28fd  lea edx, [ebp - 0x2c] 
005d2900  mov dword ptr [ebp - 0x28], 0 
005d2907  mov ebx, dword ptr [ecx] 
005d2909  push edx 
005d290a  call edi 
005d290c  push eax 
005d290d  mov dword ptr [ebp - 0xb4], ebx 
005d2913  mov ebx, dword ptr [ebp - 0x94] 
005d2919  mov eax, dword ptr [ebp - 0xb4] 
005d291f  push ebx 
005d2920  call dword ptr [eax + 0x5c] 
005d2923  test eax, eax 
005d2925  jge 0x5d2936 
005d2927  push 0x5c 
005d2929  push 0x40c980 
005d292e  push ebx 
005d292f  push eax 
005d2930  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2936  lea ecx, [ebp - 0x30] 
005d2939  push ecx 
005d293a  lea edx, [ebp - 0x2c] 
005d293d  push edx 
005d293e  lea eax, [ebp - 0x24] 
005d2941  push eax 
005d2942  lea ecx, [ebp - 0x20] 
005d2945  push ecx 
005d2946  lea edx, [ebp - 0x1c] 
005d2949  push edx 
005d294a  push 5 
005d294c  call dword ptr [0x5ea300] __vbaFreeObjList
005d2952  add esp, 0x18 
005d2955  lea eax, [ebp - 0x50] 
005d2958  push eax 
005d2959  lea ecx, [ebp - 0x40] 
005d295c  push ecx 
005d295d  push 2 
005d295f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d2965  add esp, 0xc 
005d2968  sub esp, 0x10 
005d296b  mov ebx, esp 
005d296d  mov ecx, 8 
005d2972  mov dword ptr [ebx], ecx 
005d2974  mov dword ptr [ebp - 0x60], ecx 
005d2977  mov ecx, dword ptr [ebp - 0x5c] 
005d297a  mov dword ptr [ebx + 4], ecx 
005d297d  mov eax, 0x4130c4 
005d2982  mov dword ptr [ebx + 8], eax 
005d2985  mov dword ptr [ebp - 0x58], eax 
005d2988  mov eax, dword ptr [ebp - 0x54] 
005d298b  mov dword ptr [ebx + 0xc], eax 
005d298e  sub esp, 0x10 
005d2991  mov ecx, esp 
005d2993  mov eax, 8 
005d2998  mov dword ptr [ecx], eax 
005d299a  mov eax, dword ptr [ebp - 0x6c] 
005d299d  mov dword ptr [ecx + 4], eax 
005d29a0  mov edx, 0x4130fc 
005d29a5  mov dword ptr [ecx + 8], edx 
005d29a8  mov edx, dword ptr [ebp - 0x64] 
005d29ab  mov dword ptr [ecx + 0xc], edx 
005d29ae  mov edx, dword ptr [ebp - 0x7c] 
005d29b1  sub esp, 0x10 
005d29b4  mov ecx, esp 
005d29b6  mov eax, 3 
005d29bb  mov dword ptr [ecx], eax 
005d29bd  mov dword ptr [ecx + 4], edx 
005d29c0  xor eax, eax 
005d29c2  mov dword ptr [ecx + 8], eax 
005d29c5  mov eax, dword ptr [ebp - 0x74] 
005d29c8  push 3 
005d29ca  push 0x1d 
005d29cc  mov dword ptr [ecx + 0xc], eax 
005d29cf  mov ecx, dword ptr [esi] 
005d29d1  push esi 
005d29d2  call dword ptr [ecx + 0x34c] 
005d29d8  push eax 
005d29d9  lea edx, [ebp - 0x1c] 
005d29dc  push edx 
005d29dd  call edi 
005d29df  push eax 
005d29e0  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d29e6  add esp, 0x3c 
005d29e9  lea ecx, [ebp - 0x1c] 
005d29ec  call dword ptr [0x5ea514] __vbaFreeObj
005d29f2  jmp 0x5d2cfd 
005d29f7  sub esp, 0x10 
005d29fa  mov ebx, esp 
005d29fc  mov ecx, 8 
005d2a01  mov dword ptr [ebx], ecx 
005d2a03  mov dword ptr [ebp - 0x60], ecx 
005d2a06  mov ecx, dword ptr [ebp - 0x5c] 
005d2a09  mov dword ptr [ebx + 4], ecx 
005d2a0c  mov eax, 0x4130c4 
005d2a11  mov dword ptr [ebx + 8], eax 
005d2a14  mov dword ptr [ebp - 0x58], eax 
005d2a17  mov eax, dword ptr [ebp - 0x54] 
005d2a1a  mov dword ptr [ebx + 0xc], eax 
005d2a1d  sub esp, 0x10 
005d2a20  mov ecx, esp 
005d2a22  mov eax, 8 
005d2a27  mov dword ptr [ecx], eax 
005d2a29  mov eax, dword ptr [ebp - 0x6c] 
005d2a2c  mov dword ptr [ecx + 4], eax 
005d2a2f  mov edx, 0x4130fc 
005d2a34  mov dword ptr [ecx + 8], edx 
005d2a37  mov edx, dword ptr [ebp - 0x64] 
005d2a3a  mov dword ptr [ecx + 0xc], edx 
005d2a3d  mov edx, dword ptr [ebp - 0x7c] 
005d2a40  sub esp, 0x10 
005d2a43  mov ecx, esp 
005d2a45  mov eax, 3 
005d2a4a  mov dword ptr [ecx], eax 
005d2a4c  mov dword ptr [ecx + 4], edx 
005d2a4f  mov eax, 1 
005d2a54  mov dword ptr [ecx + 8], eax 
005d2a57  mov eax, dword ptr [ebp - 0x74] 
005d2a5a  push 3 
005d2a5c  push 0x1d 
005d2a5e  mov dword ptr [ecx + 0xc], eax 
005d2a61  mov ecx, dword ptr [esi] 
005d2a63  push esi 
005d2a64  call dword ptr [ecx + 0x34c] 
005d2a6a  push eax 
005d2a6b  lea edx, [ebp - 0x1c] 
005d2a6e  push edx 
005d2a6f  call edi 
005d2a71  push eax 
005d2a72  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d2a78  add esp, 0x3c 
005d2a7b  lea ecx, [ebp - 0x1c] 
005d2a7e  call dword ptr [0x5ea514] __vbaFreeObj
005d2a84  mov edx, 0x410274 
005d2a89  mov ecx, 0x5e0068 
005d2a8e  call dword ptr [0x5ea474] __vbaStrCopy
005d2a94  mov eax, dword ptr [esi] 
005d2a96  push esi 
005d2a97  call dword ptr [eax + 0x328] 
005d2a9d  push eax 
005d2a9e  lea ecx, [ebp - 0x30] 
005d2aa1  push ecx 
005d2aa2  call edi 
005d2aa4  mov edx, dword ptr [esi] 
005d2aa6  push 0x40c928 
005d2aab  push 0 
005d2aad  push 4 
005d2aaf  push esi 
005d2ab0  mov ebx, eax 
005d2ab2  call dword ptr [edx + 0x358] 
005d2ab8  push eax 
005d2ab9  lea eax, [ebp - 0x1c] 
005d2abc  push eax 
005d2abd  call edi 
005d2abf  push eax 
005d2ac0  lea ecx, [ebp - 0x40] 
005d2ac3  push ecx 
005d2ac4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d2aca  add esp, 0x10 
005d2acd  push eax 
005d2ace  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d2ad4  push eax 
005d2ad5  lea edx, [ebp - 0x20] 
005d2ad8  push edx 
005d2ad9  call edi 
005d2adb  mov esi, eax 
005d2add  mov dword ptr [ebp - 0x48], 7 
005d2ae4  mov dword ptr [ebp - 0x50], 2 
005d2aeb  mov eax, dword ptr [esi] 
005d2aed  lea ecx, [ebp - 0x24] 
005d2af0  push ecx 
005d2af1  lea edx, [ebp - 0x50] 
005d2af4  push edx 
005d2af5  push esi 
005d2af6  call dword ptr [eax + 0x24] 
005d2af9  test eax, eax 
005d2afb  jge 0x5d2b0c 
005d2afd  push 0x24 
005d2aff  push 0x40c928 
005d2b04  push esi 
005d2b05  push eax 
005d2b06  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2b0c  mov eax, dword ptr [ebp - 0x24] 
005d2b0f  mov ecx, dword ptr [eax] 
005d2b11  lea edx, [ebp - 0x28] 
005d2b14  push edx 
005d2b15  push eax 
005d2b16  mov esi, eax 
005d2b18  call dword ptr [ecx + 0x34] 
005d2b1b  test eax, eax 
005d2b1d  jge 0x5d2b2e 
005d2b1f  push 0x34 
005d2b21  push 0x40c970 
005d2b26  push esi 
005d2b27  push eax 
005d2b28  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2b2e  mov eax, dword ptr [ebp - 0x28] 
005d2b31  push eax 
005d2b32  lea eax, [ebp - 0x2c] 
005d2b35  mov dword ptr [ebp - 0x28], 0 
005d2b3c  mov esi, dword ptr [ebx] 
005d2b3e  push eax 
005d2b3f  call edi 
005d2b41  push eax 
005d2b42  push ebx 
005d2b43  call dword ptr [esi + 0x5c] 
005d2b46  test eax, eax 
005d2b48  jge 0x5d2ccb 
005d2b4e  jmp 0x5d2cbc 
005d2b53  mov edx, dword ptr [ebp - 0x9c] 
005d2b59  push edx 
005d2b5a  push 0x410274 
005d2b5f  call ebx 
005d2b61  test eax, eax 
005d2b63  jne 0x5d2cff 
005d2b69  sub esp, 0x10 
005d2b6c  mov ebx, esp 
005d2b6e  mov ecx, 8 
005d2b73  mov dword ptr [ebx], ecx 
005d2b75  mov dword ptr [ebp - 0x60], ecx 
005d2b78  mov edi, ecx 
005d2b7a  mov ecx, dword ptr [ebp - 0x5c] 
005d2b7d  mov dword ptr [ebx + 4], ecx 
005d2b80  sub esp, 0x10 
005d2b83  mov eax, 0x4130c4 
005d2b88  mov dword ptr [ebx + 8], eax 
005d2b8b  mov dword ptr [ebp - 0x58], eax 
005d2b8e  mov eax, dword ptr [ebp - 0x54] 
005d2b91  mov dword ptr [ebx + 0xc], eax 
005d2b94  mov eax, dword ptr [ebp - 0x6c] 
005d2b97  mov ecx, esp 
005d2b99  mov dword ptr [ecx], edi 
005d2b9b  mov dword ptr [ecx + 4], eax 
005d2b9e  mov edx, 0x4130fc 
005d2ba3  mov dword ptr [ecx + 8], edx 
005d2ba6  mov edx, dword ptr [ebp - 0x64] 
005d2ba9  mov dword ptr [ecx + 0xc], edx 
005d2bac  mov edx, dword ptr [ebp - 0x7c] 
005d2baf  sub esp, 0x10 
005d2bb2  mov ecx, esp 
005d2bb4  mov eax, 3 
005d2bb9  mov dword ptr [ecx], eax 
005d2bbb  mov dword ptr [ecx + 4], edx 
005d2bbe  xor eax, eax 
005d2bc0  mov dword ptr [ecx + 8], eax 
005d2bc3  mov eax, dword ptr [ebp - 0x74] 
005d2bc6  push 3 
005d2bc8  push 0x1d 
005d2bca  mov dword ptr [ecx + 0xc], eax 
005d2bcd  mov ecx, dword ptr [esi] 
005d2bcf  push esi 
005d2bd0  call dword ptr [ecx + 0x34c] 
005d2bd6  mov edi, dword ptr [0x5ea358] 
005d2bdc  push eax 
005d2bdd  lea edx, [ebp - 0x1c] 
005d2be0  push edx 
005d2be1  call edi 
005d2be3  push eax 
005d2be4  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d2bea  add esp, 0x3c 
005d2bed  lea ecx, [ebp - 0x1c] 
005d2bf0  call dword ptr [0x5ea514] __vbaFreeObj
005d2bf6  mov edx, 0x40ebe0 
005d2bfb  mov ecx, 0x5e0068 
005d2c00  call dword ptr [0x5ea474] __vbaStrCopy
005d2c06  mov eax, dword ptr [esi] 
005d2c08  push esi 
005d2c09  call dword ptr [eax + 0x328] 
005d2c0f  push eax 
005d2c10  lea ecx, [ebp - 0x30] 
005d2c13  push ecx 
005d2c14  call edi 
005d2c16  mov edx, dword ptr [esi] 
005d2c18  push 0x40c928 
005d2c1d  push 0 
005d2c1f  push 4 
005d2c21  push esi 
005d2c22  mov ebx, eax 
005d2c24  call dword ptr [edx + 0x358] 
005d2c2a  push eax 
005d2c2b  lea eax, [ebp - 0x1c] 
005d2c2e  push eax 
005d2c2f  call edi 
005d2c31  push eax 
005d2c32  lea ecx, [ebp - 0x40] 
005d2c35  push ecx 
005d2c36  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d2c3c  add esp, 0x10 
005d2c3f  push eax 
005d2c40  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d2c46  push eax 
005d2c47  lea edx, [ebp - 0x20] 
005d2c4a  push edx 
005d2c4b  call edi 
005d2c4d  mov esi, eax 
005d2c4f  mov dword ptr [ebp - 0x48], 6 
005d2c56  lea ecx, [ebp - 0x24] 
005d2c59  push ecx 
005d2c5a  lea edx, [ebp - 0x50] 
005d2c5d  push edx 
005d2c5e  mov dword ptr [ebp - 0x50], 2 
005d2c65  mov eax, dword ptr [esi] 
005d2c67  push esi 
005d2c68  call dword ptr [eax + 0x24] 
005d2c6b  test eax, eax 
005d2c6d  jge 0x5d2c7e 
005d2c6f  push 0x24 
005d2c71  push 0x40c928 
005d2c76  push esi 
005d2c77  push eax 
005d2c78  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2c7e  mov eax, dword ptr [ebp - 0x24] 
005d2c81  mov ecx, dword ptr [eax] 
005d2c83  lea edx, [ebp - 0x28] 
005d2c86  push edx 
005d2c87  push eax 
005d2c88  mov esi, eax 
005d2c8a  call dword ptr [ecx + 0x34] 
005d2c8d  test eax, eax 
005d2c8f  jge 0x5d2ca0 
005d2c91  push 0x34 
005d2c93  push 0x40c970 
005d2c98  push esi 
005d2c99  push eax 
005d2c9a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2ca0  mov eax, dword ptr [ebp - 0x28] 
005d2ca3  push eax 
005d2ca4  lea eax, [ebp - 0x2c] 
005d2ca7  mov dword ptr [ebp - 0x28], 0 
005d2cae  mov esi, dword ptr [ebx] 
005d2cb0  push eax 
005d2cb1  call edi 
005d2cb3  push eax 
005d2cb4  push ebx 
005d2cb5  call dword ptr [esi + 0x5c] 
005d2cb8  test eax, eax 
005d2cba  jge 0x5d2ccb 
005d2cbc  push 0x5c 
005d2cbe  push 0x40c980 
005d2cc3  push ebx 
005d2cc4  push eax 
005d2cc5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2ccb  lea ecx, [ebp - 0x30] 
005d2cce  push ecx 
005d2ccf  lea edx, [ebp - 0x2c] 
005d2cd2  push edx 
005d2cd3  lea eax, [ebp - 0x24] 
005d2cd6  push eax 
005d2cd7  lea ecx, [ebp - 0x20] 
005d2cda  push ecx 
005d2cdb  lea edx, [ebp - 0x1c] 
005d2cde  push edx 
005d2cdf  push 5 
005d2ce1  call dword ptr [0x5ea300] __vbaFreeObjList
005d2ce7  add esp, 0x18 
005d2cea  lea eax, [ebp - 0x50] 
005d2ced  push eax 
005d2cee  lea ecx, [ebp - 0x40] 
005d2cf1  push ecx 
005d2cf2  push 2 
005d2cf4  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d2cfa  add esp, 0xc 
005d2cfd  xor edi, edi 
005d2cff  mov dword ptr [ebp - 4], edi 
005d2d02  push 0x5d2d56 
005d2d07  jmp 0x5d2d49 
005d2d09  lea ecx, [ebp - 0x18] 
005d2d0c  call dword ptr [0x5ea510] __vbaFreeStr
005d2d12  lea edx, [ebp - 0x30] 
005d2d15  push edx 
005d2d16  lea eax, [ebp - 0x2c] 
005d2d19  push eax 
005d2d1a  lea ecx, [ebp - 0x28] 
005d2d1d  push ecx 
005d2d1e  lea edx, [ebp - 0x24] 
005d2d21  push edx 
005d2d22  lea eax, [ebp - 0x20] 
005d2d25  push eax 
005d2d26  lea ecx, [ebp - 0x1c] 
005d2d29  push ecx 
005d2d2a  push 6 
005d2d2c  call dword ptr [0x5ea300] __vbaFreeObjList
005d2d32  add esp, 0x1c 
005d2d35  lea edx, [ebp - 0x50] 
005d2d38  push edx 
005d2d39  lea eax, [ebp - 0x40] 
005d2d3c  push eax 
005d2d3d  push 2 
005d2d3f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d2d45  add esp, 0xc 
005d2d48  ret  
005d2d49  lea ecx, [ebp - 0x9c] 
005d2d4f  jmp dword ptr [0x5ea510] __vbaFreeStr
005d2d55  ret  
005d2d56  mov eax, dword ptr [ebp + 8] 
005d2d59  mov ecx, dword ptr [eax] 
005d2d5b  push eax 
005d2d5c  call dword ptr [ecx + 8] 
005d2d5f  mov ecx, dword ptr [ebp - 0x14] 
005d2d62  mov eax, dword ptr [ebp - 4] 
005d2d65  pop edi 
005d2d66  pop esi 
005d2d67  mov dword ptr fs:[0], ecx 
005d2d6e  pop ebx 
005d2d6f  mov esp, ebp 
005d2d71  pop ebp 
005d2d72  ret 4 
005d2d75  nop  
005d2d76  nop  
005d2d77  nop  
005d2d78  nop  
005d2d79  nop  
005d2d7a  nop  
005d2d7b  nop  
005d2d7c  nop  
005d2d7d  nop  
005d2d7e  nop  
005d2d7f  nop  
