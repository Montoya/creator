100067d0  mov ecx, dword ptr [esp + 4]
100067d4  test ecx, ecx
100067d6  je 0x1000682a
100067d8  mov eax, dword ptr [esp + 8]
100067dc  test eax, eax
100067de  je 0x1000682a
100067e0  mov edx, eax
100067e2  mov al, byte ptr [ecx]
100067e4  inc ecx
100067e5  test al, al
100067e7  je 0x10006812
100067e9  cmp al, 0x20
100067eb  jle 0x100067f1
100067ed  cmp al, 0x3b
100067ef  jne 0x10006812
100067f1  cmp al, 0x3b
100067f3  jne 0x1000680b
100067f5  mov al, byte ptr [ecx]
100067f7  inc ecx
100067f8  test al, al
100067fa  je 0x1000680b
100067fc  cmp al, 0xd
100067fe  je 0x1000680b
10006800  cmp al, 0xa
10006802  je 0x1000680b
10006804  mov al, byte ptr [ecx]
10006806  inc ecx
10006807  test al, al
10006809  jne 0x100067fc
1000680b  mov al, byte ptr [ecx]
1000680d  inc ecx
1000680e  test al, al
10006810  jne 0x100067e9
10006812  cmp al, 0x20
10006814  jle 0x10006820
10006816  mov byte ptr [edx], al
10006818  mov al, byte ptr [ecx]
1000681a  inc edx
1000681b  inc ecx
1000681c  cmp al, 0x20
1000681e  jg 0x10006816
10006820  neg al
10006822  sbb eax, eax
10006824  mov byte ptr [edx], 0
10006827  and eax, ecx
10006829  ret 
1000682a  xor eax, eax
1000682c  ret 
