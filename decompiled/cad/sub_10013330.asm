10013330  xor eax, eax
10013332  mov ecx, 9
10013337  mov dx, word ptr [eax + 0x1001bd32]
1001333e  mov word ptr [eax + 0x1001bd30], dx
10013345  mov dx, word ptr [eax + 0x1001bd62]
1001334c  mov word ptr [eax + 0x1001bd60], dx
10013353  mov dx, word ptr [eax + 0x1001bd4a]
1001335a  mov word ptr [eax + 0x1001bd48], dx
10013361  add eax, 2
10013364  dec ecx
10013365  jne 0x10013337
10013367  mov ax, word ptr [0x1001bd44]
1001336d  mov cx, word ptr [0x1003b97c]
10013374  mov dx, word ptr [0x1003b978]
1001337b  mov word ptr [0x1001bd42], ax
10013381  mov word ptr [0x1001bd72], cx
10013388  mov word ptr [0x1001bd5a], dx
1001338f  ret 
