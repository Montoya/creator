005b20f0  push ebp 
005b20f1  mov ebp, esp 
005b20f3  sub esp, 8 
005b20f6  push 0x402376 
005b20fb  mov eax, dword ptr fs:[0] 
005b2101  push eax 
005b2102  mov dword ptr fs:[0], esp 
005b2109  sub esp, 0xfc 
005b210f  mov eax, dword ptr [ebp + 8] 
005b2112  movsx eax, word ptr [eax] 
005b2115  xor ecx, ecx 
005b2117  cmp eax, -1 
005b211a  push ebx 
005b211b  push esi 
005b211c  push edi 
005b211d  mov dword ptr [ebp - 8], esp 
005b2120  mov dword ptr [ebp - 4], 0x401e80 
005b2127  mov dword ptr [ebp - 0x14], ecx 
005b212a  mov dword ptr [ebp - 0x18], ecx 
005b212d  mov dword ptr [ebp - 0x1c], ecx 
005b2130  mov dword ptr [ebp - 0x20], ecx 
005b2133  mov dword ptr [ebp - 0x24], ecx 
005b2136  mov dword ptr [ebp - 0x28], ecx 
005b2139  mov dword ptr [ebp - 0x2c], ecx 
005b213c  mov dword ptr [ebp - 0x3c], ecx 
005b213f  mov dword ptr [ebp - 0x4c], ecx 
005b2142  mov dword ptr [ebp - 0x5c], ecx 
005b2145  mov dword ptr [ebp - 0x60], ecx 
005b2148  mov dword ptr [ebp - 0x88], ecx 
005b214e  je 0x5b3ae3 
005b2154  cmp eax, ecx 
005b2156  jne 0x5b507c 
005b215c  mov eax, dword ptr [0x5e0600] 
005b2161  cmp eax, ecx 
005b2163  mov word ptr [0x5e059c], cx 
005b216a  jne 0x5b2185 
005b216c  mov ebx, dword ptr [0x5ea460] 
005b2172  push 0x5e0600 
005b2177  push 0x40a204 
005b217c  call ebx 
005b217e  mov eax, dword ptr [0x5e0600] 
005b2183  jmp 0x5b218b 
005b2185  mov ebx, dword ptr [0x5ea460] 
005b218b  mov ecx, dword ptr [eax] 
005b218d  push eax 
005b218e  call dword ptr [ecx + 0x34c] 
005b2194  mov esi, dword ptr [0x5ea358] 
005b219a  push eax 
005b219b  lea edx, [ebp - 0x18] 
005b219e  push edx 
005b219f  call esi 
005b21a1  lea ecx, [ebp - 0x14] 
005b21a4  mov edi, eax 
005b21a6  mov eax, dword ptr [edi] 
005b21a8  push ecx 
005b21a9  push edi 
005b21aa  call dword ptr [eax + 0xb8] 
005b21b0  test eax, eax 
005b21b2  jge 0x5b21c6 
005b21b4  push 0xb8 
005b21b9  push 0x40c980 
005b21be  push edi 
005b21bf  push eax 
005b21c0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b21c6  mov edx, dword ptr [ebp - 0x14] 
005b21c9  push edx 
005b21ca  push 0x41227c 
005b21cf  call dword ptr [0x5ea3bc] __vbaStrCmp
005b21d5  mov edi, eax 
005b21d7  neg edi 
005b21d9  sbb edi, edi 
005b21db  inc edi 
005b21dc  lea ecx, [ebp - 0x14] 
005b21df  neg edi 
005b21e1  call dword ptr [0x5ea510] __vbaFreeStr
005b21e7  lea ecx, [ebp - 0x18] 
005b21ea  call dword ptr [0x5ea514] __vbaFreeObj
005b21f0  test di, di 
005b21f3  je 0x5b2b11 
005b21f9  mov eax, dword ptr [0x5e0600] 
005b21fe  test eax, eax 
005b2200  jne 0x5b2213 
005b2202  push 0x5e0600 
005b2207  push 0x40a204 
005b220c  call ebx 
005b220e  mov eax, dword ptr [0x5e0600] 
005b2213  mov ecx, dword ptr [eax] 
005b2215  push eax 
005b2216  call dword ptr [ecx + 0x34c] 
005b221c  push eax 
005b221d  lea edx, [ebp - 0x18] 
005b2220  push edx 
005b2221  call esi 
005b2223  mov edi, eax 
005b2225  mov eax, dword ptr [edi] 
005b2227  push -1 
005b2229  push edi 
005b222a  call dword ptr [eax + 0x84] 
005b2230  test eax, eax 
005b2232  jge 0x5b2246 
005b2234  push 0x84 
005b2239  push 0x40c980 
005b223e  push edi 
005b223f  push eax 
005b2240  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2246  lea ecx, [ebp - 0x18] 
005b2249  call dword ptr [0x5ea514] __vbaFreeObj
005b224f  mov edx, 0x5e0224 
005b2254  lea ecx, [ebp - 0x88] 
005b225a  call dword ptr [0x5ea4d0] __vbaVarCopy
005b2260  mov edi, dword ptr [0x5ea3c0] 
005b2266  lea ecx, [ebp - 0x88] 
005b226c  push ecx 
005b226d  lea edx, [ebp - 0x5c] 
005b2270  mov ebx, 0x8002 
005b2275  push edx 
005b2276  mov dword ptr [ebp - 0x54], 0 
005b227d  mov dword ptr [ebp - 0x5c], ebx 
005b2280  call edi 
005b2282  test ax, ax 
005b2285  je 0x5b239f 
005b228b  mov eax, dword ptr [0x5e0600] 
005b2290  test eax, eax 
005b2292  jne 0x5b22a9 
005b2294  push 0x5e0600 
005b2299  push 0x40a204 
005b229e  call dword ptr [0x5ea460] __vbaNew2
005b22a4  mov eax, dword ptr [0x5e0600] 
005b22a9  mov ecx, dword ptr [eax] 
005b22ab  push eax 
005b22ac  call dword ptr [ecx + 0x34c] 
005b22b2  push eax 
005b22b3  lea edx, [ebp - 0x2c] 
005b22b6  push edx 
005b22b7  call esi 
005b22b9  mov dword ptr [ebp - 0x74], eax 
005b22bc  mov eax, dword ptr [0x5e0600] 
005b22c1  test eax, eax 
005b22c3  jne 0x5b22da 
005b22c5  push 0x5e0600 
005b22ca  push 0x40a204 
005b22cf  call dword ptr [0x5ea460] __vbaNew2
005b22d5  mov eax, dword ptr [0x5e0600] 
005b22da  mov ecx, dword ptr [eax] 
005b22dc  push 0x40c928 
005b22e1  push 0 
005b22e3  push 4 
005b22e5  push eax 
005b22e6  call dword ptr [ecx + 0x3c4] 
005b22ec  push eax 
005b22ed  lea edx, [ebp - 0x18] 
005b22f0  push edx 
005b22f1  call esi 
005b22f3  push eax 
005b22f4  lea eax, [ebp - 0x3c] 
005b22f7  push eax 
005b22f8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b22fe  add esp, 0x10 
005b2301  push eax 
005b2302  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b2308  push eax 
005b2309  lea ecx, [ebp - 0x1c] 
005b230c  push ecx 
005b230d  call esi 
005b230f  mov edi, eax 
005b2311  lea eax, [ebp - 0x20] 
005b2314  push eax 
005b2315  lea ecx, [ebp - 0x4c] 
005b2318  push ecx 
005b2319  mov dword ptr [ebp - 0x44], 5 
005b2320  mov dword ptr [ebp - 0x4c], 2 
005b2327  mov edx, dword ptr [edi] 
005b2329  push edi 
005b232a  call dword ptr [edx + 0x24] 
005b232d  test eax, eax 
005b232f  jge 0x5b2344 
005b2331  mov ebx, dword ptr [0x5ea324] 
005b2337  push 0x24 
005b2339  push 0x40c928 
005b233e  push edi 
005b233f  push eax 
005b2340  call ebx 
005b2342  jmp 0x5b234a 
005b2344  mov ebx, dword ptr [0x5ea324] 
005b234a  mov eax, dword ptr [ebp - 0x20] 
005b234d  mov edx, dword ptr [eax] 
005b234f  lea ecx, [ebp - 0x24] 
005b2352  push ecx 
005b2353  push eax 
005b2354  mov edi, eax 
005b2356  call dword ptr [edx + 0x34] 
005b2359  test eax, eax 
005b235b  jge 0x5b2368 
005b235d  push 0x34 
005b235f  push 0x40c970 
005b2364  push edi 
005b2365  push eax 
005b2366  call ebx 
005b2368  mov eax, dword ptr [ebp - 0x24] 
005b236b  mov edx, dword ptr [ebp - 0x74] 
005b236e  push eax 
005b236f  lea eax, [ebp - 0x28] 
005b2372  mov dword ptr [ebp - 0x24], 0 
005b2379  mov edi, dword ptr [edx] 
005b237b  push eax 
005b237c  call esi 
005b237e  mov dword ptr [ebp - 0xf4], edi 
005b2384  mov edi, dword ptr [ebp - 0x74] 
005b2387  mov ecx, dword ptr [ebp - 0xf4] 
005b238d  push eax 
005b238e  push edi 
005b238f  call dword ptr [ecx + 0x5c] 
005b2392  test eax, eax 
005b2394  jge 0x5b2ad9 
005b239a  jmp 0x5b2ace 
005b239f  lea eax, [ebp - 0x88] 
005b23a5  push eax 
005b23a6  lea ecx, [ebp - 0x5c] 
005b23a9  push ecx 
005b23aa  mov dword ptr [ebp - 0x54], 1 
005b23b1  mov dword ptr [ebp - 0x5c], ebx 
005b23b4  call edi 
005b23b6  test ax, ax 
005b23b9  je 0x5b24d3 
005b23bf  mov eax, dword ptr [0x5e0600] 
005b23c4  test eax, eax 
005b23c6  jne 0x5b23dd 
005b23c8  push 0x5e0600 
005b23cd  push 0x40a204 
005b23d2  call dword ptr [0x5ea460] __vbaNew2
005b23d8  mov eax, dword ptr [0x5e0600] 
005b23dd  mov edx, dword ptr [eax] 
005b23df  push eax 
005b23e0  call dword ptr [edx + 0x34c] 
005b23e6  push eax 
005b23e7  lea eax, [ebp - 0x2c] 
005b23ea  push eax 
005b23eb  call esi 
005b23ed  mov dword ptr [ebp - 0x74], eax 
005b23f0  mov eax, dword ptr [0x5e0600] 
005b23f5  test eax, eax 
005b23f7  jne 0x5b240e 
005b23f9  push 0x5e0600 
005b23fe  push 0x40a204 
005b2403  call dword ptr [0x5ea460] __vbaNew2
005b2409  mov eax, dword ptr [0x5e0600] 
005b240e  mov ecx, dword ptr [eax] 
005b2410  push 0x40c928 
005b2415  push 0 
005b2417  push 4 
005b2419  push eax 
005b241a  call dword ptr [ecx + 0x3c4] 
005b2420  push eax 
005b2421  lea edx, [ebp - 0x18] 
005b2424  push edx 
005b2425  call esi 
005b2427  push eax 
005b2428  lea eax, [ebp - 0x3c] 
005b242b  push eax 
005b242c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b2432  add esp, 0x10 
005b2435  push eax 
005b2436  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b243c  push eax 
005b243d  lea ecx, [ebp - 0x1c] 
005b2440  push ecx 
005b2441  call esi 
005b2443  mov edi, eax 
005b2445  lea eax, [ebp - 0x20] 
005b2448  push eax 
005b2449  lea ecx, [ebp - 0x4c] 
005b244c  push ecx 
005b244d  mov dword ptr [ebp - 0x44], 8 
005b2454  mov dword ptr [ebp - 0x4c], 2 
005b245b  mov edx, dword ptr [edi] 
005b245d  push edi 
005b245e  call dword ptr [edx + 0x24] 
005b2461  test eax, eax 
005b2463  jge 0x5b2478 
005b2465  mov ebx, dword ptr [0x5ea324] 
005b246b  push 0x24 
005b246d  push 0x40c928 
005b2472  push edi 
005b2473  push eax 
005b2474  call ebx 
005b2476  jmp 0x5b247e 
005b2478  mov ebx, dword ptr [0x5ea324] 
005b247e  mov eax, dword ptr [ebp - 0x20] 
005b2481  mov edx, dword ptr [eax] 
005b2483  lea ecx, [ebp - 0x24] 
005b2486  push ecx 
005b2487  push eax 
005b2488  mov edi, eax 
005b248a  call dword ptr [edx + 0x34] 
005b248d  test eax, eax 
005b248f  jge 0x5b249c 
005b2491  push 0x34 
005b2493  push 0x40c970 
005b2498  push edi 
005b2499  push eax 
005b249a  call ebx 
005b249c  mov eax, dword ptr [ebp - 0x24] 
005b249f  mov edx, dword ptr [ebp - 0x74] 
005b24a2  push eax 
005b24a3  lea eax, [ebp - 0x28] 
005b24a6  mov dword ptr [ebp - 0x24], 0 
005b24ad  mov edi, dword ptr [edx] 
005b24af  push eax 
005b24b0  call esi 
005b24b2  mov dword ptr [ebp - 0xf8], edi 
005b24b8  mov edi, dword ptr [ebp - 0x74] 
005b24bb  mov ecx, dword ptr [ebp - 0xf8] 
005b24c1  push eax 
005b24c2  push edi 
005b24c3  call dword ptr [ecx + 0x5c] 
005b24c6  test eax, eax 
005b24c8  jge 0x5b2ad9 
005b24ce  jmp 0x5b2ace 
005b24d3  lea eax, [ebp - 0x88] 
005b24d9  push eax 
005b24da  lea ecx, [ebp - 0x5c] 
005b24dd  push ecx 
005b24de  mov dword ptr [ebp - 0x54], 2 
005b24e5  mov dword ptr [ebp - 0x5c], ebx 
005b24e8  call edi 
005b24ea  test ax, ax 
005b24ed  je 0x5b2607 
005b24f3  mov eax, dword ptr [0x5e0600] 
005b24f8  test eax, eax 
005b24fa  jne 0x5b2511 
005b24fc  push 0x5e0600 
005b2501  push 0x40a204 
005b2506  call dword ptr [0x5ea460] __vbaNew2
005b250c  mov eax, dword ptr [0x5e0600] 
005b2511  mov edx, dword ptr [eax] 
005b2513  push eax 
005b2514  call dword ptr [edx + 0x34c] 
005b251a  push eax 
005b251b  lea eax, [ebp - 0x2c] 
005b251e  push eax 
005b251f  call esi 
005b2521  mov dword ptr [ebp - 0x74], eax 
005b2524  mov eax, dword ptr [0x5e0600] 
005b2529  test eax, eax 
005b252b  jne 0x5b2542 
005b252d  push 0x5e0600 
005b2532  push 0x40a204 
005b2537  call dword ptr [0x5ea460] __vbaNew2
005b253d  mov eax, dword ptr [0x5e0600] 
005b2542  mov ecx, dword ptr [eax] 
005b2544  push 0x40c928 
005b2549  push 0 
005b254b  push 4 
005b254d  push eax 
005b254e  call dword ptr [ecx + 0x3c4] 
005b2554  push eax 
005b2555  lea edx, [ebp - 0x18] 
005b2558  push edx 
005b2559  call esi 
005b255b  push eax 
005b255c  lea eax, [ebp - 0x3c] 
005b255f  push eax 
005b2560  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b2566  add esp, 0x10 
005b2569  push eax 
005b256a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b2570  push eax 
005b2571  lea ecx, [ebp - 0x1c] 
005b2574  push ecx 
005b2575  call esi 
005b2577  mov edi, eax 
005b2579  lea eax, [ebp - 0x20] 
005b257c  push eax 
005b257d  lea ecx, [ebp - 0x4c] 
005b2580  push ecx 
005b2581  mov dword ptr [ebp - 0x44], 9 
005b2588  mov dword ptr [ebp - 0x4c], 2 
005b258f  mov edx, dword ptr [edi] 
005b2591  push edi 
005b2592  call dword ptr [edx + 0x24] 
005b2595  test eax, eax 
005b2597  jge 0x5b25ac 
005b2599  mov ebx, dword ptr [0x5ea324] 
005b259f  push 0x24 
005b25a1  push 0x40c928 
005b25a6  push edi 
005b25a7  push eax 
005b25a8  call ebx 
005b25aa  jmp 0x5b25b2 
005b25ac  mov ebx, dword ptr [0x5ea324] 
005b25b2  mov eax, dword ptr [ebp - 0x20] 
005b25b5  mov edx, dword ptr [eax] 
005b25b7  lea ecx, [ebp - 0x24] 
005b25ba  push ecx 
005b25bb  push eax 
005b25bc  mov edi, eax 
005b25be  call dword ptr [edx + 0x34] 
005b25c1  test eax, eax 
005b25c3  jge 0x5b25d0 
005b25c5  push 0x34 
005b25c7  push 0x40c970 
005b25cc  push edi 
005b25cd  push eax 
005b25ce  call ebx 
005b25d0  mov eax, dword ptr [ebp - 0x24] 
005b25d3  mov edx, dword ptr [ebp - 0x74] 
005b25d6  push eax 
005b25d7  lea eax, [ebp - 0x28] 
005b25da  mov dword ptr [ebp - 0x24], 0 
005b25e1  mov edi, dword ptr [edx] 
005b25e3  push eax 
005b25e4  call esi 
005b25e6  mov dword ptr [ebp - 0xfc], edi 
005b25ec  mov edi, dword ptr [ebp - 0x74] 
005b25ef  mov ecx, dword ptr [ebp - 0xfc] 
005b25f5  push eax 
005b25f6  push edi 
005b25f7  call dword ptr [ecx + 0x5c] 
005b25fa  test eax, eax 
005b25fc  jge 0x5b2ad9 
005b2602  jmp 0x5b2ace 
005b2607  lea eax, [ebp - 0x88] 
005b260d  push eax 
005b260e  lea ecx, [ebp - 0x5c] 
005b2611  push ecx 
005b2612  mov dword ptr [ebp - 0x54], 3 
005b2619  mov dword ptr [ebp - 0x5c], ebx 
005b261c  call edi 
005b261e  test ax, ax 
005b2621  je 0x5b273b 
005b2627  mov eax, dword ptr [0x5e0600] 
005b262c  test eax, eax 
005b262e  jne 0x5b2645 
005b2630  push 0x5e0600 
005b2635  push 0x40a204 
005b263a  call dword ptr [0x5ea460] __vbaNew2
005b2640  mov eax, dword ptr [0x5e0600] 
005b2645  mov edx, dword ptr [eax] 
005b2647  push eax 
005b2648  call dword ptr [edx + 0x34c] 
005b264e  push eax 
005b264f  lea eax, [ebp - 0x2c] 
005b2652  push eax 
005b2653  call esi 
005b2655  mov dword ptr [ebp - 0x74], eax 
005b2658  mov eax, dword ptr [0x5e0600] 
005b265d  test eax, eax 
005b265f  jne 0x5b2676 
005b2661  push 0x5e0600 
005b2666  push 0x40a204 
005b266b  call dword ptr [0x5ea460] __vbaNew2
005b2671  mov eax, dword ptr [0x5e0600] 
005b2676  mov ecx, dword ptr [eax] 
005b2678  push 0x40c928 
005b267d  push 0 
005b267f  push 4 
005b2681  push eax 
005b2682  call dword ptr [ecx + 0x3c4] 
005b2688  push eax 
005b2689  lea edx, [ebp - 0x18] 
005b268c  push edx 
005b268d  call esi 
005b268f  push eax 
005b2690  lea eax, [ebp - 0x3c] 
005b2693  push eax 
005b2694  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b269a  add esp, 0x10 
005b269d  push eax 
005b269e  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b26a4  push eax 
005b26a5  lea ecx, [ebp - 0x1c] 
005b26a8  push ecx 
005b26a9  call esi 
005b26ab  mov edi, eax 
005b26ad  lea eax, [ebp - 0x20] 
005b26b0  push eax 
005b26b1  lea ecx, [ebp - 0x4c] 
005b26b4  push ecx 
005b26b5  mov dword ptr [ebp - 0x44], 6 
005b26bc  mov dword ptr [ebp - 0x4c], 2 
005b26c3  mov edx, dword ptr [edi] 
005b26c5  push edi 
005b26c6  call dword ptr [edx + 0x24] 
005b26c9  test eax, eax 
005b26cb  jge 0x5b26e0 
005b26cd  mov ebx, dword ptr [0x5ea324] 
005b26d3  push 0x24 
005b26d5  push 0x40c928 
005b26da  push edi 
005b26db  push eax 
005b26dc  call ebx 
005b26de  jmp 0x5b26e6 
005b26e0  mov ebx, dword ptr [0x5ea324] 
005b26e6  mov eax, dword ptr [ebp - 0x20] 
005b26e9  mov edx, dword ptr [eax] 
005b26eb  lea ecx, [ebp - 0x24] 
005b26ee  push ecx 
005b26ef  push eax 
005b26f0  mov edi, eax 
005b26f2  call dword ptr [edx + 0x34] 
005b26f5  test eax, eax 
005b26f7  jge 0x5b2704 
005b26f9  push 0x34 
005b26fb  push 0x40c970 
005b2700  push edi 
005b2701  push eax 
005b2702  call ebx 
005b2704  mov eax, dword ptr [ebp - 0x24] 
005b2707  mov edx, dword ptr [ebp - 0x74] 
005b270a  push eax 
005b270b  lea eax, [ebp - 0x28] 
005b270e  mov dword ptr [ebp - 0x24], 0 
005b2715  mov edi, dword ptr [edx] 
005b2717  push eax 
005b2718  call esi 
005b271a  mov dword ptr [ebp - 0x100], edi 
005b2720  mov edi, dword ptr [ebp - 0x74] 
005b2723  mov ecx, dword ptr [ebp - 0x100] 
005b2729  push eax 
005b272a  push edi 
005b272b  call dword ptr [ecx + 0x5c] 
005b272e  test eax, eax 
005b2730  jge 0x5b2ad9 
005b2736  jmp 0x5b2ace 
005b273b  lea eax, [ebp - 0x88] 
005b2741  push eax 
005b2742  lea ecx, [ebp - 0x5c] 
005b2745  push ecx 
005b2746  mov dword ptr [ebp - 0x54], 4 
005b274d  mov dword ptr [ebp - 0x5c], ebx 
005b2750  call edi 
005b2752  test ax, ax 
005b2755  je 0x5b286f 
005b275b  mov eax, dword ptr [0x5e0600] 
005b2760  test eax, eax 
005b2762  jne 0x5b2779 
005b2764  push 0x5e0600 
005b2769  push 0x40a204 
005b276e  call dword ptr [0x5ea460] __vbaNew2
005b2774  mov eax, dword ptr [0x5e0600] 
005b2779  mov edx, dword ptr [eax] 
005b277b  push eax 
005b277c  call dword ptr [edx + 0x34c] 
005b2782  push eax 
005b2783  lea eax, [ebp - 0x2c] 
005b2786  push eax 
005b2787  call esi 
005b2789  mov dword ptr [ebp - 0x74], eax 
005b278c  mov eax, dword ptr [0x5e0600] 
005b2791  test eax, eax 
005b2793  jne 0x5b27aa 
005b2795  push 0x5e0600 
005b279a  push 0x40a204 
005b279f  call dword ptr [0x5ea460] __vbaNew2
005b27a5  mov eax, dword ptr [0x5e0600] 
005b27aa  mov ecx, dword ptr [eax] 
005b27ac  push 0x40c928 
005b27b1  push 0 
005b27b3  push 4 
005b27b5  push eax 
005b27b6  call dword ptr [ecx + 0x3c4] 
005b27bc  push eax 
005b27bd  lea edx, [ebp - 0x18] 
005b27c0  push edx 
005b27c1  call esi 
005b27c3  push eax 
005b27c4  lea eax, [ebp - 0x3c] 
005b27c7  push eax 
005b27c8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b27ce  add esp, 0x10 
005b27d1  push eax 
005b27d2  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b27d8  push eax 
005b27d9  lea ecx, [ebp - 0x1c] 
005b27dc  push ecx 
005b27dd  call esi 
005b27df  mov edi, eax 
005b27e1  lea eax, [ebp - 0x20] 
005b27e4  push eax 
005b27e5  lea ecx, [ebp - 0x4c] 
005b27e8  push ecx 
005b27e9  mov dword ptr [ebp - 0x44], 7 
005b27f0  mov dword ptr [ebp - 0x4c], 2 
005b27f7  mov edx, dword ptr [edi] 
005b27f9  push edi 
005b27fa  call dword ptr [edx + 0x24] 
005b27fd  test eax, eax 
005b27ff  jge 0x5b2814 
005b2801  mov ebx, dword ptr [0x5ea324] 
005b2807  push 0x24 
005b2809  push 0x40c928 
005b280e  push edi 
005b280f  push eax 
005b2810  call ebx 
005b2812  jmp 0x5b281a 
005b2814  mov ebx, dword ptr [0x5ea324] 
005b281a  mov eax, dword ptr [ebp - 0x20] 
005b281d  mov edx, dword ptr [eax] 
005b281f  lea ecx, [ebp - 0x24] 
005b2822  push ecx 
005b2823  push eax 
005b2824  mov edi, eax 
005b2826  call dword ptr [edx + 0x34] 
005b2829  test eax, eax 
005b282b  jge 0x5b2838 
005b282d  push 0x34 
005b282f  push 0x40c970 
005b2834  push edi 
005b2835  push eax 
005b2836  call ebx 
005b2838  mov eax, dword ptr [ebp - 0x24] 
005b283b  mov edx, dword ptr [ebp - 0x74] 
005b283e  push eax 
005b283f  lea eax, [ebp - 0x28] 
005b2842  mov dword ptr [ebp - 0x24], 0 
005b2849  mov edi, dword ptr [edx] 
005b284b  push eax 
005b284c  call esi 
005b284e  mov dword ptr [ebp - 0x104], edi 
005b2854  mov edi, dword ptr [ebp - 0x74] 
005b2857  mov ecx, dword ptr [ebp - 0x104] 
005b285d  push eax 
005b285e  push edi 
005b285f  call dword ptr [ecx + 0x5c] 
005b2862  test eax, eax 
005b2864  jge 0x5b2ad9 
005b286a  jmp 0x5b2ace 
005b286f  lea eax, [ebp - 0x88] 
005b2875  push eax 
005b2876  lea ecx, [ebp - 0x5c] 
005b2879  push ecx 
005b287a  mov dword ptr [ebp - 0x54], 5 
005b2881  mov dword ptr [ebp - 0x5c], ebx 
005b2884  call edi 
005b2886  test ax, ax 
005b2889  je 0x5b29a3 
005b288f  mov eax, dword ptr [0x5e0600] 
005b2894  test eax, eax 
005b2896  jne 0x5b28ad 
005b2898  push 0x5e0600 
005b289d  push 0x40a204 
005b28a2  call dword ptr [0x5ea460] __vbaNew2
005b28a8  mov eax, dword ptr [0x5e0600] 
005b28ad  mov edx, dword ptr [eax] 
005b28af  push eax 
005b28b0  call dword ptr [edx + 0x34c] 
005b28b6  push eax 
005b28b7  lea eax, [ebp - 0x2c] 
005b28ba  push eax 
005b28bb  call esi 
005b28bd  mov dword ptr [ebp - 0x74], eax 
005b28c0  mov eax, dword ptr [0x5e0600] 
005b28c5  test eax, eax 
005b28c7  jne 0x5b28de 
005b28c9  push 0x5e0600 
005b28ce  push 0x40a204 
005b28d3  call dword ptr [0x5ea460] __vbaNew2
005b28d9  mov eax, dword ptr [0x5e0600] 
005b28de  mov ecx, dword ptr [eax] 
005b28e0  push 0x40c928 
005b28e5  push 0 
005b28e7  push 4 
005b28e9  push eax 
005b28ea  call dword ptr [ecx + 0x3c4] 
005b28f0  push eax 
005b28f1  lea edx, [ebp - 0x18] 
005b28f4  push edx 
005b28f5  call esi 
005b28f7  push eax 
005b28f8  lea eax, [ebp - 0x3c] 
005b28fb  push eax 
005b28fc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b2902  add esp, 0x10 
005b2905  push eax 
005b2906  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b290c  push eax 
005b290d  lea ecx, [ebp - 0x1c] 
005b2910  push ecx 
005b2911  call esi 
005b2913  mov edi, eax 
005b2915  lea eax, [ebp - 0x20] 
005b2918  push eax 
005b2919  lea ecx, [ebp - 0x4c] 
005b291c  push ecx 
005b291d  mov dword ptr [ebp - 0x44], 0xb 
005b2924  mov dword ptr [ebp - 0x4c], 2 
005b292b  mov edx, dword ptr [edi] 
005b292d  push edi 
005b292e  call dword ptr [edx + 0x24] 
005b2931  test eax, eax 
005b2933  jge 0x5b2948 
005b2935  mov ebx, dword ptr [0x5ea324] 
005b293b  push 0x24 
005b293d  push 0x40c928 
005b2942  push edi 
005b2943  push eax 
005b2944  call ebx 
005b2946  jmp 0x5b294e 
005b2948  mov ebx, dword ptr [0x5ea324] 
005b294e  mov eax, dword ptr [ebp - 0x20] 
005b2951  mov edx, dword ptr [eax] 
005b2953  lea ecx, [ebp - 0x24] 
005b2956  push ecx 
005b2957  push eax 
005b2958  mov edi, eax 
005b295a  call dword ptr [edx + 0x34] 
005b295d  test eax, eax 
005b295f  jge 0x5b296c 
005b2961  push 0x34 
005b2963  push 0x40c970 
005b2968  push edi 
005b2969  push eax 
005b296a  call ebx 
005b296c  mov eax, dword ptr [ebp - 0x24] 
005b296f  mov edx, dword ptr [ebp - 0x74] 
005b2972  push eax 
005b2973  lea eax, [ebp - 0x28] 
005b2976  mov dword ptr [ebp - 0x24], 0 
005b297d  mov edi, dword ptr [edx] 
005b297f  push eax 
005b2980  call esi 
005b2982  mov dword ptr [ebp - 0x108], edi 
005b2988  mov edi, dword ptr [ebp - 0x74] 
005b298b  mov ecx, dword ptr [ebp - 0x108] 
005b2991  push eax 
005b2992  push edi 
005b2993  call dword ptr [ecx + 0x5c] 
005b2996  test eax, eax 
005b2998  jge 0x5b2ad9 
005b299e  jmp 0x5b2ace 
005b29a3  lea eax, [ebp - 0x88] 
005b29a9  push eax 
005b29aa  lea ecx, [ebp - 0x5c] 
005b29ad  push ecx 
005b29ae  mov dword ptr [ebp - 0x54], 6 
005b29b5  mov dword ptr [ebp - 0x5c], ebx 
005b29b8  call edi 
005b29ba  test ax, ax 
005b29bd  je 0x5b2b0b 
005b29c3  mov eax, dword ptr [0x5e0600] 
005b29c8  test eax, eax 
005b29ca  jne 0x5b29e1 
005b29cc  push 0x5e0600 
005b29d1  push 0x40a204 
005b29d6  call dword ptr [0x5ea460] __vbaNew2
005b29dc  mov eax, dword ptr [0x5e0600] 
005b29e1  mov edx, dword ptr [eax] 
005b29e3  push eax 
005b29e4  call dword ptr [edx + 0x34c] 
005b29ea  push eax 
005b29eb  lea eax, [ebp - 0x2c] 
005b29ee  push eax 
005b29ef  call esi 
005b29f1  mov dword ptr [ebp - 0x74], eax 
005b29f4  mov eax, dword ptr [0x5e0600] 
005b29f9  test eax, eax 
005b29fb  jne 0x5b2a12 
005b29fd  push 0x5e0600 
005b2a02  push 0x40a204 
005b2a07  call dword ptr [0x5ea460] __vbaNew2
005b2a0d  mov eax, dword ptr [0x5e0600] 
005b2a12  mov ecx, dword ptr [eax] 
005b2a14  push 0x40c928 
005b2a19  push 0 
005b2a1b  push 4 
005b2a1d  push eax 
005b2a1e  call dword ptr [ecx + 0x3c4] 
005b2a24  push eax 
005b2a25  lea edx, [ebp - 0x18] 
005b2a28  push edx 
005b2a29  call esi 
005b2a2b  push eax 
005b2a2c  lea eax, [ebp - 0x3c] 
005b2a2f  push eax 
005b2a30  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b2a36  add esp, 0x10 
005b2a39  push eax 
005b2a3a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b2a40  push eax 
005b2a41  lea ecx, [ebp - 0x1c] 
005b2a44  push ecx 
005b2a45  call esi 
005b2a47  mov edi, eax 
005b2a49  lea eax, [ebp - 0x20] 
005b2a4c  push eax 
005b2a4d  lea ecx, [ebp - 0x4c] 
005b2a50  push ecx 
005b2a51  mov dword ptr [ebp - 0x44], 0xa 
005b2a58  mov dword ptr [ebp - 0x4c], 2 
005b2a5f  mov edx, dword ptr [edi] 
005b2a61  push edi 
005b2a62  call dword ptr [edx + 0x24] 
005b2a65  test eax, eax 
005b2a67  jge 0x5b2a7c 
005b2a69  mov ebx, dword ptr [0x5ea324] 
005b2a6f  push 0x24 
005b2a71  push 0x40c928 
005b2a76  push edi 
005b2a77  push eax 
005b2a78  call ebx 
005b2a7a  jmp 0x5b2a82 
005b2a7c  mov ebx, dword ptr [0x5ea324] 
005b2a82  mov eax, dword ptr [ebp - 0x20] 
005b2a85  mov edx, dword ptr [eax] 
005b2a87  lea ecx, [ebp - 0x24] 
005b2a8a  push ecx 
005b2a8b  push eax 
005b2a8c  mov edi, eax 
005b2a8e  call dword ptr [edx + 0x34] 
005b2a91  test eax, eax 
005b2a93  jge 0x5b2aa0 
005b2a95  push 0x34 
005b2a97  push 0x40c970 
005b2a9c  push edi 
005b2a9d  push eax 
005b2a9e  call ebx 
005b2aa0  mov eax, dword ptr [ebp - 0x24] 
005b2aa3  mov edx, dword ptr [ebp - 0x74] 
005b2aa6  push eax 
005b2aa7  lea eax, [ebp - 0x28] 
005b2aaa  mov dword ptr [ebp - 0x24], 0 
005b2ab1  mov edi, dword ptr [edx] 
005b2ab3  push eax 
005b2ab4  call esi 
005b2ab6  mov dword ptr [ebp - 0x10c], edi 
005b2abc  mov edi, dword ptr [ebp - 0x74] 
005b2abf  mov ecx, dword ptr [ebp - 0x10c] 
005b2ac5  push eax 
005b2ac6  push edi 
005b2ac7  call dword ptr [ecx + 0x5c] 
005b2aca  test eax, eax 
005b2acc  jge 0x5b2ad9 
005b2ace  push 0x5c 
005b2ad0  push 0x40c980 
005b2ad5  push edi 
005b2ad6  push eax 
005b2ad7  call ebx 
005b2ad9  lea edx, [ebp - 0x2c] 
005b2adc  push edx 
005b2add  lea eax, [ebp - 0x28] 
005b2ae0  push eax 
005b2ae1  lea ecx, [ebp - 0x20] 
005b2ae4  push ecx 
005b2ae5  lea edx, [ebp - 0x1c] 
005b2ae8  push edx 
005b2ae9  lea eax, [ebp - 0x18] 
005b2aec  push eax 
005b2aed  push 5 
005b2aef  call dword ptr [0x5ea300] __vbaFreeObjList
005b2af5  add esp, 0x18 
005b2af8  lea ecx, [ebp - 0x4c] 
005b2afb  push ecx 
005b2afc  lea edx, [ebp - 0x3c] 
005b2aff  push edx 
005b2b00  push 2 
005b2b02  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b2b08  add esp, 0xc 
005b2b0b  mov ebx, dword ptr [0x5ea460] 
005b2b11  mov eax, dword ptr [0x5e0600] 
005b2b16  test eax, eax 
005b2b18  jne 0x5b2b2b 
005b2b1a  push 0x5e0600 
005b2b1f  push 0x40a204 
005b2b24  call ebx 
005b2b26  mov eax, dword ptr [0x5e0600] 
005b2b2b  mov ecx, dword ptr [eax] 
005b2b2d  push eax 
005b2b2e  call dword ptr [ecx + 0x348] 
005b2b34  push eax 
005b2b35  lea edx, [ebp - 0x18] 
005b2b38  push edx 
005b2b39  call esi 
005b2b3b  lea ecx, [ebp - 0x14] 
005b2b3e  mov edi, eax 
005b2b40  mov eax, dword ptr [edi] 
005b2b42  push ecx 
005b2b43  push edi 
005b2b44  call dword ptr [eax + 0xb8] 
005b2b4a  test eax, eax 
005b2b4c  jge 0x5b2b60 
005b2b4e  push 0xb8 
005b2b53  push 0x40c980 
005b2b58  push edi 
005b2b59  push eax 
005b2b5a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2b60  mov edx, dword ptr [ebp - 0x14] 
005b2b63  push edx 
005b2b64  push 0x41227c 
005b2b69  call dword ptr [0x5ea3bc] __vbaStrCmp
005b2b6f  mov edi, eax 
005b2b71  neg edi 
005b2b73  sbb edi, edi 
005b2b75  inc edi 
005b2b76  lea ecx, [ebp - 0x14] 
005b2b79  neg edi 
005b2b7b  call dword ptr [0x5ea510] __vbaFreeStr
005b2b81  lea ecx, [ebp - 0x18] 
005b2b84  call dword ptr [0x5ea514] __vbaFreeObj
005b2b8a  test di, di 
005b2b8d  je 0x5b2d1e 
005b2b93  mov eax, dword ptr [0x5e0600] 
005b2b98  test eax, eax 
005b2b9a  jne 0x5b2bad 
005b2b9c  push 0x5e0600 
005b2ba1  push 0x40a204 
005b2ba6  call ebx 
005b2ba8  mov eax, dword ptr [0x5e0600] 
005b2bad  mov ecx, dword ptr [eax] 
005b2baf  push eax 
005b2bb0  call dword ptr [ecx + 0x348] 
005b2bb6  push eax 
005b2bb7  lea edx, [ebp - 0x18] 
005b2bba  push edx 
005b2bbb  call esi 
005b2bbd  mov edi, eax 
005b2bbf  mov eax, dword ptr [edi] 
005b2bc1  push -1 
005b2bc3  push edi 
005b2bc4  call dword ptr [eax + 0x84] 
005b2bca  test eax, eax 
005b2bcc  jge 0x5b2be0 
005b2bce  push 0x84 
005b2bd3  push 0x40c980 
005b2bd8  push edi 
005b2bd9  push eax 
005b2bda  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2be0  lea ecx, [ebp - 0x18] 
005b2be3  call dword ptr [0x5ea514] __vbaFreeObj
005b2be9  mov eax, dword ptr [0x5e0600] 
005b2bee  test eax, eax 
005b2bf0  jne 0x5b2c03 
005b2bf2  push 0x5e0600 
005b2bf7  push 0x40a204 
005b2bfc  call ebx 
005b2bfe  mov eax, dword ptr [0x5e0600] 
005b2c03  mov ecx, dword ptr [eax] 
005b2c05  push eax 
005b2c06  call dword ptr [ecx + 0x348] 
005b2c0c  push eax 
005b2c0d  lea edx, [ebp - 0x2c] 
005b2c10  push edx 
005b2c11  call esi 
005b2c13  mov ebx, eax 
005b2c15  mov eax, dword ptr [0x5e0600] 
005b2c1a  test eax, eax 
005b2c1c  jne 0x5b2c33 
005b2c1e  push 0x5e0600 
005b2c23  push 0x40a204 
005b2c28  call dword ptr [0x5ea460] __vbaNew2
005b2c2e  mov eax, dword ptr [0x5e0600] 
005b2c33  mov ecx, dword ptr [eax] 
005b2c35  push 0x40c928 
005b2c3a  push 0 
005b2c3c  push 4 
005b2c3e  push eax 
005b2c3f  call dword ptr [ecx + 0x3c8] 
005b2c45  push eax 
005b2c46  lea edx, [ebp - 0x18] 
005b2c49  push edx 
005b2c4a  call esi 
005b2c4c  push eax 
005b2c4d  lea eax, [ebp - 0x3c] 
005b2c50  push eax 
005b2c51  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b2c57  add esp, 0x10 
005b2c5a  push eax 
005b2c5b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b2c61  push eax 
005b2c62  lea ecx, [ebp - 0x1c] 
005b2c65  push ecx 
005b2c66  call esi 
005b2c68  mov edi, eax 
005b2c6a  lea eax, [ebp - 0x20] 
005b2c6d  push eax 
005b2c6e  lea ecx, [ebp - 0x4c] 
005b2c71  push ecx 
005b2c72  mov dword ptr [ebp - 0x44], 1 
005b2c79  mov dword ptr [ebp - 0x4c], 2 
005b2c80  mov edx, dword ptr [edi] 
005b2c82  push edi 
005b2c83  call dword ptr [edx + 0x24] 
005b2c86  test eax, eax 
005b2c88  jge 0x5b2c99 
005b2c8a  push 0x24 
005b2c8c  push 0x40c928 
005b2c91  push edi 
005b2c92  push eax 
005b2c93  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2c99  mov eax, dword ptr [ebp - 0x20] 
005b2c9c  mov edx, dword ptr [eax] 
005b2c9e  lea ecx, [ebp - 0x24] 
005b2ca1  push ecx 
005b2ca2  push eax 
005b2ca3  mov edi, eax 
005b2ca5  call dword ptr [edx + 0x34] 
005b2ca8  test eax, eax 
005b2caa  jge 0x5b2cbb 
005b2cac  push 0x34 
005b2cae  push 0x40c970 
005b2cb3  push edi 
005b2cb4  push eax 
005b2cb5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2cbb  mov eax, dword ptr [ebp - 0x24] 
005b2cbe  push eax 
005b2cbf  lea edx, [ebp - 0x28] 
005b2cc2  mov dword ptr [ebp - 0x24], 0 
005b2cc9  mov edi, dword ptr [ebx] 
005b2ccb  push edx 
005b2ccc  call esi 
005b2cce  push eax 
005b2ccf  push ebx 
005b2cd0  call dword ptr [edi + 0x5c] 
005b2cd3  test eax, eax 
005b2cd5  jge 0x5b2ce6 
005b2cd7  push 0x5c 
005b2cd9  push 0x40c980 
005b2cde  push ebx 
005b2cdf  push eax 
005b2ce0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2ce6  lea eax, [ebp - 0x2c] 
005b2ce9  push eax 
005b2cea  lea ecx, [ebp - 0x28] 
005b2ced  push ecx 
005b2cee  lea edx, [ebp - 0x20] 
005b2cf1  push edx 
005b2cf2  lea eax, [ebp - 0x1c] 
005b2cf5  push eax 
005b2cf6  lea ecx, [ebp - 0x18] 
005b2cf9  push ecx 
005b2cfa  push 5 
005b2cfc  call dword ptr [0x5ea300] __vbaFreeObjList
005b2d02  add esp, 0x18 
005b2d05  lea edx, [ebp - 0x4c] 
005b2d08  push edx 
005b2d09  lea eax, [ebp - 0x3c] 
005b2d0c  push eax 
005b2d0d  push 2 
005b2d0f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b2d15  mov ebx, dword ptr [0x5ea460] 
005b2d1b  add esp, 0xc 
005b2d1e  mov eax, dword ptr [0x5e0600] 
005b2d23  test eax, eax 
005b2d25  jne 0x5b2d38 
005b2d27  push 0x5e0600 
005b2d2c  push 0x40a204 
005b2d31  call ebx 
005b2d33  mov eax, dword ptr [0x5e0600] 
005b2d38  mov ecx, dword ptr [eax] 
005b2d3a  push eax 
005b2d3b  call dword ptr [ecx + 0x344] 
005b2d41  push eax 
005b2d42  lea edx, [ebp - 0x18] 
005b2d45  push edx 
005b2d46  call esi 
005b2d48  lea ecx, [ebp - 0x14] 
005b2d4b  mov edi, eax 
005b2d4d  mov eax, dword ptr [edi] 
005b2d4f  push ecx 
005b2d50  push edi 
005b2d51  call dword ptr [eax + 0xb8] 
005b2d57  test eax, eax 
005b2d59  jge 0x5b2d6d 
005b2d5b  push 0xb8 
005b2d60  push 0x40c980 
005b2d65  push edi 
005b2d66  push eax 
005b2d67  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2d6d  mov edx, dword ptr [ebp - 0x14] 
005b2d70  push edx 
005b2d71  push 0x41227c 
005b2d76  call dword ptr [0x5ea3bc] __vbaStrCmp
005b2d7c  mov edi, eax 
005b2d7e  neg edi 
005b2d80  sbb edi, edi 
005b2d82  inc edi 
005b2d83  lea ecx, [ebp - 0x14] 
005b2d86  neg edi 
005b2d88  call dword ptr [0x5ea510] __vbaFreeStr
005b2d8e  lea ecx, [ebp - 0x18] 
005b2d91  call dword ptr [0x5ea514] __vbaFreeObj
005b2d97  test di, di 
005b2d9a  je 0x5b2f2b 
005b2da0  mov eax, dword ptr [0x5e0600] 
005b2da5  test eax, eax 
005b2da7  jne 0x5b2dba 
005b2da9  push 0x5e0600 
005b2dae  push 0x40a204 
005b2db3  call ebx 
005b2db5  mov eax, dword ptr [0x5e0600] 
005b2dba  mov ecx, dword ptr [eax] 
005b2dbc  push eax 
005b2dbd  call dword ptr [ecx + 0x344] 
005b2dc3  push eax 
005b2dc4  lea edx, [ebp - 0x18] 
005b2dc7  push edx 
005b2dc8  call esi 
005b2dca  mov edi, eax 
005b2dcc  mov eax, dword ptr [edi] 
005b2dce  push -1 
005b2dd0  push edi 
005b2dd1  call dword ptr [eax + 0x84] 
005b2dd7  test eax, eax 
005b2dd9  jge 0x5b2ded 
005b2ddb  push 0x84 
005b2de0  push 0x40c980 
005b2de5  push edi 
005b2de6  push eax 
005b2de7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2ded  lea ecx, [ebp - 0x18] 
005b2df0  call dword ptr [0x5ea514] __vbaFreeObj
005b2df6  mov eax, dword ptr [0x5e0600] 
005b2dfb  test eax, eax 
005b2dfd  jne 0x5b2e10 
005b2dff  push 0x5e0600 
005b2e04  push 0x40a204 
005b2e09  call ebx 
005b2e0b  mov eax, dword ptr [0x5e0600] 
005b2e10  mov ecx, dword ptr [eax] 
005b2e12  push eax 
005b2e13  call dword ptr [ecx + 0x344] 
005b2e19  push eax 
005b2e1a  lea edx, [ebp - 0x2c] 
005b2e1d  push edx 
005b2e1e  call esi 
005b2e20  mov ebx, eax 
005b2e22  mov eax, dword ptr [0x5e0600] 
005b2e27  test eax, eax 
005b2e29  jne 0x5b2e40 
005b2e2b  push 0x5e0600 
005b2e30  push 0x40a204 
005b2e35  call dword ptr [0x5ea460] __vbaNew2
005b2e3b  mov eax, dword ptr [0x5e0600] 
005b2e40  mov ecx, dword ptr [eax] 
005b2e42  push 0x40c928 
005b2e47  push 0 
005b2e49  push 4 
005b2e4b  push eax 
005b2e4c  call dword ptr [ecx + 0x3c0] 
005b2e52  push eax 
005b2e53  lea edx, [ebp - 0x18] 
005b2e56  push edx 
005b2e57  call esi 
005b2e59  push eax 
005b2e5a  lea eax, [ebp - 0x3c] 
005b2e5d  push eax 
005b2e5e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b2e64  add esp, 0x10 
005b2e67  push eax 
005b2e68  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b2e6e  push eax 
005b2e6f  lea ecx, [ebp - 0x1c] 
005b2e72  push ecx 
005b2e73  call esi 
005b2e75  mov edi, eax 
005b2e77  lea eax, [ebp - 0x20] 
005b2e7a  push eax 
005b2e7b  lea ecx, [ebp - 0x4c] 
005b2e7e  push ecx 
005b2e7f  mov dword ptr [ebp - 0x44], 1 
005b2e86  mov dword ptr [ebp - 0x4c], 2 
005b2e8d  mov edx, dword ptr [edi] 
005b2e8f  push edi 
005b2e90  call dword ptr [edx + 0x24] 
005b2e93  test eax, eax 
005b2e95  jge 0x5b2ea6 
005b2e97  push 0x24 
005b2e99  push 0x40c928 
005b2e9e  push edi 
005b2e9f  push eax 
005b2ea0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2ea6  mov eax, dword ptr [ebp - 0x20] 
005b2ea9  mov edx, dword ptr [eax] 
005b2eab  lea ecx, [ebp - 0x24] 
005b2eae  push ecx 
005b2eaf  push eax 
005b2eb0  mov edi, eax 
005b2eb2  call dword ptr [edx + 0x34] 
005b2eb5  test eax, eax 
005b2eb7  jge 0x5b2ec8 
005b2eb9  push 0x34 
005b2ebb  push 0x40c970 
005b2ec0  push edi 
005b2ec1  push eax 
005b2ec2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2ec8  mov eax, dword ptr [ebp - 0x24] 
005b2ecb  push eax 
005b2ecc  lea edx, [ebp - 0x28] 
005b2ecf  mov dword ptr [ebp - 0x24], 0 
005b2ed6  mov edi, dword ptr [ebx] 
005b2ed8  push edx 
005b2ed9  call esi 
005b2edb  push eax 
005b2edc  push ebx 
005b2edd  call dword ptr [edi + 0x5c] 
005b2ee0  test eax, eax 
005b2ee2  jge 0x5b2ef3 
005b2ee4  push 0x5c 
005b2ee6  push 0x40c980 
005b2eeb  push ebx 
005b2eec  push eax 
005b2eed  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2ef3  lea eax, [ebp - 0x2c] 
005b2ef6  push eax 
005b2ef7  lea ecx, [ebp - 0x28] 
005b2efa  push ecx 
005b2efb  lea edx, [ebp - 0x20] 
005b2efe  push edx 
005b2eff  lea eax, [ebp - 0x1c] 
005b2f02  push eax 
005b2f03  lea ecx, [ebp - 0x18] 
005b2f06  push ecx 
005b2f07  push 5 
005b2f09  call dword ptr [0x5ea300] __vbaFreeObjList
005b2f0f  add esp, 0x18 
005b2f12  lea edx, [ebp - 0x4c] 
005b2f15  push edx 
005b2f16  lea eax, [ebp - 0x3c] 
005b2f19  push eax 
005b2f1a  push 2 
005b2f1c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b2f22  mov ebx, dword ptr [0x5ea460] 
005b2f28  add esp, 0xc 
005b2f2b  mov eax, dword ptr [0x5e0600] 
005b2f30  test eax, eax 
005b2f32  jne 0x5b2f45 
005b2f34  push 0x5e0600 
005b2f39  push 0x40a204 
005b2f3e  call ebx 
005b2f40  mov eax, dword ptr [0x5e0600] 
005b2f45  mov ecx, dword ptr [eax] 
005b2f47  push eax 
005b2f48  call dword ptr [ecx + 0x340] 
005b2f4e  push eax 
005b2f4f  lea edx, [ebp - 0x18] 
005b2f52  push edx 
005b2f53  call esi 
005b2f55  lea ecx, [ebp - 0x14] 
005b2f58  mov edi, eax 
005b2f5a  mov eax, dword ptr [edi] 
005b2f5c  push ecx 
005b2f5d  push edi 
005b2f5e  call dword ptr [eax + 0xb8] 
005b2f64  test eax, eax 
005b2f66  jge 0x5b2f7a 
005b2f68  push 0xb8 
005b2f6d  push 0x40c980 
005b2f72  push edi 
005b2f73  push eax 
005b2f74  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2f7a  mov edx, dword ptr [ebp - 0x14] 
005b2f7d  push edx 
005b2f7e  push 0x41227c 
005b2f83  call dword ptr [0x5ea3bc] __vbaStrCmp
005b2f89  mov edi, eax 
005b2f8b  neg edi 
005b2f8d  sbb edi, edi 
005b2f8f  inc edi 
005b2f90  lea ecx, [ebp - 0x14] 
005b2f93  neg edi 
005b2f95  call dword ptr [0x5ea510] __vbaFreeStr
005b2f9b  lea ecx, [ebp - 0x18] 
005b2f9e  call dword ptr [0x5ea514] __vbaFreeObj
005b2fa4  test di, di 
005b2fa7  je 0x5b3138 
005b2fad  mov eax, dword ptr [0x5e0600] 
005b2fb2  test eax, eax 
005b2fb4  jne 0x5b2fc7 
005b2fb6  push 0x5e0600 
005b2fbb  push 0x40a204 
005b2fc0  call ebx 
005b2fc2  mov eax, dword ptr [0x5e0600] 
005b2fc7  mov ecx, dword ptr [eax] 
005b2fc9  push eax 
005b2fca  call dword ptr [ecx + 0x340] 
005b2fd0  push eax 
005b2fd1  lea edx, [ebp - 0x18] 
005b2fd4  push edx 
005b2fd5  call esi 
005b2fd7  mov edi, eax 
005b2fd9  mov eax, dword ptr [edi] 
005b2fdb  push -1 
005b2fdd  push edi 
005b2fde  call dword ptr [eax + 0x84] 
005b2fe4  test eax, eax 
005b2fe6  jge 0x5b2ffa 
005b2fe8  push 0x84 
005b2fed  push 0x40c980 
005b2ff2  push edi 
005b2ff3  push eax 
005b2ff4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2ffa  lea ecx, [ebp - 0x18] 
005b2ffd  call dword ptr [0x5ea514] __vbaFreeObj
005b3003  mov eax, dword ptr [0x5e0600] 
005b3008  test eax, eax 
005b300a  jne 0x5b301d 
005b300c  push 0x5e0600 
005b3011  push 0x40a204 
005b3016  call ebx 
005b3018  mov eax, dword ptr [0x5e0600] 
005b301d  mov ecx, dword ptr [eax] 
005b301f  push eax 
005b3020  call dword ptr [ecx + 0x340] 
005b3026  push eax 
005b3027  lea edx, [ebp - 0x2c] 
005b302a  push edx 
005b302b  call esi 
005b302d  mov ebx, eax 
005b302f  mov eax, dword ptr [0x5e0600] 
005b3034  test eax, eax 
005b3036  jne 0x5b304d 
005b3038  push 0x5e0600 
005b303d  push 0x40a204 
005b3042  call dword ptr [0x5ea460] __vbaNew2
005b3048  mov eax, dword ptr [0x5e0600] 
005b304d  mov ecx, dword ptr [eax] 
005b304f  push 0x40c928 
005b3054  push 0 
005b3056  push 4 
005b3058  push eax 
005b3059  call dword ptr [ecx + 0x3bc] 
005b305f  push eax 
005b3060  lea edx, [ebp - 0x18] 
005b3063  push edx 
005b3064  call esi 
005b3066  push eax 
005b3067  lea eax, [ebp - 0x3c] 
005b306a  push eax 
005b306b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b3071  add esp, 0x10 
005b3074  push eax 
005b3075  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b307b  push eax 
005b307c  lea ecx, [ebp - 0x1c] 
005b307f  push ecx 
005b3080  call esi 
005b3082  mov edi, eax 
005b3084  lea eax, [ebp - 0x20] 
005b3087  push eax 
005b3088  lea ecx, [ebp - 0x4c] 
005b308b  push ecx 
005b308c  mov dword ptr [ebp - 0x44], 1 
005b3093  mov dword ptr [ebp - 0x4c], 2 
005b309a  mov edx, dword ptr [edi] 
005b309c  push edi 
005b309d  call dword ptr [edx + 0x24] 
005b30a0  test eax, eax 
005b30a2  jge 0x5b30b3 
005b30a4  push 0x24 
005b30a6  push 0x40c928 
005b30ab  push edi 
005b30ac  push eax 
005b30ad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b30b3  mov eax, dword ptr [ebp - 0x20] 
005b30b6  mov edx, dword ptr [eax] 
005b30b8  lea ecx, [ebp - 0x24] 
005b30bb  push ecx 
005b30bc  push eax 
005b30bd  mov edi, eax 
005b30bf  call dword ptr [edx + 0x34] 
005b30c2  test eax, eax 
005b30c4  jge 0x5b30d5 
005b30c6  push 0x34 
005b30c8  push 0x40c970 
005b30cd  push edi 
005b30ce  push eax 
005b30cf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b30d5  mov eax, dword ptr [ebp - 0x24] 
005b30d8  push eax 
005b30d9  lea edx, [ebp - 0x28] 
005b30dc  mov dword ptr [ebp - 0x24], 0 
005b30e3  mov edi, dword ptr [ebx] 
005b30e5  push edx 
005b30e6  call esi 
005b30e8  push eax 
005b30e9  push ebx 
005b30ea  call dword ptr [edi + 0x5c] 
005b30ed  test eax, eax 
005b30ef  jge 0x5b3100 
005b30f1  push 0x5c 
005b30f3  push 0x40c980 
005b30f8  push ebx 
005b30f9  push eax 
005b30fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3100  lea eax, [ebp - 0x2c] 
005b3103  push eax 
005b3104  lea ecx, [ebp - 0x28] 
005b3107  push ecx 
005b3108  lea edx, [ebp - 0x20] 
005b310b  push edx 
005b310c  lea eax, [ebp - 0x1c] 
005b310f  push eax 
005b3110  lea ecx, [ebp - 0x18] 
005b3113  push ecx 
005b3114  push 5 
005b3116  call dword ptr [0x5ea300] __vbaFreeObjList
005b311c  add esp, 0x18 
005b311f  lea edx, [ebp - 0x4c] 
005b3122  push edx 
005b3123  lea eax, [ebp - 0x3c] 
005b3126  push eax 
005b3127  push 2 
005b3129  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b312f  mov ebx, dword ptr [0x5ea460] 
005b3135  add esp, 0xc 
005b3138  mov eax, dword ptr [0x5e0600] 
005b313d  test eax, eax 
005b313f  jne 0x5b3152 
005b3141  push 0x5e0600 
005b3146  push 0x40a204 
005b314b  call ebx 
005b314d  mov eax, dword ptr [0x5e0600] 
005b3152  mov ecx, dword ptr [eax] 
005b3154  push eax 
005b3155  call dword ptr [ecx + 0x33c] 
005b315b  push eax 
005b315c  lea edx, [ebp - 0x18] 
005b315f  push edx 
005b3160  call esi 
005b3162  lea ecx, [ebp - 0x14] 
005b3165  mov edi, eax 
005b3167  mov eax, dword ptr [edi] 
005b3169  push ecx 
005b316a  push edi 
005b316b  call dword ptr [eax + 0xb8] 
005b3171  test eax, eax 
005b3173  jge 0x5b3187 
005b3175  push 0xb8 
005b317a  push 0x40c980 
005b317f  push edi 
005b3180  push eax 
005b3181  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3187  mov edx, dword ptr [ebp - 0x14] 
005b318a  push edx 
005b318b  push 0x41227c 
005b3190  call dword ptr [0x5ea3bc] __vbaStrCmp
005b3196  mov edi, eax 
005b3198  neg edi 
005b319a  sbb edi, edi 
005b319c  inc edi 
005b319d  lea ecx, [ebp - 0x14] 
005b31a0  neg edi 
005b31a2  call dword ptr [0x5ea510] __vbaFreeStr
005b31a8  lea ecx, [ebp - 0x18] 
005b31ab  call dword ptr [0x5ea514] __vbaFreeObj
005b31b1  test di, di 
005b31b4  je 0x5b3345 
005b31ba  mov eax, dword ptr [0x5e0600] 
005b31bf  test eax, eax 
005b31c1  jne 0x5b31d4 
005b31c3  push 0x5e0600 
005b31c8  push 0x40a204 
005b31cd  call ebx 
005b31cf  mov eax, dword ptr [0x5e0600] 
005b31d4  mov ecx, dword ptr [eax] 
005b31d6  push eax 
005b31d7  call dword ptr [ecx + 0x33c] 
005b31dd  push eax 
005b31de  lea edx, [ebp - 0x18] 
005b31e1  push edx 
005b31e2  call esi 
005b31e4  mov edi, eax 
005b31e6  mov eax, dword ptr [edi] 
005b31e8  push -1 
005b31ea  push edi 
005b31eb  call dword ptr [eax + 0x84] 
005b31f1  test eax, eax 
005b31f3  jge 0x5b3207 
005b31f5  push 0x84 
005b31fa  push 0x40c980 
005b31ff  push edi 
005b3200  push eax 
005b3201  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3207  lea ecx, [ebp - 0x18] 
005b320a  call dword ptr [0x5ea514] __vbaFreeObj
005b3210  mov eax, dword ptr [0x5e0600] 
005b3215  test eax, eax 
005b3217  jne 0x5b322a 
005b3219  push 0x5e0600 
005b321e  push 0x40a204 
005b3223  call ebx 
005b3225  mov eax, dword ptr [0x5e0600] 
005b322a  mov ecx, dword ptr [eax] 
005b322c  push eax 
005b322d  call dword ptr [ecx + 0x33c] 
005b3233  push eax 
005b3234  lea edx, [ebp - 0x2c] 
005b3237  push edx 
005b3238  call esi 
005b323a  mov ebx, eax 
005b323c  mov eax, dword ptr [0x5e0600] 
005b3241  test eax, eax 
005b3243  jne 0x5b325a 
005b3245  push 0x5e0600 
005b324a  push 0x40a204 
005b324f  call dword ptr [0x5ea460] __vbaNew2
005b3255  mov eax, dword ptr [0x5e0600] 
005b325a  mov ecx, dword ptr [eax] 
005b325c  push 0x40c928 
005b3261  push 0 
005b3263  push 4 
005b3265  push eax 
005b3266  call dword ptr [ecx + 0x3b8] 
005b326c  push eax 
005b326d  lea edx, [ebp - 0x18] 
005b3270  push edx 
005b3271  call esi 
005b3273  push eax 
005b3274  lea eax, [ebp - 0x3c] 
005b3277  push eax 
005b3278  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b327e  add esp, 0x10 
005b3281  push eax 
005b3282  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b3288  push eax 
005b3289  lea ecx, [ebp - 0x1c] 
005b328c  push ecx 
005b328d  call esi 
005b328f  mov edi, eax 
005b3291  lea eax, [ebp - 0x20] 
005b3294  push eax 
005b3295  lea ecx, [ebp - 0x4c] 
005b3298  push ecx 
005b3299  mov dword ptr [ebp - 0x44], 1 
005b32a0  mov dword ptr [ebp - 0x4c], 2 
005b32a7  mov edx, dword ptr [edi] 
005b32a9  push edi 
005b32aa  call dword ptr [edx + 0x24] 
005b32ad  test eax, eax 
005b32af  jge 0x5b32c0 
005b32b1  push 0x24 
005b32b3  push 0x40c928 
005b32b8  push edi 
005b32b9  push eax 
005b32ba  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b32c0  mov eax, dword ptr [ebp - 0x20] 
005b32c3  mov edx, dword ptr [eax] 
005b32c5  lea ecx, [ebp - 0x24] 
005b32c8  push ecx 
005b32c9  push eax 
005b32ca  mov edi, eax 
005b32cc  call dword ptr [edx + 0x34] 
005b32cf  test eax, eax 
005b32d1  jge 0x5b32e2 
005b32d3  push 0x34 
005b32d5  push 0x40c970 
005b32da  push edi 
005b32db  push eax 
005b32dc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b32e2  mov eax, dword ptr [ebp - 0x24] 
005b32e5  push eax 
005b32e6  lea edx, [ebp - 0x28] 
005b32e9  mov dword ptr [ebp - 0x24], 0 
005b32f0  mov edi, dword ptr [ebx] 
005b32f2  push edx 
005b32f3  call esi 
005b32f5  push eax 
005b32f6  push ebx 
005b32f7  call dword ptr [edi + 0x5c] 
005b32fa  test eax, eax 
005b32fc  jge 0x5b330d 
005b32fe  push 0x5c 
005b3300  push 0x40c980 
005b3305  push ebx 
005b3306  push eax 
005b3307  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b330d  lea eax, [ebp - 0x2c] 
005b3310  push eax 
005b3311  lea ecx, [ebp - 0x28] 
005b3314  push ecx 
005b3315  lea edx, [ebp - 0x20] 
005b3318  push edx 
005b3319  lea eax, [ebp - 0x1c] 
005b331c  push eax 
005b331d  lea ecx, [ebp - 0x18] 
005b3320  push ecx 
005b3321  push 5 
005b3323  call dword ptr [0x5ea300] __vbaFreeObjList
005b3329  add esp, 0x18 
005b332c  lea edx, [ebp - 0x4c] 
005b332f  push edx 
005b3330  lea eax, [ebp - 0x3c] 
005b3333  push eax 
005b3334  push 2 
005b3336  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b333c  mov ebx, dword ptr [0x5ea460] 
005b3342  add esp, 0xc 
005b3345  mov eax, dword ptr [0x5e0600] 
005b334a  test eax, eax 
005b334c  jne 0x5b335f 
005b334e  push 0x5e0600 
005b3353  push 0x40a204 
005b3358  call ebx 
005b335a  mov eax, dword ptr [0x5e0600] 
005b335f  mov ecx, dword ptr [eax] 
005b3361  push eax 
005b3362  call dword ptr [ecx + 0x330] 
005b3368  push eax 
005b3369  lea edx, [ebp - 0x18] 
005b336c  push edx 
005b336d  call esi 
005b336f  lea ecx, [ebp - 0x14] 
005b3372  mov edi, eax 
005b3374  mov eax, dword ptr [edi] 
005b3376  push ecx 
005b3377  push edi 
005b3378  call dword ptr [eax + 0xb8] 
005b337e  test eax, eax 
005b3380  jge 0x5b3394 
005b3382  push 0xb8 
005b3387  push 0x40c980 
005b338c  push edi 
005b338d  push eax 
005b338e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3394  mov edx, dword ptr [ebp - 0x14] 
005b3397  push edx 
005b3398  push 0x41227c 
005b339d  call dword ptr [0x5ea3bc] __vbaStrCmp
005b33a3  mov edi, eax 
005b33a5  neg edi 
005b33a7  sbb edi, edi 
005b33a9  inc edi 
005b33aa  lea ecx, [ebp - 0x14] 
005b33ad  neg edi 
005b33af  call dword ptr [0x5ea510] __vbaFreeStr
005b33b5  lea ecx, [ebp - 0x18] 
005b33b8  call dword ptr [0x5ea514] __vbaFreeObj
005b33be  test di, di 
005b33c1  je 0x5b3552 
005b33c7  mov eax, dword ptr [0x5e0600] 
005b33cc  test eax, eax 
005b33ce  jne 0x5b33e1 
005b33d0  push 0x5e0600 
005b33d5  push 0x40a204 
005b33da  call ebx 
005b33dc  mov eax, dword ptr [0x5e0600] 
005b33e1  mov ecx, dword ptr [eax] 
005b33e3  push eax 
005b33e4  call dword ptr [ecx + 0x330] 
005b33ea  push eax 
005b33eb  lea edx, [ebp - 0x18] 
005b33ee  push edx 
005b33ef  call esi 
005b33f1  mov edi, eax 
005b33f3  mov eax, dword ptr [edi] 
005b33f5  push -1 
005b33f7  push edi 
005b33f8  call dword ptr [eax + 0x84] 
005b33fe  test eax, eax 
005b3400  jge 0x5b3414 
005b3402  push 0x84 
005b3407  push 0x40c980 
005b340c  push edi 
005b340d  push eax 
005b340e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3414  lea ecx, [ebp - 0x18] 
005b3417  call dword ptr [0x5ea514] __vbaFreeObj
005b341d  mov eax, dword ptr [0x5e0600] 
005b3422  test eax, eax 
005b3424  jne 0x5b3437 
005b3426  push 0x5e0600 
005b342b  push 0x40a204 
005b3430  call ebx 
005b3432  mov eax, dword ptr [0x5e0600] 
005b3437  mov ecx, dword ptr [eax] 
005b3439  push eax 
005b343a  call dword ptr [ecx + 0x330] 
005b3440  push eax 
005b3441  lea edx, [ebp - 0x2c] 
005b3444  push edx 
005b3445  call esi 
005b3447  mov ebx, eax 
005b3449  mov eax, dword ptr [0x5e0600] 
005b344e  test eax, eax 
005b3450  jne 0x5b3467 
005b3452  push 0x5e0600 
005b3457  push 0x40a204 
005b345c  call dword ptr [0x5ea460] __vbaNew2
005b3462  mov eax, dword ptr [0x5e0600] 
005b3467  mov ecx, dword ptr [eax] 
005b3469  push 0x40c928 
005b346e  push 0 
005b3470  push 4 
005b3472  push eax 
005b3473  call dword ptr [ecx + 0x3a8] 
005b3479  push eax 
005b347a  lea edx, [ebp - 0x18] 
005b347d  push edx 
005b347e  call esi 
005b3480  push eax 
005b3481  lea eax, [ebp - 0x3c] 
005b3484  push eax 
005b3485  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b348b  add esp, 0x10 
005b348e  push eax 
005b348f  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b3495  push eax 
005b3496  lea ecx, [ebp - 0x1c] 
005b3499  push ecx 
005b349a  call esi 
005b349c  mov edi, eax 
005b349e  lea eax, [ebp - 0x20] 
005b34a1  push eax 
005b34a2  lea ecx, [ebp - 0x4c] 
005b34a5  push ecx 
005b34a6  mov dword ptr [ebp - 0x44], 1 
005b34ad  mov dword ptr [ebp - 0x4c], 2 
005b34b4  mov edx, dword ptr [edi] 
005b34b6  push edi 
005b34b7  call dword ptr [edx + 0x24] 
005b34ba  test eax, eax 
005b34bc  jge 0x5b34cd 
005b34be  push 0x24 
005b34c0  push 0x40c928 
005b34c5  push edi 
005b34c6  push eax 
005b34c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b34cd  mov eax, dword ptr [ebp - 0x20] 
005b34d0  mov edx, dword ptr [eax] 
005b34d2  lea ecx, [ebp - 0x24] 
005b34d5  push ecx 
005b34d6  push eax 
005b34d7  mov edi, eax 
005b34d9  call dword ptr [edx + 0x34] 
005b34dc  test eax, eax 
005b34de  jge 0x5b34ef 
005b34e0  push 0x34 
005b34e2  push 0x40c970 
005b34e7  push edi 
005b34e8  push eax 
005b34e9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b34ef  mov eax, dword ptr [ebp - 0x24] 
005b34f2  push eax 
005b34f3  lea edx, [ebp - 0x28] 
005b34f6  mov dword ptr [ebp - 0x24], 0 
005b34fd  mov edi, dword ptr [ebx] 
005b34ff  push edx 
005b3500  call esi 
005b3502  push eax 
005b3503  push ebx 
005b3504  call dword ptr [edi + 0x5c] 
005b3507  test eax, eax 
005b3509  jge 0x5b351a 
005b350b  push 0x5c 
005b350d  push 0x40c980 
005b3512  push ebx 
005b3513  push eax 
005b3514  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b351a  lea eax, [ebp - 0x2c] 
005b351d  push eax 
005b351e  lea ecx, [ebp - 0x28] 
005b3521  push ecx 
005b3522  lea edx, [ebp - 0x20] 
005b3525  push edx 
005b3526  lea eax, [ebp - 0x1c] 
005b3529  push eax 
005b352a  lea ecx, [ebp - 0x18] 
005b352d  push ecx 
005b352e  push 5 
005b3530  call dword ptr [0x5ea300] __vbaFreeObjList
005b3536  add esp, 0x18 
005b3539  lea edx, [ebp - 0x4c] 
005b353c  push edx 
005b353d  lea eax, [ebp - 0x3c] 
005b3540  push eax 
005b3541  push 2 
005b3543  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b3549  mov ebx, dword ptr [0x5ea460] 
005b354f  add esp, 0xc 
005b3552  mov eax, dword ptr [0x5e0600] 
005b3557  test eax, eax 
005b3559  jne 0x5b356c 
005b355b  push 0x5e0600 
005b3560  push 0x40a204 
005b3565  call ebx 
005b3567  mov eax, dword ptr [0x5e0600] 
005b356c  mov ecx, dword ptr [eax] 
005b356e  push eax 
005b356f  call dword ptr [ecx + 0x338] 
005b3575  push eax 
005b3576  lea edx, [ebp - 0x18] 
005b3579  push edx 
005b357a  call esi 
005b357c  lea ecx, [ebp - 0x14] 
005b357f  mov edi, eax 
005b3581  mov eax, dword ptr [edi] 
005b3583  push ecx 
005b3584  push edi 
005b3585  call dword ptr [eax + 0xb8] 
005b358b  test eax, eax 
005b358d  jge 0x5b35a1 
005b358f  push 0xb8 
005b3594  push 0x40c980 
005b3599  push edi 
005b359a  push eax 
005b359b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b35a1  mov edx, dword ptr [ebp - 0x14] 
005b35a4  push edx 
005b35a5  push 0x41227c 
005b35aa  call dword ptr [0x5ea3bc] __vbaStrCmp
005b35b0  mov edi, eax 
005b35b2  neg edi 
005b35b4  sbb edi, edi 
005b35b6  inc edi 
005b35b7  lea ecx, [ebp - 0x14] 
005b35ba  neg edi 
005b35bc  call dword ptr [0x5ea510] __vbaFreeStr
005b35c2  lea ecx, [ebp - 0x18] 
005b35c5  call dword ptr [0x5ea514] __vbaFreeObj
005b35cb  test di, di 
005b35ce  je 0x5b375f 
005b35d4  mov eax, dword ptr [0x5e0600] 
005b35d9  test eax, eax 
005b35db  jne 0x5b35ee 
005b35dd  push 0x5e0600 
005b35e2  push 0x40a204 
005b35e7  call ebx 
005b35e9  mov eax, dword ptr [0x5e0600] 
005b35ee  mov ecx, dword ptr [eax] 
005b35f0  push eax 
005b35f1  call dword ptr [ecx + 0x338] 
005b35f7  push eax 
005b35f8  lea edx, [ebp - 0x18] 
005b35fb  push edx 
005b35fc  call esi 
005b35fe  mov edi, eax 
005b3600  mov eax, dword ptr [edi] 
005b3602  push -1 
005b3604  push edi 
005b3605  call dword ptr [eax + 0x84] 
005b360b  test eax, eax 
005b360d  jge 0x5b3621 
005b360f  push 0x84 
005b3614  push 0x40c980 
005b3619  push edi 
005b361a  push eax 
005b361b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3621  lea ecx, [ebp - 0x18] 
005b3624  call dword ptr [0x5ea514] __vbaFreeObj
005b362a  mov eax, dword ptr [0x5e0600] 
005b362f  test eax, eax 
005b3631  jne 0x5b3644 
005b3633  push 0x5e0600 
005b3638  push 0x40a204 
005b363d  call ebx 
005b363f  mov eax, dword ptr [0x5e0600] 
005b3644  mov ecx, dword ptr [eax] 
005b3646  push eax 
005b3647  call dword ptr [ecx + 0x338] 
005b364d  push eax 
005b364e  lea edx, [ebp - 0x2c] 
005b3651  push edx 
005b3652  call esi 
005b3654  mov ebx, eax 
005b3656  mov eax, dword ptr [0x5e0600] 
005b365b  test eax, eax 
005b365d  jne 0x5b3674 
005b365f  push 0x5e0600 
005b3664  push 0x40a204 
005b3669  call dword ptr [0x5ea460] __vbaNew2
005b366f  mov eax, dword ptr [0x5e0600] 
005b3674  mov ecx, dword ptr [eax] 
005b3676  push 0x40c928 
005b367b  push 0 
005b367d  push 4 
005b367f  push eax 
005b3680  call dword ptr [ecx + 0x3b4] 
005b3686  push eax 
005b3687  lea edx, [ebp - 0x18] 
005b368a  push edx 
005b368b  call esi 
005b368d  push eax 
005b368e  lea eax, [ebp - 0x3c] 
005b3691  push eax 
005b3692  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b3698  add esp, 0x10 
005b369b  push eax 
005b369c  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b36a2  push eax 
005b36a3  lea ecx, [ebp - 0x1c] 
005b36a6  push ecx 
005b36a7  call esi 
005b36a9  mov edi, eax 
005b36ab  lea eax, [ebp - 0x20] 
005b36ae  push eax 
005b36af  lea ecx, [ebp - 0x4c] 
005b36b2  push ecx 
005b36b3  mov dword ptr [ebp - 0x44], 5 
005b36ba  mov dword ptr [ebp - 0x4c], 2 
005b36c1  mov edx, dword ptr [edi] 
005b36c3  push edi 
005b36c4  call dword ptr [edx + 0x24] 
005b36c7  test eax, eax 
005b36c9  jge 0x5b36da 
005b36cb  push 0x24 
005b36cd  push 0x40c928 
005b36d2  push edi 
005b36d3  push eax 
005b36d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b36da  mov eax, dword ptr [ebp - 0x20] 
005b36dd  mov edx, dword ptr [eax] 
005b36df  lea ecx, [ebp - 0x24] 
005b36e2  push ecx 
005b36e3  push eax 
005b36e4  mov edi, eax 
005b36e6  call dword ptr [edx + 0x34] 
005b36e9  test eax, eax 
005b36eb  jge 0x5b36fc 
005b36ed  push 0x34 
005b36ef  push 0x40c970 
005b36f4  push edi 
005b36f5  push eax 
005b36f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b36fc  mov eax, dword ptr [ebp - 0x24] 
005b36ff  push eax 
005b3700  lea edx, [ebp - 0x28] 
005b3703  mov dword ptr [ebp - 0x24], 0 
005b370a  mov edi, dword ptr [ebx] 
005b370c  push edx 
005b370d  call esi 
005b370f  push eax 
005b3710  push ebx 
005b3711  call dword ptr [edi + 0x5c] 
005b3714  test eax, eax 
005b3716  jge 0x5b3727 
005b3718  push 0x5c 
005b371a  push 0x40c980 
005b371f  push ebx 
005b3720  push eax 
005b3721  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3727  lea eax, [ebp - 0x2c] 
005b372a  push eax 
005b372b  lea ecx, [ebp - 0x28] 
005b372e  push ecx 
005b372f  lea edx, [ebp - 0x20] 
005b3732  push edx 
005b3733  lea eax, [ebp - 0x1c] 
005b3736  push eax 
005b3737  lea ecx, [ebp - 0x18] 
005b373a  push ecx 
005b373b  push 5 
005b373d  call dword ptr [0x5ea300] __vbaFreeObjList
005b3743  add esp, 0x18 
005b3746  lea edx, [ebp - 0x4c] 
005b3749  push edx 
005b374a  lea eax, [ebp - 0x3c] 
005b374d  push eax 
005b374e  push 2 
005b3750  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b3756  mov ebx, dword ptr [0x5ea460] 
005b375c  add esp, 0xc 
005b375f  mov eax, dword ptr [0x5e05d8] 
005b3764  test eax, eax 
005b3766  jne 0x5b3779 
005b3768  push 0x5e05d8 
005b376d  push 0x403f60 
005b3772  call ebx 
005b3774  mov eax, dword ptr [0x5e05d8] 
005b3779  mov ecx, dword ptr [eax] 
005b377b  push eax 
005b377c  call dword ptr [ecx + 0x304] 
005b3782  push eax 
005b3783  lea edx, [ebp - 0x18] 
005b3786  push edx 
005b3787  call esi 
005b3789  mov edi, eax 
005b378b  mov eax, dword ptr [edi] 
005b378d  push -1 
005b378f  push edi 
005b3790  call dword ptr [eax + 0x94] 
005b3796  test eax, eax 
005b3798  jge 0x5b37ac 
005b379a  push 0x94 
005b379f  push 0x40d8e0 
005b37a4  push edi 
005b37a5  push eax 
005b37a6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b37ac  lea ecx, [ebp - 0x18] 
005b37af  call dword ptr [0x5ea514] __vbaFreeObj
005b37b5  mov eax, dword ptr [0x5e05d8] 
005b37ba  test eax, eax 
005b37bc  jne 0x5b37cf 
005b37be  push 0x5e05d8 
005b37c3  push 0x403f60 
005b37c8  call ebx 
005b37ca  mov eax, dword ptr [0x5e05d8] 
005b37cf  mov ecx, dword ptr [eax] 
005b37d1  push eax 
005b37d2  call dword ptr [ecx + 0x304] 
005b37d8  push eax 
005b37d9  lea edx, [ebp - 0x18] 
005b37dc  push edx 
005b37dd  call esi 
005b37df  lea ecx, [ebp - 0x14] 
005b37e2  mov edi, eax 
005b37e4  mov eax, dword ptr [edi] 
005b37e6  push ecx 
005b37e7  push edi 
005b37e8  call dword ptr [eax + 0x1b8] 
005b37ee  test eax, eax 
005b37f0  jge 0x5b3804 
005b37f2  push 0x1b8 
005b37f7  push 0x40d8e0 
005b37fc  push edi 
005b37fd  push eax 
005b37fe  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3804  mov edx, dword ptr [ebp - 0x14] 
005b3807  push edx 
005b3808  push 0x410dec 
005b380d  call dword ptr [0x5ea3bc] __vbaStrCmp
005b3813  mov edi, eax 
005b3815  neg edi 
005b3817  sbb edi, edi 
005b3819  inc edi 
005b381a  lea ecx, [ebp - 0x14] 
005b381d  neg edi 
005b381f  call dword ptr [0x5ea510] __vbaFreeStr
005b3825  lea ecx, [ebp - 0x18] 
005b3828  call dword ptr [0x5ea514] __vbaFreeObj
005b382e  test di, di 
005b3831  mov eax, dword ptr [0x5e05d8] 
005b3836  je 0x5b392e 
005b383c  test eax, eax 
005b383e  jne 0x5b3851 
005b3840  push 0x5e05d8 
005b3845  push 0x403f60 
005b384a  call ebx 
005b384c  mov eax, dword ptr [0x5e05d8] 
005b3851  mov ecx, dword ptr [eax] 
005b3853  push eax 
005b3854  call dword ptr [ecx + 0x304] 
005b385a  push eax 
005b385b  lea edx, [ebp - 0x2c] 
005b385e  push edx 
005b385f  call esi 
005b3861  mov ebx, eax 
005b3863  mov eax, dword ptr [0x5e05d8] 
005b3868  test eax, eax 
005b386a  jne 0x5b3881 
005b386c  push 0x5e05d8 
005b3871  push 0x403f60 
005b3876  call dword ptr [0x5ea460] __vbaNew2
005b387c  mov eax, dword ptr [0x5e05d8] 
005b3881  mov ecx, dword ptr [eax] 
005b3883  push 0x40c928 
005b3888  push 0 
005b388a  push 4 
005b388c  push eax 
005b388d  call dword ptr [ecx + 0x314] 
005b3893  push eax 
005b3894  lea edx, [ebp - 0x18] 
005b3897  push edx 
005b3898  call esi 
005b389a  push eax 
005b389b  lea eax, [ebp - 0x3c] 
005b389e  push eax 
005b389f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b38a5  add esp, 0x10 
005b38a8  push eax 
005b38a9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b38af  push eax 
005b38b0  lea ecx, [ebp - 0x1c] 
005b38b3  push ecx 
005b38b4  call esi 
005b38b6  mov edi, eax 
005b38b8  lea eax, [ebp - 0x20] 
005b38bb  push eax 
005b38bc  lea ecx, [ebp - 0x4c] 
005b38bf  push ecx 
005b38c0  mov dword ptr [ebp - 0x44], 1 
005b38c7  mov dword ptr [ebp - 0x4c], 2 
005b38ce  mov edx, dword ptr [edi] 
005b38d0  push edi 
005b38d1  call dword ptr [edx + 0x24] 
005b38d4  test eax, eax 
005b38d6  jge 0x5b38e7 
005b38d8  push 0x24 
005b38da  push 0x40c928 
005b38df  push edi 
005b38e0  push eax 
005b38e1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b38e7  mov eax, dword ptr [ebp - 0x20] 
005b38ea  mov edx, dword ptr [eax] 
005b38ec  lea ecx, [ebp - 0x24] 
005b38ef  push ecx 
005b38f0  push eax 
005b38f1  mov edi, eax 
005b38f3  call dword ptr [edx + 0x34] 
005b38f6  test eax, eax 
005b38f8  jge 0x5b3909 
005b38fa  push 0x34 
005b38fc  push 0x40c970 
005b3901  push edi 
005b3902  push eax 
005b3903  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3909  mov eax, dword ptr [ebp - 0x24] 
005b390c  push eax 
005b390d  lea edx, [ebp - 0x28] 
005b3910  mov dword ptr [ebp - 0x24], 0 
005b3917  mov edi, dword ptr [ebx] 
005b3919  push edx 
005b391a  call esi 
005b391c  push eax 
005b391d  push ebx 
005b391e  call dword ptr [edi + 0x64] 
005b3921  test eax, eax 
005b3923  jge 0x5b3a23 
005b3929  jmp 0x5b3a14 
005b392e  test eax, eax 
005b3930  jne 0x5b3943 
005b3932  push 0x5e05d8 
005b3937  push 0x403f60 
005b393c  call ebx 
005b393e  mov eax, dword ptr [0x5e05d8] 
005b3943  mov ecx, dword ptr [eax] 
005b3945  push eax 
005b3946  call dword ptr [ecx + 0x304] 
005b394c  push eax 
005b394d  lea edx, [ebp - 0x2c] 
005b3950  push edx 
005b3951  call esi 
005b3953  mov ebx, eax 
005b3955  mov eax, dword ptr [0x5e05d8] 
005b395a  test eax, eax 
005b395c  jne 0x5b3973 
005b395e  push 0x5e05d8 
005b3963  push 0x403f60 
005b3968  call dword ptr [0x5ea460] __vbaNew2
005b396e  mov eax, dword ptr [0x5e05d8] 
005b3973  mov ecx, dword ptr [eax] 
005b3975  push 0x40c928 
005b397a  push 0 
005b397c  push 4 
005b397e  push eax 
005b397f  call dword ptr [ecx + 0x314] 
005b3985  push eax 
005b3986  lea edx, [ebp - 0x18] 
005b3989  push edx 
005b398a  call esi 
005b398c  push eax 
005b398d  lea eax, [ebp - 0x3c] 
005b3990  push eax 
005b3991  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b3997  add esp, 0x10 
005b399a  push eax 
005b399b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b39a1  push eax 
005b39a2  lea ecx, [ebp - 0x1c] 
005b39a5  push ecx 
005b39a6  call esi 
005b39a8  mov edi, eax 
005b39aa  mov eax, 2 
005b39af  mov dword ptr [ebp - 0x44], eax 
005b39b2  mov dword ptr [ebp - 0x4c], eax 
005b39b5  mov edx, dword ptr [edi] 
005b39b7  lea eax, [ebp - 0x20] 
005b39ba  push eax 
005b39bb  lea ecx, [ebp - 0x4c] 
005b39be  push ecx 
005b39bf  push edi 
005b39c0  call dword ptr [edx + 0x24] 
005b39c3  test eax, eax 
005b39c5  jge 0x5b39d6 
005b39c7  push 0x24 
005b39c9  push 0x40c928 
005b39ce  push edi 
005b39cf  push eax 
005b39d0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b39d6  mov eax, dword ptr [ebp - 0x20] 
005b39d9  mov edx, dword ptr [eax] 
005b39db  lea ecx, [ebp - 0x24] 
005b39de  push ecx 
005b39df  push eax 
005b39e0  mov edi, eax 
005b39e2  call dword ptr [edx + 0x34] 
005b39e5  test eax, eax 
005b39e7  jge 0x5b39f8 
005b39e9  push 0x34 
005b39eb  push 0x40c970 
005b39f0  push edi 
005b39f1  push eax 
005b39f2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b39f8  mov eax, dword ptr [ebp - 0x24] 
005b39fb  push eax 
005b39fc  lea edx, [ebp - 0x28] 
005b39ff  mov dword ptr [ebp - 0x24], 0 
005b3a06  mov edi, dword ptr [ebx] 
005b3a08  push edx 
005b3a09  call esi 
005b3a0b  push eax 
005b3a0c  push ebx 
005b3a0d  call dword ptr [edi + 0x64] 
005b3a10  test eax, eax 
005b3a12  jge 0x5b3a23 
005b3a14  push 0x64 
005b3a16  push 0x40d8e0 
005b3a1b  push ebx 
005b3a1c  push eax 
005b3a1d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3a23  lea eax, [ebp - 0x2c] 
005b3a26  push eax 
005b3a27  lea ecx, [ebp - 0x28] 
005b3a2a  push ecx 
005b3a2b  lea edx, [ebp - 0x20] 
005b3a2e  push edx 
005b3a2f  lea eax, [ebp - 0x1c] 
005b3a32  push eax 
005b3a33  lea ecx, [ebp - 0x18] 
005b3a36  push ecx 
005b3a37  push 5 
005b3a39  call dword ptr [0x5ea300] __vbaFreeObjList
005b3a3f  add esp, 0x18 
005b3a42  lea edx, [ebp - 0x4c] 
005b3a45  push edx 
005b3a46  lea eax, [ebp - 0x3c] 
005b3a49  push eax 
005b3a4a  push 2 
005b3a4c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b3a52  mov eax, dword ptr [0x5e05b0] 
005b3a57  add esp, 0xc 
005b3a5a  test eax, eax 
005b3a5c  jne 0x5b3a6e 
005b3a5e  push 0x5e05b0 
005b3a63  push 0x40802c 
005b3a68  call dword ptr [0x5ea460] __vbaNew2
005b3a6e  mov esi, dword ptr [0x5e05b0] 
005b3a74  mov ecx, dword ptr [esi] 
005b3a76  push -1 
005b3a78  push esi 
005b3a79  call dword ptr [ecx + 0x94] 
005b3a7f  test eax, eax 
005b3a81  jge 0x5b3a95 
005b3a83  push 0x94 
005b3a88  push 0x40d1d0 
005b3a8d  push esi 
005b3a8e  push eax 
005b3a8f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3a95  mov eax, dword ptr [0x5e05b0] 
005b3a9a  test eax, eax 
005b3a9c  jne 0x5b3aae 
005b3a9e  push 0x5e05b0 
005b3aa3  push 0x40802c 
005b3aa8  call dword ptr [0x5ea460] __vbaNew2
005b3aae  mov esi, dword ptr [0x5e05b0] 
005b3ab4  mov edx, dword ptr [esi] 
005b3ab6  push -1 
005b3ab8  push esi 
005b3ab9  call dword ptr [edx + 0x1bc] 
005b3abf  test eax, eax 
005b3ac1  jge 0x5b507c 
005b3ac7  push 0x1bc 
005b3acc  push 0x40d1d0 
005b3ad1  push esi 
005b3ad2  push eax 
005b3ad3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b3ad9  push 0x5b50d0 
005b3ade  jmp 0x5b50c3 
005b3ae3  mov eax, dword ptr [0x5e05d8] 
005b3ae8  cmp eax, ecx 
005b3aea  mov word ptr [0x5e059c], 0xffff 
005b3af3  jne 0x5b3b0a 
005b3af5  push 0x5e05d8 
005b3afa  push 0x403f60 
005b3aff  call dword ptr [0x5ea460] __vbaNew2
005b3b05  mov eax, dword ptr [0x5e05d8] 
005b3b0a  mov ecx, dword ptr [eax] 
005b3b0c  push eax 
005b3b0d  call dword ptr [ecx + 0x304] 
005b3b13  mov esi, dword ptr [0x5ea358] 
005b3b19  push eax 
005b3b1a  lea edx, [ebp - 0x18] 
005b3b1d  push edx 
005b3b1e  call esi 
005b3b20  lea ecx, [ebp - 0x60] 
005b3b23  mov edi, eax 
005b3b25  mov eax, dword ptr [edi] 
005b3b27  push ecx 
005b3b28  push edi 
005b3b29  call dword ptr [eax + 0x90] 
005b3b2f  test eax, eax 
005b3b31  jge 0x5b3b49 
005b3b33  mov ebx, dword ptr [0x5ea324] 
005b3b39  push 0x90 
005b3b3e  push 0x40d8e0 
005b3b43  push edi 
005b3b44  push eax 
005b3b45  call ebx 
005b3b47  jmp 0x5b3b4f 
005b3b49  mov ebx, dword ptr [0x5ea324] 
005b3b4f  xor edx, edx 
005b3b51  cmp word ptr [ebp - 0x60], -1 
005b3b56  lea ecx, [ebp - 0x18] 
005b3b59  sete dl 
005b3b5c  neg edx 
005b3b5e  mov di, dx 
005b3b61  call dword ptr [0x5ea514] __vbaFreeObj
005b3b67  test di, di 
005b3b6a  je 0x5b3b75 
005b3b6c  mov word ptr [0x5e059e], 0xffff 
005b3b75  mov eax, dword ptr [0x5e0600] 
005b3b7a  test eax, eax 
005b3b7c  jne 0x5b3b93 
005b3b7e  push 0x5e0600 
005b3b83  push 0x40a204 
005b3b88  call dword ptr [0x5ea460] __vbaNew2
005b3b8e  mov eax, dword ptr [0x5e0600] 
005b3b93  mov ecx, dword ptr [eax] 
005b3b95  push eax 
005b3b96  call dword ptr [ecx + 0x334] 
005b3b9c  push eax 
005b3b9d  lea edx, [ebp - 0x18] 
005b3ba0  push edx 
005b3ba1  call esi 
005b3ba3  lea ecx, [ebp - 0x60] 
005b3ba6  mov edi, eax 
005b3ba8  mov eax, dword ptr [edi] 
005b3baa  push ecx 
005b3bab  push edi 
005b3bac  call dword ptr [eax + 0x80] 
005b3bb2  test eax, eax 
005b3bb4  jge 0x5b3bc4 
005b3bb6  push 0x80 
005b3bbb  push 0x40c980 
005b3bc0  push edi 
005b3bc1  push eax 
005b3bc2  call ebx 
005b3bc4  xor edx, edx 
005b3bc6  cmp word ptr [ebp - 0x60], -1 
005b3bcb  lea ecx, [ebp - 0x18] 
005b3bce  sete dl 
005b3bd1  neg edx 
005b3bd3  mov di, dx 
005b3bd6  call dword ptr [0x5ea514] __vbaFreeObj
005b3bdc  test di, di 
005b3bdf  je 0x5b3c3a 
005b3be1  mov eax, dword ptr [0x5e0600] 
005b3be6  test eax, eax 
005b3be8  jne 0x5b3bff 
005b3bea  push 0x5e0600 
005b3bef  push 0x40a204 
005b3bf4  call dword ptr [0x5ea460] __vbaNew2
005b3bfa  mov eax, dword ptr [0x5e0600] 
005b3bff  mov ecx, dword ptr [eax] 
005b3c01  push eax 
005b3c02  call dword ptr [ecx + 0x334] 
005b3c08  push eax 
005b3c09  lea edx, [ebp - 0x18] 
005b3c0c  push edx 
005b3c0d  call esi 
005b3c0f  mov edi, eax 
005b3c11  mov eax, dword ptr [edi] 
005b3c13  push 0x41227c 
005b3c18  push edi 
005b3c19  call dword ptr [eax + 0xbc] 
005b3c1f  test eax, eax 
005b3c21  jge 0x5b3c31 
005b3c23  push 0xbc 
005b3c28  push 0x40c980 
005b3c2d  push edi 
005b3c2e  push eax 
005b3c2f  call ebx 
005b3c31  lea ecx, [ebp - 0x18] 
005b3c34  call dword ptr [0x5ea514] __vbaFreeObj
005b3c3a  mov eax, dword ptr [0x5e0600] 
005b3c3f  test eax, eax 
005b3c41  jne 0x5b3c58 
005b3c43  push 0x5e0600 
005b3c48  push 0x40a204 
005b3c4d  call dword ptr [0x5ea460] __vbaNew2
005b3c53  mov eax, dword ptr [0x5e0600] 
005b3c58  mov ecx, dword ptr [eax] 
005b3c5a  push eax 
005b3c5b  call dword ptr [ecx + 0x34c] 
005b3c61  push eax 
005b3c62  lea edx, [ebp - 0x18] 
005b3c65  push edx 
005b3c66  call esi 
005b3c68  lea ecx, [ebp - 0x60] 
005b3c6b  mov edi, eax 
005b3c6d  mov eax, dword ptr [edi] 
005b3c6f  push ecx 
005b3c70  push edi 
005b3c71  call dword ptr [eax + 0x80] 
005b3c77  test eax, eax 
005b3c79  jge 0x5b3c89 
005b3c7b  push 0x80 
005b3c80  push 0x40c980 
005b3c85  push edi 
005b3c86  push eax 
005b3c87  call ebx 
005b3c89  xor edx, edx 
005b3c8b  cmp word ptr [ebp - 0x60], -1 
005b3c90  lea ecx, [ebp - 0x18] 
005b3c93  sete dl 
005b3c96  neg edx 
005b3c98  mov di, dx 
005b3c9b  call dword ptr [0x5ea514] __vbaFreeObj
005b3ca1  test di, di 
005b3ca4  je 0x5b3cff 
005b3ca6  mov eax, dword ptr [0x5e0600] 
005b3cab  test eax, eax 
005b3cad  jne 0x5b3cc4 
005b3caf  push 0x5e0600 
005b3cb4  push 0x40a204 
005b3cb9  call dword ptr [0x5ea460] __vbaNew2
005b3cbf  mov eax, dword ptr [0x5e0600] 
005b3cc4  mov ecx, dword ptr [eax] 
005b3cc6  push eax 
005b3cc7  call dword ptr [ecx + 0x34c] 
005b3ccd  push eax 
005b3cce  lea edx, [ebp - 0x18] 
005b3cd1  push edx 
005b3cd2  call esi 
005b3cd4  mov edi, eax 
005b3cd6  mov eax, dword ptr [edi] 
005b3cd8  push 0x41227c 
005b3cdd  push edi 
005b3cde  call dword ptr [eax + 0xbc] 
005b3ce4  test eax, eax 
005b3ce6  jge 0x5b3cf6 
005b3ce8  push 0xbc 
005b3ced  push 0x40c980 
005b3cf2  push edi 
005b3cf3  push eax 
005b3cf4  call ebx 
005b3cf6  lea ecx, [ebp - 0x18] 
005b3cf9  call dword ptr [0x5ea514] __vbaFreeObj
005b3cff  mov eax, dword ptr [0x5e0600] 
005b3d04  test eax, eax 
005b3d06  jne 0x5b3d1d 
005b3d08  push 0x5e0600 
005b3d0d  push 0x40a204 
005b3d12  call dword ptr [0x5ea460] __vbaNew2
005b3d18  mov eax, dword ptr [0x5e0600] 
005b3d1d  mov ecx, dword ptr [eax] 
005b3d1f  push eax 
005b3d20  call dword ptr [ecx + 0x348] 
005b3d26  push eax 
005b3d27  lea edx, [ebp - 0x18] 
005b3d2a  push edx 
005b3d2b  call esi 
005b3d2d  lea ecx, [ebp - 0x60] 
005b3d30  mov edi, eax 
005b3d32  mov eax, dword ptr [edi] 
005b3d34  push ecx 
005b3d35  push edi 
005b3d36  call dword ptr [eax + 0x80] 
005b3d3c  test eax, eax 
005b3d3e  jge 0x5b3d4e 
005b3d40  push 0x80 
005b3d45  push 0x40c980 
005b3d4a  push edi 
005b3d4b  push eax 
005b3d4c  call ebx 
005b3d4e  xor edx, edx 
005b3d50  cmp word ptr [ebp - 0x60], -1 
005b3d55  lea ecx, [ebp - 0x18] 
005b3d58  sete dl 
005b3d5b  neg edx 
005b3d5d  mov di, dx 
005b3d60  call dword ptr [0x5ea514] __vbaFreeObj
005b3d66  test di, di 
005b3d69  je 0x5b3dc4 
005b3d6b  mov eax, dword ptr [0x5e0600] 
005b3d70  test eax, eax 
005b3d72  jne 0x5b3d89 
005b3d74  push 0x5e0600 
005b3d79  push 0x40a204 
005b3d7e  call dword ptr [0x5ea460] __vbaNew2
005b3d84  mov eax, dword ptr [0x5e0600] 
005b3d89  mov ecx, dword ptr [eax] 
005b3d8b  push eax 
005b3d8c  call dword ptr [ecx + 0x348] 
005b3d92  push eax 
005b3d93  lea edx, [ebp - 0x18] 
005b3d96  push edx 
005b3d97  call esi 
005b3d99  mov edi, eax 
005b3d9b  mov eax, dword ptr [edi] 
005b3d9d  push 0x41227c 
005b3da2  push edi 
005b3da3  call dword ptr [eax + 0xbc] 
005b3da9  test eax, eax 
005b3dab  jge 0x5b3dbb 
005b3dad  push 0xbc 
005b3db2  push 0x40c980 
005b3db7  push edi 
005b3db8  push eax 
005b3db9  call ebx 
005b3dbb  lea ecx, [ebp - 0x18] 
005b3dbe  call dword ptr [0x5ea514] __vbaFreeObj
005b3dc4  mov eax, dword ptr [0x5e0600] 
005b3dc9  test eax, eax 
005b3dcb  jne 0x5b3de2 
005b3dcd  push 0x5e0600 
005b3dd2  push 0x40a204 
005b3dd7  call dword ptr [0x5ea460] __vbaNew2
005b3ddd  mov eax, dword ptr [0x5e0600] 
005b3de2  mov ecx, dword ptr [eax] 
005b3de4  push eax 
005b3de5  call dword ptr [ecx + 0x344] 
005b3deb  push eax 
005b3dec  lea edx, [ebp - 0x18] 
005b3def  push edx 
005b3df0  call esi 
005b3df2  lea ecx, [ebp - 0x60] 
005b3df5  mov edi, eax 
005b3df7  mov eax, dword ptr [edi] 
005b3df9  push ecx 
005b3dfa  push edi 
005b3dfb  call dword ptr [eax + 0x80] 
005b3e01  test eax, eax 
005b3e03  jge 0x5b3e13 
005b3e05  push 0x80 
005b3e0a  push 0x40c980 
005b3e0f  push edi 
005b3e10  push eax 
005b3e11  call ebx 
005b3e13  xor edx, edx 
005b3e15  cmp word ptr [ebp - 0x60], -1 
005b3e1a  lea ecx, [ebp - 0x18] 
005b3e1d  sete dl 
005b3e20  neg edx 
005b3e22  mov di, dx 
005b3e25  call dword ptr [0x5ea514] __vbaFreeObj
005b3e2b  test di, di 
005b3e2e  je 0x5b3e89 
005b3e30  mov eax, dword ptr [0x5e0600] 
005b3e35  test eax, eax 
005b3e37  jne 0x5b3e4e 
005b3e39  push 0x5e0600 
005b3e3e  push 0x40a204 
005b3e43  call dword ptr [0x5ea460] __vbaNew2
005b3e49  mov eax, dword ptr [0x5e0600] 
005b3e4e  mov ecx, dword ptr [eax] 
005b3e50  push eax 
005b3e51  call dword ptr [ecx + 0x344] 
005b3e57  push eax 
005b3e58  lea edx, [ebp - 0x18] 
005b3e5b  push edx 
005b3e5c  call esi 
005b3e5e  mov edi, eax 
005b3e60  mov eax, dword ptr [edi] 
005b3e62  push 0x41227c 
005b3e67  push edi 
005b3e68  call dword ptr [eax + 0xbc] 
005b3e6e  test eax, eax 
005b3e70  jge 0x5b3e80 
005b3e72  push 0xbc 
005b3e77  push 0x40c980 
005b3e7c  push edi 
005b3e7d  push eax 
005b3e7e  call ebx 
005b3e80  lea ecx, [ebp - 0x18] 
005b3e83  call dword ptr [0x5ea514] __vbaFreeObj
005b3e89  mov eax, dword ptr [0x5e0600] 
005b3e8e  test eax, eax 
005b3e90  jne 0x5b3ea7 
005b3e92  push 0x5e0600 
005b3e97  push 0x40a204 
005b3e9c  call dword ptr [0x5ea460] __vbaNew2
005b3ea2  mov eax, dword ptr [0x5e0600] 
005b3ea7  mov ecx, dword ptr [eax] 
005b3ea9  push eax 
005b3eaa  call dword ptr [ecx + 0x340] 
005b3eb0  push eax 
005b3eb1  lea edx, [ebp - 0x18] 
005b3eb4  push edx 
005b3eb5  call esi 
005b3eb7  lea ecx, [ebp - 0x60] 
005b3eba  mov edi, eax 
005b3ebc  mov eax, dword ptr [edi] 
005b3ebe  push ecx 
005b3ebf  push edi 
005b3ec0  call dword ptr [eax + 0x80] 
005b3ec6  test eax, eax 
005b3ec8  jge 0x5b3ed8 
005b3eca  push 0x80 
005b3ecf  push 0x40c980 
005b3ed4  push edi 
005b3ed5  push eax 
005b3ed6  call ebx 
005b3ed8  xor edx, edx 
005b3eda  cmp word ptr [ebp - 0x60], -1 
005b3edf  lea ecx, [ebp - 0x18] 
005b3ee2  sete dl 
005b3ee5  neg edx 
005b3ee7  mov di, dx 
005b3eea  call dword ptr [0x5ea514] __vbaFreeObj
005b3ef0  test di, di 
005b3ef3  je 0x5b3f4e 
005b3ef5  mov eax, dword ptr [0x5e0600] 
005b3efa  test eax, eax 
005b3efc  jne 0x5b3f13 
005b3efe  push 0x5e0600 
005b3f03  push 0x40a204 
005b3f08  call dword ptr [0x5ea460] __vbaNew2
005b3f0e  mov eax, dword ptr [0x5e0600] 
005b3f13  mov ecx, dword ptr [eax] 
005b3f15  push eax 
005b3f16  call dword ptr [ecx + 0x340] 
005b3f1c  push eax 
005b3f1d  lea edx, [ebp - 0x18] 
005b3f20  push edx 
005b3f21  call esi 
005b3f23  mov edi, eax 
005b3f25  mov eax, dword ptr [edi] 
005b3f27  push 0x41227c 
005b3f2c  push edi 
005b3f2d  call dword ptr [eax + 0xbc] 
005b3f33  test eax, eax 
005b3f35  jge 0x5b3f45 
005b3f37  push 0xbc 
005b3f3c  push 0x40c980 
005b3f41  push edi 
005b3f42  push eax 
005b3f43  call ebx 
005b3f45  lea ecx, [ebp - 0x18] 
005b3f48  call dword ptr [0x5ea514] __vbaFreeObj
005b3f4e  mov eax, dword ptr [0x5e0600] 
005b3f53  test eax, eax 
005b3f55  jne 0x5b3f6c 
005b3f57  push 0x5e0600 
005b3f5c  push 0x40a204 
005b3f61  call dword ptr [0x5ea460] __vbaNew2
005b3f67  mov eax, dword ptr [0x5e0600] 
005b3f6c  mov ecx, dword ptr [eax] 
005b3f6e  push eax 
005b3f6f  call dword ptr [ecx + 0x33c] 
005b3f75  push eax 
005b3f76  lea edx, [ebp - 0x18] 
005b3f79  push edx 
005b3f7a  call esi 
005b3f7c  lea ecx, [ebp - 0x60] 
005b3f7f  mov edi, eax 
005b3f81  mov eax, dword ptr [edi] 
005b3f83  push ecx 
005b3f84  push edi 
005b3f85  call dword ptr [eax + 0x80] 
005b3f8b  test eax, eax 
005b3f8d  jge 0x5b3f9d 
005b3f8f  push 0x80 
005b3f94  push 0x40c980 
005b3f99  push edi 
005b3f9a  push eax 
005b3f9b  call ebx 
005b3f9d  xor edx, edx 
005b3f9f  cmp word ptr [ebp - 0x60], -1 
005b3fa4  lea ecx, [ebp - 0x18] 
005b3fa7  sete dl 
005b3faa  neg edx 
005b3fac  mov di, dx 
005b3faf  call dword ptr [0x5ea514] __vbaFreeObj
005b3fb5  test di, di 
005b3fb8  je 0x5b4013 
005b3fba  mov eax, dword ptr [0x5e0600] 
005b3fbf  test eax, eax 
005b3fc1  jne 0x5b3fd8 
005b3fc3  push 0x5e0600 
005b3fc8  push 0x40a204 
005b3fcd  call dword ptr [0x5ea460] __vbaNew2
005b3fd3  mov eax, dword ptr [0x5e0600] 
005b3fd8  mov ecx, dword ptr [eax] 
005b3fda  push eax 
005b3fdb  call dword ptr [ecx + 0x33c] 
005b3fe1  push eax 
005b3fe2  lea edx, [ebp - 0x18] 
005b3fe5  push edx 
005b3fe6  call esi 
005b3fe8  mov edi, eax 
005b3fea  mov eax, dword ptr [edi] 
005b3fec  push 0x41227c 
005b3ff1  push edi 
005b3ff2  call dword ptr [eax + 0xbc] 
005b3ff8  test eax, eax 
005b3ffa  jge 0x5b400a 
005b3ffc  push 0xbc 
005b4001  push 0x40c980 
005b4006  push edi 
005b4007  push eax 
005b4008  call ebx 
005b400a  lea ecx, [ebp - 0x18] 
005b400d  call dword ptr [0x5ea514] __vbaFreeObj
005b4013  mov eax, dword ptr [0x5e0600] 
005b4018  test eax, eax 
005b401a  jne 0x5b4031 
005b401c  push 0x5e0600 
005b4021  push 0x40a204 
005b4026  call dword ptr [0x5ea460] __vbaNew2
005b402c  mov eax, dword ptr [0x5e0600] 
005b4031  mov ecx, dword ptr [eax] 
005b4033  push eax 
005b4034  call dword ptr [ecx + 0x330] 
005b403a  push eax 
005b403b  lea edx, [ebp - 0x18] 
005b403e  push edx 
005b403f  call esi 
005b4041  lea ecx, [ebp - 0x60] 
005b4044  mov edi, eax 
005b4046  mov eax, dword ptr [edi] 
005b4048  push ecx 
005b4049  push edi 
005b404a  call dword ptr [eax + 0x80] 
005b4050  test eax, eax 
005b4052  jge 0x5b4062 
005b4054  push 0x80 
005b4059  push 0x40c980 
005b405e  push edi 
005b405f  push eax 
005b4060  call ebx 
005b4062  xor edx, edx 
005b4064  cmp word ptr [ebp - 0x60], -1 
005b4069  lea ecx, [ebp - 0x18] 
005b406c  sete dl 
005b406f  neg edx 
005b4071  mov di, dx 
005b4074  call dword ptr [0x5ea514] __vbaFreeObj
005b407a  test di, di 
005b407d  je 0x5b40d8 
005b407f  mov eax, dword ptr [0x5e0600] 
005b4084  test eax, eax 
005b4086  jne 0x5b409d 
005b4088  push 0x5e0600 
005b408d  push 0x40a204 
005b4092  call dword ptr [0x5ea460] __vbaNew2
005b4098  mov eax, dword ptr [0x5e0600] 
005b409d  mov ecx, dword ptr [eax] 
005b409f  push eax 
005b40a0  call dword ptr [ecx + 0x330] 
005b40a6  push eax 
005b40a7  lea edx, [ebp - 0x18] 
005b40aa  push edx 
005b40ab  call esi 
005b40ad  mov edi, eax 
005b40af  mov eax, dword ptr [edi] 
005b40b1  push 0x41227c 
005b40b6  push edi 
005b40b7  call dword ptr [eax + 0xbc] 
005b40bd  test eax, eax 
005b40bf  jge 0x5b40cf 
005b40c1  push 0xbc 
005b40c6  push 0x40c980 
005b40cb  push edi 
005b40cc  push eax 
005b40cd  call ebx 
005b40cf  lea ecx, [ebp - 0x18] 
005b40d2  call dword ptr [0x5ea514] __vbaFreeObj
005b40d8  mov eax, dword ptr [0x5e0600] 
005b40dd  test eax, eax 
005b40df  jne 0x5b40f6 
005b40e1  push 0x5e0600 
005b40e6  push 0x40a204 
005b40eb  call dword ptr [0x5ea460] __vbaNew2
005b40f1  mov eax, dword ptr [0x5e0600] 
005b40f6  mov ecx, dword ptr [eax] 
005b40f8  push eax 
005b40f9  call dword ptr [ecx + 0x338] 
005b40ff  push eax 
005b4100  lea edx, [ebp - 0x18] 
005b4103  push edx 
005b4104  call esi 
005b4106  lea ecx, [ebp - 0x60] 
005b4109  mov edi, eax 
005b410b  mov eax, dword ptr [edi] 
005b410d  push ecx 
005b410e  push edi 
005b410f  call dword ptr [eax + 0x80] 
005b4115  test eax, eax 
005b4117  jge 0x5b4127 
005b4119  push 0x80 
005b411e  push 0x40c980 
005b4123  push edi 
005b4124  push eax 
005b4125  call ebx 
005b4127  xor edx, edx 
005b4129  cmp word ptr [ebp - 0x60], -1 
005b412e  lea ecx, [ebp - 0x18] 
005b4131  sete dl 
005b4134  neg edx 
005b4136  mov di, dx 
005b4139  call dword ptr [0x5ea514] __vbaFreeObj
005b413f  test di, di 
005b4142  je 0x5b419d 
005b4144  mov eax, dword ptr [0x5e0600] 
005b4149  test eax, eax 
005b414b  jne 0x5b4162 
005b414d  push 0x5e0600 
005b4152  push 0x40a204 
005b4157  call dword ptr [0x5ea460] __vbaNew2
005b415d  mov eax, dword ptr [0x5e0600] 
005b4162  mov ecx, dword ptr [eax] 
005b4164  push eax 
005b4165  call dword ptr [ecx + 0x338] 
005b416b  push eax 
005b416c  lea edx, [ebp - 0x18] 
005b416f  push edx 
005b4170  call esi 
005b4172  mov edi, eax 
005b4174  mov eax, dword ptr [edi] 
005b4176  push 0x41227c 
005b417b  push edi 
005b417c  call dword ptr [eax + 0xbc] 
005b4182  test eax, eax 
005b4184  jge 0x5b4194 
005b4186  push 0xbc 
005b418b  push 0x40c980 
005b4190  push edi 
005b4191  push eax 
005b4192  call ebx 
005b4194  lea ecx, [ebp - 0x18] 
005b4197  call dword ptr [0x5ea514] __vbaFreeObj
005b419d  mov eax, dword ptr [0x5e0600] 
005b41a2  test eax, eax 
005b41a4  jne 0x5b41bb 
005b41a6  push 0x5e0600 
005b41ab  push 0x40a204 
005b41b0  call dword ptr [0x5ea460] __vbaNew2
005b41b6  mov eax, dword ptr [0x5e0600] 
005b41bb  mov ecx, dword ptr [eax] 
005b41bd  push eax 
005b41be  call dword ptr [ecx + 0x300] 
005b41c4  push eax 
005b41c5  lea edx, [ebp - 0x18] 
005b41c8  push edx 
005b41c9  call esi 
005b41cb  lea ecx, [ebp - 0x60] 
005b41ce  mov edi, eax 
005b41d0  mov eax, dword ptr [edi] 
005b41d2  push ecx 
005b41d3  push edi 
005b41d4  call dword ptr [eax + 0x90] 
005b41da  test eax, eax 
005b41dc  jge 0x5b41ec 
005b41de  push 0x90 
005b41e3  push 0x40d8e0 
005b41e8  push edi 
005b41e9  push eax 
005b41ea  call ebx 
005b41ec  xor edx, edx 
005b41ee  cmp word ptr [ebp - 0x60], -1 
005b41f3  lea ecx, [ebp - 0x18] 
005b41f6  sete dl 
005b41f9  neg edx 
005b41fb  mov di, dx 
005b41fe  call dword ptr [0x5ea514] __vbaFreeObj
005b4204  test di, di 
005b4207  je 0x5b4262 
005b4209  mov eax, dword ptr [0x5e0600] 
005b420e  test eax, eax 
005b4210  jne 0x5b4227 
005b4212  push 0x5e0600 
005b4217  push 0x40a204 
005b421c  call dword ptr [0x5ea460] __vbaNew2
005b4222  mov eax, dword ptr [0x5e0600] 
005b4227  mov ecx, dword ptr [eax] 
005b4229  push eax 
005b422a  call dword ptr [ecx + 0x300] 
005b4230  push eax 
005b4231  lea edx, [ebp - 0x18] 
005b4234  push edx 
005b4235  call esi 
005b4237  mov edi, eax 
005b4239  mov eax, dword ptr [edi] 
005b423b  push 0x41227c 
005b4240  push edi 
005b4241  call dword ptr [eax + 0x1bc] 
005b4247  test eax, eax 
005b4249  jge 0x5b4259 
005b424b  push 0x1bc 
005b4250  push 0x40d8e0 
005b4255  push edi 
005b4256  push eax 
005b4257  call ebx 
005b4259  lea ecx, [ebp - 0x18] 
005b425c  call dword ptr [0x5ea514] __vbaFreeObj
005b4262  mov eax, dword ptr [0x5e05b0] 
005b4267  test eax, eax 
005b4269  jne 0x5b427b 
005b426b  push 0x5e05b0 
005b4270  push 0x40802c 
005b4275  call dword ptr [0x5ea460] __vbaNew2
005b427b  mov edi, dword ptr [0x5e05b0] 
005b4281  mov ecx, dword ptr [edi] 
005b4283  push 0 
005b4285  push edi 
005b4286  call dword ptr [ecx + 0x94] 
005b428c  test eax, eax 
005b428e  jge 0x5b429e 
005b4290  push 0x94 
005b4295  push 0x40d1d0 
005b429a  push edi 
005b429b  push eax 
005b429c  call ebx 
005b429e  mov eax, dword ptr [0x5e05d8] 
005b42a3  test eax, eax 
005b42a5  jne 0x5b42bc 
005b42a7  push 0x5e05d8 
005b42ac  push 0x403f60 
005b42b1  call dword ptr [0x5ea460] __vbaNew2
005b42b7  mov eax, dword ptr [0x5e05d8] 
005b42bc  mov edx, dword ptr [eax] 
005b42be  push eax 
005b42bf  call dword ptr [edx + 0x304] 
005b42c5  push eax 
005b42c6  lea eax, [ebp - 0x18] 
005b42c9  push eax 
005b42ca  call esi 
005b42cc  lea edx, [ebp - 0x14] 
005b42cf  mov edi, eax 
005b42d1  mov ecx, dword ptr [edi] 
005b42d3  push edx 
005b42d4  push edi 
005b42d5  call dword ptr [ecx + 0x1b8] 
005b42db  test eax, eax 
005b42dd  jge 0x5b42ed 
005b42df  push 0x1b8 
005b42e4  push 0x40d8e0 
005b42e9  push edi 
005b42ea  push eax 
005b42eb  call ebx 
005b42ed  mov eax, dword ptr [ebp - 0x14] 
005b42f0  push eax 
005b42f1  push 0x410dec 
005b42f6  call dword ptr [0x5ea3bc] __vbaStrCmp
005b42fc  mov edi, eax 
005b42fe  neg edi 
005b4300  sbb edi, edi 
005b4302  inc edi 
005b4303  lea ecx, [ebp - 0x14] 
005b4306  neg edi 
005b4308  call dword ptr [0x5ea510] __vbaFreeStr
005b430e  lea ecx, [ebp - 0x18] 
005b4311  call dword ptr [0x5ea514] __vbaFreeObj
005b4317  test di, di 
005b431a  mov eax, dword ptr [0x5e05d8] 
005b431f  je 0x5b441b 
005b4325  test eax, eax 
005b4327  jne 0x5b433e 
005b4329  push 0x5e05d8 
005b432e  push 0x403f60 
005b4333  call dword ptr [0x5ea460] __vbaNew2
005b4339  mov eax, dword ptr [0x5e05d8] 
005b433e  mov ecx, dword ptr [eax] 
005b4340  push eax 
005b4341  call dword ptr [ecx + 0x304] 
005b4347  push eax 
005b4348  lea edx, [ebp - 0x2c] 
005b434b  push edx 
005b434c  call esi 
005b434e  mov ebx, eax 
005b4350  mov eax, dword ptr [0x5e05d8] 
005b4355  test eax, eax 
005b4357  jne 0x5b436e 
005b4359  push 0x5e05d8 
005b435e  push 0x403f60 
005b4363  call dword ptr [0x5ea460] __vbaNew2
005b4369  mov eax, dword ptr [0x5e05d8] 
005b436e  mov ecx, dword ptr [eax] 
005b4370  push 0x40c928 
005b4375  push 0 
005b4377  push 4 
005b4379  push eax 
005b437a  call dword ptr [ecx + 0x314] 
005b4380  push eax 
005b4381  lea edx, [ebp - 0x18] 
005b4384  push edx 
005b4385  call esi 
005b4387  push eax 
005b4388  lea eax, [ebp - 0x3c] 
005b438b  push eax 
005b438c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b4392  add esp, 0x10 
005b4395  push eax 
005b4396  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b439c  push eax 
005b439d  lea ecx, [ebp - 0x1c] 
005b43a0  push ecx 
005b43a1  call esi 
005b43a3  mov edi, eax 
005b43a5  lea eax, [ebp - 0x20] 
005b43a8  push eax 
005b43a9  lea ecx, [ebp - 0x4c] 
005b43ac  push ecx 
005b43ad  mov dword ptr [ebp - 0x44], 3 
005b43b4  mov dword ptr [ebp - 0x4c], 2 
005b43bb  mov edx, dword ptr [edi] 
005b43bd  push edi 
005b43be  call dword ptr [edx + 0x24] 
005b43c1  test eax, eax 
005b43c3  jge 0x5b43d4 
005b43c5  push 0x24 
005b43c7  push 0x40c928 
005b43cc  push edi 
005b43cd  push eax 
005b43ce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b43d4  mov eax, dword ptr [ebp - 0x20] 
005b43d7  mov edx, dword ptr [eax] 
005b43d9  lea ecx, [ebp - 0x24] 
005b43dc  push ecx 
005b43dd  push eax 
005b43de  mov edi, eax 
005b43e0  call dword ptr [edx + 0x34] 
005b43e3  test eax, eax 
005b43e5  jge 0x5b43f6 
005b43e7  push 0x34 
005b43e9  push 0x40c970 
005b43ee  push edi 
005b43ef  push eax 
005b43f0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b43f6  mov eax, dword ptr [ebp - 0x24] 
005b43f9  push eax 
005b43fa  lea edx, [ebp - 0x28] 
005b43fd  mov dword ptr [ebp - 0x24], 0 
005b4404  mov edi, dword ptr [ebx] 
005b4406  push edx 
005b4407  call esi 
005b4409  push eax 
005b440a  push ebx 
005b440b  call dword ptr [edi + 0x64] 
005b440e  test eax, eax 
005b4410  jge 0x5b4517 
005b4416  jmp 0x5b4508 
005b441b  test eax, eax 
005b441d  jne 0x5b4434 
005b441f  push 0x5e05d8 
005b4424  push 0x403f60 
005b4429  call dword ptr [0x5ea460] __vbaNew2
005b442f  mov eax, dword ptr [0x5e05d8] 
005b4434  mov ecx, dword ptr [eax] 
005b4436  push eax 
005b4437  call dword ptr [ecx + 0x304] 
005b443d  push eax 
005b443e  lea edx, [ebp - 0x2c] 
005b4441  push edx 
005b4442  call esi 
005b4444  mov ebx, eax 
005b4446  mov eax, dword ptr [0x5e05d8] 
005b444b  test eax, eax 
005b444d  jne 0x5b4464 
005b444f  push 0x5e05d8 
005b4454  push 0x403f60 
005b4459  call dword ptr [0x5ea460] __vbaNew2
005b445f  mov eax, dword ptr [0x5e05d8] 
005b4464  mov ecx, dword ptr [eax] 
005b4466  push 0x40c928 
005b446b  push 0 
005b446d  push 4 
005b446f  push eax 
005b4470  call dword ptr [ecx + 0x314] 
005b4476  push eax 
005b4477  lea edx, [ebp - 0x18] 
005b447a  push edx 
005b447b  call esi 
005b447d  push eax 
005b447e  lea eax, [ebp - 0x3c] 
005b4481  push eax 
005b4482  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b4488  add esp, 0x10 
005b448b  push eax 
005b448c  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b4492  push eax 
005b4493  lea ecx, [ebp - 0x1c] 
005b4496  push ecx 
005b4497  call esi 
005b4499  mov edi, eax 
005b449b  lea eax, [ebp - 0x20] 
005b449e  push eax 
005b449f  lea ecx, [ebp - 0x4c] 
005b44a2  push ecx 
005b44a3  mov dword ptr [ebp - 0x44], 4 
005b44aa  mov dword ptr [ebp - 0x4c], 2 
005b44b1  mov edx, dword ptr [edi] 
005b44b3  push edi 
005b44b4  call dword ptr [edx + 0x24] 
005b44b7  test eax, eax 
005b44b9  jge 0x5b44ca 
005b44bb  push 0x24 
005b44bd  push 0x40c928 
005b44c2  push edi 
005b44c3  push eax 
005b44c4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b44ca  mov eax, dword ptr [ebp - 0x20] 
005b44cd  mov edx, dword ptr [eax] 
005b44cf  lea ecx, [ebp - 0x24] 
005b44d2  push ecx 
005b44d3  push eax 
005b44d4  mov edi, eax 
005b44d6  call dword ptr [edx + 0x34] 
005b44d9  test eax, eax 
005b44db  jge 0x5b44ec 
005b44dd  push 0x34 
005b44df  push 0x40c970 
005b44e4  push edi 
005b44e5  push eax 
005b44e6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b44ec  mov eax, dword ptr [ebp - 0x24] 
005b44ef  push eax 
005b44f0  lea edx, [ebp - 0x28] 
005b44f3  mov dword ptr [ebp - 0x24], 0 
005b44fa  mov edi, dword ptr [ebx] 
005b44fc  push edx 
005b44fd  call esi 
005b44ff  push eax 
005b4500  push ebx 
005b4501  call dword ptr [edi + 0x64] 
005b4504  test eax, eax 
005b4506  jge 0x5b4517 
005b4508  push 0x64 
005b450a  push 0x40d8e0 
005b450f  push ebx 
005b4510  push eax 
005b4511  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4517  lea eax, [ebp - 0x2c] 
005b451a  push eax 
005b451b  lea ecx, [ebp - 0x28] 
005b451e  push ecx 
005b451f  lea edx, [ebp - 0x20] 
005b4522  push edx 
005b4523  lea eax, [ebp - 0x1c] 
005b4526  push eax 
005b4527  lea ecx, [ebp - 0x18] 
005b452a  push ecx 
005b452b  push 5 
005b452d  call dword ptr [0x5ea300] __vbaFreeObjList
005b4533  add esp, 0x18 
005b4536  lea edx, [ebp - 0x4c] 
005b4539  push edx 
005b453a  lea eax, [ebp - 0x3c] 
005b453d  push eax 
005b453e  push 2 
005b4540  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b4546  mov eax, dword ptr [0x5e05d8] 
005b454b  add esp, 0xc 
005b454e  test eax, eax 
005b4550  jne 0x5b4567 
005b4552  push 0x5e05d8 
005b4557  push 0x403f60 
005b455c  call dword ptr [0x5ea460] __vbaNew2
005b4562  mov eax, dword ptr [0x5e05d8] 
005b4567  mov ecx, dword ptr [eax] 
005b4569  push eax 
005b456a  call dword ptr [ecx + 0x304] 
005b4570  push eax 
005b4571  lea edx, [ebp - 0x18] 
005b4574  push edx 
005b4575  call esi 
005b4577  mov edi, eax 
005b4579  mov eax, dword ptr [edi] 
005b457b  push 0 
005b457d  push edi 
005b457e  call dword ptr [eax + 0x94] 
005b4584  test eax, eax 
005b4586  jge 0x5b459a 
005b4588  push 0x94 
005b458d  push 0x40d8e0 
005b4592  push edi 
005b4593  push eax 
005b4594  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b459a  mov ebx, dword ptr [0x5ea514] 
005b45a0  lea ecx, [ebp - 0x18] 
005b45a3  call ebx 
005b45a5  mov eax, dword ptr [0x5e0600] 
005b45aa  test eax, eax 
005b45ac  jne 0x5b45c3 
005b45ae  push 0x5e0600 
005b45b3  push 0x40a204 
005b45b8  call dword ptr [0x5ea460] __vbaNew2
005b45be  mov eax, dword ptr [0x5e0600] 
005b45c3  mov ecx, dword ptr [eax] 
005b45c5  push eax 
005b45c6  call dword ptr [ecx + 0x34c] 
005b45cc  push eax 
005b45cd  lea edx, [ebp - 0x18] 
005b45d0  push edx 
005b45d1  call esi 
005b45d3  mov edi, eax 
005b45d5  mov eax, dword ptr [edi] 
005b45d7  push 0 
005b45d9  push edi 
005b45da  call dword ptr [eax + 0x84] 
005b45e0  test eax, eax 
005b45e2  jge 0x5b45f6 
005b45e4  push 0x84 
005b45e9  push 0x40c980 
005b45ee  push edi 
005b45ef  push eax 
005b45f0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b45f6  lea ecx, [ebp - 0x18] 
005b45f9  call ebx 
005b45fb  mov eax, dword ptr [0x5e0600] 
005b4600  test eax, eax 
005b4602  jne 0x5b4619 
005b4604  push 0x5e0600 
005b4609  push 0x40a204 
005b460e  call dword ptr [0x5ea460] __vbaNew2
005b4614  mov eax, dword ptr [0x5e0600] 
005b4619  mov ecx, dword ptr [eax] 
005b461b  push eax 
005b461c  call dword ptr [ecx + 0x34c] 
005b4622  push eax 
005b4623  lea edx, [ebp - 0x2c] 
005b4626  push edx 
005b4627  call esi 
005b4629  mov ebx, eax 
005b462b  mov eax, dword ptr [0x5e0600] 
005b4630  test eax, eax 
005b4632  jne 0x5b4649 
005b4634  push 0x5e0600 
005b4639  push 0x40a204 
005b463e  call dword ptr [0x5ea460] __vbaNew2
005b4644  mov eax, dword ptr [0x5e0600] 
005b4649  mov ecx, dword ptr [eax] 
005b464b  push 0x40c928 
005b4650  push 0 
005b4652  push 4 
005b4654  push eax 
005b4655  call dword ptr [ecx + 0x3c4] 
005b465b  push eax 
005b465c  lea edx, [ebp - 0x18] 
005b465f  push edx 
005b4660  call esi 
005b4662  push eax 
005b4663  lea eax, [ebp - 0x3c] 
005b4666  push eax 
005b4667  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b466d  add esp, 0x10 
005b4670  push eax 
005b4671  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b4677  push eax 
005b4678  lea ecx, [ebp - 0x1c] 
005b467b  push ecx 
005b467c  call esi 
005b467e  mov edi, eax 
005b4680  lea eax, [ebp - 0x20] 
005b4683  push eax 
005b4684  lea ecx, [ebp - 0x4c] 
005b4687  push ecx 
005b4688  mov dword ptr [ebp - 0x44], 0xe 
005b468f  mov dword ptr [ebp - 0x4c], 2 
005b4696  mov edx, dword ptr [edi] 
005b4698  push edi 
005b4699  call dword ptr [edx + 0x24] 
005b469c  test eax, eax 
005b469e  jge 0x5b46af 
005b46a0  push 0x24 
005b46a2  push 0x40c928 
005b46a7  push edi 
005b46a8  push eax 
005b46a9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b46af  mov eax, dword ptr [ebp - 0x20] 
005b46b2  mov edx, dword ptr [eax] 
005b46b4  lea ecx, [ebp - 0x24] 
005b46b7  push ecx 
005b46b8  push eax 
005b46b9  mov edi, eax 
005b46bb  call dword ptr [edx + 0x34] 
005b46be  test eax, eax 
005b46c0  jge 0x5b46d1 
005b46c2  push 0x34 
005b46c4  push 0x40c970 
005b46c9  push edi 
005b46ca  push eax 
005b46cb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b46d1  mov eax, dword ptr [ebp - 0x24] 
005b46d4  push eax 
005b46d5  lea edx, [ebp - 0x28] 
005b46d8  mov dword ptr [ebp - 0x24], 0 
005b46df  mov edi, dword ptr [ebx] 
005b46e1  push edx 
005b46e2  call esi 
005b46e4  push eax 
005b46e5  push ebx 
005b46e6  call dword ptr [edi + 0x5c] 
005b46e9  test eax, eax 
005b46eb  jge 0x5b46fc 
005b46ed  push 0x5c 
005b46ef  push 0x40c980 
005b46f4  push ebx 
005b46f5  push eax 
005b46f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b46fc  lea eax, [ebp - 0x2c] 
005b46ff  push eax 
005b4700  lea ecx, [ebp - 0x28] 
005b4703  push ecx 
005b4704  lea edx, [ebp - 0x20] 
005b4707  push edx 
005b4708  lea eax, [ebp - 0x1c] 
005b470b  push eax 
005b470c  lea ecx, [ebp - 0x18] 
005b470f  push ecx 
005b4710  push 5 
005b4712  call dword ptr [0x5ea300] __vbaFreeObjList
005b4718  add esp, 0x18 
005b471b  lea edx, [ebp - 0x4c] 
005b471e  push edx 
005b471f  lea eax, [ebp - 0x3c] 
005b4722  push eax 
005b4723  push 2 
005b4725  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b472b  mov eax, dword ptr [0x5e0600] 
005b4730  add esp, 0xc 
005b4733  test eax, eax 
005b4735  jne 0x5b474c 
005b4737  push 0x5e0600 
005b473c  push 0x40a204 
005b4741  call dword ptr [0x5ea460] __vbaNew2
005b4747  mov eax, dword ptr [0x5e0600] 
005b474c  mov ecx, dword ptr [eax] 
005b474e  push eax 
005b474f  call dword ptr [ecx + 0x348] 
005b4755  push eax 
005b4756  lea edx, [ebp - 0x18] 
005b4759  push edx 
005b475a  call esi 
005b475c  mov edi, eax 
005b475e  mov eax, dword ptr [edi] 
005b4760  push 0 
005b4762  push edi 
005b4763  call dword ptr [eax + 0x84] 
005b4769  test eax, eax 
005b476b  jge 0x5b477f 
005b476d  push 0x84 
005b4772  push 0x40c980 
005b4777  push edi 
005b4778  push eax 
005b4779  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b477f  lea ecx, [ebp - 0x18] 
005b4782  call dword ptr [0x5ea514] __vbaFreeObj
005b4788  mov eax, dword ptr [0x5e0600] 
005b478d  test eax, eax 
005b478f  jne 0x5b47a6 
005b4791  push 0x5e0600 
005b4796  push 0x40a204 
005b479b  call dword ptr [0x5ea460] __vbaNew2
005b47a1  mov eax, dword ptr [0x5e0600] 
005b47a6  mov ecx, dword ptr [eax] 
005b47a8  push eax 
005b47a9  call dword ptr [ecx + 0x348] 
005b47af  push eax 
005b47b0  lea edx, [ebp - 0x2c] 
005b47b3  push edx 
005b47b4  call esi 
005b47b6  mov ebx, eax 
005b47b8  mov eax, dword ptr [0x5e0600] 
005b47bd  test eax, eax 
005b47bf  jne 0x5b47d6 
005b47c1  push 0x5e0600 
005b47c6  push 0x40a204 
005b47cb  call dword ptr [0x5ea460] __vbaNew2
005b47d1  mov eax, dword ptr [0x5e0600] 
005b47d6  mov ecx, dword ptr [eax] 
005b47d8  push 0x40c928 
005b47dd  push 0 
005b47df  push 4 
005b47e1  push eax 
005b47e2  call dword ptr [ecx + 0x3c8] 
005b47e8  push eax 
005b47e9  lea edx, [ebp - 0x18] 
005b47ec  push edx 
005b47ed  call esi 
005b47ef  push eax 
005b47f0  lea eax, [ebp - 0x3c] 
005b47f3  push eax 
005b47f4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b47fa  add esp, 0x10 
005b47fd  push eax 
005b47fe  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b4804  push eax 
005b4805  lea ecx, [ebp - 0x1c] 
005b4808  push ecx 
005b4809  call esi 
005b480b  mov edi, eax 
005b480d  lea eax, [ebp - 0x20] 
005b4810  push eax 
005b4811  lea ecx, [ebp - 0x4c] 
005b4814  push ecx 
005b4815  mov dword ptr [ebp - 0x44], 9 
005b481c  mov dword ptr [ebp - 0x4c], 2 
005b4823  mov edx, dword ptr [edi] 
005b4825  push edi 
005b4826  call dword ptr [edx + 0x24] 
005b4829  test eax, eax 
005b482b  jge 0x5b483c 
005b482d  push 0x24 
005b482f  push 0x40c928 
005b4834  push edi 
005b4835  push eax 
005b4836  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b483c  mov eax, dword ptr [ebp - 0x20] 
005b483f  mov edx, dword ptr [eax] 
005b4841  lea ecx, [ebp - 0x24] 
005b4844  push ecx 
005b4845  push eax 
005b4846  mov edi, eax 
005b4848  call dword ptr [edx + 0x34] 
005b484b  test eax, eax 
005b484d  jge 0x5b485e 
005b484f  push 0x34 
005b4851  push 0x40c970 
005b4856  push edi 
005b4857  push eax 
005b4858  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b485e  mov eax, dword ptr [ebp - 0x24] 
005b4861  push eax 
005b4862  lea edx, [ebp - 0x28] 
005b4865  mov dword ptr [ebp - 0x24], 0 
005b486c  mov edi, dword ptr [ebx] 
005b486e  push edx 
005b486f  call esi 
005b4871  push eax 
005b4872  push ebx 
005b4873  call dword ptr [edi + 0x5c] 
005b4876  test eax, eax 
005b4878  jge 0x5b4889 
005b487a  push 0x5c 
005b487c  push 0x40c980 
005b4881  push ebx 
005b4882  push eax 
005b4883  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4889  lea eax, [ebp - 0x2c] 
005b488c  push eax 
005b488d  lea ecx, [ebp - 0x28] 
005b4890  push ecx 
005b4891  lea edx, [ebp - 0x20] 
005b4894  push edx 
005b4895  lea eax, [ebp - 0x1c] 
005b4898  push eax 
005b4899  lea ecx, [ebp - 0x18] 
005b489c  push ecx 
005b489d  push 5 
005b489f  call dword ptr [0x5ea300] __vbaFreeObjList
005b48a5  add esp, 0x18 
005b48a8  lea edx, [ebp - 0x4c] 
005b48ab  push edx 
005b48ac  lea eax, [ebp - 0x3c] 
005b48af  push eax 
005b48b0  push 2 
005b48b2  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b48b8  mov eax, dword ptr [0x5e0600] 
005b48bd  add esp, 0xc 
005b48c0  test eax, eax 
005b48c2  jne 0x5b48d9 
005b48c4  push 0x5e0600 
005b48c9  push 0x40a204 
005b48ce  call dword ptr [0x5ea460] __vbaNew2
005b48d4  mov eax, dword ptr [0x5e0600] 
005b48d9  mov ecx, dword ptr [eax] 
005b48db  push eax 
005b48dc  call dword ptr [ecx + 0x344] 
005b48e2  push eax 
005b48e3  lea edx, [ebp - 0x18] 
005b48e6  push edx 
005b48e7  call esi 
005b48e9  mov edi, eax 
005b48eb  mov eax, dword ptr [edi] 
005b48ed  push 0 
005b48ef  push edi 
005b48f0  call dword ptr [eax + 0x84] 
005b48f6  test eax, eax 
005b48f8  jge 0x5b490c 
005b48fa  push 0x84 
005b48ff  push 0x40c980 
005b4904  push edi 
005b4905  push eax 
005b4906  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b490c  lea ecx, [ebp - 0x18] 
005b490f  call dword ptr [0x5ea514] __vbaFreeObj
005b4915  mov eax, dword ptr [0x5e0600] 
005b491a  test eax, eax 
005b491c  jne 0x5b4933 
005b491e  push 0x5e0600 
005b4923  push 0x40a204 
005b4928  call dword ptr [0x5ea460] __vbaNew2
005b492e  mov eax, dword ptr [0x5e0600] 
005b4933  mov ecx, dword ptr [eax] 
005b4935  push eax 
005b4936  call dword ptr [ecx + 0x344] 
005b493c  push eax 
005b493d  lea edx, [ebp - 0x2c] 
005b4940  push edx 
005b4941  call esi 
005b4943  mov ebx, eax 
005b4945  mov eax, dword ptr [0x5e0600] 
005b494a  test eax, eax 
005b494c  jne 0x5b4963 
005b494e  push 0x5e0600 
005b4953  push 0x40a204 
005b4958  call dword ptr [0x5ea460] __vbaNew2
005b495e  mov eax, dword ptr [0x5e0600] 
005b4963  mov ecx, dword ptr [eax] 
005b4965  push 0x40c928 
005b496a  push 0 
005b496c  push 4 
005b496e  push eax 
005b496f  call dword ptr [ecx + 0x3c0] 
005b4975  push eax 
005b4976  lea edx, [ebp - 0x18] 
005b4979  push edx 
005b497a  call esi 
005b497c  push eax 
005b497d  lea eax, [ebp - 0x3c] 
005b4980  push eax 
005b4981  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b4987  add esp, 0x10 
005b498a  push eax 
005b498b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b4991  push eax 
005b4992  lea ecx, [ebp - 0x1c] 
005b4995  push ecx 
005b4996  call esi 
005b4998  mov edi, eax 
005b499a  lea eax, [ebp - 0x20] 
005b499d  push eax 
005b499e  lea ecx, [ebp - 0x4c] 
005b49a1  push ecx 
005b49a2  mov dword ptr [ebp - 0x44], 8 
005b49a9  mov dword ptr [ebp - 0x4c], 2 
005b49b0  mov edx, dword ptr [edi] 
005b49b2  push edi 
005b49b3  call dword ptr [edx + 0x24] 
005b49b6  test eax, eax 
005b49b8  jge 0x5b49c9 
005b49ba  push 0x24 
005b49bc  push 0x40c928 
005b49c1  push edi 
005b49c2  push eax 
005b49c3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b49c9  mov eax, dword ptr [ebp - 0x20] 
005b49cc  mov edx, dword ptr [eax] 
005b49ce  lea ecx, [ebp - 0x24] 
005b49d1  push ecx 
005b49d2  push eax 
005b49d3  mov edi, eax 
005b49d5  call dword ptr [edx + 0x34] 
005b49d8  test eax, eax 
005b49da  jge 0x5b49eb 
005b49dc  push 0x34 
005b49de  push 0x40c970 
005b49e3  push edi 
005b49e4  push eax 
005b49e5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b49eb  mov eax, dword ptr [ebp - 0x24] 
005b49ee  push eax 
005b49ef  lea edx, [ebp - 0x28] 
005b49f2  mov dword ptr [ebp - 0x24], 0 
005b49f9  mov edi, dword ptr [ebx] 
005b49fb  push edx 
005b49fc  call esi 
005b49fe  push eax 
005b49ff  push ebx 
005b4a00  call dword ptr [edi + 0x5c] 
005b4a03  test eax, eax 
005b4a05  jge 0x5b4a16 
005b4a07  push 0x5c 
005b4a09  push 0x40c980 
005b4a0e  push ebx 
005b4a0f  push eax 
005b4a10  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4a16  lea eax, [ebp - 0x2c] 
005b4a19  push eax 
005b4a1a  lea ecx, [ebp - 0x28] 
005b4a1d  push ecx 
005b4a1e  lea edx, [ebp - 0x20] 
005b4a21  push edx 
005b4a22  lea eax, [ebp - 0x1c] 
005b4a25  push eax 
005b4a26  lea ecx, [ebp - 0x18] 
005b4a29  push ecx 
005b4a2a  push 5 
005b4a2c  call dword ptr [0x5ea300] __vbaFreeObjList
005b4a32  add esp, 0x18 
005b4a35  lea edx, [ebp - 0x4c] 
005b4a38  push edx 
005b4a39  lea eax, [ebp - 0x3c] 
005b4a3c  push eax 
005b4a3d  push 2 
005b4a3f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b4a45  mov eax, dword ptr [0x5e0600] 
005b4a4a  add esp, 0xc 
005b4a4d  test eax, eax 
005b4a4f  jne 0x5b4a66 
005b4a51  push 0x5e0600 
005b4a56  push 0x40a204 
005b4a5b  call dword ptr [0x5ea460] __vbaNew2
005b4a61  mov eax, dword ptr [0x5e0600] 
005b4a66  mov ecx, dword ptr [eax] 
005b4a68  push eax 
005b4a69  call dword ptr [ecx + 0x340] 
005b4a6f  push eax 
005b4a70  lea edx, [ebp - 0x18] 
005b4a73  push edx 
005b4a74  call esi 
005b4a76  mov edi, eax 
005b4a78  mov eax, dword ptr [edi] 
005b4a7a  push 0 
005b4a7c  push edi 
005b4a7d  call dword ptr [eax + 0x84] 
005b4a83  test eax, eax 
005b4a85  jge 0x5b4a99 
005b4a87  push 0x84 
005b4a8c  push 0x40c980 
005b4a91  push edi 
005b4a92  push eax 
005b4a93  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4a99  lea ecx, [ebp - 0x18] 
005b4a9c  call dword ptr [0x5ea514] __vbaFreeObj
005b4aa2  mov eax, dword ptr [0x5e0600] 
005b4aa7  test eax, eax 
005b4aa9  jne 0x5b4ac0 
005b4aab  push 0x5e0600 
005b4ab0  push 0x40a204 
005b4ab5  call dword ptr [0x5ea460] __vbaNew2
005b4abb  mov eax, dword ptr [0x5e0600] 
005b4ac0  mov ecx, dword ptr [eax] 
005b4ac2  push eax 
005b4ac3  call dword ptr [ecx + 0x340] 
005b4ac9  push eax 
005b4aca  lea edx, [ebp - 0x2c] 
005b4acd  push edx 
005b4ace  call esi 
005b4ad0  mov ebx, eax 
005b4ad2  mov eax, dword ptr [0x5e0600] 
005b4ad7  test eax, eax 
005b4ad9  jne 0x5b4af0 
005b4adb  push 0x5e0600 
005b4ae0  push 0x40a204 
005b4ae5  call dword ptr [0x5ea460] __vbaNew2
005b4aeb  mov eax, dword ptr [0x5e0600] 
005b4af0  mov ecx, dword ptr [eax] 
005b4af2  push 0x40c928 
005b4af7  push 0 
005b4af9  push 4 
005b4afb  push eax 
005b4afc  call dword ptr [ecx + 0x3bc] 
005b4b02  push eax 
005b4b03  lea edx, [ebp - 0x18] 
005b4b06  push edx 
005b4b07  call esi 
005b4b09  push eax 
005b4b0a  lea eax, [ebp - 0x3c] 
005b4b0d  push eax 
005b4b0e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b4b14  add esp, 0x10 
005b4b17  push eax 
005b4b18  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b4b1e  push eax 
005b4b1f  lea ecx, [ebp - 0x1c] 
005b4b22  push ecx 
005b4b23  call esi 
005b4b25  mov edi, eax 
005b4b27  lea eax, [ebp - 0x20] 
005b4b2a  push eax 
005b4b2b  lea ecx, [ebp - 0x4c] 
005b4b2e  push ecx 
005b4b2f  mov dword ptr [ebp - 0x44], 8 
005b4b36  mov dword ptr [ebp - 0x4c], 2 
005b4b3d  mov edx, dword ptr [edi] 
005b4b3f  push edi 
005b4b40  call dword ptr [edx + 0x24] 
005b4b43  test eax, eax 
005b4b45  jge 0x5b4b56 
005b4b47  push 0x24 
005b4b49  push 0x40c928 
005b4b4e  push edi 
005b4b4f  push eax 
005b4b50  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4b56  mov eax, dword ptr [ebp - 0x20] 
005b4b59  mov edx, dword ptr [eax] 
005b4b5b  lea ecx, [ebp - 0x24] 
005b4b5e  push ecx 
005b4b5f  push eax 
005b4b60  mov edi, eax 
005b4b62  call dword ptr [edx + 0x34] 
005b4b65  test eax, eax 
005b4b67  jge 0x5b4b78 
005b4b69  push 0x34 
005b4b6b  push 0x40c970 
005b4b70  push edi 
005b4b71  push eax 
005b4b72  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4b78  mov eax, dword ptr [ebp - 0x24] 
005b4b7b  push eax 
005b4b7c  lea edx, [ebp - 0x28] 
005b4b7f  mov dword ptr [ebp - 0x24], 0 
005b4b86  mov edi, dword ptr [ebx] 
005b4b88  push edx 
005b4b89  call esi 
005b4b8b  push eax 
005b4b8c  push ebx 
005b4b8d  call dword ptr [edi + 0x5c] 
005b4b90  test eax, eax 
005b4b92  jge 0x5b4ba3 
005b4b94  push 0x5c 
005b4b96  push 0x40c980 
005b4b9b  push ebx 
005b4b9c  push eax 
005b4b9d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4ba3  lea eax, [ebp - 0x2c] 
005b4ba6  push eax 
005b4ba7  lea ecx, [ebp - 0x28] 
005b4baa  push ecx 
005b4bab  lea edx, [ebp - 0x20] 
005b4bae  push edx 
005b4baf  lea eax, [ebp - 0x1c] 
005b4bb2  push eax 
005b4bb3  lea ecx, [ebp - 0x18] 
005b4bb6  push ecx 
005b4bb7  push 5 
005b4bb9  call dword ptr [0x5ea300] __vbaFreeObjList
005b4bbf  add esp, 0x18 
005b4bc2  lea edx, [ebp - 0x4c] 
005b4bc5  push edx 
005b4bc6  lea eax, [ebp - 0x3c] 
005b4bc9  push eax 
005b4bca  push 2 
005b4bcc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b4bd2  mov eax, dword ptr [0x5e0600] 
005b4bd7  add esp, 0xc 
005b4bda  test eax, eax 
005b4bdc  jne 0x5b4bf3 
005b4bde  push 0x5e0600 
005b4be3  push 0x40a204 
005b4be8  call dword ptr [0x5ea460] __vbaNew2
005b4bee  mov eax, dword ptr [0x5e0600] 
005b4bf3  mov ecx, dword ptr [eax] 
005b4bf5  push eax 
005b4bf6  call dword ptr [ecx + 0x33c] 
005b4bfc  push eax 
005b4bfd  lea edx, [ebp - 0x18] 
005b4c00  push edx 
005b4c01  call esi 
005b4c03  mov edi, eax 
005b4c05  mov eax, dword ptr [edi] 
005b4c07  push 0 
005b4c09  push edi 
005b4c0a  call dword ptr [eax + 0x84] 
005b4c10  test eax, eax 
005b4c12  jge 0x5b4c26 
005b4c14  push 0x84 
005b4c19  push 0x40c980 
005b4c1e  push edi 
005b4c1f  push eax 
005b4c20  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4c26  lea ecx, [ebp - 0x18] 
005b4c29  call dword ptr [0x5ea514] __vbaFreeObj
005b4c2f  mov eax, dword ptr [0x5e0600] 
005b4c34  test eax, eax 
005b4c36  jne 0x5b4c4d 
005b4c38  push 0x5e0600 
005b4c3d  push 0x40a204 
005b4c42  call dword ptr [0x5ea460] __vbaNew2
005b4c48  mov eax, dword ptr [0x5e0600] 
005b4c4d  mov ecx, dword ptr [eax] 
005b4c4f  push eax 
005b4c50  call dword ptr [ecx + 0x33c] 
005b4c56  push eax 
005b4c57  lea edx, [ebp - 0x2c] 
005b4c5a  push edx 
005b4c5b  call esi 
005b4c5d  mov ebx, eax 
005b4c5f  mov eax, dword ptr [0x5e0600] 
005b4c64  test eax, eax 
005b4c66  jne 0x5b4c7d 
005b4c68  push 0x5e0600 
005b4c6d  push 0x40a204 
005b4c72  call dword ptr [0x5ea460] __vbaNew2
005b4c78  mov eax, dword ptr [0x5e0600] 
005b4c7d  mov ecx, dword ptr [eax] 
005b4c7f  push 0x40c928 
005b4c84  push 0 
005b4c86  push 4 
005b4c88  push eax 
005b4c89  call dword ptr [ecx + 0x3b8] 
005b4c8f  push eax 
005b4c90  lea edx, [ebp - 0x18] 
005b4c93  push edx 
005b4c94  call esi 
005b4c96  push eax 
005b4c97  lea eax, [ebp - 0x3c] 
005b4c9a  push eax 
005b4c9b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b4ca1  add esp, 0x10 
005b4ca4  push eax 
005b4ca5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b4cab  push eax 
005b4cac  lea ecx, [ebp - 0x1c] 
005b4caf  push ecx 
005b4cb0  call esi 
005b4cb2  mov edi, eax 
005b4cb4  lea eax, [ebp - 0x20] 
005b4cb7  push eax 
005b4cb8  lea ecx, [ebp - 0x4c] 
005b4cbb  push ecx 
005b4cbc  mov dword ptr [ebp - 0x44], 8 
005b4cc3  mov dword ptr [ebp - 0x4c], 2 
005b4cca  mov edx, dword ptr [edi] 
005b4ccc  push edi 
005b4ccd  call dword ptr [edx + 0x24] 
005b4cd0  test eax, eax 
005b4cd2  jge 0x5b4ce3 
005b4cd4  push 0x24 
005b4cd6  push 0x40c928 
005b4cdb  push edi 
005b4cdc  push eax 
005b4cdd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4ce3  mov eax, dword ptr [ebp - 0x20] 
005b4ce6  mov edx, dword ptr [eax] 
005b4ce8  lea ecx, [ebp - 0x24] 
005b4ceb  push ecx 
005b4cec  push eax 
005b4ced  mov edi, eax 
005b4cef  call dword ptr [edx + 0x34] 
005b4cf2  test eax, eax 
005b4cf4  jge 0x5b4d05 
005b4cf6  push 0x34 
005b4cf8  push 0x40c970 
005b4cfd  push edi 
005b4cfe  push eax 
005b4cff  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4d05  mov eax, dword ptr [ebp - 0x24] 
005b4d08  push eax 
005b4d09  lea edx, [ebp - 0x28] 
005b4d0c  mov dword ptr [ebp - 0x24], 0 
005b4d13  mov edi, dword ptr [ebx] 
005b4d15  push edx 
005b4d16  call esi 
005b4d18  push eax 
005b4d19  push ebx 
005b4d1a  call dword ptr [edi + 0x5c] 
005b4d1d  test eax, eax 
005b4d1f  jge 0x5b4d30 
005b4d21  push 0x5c 
005b4d23  push 0x40c980 
005b4d28  push ebx 
005b4d29  push eax 
005b4d2a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4d30  lea eax, [ebp - 0x2c] 
005b4d33  push eax 
005b4d34  lea ecx, [ebp - 0x28] 
005b4d37  push ecx 
005b4d38  lea edx, [ebp - 0x20] 
005b4d3b  push edx 
005b4d3c  lea eax, [ebp - 0x1c] 
005b4d3f  push eax 
005b4d40  lea ecx, [ebp - 0x18] 
005b4d43  push ecx 
005b4d44  push 5 
005b4d46  call dword ptr [0x5ea300] __vbaFreeObjList
005b4d4c  add esp, 0x18 
005b4d4f  lea edx, [ebp - 0x4c] 
005b4d52  push edx 
005b4d53  lea eax, [ebp - 0x3c] 
005b4d56  push eax 
005b4d57  push 2 
005b4d59  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b4d5f  mov eax, dword ptr [0x5e0600] 
005b4d64  add esp, 0xc 
005b4d67  test eax, eax 
005b4d69  jne 0x5b4d80 
005b4d6b  push 0x5e0600 
005b4d70  push 0x40a204 
005b4d75  call dword ptr [0x5ea460] __vbaNew2
005b4d7b  mov eax, dword ptr [0x5e0600] 
005b4d80  mov ecx, dword ptr [eax] 
005b4d82  push eax 
005b4d83  call dword ptr [ecx + 0x338] 
005b4d89  push eax 
005b4d8a  lea edx, [ebp - 0x18] 
005b4d8d  push edx 
005b4d8e  call esi 
005b4d90  mov edi, eax 
005b4d92  mov eax, dword ptr [edi] 
005b4d94  push 0 
005b4d96  push edi 
005b4d97  call dword ptr [eax + 0x84] 
005b4d9d  test eax, eax 
005b4d9f  jge 0x5b4db3 
005b4da1  push 0x84 
005b4da6  push 0x40c980 
005b4dab  push edi 
005b4dac  push eax 
005b4dad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4db3  lea ecx, [ebp - 0x18] 
005b4db6  call dword ptr [0x5ea514] __vbaFreeObj
005b4dbc  mov eax, dword ptr [0x5e0600] 
005b4dc1  test eax, eax 
005b4dc3  jne 0x5b4dda 
005b4dc5  push 0x5e0600 
005b4dca  push 0x40a204 
005b4dcf  call dword ptr [0x5ea460] __vbaNew2
005b4dd5  mov eax, dword ptr [0x5e0600] 
005b4dda  mov ecx, dword ptr [eax] 
005b4ddc  push eax 
005b4ddd  call dword ptr [ecx + 0x338] 
005b4de3  push eax 
005b4de4  lea edx, [ebp - 0x2c] 
005b4de7  push edx 
005b4de8  call esi 
005b4dea  mov ebx, eax 
005b4dec  mov eax, dword ptr [0x5e0600] 
005b4df1  test eax, eax 
005b4df3  jne 0x5b4e0a 
005b4df5  push 0x5e0600 
005b4dfa  push 0x40a204 
005b4dff  call dword ptr [0x5ea460] __vbaNew2
005b4e05  mov eax, dword ptr [0x5e0600] 
005b4e0a  mov ecx, dword ptr [eax] 
005b4e0c  push 0x40c928 
005b4e11  push 0 
005b4e13  push 4 
005b4e15  push eax 
005b4e16  call dword ptr [ecx + 0x3b4] 
005b4e1c  push eax 
005b4e1d  lea edx, [ebp - 0x18] 
005b4e20  push edx 
005b4e21  call esi 
005b4e23  push eax 
005b4e24  lea eax, [ebp - 0x3c] 
005b4e27  push eax 
005b4e28  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b4e2e  add esp, 0x10 
005b4e31  push eax 
005b4e32  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b4e38  push eax 
005b4e39  lea ecx, [ebp - 0x1c] 
005b4e3c  push ecx 
005b4e3d  call esi 
005b4e3f  mov edi, eax 
005b4e41  lea eax, [ebp - 0x20] 
005b4e44  push eax 
005b4e45  lea ecx, [ebp - 0x4c] 
005b4e48  push ecx 
005b4e49  mov dword ptr [ebp - 0x44], 8 
005b4e50  mov dword ptr [ebp - 0x4c], 2 
005b4e57  mov edx, dword ptr [edi] 
005b4e59  push edi 
005b4e5a  call dword ptr [edx + 0x24] 
005b4e5d  test eax, eax 
005b4e5f  jge 0x5b4e70 
005b4e61  push 0x24 
005b4e63  push 0x40c928 
005b4e68  push edi 
005b4e69  push eax 
005b4e6a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4e70  mov eax, dword ptr [ebp - 0x20] 
005b4e73  mov edx, dword ptr [eax] 
005b4e75  lea ecx, [ebp - 0x24] 
005b4e78  push ecx 
005b4e79  push eax 
005b4e7a  mov edi, eax 
005b4e7c  call dword ptr [edx + 0x34] 
005b4e7f  test eax, eax 
005b4e81  jge 0x5b4e92 
005b4e83  push 0x34 
005b4e85  push 0x40c970 
005b4e8a  push edi 
005b4e8b  push eax 
005b4e8c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4e92  mov eax, dword ptr [ebp - 0x24] 
005b4e95  push eax 
005b4e96  lea edx, [ebp - 0x28] 
005b4e99  mov dword ptr [ebp - 0x24], 0 
005b4ea0  mov edi, dword ptr [ebx] 
005b4ea2  push edx 
005b4ea3  call esi 
005b4ea5  push eax 
005b4ea6  push ebx 
005b4ea7  call dword ptr [edi + 0x5c] 
005b4eaa  test eax, eax 
005b4eac  jge 0x5b4ebd 
005b4eae  push 0x5c 
005b4eb0  push 0x40c980 
005b4eb5  push ebx 
005b4eb6  push eax 
005b4eb7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4ebd  lea eax, [ebp - 0x2c] 
005b4ec0  push eax 
005b4ec1  lea ecx, [ebp - 0x28] 
005b4ec4  push ecx 
005b4ec5  lea edx, [ebp - 0x20] 
005b4ec8  push edx 
005b4ec9  lea eax, [ebp - 0x1c] 
005b4ecc  push eax 
005b4ecd  lea ecx, [ebp - 0x18] 
005b4ed0  push ecx 
005b4ed1  push 5 
005b4ed3  call dword ptr [0x5ea300] __vbaFreeObjList
005b4ed9  add esp, 0x18 
005b4edc  lea edx, [ebp - 0x4c] 
005b4edf  push edx 
005b4ee0  lea eax, [ebp - 0x3c] 
005b4ee3  push eax 
005b4ee4  push 2 
005b4ee6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b4eec  mov eax, dword ptr [0x5e0600] 
005b4ef1  add esp, 0xc 
005b4ef4  test eax, eax 
005b4ef6  jne 0x5b4f0d 
005b4ef8  push 0x5e0600 
005b4efd  push 0x40a204 
005b4f02  call dword ptr [0x5ea460] __vbaNew2
005b4f08  mov eax, dword ptr [0x5e0600] 
005b4f0d  mov ecx, dword ptr [eax] 
005b4f0f  push eax 
005b4f10  call dword ptr [ecx + 0x330] 
005b4f16  push eax 
005b4f17  lea edx, [ebp - 0x18] 
005b4f1a  push edx 
005b4f1b  call esi 
005b4f1d  mov edi, eax 
005b4f1f  mov eax, dword ptr [edi] 
005b4f21  push 0 
005b4f23  push edi 
005b4f24  call dword ptr [eax + 0x84] 
005b4f2a  test eax, eax 
005b4f2c  jge 0x5b4f40 
005b4f2e  push 0x84 
005b4f33  push 0x40c980 
005b4f38  push edi 
005b4f39  push eax 
005b4f3a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4f40  lea ecx, [ebp - 0x18] 
005b4f43  call dword ptr [0x5ea514] __vbaFreeObj
005b4f49  mov eax, dword ptr [0x5e0600] 
005b4f4e  test eax, eax 
005b4f50  jne 0x5b4f67 
005b4f52  push 0x5e0600 
005b4f57  push 0x40a204 
005b4f5c  call dword ptr [0x5ea460] __vbaNew2
005b4f62  mov eax, dword ptr [0x5e0600] 
005b4f67  mov ecx, dword ptr [eax] 
005b4f69  push eax 
005b4f6a  call dword ptr [ecx + 0x330] 
005b4f70  push eax 
005b4f71  lea edx, [ebp - 0x2c] 
005b4f74  push edx 
005b4f75  call esi 
005b4f77  mov ebx, eax 
005b4f79  mov eax, dword ptr [0x5e0600] 
005b4f7e  test eax, eax 
005b4f80  jne 0x5b4f97 
005b4f82  push 0x5e0600 
005b4f87  push 0x40a204 
005b4f8c  call dword ptr [0x5ea460] __vbaNew2
005b4f92  mov eax, dword ptr [0x5e0600] 
005b4f97  mov ecx, dword ptr [eax] 
005b4f99  push 0x40c928 
005b4f9e  push 0 
005b4fa0  push 4 
005b4fa2  push eax 
005b4fa3  call dword ptr [ecx + 0x3a8] 
005b4fa9  push eax 
005b4faa  lea edx, [ebp - 0x18] 
005b4fad  push edx 
005b4fae  call esi 
005b4fb0  push eax 
005b4fb1  lea eax, [ebp - 0x3c] 
005b4fb4  push eax 
005b4fb5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b4fbb  add esp, 0x10 
005b4fbe  push eax 
005b4fbf  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b4fc5  push eax 
005b4fc6  lea ecx, [ebp - 0x1c] 
005b4fc9  push ecx 
005b4fca  call esi 
005b4fcc  mov edi, eax 
005b4fce  lea eax, [ebp - 0x20] 
005b4fd1  push eax 
005b4fd2  lea ecx, [ebp - 0x4c] 
005b4fd5  push ecx 
005b4fd6  mov dword ptr [ebp - 0x44], 0xc 
005b4fdd  mov dword ptr [ebp - 0x4c], 2 
005b4fe4  mov edx, dword ptr [edi] 
005b4fe6  push edi 
005b4fe7  call dword ptr [edx + 0x24] 
005b4fea  test eax, eax 
005b4fec  jge 0x5b4ffd 
005b4fee  push 0x24 
005b4ff0  push 0x40c928 
005b4ff5  push edi 
005b4ff6  push eax 
005b4ff7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b4ffd  mov eax, dword ptr [ebp - 0x20] 
005b5000  mov edx, dword ptr [eax] 
005b5002  lea ecx, [ebp - 0x24] 
005b5005  push ecx 
005b5006  push eax 
005b5007  mov edi, eax 
005b5009  call dword ptr [edx + 0x34] 
005b500c  test eax, eax 
005b500e  jge 0x5b501f 
005b5010  push 0x34 
005b5012  push 0x40c970 
005b5017  push edi 
005b5018  push eax 
005b5019  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b501f  mov eax, dword ptr [ebp - 0x24] 
005b5022  push eax 
005b5023  lea edx, [ebp - 0x28] 
005b5026  mov dword ptr [ebp - 0x24], 0 
005b502d  mov edi, dword ptr [ebx] 
005b502f  push edx 
005b5030  call esi 
005b5032  push eax 
005b5033  push ebx 
005b5034  call dword ptr [edi + 0x5c] 
005b5037  test eax, eax 
005b5039  jge 0x5b504a 
005b503b  push 0x5c 
005b503d  push 0x40c980 
005b5042  push ebx 
005b5043  push eax 
005b5044  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b504a  lea eax, [ebp - 0x2c] 
005b504d  push eax 
005b504e  lea ecx, [ebp - 0x28] 
005b5051  push ecx 
005b5052  lea edx, [ebp - 0x20] 
005b5055  push edx 
005b5056  lea eax, [ebp - 0x1c] 
005b5059  push eax 
005b505a  lea ecx, [ebp - 0x18] 
005b505d  push ecx 
005b505e  push 5 
005b5060  call dword ptr [0x5ea300] __vbaFreeObjList
005b5066  add esp, 0x18 
005b5069  lea edx, [ebp - 0x4c] 
005b506c  push edx 
005b506d  lea eax, [ebp - 0x3c] 
005b5070  push eax 
005b5071  push 2 
005b5073  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b5079  add esp, 0xc 
005b507c  push 0x5b50d0 
005b5081  jmp 0x5b50c3 
005b5083  lea ecx, [ebp - 0x14] 
005b5086  call dword ptr [0x5ea510] __vbaFreeStr
005b508c  lea ecx, [ebp - 0x2c] 
005b508f  push ecx 
005b5090  lea edx, [ebp - 0x28] 
005b5093  push edx 
005b5094  lea eax, [ebp - 0x24] 
005b5097  push eax 
005b5098  lea ecx, [ebp - 0x20] 
005b509b  push ecx 
005b509c  lea edx, [ebp - 0x1c] 
005b509f  push edx 
005b50a0  lea eax, [ebp - 0x18] 
005b50a3  push eax 
005b50a4  push 6 
005b50a6  call dword ptr [0x5ea300] __vbaFreeObjList
005b50ac  add esp, 0x1c 
005b50af  lea ecx, [ebp - 0x4c] 
005b50b2  push ecx 
005b50b3  lea edx, [ebp - 0x3c] 
005b50b6  push edx 
005b50b7  push 2 
005b50b9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b50bf  add esp, 0xc 
005b50c2  ret  
005b50c3  lea ecx, [ebp - 0x88] 
005b50c9  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005b50cf  ret  
005b50d0  mov ecx, dword ptr [ebp - 0x10] 
005b50d3  pop edi 
005b50d4  pop esi 
005b50d5  mov dword ptr fs:[0], ecx 
005b50dc  pop ebx 
005b50dd  mov esp, ebp 
005b50df  pop ebp 
005b50e0  ret 4 
005b50e3  nop  
005b50e4  nop  
005b50e5  nop  
005b50e6  nop  
005b50e7  nop  
005b50e8  nop  
005b50e9  nop  
005b50ea  nop  
005b50eb  nop  
005b50ec  nop  
005b50ed  nop  
005b50ee  nop  
005b50ef  nop  
