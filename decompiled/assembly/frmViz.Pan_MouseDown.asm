005d3fe0  push ebp 
005d3fe1  mov ebp, esp 
005d3fe3  sub esp, 0xc 
005d3fe6  push 0x402376 
005d3feb  mov eax, dword ptr fs:[0] 
005d3ff1  push eax 
005d3ff2  mov dword ptr fs:[0], esp 
005d3ff9  sub esp, 0x9c 
005d3fff  push ebx 
005d4000  push esi 
005d4001  mov esi, dword ptr [ebp + 8] 
005d4004  push edi 
005d4005  mov eax, esi 
005d4007  and esi, 0xfffffffe 
005d400a  mov ecx, dword ptr [esi] 
005d400c  mov dword ptr [ebp - 0xc], esp 
005d400f  and eax, 1 
005d4012  mov dword ptr [ebp - 8], 0x402188 
005d4019  push esi 
005d401a  mov dword ptr [ebp - 4], eax 
005d401d  mov dword ptr [ebp + 8], esi 
005d4020  call dword ptr [ecx + 4] 
005d4023  xor edi, edi 
005d4025  push 0x5e017c 
005d402a  lea edx, [ebp - 0x64] 
005d402d  mov dword ptr [ebp - 0x64], edi 
005d4030  push edx 
005d4031  mov dword ptr [ebp - 0x18], edi 
005d4034  mov dword ptr [ebp - 0x1c], edi 
005d4037  mov dword ptr [ebp - 0x20], edi 
005d403a  mov dword ptr [ebp - 0x24], edi 
005d403d  mov dword ptr [ebp - 0x28], edi 
005d4040  mov dword ptr [ebp - 0x2c], edi 
005d4043  mov dword ptr [ebp - 0x30], edi 
005d4046  mov dword ptr [ebp - 0x34], edi 
005d4049  mov dword ptr [ebp - 0x44], edi 
005d404c  mov dword ptr [ebp - 0x54], edi 
005d404f  mov dword ptr [ebp - 0x74], edi 
005d4052  mov dword ptr [ebp - 0x5c], 1 
005d4059  mov dword ptr [ebp - 0x64], 0x8002 
005d4060  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d4066  test ax, ax 
005d4069  je 0x5d4090 
005d406b  mov edx, 0x413258 
005d4070  lea ecx, [ebp - 0x18] 
005d4073  call dword ptr [0x5ea474] __vbaStrCopy
005d4079  lea eax, [ebp - 0x18] 
005d407c  push eax 
005d407d  call 0x5b0550 
005d4082  lea ecx, [ebp - 0x18] 
005d4085  call dword ptr [0x5ea510] __vbaFreeStr
005d408b  jmp 0x5d472c 
005d4090  cmp dword ptr [0x5e0574], edi 
005d4096  jne 0x5d40a8 
005d4098  push 0x5e0574 
005d409d  push 0x402f1c 
005d40a2  call dword ptr [0x5ea460] __vbaNew2
005d40a8  mov ebx, dword ptr [0x5e0574] 
005d40ae  mov edx, 0x5e0368 
005d40b3  lea ecx, [ebp - 0x44] 
005d40b6  call dword ptr [0x5ea4d0] __vbaVarCopy
005d40bc  mov ecx, dword ptr [ebx] 
005d40be  lea edx, [ebp - 0x44] 
005d40c1  push edx 
005d40c2  push ebx 
005d40c3  call dword ptr [ecx + 0x6fc] 
005d40c9  cmp eax, edi 
005d40cb  jge 0x5d40df 
005d40cd  push 0x6fc 
005d40d2  push 0x40cbb8 
005d40d7  push ebx 
005d40d8  push eax 
005d40d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d40df  lea ecx, [ebp - 0x44] 
005d40e2  call dword ptr [0x5ea2d8] __vbaFreeVar
005d40e8  mov eax, dword ptr [ebp + 0xc] 
005d40eb  movsx eax, word ptr [eax] 
005d40ee  cmp eax, 3 
005d40f1  ja 0x5d472c 
005d40f7  jmp dword ptr [eax*4 + 0x5d479c] 
005d40fe  mov ecx, dword ptr [esi] 
005d4100  push esi 
005d4101  call dword ptr [ecx + 0x338] 
005d4107  mov edi, dword ptr [0x5ea358] 
005d410d  push eax 
005d410e  lea edx, [ebp - 0x2c] 
005d4111  push edx 
005d4112  call edi 
005d4114  lea ecx, [ebp - 0x30] 
005d4117  push ecx 
005d4118  mov ebx, eax 
005d411a  mov eax, dword ptr [ebx] 
005d411c  push 0 
005d411e  push ebx 
005d411f  call dword ptr [eax + 0x40] 
005d4122  test eax, eax 
005d4124  jge 0x5d4135 
005d4126  push 0x40 
005d4128  push 0x40dadc 
005d412d  push ebx 
005d412e  push eax 
005d412f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4135  mov edx, dword ptr [esi] 
005d4137  mov ebx, dword ptr [ebp - 0x30] 
005d413a  push 0x40c928 
005d413f  push 0 
005d4141  push 4 
005d4143  push esi 
005d4144  call dword ptr [edx + 0x36c] 
005d414a  push eax 
005d414b  lea eax, [ebp - 0x1c] 
005d414e  push eax 
005d414f  call edi 
005d4151  push eax 
005d4152  lea ecx, [ebp - 0x44] 
005d4155  push ecx 
005d4156  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d415c  add esp, 0x10 
005d415f  push eax 
005d4160  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d4166  push eax 
005d4167  lea edx, [ebp - 0x20] 
005d416a  push edx 
005d416b  call edi 
005d416d  lea ecx, [ebp - 0x24] 
005d4170  push ecx 
005d4171  lea edx, [ebp - 0x54] 
005d4174  mov esi, eax 
005d4176  push edx 
005d4177  mov dword ptr [ebp - 0x4c], 0x1a 
005d417e  mov dword ptr [ebp - 0x54], 2 
005d4185  mov eax, dword ptr [esi] 
005d4187  push esi 
005d4188  call dword ptr [eax + 0x24] 
005d418b  test eax, eax 
005d418d  jge 0x5d419e 
005d418f  push 0x24 
005d4191  push 0x40c928 
005d4196  push esi 
005d4197  push eax 
005d4198  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d419e  mov eax, dword ptr [ebp - 0x24] 
005d41a1  mov ecx, dword ptr [eax] 
005d41a3  lea edx, [ebp - 0x28] 
005d41a6  push edx 
005d41a7  push eax 
005d41a8  mov esi, eax 
005d41aa  call dword ptr [ecx + 0x34] 
005d41ad  test eax, eax 
005d41af  jge 0x5d41c0 
005d41b1  push 0x34 
005d41b3  push 0x40c970 
005d41b8  push esi 
005d41b9  push eax 
005d41ba  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d41c0  mov eax, dword ptr [ebp - 0x28] 
005d41c3  push eax 
005d41c4  lea eax, [ebp - 0x34] 
005d41c7  mov dword ptr [ebp - 0x28], 0 
005d41ce  mov esi, dword ptr [ebx] 
005d41d0  push eax 
005d41d1  call edi 
005d41d3  push eax 
005d41d4  push ebx 
005d41d5  call dword ptr [esi + 0x5c] 
005d41d8  test eax, eax 
005d41da  jge 0x5d41eb 
005d41dc  push 0x5c 
005d41de  push 0x40c980 
005d41e3  push ebx 
005d41e4  push eax 
005d41e5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d41eb  lea ecx, [ebp - 0x30] 
005d41ee  push ecx 
005d41ef  lea edx, [ebp - 0x34] 
005d41f2  push edx 
005d41f3  lea eax, [ebp - 0x2c] 
005d41f6  push eax 
005d41f7  lea ecx, [ebp - 0x24] 
005d41fa  push ecx 
005d41fb  lea edx, [ebp - 0x20] 
005d41fe  push edx 
005d41ff  lea eax, [ebp - 0x1c] 
005d4202  push eax 
005d4203  mov esi, 6 
005d4208  push esi 
005d4209  call dword ptr [0x5ea300] __vbaFreeObjList
005d420f  add esp, 0x1c 
005d4212  lea ecx, [ebp - 0x54] 
005d4215  push ecx 
005d4216  lea edx, [ebp - 0x44] 
005d4219  push edx 
005d421a  mov ebx, 2 
005d421f  push ebx 
005d4220  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d4226  mov eax, dword ptr [0x5e0588] 
005d422b  add esp, 0xc 
005d422e  test eax, eax 
005d4230  mov dword ptr [ebp - 0x5c], esi 
005d4233  mov dword ptr [ebp - 0x64], ebx 
005d4236  mov esi, 4 
005d423b  jne 0x5d4252 
005d423d  push 0x5e0588 
005d4242  push 0x4090f8 
005d4247  call dword ptr [0x5ea460] __vbaNew2
005d424d  mov eax, dword ptr [0x5e0588] 
005d4252  mov edx, dword ptr [ebp - 0x64] 
005d4255  sub esp, 0x10 
005d4258  mov ecx, esp 
005d425a  mov dword ptr [ecx], edx 
005d425c  mov edx, dword ptr [ebp - 0x60] 
005d425f  mov dword ptr [ecx + 4], edx 
005d4262  mov edx, dword ptr [ebp - 0x5c] 
005d4265  mov dword ptr [ecx + 8], edx 
005d4268  mov edx, dword ptr [ebp - 0x58] 
005d426b  mov dword ptr [ecx + 0xc], edx 
005d426e  mov edx, dword ptr [ebp - 0x70] 
005d4271  sub esp, 0x10 
005d4274  mov ecx, esp 
005d4276  mov dword ptr [ecx], ebx 
005d4278  mov dword ptr [ecx + 4], edx 
005d427b  mov edx, dword ptr [ebp - 0x68] 
005d427e  push 2 
005d4280  mov dword ptr [ecx + 8], esi 
005d4283  push 5 
005d4285  mov dword ptr [ecx + 0xc], edx 
005d4288  mov ecx, dword ptr [eax] 
005d428a  push eax 
005d428b  call dword ptr [ecx + 0x34c] 
005d4291  push eax 
005d4292  lea edx, [ebp - 0x1c] 
005d4295  push edx 
005d4296  call edi 
005d4298  jmp 0x5d4717 
005d429d  mov eax, dword ptr [esi] 
005d429f  push esi 
005d42a0  call dword ptr [eax + 0x338] 
005d42a6  mov ebx, dword ptr [0x5ea358] 
005d42ac  push eax 
005d42ad  lea ecx, [ebp - 0x2c] 
005d42b0  push ecx 
005d42b1  call ebx 
005d42b3  mov edi, eax 
005d42b5  mov edx, dword ptr [edi] 
005d42b7  lea eax, [ebp - 0x30] 
005d42ba  push eax 
005d42bb  push 1 
005d42bd  push edi 
005d42be  call dword ptr [edx + 0x40] 
005d42c1  test eax, eax 
005d42c3  jge 0x5d42d4 
005d42c5  push 0x40 
005d42c7  push 0x40dadc 
005d42cc  push edi 
005d42cd  push eax 
005d42ce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d42d4  mov ecx, dword ptr [esi] 
005d42d6  mov edi, dword ptr [ebp - 0x30] 
005d42d9  push 0x40c928 
005d42de  push 0 
005d42e0  push 4 
005d42e2  push esi 
005d42e3  call dword ptr [ecx + 0x36c] 
005d42e9  push eax 
005d42ea  lea edx, [ebp - 0x1c] 
005d42ed  push edx 
005d42ee  call ebx 
005d42f0  push eax 
005d42f1  lea eax, [ebp - 0x44] 
005d42f4  push eax 
005d42f5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d42fb  add esp, 0x10 
005d42fe  push eax 
005d42ff  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d4305  push eax 
005d4306  lea ecx, [ebp - 0x20] 
005d4309  push ecx 
005d430a  call ebx 
005d430c  mov esi, eax 
005d430e  lea eax, [ebp - 0x24] 
005d4311  push eax 
005d4312  lea ecx, [ebp - 0x54] 
005d4315  push ecx 
005d4316  mov dword ptr [ebp - 0x4c], 0x14 
005d431d  mov dword ptr [ebp - 0x54], 2 
005d4324  mov edx, dword ptr [esi] 
005d4326  push esi 
005d4327  call dword ptr [edx + 0x24] 
005d432a  test eax, eax 
005d432c  jge 0x5d433d 
005d432e  push 0x24 
005d4330  push 0x40c928 
005d4335  push esi 
005d4336  push eax 
005d4337  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d433d  mov eax, dword ptr [ebp - 0x24] 
005d4340  mov edx, dword ptr [eax] 
005d4342  lea ecx, [ebp - 0x28] 
005d4345  push ecx 
005d4346  push eax 
005d4347  mov esi, eax 
005d4349  call dword ptr [edx + 0x34] 
005d434c  test eax, eax 
005d434e  jge 0x5d435f 
005d4350  push 0x34 
005d4352  push 0x40c970 
005d4357  push esi 
005d4358  push eax 
005d4359  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d435f  mov eax, dword ptr [ebp - 0x28] 
005d4362  push eax 
005d4363  lea edx, [ebp - 0x34] 
005d4366  mov dword ptr [ebp - 0x28], 0 
005d436d  mov esi, dword ptr [edi] 
005d436f  push edx 
005d4370  call ebx 
005d4372  push eax 
005d4373  push edi 
005d4374  call dword ptr [esi + 0x5c] 
005d4377  test eax, eax 
005d4379  jge 0x5d438a 
005d437b  push 0x5c 
005d437d  push 0x40c980 
005d4382  push edi 
005d4383  push eax 
005d4384  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d438a  lea eax, [ebp - 0x30] 
005d438d  push eax 
005d438e  lea ecx, [ebp - 0x34] 
005d4391  push ecx 
005d4392  lea edx, [ebp - 0x2c] 
005d4395  push edx 
005d4396  lea eax, [ebp - 0x24] 
005d4399  push eax 
005d439a  lea ecx, [ebp - 0x20] 
005d439d  push ecx 
005d439e  lea edx, [ebp - 0x1c] 
005d43a1  push edx 
005d43a2  mov esi, 6 
005d43a7  push esi 
005d43a8  call dword ptr [0x5ea300] __vbaFreeObjList
005d43ae  add esp, 0x1c 
005d43b1  lea eax, [ebp - 0x54] 
005d43b4  push eax 
005d43b5  lea ecx, [ebp - 0x44] 
005d43b8  push ecx 
005d43b9  mov edi, 2 
005d43be  push edi 
005d43bf  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d43c5  mov eax, dword ptr [0x5e0588] 
005d43ca  add esp, 0xc 
005d43cd  test eax, eax 
005d43cf  mov dword ptr [ebp - 0x5c], esi 
005d43d2  mov dword ptr [ebp - 0x64], edi 
005d43d5  mov esi, 5 
005d43da  jne 0x5d46d1 
005d43e0  jmp 0x5d46bc 
005d43e5  mov ecx, dword ptr [esi] 
005d43e7  push esi 
005d43e8  call dword ptr [ecx + 0x338] 
005d43ee  mov ebx, dword ptr [0x5ea358] 
005d43f4  push eax 
005d43f5  lea edx, [ebp - 0x2c] 
005d43f8  push edx 
005d43f9  call ebx 
005d43fb  lea ecx, [ebp - 0x30] 
005d43fe  push ecx 
005d43ff  mov edi, eax 
005d4401  mov eax, dword ptr [edi] 
005d4403  push 2 
005d4405  push edi 
005d4406  call dword ptr [eax + 0x40] 
005d4409  test eax, eax 
005d440b  jge 0x5d441c 
005d440d  push 0x40 
005d440f  push 0x40dadc 
005d4414  push edi 
005d4415  push eax 
005d4416  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d441c  mov edx, dword ptr [esi] 
005d441e  mov edi, dword ptr [ebp - 0x30] 
005d4421  push 0x40c928 
005d4426  push 0 
005d4428  push 4 
005d442a  push esi 
005d442b  call dword ptr [edx + 0x36c] 
005d4431  push eax 
005d4432  lea eax, [ebp - 0x1c] 
005d4435  push eax 
005d4436  call ebx 
005d4438  push eax 
005d4439  lea ecx, [ebp - 0x44] 
005d443c  push ecx 
005d443d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d4443  add esp, 0x10 
005d4446  push eax 
005d4447  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d444d  push eax 
005d444e  lea edx, [ebp - 0x20] 
005d4451  push edx 
005d4452  call ebx 
005d4454  lea ecx, [ebp - 0x24] 
005d4457  push ecx 
005d4458  lea edx, [ebp - 0x54] 
005d445b  mov esi, eax 
005d445d  push edx 
005d445e  mov dword ptr [ebp - 0x4c], 0x16 
005d4465  mov dword ptr [ebp - 0x54], 2 
005d446c  mov eax, dword ptr [esi] 
005d446e  push esi 
005d446f  call dword ptr [eax + 0x24] 
005d4472  test eax, eax 
005d4474  jge 0x5d4485 
005d4476  push 0x24 
005d4478  push 0x40c928 
005d447d  push esi 
005d447e  push eax 
005d447f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4485  mov eax, dword ptr [ebp - 0x24] 
005d4488  mov ecx, dword ptr [eax] 
005d448a  lea edx, [ebp - 0x28] 
005d448d  push edx 
005d448e  push eax 
005d448f  mov esi, eax 
005d4491  call dword ptr [ecx + 0x34] 
005d4494  test eax, eax 
005d4496  jge 0x5d44a7 
005d4498  push 0x34 
005d449a  push 0x40c970 
005d449f  push esi 
005d44a0  push eax 
005d44a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d44a7  mov eax, dword ptr [ebp - 0x28] 
005d44aa  push eax 
005d44ab  lea eax, [ebp - 0x34] 
005d44ae  mov dword ptr [ebp - 0x28], 0 
005d44b5  mov esi, dword ptr [edi] 
005d44b7  push eax 
005d44b8  call ebx 
005d44ba  push eax 
005d44bb  push edi 
005d44bc  call dword ptr [esi + 0x5c] 
005d44bf  test eax, eax 
005d44c1  jge 0x5d44d2 
005d44c3  push 0x5c 
005d44c5  push 0x40c980 
005d44ca  push edi 
005d44cb  push eax 
005d44cc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d44d2  lea ecx, [ebp - 0x30] 
005d44d5  push ecx 
005d44d6  lea edx, [ebp - 0x34] 
005d44d9  push edx 
005d44da  lea eax, [ebp - 0x2c] 
005d44dd  push eax 
005d44de  lea ecx, [ebp - 0x24] 
005d44e1  push ecx 
005d44e2  lea edx, [ebp - 0x20] 
005d44e5  push edx 
005d44e6  lea eax, [ebp - 0x1c] 
005d44e9  push eax 
005d44ea  mov esi, 6 
005d44ef  push esi 
005d44f0  call dword ptr [0x5ea300] __vbaFreeObjList
005d44f6  add esp, 0x1c 
005d44f9  lea ecx, [ebp - 0x54] 
005d44fc  push ecx 
005d44fd  lea edx, [ebp - 0x44] 
005d4500  push edx 
005d4501  mov edi, 2 
005d4506  push edi 
005d4507  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d450d  mov eax, dword ptr [0x5e0588] 
005d4512  add esp, 0xc 
005d4515  test eax, eax 
005d4517  mov dword ptr [ebp - 0x5c], esi 
005d451a  mov dword ptr [ebp - 0x64], edi 
005d451d  jne 0x5d4534 
005d451f  push 0x5e0588 
005d4524  push 0x4090f8 
005d4529  call dword ptr [0x5ea460] __vbaNew2
005d452f  mov eax, dword ptr [0x5e0588] 
005d4534  mov edx, dword ptr [ebp - 0x64] 
005d4537  sub esp, 0x10 
005d453a  mov ecx, esp 
005d453c  mov dword ptr [ecx], edx 
005d453e  mov edx, dword ptr [ebp - 0x60] 
005d4541  mov dword ptr [ecx + 4], edx 
005d4544  mov edx, dword ptr [ebp - 0x5c] 
005d4547  mov dword ptr [ecx + 8], edx 
005d454a  mov edx, dword ptr [ebp - 0x58] 
005d454d  mov dword ptr [ecx + 0xc], edx 
005d4550  mov edx, dword ptr [ebp - 0x70] 
005d4553  sub esp, 0x10 
005d4556  mov ecx, esp 
005d4558  mov dword ptr [ecx], edi 
005d455a  mov dword ptr [ecx + 4], edx 
005d455d  mov edx, dword ptr [ebp - 0x68] 
005d4560  push 2 
005d4562  mov dword ptr [ecx + 8], esi 
005d4565  push 5 
005d4567  mov dword ptr [ecx + 0xc], edx 
005d456a  mov ecx, dword ptr [eax] 
005d456c  push eax 
005d456d  call dword ptr [ecx + 0x34c] 
005d4573  push eax 
005d4574  lea edx, [ebp - 0x1c] 
005d4577  push edx 
005d4578  jmp 0x5d4715 
005d457d  mov eax, dword ptr [esi] 
005d457f  push esi 
005d4580  call dword ptr [eax + 0x338] 
005d4586  mov ebx, dword ptr [0x5ea358] 
005d458c  push eax 
005d458d  lea ecx, [ebp - 0x2c] 
005d4590  push ecx 
005d4591  call ebx 
005d4593  mov edi, eax 
005d4595  mov edx, dword ptr [edi] 
005d4597  lea eax, [ebp - 0x30] 
005d459a  push eax 
005d459b  push 3 
005d459d  push edi 
005d459e  call dword ptr [edx + 0x40] 
005d45a1  test eax, eax 
005d45a3  jge 0x5d45b4 
005d45a5  push 0x40 
005d45a7  push 0x40dadc 
005d45ac  push edi 
005d45ad  push eax 
005d45ae  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d45b4  mov ecx, dword ptr [esi] 
005d45b6  mov edi, dword ptr [ebp - 0x30] 
005d45b9  push 0x40c928 
005d45be  push 0 
005d45c0  push 4 
005d45c2  push esi 
005d45c3  call dword ptr [ecx + 0x36c] 
005d45c9  push eax 
005d45ca  lea edx, [ebp - 0x1c] 
005d45cd  push edx 
005d45ce  call ebx 
005d45d0  push eax 
005d45d1  lea eax, [ebp - 0x44] 
005d45d4  push eax 
005d45d5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d45db  add esp, 0x10 
005d45de  push eax 
005d45df  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d45e5  push eax 
005d45e6  lea ecx, [ebp - 0x20] 
005d45e9  push ecx 
005d45ea  call ebx 
005d45ec  mov esi, eax 
005d45ee  lea eax, [ebp - 0x24] 
005d45f1  push eax 
005d45f2  lea ecx, [ebp - 0x54] 
005d45f5  push ecx 
005d45f6  mov dword ptr [ebp - 0x4c], 0x18 
005d45fd  mov dword ptr [ebp - 0x54], 2 
005d4604  mov edx, dword ptr [esi] 
005d4606  push esi 
005d4607  call dword ptr [edx + 0x24] 
005d460a  test eax, eax 
005d460c  jge 0x5d461d 
005d460e  push 0x24 
005d4610  push 0x40c928 
005d4615  push esi 
005d4616  push eax 
005d4617  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d461d  mov eax, dword ptr [ebp - 0x24] 
005d4620  mov edx, dword ptr [eax] 
005d4622  lea ecx, [ebp - 0x28] 
005d4625  push ecx 
005d4626  push eax 
005d4627  mov esi, eax 
005d4629  call dword ptr [edx + 0x34] 
005d462c  test eax, eax 
005d462e  jge 0x5d463f 
005d4630  push 0x34 
005d4632  push 0x40c970 
005d4637  push esi 
005d4638  push eax 
005d4639  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d463f  mov eax, dword ptr [ebp - 0x28] 
005d4642  push eax 
005d4643  lea edx, [ebp - 0x34] 
005d4646  mov dword ptr [ebp - 0x28], 0 
005d464d  mov esi, dword ptr [edi] 
005d464f  push edx 
005d4650  call ebx 
005d4652  push eax 
005d4653  push edi 
005d4654  call dword ptr [esi + 0x5c] 
005d4657  test eax, eax 
005d4659  jge 0x5d466a 
005d465b  push 0x5c 
005d465d  push 0x40c980 
005d4662  push edi 
005d4663  push eax 
005d4664  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d466a  lea eax, [ebp - 0x30] 
005d466d  push eax 
005d466e  lea ecx, [ebp - 0x34] 
005d4671  push ecx 
005d4672  lea edx, [ebp - 0x2c] 
005d4675  push edx 
005d4676  lea eax, [ebp - 0x24] 
005d4679  push eax 
005d467a  lea ecx, [ebp - 0x20] 
005d467d  push ecx 
005d467e  lea edx, [ebp - 0x1c] 
005d4681  push edx 
005d4682  mov esi, 6 
005d4687  push esi 
005d4688  call dword ptr [0x5ea300] __vbaFreeObjList
005d468e  add esp, 0x1c 
005d4691  lea eax, [ebp - 0x54] 
005d4694  push eax 
005d4695  lea ecx, [ebp - 0x44] 
005d4698  push ecx 
005d4699  mov edi, 2 
005d469e  push edi 
005d469f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d46a5  mov eax, dword ptr [0x5e0588] 
005d46aa  add esp, 0xc 
005d46ad  test eax, eax 
005d46af  mov dword ptr [ebp - 0x5c], esi 
005d46b2  mov dword ptr [ebp - 0x64], edi 
005d46b5  mov esi, 7 
005d46ba  jne 0x5d46d1 
005d46bc  push 0x5e0588 
005d46c1  push 0x4090f8 
005d46c6  call dword ptr [0x5ea460] __vbaNew2
005d46cc  mov eax, dword ptr [0x5e0588] 
005d46d1  mov ecx, dword ptr [ebp - 0x64] 
005d46d4  sub esp, 0x10 
005d46d7  mov edx, esp 
005d46d9  mov dword ptr [edx], ecx 
005d46db  mov ecx, dword ptr [ebp - 0x60] 
005d46de  mov dword ptr [edx + 4], ecx 
005d46e1  mov ecx, dword ptr [ebp - 0x5c] 
005d46e4  mov dword ptr [edx + 8], ecx 
005d46e7  mov ecx, dword ptr [ebp - 0x58] 
005d46ea  mov dword ptr [edx + 0xc], ecx 
005d46ed  mov ecx, dword ptr [ebp - 0x70] 
005d46f0  sub esp, 0x10 
005d46f3  mov edx, esp 
005d46f5  mov dword ptr [edx], edi 
005d46f7  mov dword ptr [edx + 4], ecx 
005d46fa  mov ecx, dword ptr [ebp - 0x68] 
005d46fd  push 2 
005d46ff  mov dword ptr [edx + 8], esi 
005d4702  push 5 
005d4704  mov dword ptr [edx + 0xc], ecx 
005d4707  mov edx, dword ptr [eax] 
005d4709  push eax 
005d470a  call dword ptr [edx + 0x34c] 
005d4710  push eax 
005d4711  lea eax, [ebp - 0x1c] 
005d4714  push eax 
005d4715  call ebx 
005d4717  push eax 
005d4718  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d471e  add esp, 0x2c 
005d4721  lea ecx, [ebp - 0x1c] 
005d4724  call dword ptr [0x5ea514] __vbaFreeObj
005d472a  xor edi, edi 
005d472c  mov dword ptr [ebp - 4], edi 
005d472f  push 0x5d477b 
005d4734  jmp 0x5d477a 
005d4736  lea ecx, [ebp - 0x18] 
005d4739  call dword ptr [0x5ea510] __vbaFreeStr
005d473f  lea ecx, [ebp - 0x34] 
005d4742  push ecx 
005d4743  lea edx, [ebp - 0x30] 
005d4746  push edx 
005d4747  lea eax, [ebp - 0x2c] 
005d474a  push eax 
005d474b  lea ecx, [ebp - 0x28] 
005d474e  push ecx 
005d474f  lea edx, [ebp - 0x24] 
005d4752  push edx 
005d4753  lea eax, [ebp - 0x20] 
005d4756  push eax 
005d4757  lea ecx, [ebp - 0x1c] 
005d475a  push ecx 
005d475b  push 7 
005d475d  call dword ptr [0x5ea300] __vbaFreeObjList
005d4763  add esp, 0x20 
005d4766  lea edx, [ebp - 0x54] 
005d4769  push edx 
005d476a  lea eax, [ebp - 0x44] 
005d476d  push eax 
005d476e  push 2 
005d4770  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d4776  add esp, 0xc 
005d4779  ret  
005d477a  ret  
005d477b  mov eax, dword ptr [ebp + 8] 
005d477e  mov ecx, dword ptr [eax] 
005d4780  push eax 
005d4781  call dword ptr [ecx + 8] 
005d4784  mov ecx, dword ptr [ebp - 0x14] 
005d4787  mov eax, dword ptr [ebp - 4] 
005d478a  pop edi 
005d478b  pop esi 
005d478c  mov dword ptr fs:[0], ecx 
005d4793  pop ebx 
005d4794  mov esp, ebp 
005d4796  pop ebp 
005d4797  ret 0x18 
005d479a  mov edi, edi 
005d47ac  nop  
005d47ad  nop  
005d47ae  nop  
005d47af  nop  
