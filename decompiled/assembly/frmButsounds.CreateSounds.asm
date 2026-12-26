005c1560  push ebp 
005c1561  mov ebp, esp 
005c1563  sub esp, 0xc 
005c1566  push 0x402376 
005c156b  mov eax, dword ptr fs:[0] 
005c1571  push eax 
005c1572  mov dword ptr fs:[0], esp 
005c1579  sub esp, 0x58 
005c157c  push ebx 
005c157d  push esi 
005c157e  mov esi, dword ptr [ebp + 8] 
005c1581  mov eax, dword ptr [esi] 
005c1583  push edi 
005c1584  mov dword ptr [ebp - 0xc], esp 
005c1587  xor edi, edi 
005c1589  mov dword ptr [ebp - 8], 0x401fa8 
005c1590  push esi 
005c1591  mov dword ptr [ebp - 4], edi 
005c1594  call dword ptr [eax + 4] 
005c1597  mov ecx, dword ptr [0x5e0074] 
005c159d  push ecx 
005c159e  mov dword ptr [ebp - 0x24], edi 
005c15a1  mov dword ptr [ebp - 0x28], edi 
005c15a4  mov dword ptr [ebp - 0x2c], edi 
005c15a7  mov dword ptr [ebp - 0x3c], edi 
005c15aa  mov dword ptr [ebp - 0x4c], edi 
005c15ad  mov dword ptr [ebp - 0x5c], edi 
005c15b0  mov edi, dword ptr [0x5ea318] 
005c15b6  push 0x412430 
005c15bb  call edi 
005c15bd  sub esp, 0x10 
005c15c0  mov edx, esp 
005c15c2  mov ecx, 8 
005c15c7  mov dword ptr [edx], ecx 
005c15c9  mov dword ptr [ebp - 0x3c], ecx 
005c15cc  mov ecx, dword ptr [ebp - 0x38] 
005c15cf  mov dword ptr [edx + 4], ecx 
005c15d2  mov ecx, dword ptr [esi] 
005c15d4  push 1 
005c15d6  mov dword ptr [edx + 8], eax 
005c15d9  mov dword ptr [ebp - 0x34], eax 
005c15dc  mov eax, dword ptr [ebp - 0x30] 
005c15df  push 1 
005c15e1  push esi 
005c15e2  mov dword ptr [edx + 0xc], eax 
005c15e5  call dword ptr [ecx + 0x2fc] 
005c15eb  mov ebx, dword ptr [0x5ea358] 
005c15f1  push eax 
005c15f2  lea edx, [ebp - 0x2c] 
005c15f5  push edx 
005c15f6  call ebx 
005c15f8  push eax 
005c15f9  lea eax, [ebp - 0x4c] 
005c15fc  push eax 
005c15fd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1603  add esp, 0x20 
005c1606  push eax 
005c1607  call dword ptr [0x5ea4a0] __vbaI4Var
005c160d  lea edx, [ebp - 0x5c] 
005c1610  mov ecx, 0x5e03f8 
005c1615  mov dword ptr [ebp - 0x54], eax 
005c1618  mov dword ptr [ebp - 0x5c], 3 
005c161f  call dword ptr [0x5ea2cc] __vbaVarMove
005c1625  lea ecx, [ebp - 0x2c] 
005c1628  call dword ptr [0x5ea514] __vbaFreeObj
005c162e  lea ecx, [ebp - 0x4c] 
005c1631  push ecx 
005c1632  lea edx, [ebp - 0x3c] 
005c1635  push edx 
005c1636  push 2 
005c1638  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c163e  mov eax, dword ptr [0x5e0074] 
005c1643  add esp, 0xc 
005c1646  push eax 
005c1647  push 0x412460 
005c164c  call edi 
005c164e  sub esp, 0x10 
005c1651  mov ecx, 8 
005c1656  mov edx, esp 
005c1658  mov dword ptr [edx], ecx 
005c165a  mov dword ptr [ebp - 0x3c], ecx 
005c165d  mov ecx, dword ptr [ebp - 0x38] 
005c1660  mov dword ptr [edx + 4], ecx 
005c1663  mov dword ptr [edx + 8], eax 
005c1666  mov dword ptr [ebp - 0x34], eax 
005c1669  mov eax, dword ptr [ebp - 0x30] 
005c166c  push 1 
005c166e  mov dword ptr [edx + 0xc], eax 
005c1671  push 1 
005c1673  mov ecx, dword ptr [esi] 
005c1675  push esi 
005c1676  call dword ptr [ecx + 0x2fc] 
005c167c  push eax 
005c167d  lea edx, [ebp - 0x2c] 
005c1680  push edx 
005c1681  call ebx 
005c1683  push eax 
005c1684  lea eax, [ebp - 0x4c] 
005c1687  push eax 
005c1688  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c168e  add esp, 0x20 
005c1691  push eax 
005c1692  call dword ptr [0x5ea4a0] __vbaI4Var
005c1698  lea edx, [ebp - 0x5c] 
005c169b  mov ecx, 0x5e0304 
005c16a0  mov dword ptr [ebp - 0x54], eax 
005c16a3  mov dword ptr [ebp - 0x5c], 3 
005c16aa  call dword ptr [0x5ea2cc] __vbaVarMove
005c16b0  lea ecx, [ebp - 0x2c] 
005c16b3  call dword ptr [0x5ea514] __vbaFreeObj
005c16b9  lea ecx, [ebp - 0x4c] 
005c16bc  push ecx 
005c16bd  lea edx, [ebp - 0x3c] 
005c16c0  push edx 
005c16c1  push 2 
005c16c3  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c16c9  mov eax, dword ptr [0x5e0074] 
005c16ce  add esp, 0xc 
005c16d1  push eax 
005c16d2  push 0x412490 
005c16d7  call edi 
005c16d9  sub esp, 0x10 
005c16dc  mov edx, esp 
005c16de  mov ecx, 8 
005c16e3  mov dword ptr [edx], ecx 
005c16e5  mov dword ptr [ebp - 0x3c], ecx 
005c16e8  mov ecx, dword ptr [ebp - 0x38] 
005c16eb  mov dword ptr [edx + 4], ecx 
005c16ee  mov ecx, dword ptr [esi] 
005c16f0  push 1 
005c16f2  mov dword ptr [edx + 8], eax 
005c16f5  mov dword ptr [ebp - 0x34], eax 
005c16f8  mov eax, dword ptr [ebp - 0x30] 
005c16fb  push 1 
005c16fd  push esi 
005c16fe  mov dword ptr [edx + 0xc], eax 
005c1701  call dword ptr [ecx + 0x2fc] 
005c1707  push eax 
005c1708  lea edx, [ebp - 0x2c] 
005c170b  push edx 
005c170c  call ebx 
005c170e  push eax 
005c170f  lea eax, [ebp - 0x4c] 
005c1712  push eax 
005c1713  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1719  add esp, 0x20 
005c171c  push eax 
005c171d  call dword ptr [0x5ea4a0] __vbaI4Var
005c1723  lea edx, [ebp - 0x5c] 
005c1726  mov ecx, 0x5e0338 
005c172b  mov dword ptr [ebp - 0x54], eax 
005c172e  mov dword ptr [ebp - 0x5c], 3 
005c1735  call dword ptr [0x5ea2cc] __vbaVarMove
005c173b  lea ecx, [ebp - 0x2c] 
005c173e  call dword ptr [0x5ea514] __vbaFreeObj
005c1744  lea ecx, [ebp - 0x4c] 
005c1747  push ecx 
005c1748  lea edx, [ebp - 0x3c] 
005c174b  push edx 
005c174c  push 2 
005c174e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1754  mov eax, dword ptr [0x5e0074] 
005c1759  add esp, 0xc 
005c175c  push eax 
005c175d  push 0x4124c0 
005c1762  call edi 
005c1764  mov ecx, 8 
005c1769  mov dword ptr [ebp - 0x34], eax 
005c176c  mov dword ptr [ebp - 0x3c], ecx 
005c176f  sub esp, 0x10 
005c1772  mov edx, esp 
005c1774  mov dword ptr [edx], ecx 
005c1776  mov ecx, dword ptr [ebp - 0x38] 
005c1779  mov dword ptr [edx + 4], ecx 
005c177c  mov ecx, dword ptr [esi] 
005c177e  push 1 
005c1780  mov dword ptr [edx + 8], eax 
005c1783  mov eax, dword ptr [ebp - 0x30] 
005c1786  push 1 
005c1788  push esi 
005c1789  mov dword ptr [edx + 0xc], eax 
005c178c  call dword ptr [ecx + 0x2fc] 
005c1792  push eax 
005c1793  lea edx, [ebp - 0x2c] 
005c1796  push edx 
005c1797  call ebx 
005c1799  push eax 
005c179a  lea eax, [ebp - 0x4c] 
005c179d  push eax 
005c179e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c17a4  add esp, 0x20 
005c17a7  push eax 
005c17a8  call dword ptr [0x5ea4a0] __vbaI4Var
005c17ae  lea edx, [ebp - 0x5c] 
005c17b1  mov ecx, 0x5e0348 
005c17b6  mov dword ptr [ebp - 0x54], eax 
005c17b9  mov dword ptr [ebp - 0x5c], 3 
005c17c0  call dword ptr [0x5ea2cc] __vbaVarMove
005c17c6  lea ecx, [ebp - 0x2c] 
005c17c9  call dword ptr [0x5ea514] __vbaFreeObj
005c17cf  lea ecx, [ebp - 0x4c] 
005c17d2  push ecx 
005c17d3  lea edx, [ebp - 0x3c] 
005c17d6  push edx 
005c17d7  push 2 
005c17d9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c17df  mov eax, dword ptr [0x5e0074] 
005c17e4  add esp, 0xc 
005c17e7  push eax 
005c17e8  push 0x412510 
005c17ed  call edi 
005c17ef  sub esp, 0x10 
005c17f2  mov edx, esp 
005c17f4  mov ecx, 8 
005c17f9  mov dword ptr [edx], ecx 
005c17fb  mov dword ptr [ebp - 0x3c], ecx 
005c17fe  mov ecx, dword ptr [ebp - 0x38] 
005c1801  mov dword ptr [edx + 4], ecx 
005c1804  mov ecx, dword ptr [esi] 
005c1806  push 1 
005c1808  mov dword ptr [edx + 8], eax 
005c180b  mov dword ptr [ebp - 0x34], eax 
005c180e  mov eax, dword ptr [ebp - 0x30] 
005c1811  push 1 
005c1813  push esi 
005c1814  mov dword ptr [edx + 0xc], eax 
005c1817  call dword ptr [ecx + 0x2fc] 
005c181d  push eax 
005c181e  lea edx, [ebp - 0x2c] 
005c1821  push edx 
005c1822  call ebx 
005c1824  push eax 
005c1825  lea eax, [ebp - 0x4c] 
005c1828  push eax 
005c1829  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c182f  add esp, 0x20 
005c1832  push eax 
005c1833  call dword ptr [0x5ea4a0] __vbaI4Var
005c1839  lea edx, [ebp - 0x5c] 
005c183c  mov ecx, 0x5e0358 
005c1841  mov dword ptr [ebp - 0x54], eax 
005c1844  mov dword ptr [ebp - 0x5c], 3 
005c184b  call dword ptr [0x5ea2cc] __vbaVarMove
005c1851  lea ecx, [ebp - 0x2c] 
005c1854  call dword ptr [0x5ea514] __vbaFreeObj
005c185a  lea ecx, [ebp - 0x4c] 
005c185d  push ecx 
005c185e  lea edx, [ebp - 0x3c] 
005c1861  push edx 
005c1862  push 2 
005c1864  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c186a  mov eax, dword ptr [0x5e0074] 
005c186f  add esp, 0xc 
005c1872  push eax 
005c1873  push 0x412540 
005c1878  call edi 
005c187a  sub esp, 0x10 
005c187d  mov edx, esp 
005c187f  mov ecx, 8 
005c1884  mov dword ptr [edx], ecx 
005c1886  mov dword ptr [ebp - 0x3c], ecx 
005c1889  mov ecx, dword ptr [ebp - 0x38] 
005c188c  mov dword ptr [edx + 4], ecx 
005c188f  mov ecx, dword ptr [esi] 
005c1891  push 1 
005c1893  mov dword ptr [edx + 8], eax 
005c1896  mov dword ptr [ebp - 0x34], eax 
005c1899  mov eax, dword ptr [ebp - 0x30] 
005c189c  push 1 
005c189e  push esi 
005c189f  mov dword ptr [edx + 0xc], eax 
005c18a2  call dword ptr [ecx + 0x2fc] 
005c18a8  push eax 
005c18a9  lea edx, [ebp - 0x2c] 
005c18ac  push edx 
005c18ad  call ebx 
005c18af  push eax 
005c18b0  lea eax, [ebp - 0x4c] 
005c18b3  push eax 
005c18b4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c18ba  add esp, 0x20 
005c18bd  push eax 
005c18be  call dword ptr [0x5ea4a0] __vbaI4Var
005c18c4  lea edx, [ebp - 0x5c] 
005c18c7  mov ecx, 0x5e0368 
005c18cc  mov dword ptr [ebp - 0x54], eax 
005c18cf  mov dword ptr [ebp - 0x5c], 3 
005c18d6  call dword ptr [0x5ea2cc] __vbaVarMove
005c18dc  lea ecx, [ebp - 0x2c] 
005c18df  call dword ptr [0x5ea514] __vbaFreeObj
005c18e5  lea ecx, [ebp - 0x4c] 
005c18e8  push ecx 
005c18e9  lea edx, [ebp - 0x3c] 
005c18ec  push edx 
005c18ed  push 2 
005c18ef  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c18f5  mov eax, dword ptr [0x5e0074] 
005c18fa  add esp, 0xc 
005c18fd  push eax 
005c18fe  push 0x412570 
005c1903  call edi 
005c1905  sub esp, 0x10 
005c1908  mov edx, esp 
005c190a  mov ecx, 8 
005c190f  mov dword ptr [edx], ecx 
005c1911  mov dword ptr [ebp - 0x3c], ecx 
005c1914  mov ecx, dword ptr [ebp - 0x38] 
005c1917  mov dword ptr [edx + 4], ecx 
005c191a  mov ecx, dword ptr [esi] 
005c191c  push 1 
005c191e  mov dword ptr [edx + 8], eax 
005c1921  mov dword ptr [ebp - 0x34], eax 
005c1924  mov eax, dword ptr [ebp - 0x30] 
005c1927  push 1 
005c1929  push esi 
005c192a  mov dword ptr [edx + 0xc], eax 
005c192d  call dword ptr [ecx + 0x2fc] 
005c1933  push eax 
005c1934  lea edx, [ebp - 0x2c] 
005c1937  push edx 
005c1938  call ebx 
005c193a  push eax 
005c193b  lea eax, [ebp - 0x4c] 
005c193e  push eax 
005c193f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1945  add esp, 0x20 
005c1948  push eax 
005c1949  call dword ptr [0x5ea4a0] __vbaI4Var
005c194f  mov dword ptr [ebp - 0x54], eax 
005c1952  mov dword ptr [ebp - 0x5c], 3 
005c1959  lea edx, [ebp - 0x5c] 
005c195c  mov ecx, 0x5e0378 
005c1961  call dword ptr [0x5ea2cc] __vbaVarMove
005c1967  lea ecx, [ebp - 0x2c] 
005c196a  call dword ptr [0x5ea514] __vbaFreeObj
005c1970  lea ecx, [ebp - 0x4c] 
005c1973  push ecx 
005c1974  lea edx, [ebp - 0x3c] 
005c1977  push edx 
005c1978  push 2 
005c197a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1980  mov eax, dword ptr [0x5e0074] 
005c1985  add esp, 0xc 
005c1988  push eax 
005c1989  push 0x4125a0 
005c198e  call edi 
005c1990  sub esp, 0x10 
005c1993  mov edx, esp 
005c1995  mov ecx, 8 
005c199a  mov dword ptr [edx], ecx 
005c199c  mov dword ptr [ebp - 0x3c], ecx 
005c199f  mov ecx, dword ptr [ebp - 0x38] 
005c19a2  mov dword ptr [edx + 4], ecx 
005c19a5  mov ecx, dword ptr [esi] 
005c19a7  push 1 
005c19a9  mov dword ptr [edx + 8], eax 
005c19ac  mov dword ptr [ebp - 0x34], eax 
005c19af  mov eax, dword ptr [ebp - 0x30] 
005c19b2  push 1 
005c19b4  push esi 
005c19b5  mov dword ptr [edx + 0xc], eax 
005c19b8  call dword ptr [ecx + 0x2fc] 
005c19be  push eax 
005c19bf  lea edx, [ebp - 0x2c] 
005c19c2  push edx 
005c19c3  call ebx 
005c19c5  push eax 
005c19c6  lea eax, [ebp - 0x4c] 
005c19c9  push eax 
005c19ca  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c19d0  add esp, 0x20 
005c19d3  push eax 
005c19d4  call dword ptr [0x5ea4a0] __vbaI4Var
005c19da  lea edx, [ebp - 0x5c] 
005c19dd  mov ecx, 0x5e0388 
005c19e2  mov dword ptr [ebp - 0x54], eax 
005c19e5  mov dword ptr [ebp - 0x5c], 3 
005c19ec  call dword ptr [0x5ea2cc] __vbaVarMove
005c19f2  lea ecx, [ebp - 0x2c] 
005c19f5  call dword ptr [0x5ea514] __vbaFreeObj
005c19fb  lea ecx, [ebp - 0x4c] 
005c19fe  push ecx 
005c19ff  lea edx, [ebp - 0x3c] 
005c1a02  push edx 
005c1a03  push 2 
005c1a05  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1a0b  mov eax, dword ptr [0x5e0074] 
005c1a10  add esp, 0xc 
005c1a13  push eax 
005c1a14  push 0x4125d0 
005c1a19  call edi 
005c1a1b  sub esp, 0x10 
005c1a1e  mov edx, esp 
005c1a20  mov ecx, 8 
005c1a25  mov dword ptr [edx], ecx 
005c1a27  mov dword ptr [ebp - 0x3c], ecx 
005c1a2a  mov ecx, dword ptr [ebp - 0x38] 
005c1a2d  mov dword ptr [edx + 4], ecx 
005c1a30  mov ecx, dword ptr [esi] 
005c1a32  push 1 
005c1a34  mov dword ptr [edx + 8], eax 
005c1a37  mov dword ptr [ebp - 0x34], eax 
005c1a3a  mov eax, dword ptr [ebp - 0x30] 
005c1a3d  push 1 
005c1a3f  push esi 
005c1a40  mov dword ptr [edx + 0xc], eax 
005c1a43  call dword ptr [ecx + 0x2fc] 
005c1a49  push eax 
005c1a4a  lea edx, [ebp - 0x2c] 
005c1a4d  push edx 
005c1a4e  call ebx 
005c1a50  push eax 
005c1a51  lea eax, [ebp - 0x4c] 
005c1a54  push eax 
005c1a55  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1a5b  add esp, 0x20 
005c1a5e  push eax 
005c1a5f  call dword ptr [0x5ea4a0] __vbaI4Var
005c1a65  lea edx, [ebp - 0x5c] 
005c1a68  mov ecx, 0x5e0398 
005c1a6d  mov dword ptr [ebp - 0x54], eax 
005c1a70  mov dword ptr [ebp - 0x5c], 3 
005c1a77  call dword ptr [0x5ea2cc] __vbaVarMove
005c1a7d  lea ecx, [ebp - 0x2c] 
005c1a80  call dword ptr [0x5ea514] __vbaFreeObj
005c1a86  lea ecx, [ebp - 0x4c] 
005c1a89  push ecx 
005c1a8a  lea edx, [ebp - 0x3c] 
005c1a8d  push edx 
005c1a8e  push 2 
005c1a90  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1a96  mov eax, dword ptr [0x5e0074] 
005c1a9b  add esp, 0xc 
005c1a9e  push eax 
005c1a9f  push 0x412600 
005c1aa4  call edi 
005c1aa6  sub esp, 0x10 
005c1aa9  mov edx, esp 
005c1aab  mov ecx, 8 
005c1ab0  mov dword ptr [edx], ecx 
005c1ab2  mov dword ptr [ebp - 0x3c], ecx 
005c1ab5  mov ecx, dword ptr [ebp - 0x38] 
005c1ab8  mov dword ptr [edx + 4], ecx 
005c1abb  mov ecx, dword ptr [esi] 
005c1abd  push 1 
005c1abf  mov dword ptr [edx + 8], eax 
005c1ac2  mov dword ptr [ebp - 0x34], eax 
005c1ac5  mov eax, dword ptr [ebp - 0x30] 
005c1ac8  push 1 
005c1aca  push esi 
005c1acb  mov dword ptr [edx + 0xc], eax 
005c1ace  call dword ptr [ecx + 0x2fc] 
005c1ad4  push eax 
005c1ad5  lea edx, [ebp - 0x2c] 
005c1ad8  push edx 
005c1ad9  call ebx 
005c1adb  push eax 
005c1adc  lea eax, [ebp - 0x4c] 
005c1adf  push eax 
005c1ae0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1ae6  add esp, 0x20 
005c1ae9  push eax 
005c1aea  call dword ptr [0x5ea4a0] __vbaI4Var
005c1af0  lea edx, [ebp - 0x5c] 
005c1af3  mov ecx, 0x5e03a8 
005c1af8  mov dword ptr [ebp - 0x54], eax 
005c1afb  mov dword ptr [ebp - 0x5c], 3 
005c1b02  call dword ptr [0x5ea2cc] __vbaVarMove
005c1b08  lea ecx, [ebp - 0x2c] 
005c1b0b  call dword ptr [0x5ea514] __vbaFreeObj
005c1b11  lea ecx, [ebp - 0x4c] 
005c1b14  push ecx 
005c1b15  lea edx, [ebp - 0x3c] 
005c1b18  push edx 
005c1b19  push 2 
005c1b1b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1b21  mov eax, dword ptr [0x5e0074] 
005c1b26  add esp, 0xc 
005c1b29  push eax 
005c1b2a  push 0x412630 
005c1b2f  call edi 
005c1b31  sub esp, 0x10 
005c1b34  mov ecx, 8 
005c1b39  mov edx, esp 
005c1b3b  mov dword ptr [edx], ecx 
005c1b3d  mov dword ptr [ebp - 0x3c], ecx 
005c1b40  mov ecx, dword ptr [ebp - 0x38] 
005c1b43  mov dword ptr [edx + 4], ecx 
005c1b46  mov dword ptr [edx + 8], eax 
005c1b49  mov dword ptr [ebp - 0x34], eax 
005c1b4c  mov eax, dword ptr [ebp - 0x30] 
005c1b4f  push 1 
005c1b51  mov dword ptr [edx + 0xc], eax 
005c1b54  push 1 
005c1b56  mov ecx, dword ptr [esi] 
005c1b58  push esi 
005c1b59  call dword ptr [ecx + 0x2fc] 
005c1b5f  push eax 
005c1b60  lea edx, [ebp - 0x2c] 
005c1b63  push edx 
005c1b64  call ebx 
005c1b66  push eax 
005c1b67  lea eax, [ebp - 0x4c] 
005c1b6a  push eax 
005c1b6b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1b71  add esp, 0x20 
005c1b74  push eax 
005c1b75  call dword ptr [0x5ea4a0] __vbaI4Var
005c1b7b  lea edx, [ebp - 0x5c] 
005c1b7e  mov ecx, 0x5e03b8 
005c1b83  mov dword ptr [ebp - 0x54], eax 
005c1b86  mov dword ptr [ebp - 0x5c], 3 
005c1b8d  call dword ptr [0x5ea2cc] __vbaVarMove
005c1b93  lea ecx, [ebp - 0x2c] 
005c1b96  call dword ptr [0x5ea514] __vbaFreeObj
005c1b9c  lea ecx, [ebp - 0x4c] 
005c1b9f  push ecx 
005c1ba0  lea edx, [ebp - 0x3c] 
005c1ba3  push edx 
005c1ba4  push 2 
005c1ba6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1bac  mov eax, dword ptr [0x5e0074] 
005c1bb1  add esp, 0xc 
005c1bb4  push eax 
005c1bb5  push 0x412660 
005c1bba  call edi 
005c1bbc  sub esp, 0x10 
005c1bbf  mov edx, esp 
005c1bc1  mov ecx, 8 
005c1bc6  mov dword ptr [edx], ecx 
005c1bc8  mov dword ptr [ebp - 0x3c], ecx 
005c1bcb  mov ecx, dword ptr [ebp - 0x38] 
005c1bce  mov dword ptr [edx + 4], ecx 
005c1bd1  mov ecx, dword ptr [esi] 
005c1bd3  push 1 
005c1bd5  mov dword ptr [edx + 8], eax 
005c1bd8  mov dword ptr [ebp - 0x34], eax 
005c1bdb  mov eax, dword ptr [ebp - 0x30] 
005c1bde  push 1 
005c1be0  push esi 
005c1be1  mov dword ptr [edx + 0xc], eax 
005c1be4  call dword ptr [ecx + 0x2fc] 
005c1bea  push eax 
005c1beb  lea edx, [ebp - 0x2c] 
005c1bee  push edx 
005c1bef  call ebx 
005c1bf1  push eax 
005c1bf2  lea eax, [ebp - 0x4c] 
005c1bf5  push eax 
005c1bf6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1bfc  add esp, 0x20 
005c1bff  push eax 
005c1c00  call dword ptr [0x5ea4a0] __vbaI4Var
005c1c06  lea edx, [ebp - 0x5c] 
005c1c09  mov ecx, 0x5e03c8 
005c1c0e  mov dword ptr [ebp - 0x54], eax 
005c1c11  mov dword ptr [ebp - 0x5c], 3 
005c1c18  call dword ptr [0x5ea2cc] __vbaVarMove
005c1c1e  lea ecx, [ebp - 0x2c] 
005c1c21  call dword ptr [0x5ea514] __vbaFreeObj
005c1c27  lea ecx, [ebp - 0x4c] 
005c1c2a  push ecx 
005c1c2b  lea edx, [ebp - 0x3c] 
005c1c2e  push edx 
005c1c2f  push 2 
005c1c31  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1c37  mov eax, dword ptr [0x5e0074] 
005c1c3c  add esp, 0xc 
005c1c3f  push eax 
005c1c40  push 0x412690 
005c1c45  call edi 
005c1c47  mov ecx, 8 
005c1c4c  mov dword ptr [ebp - 0x34], eax 
005c1c4f  mov dword ptr [ebp - 0x3c], ecx 
005c1c52  sub esp, 0x10 
005c1c55  mov edx, esp 
005c1c57  mov dword ptr [edx], ecx 
005c1c59  mov ecx, dword ptr [ebp - 0x38] 
005c1c5c  mov dword ptr [edx + 4], ecx 
005c1c5f  mov ecx, dword ptr [esi] 
005c1c61  push 1 
005c1c63  mov dword ptr [edx + 8], eax 
005c1c66  mov eax, dword ptr [ebp - 0x30] 
005c1c69  push 1 
005c1c6b  push esi 
005c1c6c  mov dword ptr [edx + 0xc], eax 
005c1c6f  call dword ptr [ecx + 0x2fc] 
005c1c75  push eax 
005c1c76  lea edx, [ebp - 0x2c] 
005c1c79  push edx 
005c1c7a  call ebx 
005c1c7c  push eax 
005c1c7d  lea eax, [ebp - 0x4c] 
005c1c80  push eax 
005c1c81  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1c87  add esp, 0x20 
005c1c8a  push eax 
005c1c8b  call dword ptr [0x5ea4a0] __vbaI4Var
005c1c91  lea edx, [ebp - 0x5c] 
005c1c94  mov ecx, 0x5e03d8 
005c1c99  mov dword ptr [ebp - 0x54], eax 
005c1c9c  mov dword ptr [ebp - 0x5c], 3 
005c1ca3  call dword ptr [0x5ea2cc] __vbaVarMove
005c1ca9  lea ecx, [ebp - 0x2c] 
005c1cac  call dword ptr [0x5ea514] __vbaFreeObj
005c1cb2  lea ecx, [ebp - 0x4c] 
005c1cb5  push ecx 
005c1cb6  lea edx, [ebp - 0x3c] 
005c1cb9  push edx 
005c1cba  push 2 
005c1cbc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1cc2  mov eax, dword ptr [0x5e0074] 
005c1cc7  add esp, 0xc 
005c1cca  push eax 
005c1ccb  push 0x4126e8 
005c1cd0  call edi 
005c1cd2  sub esp, 0x10 
005c1cd5  mov edx, esp 
005c1cd7  mov ecx, 8 
005c1cdc  mov dword ptr [edx], ecx 
005c1cde  mov dword ptr [ebp - 0x3c], ecx 
005c1ce1  mov ecx, dword ptr [ebp - 0x38] 
005c1ce4  mov dword ptr [edx + 4], ecx 
005c1ce7  mov ecx, dword ptr [esi] 
005c1ce9  push 1 
005c1ceb  mov dword ptr [edx + 8], eax 
005c1cee  mov dword ptr [ebp - 0x34], eax 
005c1cf1  mov eax, dword ptr [ebp - 0x30] 
005c1cf4  push 1 
005c1cf6  push esi 
005c1cf7  mov dword ptr [edx + 0xc], eax 
005c1cfa  call dword ptr [ecx + 0x2fc] 
005c1d00  push eax 
005c1d01  lea edx, [ebp - 0x2c] 
005c1d04  push edx 
005c1d05  call ebx 
005c1d07  push eax 
005c1d08  lea eax, [ebp - 0x4c] 
005c1d0b  push eax 
005c1d0c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1d12  add esp, 0x20 
005c1d15  push eax 
005c1d16  call dword ptr [0x5ea4a0] __vbaI4Var
005c1d1c  lea edx, [ebp - 0x5c] 
005c1d1f  mov ecx, 0x5e03e8 
005c1d24  mov dword ptr [ebp - 0x54], eax 
005c1d27  mov dword ptr [ebp - 0x5c], 3 
005c1d2e  call dword ptr [0x5ea2cc] __vbaVarMove
005c1d34  lea ecx, [ebp - 0x2c] 
005c1d37  call dword ptr [0x5ea514] __vbaFreeObj
005c1d3d  lea ecx, [ebp - 0x4c] 
005c1d40  push ecx 
005c1d41  lea edx, [ebp - 0x3c] 
005c1d44  push edx 
005c1d45  push 2 
005c1d47  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1d4d  mov eax, dword ptr [0x5e0074] 
005c1d52  add esp, 0xc 
005c1d55  push eax 
005c1d56  push 0x412718 
005c1d5b  call edi 
005c1d5d  sub esp, 0x10 
005c1d60  mov edx, esp 
005c1d62  mov ecx, 8 
005c1d67  mov dword ptr [edx], ecx 
005c1d69  mov dword ptr [ebp - 0x3c], ecx 
005c1d6c  mov ecx, dword ptr [ebp - 0x38] 
005c1d6f  mov dword ptr [edx + 4], ecx 
005c1d72  mov ecx, dword ptr [esi] 
005c1d74  push 1 
005c1d76  mov dword ptr [edx + 8], eax 
005c1d79  mov dword ptr [ebp - 0x34], eax 
005c1d7c  mov eax, dword ptr [ebp - 0x30] 
005c1d7f  push 1 
005c1d81  push esi 
005c1d82  mov dword ptr [edx + 0xc], eax 
005c1d85  call dword ptr [ecx + 0x2fc] 
005c1d8b  push eax 
005c1d8c  lea edx, [ebp - 0x2c] 
005c1d8f  push edx 
005c1d90  call ebx 
005c1d92  push eax 
005c1d93  lea eax, [ebp - 0x4c] 
005c1d96  push eax 
005c1d97  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1d9d  add esp, 0x20 
005c1da0  push eax 
005c1da1  call dword ptr [0x5ea4a0] __vbaI4Var
005c1da7  lea edx, [ebp - 0x5c] 
005c1daa  mov ecx, 0x5e0408 
005c1daf  mov dword ptr [ebp - 0x54], eax 
005c1db2  mov dword ptr [ebp - 0x5c], 3 
005c1db9  call dword ptr [0x5ea2cc] __vbaVarMove
005c1dbf  lea ecx, [ebp - 0x2c] 
005c1dc2  call dword ptr [0x5ea514] __vbaFreeObj
005c1dc8  lea ecx, [ebp - 0x4c] 
005c1dcb  push ecx 
005c1dcc  lea edx, [ebp - 0x3c] 
005c1dcf  push edx 
005c1dd0  push 2 
005c1dd2  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1dd8  mov eax, dword ptr [0x5e0074] 
005c1ddd  add esp, 0xc 
005c1de0  push eax 
005c1de1  push 0x412748 
005c1de6  call edi 
005c1de8  sub esp, 0x10 
005c1deb  mov edx, esp 
005c1ded  mov ecx, 8 
005c1df2  mov dword ptr [edx], ecx 
005c1df4  mov dword ptr [ebp - 0x3c], ecx 
005c1df7  mov ecx, dword ptr [ebp - 0x38] 
005c1dfa  mov dword ptr [edx + 4], ecx 
005c1dfd  mov ecx, dword ptr [esi] 
005c1dff  push 1 
005c1e01  mov dword ptr [edx + 8], eax 
005c1e04  mov dword ptr [ebp - 0x34], eax 
005c1e07  mov eax, dword ptr [ebp - 0x30] 
005c1e0a  push 1 
005c1e0c  push esi 
005c1e0d  mov dword ptr [edx + 0xc], eax 
005c1e10  call dword ptr [ecx + 0x2fc] 
005c1e16  push eax 
005c1e17  lea edx, [ebp - 0x2c] 
005c1e1a  push edx 
005c1e1b  call ebx 
005c1e1d  push eax 
005c1e1e  lea eax, [ebp - 0x4c] 
005c1e21  push eax 
005c1e22  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1e28  add esp, 0x20 
005c1e2b  push eax 
005c1e2c  call dword ptr [0x5ea4a0] __vbaI4Var
005c1e32  mov dword ptr [ebp - 0x54], eax 
005c1e35  mov dword ptr [ebp - 0x5c], 3 
005c1e3c  lea edx, [ebp - 0x5c] 
005c1e3f  mov ecx, 0x5e0418 
005c1e44  call dword ptr [0x5ea2cc] __vbaVarMove
005c1e4a  lea ecx, [ebp - 0x2c] 
005c1e4d  call dword ptr [0x5ea514] __vbaFreeObj
005c1e53  lea ecx, [ebp - 0x4c] 
005c1e56  push ecx 
005c1e57  lea edx, [ebp - 0x3c] 
005c1e5a  push edx 
005c1e5b  push 2 
005c1e5d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1e63  mov eax, dword ptr [0x5e0074] 
005c1e68  add esp, 0xc 
005c1e6b  push eax 
005c1e6c  push 0x412778 
005c1e71  call edi 
005c1e73  sub esp, 0x10 
005c1e76  mov edx, esp 
005c1e78  mov ecx, 8 
005c1e7d  mov dword ptr [edx], ecx 
005c1e7f  mov dword ptr [ebp - 0x3c], ecx 
005c1e82  mov ecx, dword ptr [ebp - 0x38] 
005c1e85  mov dword ptr [edx + 4], ecx 
005c1e88  mov ecx, dword ptr [esi] 
005c1e8a  push 1 
005c1e8c  mov dword ptr [edx + 8], eax 
005c1e8f  mov dword ptr [ebp - 0x34], eax 
005c1e92  mov eax, dword ptr [ebp - 0x30] 
005c1e95  push 1 
005c1e97  push esi 
005c1e98  mov dword ptr [edx + 0xc], eax 
005c1e9b  call dword ptr [ecx + 0x2fc] 
005c1ea1  push eax 
005c1ea2  lea edx, [ebp - 0x2c] 
005c1ea5  push edx 
005c1ea6  call ebx 
005c1ea8  push eax 
005c1ea9  lea eax, [ebp - 0x4c] 
005c1eac  push eax 
005c1ead  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1eb3  add esp, 0x20 
005c1eb6  push eax 
005c1eb7  call dword ptr [0x5ea4a0] __vbaI4Var
005c1ebd  lea edx, [ebp - 0x5c] 
005c1ec0  mov ecx, 0x5e0428 
005c1ec5  mov dword ptr [ebp - 0x54], eax 
005c1ec8  mov dword ptr [ebp - 0x5c], 3 
005c1ecf  call dword ptr [0x5ea2cc] __vbaVarMove
005c1ed5  lea ecx, [ebp - 0x2c] 
005c1ed8  call dword ptr [0x5ea514] __vbaFreeObj
005c1ede  lea ecx, [ebp - 0x4c] 
005c1ee1  push ecx 
005c1ee2  lea edx, [ebp - 0x3c] 
005c1ee5  push edx 
005c1ee6  push 2 
005c1ee8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1eee  mov eax, dword ptr [0x5e0074] 
005c1ef3  add esp, 0xc 
005c1ef6  push eax 
005c1ef7  push 0x4127a8 
005c1efc  call edi 
005c1efe  sub esp, 0x10 
005c1f01  mov edx, esp 
005c1f03  mov ecx, 8 
005c1f08  mov dword ptr [edx], ecx 
005c1f0a  mov dword ptr [ebp - 0x3c], ecx 
005c1f0d  mov ecx, dword ptr [ebp - 0x38] 
005c1f10  mov dword ptr [edx + 4], ecx 
005c1f13  mov ecx, dword ptr [esi] 
005c1f15  push 1 
005c1f17  mov dword ptr [edx + 8], eax 
005c1f1a  mov dword ptr [ebp - 0x34], eax 
005c1f1d  mov eax, dword ptr [ebp - 0x30] 
005c1f20  push 1 
005c1f22  push esi 
005c1f23  mov dword ptr [edx + 0xc], eax 
005c1f26  call dword ptr [ecx + 0x2fc] 
005c1f2c  push eax 
005c1f2d  lea edx, [ebp - 0x2c] 
005c1f30  push edx 
005c1f31  call ebx 
005c1f33  push eax 
005c1f34  lea eax, [ebp - 0x4c] 
005c1f37  push eax 
005c1f38  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1f3e  add esp, 0x20 
005c1f41  push eax 
005c1f42  call dword ptr [0x5ea4a0] __vbaI4Var
005c1f48  lea edx, [ebp - 0x5c] 
005c1f4b  mov ecx, 0x5e0438 
005c1f50  mov dword ptr [ebp - 0x54], eax 
005c1f53  mov dword ptr [ebp - 0x5c], 3 
005c1f5a  call dword ptr [0x5ea2cc] __vbaVarMove
005c1f60  lea ecx, [ebp - 0x2c] 
005c1f63  call dword ptr [0x5ea514] __vbaFreeObj
005c1f69  lea ecx, [ebp - 0x4c] 
005c1f6c  push ecx 
005c1f6d  lea edx, [ebp - 0x3c] 
005c1f70  push edx 
005c1f71  push 2 
005c1f73  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c1f79  mov eax, dword ptr [0x5e0074] 
005c1f7e  add esp, 0xc 
005c1f81  push eax 
005c1f82  push 0x4127d8 
005c1f87  call edi 
005c1f89  sub esp, 0x10 
005c1f8c  mov edx, esp 
005c1f8e  mov ecx, 8 
005c1f93  mov dword ptr [edx], ecx 
005c1f95  mov dword ptr [ebp - 0x3c], ecx 
005c1f98  mov ecx, dword ptr [ebp - 0x38] 
005c1f9b  mov dword ptr [edx + 4], ecx 
005c1f9e  mov ecx, dword ptr [esi] 
005c1fa0  push 1 
005c1fa2  mov dword ptr [edx + 8], eax 
005c1fa5  mov dword ptr [ebp - 0x34], eax 
005c1fa8  mov eax, dword ptr [ebp - 0x30] 
005c1fab  push 1 
005c1fad  push esi 
005c1fae  mov dword ptr [edx + 0xc], eax 
005c1fb1  call dword ptr [ecx + 0x2fc] 
005c1fb7  push eax 
005c1fb8  lea edx, [ebp - 0x2c] 
005c1fbb  push edx 
005c1fbc  call ebx 
005c1fbe  push eax 
005c1fbf  lea eax, [ebp - 0x4c] 
005c1fc2  push eax 
005c1fc3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c1fc9  add esp, 0x20 
005c1fcc  push eax 
005c1fcd  call dword ptr [0x5ea4a0] __vbaI4Var
005c1fd3  lea edx, [ebp - 0x5c] 
005c1fd6  mov ecx, 0x5e0448 
005c1fdb  mov dword ptr [ebp - 0x54], eax 
005c1fde  mov dword ptr [ebp - 0x5c], 3 
005c1fe5  call dword ptr [0x5ea2cc] __vbaVarMove
005c1feb  lea ecx, [ebp - 0x2c] 
005c1fee  call dword ptr [0x5ea514] __vbaFreeObj
005c1ff4  lea ecx, [ebp - 0x4c] 
005c1ff7  push ecx 
005c1ff8  lea edx, [ebp - 0x3c] 
005c1ffb  push edx 
005c1ffc  push 2 
005c1ffe  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c2004  mov eax, dword ptr [0x5e0074] 
005c2009  add esp, 0xc 
005c200c  push eax 
005c200d  push 0x412808 
005c2012  call edi 
005c2014  sub esp, 0x10 
005c2017  mov ecx, 8 
005c201c  mov edx, esp 
005c201e  mov dword ptr [edx], ecx 
005c2020  mov dword ptr [ebp - 0x3c], ecx 
005c2023  mov ecx, dword ptr [ebp - 0x38] 
005c2026  mov dword ptr [edx + 4], ecx 
005c2029  mov dword ptr [edx + 8], eax 
005c202c  mov dword ptr [ebp - 0x34], eax 
005c202f  mov eax, dword ptr [ebp - 0x30] 
005c2032  push 1 
005c2034  mov dword ptr [edx + 0xc], eax 
005c2037  push 1 
005c2039  mov ecx, dword ptr [esi] 
005c203b  push esi 
005c203c  call dword ptr [ecx + 0x2fc] 
005c2042  push eax 
005c2043  lea edx, [ebp - 0x2c] 
005c2046  push edx 
005c2047  call ebx 
005c2049  push eax 
005c204a  lea eax, [ebp - 0x4c] 
005c204d  push eax 
005c204e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c2054  add esp, 0x20 
005c2057  push eax 
005c2058  call dword ptr [0x5ea4a0] __vbaI4Var
005c205e  lea edx, [ebp - 0x5c] 
005c2061  mov ecx, 0x5e0458 
005c2066  mov dword ptr [ebp - 0x54], eax 
005c2069  mov dword ptr [ebp - 0x5c], 3 
005c2070  call dword ptr [0x5ea2cc] __vbaVarMove
005c2076  lea ecx, [ebp - 0x2c] 
005c2079  call dword ptr [0x5ea514] __vbaFreeObj
005c207f  lea ecx, [ebp - 0x4c] 
005c2082  push ecx 
005c2083  lea edx, [ebp - 0x3c] 
005c2086  push edx 
005c2087  push 2 
005c2089  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c208f  mov eax, dword ptr [0x5e0074] 
005c2094  add esp, 0xc 
005c2097  push eax 
005c2098  push 0x412838 
005c209d  call edi 
005c209f  sub esp, 0x10 
005c20a2  mov edx, esp 
005c20a4  mov ecx, 8 
005c20a9  mov dword ptr [edx], ecx 
005c20ab  mov dword ptr [ebp - 0x3c], ecx 
005c20ae  mov ecx, dword ptr [ebp - 0x38] 
005c20b1  mov dword ptr [edx + 4], ecx 
005c20b4  mov ecx, dword ptr [esi] 
005c20b6  push 1 
005c20b8  mov dword ptr [edx + 8], eax 
005c20bb  mov dword ptr [ebp - 0x34], eax 
005c20be  mov eax, dword ptr [ebp - 0x30] 
005c20c1  push 1 
005c20c3  push esi 
005c20c4  mov dword ptr [edx + 0xc], eax 
005c20c7  call dword ptr [ecx + 0x2fc] 
005c20cd  push eax 
005c20ce  lea edx, [ebp - 0x2c] 
005c20d1  push edx 
005c20d2  call ebx 
005c20d4  push eax 
005c20d5  lea eax, [ebp - 0x4c] 
005c20d8  push eax 
005c20d9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c20df  add esp, 0x20 
005c20e2  push eax 
005c20e3  call dword ptr [0x5ea4a0] __vbaI4Var
005c20e9  lea edx, [ebp - 0x5c] 
005c20ec  mov ecx, 0x5e0468 
005c20f1  mov dword ptr [ebp - 0x54], eax 
005c20f4  mov dword ptr [ebp - 0x5c], 3 
005c20fb  call dword ptr [0x5ea2cc] __vbaVarMove
005c2101  lea ecx, [ebp - 0x2c] 
005c2104  call dword ptr [0x5ea514] __vbaFreeObj
005c210a  lea ecx, [ebp - 0x4c] 
005c210d  push ecx 
005c210e  lea edx, [ebp - 0x3c] 
005c2111  push edx 
005c2112  push 2 
005c2114  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c211a  mov eax, dword ptr [0x5e0074] 
005c211f  add esp, 0xc 
005c2122  push eax 
005c2123  push 0x412868 
005c2128  call edi 
005c212a  mov ecx, 8 
005c212f  mov dword ptr [ebp - 0x34], eax 
005c2132  mov dword ptr [ebp - 0x3c], ecx 
005c2135  sub esp, 0x10 
005c2138  mov edx, esp 
005c213a  mov dword ptr [edx], ecx 
005c213c  mov ecx, dword ptr [ebp - 0x38] 
005c213f  mov dword ptr [edx + 4], ecx 
005c2142  mov ecx, dword ptr [esi] 
005c2144  push 1 
005c2146  mov dword ptr [edx + 8], eax 
005c2149  mov eax, dword ptr [ebp - 0x30] 
005c214c  push 1 
005c214e  push esi 
005c214f  mov dword ptr [edx + 0xc], eax 
005c2152  call dword ptr [ecx + 0x2fc] 
005c2158  push eax 
005c2159  lea edx, [ebp - 0x2c] 
005c215c  push edx 
005c215d  call ebx 
005c215f  push eax 
005c2160  lea eax, [ebp - 0x4c] 
005c2163  push eax 
005c2164  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c216a  add esp, 0x20 
005c216d  push eax 
005c216e  call dword ptr [0x5ea4a0] __vbaI4Var
005c2174  lea edx, [ebp - 0x5c] 
005c2177  mov ecx, 0x5e0478 
005c217c  mov dword ptr [ebp - 0x54], eax 
005c217f  mov dword ptr [ebp - 0x5c], 3 
005c2186  call dword ptr [0x5ea2cc] __vbaVarMove
005c218c  lea ecx, [ebp - 0x2c] 
005c218f  call dword ptr [0x5ea514] __vbaFreeObj
005c2195  lea ecx, [ebp - 0x4c] 
005c2198  push ecx 
005c2199  lea edx, [ebp - 0x3c] 
005c219c  push edx 
005c219d  push 2 
005c219f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c21a5  mov eax, dword ptr [0x5e0074] 
005c21aa  add esp, 0xc 
005c21ad  push eax 
005c21ae  push 0x4128c0 
005c21b3  call edi 
005c21b5  sub esp, 0x10 
005c21b8  mov edx, esp 
005c21ba  mov ecx, 8 
005c21bf  mov dword ptr [edx], ecx 
005c21c1  mov dword ptr [ebp - 0x3c], ecx 
005c21c4  mov ecx, dword ptr [ebp - 0x38] 
005c21c7  mov dword ptr [edx + 4], ecx 
005c21ca  mov ecx, dword ptr [esi] 
005c21cc  push 1 
005c21ce  mov dword ptr [edx + 8], eax 
005c21d1  mov dword ptr [ebp - 0x34], eax 
005c21d4  mov eax, dword ptr [ebp - 0x30] 
005c21d7  push 1 
005c21d9  push esi 
005c21da  mov dword ptr [edx + 0xc], eax 
005c21dd  call dword ptr [ecx + 0x2fc] 
005c21e3  push eax 
005c21e4  lea edx, [ebp - 0x2c] 
005c21e7  push edx 
005c21e8  call ebx 
005c21ea  push eax 
005c21eb  lea eax, [ebp - 0x4c] 
005c21ee  push eax 
005c21ef  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c21f5  add esp, 0x20 
005c21f8  push eax 
005c21f9  call dword ptr [0x5ea4a0] __vbaI4Var
005c21ff  lea edx, [ebp - 0x5c] 
005c2202  mov ecx, 0x5e04a8 
005c2207  mov dword ptr [ebp - 0x54], eax 
005c220a  mov dword ptr [ebp - 0x5c], 3 
005c2211  call dword ptr [0x5ea2cc] __vbaVarMove
005c2217  lea ecx, [ebp - 0x2c] 
005c221a  call dword ptr [0x5ea514] __vbaFreeObj
005c2220  lea ecx, [ebp - 0x4c] 
005c2223  push ecx 
005c2224  lea edx, [ebp - 0x3c] 
005c2227  push edx 
005c2228  push 2 
005c222a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c2230  mov eax, dword ptr [0x5e0074] 
005c2235  add esp, 0xc 
005c2238  push eax 
005c2239  push 0x4128f0 
005c223e  call edi 
005c2240  sub esp, 0x10 
005c2243  mov edx, esp 
005c2245  mov ecx, 8 
005c224a  mov dword ptr [edx], ecx 
005c224c  mov dword ptr [ebp - 0x3c], ecx 
005c224f  mov ecx, dword ptr [ebp - 0x38] 
005c2252  mov dword ptr [edx + 4], ecx 
005c2255  mov ecx, dword ptr [esi] 
005c2257  push 1 
005c2259  mov dword ptr [edx + 8], eax 
005c225c  mov dword ptr [ebp - 0x34], eax 
005c225f  mov eax, dword ptr [ebp - 0x30] 
005c2262  push 1 
005c2264  push esi 
005c2265  mov dword ptr [edx + 0xc], eax 
005c2268  call dword ptr [ecx + 0x2fc] 
005c226e  push eax 
005c226f  lea edx, [ebp - 0x2c] 
005c2272  push edx 
005c2273  call ebx 
005c2275  push eax 
005c2276  lea eax, [ebp - 0x4c] 
005c2279  push eax 
005c227a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c2280  add esp, 0x20 
005c2283  push eax 
005c2284  call dword ptr [0x5ea4a0] __vbaI4Var
005c228a  lea edx, [ebp - 0x5c] 
005c228d  mov ecx, 0x5e0488 
005c2292  mov dword ptr [ebp - 0x54], eax 
005c2295  mov dword ptr [ebp - 0x5c], 3 
005c229c  call dword ptr [0x5ea2cc] __vbaVarMove
005c22a2  lea ecx, [ebp - 0x2c] 
005c22a5  call dword ptr [0x5ea514] __vbaFreeObj
005c22ab  lea ecx, [ebp - 0x4c] 
005c22ae  push ecx 
005c22af  lea edx, [ebp - 0x3c] 
005c22b2  push edx 
005c22b3  push 2 
005c22b5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c22bb  mov eax, dword ptr [0x5e0074] 
005c22c0  add esp, 0xc 
005c22c3  push eax 
005c22c4  push 0x412920 
005c22c9  call edi 
005c22cb  sub esp, 0x10 
005c22ce  mov edx, esp 
005c22d0  mov ecx, 8 
005c22d5  mov dword ptr [edx], ecx 
005c22d7  mov dword ptr [ebp - 0x3c], ecx 
005c22da  mov ecx, dword ptr [ebp - 0x38] 
005c22dd  mov dword ptr [edx + 4], ecx 
005c22e0  mov ecx, dword ptr [esi] 
005c22e2  push 1 
005c22e4  mov dword ptr [edx + 8], eax 
005c22e7  mov dword ptr [ebp - 0x34], eax 
005c22ea  mov eax, dword ptr [ebp - 0x30] 
005c22ed  push 1 
005c22ef  push esi 
005c22f0  mov dword ptr [edx + 0xc], eax 
005c22f3  call dword ptr [ecx + 0x2fc] 
005c22f9  push eax 
005c22fa  lea edx, [ebp - 0x2c] 
005c22fd  push edx 
005c22fe  call ebx 
005c2300  push eax 
005c2301  lea eax, [ebp - 0x4c] 
005c2304  push eax 
005c2305  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c230b  add esp, 0x20 
005c230e  push eax 
005c230f  call dword ptr [0x5ea4a0] __vbaI4Var
005c2315  mov dword ptr [ebp - 0x54], eax 
005c2318  mov dword ptr [ebp - 0x5c], 3 
005c231f  lea edx, [ebp - 0x5c] 
005c2322  mov ecx, 0x5e0498 
005c2327  call dword ptr [0x5ea2cc] __vbaVarMove
005c232d  lea ecx, [ebp - 0x2c] 
005c2330  call dword ptr [0x5ea514] __vbaFreeObj
005c2336  lea ecx, [ebp - 0x4c] 
005c2339  push ecx 
005c233a  lea edx, [ebp - 0x3c] 
005c233d  push edx 
005c233e  push 2 
005c2340  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c2346  mov eax, dword ptr [0x5e0074] 
005c234b  add esp, 0xc 
005c234e  push eax 
005c234f  push 0x412950 
005c2354  call edi 
005c2356  sub esp, 0x10 
005c2359  mov edx, esp 
005c235b  mov ecx, 8 
005c2360  mov dword ptr [edx], ecx 
005c2362  mov dword ptr [ebp - 0x3c], ecx 
005c2365  mov ecx, dword ptr [ebp - 0x38] 
005c2368  mov dword ptr [edx + 4], ecx 
005c236b  mov ecx, dword ptr [esi] 
005c236d  push 1 
005c236f  mov dword ptr [edx + 8], eax 
005c2372  mov dword ptr [ebp - 0x34], eax 
005c2375  mov eax, dword ptr [ebp - 0x30] 
005c2378  push 1 
005c237a  push esi 
005c237b  mov dword ptr [edx + 0xc], eax 
005c237e  call dword ptr [ecx + 0x2fc] 
005c2384  push eax 
005c2385  lea edx, [ebp - 0x2c] 
005c2388  push edx 
005c2389  call ebx 
005c238b  push eax 
005c238c  lea eax, [ebp - 0x4c] 
005c238f  push eax 
005c2390  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c2396  add esp, 0x20 
005c2399  push eax 
005c239a  call dword ptr [0x5ea4a0] __vbaI4Var
005c23a0  lea edx, [ebp - 0x5c] 
005c23a3  mov ecx, 0x5e04b8 
005c23a8  mov dword ptr [ebp - 0x54], eax 
005c23ab  mov dword ptr [ebp - 0x5c], 3 
005c23b2  call dword ptr [0x5ea2cc] __vbaVarMove
005c23b8  lea ecx, [ebp - 0x2c] 
005c23bb  call dword ptr [0x5ea514] __vbaFreeObj
005c23c1  lea ecx, [ebp - 0x4c] 
005c23c4  push ecx 
005c23c5  lea edx, [ebp - 0x3c] 
005c23c8  push edx 
005c23c9  push 2 
005c23cb  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c23d1  mov eax, dword ptr [0x5e0074] 
005c23d6  add esp, 0xc 
005c23d9  push eax 
005c23da  push 0x412980 
005c23df  call edi 
005c23e1  sub esp, 0x10 
005c23e4  mov edx, esp 
005c23e6  mov ecx, 8 
005c23eb  mov dword ptr [edx], ecx 
005c23ed  mov dword ptr [ebp - 0x3c], ecx 
005c23f0  mov ecx, dword ptr [ebp - 0x38] 
005c23f3  mov dword ptr [edx + 4], ecx 
005c23f6  mov ecx, dword ptr [esi] 
005c23f8  push 1 
005c23fa  mov dword ptr [edx + 8], eax 
005c23fd  mov dword ptr [ebp - 0x34], eax 
005c2400  mov eax, dword ptr [ebp - 0x30] 
005c2403  push 1 
005c2405  push esi 
005c2406  mov dword ptr [edx + 0xc], eax 
005c2409  call dword ptr [ecx + 0x2fc] 
005c240f  push eax 
005c2410  lea edx, [ebp - 0x2c] 
005c2413  push edx 
005c2414  call ebx 
005c2416  push eax 
005c2417  lea eax, [ebp - 0x4c] 
005c241a  push eax 
005c241b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c2421  add esp, 0x20 
005c2424  push eax 
005c2425  call dword ptr [0x5ea4a0] __vbaI4Var
005c242b  lea edx, [ebp - 0x5c] 
005c242e  mov ecx, 0x5e04c8 
005c2433  mov dword ptr [ebp - 0x54], eax 
005c2436  mov dword ptr [ebp - 0x5c], 3 
005c243d  call dword ptr [0x5ea2cc] __vbaVarMove
005c2443  lea ecx, [ebp - 0x2c] 
005c2446  call dword ptr [0x5ea514] __vbaFreeObj
005c244c  lea ecx, [ebp - 0x4c] 
005c244f  push ecx 
005c2450  lea edx, [ebp - 0x3c] 
005c2453  push edx 
005c2454  push 2 
005c2456  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c245c  mov eax, dword ptr [0x5e0074] 
005c2461  add esp, 0xc 
005c2464  push eax 
005c2465  push 0x4129b0 
005c246a  call edi 
005c246c  sub esp, 0x10 
005c246f  mov edx, esp 
005c2471  mov ecx, 8 
005c2476  mov dword ptr [edx], ecx 
005c2478  mov dword ptr [ebp - 0x3c], ecx 
005c247b  mov ecx, dword ptr [ebp - 0x38] 
005c247e  mov dword ptr [edx + 4], ecx 
005c2481  mov ecx, dword ptr [esi] 
005c2483  push 1 
005c2485  mov dword ptr [edx + 8], eax 
005c2488  mov dword ptr [ebp - 0x34], eax 
005c248b  mov eax, dword ptr [ebp - 0x30] 
005c248e  push 1 
005c2490  push esi 
005c2491  mov dword ptr [edx + 0xc], eax 
005c2494  call dword ptr [ecx + 0x2fc] 
005c249a  push eax 
005c249b  lea edx, [ebp - 0x2c] 
005c249e  push edx 
005c249f  call ebx 
005c24a1  push eax 
005c24a2  lea eax, [ebp - 0x4c] 
005c24a5  push eax 
005c24a6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c24ac  add esp, 0x20 
005c24af  push eax 
005c24b0  call dword ptr [0x5ea4a0] __vbaI4Var
005c24b6  lea edx, [ebp - 0x5c] 
005c24b9  mov ecx, 0x5e04d8 
005c24be  mov dword ptr [ebp - 0x54], eax 
005c24c1  mov dword ptr [ebp - 0x5c], 3 
005c24c8  call dword ptr [0x5ea2cc] __vbaVarMove
005c24ce  lea ecx, [ebp - 0x2c] 
005c24d1  call dword ptr [0x5ea514] __vbaFreeObj
005c24d7  lea ecx, [ebp - 0x4c] 
005c24da  push ecx 
005c24db  lea edx, [ebp - 0x3c] 
005c24de  push edx 
005c24df  push 2 
005c24e1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c24e7  mov eax, dword ptr [0x5e0074] 
005c24ec  add esp, 0xc 
005c24ef  push eax 
005c24f0  push 0x4129e0 
005c24f5  call edi 
005c24f7  sub esp, 0x10 
005c24fa  mov ecx, 8 
005c24ff  mov edx, esp 
005c2501  mov dword ptr [edx], ecx 
005c2503  mov dword ptr [ebp - 0x3c], ecx 
005c2506  mov ecx, dword ptr [ebp - 0x38] 
005c2509  mov dword ptr [edx + 4], ecx 
005c250c  mov dword ptr [edx + 8], eax 
005c250f  mov dword ptr [ebp - 0x34], eax 
005c2512  mov eax, dword ptr [ebp - 0x30] 
005c2515  push 1 
005c2517  mov dword ptr [edx + 0xc], eax 
005c251a  push 1 
005c251c  mov ecx, dword ptr [esi] 
005c251e  push esi 
005c251f  call dword ptr [ecx + 0x2fc] 
005c2525  push eax 
005c2526  lea edx, [ebp - 0x2c] 
005c2529  push edx 
005c252a  call ebx 
005c252c  push eax 
005c252d  lea eax, [ebp - 0x4c] 
005c2530  push eax 
005c2531  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c2537  add esp, 0x20 
005c253a  push eax 
005c253b  call dword ptr [0x5ea4a0] __vbaI4Var
005c2541  lea edx, [ebp - 0x5c] 
005c2544  mov ecx, 0x5e04e8 
005c2549  mov dword ptr [ebp - 0x54], eax 
005c254c  mov dword ptr [ebp - 0x5c], 3 
005c2553  call dword ptr [0x5ea2cc] __vbaVarMove
005c2559  lea ecx, [ebp - 0x2c] 
005c255c  call dword ptr [0x5ea514] __vbaFreeObj
005c2562  lea ecx, [ebp - 0x4c] 
005c2565  push ecx 
005c2566  lea edx, [ebp - 0x3c] 
005c2569  push edx 
005c256a  push 2 
005c256c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c2572  mov eax, dword ptr [0x5e0074] 
005c2577  add esp, 0xc 
005c257a  push eax 
005c257b  push 0x412a10 
005c2580  call edi 
005c2582  sub esp, 0x10 
005c2585  mov edx, esp 
005c2587  mov ecx, 8 
005c258c  mov dword ptr [edx], ecx 
005c258e  mov dword ptr [ebp - 0x3c], ecx 
005c2591  mov ecx, dword ptr [ebp - 0x38] 
005c2594  mov dword ptr [edx + 4], ecx 
005c2597  mov ecx, dword ptr [esi] 
005c2599  push 1 
005c259b  mov dword ptr [edx + 8], eax 
005c259e  mov dword ptr [ebp - 0x34], eax 
005c25a1  mov eax, dword ptr [ebp - 0x30] 
005c25a4  push 1 
005c25a6  push esi 
005c25a7  mov dword ptr [edx + 0xc], eax 
005c25aa  call dword ptr [ecx + 0x2fc] 
005c25b0  push eax 
005c25b1  lea edx, [ebp - 0x2c] 
005c25b4  push edx 
005c25b5  call ebx 
005c25b7  push eax 
005c25b8  lea eax, [ebp - 0x4c] 
005c25bb  push eax 
005c25bc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c25c2  add esp, 0x20 
005c25c5  push eax 
005c25c6  call dword ptr [0x5ea4a0] __vbaI4Var
005c25cc  lea edx, [ebp - 0x5c] 
005c25cf  mov ecx, 0x5e04f8 
005c25d4  mov dword ptr [ebp - 0x54], eax 
005c25d7  mov dword ptr [ebp - 0x5c], 3 
005c25de  call dword ptr [0x5ea2cc] __vbaVarMove
005c25e4  lea ecx, [ebp - 0x2c] 
005c25e7  call dword ptr [0x5ea514] __vbaFreeObj
005c25ed  lea ecx, [ebp - 0x4c] 
005c25f0  push ecx 
005c25f1  lea edx, [ebp - 0x3c] 
005c25f4  push edx 
005c25f5  push 2 
005c25f7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c25fd  mov eax, dword ptr [0x5e0074] 
005c2602  add esp, 0xc 
005c2605  push eax 
005c2606  push 0x412a40 
005c260b  call edi 
005c260d  mov ecx, 8 
005c2612  mov dword ptr [ebp - 0x34], eax 
005c2615  mov dword ptr [ebp - 0x3c], ecx 
005c2618  sub esp, 0x10 
005c261b  mov edx, esp 
005c261d  mov dword ptr [edx], ecx 
005c261f  mov ecx, dword ptr [ebp - 0x38] 
005c2622  mov dword ptr [edx + 4], ecx 
005c2625  mov ecx, dword ptr [esi] 
005c2627  push 1 
005c2629  mov dword ptr [edx + 8], eax 
005c262c  mov eax, dword ptr [ebp - 0x30] 
005c262f  push 1 
005c2631  push esi 
005c2632  mov dword ptr [edx + 0xc], eax 
005c2635  call dword ptr [ecx + 0x2fc] 
005c263b  push eax 
005c263c  lea edx, [ebp - 0x2c] 
005c263f  push edx 
005c2640  call ebx 
005c2642  push eax 
005c2643  lea eax, [ebp - 0x4c] 
005c2646  push eax 
005c2647  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c264d  add esp, 0x20 
005c2650  push eax 
005c2651  call dword ptr [0x5ea4a0] __vbaI4Var
005c2657  lea edx, [ebp - 0x5c] 
005c265a  mov ecx, 0x5e0508 
005c265f  mov dword ptr [ebp - 0x54], eax 
005c2662  mov dword ptr [ebp - 0x5c], 3 
005c2669  call dword ptr [0x5ea2cc] __vbaVarMove
005c266f  lea ecx, [ebp - 0x2c] 
005c2672  call dword ptr [0x5ea514] __vbaFreeObj
005c2678  lea ecx, [ebp - 0x4c] 
005c267b  push ecx 
005c267c  lea edx, [ebp - 0x3c] 
005c267f  push edx 
005c2680  push 2 
005c2682  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c2688  mov eax, dword ptr [0x5e0074] 
005c268d  add esp, 0xc 
005c2690  push eax 
005c2691  push 0x412a98 
005c2696  call edi 
005c2698  sub esp, 0x10 
005c269b  mov edx, esp 
005c269d  mov ecx, 8 
005c26a2  mov dword ptr [edx], ecx 
005c26a4  mov dword ptr [ebp - 0x3c], ecx 
005c26a7  mov ecx, dword ptr [ebp - 0x38] 
005c26aa  mov dword ptr [edx + 4], ecx 
005c26ad  mov ecx, dword ptr [esi] 
005c26af  push 1 
005c26b1  mov dword ptr [edx + 8], eax 
005c26b4  mov dword ptr [ebp - 0x34], eax 
005c26b7  mov eax, dword ptr [ebp - 0x30] 
005c26ba  push 1 
005c26bc  push esi 
005c26bd  mov dword ptr [edx + 0xc], eax 
005c26c0  call dword ptr [ecx + 0x2fc] 
005c26c6  push eax 
005c26c7  lea edx, [ebp - 0x2c] 
005c26ca  push edx 
005c26cb  call ebx 
005c26cd  push eax 
005c26ce  lea eax, [ebp - 0x4c] 
005c26d1  push eax 
005c26d2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c26d8  add esp, 0x20 
005c26db  push eax 
005c26dc  call dword ptr [0x5ea4a0] __vbaI4Var
005c26e2  lea edx, [ebp - 0x5c] 
005c26e5  mov ecx, 0x5e0518 
005c26ea  mov dword ptr [ebp - 0x54], eax 
005c26ed  mov dword ptr [ebp - 0x5c], 3 
005c26f4  call dword ptr [0x5ea2cc] __vbaVarMove
005c26fa  lea ecx, [ebp - 0x2c] 
005c26fd  call dword ptr [0x5ea514] __vbaFreeObj
005c2703  lea ecx, [ebp - 0x4c] 
005c2706  push ecx 
005c2707  lea edx, [ebp - 0x3c] 
005c270a  push edx 
005c270b  push 2 
005c270d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c2713  mov eax, dword ptr [0x5e0074] 
005c2718  add esp, 0xc 
005c271b  push eax 
005c271c  push 0x412ac8 
005c2721  call edi 
005c2723  sub esp, 0x10 
005c2726  mov edx, esp 
005c2728  mov ecx, 8 
005c272d  mov dword ptr [edx], ecx 
005c272f  mov dword ptr [ebp - 0x3c], ecx 
005c2732  mov ecx, dword ptr [ebp - 0x38] 
005c2735  mov dword ptr [edx + 4], ecx 
005c2738  mov ecx, dword ptr [esi] 
005c273a  push 1 
005c273c  mov dword ptr [edx + 8], eax 
005c273f  mov dword ptr [ebp - 0x34], eax 
005c2742  mov eax, dword ptr [ebp - 0x30] 
005c2745  push 1 
005c2747  push esi 
005c2748  mov dword ptr [edx + 0xc], eax 
005c274b  call dword ptr [ecx + 0x2fc] 
005c2751  push eax 
005c2752  lea edx, [ebp - 0x2c] 
005c2755  push edx 
005c2756  call ebx 
005c2758  push eax 
005c2759  lea eax, [ebp - 0x4c] 
005c275c  push eax 
005c275d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c2763  add esp, 0x20 
005c2766  push eax 
005c2767  call dword ptr [0x5ea4a0] __vbaI4Var
005c276d  lea edx, [ebp - 0x5c] 
005c2770  lea ecx, [ebp - 0x24] 
005c2773  mov dword ptr [ebp - 0x54], eax 
005c2776  mov dword ptr [ebp - 0x5c], 3 
005c277d  call dword ptr [0x5ea2cc] __vbaVarMove
005c2783  lea ecx, [ebp - 0x2c] 
005c2786  call dword ptr [0x5ea514] __vbaFreeObj
005c278c  lea ecx, [ebp - 0x4c] 
005c278f  push ecx 
005c2790  lea edx, [ebp - 0x3c] 
005c2793  push edx 
005c2794  push 2 
005c2796  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c279c  mov eax, dword ptr [0x5e0074] 
005c27a1  add esp, 0xc 
005c27a4  push eax 
005c27a5  push 0x412af8 
005c27aa  call edi 
005c27ac  sub esp, 0x10 
005c27af  mov edx, esp 
005c27b1  mov ecx, 8 
005c27b6  mov dword ptr [edx], ecx 
005c27b8  mov dword ptr [ebp - 0x3c], ecx 
005c27bb  mov ecx, dword ptr [ebp - 0x38] 
005c27be  mov dword ptr [edx + 4], ecx 
005c27c1  mov ecx, dword ptr [esi] 
005c27c3  push 1 
005c27c5  mov dword ptr [edx + 8], eax 
005c27c8  mov dword ptr [ebp - 0x34], eax 
005c27cb  mov eax, dword ptr [ebp - 0x30] 
005c27ce  push 1 
005c27d0  push esi 
005c27d1  mov dword ptr [edx + 0xc], eax 
005c27d4  call dword ptr [ecx + 0x2fc] 
005c27da  push eax 
005c27db  lea edx, [ebp - 0x2c] 
005c27de  push edx 
005c27df  call ebx 
005c27e1  push eax 
005c27e2  lea eax, [ebp - 0x4c] 
005c27e5  push eax 
005c27e6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c27ec  add esp, 0x20 
005c27ef  push eax 
005c27f0  call dword ptr [0x5ea4a0] __vbaI4Var
005c27f6  mov dword ptr [ebp - 0x54], eax 
005c27f9  mov dword ptr [ebp - 0x5c], 3 
005c2800  lea edx, [ebp - 0x5c] 
005c2803  mov ecx, 0x5e0528 
005c2808  call dword ptr [0x5ea2cc] __vbaVarMove
005c280e  lea ecx, [ebp - 0x2c] 
005c2811  call dword ptr [0x5ea514] __vbaFreeObj
005c2817  lea ecx, [ebp - 0x4c] 
005c281a  push ecx 
005c281b  lea edx, [ebp - 0x3c] 
005c281e  push edx 
005c281f  push 2 
005c2821  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c2827  mov eax, dword ptr [0x5e0074] 
005c282c  add esp, 0xc 
005c282f  push eax 
005c2830  push 0x412b28 
005c2835  call edi 
005c2837  sub esp, 0x10 
005c283a  mov edx, esp 
005c283c  mov ecx, 8 
005c2841  mov dword ptr [edx], ecx 
005c2843  mov dword ptr [ebp - 0x3c], ecx 
005c2846  mov ecx, dword ptr [ebp - 0x38] 
005c2849  mov dword ptr [edx + 4], ecx 
005c284c  mov ecx, dword ptr [esi] 
005c284e  push 1 
005c2850  mov dword ptr [edx + 8], eax 
005c2853  mov dword ptr [ebp - 0x34], eax 
005c2856  mov eax, dword ptr [ebp - 0x30] 
005c2859  push 1 
005c285b  push esi 
005c285c  mov dword ptr [edx + 0xc], eax 
005c285f  call dword ptr [ecx + 0x2fc] 
005c2865  push eax 
005c2866  lea edx, [ebp - 0x2c] 
005c2869  push edx 
005c286a  call ebx 
005c286c  push eax 
005c286d  lea eax, [ebp - 0x4c] 
005c2870  push eax 
005c2871  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c2877  add esp, 0x20 
005c287a  push eax 
005c287b  call dword ptr [0x5ea4a0] __vbaI4Var
005c2881  lea edx, [ebp - 0x5c] 
005c2884  mov ecx, 0x5e0538 
005c2889  mov dword ptr [ebp - 0x54], eax 
005c288c  mov dword ptr [ebp - 0x5c], 3 
005c2893  call dword ptr [0x5ea2cc] __vbaVarMove
005c2899  lea ecx, [ebp - 0x2c] 
005c289c  call dword ptr [0x5ea514] __vbaFreeObj
005c28a2  lea ecx, [ebp - 0x4c] 
005c28a5  push ecx 
005c28a6  lea edx, [ebp - 0x3c] 
005c28a9  push edx 
005c28aa  push 2 
005c28ac  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c28b2  mov eax, dword ptr [esi] 
005c28b4  add esp, 0xc 
005c28b7  lea ecx, [ebp - 0x28] 
005c28ba  push ecx 
005c28bb  push esi 
005c28bc  call dword ptr [eax + 0x1c0] 
005c28c2  test eax, eax 
005c28c4  jge 0x5c28d8 
005c28c6  push 0x1c0 
005c28cb  push 0x40c990 
005c28d0  push esi 
005c28d1  push eax 
005c28d2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c28d8  mov edx, dword ptr [ebp - 0x28] 
005c28db  push edx 
005c28dc  push 0x40e250 
005c28e1  call dword ptr [0x5ea3bc] __vbaStrCmp
005c28e7  mov edi, eax 
005c28e9  neg edi 
005c28eb  sbb edi, edi 
005c28ed  inc edi 
005c28ee  lea ecx, [ebp - 0x28] 
005c28f1  neg edi 
005c28f3  call dword ptr [0x5ea510] __vbaFreeStr
005c28f9  test di, di 
005c28fc  je 0x5c2922 
005c28fe  mov eax, dword ptr [esi] 
005c2900  push 0x410274 
005c2905  push esi 
005c2906  call dword ptr [eax + 0x1c4] 
005c290c  test eax, eax 
005c290e  jge 0x5c2922 
005c2910  push 0x1c4 
005c2915  push 0x40c990 
005c291a  push esi 
005c291b  push eax 
005c291c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c2922  push 0x5c2959 
005c2927  jmp 0x5c294f 
005c2929  lea ecx, [ebp - 0x28] 
005c292c  call dword ptr [0x5ea510] __vbaFreeStr
005c2932  lea ecx, [ebp - 0x2c] 
005c2935  call dword ptr [0x5ea514] __vbaFreeObj
005c293b  lea ecx, [ebp - 0x4c] 
005c293e  push ecx 
005c293f  lea edx, [ebp - 0x3c] 
005c2942  push edx 
005c2943  push 2 
005c2945  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c294b  add esp, 0xc 
005c294e  ret  
005c294f  lea ecx, [ebp - 0x24] 
005c2952  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005c2958  ret  
005c2959  mov eax, dword ptr [ebp + 8] 
005c295c  mov ecx, dword ptr [eax] 
005c295e  push eax 
005c295f  call dword ptr [ecx + 8] 
005c2962  mov ecx, dword ptr [ebp - 0x14] 
005c2965  mov eax, dword ptr [ebp - 4] 
005c2968  pop edi 
005c2969  pop esi 
005c296a  mov dword ptr fs:[0], ecx 
005c2971  pop ebx 
005c2972  mov esp, ebp 
005c2974  pop ebp 
005c2975  ret 4 
005c2978  nop  
005c2979  nop  
005c297a  nop  
005c297b  nop  
005c297c  nop  
005c297d  nop  
005c297e  nop  
005c297f  nop  
