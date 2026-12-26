004b7210  push ebp 
004b7211  mov ebp, esp 
004b7213  sub esp, 0xc 
004b7216  push 0x401096 
004b721b  mov eax, dword ptr fs:[0] 
004b7221  push eax 
004b7222  mov dword ptr fs:[0], esp 
004b7229  sub esp, 0x154 
004b722f  push ebx 
004b7230  push esi 
004b7231  mov esi, dword ptr [ebp + 8] 
004b7234  push edi 
004b7235  mov eax, esi 
004b7237  and esi, 0xfffffffe 
004b723a  mov ecx, dword ptr [esi] 
004b723c  mov dword ptr [ebp - 0xc], esp 
004b723f  and eax, 1 
004b7242  mov dword ptr [ebp - 8], 0x401008 
004b7249  push esi 
004b724a  mov dword ptr [ebp - 4], eax 
004b724d  mov dword ptr [ebp + 8], esi 
004b7250  call dword ptr [ecx + 4] 
004b7253  xor ebx, ebx 
004b7255  sub esp, 0x10 
004b7258  mov edx, esp 
004b725a  mov ecx, 8 
004b725f  mov dword ptr [edx], ecx 
004b7261  mov dword ptr [ebp - 0x60], ebx 
004b7264  mov dword ptr [ebp - 0x60], ecx 
004b7267  mov ecx, dword ptr [ebp - 0x5c] 
004b726a  mov eax, 0x402214 
004b726f  mov dword ptr [edx + 4], ecx 
004b7272  push 0x402204 
004b7277  mov dword ptr [edx + 8], eax 
004b727a  mov dword ptr [ebp - 0x58], eax 
004b727d  mov eax, dword ptr [ebp - 0x54] 
004b7280  push 0x4021e4 
004b7285  push 0x4021c8 
004b728a  mov dword ptr [ebp - 0x24], ebx 
004b728d  mov dword ptr [ebp - 0x34], ebx 
004b7290  mov dword ptr [ebp - 0x38], ebx 
004b7293  mov dword ptr [ebp - 0x3c], ebx 
004b7296  mov dword ptr [ebp - 0x40], ebx 
004b7299  mov dword ptr [ebp - 0x50], ebx 
004b729c  mov dword ptr [ebp - 0x114], ebx 
004b72a2  mov dword ptr [ebp - 0x118], ebx 
004b72a8  mov dword ptr [ebp - 0x11c], ebx 
004b72ae  mov dword ptr [ebp - 0x120], ebx 
004b72b4  mov dword ptr [ebp - 0x124], ebx 
004b72ba  mov dword ptr [ebp - 0x128], ebx 
004b72c0  mov dword ptr [edx + 0xc], eax 
004b72c3  call dword ptr [0x4ba188] 
004b72c9  lea edx, [ebp - 0x50] 
004b72cc  lea ecx, [ebp - 0x34] 
004b72cf  mov dword ptr [ebp - 0x48], eax 
004b72d2  mov dword ptr [ebp - 0x50], 8 
004b72d9  call dword ptr [0x4ba0f4] __vbaVarMove
004b72df  cmp dword ptr [0x4b93b0], ebx 
004b72e5  jne 0x4b72f7 
004b72e7  push 0x4b93b0 
004b72ec  push 0x402248 
004b72f1  call dword ptr [0x4ba16c] __vbaNew2
004b72f7  mov edi, dword ptr [0x4b93b0] 
004b72fd  mov ecx, dword ptr [edi] 
004b72ff  lea edx, [ebp - 0x38] 
004b7302  push edx 
004b7303  push edi 
004b7304  call dword ptr [ecx + 0x18] 
004b7307  cmp eax, ebx 
004b7309  jge 0x4b731a 
004b730b  push 0x18 
004b730d  push 0x402238 
004b7312  push edi 
004b7313  push eax 
004b7314  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b731a  mov eax, dword ptr [ebp - 0x38] 
004b731d  mov ecx, dword ptr [eax] 
004b731f  lea edx, [ebp - 0x114] 
004b7325  push edx 
004b7326  push eax 
004b7327  mov edi, eax 
004b7329  call dword ptr [ecx + 0x98] 
004b732f  cmp eax, ebx 
004b7331  jge 0x4b7345 
004b7333  push 0x98 
004b7338  push 0x402258 
004b733d  push edi 
004b733e  push eax 
004b733f  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7345  mov ecx, dword ptr [ebp - 0x114] 
004b734b  mov eax, dword ptr [esi] 
004b734d  push ecx 
004b734e  push esi 
004b734f  call dword ptr [eax + 0x84] 
004b7355  cmp eax, ebx 
004b7357  jge 0x4b736b 
004b7359  push 0x84 
004b735e  push 0x401fa8 
004b7363  push esi 
004b7364  push eax 
004b7365  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b736b  mov edi, dword ptr [0x4ba1a8] 
004b7371  lea ecx, [ebp - 0x38] 
004b7374  call edi 
004b7376  cmp dword ptr [0x4b93b0], ebx 
004b737c  jne 0x4b738e 
004b737e  push 0x4b93b0 
004b7383  push 0x402248 
004b7388  call dword ptr [0x4ba16c] __vbaNew2
004b738e  mov eax, dword ptr [0x4b93b0] 
004b7393  mov edx, dword ptr [eax] 
004b7395  lea ecx, [ebp - 0x38] 
004b7398  push ecx 
004b7399  push eax 
004b739a  mov dword ptr [ebp - 0x12c], eax 
004b73a0  call dword ptr [edx + 0x18] 
004b73a3  cmp eax, ebx 
004b73a5  jge 0x4b73bc 
004b73a7  mov edx, dword ptr [ebp - 0x12c] 
004b73ad  push 0x18 
004b73af  push 0x402238 
004b73b4  push edx 
004b73b5  push eax 
004b73b6  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b73bc  mov eax, dword ptr [ebp - 0x38] 
004b73bf  mov ecx, dword ptr [eax] 
004b73c1  lea edx, [ebp - 0x114] 
004b73c7  push edx 
004b73c8  push eax 
004b73c9  mov dword ptr [ebp - 0x134], eax 
004b73cf  call dword ptr [ecx + 0x50] 
004b73d2  cmp eax, ebx 
004b73d4  jge 0x4b73eb 
004b73d6  mov ecx, dword ptr [ebp - 0x134] 
004b73dc  push 0x50 
004b73de  push 0x402258 
004b73e3  push ecx 
004b73e4  push eax 
004b73e5  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b73eb  mov eax, dword ptr [ebp - 0x114] 
004b73f1  mov edx, dword ptr [esi] 
004b73f3  push eax 
004b73f4  push esi 
004b73f5  call dword ptr [edx + 0x8c] 
004b73fb  cmp eax, ebx 
004b73fd  jge 0x4b7411 
004b73ff  push 0x8c 
004b7404  push 0x401fa8 
004b7409  push esi 
004b740a  push eax 
004b740b  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7411  lea ecx, [ebp - 0x38] 
004b7414  call edi 
004b7416  lea ecx, [ebp - 0x34] 
004b7419  push ecx 
004b741a  lea edx, [ebp - 0x60] 
004b741d  push edx 
004b741e  lea eax, [ebp - 0x50] 
004b7421  push eax 
004b7422  mov dword ptr [ebp - 0x58], 0x40226c 
004b7429  mov dword ptr [ebp - 0x60], 8 
004b7430  call dword ptr [0x4ba18c] __vbaVarAdd
004b7436  mov edx, eax 
004b7438  lea ecx, [ebp - 0x24] 
004b743b  call dword ptr [0x4ba0f4] __vbaVarMove
004b7441  mov edx, dword ptr [ebp - 0x24] 
004b7444  mov eax, dword ptr [ebp - 0x20] 
004b7447  sub esp, 0x10 
004b744a  mov ecx, esp 
004b744c  mov dword ptr [ecx], edx 
004b744e  mov edx, dword ptr [ebp - 0x1c] 
004b7451  mov dword ptr [ecx + 4], eax 
004b7454  mov eax, dword ptr [ebp - 0x18] 
004b7457  mov dword ptr [ecx + 8], edx 
004b745a  push 0xe 
004b745c  mov dword ptr [ecx + 0xc], eax 
004b745f  mov ecx, dword ptr [esi] 
004b7461  push esi 
004b7462  call dword ptr [ecx + 0x310] 
004b7468  push eax 
004b7469  lea edx, [ebp - 0x38] 
004b746c  push edx 
004b746d  call dword ptr [0x4ba120] __vbaObjSet
004b7473  push eax 
004b7474  call dword ptr [0x4ba19c] __vbaLateIdSt
004b747a  lea ecx, [ebp - 0x38] 
004b747d  call edi 
004b747f  mov eax, dword ptr [esi] 
004b7481  push ebx 
004b7482  push 0x1e 
004b7484  push esi 
004b7485  call dword ptr [eax + 0x310] 
004b748b  push eax 
004b748c  lea ecx, [ebp - 0x38] 
004b748f  push ecx 
004b7490  call dword ptr [0x4ba120] __vbaObjSet
004b7496  push eax 
004b7497  lea edx, [ebp - 0x50] 
004b749a  push edx 
004b749b  call dword ptr [0x4ba144] __vbaLateIdCallLd
004b74a1  add esp, 0x10 
004b74a4  lea eax, [ebp - 0x114] 
004b74aa  push eax 
004b74ab  push ebx 
004b74ac  push 0x806 
004b74b1  lea ecx, [ebp - 0x50] 
004b74b4  push ecx 
004b74b5  mov dword ptr [ebp - 0x114], ebx 
004b74bb  call dword ptr [0x4ba184] __vbaI4Var
004b74c1  push eax 
004b74c2  call 0x4022b4 
004b74c7  call dword ptr [0x4ba114] __vbaSetSystemError
004b74cd  lea ecx, [ebp - 0x38] 
004b74d0  call edi 
004b74d2  lea ecx, [ebp - 0x50] 
004b74d5  call dword ptr [0x4ba0f8] __vbaFreeVar
004b74db  mov edi, dword ptr [esi] 
004b74dd  lea ebx, [ebp - 0x118] 
004b74e3  push ebx 
004b74e4  mov edx, 3 
004b74e9  sub esp, 0x10 
004b74ec  mov ecx, edx 
004b74ee  mov ebx, esp 
004b74f0  mov dword ptr [ebx], ecx 
004b74f2  mov ecx, dword ptr [ebp - 0x6c] 
004b74f5  mov eax, 1 
004b74fa  mov dword ptr [ebx + 4], ecx 
004b74fd  mov dword ptr [ebx + 8], eax 
004b7500  mov eax, dword ptr [ebp - 0x64] 
004b7503  mov dword ptr [ebp - 0x58], edx 
004b7506  mov dword ptr [ebp - 0x60], edx 
004b7509  mov dword ptr [ebx + 0xc], eax 
004b750c  sub esp, 0x10 
004b750f  mov ecx, esp 
004b7511  mov eax, edx 
004b7513  mov dword ptr [ecx], eax 
004b7515  mov eax, dword ptr [ebp - 0x5c] 
004b7518  mov dword ptr [ecx + 4], eax 
004b751b  mov dword ptr [ecx + 8], edx 
004b751e  mov edx, dword ptr [ebp - 0x54] 
004b7521  push 0x43a00000 
004b7526  push esi 
004b7527  mov dword ptr [ecx + 0xc], edx 
004b752a  call dword ptr [edi + 0x2dc] 
004b7530  test eax, eax 
004b7532  jge 0x4b7546 
004b7534  push 0x2dc 
004b7539  push 0x401fa8 
004b753e  push esi 
004b753f  push eax 
004b7540  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7546  mov edi, dword ptr [esi] 
004b7548  lea ebx, [ebp - 0x120] 
004b754e  push ebx 
004b754f  sub esp, 0x10 
004b7552  mov ebx, esp 
004b7554  mov ecx, 3 
004b7559  mov dword ptr [ebx], ecx 
004b755b  mov edx, ecx 
004b755d  mov ecx, dword ptr [ebp - 0x8c] 
004b7563  mov dword ptr [ebx + 4], ecx 
004b7566  mov eax, 1 
004b756b  mov dword ptr [ebx + 8], eax 
004b756e  mov eax, dword ptr [ebp - 0x84] 
004b7574  mov dword ptr [ebx + 0xc], eax 
004b7577  sub esp, 0x10 
004b757a  mov ecx, esp 
004b757c  mov eax, edx 
004b757e  mov dword ptr [ecx], eax 
004b7580  mov eax, dword ptr [ebp - 0x7c] 
004b7583  mov dword ptr [ecx + 4], eax 
004b7586  mov dword ptr [ecx + 8], edx 
004b7589  mov edx, dword ptr [ebp - 0x74] 
004b758c  push 0x43700000 
004b7591  push esi 
004b7592  mov dword ptr [ecx + 0xc], edx 
004b7595  call dword ptr [edi + 0x2dc] 
004b759b  test eax, eax 
004b759d  jge 0x4b75b5 
004b759f  mov ebx, dword ptr [0x4ba118] 
004b75a5  push 0x2dc 
004b75aa  push 0x401fa8 
004b75af  push esi 
004b75b0  push eax 
004b75b1  call ebx 
004b75b3  jmp 0x4b75bb 
004b75b5  mov ebx, dword ptr [0x4ba118] 
004b75bb  mov eax, dword ptr [0x4b93b0] 
004b75c0  test eax, eax 
004b75c2  jne 0x4b75d4 
004b75c4  push 0x4b93b0 
004b75c9  push 0x402248 
004b75ce  call dword ptr [0x4ba16c] __vbaNew2
004b75d4  mov edi, dword ptr [0x4b93b0] 
004b75da  mov eax, dword ptr [edi] 
004b75dc  lea ecx, [ebp - 0x38] 
004b75df  push ecx 
004b75e0  push edi 
004b75e1  call dword ptr [eax + 0x18] 
004b75e4  test eax, eax 
004b75e6  jge 0x4b75f3 
004b75e8  push 0x18 
004b75ea  push 0x402238 
004b75ef  push edi 
004b75f0  push eax 
004b75f1  call ebx 
004b75f3  mov eax, dword ptr [ebp - 0x38] 
004b75f6  mov edx, dword ptr [eax] 
004b75f8  lea ecx, [ebp - 0x114] 
004b75fe  push ecx 
004b75ff  push eax 
004b7600  mov edi, eax 
004b7602  call dword ptr [edx + 0x98] 
004b7608  test eax, eax 
004b760a  jge 0x4b761a 
004b760c  push 0x98 
004b7611  push 0x402258 
004b7616  push edi 
004b7617  push eax 
004b7618  call ebx 
004b761a  fld dword ptr [ebp - 0x114] 
004b7620  cmp dword ptr [0x4b9000], 0 
004b7627  jne 0x4b7631 
004b7629  fdiv dword ptr [0x401000] 
004b762f  jmp 0x4b763c 
004b7631  push dword ptr [0x401000] 
004b7637  call 0x4010a8 
004b763c  fsub dword ptr [ebp - 0x118] 
004b7642  fstp dword ptr [ebp - 0xd8] 
004b7648  fnstsw ax 
004b764a  test al, 0xd 
004b764c  jne 0x4b7dfe 
004b7652  mov eax, dword ptr [0x4b93b0] 
004b7657  test eax, eax 
004b7659  jne 0x4b766b 
004b765b  push 0x4b93b0 
004b7660  push 0x402248 
004b7665  call dword ptr [0x4ba16c] __vbaNew2
004b766b  mov edi, dword ptr [0x4b93b0] 
004b7671  mov edx, dword ptr [edi] 
004b7673  lea eax, [ebp - 0x3c] 
004b7676  push eax 
004b7677  push edi 
004b7678  call dword ptr [edx + 0x18] 
004b767b  test eax, eax 
004b767d  jge 0x4b768a 
004b767f  push 0x18 
004b7681  push 0x402238 
004b7686  push edi 
004b7687  push eax 
004b7688  call ebx 
004b768a  mov eax, dword ptr [ebp - 0x3c] 
004b768d  mov ecx, dword ptr [eax] 
004b768f  lea edx, [ebp - 0x11c] 
004b7695  push edx 
004b7696  push eax 
004b7697  mov edi, eax 
004b7699  call dword ptr [ecx + 0x50] 
004b769c  test eax, eax 
004b769e  jge 0x4b76ab 
004b76a0  push 0x50 
004b76a2  push 0x402258 
004b76a7  push edi 
004b76a8  push eax 
004b76a9  call ebx 
004b76ab  fld dword ptr [ebp - 0x11c] 
004b76b1  mov edi, dword ptr [esi] 
004b76b3  cmp dword ptr [0x4b9000], 0 
004b76ba  jne 0x4b76c4 
004b76bc  fdiv dword ptr [0x401000] 
004b76c2  jmp 0x4b76cf 
004b76c4  push dword ptr [0x401000] 
004b76ca  call 0x4010a8 
004b76cf  lea ebx, [ebp - 0x124] 
004b76d5  push ebx 
004b76d6  mov ecx, 3 
004b76db  mov edx, ecx 
004b76dd  fsub dword ptr [ebp - 0x120] 
004b76e3  fstp dword ptr [ebp - 0xe8] 
004b76e9  fnstsw ax 
004b76eb  test al, 0xd 
004b76ed  jne 0x4b7dfe 
004b76f3  sub esp, 0x10 
004b76f6  mov ebx, esp 
004b76f8  mov dword ptr [ebx], ecx 
004b76fa  mov ecx, dword ptr [ebp - 0xac] 
004b7700  mov dword ptr [ebx + 4], ecx 
004b7703  mov eax, 1 
004b7708  mov dword ptr [ebx + 8], eax 
004b770b  mov eax, dword ptr [ebp - 0xa4] 
004b7711  mov dword ptr [ebx + 0xc], eax 
004b7714  sub esp, 0x10 
004b7717  mov ecx, esp 
004b7719  mov eax, edx 
004b771b  mov dword ptr [ecx], eax 
004b771d  mov eax, dword ptr [ebp - 0x9c] 
004b7723  mov dword ptr [ecx + 4], eax 
004b7726  mov dword ptr [ecx + 8], edx 
004b7729  mov edx, dword ptr [ebp - 0x94] 
004b772f  push 0x44200000 
004b7734  push esi 
004b7735  mov dword ptr [ecx + 0xc], edx 
004b7738  call dword ptr [edi + 0x2dc] 
004b773e  test eax, eax 
004b7740  jge 0x4b7754 
004b7742  push 0x2dc 
004b7747  push 0x401fa8 
004b774c  push esi 
004b774d  push eax 
004b774e  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7754  mov edx, dword ptr [esi] 
004b7756  mov edi, dword ptr [ebp - 0x124] 
004b775c  lea ebx, [ebp - 0x128] 
004b7762  push ebx 
004b7763  sub esp, 0x10 
004b7766  mov ebx, esp 
004b7768  mov ecx, 3 
004b776d  mov dword ptr [ebx], ecx 
004b776f  mov dword ptr [ebp - 0xc0], ecx 
004b7775  mov ecx, dword ptr [ebp - 0xcc] 
004b777b  mov dword ptr [ebx + 4], ecx 
004b777e  mov eax, 1 
004b7783  mov dword ptr [ebx + 8], eax 
004b7786  mov eax, dword ptr [ebp - 0xc4] 
004b778c  mov dword ptr [ebx + 0xc], eax 
004b778f  mov eax, dword ptr [ebp - 0xc0] 
004b7795  sub esp, 0x10 
004b7798  mov ecx, esp 
004b779a  mov dword ptr [ecx], eax 
004b779c  mov eax, dword ptr [ebp - 0xbc] 
004b77a2  mov dword ptr [ecx + 4], eax 
004b77a5  mov eax, 3 
004b77aa  mov dword ptr [ecx + 8], eax 
004b77ad  mov eax, dword ptr [ebp - 0xb4] 
004b77b3  push 0x43f00000 
004b77b8  push esi 
004b77b9  mov dword ptr [ecx + 0xc], eax 
004b77bc  call dword ptr [edx + 0x2dc] 
004b77c2  test eax, eax 
004b77c4  jge 0x4b77d8 
004b77c6  push 0x2dc 
004b77cb  push 0x401fa8 
004b77d0  push esi 
004b77d1  push eax 
004b77d2  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b77d8  sub esp, 0x10 
004b77db  mov ebx, esp 
004b77dd  mov ecx, 4 
004b77e2  mov edx, ecx 
004b77e4  mov dword ptr [ebx], edx 
004b77e6  mov edx, dword ptr [ebp - 0xdc] 
004b77ec  mov dword ptr [ebx + 4], edx 
004b77ef  mov edx, dword ptr [ebp - 0xd8] 
004b77f5  mov dword ptr [ebx + 8], edx 
004b77f8  mov edx, dword ptr [ebp - 0xd4] 
004b77fe  mov dword ptr [ebx + 0xc], edx 
004b7801  sub esp, 0x10 
004b7804  mov eax, dword ptr [ebp - 0x128] 
004b780a  mov ebx, esp 
004b780c  mov edx, ecx 
004b780e  mov dword ptr [ebx], edx 
004b7810  mov edx, dword ptr [ebp - 0xec] 
004b7816  mov dword ptr [ebx + 4], edx 
004b7819  mov edx, dword ptr [ebp - 0xe8] 
004b781f  mov dword ptr [ebx + 8], edx 
004b7822  mov edx, dword ptr [ebp - 0xe4] 
004b7828  mov dword ptr [ebx + 0xc], edx 
004b782b  sub esp, 0x10 
004b782e  mov ebx, esp 
004b7830  mov edx, ecx 
004b7832  mov dword ptr [ebx], edx 
004b7834  mov edx, dword ptr [ebp - 0xfc] 
004b783a  mov dword ptr [ebx + 4], edx 
004b783d  mov edx, dword ptr [ebp - 0xf4] 
004b7843  mov dword ptr [ebx + 8], edi 
004b7846  mov dword ptr [ebx + 0xc], edx 
004b7849  sub esp, 0x10 
004b784c  mov edx, esp 
004b784e  mov dword ptr [edx], ecx 
004b7850  mov ecx, dword ptr [ebp - 0x10c] 
004b7856  mov dword ptr [edx + 4], ecx 
004b7859  mov ecx, dword ptr [esi] 
004b785b  push 4 
004b785d  mov dword ptr [edx + 8], eax 
004b7860  mov eax, dword ptr [ebp - 0x104] 
004b7866  push 0x80011002 
004b786b  push esi 
004b786c  mov dword ptr [edx + 0xc], eax 
004b786f  call dword ptr [ecx + 0x310] 
004b7875  push eax 
004b7876  lea edx, [ebp - 0x40] 
004b7879  push edx 
004b787a  call dword ptr [0x4ba120] __vbaObjSet
004b7880  push eax 
004b7881  call dword ptr [0x4ba0fc] __vbaLateIdCall
004b7887  add esp, 0x4c 
004b788a  lea eax, [ebp - 0x40] 
004b788d  push eax 
004b788e  lea ecx, [ebp - 0x3c] 
004b7891  push ecx 
004b7892  lea edx, [ebp - 0x38] 
004b7895  push edx 
004b7896  push 3 
004b7898  call dword ptr [0x4ba10c] __vbaFreeObjList
004b789e  mov eax, dword ptr [0x4b93b0] 
004b78a3  add esp, 0x10 
004b78a6  test eax, eax 
004b78a8  jne 0x4b78ba 
004b78aa  push 0x4b93b0 
004b78af  push 0x402248 
004b78b4  call dword ptr [0x4ba16c] __vbaNew2
004b78ba  mov edi, dword ptr [0x4b93b0] 
004b78c0  mov eax, dword ptr [edi] 
004b78c2  lea ecx, [ebp - 0x38] 
004b78c5  push ecx 
004b78c6  push edi 
004b78c7  call dword ptr [eax + 0x18] 
004b78ca  test eax, eax 
004b78cc  jge 0x4b78dd 
004b78ce  push 0x18 
004b78d0  push 0x402238 
004b78d5  push edi 
004b78d6  push eax 
004b78d7  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b78dd  mov eax, dword ptr [ebp - 0x38] 
004b78e0  mov edx, dword ptr [eax] 
004b78e2  lea ecx, [ebp - 0x114] 
004b78e8  push ecx 
004b78e9  push eax 
004b78ea  mov edi, eax 
004b78ec  call dword ptr [edx + 0x98] 
004b78f2  test eax, eax 
004b78f4  jge 0x4b7908 
004b78f6  push 0x98 
004b78fb  push 0x402258 
004b7900  push edi 
004b7901  push eax 
004b7902  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7908  mov edi, dword ptr [esi] 
004b790a  lea ebx, [ebp - 0x118] 
004b7910  push ebx 
004b7911  sub esp, 0x10 
004b7914  mov ebx, esp 
004b7916  mov ecx, 3 
004b791b  mov dword ptr [ebx], ecx 
004b791d  mov edx, ecx 
004b791f  mov dword ptr [ebp - 0x60], ecx 
004b7922  mov ecx, dword ptr [ebp - 0x6c] 
004b7925  mov dword ptr [ebx + 4], ecx 
004b7928  mov eax, 1 
004b792d  mov dword ptr [ebx + 8], eax 
004b7930  mov eax, dword ptr [ebp - 0x64] 
004b7933  mov dword ptr [ebx + 0xc], eax 
004b7936  sub esp, 0x10 
004b7939  mov ecx, esp 
004b793b  mov eax, edx 
004b793d  mov dword ptr [ecx], eax 
004b793f  mov eax, dword ptr [ebp - 0x5c] 
004b7942  mov dword ptr [ecx + 4], eax 
004b7945  mov dword ptr [ecx + 8], edx 
004b7948  mov dword ptr [ebp - 0x58], edx 
004b794b  mov edx, dword ptr [ebp - 0x54] 
004b794e  push 0x43c80000 
004b7953  push esi 
004b7954  mov dword ptr [ecx + 0xc], edx 
004b7957  call dword ptr [edi + 0x2dc] 
004b795d  test eax, eax 
004b795f  jge 0x4b7977 
004b7961  mov ebx, dword ptr [0x4ba118] 
004b7967  push 0x2dc 
004b796c  push 0x401fa8 
004b7971  push esi 
004b7972  push eax 
004b7973  call ebx 
004b7975  jmp 0x4b797d 
004b7977  mov ebx, dword ptr [0x4ba118] 
004b797d  mov eax, dword ptr [0x4b93b0] 
004b7982  test eax, eax 
004b7984  jne 0x4b7996 
004b7986  push 0x4b93b0 
004b798b  push 0x402248 
004b7990  call dword ptr [0x4ba16c] __vbaNew2
004b7996  mov edi, dword ptr [0x4b93b0] 
004b799c  mov eax, dword ptr [edi] 
004b799e  lea ecx, [ebp - 0x3c] 
004b79a1  push ecx 
004b79a2  push edi 
004b79a3  call dword ptr [eax + 0x18] 
004b79a6  test eax, eax 
004b79a8  jge 0x4b79b5 
004b79aa  push 0x18 
004b79ac  push 0x402238 
004b79b1  push edi 
004b79b2  push eax 
004b79b3  call ebx 
004b79b5  mov eax, dword ptr [ebp - 0x3c] 
004b79b8  mov edx, dword ptr [eax] 
004b79ba  lea ecx, [ebp - 0x11c] 
004b79c0  push ecx 
004b79c1  push eax 
004b79c2  mov edi, eax 
004b79c4  call dword ptr [edx + 0x50] 
004b79c7  test eax, eax 
004b79c9  jge 0x4b79d6 
004b79cb  push 0x50 
004b79cd  push 0x402258 
004b79d2  push edi 
004b79d3  push eax 
004b79d4  call ebx 
004b79d6  mov edi, dword ptr [esi] 
004b79d8  lea ebx, [ebp - 0x120] 
004b79de  push ebx 
004b79df  sub esp, 0x10 
004b79e2  mov ebx, esp 
004b79e4  mov ecx, 3 
004b79e9  mov dword ptr [ebx], ecx 
004b79eb  mov edx, ecx 
004b79ed  mov ecx, dword ptr [ebp - 0x8c] 
004b79f3  mov dword ptr [ebx + 4], ecx 
004b79f6  mov eax, 1 
004b79fb  mov dword ptr [ebx + 8], eax 
004b79fe  mov eax, dword ptr [ebp - 0x84] 
004b7a04  mov dword ptr [ebx + 0xc], eax 
004b7a07  sub esp, 0x10 
004b7a0a  mov ecx, esp 
004b7a0c  mov eax, edx 
004b7a0e  mov dword ptr [ecx], eax 
004b7a10  mov eax, dword ptr [ebp - 0x7c] 
004b7a13  mov dword ptr [ecx + 4], eax 
004b7a16  mov dword ptr [ecx + 8], edx 
004b7a19  mov edx, dword ptr [ebp - 0x74] 
004b7a1c  push 0x43960000 
004b7a21  push esi 
004b7a22  mov dword ptr [ecx + 0xc], edx 
004b7a25  call dword ptr [edi + 0x2e0] 
004b7a2b  test eax, eax 
004b7a2d  jge 0x4b7a41 
004b7a2f  push 0x2e0 
004b7a34  push 0x401fa8 
004b7a39  push esi 
004b7a3a  push eax 
004b7a3b  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7a41  mov edi, dword ptr [esi] 
004b7a43  lea ebx, [ebp - 0x124] 
004b7a49  push ebx 
004b7a4a  sub esp, 0x10 
004b7a4d  mov ebx, esp 
004b7a4f  mov ecx, 3 
004b7a54  mov dword ptr [ebx], ecx 
004b7a56  mov edx, ecx 
004b7a58  mov ecx, dword ptr [ebp - 0xac] 
004b7a5e  mov dword ptr [ebx + 4], ecx 
004b7a61  mov eax, 1 
004b7a66  mov dword ptr [ebx + 8], eax 
004b7a69  mov eax, dword ptr [ebp - 0xa4] 
004b7a6f  mov dword ptr [ebx + 0xc], eax 
004b7a72  sub esp, 0x10 
004b7a75  mov ecx, esp 
004b7a77  mov eax, edx 
004b7a79  mov dword ptr [ecx], eax 
004b7a7b  mov eax, dword ptr [ebp - 0x9c] 
004b7a81  mov dword ptr [ecx + 4], eax 
004b7a84  mov dword ptr [ecx + 8], edx 
004b7a87  mov edx, dword ptr [ebp - 0x94] 
004b7a8d  push 0x44480000 
004b7a92  push esi 
004b7a93  mov dword ptr [ecx + 0xc], edx 
004b7a96  call dword ptr [edi + 0x2dc] 
004b7a9c  test eax, eax 
004b7a9e  jge 0x4b7ab2 
004b7aa0  push 0x2dc 
004b7aa5  push 0x401fa8 
004b7aaa  push esi 
004b7aab  push eax 
004b7aac  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7ab2  mov eax, dword ptr [esi] 
004b7ab4  push esi 
004b7ab5  call dword ptr [eax + 0x2fc] 
004b7abb  push eax 
004b7abc  lea ecx, [ebp - 0x40] 
004b7abf  push ecx 
004b7ac0  call dword ptr [0x4ba120] __vbaObjSet
004b7ac6  mov edx, dword ptr [esi] 
004b7ac8  lea ebx, [ebp - 0x128] 
004b7ace  push ebx 
004b7acf  sub esp, 0x10 
004b7ad2  mov ebx, esp 
004b7ad4  mov edi, eax 
004b7ad6  mov ecx, 3 
004b7adb  mov dword ptr [ebx], ecx 
004b7add  mov dword ptr [ebp - 0xc0], ecx 
004b7ae3  mov ecx, dword ptr [ebp - 0xcc] 
004b7ae9  mov dword ptr [ebx + 4], ecx 
004b7aec  mov eax, 1 
004b7af1  mov dword ptr [ebx + 8], eax 
004b7af4  mov eax, dword ptr [ebp - 0xc4] 
004b7afa  mov dword ptr [ebx + 0xc], eax 
004b7afd  mov eax, dword ptr [ebp - 0xc0] 
004b7b03  sub esp, 0x10 
004b7b06  mov ecx, esp 
004b7b08  mov dword ptr [ecx], eax 
004b7b0a  mov eax, dword ptr [ebp - 0xbc] 
004b7b10  mov dword ptr [ecx + 4], eax 
004b7b13  mov eax, 3 
004b7b18  mov dword ptr [ecx + 8], eax 
004b7b1b  mov eax, dword ptr [ebp - 0xb4] 
004b7b21  push 0x44160000 
004b7b26  push esi 
004b7b27  mov dword ptr [ecx + 0xc], eax 
004b7b2a  call dword ptr [edx + 0x2e0] 
004b7b30  test eax, eax 
004b7b32  jge 0x4b7b46 
004b7b34  push 0x2e0 
004b7b39  push 0x401fa8 
004b7b3e  push esi 
004b7b3f  push eax 
004b7b40  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7b46  fld dword ptr [ebp - 0x11c] 
004b7b4c  mov ecx, dword ptr [ebp - 0x128] 
004b7b52  cmp dword ptr [0x4b9000], 0 
004b7b59  jne 0x4b7b63 
004b7b5b  fdiv dword ptr [0x401000] 
004b7b61  jmp 0x4b7b6e 
004b7b63  push dword ptr [0x401000] 
004b7b69  call 0x4010a8 
004b7b6e  mov edx, 4 
004b7b73  mov dword ptr [ebp - 0xe0], edx 
004b7b79  mov ebx, dword ptr [edi] 
004b7b7b  fsub dword ptr [ebp - 0x120] 
004b7b81  fstp dword ptr [ebp - 0xd8] 
004b7b87  fnstsw ax 
004b7b89  test al, 0xd 
004b7b8b  jne 0x4b7dfe 
004b7b91  fld dword ptr [ebp - 0x114] 
004b7b97  cmp dword ptr [0x4b9000], 0 
004b7b9e  jne 0x4b7ba8 
004b7ba0  fdiv dword ptr [0x401000] 
004b7ba6  jmp 0x4b7bb3 
004b7ba8  push dword ptr [0x401000] 
004b7bae  call 0x4010a8 
004b7bb3  sub esp, 0x10 
004b7bb6  mov eax, esp 
004b7bb8  mov dword ptr [eax], edx 
004b7bba  mov edx, dword ptr [ebp - 0xfc] 
004b7bc0  mov dword ptr [eax + 4], edx 
004b7bc3  mov dword ptr [eax + 8], ecx 
004b7bc6  mov ecx, dword ptr [ebp - 0xf4] 
004b7bcc  mov dword ptr [eax + 0xc], ecx 
004b7bcf  mov ecx, dword ptr [ebp - 0xe4] 
004b7bd5  sub esp, 0x10 
004b7bd8  mov edx, esp 
004b7bda  mov eax, 4 
004b7bdf  mov dword ptr [edx], eax 
004b7be1  mov eax, dword ptr [ebp - 0xec] 
004b7be7  mov dword ptr [edx + 4], eax 
004b7bea  mov eax, dword ptr [ebp - 0x124] 
004b7bf0  mov dword ptr [edx + 8], eax 
004b7bf3  mov eax, dword ptr [ebp - 0xe0] 
004b7bf9  mov dword ptr [edx + 0xc], ecx 
004b7bfc  mov ecx, dword ptr [ebp - 0xdc] 
004b7c02  sub esp, 0x10 
004b7c05  mov edx, esp 
004b7c07  mov dword ptr [edx], eax 
004b7c09  mov eax, dword ptr [ebp - 0xd8] 
004b7c0f  mov dword ptr [edx + 4], ecx 
004b7c12  mov ecx, dword ptr [ebp - 0xd4] 
004b7c18  mov dword ptr [edx + 8], eax 
004b7c1b  push ecx 
004b7c1c  mov dword ptr [edx + 0xc], ecx 
004b7c1f  fsub dword ptr [ebp - 0x118] 
004b7c25  fnstsw ax 
004b7c27  test al, 0xd 
004b7c29  jne 0x4b7dfe 
004b7c2f  fstp dword ptr [esp] 
004b7c32  push edi 
004b7c33  call dword ptr [ebx + 0x268] 
004b7c39  test eax, eax 
004b7c3b  jge 0x4b7c4f 
004b7c3d  push 0x268 
004b7c42  push 0x4022dc 
004b7c47  push edi 
004b7c48  push eax 
004b7c49  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7c4f  lea edx, [ebp - 0x40] 
004b7c52  push edx 
004b7c53  lea eax, [ebp - 0x3c] 
004b7c56  push eax 
004b7c57  lea ecx, [ebp - 0x38] 
004b7c5a  push ecx 
004b7c5b  push 3 
004b7c5d  call dword ptr [0x4ba10c] __vbaFreeObjList
004b7c63  mov edx, dword ptr [esi] 
004b7c65  add esp, 0x10 
004b7c68  push esi 
004b7c69  call dword ptr [edx + 0x300] 
004b7c6f  push eax 
004b7c70  lea eax, [ebp - 0x38] 
004b7c73  push eax 
004b7c74  call dword ptr [0x4ba120] __vbaObjSet
004b7c7a  mov edi, eax 
004b7c7c  sub esp, 0x10 
004b7c7f  mov ebx, esp 
004b7c81  mov ecx, 2 
004b7c86  mov dword ptr [ebx], ecx 
004b7c88  mov dword ptr [ebp - 0x60], ecx 
004b7c8b  mov ecx, dword ptr [ebp - 0x7c] 
004b7c8e  mov dword ptr [ebx + 4], ecx 
004b7c91  mov eax, 0xa2 
004b7c96  mov dword ptr [ebx + 8], eax 
004b7c99  mov eax, dword ptr [ebp - 0x74] 
004b7c9c  mov dword ptr [ebx + 0xc], eax 
004b7c9f  sub esp, 0x10 
004b7ca2  mov ecx, esp 
004b7ca4  mov eax, 2 
004b7ca9  mov dword ptr [ecx], eax 
004b7cab  mov eax, dword ptr [ebp - 0x6c] 
004b7cae  mov dword ptr [ecx + 4], eax 
004b7cb1  mov eax, 0x75 
004b7cb6  mov dword ptr [ecx + 8], eax 
004b7cb9  mov eax, dword ptr [ebp - 0x64] 
004b7cbc  mov dword ptr [ecx + 0xc], eax 
004b7cbf  mov eax, dword ptr [ebp - 0x60] 
004b7cc2  sub esp, 0x10 
004b7cc5  mov ecx, esp 
004b7cc7  mov dword ptr [ecx], eax 
004b7cc9  mov eax, dword ptr [ebp - 0x5c] 
004b7ccc  mov dword ptr [ecx + 4], eax 
004b7ccf  mov dword ptr [ebp - 0x58], 0 
004b7cd6  mov eax, dword ptr [ebp - 0x58] 
004b7cd9  mov edx, dword ptr [edi] 
004b7cdb  mov dword ptr [ecx + 8], eax 
004b7cde  mov eax, dword ptr [ebp - 0x54] 
004b7ce1  push 0x442ac000 
004b7ce6  push edi 
004b7ce7  mov dword ptr [ecx + 0xc], eax 
004b7cea  call dword ptr [edx + 0x268] 
004b7cf0  test eax, eax 
004b7cf2  jge 0x4b7d0a 
004b7cf4  push 0x268 
004b7cf9  push 0x4022dc 
004b7cfe  push edi 
004b7cff  mov edi, dword ptr [0x4ba118] 
004b7d05  push eax 
004b7d06  call edi 
004b7d08  jmp 0x4b7d10 
004b7d0a  mov edi, dword ptr [0x4ba118] 
004b7d10  mov ebx, dword ptr [0x4ba1a8] 
004b7d16  lea ecx, [ebp - 0x38] 
004b7d19  call ebx 
004b7d1b  mov ecx, dword ptr [esi] 
004b7d1d  push 0xb 
004b7d1f  push esi 
004b7d20  call dword ptr [ecx + 0xa4] 
004b7d26  test eax, eax 
004b7d28  jge 0x4b7d38 
004b7d2a  push 0xa4 
004b7d2f  push 0x401fa8 
004b7d34  push esi 
004b7d35  push eax 
004b7d36  call edi 
004b7d38  mov edx, dword ptr [esi] 
004b7d3a  push -1 
004b7d3c  push esi 
004b7d3d  call dword ptr [edx + 0x1bc] 
004b7d43  test eax, eax 
004b7d45  jge 0x4b7d55 
004b7d47  push 0x1bc 
004b7d4c  push 0x401fa8 
004b7d51  push esi 
004b7d52  push eax 
004b7d53  call edi 
004b7d55  sub esp, 0x10 
004b7d58  mov edx, esp 
004b7d5a  mov ecx, 0xb 
004b7d5f  mov dword ptr [edx], ecx 
004b7d61  mov dword ptr [ebp - 0x60], ecx 
004b7d64  mov ecx, dword ptr [ebp - 0x5c] 
004b7d67  or eax, 0xffffffff 
004b7d6a  mov dword ptr [edx + 4], ecx 
004b7d6d  mov ecx, dword ptr [esi] 
004b7d6f  mov dword ptr [edx + 8], eax 
004b7d72  mov dword ptr [ebp - 0x58], eax 
004b7d75  mov eax, dword ptr [ebp - 0x54] 
004b7d78  push 0x80010007 
004b7d7d  push esi 
004b7d7e  mov dword ptr [edx + 0xc], eax 
004b7d81  call dword ptr [ecx + 0x310] 
004b7d87  push eax 
004b7d88  lea edx, [ebp - 0x38] 
004b7d8b  push edx 
004b7d8c  call dword ptr [0x4ba120] __vbaObjSet
004b7d92  push eax 
004b7d93  call dword ptr [0x4ba19c] __vbaLateIdSt
004b7d99  lea ecx, [ebp - 0x38] 
004b7d9c  call ebx 
004b7d9e  mov dword ptr [ebp - 4], 0 
004b7da5  wait  
004b7da6  push 0x4b7ddf 
004b7dab  jmp 0x4b7dce 
004b7dad  lea eax, [ebp - 0x40] 
004b7db0  push eax 
004b7db1  lea ecx, [ebp - 0x3c] 
004b7db4  push ecx 
004b7db5  lea edx, [ebp - 0x38] 
004b7db8  push edx 
004b7db9  push 3 
004b7dbb  call dword ptr [0x4ba10c] __vbaFreeObjList
004b7dc1  add esp, 0x10 
004b7dc4  lea ecx, [ebp - 0x50] 
004b7dc7  call dword ptr [0x4ba0f8] __vbaFreeVar
004b7dcd  ret  
004b7dce  mov esi, dword ptr [0x4ba0f8] 
004b7dd4  lea ecx, [ebp - 0x24] 
004b7dd7  call esi 
004b7dd9  lea ecx, [ebp - 0x34] 
004b7ddc  jmp esi 
004b7dde  ret  
004b7ddf  mov eax, dword ptr [ebp + 8] 
004b7de2  mov ecx, dword ptr [eax] 
004b7de4  push eax 
004b7de5  call dword ptr [ecx + 8] 
004b7de8  mov ecx, dword ptr [ebp - 0x14] 
004b7deb  mov eax, dword ptr [ebp - 4] 
004b7dee  pop edi 
004b7def  pop esi 
004b7df0  mov dword ptr fs:[0], ecx 
004b7df7  pop ebx 
004b7df8  mov esp, ebp 
004b7dfa  pop ebp 
004b7dfb  ret 4 
004b7dfe  jmp 0x40109c 
004b7e03  nop  
004b7e04  nop  
004b7e05  nop  
004b7e06  nop  
004b7e07  nop  
004b7e08  nop  
004b7e09  nop  
004b7e0a  nop  
004b7e0b  nop  
004b7e0c  nop  
004b7e0d  nop  
004b7e0e  nop  
004b7e0f  nop  
