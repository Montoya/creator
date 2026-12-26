/* entity.dll | Viewer entity support
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 10001000  _DllEntryPoint@12  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 _DllEntryPoint_12(undefined4 param_1,int param_2)

{
  int iVar1;
  
                    /* 0x1000  2  _DllEntryPoint@12 */
  if (((param_2 == 1) || (param_2 == 2)) && (iVar1 = FUN_100024f0(param_1,param_2), iVar1 == 0)) {
    return 0;
  }
  _DAT_1000f7d0 = param_1;
  if (((param_2 == 0) || (param_2 == 3)) && (iVar1 = FUN_100024f0(param_1,param_2), iVar1 == 0)) {
    return 0;
  }
  return 1;
}

/* 10001075  APIEntryPoint  (analyzer) */
undefined2 * __cdecl APIEntryPoint(undefined4 param_1,undefined4 *param_2,short param_3)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
                    /* 0x1075  1  APIEntryPoint */
  if (param_3 == 0) {
    DAT_1000fd84 = param_2;
    puVar3 = &DAT_1000fda0;
    for (iVar2 = 0x232; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar3 = *param_2;
      param_2 = param_2 + 1;
      puVar3 = puVar3 + 1;
    }
    iVar2 = FUN_10002440();
    DAT_1000c030 = (short)iVar2;
    if (DAT_1000c030 != 0) {
      puVar3 = &DAT_1000fda0;
      puVar4 = DAT_1000fd84;
      for (iVar2 = 0x232; iVar2 != 0; iVar2 = iVar2 + -1) {
        *puVar4 = *puVar3;
        puVar3 = puVar3 + 1;
        puVar4 = puVar4 + 1;
      }
    }
  }
  else {
    uVar1 = FUN_10002471();
    DAT_1000c030 = (short)uVar1;
    puVar3 = &DAT_1000fda0;
    puVar4 = DAT_1000fd84;
    for (iVar2 = 0x232; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar4 = *puVar3;
      puVar3 = puVar3 + 1;
      puVar4 = puVar4 + 1;
    }
  }
  return &DAT_1000c030;
}

/* 100010ed  FUN_100010ed  (analyzer) */
void __cdecl FUN_100010ed(undefined4 param_1,undefined4 param_2)

{
  (*(code *)*DAT_1000fd84)(param_1,param_2);
  return;
}

/* 10001105  FUN_10001105  (analyzer) */
void __cdecl FUN_10001105(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 4))(param_1);
  return;
}

/* 1000111a  FUN_1000111a  (analyzer) */
void __cdecl FUN_1000111a(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 8))(param_1);
  return;
}

/* 1000112f  FUN_1000112f  (analyzer) */
void __cdecl FUN_1000112f(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xc))(param_1);
  return;
}

/* 10001144  FUN_10001144  (analyzer) */
void __cdecl FUN_10001144(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x10))(param_1,param_2,param_3);
  return;
}

/* 10001160  FUN_10001160  (analyzer) */
void __cdecl
FUN_10001160(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x14))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001184  FUN_10001184  (analyzer) */
void __cdecl
FUN_10001184(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x18))(param_1,param_2,param_3,param_4);
  return;
}

/* 100011a8  FUN_100011a8  (analyzer) */
void __cdecl FUN_100011a8(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x1c))(param_1,param_2,param_3);
  return;
}

/* 100011c5  FUN_100011c5  (analyzer) */
void __cdecl FUN_100011c5(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x20))(param_1,param_2,param_3);
  return;
}

/* 100011e2  FUN_100011e2  (analyzer) */
void FUN_100011e2(void)

{
  (**(code **)(DAT_1000fd84 + 0x24))();
  return;
}

/* 100011ef  FUN_100011ef  (analyzer) */
void __cdecl FUN_100011ef(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x28))(param_1);
  return;
}

/* 10001204  FUN_10001204  (analyzer) */
void FUN_10001204(void)

{
  (**(code **)(DAT_1000fd84 + 0x2c))();
  return;
}

/* 10001211  FUN_10001211  (analyzer) */
void FUN_10001211(void)

{
  (**(code **)(DAT_1000fd84 + 0x30))();
  return;
}

/* 1000121e  FUN_1000121e  (analyzer) */
void FUN_1000121e(void)

{
  (**(code **)(DAT_1000fd84 + 0x34))();
  return;
}

/* 1000122b  FUN_1000122b  (analyzer) */
void __cdecl FUN_1000122b(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x38))(param_1);
  return;
}

/* 10001240  FUN_10001240  (analyzer) */
void __cdecl
FUN_10001240(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_1000fd84 + 0x3c))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001269  FUN_10001269  (analyzer) */
void __cdecl FUN_10001269(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x40))(param_1);
  return;
}

/* 1000127f  FUN_1000127f  (analyzer) */
void __fastcall
FUN_1000127f(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5,undefined1 param_6,undefined2 param_7,undefined2 param_8,
            undefined2 param_9,undefined1 param_10,undefined4 param_11)

{
  undefined4 uVar1;
  undefined2 uVar3;
  undefined4 uVar2;
  
  uVar3 = (undefined2)((uint)param_2 >> 0x10);
  uVar2 = CONCAT22(uVar3,param_9);
  uVar1 = CONCAT22((short)((uint)param_11 >> 0x10),param_8);
  (**(code **)(DAT_1000fd84 + 0x44))
            (CONCAT22(uVar3,param_3),param_4,CONCAT31((int3)((uint)uVar1 >> 8),param_5),
             CONCAT31((int3)((uint)uVar2 >> 8),param_6),param_7,uVar1,uVar2,param_10,param_11);
  return;
}

/* 100012b8  FUN_100012b8  (analyzer) */
void __cdecl FUN_100012b8(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x48))(param_1);
  return;
}

/* 100012cd  FUN_100012cd  (analyzer) */
void FUN_100012cd(void)

{
  (**(code **)(DAT_1000fd84 + 0x4c))();
  return;
}

/* 100012da  FUN_100012da  (analyzer) */
void __cdecl FUN_100012da(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x50))(param_1);
  return;
}

/* 100012ef  FUN_100012ef  (analyzer) */
void __cdecl FUN_100012ef(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x54))(param_1);
  return;
}

/* 10001304  FUN_10001304  (analyzer) */
void __cdecl FUN_10001304(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x58))(param_1,param_2);
  return;
}

/* 1000131e  FUN_1000131e  (analyzer) */
void __cdecl FUN_1000131e(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x5c))(param_1,param_2);
  return;
}

/* 10001338  FUN_10001338  (analyzer) */
void __cdecl FUN_10001338(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x60))(param_1,param_2);
  return;
}

/* 10001352  PopSclInteger  (inferred) */
int __cdecl PopSclInteger(ushort kind)

{
  int iVar1;
  
  iVar1 = (**(code **)(DAT_1000fd84 + 100))(kind);
  return iVar1;
}

/* 10001368  FUN_10001368  (analyzer) */
void __cdecl FUN_10001368(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x68))(param_1);
  return;
}

/* 1000137e  FUN_1000137e  (analyzer) */
void __cdecl FUN_1000137e(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x6c))(param_1,param_2,param_3);
  return;
}

/* 1000139a  FUN_1000139a  (analyzer) */
void __cdecl FUN_1000139a(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x70))(param_1,param_2,param_3);
  return;
}

/* 100013b6  FUN_100013b6  (analyzer) */
void __cdecl FUN_100013b6(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x74))(param_1);
  return;
}

/* 100013cb  FUN_100013cb  (analyzer) */
void __cdecl FUN_100013cb(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x78))(param_1,param_2,param_3);
  return;
}

/* 100013e8  FUN_100013e8  (analyzer) */
void __cdecl
FUN_100013e8(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x7c))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001409  FUN_10001409  (analyzer) */
void __cdecl FUN_10001409(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x80))(param_1,param_2,param_3);
  return;
}

/* 10001428  FUN_10001428  (analyzer) */
void __cdecl
FUN_10001428(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_1000fd84 + 0x84))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001450  FUN_10001450  (analyzer) */
void __cdecl
FUN_10001450(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_1000fd84 + 0x88))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001478  FUN_10001478  (analyzer) */
void __cdecl FUN_10001478(undefined4 param_1,undefined2 param_2,undefined1 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x8c))(param_1,param_2,param_3);
  return;
}

/* 10001498  FUN_10001498  (analyzer) */
void __cdecl FUN_10001498(undefined4 param_1,undefined4 param_2,undefined1 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x90))(param_1,param_2,param_3);
  return;
}

/* 100014b7  FUN_100014b7  (analyzer) */
void __cdecl FUN_100014b7(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x94))(param_1,param_2);
  return;
}

/* 100014d3  FUN_100014d3  (analyzer) */
void __cdecl FUN_100014d3(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x98))(param_1,param_2,param_3);
  return;
}

/* 100014f3  FUN_100014f3  (analyzer) */
void __cdecl FUN_100014f3(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x9c))(param_1,param_2,param_3);
  return;
}

/* 10001513  FUN_10001513  (analyzer) */
void __cdecl FUN_10001513(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0xa0))(param_1,param_2,param_3);
  return;
}

/* 10001533  FUN_10001533  (analyzer) */
void __cdecl
FUN_10001533(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined1 param_4)

{
  (**(code **)(DAT_1000fd84 + 0xa4))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001558  FUN_10001558  (analyzer) */
void __cdecl FUN_10001558(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0xa8))(param_1,param_2);
  return;
}

/* 10001574  FUN_10001574  (analyzer) */
void __cdecl FUN_10001574(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0xac))(param_1,param_2);
  return;
}

/* 10001590  FUN_10001590  (analyzer) */
void __cdecl FUN_10001590(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0xb0))(param_1,param_2);
  return;
}

/* 100015ac  FUN_100015ac  (analyzer) */
void __cdecl
FUN_100015ac(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x69c))(param_1,param_2,param_3,param_4);
  return;
}

/* 100015d1  FUN_100015d1  (analyzer) */
void __cdecl FUN_100015d1(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xb4))(param_1);
  return;
}

/* 100015e9  FUN_100015e9  (analyzer) */
void __cdecl FUN_100015e9(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xb8))(param_1);
  return;
}

/* 10001602  FUN_10001602  (analyzer) */
void __cdecl FUN_10001602(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xbc))(param_1);
  return;
}

/* 1000161b  FUN_1000161b  (analyzer) */
void __cdecl FUN_1000161b(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0xc0))(param_1,param_2);
  return;
}

/* 10001637  FUN_10001637  (analyzer) */
void __cdecl
FUN_10001637(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_1000fd84 + 0xc4))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000165e  FUN_1000165e  (analyzer) */
void __cdecl
FUN_1000165e(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4,
            undefined1 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  (**(code **)(DAT_1000fd84 + 200))(param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8)
  ;
  return;
}

/* 10001693  FUN_10001693  (analyzer) */
void __cdecl
FUN_10001693(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 0xcc))(param_1,param_2,param_3,param_4);
  return;
}

/* 100016b7  FUN_100016b7  (analyzer) */
void __cdecl
FUN_100016b7(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  (**(code **)(DAT_1000fd84 + 0xd0))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 100016e1  FUN_100016e1  (analyzer) */
void __cdecl FUN_100016e1(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xd4))(param_1);
  return;
}

/* 100016fa  FUN_100016fa  (analyzer) */
void __cdecl
FUN_100016fa(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 0xd8))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000171f  FUN_1000171f  (analyzer) */
void __cdecl FUN_1000171f(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xdc))(param_1);
  return;
}

/* 10001738  FUN_10001738  (analyzer) */
undefined4 FUN_10001738(void)

{
  undefined4 in_stack_00000004;
  
  return CONCAT22((short)((uint)in_stack_00000004 >> 0x10),0xffff);
}

/* 1000175d  FUN_1000175d  (analyzer) */
undefined4 FUN_1000175d(void)

{
  undefined4 in_stack_00000004;
  
  return CONCAT22((short)((uint)in_stack_00000004 >> 0x10),0xffff);
}

/* 10001788  FUN_10001788  (analyzer) */
void __cdecl FUN_10001788(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xe8))(param_1);
  return;
}

/* 100017a0  FUN_100017a0  (analyzer) */
void __cdecl FUN_100017a0(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xec))(param_1);
  return;
}

/* 100017b8  FUN_100017b8  (analyzer) */
void __cdecl FUN_100017b8(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xf0))(param_1);
  return;
}

/* 100017d0  FUN_100017d0  (analyzer) */
void __cdecl FUN_100017d0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x698))(param_1,param_2,param_3);
  return;
}

/* 100017f1  FUN_100017f1  (analyzer) */
void __cdecl FUN_100017f1(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xf4))(param_1);
  return;
}

/* 10001809  FUN_10001809  (analyzer) */
void __cdecl FUN_10001809(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xf8))(param_1);
  return;
}

/* 10001821  FUN_10001821  (analyzer) */
void __cdecl FUN_10001821(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0xfc))(param_1);
  return;
}

/* 10001839  FUN_10001839  (analyzer) */
void __cdecl FUN_10001839(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x100))(param_1,param_2,param_3);
  return;
}

/* 1000185a  FUN_1000185a  (analyzer) */
void __cdecl
FUN_1000185a(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x104))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000187e  FUN_1000187e  (analyzer) */
void __cdecl
FUN_1000187e(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  (**(code **)(DAT_1000fd84 + 0x108))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 100018a6  FUN_100018a6  (analyzer) */
void __cdecl
FUN_100018a6(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5,undefined4 param_6)

{
  (**(code **)(DAT_1000fd84 + 0x10c))(param_1,param_2,param_3,param_4,param_5,param_6);
  return;
}

/* 100018d1  FUN_100018d1  (analyzer) */
void FUN_100018d1(void)

{
  (**(code **)(DAT_1000fd84 + 0x110))();
  return;
}

/* 100018e1  FUN_100018e1  (analyzer) */
void __cdecl FUN_100018e1(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x114))(param_1,param_2);
  return;
}

/* 100018fe  FUN_100018fe  (analyzer) */
void __cdecl FUN_100018fe(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x118))(param_1);
  return;
}

/* 10001916  FUN_10001916  (analyzer) */
void __cdecl FUN_10001916(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x11c))(param_1);
  return;
}

/* 1000192e  FUN_1000192e  (analyzer) */
void FUN_1000192e(void)

{
  (**(code **)(DAT_1000fd84 + 0x120))();
  return;
}

/* 1000193e  FUN_1000193e  (analyzer) */
void FUN_1000193e(void)

{
  (**(code **)(DAT_1000fd84 + 0x124))();
  return;
}

/* 1000194e  FUN_1000194e  (analyzer) */
void __cdecl FUN_1000194e(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x128))(param_1);
  return;
}

/* 10001967  FUN_10001967  (analyzer) */
void __cdecl FUN_10001967(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 300))(param_1,param_2);
  return;
}

/* 10001985  RegisterSclExtension  (inferred) */
short __cdecl RegisterSclExtension(byte *descriptor,void *handler)

{
  short sVar1;
  
  sVar1 = (**(code **)(DAT_1000fd84 + 0x130))(descriptor,handler);
  return sVar1;
}

/* 100019a1  FUN_100019a1  (analyzer) */
void __cdecl FUN_100019a1(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x134))(param_1);
  return;
}

/* 100019ba  FUN_100019ba  (analyzer) */
void __cdecl FUN_100019ba(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x2c4))(param_1);
  return;
}

/* 100019d3  FUN_100019d3  (analyzer) */
void __cdecl FUN_100019d3(undefined1 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x50c))(param_1);
  return;
}

/* 100019eb  FUN_100019eb  (analyzer) */
void __cdecl FUN_100019eb(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x510))(param_1);
  return;
}

/* 10001a03  FUN_10001a03  (analyzer) */
void __cdecl
FUN_10001a03(undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined1 param_4,
            undefined2 param_5)

{
  (**(code **)(DAT_1000fd84 + 0x514))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001a2e  FUN_10001a2e  (analyzer) */
void __cdecl
FUN_10001a2e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5,undefined1 param_6)

{
  (**(code **)(DAT_1000fd84 + 0x518))(param_1,param_2,param_3,param_4,param_5,param_6);
  return;
}

/* 10001a5d  FUN_10001a5d  (analyzer) */
void __fastcall
FUN_10001a5d(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5,undefined1 param_6,undefined2 param_7,undefined2 param_8,
            undefined2 param_9,undefined1 param_10,undefined4 param_11)

{
  undefined4 uVar1;
  undefined2 uVar3;
  undefined4 uVar2;
  
  uVar3 = (undefined2)((uint)param_2 >> 0x10);
  uVar2 = CONCAT22(uVar3,param_9);
  uVar1 = CONCAT22((short)((uint)param_11 >> 0x10),param_8);
  (**(code **)(DAT_1000fd84 + 0x51c))
            (CONCAT22(uVar3,param_3),param_4,CONCAT31((int3)((uint)uVar1 >> 8),param_5),
             CONCAT31((int3)((uint)uVar2 >> 8),param_6),param_7,uVar1,uVar2,param_10,param_11);
  return;
}

/* 10001a99  FUN_10001a99  (analyzer) */
void __cdecl
FUN_10001a99(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4,
            undefined2 param_5)

{
  (**(code **)(DAT_1000fd84 + 0x520))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001ac3  FUN_10001ac3  (analyzer) */
void __cdecl FUN_10001ac3(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x524))(param_1);
  return;
}

/* 10001adb  FUN_10001adb  (analyzer) */
void FUN_10001adb(void)

{
  (**(code **)(DAT_1000fd84 + 0x528))();
  return;
}

/* 10001aeb  FUN_10001aeb  (analyzer) */
void FUN_10001aeb(void)

{
  (**(code **)(DAT_1000fd84 + 0x52c))();
  return;
}

/* 10001afb  FUN_10001afb  (analyzer) */
void FUN_10001afb(void)

{
  (**(code **)(DAT_1000fd84 + 0x530))();
  return;
}

/* 10001b0b  FUN_10001b0b  (analyzer) */
void FUN_10001b0b(void)

{
  (**(code **)(DAT_1000fd84 + 0x534))();
  return;
}

/* 10001b1b  FUN_10001b1b  (analyzer) */
void FUN_10001b1b(void)

{
  (**(code **)(DAT_1000fd84 + 0x538))();
  return;
}

/* 10001b2b  FUN_10001b2b  (analyzer) */
void FUN_10001b2b(void)

{
  (**(code **)(DAT_1000fd84 + 0x53c))();
  return;
}

/* 10001b3b  FUN_10001b3b  (analyzer) */
void FUN_10001b3b(void)

{
  (**(code **)(DAT_1000fd84 + 0x540))();
  return;
}

/* 10001b4b  FUN_10001b4b  (analyzer) */
void FUN_10001b4b(void)

{
  (**(code **)(DAT_1000fd84 + 0x544))();
  return;
}

/* 10001b5b  FUN_10001b5b  (analyzer) */
void FUN_10001b5b(void)

{
  (**(code **)(DAT_1000fd84 + 0x548))();
  return;
}

/* 10001b6b  FUN_10001b6b  (analyzer) */
void FUN_10001b6b(void)

{
  (**(code **)(DAT_1000fd84 + 0x54c))();
  return;
}

/* 10001b7b  FUN_10001b7b  (analyzer) */
void FUN_10001b7b(void)

{
  (**(code **)(DAT_1000fd84 + 0x550))();
  return;
}

/* 10001b8b  FUN_10001b8b  (analyzer) */
void FUN_10001b8b(void)

{
  (**(code **)(DAT_1000fd84 + 0x554))();
  return;
}

/* 10001b9b  FUN_10001b9b  (analyzer) */
void FUN_10001b9b(void)

{
  (**(code **)(DAT_1000fd84 + 0x558))();
  return;
}

/* 10001bab  FUN_10001bab  (analyzer) */
void FUN_10001bab(void)

{
  (**(code **)(DAT_1000fd84 + 0x55c))();
  return;
}

/* 10001bbb  FUN_10001bbb  (analyzer) */
void FUN_10001bbb(void)

{
  (**(code **)(DAT_1000fd84 + 0x560))();
  return;
}

/* 10001bcb  FUN_10001bcb  (analyzer) */
void FUN_10001bcb(void)

{
  (**(code **)(DAT_1000fd84 + 0x564))();
  return;
}

/* 10001bdb  FUN_10001bdb  (analyzer) */
void FUN_10001bdb(void)

{
  (**(code **)(DAT_1000fd84 + 0x568))();
  return;
}

/* 10001beb  FUN_10001beb  (analyzer) */
void FUN_10001beb(void)

{
  (**(code **)(DAT_1000fd84 + 0x56c))();
  return;
}

/* 10001bfb  FUN_10001bfb  (analyzer) */
void FUN_10001bfb(void)

{
  (**(code **)(DAT_1000fd84 + 0x570))();
  return;
}

/* 10001c0b  FUN_10001c0b  (analyzer) */
void FUN_10001c0b(void)

{
  (**(code **)(DAT_1000fd84 + 0x574))();
  return;
}

/* 10001c1b  FUN_10001c1b  (analyzer) */
void FUN_10001c1b(void)

{
  (**(code **)(DAT_1000fd84 + 0x578))();
  return;
}

/* 10001c2b  FUN_10001c2b  (analyzer) */
void __cdecl FUN_10001c2b(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x57c))(param_1);
  return;
}

/* 10001c44  FUN_10001c44  (analyzer) */
void FUN_10001c44(void)

{
  (**(code **)(DAT_1000fd84 + 0x580))();
  return;
}

/* 10001c54  FUN_10001c54  (analyzer) */
void FUN_10001c54(void)

{
  (**(code **)(DAT_1000fd84 + 0x584))();
  return;
}

/* 10001c64  FUN_10001c64  (analyzer) */
void FUN_10001c64(void)

{
  (**(code **)(DAT_1000fd84 + 0x588))();
  return;
}

/* 10001c74  FUN_10001c74  (analyzer) */
void FUN_10001c74(void)

{
  (**(code **)(DAT_1000fd84 + 0x58c))();
  return;
}

/* 10001c84  FUN_10001c84  (analyzer) */
void __cdecl FUN_10001c84(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x590))(param_1,param_2);
  return;
}

/* 10001ca2  FUN_10001ca2  (analyzer) */
void __cdecl FUN_10001ca2(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x594))(param_1,param_2);
  return;
}

/* 10001cc0  FUN_10001cc0  (analyzer) */
void __cdecl FUN_10001cc0(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x598))(param_1,param_2,param_3);
  return;
}

/* 10001ce1  FUN_10001ce1  (analyzer) */
void __cdecl FUN_10001ce1(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x59c))(param_1);
  return;
}

/* 10001cf9  FUN_10001cf9  (analyzer) */
void FUN_10001cf9(void)

{
  (**(code **)(DAT_1000fd84 + 0x5a0))();
  return;
}

/* 10001d09  FUN_10001d09  (analyzer) */
void __cdecl FUN_10001d09(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x5a4))(param_1,param_2);
  return;
}

/* 10001d26  FUN_10001d26  (analyzer) */
void __cdecl FUN_10001d26(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x5fc))(param_1,param_2);
  return;
}

/* 10001d43  FUN_10001d43  (analyzer) */
void __cdecl FUN_10001d43(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x600))(param_1,param_2,param_3);
  return;
}

/* 10001d64  FUN_10001d64  (analyzer) */
void __cdecl
FUN_10001d64(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x604))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001d8b  FUN_10001d8b  (analyzer) */
void __cdecl FUN_10001d8b(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x614))(param_1,param_2);
  return;
}

/* 10001da8  FUN_10001da8  (analyzer) */
void __cdecl FUN_10001da8(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x618))(param_1);
  return;
}

/* 10001dc1  FUN_10001dc1  (analyzer) */
void __cdecl FUN_10001dc1(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x61c))(param_1,param_2,param_3);
  return;
}

/* 10001de1  FUN_10001de1  (analyzer) */
void __cdecl FUN_10001de1(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x620))(param_1);
  return;
}

/* 10001dfa  FUN_10001dfa  (analyzer) */
void __cdecl FUN_10001dfa(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x624))(param_1,param_2,param_3);
  return;
}

/* 10001e1a  FUN_10001e1a  (analyzer) */
void __cdecl FUN_10001e1a(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x628))(param_1);
  return;
}

/* 10001e33  FUN_10001e33  (analyzer) */
void __cdecl FUN_10001e33(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x62c))(param_1,param_2);
  return;
}

/* 10001e50  FUN_10001e50  (analyzer) */
void __cdecl FUN_10001e50(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x630))(param_1);
  return;
}

/* 10001e69  FUN_10001e69  (analyzer) */
void __cdecl FUN_10001e69(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x634))(param_1,param_2,param_3);
  return;
}

/* 10001e8a  FUN_10001e8a  (analyzer) */
void __cdecl FUN_10001e8a(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x638))(param_1,param_2);
  return;
}

/* 10001ea8  FUN_10001ea8  (analyzer) */
void __cdecl FUN_10001ea8(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x63c))(param_1,param_2,param_3);
  return;
}

/* 10001ec9  FUN_10001ec9  (analyzer) */
void __cdecl FUN_10001ec9(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x640))(param_1,param_2);
  return;
}

/* 10001ee7  FUN_10001ee7  (analyzer) */
void __cdecl FUN_10001ee7(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x644))(param_1,param_2,param_3);
  return;
}

/* 10001f07  FUN_10001f07  (analyzer) */
void __cdecl FUN_10001f07(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x648))(param_1);
  return;
}

/* 10001f20  FUN_10001f20  (analyzer) */
void __cdecl FUN_10001f20(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x64c))(param_1,param_2);
  return;
}

/* 10001f3c  FUN_10001f3c  (analyzer) */
void __cdecl FUN_10001f3c(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x650))(param_1);
  return;
}

/* 10001f54  FUN_10001f54  (analyzer) */
void __cdecl FUN_10001f54(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_1000fd84 + 0x654))(param_1,param_2,param_3);
  return;
}

/* 10001f74  FUN_10001f74  (analyzer) */
void __cdecl FUN_10001f74(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x658))(param_1);
  return;
}

/* 10001f8d  FUN_10001f8d  (analyzer) */
void __cdecl FUN_10001f8d(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x65c))(param_1);
  return;
}

/* 10001fa6  FUN_10001fa6  (analyzer) */
void __cdecl FUN_10001fa6(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x660))(param_1,param_2);
  return;
}

/* 10001fc3  FUN_10001fc3  (analyzer) */
void __cdecl FUN_10001fc3(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x668))(**(undefined2 **)(DAT_1000fd84 + 0x664),param_1);
  return;
}

/* 10001feb  FUN_10001feb  (analyzer) */
void __cdecl FUN_10001feb(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x66c))(param_1);
  return;
}

/* 10002003  FUN_10002003  (analyzer) */
undefined4 FUN_10002003(void)

{
  undefined4 uVar1;
  
  uVar1 = (**(code **)(DAT_1000fd84 + 0x68c))();
  return uVar1;
}

/* 10002026  FUN_10002026  (analyzer) */
void __cdecl
FUN_10002026(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x690))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000204b  FUN_1000204b  (analyzer) */
void __cdecl FUN_1000204b(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x6ac))(param_1);
  return;
}

/* 10002063  FUN_10002063  (analyzer) */
void FUN_10002063(void)

{
  (**(code **)(DAT_1000fd84 + 0x6b0))();
  return;
}

/* 10002073  FUN_10002073  (analyzer) */
void __cdecl FUN_10002073(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x6b4))(param_1);
  return;
}

/* 1000208b  FUN_1000208b  (analyzer) */
void FUN_1000208b(void)

{
  (**(code **)(DAT_1000fd84 + 0x6b8))();
  return;
}

/* 1000209b  FUN_1000209b  (analyzer) */
void FUN_1000209b(void)

{
  (**(code **)(DAT_1000fd84 + 0x6bc))();
  return;
}

/* 100020ab  FUN_100020ab  (analyzer) */
void FUN_100020ab(void)

{
  (**(code **)(DAT_1000fd84 + 0x6c0))();
  return;
}

/* 100020bb  FUN_100020bb  (analyzer) */
void FUN_100020bb(void)

{
  (**(code **)(DAT_1000fd84 + 0x6c4))();
  return;
}

/* 100020cb  FUN_100020cb  (analyzer) */
void FUN_100020cb(void)

{
  (**(code **)(DAT_1000fd84 + 0x6c8))();
  return;
}

/* 100020db  FUN_100020db  (analyzer) */
void __cdecl FUN_100020db(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x6cc))(param_1,param_2);
  return;
}

/* 100020f7  FUN_100020f7  (analyzer) */
void __cdecl FUN_100020f7(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x6d0))(param_1,param_2);
  return;
}

/* 10002113  FUN_10002113  (analyzer) */
void __cdecl FUN_10002113(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x6d4))(param_1);
  return;
}

/* 1000212b  FUN_1000212b  (analyzer) */
void __cdecl
FUN_1000212b(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x6d8))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000214f  FUN_1000214f  (analyzer) */
void __cdecl FUN_1000214f(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x6dc))(param_1);
  return;
}

/* 10002167  FUN_10002167  (analyzer) */
void __cdecl FUN_10002167(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x6e0))(param_1);
  return;
}

/* 1000217f  FUN_1000217f  (analyzer) */
void __cdecl
FUN_1000217f(undefined1 param_1,undefined1 param_2,undefined1 param_3,undefined1 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x6e4))(param_1,param_2,param_3,param_4);
  return;
}

/* 100021a3  FUN_100021a3  (analyzer) */
void __cdecl FUN_100021a3(undefined2 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x6e8))(param_1);
  return;
}

/* 100021bc  FUN_100021bc  (analyzer) */
void __cdecl FUN_100021bc(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x6ec))(param_1);
  return;
}

/* 100021d4  FUN_100021d4  (analyzer) */
void FUN_100021d4(void)

{
  (**(code **)(DAT_1000fd84 + 0x6f0))();
  return;
}

/* 100021e4  FUN_100021e4  (analyzer) */
void __cdecl FUN_100021e4(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x6f4))(param_1);
  return;
}

/* 100021fc  FUN_100021fc  (analyzer) */
void FUN_100021fc(void)

{
  (**(code **)(DAT_1000fd84 + 0x6f8))();
  return;
}

/* 1000220c  FUN_1000220c  (analyzer) */
void __cdecl FUN_1000220c(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x6fc))(param_1);
  return;
}

/* 10002224  FUN_10002224  (analyzer) */
void __cdecl FUN_10002224(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x700))(param_1);
  return;
}

/* 1000223c  FUN_1000223c  (analyzer) */
void __cdecl FUN_1000223c(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1000fd84 + 0x704))(param_1,param_2);
  return;
}

/* 10002258  FUN_10002258  (analyzer) */
void __cdecl
FUN_10002258(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x7c8))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000227d  FUN_1000227d  (analyzer) */
void __cdecl FUN_1000227d(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x7cc))(param_1);
  return;
}

/* 10002295  FUN_10002295  (analyzer) */
void __cdecl
FUN_10002295(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 2000))(param_1,param_2,param_3,param_4);
  return;
}

/* 100022b9  FUN_100022b9  (analyzer) */
void __cdecl
FUN_100022b9(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1000fd84 + 0x7d4))(param_1,param_2,param_3,param_4);
  return;
}

/* 100022dd  FUN_100022dd  (analyzer) */
void __cdecl FUN_100022dd(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x7d8))(param_1);
  return;
}

/* 100022f5  FUN_100022f5  (analyzer) */
void __cdecl FUN_100022f5(undefined4 param_1)

{
  (**(code **)(DAT_1000fd84 + 0x7dc))(param_1);
  return;
}

/* 1000230d  FUN_1000230d  (analyzer) */
void __cdecl FUN_1000230d(undefined4 param_1)

{
  (*DAT_1000fed8)(param_1);
  return;
}

/* 1000231f  FUN_1000231f  (analyzer) */
void __cdecl FUN_1000231f(undefined4 param_1)

{
  (*DAT_1000fedc)(param_1);
  return;
}

/* 10002331  FUN_10002331  (analyzer) */
void __cdecl FUN_10002331(undefined4 param_1)

{
  (*DAT_1000fee0)(param_1);
  return;
}

/* 10002343  FUN_10002343  (analyzer) */
void __cdecl FUN_10002343(undefined4 param_1)

{
  (*DAT_1000fee4)(param_1);
  return;
}

/* 10002355  FUN_10002355  (analyzer) */
void __cdecl FUN_10002355(undefined4 param_1)

{
  (*DAT_1000fee8)(param_1);
  return;
}

/* 10002367  FUN_10002367  (analyzer) */
void FUN_10002367(void)

{
  (*DAT_1000feec)();
  return;
}

/* 10002372  FUN_10002372  (analyzer) */
void FUN_10002372(void)

{
  (*DAT_1000fef0)();
  return;
}

/* 1000237d  FUN_1000237d  (analyzer) */
void FUN_1000237d(void)

{
  (*DAT_1000fef4)();
  return;
}

/* 10002388  FUN_10002388  (analyzer) */
void FUN_10002388(void)

{
  (*DAT_1000fef8)();
  return;
}

/* 10002393  FUN_10002393  (analyzer) */
void FUN_10002393(void)

{
  (*DAT_1000fefc)();
  return;
}

/* 1000239e  FUN_1000239e  (analyzer) */
void FUN_1000239e(void)

{
  (*DAT_1000ff00)();
  return;
}

/* 100023a9  FUN_100023a9  (analyzer) */
void FUN_100023a9(void)

{
  (*DAT_1000ff04)();
  return;
}

/* 100023b4  FUN_100023b4  (analyzer) */
void FUN_100023b4(void)

{
  (*DAT_1000ff08)();
  return;
}

/* 100023bf  FUN_100023bf  (analyzer) */
void FUN_100023bf(void)

{
  (*DAT_1000ff0c)();
  return;
}

/* 100023ca  FUN_100023ca  (analyzer) */
void FUN_100023ca(void)

{
  (*DAT_1000ff10)();
  return;
}

/* 100023d5  FUN_100023d5  (analyzer) */
void FUN_100023d5(void)

{
  (*DAT_1000ff14)();
  return;
}

/* 100023e0  FUN_100023e0  (analyzer) */
void FUN_100023e0(void)

{
  (*DAT_1000ff18)();
  return;
}

/* 100023eb  FUN_100023eb  (analyzer) */
void FUN_100023eb(void)

{
  (*DAT_1000ff1c)();
  return;
}

/* 100023f6  FUN_100023f6  (analyzer) */
void FUN_100023f6(void)

{
  (*DAT_1000ff20)();
  return;
}

/* 10002401  FUN_10002401  (analyzer) */
void FUN_10002401(void)

{
  (*DAT_1000ff24)();
  return;
}

/* 1000240c  FUN_1000240c  (analyzer) */
void FUN_1000240c(void)

{
  (*DAT_1000ff28)();
  return;
}

/* 10002417  FUN_10002417  (analyzer) */
void FUN_10002417(void)

{
  (*DAT_1000ff2c)();
  return;
}

/* 10002422  FUN_10002422  (analyzer) */
void FUN_10002422(void)

{
  (*DAT_1000ff30)();
  return;
}

/* 1000242d  FUN_1000242d  (analyzer) */
void __cdecl FUN_1000242d(undefined2 param_1)

{
  (*DAT_10010664)(param_1);
  return;
}

/* 10002440  FUN_10002440  (analyzer) */
int FUN_10002440(void)

{
  int iVar1;
  
  DAT_1000f7d4 = RegisterSclExtension((byte *)s_gesture_1000c050,gesture);
  if (DAT_1000f7d4 < 0) {
    iVar1 = CONCAT22(DAT_1000f7d4 >> 0xf,0xffff);
  }
  else {
    iVar1 = (uint)(ushort)(DAT_1000f7d4 >> 0xf) << 0x10;
  }
  return iVar1;
}

/* 10002471  FUN_10002471  (analyzer) */
uint FUN_10002471(void)

{
  uint uVar1;
  
  uVar1 = FUN_100019a1(DAT_1000f7d4);
  return uVar1 & 0xffff0000;
}

/* 10002488  gesture  (SCL registration) */
void gesture(void)

{
  int iVar1;
  int local_c;
  
  local_c = -1;
  iVar1 = PopSclInteger(1);
  if ((short)iVar1 != 0) {
    iVar1 = FUN_1000242d((short)iVar1);
    if ((iVar1 != 0) && (local_c = *(int *)(iVar1 + 0x48), local_c != -1)) {
      *(undefined4 *)(iVar1 + 0x48) = 0xffffffff;
    }
  }
  FUN_10001304(0,local_c);
  return;
}

/* 100024f0  FUN_100024f0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_100024f0(undefined4 param_1,int param_2)

{
  int iVar1;
  
  if (param_2 != 1) {
    if (param_2 != 0) {
      if (param_2 == 3) {
        FUN_10002950((undefined *)0x0);
      }
      return 1;
    }
    if (DAT_1000f7d8 < 1) {
      return 0;
    }
    DAT_1000f7d8 = DAT_1000f7d8 + -1;
    if (DAT_1000f830 == 0) {
      FUN_10002710();
    }
    FUN_10002c10();
    FUN_10002880();
    FUN_100036c0();
    return 1;
  }
  DAT_1000f7f8 = GetVersion();
  iVar1 = FUN_10003680();
  if (iVar1 == 0) {
    return 0;
  }
  _DAT_1000f804 = DAT_1000f7f8 >> 8 & 0xff;
  _DAT_1000f800 = DAT_1000f7f8 & 0xff;
  _DAT_1000f7fc = _DAT_1000f800 * 0x100 + _DAT_1000f804;
  DAT_1000f7f8 = DAT_1000f7f8 >> 0x10;
  iVar1 = FUN_10002820();
  if (iVar1 == 0) {
    FUN_100036c0();
    return 0;
  }
  DAT_100117ac = GetCommandLineA();
  DAT_1000f7dc = FUN_10003520();
  if ((DAT_100117ac == (LPSTR)0x0) || (DAT_1000f7dc == (LPSTR)0x0)) {
    FUN_10002880();
    FUN_100036c0();
    return 0;
  }
  FUN_10002a00();
  FUN_10003510();
  FUN_10002d60();
  FUN_10002c70();
  FUN_100026c0();
  DAT_1000f7d8 = DAT_1000f7d8 + 1;
  return 1;
}

/* 10002610  __amsg_exit  (analyzer) */
/* Library Function - Single Match
    __amsg_exit
   
   Library: Visual Studio 1998 Release */

void __cdecl __amsg_exit(int param_1)

{
  if ((DAT_1000f7e4 == 1) || ((DAT_1000f7e4 == 0 && (DAT_1000f7e8 == 1)))) {
    FUN_10003700();
  }
  FUN_10003740((undefined *)param_1);
  (*(code *)PTR___exit_1000c06c)(0xff);
  return;
}

/* 10002650  FUN_10002650  (function table) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10002650(void)

{
  FUN_10002680();
  _DAT_1000f7f0 = FUN_10003990();
  __setdefaultprecision();
  return;
}

/* 10002670  FUN_10002670  (function table) */
void FUN_10002670(void)

{
  return;
}

/* 10002680  FUN_10002680  (analyzer) */
void FUN_10002680(void)

{
  PTR___fptrap_1000c244 = FUN_10003a20;
  PTR___fptrap_1000c240 = FUN_10003e80;
  PTR___fptrap_1000c248 = FUN_10003ab0;
  PTR___fptrap_1000c24c = FUN_100039c0;
  PTR___fptrap_1000c250 = FUN_10003a90;
  PTR___fptrap_1000c254 = FUN_10003e80;
  return;
}

/* 100026c0  FUN_100026c0  (analyzer) */
void FUN_100026c0(void)

{
  if (PTR_FUN_1000c078 != (undefined *)0x0) {
    (*(code *)PTR_FUN_1000c078)();
  }
  FUN_10002800((undefined4 *)&DAT_1000c008,(undefined4 *)&DAT_1000c010);
  FUN_10002800((undefined4 *)&DAT_1000c000,(undefined4 *)&DAT_1000c004);
  return;
}

/* 100026f0  __exit  (function table) */
/* Library Function - Single Match
    __exit
   
   Library: Visual Studio 1998 Release */

void __cdecl __exit(int _Code)

{
  FUN_10002720(_Code,1,0);
  return;
}

/* 10002710  FUN_10002710  (analyzer) */
void FUN_10002710(void)

{
  FUN_10002720(0,0,1);
  return;
}

/* 10002720  FUN_10002720  (analyzer) */
void __cdecl FUN_10002720(UINT param_1,int param_2,int param_3)

{
  HANDLE hProcess;
  undefined4 *puVar1;
  undefined4 *puVar2;
  UINT uExitCode;
  
  FUN_100027e0();
  if (DAT_1000f834 == 1) {
    uExitCode = param_1;
    hProcess = GetCurrentProcess();
    TerminateProcess(hProcess,uExitCode);
  }
  DAT_1000f830 = 1;
  DAT_1000f82c = (undefined1)param_3;
  if (param_2 == 0) {
    if ((DAT_100117a8 != (undefined4 *)0x0) &&
       (puVar2 = (undefined4 *)(DAT_100117a4 + -4), puVar1 = DAT_100117a8, DAT_100117a8 <= puVar2))
    {
      do {
        if ((code *)*puVar2 != (code *)0x0) {
          (*(code *)*puVar2)();
          puVar1 = DAT_100117a8;
        }
        puVar2 = puVar2 + -1;
      } while (puVar1 <= puVar2);
    }
    FUN_10002800((undefined4 *)&DAT_1000c014,(undefined4 *)&DAT_1000c01c);
  }
  FUN_10002800((undefined4 *)&DAT_1000c020,(undefined4 *)&DAT_1000c024);
  if (param_3 == 0) {
    DAT_1000f834 = 1;
                    /* WARNING: Subroutine does not return */
    ExitProcess(param_1);
  }
  FUN_100027f0();
  return;
}

/* 100027e0  FUN_100027e0  (analyzer) */
void FUN_100027e0(void)

{
  FUN_10003fd0(0xd);
  return;
}

/* 100027f0  FUN_100027f0  (analyzer) */
void FUN_100027f0(void)

{
  FUN_10004050(0xd);
  return;
}

/* 10002800  FUN_10002800  (analyzer) */
void __cdecl FUN_10002800(undefined4 *param_1,undefined4 *param_2)

{
  for (; param_1 < param_2; param_1 = param_1 + 1) {
    if ((code *)*param_1 != (code *)0x0) {
      (*(code *)*param_1)();
    }
  }
  return;
}

/* 10002820  FUN_10002820  (analyzer) */
undefined4 FUN_10002820(void)

{
  DWORD *lpTlsValue;
  BOOL BVar1;
  DWORD DVar2;
  
  FUN_10003f20();
  DAT_1000c084 = TlsAlloc();
  if (DAT_1000c084 != 0xffffffff) {
    lpTlsValue = (DWORD *)FUN_10004150(1,0x74);
    if (lpTlsValue != (DWORD *)0x0) {
      BVar1 = TlsSetValue(DAT_1000c084,lpTlsValue);
      if (BVar1 != 0) {
        FUN_100028b0((int)lpTlsValue);
        DVar2 = GetCurrentThreadId();
        *lpTlsValue = DVar2;
        lpTlsValue[1] = 0xffffffff;
        return 1;
      }
    }
  }
  return 0;
}

/* 10002880  FUN_10002880  (analyzer) */
void FUN_10002880(void)

{
  FUN_10003f50();
  if (DAT_1000c084 != 0xffffffff) {
    TlsFree(DAT_1000c084);
    DAT_1000c084 = 0xffffffff;
  }
  return;
}

/* 100028b0  FUN_100028b0  (analyzer) */
void __cdecl FUN_100028b0(int param_1)

{
  *(undefined **)(param_1 + 0x50) = &DAT_1000c318;
  *(undefined4 *)(param_1 + 0x14) = 1;
  return;
}

/* 100028d0  FUN_100028d0  (analyzer) */
DWORD * FUN_100028d0(void)

{
  DWORD dwErrCode;
  DWORD *lpTlsValue;
  BOOL BVar1;
  DWORD DVar2;
  
  dwErrCode = GetLastError();
  lpTlsValue = TlsGetValue(DAT_1000c084);
  if (lpTlsValue == (DWORD *)0x0) {
    lpTlsValue = (DWORD *)FUN_10004150(1,0x74);
    if (lpTlsValue != (DWORD *)0x0) {
      BVar1 = TlsSetValue(DAT_1000c084,lpTlsValue);
      if (BVar1 != 0) {
        FUN_100028b0((int)lpTlsValue);
        DVar2 = GetCurrentThreadId();
        *lpTlsValue = DVar2;
        lpTlsValue[1] = 0xffffffff;
        SetLastError(dwErrCode);
        return lpTlsValue;
      }
    }
    __amsg_exit(0x10);
  }
  SetLastError(dwErrCode);
  return lpTlsValue;
}

/* 10002950  FUN_10002950  (analyzer) */
void __cdecl FUN_10002950(undefined *param_1)

{
  if (DAT_1000c084 == 0xffffffff) {
    return;
  }
  if ((param_1 != (undefined *)0x0) ||
     (param_1 = TlsGetValue(DAT_1000c084), param_1 != (undefined *)0x0)) {
    if (*(undefined **)(param_1 + 0x24) != (undefined *)0x0) {
      FUN_10004200(*(undefined **)(param_1 + 0x24));
    }
    if (*(undefined **)(param_1 + 0x28) != (undefined *)0x0) {
      FUN_10004200(*(undefined **)(param_1 + 0x28));
    }
    if (*(undefined **)(param_1 + 0x30) != (undefined *)0x0) {
      FUN_10004200(*(undefined **)(param_1 + 0x30));
    }
    if (*(undefined **)(param_1 + 0x38) != (undefined *)0x0) {
      FUN_10004200(*(undefined **)(param_1 + 0x38));
    }
    if (*(undefined **)(param_1 + 0x40) != (undefined *)0x0) {
      FUN_10004200(*(undefined **)(param_1 + 0x40));
    }
    if (*(undefined **)(param_1 + 0x44) != (undefined *)0x0) {
      FUN_10004200(*(undefined **)(param_1 + 0x44));
    }
    if (*(undefined **)(param_1 + 0x50) != &DAT_1000c318) {
      FUN_10004200(*(undefined **)(param_1 + 0x50));
    }
    FUN_10004200(param_1);
  }
  TlsSetValue(DAT_1000c084,(LPVOID)0x0);
  return;
}

/* 10002a00  FUN_10002a00  (analyzer) */
void FUN_10002a00(void)

{
  byte bVar1;
  undefined4 *puVar2;
  DWORD DVar3;
  HANDLE hFile;
  byte *pbVar4;
  int iVar5;
  int *piVar6;
  uint uVar7;
  UINT *pUVar8;
  UINT local_48;
  _STARTUPINFOA local_44;
  
  puVar2 = (undefined4 *)FUN_10004270(0x480);
  if (puVar2 == (undefined4 *)0x0) {
    __amsg_exit(0x1b);
  }
  DAT_100117a0 = 0x20;
  DAT_100116a0 = puVar2;
  if (puVar2 < puVar2 + 0x120) {
    do {
      *(undefined1 *)(puVar2 + 1) = 0;
      *puVar2 = 0xffffffff;
      *(undefined1 *)((int)puVar2 + 5) = 10;
      puVar2[2] = 0;
      puVar2 = puVar2 + 9;
    } while (puVar2 < DAT_100116a0 + 0x120);
  }
  GetStartupInfoA(&local_44);
  if ((local_44.cbReserved2 != 0) && ((UINT *)local_44.lpReserved2 != (UINT *)0x0)) {
    local_48 = *(UINT *)local_44.lpReserved2;
    pUVar8 = (UINT *)((int)local_44.lpReserved2 + 4);
    pbVar4 = (byte *)((int)pUVar8 + local_48);
    if (0x7ff < (int)local_48) {
      local_48 = 0x800;
    }
    if ((int)DAT_100117a0 < (int)local_48) {
      piVar6 = &DAT_100116a4;
      do {
        puVar2 = (undefined4 *)FUN_10004270(0x480);
        if (puVar2 == (undefined4 *)0x0) {
          local_48 = DAT_100117a0;
          break;
        }
        *piVar6 = (int)puVar2;
        DAT_100117a0 = DAT_100117a0 + 0x20;
        if (puVar2 < puVar2 + 0x120) {
          do {
            *(undefined1 *)(puVar2 + 1) = 0;
            *puVar2 = 0xffffffff;
            *(undefined1 *)((int)puVar2 + 5) = 10;
            puVar2[2] = 0;
            puVar2 = puVar2 + 9;
          } while (puVar2 < (undefined4 *)(*piVar6 + 0x480));
        }
        piVar6 = piVar6 + 1;
      } while ((int)DAT_100117a0 < (int)local_48);
    }
    uVar7 = 0;
    if (0 < (int)local_48) {
      do {
        if (((*(HANDLE *)pbVar4 != (HANDLE)0xffffffff) && ((*pUVar8 & 1) != 0)) &&
           (((*pUVar8 & 8) != 0 || (DVar3 = GetFileType(*(HANDLE *)pbVar4), DVar3 != 0)))) {
          puVar2 = (undefined4 *)((int)(&DAT_100116a0)[(int)uVar7 >> 5] + (uVar7 & 0x1f) * 0x24);
          *puVar2 = *(undefined4 *)pbVar4;
          *(byte *)(puVar2 + 1) = (byte)*pUVar8;
        }
        uVar7 = uVar7 + 1;
        pUVar8 = (UINT *)((int)pUVar8 + 1);
        pbVar4 = pbVar4 + 4;
      } while ((int)uVar7 < (int)local_48);
    }
  }
  iVar5 = 0;
  do {
    puVar2 = DAT_100116a0 + iVar5 * 9;
    if (DAT_100116a0[iVar5 * 9] == -1) {
      *(undefined1 *)(puVar2 + 1) = 0x81;
      if (iVar5 == 0) {
        DVar3 = 0xfffffff6;
      }
      else {
        DVar3 = 0xfffffff5 - (iVar5 != 1);
      }
      hFile = GetStdHandle(DVar3);
      if ((hFile == (HANDLE)0xffffffff) || (DVar3 = GetFileType(hFile), DVar3 == 0)) {
        bVar1 = *(byte *)(puVar2 + 1) | 0x40;
        goto LAB_10002bee;
      }
      *puVar2 = hFile;
      if ((DVar3 & 0xff) == 2) {
        bVar1 = *(byte *)(puVar2 + 1) | 0x40;
        goto LAB_10002bee;
      }
      if ((DVar3 & 0xff) == 3) {
        bVar1 = *(byte *)(puVar2 + 1) | 8;
        goto LAB_10002bee;
      }
    }
    else {
      bVar1 = *(byte *)(puVar2 + 1) | 0x80;
LAB_10002bee:
      *(byte *)(puVar2 + 1) = bVar1;
    }
    iVar5 = iVar5 + 1;
    if (2 < iVar5) {
      SetHandleCount(DAT_100117a0);
      return;
    }
  } while( true );
}

/* 10002c10  FUN_10002c10  (analyzer) */
void FUN_10002c10(void)

{
  uint *puVar1;
  uint uVar2;
  LPCRITICAL_SECTION lpCriticalSection;
  
  puVar1 = &DAT_100116a0;
  do {
    uVar2 = *puVar1;
    if (uVar2 != 0) {
      if (uVar2 < uVar2 + 0x480) {
        lpCriticalSection = (LPCRITICAL_SECTION)(uVar2 + 0xc);
        do {
          if (lpCriticalSection[-1].SpinCount != 0) {
            DeleteCriticalSection(lpCriticalSection);
          }
          uVar2 = uVar2 + 0x24;
          lpCriticalSection = (LPCRITICAL_SECTION)&lpCriticalSection[1].OwningThread;
        } while (uVar2 < *puVar1 + 0x480);
      }
      FUN_10004200((undefined *)*puVar1);
      *puVar1 = 0;
    }
    puVar1 = puVar1 + 1;
  } while ((int)puVar1 < 0x100117a0);
  return;
}

/* 10002c70  FUN_10002c70  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10002c70(void)

{
  char cVar1;
  char cVar2;
  int *piVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  char *pcVar7;
  int iVar8;
  char *pcVar9;
  char *pcVar10;
  int *local_4;
  
  iVar8 = 0;
  cVar2 = *DAT_1000f7dc;
  pcVar7 = DAT_1000f7dc;
  while (cVar2 != '\0') {
    if (cVar2 != '=') {
      iVar8 = iVar8 + 1;
    }
    uVar4 = 0xffffffff;
    pcVar9 = pcVar7;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      cVar2 = *pcVar9;
      pcVar9 = pcVar9 + 1;
    } while (cVar2 != '\0');
    pcVar9 = pcVar7 + ~uVar4;
    pcVar7 = pcVar7 + ~uVar4;
    cVar2 = *pcVar9;
  }
  piVar3 = (int *)FUN_10004270(iVar8 * 4 + 4);
  _DAT_1000f814 = piVar3;
  if (piVar3 == (int *)0x0) {
    __amsg_exit(9);
  }
  cVar2 = *DAT_1000f7dc;
  local_4 = piVar3;
  pcVar7 = DAT_1000f7dc;
  do {
    if (cVar2 == '\0') {
      FUN_10004200(DAT_1000f7dc);
      DAT_1000f7dc = (char *)0x0;
      *piVar3 = 0;
      return;
    }
    uVar4 = 0xffffffff;
    pcVar9 = pcVar7;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      cVar1 = *pcVar9;
      pcVar9 = pcVar9 + 1;
    } while (cVar1 != '\0');
    uVar4 = ~uVar4;
    if (cVar2 != '=') {
      iVar8 = FUN_10004270(uVar4);
      *piVar3 = iVar8;
      if (iVar8 == 0) {
        __amsg_exit(9);
      }
      uVar5 = 0xffffffff;
      pcVar9 = pcVar7;
      do {
        pcVar10 = pcVar9;
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar10 = pcVar9 + 1;
        cVar2 = *pcVar9;
        pcVar9 = pcVar10;
      } while (cVar2 != '\0');
      uVar5 = ~uVar5;
      pcVar9 = pcVar10 + -uVar5;
      pcVar10 = (char *)*local_4;
      for (uVar6 = uVar5 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
        *(undefined4 *)pcVar10 = *(undefined4 *)pcVar9;
        pcVar9 = pcVar9 + 4;
        pcVar10 = pcVar10 + 4;
      }
      piVar3 = local_4 + 1;
      for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *pcVar10 = *pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar10 = pcVar10 + 1;
      }
      local_4 = piVar3;
    }
    cVar2 = pcVar7[uVar4];
    pcVar7 = pcVar7 + uVar4;
  } while( true );
}

/* 10002d60  FUN_10002d60  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10002d60(void)

{
  undefined4 *puVar1;
  byte *pbVar2;
  int local_8;
  int local_4;
  
  GetModuleFileNameA((HMODULE)0x0,&DAT_1000f838,0x104);
  _DAT_1000f824 = &DAT_1000f838;
  pbVar2 = DAT_100117ac;
  if (*DAT_100117ac == 0) {
    pbVar2 = &DAT_1000f838;
  }
  FUN_10002e00(pbVar2,(undefined4 *)0x0,(byte *)0x0,&local_8,&local_4);
  puVar1 = (undefined4 *)FUN_10004270(local_4 + local_8 * 4);
  if (puVar1 == (undefined4 *)0x0) {
    __amsg_exit(8);
  }
  FUN_10002e00(pbVar2,puVar1,(byte *)(puVar1 + local_8),&local_8,&local_4);
  _DAT_1000f80c = puVar1;
  _DAT_1000f808 = local_8 + -1;
  return;
}

/* 10002e00  FUN_10002e00  (analyzer) */
void __cdecl FUN_10002e00(byte *param_1,undefined4 *param_2,byte *param_3,int *param_4,int *param_5)

{
  byte *pbVar1;
  byte bVar2;
  bool bVar3;
  bool bVar4;
  bool bVar5;
  int *piVar6;
  byte *pbVar7;
  uint uVar8;
  
  piVar6 = param_5;
  *param_5 = 0;
  *param_4 = 1;
  if (param_2 != (undefined4 *)0x0) {
    *param_2 = param_3;
    param_2 = param_2 + 1;
  }
  if (*param_1 == 0x22) {
    bVar2 = param_1[1];
    while ((pbVar7 = param_1 + 1, bVar2 != 0x22 && (bVar2 != 0))) {
      if (((*(byte *)((int)&DAT_1000f940 + bVar2 + 1) & 4) != 0) &&
         (*param_5 = *param_5 + 1, param_3 != (byte *)0x0)) {
        *param_3 = *pbVar7;
        param_3 = param_3 + 1;
        pbVar7 = param_1 + 2;
      }
      *param_5 = *param_5 + 1;
      if (param_3 != (byte *)0x0) {
        *param_3 = *pbVar7;
        param_3 = param_3 + 1;
      }
      param_1 = pbVar7;
      bVar2 = pbVar7[1];
    }
    *param_5 = *param_5 + 1;
    if (param_3 != (byte *)0x0) {
      *param_3 = 0;
      param_3 = param_3 + 1;
    }
    if (*pbVar7 == 0x22) {
      pbVar7 = param_1 + 2;
    }
  }
  else {
    do {
      *piVar6 = *piVar6 + 1;
      if (param_3 != (byte *)0x0) {
        *param_3 = *param_1;
        param_3 = param_3 + 1;
      }
      bVar2 = *param_1;
      pbVar7 = param_1 + 1;
      param_5 = (int *)(uint)bVar2;
      if ((*(byte *)((int)param_5 + 0x1000f941) & 4) != 0) {
        *piVar6 = *piVar6 + 1;
        if (param_3 != (byte *)0x0) {
          *param_3 = *pbVar7;
          param_3 = param_3 + 1;
        }
        pbVar7 = param_1 + 2;
      }
      if (bVar2 == 0x20) break;
      if (bVar2 == 0) goto LAB_10002ed9;
      param_1 = pbVar7;
    } while (bVar2 != 9);
    if (bVar2 == 0) {
LAB_10002ed9:
      pbVar7 = pbVar7 + -1;
    }
    else if (param_3 != (byte *)0x0) {
      param_3[-1] = 0;
    }
  }
  bVar4 = false;
  bVar5 = false;
  while (*pbVar7 != 0) {
    for (; (*pbVar7 == 0x20 || (*pbVar7 == 9)); pbVar7 = pbVar7 + 1) {
    }
    if (*pbVar7 == 0) break;
    if (param_2 != (undefined4 *)0x0) {
      *param_2 = param_3;
      param_2 = param_2 + 1;
    }
    *param_4 = *param_4 + 1;
    while( true ) {
      uVar8 = 0;
      bVar3 = true;
      bVar2 = *pbVar7;
      while (bVar2 == 0x5c) {
        pbVar1 = pbVar7 + 1;
        pbVar7 = pbVar7 + 1;
        uVar8 = uVar8 + 1;
        bVar2 = *pbVar1;
      }
      if (*pbVar7 == 0x22) {
        if ((uVar8 & 1) == 0) {
          if ((!bVar4) || (pbVar7[1] != 0x22)) {
            bVar3 = false;
          }
          else {
            pbVar7 = pbVar7 + 1;
          }
          bVar4 = !bVar5;
          bVar5 = bVar4;
        }
        uVar8 = uVar8 >> 1;
      }
      if (uVar8 != 0) {
        do {
          if (param_3 != (byte *)0x0) {
            *param_3 = 0x5c;
            param_3 = param_3 + 1;
          }
          uVar8 = uVar8 - 1;
          *piVar6 = *piVar6 + 1;
        } while (uVar8 != 0);
      }
      bVar2 = *pbVar7;
      if ((bVar2 == 0) || ((!bVar4 && ((bVar2 == 0x20 || (bVar2 == 9)))))) break;
      if (bVar3) {
        if (param_3 == (byte *)0x0) {
          if ((*(byte *)((int)&DAT_1000f940 + bVar2 + 1) & 4) != 0) {
            pbVar7 = pbVar7 + 1;
            *piVar6 = *piVar6 + 1;
          }
          *piVar6 = *piVar6 + 1;
          goto LAB_10002fd5;
        }
        if ((*(byte *)((int)&DAT_1000f940 + bVar2 + 1) & 4) != 0) {
          *param_3 = bVar2;
          param_3 = param_3 + 1;
          pbVar7 = pbVar7 + 1;
          *piVar6 = *piVar6 + 1;
        }
        *param_3 = *pbVar7;
        param_3 = param_3 + 1;
        *piVar6 = *piVar6 + 1;
        pbVar7 = pbVar7 + 1;
      }
      else {
LAB_10002fd5:
        pbVar7 = pbVar7 + 1;
      }
    }
    if (param_3 != (byte *)0x0) {
      *param_3 = 0;
      param_3 = param_3 + 1;
    }
    *piVar6 = *piVar6 + 1;
  }
  if (param_2 != (undefined4 *)0x0) {
    *param_2 = 0;
  }
  *param_4 = *param_4 + 1;
  return;
}

/* 10003010  FUN_10003010  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_10003010(int param_1)

{
  BYTE *pBVar1;
  byte *pbVar2;
  byte bVar3;
  byte bVar4;
  UINT CodePage;
  UINT *pUVar5;
  BOOL BVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  BYTE *pBVar11;
  byte *pbVar12;
  byte *pbVar13;
  undefined4 *puVar14;
  _cpinfo local_14;
  
  FUN_10003fd0(0x19);
  CodePage = FUN_10003240(param_1);
  if (CodePage == DAT_1000fb48) {
    FUN_10004050(0x19);
    return 0;
  }
  if (CodePage == 0) {
    FUN_100032f0();
    FUN_10003330();
    FUN_10004050(0x19);
    return 0;
  }
  iVar10 = 0;
  pUVar5 = &DAT_1000c0b8;
  do {
    if (*pUVar5 == CodePage) {
      puVar14 = &DAT_1000f940;
      for (iVar9 = 0x40; iVar9 != 0; iVar9 = iVar9 + -1) {
        *puVar14 = 0;
        puVar14 = puVar14 + 1;
      }
      *(undefined1 *)puVar14 = 0;
      uVar7 = 0;
      iVar10 = iVar10 * 0x30;
      pbVar12 = (byte *)(iVar10 + 0x1000c0c8);
      do {
        bVar3 = *pbVar12;
        for (pbVar13 = pbVar12; (bVar3 != 0 && (bVar3 = pbVar13[1], bVar3 != 0));
            pbVar13 = pbVar13 + 2) {
          uVar8 = (uint)*pbVar13;
          if (uVar8 <= bVar3) {
            bVar4 = (&DAT_1000c0b0)[uVar7];
            do {
              pbVar2 = (byte *)((int)&DAT_1000f940 + uVar8 + 1);
              *pbVar2 = *pbVar2 | bVar4;
              uVar8 = uVar8 + 1;
            } while (uVar8 <= bVar3);
          }
          bVar3 = pbVar13[2];
        }
        uVar7 = uVar7 + 1;
        pbVar12 = pbVar12 + 8;
      } while (uVar7 < 4);
      _DAT_10011688 = 1;
      DAT_1000fb48 = CodePage;
      DAT_1000fb4c = FUN_10003290(CodePage);
      _DAT_1000fb50 = *(undefined4 *)(iVar10 + 0x1000c0bc);
      _DAT_1000fb54 = *(undefined4 *)(iVar10 + 0x1000c0c0);
      _DAT_1000fb58 = *(undefined4 *)(iVar10 + 0x1000c0c4);
      goto LAB_10003162;
    }
    pUVar5 = pUVar5 + 0xc;
    iVar10 = iVar10 + 1;
  } while (pUVar5 < &DAT_1000c1a8);
  BVar6 = GetCPInfo(CodePage,&local_14);
  if (BVar6 == 1) {
    puVar14 = &DAT_1000f940;
    for (iVar10 = 0x40; iVar10 != 0; iVar10 = iVar10 + -1) {
      *puVar14 = 0;
      puVar14 = puVar14 + 1;
    }
    *(undefined1 *)puVar14 = 0;
    DAT_1000fb4c = 0;
    if (local_14.MaxCharSize < 2) {
      _DAT_10011688 = 0;
      DAT_1000fb48 = CodePage;
    }
    else {
      DAT_1000fb48 = CodePage;
      if (local_14.LeadByte[0] != '\0') {
        pBVar11 = local_14.LeadByte + 1;
        do {
          bVar3 = *pBVar11;
          if (bVar3 == 0) break;
          for (uVar7 = (uint)pBVar11[-1]; uVar7 <= bVar3; uVar7 = uVar7 + 1) {
            *(byte *)((int)&DAT_1000f940 + uVar7 + 1) =
                 *(byte *)((int)&DAT_1000f940 + uVar7 + 1) | 4;
          }
          pBVar1 = pBVar11 + 1;
          pBVar11 = pBVar11 + 2;
        } while (*pBVar1 != 0);
      }
      uVar7 = 1;
      do {
        *(byte *)((int)&DAT_1000f940 + uVar7 + 1) = *(byte *)((int)&DAT_1000f940 + uVar7 + 1) | 8;
        uVar7 = uVar7 + 1;
      } while (uVar7 < 0xff);
      DAT_1000fb4c = FUN_10003290(CodePage);
      _DAT_10011688 = 1;
    }
    _DAT_1000fb50 = 0;
    _DAT_1000fb54 = 0;
    _DAT_1000fb58 = 0;
  }
  else {
    if (DAT_1000fb5c == 0) {
      FUN_10004050(0x19);
      return 0xffffffff;
    }
    FUN_100032f0();
  }
LAB_10003162:
  FUN_10003330();
  FUN_10004050(0x19);
  return 0;
}

/* 10003240  FUN_10003240  (analyzer) */
int __cdecl FUN_10003240(int param_1)

{
  int iVar1;
  bool bVar2;
  
  if (param_1 == -2) {
    DAT_1000fb5c = 1;
                    /* WARNING: Could not recover jumptable at 0x1000325d. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    iVar1 = GetOEMCP();
    return iVar1;
  }
  if (param_1 == -3) {
    DAT_1000fb5c = 1;
                    /* WARNING: Could not recover jumptable at 0x10003272. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    iVar1 = GetACP();
    return iVar1;
  }
  bVar2 = param_1 == -4;
  if (bVar2) {
    param_1 = DAT_1000fbe8;
  }
  DAT_1000fb5c = (uint)bVar2;
  return param_1;
}

/* 10003290  FUN_10003290  (analyzer) */
undefined4 __cdecl FUN_10003290(undefined4 param_1)

{
  switch(param_1) {
  case 0x3a4:
    return 0x411;
  default:
    return 0;
  case 0x3a8:
    return 0x804;
  case 0x3b5:
    return 0x412;
  case 0x3b6:
    return 0x404;
  }
}

/* 100032f0  FUN_100032f0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100032f0(void)

{
  int iVar1;
  undefined4 *puVar2;
  
  puVar2 = &DAT_1000f940;
  for (iVar1 = 0x40; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  *(undefined1 *)puVar2 = 0;
  DAT_1000fb48 = 0;
  _DAT_10011688 = 0;
  DAT_1000fb4c = 0;
  _DAT_1000fb50 = 0;
  _DAT_1000fb54 = 0;
  _DAT_1000fb58 = 0;
  return;
}

/* 10003330  FUN_10003330  (analyzer) */
void FUN_10003330(void)

{
  BOOL BVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  BYTE *pBVar5;
  ushort *puVar6;
  CHAR *pCVar7;
  _cpinfo local_514;
  CHAR local_500 [256];
  WCHAR local_400 [128];
  WCHAR local_300 [128];
  WORD local_200 [256];
  
  BVar1 = GetCPInfo(DAT_1000fb48,&local_514);
  if (BVar1 != 1) {
    uVar2 = 0;
    do {
      if ((uVar2 < 0x41) || (0x5a < uVar2)) {
        if ((uVar2 < 0x61) || (0x7a < uVar2)) {
          (&DAT_1000fa48)[uVar2] = 0;
        }
        else {
          *(byte *)((int)&DAT_1000f940 + uVar2 + 1) =
               *(byte *)((int)&DAT_1000f940 + uVar2 + 1) | 0x20;
          (&DAT_1000fa48)[uVar2] = (char)uVar2 + -0x20;
        }
      }
      else {
        *(byte *)((int)&DAT_1000f940 + uVar2 + 1) = *(byte *)((int)&DAT_1000f940 + uVar2 + 1) | 0x10
        ;
        (&DAT_1000fa48)[uVar2] = (char)uVar2 + ' ';
      }
      uVar2 = uVar2 + 1;
    } while (uVar2 < 0x100);
    return;
  }
  uVar2 = 0;
  do {
    local_500[uVar2] = (CHAR)uVar2;
    uVar2 = uVar2 + 1;
  } while (uVar2 < 0x100);
  local_500[0] = ' ';
  if (local_514.LeadByte[0] != 0) {
    pBVar5 = local_514.LeadByte + 1;
    do {
      uVar2 = (uint)local_514.LeadByte[0];
      if (uVar2 <= *pBVar5) {
        uVar3 = (*pBVar5 - uVar2) + 1;
        uVar4 = uVar3 >> 2;
        pCVar7 = local_500 + uVar2;
        while (uVar4 != 0) {
          uVar4 = uVar4 - 1;
          builtin_memcpy(pCVar7,"    ",4);
          pCVar7 = pCVar7 + 4;
        }
        for (uVar3 = uVar3 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
          *pCVar7 = ' ';
          pCVar7 = pCVar7 + 1;
        }
      }
      local_514.LeadByte[0] = pBVar5[1];
      pBVar5 = pBVar5 + 2;
    } while (local_514.LeadByte[0] != 0);
  }
  FUN_10004730(1,local_500,0x100,local_200,DAT_1000fb48,DAT_1000fb4c,0);
  FUN_10004340(DAT_1000fb4c,0x100,local_500,(LPWSTR)0x100,local_400,0x100,DAT_1000fb48,0);
  FUN_10004340(DAT_1000fb4c,0x200,local_500,(LPWSTR)0x100,local_300,0x100,DAT_1000fb48,0);
  uVar2 = 0;
  puVar6 = local_200;
  do {
    if ((*puVar6 & 1) == 0) {
      if ((*puVar6 & 2) == 0) {
        (&DAT_1000fa48)[uVar2] = 0;
      }
      else {
        *(byte *)((int)&DAT_1000f940 + uVar2 + 1) = *(byte *)((int)&DAT_1000f940 + uVar2 + 1) | 0x20
        ;
        (&DAT_1000fa48)[uVar2] = *(undefined1 *)((int)local_300 + uVar2);
      }
    }
    else {
      *(byte *)((int)&DAT_1000f940 + uVar2 + 1) = *(byte *)((int)&DAT_1000f940 + uVar2 + 1) | 0x10;
      (&DAT_1000fa48)[uVar2] = *(undefined1 *)((int)local_400 + uVar2);
    }
    uVar2 = uVar2 + 1;
    puVar6 = puVar6 + 1;
  } while (uVar2 < 0x100);
  return;
}

/* 10003510  FUN_10003510  (analyzer) */
void FUN_10003510(void)

{
  FUN_10003010(-3);
  return;
}

/* 10003520  FUN_10003520  (analyzer) */
LPSTR FUN_10003520(void)

{
  char cVar1;
  WCHAR WVar2;
  WCHAR *pWVar4;
  WCHAR *pWVar3;
  int iVar5;
  uint uVar6;
  LPSTR pCVar7;
  LPCH pCVar8;
  LPCH pCVar9;
  LPCH pCVar10;
  LPWCH lpWideCharStr;
  CHAR *pCVar11;
  LPSTR pCVar12;
  
  lpWideCharStr = (LPWCH)0x0;
  pCVar10 = (LPCH)0x0;
  if (DAT_1000fb64 == 0) {
    lpWideCharStr = GetEnvironmentStringsW();
    if (lpWideCharStr == (LPWCH)0x0) {
      pCVar10 = GetEnvironmentStrings();
      if (pCVar10 == (LPCH)0x0) {
        return (LPSTR)0x0;
      }
      DAT_1000fb64 = 2;
    }
    else {
      DAT_1000fb64 = 1;
    }
  }
  if (DAT_1000fb64 == 1) {
    if ((lpWideCharStr != (LPWCH)0x0) ||
       (lpWideCharStr = GetEnvironmentStringsW(), lpWideCharStr != (LPWCH)0x0)) {
      WVar2 = *lpWideCharStr;
      pWVar3 = lpWideCharStr;
      while (WVar2 != L'\0') {
        do {
          pWVar4 = pWVar3;
          pWVar3 = pWVar4 + 1;
        } while (*pWVar3 != L'\0');
        pWVar3 = pWVar4 + 2;
        WVar2 = *pWVar3;
      }
      iVar5 = ((int)pWVar3 - (int)lpWideCharStr >> 1) + 1;
      uVar6 = WideCharToMultiByte(0,0,lpWideCharStr,iVar5,(LPSTR)0x0,0,(LPCSTR)0x0,(LPBOOL)0x0);
      if ((uVar6 == 0) || (pCVar7 = (LPSTR)FUN_10004270(uVar6), pCVar7 == (LPSTR)0x0)) {
        FreeEnvironmentStringsW(lpWideCharStr);
        return (LPSTR)0x0;
      }
      iVar5 = WideCharToMultiByte(0,0,lpWideCharStr,iVar5,pCVar7,uVar6,(LPCSTR)0x0,(LPBOOL)0x0);
      if (iVar5 == 0) {
        FUN_10004200(pCVar7);
        pCVar7 = (LPSTR)0x0;
      }
      FreeEnvironmentStringsW(lpWideCharStr);
      return pCVar7;
    }
  }
  else if ((DAT_1000fb64 == 2) &&
          ((pCVar10 != (LPCH)0x0 || (pCVar10 = GetEnvironmentStrings(), pCVar10 != (LPCH)0x0)))) {
    cVar1 = *pCVar10;
    pCVar9 = pCVar10;
    while (cVar1 != '\0') {
      do {
        pCVar8 = pCVar9;
        pCVar9 = pCVar8 + 1;
      } while (pCVar8[1] != '\0');
      pCVar9 = pCVar8 + 2;
      cVar1 = pCVar8[2];
    }
    pCVar9 = pCVar9 + (1 - (int)pCVar10);
    pCVar7 = (LPSTR)FUN_10004270((uint)pCVar9);
    if (pCVar7 == (LPSTR)0x0) {
      FreeEnvironmentStringsA(pCVar10);
      return (LPSTR)0x0;
    }
    pCVar11 = pCVar10;
    pCVar12 = pCVar7;
    for (uVar6 = (uint)pCVar9 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
      *(undefined4 *)pCVar12 = *(undefined4 *)pCVar11;
      pCVar11 = pCVar11 + 4;
      pCVar12 = pCVar12 + 4;
    }
    for (uVar6 = (uint)pCVar9 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
      *pCVar12 = *pCVar11;
      pCVar11 = pCVar11 + 1;
      pCVar12 = pCVar12 + 1;
    }
    FreeEnvironmentStringsA(pCVar10);
    return pCVar7;
  }
  return (LPSTR)0x0;
}

/* 10003680  FUN_10003680  (analyzer) */
undefined4 FUN_10003680(void)

{
  undefined **ppuVar1;
  
  DAT_10011684 = HeapCreate(0,0x1000,0);
  if (DAT_10011684 == (HANDLE)0x0) {
    return 0;
  }
  ppuVar1 = FUN_10004870();
  if (ppuVar1 == (undefined **)0x0) {
    HeapDestroy(DAT_10011684);
    return 0;
  }
  return 1;
}

/* 100036c0  FUN_100036c0  (analyzer) */
void FUN_100036c0(void)

{
  undefined **ppuVar1;
  
  ppuVar1 = &PTR_LOOP_1000c3a0;
  do {
    if (ppuVar1[4] != (undefined *)0x0) {
      VirtualFree(ppuVar1[4],0,0x8000);
    }
    ppuVar1 = (undefined **)*ppuVar1;
  } while (ppuVar1 != &PTR_LOOP_1000c3a0);
  HeapDestroy(DAT_10011684);
  return;
}

/* 10003700  FUN_10003700  (analyzer) */
void FUN_10003700(void)

{
  if ((DAT_1000f7e4 == 1) || ((DAT_1000f7e4 == 0 && (DAT_1000f7e8 == 1)))) {
    FUN_10003740((undefined *)0xfc);
    if (DAT_1000fb68 != (code *)0x0) {
      (*DAT_1000fb68)();
    }
    FUN_10003740((undefined *)0xff);
  }
  return;
}

/* 10003740  FUN_10003740  (analyzer) */
void __cdecl FUN_10003740(undefined *param_1)

{
  char cVar1;
  undefined **ppuVar2;
  DWORD DVar3;
  HANDLE hFile;
  int iVar4;
  uint uVar5;
  uint uVar6;
  char *pcVar7;
  int iVar8;
  char *pcVar9;
  CHAR *pCVar10;
  char *pcVar11;
  DWORD local_1a8;
  char local_1a4 [100];
  char acStack_140 [60];
  CHAR local_104 [260];
  
  ppuVar2 = (undefined **)&DAT_1000c1b0;
  iVar8 = 0;
  do {
    if (param_1 == *ppuVar2) break;
    ppuVar2 = ppuVar2 + 2;
    iVar8 = iVar8 + 1;
  } while (ppuVar2 < &PTR___fptrap_1000c240);
  if (param_1 == (undefined *)(&DAT_1000c1b0)[iVar8 * 2]) {
    if ((DAT_1000f7e4 == 1) || ((DAT_1000f7e4 == 0 && (DAT_1000f7e8 == 1)))) {
      if ((DAT_100116a0 == 0) ||
         (hFile = *(HANDLE *)(DAT_100116a0 + 0x48), hFile == (HANDLE)0xffffffff)) {
        hFile = GetStdHandle(0xfffffff4);
      }
      pcVar7 = *(char **)(iVar8 * 8 + 0x1000c1b4);
      uVar5 = 0xffffffff;
      pcVar9 = pcVar7;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        cVar1 = *pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (cVar1 != '\0');
      WriteFile(hFile,pcVar7,~uVar5 - 1,&local_1a8,(LPOVERLAPPED)0x0);
    }
    else if (param_1 != (undefined *)0xfc) {
      DVar3 = GetModuleFileNameA((HMODULE)0x0,local_104,0x104);
      if (DVar3 == 0) {
        pcVar7 = "<program name unknown>";
        pCVar10 = local_104;
        for (iVar4 = 5; iVar4 != 0; iVar4 = iVar4 + -1) {
          *(undefined4 *)pCVar10 = *(undefined4 *)pcVar7;
          pcVar7 = pcVar7 + 4;
          pCVar10 = pCVar10 + 4;
        }
        *(undefined2 *)pCVar10 = *(undefined2 *)pcVar7;
        pCVar10[2] = pcVar7[2];
      }
      uVar5 = 0xffffffff;
      pcVar7 = local_104;
      pcVar9 = local_104;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        cVar1 = *pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (cVar1 != '\0');
      if (0x3c < ~uVar5) {
        uVar5 = 0xffffffff;
        pcVar7 = local_104;
        do {
          if (uVar5 == 0) break;
          uVar5 = uVar5 - 1;
          cVar1 = *pcVar7;
          pcVar7 = pcVar7 + 1;
        } while (cVar1 != '\0');
        pcVar7 = acStack_140 + ~uVar5;
        _strncpy(pcVar7,"...",3);
      }
      pcVar9 = "Runtime Error!\n\nProgram: ";
      pcVar11 = local_1a4;
      for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
        *(undefined4 *)pcVar11 = *(undefined4 *)pcVar9;
        pcVar9 = pcVar9 + 4;
        pcVar11 = pcVar11 + 4;
      }
      *(undefined2 *)pcVar11 = *(undefined2 *)pcVar9;
      uVar5 = 0xffffffff;
      do {
        pcVar9 = pcVar7;
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar9 = pcVar7 + 1;
        cVar1 = *pcVar7;
        pcVar7 = pcVar9;
      } while (cVar1 != '\0');
      uVar5 = ~uVar5;
      iVar4 = -1;
      pcVar7 = local_1a4;
      do {
        pcVar11 = pcVar7;
        if (iVar4 == 0) break;
        iVar4 = iVar4 + -1;
        pcVar11 = pcVar7 + 1;
        cVar1 = *pcVar7;
        pcVar7 = pcVar11;
      } while (cVar1 != '\0');
      pcVar7 = pcVar9 + -uVar5;
      pcVar9 = pcVar11 + -1;
      for (uVar6 = uVar5 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
        *(undefined4 *)pcVar9 = *(undefined4 *)pcVar7;
        pcVar7 = pcVar7 + 4;
        pcVar9 = pcVar9 + 4;
      }
      for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *pcVar9 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar9 = pcVar9 + 1;
      }
      uVar5 = 0xffffffff;
      pcVar7 = "\n\n";
      do {
        pcVar9 = pcVar7;
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar9 = pcVar7 + 1;
        cVar1 = *pcVar7;
        pcVar7 = pcVar9;
      } while (cVar1 != '\0');
      uVar5 = ~uVar5;
      iVar4 = -1;
      pcVar7 = local_1a4;
      do {
        pcVar11 = pcVar7;
        if (iVar4 == 0) break;
        iVar4 = iVar4 + -1;
        pcVar11 = pcVar7 + 1;
        cVar1 = *pcVar7;
        pcVar7 = pcVar11;
      } while (cVar1 != '\0');
      pcVar7 = pcVar9 + -uVar5;
      pcVar9 = pcVar11 + -1;
      for (uVar6 = uVar5 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
        *(undefined4 *)pcVar9 = *(undefined4 *)pcVar7;
        pcVar7 = pcVar7 + 4;
        pcVar9 = pcVar9 + 4;
      }
      for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *pcVar9 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar9 = pcVar9 + 1;
      }
      uVar5 = 0xffffffff;
      pcVar7 = *(char **)(iVar8 * 8 + 0x1000c1b4);
      do {
        pcVar9 = pcVar7;
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar9 = pcVar7 + 1;
        cVar1 = *pcVar7;
        pcVar7 = pcVar9;
      } while (cVar1 != '\0');
      uVar5 = ~uVar5;
      iVar8 = -1;
      pcVar7 = local_1a4;
      do {
        pcVar11 = pcVar7;
        if (iVar8 == 0) break;
        iVar8 = iVar8 + -1;
        pcVar11 = pcVar7 + 1;
        cVar1 = *pcVar7;
        pcVar7 = pcVar11;
      } while (cVar1 != '\0');
      pcVar7 = pcVar9 + -uVar5;
      pcVar9 = pcVar11 + -1;
      for (uVar6 = uVar5 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
        *(undefined4 *)pcVar9 = *(undefined4 *)pcVar7;
        pcVar7 = pcVar7 + 4;
        pcVar9 = pcVar9 + 4;
      }
      for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *pcVar9 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar9 = pcVar9 + 1;
      }
      FUN_10004f90(local_1a4,"Microsoft Visual C++ Runtime Library",0x12010);
      return;
    }
  }
  return;
}

/* 10003920  __setdefaultprecision  (analyzer) */
/* Library Function - Single Match
    __setdefaultprecision
   
   Library: Visual Studio 1998 Release */

void __setdefaultprecision(void)

{
  FUN_10005160((void *)0x10000,0x30000);
  return;
}

/* 10003990  FUN_10003990  (analyzer) */
/* WARNING: Removing unreachable block (ram,0x10003981) */

int FUN_10003990(void)

{
  HMODULE hModule;
  FARPROC pFVar1;
  int iVar2;
  
  hModule = GetModuleHandleA("KERNEL32");
  if ((hModule == (HMODULE)0x0) ||
     (pFVar1 = GetProcAddress(hModule,"IsProcessorFeaturePresent"), pFVar1 == (FARPROC)0x0)) {
    return 0;
  }
  iVar2 = (*pFVar1)(0);
  return iVar2;
}

/* 100039c0  FUN_100039c0  (code operand) */
void __cdecl FUN_100039c0(char *param_1)

{
  char cVar1;
  char cVar2;
  uint uVar3;
  
  uVar3 = FUN_10005350((int)*param_1);
  if (uVar3 != 0x65) {
    do {
      param_1 = param_1 + 1;
      if (DAT_1000e3d0 < 2) {
        uVar3 = (byte)PTR_DAT_1000e3e0[*param_1 * 2] & 4;
      }
      else {
        uVar3 = FUN_100052b0((int)*param_1,4);
      }
    } while (uVar3 != 0);
  }
  cVar2 = *param_1;
  *param_1 = DAT_1000e3d4;
  do {
    param_1 = param_1 + 1;
    cVar1 = *param_1;
    *param_1 = cVar2;
    cVar2 = cVar1;
  } while (*param_1 != '\0');
  return;
}

/* 10003a20  FUN_10003a20  (code operand) */
void __cdecl FUN_10003a20(char *param_1)

{
  char *pcVar1;
  char cVar2;
  char *pcVar3;
  char *pcVar4;
  
  cVar2 = *param_1;
  while ((cVar2 != '\0' && (cVar2 != DAT_1000e3d4))) {
    pcVar3 = param_1 + 1;
    param_1 = param_1 + 1;
    cVar2 = *pcVar3;
  }
  pcVar3 = param_1 + 1;
  if (*param_1 != '\0') {
    cVar2 = *pcVar3;
    while (((cVar2 != '\0' && (cVar2 != 'e')) && (cVar2 != 'E'))) {
      pcVar1 = pcVar3 + 1;
      pcVar3 = pcVar3 + 1;
      cVar2 = *pcVar1;
    }
    cVar2 = pcVar3[-1];
    pcVar1 = pcVar3;
    while (pcVar4 = pcVar1 + -1, cVar2 == '0') {
      cVar2 = pcVar1[-2];
      pcVar1 = pcVar4;
    }
    if (*pcVar4 == DAT_1000e3d4) {
      pcVar4 = pcVar1 + -2;
    }
    cVar2 = *pcVar3;
    pcVar4 = pcVar4 + 1;
    *pcVar4 = cVar2;
    while (cVar2 != '\0') {
      pcVar3 = pcVar3 + 1;
      cVar2 = *pcVar3;
      pcVar4 = pcVar4 + 1;
      *pcVar4 = cVar2;
    }
  }
  return;
}

/* 10003a90  FUN_10003a90  (code operand) */
undefined4 __cdecl FUN_10003a90(double *param_1)

{
  if (0.0 <= *param_1) {
    return 1;
  }
  return 0;
}

/* 10003ab0  FUN_10003ab0  (code operand) */
void __cdecl FUN_10003ab0(int param_1,uint *param_2,byte *param_3)

{
  uint local_8;
  uint local_4;
  
  if (param_1 == 0) {
    FUN_100059c0((uint *)&param_3,param_3);
    *param_2 = (uint)param_3;
    return;
  }
  FUN_10005980(&local_8,param_3);
  *param_2 = local_8;
  param_2[1] = local_4;
  return;
}

/* 10003b10  FUN_10003b10  (analyzer) */
undefined1 * __cdecl FUN_10003b10(uint *param_1,undefined1 *param_2,int param_3,int param_4)

{
  int local_28 [4];
  char local_18 [24];
  
  FUN_10005aa0(*param_1,param_1[1],local_28,local_18);
  FUN_10005a00(param_2 + (uint)(local_28[0] == 0x2d) + (uint)(0 < param_3),param_3 + 1,(int)local_28
              );
  FUN_10003b90(param_2,param_3,param_4,local_28,'\0');
  return param_2;
}

/* 10003b90  FUN_10003b90  (analyzer) */
undefined1 * __cdecl
FUN_10003b90(undefined1 *param_1,int param_2,int param_3,int *param_4,char param_5)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  
  if (param_5 != '\0') {
    FUN_10003ef0(param_1 + (*param_4 == 0x2d),(uint)(0 < param_2));
  }
  puVar1 = param_1;
  if (*param_4 == 0x2d) {
    *param_1 = 0x2d;
    puVar1 = param_1 + 1;
  }
  if (0 < param_2) {
    *puVar1 = puVar1[1];
    puVar1 = puVar1 + 1;
    *puVar1 = DAT_1000e3d4;
  }
  puVar3 = (undefined4 *)(puVar1 + param_2 + (uint)(param_5 == '\0'));
  *puVar3 = 0x30302b65;
  *(undefined2 *)(puVar3 + 1) = 0x30;
  if (param_3 != 0) {
    *(undefined1 *)puVar3 = 0x45;
  }
  if (*(char *)param_4[3] != '0') {
    iVar2 = param_4[1] + -1;
    if (iVar2 < 0) {
      iVar2 = -iVar2;
      *(undefined1 *)((int)puVar3 + 1) = 0x2d;
    }
    if (99 < iVar2) {
      *(char *)((int)puVar3 + 2) = *(char *)((int)puVar3 + 2) + (char)(iVar2 / 100);
      iVar2 = iVar2 % 100;
    }
    if (9 < iVar2) {
      *(char *)((int)puVar3 + 3) = *(char *)((int)puVar3 + 3) + (char)(iVar2 / 10);
      iVar2 = iVar2 % 10;
    }
    *(char *)(puVar3 + 1) = *(char *)(puVar3 + 1) + (char)iVar2;
  }
  return param_1;
}

/* 10003c90  FUN_10003c90  (analyzer) */
char * __cdecl FUN_10003c90(uint *param_1,char *param_2,uint param_3)

{
  int local_28;
  int local_24;
  char local_18 [24];
  
  FUN_10005aa0(*param_1,param_1[1],&local_28,local_18);
  FUN_10005a00(param_2 + (local_28 == 0x2d),local_24 + param_3,(int)&local_28);
  FUN_10003d00(param_2,param_3,&local_28,'\0');
  return param_2;
}

/* 10003d00  FUN_10003d00  (analyzer) */
char * __cdecl FUN_10003d00(char *param_1,uint param_2,int *param_3,char param_4)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  char *pcVar4;
  
  iVar1 = param_3[1];
  uVar3 = iVar1 - 1;
  if ((param_4 != '\0') && (iVar2 = *param_3, uVar3 == param_2)) {
    param_1[uVar3 + (iVar2 == 0x2d)] = '0';
    param_1[iVar1 + (uint)(iVar2 == 0x2d)] = '\0';
  }
  pcVar4 = param_1;
  if (*param_3 == 0x2d) {
    *param_1 = '-';
    pcVar4 = param_1 + 1;
  }
  if (param_3[1] < 1) {
    FUN_10003ef0(pcVar4,1);
    *pcVar4 = '0';
    pcVar4 = pcVar4 + 1;
  }
  else {
    pcVar4 = pcVar4 + param_3[1];
  }
  if (0 < (int)param_2) {
    FUN_10003ef0(pcVar4,1);
    *pcVar4 = DAT_1000e3d4;
    iVar1 = param_3[1];
    if (iVar1 < 0) {
      if ((param_4 != '\0') || (-iVar1 <= (int)param_2)) {
        param_2 = -iVar1;
      }
      FUN_10003ef0(pcVar4 + 1,param_2);
      uVar3 = param_2 >> 2;
      pcVar4 = pcVar4 + 1;
      while (uVar3 != 0) {
        uVar3 = uVar3 - 1;
        builtin_strncpy(pcVar4,"0000",4);
        pcVar4 = pcVar4 + 4;
      }
      for (uVar3 = param_2 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
        *pcVar4 = '0';
        pcVar4 = pcVar4 + 1;
      }
    }
  }
  return param_1;
}

/* 10003dc0  FUN_10003dc0  (analyzer) */
void __cdecl FUN_10003dc0(uint *param_1,char *param_2,uint param_3,int param_4)

{
  int iVar1;
  char cVar2;
  char *pcVar3;
  int local_28;
  int local_24;
  char local_18 [24];
  
  FUN_10005aa0(*param_1,param_1[1],&local_28,local_18);
  iVar1 = local_24 + -1;
  pcVar3 = param_2 + (local_28 == 0x2d);
  FUN_10005a00(pcVar3,param_3,(int)&local_28);
  local_24 = local_24 + -1;
  if ((local_24 < -4) || ((int)param_3 <= local_24)) {
    FUN_10003b90(param_2,param_3,param_4,&local_28,'\x01');
    return;
  }
  if (iVar1 < local_24) {
    cVar2 = *pcVar3;
    while (cVar2 != '\0') {
      cVar2 = pcVar3[1];
      pcVar3 = pcVar3 + 1;
    }
    pcVar3[-1] = '\0';
  }
  FUN_10003d00(param_2,param_3,&local_28,'\x01');
  return;
}

/* 10003e80  FUN_10003e80  (code operand) */
void __cdecl FUN_10003e80(uint *param_1,char *param_2,int param_3,uint param_4,int param_5)

{
  if ((param_3 == 0x65) || (param_3 == 0x45)) {
    FUN_10003b10(param_1,param_2,param_4,param_5);
    return;
  }
  if (param_3 == 0x66) {
    FUN_10003c90(param_1,param_2,param_4);
    return;
  }
  FUN_10003dc0(param_1,param_2,param_4,param_5);
  return;
}

/* 10003ef0  FUN_10003ef0  (analyzer) */
void __cdecl FUN_10003ef0(char *param_1,int param_2)

{
  char cVar1;
  uint uVar2;
  char *pcVar3;
  
  if (param_2 != 0) {
    uVar2 = 0xffffffff;
    pcVar3 = param_1;
    do {
      if (uVar2 == 0) break;
      uVar2 = uVar2 - 1;
      cVar1 = *pcVar3;
      pcVar3 = pcVar3 + 1;
    } while (cVar1 != '\0');
    FUN_10005bf0((undefined4 *)(param_1 + param_2),(undefined4 *)param_1,~uVar2);
  }
  return;
}

/* 10003f20  FUN_10003f20  (analyzer) */
void FUN_10003f20(void)

{
  InitializeCriticalSection((LPCRITICAL_SECTION)PTR_DAT_1000c29c);
  InitializeCriticalSection((LPCRITICAL_SECTION)PTR_DAT_1000c28c);
  InitializeCriticalSection((LPCRITICAL_SECTION)PTR_DAT_1000c27c);
  InitializeCriticalSection((LPCRITICAL_SECTION)PTR_DAT_1000c25c);
  return;
}

/* 10003f50  FUN_10003f50  (analyzer) */
void FUN_10003f50(void)

{
  undefined **ppuVar1;
  
  ppuVar1 = (undefined **)&DAT_1000c258;
  do {
    if (((((LPCRITICAL_SECTION)*ppuVar1 != (LPCRITICAL_SECTION)0x0) &&
         (ppuVar1 != &PTR_DAT_1000c29c)) && (ppuVar1 != &PTR_DAT_1000c28c)) &&
       ((ppuVar1 != &PTR_DAT_1000c27c && (ppuVar1 != &PTR_DAT_1000c25c)))) {
      DeleteCriticalSection((LPCRITICAL_SECTION)*ppuVar1);
      FUN_10004200(*ppuVar1);
    }
    ppuVar1 = ppuVar1 + 1;
  } while ((int)ppuVar1 < 0x1000c318);
  DeleteCriticalSection((LPCRITICAL_SECTION)PTR_DAT_1000c27c);
  DeleteCriticalSection((LPCRITICAL_SECTION)PTR_DAT_1000c28c);
  DeleteCriticalSection((LPCRITICAL_SECTION)PTR_DAT_1000c29c);
  DeleteCriticalSection((LPCRITICAL_SECTION)PTR_DAT_1000c25c);
  return;
}

/* 10003fd0  FUN_10003fd0  (analyzer) */
void __cdecl FUN_10003fd0(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  
  if ((&DAT_1000c258)[param_1] == 0) {
    lpCriticalSection = (LPCRITICAL_SECTION)FUN_10004270(0x18);
    if (lpCriticalSection == (LPCRITICAL_SECTION)0x0) {
      __amsg_exit(0x11);
    }
    FUN_10003fd0(0x11);
    if ((&DAT_1000c258)[param_1] == 0) {
      InitializeCriticalSection(lpCriticalSection);
      (&DAT_1000c258)[param_1] = lpCriticalSection;
    }
    else {
      FUN_10004200((undefined *)lpCriticalSection);
    }
    FUN_10004050(0x11);
  }
  EnterCriticalSection((LPCRITICAL_SECTION)(&DAT_1000c258)[param_1]);
  return;
}

/* 10004050  FUN_10004050  (analyzer) */
void __cdecl FUN_10004050(int param_1)

{
  LeaveCriticalSection((LPCRITICAL_SECTION)(&DAT_1000c258)[param_1]);
  return;
}

/* 10004070  FUN_10004070  (analyzer) */
void __cdecl FUN_10004070(uint param_1)

{
  if ((param_1 < 0x1000e620) || (0x1000e880 < param_1)) {
    EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x20));
    return;
  }
  FUN_10003fd0(((int)(param_1 + 0xefff19e0) >> 5) + 0x1c);
  return;
}

/* 100040b0  FUN_100040b0  (analyzer) */
void __cdecl FUN_100040b0(int param_1,int param_2)

{
  if (param_1 < 0x14) {
    FUN_10003fd0(param_1 + 0x1c);
    return;
  }
  EnterCriticalSection((LPCRITICAL_SECTION)(param_2 + 0x20));
  return;
}

/* 100040e0  FUN_100040e0  (analyzer) */
void __cdecl FUN_100040e0(uint param_1)

{
  if ((param_1 < 0x1000e620) || (0x1000e880 < param_1)) {
    LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x20));
    return;
  }
  FUN_10004050(((int)(param_1 + 0xefff19e0) >> 5) + 0x1c);
  return;
}

/* 10004120  FUN_10004120  (analyzer) */
void __cdecl FUN_10004120(int param_1,int param_2)

{
  if (param_1 < 0x14) {
    FUN_10004050(param_1 + 0x1c);
    return;
  }
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_2 + 0x20));
  return;
}

/* 10004150  FUN_10004150  (analyzer) */
int * __cdecl FUN_10004150(int param_1,int param_2)

{
  int iVar1;
  uint uVar2;
  uint dwBytes;
  int *piVar3;
  int *piVar4;
  
  dwBytes = param_2 * param_1;
  if (dwBytes < 0xffffffe1) {
    if (dwBytes == 0) {
      dwBytes = 0x10;
    }
    else {
      dwBytes = dwBytes + 0xf & 0xfffffff0;
    }
  }
  do {
    piVar3 = (int *)0x0;
    if (dwBytes < 0xffffffe1) {
      if (DAT_1000e3c4 < dwBytes) {
LAB_100041c4:
        if (piVar3 != (int *)0x0) {
          return piVar3;
        }
      }
      else {
        FUN_10003fd0(9);
        piVar3 = FUN_10004bd0(dwBytes >> 4);
        FUN_10004050(9);
        if (piVar3 != (int *)0x0) {
          piVar4 = piVar3;
          for (uVar2 = dwBytes >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
            *piVar4 = 0;
            piVar4 = piVar4 + 1;
          }
          for (uVar2 = dwBytes & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
            *(undefined1 *)piVar4 = 0;
            piVar4 = (int *)((int)piVar4 + 1);
          }
          goto LAB_100041c4;
        }
      }
      piVar3 = HeapAlloc(DAT_10011684,8,dwBytes);
    }
    if ((piVar3 != (int *)0x0) || (DAT_1000fc14 == 0)) {
      return piVar3;
    }
    iVar1 = FUN_10006020(dwBytes);
    if (iVar1 == 0) {
      return (int *)0x0;
    }
  } while( true );
}

/* 10004200  FUN_10004200  (analyzer) */
void __cdecl FUN_10004200(undefined *param_1)

{
  undefined *lpMem;
  byte *pbVar1;
  int local_4;
  
  lpMem = param_1;
  if (param_1 != (undefined *)0x0) {
    FUN_10003fd0(9);
    pbVar1 = (byte *)FUN_10004b10(lpMem,&local_4,(uint *)&param_1);
    if (pbVar1 != (byte *)0x0) {
      FUN_10004b70(local_4,(int)param_1,pbVar1);
      FUN_10004050(9);
      return;
    }
    FUN_10004050(9);
    HeapFree(DAT_10011684,0,lpMem);
  }
  return;
}

/* 10004270  FUN_10004270  (analyzer) */
void __cdecl FUN_10004270(uint param_1)

{
  FUN_10004290(param_1,DAT_1000fc14);
  return;
}

/* 10004290  FUN_10004290  (analyzer) */
int * __cdecl FUN_10004290(uint param_1,int param_2)

{
  int *piVar1;
  int iVar2;
  
  if (param_1 < 0xffffffe1) {
    if (param_1 == 0) {
      param_1 = 1;
    }
    do {
      if (param_1 < 0xffffffe1) {
        piVar1 = FUN_100042e0(param_1);
      }
      else {
        piVar1 = (int *)0x0;
      }
      if (piVar1 != (int *)0x0) {
        return piVar1;
      }
      if (param_2 == 0) {
        return (int *)0x0;
      }
      iVar2 = FUN_10006020(param_1);
    } while (iVar2 != 0);
  }
  return (int *)0x0;
}

/* 100042e0  FUN_100042e0  (analyzer) */
int * __cdecl FUN_100042e0(int param_1)

{
  int *piVar1;
  uint dwBytes;
  
  dwBytes = param_1 + 0xfU & 0xfffffff0;
  if (dwBytes <= DAT_1000e3c4) {
    FUN_10003fd0(9);
    piVar1 = FUN_10004bd0(param_1 + 0xfU >> 4);
    FUN_10004050(9);
    if (piVar1 != (int *)0x0) {
      return piVar1;
    }
  }
  piVar1 = HeapAlloc(DAT_10011684,0,dwBytes);
  return piVar1;
}

/* 10004340  FUN_10004340  (analyzer) */
int __cdecl
FUN_10004340(LCID param_1,DWORD param_2,char *param_3,LPWSTR param_4,LPWSTR param_5,int param_6,
            UINT param_7,int param_8)

{
  int iVar1;
  LPWSTR cbMultiByte;
  LPWSTR lpWideCharStr;
  int iVar2;
  
  if (DAT_1000fbf0 == 0) {
    iVar1 = LCMapStringW(0,0x100,L"",1,(LPWSTR)0x0,0);
    if (iVar1 == 0) {
      iVar1 = LCMapStringA(0,0x100,"",1,(LPSTR)0x0,0);
      if (iVar1 == 0) {
        return 0;
      }
      DAT_1000fbf0 = 2;
    }
    else {
      DAT_1000fbf0 = 1;
    }
  }
  if ((int)param_4 < 1) {
    cbMultiByte = param_4;
  }
  else {
    cbMultiByte = (LPWSTR)FUN_10004570(param_3,(int)param_4);
  }
  if (DAT_1000fbf0 == 2) {
    iVar1 = LCMapStringA(param_1,param_2,param_3,(int)cbMultiByte,(LPSTR)param_5,param_6);
    return iVar1;
  }
  if (DAT_1000fbf0 != 1) {
    return DAT_1000fbf0;
  }
  param_4 = (LPWSTR)0x0;
  if (param_7 == 0) {
    param_7 = DAT_1000fbe8;
  }
  iVar1 = MultiByteToWideChar(param_7,(-(uint)(param_8 != 0) & 8) + 1,param_3,(int)cbMultiByte,
                              (LPWSTR)0x0,0);
  if (iVar1 == 0) {
    return 0;
  }
  lpWideCharStr = (LPWSTR)FUN_10004270(iVar1 * 2);
  if (lpWideCharStr == (LPWSTR)0x0) {
    return 0;
  }
  iVar2 = MultiByteToWideChar(param_7,1,param_3,(int)cbMultiByte,lpWideCharStr,iVar1);
  if ((iVar2 != 0) &&
     (iVar2 = LCMapStringW(param_1,param_2,lpWideCharStr,iVar1,(LPWSTR)0x0,0), iVar2 != 0)) {
    if ((param_2 & 0x400) == 0) {
      param_4 = (LPWSTR)FUN_10004270(iVar2 * 2);
      if ((param_4 == (LPWSTR)0x0) ||
         (iVar1 = LCMapStringW(param_1,param_2,lpWideCharStr,iVar1,param_4,iVar2), iVar1 == 0))
      goto LAB_10004548;
      if (param_6 == 0) {
        iVar2 = WideCharToMultiByte(param_7,0x220,param_4,iVar2,(LPSTR)0x0,0,(LPCSTR)0x0,(LPBOOL)0x0
                                   );
        iVar1 = iVar2;
      }
      else {
        iVar2 = WideCharToMultiByte(param_7,0x220,param_4,iVar2,(LPSTR)param_5,param_6,(LPCSTR)0x0,
                                    (LPBOOL)0x0);
        iVar1 = iVar2;
      }
    }
    else {
      if (param_6 == 0) goto LAB_100044af;
      if (param_6 < iVar2) goto LAB_10004548;
      iVar1 = LCMapStringW(param_1,param_2,lpWideCharStr,iVar1,param_5,param_6);
    }
    if (iVar1 != 0) {
LAB_100044af:
      FUN_10004200((undefined *)lpWideCharStr);
      FUN_10004200((undefined *)param_4);
      return iVar2;
    }
  }
LAB_10004548:
  FUN_10004200((undefined *)lpWideCharStr);
  FUN_10004200((undefined *)param_4);
  return 0;
}

/* 10004570  FUN_10004570  (analyzer) */
int __cdecl FUN_10004570(char *param_1,int param_2)

{
  char *pcVar1;
  int iVar2;
  
  iVar2 = param_2;
  for (pcVar1 = param_1; (iVar2 != 0 && (iVar2 = iVar2 + -1, *pcVar1 != '\0')); pcVar1 = pcVar1 + 1)
  {
  }
  if (*pcVar1 == '\0') {
    return (int)pcVar1 - (int)param_1;
  }
  return param_2;
}

/* 100045a0  FUN_100045a0  (analyzer) */
BOOL __thiscall
FUN_100045a0(void *this,DWORD param_1,LPCWSTR param_2,int param_3,LPWORD param_4,UINT param_5,
            LCID param_6)

{
  BOOL BVar1;
  int cbMultiByte;
  int *lpMultiByteStr;
  int iVar2;
  LPWORD lpCharType;
  void *local_4;
  
  lpCharType = (LPWORD)0x0;
  local_4 = this;
  if (DAT_1000fbf4 == (void *)0x0) {
    BVar1 = GetStringTypeW(1,L"",1,(LPWORD)&local_4);
    if (BVar1 == 0) {
      BVar1 = GetStringTypeA(0,1,"",1,(LPWORD)&local_4);
      if (BVar1 == 0) {
        return 0;
      }
      DAT_1000fbf4 = (void *)0x2;
    }
    else {
      DAT_1000fbf4 = (void *)0x1;
    }
  }
  if (DAT_1000fbf4 == (void *)0x1) {
    BVar1 = GetStringTypeW(param_1,param_2,param_3,param_4);
    return BVar1;
  }
  local_4 = DAT_1000fbf4;
  if (DAT_1000fbf4 == (void *)0x2) {
    local_4 = (void *)0x0;
    if (param_5 == 0) {
      param_5 = DAT_1000fbe8;
    }
    cbMultiByte = WideCharToMultiByte(param_5,0x220,param_2,param_3,(LPSTR)0x0,0,(LPCSTR)0x0,
                                      (LPBOOL)0x0);
    if (cbMultiByte == 0) {
      return 0;
    }
    lpMultiByteStr = FUN_10004150(1,cbMultiByte);
    if (lpMultiByteStr == (int *)0x0) {
      return 0;
    }
    iVar2 = WideCharToMultiByte(param_5,0x220,param_2,param_3,(LPSTR)lpMultiByteStr,cbMultiByte,
                                (LPCSTR)0x0,(LPBOOL)0x0);
    if ((iVar2 != 0) &&
       (lpCharType = (LPWORD)FUN_10004270(cbMultiByte * 2 + 2), lpCharType != (LPWORD)0x0)) {
      if (param_6 == 0) {
        param_6 = DAT_1000fbd8;
      }
      lpCharType[param_3] = 0xffff;
      lpCharType[param_3 + -1] = 0xffff;
      local_4 = (void *)GetStringTypeA(param_6,param_1,(LPCSTR)lpMultiByteStr,cbMultiByte,lpCharType
                                      );
      if ((lpCharType[param_3 + -1] == 0xffff) || (lpCharType[param_3] != 0xffff)) {
        local_4 = (void *)0x0;
      }
      else {
        FUN_10005bf0((undefined4 *)param_4,(undefined4 *)lpCharType,param_3 * 2);
      }
    }
    FUN_10004200((undefined *)lpMultiByteStr);
    FUN_10004200((undefined *)lpCharType);
  }
  return (BOOL)local_4;
}

/* 10004730  FUN_10004730  (analyzer) */
BOOL __cdecl
FUN_10004730(DWORD param_1,LPCSTR param_2,int param_3,LPWORD param_4,UINT param_5,LCID param_6,
            int param_7)

{
  BOOL BVar1;
  int iVar2;
  LPWSTR lpWideCharStr;
  WORD local_2;
  
  lpWideCharStr = (LPWSTR)0x0;
  if (DAT_1000fbf8 == 0) {
    BVar1 = GetStringTypeW(1,L"",1,&local_2);
    if (BVar1 == 0) {
      BVar1 = GetStringTypeA(0,1,"",1,&local_2);
      if (BVar1 == 0) {
        return 0;
      }
      DAT_1000fbf8 = 2;
    }
    else {
      DAT_1000fbf8 = 1;
    }
  }
  if (DAT_1000fbf8 == 2) {
    if (param_6 == 0) {
      param_6 = DAT_1000fbd8;
    }
    BVar1 = GetStringTypeA(param_6,param_1,param_2,param_3,param_4);
    return BVar1;
  }
  param_6 = DAT_1000fbf8;
  if (DAT_1000fbf8 == 1) {
    param_6 = 0;
    if (param_5 == 0) {
      param_5 = DAT_1000fbe8;
    }
    iVar2 = MultiByteToWideChar(param_5,(-(uint)(param_7 != 0) & 8) + 1,param_2,param_3,(LPWSTR)0x0,
                                0);
    if (iVar2 != 0) {
      lpWideCharStr = (LPWSTR)FUN_10004150(2,iVar2);
      if (lpWideCharStr != (LPWSTR)0x0) {
        iVar2 = MultiByteToWideChar(param_5,1,param_2,param_3,lpWideCharStr,iVar2);
        if (iVar2 != 0) {
          BVar1 = GetStringTypeW(param_1,lpWideCharStr,iVar2,param_4);
          FUN_10004200((undefined *)lpWideCharStr);
          return BVar1;
        }
      }
    }
    FUN_10004200((undefined *)lpWideCharStr);
  }
  return param_6;
}

/* 10004870  FUN_10004870  (analyzer) */
undefined ** FUN_10004870(void)

{
  bool bVar1;
  undefined4 *lpAddress;
  LPVOID pvVar2;
  int iVar3;
  undefined **ppuVar4;
  undefined **lpMem;
  undefined4 *puVar5;
  
  if (DAT_1000c3b0 == -1) {
    lpMem = &PTR_LOOP_1000c3a0;
  }
  else {
    lpMem = HeapAlloc(DAT_10011684,0,0x2020);
    if (lpMem == (undefined **)0x0) {
      return (undefined **)0x0;
    }
  }
  lpAddress = VirtualAlloc((LPVOID)0x0,0x400000,0x2000,4);
  if (lpAddress != (undefined4 *)0x0) {
    pvVar2 = VirtualAlloc(lpAddress,0x10000,0x1000,4);
    if (pvVar2 != (LPVOID)0x0) {
      if (lpMem == &PTR_LOOP_1000c3a0) {
        if (PTR_LOOP_1000c3a0 == (undefined *)0x0) {
          PTR_LOOP_1000c3a0 = (undefined *)&PTR_LOOP_1000c3a0;
        }
        if (PTR_LOOP_1000c3a4 == (undefined *)0x0) {
          PTR_LOOP_1000c3a4 = (undefined *)&PTR_LOOP_1000c3a0;
        }
      }
      else {
        *lpMem = (undefined *)&PTR_LOOP_1000c3a0;
        lpMem[1] = PTR_LOOP_1000c3a4;
        PTR_LOOP_1000c3a4 = (undefined *)lpMem;
        *(undefined ***)lpMem[1] = lpMem;
      }
      lpMem[5] = (undefined *)(lpAddress + 0x100000);
      lpMem[4] = (undefined *)lpAddress;
      lpMem[2] = (undefined *)(lpMem + 6);
      lpMem[3] = (undefined *)(lpMem + 0x26);
      iVar3 = 0;
      ppuVar4 = lpMem + 6;
      do {
        bVar1 = 0xf < iVar3;
        iVar3 = iVar3 + 1;
        *ppuVar4 = (undefined *)((bVar1 - 1 & 0xf1) - 1);
        ppuVar4[1] = (undefined *)0xf1;
        ppuVar4 = ppuVar4 + 2;
      } while (iVar3 < 0x400);
      puVar5 = lpAddress;
      for (iVar3 = 0x4000; iVar3 != 0; iVar3 = iVar3 + -1) {
        *puVar5 = 0;
        puVar5 = puVar5 + 1;
      }
      if (lpAddress < lpMem[4] + 0x10000) {
        do {
          lpAddress[1] = 0xf0;
          *lpAddress = lpAddress + 2;
          *(undefined1 *)(lpAddress + 0x3e) = 0xff;
          lpAddress = lpAddress + 0x400;
        } while (lpAddress < lpMem[4] + 0x10000);
      }
      return lpMem;
    }
    VirtualFree(lpAddress,0,0x8000);
  }
  if (lpMem != &PTR_LOOP_1000c3a0) {
    HeapFree(DAT_10011684,0,lpMem);
  }
  return (undefined **)0x0;
}

/* 100049e0  FUN_100049e0  (analyzer) */
void __cdecl FUN_100049e0(undefined **param_1)

{
  VirtualFree(param_1[4],0,0x8000);
  if ((undefined **)PTR_LOOP_1000e3c0 == param_1) {
    PTR_LOOP_1000e3c0 = param_1[1];
  }
  if (param_1 == &PTR_LOOP_1000c3a0) {
    DAT_1000c3b0 = 0xffffffff;
    return;
  }
  *(undefined **)param_1[1] = *param_1;
  *(undefined **)(*param_1 + 4) = param_1[1];
  HeapFree(DAT_10011684,0,param_1);
  return;
}

/* 10004a40  FUN_10004a40  (analyzer) */
void __cdecl FUN_10004a40(int param_1)

{
  BOOL BVar1;
  undefined **ppuVar2;
  int iVar3;
  int iVar4;
  undefined **ppuVar5;
  undefined **ppuVar6;
  
  ppuVar6 = (undefined **)PTR_LOOP_1000c3a4;
  do {
    ppuVar5 = ppuVar6;
    if (ppuVar6[4] != (undefined *)0xffffffff) {
      iVar4 = 0;
      ppuVar5 = ppuVar6 + 0x804;
      iVar3 = 0x3ff000;
      do {
        if (*ppuVar5 == (undefined *)0xf0) {
          BVar1 = VirtualFree(ppuVar6[4] + iVar3,0x1000,0x4000);
          if (BVar1 != 0) {
            *ppuVar5 = (undefined *)0xffffffff;
            DAT_1000fbfc = DAT_1000fbfc + -1;
            if (((undefined **)ppuVar6[3] == (undefined **)0x0) || (ppuVar5 < ppuVar6[3])) {
              ppuVar6[3] = (undefined *)ppuVar5;
            }
            iVar4 = iVar4 + 1;
            param_1 = param_1 + -1;
            if (param_1 == 0) break;
          }
        }
        iVar3 = iVar3 + -0x1000;
        ppuVar5 = ppuVar5 + -2;
      } while (-1 < iVar3);
      ppuVar5 = (undefined **)ppuVar6[1];
      if ((iVar4 != 0) && (ppuVar6[6] == (undefined *)0xffffffff)) {
        iVar3 = 1;
        ppuVar2 = ppuVar6 + 8;
        do {
          if (*ppuVar2 != (undefined *)0xffffffff) break;
          iVar3 = iVar3 + 1;
          ppuVar2 = ppuVar2 + 2;
        } while (iVar3 < 0x400);
        if (iVar3 == 0x400) {
          FUN_100049e0(ppuVar6);
        }
      }
    }
    if ((ppuVar5 == (undefined **)PTR_LOOP_1000c3a4) || (ppuVar6 = ppuVar5, param_1 < 1)) {
      return;
    }
  } while( true );
}

/* 10004b10  FUN_10004b10  (analyzer) */
int __cdecl FUN_10004b10(undefined *param_1,undefined4 *param_2,uint *param_3)

{
  undefined **ppuVar1;
  uint uVar2;
  
  ppuVar1 = &PTR_LOOP_1000c3a0;
  while ((param_1 <= ppuVar1[4] || (ppuVar1[5] <= param_1))) {
    ppuVar1 = (undefined **)*ppuVar1;
    if (ppuVar1 == &PTR_LOOP_1000c3a0) {
      return 0;
    }
  }
  if (((uint)param_1 & 0xf) != 0) {
    return 0;
  }
  if (((uint)param_1 & 0xfff) < 0x100) {
    return 0;
  }
  *param_2 = ppuVar1;
  uVar2 = (uint)param_1 & 0xfffff000;
  *param_3 = uVar2;
  return ((int)(param_1 + (-0x100 - uVar2)) >> 4) + 8 + uVar2;
}

/* 10004b70  FUN_10004b70  (analyzer) */
void __cdecl FUN_10004b70(int param_1,int param_2,byte *param_3)

{
  int *piVar1;
  int iVar2;
  
  iVar2 = param_2 - *(int *)(param_1 + 0x10) >> 0xc;
  piVar1 = (int *)(param_1 + 0x18 + iVar2 * 8);
  *piVar1 = *(int *)(param_1 + 0x18 + iVar2 * 8) + (uint)*param_3;
  *param_3 = 0;
  piVar1[1] = 0xf1;
  if ((*piVar1 == 0xf0) && (DAT_1000fbfc = DAT_1000fbfc + 1, DAT_1000fbfc == 0x20)) {
    FUN_10004a40(0x10);
  }
  return;
}

/* 10004bd0  FUN_10004bd0  (analyzer) */
int * __cdecl FUN_10004bd0(uint param_1)

{
  undefined **ppuVar1;
  uint *puVar2;
  undefined **ppuVar3;
  undefined *puVar4;
  int *piVar5;
  undefined **ppuVar6;
  undefined **ppuVar7;
  int *piVar8;
  int iVar9;
  uint *puVar10;
  int *piVar11;
  bool bVar12;
  
  piVar11 = (int *)PTR_LOOP_1000e3c0;
  do {
    if (piVar11[4] != -1) {
      puVar10 = (uint *)piVar11[2];
      piVar8 = (int *)(((int)puVar10 + (-0x18 - (int)piVar11) >> 3) * 0x1000 + piVar11[4]);
      for (; puVar10 < piVar11 + 0x806; puVar10 = puVar10 + 2) {
        if (((int)param_1 <= (int)*puVar10) && (param_1 < puVar10[1])) {
          piVar5 = (int *)FUN_10004e10(piVar8,*puVar10,param_1);
          if (piVar5 != (int *)0x0) {
            PTR_LOOP_1000e3c0 = (undefined *)piVar11;
            *puVar10 = *puVar10 - param_1;
            piVar11[2] = (int)puVar10;
            return piVar5;
          }
          puVar10[1] = param_1;
        }
        piVar8 = piVar8 + 0x400;
      }
      puVar2 = (uint *)piVar11[2];
      piVar8 = (int *)piVar11[4];
      for (puVar10 = (uint *)(piVar11 + 6); puVar10 < puVar2; puVar10 = puVar10 + 2) {
        if (((int)param_1 <= (int)*puVar10) && (param_1 < puVar10[1])) {
          piVar5 = (int *)FUN_10004e10(piVar8,*puVar10,param_1);
          if (piVar5 != (int *)0x0) {
            PTR_LOOP_1000e3c0 = (undefined *)piVar11;
            *puVar10 = *puVar10 - param_1;
            piVar11[2] = (int)puVar10;
            return piVar5;
          }
          puVar10[1] = param_1;
        }
        piVar8 = piVar8 + 0x400;
      }
    }
    piVar11 = (int *)*piVar11;
  } while (piVar11 != (int *)PTR_LOOP_1000e3c0);
  ppuVar7 = &PTR_LOOP_1000c3a0;
  while ((ppuVar7[4] == (undefined *)0xffffffff || (ppuVar7[3] == (undefined *)0x0))) {
    ppuVar7 = (undefined **)*ppuVar7;
    if (ppuVar7 == &PTR_LOOP_1000c3a0) {
      ppuVar7 = FUN_10004870();
      if (ppuVar7 == (undefined **)0x0) {
        return (int *)0x0;
      }
      piVar11 = (int *)ppuVar7[4];
      *(char *)(piVar11 + 2) = (char)param_1;
      PTR_LOOP_1000e3c0 = (undefined *)ppuVar7;
      *piVar11 = (int)piVar11 + param_1 + 8;
      piVar11[1] = 0xf0 - param_1;
      ppuVar7[6] = ppuVar7[6] + -(param_1 & 0xff);
      return piVar11 + 0x40;
    }
  }
  ppuVar3 = (undefined **)ppuVar7[3];
  puVar4 = *ppuVar3;
  piVar11 = (int *)(ppuVar7[4] + ((int)ppuVar3 + (-0x18 - (int)ppuVar7) >> 3) * 0x1000);
  ppuVar6 = ppuVar3;
  for (iVar9 = 0; (puVar4 == (undefined *)0xffffffff && (iVar9 < 0x10)); iVar9 = iVar9 + 1) {
    puVar4 = ppuVar6[2];
    ppuVar6 = ppuVar6 + 2;
  }
  piVar8 = VirtualAlloc(piVar11,iVar9 << 0xc,0x1000,4);
  if (piVar8 != piVar11) {
    return (int *)0x0;
  }
  ppuVar6 = ppuVar3;
  if (0 < iVar9) {
    piVar8 = piVar11 + 1;
    do {
      *piVar8 = 0xf0;
      piVar8[-1] = (int)(piVar8 + 1);
      *(undefined1 *)(piVar8 + 0x3d) = 0xff;
      *ppuVar6 = (undefined *)0xf0;
      ppuVar6[1] = (undefined *)0xf1;
      piVar8 = piVar8 + 0x400;
      ppuVar6 = ppuVar6 + 2;
      iVar9 = iVar9 + -1;
    } while (iVar9 != 0);
  }
  ppuVar1 = ppuVar7 + 0x806;
  bVar12 = false;
  if (ppuVar6 < ppuVar1) {
    do {
      if (*ppuVar6 == (undefined *)0xffffffff) break;
      ppuVar6 = ppuVar6 + 2;
    } while (ppuVar6 < ppuVar1);
    bVar12 = ppuVar6 < ppuVar1;
  }
  PTR_LOOP_1000e3c0 = (undefined *)ppuVar7;
  ppuVar7[3] = (undefined *)(-(uint)bVar12 & (uint)ppuVar6);
  *(char *)(piVar11 + 2) = (char)param_1;
  ppuVar7[2] = (undefined *)ppuVar3;
  *ppuVar3 = *ppuVar3 + -param_1;
  piVar11[1] = piVar11[1] - param_1;
  *piVar11 = (int)piVar11 + param_1 + 8;
  return piVar11 + 0x40;
}

/* 10004e10  FUN_10004e10  (analyzer) */
int __cdecl FUN_10004e10(int *param_1,uint param_2,uint param_3)

{
  byte bVar1;
  byte *pbVar2;
  byte *pbVar3;
  byte *pbVar4;
  uint uVar5;
  byte *pbVar6;
  
  pbVar2 = (byte *)*param_1;
  if (param_3 <= (uint)param_1[1]) {
    *pbVar2 = (byte)param_3;
    if (pbVar2 + param_3 < param_1 + 0x3e) {
      *param_1 = *param_1 + param_3;
      param_1[1] = param_1[1] - param_3;
    }
    else {
      param_1[1] = 0;
      *param_1 = (int)(param_1 + 2);
    }
    return (int)(pbVar2 + 8) * 0x10 + (int)param_1 * -0xf;
  }
  pbVar6 = pbVar2;
  if (pbVar2[param_1[1]] != 0) {
    pbVar6 = pbVar2 + param_1[1];
  }
  if (pbVar6 + param_3 < param_1 + 0x3e) {
    do {
      if (*pbVar6 == 0) {
        pbVar3 = pbVar6 + 1;
        uVar5 = 1;
        bVar1 = pbVar6[1];
        while (bVar1 == 0) {
          pbVar3 = pbVar3 + 1;
          uVar5 = uVar5 + 1;
          bVar1 = *pbVar3;
        }
        if (param_3 <= uVar5) {
          if (pbVar6 + param_3 < param_1 + 0x3e) {
            *param_1 = (int)(pbVar6 + param_3);
            param_1[1] = uVar5 - param_3;
            goto LAB_10004f66;
          }
          *param_1 = (int)(param_1 + 2);
          goto LAB_10004f5f;
        }
        if (pbVar6 == pbVar2) {
          param_1[1] = uVar5;
        }
        else {
          param_2 = param_2 - uVar5;
          if (param_2 < param_3) {
            return 0;
          }
        }
      }
      else {
        pbVar3 = pbVar6 + *pbVar6;
      }
      pbVar6 = pbVar3;
    } while (pbVar3 + param_3 < param_1 + 0x3e);
  }
  pbVar3 = (byte *)(param_1 + 2);
  pbVar6 = pbVar3;
  if (pbVar3 < pbVar2) {
    while (pbVar6 + param_3 < param_1 + 0x3e) {
      if (*pbVar6 == 0) {
        pbVar4 = pbVar6 + 1;
        uVar5 = 1;
        bVar1 = pbVar6[1];
        while (bVar1 == 0) {
          pbVar4 = pbVar4 + 1;
          uVar5 = uVar5 + 1;
          bVar1 = *pbVar4;
        }
        if (param_3 <= uVar5) {
          if (pbVar6 + param_3 < param_1 + 0x3e) {
            *param_1 = (int)(pbVar6 + param_3);
            param_1[1] = uVar5 - param_3;
          }
          else {
            *param_1 = (int)pbVar3;
LAB_10004f5f:
            param_1[1] = 0;
          }
LAB_10004f66:
          *pbVar6 = (byte)param_3;
          return (int)(pbVar6 + 8) * 0x10 + (int)param_1 * -0xf;
        }
        param_2 = param_2 - uVar5;
        if (param_2 < param_3) {
          return 0;
        }
      }
      else {
        pbVar4 = pbVar6 + *pbVar6;
      }
      pbVar6 = pbVar4;
      if (pbVar2 <= pbVar4) {
        return 0;
      }
    }
  }
  return 0;
}

/* 10004f90  FUN_10004f90  (analyzer) */
int __cdecl FUN_10004f90(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  HMODULE hModule;
  int iVar1;
  
  iVar1 = 0;
  if (DAT_1000fc00 != (FARPROC)0x0) {
LAB_10004fe0:
    if (DAT_1000fc04 != (FARPROC)0x0) {
      iVar1 = (*DAT_1000fc04)();
    }
    if ((iVar1 != 0) && (DAT_1000fc08 != (FARPROC)0x0)) {
      iVar1 = (*DAT_1000fc08)(iVar1);
    }
    iVar1 = (*DAT_1000fc00)(iVar1,param_1,param_2,param_3);
    return iVar1;
  }
  hModule = LoadLibraryA("user32.dll");
  if (hModule != (HMODULE)0x0) {
    DAT_1000fc00 = GetProcAddress(hModule,"MessageBoxA");
    if (DAT_1000fc00 != (FARPROC)0x0) {
      DAT_1000fc04 = GetProcAddress(hModule,"GetActiveWindow");
      DAT_1000fc08 = GetProcAddress(hModule,"GetLastActivePopup");
      goto LAB_10004fe0;
    }
  }
  return 0;
}

/* 10005020  _strncpy  (analyzer) */
/* Library Function - Single Match
    _strncpy
   
   Libraries: Visual Studio 1998 Debug, Visual Studio 1998 Release */

char * __cdecl _strncpy(char *_Dest,char *_Source,size_t _Count)

{
  uint uVar1;
  uint uVar2;
  char cVar3;
  uint uVar4;
  uint *puVar5;
  
  if (_Count == 0) {
    return _Dest;
  }
  puVar5 = (uint *)_Dest;
  if (((uint)_Source & 3) != 0) {
    while( true ) {
      uVar4 = *(uint *)_Source;
      _Source = (char *)((int)_Source + 1);
      *(char *)puVar5 = (char)uVar4;
      puVar5 = (uint *)((int)puVar5 + 1);
      _Count = _Count - 1;
      if (_Count == 0) {
        return _Dest;
      }
      if ((char)uVar4 == '\0') break;
      if (((uint)_Source & 3) == 0) {
        uVar4 = _Count >> 2;
        goto joined_r0x1000505e;
      }
    }
    do {
      if (((uint)puVar5 & 3) == 0) {
        uVar4 = _Count >> 2;
        cVar3 = '\0';
        if (uVar4 == 0) goto LAB_1000509b;
        goto LAB_10005109;
      }
      *(char *)puVar5 = '\0';
      puVar5 = (uint *)((int)puVar5 + 1);
      _Count = _Count - 1;
    } while (_Count != 0);
    return _Dest;
  }
  uVar4 = _Count >> 2;
  if (uVar4 != 0) {
    do {
      uVar1 = *(uint *)_Source;
      uVar2 = *(uint *)_Source;
      _Source = (char *)((int)_Source + 4);
      if (((uVar1 ^ 0xffffffff ^ uVar1 + 0x7efefeff) & 0x81010100) != 0) {
        if ((char)uVar2 == '\0') {
          *puVar5 = 0;
joined_r0x10005105:
          while( true ) {
            uVar4 = uVar4 - 1;
            puVar5 = puVar5 + 1;
            if (uVar4 == 0) break;
LAB_10005109:
            *puVar5 = 0;
          }
          cVar3 = '\0';
          _Count = _Count & 3;
          if (_Count != 0) goto LAB_1000509b;
          return _Dest;
        }
        if ((char)(uVar2 >> 8) == '\0') {
          *puVar5 = uVar2 & 0xff;
          goto joined_r0x10005105;
        }
        if ((uVar2 & 0xff0000) == 0) {
          *puVar5 = uVar2 & 0xffff;
          goto joined_r0x10005105;
        }
        if ((uVar2 & 0xff000000) == 0) {
          *puVar5 = uVar2;
          goto joined_r0x10005105;
        }
      }
      *puVar5 = uVar2;
      puVar5 = puVar5 + 1;
      uVar4 = uVar4 - 1;
joined_r0x1000505e:
    } while (uVar4 != 0);
    _Count = _Count & 3;
    if (_Count == 0) {
      return _Dest;
    }
  }
  do {
    cVar3 = (char)*(uint *)_Source;
    _Source = (char *)((int)_Source + 1);
    *(char *)puVar5 = cVar3;
    puVar5 = (uint *)((int)puVar5 + 1);
    if (cVar3 == '\0') {
      while (_Count = _Count - 1, _Count != 0) {
LAB_1000509b:
        *(char *)puVar5 = cVar3;
        puVar5 = (uint *)((int)puVar5 + 1);
      }
      return _Dest;
    }
    _Count = _Count - 1;
  } while (_Count != 0);
  return _Dest;
}

/* 10005120  FUN_10005120  (analyzer) */
uint __thiscall FUN_10005120(void *this,uint param_1,uint param_2)

{
  uint uVar1;
  undefined2 in_FPUControlWord;
  undefined4 local_8;
  
  local_8 = CONCAT22((short)((uint)this >> 0x10),in_FPUControlWord);
  uVar1 = FUN_10005180(local_8);
  FUN_10005220();
  return param_2 & param_1 | ~param_2 & uVar1;
}

/* 10005160  FUN_10005160  (analyzer) */
void __cdecl FUN_10005160(void *param_1,uint param_2)

{
  FUN_10005120(param_1,(uint)param_1,param_2 & 0xfff7ffff);
  return;
}

/* 10005180  FUN_10005180  (analyzer) */
uint __cdecl FUN_10005180(uint param_1)

{
  uint uVar1;
  uint uVar2;
  
  uVar1 = 0;
  if ((param_1 & 1) != 0) {
    uVar1 = 0x10;
  }
  if ((param_1 & 4) != 0) {
    uVar1 = uVar1 | 8;
  }
  if ((param_1 & 8) != 0) {
    uVar1 = uVar1 | 4;
  }
  if ((param_1 & 0x10) != 0) {
    uVar1 = uVar1 | 2;
  }
  if ((param_1 & 0x20) != 0) {
    uVar1 = uVar1 | 1;
  }
  if ((param_1 & 2) != 0) {
    uVar1 = uVar1 | 0x80000;
  }
  uVar2 = param_1 & 0xc00;
  if (uVar2 < 0x401) {
    if (uVar2 == 0x400) {
      uVar1 = uVar1 | 0x100;
    }
  }
  else if (uVar2 == 0x800) {
    uVar1 = uVar1 | 0x200;
  }
  else if (uVar2 == 0xc00) {
    uVar1 = uVar1 | 0x300;
  }
  if ((param_1 & 0x300) == 0) {
    uVar1 = uVar1 | 0x20000;
  }
  else if ((param_1 & 0x300) == 0x200) {
    uVar1 = uVar1 | 0x10000;
  }
  if ((param_1 & 0x1000) != 0) {
    uVar1 = uVar1 | 0x40000;
  }
  return uVar1;
}

/* 10005220  FUN_10005220  (analyzer) */
void FUN_10005220(void)

{
  return;
}

/* 100052b0  FUN_100052b0  (analyzer) */
uint __cdecl FUN_100052b0(int param_1,uint param_2)

{
  int iVar1;
  BOOL BVar2;
  uint local_4;
  
  iVar1 = param_1;
  if (param_1 + 1U < 0x101) {
    return *(ushort *)(PTR_DAT_1000e3e0 + param_1 * 2) & param_2;
  }
  if ((PTR_DAT_1000e3e0[(param_1 >> 8 & 0xffU) * 2 + 1] & 0x80) == 0) {
    param_1._0_2_ = (ushort)(byte)param_1;
    iVar1 = 1;
  }
  else {
    param_1._0_2_ = CONCAT11((byte)param_1,(char)((uint)param_1 >> 8));
    param_1._3_1_ = SUB41(iVar1,3);
    param_1._0_3_ = (uint3)(ushort)param_1;
    iVar1 = 2;
  }
  BVar2 = FUN_10004730(1,(LPCSTR)&param_1,iVar1,(LPWORD)&local_4,0,0,1);
  if (BVar2 == 0) {
    return 0;
  }
  return local_4 & 0xffff & param_2;
}

/* 10005350  FUN_10005350  (analyzer) */
uint __cdecl FUN_10005350(uint param_1)

{
  bool bVar1;
  
  if (DAT_1000fbd8 == 0) {
    if ((0x40 < (int)param_1) && ((int)param_1 < 0x5b)) {
      return param_1 + 0x20;
    }
  }
  else {
    InterlockedIncrement((LONG *)&DAT_1001066c);
    bVar1 = DAT_10010668 != 0;
    if (bVar1) {
      InterlockedDecrement((LONG *)&DAT_1001066c);
      FUN_10003fd0(0x13);
    }
    param_1 = FUN_100053e0(param_1);
    if (bVar1) {
      FUN_10004050(0x13);
      return param_1;
    }
    InterlockedDecrement((LONG *)&DAT_1001066c);
  }
  return param_1;
}

/* 100053e0  FUN_100053e0  (analyzer) */
uint __cdecl FUN_100053e0(uint param_1)

{
  uint uVar1;
  uint uVar2;
  LPWSTR pWVar3;
  int iVar4;
  uint local_8 [2];
  
  uVar1 = param_1;
  if (DAT_1000fbd8 == 0) {
    if ((0x40 < (int)param_1) && ((int)param_1 < 0x5b)) {
      return param_1 + 0x20;
    }
  }
  else {
    if ((int)param_1 < 0x100) {
      if (DAT_1000e3d0 < 2) {
        uVar2 = (byte)PTR_DAT_1000e3e0[param_1 * 2] & 1;
      }
      else {
        uVar2 = FUN_100052b0(param_1,1);
      }
      if (uVar2 == 0) {
        return uVar1;
      }
    }
    uVar2 = param_1;
    if ((PTR_DAT_1000e3e0[((int)uVar1 >> 8 & 0xffU) * 2 + 1] & 0x80) == 0) {
      param_1._0_2_ = (ushort)(byte)uVar1;
      pWVar3 = (LPWSTR)0x1;
    }
    else {
      param_1._0_2_ = CONCAT11((byte)uVar1,(char)(uVar1 >> 8));
      param_1._3_1_ = SUB41(uVar2,3);
      param_1._0_3_ = (uint3)(ushort)param_1;
      pWVar3 = (LPWSTR)0x2;
    }
    iVar4 = FUN_10004340(DAT_1000fbd8,0x100,(char *)&param_1,pWVar3,(LPWSTR)local_8,3,0,1);
    if (iVar4 == 0) {
      return uVar1;
    }
    if (iVar4 == 1) {
      return local_8[0] & 0xff;
    }
    param_1 = (local_8[0] >> 8 & 0xff) << 8 | local_8[0] & 0xff;
  }
  return param_1;
}

/* 100054e0  FUN_100054e0  (analyzer) */
undefined4 __cdecl FUN_100054e0(int param_1,int param_2)

{
  byte bVar1;
  int *piVar2;
  int iVar3;
  
  bVar1 = (byte)(param_2 >> 0x1f);
  iVar3 = (int)(param_2 + (param_2 >> 0x1f & 0x1fU)) >> 5;
  if ((*(uint *)(param_1 + iVar3 * 4) &
      ~(-1 << (0x1f - ((((byte)param_2 ^ bVar1) - bVar1 & 0x1f ^ bVar1) - bVar1) & 0x1f))) != 0) {
    return 0;
  }
  iVar3 = iVar3 + 1;
  if (2 < iVar3) {
    return 1;
  }
  piVar2 = (int *)(param_1 + iVar3 * 4);
  do {
    if (*piVar2 != 0) {
      return 0;
    }
    iVar3 = iVar3 + 1;
    piVar2 = piVar2 + 1;
  } while (iVar3 < 3);
  return 1;
}

/* 10005550  FUN_10005550  (analyzer) */
void __cdecl FUN_10005550(int param_1,int param_2)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  uint *puVar4;
  
  bVar1 = (byte)(param_2 >> 0x1f);
  iVar3 = (int)(param_2 + (param_2 >> 0x1f & 0x1fU)) >> 5;
  iVar2 = FUN_10006050(*(uint *)(param_1 + iVar3 * 4),
                       1 << (0x1f - ((((byte)param_2 ^ bVar1) - bVar1 & 0x1f ^ bVar1) - bVar1) &
                            0x1f),(uint *)(param_1 + iVar3 * 4));
  iVar3 = iVar3 + -1;
  if (-1 < iVar3) {
    puVar4 = (uint *)(param_1 + iVar3 * 4);
    do {
      if (iVar2 == 0) {
        return;
      }
      iVar2 = FUN_10006050(*puVar4,1,puVar4);
      iVar3 = iVar3 + -1;
      puVar4 = puVar4 + -1;
    } while (-1 < iVar3);
  }
  return;
}

/* 100055c0  FUN_100055c0  (analyzer) */
undefined4 __cdecl FUN_100055c0(int param_1,int param_2)

{
  int iVar1;
  byte bVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 local_4;
  
  local_4 = 0;
  bVar2 = (byte)(param_2 >> 0x1f);
  bVar2 = 0x1f - ((((byte)param_2 ^ bVar2) - bVar2 & 0x1f ^ bVar2) - bVar2);
  iVar3 = (int)(param_2 + (param_2 >> 0x1f & 0x1fU)) >> 5;
  if (((*(uint *)(param_1 + iVar3 * 4) & 1 << (bVar2 & 0x1f)) != 0) &&
     (iVar1 = FUN_100054e0(param_1,param_2 + 1), iVar1 == 0)) {
    local_4 = FUN_10005550(param_1,param_2 + -1);
  }
  *(uint *)(param_1 + iVar3 * 4) = *(uint *)(param_1 + iVar3 * 4) & -1 << (bVar2 & 0x1f);
  iVar3 = iVar3 + 1;
  if (iVar3 < 3) {
    puVar4 = (undefined4 *)(param_1 + iVar3 * 4);
    for (iVar1 = 3 - iVar3; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar4 = 0;
      puVar4 = puVar4 + 1;
    }
  }
  return local_4;
}

/* 10005660  FUN_10005660  (analyzer) */
void __cdecl FUN_10005660(int param_1,undefined4 *param_2)

{
  int iVar1;
  int iVar2;
  
  iVar1 = param_1 - (int)param_2;
  iVar2 = 3;
  do {
    *(undefined4 *)((int)param_2 + iVar1) = *param_2;
    param_2 = param_2 + 1;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  return;
}

/* 10005680  FUN_10005680  (analyzer) */
void __cdecl FUN_10005680(undefined4 *param_1)

{
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  return;
}

/* 10005690  FUN_10005690  (analyzer) */
undefined4 __cdecl FUN_10005690(int *param_1)

{
  int iVar1;
  
  iVar1 = 0;
  do {
    if (*param_1 != 0) {
      return 0;
    }
    iVar1 = iVar1 + 1;
    param_1 = param_1 + 1;
  } while (iVar1 < 3);
  return 1;
}

/* 100056b0  FUN_100056b0  (analyzer) */
void __cdecl FUN_100056b0(uint *param_1,int param_2)

{
  int iVar1;
  byte bVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint *puVar6;
  int iVar7;
  
  iVar1 = (int)(param_2 + (param_2 >> 0x1f & 0x1fU)) >> 5;
  bVar2 = (byte)(param_2 >> 0x1f);
  uVar5 = 0;
  bVar2 = (((byte)param_2 ^ bVar2) - bVar2 & 0x1f ^ bVar2) - bVar2;
  param_2 = 3;
  puVar6 = param_1;
  do {
    uVar4 = *puVar6 >> (bVar2 & 0x1f) | uVar5;
    uVar5 = (~(-1 << (bVar2 & 0x1f)) & *puVar6) << (0x20 - bVar2 & 0x1f);
    *puVar6 = uVar4;
    param_2 = param_2 + -1;
    puVar6 = puVar6 + 1;
  } while (param_2 != 0);
  iVar7 = 2;
  iVar3 = 8;
  do {
    if (iVar7 < iVar1) {
      *(undefined4 *)((int)param_1 + iVar3) = 0;
    }
    else {
      *(undefined4 *)((int)param_1 + iVar3) = *(undefined4 *)((int)param_1 + iVar3 + iVar1 * -4);
    }
    iVar7 = iVar7 + -1;
    iVar3 = iVar3 + -4;
  } while (-1 < iVar3);
  return;
}

/* 10005770  FUN_10005770  (analyzer) */
undefined4 __cdecl FUN_10005770(ushort *param_1,uint *param_2,int *param_3)

{
  ushort uVar1;
  int iVar2;
  undefined4 uVar3;
  uint uVar4;
  int iVar5;
  uint local_18;
  uint local_14;
  int local_10;
  undefined4 local_c [3];
  
  uVar1 = param_1[5];
  local_14 = *(uint *)(param_1 + 1);
  local_18 = *(uint *)(param_1 + 3);
  uVar4 = uVar1 & 0x7fff;
  iVar5 = uVar4 - 0x3fff;
  local_10 = (uint)*param_1 << 0x10;
  if (iVar5 == -0x3fff) {
    iVar5 = 0;
    iVar2 = FUN_10005690((int *)&local_18);
    if (iVar2 == 0) {
      FUN_10005680(&local_18);
      uVar3 = 2;
      goto LAB_100058f1;
    }
  }
  else {
    FUN_10005660((int)local_c,&local_18);
    iVar2 = FUN_100055c0((int)&local_18,param_3[2]);
    if (iVar2 != 0) {
      iVar5 = uVar4 - 0x3ffe;
    }
    iVar2 = param_3[1];
    if (iVar5 < iVar2 - param_3[2]) {
      FUN_10005680(&local_18);
      iVar5 = 0;
      uVar3 = 2;
      goto LAB_100058f1;
    }
    if (iVar5 <= iVar2) {
      FUN_10005660((int)&local_18,local_c);
      FUN_100056b0(&local_18,iVar2 - iVar5);
      FUN_100055c0((int)&local_18,param_3[2]);
      FUN_100056b0(&local_18,param_3[3] + 1);
      iVar5 = 0;
      uVar3 = 2;
      goto LAB_100058f1;
    }
    if (*param_3 <= iVar5) {
      FUN_10005680(&local_18);
      local_18 = local_18 | 0x80000000;
      FUN_100056b0(&local_18,param_3[3]);
      iVar5 = param_3[5] + *param_3;
      uVar3 = 1;
      goto LAB_100058f1;
    }
    iVar5 = param_3[5] + iVar5;
    local_18 = local_18 & 0x7fffffff;
    FUN_100056b0(&local_18,param_3[3]);
  }
  uVar3 = 0;
LAB_100058f1:
  local_18 = iVar5 << (0x1fU - (char)param_3[3] & 0x1f) |
             -(uint)((uVar1 & 0x8000) != 0) & 0x80000000 | local_18;
  if (param_3[4] == 0x40) {
    param_2[1] = local_18;
    *param_2 = local_14;
    return uVar3;
  }
  if (param_3[4] == 0x20) {
    *param_2 = local_18;
  }
  return uVar3;
}

/* 10005940  FUN_10005940  (analyzer) */
void __cdecl FUN_10005940(ushort *param_1,uint *param_2)

{
  FUN_10005770(param_1,param_2,(int *)&DAT_1000e5f0);
  return;
}

/* 10005960  FUN_10005960  (analyzer) */
void __cdecl FUN_10005960(ushort *param_1,uint *param_2)

{
  FUN_10005770(param_1,param_2,(int *)&DAT_1000e608);
  return;
}

/* 10005980  FUN_10005980  (analyzer) */
void __cdecl FUN_10005980(uint *param_1,byte *param_2)

{
  ushort local_c [6];
  
  FUN_10006250(local_c,(int *)&param_2,param_2,0,0,0,0);
  FUN_10005940(local_c,param_1);
  return;
}

/* 100059c0  FUN_100059c0  (analyzer) */
void __cdecl FUN_100059c0(uint *param_1,byte *param_2)

{
  ushort local_c [6];
  
  FUN_10006250(local_c,(int *)&param_2,param_2,0,0,0,0);
  FUN_10005960(local_c,param_1);
  return;
}

/* 10005a00  FUN_10005a00  (analyzer) */
void __cdecl FUN_10005a00(char *param_1,int param_2,int param_3)

{
  char *pcVar1;
  char cVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  int iVar6;
  char *pcVar7;
  
  pcVar5 = *(char **)(param_3 + 0xc);
  pcVar7 = param_1 + 1;
  *param_1 = '0';
  pcVar1 = pcVar7;
  iVar6 = param_2;
  if (0 < param_2) {
    do {
      cVar2 = *pcVar5;
      if (cVar2 == '\0') {
        cVar2 = '0';
      }
      else {
        pcVar5 = pcVar5 + 1;
      }
      *pcVar1 = cVar2;
      pcVar1 = pcVar1 + 1;
      iVar6 = iVar6 + -1;
      param_2 = param_2 + -1;
    } while (param_2 != 0);
  }
  *pcVar1 = '\0';
  if ((-1 < iVar6) && ('4' < *pcVar5)) {
    cVar2 = pcVar1[-1];
    while (pcVar5 = pcVar1 + -1, cVar2 == '9') {
      *pcVar5 = '0';
      cVar2 = pcVar1[-2];
      pcVar1 = pcVar5;
    }
    *pcVar5 = *pcVar5 + '\x01';
  }
  if (*param_1 == '1') {
    *(int *)(param_3 + 4) = *(int *)(param_3 + 4) + 1;
    return;
  }
  uVar3 = 0xffffffff;
  do {
    pcVar5 = pcVar7;
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar5 = pcVar7 + 1;
    cVar2 = *pcVar7;
    pcVar7 = pcVar5;
  } while (cVar2 != '\0');
  uVar3 = ~uVar3;
  pcVar7 = pcVar5 + -uVar3;
  for (uVar4 = uVar3 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
    *(undefined4 *)param_1 = *(undefined4 *)pcVar7;
    pcVar7 = pcVar7 + 4;
    param_1 = param_1 + 4;
  }
  for (uVar3 = uVar3 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
    *param_1 = *pcVar7;
    pcVar7 = pcVar7 + 1;
    param_1 = param_1 + 1;
  }
  return;
}

/* 10005aa0  FUN_10005aa0  (analyzer) */
int * __cdecl FUN_10005aa0(uint param_1,undefined4 param_2,int *param_3,char *param_4)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined4 in_stack_ffffffbc;
  undefined2 uVar7;
  uint local_28;
  uint local_24;
  undefined2 local_20;
  short local_1c;
  char local_1a;
  char local_18 [24];
  
  uVar7 = (undefined2)((uint)in_stack_ffffffbc >> 0x10);
  FUN_10005b30(&local_28,&param_1);
  iVar2 = FUN_100069e0(local_28,local_24,CONCAT22(uVar7,local_20),0x11,0,&local_1c);
  param_3[2] = iVar2;
  param_3[1] = (int)local_1c;
  *param_3 = (int)local_1a;
  uVar3 = 0xffffffff;
  pcVar5 = local_18;
  do {
    pcVar6 = pcVar5;
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar6 = pcVar5 + 1;
    cVar1 = *pcVar5;
    pcVar5 = pcVar6;
  } while (cVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar5 = pcVar6 + -uVar3;
  pcVar6 = param_4;
  for (uVar4 = uVar3 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
    *(undefined4 *)pcVar6 = *(undefined4 *)pcVar5;
    pcVar5 = pcVar5 + 4;
    pcVar6 = pcVar6 + 4;
  }
  for (uVar3 = uVar3 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
    *pcVar6 = *pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar6 = pcVar6 + 1;
  }
  param_3[3] = (int)param_4;
  return param_3;
}

/* 10005b30  FUN_10005b30  (analyzer) */
void __cdecl FUN_10005b30(uint *param_1,uint *param_2)

{
  ushort uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  ushort uVar5;
  int iVar6;
  
  uVar4 = 0x80000000;
  uVar1 = *(ushort *)((int)param_2 + 6);
  uVar2 = *param_2;
  uVar3 = (uVar1 & 0x7ff0) >> 4;
  if (uVar3 == 0) {
    uVar4 = 0;
    if (((param_2[1] & 0xfffff) == 0) && (uVar2 == 0)) {
      param_1[1] = 0;
      *param_1 = 0;
      *(undefined2 *)(param_1 + 2) = 0;
      return;
    }
    iVar6 = 0x3c01;
  }
  else if (uVar3 == 0x7ff) {
    iVar6 = 0x7fff;
  }
  else {
    iVar6 = uVar3 + 0x3c00;
  }
  uVar5 = (ushort)iVar6;
  uVar3 = uVar2 >> 0x15 | (param_2[1] & 0xfffff) << 0xb | uVar4;
  param_1[1] = uVar3;
  *param_1 = uVar2 << 0xb;
  for (; uVar4 == 0; uVar4 = uVar4 & 0x80000000) {
    uVar4 = uVar3 * 2;
    uVar3 = *param_1 >> 0x1f | uVar4;
    iVar6 = iVar6 + 0xffff;
    uVar5 = (ushort)iVar6;
    param_1[1] = uVar3;
    *param_1 = *param_1 * 2;
  }
  *(ushort *)(param_1 + 2) = uVar5 | uVar1 & 0x8000;
  return;
}

/* 10005bf0  FUN_10005bf0  (analyzer) */
undefined4 * __cdecl FUN_10005bf0(undefined4 *param_1,undefined4 *param_2,uint param_3)

{
  uint uVar1;
  uint uVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
  if ((param_2 < param_1) && (param_1 < (undefined4 *)(param_3 + (int)param_2))) {
    puVar3 = (undefined4 *)((param_3 - 4) + (int)param_2);
    puVar4 = (undefined4 *)((param_3 - 4) + (int)param_1);
    if (((uint)puVar4 & 3) == 0) {
      uVar1 = param_3 >> 2;
      uVar2 = param_3 & 3;
      if (7 < uVar1) {
        for (; uVar1 != 0; uVar1 = uVar1 - 1) {
          *puVar4 = *puVar3;
          puVar3 = puVar3 + -1;
          puVar4 = puVar4 + -1;
        }
        switch(uVar2) {
        case 0:
          return param_1;
        case 2:
          goto switchD_10005da7_caseD_2;
        case 3:
          goto switchD_10005da7_caseD_3;
        }
        goto switchD_10005da7_caseD_1;
      }
    }
    else {
      switch(param_3) {
      case 0:
        goto switchD_10005da7_caseD_0;
      case 1:
        goto switchD_10005da7_caseD_1;
      case 2:
        goto switchD_10005da7_caseD_2;
      case 3:
        goto switchD_10005da7_caseD_3;
      default:
        uVar1 = param_3 - ((uint)puVar4 & 3);
        switch((uint)puVar4 & 3) {
        case 1:
          uVar2 = uVar1 & 3;
          *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
          puVar3 = (undefined4 *)((int)puVar3 + -1);
          uVar1 = uVar1 >> 2;
          puVar4 = (undefined4 *)((int)puVar4 - 1);
          if (7 < uVar1) {
            for (; uVar1 != 0; uVar1 = uVar1 - 1) {
              *puVar4 = *puVar3;
              puVar3 = puVar3 + -1;
              puVar4 = puVar4 + -1;
            }
            switch(uVar2) {
            case 0:
              return param_1;
            case 2:
              goto switchD_10005da7_caseD_2;
            case 3:
              goto switchD_10005da7_caseD_3;
            }
            goto switchD_10005da7_caseD_1;
          }
          break;
        case 2:
          uVar2 = uVar1 & 3;
          *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
          uVar1 = uVar1 >> 2;
          *(undefined1 *)((int)puVar4 + 2) = *(undefined1 *)((int)puVar3 + 2);
          puVar3 = (undefined4 *)((int)puVar3 + -2);
          puVar4 = (undefined4 *)((int)puVar4 - 2);
          if (7 < uVar1) {
            for (; uVar1 != 0; uVar1 = uVar1 - 1) {
              *puVar4 = *puVar3;
              puVar3 = puVar3 + -1;
              puVar4 = puVar4 + -1;
            }
            switch(uVar2) {
            case 0:
              return param_1;
            case 2:
              goto switchD_10005da7_caseD_2;
            case 3:
              goto switchD_10005da7_caseD_3;
            }
            goto switchD_10005da7_caseD_1;
          }
          break;
        case 3:
          uVar2 = uVar1 & 3;
          *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
          *(undefined1 *)((int)puVar4 + 2) = *(undefined1 *)((int)puVar3 + 2);
          uVar1 = uVar1 >> 2;
          *(undefined1 *)((int)puVar4 + 1) = *(undefined1 *)((int)puVar3 + 1);
          puVar3 = (undefined4 *)((int)puVar3 + -3);
          puVar4 = (undefined4 *)((int)puVar4 - 3);
          if (7 < uVar1) {
            for (; uVar1 != 0; uVar1 = uVar1 - 1) {
              *puVar4 = *puVar3;
              puVar3 = puVar3 + -1;
              puVar4 = puVar4 + -1;
            }
            switch(uVar2) {
            case 0:
              return param_1;
            case 2:
              goto switchD_10005da7_caseD_2;
            case 3:
              goto switchD_10005da7_caseD_3;
            }
            goto switchD_10005da7_caseD_1;
          }
        }
      }
    }
    switch(uVar1) {
    case 7:
      puVar4[7 - uVar1] = puVar3[7 - uVar1];
    case 6:
      puVar4[6 - uVar1] = puVar3[6 - uVar1];
    case 5:
      puVar4[5 - uVar1] = puVar3[5 - uVar1];
    case 4:
      puVar4[4 - uVar1] = puVar3[4 - uVar1];
    case 3:
      puVar4[3 - uVar1] = puVar3[3 - uVar1];
    case 2:
      puVar4[2 - uVar1] = puVar3[2 - uVar1];
    case 1:
      puVar4[1 - uVar1] = puVar3[1 - uVar1];
      puVar3 = puVar3 + -uVar1;
      puVar4 = puVar4 + -uVar1;
    }
    switch(uVar2) {
    case 1:
switchD_10005da7_caseD_1:
      *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
      return param_1;
    case 2:
switchD_10005da7_caseD_2:
      *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
      *(undefined1 *)((int)puVar4 + 2) = *(undefined1 *)((int)puVar3 + 2);
      return param_1;
    case 3:
switchD_10005da7_caseD_3:
      *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
      *(undefined1 *)((int)puVar4 + 2) = *(undefined1 *)((int)puVar3 + 2);
      *(undefined1 *)((int)puVar4 + 1) = *(undefined1 *)((int)puVar3 + 1);
      return param_1;
    }
switchD_10005da7_caseD_0:
    return param_1;
  }
  puVar3 = param_1;
  if (((uint)param_1 & 3) == 0) {
    uVar1 = param_3 >> 2;
    uVar2 = param_3 & 3;
    if (7 < uVar1) {
      for (; uVar1 != 0; uVar1 = uVar1 - 1) {
        *puVar3 = *param_2;
        param_2 = param_2 + 1;
        puVar3 = puVar3 + 1;
      }
      switch(uVar2) {
      case 0:
        return param_1;
      case 2:
        goto switchD_10005c25_caseD_2;
      case 3:
        goto switchD_10005c25_caseD_3;
      }
      goto switchD_10005c25_caseD_1;
    }
  }
  else {
    switch(param_3) {
    case 0:
      goto switchD_10005c25_caseD_0;
    case 1:
      goto switchD_10005c25_caseD_1;
    case 2:
      goto switchD_10005c25_caseD_2;
    case 3:
      goto switchD_10005c25_caseD_3;
    default:
      uVar1 = (param_3 - 4) + ((uint)param_1 & 3);
      switch((uint)param_1 & 3) {
      case 1:
        uVar2 = uVar1 & 3;
        *(undefined1 *)param_1 = *(undefined1 *)param_2;
        *(undefined1 *)((int)param_1 + 1) = *(undefined1 *)((int)param_2 + 1);
        uVar1 = uVar1 >> 2;
        *(undefined1 *)((int)param_1 + 2) = *(undefined1 *)((int)param_2 + 2);
        param_2 = (undefined4 *)((int)param_2 + 3);
        puVar3 = (undefined4 *)((int)param_1 + 3);
        if (7 < uVar1) {
          for (; uVar1 != 0; uVar1 = uVar1 - 1) {
            *puVar3 = *param_2;
            param_2 = param_2 + 1;
            puVar3 = puVar3 + 1;
          }
          switch(uVar2) {
          case 0:
            return param_1;
          case 2:
            goto switchD_10005c25_caseD_2;
          case 3:
            goto switchD_10005c25_caseD_3;
          }
          goto switchD_10005c25_caseD_1;
        }
        break;
      case 2:
        uVar2 = uVar1 & 3;
        *(undefined1 *)param_1 = *(undefined1 *)param_2;
        uVar1 = uVar1 >> 2;
        *(undefined1 *)((int)param_1 + 1) = *(undefined1 *)((int)param_2 + 1);
        param_2 = (undefined4 *)((int)param_2 + 2);
        puVar3 = (undefined4 *)((int)param_1 + 2);
        if (7 < uVar1) {
          for (; uVar1 != 0; uVar1 = uVar1 - 1) {
            *puVar3 = *param_2;
            param_2 = param_2 + 1;
            puVar3 = puVar3 + 1;
          }
          switch(uVar2) {
          case 0:
            return param_1;
          case 2:
            goto switchD_10005c25_caseD_2;
          case 3:
            goto switchD_10005c25_caseD_3;
          }
          goto switchD_10005c25_caseD_1;
        }
        break;
      case 3:
        uVar2 = uVar1 & 3;
        *(undefined1 *)param_1 = *(undefined1 *)param_2;
        param_2 = (undefined4 *)((int)param_2 + 1);
        uVar1 = uVar1 >> 2;
        puVar3 = (undefined4 *)((int)param_1 + 1);
        if (7 < uVar1) {
          for (; uVar1 != 0; uVar1 = uVar1 - 1) {
            *puVar3 = *param_2;
            param_2 = param_2 + 1;
            puVar3 = puVar3 + 1;
          }
          switch(uVar2) {
          case 0:
            return param_1;
          case 2:
            goto switchD_10005c25_caseD_2;
          case 3:
            goto switchD_10005c25_caseD_3;
          }
          goto switchD_10005c25_caseD_1;
        }
      }
    }
  }
  switch(uVar1) {
  case 7:
    puVar3[uVar1 - 7] = param_2[uVar1 - 7];
  case 6:
    puVar3[uVar1 - 6] = param_2[uVar1 - 6];
  case 5:
    puVar3[uVar1 - 5] = param_2[uVar1 - 5];
  case 4:
    puVar3[uVar1 - 4] = param_2[uVar1 - 4];
  case 3:
    puVar3[uVar1 - 3] = param_2[uVar1 - 3];
  case 2:
    puVar3[uVar1 - 2] = param_2[uVar1 - 2];
  case 1:
    puVar3[uVar1 - 1] = param_2[uVar1 - 1];
    param_2 = param_2 + uVar1;
    puVar3 = puVar3 + uVar1;
  }
  switch(uVar2) {
  case 1:
switchD_10005c25_caseD_1:
    *(undefined1 *)puVar3 = *(undefined1 *)param_2;
    return param_1;
  case 2:
switchD_10005c25_caseD_2:
    *(undefined1 *)puVar3 = *(undefined1 *)param_2;
    *(undefined1 *)((int)puVar3 + 1) = *(undefined1 *)((int)param_2 + 1);
    return param_1;
  case 3:
switchD_10005c25_caseD_3:
    *(undefined1 *)puVar3 = *(undefined1 *)param_2;
    *(undefined1 *)((int)puVar3 + 1) = *(undefined1 *)((int)param_2 + 1);
    *(undefined1 *)((int)puVar3 + 2) = *(undefined1 *)((int)param_2 + 2);
    return param_1;
  }
switchD_10005c25_caseD_0:
  return param_1;
}

/* 10005f30  __fptrap  (function table) */
/* Library Function - Single Match
    __fptrap
   
   Library: Visual Studio 1998 Release */

void __cdecl __fptrap(void)

{
  __amsg_exit(2);
  return;
}

/* 10005f40  FUN_10005f40  (function table) */
void FUN_10005f40(void)

{
  undefined **ppuVar1;
  uint uVar2;
  int iVar3;
  undefined4 *puVar4;
  
  if (DAT_10011680 == 0) {
    DAT_10011680 = 0x200;
  }
  else if (DAT_10011680 < 0x14) {
    DAT_10011680 = 0x14;
  }
  DAT_10010670 = FUN_10004150(DAT_10011680,4);
  if (DAT_10010670 == (int *)0x0) {
    DAT_10011680 = 0x14;
    DAT_10010670 = FUN_10004150(0x14,4);
    if (DAT_10010670 == (int *)0x0) {
      __amsg_exit(0x1a);
    }
  }
  iVar3 = 0;
  ppuVar1 = &PTR_DAT_1000e620;
  do {
    *(undefined ***)((int)DAT_10010670 + iVar3) = ppuVar1;
    ppuVar1 = ppuVar1 + 8;
    iVar3 = iVar3 + 4;
  } while ((int)ppuVar1 < 0x1000e8a0);
  uVar2 = 0;
  puVar4 = &DAT_1000e630;
  do {
    iVar3 = *(int *)((&DAT_100116a0)[(int)uVar2 >> 5] + (uVar2 & 0x1f) * 0x24);
    if ((iVar3 == -1) || (iVar3 == 0)) {
      *puVar4 = 0xffffffff;
    }
    puVar4 = puVar4 + 8;
    uVar2 = uVar2 + 1;
  } while ((int)puVar4 < 0x1000e690);
  return;
}

/* 10006000  FUN_10006000  (function table) */
void FUN_10006000(void)

{
  FUN_10006ec0();
  if (DAT_1000f82c == '\0') {
    return;
  }
  FUN_10006d70();
  return;
}

/* 10006020  FUN_10006020  (analyzer) */
undefined4 __cdecl FUN_10006020(undefined4 param_1)

{
  int iVar1;
  
  if (DAT_1000fc10 != (code *)0x0) {
    iVar1 = (*DAT_1000fc10)(param_1);
    if (iVar1 != 0) {
      return 1;
    }
  }
  return 0;
}

/* 10006040  FUN_10006040  (function table) */
undefined4 FUN_10006040(void)

{
  return 0;
}

/* 10006050  FUN_10006050  (analyzer) */
undefined4 __cdecl FUN_10006050(uint param_1,uint param_2,uint *param_3)

{
  uint uVar1;
  undefined4 uVar2;
  
  uVar2 = 0;
  uVar1 = param_2 + param_1;
  if ((uVar1 < param_1) || (uVar1 < param_2)) {
    uVar2 = 1;
  }
  *param_3 = uVar1;
  return uVar2;
}

/* 10006080  FUN_10006080  (analyzer) */
void __cdecl FUN_10006080(uint *param_1,uint *param_2)

{
  int iVar1;
  
  iVar1 = FUN_10006050(*param_1,*param_2,param_1);
  if (iVar1 != 0) {
    iVar1 = FUN_10006050(param_1[1],1,param_1 + 1);
    if (iVar1 != 0) {
      param_1[2] = param_1[2] + 1;
    }
  }
  iVar1 = FUN_10006050(param_1[1],param_2[1],param_1 + 1);
  if (iVar1 != 0) {
    param_1[2] = param_1[2] + 1;
  }
  FUN_10006050(param_1[2],param_2[2],param_1 + 2);
  return;
}

/* 100060f0  FUN_100060f0  (analyzer) */
void __cdecl FUN_100060f0(uint *param_1)

{
  uint uVar1;
  uint uVar2;
  
  uVar1 = *param_1;
  uVar2 = param_1[1];
  *param_1 = uVar1 * 2;
  param_1[1] = uVar2 * 2 | uVar1 >> 0x1f;
  param_1[2] = param_1[2] << 1 | uVar2 >> 0x1f;
  return;
}

/* 10006120  FUN_10006120  (analyzer) */
void __cdecl FUN_10006120(uint *param_1)

{
  uint uVar1;
  
  uVar1 = param_1[1];
  param_1[1] = uVar1 >> 1 | param_1[2] << 0x1f;
  param_1[2] = param_1[2] >> 1;
  *param_1 = *param_1 >> 1 | uVar1 << 0x1f;
  return;
}

/* 10006150  FUN_10006150  (analyzer) */
void __cdecl FUN_10006150(char *param_1,int param_2,uint *param_3)

{
  uint uVar1;
  uint *puVar2;
  short sVar3;
  uint local_c;
  uint local_8;
  uint local_4;
  
  puVar2 = param_3;
  sVar3 = 0x404e;
  *param_3 = 0;
  param_3[1] = 0;
  param_3[2] = 0;
  if (param_2 != 0) {
    param_3 = (uint *)param_2;
    do {
      local_c = *puVar2;
      local_8 = puVar2[1];
      local_4 = puVar2[2];
      FUN_100060f0(puVar2);
      FUN_100060f0(puVar2);
      FUN_10006080(puVar2,&local_c);
      FUN_100060f0(puVar2);
      local_c = (uint)*param_1;
      local_8 = 0;
      local_4 = 0;
      FUN_10006080(puVar2,&local_c);
      param_1 = param_1 + 1;
      param_3 = (uint *)((int)param_3 + -1);
    } while (param_3 != (uint *)0x0);
  }
  uVar1 = puVar2[2];
  while (uVar1 == 0) {
    sVar3 = sVar3 + -0x10;
    puVar2[2] = puVar2[1] >> 0x10;
    uVar1 = puVar2[2];
    puVar2[1] = *puVar2 >> 0x10 | puVar2[1] << 0x10;
    *puVar2 = *puVar2 << 0x10;
  }
  uVar1 = puVar2[2];
  while ((uVar1 & 0x8000) == 0) {
    FUN_100060f0(puVar2);
    sVar3 = sVar3 + -1;
    uVar1 = puVar2[2];
  }
  *(short *)((int)puVar2 + 10) = sVar3;
  return;
}

/* 10006250  FUN_10006250  (analyzer) */
undefined4 __cdecl
FUN_10006250(ushort *param_1,int *param_2,byte *param_3,int param_4,int param_5,int param_6,
            int param_7)

{
  char *pcVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  bool bVar5;
  bool bVar6;
  ushort uVar7;
  int iVar8;
  uint uVar9;
  byte bVar10;
  byte *pbVar11;
  byte *pbVar12;
  uint uVar13;
  byte *pbVar14;
  int local_60;
  char *local_5c;
  uint local_54;
  byte *local_50;
  int local_4c;
  int local_48;
  undefined4 local_30;
  undefined4 local_2c;
  undefined2 uStack_28;
  byte *local_26;
  ushort local_22;
  char local_1c [23];
  char local_5;
  
  local_5c = local_1c;
  iVar8 = 0;
  uVar13 = 0;
  uVar7 = 0;
  local_4c = 1;
  local_54 = 0;
  bVar2 = false;
  bVar4 = false;
  bVar3 = false;
  bVar5 = false;
  bVar6 = false;
  local_48 = 0;
  local_60 = 0;
  local_30 = 0;
  local_50 = param_3;
  pbVar11 = param_3;
  do {
    bVar10 = *pbVar11;
    if (((bVar10 != 0x20) && (bVar10 != 9)) && (bVar10 != 10)) {
      pbVar14 = param_3;
      if (bVar10 != 0xd) break;
    }
    pbVar11 = pbVar11 + 1;
  } while( true );
  do {
    bVar10 = *pbVar11;
    pbVar12 = pbVar11 + 1;
    param_3 = (byte *)CONCAT31(param_3._1_3_,bVar10);
    switch(iVar8) {
    case 0:
      if (('0' < (char)bVar10) && ((char)bVar10 < ':')) {
        iVar8 = 3;
        goto LAB_10006722;
      }
      if (bVar10 == DAT_1000e3d4) {
        iVar8 = 5;
      }
      else if (bVar10 == 0x2b) {
        iVar8 = 2;
        uVar7 = 0;
      }
      else if (bVar10 == 0x2d) {
        iVar8 = 2;
        uVar7 = 0x8000;
      }
      else {
        if (bVar10 != 0x30) goto switchD_10006512_caseD_2c;
        iVar8 = 1;
      }
      break;
    case 1:
      bVar2 = true;
      if (('0' < (char)bVar10) && ((char)bVar10 < ':')) {
        iVar8 = 3;
        goto LAB_10006722;
      }
      if (bVar10 == DAT_1000e3d4) {
        iVar8 = 4;
      }
      else {
        switch(bVar10) {
        case 0x2b:
        case 0x2d:
          goto switchD_10006512_caseD_2b;
        default:
          goto switchD_10006512_caseD_2c;
        case 0x30:
switchD_10006386_caseD_30:
          iVar8 = 1;
          break;
        case 0x44:
        case 0x45:
        case 100:
        case 0x65:
          goto switchD_10006512_caseD_44;
        }
      }
      break;
    case 2:
      if (('0' < (char)bVar10) && ((char)bVar10 < ':')) {
        iVar8 = 3;
        goto LAB_10006722;
      }
      if (bVar10 == DAT_1000e3d4) {
        iVar8 = 5;
      }
      else {
        if (bVar10 == 0x30) goto switchD_10006386_caseD_30;
        iVar8 = 10;
        pbVar12 = pbVar14;
      }
      break;
    case 3:
      while( true ) {
        bVar2 = true;
        if (DAT_1000e3d0 < 2) {
          uVar9 = (byte)PTR_DAT_1000e3e0[((uint)param_3 & 0xff) * 2] & 4;
        }
        else {
          uVar9 = FUN_100052b0((uint)param_3 & 0xff,4);
        }
        if (uVar9 == 0) break;
        if (uVar13 < 0x19) {
          uVar13 = uVar13 + 1;
          *local_5c = bVar10 - 0x30;
          bVar10 = *pbVar12;
          local_5c = local_5c + 1;
          param_3 = (byte *)CONCAT31(param_3._1_3_,bVar10);
          pbVar12 = pbVar12 + 1;
        }
        else {
          bVar10 = *pbVar12;
          local_60 = local_60 + 1;
          param_3 = (byte *)CONCAT31(param_3._1_3_,bVar10);
          pbVar12 = pbVar12 + 1;
        }
      }
      local_54 = uVar13;
      if (bVar10 != DAT_1000e3d4) {
        switch(bVar10) {
        case 0x2b:
        case 0x2d:
          goto switchD_10006512_caseD_2b;
        case 0x44:
        case 0x45:
        case 100:
        case 0x65:
          goto switchD_10006512_caseD_44;
        }
switchD_10006512_caseD_2c:
        iVar8 = 10;
        goto LAB_10006722;
      }
      iVar8 = 4;
      break;
    case 4:
      bVar4 = true;
      if ((uVar13 == 0) && (bVar10 == 0x30)) {
        do {
          bVar10 = *pbVar12;
          local_60 = local_60 + -1;
          pbVar12 = pbVar12 + 1;
          param_3 = (byte *)CONCAT31(param_3._1_3_,bVar10);
        } while (bVar10 == 0x30);
      }
      while( true ) {
        bVar2 = true;
        if (DAT_1000e3d0 < 2) {
          uVar9 = (byte)PTR_DAT_1000e3e0[((uint)param_3 & 0xff) * 2] & 4;
        }
        else {
          uVar9 = FUN_100052b0((uint)param_3 & 0xff,4);
        }
        if (uVar9 == 0) break;
        if (uVar13 < 0x19) {
          uVar13 = uVar13 + 1;
          *local_5c = bVar10 - 0x30;
          local_5c = local_5c + 1;
          local_60 = local_60 + -1;
        }
        bVar10 = *pbVar12;
        pbVar12 = pbVar12 + 1;
        param_3 = (byte *)CONCAT31(param_3._1_3_,bVar10);
      }
      local_54 = uVar13;
      switch(bVar10) {
      case 0x2b:
      case 0x2d:
switchD_10006512_caseD_2b:
        bVar2 = true;
        pbVar12 = pbVar12 + -1;
        iVar8 = 0xb;
        break;
      default:
        goto switchD_10006512_caseD_2c;
      case 0x44:
      case 0x45:
      case 100:
      case 0x65:
switchD_10006512_caseD_44:
        bVar2 = true;
        iVar8 = 6;
      }
      break;
    case 5:
      bVar4 = true;
      if (DAT_1000e3d0 < 2) {
        uVar9 = (byte)PTR_DAT_1000e3e0[(uint)bVar10 * 2] & 4;
      }
      else {
        uVar9 = FUN_100052b0((uint)bVar10,4);
      }
      if (uVar9 == 0) {
        iVar8 = 10;
        pbVar12 = pbVar14;
      }
      else {
        iVar8 = 4;
        pbVar12 = pbVar11;
      }
      break;
    case 6:
      pbVar14 = pbVar11 + -1;
      local_50 = pbVar14;
      if (('0' < (char)bVar10) && ((char)bVar10 < ':')) {
        iVar8 = 9;
        goto LAB_10006722;
      }
      if (bVar10 == 0x2b) {
LAB_10006716:
        iVar8 = 7;
        pbVar14 = local_50;
      }
      else {
        if (bVar10 != 0x2d) goto LAB_10006606;
LAB_10006707:
        iVar8 = 7;
        local_4c = -1;
        pbVar14 = local_50;
      }
      break;
    case 7:
      if (('0' < (char)bVar10) && ((char)bVar10 < ':')) {
        iVar8 = 9;
        goto LAB_10006722;
      }
LAB_10006606:
      if (bVar10 == 0x30) {
        iVar8 = 8;
      }
      else {
        iVar8 = 10;
        pbVar12 = pbVar14;
      }
      break;
    case 8:
      bVar3 = true;
      while (bVar10 == 0x30) {
        bVar10 = *pbVar12;
        pbVar12 = pbVar12 + 1;
      }
      if (((char)bVar10 < '1') || ('9' < (char)bVar10)) goto switchD_10006512_caseD_2c;
      iVar8 = 9;
LAB_10006722:
      pbVar12 = pbVar12 + -1;
      break;
    case 9:
      bVar3 = true;
      local_48 = 0;
      while( true ) {
        if (DAT_1000e3d0 < 2) {
          uVar13 = (byte)PTR_DAT_1000e3e0[((uint)param_3 & 0xff) * 2] & 4;
        }
        else {
          uVar13 = FUN_100052b0((uint)param_3 & 0xff,4);
        }
        if (uVar13 == 0) goto LAB_1000668a;
        local_48 = (char)bVar10 + -0x30 + local_48 * 10;
        if (0x1450 < local_48) break;
        bVar10 = *pbVar12;
        pbVar12 = pbVar12 + 1;
        param_3 = (byte *)CONCAT31(param_3._1_3_,bVar10);
      }
      local_48 = 0x1451;
LAB_1000668a:
      while( true ) {
        if (DAT_1000e3d0 < 2) {
          uVar13 = (byte)PTR_DAT_1000e3e0[((uint)param_3 & 0xff) * 2] & 4;
        }
        else {
          uVar13 = FUN_100052b0((uint)param_3 & 0xff,4);
        }
        if (uVar13 == 0) break;
        bVar10 = *pbVar12;
        pbVar12 = pbVar12 + 1;
        param_3 = (byte *)CONCAT31(param_3._1_3_,bVar10);
      }
      iVar8 = 10;
      pbVar12 = pbVar12 + -1;
      uVar13 = local_54;
      pbVar14 = local_50;
      break;
    case 0xb:
      if (param_7 == 0) goto switchD_10006512_caseD_2c;
      local_50 = pbVar11;
      if (bVar10 == 0x2b) goto LAB_10006716;
      if (bVar10 == 0x2d) goto LAB_10006707;
      iVar8 = 10;
      pbVar12 = pbVar11;
      pbVar14 = pbVar11;
    }
    pbVar11 = pbVar12;
  } while (iVar8 != 10);
  *param_2 = (int)pbVar12;
  if (bVar2) {
    if (0x18 < uVar13) {
      if ('\x04' < local_5) {
        local_5 = local_5 + '\x01';
      }
      local_5c = local_5c + -1;
      local_60 = local_60 + 1;
      uVar13 = 0x18;
    }
    if (uVar13 == 0) {
      local_2c._0_2_ = 0;
      local_22 = 0;
      param_3 = (byte *)0x0;
      pbVar11 = (byte *)0x0;
      goto LAB_100067f4;
    }
    if (local_5c[-1] == '\0') {
      do {
        pcVar1 = local_5c + -2;
        uVar13 = uVar13 - 1;
        local_60 = local_60 + 1;
        local_5c = local_5c + -1;
      } while (*pcVar1 == '\0');
    }
    FUN_10006150(local_1c,uVar13,&local_2c);
    if (local_4c < 0) {
      local_48 = -local_48;
    }
    uVar13 = local_48 + local_60;
    if (!bVar3) {
      uVar13 = uVar13 + param_5;
    }
    if (!bVar4) {
      uVar13 = uVar13 - param_6;
    }
    if ((int)uVar13 < 0x1451) {
      if (-0x1451 < (int)uVar13) {
        FUN_100082d0(&local_2c,uVar13,param_4);
        pbVar11 = (byte *)CONCAT22(uStack_28,local_2c._2_2_);
        param_3 = local_26;
        goto LAB_100067f4;
      }
      bVar6 = true;
    }
    else {
      bVar5 = true;
    }
  }
  local_2c._0_2_ = (ushort)param_3;
  pbVar11 = param_3;
  local_22 = (ushort)local_2c;
LAB_100067f4:
  if (bVar2) {
    if (bVar5) {
      pbVar11 = (byte *)0x0;
      local_22 = 0x7fff;
      param_3 = (byte *)0x80000000;
      local_2c._0_2_ = 0;
      local_30 = 2;
    }
    else if (bVar6) {
      local_2c._0_2_ = 0;
      local_22 = 0;
      param_3 = (byte *)0x0;
      pbVar11 = (byte *)0x0;
      local_30 = 1;
    }
  }
  else {
    local_2c._0_2_ = 0;
    local_22 = 0;
    param_3 = (byte *)0x0;
    pbVar11 = (byte *)0x0;
    local_30 = 4;
  }
  *param_1 = (ushort)local_2c;
  *(byte **)(param_1 + 1) = pbVar11;
  *(byte **)(param_1 + 3) = param_3;
  param_1[5] = local_22 | uVar7;
  return local_30;
}

/* 100069e0  FUN_100069e0  (analyzer) */
undefined4 __cdecl
FUN_100069e0(uint param_1,uint param_2,uint param_3,int param_4,byte param_5,short *param_6)

{
  short *psVar1;
  ushort uVar2;
  uint uVar3;
  char cVar4;
  uint uVar5;
  int iVar6;
  short *psVar7;
  short *psVar8;
  int iVar9;
  short sVar10;
  int iVar11;
  undefined1 local_1c;
  undefined1 local_1b;
  undefined1 local_1a;
  undefined1 local_19;
  undefined1 local_18;
  undefined1 local_17;
  undefined1 local_16;
  undefined1 local_15;
  undefined1 local_14;
  undefined1 local_13;
  undefined1 local_12;
  undefined1 local_11;
  undefined2 local_10;
  undefined4 uStack_e;
  undefined4 uStack_a;
  undefined1 local_6;
  char cStack_5;
  
  psVar1 = param_6;
  local_1c = 0xcc;
  local_1b = 0xcc;
  local_1a = 0xcc;
  local_19 = 0xcc;
  local_18 = 0xcc;
  local_17 = 0xcc;
  local_16 = 0xcc;
  local_15 = 0xcc;
  local_14 = 0xcc;
  local_13 = 0xcc;
  uVar5 = param_3 & 0x7fff;
  local_12 = 0xfb;
  local_11 = 0x3f;
  if ((param_3 & 0x8000) == 0) {
    *(undefined1 *)(param_6 + 1) = 0x20;
  }
  else {
    *(undefined1 *)(param_6 + 1) = 0x2d;
  }
  if ((((short)uVar5 == 0) && (param_2 == 0)) && (param_1 == 0)) {
    *param_6 = 0;
LAB_10006bef:
    *(undefined1 *)(psVar1 + 1) = 0x20;
    *(undefined1 *)((int)psVar1 + 3) = 1;
    *(undefined1 *)(psVar1 + 2) = 0x30;
    *(undefined1 *)((int)psVar1 + 5) = 0;
    return 1;
  }
  if ((short)uVar5 == 0x7fff) {
    *param_6 = 1;
    if (((param_2 != 0x80000000) || (param_1 != 0)) && ((param_2 & 0x40000000) == 0)) {
      param_6[2] = 0x2331;
      param_6[3] = 0x4e53;
      param_6[4] = 0x4e41;
      *(undefined1 *)((int)param_6 + 3) = 6;
      *(undefined1 *)(param_6 + 5) = 0;
      return 0;
    }
    if ((((param_3 & 0x8000) != 0) && (param_2 == 0xc0000000)) && (param_1 == 0)) {
      param_6[2] = 0x2331;
      param_6[3] = 0x4e49;
      *(undefined1 *)((int)param_6 + 3) = 5;
      param_6[4] = 0x44;
      return 0;
    }
    if ((param_2 == 0x80000000) && (param_1 == 0)) {
      param_6[2] = 0x2331;
      param_6[3] = 0x4e49;
      *(undefined1 *)((int)param_6 + 3) = 5;
      param_6[4] = 0x46;
      return 0;
    }
    param_6[2] = 0x2331;
    param_6[3] = 0x4e51;
    param_6[4] = 0x4e41;
    *(undefined1 *)((int)param_6 + 3) = 6;
    *(undefined1 *)(param_6 + 5) = 0;
    return 0;
  }
  local_6 = (undefined1)uVar5;
  cStack_5 = (char)(uVar5 >> 8);
  local_10 = 0;
  sVar10 = (short)(((uVar5 >> 8) + (param_2 >> 0x18) * 2) * 0x4d + -0x134312f4 + uVar5 * 0x4d10 >>
                  0x10);
  uStack_a = param_2;
  uStack_e = param_1;
  FUN_100082d0((int *)&local_10,-(int)sVar10,1);
  if (0x3ffe < CONCAT11(cStack_5,local_6)) {
    sVar10 = sVar10 + 1;
    FUN_10008010((int *)&local_10,(int *)&local_1c);
  }
  *psVar1 = sVar10;
  if ((param_5 & 1) == 0) {
    iVar9 = param_4;
  }
  else {
    iVar9 = param_4 + sVar10;
    if (param_4 + sVar10 < 1) {
      *psVar1 = 0;
      goto LAB_10006bef;
    }
  }
  if (0x15 < iVar9) {
    iVar9 = 0x15;
  }
  uVar2 = CONCAT11(cStack_5,local_6);
  local_6 = 0;
  cStack_5 = '\0';
  iVar6 = 8;
  iVar11 = uVar2 - 0x3ffe;
  do {
    FUN_100060f0((uint *)&local_10);
    iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
  if (iVar11 < 0) {
    for (uVar5 = -iVar11 & 0xff; uVar5 != 0; uVar5 = uVar5 - 1) {
      FUN_10006120((uint *)&local_10);
    }
  }
  psVar1 = psVar1 + 2;
  iVar9 = iVar9 + 1;
  psVar7 = psVar1;
  uVar5 = uStack_e;
  uVar3 = uStack_a;
  if (0 < iVar9) {
    do {
      uStack_a._2_2_ = (undefined2)(uVar3 >> 0x10);
      uStack_a._0_2_ = (undefined2)uVar3;
      uStack_e._2_2_ = (undefined2)(uVar5 >> 0x10);
      uStack_e._0_2_ = (undefined2)uVar5;
      param_1 = CONCAT22((undefined2)uStack_e,local_10);
      param_2 = CONCAT22((undefined2)uStack_a,uStack_e._2_2_);
      param_3 = CONCAT13(cStack_5,CONCAT12(local_6,uStack_a._2_2_));
      uStack_e = uVar5;
      uStack_a = uVar3;
      FUN_100060f0((uint *)&local_10);
      FUN_100060f0((uint *)&local_10);
      FUN_10006080((uint *)&local_10,&param_1);
      FUN_100060f0((uint *)&local_10);
      cVar4 = cStack_5 + '0';
      cStack_5 = '\0';
      *(char *)psVar7 = cVar4;
      psVar7 = (short *)((int)psVar7 + 1);
      iVar9 = iVar9 + -1;
      uVar5 = uStack_e;
      uVar3 = uStack_a;
    } while (iVar9 != 0);
  }
  psVar8 = psVar7 + -1;
  if (*(char *)((int)psVar7 + -1) < '5') {
    if (psVar1 <= psVar8) {
      do {
        if ((char)*psVar8 != '0') break;
        psVar8 = (short *)((int)psVar8 + -1);
      } while (psVar1 <= psVar8);
      if (psVar1 <= psVar8) goto LAB_10006d46;
    }
    *(char *)psVar1 = '0';
    *param_6 = 0;
    *(undefined1 *)(param_6 + 1) = 0x20;
    *(undefined1 *)((int)param_6 + 3) = 1;
    *(undefined1 *)((int)param_6 + 5) = 0;
    return 1;
  }
  if (psVar1 <= psVar8) {
    do {
      if ((char)*psVar8 != '9') break;
      *(char *)psVar8 = '0';
      psVar8 = (short *)((int)psVar8 + -1);
    } while (psVar1 <= psVar8);
    if (psVar1 <= psVar8) {
      *(char *)psVar8 = (char)*psVar8 + '\x01';
      goto LAB_10006d46;
    }
  }
  psVar8 = (short *)((int)psVar8 + 1);
  *param_6 = *param_6 + 1;
  *(char *)psVar8 = *(char *)psVar8 + '\x01';
LAB_10006d46:
  cVar4 = ((char)psVar8 - (char)param_6) + -3;
  *(char *)((int)param_6 + 3) = cVar4;
  *(undefined1 *)((int)param_6 + cVar4 + 4) = 0;
  return 1;
}

/* 10006d70  FUN_10006d70  (analyzer) */
int FUN_10006d70(void)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  iVar3 = 0;
  FUN_10003fd0(2);
  iVar4 = 3;
  if (3 < DAT_10011680) {
    do {
      piVar1 = *(int **)(DAT_10010670 + iVar4 * 4);
      if (piVar1 != (int *)0x0) {
        if (((*(byte *)(piVar1 + 3) & 0x83) != 0) && (iVar2 = FUN_10008360(piVar1), iVar2 != -1)) {
          iVar3 = iVar3 + 1;
        }
        if (0x13 < iVar4) {
          DeleteCriticalSection((LPCRITICAL_SECTION)(*(int *)(DAT_10010670 + iVar4 * 4) + 0x20));
          FUN_10004200(*(undefined **)(DAT_10010670 + iVar4 * 4));
          *(undefined4 *)(DAT_10010670 + iVar4 * 4) = 0;
        }
      }
      iVar4 = iVar4 + 1;
    } while (iVar4 < DAT_10011680);
  }
  FUN_10004050(2);
  return iVar3;
}

/* 10006e10  FUN_10006e10  (analyzer) */
int __cdecl FUN_10006e10(int *param_1)

{
  int iVar1;
  
  iVar1 = FUN_10006e50(param_1);
  if (iVar1 != 0) {
    return -1;
  }
  if ((param_1[3] & 0x4000U) == 0) {
    return 0;
  }
  iVar1 = FUN_10008410(param_1[4]);
  return -(uint)(iVar1 != 0);
}

/* 10006e50  FUN_10006e50  (analyzer) */
undefined4 __cdecl FUN_10006e50(int *param_1)

{
  uint uVar1;
  uint uVar2;
  undefined4 uVar3;
  uint uVar4;
  
  uVar3 = 0;
  if ((((byte)param_1[3] & 3) == 2) && ((param_1[3] & 0x108U) != 0)) {
    uVar4 = *param_1 - param_1[2];
    if (0 < (int)uVar4) {
      uVar2 = FUN_100084b0(param_1[4],(char *)param_1[2],uVar4);
      uVar1 = param_1[3];
      if (uVar2 == uVar4) {
        if ((uVar1 & 0x80) != 0) {
          param_1[1] = 0;
          param_1[3] = uVar1 & 0xfffffffd;
          *param_1 = param_1[2];
          return 0;
        }
      }
      else {
        uVar3 = 0xffffffff;
        param_1[3] = uVar1 | 0x20;
      }
    }
  }
  param_1[1] = 0;
  *param_1 = param_1[2];
  return uVar3;
}

/* 10006ec0  FUN_10006ec0  (analyzer) */
void FUN_10006ec0(void)

{
  FUN_10006ed0(1);
  return;
}

/* 10006ed0  FUN_10006ed0  (analyzer) */
int __cdecl FUN_10006ed0(int param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int local_4;
  
  iVar4 = 0;
  local_4 = 0;
  iVar3 = 0;
  FUN_10003fd0(2);
  if (0 < DAT_10011680) {
    do {
      iVar2 = *(int *)(DAT_10010670 + iVar4 * 4);
      if ((iVar2 != 0) && ((*(byte *)(iVar2 + 0xc) & 0x83) != 0)) {
        FUN_100040b0(iVar4,iVar2);
        piVar1 = *(int **)(DAT_10010670 + iVar4 * 4);
        if ((piVar1[3] & 0x83U) != 0) {
          if (param_1 == 1) {
            iVar2 = FUN_10006e10(piVar1);
            if (iVar2 != -1) {
              local_4 = local_4 + 1;
            }
          }
          else if (((param_1 == 0) && ((piVar1[3] & 2U) != 0)) &&
                  (iVar2 = FUN_10006e10(piVar1), iVar2 == -1)) {
            iVar3 = -1;
          }
        }
        FUN_10004120(iVar4,*(int *)(DAT_10010670 + iVar4 * 4));
      }
      iVar4 = iVar4 + 1;
    } while (iVar4 < DAT_10011680);
  }
  FUN_10004050(2);
  if (param_1 != 1) {
    local_4 = iVar3;
  }
  return local_4;
}

/* 10006f90  FUN_10006f90  (analyzer) */
void __cdecl FUN_10006f90(uint param_1)

{
  DWORD *pDVar1;
  uint *puVar2;
  int iVar3;
  
  pDVar1 = FUN_10007020();
  iVar3 = 0;
  *pDVar1 = param_1;
  puVar2 = &DAT_1000ea00;
  do {
    if (param_1 == *puVar2) {
      pDVar1 = FUN_10007010();
      *pDVar1 = *(DWORD *)(iVar3 * 8 + 0x1000ea04);
      return;
    }
    puVar2 = puVar2 + 2;
    iVar3 = iVar3 + 1;
  } while (puVar2 < &DAT_1000eb68);
  if ((0x12 < param_1) && (param_1 < 0x25)) {
    pDVar1 = FUN_10007010();
    *pDVar1 = 0xd;
    return;
  }
  if ((param_1 < 0xbc) || (0xca < param_1)) {
    pDVar1 = FUN_10007010();
    *pDVar1 = 0x16;
    return;
  }
  pDVar1 = FUN_10007010();
  *pDVar1 = 8;
  return;
}

/* 10007010  FUN_10007010  (analyzer) */
DWORD * FUN_10007010(void)

{
  DWORD *pDVar1;
  
  pDVar1 = FUN_100028d0();
  return pDVar1 + 2;
}

/* 10007020  FUN_10007020  (analyzer) */
DWORD * FUN_10007020(void)

{
  DWORD *pDVar1;
  
  pDVar1 = FUN_100028d0();
  return pDVar1 + 3;
}

/* 10007030  FUN_10007030  (function table) */
undefined4 FUN_10007030(void)

{
  int *piVar1;
  uint uVar2;
  
  if (DAT_1000fbe4 == 0) {
    PTR_PTR_1000f39c = (undefined *)&PTR_DAT_1000f2f0;
    FUN_10007460(DAT_1000fc38);
    FUN_10004200((undefined *)DAT_1000fc38);
    DAT_1000fc38 = (int *)0x0;
    return 0;
  }
  piVar1 = FUN_10004150(1,0xac);
  if (piVar1 == (int *)0x0) {
    return 1;
  }
  uVar2 = FUN_100070e0((char *)piVar1);
  if (uVar2 == 0) {
    PTR_PTR_1000f39c = (undefined *)piVar1;
    FUN_10007460(DAT_1000fc38);
    FUN_10004200((undefined *)DAT_1000fc38);
    DAT_1000fc38 = piVar1;
    return 0;
  }
  FUN_10007460(piVar1);
  FUN_10004200((undefined *)piVar1);
  return 1;
}

/* 100070e0  FUN_100070e0  (analyzer) */
uint __cdecl FUN_100070e0(char *param_1)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
  uint uVar17;
  uint uVar18;
  uint uVar19;
  uint uVar20;
  uint uVar21;
  uint uVar22;
  uint uVar23;
  uint uVar24;
  uint uVar25;
  uint uVar26;
  uint uVar27;
  uint uVar28;
  uint uVar29;
  uint uVar30;
  uint uVar31;
  uint uVar32;
  uint uVar33;
  uint uVar34;
  uint uVar35;
  uint uVar36;
  uint uVar37;
  uint uVar38;
  uint uVar39;
  uint uVar40;
  uint uVar41;
  uint uVar42;
  uint uVar43;
  char *pcVar44;
  
  uVar40 = (uint)DAT_1000fc76;
  pcVar44 = (char *)(uint)DAT_1000fc78;
  if (param_1 == (char *)0x0) {
    return 0xffffffff;
  }
  uVar1 = FUN_10008740(1,uVar40,0x31,param_1 + 4);
  uVar2 = FUN_10008740(1,uVar40,0x32,param_1 + 8);
  uVar3 = FUN_10008740(1,uVar40,0x33,param_1 + 0xc);
  uVar4 = FUN_10008740(1,uVar40,0x34,param_1 + 0x10);
  uVar5 = FUN_10008740(1,uVar40,0x35,param_1 + 0x14);
  uVar6 = FUN_10008740(1,uVar40,0x36,param_1 + 0x18);
  uVar7 = FUN_10008740(1,uVar40,0x37,param_1);
  uVar8 = FUN_10008740(1,uVar40,0x2a,param_1 + 0x20);
  uVar9 = FUN_10008740(1,uVar40,0x2b,param_1 + 0x24);
  uVar10 = FUN_10008740(1,uVar40,0x2c,param_1 + 0x28);
  uVar11 = FUN_10008740(1,uVar40,0x2d,param_1 + 0x2c);
  uVar12 = FUN_10008740(1,uVar40,0x2e,param_1 + 0x30);
  uVar13 = FUN_10008740(1,uVar40,0x2f,param_1 + 0x34);
  uVar14 = FUN_10008740(1,uVar40,0x30,param_1 + 0x1c);
  uVar15 = FUN_10008740(1,uVar40,0x44,param_1 + 0x38);
  uVar16 = FUN_10008740(1,uVar40,0x45,param_1 + 0x3c);
  uVar17 = FUN_10008740(1,uVar40,0x46,param_1 + 0x40);
  uVar18 = FUN_10008740(1,uVar40,0x47,param_1 + 0x44);
  uVar19 = FUN_10008740(1,uVar40,0x48,param_1 + 0x48);
  uVar20 = FUN_10008740(1,uVar40,0x49,param_1 + 0x4c);
  uVar21 = FUN_10008740(1,uVar40,0x4a,param_1 + 0x50);
  uVar22 = FUN_10008740(1,uVar40,0x4b,param_1 + 0x54);
  uVar23 = FUN_10008740(1,uVar40,0x4c,param_1 + 0x58);
  uVar24 = FUN_10008740(1,uVar40,0x4d,param_1 + 0x5c);
  uVar25 = FUN_10008740(1,uVar40,0x4e,param_1 + 0x60);
  uVar26 = FUN_10008740(1,uVar40,0x4f,param_1 + 100);
  uVar27 = FUN_10008740(1,uVar40,0x38,param_1 + 0x68);
  uVar28 = FUN_10008740(1,uVar40,0x39,param_1 + 0x6c);
  uVar29 = FUN_10008740(1,uVar40,0x3a,param_1 + 0x70);
  uVar30 = FUN_10008740(1,uVar40,0x3b,param_1 + 0x74);
  uVar31 = FUN_10008740(1,uVar40,0x3c,param_1 + 0x78);
  uVar32 = FUN_10008740(1,uVar40,0x3d,param_1 + 0x7c);
  uVar33 = FUN_10008740(1,uVar40,0x3e,param_1 + 0x80);
  uVar34 = FUN_10008740(1,uVar40,0x3f,param_1 + 0x84);
  uVar35 = FUN_10008740(1,uVar40,0x40,param_1 + 0x88);
  uVar36 = FUN_10008740(1,uVar40,0x41,param_1 + 0x8c);
  uVar37 = FUN_10008740(1,uVar40,0x42,param_1 + 0x90);
  uVar38 = FUN_10008740(1,uVar40,0x43,param_1 + 0x94);
  uVar39 = FUN_10008740(1,uVar40,0x28,param_1 + 0x98);
  uVar40 = FUN_10008740(1,uVar40,0x29,param_1 + 0x9c);
  uVar41 = FUN_10008740(1,(LCID)pcVar44,0x1f,param_1 + 0xa0);
  uVar42 = FUN_10008740(1,(LCID)pcVar44,0x20,param_1 + 0xa4);
  uVar43 = FUN_100076a0(pcVar44,(int)param_1);
  return uVar1 | uVar2 | uVar3 | uVar4 | uVar5 | uVar6 | uVar7 | uVar8 | uVar9 | uVar10 | uVar11 |
         uVar12 | uVar13 | uVar14 | uVar15 | uVar16 | uVar17 | uVar18 | uVar19 | uVar20 | uVar21 |
         uVar22 | uVar23 | uVar24 | uVar25 | uVar26 | uVar27 | uVar28 | uVar29 | uVar30 | uVar31 |
         uVar32 | uVar33 | uVar34 | uVar35 | uVar36 | uVar37 | uVar38 | uVar39 | uVar40 | uVar41 |
         uVar42 | uVar43;
}

/* 10007460  FUN_10007460  (analyzer) */
void __cdecl FUN_10007460(undefined4 *param_1)

{
  if (param_1 != (undefined4 *)0x0) {
    FUN_10004200((undefined *)param_1[1]);
    FUN_10004200((undefined *)param_1[2]);
    FUN_10004200((undefined *)param_1[3]);
    FUN_10004200((undefined *)param_1[4]);
    FUN_10004200((undefined *)param_1[5]);
    FUN_10004200((undefined *)param_1[6]);
    FUN_10004200((undefined *)*param_1);
    FUN_10004200((undefined *)param_1[8]);
    FUN_10004200((undefined *)param_1[9]);
    FUN_10004200((undefined *)param_1[10]);
    FUN_10004200((undefined *)param_1[0xb]);
    FUN_10004200((undefined *)param_1[0xc]);
    FUN_10004200((undefined *)param_1[0xd]);
    FUN_10004200((undefined *)param_1[7]);
    FUN_10004200((undefined *)param_1[0xe]);
    FUN_10004200((undefined *)param_1[0xf]);
    FUN_10004200((undefined *)param_1[0x10]);
    FUN_10004200((undefined *)param_1[0x11]);
    FUN_10004200((undefined *)param_1[0x12]);
    FUN_10004200((undefined *)param_1[0x13]);
    FUN_10004200((undefined *)param_1[0x14]);
    FUN_10004200((undefined *)param_1[0x15]);
    FUN_10004200((undefined *)param_1[0x16]);
    FUN_10004200((undefined *)param_1[0x17]);
    FUN_10004200((undefined *)param_1[0x18]);
    FUN_10004200((undefined *)param_1[0x19]);
    FUN_10004200((undefined *)param_1[0x1a]);
    FUN_10004200((undefined *)param_1[0x1b]);
    FUN_10004200((undefined *)param_1[0x1c]);
    FUN_10004200((undefined *)param_1[0x1d]);
    FUN_10004200((undefined *)param_1[0x1e]);
    FUN_10004200((undefined *)param_1[0x1f]);
    FUN_10004200((undefined *)param_1[0x20]);
    FUN_10004200((undefined *)param_1[0x21]);
    FUN_10004200((undefined *)param_1[0x22]);
    FUN_10004200((undefined *)param_1[0x23]);
    FUN_10004200((undefined *)param_1[0x24]);
    FUN_10004200((undefined *)param_1[0x25]);
    FUN_10004200((undefined *)param_1[0x26]);
    FUN_10004200((undefined *)param_1[0x27]);
    FUN_10004200((undefined *)param_1[0x28]);
    FUN_10004200((undefined *)param_1[0x29]);
    FUN_10004200((undefined *)param_1[0x2a]);
  }
  return;
}

/* 100076a0  FUN_100076a0  (analyzer) */
uint __cdecl FUN_100076a0(char *param_1,int param_2)

{
  char *pcVar1;
  char cVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  undefined1 *puVar6;
  char *pcVar7;
  char *pcVar8;
  int local_8;
  int local_4;
  
  pcVar7 = param_1;
  local_4 = 0;
  local_8 = 0;
  uVar3 = FUN_10008740(0,(LCID)param_1,0x23,(char *)&local_4);
  uVar4 = FUN_10008740(0,(LCID)pcVar7,0x25,(char *)&local_8);
  uVar5 = FUN_10008740(1,(LCID)pcVar7,0x1e,(char *)&param_1);
  uVar5 = uVar3 | uVar4 | uVar5;
  if (uVar5 != 0) {
    return uVar5;
  }
  puVar6 = (undefined1 *)FUN_10004270(0xd);
  *(undefined1 **)(param_2 + 0xa8) = puVar6;
  if (local_4 == 0) {
    *puVar6 = 0x68;
    pcVar7 = puVar6 + 1;
    if (local_8 == 0) goto LAB_1000773c;
    *pcVar7 = 'h';
  }
  else {
    *puVar6 = 0x48;
    pcVar7 = puVar6 + 1;
    if (local_8 == 0) goto LAB_1000773c;
    *pcVar7 = 'H';
  }
  pcVar7 = puVar6 + 2;
LAB_1000773c:
  cVar2 = *param_1;
  pcVar8 = param_1;
  while (cVar2 != '\0') {
    *pcVar7 = cVar2;
    pcVar1 = pcVar8 + 1;
    pcVar7 = pcVar7 + 1;
    pcVar8 = pcVar8 + 1;
    cVar2 = *pcVar1;
  }
  *pcVar7 = 'm';
  pcVar8 = pcVar7 + 1;
  if (local_8 != 0) {
    *pcVar8 = 'm';
    pcVar8 = pcVar7 + 2;
  }
  cVar2 = *param_1;
  pcVar7 = param_1;
  while (cVar2 != '\0') {
    *pcVar8 = cVar2;
    pcVar1 = pcVar7 + 1;
    pcVar8 = pcVar8 + 1;
    pcVar7 = pcVar7 + 1;
    cVar2 = *pcVar1;
  }
  *pcVar8 = 's';
  pcVar8[1] = 's';
  pcVar8[2] = '\0';
  FUN_10004200(param_1);
  return 0;
}

/* 100077a0  FUN_100077a0  (function table) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_100077a0(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  uint uVar5;
  
  uVar5 = (uint)DAT_1000fc72;
  if (DAT_1000fbe0 == 0) {
    FUN_10004200(DAT_1000fc3c);
    FUN_10004200(DAT_1000fc40);
    FUN_10004200(DAT_1000fc44);
    DAT_1000fc3c = (undefined *)0x0;
    DAT_1000fc40 = (undefined *)0x0;
    DAT_1000fc44 = (char *)0x0;
    uVar4 = FUN_10004270(2);
    *(undefined4 *)PTR_PTR_1000f3d8 = uVar4;
    if (*(undefined2 **)PTR_PTR_1000f3d8 == (undefined2 *)0x0) {
      return 0xffffffff;
    }
    **(undefined2 **)PTR_PTR_1000f3d8 = 0x2e;
    uVar4 = FUN_10004270(2);
    *(undefined4 *)(PTR_PTR_1000f3d8 + 4) = uVar4;
    if (*(undefined1 **)(PTR_PTR_1000f3d8 + 4) == (undefined1 *)0x0) {
      return 0xffffffff;
    }
    **(undefined1 **)(PTR_PTR_1000f3d8 + 4) = 0;
    uVar4 = FUN_10004270(2);
    *(undefined4 *)(PTR_PTR_1000f3d8 + 8) = uVar4;
    if (*(undefined1 **)(PTR_PTR_1000f3d8 + 8) == (undefined1 *)0x0) {
      return 0xffffffff;
    }
    **(undefined1 **)(PTR_PTR_1000f3d8 + 8) = 0;
  }
  else {
    iVar1 = FUN_10008740(1,uVar5,0xe,(char *)&DAT_1000fc3c);
    iVar2 = FUN_10008740(1,uVar5,0xf,(char *)&DAT_1000fc40);
    iVar3 = FUN_10008740(1,uVar5,0x10,(char *)&DAT_1000fc44);
    FUN_100079a0(DAT_1000fc44);
    if ((iVar1 != 0 || iVar2 != 0) || iVar3 != 0) {
      FUN_10004200(DAT_1000fc3c);
      FUN_10004200(DAT_1000fc40);
      FUN_10004200(DAT_1000fc44);
      DAT_1000fc3c = (undefined *)0x0;
      DAT_1000fc40 = (undefined *)0x0;
      DAT_1000fc44 = (char *)0x0;
      return 0xffffffff;
    }
    if (*(undefined **)PTR_PTR_1000f3d8 != &DAT_1000f3a0) {
      FUN_10004200(*(undefined **)PTR_PTR_1000f3d8);
      FUN_10004200(*(undefined **)(PTR_PTR_1000f3d8 + 4));
      FUN_10004200(*(undefined **)(PTR_PTR_1000f3d8 + 8));
    }
    *(undefined **)PTR_PTR_1000f3d8 = DAT_1000fc3c;
    *(undefined **)(PTR_PTR_1000f3d8 + 4) = DAT_1000fc40;
    *(char **)(PTR_PTR_1000f3d8 + 8) = DAT_1000fc44;
  }
  _DAT_1000e3d8 = 1;
  DAT_1000e3d4 = **(undefined1 **)PTR_PTR_1000f3d8;
  return 0;
}

/* 100079a0  FUN_100079a0  (analyzer) */
void __cdecl FUN_100079a0(char *param_1)

{
  char *pcVar1;
  char cVar2;
  char *pcVar3;
  
  cVar2 = *param_1;
  do {
    if (cVar2 == '\0') {
      return;
    }
    if ((cVar2 < '0') || ('9' < cVar2)) {
      if (cVar2 != ';') goto LAB_100079b6;
      pcVar3 = param_1;
      do {
        *pcVar3 = pcVar3[1];
        pcVar1 = pcVar3 + 1;
        pcVar3 = pcVar3 + 1;
      } while (*pcVar1 != '\0');
    }
    else {
      *param_1 = cVar2 + -0x30;
LAB_100079b6:
      param_1 = param_1 + 1;
    }
    cVar2 = *param_1;
  } while( true );
}

/* 100079e0  FUN_100079e0  (function table) */
undefined4 FUN_100079e0(void)

{
  int *piVar1;
  uint uVar2;
  
  if (DAT_1000fbdc == 0) {
    PTR_DAT_1000f3a8 = *(undefined **)PTR_PTR_1000f3d8;
    PTR_DAT_1000f3ac = *(undefined **)(PTR_PTR_1000f3d8 + 4);
    PTR_DAT_1000f3b0 = *(undefined **)(PTR_PTR_1000f3d8 + 8);
    PTR_PTR_1000f3d8 = (undefined *)&PTR_DAT_1000f3a8;
    FUN_10007c20((int)DAT_1000fc48);
    FUN_10004200((undefined *)DAT_1000fc48);
    DAT_1000fc48 = (int *)0x0;
    return 0;
  }
  piVar1 = FUN_10004150(1,0x30);
  if (piVar1 == (int *)0x0) {
    return 1;
  }
  uVar2 = FUN_10007ad0((int)piVar1);
  if (uVar2 == 0) {
    *piVar1 = *(int *)PTR_PTR_1000f3d8;
    piVar1[1] = *(int *)(PTR_PTR_1000f3d8 + 4);
    piVar1[2] = *(int *)(PTR_PTR_1000f3d8 + 8);
    PTR_PTR_1000f3d8 = (undefined *)piVar1;
    FUN_10007c20((int)DAT_1000fc48);
    FUN_10004200((undefined *)DAT_1000fc48);
    DAT_1000fc48 = piVar1;
    return 0;
  }
  FUN_10007c20((int)piVar1);
  FUN_10004200((undefined *)piVar1);
  return 1;
}

/* 10007ad0  FUN_10007ad0  (analyzer) */
uint __cdecl FUN_10007ad0(int param_1)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  uint uVar14;
  uint uVar15;
  
  uVar15 = (uint)DAT_1000fc6c;
  if (param_1 == 0) {
    return 0xffffffff;
  }
  uVar1 = FUN_10008740(1,uVar15,0x15,(char *)(param_1 + 0xc));
  uVar2 = FUN_10008740(1,uVar15,0x14,(char *)(param_1 + 0x10));
  uVar3 = FUN_10008740(1,uVar15,0x16,(char *)(param_1 + 0x14));
  uVar4 = FUN_10008740(1,uVar15,0x17,(char *)(param_1 + 0x18));
  uVar5 = FUN_10008740(1,uVar15,0x18,(char *)(param_1 + 0x1c));
  FUN_100079a0(*(char **)(param_1 + 0x1c));
  uVar6 = FUN_10008740(1,uVar15,0x50,(char *)(param_1 + 0x20));
  uVar7 = FUN_10008740(1,uVar15,0x51,(char *)(param_1 + 0x24));
  uVar8 = FUN_10008740(0,uVar15,0x1a,(char *)(param_1 + 0x28));
  uVar9 = FUN_10008740(0,uVar15,0x19,(char *)(param_1 + 0x29));
  uVar10 = FUN_10008740(0,uVar15,0x54,(char *)(param_1 + 0x2a));
  uVar11 = FUN_10008740(0,uVar15,0x55,(char *)(param_1 + 0x2b));
  uVar12 = FUN_10008740(0,uVar15,0x56,(char *)(param_1 + 0x2c));
  uVar13 = FUN_10008740(0,uVar15,0x57,(char *)(param_1 + 0x2d));
  uVar14 = FUN_10008740(0,uVar15,0x52,(char *)(param_1 + 0x2e));
  uVar15 = FUN_10008740(0,uVar15,0x53,(char *)(param_1 + 0x2f));
  return uVar1 | uVar2 | uVar3 | uVar4 | uVar5 | uVar6 | uVar7 | uVar8 | uVar9 | uVar10 | uVar11 |
         uVar12 | uVar13 | uVar14 | uVar15;
}

/* 10007c20  FUN_10007c20  (analyzer) */
void __cdecl FUN_10007c20(int param_1)

{
  if ((param_1 != 0) && (*(undefined **)(param_1 + 0xc) != &DAT_1000fcb0)) {
    FUN_10004200(*(undefined **)(param_1 + 0xc));
    FUN_10004200(*(undefined **)(param_1 + 0x10));
    FUN_10004200(*(undefined **)(param_1 + 0x14));
    FUN_10004200(*(undefined **)(param_1 + 0x18));
    FUN_10004200(*(undefined **)(param_1 + 0x1c));
    FUN_10004200(*(undefined **)(param_1 + 0x20));
    FUN_10004200(*(undefined **)(param_1 + 0x24));
  }
  return;
}

/* 10007c90  FUN_10007c90  (function table) */
undefined4 FUN_10007c90(void)

{
  BYTE *pBVar1;
  LPWORD pWVar2;
  LPWORD pWVar3;
  int iVar4;
  BOOL BVar5;
  uint uVar6;
  BYTE *pBVar7;
  LPCWSTR this;
  undefined2 *puVar8;
  LPCWSTR pWVar9;
  LPCSTR pCVar10;
  undefined2 *local_1c;
  undefined2 *local_18;
  _cpinfo local_14;
  
  pCVar10 = (LPCSTR)0x0;
  pWVar9 = (LPCWSTR)0x0;
  if (DAT_1000fbd8 == 0) {
    PTR_DAT_1000e3e0 = &DAT_1000e3ea;
    PTR_DAT_1000e3e4 = &DAT_1000e3ea;
    FUN_10004200((undefined *)DAT_1000fc4c);
    FUN_10004200((undefined *)DAT_1000fc50);
    DAT_1000fc4c = (undefined2 *)0x0;
    DAT_1000fc50 = (undefined2 *)0x0;
    return 0;
  }
  if ((DAT_1000fbe8 != 0) ||
     (iVar4 = FUN_10008740(0,(uint)DAT_1000fc64,0xb,(char *)&DAT_1000fbe8), iVar4 == 0)) {
    local_18 = (undefined2 *)FUN_10004270(0x202);
    local_1c = (undefined2 *)FUN_10004270(0x202);
    pCVar10 = (LPCSTR)FUN_10004270(0x101);
    pWVar9 = (LPCWSTR)FUN_10004270(0x202);
    if ((local_18 != (undefined2 *)0x0) &&
       (((local_1c != (undefined2 *)0x0 && (pCVar10 != (LPCSTR)0x0)) && (pWVar9 != (LPCWSTR)0x0))))
    {
      iVar4 = 0;
      do {
        pCVar10[iVar4] = (CHAR)iVar4;
        iVar4 = iVar4 + 1;
      } while (iVar4 < 0x100);
      BVar5 = GetCPInfo(DAT_1000fbe8,&local_14);
      if ((BVar5 != 0) && (local_14.MaxCharSize < 3)) {
        DAT_1000e3d0 = local_14.MaxCharSize & 0xffff;
        if ((1 < DAT_1000e3d0) && (local_14.LeadByte[0] != '\0')) {
          pBVar7 = local_14.LeadByte + 1;
          do {
            if (*pBVar7 == 0) break;
            uVar6 = (uint)pBVar7[-1];
            if (uVar6 <= *pBVar7) {
              do {
                pCVar10[uVar6] = '\0';
                uVar6 = uVar6 + 1;
              } while ((int)uVar6 <= (int)(uint)*pBVar7);
            }
            pBVar1 = pBVar7 + 1;
            pBVar7 = pBVar7 + 2;
          } while (*pBVar1 != 0);
        }
        pWVar2 = local_18 + 1;
        BVar5 = FUN_10004730(1,pCVar10,0x100,pWVar2,0,0,0);
        if (BVar5 != 0) {
          *local_18 = 0;
          iVar4 = 0;
          this = pWVar9;
          do {
            *this = (WCHAR)iVar4;
            this = this + 1;
            iVar4 = iVar4 + 1;
          } while (iVar4 < 0x100);
          pWVar3 = local_1c + 1;
          BVar5 = FUN_100045a0(this,1,pWVar9,0x100,pWVar3,0,0);
          if (BVar5 != 0) {
            *local_1c = 0;
            if ((1 < (int)DAT_1000e3d0) && (local_14.LeadByte[0] != '\0')) {
              pBVar7 = local_14.LeadByte + 1;
              do {
                if (*pBVar7 == 0) break;
                uVar6 = (uint)pBVar7[-1];
                if (uVar6 <= *pBVar7) {
                  puVar8 = local_18 + uVar6 + 1;
                  do {
                    *puVar8 = 0x8000;
                    uVar6 = uVar6 + 1;
                    puVar8 = puVar8 + 1;
                  } while ((int)uVar6 <= (int)(uint)*pBVar7);
                }
                pBVar1 = pBVar7 + 1;
                pBVar7 = pBVar7 + 2;
              } while (*pBVar1 != 0);
            }
            PTR_DAT_1000e3e0 = (undefined *)pWVar2;
            PTR_DAT_1000e3e4 = (undefined *)pWVar3;
            if (DAT_1000fc4c != (undefined2 *)0x0) {
              FUN_10004200((undefined *)DAT_1000fc4c);
            }
            DAT_1000fc4c = local_18;
            if (DAT_1000fc50 != (undefined2 *)0x0) {
              FUN_10004200((undefined *)DAT_1000fc50);
            }
            DAT_1000fc50 = local_1c;
            FUN_10004200(pCVar10);
            FUN_10004200((undefined *)pWVar9);
            return 0;
          }
        }
      }
    }
  }
  FUN_10004200((undefined *)local_18);
  FUN_10004200((undefined *)local_1c);
  FUN_10004200(pCVar10);
  FUN_10004200((undefined *)pWVar9);
  return 1;
}

/* 10007f50  _strcspn  (analyzer) */
/* Library Function - Single Match
    _strcspn
   
   Libraries: Visual Studio 1998 Debug, Visual Studio 1998 Release */

size_t __cdecl _strcspn(char *_Str,char *_Control)

{
  byte bVar1;
  size_t sVar2;
  byte abStack_28 [32];
  
  abStack_28[0x1c] = 0;
  abStack_28[0x1d] = 0;
  abStack_28[0x1e] = 0;
  abStack_28[0x1f] = 0;
  abStack_28[0x18] = 0;
  abStack_28[0x19] = 0;
  abStack_28[0x1a] = 0;
  abStack_28[0x1b] = 0;
  abStack_28[0x14] = 0;
  abStack_28[0x15] = 0;
  abStack_28[0x16] = 0;
  abStack_28[0x17] = 0;
  abStack_28[0x10] = 0;
  abStack_28[0x11] = 0;
  abStack_28[0x12] = 0;
  abStack_28[0x13] = 0;
  abStack_28[0xc] = 0;
  abStack_28[0xd] = 0;
  abStack_28[0xe] = 0;
  abStack_28[0xf] = 0;
  abStack_28[8] = 0;
  abStack_28[9] = 0;
  abStack_28[10] = 0;
  abStack_28[0xb] = 0;
  abStack_28[4] = 0;
  abStack_28[5] = 0;
  abStack_28[6] = 0;
  abStack_28[7] = 0;
  abStack_28[0] = 0;
  abStack_28[1] = 0;
  abStack_28[2] = 0;
  abStack_28[3] = 0;
  while( true ) {
    bVar1 = *_Control;
    if (bVar1 == 0) break;
    _Control = _Control + 1;
    abStack_28[(int)(uint)bVar1 >> 3] = abStack_28[(int)(uint)bVar1 >> 3] | '\x01' << (bVar1 & 7);
  }
  sVar2 = 0xffffffff;
  do {
    sVar2 = sVar2 + 1;
    bVar1 = *_Str;
    if (bVar1 == 0) {
      return sVar2;
    }
    _Str = _Str + 1;
  } while ((abStack_28[(int)(uint)bVar1 >> 3] >> (bVar1 & 7) & 1) == 0);
  return sVar2;
}

/* 10007f90  _strncmp  (analyzer) */
/* Library Function - Single Match
    _strncmp
   
   Libraries: Visual Studio 1998 Debug, Visual Studio 1998 Release */

int __cdecl _strncmp(char *_Str1,char *_Str2,size_t _MaxCount)

{
  char cVar1;
  char cVar2;
  size_t sVar3;
  int iVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  
  uVar5 = 0;
  if (_MaxCount != 0) {
    sVar3 = _MaxCount;
    pcVar6 = _Str1;
    do {
      if (sVar3 == 0) break;
      sVar3 = sVar3 - 1;
      cVar1 = *pcVar6;
      pcVar6 = pcVar6 + 1;
    } while (cVar1 != '\0');
    iVar4 = _MaxCount - sVar3;
    do {
      pcVar6 = _Str2;
      pcVar7 = _Str1;
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      pcVar7 = _Str1 + 1;
      pcVar6 = _Str2 + 1;
      cVar2 = *_Str1;
      cVar1 = *_Str2;
      _Str2 = pcVar6;
      _Str1 = pcVar7;
    } while (cVar1 == cVar2);
    uVar5 = 0;
    if ((byte)pcVar6[-1] <= (byte)pcVar7[-1]) {
      if (pcVar6[-1] == pcVar7[-1]) {
        return 0;
      }
      uVar5 = 0xfffffffe;
    }
    uVar5 = ~uVar5;
  }
  return uVar5;
}

/* 10007fd0  _strpbrk  (analyzer) */
/* Library Function - Single Match
    _strpbrk
   
   Libraries: Visual Studio 1998 Debug, Visual Studio 1998 Release */

char * __cdecl _strpbrk(char *_Str,char *_Control)

{
  byte bVar1;
  byte *pbVar2;
  byte abStack_28 [32];
  
  abStack_28[0x1c] = 0;
  abStack_28[0x1d] = 0;
  abStack_28[0x1e] = 0;
  abStack_28[0x1f] = 0;
  abStack_28[0x18] = 0;
  abStack_28[0x19] = 0;
  abStack_28[0x1a] = 0;
  abStack_28[0x1b] = 0;
  abStack_28[0x14] = 0;
  abStack_28[0x15] = 0;
  abStack_28[0x16] = 0;
  abStack_28[0x17] = 0;
  abStack_28[0x10] = 0;
  abStack_28[0x11] = 0;
  abStack_28[0x12] = 0;
  abStack_28[0x13] = 0;
  abStack_28[0xc] = 0;
  abStack_28[0xd] = 0;
  abStack_28[0xe] = 0;
  abStack_28[0xf] = 0;
  abStack_28[8] = 0;
  abStack_28[9] = 0;
  abStack_28[10] = 0;
  abStack_28[0xb] = 0;
  abStack_28[4] = 0;
  abStack_28[5] = 0;
  abStack_28[6] = 0;
  abStack_28[7] = 0;
  abStack_28[0] = 0;
  abStack_28[1] = 0;
  abStack_28[2] = 0;
  abStack_28[3] = 0;
  while( true ) {
    bVar1 = *_Control;
    if (bVar1 == 0) break;
    _Control = _Control + 1;
    abStack_28[(int)(uint)bVar1 >> 3] = abStack_28[(int)(uint)bVar1 >> 3] | '\x01' << (bVar1 & 7);
  }
  do {
    pbVar2 = (byte *)_Str;
    bVar1 = *pbVar2;
    if (bVar1 == 0) {
      return (char *)0x0;
    }
    _Str = (char *)(pbVar2 + 1);
  } while ((abStack_28[(int)(uint)bVar1 >> 3] >> (bVar1 & 7) & 1) == 0);
  return (char *)pbVar2;
}

/* 10008010  FUN_10008010  (analyzer) */
void __cdecl FUN_10008010(int *param_1,int *param_2)

{
  ushort uVar1;
  int iVar2;
  ushort uVar3;
  ushort uVar4;
  int iVar5;
  ushort uVar6;
  ushort *puVar7;
  ushort *puVar8;
  short *local_20;
  int local_18;
  int local_14;
  int local_10;
  byte local_c;
  undefined1 uStack_b;
  undefined2 uStack_a;
  short local_8;
  undefined2 uStack_6;
  undefined2 local_4;
  ushort uStack_2;
  
  local_14 = 0;
  local_c = 0;
  uStack_b = 0;
  uStack_a = 0;
  local_8 = 0;
  uStack_6 = 0;
  uVar3 = *(ushort *)((int)param_2 + 10) & 0x7fff;
  uVar1 = *(ushort *)((int)param_1 + 10) & 0x7fff;
  uVar6 = (*(ushort *)((int)param_2 + 10) ^ *(ushort *)((int)param_1 + 10)) & 0x8000;
  uVar4 = uVar3 + uVar1;
  local_4 = 0;
  uStack_2 = 0;
  if (((0x7ffe < uVar1) || (0x7ffe < uVar3)) || (0xbffd < uVar4)) {
    param_1[1] = 0;
    *param_1 = 0;
    param_1[2] = (-(uint)(uVar6 != 0) & 0x80000000) + 0x7fff8000;
    return;
  }
  if (uVar4 < 0x3fc0) {
    param_1[2] = 0;
    param_1[1] = 0;
    *param_1 = 0;
    return;
  }
  if (((uVar1 == 0) && (uVar4 = uVar4 + 1, (param_1[2] & 0x7fffffffU) == 0)) &&
     ((param_1[1] == 0 && (*param_1 == 0)))) {
    *(undefined2 *)((int)param_1 + 10) = 0;
    return;
  }
  if (((uVar3 == 0) && (uVar4 = uVar4 + 1, (param_2[2] & 0x7fffffffU) == 0)) &&
     ((param_2[1] == 0 && (*param_2 == 0)))) {
    param_1[2] = 0;
    param_1[1] = 0;
    *param_1 = 0;
    return;
  }
  local_20 = &local_8;
  local_18 = 0;
  iVar5 = 5;
  do {
    if (0 < iVar5) {
      puVar8 = (ushort *)(param_2 + 2);
      puVar7 = (ushort *)(local_18 * 2 + (int)param_1);
      local_10 = iVar5;
      do {
        iVar2 = FUN_10006050(*(uint *)(local_20 + -2),(uint)*puVar8 * (uint)*puVar7,
                             (uint *)(local_20 + -2));
        if (iVar2 != 0) {
          *local_20 = *local_20 + 1;
        }
        puVar7 = puVar7 + 1;
        puVar8 = puVar8 + -1;
        local_10 = local_10 + -1;
      } while (local_10 != 0);
    }
    local_20 = local_20 + 1;
    local_18 = local_18 + 1;
    iVar5 = iVar5 + -1;
  } while (0 < iVar5);
  uVar4 = uVar4 + 0xc002;
  while ((0 < (short)uVar4 && ((uStack_2 & 0x8000) == 0))) {
    FUN_100060f0((uint *)&local_c);
    uVar4 = uVar4 - 1;
  }
  if ((short)uVar4 < 1) {
    uVar4 = uVar4 - 1;
    if ((short)uVar4 < 0) {
      iVar5 = -(int)(short)uVar4;
      uVar4 = uVar4 + (short)iVar5;
      do {
        if ((local_c & 1) != 0) {
          local_14 = local_14 + 1;
        }
        FUN_10006120((uint *)&local_c);
        iVar5 = iVar5 + -1;
      } while (iVar5 != 0);
    }
    if (local_14 != 0) {
      local_c = local_c | 1;
    }
  }
  if (CONCAT11(uStack_b,local_c) < 0x8001) {
    iVar2 = CONCAT22(local_4,uStack_6);
    iVar5 = CONCAT22(local_8,uStack_a);
    if ((CONCAT22(uStack_a,CONCAT11(uStack_b,local_c)) & 0x1ffff) != 0x18000) goto LAB_1000825f;
  }
  if (CONCAT22(local_8,uStack_a) == -1) {
    iVar5 = 0;
    if (CONCAT22(local_4,uStack_6) == -1) {
      if (uStack_2 == 0xffff) {
        uStack_2 = 0x8000;
        uVar4 = uVar4 + 1;
        iVar2 = 0;
        iVar5 = 0;
      }
      else {
        uStack_2 = uStack_2 + 1;
        iVar2 = 0;
        iVar5 = 0;
      }
    }
    else {
      iVar2 = CONCAT22(local_4,uStack_6) + 1;
    }
  }
  else {
    iVar5 = CONCAT22(local_8,uStack_a) + 1;
    iVar2 = CONCAT22(local_4,uStack_6);
  }
LAB_1000825f:
  local_8 = (short)((uint)iVar5 >> 0x10);
  uStack_a = (undefined2)iVar5;
  local_4 = (undefined2)((uint)iVar2 >> 0x10);
  uStack_6 = (undefined2)iVar2;
  if (uVar4 < 0x7fff) {
    *(undefined2 *)param_1 = uStack_a;
    *(uint *)((int)param_1 + 2) = CONCAT22(uStack_6,local_8);
    *(uint *)((int)param_1 + 6) = CONCAT22(uStack_2,local_4);
    *(ushort *)((int)param_1 + 10) = uVar4 | uVar6;
    return;
  }
  param_1[1] = 0;
  *param_1 = 0;
  param_1[2] = (-(uint)(uVar6 != 0) & 0x80000000) + 0x7fff8000;
  return;
}

/* 100082d0  FUN_100082d0  (analyzer) */
void __cdecl FUN_100082d0(int *param_1,uint param_2,int param_3)

{
  uint uVar1;
  undefined **ppuVar2;
  undefined **ppuVar3;
  undefined2 local_c;
  undefined4 uStack_a;
  undefined2 uStack_6;
  undefined *local_4;
  
  ppuVar3 = &PTR_s_November_1000f380;
  if (param_2 != 0) {
    if ((int)param_2 < 0) {
      param_2 = -param_2;
      ppuVar3 = (undefined **)0x1000f4e0;
    }
    if (param_3 == 0) {
      *(undefined2 *)param_1 = 0;
    }
    while (param_2 != 0) {
      ppuVar3 = ppuVar3 + 0x15;
      uVar1 = param_2 & 7;
      param_2 = (int)param_2 >> 3;
      if (uVar1 != 0) {
        ppuVar2 = ppuVar3 + uVar1 * 3;
        if (0x7fff < *(ushort *)(ppuVar3 + uVar1 * 3)) {
          local_c = SUB42(*ppuVar2,0);
          uStack_a._0_2_ = (undefined2)((uint)*ppuVar2 >> 0x10);
          uStack_a._2_2_ = SUB42(ppuVar2[1],0);
          uStack_6 = (undefined2)((uint)ppuVar2[1] >> 0x10);
          local_4 = ppuVar2[2];
          uStack_a = CONCAT22(uStack_a._2_2_,(undefined2)uStack_a) + -1;
          ppuVar2 = (undefined **)&local_c;
        }
        FUN_10008010(param_1,(int *)ppuVar2);
      }
    }
  }
  return;
}

/* 10008360  FUN_10008360  (analyzer) */
undefined4 __cdecl FUN_10008360(int *param_1)

{
  undefined4 uVar1;
  
  if ((*(byte *)(param_1 + 3) & 0x40) == 0) {
    FUN_10004070((uint)param_1);
    uVar1 = FUN_100083a0(param_1);
    FUN_100040e0((uint)param_1);
    return uVar1;
  }
  param_1[3] = 0;
  return 0xffffffff;
}

/* 100083a0  FUN_100083a0  (analyzer) */
undefined4 __cdecl FUN_100083a0(int *param_1)

{
  int iVar1;
  undefined4 uVar2;
  
  uVar2 = 0xffffffff;
  if ((*(byte *)(param_1 + 3) & 0x83) != 0) {
    uVar2 = FUN_10006e50(param_1);
    FUN_10008bd0(param_1);
    iVar1 = FUN_10008ad0(param_1[4]);
    if (iVar1 < 0) {
      param_1[3] = 0;
      return 0xffffffff;
    }
    if ((undefined *)param_1[7] != (undefined *)0x0) {
      FUN_10004200((undefined *)param_1[7]);
      param_1[7] = 0;
    }
  }
  param_1[3] = 0;
  return uVar2;
}

/* 10008410  FUN_10008410  (analyzer) */
undefined4 __cdecl FUN_10008410(uint param_1)

{
  HANDLE hFile;
  BOOL BVar1;
  DWORD DVar2;
  DWORD *pDVar3;
  int iVar4;
  undefined4 uVar5;
  
  if (DAT_100117a0 <= param_1) {
LAB_1000849c:
    pDVar3 = FUN_10007010();
    *pDVar3 = 9;
    return 0xffffffff;
  }
  iVar4 = (param_1 & 0x1f) * 0x24;
  if ((*(byte *)((&DAT_100116a0)[(int)param_1 >> 5] + 4 + iVar4) & 1) == 0) goto LAB_1000849c;
  FUN_10008d00(param_1);
  if ((*(byte *)((&DAT_100116a0)[(int)param_1 >> 5] + 4 + iVar4) & 1) != 0) {
    hFile = (HANDLE)FUN_10008cb0(param_1);
    BVar1 = FlushFileBuffers(hFile);
    if (BVar1 == 0) {
      DVar2 = GetLastError();
    }
    else {
      DVar2 = 0;
    }
    uVar5 = 0;
    if (DVar2 == 0) goto LAB_1000848d;
    pDVar3 = FUN_10007020();
    *pDVar3 = DVar2;
  }
  pDVar3 = FUN_10007010();
  *pDVar3 = 9;
  uVar5 = 0xffffffff;
LAB_1000848d:
  FUN_10008d70(param_1);
  return uVar5;
}

/* 100084b0  FUN_100084b0  (analyzer) */
int __cdecl FUN_100084b0(uint param_1,char *param_2,uint param_3)

{
  int iVar1;
  DWORD *pDVar2;
  
  if ((param_1 < DAT_100117a0) &&
     ((*(byte *)((&DAT_100116a0)[(int)param_1 >> 5] + 4 + (param_1 & 0x1f) * 0x24) & 1) != 0)) {
    FUN_10008d00(param_1);
    iVar1 = FUN_10008530(param_1,param_2,param_3);
    FUN_10008d70(param_1);
    return iVar1;
  }
  pDVar2 = FUN_10007010();
  *pDVar2 = 9;
  pDVar2 = FUN_10007020();
  *pDVar2 = 0;
  return -1;
}

/* 10008530  FUN_10008530  (analyzer) */
int __cdecl FUN_10008530(uint param_1,char *param_2,uint param_3)

{
  int *piVar1;
  char cVar2;
  char *pcVar3;
  BOOL BVar4;
  DWORD *pDVar5;
  int iVar6;
  char *pcVar7;
  DWORD local_41c;
  DWORD local_414;
  DWORD local_410;
  int local_40c;
  int *local_408;
  char local_404 [1028];
  
  local_41c = 0;
  local_40c = 0;
  if (param_3 == 0) {
    return 0;
  }
  piVar1 = &DAT_100116a0 + ((int)param_1 >> 5);
  iVar6 = (param_1 & 0x1f) * 0x24;
  local_408 = piVar1;
  if ((*(byte *)(iVar6 + 4 + *piVar1) & 0x20) != 0) {
    FUN_10008da0(param_1,0,2);
  }
  if ((*(byte *)((undefined4 *)(*piVar1 + iVar6) + 1) & 0x80) == 0) {
    BVar4 = WriteFile(*(HANDLE *)(*piVar1 + iVar6),param_2,param_3,&local_410,(LPOVERLAPPED)0x0);
    if (BVar4 == 0) {
      local_414 = GetLastError();
    }
    else {
      local_414 = 0;
      local_41c = local_410;
    }
  }
  else {
    local_414 = 0;
    pcVar7 = param_2;
    if (param_3 != 0) {
      do {
        pcVar3 = local_404;
        do {
          if (param_3 <= (uint)((int)pcVar7 - (int)param_2)) break;
          cVar2 = *pcVar7;
          pcVar7 = pcVar7 + 1;
          if (cVar2 == '\n') {
            *pcVar3 = '\r';
            local_40c = local_40c + 1;
            pcVar3 = pcVar3 + 1;
          }
          *pcVar3 = cVar2;
          pcVar3 = pcVar3 + 1;
        } while ((int)pcVar3 - (int)local_404 < 0x400);
        BVar4 = WriteFile(*(HANDLE *)(iVar6 + *local_408),local_404,(int)pcVar3 - (int)local_404,
                          &local_410,(LPOVERLAPPED)0x0);
        if (BVar4 == 0) {
          local_414 = GetLastError();
          break;
        }
        local_41c = local_41c + local_410;
        if (((int)local_410 < (int)pcVar3 - (int)local_404) ||
           (param_3 <= (uint)((int)pcVar7 - (int)param_2))) break;
      } while( true );
    }
  }
  if (local_41c != 0) {
    return local_41c - local_40c;
  }
  if (local_414 != 0) {
    if (local_414 == 5) {
      pDVar5 = FUN_10007010();
      *pDVar5 = 9;
      pDVar5 = FUN_10007020();
      *pDVar5 = 5;
      return -1;
    }
    FUN_10006f90(local_414);
    return -1;
  }
  if (((*(byte *)(iVar6 + 4 + *local_408) & 0x40) == 0) || (*param_2 != '\x1a')) {
    pDVar5 = FUN_10007010();
    *pDVar5 = 0x1c;
    pDVar5 = FUN_10007020();
    *pDVar5 = 0;
    return -1;
  }
  return 0;
}

/* 10008740  FUN_10008740  (analyzer) */
undefined4 __cdecl FUN_10008740(int param_1,LCID param_2,LCTYPE param_3,char *param_4)

{
  byte bVar1;
  bool bVar2;
  uint uVar3;
  DWORD DVar4;
  LPSTR _Source;
  char *_Dest;
  int iVar5;
  byte *pbVar6;
  CHAR local_80 [128];
  
  if (param_1 != 1) {
    if (param_1 != 0) {
      return 0xffffffff;
    }
    iVar5 = FUN_10008e20(param_2,param_3,(LPWSTR)&DAT_1000fca8,4,0);
    if (iVar5 == 0) {
      return 0xffffffff;
    }
    pbVar6 = &DAT_1000fca8;
    *param_4 = '\0';
    while( true ) {
      bVar1 = *pbVar6;
      if (DAT_1000e3d0 < 2) {
        uVar3 = (byte)PTR_DAT_1000e3e0[(uint)bVar1 * 2] & 4;
      }
      else {
        uVar3 = FUN_100052b0((uint)bVar1,4);
      }
      if (uVar3 == 0) break;
      pbVar6 = pbVar6 + 2;
      *param_4 = *param_4 * '\n' + bVar1 + -0x30;
      if (0x1000fcaf < (int)pbVar6) {
        return 0;
      }
    }
    return 0;
  }
  _Source = local_80;
  bVar2 = false;
  uVar3 = FUN_10008f50(param_2,param_3,local_80,0x80,0);
  if (uVar3 == 0) {
    DVar4 = GetLastError();
    if (((DVar4 != 0x7a) || (uVar3 = FUN_10008f50(param_2,param_3,(LPSTR)0x0,0,0), uVar3 == 0)) ||
       (_Source = (LPSTR)FUN_10004270(uVar3), _Source == (LPSTR)0x0)) goto LAB_100087f0;
    bVar2 = true;
    uVar3 = FUN_10008f50(param_2,param_3,_Source,uVar3,0);
    if (uVar3 == 0) goto LAB_100087f0;
  }
  _Dest = (char *)FUN_10004270(uVar3);
  *(char **)param_4 = _Dest;
  if (_Dest != (char *)0x0) {
    _strncpy(_Dest,_Source,uVar3);
    if (bVar2) {
      FUN_10004200(_Source);
      return 0;
    }
    return 0;
  }
LAB_100087f0:
  if (bVar2) {
    FUN_10004200(_Source);
    return 0xffffffff;
  }
  return 0xffffffff;
}

/* 100088f0  FUN_100088f0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __cdecl FUN_100088f0(byte *param_1,byte *param_2)

{
  bool bVar1;
  int iVar2;
  byte bVar3;
  byte bVar4;
  byte bVar5;
  char cVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  
  iVar2 = _DAT_1001066c;
  if (DAT_1000fbd8 == 0) {
    bVar5 = 0xff;
    do {
      do {
        cVar6 = '\0';
        if (bVar5 == 0) goto LAB_1000893e;
        bVar5 = *param_2;
        param_2 = param_2 + 1;
        bVar4 = *param_1;
        param_1 = param_1 + 1;
      } while (bVar4 == bVar5);
      bVar3 = bVar5 + 0xbf + (-((byte)(bVar5 + 0xbf) < 0x1a) & 0x20U) + 0x41;
      bVar4 = bVar4 + 0xbf;
      bVar5 = bVar4 + (-(bVar4 < 0x1a) & 0x20U) + 0x41;
    } while (bVar5 == bVar3);
    cVar6 = (bVar5 < bVar3) * -2 + '\x01';
LAB_1000893e:
    uVar7 = (uint)cVar6;
  }
  else {
    LOCK();
    _DAT_1001066c = _DAT_1001066c + 1;
    UNLOCK();
    bVar1 = 0 < DAT_10010668;
    if (bVar1) {
      LOCK();
      UNLOCK();
      _DAT_1001066c = iVar2;
      FUN_10003fd0(0x13);
    }
    uVar9 = (uint)bVar1;
    uVar7 = 0xff;
    uVar8 = 0;
    do {
      do {
        if ((char)uVar7 == '\0') goto LAB_1000899f;
        bVar5 = *param_2;
        uVar7 = CONCAT31((int3)(uVar7 >> 8),bVar5);
        param_2 = param_2 + 1;
        bVar4 = *param_1;
        uVar8 = CONCAT31((int3)(uVar8 >> 8),bVar4);
        param_1 = param_1 + 1;
      } while (bVar5 == bVar4);
      uVar8 = FUN_100053e0(uVar8);
      uVar7 = FUN_100053e0(uVar7);
    } while ((byte)uVar8 == (byte)uVar7);
    uVar8 = (uint)((byte)uVar8 < (byte)uVar7);
    uVar7 = (1 - uVar8) - (uint)(uVar8 != 0);
LAB_1000899f:
    if (uVar9 == 0) {
      LOCK();
      _DAT_1001066c = _DAT_1001066c + -1;
      UNLOCK();
    }
    else {
      FUN_10004050(0x13);
    }
  }
  return uVar7;
}

/* 100089c0  FUN_100089c0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_100089c0(byte *param_1,char *param_2,int param_3)

{
  char cVar1;
  int iVar2;
  byte bVar3;
  ushort uVar4;
  uint uVar5;
  undefined4 uVar6;
  uint uVar7;
  bool bVar8;
  uint uVar9;
  
  iVar2 = _DAT_1001066c;
  uVar6 = 0;
  if (param_3 != 0) {
    if (DAT_1000fbd8 == 0) {
      do {
        bVar3 = *param_1;
        cVar1 = *param_2;
        uVar4 = CONCAT11(bVar3,cVar1);
        if (bVar3 == 0) break;
        uVar4 = CONCAT11(bVar3,cVar1);
        uVar7 = (uint)uVar4;
        if (cVar1 == '\0') break;
        param_1 = param_1 + 1;
        param_2 = param_2 + 1;
        if ((0x40 < bVar3) && (bVar3 < 0x5b)) {
          uVar7 = (uint)CONCAT11(bVar3 + 0x20,cVar1);
        }
        uVar4 = (ushort)uVar7;
        bVar3 = (byte)uVar7;
        if ((0x40 < bVar3) && (bVar3 < 0x5b)) {
          uVar4 = (ushort)CONCAT31((int3)(uVar7 >> 8),bVar3 + 0x20);
        }
        bVar3 = (byte)(uVar4 >> 8);
        bVar8 = bVar3 < (byte)uVar4;
        if (bVar3 != (byte)uVar4) goto LAB_10008a1f;
        param_3 = param_3 + -1;
      } while (param_3 != 0);
      uVar6 = 0;
      bVar3 = (byte)(uVar4 >> 8);
      bVar8 = bVar3 < (byte)uVar4;
      if (bVar3 != (byte)uVar4) {
LAB_10008a1f:
        uVar6 = 0xffffffff;
        if (!bVar8) {
          uVar6 = 1;
        }
      }
    }
    else {
      LOCK();
      _DAT_1001066c = _DAT_1001066c + 1;
      UNLOCK();
      bVar8 = 0 < DAT_10010668;
      if (bVar8) {
        LOCK();
        UNLOCK();
        _DAT_1001066c = iVar2;
        FUN_10003fd0(0x13);
      }
      uVar9 = (uint)bVar8;
      uVar7 = 0;
      uVar5 = 0;
      do {
        uVar5 = CONCAT31((int3)(uVar5 >> 8),*param_1);
        uVar7 = CONCAT31((int3)(uVar7 >> 8),*param_2);
        if ((uVar5 == 0) || (uVar7 == 0)) break;
        param_1 = param_1 + 1;
        param_2 = param_2 + 1;
        uVar7 = FUN_100053e0(uVar7);
        uVar5 = FUN_100053e0(uVar5);
        bVar8 = uVar5 < uVar7;
        if (uVar5 != uVar7) goto LAB_10008a95;
        param_3 = param_3 + -1;
      } while (param_3 != 0);
      uVar6 = 0;
      bVar8 = uVar5 < uVar7;
      if (uVar5 != uVar7) {
LAB_10008a95:
        uVar6 = 0xffffffff;
        if (!bVar8) {
          uVar6 = 1;
        }
      }
      if (uVar9 == 0) {
        LOCK();
        _DAT_1001066c = _DAT_1001066c + -1;
        UNLOCK();
      }
      else {
        FUN_10004050(0x13);
      }
    }
  }
  return uVar6;
}

/* 10008ad0  FUN_10008ad0  (analyzer) */
undefined4 __cdecl FUN_10008ad0(uint param_1)

{
  undefined4 uVar1;
  DWORD *pDVar2;
  
  if ((param_1 < DAT_100117a0) &&
     ((*(byte *)((&DAT_100116a0)[(int)param_1 >> 5] + 4 + (param_1 & 0x1f) * 0x24) & 1) != 0)) {
    FUN_10008d00(param_1);
    uVar1 = FUN_10008b40(param_1);
    FUN_10008d70(param_1);
    return uVar1;
  }
  pDVar2 = FUN_10007010();
  *pDVar2 = 9;
  pDVar2 = FUN_10007020();
  *pDVar2 = 0;
  return 0xffffffff;
}

/* 10008b40  FUN_10008b40  (analyzer) */
undefined4 __cdecl FUN_10008b40(uint param_1)

{
  int iVar1;
  int iVar2;
  HANDLE hObject;
  BOOL BVar3;
  DWORD DVar4;
  
  iVar1 = FUN_10008cb0(param_1);
  if (iVar1 != -1) {
    if ((param_1 == 1) || (param_1 == 2)) {
      iVar1 = FUN_10008cb0(1);
      iVar2 = FUN_10008cb0(2);
      if (iVar1 == iVar2) goto LAB_10008b96;
    }
    hObject = (HANDLE)FUN_10008cb0(param_1);
    BVar3 = CloseHandle(hObject);
    if (BVar3 == 0) {
      DVar4 = GetLastError();
      goto LAB_10008b98;
    }
  }
LAB_10008b96:
  DVar4 = 0;
LAB_10008b98:
  FUN_10008c10(param_1);
  *(undefined1 *)((&DAT_100116a0)[(int)param_1 >> 5] + 4 + (param_1 & 0x1f) * 0x24) = 0;
  if (DVar4 == 0) {
    return 0;
  }
  FUN_10006f90(DVar4);
  return 0xffffffff;
}

/* 10008bd0  FUN_10008bd0  (analyzer) */
void __cdecl FUN_10008bd0(undefined4 *param_1)

{
  if (((param_1[3] & 0x83) != 0) && ((param_1[3] & 8) != 0)) {
    FUN_10004200((undefined *)param_1[2]);
    param_1[3] = param_1[3] & 0xfffffbf7;
    *param_1 = 0;
    param_1[2] = 0;
    param_1[1] = 0;
  }
  return;
}

/* 10008c10  FUN_10008c10  (analyzer) */
undefined4 __cdecl FUN_10008c10(uint param_1)

{
  int iVar1;
  DWORD *pDVar2;
  int iVar3;
  DWORD nStdHandle;
  
  if (param_1 < DAT_100117a0) {
    iVar1 = (&DAT_100116a0)[(int)param_1 >> 5];
    iVar3 = (param_1 & 0x1f) * 0x24;
    if (((*(byte *)(iVar1 + 4 + iVar3) & 1) != 0) && (*(int *)(iVar1 + iVar3) != -1)) {
      if (DAT_1000f7e8 == 1) {
        if (param_1 == 0) {
          nStdHandle = 0xfffffff6;
        }
        else if (param_1 == 1) {
          nStdHandle = 0xfffffff5;
        }
        else {
          if (param_1 != 2) goto LAB_10008c77;
          nStdHandle = 0xfffffff4;
        }
        SetStdHandle(nStdHandle,(HANDLE)0x0);
      }
LAB_10008c77:
      *(undefined4 *)((&DAT_100116a0)[(int)param_1 >> 5] + iVar3) = 0xffffffff;
      return 0;
    }
  }
  pDVar2 = FUN_10007010();
  *pDVar2 = 9;
  pDVar2 = FUN_10007020();
  *pDVar2 = 0;
  return 0xffffffff;
}

/* 10008cb0  FUN_10008cb0  (analyzer) */
undefined4 __cdecl FUN_10008cb0(uint param_1)

{
  DWORD *pDVar1;
  
  if ((param_1 < DAT_100117a0) &&
     ((*(byte *)((&DAT_100116a0)[(int)param_1 >> 5] + 4 + (param_1 & 0x1f) * 0x24) & 1) != 0)) {
    return *(undefined4 *)((&DAT_100116a0)[(int)param_1 >> 5] + (param_1 & 0x1f) * 0x24);
  }
  pDVar1 = FUN_10007010();
  *pDVar1 = 9;
  pDVar1 = FUN_10007020();
  *pDVar1 = 0;
  return 0xffffffff;
}

/* 10008d00  FUN_10008d00  (analyzer) */
void __cdecl FUN_10008d00(uint param_1)

{
  int iVar1;
  int iVar2;
  
  iVar2 = (param_1 & 0x1f) * 0x24;
  iVar1 = (&DAT_100116a0)[(int)param_1 >> 5] + iVar2;
  if (*(int *)(iVar1 + 8) == 0) {
    FUN_10003fd0(0x11);
    if (*(int *)(iVar1 + 8) == 0) {
      InitializeCriticalSection((LPCRITICAL_SECTION)(iVar1 + 0xc));
      *(int *)(iVar1 + 8) = *(int *)(iVar1 + 8) + 1;
    }
    FUN_10004050(0x11);
  }
  EnterCriticalSection((LPCRITICAL_SECTION)((&DAT_100116a0)[(int)param_1 >> 5] + 0xc + iVar2));
  return;
}

/* 10008d70  FUN_10008d70  (analyzer) */
void __cdecl FUN_10008d70(uint param_1)

{
  LeaveCriticalSection
            ((LPCRITICAL_SECTION)
             ((&DAT_100116a0)[(int)param_1 >> 5] + 0xc + (param_1 & 0x1f) * 0x24));
  return;
}

/* 10008da0  FUN_10008da0  (analyzer) */
DWORD __cdecl FUN_10008da0(uint param_1,LONG param_2,DWORD param_3)

{
  HANDLE hFile;
  DWORD *pDVar1;
  DWORD DVar2;
  uint uVar3;
  
  hFile = (HANDLE)FUN_10008cb0(param_1);
  if (hFile == (HANDLE)0xffffffff) {
    pDVar1 = FUN_10007010();
    *pDVar1 = 9;
    return 0xffffffff;
  }
  DVar2 = SetFilePointer(hFile,param_2,(PLONG)0x0,param_3);
  if (DVar2 == 0xffffffff) {
    uVar3 = GetLastError();
  }
  else {
    uVar3 = 0;
  }
  if (uVar3 == 0) {
    *(byte *)((&DAT_100116a0)[(int)param_1 >> 5] + 4 + (param_1 & 0x1f) * 0x24) =
         *(byte *)((&DAT_100116a0)[(int)param_1 >> 5] + 4 + (param_1 & 0x1f) * 0x24) & 0xfd;
    return DVar2;
  }
  FUN_10006f90(uVar3);
  return 0xffffffff;
}

/* 10008e20  FUN_10008e20  (analyzer) */
int __cdecl FUN_10008e20(LCID param_1,LCTYPE param_2,LPWSTR param_3,int param_4,UINT param_5)

{
  int iVar1;
  uint cchData;
  LPSTR lpLCData;
  
  if (DAT_1000fd74 == 0) {
    iVar1 = GetLocaleInfoW(0,1,(LPWSTR)0x0,0);
    if (iVar1 == 0) {
      iVar1 = GetLocaleInfoA(0,1,(LPSTR)0x0,0);
      if (iVar1 == 0) {
        return 0;
      }
      DAT_1000fd74 = 2;
    }
    else {
      DAT_1000fd74 = 1;
    }
  }
  if (DAT_1000fd74 == 1) {
    iVar1 = GetLocaleInfoW(param_1,param_2,param_3,param_4);
    return iVar1;
  }
  if (DAT_1000fd74 != 2) {
    return DAT_1000fd74;
  }
  if (param_5 == 0) {
    param_5 = DAT_1000fbe8;
  }
  cchData = GetLocaleInfoA(param_1,param_2,(LPSTR)0x0,0);
  if (cchData == 0) {
    return 0;
  }
  lpLCData = (LPSTR)FUN_10004270(cchData);
  if (lpLCData == (LPSTR)0x0) {
    return 0;
  }
  iVar1 = GetLocaleInfoA(param_1,param_2,lpLCData,cchData);
  if (iVar1 != 0) {
    if (param_4 == 0) {
      iVar1 = MultiByteToWideChar(param_5,1,lpLCData,-1,(LPWSTR)0x0,0);
      if (iVar1 != 0) {
        FUN_10004200(lpLCData);
        return iVar1;
      }
    }
    else {
      iVar1 = MultiByteToWideChar(param_5,1,lpLCData,-1,param_3,param_4);
      if (iVar1 != 0) {
        FUN_10004200(lpLCData);
        return iVar1;
      }
    }
  }
  FUN_10004200(lpLCData);
  return 0;
}

/* 10008f50  FUN_10008f50  (analyzer) */
int __cdecl FUN_10008f50(LCID param_1,LCTYPE param_2,LPSTR param_3,int param_4,UINT param_5)

{
  int iVar1;
  LPWSTR lpLCData;
  
  if (DAT_1000fd78 == 0) {
    iVar1 = GetLocaleInfoW(0,1,(LPWSTR)0x0,0);
    if (iVar1 == 0) {
      iVar1 = GetLocaleInfoA(0,1,(LPSTR)0x0,0);
      if (iVar1 == 0) {
        return 0;
      }
      DAT_1000fd78 = 2;
    }
    else {
      DAT_1000fd78 = 1;
    }
  }
  if (DAT_1000fd78 == 2) {
    iVar1 = GetLocaleInfoA(param_1,param_2,param_3,param_4);
    return iVar1;
  }
  if (DAT_1000fd78 != 1) {
    return DAT_1000fd78;
  }
  if (param_5 == 0) {
    param_5 = DAT_1000fbe8;
  }
  iVar1 = GetLocaleInfoW(param_1,param_2,(LPWSTR)0x0,0);
  if (iVar1 == 0) {
    return 0;
  }
  lpLCData = (LPWSTR)FUN_10004270(iVar1 * 2);
  if (lpLCData == (LPWSTR)0x0) {
    return 0;
  }
  iVar1 = GetLocaleInfoW(param_1,param_2,lpLCData,iVar1);
  if (iVar1 != 0) {
    if (param_4 == 0) {
      iVar1 = WideCharToMultiByte(param_5,0x220,lpLCData,-1,(LPSTR)0x0,0,(LPCSTR)0x0,(LPBOOL)0x0);
      if (iVar1 != 0) {
        FUN_10004200((undefined *)lpLCData);
        return iVar1;
      }
    }
    else {
      iVar1 = WideCharToMultiByte(param_5,0x220,lpLCData,-1,param_3,param_4,(LPCSTR)0x0,(LPBOOL)0x0)
      ;
      if (iVar1 != 0) {
        FUN_10004200((undefined *)lpLCData);
        return iVar1;
      }
    }
  }
  FUN_10004200((undefined *)lpLCData);
  return 0;
}
