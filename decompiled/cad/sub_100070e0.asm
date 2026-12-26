100070e0  push ebx
100070e1  push esi
100070e2  mov esi, dword ptr [esp + 0xc]
100070e6  push edi
100070e7  test esi, esi
100070e9  je 0x10007293
100070ef  mov edi, dword ptr [esp + 0x14]
100070f3  test edi, edi
100070f5  je 0x10007293
100070fb  push 0x20
100070fd  call 0x10006fe0
10007102  add esp, 4
10007105  cmp eax, -1
10007108  je 0x10007293
1000710e  mov edx, dword ptr [edi + 8]
10007111  mov al, byte ptr [esp + 0x18]
10007115  or dh, 0x10
10007118  test al, 0x10
1000711a  mov dword ptr [edi + 8], edx
1000711d  je 0x10007178
1000711f  mov ebx, dword ptr [esi + 0x64]
10007122  test ebx, ebx
10007124  jne 0x10007134
10007126  mov eax, dword ptr [0x1001bc60]
1000712b  mov ecx, dword ptr [0x1001bc64]
10007131  lea ebx, [ecx + eax]
10007134  mov edx, dword ptr [esi + 0x4c]
10007137  push 0x20
10007139  shl edx, 5
1000713c  add edx, ebx
1000713e  push edi
1000713f  push edx
10007140  call 0x100057d0
10007145  mov eax, dword ptr [esi + 0x4c]
10007148  add esp, 0xc
1000714b  test eax, eax
1000714d  je 0x10007168
1000714f  mov ecx, dword ptr [edi + 8]
10007152  test ch, 8
10007155  jne 0x10007168
10007157  mov ecx, dword ptr [esi + 0x64]
1000715a  shl eax, 5
1000715d  lea eax, [eax + ecx - 0x18]
10007161  mov ecx, dword ptr [eax]
10007163  and ch, 0xef
10007166  mov dword ptr [eax], ecx
10007168  mov eax, dword ptr [esi + 0x4c]
1000716b  mov dword ptr [esi + 0x64], ebx
1000716e  inc eax
1000716f  mov dword ptr [esi + 0x4c], eax
10007172  xor eax, eax
10007174  pop edi
10007175  pop esi
10007176  pop ebx
10007177  ret 
10007178  test al, 0x20
1000717a  je 0x100071d7
1000717c  mov ebx, dword ptr [esi + 0x68]
1000717f  test ebx, ebx
10007181  jne 0x10007191
10007183  mov edx, dword ptr [0x1001bc60]
10007189  mov eax, dword ptr [0x1001bc64]
1000718e  lea ebx, [eax + edx]
10007191  mov ecx, dword ptr [esi + 0x50]
10007194  push 0x20
10007196  shl ecx, 5
10007199  add ecx, ebx
1000719b  push edi
1000719c  push ecx
1000719d  call 0x100057d0
100071a2  mov eax, dword ptr [esi + 0x50]
100071a5  add esp, 0xc
100071a8  test eax, eax
100071aa  je 0x100071c7
100071ac  mov ecx, dword ptr [edi + 8]
100071af  test ch, 8
100071b2  jne 0x100071c7
100071b4  mov edx, dword ptr [esi + 0x68]
100071b7  shl eax, 5
100071ba  mov ecx, dword ptr [eax + edx - 0x18]
100071be  lea eax, [eax + edx - 0x18]
100071c2  and ch, 0xef
100071c5  mov dword ptr [eax], ecx
100071c7  mov eax, dword ptr [esi + 0x50]
100071ca  mov dword ptr [esi + 0x68], ebx
100071cd  inc eax
100071ce  mov dword ptr [esi + 0x50], eax
100071d1  xor eax, eax
100071d3  pop edi
100071d4  pop esi
100071d5  pop ebx
100071d6  ret 
100071d7  test al, 0x40
100071d9  je 0x10007234
100071db  mov ebx, dword ptr [esi + 0x6c]
100071de  test ebx, ebx
100071e0  jne 0x100071f0
100071e2  mov eax, dword ptr [0x1001bc60]
100071e7  mov ecx, dword ptr [0x1001bc64]
100071ed  lea ebx, [ecx + eax]
100071f0  mov edx, dword ptr [esi + 0x54]
100071f3  push 0x20
100071f5  shl edx, 5
100071f8  add edx, ebx
100071fa  push edi
100071fb  push edx
100071fc  call 0x100057d0
10007201  mov eax, dword ptr [esi + 0x54]
10007204  add esp, 0xc
10007207  test eax, eax
10007209  je 0x10007224
1000720b  mov ecx, dword ptr [edi + 8]
1000720e  test ch, 8
10007211  jne 0x10007224
10007213  mov ecx, dword ptr [esi + 0x6c]
10007216  shl eax, 5
10007219  lea eax, [eax + ecx - 0x18]
1000721d  mov ecx, dword ptr [eax]
1000721f  and ch, 0xef
10007222  mov dword ptr [eax], ecx
10007224  mov eax, dword ptr [esi + 0x54]
10007227  mov dword ptr [esi + 0x6c], ebx
1000722a  inc eax
1000722b  mov dword ptr [esi + 0x54], eax
1000722e  xor eax, eax
10007230  pop edi
10007231  pop esi
10007232  pop ebx
10007233  ret 
10007234  test al, 0x80
10007236  je 0x1000728d
10007238  mov ebx, dword ptr [esi + 0x70]
1000723b  test ebx, ebx
1000723d  jne 0x1000724d
1000723f  mov edx, dword ptr [0x1001bc60]
10007245  mov eax, dword ptr [0x1001bc64]
1000724a  lea ebx, [eax + edx]
1000724d  mov ecx, dword ptr [esi + 0x58]
10007250  push 0x20
10007252  shl ecx, 5
10007255  add ecx, ebx
10007257  push edi
10007258  push ecx
10007259  call 0x100057d0
1000725e  mov eax, dword ptr [esi + 0x58]
10007261  add esp, 0xc
10007264  test eax, eax
10007266  je 0x10007283
10007268  mov ecx, dword ptr [edi + 8]
1000726b  test ch, 8
1000726e  jne 0x10007283
10007270  mov edx, dword ptr [esi + 0x70]
10007273  shl eax, 5
10007276  mov ecx, dword ptr [eax + edx - 0x18]
1000727a  lea eax, [eax + edx - 0x18]
1000727e  and ch, 0xef
10007281  mov dword ptr [eax], ecx
10007283  mov eax, dword ptr [esi + 0x58]
10007286  mov dword ptr [esi + 0x70], ebx
10007289  inc eax
1000728a  mov dword ptr [esi + 0x58], eax
1000728d  xor eax, eax
1000728f  pop edi
10007290  pop esi
10007291  pop ebx
10007292  ret 
10007293  pop edi
10007294  pop esi
10007295  or eax, 0xffffffff
10007298  pop ebx
10007299  ret 
