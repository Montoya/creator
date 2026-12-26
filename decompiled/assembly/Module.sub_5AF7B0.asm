005af7b0  push ebp 
005af7b1  mov ebp, esp 
005af7b3  sub esp, 8 
005af7b6  push 0x402376 
005af7bb  mov eax, dword ptr fs:[0] 
005af7c1  push eax 
005af7c2  mov dword ptr fs:[0], esp 
005af7c9  sub esp, 0x10 
005af7cc  mov eax, dword ptr [0x5e136c] 
005af7d1  test eax, eax 
005af7d3  push ebx 
005af7d4  push esi 
005af7d5  push edi 
005af7d6  mov dword ptr [ebp - 8], esp 
005af7d9  mov dword ptr [ebp - 4], 0x401e30 
005af7e0  mov dword ptr [ebp - 0x14], 0 
005af7e7  jne 0x5af7fd 
005af7e9  mov edi, dword ptr [0x5ea460] 
005af7ef  push 0x5e136c 
005af7f4  push 0x40c8e8 
005af7f9  call edi 
005af7fb  jmp 0x5af803 
005af7fd  mov edi, dword ptr [0x5ea460] 
005af803  mov eax, dword ptr [0x5e0628] 
005af808  test eax, eax 
005af80a  mov esi, dword ptr [0x5e136c] 
005af810  jne 0x5af81e 
005af812  push 0x5e0628 
005af817  push 0x402d6c 
005af81c  call edi 
005af81e  mov eax, dword ptr [0x5e0628] 
005af823  mov ebx, dword ptr [esi] 
005af825  push eax 
005af826  lea ecx, [ebp - 0x14] 
005af829  push ecx 
005af82a  call dword ptr [0x5ea364] __vbaObjSetAddref
005af830  push eax 
005af831  push esi 
005af832  call dword ptr [ebx + 0xc] 
005af835  test eax, eax 
005af837  jge 0x5af848 
005af839  push 0xc 
005af83b  push 0x40c8d8 
005af840  push esi 
005af841  push eax 
005af842  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af848  lea ecx, [ebp - 0x14] 
005af84b  call dword ptr [0x5ea514] __vbaFreeObj
005af851  mov eax, dword ptr [0x5e136c] 
005af856  test eax, eax 
005af858  jne 0x5af866 
005af85a  push 0x5e136c 
005af85f  push 0x40c8e8 
005af864  call edi 
005af866  mov eax, dword ptr [0x5e0574] 
005af86b  test eax, eax 
005af86d  mov esi, dword ptr [0x5e136c] 
005af873  jne 0x5af881 
005af875  push 0x5e0574 
005af87a  push 0x402f1c 
005af87f  call edi 
005af881  mov edx, dword ptr [0x5e0574] 
005af887  mov ebx, dword ptr [esi] 
005af889  push edx 
005af88a  lea eax, [ebp - 0x14] 
005af88d  push eax 
005af88e  call dword ptr [0x5ea364] __vbaObjSetAddref
005af894  push eax 
005af895  push esi 
005af896  call dword ptr [ebx + 0xc] 
005af899  test eax, eax 
005af89b  jge 0x5af8ac 
005af89d  push 0xc 
005af89f  push 0x40c8d8 
005af8a4  push esi 
005af8a5  push eax 
005af8a6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af8ac  lea ecx, [ebp - 0x14] 
005af8af  call dword ptr [0x5ea514] __vbaFreeObj
005af8b5  mov eax, dword ptr [0x5e136c] 
005af8ba  test eax, eax 
005af8bc  jne 0x5af8ca 
005af8be  push 0x5e136c 
005af8c3  push 0x40c8e8 
005af8c8  call edi 
005af8ca  mov eax, dword ptr [0x5e0600] 
005af8cf  test eax, eax 
005af8d1  mov esi, dword ptr [0x5e136c] 
005af8d7  jne 0x5af8e5 
005af8d9  push 0x5e0600 
005af8de  push 0x40a204 
005af8e3  call edi 
005af8e5  mov ecx, dword ptr [0x5e0600] 
005af8eb  mov ebx, dword ptr [esi] 
005af8ed  push ecx 
005af8ee  lea edx, [ebp - 0x14] 
005af8f1  push edx 
005af8f2  call dword ptr [0x5ea364] __vbaObjSetAddref
005af8f8  push eax 
005af8f9  push esi 
005af8fa  call dword ptr [ebx + 0xc] 
005af8fd  test eax, eax 
005af8ff  jge 0x5af910 
005af901  push 0xc 
005af903  push 0x40c8d8 
005af908  push esi 
005af909  push eax 
005af90a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af910  lea ecx, [ebp - 0x14] 
005af913  call dword ptr [0x5ea514] __vbaFreeObj
005af919  mov eax, dword ptr [0x5e136c] 
005af91e  test eax, eax 
005af920  jne 0x5af92e 
005af922  push 0x5e136c 
005af927  push 0x40c8e8 
005af92c  call edi 
005af92e  mov eax, dword ptr [0x5e05b0] 
005af933  test eax, eax 
005af935  mov esi, dword ptr [0x5e136c] 
005af93b  jne 0x5af949 
005af93d  push 0x5e05b0 
005af942  push 0x40802c 
005af947  call edi 
005af949  mov eax, dword ptr [0x5e05b0] 
005af94e  mov ebx, dword ptr [esi] 
005af950  push eax 
005af951  lea ecx, [ebp - 0x14] 
005af954  push ecx 
005af955  call dword ptr [0x5ea364] __vbaObjSetAddref
005af95b  push eax 
005af95c  push esi 
005af95d  call dword ptr [ebx + 0xc] 
005af960  test eax, eax 
005af962  jge 0x5af973 
005af964  push 0xc 
005af966  push 0x40c8d8 
005af96b  push esi 
005af96c  push eax 
005af96d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af973  lea ecx, [ebp - 0x14] 
005af976  call dword ptr [0x5ea514] __vbaFreeObj
005af97c  mov eax, dword ptr [0x5e136c] 
005af981  test eax, eax 
005af983  jne 0x5af991 
005af985  push 0x5e136c 
005af98a  push 0x40c8e8 
005af98f  call edi 
005af991  mov eax, dword ptr [0x5e05d8] 
005af996  test eax, eax 
005af998  mov esi, dword ptr [0x5e136c] 
005af99e  jne 0x5af9ac 
005af9a0  push 0x5e05d8 
005af9a5  push 0x403f60 
005af9aa  call edi 
005af9ac  mov edx, dword ptr [0x5e05d8] 
005af9b2  mov ebx, dword ptr [esi] 
005af9b4  push edx 
005af9b5  lea eax, [ebp - 0x14] 
005af9b8  push eax 
005af9b9  call dword ptr [0x5ea364] __vbaObjSetAddref
005af9bf  push eax 
005af9c0  push esi 
005af9c1  call dword ptr [ebx + 0xc] 
005af9c4  test eax, eax 
005af9c6  jge 0x5af9d7 
005af9c8  push 0xc 
005af9ca  push 0x40c8d8 
005af9cf  push esi 
005af9d0  push eax 
005af9d1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af9d7  lea ecx, [ebp - 0x14] 
005af9da  call dword ptr [0x5ea514] __vbaFreeObj
005af9e0  mov eax, dword ptr [0x5e136c] 
005af9e5  test eax, eax 
005af9e7  jne 0x5af9f5 
005af9e9  push 0x5e136c 
005af9ee  push 0x40c8e8 
005af9f3  call edi 
005af9f5  mov eax, dword ptr [0x5e0838] 
005af9fa  test eax, eax 
005af9fc  mov esi, dword ptr [0x5e136c] 
005afa02  jne 0x5afa10 
005afa04  push 0x5e0838 
005afa09  push 0x406108 
005afa0e  call edi 
005afa10  mov ecx, dword ptr [0x5e0838] 
005afa16  mov ebx, dword ptr [esi] 
005afa18  push ecx 
005afa19  lea edx, [ebp - 0x14] 
005afa1c  push edx 
005afa1d  call dword ptr [0x5ea364] __vbaObjSetAddref
005afa23  push eax 
005afa24  push esi 
005afa25  call dword ptr [ebx + 0xc] 
005afa28  test eax, eax 
005afa2a  jge 0x5afa3b 
005afa2c  push 0xc 
005afa2e  push 0x40c8d8 
005afa33  push esi 
005afa34  push eax 
005afa35  call dword ptr [0x5ea324] __vbaHresultCheckObj
005afa3b  lea ecx, [ebp - 0x14] 
005afa3e  call dword ptr [0x5ea514] __vbaFreeObj
005afa44  mov eax, dword ptr [0x5e136c] 
005afa49  test eax, eax 
005afa4b  jne 0x5afa59 
005afa4d  push 0x5e136c 
005afa52  push 0x40c8e8 
005afa57  call edi 
005afa59  mov eax, dword ptr [0x5e0810] 
005afa5e  test eax, eax 
005afa60  mov esi, dword ptr [0x5e136c] 
005afa66  jne 0x5afa74 
005afa68  push 0x5e0810 
005afa6d  push 0x404834 
005afa72  call edi 
005afa74  mov eax, dword ptr [0x5e0810] 
005afa79  mov ebx, dword ptr [esi] 
005afa7b  push eax 
005afa7c  lea ecx, [ebp - 0x14] 
005afa7f  push ecx 
005afa80  call dword ptr [0x5ea364] __vbaObjSetAddref
005afa86  push eax 
005afa87  push esi 
005afa88  call dword ptr [ebx + 0xc] 
005afa8b  test eax, eax 
005afa8d  jge 0x5afa9e 
005afa8f  push 0xc 
005afa91  push 0x40c8d8 
005afa96  push esi 
005afa97  push eax 
005afa98  call dword ptr [0x5ea324] __vbaHresultCheckObj
005afa9e  lea ecx, [ebp - 0x14] 
005afaa1  call dword ptr [0x5ea514] __vbaFreeObj
005afaa7  mov eax, dword ptr [0x5e136c] 
005afaac  test eax, eax 
005afaae  jne 0x5afabc 
005afab0  push 0x5e136c 
005afab5  push 0x40c8e8 
005afaba  call edi 
005afabc  mov eax, dword ptr [0x5e0874] 
005afac1  test eax, eax 
005afac3  mov esi, dword ptr [0x5e136c] 
005afac9  jne 0x5afad7 
005afacb  push 0x5e0874 
005afad0  push 0x402bd8 
005afad5  call edi 
005afad7  mov edx, dword ptr [0x5e0874] 
005afadd  mov ebx, dword ptr [esi] 
005afadf  push edx 
005afae0  lea eax, [ebp - 0x14] 
005afae3  push eax 
005afae4  call dword ptr [0x5ea364] __vbaObjSetAddref
005afaea  push eax 
005afaeb  push esi 
005afaec  call dword ptr [ebx + 0x10] 
005afaef  test eax, eax 
005afaf1  jge 0x5afb02 
005afaf3  push 0x10 
005afaf5  push 0x40c8d8 
005afafa  push esi 
005afafb  push eax 
005afafc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005afb02  lea ecx, [ebp - 0x14] 
005afb05  call dword ptr [0x5ea514] __vbaFreeObj
005afb0b  mov eax, dword ptr [0x5e136c] 
005afb10  test eax, eax 
005afb12  jne 0x5afb20 
005afb14  push 0x5e136c 
005afb19  push 0x40c8e8 
005afb1e  call edi 
005afb20  mov eax, dword ptr [0x5e07fc] 
005afb25  test eax, eax 
005afb27  mov esi, dword ptr [0x5e136c] 
005afb2d  jne 0x5afb3b 
005afb2f  push 0x5e07fc 
005afb34  push 0x4074c4 
005afb39  call edi 
005afb3b  mov ecx, dword ptr [0x5e07fc] 
005afb41  mov ebx, dword ptr [esi] 
005afb43  push ecx 
005afb44  lea edx, [ebp - 0x14] 
005afb47  push edx 
005afb48  call dword ptr [0x5ea364] __vbaObjSetAddref
005afb4e  push eax 
005afb4f  push esi 
005afb50  call dword ptr [ebx + 0xc] 
005afb53  test eax, eax 
005afb55  jge 0x5afb66 
005afb57  push 0xc 
005afb59  push 0x40c8d8 
005afb5e  push esi 
005afb5f  push eax 
005afb60  call dword ptr [0x5ea324] __vbaHresultCheckObj
005afb66  lea ecx, [ebp - 0x14] 
005afb69  call dword ptr [0x5ea514] __vbaFreeObj
005afb6f  mov eax, dword ptr [0x5e136c] 
005afb74  test eax, eax 
005afb76  jne 0x5afb84 
005afb78  push 0x5e136c 
005afb7d  push 0x40c8e8 
005afb82  call edi 
005afb84  mov eax, dword ptr [0x5e07e8] 
005afb89  test eax, eax 
005afb8b  mov esi, dword ptr [0x5e136c] 
005afb91  jne 0x5afb9f 
005afb93  push 0x5e07e8 
005afb98  push 0x406978 
005afb9d  call edi 
005afb9f  mov eax, dword ptr [0x5e07e8] 
005afba4  mov ebx, dword ptr [esi] 
005afba6  push eax 
005afba7  lea ecx, [ebp - 0x14] 
005afbaa  push ecx 
005afbab  call dword ptr [0x5ea364] __vbaObjSetAddref
005afbb1  push eax 
005afbb2  push esi 
005afbb3  call dword ptr [ebx + 0xc] 
005afbb6  test eax, eax 
005afbb8  jge 0x5afbc9 
005afbba  push 0xc 
005afbbc  push 0x40c8d8 
005afbc1  push esi 
005afbc2  push eax 
005afbc3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005afbc9  lea ecx, [ebp - 0x14] 
005afbcc  call dword ptr [0x5ea514] __vbaFreeObj
005afbd2  mov eax, dword ptr [0x5e136c] 
005afbd7  test eax, eax 
005afbd9  jne 0x5afbe7 
005afbdb  push 0x5e136c 
005afbe0  push 0x40c8e8 
005afbe5  call edi 
005afbe7  mov eax, dword ptr [0x5e07e8] 
005afbec  test eax, eax 
005afbee  mov esi, dword ptr [0x5e136c] 
005afbf4  jne 0x5afc02 
005afbf6  push 0x5e07e8 
005afbfb  push 0x406978 
005afc00  call edi 
005afc02  mov edx, dword ptr [0x5e07e8] 
005afc08  mov ebx, dword ptr [esi] 
005afc0a  push edx 
005afc0b  lea eax, [ebp - 0x14] 
005afc0e  push eax 
005afc0f  call dword ptr [0x5ea364] __vbaObjSetAddref
005afc15  push eax 
005afc16  push esi 
005afc17  call dword ptr [ebx + 0xc] 
005afc1a  test eax, eax 
005afc1c  jge 0x5afc2d 
005afc1e  push 0xc 
005afc20  push 0x40c8d8 
005afc25  push esi 
005afc26  push eax 
005afc27  call dword ptr [0x5ea324] __vbaHresultCheckObj
005afc2d  mov ebx, dword ptr [0x5ea514] 
005afc33  lea ecx, [ebp - 0x14] 
005afc36  call ebx 
005afc38  mov eax, dword ptr [0x5e136c] 
005afc3d  test eax, eax 
005afc3f  mov word ptr [0x5e0072], 0xffff 
005afc48  jne 0x5afc56 
005afc4a  push 0x5e136c 
005afc4f  push 0x40c8e8 
005afc54  call edi 
005afc56  mov eax, dword ptr [0x5e0588] 
005afc5b  test eax, eax 
005afc5d  mov esi, dword ptr [0x5e136c] 
005afc63  jne 0x5afc71 
005afc65  push 0x5e0588 
005afc6a  push 0x4090f8 
005afc6f  call edi 
005afc71  mov ecx, dword ptr [0x5e0588] 
005afc77  mov edi, dword ptr [esi] 
005afc79  push ecx 
005afc7a  lea edx, [ebp - 0x14] 
005afc7d  push edx 
005afc7e  call dword ptr [0x5ea364] __vbaObjSetAddref
005afc84  push eax 
005afc85  push esi 
005afc86  call dword ptr [edi + 0xc] 
005afc89  test eax, eax 
005afc8b  jge 0x5afc9c 
005afc8d  push 0xc 
005afc8f  push 0x40c8d8 
005afc94  push esi 
005afc95  push eax 
005afc96  call dword ptr [0x5ea324] __vbaHresultCheckObj
005afc9c  lea ecx, [ebp - 0x14] 
005afc9f  call ebx 
005afca1  push 0x5afcb3 
005afca6  jmp 0x5afcb2 
005afca8  lea ecx, [ebp - 0x14] 
005afcab  call dword ptr [0x5ea514] __vbaFreeObj
005afcb1  ret  
005afcb2  ret  
005afcb3  mov ecx, dword ptr [ebp - 0x10] 
005afcb6  pop edi 
005afcb7  pop esi 
005afcb8  mov dword ptr fs:[0], ecx 
005afcbf  pop ebx 
005afcc0  mov esp, ebp 
005afcc2  pop ebp 
005afcc3  ret  
005afcc4  nop  
005afcc5  nop  
005afcc6  nop  
005afcc7  nop  
005afcc8  nop  
005afcc9  nop  
005afcca  nop  
005afccb  nop  
005afccc  nop  
005afccd  nop  
005afcce  nop  
005afccf  nop  
