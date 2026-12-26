/* vis.dev | Display and input device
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
  if (((param_2 == 1) || (param_2 == 2)) && (iVar1 = FUN_1000f550(param_1,param_2), iVar1 == 0)) {
    return 0;
  }
  _DAT_10011ab0 = param_1;
  if (((param_2 == 0) || (param_2 == 3)) && (iVar1 = FUN_1000f550(param_1,param_2), iVar1 == 0)) {
    return 0;
  }
  return 1;
}

/* 10001075  APIEntryPoint  (analyzer) */
undefined2 * __cdecl APIEntryPoint(undefined4 param_1,undefined4 *param_2,short param_3)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  
                    /* 0x1075  1  APIEntryPoint */
  if (param_3 == 0) {
    DAT_10013890 = param_2;
    puVar4 = &DAT_100138a0;
    for (iVar3 = 0x232; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar4 = *param_2;
      param_2 = param_2 + 1;
      puVar4 = puVar4 + 1;
    }
    uVar1 = FUN_1000ed60();
    DAT_10011010 = (short)uVar1;
    if (DAT_10011010 != 0) {
      puVar4 = &DAT_100138a0;
      puVar5 = DAT_10013890;
      for (iVar3 = 0x232; iVar3 != 0; iVar3 = iVar3 + -1) {
        *puVar5 = *puVar4;
        puVar4 = puVar4 + 1;
        puVar5 = puVar5 + 1;
      }
    }
  }
  else {
    uVar2 = FUN_1000edbd();
    DAT_10011010 = (short)uVar2;
    puVar4 = &DAT_100138a0;
    puVar5 = DAT_10013890;
    for (iVar3 = 0x232; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar5 = *puVar4;
      puVar4 = puVar4 + 1;
      puVar5 = puVar5 + 1;
    }
  }
  return &DAT_10011010;
}

/* 100010ed  FUN_100010ed  (analyzer) */
void __cdecl FUN_100010ed(undefined4 param_1,undefined4 param_2)

{
  (*(code *)*DAT_10013890)(param_1,param_2);
  return;
}

/* 10001105  FUN_10001105  (analyzer) */
void __cdecl FUN_10001105(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 4))(param_1);
  return;
}

/* 1000111a  FUN_1000111a  (analyzer) */
void __cdecl FUN_1000111a(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 8))(param_1);
  return;
}

/* 1000112f  FUN_1000112f  (analyzer) */
void __cdecl FUN_1000112f(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0xc))(param_1);
  return;
}

/* 10001144  FUN_10001144  (analyzer) */
void __cdecl FUN_10001144(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10013890 + 0x10))(param_1,param_2,param_3);
  return;
}

/* 10001160  FUN_10001160  (analyzer) */
void __cdecl
FUN_10001160(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 0x14))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001184  FUN_10001184  (analyzer) */
void __cdecl
FUN_10001184(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 0x18))(param_1,param_2,param_3,param_4);
  return;
}

/* 100011a8  FUN_100011a8  (analyzer) */
void __cdecl FUN_100011a8(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x1c))(param_1,param_2,param_3);
  return;
}

/* 100011c5  FUN_100011c5  (analyzer) */
void __cdecl FUN_100011c5(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x20))(param_1,param_2,param_3);
  return;
}

/* 100011e2  FUN_100011e2  (analyzer) */
void FUN_100011e2(void)

{
  (**(code **)(DAT_10013890 + 0x24))();
  return;
}

/* 100011ef  FUN_100011ef  (analyzer) */
void __cdecl FUN_100011ef(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x28))(param_1);
  return;
}

/* 10001204  FUN_10001204  (analyzer) */
void FUN_10001204(void)

{
  (**(code **)(DAT_10013890 + 0x2c))();
  return;
}

/* 10001211  FUN_10001211  (analyzer) */
void FUN_10001211(void)

{
  (**(code **)(DAT_10013890 + 0x30))();
  return;
}

/* 1000121e  FUN_1000121e  (analyzer) */
void FUN_1000121e(void)

{
  (**(code **)(DAT_10013890 + 0x34))();
  return;
}

/* 1000122b  FUN_1000122b  (analyzer) */
void __cdecl FUN_1000122b(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x38))(param_1);
  return;
}

/* 10001240  FUN_10001240  (analyzer) */
void __cdecl
FUN_10001240(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_10013890 + 0x3c))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001269  FUN_10001269  (analyzer) */
void __cdecl FUN_10001269(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x40))(param_1);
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
  (**(code **)(DAT_10013890 + 0x44))
            (CONCAT22(uVar3,param_3),param_4,CONCAT31((int3)((uint)uVar1 >> 8),param_5),
             CONCAT31((int3)((uint)uVar2 >> 8),param_6),param_7,uVar1,uVar2,param_10,param_11);
  return;
}

/* 100012b8  FUN_100012b8  (analyzer) */
void __cdecl FUN_100012b8(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x48))(param_1);
  return;
}

/* 100012cd  FUN_100012cd  (analyzer) */
void FUN_100012cd(void)

{
  (**(code **)(DAT_10013890 + 0x4c))();
  return;
}

/* 100012da  FUN_100012da  (analyzer) */
void __cdecl FUN_100012da(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x50))(param_1);
  return;
}

/* 100012ef  FUN_100012ef  (analyzer) */
void __cdecl FUN_100012ef(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x54))(param_1);
  return;
}

/* 10001304  FUN_10001304  (analyzer) */
void __cdecl FUN_10001304(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x58))(param_1,param_2);
  return;
}

/* 1000131e  FUN_1000131e  (analyzer) */
void __cdecl FUN_1000131e(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x5c))(param_1,param_2);
  return;
}

/* 10001338  FUN_10001338  (analyzer) */
void __cdecl FUN_10001338(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x60))(param_1,param_2);
  return;
}

/* 10001352  FUN_10001352  (analyzer) */
void __cdecl FUN_10001352(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 100))(param_1);
  return;
}

/* 10001368  FUN_10001368  (analyzer) */
void __cdecl FUN_10001368(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x68))(param_1);
  return;
}

/* 1000137e  FUN_1000137e  (analyzer) */
void __cdecl FUN_1000137e(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10013890 + 0x6c))(param_1,param_2,param_3);
  return;
}

/* 1000139a  FUN_1000139a  (analyzer) */
void __cdecl FUN_1000139a(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10013890 + 0x70))(param_1,param_2,param_3);
  return;
}

/* 100013b6  FUN_100013b6  (analyzer) */
void __cdecl FUN_100013b6(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x74))(param_1);
  return;
}

/* 100013cb  FUN_100013cb  (analyzer) */
void __cdecl FUN_100013cb(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x78))(param_1,param_2,param_3);
  return;
}

/* 100013e8  FUN_100013e8  (analyzer) */
void __cdecl
FUN_100013e8(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 0x7c))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001409  FUN_10001409  (analyzer) */
void __cdecl FUN_10001409(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10013890 + 0x80))(param_1,param_2,param_3);
  return;
}

/* 10001428  FUN_10001428  (analyzer) */
void __cdecl
FUN_10001428(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_10013890 + 0x84))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001450  FUN_10001450  (analyzer) */
void __cdecl
FUN_10001450(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_10013890 + 0x88))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001478  FUN_10001478  (analyzer) */
void __cdecl FUN_10001478(undefined4 param_1,undefined2 param_2,undefined1 param_3)

{
  (**(code **)(DAT_10013890 + 0x8c))(param_1,param_2,param_3);
  return;
}

/* 10001498  FUN_10001498  (analyzer) */
void __cdecl FUN_10001498(undefined4 param_1,undefined4 param_2,undefined1 param_3)

{
  (**(code **)(DAT_10013890 + 0x90))(param_1,param_2,param_3);
  return;
}

/* 100014b7  FUN_100014b7  (analyzer) */
void __cdecl FUN_100014b7(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x94))(param_1,param_2);
  return;
}

/* 100014d3  FUN_100014d3  (analyzer) */
void __cdecl FUN_100014d3(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x98))(param_1,param_2,param_3);
  return;
}

/* 100014f3  FUN_100014f3  (analyzer) */
void __cdecl FUN_100014f3(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x9c))(param_1,param_2,param_3);
  return;
}

/* 10001513  FUN_10001513  (analyzer) */
void __cdecl FUN_10001513(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0xa0))(param_1,param_2,param_3);
  return;
}

/* 10001533  FUN_10001533  (analyzer) */
void __cdecl
FUN_10001533(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined1 param_4)

{
  (**(code **)(DAT_10013890 + 0xa4))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001558  FUN_10001558  (analyzer) */
void __cdecl FUN_10001558(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0xa8))(param_1,param_2);
  return;
}

/* 10001574  FUN_10001574  (analyzer) */
void __cdecl FUN_10001574(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0xac))(param_1,param_2);
  return;
}

/* 10001590  FUN_10001590  (analyzer) */
void __cdecl FUN_10001590(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0xb0))(param_1,param_2);
  return;
}

/* 100015ac  FUN_100015ac  (analyzer) */
void __cdecl
FUN_100015ac(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 0x69c))(param_1,param_2,param_3,param_4);
  return;
}

/* 100015d1  FUN_100015d1  (analyzer) */
void __cdecl FUN_100015d1(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0xb4))(param_1);
  return;
}

/* 100015e9  FUN_100015e9  (analyzer) */
void __cdecl FUN_100015e9(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0xb8))(param_1);
  return;
}

/* 10001602  FUN_10001602  (analyzer) */
void __cdecl FUN_10001602(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0xbc))(param_1);
  return;
}

/* 1000161b  FUN_1000161b  (analyzer) */
void __cdecl FUN_1000161b(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0xc0))(param_1,param_2);
  return;
}

/* 10001637  FUN_10001637  (analyzer) */
void __cdecl
FUN_10001637(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_10013890 + 0xc4))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000165e  FUN_1000165e  (analyzer) */
void __cdecl
FUN_1000165e(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4,
            undefined1 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  (**(code **)(DAT_10013890 + 200))(param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8)
  ;
  return;
}

/* 10001693  FUN_10001693  (analyzer) */
void __cdecl
FUN_10001693(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 0xcc))(param_1,param_2,param_3,param_4);
  return;
}

/* 100016b7  FUN_100016b7  (analyzer) */
void __cdecl
FUN_100016b7(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  (**(code **)(DAT_10013890 + 0xd0))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 100016e1  FUN_100016e1  (analyzer) */
void __cdecl FUN_100016e1(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0xd4))(param_1);
  return;
}

/* 100016fa  FUN_100016fa  (analyzer) */
void __cdecl
FUN_100016fa(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 0xd8))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000171f  FUN_1000171f  (analyzer) */
void __cdecl FUN_1000171f(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0xdc))(param_1);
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
  (**(code **)(DAT_10013890 + 0xe8))(param_1);
  return;
}

/* 100017a0  FUN_100017a0  (analyzer) */
void __cdecl FUN_100017a0(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0xec))(param_1);
  return;
}

/* 100017b8  FUN_100017b8  (analyzer) */
void __cdecl FUN_100017b8(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0xf0))(param_1);
  return;
}

/* 100017d0  FUN_100017d0  (analyzer) */
void __cdecl FUN_100017d0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x698))(param_1,param_2,param_3);
  return;
}

/* 100017f1  FUN_100017f1  (analyzer) */
void __cdecl FUN_100017f1(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0xf4))(param_1);
  return;
}

/* 10001809  FUN_10001809  (analyzer) */
void __cdecl FUN_10001809(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0xf8))(param_1);
  return;
}

/* 10001821  FUN_10001821  (analyzer) */
void __cdecl FUN_10001821(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0xfc))(param_1);
  return;
}

/* 10001839  FUN_10001839  (analyzer) */
void __cdecl FUN_10001839(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x100))(param_1,param_2,param_3);
  return;
}

/* 1000185a  FUN_1000185a  (analyzer) */
void __cdecl
FUN_1000185a(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 0x104))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000187e  FUN_1000187e  (analyzer) */
void __cdecl
FUN_1000187e(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  (**(code **)(DAT_10013890 + 0x108))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 100018a6  FUN_100018a6  (analyzer) */
void __cdecl
FUN_100018a6(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5,undefined4 param_6)

{
  (**(code **)(DAT_10013890 + 0x10c))(param_1,param_2,param_3,param_4,param_5,param_6);
  return;
}

/* 100018d1  FUN_100018d1  (analyzer) */
void FUN_100018d1(void)

{
  (**(code **)(DAT_10013890 + 0x110))();
  return;
}

/* 100018e1  FUN_100018e1  (analyzer) */
void __cdecl FUN_100018e1(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 0x114))(param_1,param_2);
  return;
}

/* 100018fe  FUN_100018fe  (analyzer) */
void __cdecl FUN_100018fe(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x118))(param_1);
  return;
}

/* 10001916  FUN_10001916  (analyzer) */
void __cdecl FUN_10001916(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x11c))(param_1);
  return;
}

/* 1000192e  FUN_1000192e  (analyzer) */
void FUN_1000192e(void)

{
  (**(code **)(DAT_10013890 + 0x120))();
  return;
}

/* 1000193e  FUN_1000193e  (analyzer) */
void FUN_1000193e(void)

{
  (**(code **)(DAT_10013890 + 0x124))();
  return;
}

/* 1000194e  FUN_1000194e  (analyzer) */
void __cdecl FUN_1000194e(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x128))(param_1);
  return;
}

/* 10001967  FUN_10001967  (analyzer) */
void __cdecl FUN_10001967(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 300))(param_1,param_2);
  return;
}

/* 10001985  FUN_10001985  (analyzer) */
void __cdecl FUN_10001985(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x130))(param_1,param_2);
  return;
}

/* 100019a1  FUN_100019a1  (analyzer) */
void __cdecl FUN_100019a1(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x134))(param_1);
  return;
}

/* 100019ba  FUN_100019ba  (analyzer) */
void __cdecl FUN_100019ba(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x2c4))(param_1);
  return;
}

/* 100019d3  FUN_100019d3  (analyzer) */
void __cdecl FUN_100019d3(undefined1 param_1)

{
  (**(code **)(DAT_10013890 + 0x50c))(param_1);
  return;
}

/* 100019eb  FUN_100019eb  (analyzer) */
void __cdecl FUN_100019eb(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x510))(param_1);
  return;
}

/* 10001a03  FUN_10001a03  (analyzer) */
void __cdecl
FUN_10001a03(undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined1 param_4,
            undefined2 param_5)

{
  (**(code **)(DAT_10013890 + 0x514))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001a2e  FUN_10001a2e  (analyzer) */
void __cdecl
FUN_10001a2e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5,undefined1 param_6)

{
  (**(code **)(DAT_10013890 + 0x518))(param_1,param_2,param_3,param_4,param_5,param_6);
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
  (**(code **)(DAT_10013890 + 0x51c))
            (CONCAT22(uVar3,param_3),param_4,CONCAT31((int3)((uint)uVar1 >> 8),param_5),
             CONCAT31((int3)((uint)uVar2 >> 8),param_6),param_7,uVar1,uVar2,param_10,param_11);
  return;
}

/* 10001a99  FUN_10001a99  (analyzer) */
void __cdecl
FUN_10001a99(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4,
            undefined2 param_5)

{
  (**(code **)(DAT_10013890 + 0x520))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001ac3  FUN_10001ac3  (analyzer) */
void __cdecl FUN_10001ac3(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x524))(param_1);
  return;
}

/* 10001adb  FUN_10001adb  (analyzer) */
void FUN_10001adb(void)

{
  (**(code **)(DAT_10013890 + 0x528))();
  return;
}

/* 10001aeb  FUN_10001aeb  (analyzer) */
void FUN_10001aeb(void)

{
  (**(code **)(DAT_10013890 + 0x52c))();
  return;
}

/* 10001afb  FUN_10001afb  (analyzer) */
void FUN_10001afb(void)

{
  (**(code **)(DAT_10013890 + 0x530))();
  return;
}

/* 10001b0b  FUN_10001b0b  (analyzer) */
void FUN_10001b0b(void)

{
  (**(code **)(DAT_10013890 + 0x534))();
  return;
}

/* 10001b1b  FUN_10001b1b  (analyzer) */
void FUN_10001b1b(void)

{
  (**(code **)(DAT_10013890 + 0x538))();
  return;
}

/* 10001b2b  FUN_10001b2b  (analyzer) */
void FUN_10001b2b(void)

{
  (**(code **)(DAT_10013890 + 0x53c))();
  return;
}

/* 10001b3b  FUN_10001b3b  (analyzer) */
void FUN_10001b3b(void)

{
  (**(code **)(DAT_10013890 + 0x540))();
  return;
}

/* 10001b4b  FUN_10001b4b  (analyzer) */
void FUN_10001b4b(void)

{
  (**(code **)(DAT_10013890 + 0x544))();
  return;
}

/* 10001b5b  FUN_10001b5b  (analyzer) */
void FUN_10001b5b(void)

{
  (**(code **)(DAT_10013890 + 0x548))();
  return;
}

/* 10001b6b  FUN_10001b6b  (analyzer) */
void FUN_10001b6b(void)

{
  (**(code **)(DAT_10013890 + 0x54c))();
  return;
}

/* 10001b7b  FUN_10001b7b  (analyzer) */
void FUN_10001b7b(void)

{
  (**(code **)(DAT_10013890 + 0x550))();
  return;
}

/* 10001b8b  FUN_10001b8b  (analyzer) */
void FUN_10001b8b(void)

{
  (**(code **)(DAT_10013890 + 0x554))();
  return;
}

/* 10001b9b  FUN_10001b9b  (analyzer) */
void FUN_10001b9b(void)

{
  (**(code **)(DAT_10013890 + 0x558))();
  return;
}

/* 10001bab  FUN_10001bab  (analyzer) */
void FUN_10001bab(void)

{
  (**(code **)(DAT_10013890 + 0x55c))();
  return;
}

/* 10001bbb  FUN_10001bbb  (analyzer) */
void FUN_10001bbb(void)

{
  (**(code **)(DAT_10013890 + 0x560))();
  return;
}

/* 10001bcb  FUN_10001bcb  (analyzer) */
void FUN_10001bcb(void)

{
  (**(code **)(DAT_10013890 + 0x564))();
  return;
}

/* 10001bdb  FUN_10001bdb  (analyzer) */
void FUN_10001bdb(void)

{
  (**(code **)(DAT_10013890 + 0x568))();
  return;
}

/* 10001beb  FUN_10001beb  (analyzer) */
void FUN_10001beb(void)

{
  (**(code **)(DAT_10013890 + 0x56c))();
  return;
}

/* 10001bfb  FUN_10001bfb  (analyzer) */
void FUN_10001bfb(void)

{
  (**(code **)(DAT_10013890 + 0x570))();
  return;
}

/* 10001c0b  FUN_10001c0b  (analyzer) */
void FUN_10001c0b(void)

{
  (**(code **)(DAT_10013890 + 0x574))();
  return;
}

/* 10001c1b  FUN_10001c1b  (analyzer) */
void FUN_10001c1b(void)

{
  (**(code **)(DAT_10013890 + 0x578))();
  return;
}

/* 10001c2b  FUN_10001c2b  (analyzer) */
void __cdecl FUN_10001c2b(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x57c))(param_1);
  return;
}

/* 10001c44  FUN_10001c44  (analyzer) */
void FUN_10001c44(void)

{
  (**(code **)(DAT_10013890 + 0x580))();
  return;
}

/* 10001c54  FUN_10001c54  (analyzer) */
void FUN_10001c54(void)

{
  (**(code **)(DAT_10013890 + 0x584))();
  return;
}

/* 10001c64  FUN_10001c64  (analyzer) */
void FUN_10001c64(void)

{
  (**(code **)(DAT_10013890 + 0x588))();
  return;
}

/* 10001c74  FUN_10001c74  (analyzer) */
void FUN_10001c74(void)

{
  (**(code **)(DAT_10013890 + 0x58c))();
  return;
}

/* 10001c84  FUN_10001c84  (analyzer) */
void __cdecl FUN_10001c84(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 0x590))(param_1,param_2);
  return;
}

/* 10001ca2  FUN_10001ca2  (analyzer) */
void __cdecl FUN_10001ca2(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 0x594))(param_1,param_2);
  return;
}

/* 10001cc0  FUN_10001cc0  (analyzer) */
void __cdecl FUN_10001cc0(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10013890 + 0x598))(param_1,param_2,param_3);
  return;
}

/* 10001ce1  FUN_10001ce1  (analyzer) */
void __cdecl FUN_10001ce1(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x59c))(param_1);
  return;
}

/* 10001cf9  FUN_10001cf9  (analyzer) */
void FUN_10001cf9(void)

{
  (**(code **)(DAT_10013890 + 0x5a0))();
  return;
}

/* 10001d09  FUN_10001d09  (analyzer) */
void __cdecl FUN_10001d09(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 0x5a4))(param_1,param_2);
  return;
}

/* 10001d26  FUN_10001d26  (analyzer) */
void __cdecl FUN_10001d26(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 0x5fc))(param_1,param_2);
  return;
}

/* 10001d43  FUN_10001d43  (analyzer) */
void __cdecl FUN_10001d43(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x600))(param_1,param_2,param_3);
  return;
}

/* 10001d64  FUN_10001d64  (analyzer) */
void __cdecl
FUN_10001d64(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  (**(code **)(DAT_10013890 + 0x604))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001d8b  FUN_10001d8b  (analyzer) */
void __cdecl FUN_10001d8b(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 0x614))(param_1,param_2);
  return;
}

/* 10001da8  FUN_10001da8  (analyzer) */
void __cdecl FUN_10001da8(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x618))(param_1);
  return;
}

/* 10001dc1  FUN_10001dc1  (analyzer) */
void __cdecl FUN_10001dc1(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x61c))(param_1,param_2,param_3);
  return;
}

/* 10001de1  FUN_10001de1  (analyzer) */
void __cdecl FUN_10001de1(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x620))(param_1);
  return;
}

/* 10001dfa  FUN_10001dfa  (analyzer) */
void __cdecl FUN_10001dfa(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x624))(param_1,param_2,param_3);
  return;
}

/* 10001e1a  FUN_10001e1a  (analyzer) */
void __cdecl FUN_10001e1a(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x628))(param_1);
  return;
}

/* 10001e33  FUN_10001e33  (analyzer) */
void __cdecl FUN_10001e33(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 0x62c))(param_1,param_2);
  return;
}

/* 10001e50  FUN_10001e50  (analyzer) */
void __cdecl FUN_10001e50(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x630))(param_1);
  return;
}

/* 10001e69  FUN_10001e69  (analyzer) */
void __cdecl FUN_10001e69(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x634))(param_1,param_2,param_3);
  return;
}

/* 10001e8a  FUN_10001e8a  (analyzer) */
void __cdecl FUN_10001e8a(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 0x638))(param_1,param_2);
  return;
}

/* 10001ea8  FUN_10001ea8  (analyzer) */
void __cdecl FUN_10001ea8(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x63c))(param_1,param_2,param_3);
  return;
}

/* 10001ec9  FUN_10001ec9  (analyzer) */
void __cdecl FUN_10001ec9(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10013890 + 0x640))(param_1,param_2);
  return;
}

/* 10001ee7  FUN_10001ee7  (analyzer) */
void __cdecl FUN_10001ee7(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x644))(param_1,param_2,param_3);
  return;
}

/* 10001f07  FUN_10001f07  (analyzer) */
void __cdecl FUN_10001f07(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x648))(param_1);
  return;
}

/* 10001f20  FUN_10001f20  (analyzer) */
void __cdecl FUN_10001f20(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x64c))(param_1,param_2);
  return;
}

/* 10001f3c  FUN_10001f3c  (analyzer) */
void __cdecl FUN_10001f3c(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x650))(param_1);
  return;
}

/* 10001f54  FUN_10001f54  (analyzer) */
void __cdecl FUN_10001f54(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10013890 + 0x654))(param_1,param_2,param_3);
  return;
}

/* 10001f74  FUN_10001f74  (analyzer) */
void __cdecl FUN_10001f74(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x658))(param_1);
  return;
}

/* 10001f8d  FUN_10001f8d  (analyzer) */
void __cdecl FUN_10001f8d(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x65c))(param_1);
  return;
}

/* 10001fa6  FUN_10001fa6  (analyzer) */
void __cdecl FUN_10001fa6(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x660))(param_1,param_2);
  return;
}

/* 10001fc3  FUN_10001fc3  (analyzer) */
void __cdecl FUN_10001fc3(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x668))(**(undefined2 **)(DAT_10013890 + 0x664),param_1);
  return;
}

/* 10001feb  FUN_10001feb  (analyzer) */
void __cdecl FUN_10001feb(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x66c))(param_1);
  return;
}

/* 10002003  FUN_10002003  (analyzer) */
undefined4 FUN_10002003(void)

{
  undefined4 uVar1;
  
  uVar1 = (**(code **)(DAT_10013890 + 0x68c))();
  return uVar1;
}

/* 10002026  FUN_10002026  (analyzer) */
void __cdecl
FUN_10002026(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_10013890 + 0x690))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000204b  FUN_1000204b  (analyzer) */
void __cdecl FUN_1000204b(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x6ac))(param_1);
  return;
}

/* 10002063  FUN_10002063  (analyzer) */
void FUN_10002063(void)

{
  (**(code **)(DAT_10013890 + 0x6b0))();
  return;
}

/* 10002073  FUN_10002073  (analyzer) */
void __cdecl FUN_10002073(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x6b4))(param_1);
  return;
}

/* 1000208b  FUN_1000208b  (analyzer) */
void FUN_1000208b(void)

{
  (**(code **)(DAT_10013890 + 0x6b8))();
  return;
}

/* 1000209b  FUN_1000209b  (analyzer) */
void FUN_1000209b(void)

{
  (**(code **)(DAT_10013890 + 0x6bc))();
  return;
}

/* 100020ab  FUN_100020ab  (analyzer) */
void FUN_100020ab(void)

{
  (**(code **)(DAT_10013890 + 0x6c0))();
  return;
}

/* 100020bb  FUN_100020bb  (analyzer) */
void FUN_100020bb(void)

{
  (**(code **)(DAT_10013890 + 0x6c4))();
  return;
}

/* 100020cb  FUN_100020cb  (analyzer) */
void FUN_100020cb(void)

{
  (**(code **)(DAT_10013890 + 0x6c8))();
  return;
}

/* 100020db  FUN_100020db  (analyzer) */
void __cdecl FUN_100020db(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x6cc))(param_1,param_2);
  return;
}

/* 100020f7  FUN_100020f7  (analyzer) */
void __cdecl FUN_100020f7(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x6d0))(param_1,param_2);
  return;
}

/* 10002113  FUN_10002113  (analyzer) */
void __cdecl FUN_10002113(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x6d4))(param_1);
  return;
}

/* 1000212b  FUN_1000212b  (analyzer) */
void __cdecl
FUN_1000212b(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 0x6d8))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000214f  FUN_1000214f  (analyzer) */
void __cdecl FUN_1000214f(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x6dc))(param_1);
  return;
}

/* 10002167  FUN_10002167  (analyzer) */
void __cdecl FUN_10002167(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x6e0))(param_1);
  return;
}

/* 1000217f  FUN_1000217f  (analyzer) */
void __cdecl
FUN_1000217f(undefined1 param_1,undefined1 param_2,undefined1 param_3,undefined1 param_4)

{
  (**(code **)(DAT_10013890 + 0x6e4))(param_1,param_2,param_3,param_4);
  return;
}

/* 100021a3  FUN_100021a3  (analyzer) */
void __cdecl FUN_100021a3(undefined2 param_1)

{
  (**(code **)(DAT_10013890 + 0x6e8))(param_1);
  return;
}

/* 100021bc  FUN_100021bc  (analyzer) */
void __cdecl FUN_100021bc(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x6ec))(param_1);
  return;
}

/* 100021d4  FUN_100021d4  (analyzer) */
void FUN_100021d4(void)

{
  (**(code **)(DAT_10013890 + 0x6f0))();
  return;
}

/* 100021e4  FUN_100021e4  (analyzer) */
void __cdecl FUN_100021e4(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x6f4))(param_1);
  return;
}

/* 100021fc  FUN_100021fc  (analyzer) */
void FUN_100021fc(void)

{
  (**(code **)(DAT_10013890 + 0x6f8))();
  return;
}

/* 1000220c  FUN_1000220c  (analyzer) */
void __cdecl FUN_1000220c(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x6fc))(param_1);
  return;
}

/* 10002224  FUN_10002224  (analyzer) */
void __cdecl FUN_10002224(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x700))(param_1);
  return;
}

/* 1000223c  FUN_1000223c  (analyzer) */
void __cdecl FUN_1000223c(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10013890 + 0x704))(param_1,param_2);
  return;
}

/* 10002258  FUN_10002258  (analyzer) */
void __cdecl
FUN_10002258(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_10013890 + 0x7c8))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000227d  FUN_1000227d  (analyzer) */
void __cdecl FUN_1000227d(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x7cc))(param_1);
  return;
}

/* 10002295  FUN_10002295  (analyzer) */
void __cdecl
FUN_10002295(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 2000))(param_1,param_2,param_3,param_4);
  return;
}

/* 100022b9  FUN_100022b9  (analyzer) */
void __cdecl
FUN_100022b9(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10013890 + 0x7d4))(param_1,param_2,param_3,param_4);
  return;
}

/* 100022dd  FUN_100022dd  (analyzer) */
void __cdecl FUN_100022dd(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x7d8))(param_1);
  return;
}

/* 100022f5  FUN_100022f5  (analyzer) */
void __cdecl FUN_100022f5(undefined4 param_1)

{
  (**(code **)(DAT_10013890 + 0x7dc))(param_1);
  return;
}

/* 1000230d  FUN_1000230d  (analyzer) */
void __cdecl FUN_1000230d(undefined4 param_1)

{
  (*DAT_100139d8)(param_1);
  return;
}

/* 1000231f  FUN_1000231f  (analyzer) */
void __cdecl FUN_1000231f(undefined4 param_1)

{
  (*DAT_100139dc)(param_1);
  return;
}

/* 10002331  FUN_10002331  (analyzer) */
void __cdecl FUN_10002331(undefined4 param_1)

{
  (*DAT_100139e0)(param_1);
  return;
}

/* 10002343  FUN_10002343  (analyzer) */
void __cdecl FUN_10002343(undefined4 param_1)

{
  (*DAT_100139e4)(param_1);
  return;
}

/* 10002355  FUN_10002355  (analyzer) */
void __cdecl FUN_10002355(undefined4 param_1)

{
  (*DAT_100139e8)(param_1);
  return;
}

/* 10002367  FUN_10002367  (analyzer) */
void FUN_10002367(void)

{
  (*DAT_100139ec)();
  return;
}

/* 10002372  FUN_10002372  (analyzer) */
void FUN_10002372(void)

{
  (*DAT_100139f0)();
  return;
}

/* 1000237d  FUN_1000237d  (analyzer) */
void FUN_1000237d(void)

{
  (*DAT_100139f4)();
  return;
}

/* 10002388  FUN_10002388  (analyzer) */
void FUN_10002388(void)

{
  (*DAT_100139f8)();
  return;
}

/* 10002393  FUN_10002393  (analyzer) */
void FUN_10002393(void)

{
  (*DAT_100139fc)();
  return;
}

/* 1000239e  FUN_1000239e  (analyzer) */
void FUN_1000239e(void)

{
  (*DAT_10013a00)();
  return;
}

/* 100023a9  FUN_100023a9  (analyzer) */
void FUN_100023a9(void)

{
  (*DAT_10013a04)();
  return;
}

/* 100023b4  FUN_100023b4  (analyzer) */
void FUN_100023b4(void)

{
  (*DAT_10013a08)();
  return;
}

/* 100023bf  FUN_100023bf  (analyzer) */
void FUN_100023bf(void)

{
  (*DAT_10013a0c)();
  return;
}

/* 100023ca  FUN_100023ca  (analyzer) */
void FUN_100023ca(void)

{
  (*DAT_10013a10)();
  return;
}

/* 100023d5  FUN_100023d5  (analyzer) */
void FUN_100023d5(void)

{
  (*DAT_10013a14)();
  return;
}

/* 100023e0  FUN_100023e0  (analyzer) */
void FUN_100023e0(void)

{
  (*DAT_10013a18)();
  return;
}

/* 100023eb  FUN_100023eb  (analyzer) */
void FUN_100023eb(void)

{
  (*DAT_10013a1c)();
  return;
}

/* 100023f6  FUN_100023f6  (analyzer) */
void FUN_100023f6(void)

{
  (*DAT_10013a20)();
  return;
}

/* 10002401  FUN_10002401  (analyzer) */
void FUN_10002401(void)

{
  (*DAT_10013a24)();
  return;
}

/* 1000240c  FUN_1000240c  (analyzer) */
void FUN_1000240c(void)

{
  (*DAT_10013a28)();
  return;
}

/* 10002417  FUN_10002417  (analyzer) */
void FUN_10002417(void)

{
  (*DAT_10013a2c)();
  return;
}

/* 10002422  FUN_10002422  (analyzer) */
void FUN_10002422(void)

{
  (*DAT_10013a30)();
  return;
}

/* 1000242d  FUN_1000242d  (analyzer) */
void __cdecl FUN_1000242d(undefined2 param_1)

{
  (*DAT_10014164)(param_1);
  return;
}

/* 10002440  FUN_10002440  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: ram */

undefined8 __fastcall FUN_10002440(undefined4 param_1,undefined4 param_2,int *param_3)

{
  short *psVar1;
  int iVar2;
  undefined4 extraout_ECX;
  uint uVar3;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 extraout_ECX_02;
  int iVar4;
  char *pcVar5;
  char *pcVar6;
  undefined8 uVar7;
  
  _DAT_10011030 = 0;
  if ((param_3 != (int *)0x0) && (iVar2 = *param_3, iVar2 != 0)) {
    DAT_100110d2 = param_3[1];
    DAT_100110d6 = param_3[2];
    _DAT_100110da = param_3[3];
    DAT_100110ce = iVar2;
    if (_DAT_100110da != 0) {
      pcVar5 = (char *)(_DAT_100110da + 0x10);
      pcVar6 = s_Not_named_10011058;
      for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar6 = *pcVar5;
        pcVar5 = pcVar5 + 1;
        pcVar6 = pcVar6 + 1;
      }
      pcVar5 = pcVar5 + 2;
      pcVar6 = &DAT_100110e2;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar6 = *pcVar5;
        pcVar5 = pcVar5 + 1;
        pcVar6 = pcVar6 + 1;
      }
      pcVar6 = &DAT_100110fa;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar6 = *pcVar5;
        pcVar5 = pcVar5 + 1;
        pcVar6 = pcVar6 + 1;
      }
      DAT_10011112 = *pcVar5;
      pcVar6 = &DAT_100110e8;
      for (iVar2 = 6; pcVar5 = pcVar5 + 1, iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar6 = *pcVar5;
        pcVar6 = pcVar6 + 1;
      }
      pcVar6 = &DAT_10011100;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar6 = *pcVar5;
        pcVar5 = pcVar5 + 1;
        pcVar6 = pcVar6 + 1;
      }
      DAT_10011112 = DAT_10011112 + *pcVar5;
      pcVar6 = &DAT_100110ee;
      for (iVar2 = 6; pcVar5 = pcVar5 + 1, iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar6 = *pcVar5;
        pcVar6 = pcVar6 + 1;
      }
      pcVar6 = &DAT_10011106;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar6 = *pcVar5;
        pcVar5 = pcVar5 + 1;
        pcVar6 = pcVar6 + 1;
      }
      DAT_10011112 = DAT_10011112 + *pcVar5;
      pcVar5 = pcVar5 + 8;
      psVar1 = &DAT_1001106a;
      for (iVar2 = 0x33; iVar2 != 0; iVar2 = iVar2 + -1) {
        *(char *)psVar1 = *pcVar5;
        pcVar5 = pcVar5 + 1;
        psVar1 = (short *)((int)psVar1 + 1);
      }
      if ((((DAT_1001106a != 0) && (DAT_100110d2 != 0)) && (*(char *)(DAT_100110d2 + 9) != '\0')) &&
         ((DAT_100110d6 != 0 && (DAT_100110ce != 0)))) {
        iVar2 = *(int *)((uint)*(byte *)(DAT_100110d6 + 0x90) * 4 + DAT_100110ce + 0x240);
        _DAT_10011113 = DAT_1001106a + -1;
        _DAT_10011123 = &LAB_10002789;
        DAT_100110de = iVar2;
        _DAT_10011121 = _DAT_10011113;
        (**(code **)(iVar2 + 0x1c))(&DAT_10011121);
        _DAT_10011115 = 0x2580;
        DAT_10011117 = 0xc3;
        psVar1 = (short *)(**(code **)(iVar2 + 0xc))(&DAT_10011113);
        if (*psVar1 == 0) {
          FUN_1000277f(extraout_ECX,(uint)DAT_1001106c);
          uVar3 = (uint)DAT_10011076;
          if ((char)DAT_10011076 < '\x01') {
            uVar3 = 1;
            DAT_10011076 = 1;
          }
          DAT_10011054 = (short)uVar3 * 6;
          DAT_1001118c = *(undefined2 *)(uVar3 * 2 + 0x1001118e);
          if ((char)uVar3 != '\x01') {
            FUN_100028b1();
          }
          DAT_10011177 = (byte)DAT_1001106e & 3;
          if (1 < DAT_10011177) {
            DAT_10011177 = 2;
          }
          FUN_100028b1();
          DAT_10011189 = -0x10;
          uVar3 = (uint)DAT_10011076;
          do {
            DAT_10011189 = DAT_10011189 + '\x01';
            FUN_100028b1();
            DAT_1001117b = ((byte)DAT_1001106e & 4) >> 2;
            FUN_100028b1();
            FUN_100028b1();
            FUN_100028b1();
            uVar3 = uVar3 - 1;
          } while (uVar3 != 0);
          if (DAT_10011076 != 1) {
            DAT_10011183 = DAT_10011076;
          }
          FUN_100028b1();
          uVar7 = FUN_1000277f(extraout_ECX_00,1000);
          iVar4 = 0;
          iVar2 = 4;
          do {
            *(undefined2 *)((int)&DAT_1001119c + iVar4) = 0;
            *(undefined2 *)((int)&DAT_1001119e + iVar4) = 0;
            *(undefined2 *)((int)&DAT_100111a0 + iVar4) = 0;
            *(undefined2 *)((int)&DAT_100111a2 + iVar4) = 0;
            *(undefined2 *)((int)&DAT_100111a4 + iVar4) = 0;
            *(undefined2 *)((int)&DAT_100111a6 + iVar4) = 0;
            iVar4 = iVar4 + 0xc;
            iVar2 = iVar2 + -1;
          } while (iVar2 != 0);
          FUN_10002940(0,(int)((ulonglong)uVar7 >> 0x20));
          uVar7 = FUN_1000277f(extraout_ECX_01,100);
          FUN_10002940(extraout_ECX_02,(int)((ulonglong)uVar7 >> 0x20));
        }
      }
    }
  }
  return CONCAT44(param_2,&DAT_10011030);
}

/* 1000270f  FUN_1000270f  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_1000270f(undefined4 param_1,undefined4 param_2,int param_3)

{
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  undefined8 uVar1;
  
  if (param_3 != 0) {
    _DAT_100110da = param_3;
    FUN_1000273c();
    uVar1 = FUN_10002440(extraout_ECX,extraout_EDX,&DAT_100110ce);
    param_2 = (undefined4)((ulonglong)uVar1 >> 0x20);
  }
  return CONCAT44(param_2,&DAT_10011054);
}

/* 1000273c  FUN_1000273c  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_1000273c(void)

{
  undefined4 in_EAX;
  undefined4 uVar1;
  
  if (DAT_1001106a != 0) {
    uVar1 = FUN_100028b1();
    DAT_10011170 = 0;
    if (DAT_100110de != 0) {
      _DAT_10011113 = (short)uVar1 + -1;
      (**(code **)(DAT_100110de + 0x10))(&DAT_10011113);
    }
  }
  return in_EAX;
}

/* 1000277f  FUN_1000277f  (analyzer) */
undefined8 __fastcall FUN_1000277f(undefined4 param_1,uint param_2)

{
  undefined2 extraout_var;
  undefined6 uVar1;
  
  uVar1 = FUN_1000eaad(param_1,(short)param_2,param_2);
  return CONCAT44(CONCAT22(extraout_var,(short)((uint6)uVar1 >> 0x20)),(int)uVar1);
}

/* 10002899  FUN_10002899  (analyzer) */
short FUN_10002899(void)

{
  int unaff_EBX;
  int unaff_EDI;
  
  return CONCAT11((&DAT_10011127)
                  [CONCAT31((int3)((uint)unaff_EBX >> 8),(char)unaff_EBX + '\x01') + unaff_EDI],
                  (&DAT_10011127)[unaff_EBX + unaff_EDI] << 1) << 1;
}

/* 100028b1  FUN_100028b1  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_100028b1(void)

{
  undefined4 in_EAX;
  byte *unaff_EDI;
  
  if (DAT_100110de != 0) {
    _DAT_10011119 = DAT_1001106a + -1;
    _DAT_1001111b = (ushort)*unaff_EDI;
    _DAT_1001111d = unaff_EDI + 1;
    (**(code **)(DAT_100110de + 0x14))(&DAT_10011119);
  }
  return in_EAX;
}

/* 100028ee  FUN_100028ee  (analyzer) */
void FUN_100028ee(void)

{
  DAT_1001116e = 0;
  DAT_10011167 = 0;
  DAT_1001118a = 0;
  DAT_1001116f = 1;
  DAT_10011170 = DAT_10011076;
  if (DAT_10011076 == '\x01') {
    DAT_1001116b = 0xc;
  }
  else {
    DAT_1001116b = 0xd;
    DAT_1001116c = 0xd;
  }
  FUN_100028b1();
  return;
}

/* 10002940  FUN_10002940  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_10002940(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  short sVar2;
  short sVar3;
  ushort uVar4;
  byte bVar5;
  byte bVar9;
  int iVar6;
  undefined3 uVar10;
  int iVar7;
  uint uVar8;
  ushort uVar11;
  int iVar12;
  uint uVar13;
  
  _DAT_100111fc = 0;
  iVar6 = 4;
  iVar12 = 0;
  do {
    *(undefined2 *)((int)&DAT_10011200 + iVar12) = 0;
    *(undefined2 *)((int)&DAT_10011202 + iVar12) = 0;
    *(undefined2 *)((int)&DAT_10011204 + iVar12) = 0;
    *(undefined2 *)((int)&DAT_10011206 + iVar12) = 0;
    *(undefined2 *)((int)&DAT_10011208 + iVar12) = 0;
    *(undefined2 *)((int)&DAT_1001120a + iVar12) = 0;
    iVar12 = iVar12 + 0xc;
    iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
  FUN_10009126();
  iVar12 = 0;
  iVar6 = 4;
  do {
    uVar10 = (undefined3)((uint)iVar6 >> 8);
    if (((&DAT_10011198)[CONCAT31(uVar10,'\x04' - (char)iVar6)] != -1) &&
       (iVar7 = CONCAT31(uVar10,(&DAT_10011198)[CONCAT31(uVar10,'\x04' - (char)iVar6)] * '\f'),
       DAT_1001118c == DAT_1001118a)) {
      sVar3 = *(short *)((int)&DAT_1001119c + iVar12);
      *(short *)((int)&DAT_1001119c + iVar12) = *(short *)((int)&DAT_100111cc + iVar12);
      sVar3 = sVar3 - *(short *)((int)&DAT_100111cc + iVar12);
      if ((DAT_10011070 & 4) != 0) {
        sVar3 = -sVar3;
      }
      *(short *)((int)&DAT_10011200 + (uint)(DAT_10011070 & 3) * 2 + iVar7) = sVar3 << 1;
      sVar3 = *(short *)((int)&DAT_1001119e + iVar12);
      *(short *)((int)&DAT_1001119e + iVar12) = *(short *)((int)&DAT_100111ce + iVar12);
      sVar3 = sVar3 - *(short *)((int)&DAT_100111ce + iVar12);
      if ((DAT_10011071 & 4) != 0) {
        sVar3 = -sVar3;
      }
      *(short *)((int)&DAT_10011200 + (uint)(DAT_10011071 & 3) * 2 + iVar7) = sVar3 << 1;
      sVar3 = *(short *)((int)&DAT_100111a0 + iVar12);
      *(short *)((int)&DAT_100111a0 + iVar12) = *(short *)((int)&DAT_100111d0 + iVar12);
      sVar3 = sVar3 - *(short *)((int)&DAT_100111d0 + iVar12);
      if ((DAT_10011072 & 4) != 0) {
        sVar3 = -sVar3;
      }
      *(short *)((int)&DAT_10011200 + (uint)(DAT_10011072 & 3) * 2 + iVar7) = sVar3 << 1;
      sVar3 = *(short *)((int)&DAT_100111a2 + iVar12);
      *(short *)((int)&DAT_100111a2 + iVar12) = *(short *)((int)&DAT_100111d2 + iVar12);
      sVar3 = sVar3 - *(short *)((int)&DAT_100111d2 + iVar12);
      if ((DAT_10011073 & 4) == 0) {
        sVar3 = -sVar3;
      }
      *(short *)((int)&DAT_10011206 + (uint)(DAT_10011073 & 3) * 2 + iVar7) = sVar3;
      sVar3 = *(short *)((int)&DAT_100111a4 + iVar12);
      *(short *)((int)&DAT_100111a4 + iVar12) = *(short *)((int)&DAT_100111d4 + iVar12);
      sVar3 = sVar3 - *(short *)((int)&DAT_100111d4 + iVar12);
      if ((DAT_10011074 & 4) == 0) {
        sVar3 = -sVar3;
      }
      *(short *)((int)&DAT_10011206 + (uint)(DAT_10011074 & 3) * 2 + iVar7) = sVar3;
      sVar3 = *(short *)((int)&DAT_100111a6 + iVar12);
      *(short *)((int)&DAT_100111a6 + iVar12) = *(short *)((int)&DAT_100111d6 + iVar12);
      sVar3 = sVar3 - *(short *)((int)&DAT_100111d6 + iVar12);
      if ((DAT_10011075 & 4) == 0) {
        sVar3 = -sVar3;
      }
      *(short *)((int)&DAT_10011206 + (uint)(DAT_10011075 & 3) * 2 + iVar7) = sVar3;
    }
    iVar12 = iVar12 + 0xc;
    iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
  uVar8 = (uint)DAT_10011054;
  uVar13 = 0;
  do {
    *(short *)((int)&DAT_1001109e + uVar13) = (short)uVar13;
    uVar13 = (uint)(ushort)((short)uVar13 + 2);
    uVar8 = uVar8 - 1;
  } while (uVar8 != 0);
  uVar8 = (uint)DAT_10011054;
  uVar13 = 0;
  iVar6 = 0;
  do {
    sVar3 = 0;
    if ((&DAT_100110e2)[uVar13] != '\0') {
      sVar2 = *(short *)((int)&DAT_10011200 + iVar6);
      sVar3 = sVar2;
      if (sVar2 < 0) {
        sVar3 = -sVar2;
      }
      sVar3 = sVar3 + (ushort)(byte)(&DAT_100110fa)[uVar13] * -8;
      if (sVar3 < 0) {
        sVar3 = 0;
      }
      if (sVar2 < 0) {
        sVar3 = -sVar3;
      }
    }
    *(short *)((int)&DAT_10011200 + iVar6) = sVar3;
    iVar6 = iVar6 + 2;
    uVar13 = uVar13 + 1;
    uVar8 = uVar8 - 1;
  } while (uVar8 != 0);
  uVar8 = (uint)DAT_10011054;
  do {
    uVar13 = uVar13 & 0xffff0000;
    do {
      uVar4 = *(ushort *)((int)&DAT_10011200 + (uint)*(ushort *)((int)&DAT_1001109e + uVar13));
      uVar11 = *(ushort *)((int)&DAT_10011200 + (uint)*(ushort *)(&DAT_100110a0 + uVar13));
      if ((short)uVar4 < 0) {
        uVar4 = -uVar4;
      }
      if ((short)uVar11 < 0) {
        uVar11 = -uVar11;
      }
      if (uVar4 < uVar11) {
        LOCK();
        uVar1 = *(undefined2 *)(&DAT_100110a0 + uVar13);
        *(undefined2 *)(&DAT_100110a0 + uVar13) = *(undefined2 *)((int)&DAT_1001109e + uVar13);
        UNLOCK();
        *(undefined2 *)((int)&DAT_1001109e + uVar13) = uVar1;
      }
      uVar13 = uVar13 + 2;
    } while ((short)uVar13 != (ushort)(DAT_10011054 * 2 + -2));
    uVar8 = uVar8 - 1;
  } while (uVar8 != 0);
  bVar9 = 0;
  uVar8 = 0;
  do {
    iVar6 = 0;
    uVar4 = *(ushort *)((int)&DAT_1001109e + uVar8);
    if ((bVar9 < DAT_10011112) && ((&DAT_100110e2)[uVar4 >> 1] != '\0')) {
      iVar6 = (int)*(short *)((int)&DAT_10011200 + (uint)uVar4);
      bVar5 = 0xf8 - ((&DAT_100110e2)[uVar4 >> 1] + -0xf);
      if (bVar5 != 0) {
        if ((char)bVar5 < '\0') {
          iVar6 = iVar6 << (-bVar5 & 0x1f);
          if (iVar6 < 0x8000) {
            if (iVar6 < -0x7fff) {
              iVar6 = 0x8001;
            }
          }
          else {
            iVar6 = 0x7fff;
          }
        }
        else {
          iVar6 = iVar6 >> (bVar5 & 0x1f);
        }
      }
    }
    *(short *)((int)&DAT_10011200 + (uint)uVar4) = (short)iVar6;
    uVar8 = (uint)(ushort)((short)uVar8 + 2);
    bVar9 = bVar9 + 1;
  } while (bVar9 != (byte)DAT_10011054);
  if (DAT_10011170 != '\0') goto LAB_10002ca3;
  do {
    FUN_100028ee();
    DAT_1001109a = DAT_10013050 + 100;
LAB_10002ca3:
  } while (DAT_1001109a < DAT_10013050);
  return CONCAT44(param_2,&DAT_100111fc);
}

/* 10002cc0  FUN_10002cc0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_10002cc0(undefined4 param_1,undefined4 param_2,int *param_3)

{
  short *psVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 extraout_ECX_02;
  undefined4 extraout_ECX_03;
  undefined4 extraout_ECX_04;
  undefined4 extraout_ECX_05;
  undefined4 extraout_ECX_06;
  int iVar3;
  undefined4 extraout_ECX_07;
  undefined4 extraout_ECX_08;
  undefined2 extraout_var;
  undefined2 extraout_var_00;
  undefined2 extraout_var_01;
  char cVar4;
  char cVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  bool bVar9;
  undefined8 uVar10;
  undefined6 uVar11;
  int *piVar12;
  
  _DAT_10011230 = 0;
  DAT_10011373 = 0;
  if ((param_3 != (int *)0x0) && (iVar2 = *param_3, iVar2 != 0)) {
    DAT_10011303 = param_3[1];
    DAT_10011307 = param_3[2];
    _DAT_1001130b = param_3[3];
    DAT_100112ff = iVar2;
    if (_DAT_1001130b != 0) {
      pcVar7 = (char *)(_DAT_1001130b + 0x10);
      pcVar8 = s_Not_named_10011258;
      for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar8 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar8 = pcVar8 + 1;
      }
      pcVar7 = pcVar7 + 2;
      pcVar8 = &DAT_1001126a;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar8 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar8 = pcVar8 + 1;
      }
      pcVar8 = &DAT_10011282;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar8 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar8 = pcVar8 + 1;
      }
      DAT_1001129a = *pcVar7;
      pcVar8 = &DAT_10011270;
      for (iVar2 = 6; pcVar7 = pcVar7 + 1, iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar8 = *pcVar7;
        pcVar8 = pcVar8 + 1;
      }
      pcVar8 = &DAT_10011288;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar8 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar8 = pcVar8 + 1;
      }
      DAT_1001129a = DAT_1001129a + *pcVar7;
      pcVar8 = &DAT_10011276;
      for (iVar2 = 6; pcVar7 = pcVar7 + 1, iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar8 = *pcVar7;
        pcVar8 = pcVar8 + 1;
      }
      pcVar8 = &DAT_1001128e;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar8 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar8 = pcVar8 + 1;
      }
      DAT_1001129a = DAT_1001129a + *pcVar7;
      pcVar7 = pcVar7 + 8;
      pcVar8 = (char *)&DAT_1001129b;
      for (iVar2 = 0x33; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pcVar8 = *pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar8 = pcVar8 + 1;
      }
      if ((((DAT_1001129b != 0) && (DAT_10011303 != 0)) && (*(char *)(DAT_10011303 + 9) != '\0')) &&
         ((DAT_10011307 != 0 && (DAT_100112ff != 0)))) {
        iVar2 = *(int *)((uint)*(byte *)(DAT_10011307 + 0x90) * 4 + DAT_100112ff + 0x240);
        _DAT_10011317 = DAT_1001129b + -1;
        _DAT_10011327 = &LAB_10003221;
        DAT_1001130f = iVar2;
        _DAT_10011325 = _DAT_10011317;
        (**(code **)(iVar2 + 0x1c))(&DAT_10011325);
        _DAT_10011319 = 0x2580;
        DAT_1001131b = 3;
        psVar1 = (short *)(**(code **)(iVar2 + 0xc))(&DAT_10011317);
        if (*psVar1 == 0) {
          FUN_1000eaad((uint)DAT_1001129d,(short)*DAT_100112c7 + DAT_1001129d,(uint)DAT_1001129d);
          FUN_1000335c();
          FUN_1000378e(extraout_ECX,100);
          _DAT_10011315 = 0x3c;
LAB_10002e88:
          _DAT_10011315 = _DAT_10011315 + -1;
          if (_DAT_10011315 == 0) {
LAB_10002fb4:
            _DAT_10011313 = 10;
            do {
              DAT_10011372 = '\0';
              DAT_1001136b = 0;
              DAT_1001136f = 9;
              DAT_10011371 = 1;
              FUN_1000335c();
              piVar12 = DAT_100112c7;
              uVar11 = FUN_1000eaad(extraout_ECX_02,(short)*DAT_100112c7 + 100,100);
              iVar2 = CONCAT22(extraout_var_01,(short)((uint6)uVar11 >> 0x20));
              *piVar12 = iVar2;
              iVar2 = iVar2 + -1;
              do {
                if (DAT_10011372 != '\0') {
                  if ((DAT_1001132b == '2') && (DAT_1001132d == 'l')) {
                    DAT_1001146a = 0;
                    DAT_10011254 = 0;
                    DAT_1001146c = 0xff;
                    bVar9 = DAT_1001132e == '1';
                    if (bVar9) {
                      DAT_1001146c = 0;
                      DAT_10011254 = 6;
                      DAT_1001146a = 1;
                      DAT_10011466 = DAT_10011466 | 1;
                      FUN_1000335c();
                      uVar10 = FUN_1000378e(extraout_ECX_03,100);
                      iVar2 = (int)((ulonglong)uVar10 >> 0x20);
                    }
                    DAT_1001146d = 0xff;
                    cVar4 = bVar9;
                    if (DAT_1001132f == '1') {
                      cVar4 = bVar9 + '\x01';
                      DAT_10011254 = DAT_10011254 + 6;
                      DAT_1001146a = DAT_1001146a + 1;
                      DAT_10011466 = DAT_10011466 | 2;
                      DAT_1001146d = bVar9;
                      FUN_1000335c();
                      uVar10 = FUN_1000378e(extraout_ECX_04,100);
                      iVar2 = (int)((ulonglong)uVar10 >> 0x20);
                    }
                    DAT_1001146e = -1;
                    cVar5 = cVar4;
                    if (DAT_10011330 == '1') {
                      cVar5 = cVar4 + '\x01';
                      DAT_10011254 = DAT_10011254 + 6;
                      DAT_1001146a = DAT_1001146a + 1;
                      DAT_10011466 = DAT_10011466 | 4;
                      DAT_1001146e = cVar4;
                      FUN_1000335c();
                      uVar10 = FUN_1000378e(extraout_ECX_05,100);
                      iVar2 = (int)((ulonglong)uVar10 >> 0x20);
                    }
                    DAT_1001146f = -1;
                    if (DAT_10011331 == '1') {
                      DAT_10011254 = DAT_10011254 + 6;
                      DAT_1001146a = DAT_1001146a + 1;
                      DAT_10011466 = DAT_10011466 | 8;
                      DAT_1001146f = cVar5;
                      FUN_1000335c();
                      uVar10 = FUN_1000378e(extraout_ECX_06,100);
                      iVar2 = (int)((ulonglong)uVar10 >> 0x20);
                    }
                    iVar3 = 4;
                    iVar6 = 0;
                    do {
                      *(undefined2 *)((int)&DAT_100113d2 + iVar6) = 0;
                      *(undefined2 *)((int)&DAT_100113d4 + iVar6) = 0;
                      *(undefined2 *)((int)&DAT_100113d6 + iVar6) = 0;
                      *(undefined2 *)((int)&DAT_100113d8 + iVar6) = 0;
                      *(undefined2 *)((int)&DAT_100113da + iVar6) = 0;
                      *(undefined2 *)((int)&DAT_100113dc + iVar6) = 0;
                      iVar6 = iVar6 + 0xc;
                      iVar3 = iVar3 + -1;
                    } while (iVar3 != 0);
                    FUN_100033df(0,iVar2);
                    uVar10 = FUN_1000378e(extraout_ECX_07,100);
                    FUN_100033df(extraout_ECX_08,(int)((ulonglong)uVar10 >> 0x20));
                    goto LAB_100031ae;
                  }
                  break;
                }
              } while (*piVar12 < iVar2);
              _DAT_10011313 = _DAT_10011313 + -1;
            } while (_DAT_10011313 != 0);
            _DAT_10011230 = 0xffff;
          }
          else {
            _DAT_10011313 = 10;
            do {
              DAT_10011372 = '\0';
              DAT_1001136b = 0;
              DAT_1001136f = 0x37;
              DAT_10011371 = 1;
              FUN_1000335c();
              piVar12 = DAT_100112c7;
              uVar11 = FUN_1000eaad(extraout_ECX_00,(short)*DAT_100112c7 + 100,100);
              iVar2 = CONCAT22(extraout_var,(short)((uint6)uVar11 >> 0x20));
              *piVar12 = iVar2;
              do {
                if (DAT_10011372 != '\0') {
                  if ((DAT_1001132b == '2') && (DAT_1001132d == 'S')) {
                    if ((DAT_10011331 == ' ') && ((DAT_10011332 == ' ' && (DAT_10011333 == '0'))))
                    goto LAB_10002fb4;
                    DAT_100113cb = DAT_10011331;
                    DAT_100113cc = DAT_10011332;
                    DAT_100113cd = DAT_10011333;
                    DAT_10011372 = '\0';
                    DAT_1001136b = 0;
                    DAT_1001136f = 0xff;
                    DAT_10011371 = 1;
                    FUN_1000335c();
                    piVar12 = DAT_100112c7;
                    uVar11 = FUN_1000eaad(extraout_ECX_01,(short)*DAT_100112c7 + 0xfa,0xfa);
                    iVar2 = CONCAT22(extraout_var_00,(short)((uint6)uVar11 >> 0x20));
                    *piVar12 = iVar2;
                    goto LAB_10002fa2;
                  }
                  break;
                }
              } while (*piVar12 < iVar2 + -1);
              _DAT_10011313 = _DAT_10011313 + -1;
            } while (_DAT_10011313 != 0);
            _DAT_10011230 = 0xffff;
          }
        }
      }
    }
  }
LAB_100031ae:
  return CONCAT44(param_2,&DAT_10011230);
  while (*piVar12 < iVar2 + -1) {
LAB_10002fa2:
    if (DAT_10011372 != '\0') break;
  }
  goto LAB_10002e88;
}

/* 100031bc  FUN_100031bc  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_100031bc(undefined4 param_1,undefined4 param_2,int param_3)

{
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  undefined8 uVar1;
  
  if (param_3 != 0) {
    _DAT_1001130b = param_3;
    FUN_100031e9();
    uVar1 = FUN_10002cc0(extraout_ECX,extraout_EDX,&DAT_100112ff);
    param_2 = (undefined4)((ulonglong)uVar1 >> 0x20);
  }
  return CONCAT44(param_2,&DAT_10011254);
}

/* 100031e9  FUN_100031e9  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_100031e9(void)

{
  undefined4 in_EAX;
  
  DAT_10011371 = 0;
  if ((DAT_1001129b != 0) && (DAT_1001130f != 0)) {
    _DAT_10011317 = DAT_1001129b + -1;
    (**(code **)(DAT_1001130f + 0x10))(&DAT_10011317);
  }
  return in_EAX;
}

/* 1000333a  FUN_1000333a  (analyzer) */
short FUN_1000333a(void)

{
  byte bVar1;
  ushort uVar2;
  byte bVar3;
  int unaff_EBX;
  int unaff_EDI;
  
  uVar2 = CONCAT11((&DAT_1001132b)
                   [CONCAT31((int3)((uint)unaff_EBX >> 8),(char)unaff_EBX + '\x01') + unaff_EDI],
                   (&DAT_1001132b)[unaff_EBX + unaff_EDI]) & 0xff7f;
  bVar3 = (byte)(uVar2 >> 8);
  bVar1 = (byte)uVar2;
  if ((bool)(bVar3 & 1)) {
    bVar1 = bVar1 | 0x80;
  }
  return CONCAT11(bVar3 >> 1,bVar1) << 2;
}

/* 1000335c  FUN_1000335c  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_1000335c(void)

{
  undefined4 in_EAX;
  byte *unaff_EDI;
  
  if (DAT_1001130f != 0) {
    _DAT_1001131d = DAT_1001129b + -1;
    _DAT_1001131f = (ushort)*unaff_EDI;
    _DAT_10011321 = unaff_EDI + 1;
    (**(code **)(DAT_1001130f + 0x14))(&DAT_1001131d);
  }
  return in_EAX;
}

/* 10003399  FUN_10003399  (analyzer) */
void FUN_10003399(void)

{
  DAT_10011372 = 0;
  DAT_1001136b = 0;
  DAT_10011468 = 0;
  DAT_1001136f = 0x11;
  DAT_10011370 = 0x11;
  DAT_10011371 = (undefined1)DAT_1001146a;
  DAT_10011373 = 1;
  FUN_1000335c();
  return;
}

/* 100033df  FUN_100033df  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_100033df(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  short sVar2;
  short sVar3;
  ushort uVar4;
  byte bVar5;
  byte bVar9;
  int iVar6;
  undefined3 uVar10;
  int iVar7;
  uint uVar8;
  ushort uVar11;
  int iVar12;
  uint uVar13;
  
  if (DAT_10011254 != 0) {
    _DAT_10011432 = 0;
    iVar6 = 4;
    iVar12 = 0;
    do {
      *(undefined2 *)((int)&DAT_10011436 + iVar12) = 0;
      *(undefined2 *)((int)&DAT_10011438 + iVar12) = 0;
      *(undefined2 *)((int)&DAT_1001143a + iVar12) = 0;
      *(undefined2 *)((int)&DAT_1001143c + iVar12) = 0;
      *(undefined2 *)((int)&DAT_1001143e + iVar12) = 0;
      *(undefined2 *)((int)&DAT_10011440 + iVar12) = 0;
      iVar12 = iVar12 + 0xc;
      iVar6 = iVar6 + -1;
    } while (iVar6 != 0);
    FUN_10009126();
    DAT_10011373 = 2;
    iVar12 = 0;
    iVar6 = 4;
    do {
      uVar10 = (undefined3)((uint)iVar6 >> 8);
      if (((&DAT_1001146c)[CONCAT31(uVar10,'\x04' - (char)iVar6)] != -1) &&
         (iVar7 = CONCAT31(uVar10,(&DAT_1001146c)[CONCAT31(uVar10,'\x04' - (char)iVar6)] * '\f'),
         DAT_10011466 == DAT_10011468)) {
        sVar3 = *(short *)((int)&DAT_100113d2 + iVar12);
        *(short *)((int)&DAT_100113d2 + iVar12) = *(short *)((int)&DAT_10011402 + iVar12);
        sVar3 = sVar3 - *(short *)((int)&DAT_10011402 + iVar12);
        if ((DAT_100112a1 & 4) != 0) {
          sVar3 = -sVar3;
        }
        *(short *)((int)&DAT_10011436 + (uint)(DAT_100112a1 & 3) * 2 + iVar7) = sVar3 << 1;
        sVar3 = *(short *)((int)&DAT_100113d4 + iVar12);
        *(short *)((int)&DAT_100113d4 + iVar12) = *(short *)((int)&DAT_10011404 + iVar12);
        sVar3 = sVar3 - *(short *)((int)&DAT_10011404 + iVar12);
        if ((DAT_100112a2 & 4) != 0) {
          sVar3 = -sVar3;
        }
        *(short *)((int)&DAT_10011436 + (uint)(DAT_100112a2 & 3) * 2 + iVar7) = sVar3 << 1;
        sVar3 = *(short *)((int)&DAT_100113d6 + iVar12);
        *(short *)((int)&DAT_100113d6 + iVar12) = *(short *)((int)&DAT_10011406 + iVar12);
        sVar3 = sVar3 - *(short *)((int)&DAT_10011406 + iVar12);
        if ((DAT_100112a3 & 4) != 0) {
          sVar3 = -sVar3;
        }
        *(short *)((int)&DAT_10011436 + (uint)(DAT_100112a3 & 3) * 2 + iVar7) = sVar3 << 1;
        sVar3 = *(short *)((int)&DAT_100113d8 + iVar12);
        *(short *)((int)&DAT_100113d8 + iVar12) = *(short *)((int)&DAT_10011408 + iVar12);
        sVar3 = sVar3 - *(short *)((int)&DAT_10011408 + iVar12);
        if ((DAT_100112a4 & 4) == 0) {
          sVar3 = -sVar3;
        }
        *(short *)((int)&DAT_1001143c + (uint)(DAT_100112a4 & 3) * 2 + iVar7) = sVar3;
        sVar3 = *(short *)((int)&DAT_100113da + iVar12);
        *(short *)((int)&DAT_100113da + iVar12) = *(short *)((int)&DAT_1001140a + iVar12);
        sVar3 = sVar3 - *(short *)((int)&DAT_1001140a + iVar12);
        if ((DAT_100112a5 & 4) == 0) {
          sVar3 = -sVar3;
        }
        *(short *)((int)&DAT_1001143c + (uint)(DAT_100112a5 & 3) * 2 + iVar7) = sVar3;
        sVar3 = *(short *)((int)&DAT_100113dc + iVar12);
        *(short *)((int)&DAT_100113dc + iVar12) = *(short *)((int)&DAT_1001140c + iVar12);
        sVar3 = sVar3 - *(short *)((int)&DAT_1001140c + iVar12);
        if ((DAT_100112a6 & 4) != 0) {
          sVar3 = -sVar3;
        }
        *(short *)((int)&DAT_1001143c + (uint)(DAT_100112a6 & 3) * 2 + iVar7) = sVar3;
      }
      iVar12 = iVar12 + 0xc;
      iVar6 = iVar6 + -1;
    } while (iVar6 != 0);
    uVar8 = (uint)DAT_10011254;
    uVar13 = 0;
    do {
      *(short *)((int)&DAT_100112cf + uVar13) = (short)uVar13;
      uVar13 = (uint)(ushort)((short)uVar13 + 2);
      uVar8 = uVar8 - 1;
    } while (uVar8 != 0);
    uVar8 = (uint)DAT_10011254;
    uVar13 = 0;
    iVar6 = 0;
    do {
      sVar3 = 0;
      if ((&DAT_1001126a)[uVar13] != '\0') {
        sVar2 = *(short *)((int)&DAT_10011436 + iVar6);
        sVar3 = sVar2;
        if (sVar2 < 0) {
          sVar3 = -sVar2;
        }
        sVar3 = sVar3 + (ushort)(byte)(&DAT_10011282)[uVar13] * -8;
        if (sVar3 < 0) {
          sVar3 = 0;
        }
        if (sVar2 < 0) {
          sVar3 = -sVar3;
        }
      }
      *(short *)((int)&DAT_10011436 + iVar6) = sVar3;
      iVar6 = iVar6 + 2;
      uVar13 = uVar13 + 1;
      uVar8 = uVar8 - 1;
    } while (uVar8 != 0);
    uVar8 = (uint)DAT_10011254;
    do {
      uVar13 = uVar13 & 0xffff0000;
      do {
        uVar4 = *(ushort *)((int)&DAT_10011436 + (uint)*(ushort *)((int)&DAT_100112cf + uVar13));
        uVar11 = *(ushort *)((int)&DAT_10011436 + (uint)*(ushort *)(&DAT_100112d1 + uVar13));
        if ((short)uVar4 < 0) {
          uVar4 = -uVar4;
        }
        if ((short)uVar11 < 0) {
          uVar11 = -uVar11;
        }
        if (uVar4 < uVar11) {
          LOCK();
          uVar1 = *(undefined2 *)(&DAT_100112d1 + uVar13);
          *(undefined2 *)(&DAT_100112d1 + uVar13) = *(undefined2 *)((int)&DAT_100112cf + uVar13);
          UNLOCK();
          *(undefined2 *)((int)&DAT_100112cf + uVar13) = uVar1;
        }
        uVar13 = uVar13 + 2;
      } while ((short)uVar13 != (ushort)(DAT_10011254 * 2 + -2));
      uVar8 = uVar8 - 1;
    } while (uVar8 != 0);
    bVar9 = 0;
    uVar8 = 0;
    do {
      iVar6 = 0;
      uVar4 = *(ushort *)((int)&DAT_100112cf + uVar8);
      if ((bVar9 < DAT_1001129a) && ((&DAT_1001126a)[uVar4 >> 1] != '\0')) {
        iVar6 = (int)*(short *)((int)&DAT_10011436 + (uint)uVar4);
        bVar5 = 0xf8 - ((&DAT_1001126a)[uVar4 >> 1] + -0xf);
        if (bVar5 != 0) {
          if ((char)bVar5 < '\0') {
            iVar6 = iVar6 << (-bVar5 & 0x1f);
            if (iVar6 < 0x8000) {
              if (iVar6 < -0x7fff) {
                iVar6 = 0x8001;
              }
            }
            else {
              iVar6 = 0x7fff;
            }
          }
          else {
            iVar6 = iVar6 >> (bVar5 & 0x1f);
          }
        }
      }
      *(short *)((int)&DAT_10011436 + (uint)uVar4) = (short)iVar6;
      uVar8 = (uint)(ushort)((short)uVar8 + 2);
      bVar9 = bVar9 + 1;
    } while (bVar9 != (byte)DAT_10011254);
    DAT_1001143e = -DAT_1001143e;
    DAT_1001144a = -DAT_1001144a;
    _DAT_10011456 = -_DAT_10011456;
    _DAT_10011462 = -_DAT_10011462;
  }
  if (DAT_10011371 != '\0') goto LAB_10003774;
  do {
    FUN_10003399();
    DAT_100112cb = DAT_10013050 + 100;
LAB_10003774:
  } while (DAT_100112cb < DAT_10013050);
  return CONCAT44(param_2,&DAT_10011432);
}

/* 1000378e  FUN_1000378e  (analyzer) */
undefined8 __fastcall FUN_1000378e(undefined4 param_1,uint param_2)

{
  undefined2 extraout_var;
  undefined6 uVar1;
  
  uVar1 = FUN_1000eaad(param_1,(short)param_2,param_2);
  return CONCAT44(CONCAT22(extraout_var,(short)((uint6)uVar1 >> 0x20)),(int)uVar1);
}

/* 100037a0  LoadMouseMovementProfile  (inferred) */
undefined * __cdecl LoadMouseMovementProfile(int param_1)

{
  int iVar1;
  
  if ((param_1 != 0) && (iVar1 = *(int *)(param_1 + 0xc), iVar1 != 0)) {
    memcpy(&DAT_10011ae0,(void *)(iVar1 + 0x22),0xd);
    memcpy(&DAT_10011ab8,(void *)(iVar1 + 0x50),10);
    **(undefined2 **)(DAT_10013890 + 0x60c) = DAT_10011ab8;
    if ((**(ushort **)(DAT_10013890 + 0x60c) & 0x180) == 0x180) {
      **(ushort **)(DAT_10013890 + 0x60c) = **(ushort **)(DAT_10013890 + 0x60c) & 0xfeff;
    }
    if ((**(ushort **)(DAT_10013890 + 0x60c) & 0x600) == 0x600) {
      **(ushort **)(DAT_10013890 + 0x60c) = **(ushort **)(DAT_10013890 + 0x60c) & 0xfbff;
    }
    if (((**(char **)(DAT_10013890 + 0x424) == '\x10') || (**(char **)(DAT_10013890 + 0x424) == ' ')
        ) || (**(char **)(DAT_10013890 + 0x424) == '0')) {
      **(undefined2 **)(DAT_10013890 + 0x608) = **(undefined2 **)(DAT_10013890 + 0x60c);
    }
    DAT_10011adc = 0;
    DAT_10011ad8 = (**(ushort **)(DAT_10013890 + 0x60c) & 0x80) != 0;
    if ((**(ushort **)(DAT_10013890 + 0x60c) & 0x200) != 0) {
      DAT_10011adc = 2;
    }
  }
  return &DAT_10011470;
}

/* 1000392f  FUN_1000392f  (analyzer) */
undefined2 * __cdecl FUN_1000392f(undefined4 param_1)

{
  *(undefined4 *)(*(int *)(DAT_10013890 + 0x5f0) + 0xc) = param_1;
  LoadMouseMovementProfile(*(int *)(DAT_10013890 + 0x5f0));
  return &DAT_10011494;
}

/* 1000395e  FUN_1000395e  (analyzer) */
undefined4 __cdecl FUN_1000395e(undefined4 param_1)

{
  **(undefined2 **)(DAT_10013890 + 0x608) = 0;
  return param_1;
}

/* 10003976  ReadMouseMovement  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 * ReadMouseMovement(void)

{
  char cVar1;
  byte bVar2;
  int iVar3;
  short sVar4;
  short sVar5;
  longlong lVar6;
  double dVar7;
  ushort local_4c;
  char local_44;
  short local_34;
  short local_30;
  short local_2c;
  short local_28;
  byte local_24;
  short local_20;
  short local_1c;
  char local_18;
  int local_8;
  
  DAT_10011ac8 = 0;
  for (local_30 = 0; local_30 < DAT_10011494; local_30 = local_30 + 1) {
    *(undefined2 *)(&DAT_10011acc + local_30 * 2) = 0;
  }
  if (((**(ushort **)(DAT_10013890 + 0x608) & 0x2000) == 0) &&
     ((**(ushort **)(DAT_10013890 + 0x608) & 0x18) != 0)) {
    local_4c = 0;
    bVar2 = (byte)*(undefined2 *)(**(int **)(DAT_10013890 + 0x1a4) + 4) & 3;
    if ((bVar2 & DAT_10011ad8) == 0) {
      if ((bVar2 & DAT_10011adc) != 0) {
        local_4c = 4;
      }
    }
    else {
      local_4c = 2;
    }
    if (**(char **)(DAT_10013890 + 0x424) == '0') {
      local_4c = local_4c + 6;
    }
    if ((local_4c != DAT_10011af4) || ((**(ushort **)(DAT_10013890 + 0x608) & 0x1000) != 0)) {
      _DAT_10011af0 = *(undefined2 *)**(undefined4 **)(DAT_10013890 + 0x1a4);
      _DAT_10011af2 = *(undefined2 *)(**(int **)(DAT_10013890 + 0x1a4) + 2);
      DAT_10011af4 = local_4c;
      **(ushort **)(DAT_10013890 + 0x608) = **(ushort **)(DAT_10013890 + 0x608) & 0xefff;
    }
    local_34 = *(short *)**(undefined4 **)(DAT_10013890 + 0x1a4);
    local_1c = **(short **)(DAT_10013890 + 0x610);
    local_20 = **(short **)(*(int *)(DAT_10013890 + 0x330) + **(short **)(DAT_10013890 + 0x5b4) * 4)
    ;
    for (local_30 = 0; local_30 < 2; local_30 = local_30 + 1) {
      local_24 = *(byte *)(((int)(short)local_4c >> 1) + 0x10011aba);
      if ((local_4c & 1) != 0) {
        local_24 = (char)local_24 >> 4;
      }
      bVar2 = local_24 & 7;
      if (bVar2 < 6) {
        sVar4 = (short)(char)(&DAT_10011ae6)[(char)bVar2];
        sVar5 = sVar4 * 2;
        local_8 = 0;
        if ((local_24 & 8) == 0) {
          local_34 = local_34 - local_1c;
          local_8 = abs((int)local_34);
          local_8 = local_8 - sVar5;
          if (0 < local_8) {
            local_8 = (local_8 * 0x10000) / (int)local_20;
            local_44 = '\f';
          }
        }
        else if (local_34 != *(short *)(&DAT_10011af0 + local_30 * 2)) {
          local_28 = local_34 - local_1c;
          local_2c = *(short *)(&DAT_10011af0 + local_30 * 2) - local_1c;
          *(short *)(&DAT_10011af0 + local_30 * 2) = local_34;
          iVar3 = abs((int)local_28);
          if ((sVar5 < iVar3) || (iVar3 = abs((int)local_2c), sVar5 < iVar3)) {
            iVar3 = abs((int)local_28);
            if (sVar5 < iVar3) {
              iVar3 = abs((int)local_2c);
              if (iVar3 <= sVar5) {
                if (local_28 < 1) {
                  local_2c = sVar4 * -2;
                }
                else {
                  local_2c = sVar5;
                }
              }
            }
            else if (local_2c < 1) {
              local_28 = sVar4 * -2;
            }
            else {
              local_28 = sVar5;
            }
            local_34 = local_28 - local_2c;
            if ((local_28 < 0) && (0 < local_2c)) {
              local_34 = local_34 + sVar4 * 4;
            }
            else if ((local_2c < 0) && (0 < local_28)) {
              local_34 = local_34 + sVar4 * -4;
            }
            iVar3 = abs((int)local_34);
            local_8 = (iVar3 << 0x10) / (int)local_20;
            local_44 = '\a';
          }
        }
        if (0 < local_8) {
          if (bVar2 < 3) {
            local_18 = DAT_10011ac0;
          }
          else {
            local_18 = DAT_10011ac1;
          }
          if (local_18 != '\0') {
            dVar7 = pow((double)local_8,(double)(int)local_18 / 90.0 + 1.0);
            lVar6 = ftol((float10)dVar7);
            local_8 = (int)lVar6;
          }
          cVar1 = (&DAT_10011ae0)[(char)bVar2];
          if (local_44 < cVar1) {
            local_8 = local_8 << (cVar1 - local_44 & 0x1fU);
          }
          else if (cVar1 < local_44) {
            local_8 = local_8 >> (local_44 - cVar1 & 0x1fU);
          }
          if (0x7fff < local_8) {
            local_8 = 0x7fff;
          }
          if (local_34 < 0) {
            *(short *)(&DAT_10011acc + (char)bVar2 * 2) = (short)local_8;
          }
          else {
            *(short *)(&DAT_10011acc + (char)bVar2 * 2) = -(short)local_8;
          }
          if (bVar2 == 0) {
            _DAT_10011acc = -_DAT_10011acc;
          }
        }
      }
      local_20 = *(short *)(*(int *)(*(int *)(DAT_10013890 + 0x330) +
                                    **(short **)(DAT_10013890 + 0x5b4) * 4) + 2);
      local_34 = *(short *)(**(int **)(DAT_10013890 + 0x1a4) + 2);
      local_1c = *(short *)(*(int *)(DAT_10013890 + 0x610) + 2);
      local_4c = local_4c + 1;
    }
  }
  return &DAT_10011ac8;
}

/* 10003ed0  FUN_10003ed0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10003ed0(int param_1)

{
  int iVar1;
  
  if ((param_1 != 0) && (iVar1 = *(int *)(param_1 + 0xc), iVar1 != 0)) {
    memcpy(&DAT_10011b18,(void *)(iVar1 + 0x22),0xd);
    memcpy(&DAT_10011af8,(void *)(iVar1 + 0x50),5);
    **(undefined2 **)(DAT_10013890 + 0x60c) = DAT_10011afb;
    if ((**(ushort **)(DAT_10013890 + 0x60c) & 0x180) == 0x180) {
      **(ushort **)(DAT_10013890 + 0x60c) = **(ushort **)(DAT_10013890 + 0x60c) & 0xfeff;
    }
    if ((**(ushort **)(DAT_10013890 + 0x60c) & 0x600) == 0x600) {
      **(ushort **)(DAT_10013890 + 0x60c) = **(ushort **)(DAT_10013890 + 0x60c) & 0xfbff;
    }
    if (((**(char **)(DAT_10013890 + 0x424) == '\x10') || (**(char **)(DAT_10013890 + 0x424) == ' ')
        ) || (**(char **)(DAT_10013890 + 0x424) == '0')) {
      **(undefined2 **)(DAT_10013890 + 0x608) = **(undefined2 **)(DAT_10013890 + 0x60c);
    }
    DAT_10011b14 = 0x400;
    DAT_10011b12 = 0x400;
    _DAT_10011b10 = 0x400;
  }
  return &DAT_10011498;
}

/* 10004031  FUN_10004031  (analyzer) */
undefined2 * __cdecl FUN_10004031(undefined4 param_1)

{
  *(undefined4 *)(*(int *)(DAT_10013890 + 0x5f0) + 0xc) = param_1;
  FUN_10003ed0(*(int *)(DAT_10013890 + 0x5f0));
  return &DAT_100114bc;
}

/* 10004060  FUN_10004060  (analyzer) */
undefined4 __cdecl FUN_10004060(undefined4 param_1)

{
  **(undefined2 **)(DAT_10013890 + 0x608) = 0;
  return param_1;
}

/* 10004078  FUN_10004078  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 * FUN_10004078(void)

{
  int iVar1;
  uint local_20;
  short local_1c [4];
  undefined4 *local_14;
  byte local_10;
  short local_c;
  uint local_8;
  
  local_14 = &DAT_10011b00;
  DAT_10011b00 = 0;
  for (local_c = 0; local_c < DAT_100114bc; local_c = local_c + 1) {
    *(undefined2 *)(&DAT_10011b04 + local_c * 2) = 0;
  }
  if ((**(ushort **)(DAT_10013890 + 0x608) & 0x18) != 0) {
    for (local_c = 0; local_c < 3; local_c = local_c + 1) {
      if (((&DAT_10011af8)[local_c] & 4) == 0) {
        local_20 = (int)*(short *)(&DAT_10011b10 + local_c * 2) - (int)local_1c[local_c];
      }
      else {
        local_20 = -((int)*(short *)(&DAT_10011b10 + local_c * 2) - (int)local_1c[local_c]);
      }
      local_8 = local_20;
      local_10 = 0xf6 - ((&DAT_10011b18)[(int)(char)(&DAT_10011af8)[local_c] & 3] + -0xf);
      if ((char)local_10 < '\x01') {
        if ((char)local_10 < '\0') {
          iVar1 = abs((int)(char)local_10);
          local_8 = local_8 << ((byte)iVar1 & 0x1f);
        }
      }
      else {
        local_8 = (int)local_20 >> (local_10 & 0x1f);
        if (0x7fff < (int)local_8) {
          local_8 = 0x7fff;
        }
        if (0xffff8001 < local_8) {
          local_8 = 0x8001;
        }
      }
      *(undefined2 *)((int)local_14 + ((int)(char)(&DAT_10011af8)[local_c] & 3U) * 2 + 4) =
           (undefined2)local_8;
    }
    _DAT_10011b10 = local_1c[0];
    DAT_10011b12 = local_1c[1];
    DAT_10011b14 = local_1c[2];
  }
  return local_14;
}

/* 10004220  FUN_10004220  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10004220(undefined4 *param_1)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  short local_18 [2];
  short local_14;
  undefined2 local_12;
  undefined1 local_10;
  short *local_c;
  short local_8;
  
  _DAT_100114d0 = 0;
  if (param_1 != (undefined4 *)0x0) {
    if (DAT_10011b58 != '\0') {
      FUN_100046c5(0);
    }
    _DAT_10013880 = *param_1;
    _DAT_10013884 = param_1[1];
    _DAT_10013888 = param_1[2];
    DAT_1001388c = (undefined4 *)param_1[3];
    if (DAT_1001388c == (undefined4 *)0x0) {
      _DAT_100114d0 = 0xffff;
    }
    else {
      puVar3 = DAT_1001388c;
      puVar4 = &DAT_10013820;
      for (iVar2 = 0x15; iVar2 != 0; iVar2 = iVar2 + -1) {
        *puVar4 = *puVar3;
        puVar3 = puVar3 + 1;
        puVar4 = puVar4 + 1;
      }
      if (((DAT_10013870 == 0) || (4 < DAT_10013870)) || (3 < DAT_10013872)) {
        _DAT_100114d0 = 0xff9c;
      }
      else if (*(char *)(*(int *)(DAT_10013890 + 0x5d8) + 9) == '\0') {
        _DAT_100114d0 = 0xff9c;
      }
      else {
        _DAT_10011b48 = DAT_10013870 - 1;
        _DAT_10011b4a = FUN_10004b03;
        local_c = (short *)(**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x1c))
                                     (&DAT_10011b48);
        if ((local_c == (short *)0x0) || (*local_c != 0)) {
          _DAT_100114d0 = 0xff9c;
        }
        else {
          local_14 = DAT_10013870 - 1;
          local_12 = *(undefined2 *)(&DAT_100114c0 + (uint)DAT_10013872 * 2);
          local_10 = 0x43;
          local_c = (short *)(**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0xc))
                                       (&local_14);
          if ((local_c == (short *)0x0) || (*local_c != 0)) {
            _DAT_100114d0 = 0xff9c;
          }
          else {
            local_18[0] = DAT_10013870 - 1;
            (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x24))(local_18);
            local_8 = 0;
            do {
              do {
                uVar1 = FUN_10004d4d(100);
              } while ((short)uVar1 != 0);
              FUN_10004a30(&DAT_100114f8,3);
              FUN_10004d4d(0x4b0);
              local_8 = local_8 + 1;
              if (((3 < local_8) && (DAT_100114c8 != 0x4f)) || (DAT_100114c8 == -1)) {
                _DAT_100114d0 = 0xff9c;
                local_18[0] = DAT_10013870 - 1;
                (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x10))(local_18);
                goto LAB_10004670;
              }
            } while (DAT_100114c8 != 0x4f);
            do {
              uVar1 = FUN_10004d4d(100);
            } while ((short)uVar1 != 0);
            FUN_10004a30(s__M2_P_B_100114fc,8);
            FUN_10004d4d(1000);
            if (DAT_100114c8 == 0x4f) {
              _DAT_10011b48 = DAT_10013870 - 1;
              _DAT_10011b4a = FUN_10004b35;
              local_c = (short *)(**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) +
                                             0x1c))(&DAT_10011b48);
              if ((local_c == (short *)0x0) || (*local_c != 0)) {
                _DAT_100114d0 = 0xff9c;
                local_18[0] = DAT_10013870 - 1;
                (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x10))(local_18);
              }
              else {
                local_18[0] = DAT_10013870 - 1;
                (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x24))(local_18);
                FUN_10004a8f();
                FUN_10004cac();
                uVar1 = FUN_10004d00(1000);
                if ((short)uVar1 == 0) {
                  _DAT_100114d0 = 0xff9c;
                  local_18[0] = DAT_10013870 - 1;
                  (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x10))(local_18);
                }
                else {
                  DAT_10011b50 = DAT_10011baa;
                  DAT_10011b52 = DAT_10011ba8;
                  DAT_10011b54 = DAT_10011bac;
                  DAT_10011b58 = '\x01';
                }
              }
            }
            else {
              _DAT_100114d0 = 0xff9c;
              local_18[0] = DAT_10013870 - 1;
              (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x10))(local_18);
            }
          }
        }
      }
    }
  }
LAB_10004670:
  return &DAT_100114d0;
}

/* 10004676  FUN_10004676  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10004676(int param_1)

{
  if (param_1 != 0) {
    FUN_100046c5(0);
    DAT_1001388c = param_1;
    FUN_10004220((undefined4 *)&DAT_10013880);
  }
  if (DAT_10013873 == '\0') {
    _DAT_100114f4 = 6;
  }
  else {
    _DAT_100114f4 = 0xc;
  }
  return &DAT_100114f4;
}

/* 100046c5  FUN_100046c5  (analyzer) */
undefined4 __cdecl FUN_100046c5(undefined4 param_1)

{
  short local_8;
  undefined2 uStack_6;
  
  FUN_10004a8f();
  if (DAT_10011b58 != '\0') {
    _local_8 = CONCAT22(uStack_6,DAT_10013870 + -1);
    (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x24))(&local_8);
    (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x10))(&local_8);
    DAT_10011b58 = '\0';
  }
  return param_1;
}

/* 1000472e  FUN_1000472e  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * FUN_1000472e(void)

{
  uint uVar1;
  int iVar2;
  short local_30;
  short local_2c;
  ushort local_28;
  short local_24;
  short local_18;
  short local_14 [4];
  short local_c;
  undefined *local_8;
  
  if (DAT_10013873 == '\0') {
    local_c = 3;
  }
  else {
    local_c = 9;
  }
  local_28 = (ushort)(DAT_10013873 != '\0');
  for (local_18 = 0; local_18 < local_c; local_18 = local_18 + 1) {
    *(undefined2 *)(&DAT_10011b2c + local_18 * 2) = 0;
  }
  uVar1 = FUN_10004d00(100);
  if ((short)uVar1 == 0) {
    local_14[0] = 0;
    local_14[1] = 0;
    local_14[2] = 0;
  }
  else {
    local_14[0] = DAT_10011baa - DAT_10011b50;
    local_14[1] = DAT_10011ba8 - DAT_10011b52;
    local_14[2] = DAT_10011bac - DAT_10011b54;
  }
  local_8 = &DAT_10011b2c + local_c * 2;
  local_24 = 3;
  for (local_18 = 0; local_18 < 3; local_18 = local_18 + 1) {
    *(short *)(local_8 + local_18 * 2) = local_14[local_18] << 1;
    if ((&DAT_10013845)[(int)local_18 + (short)local_28 * 0xd] == '\0') {
      *(undefined2 *)(local_8 + local_18 * 2) = 0;
      local_24 = local_24 + -1;
    }
    else if (((int)((uint)(byte)(&DAT_1001384b)[(int)local_18 + (short)local_28 * 0xd] * -8) <
              (int)*(short *)(local_8 + local_18 * 2)) &&
            ((int)*(short *)(local_8 + local_18 * 2) <
             (int)((uint)(byte)(&DAT_1001384b)[(int)local_18 + (short)local_28 * 0xd] * 8))) {
      *(undefined2 *)(local_8 + local_18 * 2) = 0;
      local_24 = local_24 + -1;
    }
  }
  for (; (short)(ushort)*(byte *)((short)local_28 * 0xd + 0x1001384e) < local_24;
      local_24 = local_24 + -1) {
    local_2c = 0x7fff;
    local_30 = 0;
    for (local_18 = 0; local_18 < 3; local_18 = local_18 + 1) {
      if (*(short *)(local_8 + local_18 * 2) != 0) {
        iVar2 = abs((int)*(short *)(local_8 + local_18 * 2));
        if (iVar2 <= local_2c) {
          iVar2 = abs((int)*(short *)(local_8 + local_18 * 2));
          local_2c = (short)iVar2;
          local_30 = local_18;
        }
      }
    }
    *(undefined2 *)(local_8 + local_30 * 2) = 0;
  }
  for (local_18 = 0; local_18 < 3; local_18 = local_18 + 1) {
    (&DAT_10011b50)[local_18] =
         (&DAT_10011b50)[local_18] + (*(short *)(local_8 + local_18 * 2) >> 1);
    *(short *)(local_8 + local_18 * 2) =
         (short)((int)((int)*(short *)(local_8 + local_18 * 2) *
                      (uint)(byte)(&DAT_10013845)[(int)local_18 + (short)local_28 * 0xd]) / 7);
  }
  *(short *)(local_8 + 4) = -*(short *)(local_8 + 4);
  FUN_10004cac();
  _DAT_10011b28 = 0;
  return &DAT_10011b28;
}

/* 10004a30  FUN_10004a30  (analyzer) */
int __cdecl FUN_10004a30(undefined4 param_1,undefined2 param_2)

{
  short *psVar1;
  ushort uVar3;
  int iVar2;
  short local_c;
  undefined2 local_a;
  undefined4 local_8;
  
  local_c = DAT_10013870 + -1;
  local_a = param_2;
  local_8 = param_1;
  psVar1 = (short *)(**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x240) + 0x14))(&local_c)
  ;
  uVar3 = (ushort)((uint)psVar1 >> 0x10);
  if ((psVar1 == (short *)0x0) || (*psVar1 != 0)) {
    iVar2 = (uint)uVar3 << 0x10;
  }
  else {
    iVar2 = CONCAT22(uVar3,1);
  }
  return iVar2;
}

/* 10004a8f  FUN_10004a8f  (analyzer) */
void FUN_10004a8f(void)

{
  int iVar1;
  
  if ((DAT_10011b60 & 1) != 0) {
    iVar1 = *(int *)**(undefined4 **)(DAT_10013890 + 0x1b8);
    do {
      if ((DAT_10011b60 & 1) == 0) break;
      FUN_10009126();
    } while (*(int *)**(undefined4 **)(DAT_10013890 + 0x1b8) <= iVar1 + 1000);
  }
  DAT_10011b62 = 0;
  DAT_10011b60 = DAT_10011b60 & 0xfffc;
  return;
}

/* 10004b03  FUN_10004b03  (analyzer) */
/* WARNING: Variable defined which should be unmapped: param_1 */

byte * __cdecl FUN_10004b03(byte *param_1)

{
  if ((param_1 != (byte *)0x0) && (param_1[1] == 4)) {
    DAT_100114c8 = (ushort)*param_1;
  }
  return param_1;
}

/* 10004b35  FUN_10004b35  (analyzer) */
/* WARNING: Variable defined which should be unmapped: param_1 */

char * __cdecl FUN_10004b35(char *param_1)

{
  ushort uVar1;
  char cVar2;
  short local_8;
  
  uVar1 = DAT_10011b60;
  if (((param_1 != (char *)0x0) && (param_1[1] == '\x04')) &&
     ((DAT_10011ba4 = DAT_10011ba4 + 1, DAT_10011b62 != 0 || (*param_1 == -1)))) {
    (&DAT_10011b64)[DAT_10011b62] = *param_1;
    DAT_10011b62 = DAT_10011b62 + 1;
    uVar1 = DAT_10011b60 | 1;
    if (7 < DAT_10011b62) {
      DAT_10011b62 = 0;
      cVar2 = '\0';
      for (local_8 = 0; local_8 < 7; local_8 = local_8 + 1) {
        cVar2 = cVar2 + (&DAT_10011b64)[local_8];
      }
      uVar1 = DAT_10011b60 & 0xfffe;
      if (cVar2 == DAT_10011b6b) {
        DAT_10011ba8 = CONCAT11(DAT_10011b65,DAT_10011b66);
        DAT_10011baa = CONCAT11(DAT_10011b67,DAT_10011b68);
        DAT_10011bac = CONCAT11(DAT_10011b69,DAT_10011b6a);
        uVar1 = DAT_10011b60 & 0xfffe | 2;
      }
    }
  }
  DAT_10011b60 = uVar1;
  return param_1;
}

/* 10004cac  FUN_10004cac  (analyzer) */
int FUN_10004cac(void)

{
  ushort uVar1;
  undefined4 in_EAX;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  
  uVar2 = CONCAT31((int3)(CONCAT22((short)((uint)in_EAX >> 0x10),DAT_10011b60) >> 8),
                   (char)DAT_10011b60) & 0xfffffffd;
  uVar1 = (ushort)uVar2;
  if ((DAT_10011b60 & 1) == 0) {
    DAT_10011b60 = uVar1;
    uVar4 = FUN_10004a30(&DAT_10011508,1);
    uVar1 = (ushort)((uint)uVar4 >> 0x10);
    if ((short)uVar4 == 0) {
      iVar3 = (uint)uVar1 << 0x10;
    }
    else {
      DAT_10011b60 = (ushort)CONCAT31((int3)(CONCAT22(uVar1,DAT_10011b60) >> 8),(char)DAT_10011b60)
                     | 1;
      iVar3 = CONCAT22(uVar1,1);
    }
  }
  else {
    iVar3 = CONCAT22((short)(uVar2 >> 0x10),1);
    DAT_10011b60 = uVar1;
  }
  return iVar3;
}

/* 10004d00  FUN_10004d00  (analyzer) */
uint __cdecl FUN_10004d00(int param_1)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  
  puVar1 = (undefined4 *)(param_1 + *(int *)**(undefined4 **)(DAT_10013890 + 0x1b8));
  puVar2 = puVar1;
  do {
    if ((DAT_10011b60 & 2) != 0) {
      return CONCAT22((short)((uint)puVar2 >> 0x10),1);
    }
    FUN_10009126();
    puVar2 = *(undefined4 **)(DAT_10013890 + 0x1b8);
  } while (*(int *)*puVar2 < (int)puVar1);
  return (uint)puVar2 & 0xffff0000;
}

/* 10004d4d  FUN_10004d4d  (analyzer) */
uint __cdecl FUN_10004d4d(int param_1)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  
  puVar1 = (undefined4 *)(param_1 + *(int *)**(undefined4 **)(DAT_10013890 + 0x1b8));
  DAT_100114c8 = -1;
  puVar2 = puVar1;
  do {
    if (DAT_100114c8 != -1) {
      return CONCAT22((short)((uint)puVar2 >> 0x10),1);
    }
    FUN_10009126();
    puVar2 = *(undefined4 **)(DAT_10013890 + 0x1b8);
  } while (*(int *)*puVar2 < (int)puVar1);
  return (uint)puVar2 & 0xffff0000;
}

/* 10004db0  FUN_10004db0  (analyzer) */
int FUN_10004db0(undefined4 param_1,int param_2)

{
  if (param_2 == 1) {
    FUN_1000bbc1();
  }
  else if (param_2 == 2) {
    FUN_1000d15b();
  }
  else if (param_2 == 3) {
    FUN_1000bcc5();
  }
  return param_2;
}

/* 10004dea  FUN_10004dea  (analyzer) */
int FUN_10004dea(void)

{
  int iVar1;
  DWORD DVar2;
  CHAR local_160 [64];
  int local_120;
  FARPROC local_11c;
  CHAR local_118 [128];
  _OSVERSIONINFOA local_98;
  
  SetLastError(0);
  local_98.dwOSVersionInfoSize = 0x94;
  GetVersionExA(&local_98);
  DAT_1001306c = (uint)(local_98.dwPlatformId == 0);
  if (DAT_1001306c == 0) {
    iVar1 = 1;
  }
  else if (DAT_10011bb4 == 0) {
    DAT_10011bb4 = DAT_10011bb4 + 1;
    DAT_10011bb8 = LoadLibraryA(s_W32SCOMB_DLL_10011510);
    if (DAT_10011bb8 == (HMODULE)0x0) {
      LoadStringA(DAT_10011bbc,3,local_118,0x80);
      MessageBoxA((HWND)0x0,local_118,(LPCSTR)0x0,0x10);
    }
    else {
      local_11c = GetProcAddress(DAT_10011bb8,s_UTRegister_10011520);
      if (local_11c != (FARPROC)0x0) {
        DAT_10011bbc = GetModuleHandleA(s_VIS_DEV_1001152c);
        local_120 = (*local_11c)(DAT_10011bbc,s_vis16_dll_10011534,2,3,&DAT_10011bb0,FUN_10004db0,
                                 &DAT_10011bc0);
        DVar2 = GetLastError();
        if (local_120 == 0) {
          wsprintfA(local_160,s_Error_Code__ld_10011540,DVar2);
          if (DVar2 < 0x432) {
            if (DVar2 == 0x431) {
              LoadStringA(DAT_10011bbc,9,local_118,0x80);
              local_120 = 1;
            }
            else {
              switch(DVar2) {
              case 1:
                LoadStringA(DAT_10011bbc,8,local_118,0x80);
                break;
              case 2:
                LoadStringA(DAT_10011bbc,6,local_118,0x80);
                break;
              case 3:
                LoadStringA(DAT_10011bbc,7,local_118,0x80);
                break;
              case 8:
                LoadStringA(DAT_10011bbc,5,local_118,0x80);
                break;
              case 0xb:
                LoadStringA(DAT_10011bbc,10,local_118,0x80);
              }
            }
          }
          MessageBoxA((HWND)0x0,local_118,local_160,0x10);
        }
        return local_120;
      }
      LoadStringA(DAT_10011bbc,4,local_118,0x80);
      MessageBoxA((HWND)0x0,local_118,(LPCSTR)0x0,0x10);
    }
    iVar1 = 0;
  }
  else {
    iVar1 = 1;
    DAT_10011bb4 = DAT_10011bb4 + 1;
  }
  return iVar1;
}

/* 100050c4  FUN_100050c4  (analyzer) */
undefined4 FUN_100050c4(void)

{
  FARPROC pFVar1;
  
  SetLastError(0);
  if (((DAT_1001306c != 0) && (DAT_10011bb4 = DAT_10011bb4 + -1, DAT_10011bb4 == 0)) &&
     (DAT_10011bb8 != (HMODULE)0x0)) {
    pFVar1 = GetProcAddress(DAT_10011bb8,s_UTUnRegister_10011550);
    DAT_10011bbc = GetModuleHandleA(s_VIS_DEV_10011560);
    if (pFVar1 != (FARPROC)0x0) {
      (*pFVar1)(DAT_10011bbc);
    }
    FreeLibrary(DAT_10011bb8);
  }
  return 1;
}

/* 10005142  FUN_10005142  (analyzer) */
undefined * __thiscall FUN_10005142(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,0,0,this);
  }
  return puVar1;
}

/* 10005170  FUN_10005170  (analyzer) */
void __cdecl FUN_10005170(undefined4 param_1)

{
  if (DAT_10011bb0 != (code *)0x0) {
    (*DAT_10011bb0)(param_1,1,0);
  }
  return;
}

/* 1000518c  FUN_1000518c  (analyzer) */
void __cdecl FUN_1000518c(undefined4 param_1)

{
  if (DAT_10011bb0 != (code *)0x0) {
    (*DAT_10011bb0)(param_1,2,0);
  }
  return;
}

/* 100051a8  FUN_100051a8  (analyzer) */
undefined * __thiscall FUN_100051a8(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,3,0,this);
  }
  return puVar1;
}

/* 100051d6  FUN_100051d6  (analyzer) */
undefined * __thiscall FUN_100051d6(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,4,0,this);
  }
  return puVar1;
}

/* 10005204  FUN_10005204  (analyzer) */
undefined * __thiscall FUN_10005204(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,5,0,this);
  }
  return puVar1;
}

/* 10005232  FUN_10005232  (analyzer) */
undefined * __thiscall FUN_10005232(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,6,0,this);
  }
  return puVar1;
}

/* 10005260  FUN_10005260  (analyzer) */
undefined * __thiscall FUN_10005260(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,7,0,this);
  }
  return puVar1;
}

/* 1000528e  FUN_1000528e  (analyzer) */
undefined * __thiscall FUN_1000528e(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,8,0,this);
  }
  return puVar1;
}

/* 100052bc  FUN_100052bc  (analyzer) */
undefined * __thiscall FUN_100052bc(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,9,0,this);
  }
  return puVar1;
}

/* 100052ea  FUN_100052ea  (analyzer) */
undefined * __thiscall FUN_100052ea(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,10,0,this);
  }
  return puVar1;
}

/* 10005318  FUN_10005318  (analyzer) */
undefined * __thiscall FUN_10005318(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,0xb,0,this);
  }
  return puVar1;
}

/* 10005346  FUN_10005346  (analyzer) */
void __cdecl FUN_10005346(undefined4 param_1)

{
  if (DAT_10011bb0 != (code *)0x0) {
    (*DAT_10011bb0)(param_1,0xc,0);
  }
  return;
}

/* 10005362  FUN_10005362  (analyzer) */
undefined * __thiscall FUN_10005362(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,0xd,0,this);
  }
  return puVar1;
}

/* 10005390  FUN_10005390  (analyzer) */
void __cdecl FUN_10005390(undefined4 param_1)

{
  if (DAT_10011bb0 != (code *)0x0) {
    (*DAT_10011bb0)(param_1,0xe,0);
  }
  return;
}

/* 100053ac  FUN_100053ac  (analyzer) */
void __cdecl FUN_100053ac(undefined4 param_1)

{
  if (DAT_10011bb0 != (code *)0x0) {
    (*DAT_10011bb0)(param_1,0xf,0);
  }
  return;
}

/* 100053c8  FUN_100053c8  (analyzer) */
undefined * __thiscall FUN_100053c8(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,0x10,0,this);
  }
  return puVar1;
}

/* 100053f6  FUN_100053f6  (analyzer) */
void __cdecl FUN_100053f6(undefined4 param_1)

{
  if (DAT_10011bb0 != (code *)0x0) {
    (*DAT_10011bb0)(param_1,0x11,0);
  }
  return;
}

/* 10005412  FUN_10005412  (analyzer) */
void FUN_10005412(void)

{
  if (DAT_10011bb0 != (code *)0x0) {
    (*DAT_10011bb0)(0,0x12,0);
  }
  return;
}

/* 10005438  FUN_10005438  (analyzer) */
void FUN_10005438(void)

{
  if (DAT_10011bb0 != (code *)0x0) {
    (*DAT_10011bb0)(0,0x13,0);
  }
  return;
}

/* 1000545e  FUN_1000545e  (analyzer) */
void FUN_1000545e(void)

{
  if (DAT_10011bb0 != (code *)0x0) {
    (*DAT_10011bb0)(0,0x14,0);
  }
  return;
}

/* 10005484  FUN_10005484  (analyzer) */
undefined * __thiscall FUN_10005484(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,0x15,0,this);
  }
  return puVar1;
}

/* 100054b2  FUN_100054b2  (analyzer) */
undefined * __thiscall FUN_100054b2(void *this,undefined4 param_1)

{
  undefined *puVar1;
  
  if (DAT_10011bb0 == (code *)0x0) {
    puVar1 = &DAT_1001150c;
  }
  else {
    puVar1 = (undefined *)(*DAT_10011bb0)(param_1,0x16,0,this);
  }
  return puVar1;
}

/* 100054e0  FUN_100054e0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * FUN_100054e0(void)

{
  MMRESULT MVar1;
  joyinfo_tag local_18;
  UINT local_8;
  
  _DAT_100115a8 = 0xffff;
  DAT_10011bec = 0xffff;
  local_8 = joyGetNumDevs();
  if (local_8 != 0) {
    MVar1 = joyGetPos(0,&local_18);
    if (MVar1 == 0) {
      DAT_10011bec = 0;
    }
    if (DAT_10011bec != 0xffff) {
      _DAT_100115a8 = 0;
      DAT_10011c00 = local_18.wXpos;
      DAT_10011bd0 = local_18.wYpos;
    }
  }
  return &DAT_100115a8;
}

/* 10005552  FUN_10005552  (analyzer) */
undefined * __cdecl FUN_10005552(int param_1)

{
  int local_8;
  
  if ((param_1 != 0) && (param_1 != -0x22)) {
    for (local_8 = 0; local_8 < 6; local_8 = local_8 + 1) {
      u__10011568[local_8] = L'\a' - *(char *)(param_1 + local_8 + 0x22);
      if (2 < local_8) {
        u__10011568[local_8] = u__10011568[local_8] + L'\xffff';
      }
      *(short *)(&DAT_10011578 + local_8 * 2) = (short)*(char *)(param_1 + local_8 + 0x28) << 3;
    }
    DAT_10011584 = (short)*(char *)(param_1 + 0x2e);
    DAT_10011c08 = *(byte *)(param_1 + 0x52);
    DAT_10011bdc = (ushort)((DAT_10011c08 & 1) != 0) | -(ushort)((DAT_10011c08 & 2) != 0) & 2;
    for (local_8 = 0; local_8 < 3; local_8 = local_8 + 1) {
      (&DAT_10011bc8)[local_8 * 2] = *(byte *)(param_1 + local_8 + 0x53) & 7;
      (&DAT_10011bc9)[local_8 * 2] = *(char *)(param_1 + local_8 + 0x53) >> 4 & 7;
    }
  }
  return &DAT_100115cc;
}

/* 10005697  FUN_10005697  (analyzer) */
void FUN_10005697(void)

{
  return;
}

/* 1000569c  FUN_1000569c  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 * FUN_1000569c(void)

{
  short sVar1;
  MMRESULT MVar2;
  int iVar3;
  int iVar4;
  short sVar5;
  int local_40;
  int local_3c;
  int local_38;
  int local_34;
  ushort local_28;
  ushort local_20;
  joyinfo_tag local_18;
  int local_8;
  
  DAT_10011c20 = 0;
  DAT_10011c2e = 0;
  DAT_10011c2c = 0;
  DAT_10011c2a = 0;
  DAT_10011c28 = 0;
  DAT_10011c26 = 0;
  _DAT_10011c24 = 0;
  _DAT_10011bf0 = 0;
  DAT_10011bfe = 0;
  DAT_10011bfc = 0;
  DAT_10011bfa = 0;
  DAT_10011bf8 = 0;
  DAT_10011bf6 = 0;
  _DAT_10011bf4 = 0;
  if ((DAT_10011bec != 0xffff) && (MVar2 = joyGetPos(DAT_10011bec,&local_18), MVar2 == 0)) {
    local_20 = (ushort)DAT_10011bc8;
    local_28 = (ushort)DAT_10011bc9;
    sVar5 = (short)(DAT_10011c00 - local_18.wXpos >> 4);
    sVar1 = (short)(DAT_10011bd0 - local_18.wYpos >> 4);
    if ((local_18.wButtons & 1) == 0) {
      if ((local_18.wButtons & 2) != 0) {
        if ((DAT_10011bdc & 2) == 0) {
          local_20 = (ushort)DAT_10011bcc;
          local_28 = (ushort)DAT_10011bcd;
        }
        else {
          DAT_10011c20 = DAT_10011c20 | 2;
        }
      }
    }
    else if ((DAT_10011bdc & 1) == 0) {
      local_20 = (ushort)DAT_10011bca;
      local_28 = (ushort)DAT_10011bcb;
    }
    else {
      DAT_10011c20 = DAT_10011c20 | 1;
    }
    if (local_20 == 0) {
      _DAT_10011bf4 = -sVar5;
    }
    else if ((local_20 != 0) && (local_20 < 6)) {
      *(short *)(&DAT_10011bf4 + (short)local_20 * 2) = sVar5;
    }
    switch(local_28) {
    case 0:
    case 2:
    case 4:
    case 5:
      *(short *)(&DAT_10011bf4 + (short)local_28 * 2) = sVar1;
      break;
    case 1:
    case 3:
      *(short *)(&DAT_10011bf4 + (short)local_28 * 2) = -sVar1;
    }
    if (DAT_10011584 < 2) {
      iVar3 = abs((int)*(short *)(&DAT_10011bf4 + (short)local_20 * 2));
      iVar4 = abs((int)*(short *)(&DAT_10011bf4 + (short)local_28 * 2));
      if (iVar4 < iVar3) {
        *(undefined2 *)(&DAT_10011bf4 + (short)local_28 * 2) = 0;
      }
      else {
        *(undefined2 *)(&DAT_10011bf4 + (short)local_20 * 2) = 0;
      }
    }
    if (local_20 < 6) {
      if (u__10011568[(short)local_20] < L'\x02') {
        if (u__10011568[(short)local_20] < L'\x01') {
          local_34 = (int)*(short *)(&DAT_10011bf4 + (short)local_20 * 2) <<
                     (-(char)u__10011568[(short)local_20] & 0x1fU);
          if (0xfffe < local_34) {
            local_34 = 0xffff;
          }
          if (local_34 < -0xfffe) {
            local_38 = -0xffff;
          }
          else {
            local_38 = local_34;
          }
          local_8 = local_38;
          *(short *)(&DAT_10011c24 + (short)local_20 * 2) = (short)local_38;
        }
        else {
          *(undefined2 *)(&DAT_10011c24 + (short)local_20 * 2) =
               *(undefined2 *)(&DAT_10011bf4 + (short)local_20 * 2);
        }
      }
      else {
        *(short *)(&DAT_10011c24 + (short)local_20 * 2) =
             (short)((int)*(short *)(&DAT_10011bf4 + (short)local_20 * 2) >>
                    ((byte)u__10011568[(short)local_20] & 0x1f));
      }
      iVar3 = abs((int)*(short *)(&DAT_10011c24 + (short)local_20 * 2));
      if (iVar3 < *(short *)(&DAT_10011578 + (short)local_20 * 2)) {
        *(undefined2 *)(&DAT_10011c24 + (short)local_20 * 2) = 0;
      }
    }
    if (local_28 < 6) {
      if (u__10011568[(short)local_28] < L'\x02') {
        if (u__10011568[(short)local_28] < L'\x01') {
          local_3c = (int)*(short *)(&DAT_10011bf4 + (short)local_28 * 2) <<
                     (-(char)u__10011568[(short)local_28] & 0x1fU);
          if (0xfffe < local_3c) {
            local_3c = 0xffff;
          }
          if (local_3c < -0xfffe) {
            local_40 = -0xffff;
          }
          else {
            local_40 = local_3c;
          }
          local_8 = local_40;
          *(short *)(&DAT_10011c24 + (short)local_28 * 2) = (short)local_40;
        }
        else {
          *(undefined2 *)(&DAT_10011c24 + (short)local_28 * 2) =
               *(undefined2 *)(&DAT_10011bf4 + (short)local_28 * 2);
        }
      }
      else {
        *(short *)(&DAT_10011c24 + (short)local_28 * 2) =
             (short)((int)*(short *)(&DAT_10011bf4 + (short)local_28 * 2) >>
                    ((byte)u__10011568[(short)local_28] & 0x1f));
      }
      iVar3 = abs((int)*(short *)(&DAT_10011c24 + (short)local_28 * 2));
      if (iVar3 < *(short *)(&DAT_10011578 + (short)local_28 * 2)) {
        *(undefined2 *)(&DAT_10011c24 + (short)local_28 * 2) = 0;
      }
    }
  }
  return &DAT_10011c20;
}

/* 10005b55  FUN_10005b55  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * FUN_10005b55(void)

{
  MMRESULT MVar1;
  joyinfo_tag local_18;
  UINT local_8;
  
  _DAT_100115d0 = 0xffff;
  DAT_10011be8 = 0xffff;
  local_8 = joyGetNumDevs();
  if (local_8 != 0) {
    MVar1 = joyGetPos(1,&local_18);
    if (MVar1 == 0) {
      DAT_10011be8 = 1;
    }
    if (DAT_10011be8 != 0xffff) {
      _DAT_100115d0 = 0;
      DAT_10011be4 = local_18.wXpos;
      DAT_10011c04 = local_18.wYpos;
    }
  }
  return &DAT_100115d0;
}

/* 10005bc7  FUN_10005bc7  (analyzer) */
undefined * __cdecl FUN_10005bc7(int param_1)

{
  int local_8;
  
  if ((param_1 != 0) && (param_1 != -0x22)) {
    for (local_8 = 0; local_8 < 6; local_8 = local_8 + 1) {
      u__10011588[local_8] = L'\a' - *(char *)(param_1 + local_8 + 0x22);
      if (2 < local_8) {
        u__10011588[local_8] = u__10011588[local_8] + L'\xffff';
      }
      *(short *)(&DAT_10011598 + local_8 * 2) = (short)*(char *)(param_1 + local_8 + 0x28) << 3;
    }
    DAT_100115a4 = (int)*(char *)(param_1 + 0x2e);
    DAT_10011c0c = *(byte *)(param_1 + 0x52);
    DAT_10011be0 = (ushort)((DAT_10011c0c & 1) != 0) | -(ushort)((DAT_10011c0c & 2) != 0) & 2;
    for (local_8 = 0; local_8 < 3; local_8 = local_8 + 1) {
      (&DAT_10011bd4)[local_8 * 2] = *(byte *)(param_1 + local_8 + 0x53) & 7;
      (&DAT_10011bd5)[local_8 * 2] = *(char *)(param_1 + local_8 + 0x53) >> 4 & 7;
    }
  }
  return &DAT_100115f4;
}

/* 10005d0a  FUN_10005d0a  (analyzer) */
void FUN_10005d0a(void)

{
  return;
}

/* 10005d0f  FUN_10005d0f  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 * FUN_10005d0f(void)

{
  short sVar1;
  MMRESULT MVar2;
  int iVar3;
  int iVar4;
  short sVar5;
  int local_40;
  int local_3c;
  int local_38;
  int local_34;
  ushort local_28;
  ushort local_20;
  joyinfo_tag local_18;
  int local_8;
  
  DAT_10011c30 = 0;
  DAT_10011c3e = 0;
  DAT_10011c3c = 0;
  DAT_10011c3a = 0;
  DAT_10011c38 = 0;
  DAT_10011c36 = 0;
  _DAT_10011c34 = 0;
  _DAT_10011c10 = 0;
  DAT_10011c1e = 0;
  DAT_10011c1c = 0;
  DAT_10011c1a = 0;
  DAT_10011c18 = 0;
  DAT_10011c16 = 0;
  _DAT_10011c14 = 0;
  if ((DAT_10011be8 != 0xffff) && (MVar2 = joyGetPos(DAT_10011be8,&local_18), MVar2 == 0)) {
    local_20 = (ushort)DAT_10011bd4;
    local_28 = (ushort)DAT_10011bd5;
    sVar5 = (short)(DAT_10011be4 - local_18.wXpos >> 4);
    sVar1 = (short)(DAT_10011c04 - local_18.wYpos >> 4);
    if ((local_18.wButtons & 1) == 0) {
      if ((local_18.wButtons & 2) != 0) {
        if ((DAT_10011be0 & 2) == 0) {
          local_20 = (ushort)DAT_10011bd8;
          local_28 = (ushort)DAT_10011bd9;
        }
        else {
          DAT_10011c30 = DAT_10011c30 | 2;
        }
      }
    }
    else if ((DAT_10011be0 & 1) == 0) {
      local_20 = (ushort)DAT_10011bd6;
      local_28 = (ushort)DAT_10011bd7;
    }
    else {
      DAT_10011c30 = DAT_10011c30 | 1;
    }
    if (local_20 == 0) {
      _DAT_10011c14 = -sVar5;
    }
    else if ((local_20 != 0) && (local_20 < 6)) {
      *(short *)(&DAT_10011c14 + (short)local_20 * 2) = sVar5;
    }
    switch(local_28) {
    case 0:
    case 2:
    case 4:
    case 5:
      *(short *)(&DAT_10011c14 + (short)local_28 * 2) = sVar1;
      break;
    case 1:
    case 3:
      *(short *)(&DAT_10011c14 + (short)local_28 * 2) = -sVar1;
    }
    if (DAT_100115a4 < 2) {
      iVar3 = abs((int)*(short *)(&DAT_10011c14 + (short)local_20 * 2));
      iVar4 = abs((int)*(short *)(&DAT_10011c14 + (short)local_28 * 2));
      if (iVar4 < iVar3) {
        *(undefined2 *)(&DAT_10011c14 + (short)local_28 * 2) = 0;
      }
      else {
        *(undefined2 *)(&DAT_10011c14 + (short)local_20 * 2) = 0;
      }
    }
    if (local_20 < 6) {
      if (u__10011588[(short)local_20] < L'\x02') {
        if (u__10011588[(short)local_20] < L'\x01') {
          local_34 = (int)*(short *)(&DAT_10011c14 + (short)local_20 * 2) <<
                     (-(char)u__10011588[(short)local_20] & 0x1fU);
          if (0xfffe < local_34) {
            local_34 = 0xffff;
          }
          if (local_34 < -0xfffe) {
            local_38 = -0xffff;
          }
          else {
            local_38 = local_34;
          }
          local_8 = local_38;
          *(short *)(&DAT_10011c34 + (short)local_20 * 2) = (short)local_38;
        }
        else {
          *(undefined2 *)(&DAT_10011c34 + (short)local_20 * 2) =
               *(undefined2 *)(&DAT_10011c14 + (short)local_20 * 2);
        }
      }
      else {
        *(short *)(&DAT_10011c34 + (short)local_20 * 2) =
             (short)((int)*(short *)(&DAT_10011c14 + (short)local_20 * 2) >>
                    ((byte)u__10011588[(short)local_20] & 0x1f));
      }
      iVar3 = abs((int)*(short *)(&DAT_10011c34 + (short)local_20 * 2));
      if (iVar3 < *(short *)(&DAT_10011598 + (short)local_20 * 2)) {
        *(undefined2 *)(&DAT_10011c34 + (short)local_20 * 2) = 0;
      }
    }
    if (local_28 < 6) {
      if (u__10011588[(short)local_28] < L'\x02') {
        if (u__10011588[(short)local_28] < L'\x01') {
          local_3c = (int)*(short *)(&DAT_10011c14 + (short)local_28 * 2) <<
                     (-(char)u__10011588[(short)local_28] & 0x1fU);
          if (0xfffe < local_3c) {
            local_3c = 0xffff;
          }
          if (local_3c < -0xfffe) {
            local_40 = -0xffff;
          }
          else {
            local_40 = local_3c;
          }
          local_8 = local_40;
          *(short *)(&DAT_10011c34 + (short)local_28 * 2) = (short)local_40;
        }
        else {
          *(undefined2 *)(&DAT_10011c34 + (short)local_28 * 2) =
               *(undefined2 *)(&DAT_10011c14 + (short)local_28 * 2);
        }
      }
      else {
        *(short *)(&DAT_10011c34 + (short)local_28 * 2) =
             (short)((int)*(short *)(&DAT_10011c14 + (short)local_28 * 2) >>
                    ((byte)u__10011588[(short)local_28] & 0x1f));
      }
      iVar3 = abs((int)*(short *)(&DAT_10011c34 + (short)local_28 * 2));
      if (iVar3 < *(short *)(&DAT_10011598 + (short)local_28 * 2)) {
        *(undefined2 *)(&DAT_10011c34 + (short)local_28 * 2) = 0;
      }
    }
  }
  return &DAT_10011c30;
}

/* 100061d0  KeyboardHook  (inferred) */
LRESULT KeyboardHook(int param_1,WPARAM param_2,uint param_3)

{
  bool bVar1;
  SHORT SVar2;
  ushort uVar3;
  LRESULT LVar4;
  undefined3 extraout_var;
  int iVar5;
  byte *pbVar6;
  char local_14 [4];
  uint local_10;
  uint local_c;
  char local_8;
  undefined1 local_7;
  byte local_6;
  
  if (param_1 < 0) {
    LVar4 = CallNextHookEx(DAT_10011ea8,param_1,param_2,param_3);
  }
  else {
    local_10 = param_3 >> 0x10 & 0xff;
    local_c = (uint)((param_3 >> 0x10 & 0x8000) == 0);
    if (local_10 == 0x2a) {
      DAT_10011fb8 = local_c;
    }
    if (local_10 == 0x36) {
      DAT_10011fbc = local_c;
    }
    if ((param_3 >> 0x10 & 0x100) != 0) {
      local_10 = local_10 + 0x20;
    }
    if ((local_c == 0) ||
       ((((param_3 >> 0x10 & 0x1000) == 0 && (param_1 == 0)) &&
        (bVar1 = FUN_100065f1(), CONCAT31(extraout_var,bVar1) == 0)))) {
      if (local_c == 0) {
        pbVar6 = (byte *)(*(int *)(**(int **)(DAT_10013890 + 0x3c8) + 0x24) + local_10);
        *pbVar6 = *pbVar6 | 4;
        local_8 = '\0';
      }
      else {
        *(undefined1 *)(*(int *)(**(int **)(DAT_10013890 + 0x3c8) + 0x24) + local_10) = 2;
        GetKeyboardState(&DAT_10011eb8);
        iVar5 = ToAscii(param_2,local_10,&DAT_10011eb8,(LPWORD)local_14,0);
        if (iVar5 < 1) {
          local_8 = '\0';
        }
        else {
          local_8 = local_14[0];
        }
      }
      local_7 = (undefined1)local_10;
      local_6 = 0;
      if ((param_3 >> 0x10 & 0x2000) != 0) {
        pbVar6 = (byte *)(*(int *)(**(int **)(DAT_10013890 + 0x3c8) + 0x24) + local_10);
        *pbVar6 = *pbVar6 | 0x40;
        local_6 = 8;
        local_8 = '\0';
      }
      SVar2 = GetKeyState(0x10);
      if (((int)SVar2 & 0x8000U) == 0) {
        DAT_10011fbc = 0;
        DAT_10011fb8 = 0;
      }
      else {
        pbVar6 = (byte *)(*(int *)(**(int **)(DAT_10013890 + 0x3c8) + 0x24) + local_10);
        *pbVar6 = *pbVar6 | 0x10;
        if (DAT_10011fb8 != 0) {
          local_6 = local_6 | 1;
        }
        if (DAT_10011fbc != 0) {
          local_6 = local_6 | 2;
        }
        if ((DAT_10011fb8 == 0) && (DAT_10011fbc == 0)) {
          local_6 = local_6 | 1;
        }
      }
      SVar2 = GetKeyState(0xa1);
      if (((int)SVar2 & 0x8000U) != 0) {
        pbVar6 = (byte *)(*(int *)(**(int **)(DAT_10013890 + 0x3c8) + 0x24) + local_10);
        *pbVar6 = *pbVar6 | 0x10;
        local_6 = local_6 | 2;
      }
      SVar2 = GetKeyState(0x11);
      if (((int)SVar2 & 0x8000U) != 0) {
        pbVar6 = (byte *)(*(int *)(**(int **)(DAT_10013890 + 0x3c8) + 0x24) + local_10);
        *pbVar6 = *pbVar6 | 0x20;
        local_6 = local_6 | 4;
      }
      *(byte *)(**(int **)(DAT_10013890 + 0x3c8) + 0x30) = local_6;
      if ((local_8 != '\0') || (((local_6 & 8) != 0 && (local_c != 0)))) {
        FUN_10006584((undefined2 *)&local_8);
      }
      *(undefined1 *)(**(int **)(DAT_10013890 + 0x3c8) + 0x31) = 0;
      uVar3 = GetKeyState(0x90);
      if ((uVar3 & 1) != 0) {
        *(byte *)(**(int **)(DAT_10013890 + 0x3c8) + 0x31) =
             *(byte *)(**(int **)(DAT_10013890 + 0x3c8) + 0x31) | 0x20;
      }
      uVar3 = GetKeyState(0x91);
      if ((uVar3 & 1) != 0) {
        *(byte *)(**(int **)(DAT_10013890 + 0x3c8) + 0x31) =
             *(byte *)(**(int **)(DAT_10013890 + 0x3c8) + 0x31) | 0x10;
      }
      uVar3 = GetKeyState(0x14);
      if ((uVar3 & 1) != 0) {
        *(byte *)(**(int **)(DAT_10013890 + 0x3c8) + 0x31) =
             *(byte *)(**(int **)(DAT_10013890 + 0x3c8) + 0x31) | 0x40;
      }
      LVar4 = 0;
    }
    else {
      LVar4 = 0;
    }
  }
  return LVar4;
}

/* 10006584  FUN_10006584  (analyzer) */
void __cdecl FUN_10006584(undefined2 *param_1)

{
  bool bVar1;
  undefined3 extraout_var;
  int iVar2;
  
  bVar1 = FUN_100065e1();
  if (CONCAT31(extraout_var,bVar1) != 0) {
    iVar2 = DAT_10011c40 * 3;
    *(undefined2 *)(&DAT_10011d48 + iVar2) = *param_1;
    (&DAT_10011d4a)[iVar2] = *(undefined1 *)(param_1 + 1);
    DAT_10011c40 = DAT_10011c40 + 1;
    if (0x1f < DAT_10011c40) {
      DAT_10011c40 = 0;
    }
    DAT_10011eb0 = DAT_10011eb0 + 1;
  }
  return;
}

/* 100065e1  FUN_100065e1  (analyzer) */
bool FUN_100065e1(void)

{
  return DAT_10011eb0 < 0x20;
}

/* 100065f1  FUN_100065f1  (analyzer) */
bool FUN_100065f1(void)

{
  HWND pHVar1;
  
  pHVar1 = GetFocus();
  return pHVar1 != (HWND)**(int **)(DAT_10013890 + 0x7c0);
}

/* 10006611  FUN_10006611  (analyzer) */
undefined * FUN_10006611(void)

{
  return &DAT_100115f8;
}

/* 1000661b  FUN_1000661b  (analyzer) */
undefined4 FUN_1000661b(void)

{
  DWORD dwThreadId;
  UINT UVar1;
  UINT uMapType;
  UINT local_8;
  
  dwThreadId = GetCurrentThreadId();
  DAT_10011ea8 = SetWindowsHookExA(2,KeyboardHook,(HINSTANCE)0x0,dwThreadId);
  for (local_8 = 0; (int)local_8 < 0x100; local_8 = local_8 + 1) {
    uMapType = 2;
    UVar1 = MapVirtualKeyA(local_8,1);
    UVar1 = MapVirtualKeyA(UVar1,uMapType);
    (&DAT_10011c48)[local_8] = (char)UVar1;
  }
  return 0;
}

/* 1000667b  FUN_1000667b  (analyzer) */
/* WARNING: Variable defined which should be unmapped: param_1 */

undefined1 * __cdecl FUN_1000667b(undefined1 *param_1)

{
  bool bVar1;
  undefined3 extraout_var;
  
  bVar1 = FUN_100065f1();
  if (CONCAT31(extraout_var,bVar1) == 0) {
    if (param_1 == (undefined1 *)0x0) {
      FUN_100066b9();
    }
    else {
      bVar1 = FUN_100066de();
      *param_1 = bVar1;
    }
  }
  else if (param_1 != (undefined1 *)0x0) {
    *param_1 = 0;
  }
  return param_1;
}

/* 100066b9  FUN_100066b9  (analyzer) */
void FUN_100066b9(void)

{
  DAT_10011eac = 0;
  DAT_10011c40 = 0;
  DAT_10011eb0 = 0;
  return;
}

/* 100066de  FUN_100066de  (analyzer) */
bool FUN_100066de(void)

{
  return DAT_10011eb0 != 0;
}

/* 100066ef  FUN_100066ef  (analyzer) */
undefined * FUN_100066ef(void)

{
  bool bVar1;
  undefined3 extraout_var;
  undefined *puVar2;
  
  bVar1 = FUN_100065f1();
  if (CONCAT31(extraout_var,bVar1) == 0) {
    puVar2 = FUN_10006711();
  }
  else {
    puVar2 = (undefined *)0x0;
  }
  return puVar2;
}

/* 10006711  FUN_10006711  (analyzer) */
undefined * FUN_10006711(void)

{
  bool bVar1;
  undefined3 extraout_var;
  undefined *local_8;
  
  local_8 = (undefined *)0x0;
  bVar1 = FUN_100066de();
  if (CONCAT31(extraout_var,bVar1) != 0) {
    local_8 = &DAT_10011d48 + DAT_10011eac * 3;
    DAT_10011eac = DAT_10011eac + 1;
    if (0x1f < DAT_10011eac) {
      DAT_10011eac = 0;
    }
    DAT_10011eb0 = DAT_10011eb0 + -1;
  }
  return local_8;
}

/* 10006770  FUN_10006770  (analyzer) */
undefined * FUN_10006770(void)

{
  return &DAT_10011630;
}

/* 1000677a  FUN_1000677a  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_1000677a(int param_1)

{
  _DAT_10011fc0 = *(short *)(param_1 + 4) >> 1;
  _DAT_10011fc2 = *(short *)(param_1 + 6) >> 1;
  _DAT_10011fc4 = 0;
  DAT_10011fc6 = 0;
  DAT_10011fc7 = 0;
  _DAT_10011fc8 = 0;
  return &DAT_10011fc0;
}

/* 100067c4  SamplePointer  (inferred) */
void SamplePointer(void)

{
  int *piVar1;
  HWND pHVar2;
  DWORD DVar3;
  tagRECT local_30;
  undefined4 local_20;
  uint local_1c;
  int local_18;
  int local_14;
  tagPOINT local_10;
  SHORT local_8;
  
  piVar1 = (int *)**(int **)(DAT_10013890 + 0x1a4);
  local_20 = *piVar1;
  local_1c = piVar1[1];
  local_18 = piVar1[2];
  local_14 = GetSystemMetrics(0x17);
  pHVar2 = GetFocus();
  if (pHVar2 == (HWND)**(int **)(DAT_10013890 + 0x7c0)) {
    local_8 = GetAsyncKeyState((local_14 != 0) + 1);
    if (local_8 < 0) {
      local_1c = local_1c | 1;
    }
    else {
      local_1c = local_1c & 0xfffffffe;
    }
    local_8 = GetAsyncKeyState(2 - (uint)(local_14 != 0));
    if (local_8 < 0) {
      local_1c = local_1c | 2;
    }
    else {
      local_1c = local_1c & 0xfffffffd;
    }
    if (((ushort)local_1c == *(short *)(**(int **)(DAT_10013890 + 0x1a4) + 4)) &&
       (**(int **)(DAT_10013890 + 0x7c0) != 0)) {
      GetCursorPos(&local_10);
      ScreenToClient((HWND)**(undefined4 **)(DAT_10013890 + 0x7c0),&local_10);
      local_20 = CONCAT22((undefined2)local_10.y,(undefined2)local_10.x);
    }
    if ((**(int **)(DAT_10013890 + 0x7c0) != 0) &&
       (((ushort)local_1c & ((ushort)local_1c ^ *(ushort *)(**(int **)(DAT_10013890 + 0x1a4) + 4)))
        != 0)) {
      GetClientRect((HWND)**(undefined4 **)(DAT_10013890 + 0x7c0),&local_30);
      if (((short)local_20 < 0) ||
         (((local_30.right < (short)local_20 || (local_20 < 0)) ||
          (local_30.bottom < local_20._2_2_)))) {
        local_1c = CONCAT22(local_1c._2_2_,
                            (ushort)local_1c & *(ushort *)(**(int **)(DAT_10013890 + 0x1a4) + 4));
      }
    }
    if (((int)**(short **)(DAT_10013890 + 0x608) & 0x8000U) == 0) {
      piVar1 = (int *)**(int **)(DAT_10013890 + 0x1a4);
      *piVar1 = local_20;
      piVar1[1] = local_1c;
      piVar1[2] = local_18;
    }
    DVar3 = timeGetTime();
    *(DWORD *)**(undefined4 **)(DAT_10013890 + 0x1b8) = DVar3;
  }
  return;
}

/* 100069b0  FUN_100069b0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_100069b0(int param_1)

{
  bool bVar1;
  SHORT SVar2;
  undefined3 extraout_var;
  DWORD DVar3;
  undefined3 extraout_var_00;
  int iVar4;
  undefined4 *puVar5;
  short *psVar6;
  CHAR local_54 [15];
  undefined1 local_45;
  char *local_34;
  uint local_30;
  int local_2c;
  int local_28;
  CHAR local_24 [15];
  undefined1 local_15;
  
  local_28 = 0;
  if (param_1 != 0) {
    for (local_2c = 0; local_2c < 0x20; local_2c = local_2c + 1) {
      *(undefined2 *)(&DAT_100121f0 + local_2c * 2) = 1;
      (&DAT_10011fd2)[local_2c * 4] = (undefined2)local_2c;
      (&DAT_10011fd4)[local_2c * 4] = 0;
      (&DAT_10011fd6)[local_2c * 2] = &DAT_10012300;
    }
    puVar5 = *(undefined4 **)(param_1 + 0xc);
    psVar6 = &DAT_100121c8;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
      *(undefined4 *)psVar6 = *puVar5;
      puVar5 = puVar5 + 1;
      psVar6 = psVar6 + 2;
    }
    if (DAT_100122c8 == 0) {
      DAT_100122b8 = GlobalAlloc(0x42,0x400);
      if (DAT_100122b8 == (HGLOBAL)0x0) {
        local_28 = 1;
      }
      else {
        DAT_100122bc = GlobalLock(DAT_100122b8);
      }
      DAT_100122c0 = GlobalAlloc(0x42,0x400);
      if (DAT_100122c0 == (HGLOBAL)0x0) {
        local_28 = 1;
      }
      else {
        DAT_100122c4 = GlobalLock(DAT_100122c0);
      }
      if (((local_28 == 0) && (DAT_100122bc != (char *)0x0)) && (DAT_100122c4 != (LPVOID)0x0)) {
        VirtualLock(DAT_100122bc,0x400);
        VirtualLock(DAT_100122c4,0x400);
      }
      DAT_100122f4 = CreateEventA((LPSECURITY_ATTRIBUTES)0x0,1,0,s__VIS_EVENT_NAME__10011694);
      if (DAT_100122f4 == (HANDLE)0x0) {
        local_28 = 1;
      }
      if (local_28 == 0) {
        DAT_100122e0 = DAT_100121c8;
        DAT_1001165c = DAT_100121cc / 500;
        DAT_10011660 = (undefined1)(DAT_100121d0 / 500);
        if (DAT_100121c8 == 0) {
          DAT_100122b4 = *(undefined4 *)(*DAT_100121d8 + 0xe4);
          memset(&DAT_10012148,0,0x40);
          DAT_10012148 = 0x37;
          _DAT_10012184 = (HANDLE)0x0;
          _DAT_1001214c = DAT_100122bc;
          _DAT_10012150 = 0x400;
          Netbios((PNCB)&DAT_10012148);
          if (DAT_10012149 == '\0') {
            if (*DAT_100122bc != '\0') {
              _DAT_100122ec = (uint)(byte)DAT_100122bc[1];
            }
            memset(&DAT_10012148,0,0x40);
            DAT_10012148 = 0x32;
            DAT_10012178 = DAT_100122ec;
            DAT_10012152 = (undefined1)DAT_100121ca;
            DAT_10012154 = 1;
            DAT_1001214a = 0;
            Netbios((PNCB)&DAT_10012148);
          }
          else {
            local_28 = 1;
          }
          if (DAT_10012149 == '\0') {
            memset(&DAT_10012148,0,0x40);
            DAT_10012178 = DAT_100122ec;
            DAT_10012148 = 0x30;
            strncpy(&DAT_10012162,s___MASTER_WORLD__100116e0,0x10);
            Netbios((PNCB)&DAT_10012148);
          }
          else {
            local_28 = 1;
          }
          if (DAT_10012149 == '\0') {
            _DAT_100122e8 = (uint)DAT_1001214b;
          }
          bVar1 = FUN_10007b45();
          DAT_10011658 = (uint)(CONCAT31(extraout_var_00,bVar1) == 0);
          if (DAT_10011658 == 0) {
            for (local_2c = 1; local_2c < DAT_100121ca; local_2c = local_2c + 1) {
              DVar3 = GetTickCount();
              local_30 = DVar3 + DAT_1001165c * 500;
              do {
                wsprintfA(local_24,s__SLAVE_WORLD__d_____100116f0,local_2c);
                local_15 = 0;
                memset(&DAT_10012148,0,0x40);
                DAT_10012148 = 0x10;
                DAT_10012172 = DAT_10011660;
                DAT_10012173 = DAT_10011660;
                DAT_10012178 = DAT_100122ec;
                strcpy(&DAT_10012152,local_24);
                strcpy(&DAT_10012162,s___MASTER_WORLD__10011704);
                Netbios((PNCB)&DAT_10012148);
                DVar3 = GetTickCount();
                if (local_30 < DVar3) {
                  DAT_10011658 = 1;
                  goto LAB_10007072;
                }
              } while ((DAT_10012179 == '\x05') || (DAT_10012179 == '\x14'));
              if (DAT_10012179 != '\0') {
                DAT_10011658 = 1;
                break;
              }
              (&DAT_10012120)[local_2c] = DAT_1001214a;
            }
          }
        }
        else {
          DAT_100121ec = *(undefined4 *)(*DAT_100121d8 + 0xe4);
          memset(&DAT_10012148,0,0x40);
          DAT_10012148 = 0x37;
          _DAT_10012184 = (HANDLE)0x0;
          _DAT_1001214c = DAT_100122bc;
          _DAT_10012150 = 0x400;
          Netbios((PNCB)&DAT_10012148);
          if (DAT_10012149 == '\0') {
            local_34 = DAT_100122bc;
            if (*DAT_100122bc != '\0') {
              _DAT_100122ec = (uint)(byte)DAT_100122bc[1];
            }
            memset(&DAT_10012148,0,0x40);
            DAT_10012148 = 0x32;
            DAT_10012178 = DAT_100122ec;
            DAT_10012152 = 1;
            DAT_10012154 = 1;
            DAT_1001214a = 0;
            Netbios((PNCB)&DAT_10012148);
          }
          else {
            local_28 = 1;
          }
          if (DAT_10012149 == '\0') {
            memset(&DAT_10012148,0,0x40);
            DAT_10012178 = DAT_100122ec;
            DAT_10012148 = 0x30;
            wsprintfA(local_54,s__SLAVE_WORLD__d_____100116a8,(int)DAT_100122e0);
            local_45 = 0;
            strncpy(&DAT_10012162,local_54,0x10);
            Netbios((PNCB)&DAT_10012148);
          }
          else {
            local_28 = 1;
          }
          if (DAT_10012149 == '\0') {
            _DAT_100122e8 = (uint)DAT_1001214b;
          }
          bVar1 = FUN_10007f28();
          DAT_10011658 = (uint)(CONCAT31(extraout_var,bVar1) == 0);
          if (DAT_10011658 == 0) {
            wsprintfA(local_24,s__SLAVE_WORLD__d_____100116bc,(int)DAT_100122e0);
            local_15 = 0;
            *DAT_100122bc = '\0';
            memset(&DAT_10012148,0,0x40);
            ResetEvent(DAT_100122f4);
            DAT_10012148 = 0x91;
            DAT_10012178 = DAT_100122ec;
            DAT_10012172 = DAT_10011660;
            DAT_10012173 = DAT_10011660;
            _DAT_10012184 = DAT_100122f4;
            strcpy(&DAT_10012162,local_24);
            strcpy(&DAT_10012152,s___MASTER_WORLD__100116d0);
            Netbios((PNCB)&DAT_10012148);
            DVar3 = GetTickCount();
            local_30 = DVar3 + DAT_1001165c * 500;
            do {
              DVar3 = WaitForSingleObject(DAT_100122f4,0);
              if (DVar3 == 0) {
                (&DAT_10012120)[DAT_100122e0] = DAT_1001214a;
                goto LAB_10007072;
              }
              SVar2 = GetAsyncKeyState(0xa0);
              if ((SVar2 < 0) && (SVar2 = GetAsyncKeyState(0xa1), SVar2 < 0)) {
                DAT_10011658 = 1;
                goto LAB_10007072;
              }
              DVar3 = GetTickCount();
            } while (DVar3 <= local_30);
            DAT_10011658 = 1;
          }
        }
      }
    }
  }
LAB_10007072:
  if (local_28 != 0) {
    FUN_100070c1();
  }
  _DAT_10011668 = -(ushort)(local_28 != 0);
  return &DAT_10011668;
}

/* 1000709b  FUN_1000709b  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_1000709b(undefined4 *param_1)

{
  if (param_1 != (undefined4 *)0x0) {
    _DAT_10012118 = *param_1;
    _DAT_1001211c = *(undefined2 *)(param_1 + 1);
  }
  return &DAT_10012118;
}

/* 100070c1  FUN_100070c1  (analyzer) */
undefined4 FUN_100070c1(void)

{
  int local_28;
  CHAR local_24 [15];
  undefined1 local_15;
  
  if (DAT_100122c8 != 0) {
    if (DAT_100122e0 == 0) {
      memset(&DAT_10012148,0,0x40);
      DAT_10012148 = 0x31;
      strncpy(&DAT_10012162,s___MASTER_WORLD__10011728,0x10);
      Netbios((PNCB)&DAT_10012148);
    }
    else {
      memset(&DAT_10012148,0,0x40);
      DAT_10012148 = 0x31;
      wsprintfA(local_24,s__SLAVE_WORLD__d_____10011714,(int)DAT_100122e0);
      local_15 = 0;
      strncpy(&DAT_10012162,local_24,0x10);
      Netbios((PNCB)&DAT_10012148);
    }
    if ((DAT_100122bc != (LPVOID)0x0) && (DAT_100122c4 != (LPVOID)0x0)) {
      VirtualUnlock(DAT_100122bc,0x400);
      VirtualUnlock(DAT_100122c4,0x400);
    }
    if (DAT_100122b8 != (HGLOBAL)0x0) {
      GlobalUnlock(DAT_100122b8);
      GlobalFree(DAT_100122b8);
    }
    if (DAT_100122c0 != (HGLOBAL)0x0) {
      GlobalUnlock(DAT_100122c0);
      GlobalFree(DAT_100122c0);
    }
    DAT_100122c8 = 0;
    DAT_10011658 = 1;
    if (DAT_100122e0 == 0) {
      for (local_28 = 1; local_28 < DAT_100121ca; local_28 = local_28 + 1) {
        memset(&DAT_10012148,0,0x40);
        DAT_10012148 = 0x12;
        DAT_1001214a = (&DAT_10012120)[local_28];
        DAT_10012178 = DAT_100122ec;
        Netbios((PNCB)&DAT_10012148);
      }
    }
    else {
      memset(&DAT_10012148,0,0x40);
      DAT_10012148 = 0x12;
      DAT_1001214a = (&DAT_10012120)[DAT_100122e0];
      DAT_10012178 = DAT_100122ec;
      Netbios((PNCB)&DAT_10012148);
    }
  }
  return 0;
}

/* 100072a8  FUN_100072a8  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_100072a8(int param_1)

{
  void *_Src;
  char *pcVar1;
  undefined1 *puVar2;
  SHORT SVar3;
  DWORD DVar4;
  size_t sVar5;
  int iVar6;
  ushort *puVar7;
  char *_Src_00;
  short local_2c;
  int local_24;
  short local_18;
  short local_14;
  undefined4 *local_10;
  undefined4 *local_8;
  
  DAT_100122f0 = 0;
  *(short *)PTR_DAT_1001168c = DAT_100121ca;
LAB_100072c6:
  do {
    if (DAT_10011658 != 0) {
      *(undefined2 *)PTR_DAT_1001168c = 1;
      *(undefined2 *)(PTR_DAT_1001168c + 2) = 0;
      *(undefined2 *)(PTR_DAT_1001168c + 4) = *(undefined2 *)(param_1 + 2);
      *(char **)(PTR_DAT_1001168c + 6) = DAT_100122bc;
      memcpy(*(void **)(PTR_DAT_1001168c + 6),*(void **)(param_1 + 4),(int)*(short *)(param_1 + 2));
      FUN_100019eb(s_Network_has_gone_offline__10011738);
      return PTR_DAT_1001168c;
    }
    _DAT_100122f8 = param_1;
    if (DAT_100122e0 == 0) {
      _Src = *(void **)(param_1 + 4);
      PTR_DAT_1001168c = DAT_100122c4 + 4;
      *(short *)PTR_DAT_1001168c = DAT_100121ca;
      local_24 = DAT_100121ca * 8 + 0xe;
      *(undefined1 **)(PTR_DAT_1001168c + 6) = DAT_100122c4 + local_24;
      memcpy(*(void **)(PTR_DAT_1001168c + 6),_Src,(int)*(short *)(param_1 + 2));
      *(undefined2 *)(PTR_DAT_1001168c + 4) = *(undefined2 *)(param_1 + 2);
      *(undefined2 *)(PTR_DAT_1001168c + 2) = 0;
      local_24 = local_24 + *(short *)(PTR_DAT_1001168c + 4);
      *(int *)(PTR_DAT_1001168c + 6) = *(int *)(PTR_DAT_1001168c + 6) - (int)DAT_100122c4;
      local_2c = 1;
      do {
        if (DAT_100121ca <= local_2c) {
          for (local_2c = 1; puVar2 = DAT_100122c4, local_2c < DAT_100121ca; local_2c = local_2c + 1
              ) {
            *DAT_100122c4 = 0x6d;
            puVar2[1] = 0x6e;
            puVar2[2] = 0;
            puVar2[3] = 0;
            memset(&DAT_10012270,0,0x40);
            DAT_10012270 = 0x14;
            DAT_10012272 = (&DAT_10012120)[local_2c];
            DAT_100122a0 = DAT_100122ec;
            _DAT_10012274 = puVar2;
            _DAT_10012278 = (undefined2)local_24;
            Netbios((PNCB)&DAT_10012270);
            *DAT_100122bc = '\0';
            memset(&DAT_10012270,0,0x40);
            DAT_10012270 = 0x15;
            DAT_10012272 = (&DAT_10012120)[local_2c];
            DAT_100122a0 = DAT_100122ec;
            _DAT_10012274 = DAT_100122bc;
            sVar5 = strlen(&DAT_10011780);
            _DAT_10012278 = (short)sVar5 + 1;
            Netbios((PNCB)&DAT_10012270);
          }
          for (local_2c = 0; local_2c < DAT_100121ca; local_2c = local_2c + 1) {
            *(undefined1 **)(PTR_DAT_1001168c + local_2c * 8 + 6) =
                 DAT_100122c4 + *(int *)(PTR_DAT_1001168c + local_2c * 8 + 6);
          }
          return PTR_DAT_1001168c;
        }
        DVar4 = GetTickCount();
        DAT_100121e8 = DVar4 + (uint)DAT_10011660 * 500;
        while( true ) {
          memset(&DAT_10012270,0,0x40);
          DAT_10012270 = 0x14;
          DAT_10012272 = (&DAT_10012120)[local_2c];
          DAT_100122a0 = DAT_100122ec;
          _DAT_10012274 = &DAT_10011778;
          sVar5 = strlen(&DAT_1001177c);
          _DAT_10012278 = (short)sVar5 + 1;
          Netbios((PNCB)&DAT_10012270);
          *DAT_100122bc = '\0';
          memset(&DAT_10012270,0,0x40);
          DAT_10012270 = 0x15;
          DAT_10012272 = (&DAT_10012120)[local_2c];
          DAT_100122a0 = DAT_100122ec;
          _DAT_10012274 = DAT_100122bc;
          _DAT_10012278 = 0x400;
          Netbios((PNCB)&DAT_10012270);
          pcVar1 = DAT_100122bc;
          if ((*DAT_100122bc == 's') && (DAT_100122bc[1] == 'f')) break;
          DVar4 = GetTickCount();
          if (DAT_100121e8 <= DVar4) {
            DAT_10011658 = 1;
            goto LAB_100072c6;
          }
        }
        _Src_00 = DAT_100122bc + 8;
        puVar7 = (ushort *)(DAT_100122bc + 4);
        if (0x14 < *puVar7) {
          *puVar7 = 1;
          _Src_00[0] = '\0';
          _Src_00[1] = '\0';
          _Src_00[2] = '\0';
          _Src_00[3] = '\0';
          pcVar1[0xc] = '\0';
          pcVar1[0xd] = '\0';
        }
        *(undefined1 **)(PTR_DAT_1001168c + local_2c * 8 + 6) = DAT_100122c4 + local_24;
        memcpy(*(void **)(PTR_DAT_1001168c + local_2c * 8 + 6),_Src_00,(uint)*puVar7 * 6);
        *(ushort *)(PTR_DAT_1001168c + local_2c * 8 + 4) = *puVar7 * 6;
        *(short *)(PTR_DAT_1001168c + local_2c * 8 + 2) = local_2c;
        local_24 = local_24 + *(short *)(PTR_DAT_1001168c + local_2c * 8 + 4);
        *(int *)(PTR_DAT_1001168c + local_2c * 8 + 6) =
             *(int *)(PTR_DAT_1001168c + local_2c * 8 + 6) - (int)DAT_100122c4;
        local_2c = local_2c + 1;
      } while( true );
    }
    DVar4 = GetTickCount();
    DAT_100121e8 = DVar4 + (uint)DAT_10011660 * 500;
    do {
      *DAT_100122bc = '\0';
      memset(&DAT_10012270,0,0x40);
      DAT_10012270 = 0x95;
      DAT_10012272 = (&DAT_10012120)[DAT_100122e0];
      DAT_100122a0 = DAT_100122ec;
      _DAT_10012274 = DAT_100122bc;
      sVar5 = strlen(&DAT_10011754);
      _DAT_10012278 = (short)sVar5 + 1;
      _DAT_100122ac = DAT_100122f4;
      Netbios((PNCB)&DAT_10012270);
      while (DAT_100122a1 == -1) {
        SVar3 = GetAsyncKeyState(0xa0);
        if ((SVar3 < 0) && (SVar3 = GetAsyncKeyState(0xa1), SVar3 < 0)) {
          DAT_10011658 = 1;
          goto LAB_100072c6;
        }
        DVar4 = GetTickCount();
        if (DAT_100121e8 < DVar4) {
          DAT_10011658 = 1;
          goto LAB_100072c6;
        }
      }
      sVar5 = strlen(&DAT_10011758);
      iVar6 = strncmp(&DAT_1001175c,DAT_100122bc,sVar5);
      puVar2 = DAT_100122c4;
    } while (iVar6 != 0);
    if (DAT_100122a1 == '\0') {
      local_10 = (undefined4 *)(DAT_100122c4 + 8);
      local_8 = *(undefined4 **)(param_1 + 4);
      DAT_100122f0 = (ushort)((uint)(int)*(short *)(param_1 + 2) / 6);
      for (local_14 = 0; (int)local_14 < (int)(uint)DAT_100122f0; local_14 = local_14 + 1) {
        *local_10 = *local_8;
        *(undefined2 *)(local_10 + 1) = *(undefined2 *)(local_8 + 1);
        local_10 = (undefined4 *)((int)local_10 + 6);
        local_8 = (undefined4 *)((int)local_8 + 6);
      }
      wsprintfA(puVar2,&DAT_10011760,(int)DAT_100122e0);
      *(ushort *)(puVar2 + 4) = DAT_100122f0;
      memset(&DAT_10012270,0,0x40);
      DAT_10012270 = 0x14;
      DAT_10012272 = (&DAT_10012120)[DAT_100122e0];
      DAT_100122a0 = DAT_100122ec;
      _DAT_10012274 = DAT_100122c4;
      _DAT_10012278 = *(short *)(param_1 + 2) + 8;
      Netbios((PNCB)&DAT_10012270);
      *DAT_100122bc = '\0';
      memset(&DAT_10012270,0,0x40);
      DAT_10012270 = 0x15;
      DAT_10012272 = (&DAT_10012120)[DAT_100122e0];
      DAT_100122a0 = DAT_100122ec;
      _DAT_10012274 = DAT_100122bc;
      _DAT_10012278 = 0x400;
      Netbios((PNCB)&DAT_10012270);
      memset(&DAT_10012270,0,0x40);
      DAT_10012270 = 0x14;
      DAT_10012272 = (&DAT_10012120)[DAT_100122e0];
      DAT_100122a0 = DAT_100122ec;
      _DAT_10012274 = &DAT_10011768;
      sVar5 = strlen(&DAT_1001176c);
      _DAT_10012278 = (short)sVar5 + 1;
      Netbios((PNCB)&DAT_10012270);
      sVar5 = strlen(&DAT_10011770);
      iVar6 = strncmp(&DAT_10011774,DAT_100122bc,sVar5);
      if (iVar6 == 0) {
        PTR_DAT_1001168c = DAT_100122bc + 4;
        *(short *)PTR_DAT_1001168c = DAT_100121ca;
        for (local_18 = 0; local_18 < DAT_100121ca; local_18 = local_18 + 1) {
          *(char **)(PTR_DAT_1001168c + local_18 * 8 + 6) =
               DAT_100122bc + *(int *)(PTR_DAT_1001168c + local_18 * 8 + 6);
        }
        return PTR_DAT_1001168c;
      }
      DAT_10011658 = 1;
    }
    else {
      DAT_10011658 = 1;
    }
  } while( true );
}

/* 10007b3e  FUN_10007b3e  (analyzer) */
undefined4 FUN_10007b3e(void)

{
  return 0;
}

/* 10007b45  FUN_10007b45  (analyzer) */
bool FUN_10007b45(void)

{
  HMODULE hInstance;
  INT_PTR IVar1;
  
  hInstance = GetModuleHandleA(s_VIS_DEV_10011784);
  IVar1 = DialogBoxParamA(hInstance,(LPCSTR)0x65,(HWND)0x0,FUN_10007b7a,0);
  return IVar1 != 2;
}

/* 10007b7a  FUN_10007b7a  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10007b7a(HWND param_1,uint param_2,int param_3)

{
  HWND pHVar1;
  DWORD DVar2;
  int iVar3;
  BOOL bEnable;
  uint nCmdShow;
  CHAR local_40 [32];
  short local_20;
  short local_1c;
  short local_18;
  uint local_14;
  short local_10;
  HGDIOBJ local_c;
  uint local_8;
  
  local_8 = 0;
  if (param_2 < 0x111) {
    if (param_2 == 0x110) {
      DAT_100122e4 = param_1;
      _DAT_100122dc = GetTickCount();
      DAT_100122d8 = SetTimer(param_1,100,1000,(TIMERPROC)0x0);
      local_c = GetStockObject(0xb);
      SendDlgItemMessageA(param_1,1000,0x30,(WPARAM)local_c,0);
      *DAT_100122bc = 0;
      for (local_14 = 0x3ea; local_14 < 0x409; local_14 = local_14 + 1) {
        iVar3 = 0;
        pHVar1 = GetDlgItem(param_1,local_14);
        ShowWindow(pHVar1,iVar3);
      }
      local_10 = 1;
      for (local_14 = 0x3ea; local_14 < (int)DAT_100121ca + 0x3e9U; local_14 = local_14 + 1) {
        *(undefined2 *)(&DAT_100121f0 + local_10 * 2) = 2;
        local_10 = local_10 + 1;
      }
      return 1;
    }
    if (param_2 == 2) {
      if (DAT_100122d8 != 0) {
        KillTimer(param_1,DAT_100122d8);
      }
      return 1;
    }
  }
  else {
    if (param_2 == 0x111) {
      if (param_3 == 2) {
        EndDialog(param_1,2);
      }
      return 1;
    }
    if (param_2 == 0x113) {
      DVar2 = GetTickCount();
      local_8 = DVar2 - _DAT_100122dc;
      if (local_8 < 0xea61) {
        local_20 = 1;
        local_18 = 1;
        DAT_100122b0 = 0x3c - local_8 / 1000;
        if (DAT_1001230c != DAT_100122b0) {
          wsprintfA(local_40,s__ld_Seconds_1001178c,DAT_100122b0);
          SetDlgItemTextA(param_1,1000,local_40);
        }
        DAT_1001230c = DAT_100122b0;
        DAT_10011690 = -(uint)(DAT_10011690 != 5) & 5;
        local_1c = 1;
        for (local_14 = 0x3ea; local_14 < (int)DAT_100121ca + 0x3e9U; local_14 = local_14 + 1) {
          switch(*(undefined2 *)(&DAT_100121f0 + local_1c * 2)) {
          case 0:
            iVar3 = 5;
            pHVar1 = GetDlgItem(param_1,local_14);
            ShowWindow(pHVar1,iVar3);
            bEnable = 0;
            pHVar1 = GetDlgItem(param_1,local_14);
            EnableWindow(pHVar1,bEnable);
            break;
          default:
            FUN_10008184(&DAT_1001179c,local_1c);
            nCmdShow = DAT_10011690;
            pHVar1 = GetDlgItem(param_1,local_14);
            ShowWindow(pHVar1,nCmdShow);
            break;
          case 3:
            FUN_10008184(&DAT_10011798,local_1c);
            iVar3 = 5;
            pHVar1 = GetDlgItem(param_1,local_14);
            ShowWindow(pHVar1,iVar3);
            break;
          case 4:
            local_18 = local_18 + 1;
            iVar3 = 5;
            pHVar1 = GetDlgItem(param_1,local_14);
            ShowWindow(pHVar1,iVar3);
            break;
          case 5:
            local_20 = local_20 + 1;
          }
          local_1c = local_1c + 1;
        }
        if (local_18 == DAT_100121ca) {
          for (local_1c = 1; local_1c < DAT_100121ca; local_1c = local_1c + 1) {
            FUN_10008184(&DAT_100117a0,local_1c);
          }
          EndDialog(param_1,1);
        }
      }
      else {
        EndDialog(param_1,2);
      }
      return 1;
    }
  }
  return 0;
}

/* 10007f28  FUN_10007f28  (analyzer) */
bool FUN_10007f28(void)

{
  HMODULE hInstance;
  INT_PTR IVar1;
  
  hInstance = GetModuleHandleA(s_VIS_DEV_100117a4);
  IVar1 = DialogBoxParamA(hInstance,(LPCSTR)0x66,(HWND)0x0,FUN_10007f5d,0);
  return IVar1 != 2;
}

/* 10007f5d  FUN_10007f5d  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10007f5d(HWND param_1,uint param_2,int param_3)

{
  DWORD DVar1;
  int iVar2;
  UINT UVar3;
  CHAR local_2c [32];
  HGDIOBJ local_c;
  uint local_8;
  
  local_8 = 0;
  if (param_2 < 0x111) {
    if (param_2 == 0x110) {
      _DAT_100122dc = GetTickCount();
      DAT_100122d8 = SetTimer(param_1,100,0x32,(TIMERPROC)0x0);
      *(undefined2 *)(&DAT_100121f0 + DAT_100122e0 * 2) = 2;
      local_c = GetStockObject(0xb);
      SendDlgItemMessageA(param_1,1000,0x30,(WPARAM)local_c,0);
      *DAT_100122bc = 0;
      DAT_100122e4 = param_1;
      return 1;
    }
    if (param_2 == 2) {
      if (DAT_100122d8 != 0) {
        KillTimer(param_1,DAT_100122d8);
      }
      return 1;
    }
  }
  else {
    if (param_2 == 0x111) {
      if (param_3 == 2) {
        EndDialog(param_1,2);
      }
      return 1;
    }
    if (param_2 == 0x113) {
      DVar1 = GetTickCount();
      local_8 = DVar1 - _DAT_100122dc;
      if (local_8 < 0xea61) {
        DAT_10012140 = 0x3c - local_8 / 1000;
        if (DAT_10012310 != DAT_10012140) {
          wsprintfA(local_2c,s__ld_Seconds_100117ac,DAT_10012140);
          SetDlgItemTextA(param_1,1000,local_2c);
        }
        DAT_10012310 = DAT_10012140;
        iVar2 = FUN_100085cc();
        if (iVar2 != 0) {
          if (*(short *)(&DAT_100121f0 + DAT_100122e0 * 2) == 2) {
            DVar1 = GetTickCount();
            DAT_10012140 = 0x3c - (DVar1 - _DAT_100122dc) / 1000;
            UVar3 = GetDlgItemInt(param_1,1000,(BOOL *)0x0,0);
            if (DAT_10012140 < UVar3) {
              SetDlgItemInt(param_1,1000,DAT_10012140,0);
            }
          }
          else if (*(short *)(&DAT_100121f0 + DAT_100122e0 * 2) == 5) {
            EndDialog(param_1,1);
          }
        }
      }
      else {
        EndDialog(param_1,2);
      }
      return 1;
    }
  }
  return 0;
}

/* 10008184  FUN_10008184  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_10008184(char *param_1,short param_2)

{
  bool bVar1;
  size_t sVar2;
  DWORD DVar3;
  undefined4 uVar4;
  CHAR local_12c [128];
  CHAR local_ac [128];
  uint local_2c;
  CHAR local_28 [15];
  undefined1 local_19;
  short local_8;
  
  local_8 = 0;
  wsprintfA(local_28,s__SLAVE_WORLD__d_____100117b8,(int)param_2);
  local_19 = 0;
  do {
    memset(&DAT_100120d8,0,0x40);
    DAT_100120d8 = 0x20;
    DAT_10012108 = DAT_100122ec;
    DAT_100120db = DAT_100122e8;
    _DAT_100120dc = param_1;
    sVar2 = strlen(param_1);
    _DAT_100120e0 = (short)sVar2 + 1;
    strcpy(&DAT_100120e2,local_28);
    Netbios((PNCB)&DAT_100120d8);
    if (DAT_100120d9 != '\0') {
      wsprintfA(local_ac,s_Net_command__x_error__x_100117cc,(uint)DAT_100120d8,
                (uint)(byte)DAT_100120d9);
      SetDlgItemTextA(DAT_100122e4,0x40b,local_ac);
    }
    if (DAT_100120d9 != '\0') {
      if (DAT_10012109 == -1) {
        DAT_10012230 = 0x35;
        _DAT_10012234 = &DAT_100120d8;
        DAT_10012260 = DAT_100122ec;
        DAT_10012233 = DAT_100122e8;
        Netbios((PNCB)&DAT_10012230);
      }
      if (DAT_100120d9 != '\0') {
        wsprintfA(local_12c,s_Net_command__x_error__x_100117e4,(uint)DAT_100120d8,
                  (uint)(byte)DAT_100120d9);
        SetDlgItemTextA(DAT_100122e4,0x40b,local_12c);
      }
      return 0;
    }
    *DAT_100122bc = 0;
    memset(&DAT_100120d8,0,0x40);
    DAT_100120d8 = 0xa1;
    DAT_10012108 = DAT_100122ec;
    DAT_100120db = DAT_100122e8;
    _DAT_100120dc = DAT_100122bc;
    _DAT_100120e0 = 0x400;
    Netbios((PNCB)&DAT_100120d8);
    DVar3 = GetTickCount();
    local_2c = DVar3 + 0x32;
    do {
      if (DAT_10012109 != -1) {
        uVar4 = FUN_100083dc();
        return uVar4;
      }
      DVar3 = GetTickCount();
    } while (DVar3 <= local_2c);
    DAT_10012230 = 0x35;
    _DAT_10012234 = &DAT_100120d8;
    DAT_10012260 = DAT_100122ec;
    DAT_10012233 = DAT_100122e8;
    Netbios((PNCB)&DAT_10012230);
    bVar1 = local_8 < 6;
    local_8 = local_8 + 1;
  } while (bVar1);
  return 0;
}

/* 100083dc  FUN_100083dc  (analyzer) */
undefined4 FUN_100083dc(void)

{
  short sVar1;
  size_t sVar2;
  int iVar3;
  char *pcVar4;
  undefined4 local_c;
  
  local_c = 0;
  sVar2 = strlen(&DAT_100117fc);
  iVar3 = strncmp(&DAT_10011800,DAT_100122bc,sVar2);
  if (iVar3 == 0) {
    pcVar4 = strchr(DAT_100122bc,0x3a);
    if (pcVar4 == (char *)0x0) {
      local_c = 0;
    }
    else {
      *pcVar4 = '\0';
      sVar2 = strlen(&DAT_10011804);
      iVar3 = atoi(DAT_100122bc + sVar2);
      sVar1 = (short)iVar3;
      if ((0 < sVar1) && (sVar1 < DAT_100121ca)) {
        DAT_100121ec = atol(pcVar4 + 1);
        if (DAT_100121ec == DAT_100122b4) {
          *(undefined2 *)(&DAT_100121f0 + sVar1 * 2) = 3;
        }
        else {
          *(undefined2 *)(&DAT_100121f0 + sVar1 * 2) = 0;
        }
        local_c = 1;
      }
    }
  }
  else {
    sVar2 = strlen(&DAT_10011808);
    iVar3 = strncmp(&DAT_1001180c,DAT_100122bc,sVar2);
    if (iVar3 == 0) {
      sVar2 = strlen(&DAT_10011810);
      iVar3 = atoi(DAT_100122bc + sVar2);
      sVar1 = (short)iVar3;
      if ((0 < sVar1) && (sVar1 < DAT_100121ca)) {
        *(undefined2 *)(&DAT_100121f0 + sVar1 * 2) = 4;
        local_c = 1;
      }
    }
    else {
      sVar2 = strlen(&DAT_10011814);
      iVar3 = strncmp(&DAT_10011818,DAT_100122bc,sVar2);
      if (iVar3 == 0) {
        sVar2 = strlen(&DAT_1001181c);
        iVar3 = atoi(DAT_100122bc + sVar2);
        sVar1 = (short)iVar3;
        if ((0 < sVar1) && (sVar1 < DAT_100121ca)) {
          *(undefined2 *)(&DAT_100121f0 + sVar1 * 2) = 5;
          local_c = 1;
        }
      }
    }
  }
  *DAT_100122bc = 0;
  return local_c;
}

/* 100085cc  FUN_100085cc  (analyzer) */
undefined4 FUN_100085cc(void)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = FUN_100085e3();
  if (iVar1 == 0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_100086d4();
  }
  return uVar2;
}

/* 100085e3  FUN_100085e3  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_100085e3(void)

{
  CHAR local_84 [128];
  
  if (DAT_10012189 != -1) {
    if (DAT_10012189 != '\0') {
      wsprintfA(local_84,s_Net_command__x_error__x_10011820,(uint)DAT_10012188,
                (uint)(byte)DAT_10012189);
      SetDlgItemTextA(DAT_100122e4,0x40b,local_84);
    }
    if (*DAT_100122bc != '\0') {
      SetDlgItemTextA(DAT_100122e4,0x40b,DAT_100122bc);
      return 1;
    }
    *DAT_100122bc = '\0';
    memset(&DAT_10012188,0,0x40);
    DAT_100121b8 = DAT_100122ec;
    DAT_10012188 = 0xa1;
    DAT_1001218b = DAT_100122e8;
    _DAT_1001218c = DAT_100122bc;
    _DAT_10012190 = 0x400;
    _DAT_100121c4 = DAT_100122f4;
    Netbios((PNCB)&DAT_10012188);
  }
  return 0;
}

/* 100086d4  FUN_100086d4  (analyzer) */
undefined4 FUN_100086d4(void)

{
  int iVar1;
  undefined4 local_48;
  CHAR local_44 [64];
  
  local_48 = 0;
  if (*(short *)(&DAT_100121f0 + DAT_100122e0 * 2) != 5) {
    iVar1 = strcmp(&DAT_10011838,DAT_100122bc);
    if (iVar1 == 0) {
      *(undefined2 *)(&DAT_100121f0 + DAT_100122e0 * 2) = 3;
      wsprintfA(local_44,s_sh_d__ld_1001183c,(int)DAT_100122e0,DAT_100121ec);
      FUN_1000884a(local_44);
      local_48 = 1;
    }
    else {
      iVar1 = strcmp(&DAT_10011848,DAT_100122bc);
      if (iVar1 == 0) {
        *(undefined2 *)(&DAT_100121f0 + DAT_100122e0 * 2) = 4;
        wsprintfA(local_44,&DAT_1001184c,(int)DAT_100122e0);
        FUN_1000884a(local_44);
        local_48 = 1;
      }
      else {
        iVar1 = strcmp(&DAT_10011854,DAT_100122bc);
        if (iVar1 == 0) {
          *(undefined2 *)(&DAT_100121f0 + DAT_100122e0 * 2) = 5;
          wsprintfA(local_44,&DAT_10011858,(int)DAT_100122e0);
          FUN_1000884a(local_44);
          local_48 = 1;
        }
        else {
          wsprintfA(local_44,&DAT_10011860,(int)DAT_100122e0);
          FUN_1000884a(local_44);
          local_48 = 1;
        }
      }
    }
  }
  *DAT_100122bc = '\0';
  return local_48;
}

/* 1000884a  FUN_1000884a  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool __cdecl FUN_1000884a(char *param_1)

{
  size_t sVar1;
  CHAR local_84 [128];
  
  memset(&DAT_10012148,0,0x40);
  DAT_10012148 = 0x20;
  DAT_10012178 = DAT_100122ec;
  DAT_1001214b = DAT_100122e8;
  _DAT_1001214c = param_1;
  sVar1 = strlen(param_1);
  _DAT_10012150 = (short)sVar1 + 1;
  strcpy(&DAT_10012152,s___MASTER_WORLD__10011868);
  Netbios((PNCB)&DAT_10012148);
  if (DAT_10012149 != '\0') {
    wsprintfA(local_84,s_Net_command__x_error__x_10011878,(uint)DAT_10012148,
              (uint)(byte)DAT_10012149);
    SetDlgItemTextA(DAT_100122e4,0x40b,local_84);
  }
  return (bool)('\x01' - (DAT_10012149 != '\0'));
}

/* 10008920  FUN_10008920  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __thiscall FUN_10008920(void *this,undefined4 param_1)

{
  int local_8;
  
  _DAT_10013804 = 0;
  for (local_8 = 0; local_8 < 5; local_8 = local_8 + 1) {
    this = (void *)(local_8 * 0x15);
    *(undefined4 *)((int)this + 0x1001231d) = 0xffffffff;
    *(undefined4 *)(&DAT_10012329 + local_8 * 0x15) = 0;
  }
  if (DAT_1001306c != 0) {
    FUN_10005142(this,param_1);
  }
  return &DAT_10011890;
}

/* 10008986  FUN_10008986  (analyzer) */
void __cdecl FUN_10008986(short *param_1,int param_2)

{
  _COMMTIMEOUTS local_18;
  
  if ((((param_1 != (short *)0x0) && (DAT_1001306c == 0)) && (-1 < *param_1)) && (*param_1 < 4)) {
    if (param_2 == 0) {
      local_18.ReadIntervalTimeout = 0xffffffff;
      local_18.ReadTotalTimeoutMultiplier = 0;
      local_18.ReadTotalTimeoutConstant = 0;
      local_18.WriteTotalTimeoutMultiplier = 5;
      local_18.WriteTotalTimeoutConstant = 0x32;
      SetCommTimeouts(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),&local_18);
    }
    else {
      local_18.ReadIntervalTimeout = 100;
      local_18.ReadTotalTimeoutMultiplier = 10;
      local_18.ReadTotalTimeoutConstant = 100;
      local_18.WriteTotalTimeoutMultiplier = 5;
      local_18.WriteTotalTimeoutConstant = 0x32;
      SetCommTimeouts(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),&local_18);
    }
  }
  return;
}

/* 10008a46  FUN_10008a46  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10008a46(short *param_1)

{
  uint uVar1;
  HANDLE pvVar2;
  BOOL BVar3;
  DWORD local_28;
  undefined1 local_24 [4];
  _DCB local_20;
  
  if ((((param_1 != (short *)0x0) && (-1 < *param_1)) && (*param_1 < 4)) &&
     (*(int *)(&DAT_1001231d + *param_1 * 0x15) == -1)) {
    wsprintfA(&DAT_10012321 + *param_1 * 0x15,s_COM_d_100118b4,*param_1 + 1);
    pvVar2 = CreateFileA(&DAT_10012321 + *param_1 * 0x15,0xc0000000,0,(LPSECURITY_ATTRIBUTES)0x0,3,0
                         ,(HANDLE)0x0);
    *(HANDLE *)(&DAT_1001231d + *param_1 * 0x15) = pvVar2;
    if (*(int *)(&DAT_1001231d + *param_1 * 0x15) != -1) {
      local_20.BaudRate = (DWORD)param_1[1];
      local_20.DCBlength = 0x1c;
      local_20.wReserved = 0;
      local_20.XonLim = 0x200;
      local_20.XoffLim = 0x80;
      local_20.XonChar = '\x11';
      local_20.XoffChar = '\x13';
      local_20.ErrorChar = '\0';
      local_20.EofChar = '\0';
      local_20.EvtChar = '\0';
      local_20.wReserved1 = 0;
      if ((*(byte *)(param_1 + 2) & 0x40) == 0) {
        if (((int)(char)param_1[2] & 0x80U) == 0) {
          local_20._8_4_ = local_20._8_4_ & 7 | 0x2025;
        }
        else {
          local_20._8_4_ = local_20._8_4_ & 0x303 | 0x301;
        }
      }
      else {
        uVar1 = local_20._8_4_ & 3;
        local_20._8_4_ = uVar1 | 1;
        if (((int)(char)param_1[2] & 0x80U) != 0) {
          local_20._8_4_ = uVar1 | 0x21;
        }
      }
      local_20.ByteSize = (*(byte *)(param_1 + 2) & 3) + 5;
      if ((*(byte *)(param_1 + 2) & 8) == 0) {
        local_20.Parity = '\0';
      }
      else {
        local_20.Parity = ((*(byte *)(param_1 + 2) & 0x10) != 0) + '\x01';
      }
      local_20.fDummy2 = 0;
      local_20.fAbortOnError = 0;
      local_20.fNull = 0;
      local_20.fErrorChar = 0;
      local_20.fTXContinueOnXoff = 0;
      local_20.fDsrSensitivity = 0;
      local_20.fOutxDsrFlow = 0;
      local_20.fParity = local_20.Parity != '\0';
      if ((*(byte *)(param_1 + 2) & 4) == 0) {
        local_20.StopBits = '\0';
      }
      else {
        local_20.StopBits = (local_20.ByteSize != '\x05') + '\x01';
      }
      BVar3 = SetCommState(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),&local_20);
      if (BVar3 != 0) {
        local_24[0] = 0;
        FUN_10008986(param_1,0);
        DeviceIoControl(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),0x1b007c,local_24,1,(LPVOID)0x0
                        ,0,&local_28,(LPOVERLAPPED)0x0);
        _DAT_10013800 = 0;
        goto LAB_10008dc9;
      }
      CloseHandle(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15));
      *(undefined4 *)(&DAT_1001231d + *param_1 * 0x15) = 0xffffffff;
    }
  }
  _DAT_10013800 = 0xffff;
LAB_10008dc9:
  return &DAT_10013800;
}

/* 10008dcd  FUN_10008dcd  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10008dcd(short *param_1)

{
  if (((*param_1 < 0) || (3 < *param_1)) || (*(int *)(&DAT_1001231d + *param_1 * 0x15) == -1)) {
    _DAT_10013800 = 0xffff;
  }
  else {
    CloseHandle(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15));
    *(undefined4 *)(&DAT_1001231d + *param_1 * 0x15) = 0xffffffff;
    _DAT_10013800 = 0;
  }
  return &DAT_10013800;
}

/* 10008e40  FUN_10008e40  (analyzer) */
void FUN_10008e40(void)

{
  int local_8;
  
  for (local_8 = 1; local_8 < 5; local_8 = local_8 + 1) {
    if (*(int *)(&DAT_1001231d + local_8 * 0x15) != -1) {
      CloseHandle(*(HANDLE *)(&DAT_1001231d + local_8 * 0x15));
      *(undefined4 *)(&DAT_1001231d + local_8 * 0x15) = 0xffffffff;
    }
  }
  return;
}

/* 10008e94  FUN_10008e94  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10008e94(short *param_1)

{
  BOOL BVar1;
  short local_18 [2];
  DWORD local_14;
  _COMSTAT local_10;
  
  if (*(int *)(&DAT_1001231d + *param_1 * 0x15) == -1) {
    _DAT_10013800 = 0xffff;
    param_1[1] = 0;
  }
  else {
    ClearCommError(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),&local_14,&local_10);
    PurgeComm(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),8);
    BVar1 = WriteFile(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),*(LPCVOID *)(param_1 + 2),
                      (int)param_1[1],(LPDWORD)local_18,(LPOVERLAPPED)0x0);
    if (BVar1 == 0) {
      _DAT_10013800 = 0xffff;
    }
    else {
      _DAT_10013800 = 0;
    }
    param_1[1] = local_18[0];
  }
  return &DAT_10013800;
}

/* 10008f51  FUN_10008f51  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10008f51(short *param_1)

{
  BOOL BVar1;
  DWORD local_8;
  
  local_8 = 0;
  if (*(int *)(&DAT_1001231d + *param_1 * 0x15) == -1) {
    _DAT_10013800 = 0xffff;
    param_1[1] = 0;
  }
  else {
    BVar1 = ReadFile(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),*(LPVOID *)(param_1 + 2),
                     (int)param_1[1],&local_8,(LPOVERLAPPED)0x0);
    if (BVar1 == 0) {
      _DAT_10013800 = 0xffff;
    }
    else {
      _DAT_10013800 = 0;
    }
    param_1[1] = (short)local_8;
  }
  return &DAT_10013800;
}

/* 10008fd9  FUN_10008fd9  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10008fd9(short *param_1)

{
  _DAT_10013800 = 0xffff;
  if ((-1 < *param_1) && (*param_1 < 4)) {
    *(undefined4 *)(&DAT_10012329 + *param_1 * 0x15) = *(undefined4 *)(param_1 + 1);
    _DAT_10013800 = 0;
    _DAT_10013804 = 1;
  }
  return &DAT_10013800;
}

/* 10009029  FUN_10009029  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10009029(short *param_1)

{
  int local_8;
  
  _DAT_10013800 = 0xffff;
  if ((-1 < *param_1) && (*param_1 < 4)) {
    *(undefined4 *)(&DAT_10012329 + *param_1 * 0x15) = 0;
    _DAT_10013800 = 0;
  }
  _DAT_10013804 = 0;
  for (local_8 = 0; local_8 < 4; local_8 = local_8 + 1) {
    if (*(int *)(&DAT_10012329 + local_8 * 0x15) != 0) {
      _DAT_10013804 = 1;
    }
  }
  return &DAT_10013800;
}

/* 100090ad  FUN_100090ad  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_100090ad(short *param_1)

{
  PurgeComm(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),8);
  PurgeComm(*(HANDLE *)(&DAT_1001231d + *param_1 * 0x15),4);
  _DAT_10013800 = 0;
  return &DAT_10013800;
}

/* 100090f0  FUN_100090f0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * FUN_100090f0(void)

{
  _DAT_10012388 = 0;
  _DAT_1001238a = 0;
  DAT_1001238c = 0;
  DAT_1001238d = 0;
  DAT_1001238e = 0;
  return &DAT_10012388;
}

/* 10009121  FUN_10009121  (analyzer) */
void FUN_10009121(void)

{
  return;
}

/* 10009126  FUN_10009126  (analyzer) */
void FUN_10009126(void)

{
  undefined2 local_80 [2];
  short local_7c;
  code *local_78;
  short local_74;
  short local_72;
  undefined1 *local_70;
  undefined1 local_6c [100];
  int local_8;
  
  if (DAT_10012390 == 0) {
    DAT_10012390 = 1;
    for (local_8 = 0; local_8 < 4; local_8 = local_8 + 1) {
      if (*(int *)(&DAT_10012329 + local_8 * 0x15) != 0) {
        local_7c = 0;
        local_78 = *(code **)(&DAT_10012329 + local_8 * 0x15);
        local_74 = (short)local_8;
        memset(local_6c,0,100);
        local_70 = local_6c;
        local_72 = 100;
        if (DAT_1001306c == 0) {
          FUN_10008f51(&local_74);
        }
        else {
          FUN_10005232(&local_74,&local_74);
        }
        for (; 0 < local_72; local_72 = local_72 + -1) {
          local_80[0] = CONCAT11(4,local_6c[local_7c]);
          local_7c = local_7c + 1;
          (*local_78)(local_80,local_80[0],local_7c);
        }
      }
    }
    DAT_10013050 = timeGetTime();
    DAT_10012390 = 0;
  }
  return;
}

/* 10009250  FUN_10009250  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10009250(int param_1)

{
  short sVar1;
  bool bVar2;
  short *psVar3;
  DWORD DVar4;
  undefined3 extraout_var;
  undefined3 extraout_var_00;
  undefined3 extraout_var_01;
  undefined3 extraout_var_02;
  undefined3 extraout_var_03;
  undefined3 extraout_var_04;
  undefined3 extraout_var_05;
  uint local_58;
  char local_44 [64];
  
  sVar1 = DAT_100118c0;
  if ((param_1 != 0) && (FUN_1000952c(*(int *)(param_1 + 0xc)), sVar1 != DAT_100118c0)) {
    if (-1 < sVar1) {
      DAT_100118c0 = sVar1;
      (*DAT_10013210)(&DAT_100118c0);
      FUN_1000952c(*(int *)(param_1 + 0xc));
    }
    _DAT_100118c2 = 0x2580;
    DAT_100118c4 = 0x83;
    (*DAT_10013210)(&DAT_100118c0);
    psVar3 = (short *)(*DAT_1001320c)(&DAT_100118c0);
    if (*psVar3 == 0) {
      DVar4 = GetTickCount();
      local_58 = DVar4;
      while (local_58 < DVar4 + 1000) {
        local_58 = GetTickCount();
      }
      local_44[0] = '\0';
      FUN_10008986(&DAT_100118c0,1);
      bVar2 = FUN_10009e58(DAT_100118c0,&DAT_10011910,local_44,0x40);
      if ((CONCAT31(extraout_var,bVar2) == 0) ||
         (bVar2 = FUN_10009e58(DAT_100118c0,s_MSSV_10011914,local_44,0x40),
         CONCAT31(extraout_var_00,bVar2) == 0)) {
        bVar2 = false;
      }
      else {
        bVar2 = true;
      }
      if ((bVar2) &&
         (bVar2 = FUN_10009e58(DAT_100118c0,&DAT_1001191c,local_44,0x40),
         CONCAT31(extraout_var_01,bVar2) != 0)) {
        bVar2 = true;
      }
      else {
        bVar2 = false;
      }
      if ((bVar2) &&
         (bVar2 = FUN_10009e58(DAT_100118c0,&DAT_10011920,local_44,0x40),
         CONCAT31(extraout_var_02,bVar2) != 0)) {
        bVar2 = true;
      }
      else {
        bVar2 = false;
      }
      if ((bVar2) &&
         (bVar2 = FUN_10009e58(DAT_100118c0,&DAT_10011928,local_44,0x40),
         CONCAT31(extraout_var_03,bVar2) != 0)) {
        bVar2 = true;
      }
      else {
        bVar2 = false;
      }
      if ((bVar2) &&
         (bVar2 = FUN_10009e58(DAT_100118c0,&DAT_10011930,local_44,0x40),
         CONCAT31(extraout_var_04,bVar2) != 0)) {
        bVar2 = true;
      }
      else {
        bVar2 = false;
      }
      if ((bVar2) &&
         (bVar2 = FUN_10009e58(DAT_100118c0,s_BaDa_10011934,local_44,0x40),
         CONCAT31(extraout_var_05,bVar2) != 0)) {
        bVar2 = true;
      }
      else {
        bVar2 = false;
      }
      FUN_10008986(&DAT_100118c0,0);
      if (bVar2) {
        _DAT_100118e8 = 0;
      }
      else {
        (*DAT_10013210)(&DAT_100118c0);
        _DAT_100118e8 = 0xffff;
        DAT_100118c0 = -1;
      }
    }
    else {
      _DAT_100118e8 = 0xffff;
    }
  }
  return &DAT_100118e8;
}

/* 1000952c  FUN_1000952c  (analyzer) */
void __cdecl FUN_1000952c(int param_1)

{
  int local_8;
  
  if (param_1 != -0x22) {
    for (local_8 = 0; local_8 < 6; local_8 = local_8 + 1) {
      u__100118c8[local_8] = L'\a' - *(char *)(param_1 + local_8 + 0x22);
      if (2 < local_8) {
        u__100118c8[local_8] = u__100118c8[local_8] + L'\xffff';
      }
      *(short *)(&DAT_100118d8 + local_8 * 2) = (short)*(char *)(param_1 + local_8 + 0x28) << 3;
    }
    DAT_100118e4 = (short)*(char *)(param_1 + 0x2e);
    DAT_100118c0 = *(char *)(param_1 + 0x50) + -1;
  }
  return;
}

/* 100095cf  FUN_100095cf  (analyzer) */
undefined * __cdecl FUN_100095cf(int param_1)

{
  undefined1 local_14 [12];
  int local_8;
  
  if (param_1 != 0) {
    local_8 = param_1;
    FUN_10009250((int)local_14);
  }
  return &DAT_1001190c;
}

/* 100095f6  FUN_100095f6  (analyzer) */
void FUN_100095f6(void)

{
  (*DAT_10013210)(&DAT_100118c0);
  DAT_100118c0 = 0xffff;
  return;
}

/* 10009612  FUN_10009612  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 * FUN_10009612(void)

{
  byte *pbVar1;
  byte *pbVar2;
  byte *pbVar3;
  char cVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  int local_c;
  int local_8;
  
  DAT_100124d0 = 0;
  DAT_100123b8 = DAT_100118c0;
  if (DAT_100118c0 < 0) {
    DAT_10012488 = 0;
  }
  else {
    DAT_100123ba = 0x80;
    _DAT_100123bc = &DAT_100123d8;
    (*DAT_10013218)(&DAT_100123b8);
    DAT_10012488 = (uint)DAT_100123ba;
  }
  if (DAT_10012488 != 0) {
    for (DAT_10012490 = 0; DAT_10012490 < DAT_10012488; DAT_10012490 = DAT_10012490 + 1) {
      if (DAT_100124bc < 1) {
        if (DAT_100124cc != 0) {
          cVar4 = (&DAT_100123d8)[DAT_10012490];
          if (cVar4 == 'M') {
            (&DAT_100123d8)[DAT_10012490] = 0x11;
            DAT_100124cc = 0;
          }
          else if (cVar4 == 'Q') {
            (&DAT_100123d8)[DAT_10012490] = 0x12;
            DAT_100124cc = 0;
          }
          else if (cVar4 == 'S') {
            (&DAT_100123d8)[DAT_10012490] = 0x13;
            DAT_100124cc = 0;
          }
        }
        uVar8 = DAT_100124c4;
        switch((&DAT_100123d8)[DAT_10012490]) {
        case 0x44:
          if (DAT_100124b4 == 0) {
            DAT_100124b4 = 1;
            _DAT_1001249c = 1;
            DAT_100124b8 = 1;
            DAT_100124c4 = 0;
            DAT_100124c0 = 0;
            DAT_100124bc = 2;
            DAT_100124c8 = 0;
            uVar8 = DAT_100124c4;
            goto LAB_1000968d;
          }
          break;
        case 0x45:
          if (DAT_100124b4 == 0) {
            DAT_100124b4 = 1;
            _DAT_100124a0 = 1;
            DAT_100124b8 = 2;
            DAT_100124c4 = 0;
            uVar8 = DAT_100124c4;
            goto LAB_1000968d;
          }
          break;
        case 0x4b:
          if (DAT_100124b4 == 0) {
            DAT_100124b4 = 1;
            _DAT_10012498 = 1;
            DAT_100124b8 = 0;
            DAT_100124c4 = 0;
            DAT_10012458 = 0;
            uVar8 = DAT_100124c4;
            goto LAB_1000968d;
          }
          break;
        case 0x5e:
          DAT_100124cc = (uint)(DAT_100124cc == 0);
          if (DAT_100124cc != 0) goto LAB_1000968d;
        }
        if (DAT_100124b4 != 0) {
          if (DAT_100124b8 == 0) {
            DAT_10012458 = DAT_10012458 << 4 | (int)(char)(&DAT_100123d8)[DAT_10012490] & 0xfU;
            uVar8 = DAT_100124c4 + 1;
            if (uVar8 == 2) {
              _DAT_10012498 = 0;
              DAT_100124d0 = DAT_100124d0 | DAT_10012458;
              DAT_100124b4 = 0;
              DAT_100124b8 = -1;
            }
          }
          else if (DAT_100124b8 == 1) {
            if ((DAT_100124c0 < 6) && ((int)DAT_100124c4 < 0x18)) {
              (&DAT_10012398)[DAT_100124c4] = (&DAT_100123d8)[DAT_10012490];
              uVar8 = DAT_100124c4 + 1;
              if ((uVar8 & 1) == 0) {
                pbVar1 = &DAT_10012397 + DAT_100124c4;
                pbVar2 = &DAT_10012398 + DAT_100124c4;
                pbVar3 = &DAT_10012397 + DAT_100124c4;
                DAT_100124c4 = uVar8;
                *pbVar3 = *pbVar1 ^ *pbVar2;
                (&DAT_10012397)[DAT_100124c4] =
                     (&DAT_10012397)[DAT_100124c4] ^ (&DAT_10012396)[DAT_100124c4];
                (&DAT_10012396)[DAT_100124c4] =
                     (&DAT_10012396)[DAT_100124c4] ^ (&DAT_10012397)[DAT_100124c4];
                *(undefined2 *)(&DAT_1001245c + DAT_100124c0 * 2) =
                     *(undefined2 *)(&DAT_10012396 + DAT_100124c4);
                (&DAT_100123c0)[DAT_100124c0] = DAT_100124c0;
                switch(DAT_100124c0) {
                case 5:
                  iVar7 = abs((int)*(short *)(&DAT_1001245c + DAT_100123d4 * 2));
                  iVar6 = abs((int)*(short *)(&DAT_1001245c + DAT_100123d0 * 2));
                  iVar5 = DAT_100123d0;
                  if (iVar6 < iVar7) {
                    DAT_100123d0 = DAT_100123d4;
                    DAT_100123d4 = iVar5;
                  }
                case 4:
                  iVar7 = abs((int)*(short *)(&DAT_1001245c + DAT_100123d0 * 2));
                  iVar6 = abs((int)*(short *)(&DAT_1001245c + DAT_100123cc * 2));
                  iVar5 = DAT_100123cc;
                  if (iVar6 < iVar7) {
                    DAT_100123cc = DAT_100123d0;
                    DAT_100123d0 = iVar5;
                  }
                case 3:
                  iVar7 = abs((int)*(short *)(&DAT_1001245c + DAT_100123cc * 2));
                  iVar6 = abs((int)*(short *)(&DAT_1001245c + DAT_100123c8 * 2));
                  iVar5 = DAT_100123c8;
                  if (iVar6 < iVar7) {
                    DAT_100123c8 = DAT_100123cc;
                    DAT_100123cc = iVar5;
                  }
                case 2:
                  iVar7 = abs((int)*(short *)(&DAT_1001245c + DAT_100123c8 * 2));
                  iVar6 = abs((int)*(short *)(&DAT_1001245c + DAT_100123c4 * 2));
                  iVar5 = DAT_100123c4;
                  if (iVar6 < iVar7) {
                    DAT_100123c4 = DAT_100123c8;
                    DAT_100123c8 = iVar5;
                  }
                case 1:
                  iVar7 = abs((int)*(short *)(&DAT_1001245c + DAT_100123c4 * 2));
                  iVar6 = abs((int)*(short *)(&DAT_1001245c + DAT_100123c0 * 2));
                  iVar5 = DAT_100123c0;
                  if (iVar6 < iVar7) {
                    DAT_100123c0 = DAT_100123c4;
                    DAT_100123c4 = iVar5;
                  }
                default:
                  DAT_100124c0 = DAT_100124c0 + 1;
                  uVar8 = DAT_100124c4;
                  if (DAT_100124c0 == 6) {
                    _DAT_1001249c = 0;
                    DAT_100124b4 = 0;
                    DAT_100124b8 = -1;
                    DAT_100124de = 0;
                    DAT_100124dc = 0;
                    DAT_100124da = 0;
                    DAT_100124d8 = 0;
                    DAT_100124d6 = 0;
                    _DAT_100124d4 = 0;
                    for (local_c = 0; uVar8 = DAT_100124c4, local_c < DAT_100118e4;
                        local_c = local_c + 1) {
                      iVar5 = (&DAT_100123c0)[local_c];
                      if (u__100118c8[iVar5] < L'\x01') {
                        if (u__100118c8[iVar5] < L'\0') {
                          local_8 = (int)*(short *)(&DAT_1001245c + iVar5 * 2) <<
                                    (-(char)u__100118c8[iVar5] & 0x1fU);
                          if (local_8 < 0x8000) {
                            if (local_8 < -0x7fff) {
                              local_8 = -0x7fff;
                            }
                          }
                          else {
                            local_8 = 0x7fff;
                          }
                          *(undefined2 *)(&DAT_100124d4 + iVar5 * 2) = (undefined2)local_8;
                        }
                        else {
                          *(undefined2 *)(&DAT_100124d4 + iVar5 * 2) =
                               *(undefined2 *)(&DAT_1001245c + iVar5 * 2);
                        }
                      }
                      else {
                        *(short *)(&DAT_100124d4 + iVar5 * 2) =
                             (short)((int)*(short *)(&DAT_1001245c + iVar5 * 2) >>
                                    ((byte)u__100118c8[iVar5] & 0x1f));
                      }
                      iVar7 = abs((int)*(short *)(&DAT_100124d4 + iVar5 * 2));
                      if (iVar7 < *(short *)(&DAT_100118d8 + iVar5 * 2)) {
                        *(undefined2 *)(&DAT_100124d4 + iVar5 * 2) = 0;
                      }
                    }
                  }
                }
              }
            }
            else {
              DAT_100124b8 = -1;
              DAT_100124c0 = 0;
              _DAT_1001249c = 0;
            }
          }
          else if (DAT_100124b8 == 2) {
            (&DAT_10012468)[DAT_100124c4] = (&DAT_100123d8)[DAT_10012490];
            uVar8 = DAT_100124c4 + 1;
          }
          else {
            DAT_100124c4 = 0;
            DAT_100124b4 = 0;
            uVar8 = DAT_100124c4;
          }
        }
      }
      else {
        DAT_100124bc = DAT_100124bc + -1;
        uVar8 = DAT_100124c4;
      }
LAB_1000968d:
      DAT_100124c4 = uVar8;
    }
  }
  return &DAT_100124d0;
}

/* 10009e58  FUN_10009e58  (analyzer) */
bool __cdecl FUN_10009e58(undefined2 param_1,char *param_2,char *param_3,undefined2 param_4)

{
  size_t sVar1;
  int iVar2;
  DWORD DVar3;
  bool bVar4;
  uint local_14;
  undefined2 local_c;
  undefined2 local_a;
  char *local_8;
  
  local_c = param_1;
  sVar1 = strlen(param_2);
  local_a = (undefined2)sVar1;
  local_8 = param_2;
  iVar2 = (*DAT_10013214)(&local_c);
  if (iVar2 == 0) {
    bVar4 = false;
  }
  else {
    *param_3 = '\0';
    DVar3 = GetTickCount();
    local_14 = DVar3;
    while (local_14 < DVar3 + 500) {
      local_14 = GetTickCount();
    }
    local_a = param_4;
    local_8 = param_3;
    (*DAT_10013218)(&local_c);
    bVar4 = *param_3 != '\0';
  }
  return bVar4;
}

/* 10009ef0  FUN_10009ef0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10009ef0(int param_1)

{
  short sVar1;
  short *psVar2;
  char local_44 [64];
  
  sVar1 = DAT_10011940;
  _DAT_10011968 = 0;
  if ((param_1 != 0) && (FUN_1000a0f9(*(int *)(param_1 + 0xc)), sVar1 != DAT_10011940)) {
    if (-1 < sVar1) {
      DAT_10011940 = sVar1;
      FUN_10008dcd(&DAT_10011940);
      FUN_1000a0f9(*(int *)(param_1 + 0xc));
    }
    _DAT_10011942 = 0x2580;
    DAT_10011944 = 7;
    psVar2 = (short *)FUN_10008a46(&DAT_10011940);
    if (*psVar2 == 0) {
      Sleep(1000);
      local_44[0] = '\0';
      FUN_10008986(&DAT_10011940,1);
      FUN_1000a94f(DAT_10011940,&DAT_10011990,local_44,0x40);
      FUN_1000a94f(DAT_10011940,&DAT_10011994,local_44,0x40);
      FUN_1000a94f(DAT_10011940,&DAT_1001199c,local_44,0x40);
      FUN_1000a94f(DAT_10011940,&DAT_100119a0,local_44,0x40);
      FUN_1000a94f(DAT_10011940,&DAT_100119a4,local_44,0x40);
      FUN_1000a94f(DAT_10011940,&DAT_100119a8,local_44,0x40);
      FUN_10008986(&DAT_10011940,0);
      _DAT_10011968 = 0;
      if (local_44[0] == '\0') {
        FUN_10008dcd(&DAT_10011940);
        _DAT_10011968 = 0xffff;
        DAT_10011940 = -1;
      }
    }
    else {
      _DAT_10011968 = 0xffff;
    }
  }
  DAT_10012950 = 0;
  DAT_1001295e = 0;
  DAT_1001295c = 0;
  DAT_1001295a = 0;
  DAT_10012958 = 0;
  DAT_10012956 = 0;
  _DAT_10012954 = 0;
  return &DAT_10011968;
}

/* 1000a0f9  FUN_1000a0f9  (analyzer) */
void __cdecl FUN_1000a0f9(int param_1)

{
  int local_8;
  
  if (param_1 != -0x22) {
    for (local_8 = 0; local_8 < 6; local_8 = local_8 + 1) {
      u__10011948[local_8] = L'\b' - *(char *)(param_1 + local_8 + 0x22);
      if (2 < local_8) {
        u__10011948[local_8] = u__10011948[local_8] + L'\xffff';
      }
      *(short *)(&DAT_10011958 + local_8 * 2) = (short)*(char *)(param_1 + local_8 + 0x28) << 3;
    }
    if ('\0' < *(char *)(param_1 + 0x2e)) {
      DAT_10011964 = (short)*(char *)(param_1 + 0x2e);
    }
    DAT_10011940 = *(char *)(param_1 + 0x50) + -1;
  }
  return;
}

/* 1000a1a7  FUN_1000a1a7  (analyzer) */
undefined * __cdecl FUN_1000a1a7(int param_1)

{
  undefined1 local_14 [12];
  int local_8;
  
  if (param_1 != 0) {
    local_8 = param_1;
    FUN_10009ef0((int)local_14);
  }
  return &DAT_1001198c;
}

/* 1000a1ce  FUN_1000a1ce  (analyzer) */
void FUN_1000a1ce(void)

{
  FUN_10008dcd(&DAT_10011940);
  DAT_10011940 = 0xffff;
  return;
}

/* 1000a1e9  FUN_1000a1e9  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 * FUN_1000a1e9(void)

{
  char *pcVar1;
  char *pcVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  int local_c;
  int local_8;
  
  DAT_10012950 = 0;
  DAT_10012948 = DAT_10011940;
  if (DAT_10011940 < 0) {
    DAT_10012960 = 0;
  }
  else {
    DAT_1001294a = 0x400;
    _DAT_1001294c = &DAT_10012518;
    FUN_10008f51(&DAT_10012948);
    DAT_10012960 = (uint)DAT_1001294a;
  }
  if (DAT_10012960 != 0) {
    for (DAT_10012968 = 0; DAT_10012968 < DAT_10012960; DAT_10012968 = DAT_10012968 + 1) {
      if (DAT_1001298c != 0) {
        (&DAT_10012518)[DAT_10012968] = (&DAT_10012518)[DAT_10012968] & 0xf;
      }
      cVar3 = (&DAT_10012518)[DAT_10012968];
      if (cVar3 == 'd') {
        DAT_1001298c = 1;
        _DAT_10012974 = 1;
        DAT_10012990 = 1;
        DAT_10012998 = 0;
        DAT_10012994 = 0;
        uVar7 = DAT_10012998;
      }
      else if (cVar3 == 'e') {
        DAT_1001298c = 1;
        _DAT_10012978 = 1;
        DAT_10012990 = 2;
        DAT_10012998 = 0;
        uVar7 = DAT_10012998;
      }
      else if (cVar3 == 'k') {
        DAT_1001298c = 1;
        _DAT_10012970 = 1;
        DAT_10012990 = 0;
        DAT_10012998 = 0;
        DAT_10012938 = 0;
        uVar7 = DAT_10012998;
      }
      else {
        uVar7 = DAT_10012998;
        if (*(int *)(&DAT_10012970 + DAT_10012990 * 4) != 0) {
          if (DAT_10012990 == 0) {
            DAT_10012938 = (int)DAT_10012938 >> 4 | (int)(char)(&DAT_10012518)[DAT_10012968] << 8;
            uVar7 = DAT_10012998 + 1;
            if (uVar7 == 3) {
              _DAT_10012970 = 0;
              DAT_10012950 = DAT_10012950 | DAT_10012938;
              DAT_1001298c = 0;
              DAT_10012990 = -1;
            }
          }
          else if (DAT_10012990 == 1) {
            if ((DAT_10012994 < 6) && ((int)DAT_10012998 < 0x18)) {
              (&DAT_100124e0)[DAT_10012998] = (&DAT_10012518)[DAT_10012968];
              uVar7 = DAT_10012998 + 1;
              if ((uVar7 & 3) == 0) {
                if (*(char *)((int)&DAT_100124dc + DAT_10012998 + 1) == '\0') {
                  DAT_10012998 = uVar7;
                  *(undefined2 *)(&DAT_1001293c + DAT_10012994 * 2) = 0;
                }
                else {
                  iVar4 = DAT_10012998 + 1;
                  pcVar1 = (char *)((int)&DAT_100124de + DAT_10012998);
                  iVar6 = DAT_10012998 + 1;
                  pcVar2 = &DAT_100124e0 + DAT_10012998;
                  DAT_10012998 = uVar7;
                  *(short *)(&DAT_1001293c + DAT_10012994 * 2) =
                       *(char *)((int)&DAT_100124dc + iVar4) * 0x1000 + *pcVar1 * 0x100 +
                       *(char *)((int)&DAT_100124de + iVar6) * 0x10 + -0x8000 + (short)*pcVar2;
                }
                (&DAT_10012500)[DAT_10012994] = DAT_10012994;
                switch(DAT_10012994) {
                case 5:
                  iVar6 = abs((int)*(short *)(&DAT_1001293c + DAT_10012514 * 2));
                  iVar5 = abs((int)*(short *)(&DAT_1001293c + DAT_10012510 * 2));
                  iVar4 = DAT_10012510;
                  if (iVar5 < iVar6) {
                    DAT_10012510 = DAT_10012514;
                    DAT_10012514 = iVar4;
                  }
                case 4:
                  iVar6 = abs((int)*(short *)(&DAT_1001293c + DAT_10012510 * 2));
                  iVar5 = abs((int)*(short *)(&DAT_1001293c + DAT_1001250c * 2));
                  iVar4 = DAT_1001250c;
                  if (iVar5 < iVar6) {
                    DAT_1001250c = DAT_10012510;
                    DAT_10012510 = iVar4;
                  }
                case 3:
                  iVar6 = abs((int)*(short *)(&DAT_1001293c + DAT_1001250c * 2));
                  iVar5 = abs((int)*(short *)(&DAT_1001293c + DAT_10012508 * 2));
                  iVar4 = DAT_10012508;
                  if (iVar5 < iVar6) {
                    DAT_10012508 = DAT_1001250c;
                    DAT_1001250c = iVar4;
                  }
                case 2:
                  iVar6 = abs((int)*(short *)(&DAT_1001293c + DAT_10012508 * 2));
                  iVar5 = abs((int)*(short *)(&DAT_1001293c + DAT_10012504 * 2));
                  iVar4 = DAT_10012504;
                  if (iVar5 < iVar6) {
                    DAT_10012504 = DAT_10012508;
                    DAT_10012508 = iVar4;
                  }
                case 1:
                  iVar6 = abs((int)*(short *)(&DAT_1001293c + DAT_10012504 * 2));
                  iVar5 = abs((int)*(short *)(&DAT_1001293c + DAT_10012500 * 2));
                  iVar4 = DAT_10012500;
                  if (iVar5 < iVar6) {
                    DAT_10012500 = DAT_10012504;
                    DAT_10012504 = iVar4;
                  }
                default:
                  DAT_10012994 = DAT_10012994 + 1;
                  uVar7 = DAT_10012998;
                  if (DAT_10012994 == 6) {
                    _DAT_10012974 = 0;
                    DAT_1001298c = 0;
                    DAT_10012990 = -1;
                    DAT_1001295e = 0;
                    DAT_1001295c = 0;
                    DAT_1001295a = 0;
                    DAT_10012958 = 0;
                    DAT_10012956 = 0;
                    _DAT_10012954 = 0;
                    for (local_c = 0; uVar7 = DAT_10012998, local_c < DAT_10011964;
                        local_c = local_c + 1) {
                      iVar4 = (&DAT_10012500)[local_c];
                      if ((iVar4 == 2) || (iVar4 == 5)) {
                        *(short *)(&DAT_1001293c + iVar4 * 2) =
                             -*(short *)(&DAT_1001293c + iVar4 * 2);
                      }
                      if (u__10011948[iVar4] < L'\x01') {
                        if (u__10011948[iVar4] < L'\0') {
                          local_8 = (int)*(short *)(&DAT_1001293c + iVar4 * 2) <<
                                    (-(char)u__10011948[iVar4] & 0x1fU);
                          if (local_8 < 0x8000) {
                            if (local_8 < -0x7fff) {
                              local_8 = -0x7fff;
                            }
                          }
                          else {
                            local_8 = 0x7fff;
                          }
                          *(undefined2 *)(&DAT_10012954 + iVar4 * 2) = (undefined2)local_8;
                        }
                        else {
                          *(undefined2 *)(&DAT_10012954 + iVar4 * 2) =
                               *(undefined2 *)(&DAT_1001293c + iVar4 * 2);
                        }
                      }
                      else {
                        *(short *)(&DAT_10012954 + iVar4 * 2) =
                             (short)((int)*(short *)(&DAT_1001293c + iVar4 * 2) >>
                                    ((byte)u__10011948[iVar4] & 0x1f));
                      }
                      iVar6 = abs((int)*(short *)(&DAT_10012954 + iVar4 * 2));
                      if (iVar6 < *(short *)(&DAT_10011958 + iVar4 * 2)) {
                        *(undefined2 *)(&DAT_10012954 + iVar4 * 2) = 0;
                      }
                    }
                  }
                }
              }
            }
            else {
              DAT_10012990 = -1;
              DAT_10012994 = 0;
              _DAT_10012974 = 0;
            }
          }
          else if (DAT_10012990 == 2) {
            (&DAT_10012918)[DAT_10012998] = (&DAT_10012518)[DAT_10012968];
            uVar7 = DAT_10012998 + 1;
          }
          else {
            DAT_10012998 = 0;
            DAT_1001298c = 0;
            uVar7 = DAT_10012998;
          }
        }
      }
      DAT_10012998 = uVar7;
    }
  }
  return &DAT_10012950;
}

/* 1000a94f  FUN_1000a94f  (analyzer) */
undefined4 __cdecl FUN_1000a94f(short param_1,char *param_2,char *param_3,short param_4)

{
  size_t sVar1;
  undefined *puVar2;
  DWORD DVar3;
  short *psVar4;
  undefined4 uVar5;
  short local_18;
  uint local_14;
  short local_c;
  short local_a;
  char *local_8;
  
  local_c = param_1;
  sVar1 = strlen(param_2);
  local_a = (short)sVar1;
  local_8 = param_2;
  FUN_100090ad(&param_1);
  puVar2 = FUN_10008e94(&local_c);
  if (puVar2 == (undefined *)0x0) {
    uVar5 = 0;
  }
  else {
    local_18 = 0;
    DVar3 = GetTickCount();
    local_14 = DVar3;
    while (local_14 < DVar3 + 0xfa) {
      Sleep(0);
      local_a = param_4;
      local_8 = param_3;
      psVar4 = (short *)FUN_10008f51(&local_c);
      if ((*psVar4 == 0) && (local_18 = local_a, local_a != 0)) break;
      local_14 = GetTickCount();
    }
    if (local_18 != 0) {
      param_4 = param_4 - local_18;
      param_3 = param_3 + local_18;
      if (param_4 != 0) {
        Sleep(100);
        local_a = param_4;
        local_8 = param_3;
        FUN_10008f51(&local_c);
      }
    }
    uVar5 = 1;
  }
  return uVar5;
}

/* 1000aa60  FUN_1000aa60  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint FUN_1000aa60(void)

{
  ushort uVar1;
  uint uVar2;
  MMRESULT MVar3;
  MCIERROR MVar4;
  CHAR local_110 [256];
  uint local_10;
  int local_c;
  uint local_8;
  
  if ((DAT_10012ed4 == 0) && (DAT_10012f04 == 0)) {
    MVar3 = waveOutOpen((LPHWAVEOUT)&DAT_10012efc,0xffffffff,(LPCWAVEFORMATEX)&DAT_10012e98,
                        0x1000d783,0,0x30000);
    local_8 = CONCAT22(local_8._2_2_,(short)MVar3);
    if ((MVar3 & 0xffff) == 0) {
      MVar3 = waveOutGetDevCapsA(DAT_10012efc,(LPWAVEOUTCAPSA)&DAT_10012e40,0x34);
      if (MVar3 == 0) {
        if ((ram0x10012e70 & 1) != 0) {
          _DAT_10012f10 = 1;
        }
        if ((ram0x10012e70 & 2) != 0) {
          _DAT_10012f24 = 1;
        }
        if ((ram0x10012e70 & 4) != 0) {
          DAT_10012f14 = 1;
        }
        if ((DAT_10012f14 != 0) &&
           (MVar3 = waveOutGetVolume((HWAVEOUT)0xffffffff,(LPDWORD)((int)&DAT_10012e82 + 2)),
           MVar3 == 0)) {
          uVar1 = (ushort)(ram0x10012e84 >> 0x10);
          if ((ram0x10012e84 & 0xffff) < 0x7fff) {
            local_10 = CONCAT22(local_10._2_2_,DAT_10012e82._2_2_ << 1);
          }
          else {
            local_10 = CONCAT22(local_10._2_2_,0xffff);
          }
          if (uVar1 < 0x7fff) {
            local_c = CONCAT22(local_c._2_2_,uVar1 << 1);
          }
          else {
            local_c = CONCAT22(local_c._2_2_,0xffff);
          }
          MVar3 = waveOutGetVolume((HWAVEOUT)0xffffffff,(LPDWORD)((int)&DAT_10012e82 + 2));
          if (MVar3 == 0) {
            waveOutSetVolume((HWAVEOUT)0xffffffff,local_10 & 0xffff | local_c << 0x10);
          }
        }
        ram0x10012e7c = 8;
        MVar4 = mciSendCommandA(0xffffffff,0x80d,0x400,0x10012e78);
        local_8 = CONCAT22(local_8._2_2_,(short)MVar4);
        if ((MVar4 & 0xffff) != 0) {
          mciGetErrorStringA(MVar4 & 0xffff,local_110,0x100);
          MessageBoxA((HWND)0x0,local_110,&DAT_10012f64,0);
        }
      }
      DAT_10012f04 = 1;
      DAT_10012ed4 = 1;
      SetLastError(0);
    }
    uVar2 = local_8 & 0xffff;
  }
  else {
    uVar2 = 4;
  }
  return uVar2;
}

/* 1000ac5d  FUN_1000ac5d  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_1000ac5d(void)

{
  undefined4 uVar1;
  MMRESULT MVar2;
  
  if (DAT_10012ed4 == 1) {
    if (DAT_10012f04 != 0) {
      DAT_10012f04 = 0;
      FUN_1000d86b();
      if (DAT_10012f14 != 0) {
        waveOutSetVolume((HWAVEOUT)0xffffffff,ram0x10012e84);
      }
      if (DAT_10012efc != (HWAVEOUT)0x0) {
        MVar2 = waveOutClose(DAT_10012efc);
        if (MVar2 == 0x21) {
          MessageBoxA((HWND)0x0,s_Please_wait_for_sounds_to_finish_10011a34,
                      s_Superscape_3D_Control_10011a1c,0x40);
          waveOutClose(DAT_10012efc);
        }
      }
      DAT_10012efc = (HWAVEOUT)0x0;
    }
    DAT_10012ed4 = 0;
    uVar1 = 0;
  }
  else {
    uVar1 = 4;
  }
  return uVar1;
}

/* 1000acfd  FUN_1000acfd  (analyzer) */
MMRESULT FUN_1000acfd(void)

{
  MMRESULT MVar1;
  int local_c;
  
  if ((DAT_10012ed4 == 0) && (DAT_10012f04 == 0)) {
    MVar1 = waveInOpen((LPHWAVEIN)&DAT_10012f00,0xffffffff,(LPCWAVEFORMATEX)&DAT_10012e98,0x1000d7f7
                       ,0,0x30000);
    if (MVar1 == 0) {
      for (local_c = 0; local_c < 2; local_c = local_c + 1) {
        *(uint *)((&DAT_10012e90)[local_c] + 0xc) =
             *(uint *)((&DAT_10012e90)[local_c] + 0xc) & 0xffff0000;
      }
      DAT_10012ef0 = 0;
      DAT_10012ef4 = 0;
      DAT_10012ef8 = 0;
      DAT_10012f04 = 1;
      DAT_10012ed4 = 2;
    }
  }
  else {
    MVar1 = 4;
  }
  return MVar1;
}

/* 1000adc8  FUN_1000adc8  (analyzer) */
MMRESULT FUN_1000adc8(void)

{
  ushort uVar1;
  MMRESULT MVar2;
  int local_c;
  
  if ((DAT_10012ed4 == 2) && (DAT_10012f04 != 0)) {
    DAT_10012f04 = 0;
    waveInStop(DAT_10012f00);
    waveInReset(DAT_10012f00);
    for (local_c = 0; local_c < 2; local_c = local_c + 1) {
      uVar1 = *(ushort *)((&DAT_10012e90)[local_c] + 0xc);
      if (((uVar1 != 0) && (uVar1 != 0)) && (uVar1 < 4)) {
        waveInUnprepareHeader(DAT_10012f00,(LPWAVEHDR)(&DAT_10012e90)[local_c],0x20);
        *(uint *)((&DAT_10012e90)[local_c] + 0xc) =
             *(uint *)((&DAT_10012e90)[local_c] + 0xc) & 0xffff0000;
      }
    }
    MVar2 = waveInClose(DAT_10012f00);
    if (MVar2 == 0) {
      DAT_10012ed4 = 0;
    }
  }
  else {
    MVar2 = 4;
  }
  return MVar2;
}

/* 1000aebc  FUN_1000aebc  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_1000aebc(int param_1)

{
  MMRESULT MVar1;
  int local_14;
  int local_10;
  int local_c;
  
  if (DAT_100119b0 == 0) {
    strcpy(s_Sound_100119f4,s_Windows_Sound_10011a64);
  }
  _DAT_100119f0 = 0;
  if (param_1 != 0) {
    for (local_c = 0; local_c < 0x10; local_c = local_c + 1) {
      *(undefined4 *)(&DAT_100129a4 + local_c * 0x4a) = 0;
    }
    if ((DAT_10012f08 == 0) && (DAT_10012f08 = 1, DAT_10012efc == 0)) {
      _DAT_10012f10 = 0;
      DAT_10012f14 = 0;
      _DAT_10012f24 = 0;
      DAT_10012e98._0_2_ = 1;
      _DAT_10012e9c = 0x2b11;
      _DAT_10012ea0 = 0xac44;
      _DAT_10012ea4 = 4;
      _DAT_10012ea6 = 0x10;
      DAT_10012e98._2_2_ = 2;
      DAT_10012ed0._0_2_ = 0;
      DAT_10012f1c = 1;
      DAT_10012f20 = 1;
      MVar1 = waveOutOpen((LPHWAVEOUT)0x0,0xffffffff,(LPCWAVEFORMATEX)&DAT_10012e98,0x1000d783,0,1);
      if ((MVar1 & 0xffff) != 0) {
        DAT_10012f20 = 0;
        _DAT_10012ea0 = 0x5622;
        _DAT_10012ea4 = 2;
        _DAT_10012ea6 = 8;
        DAT_10012e98._2_2_ = 2;
        MVar1 = waveOutOpen((LPHWAVEOUT)0x0,0xffffffff,(LPCWAVEFORMATEX)&DAT_10012e98,0x1000d783,0,1
                           );
        if ((MVar1 & 0xffff) != 0) {
          DAT_10012f1c = 0;
          _DAT_10012ea0 = 0x2b11;
          _DAT_10012ea4 = 1;
          _DAT_10012ea6 = 8;
          DAT_10012e98._2_2_ = 1;
        }
      }
      DAT_10012e8c = GlobalAlloc(0x2002,0x8000);
      if (DAT_10012e8c == (HGLOBAL)0x0) {
        DAT_10012f08 = 0;
      }
      else {
        DAT_10012ec8 = GlobalLock(DAT_10012e8c);
        if (DAT_10012ec8 == (LPVOID)0x0) {
          DAT_10012f08 = 0;
          GlobalFree(DAT_10012e8c);
        }
        else {
          for (local_10 = 1; local_10 < 2; local_10 = local_10 + 1) {
            (&DAT_10012ec8)[local_10] = (LPVOID)((int)DAT_10012ec8 + local_10 * 0x4000);
          }
        }
      }
      DAT_10012ec0 = GlobalAlloc(0x2002,0x40);
      if (DAT_10012ec0 == (HGLOBAL)0x0) {
        DAT_10012f08 = 0;
      }
      else {
        DAT_10012e90 = GlobalLock(DAT_10012ec0);
        if (DAT_10012e90 == (LPVOID)0x0) {
          DAT_10012f08 = 0;
          GlobalFree(DAT_10012ec0);
        }
        else {
          *(undefined4 *)((int)DAT_10012e90 + 0xc) = 0;
          for (local_14 = 1; local_14 < 2; local_14 = local_14 + 1) {
            (&DAT_10012e90)[local_14] = (LPVOID)((int)DAT_10012e90 + local_14 * 0x20);
            *(int *)((int)(&DAT_10012e90)[local_14] + 0xc) = local_14 << 0x10;
          }
        }
      }
    }
    if (DAT_10012f08 == 0) {
      _DAT_100119f0 = 0xffff;
    }
    DAT_10012ef0 = 0;
    DAT_10012ef4 = 0;
    DAT_10012ef8 = 0;
    DAT_10012ebc = 0;
  }
  return &DAT_100119f0;
}

/* 1000b20c  FUN_1000b20c  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_1000b20c(int param_1)

{
  DAT_10012eec = param_1;
  if ((param_1 == 0) || (DAT_10012f08 == 0)) {
    if (DAT_10012ebc != (code *)0x0) {
      (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x100 +
                           **(short **)(DAT_10013890 + 0x5b8) * 4) + 0x10))(&DAT_10012eb0);
      DAT_10012ebc = (code *)0x0;
    }
  }
  else if (DAT_10012ebc == (code *)0x0) {
    DAT_10012ebc = FUN_1000bbc1;
    _DAT_10012eb0 = 100;
    _DAT_10012eb4 = 0;
    _DAT_10012eb8 = 0;
    (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x100 +
                         **(short **)(DAT_10013890 + 0x5b8) * 4) + 0xc))(&DAT_10012eb0);
  }
  return;
}

/* 1000b2c8  FUN_1000b2c8  (analyzer) */
void FUN_1000b2c8(void)

{
  if (DAT_10012ebc != 0) {
    (**(code **)(*(int *)(*(int *)(DAT_10013890 + 0x2b8) + 0x100 +
                         **(short **)(DAT_10013890 + 0x5b8) * 4) + 0x10))(&DAT_10012eb0);
    DAT_10012ebc = 0;
  }
  if (DAT_10012f08 != 0) {
    FUN_1000ac5d();
    FUN_1000adc8();
    DAT_10012eec = 0;
    if (DAT_10012ec8 != 0) {
      GlobalUnlock(DAT_10012e8c);
    }
    if (DAT_10012e8c != (HGLOBAL)0x0) {
      GlobalFree(DAT_10012e8c);
    }
    if (DAT_10012e90 != 0) {
      GlobalUnlock(DAT_10012ec0);
    }
    if (DAT_10012ec0 != (HGLOBAL)0x0) {
      GlobalFree(DAT_10012ec0);
    }
    DAT_10012ec8 = 0;
    DAT_10012e8c = (HGLOBAL)0x0;
    DAT_10012e90 = 0;
    DAT_10012ec0 = (HGLOBAL)0x0;
    DAT_10012efc = 0;
    DAT_10012f08 = 0;
  }
  return;
}

/* 1000b3be  FUN_1000b3be  (analyzer) */
void __cdecl FUN_1000b3be(short param_1,short param_2,short param_3)

{
  uint uVar1;
  int local_c;
  int local_8;
  
  for (local_8 = 0; local_8 < 0x10; local_8 = local_8 + 1) {
    if ((((*(int *)(&DAT_100129a4 + local_8 * 0x4a) != 0) &&
         (*(short *)(&DAT_100129c4 + local_8 * 0x4a) == param_1)) &&
        (*(short *)(&DAT_100129be + local_8 * 0x4a) == param_2)) &&
       (*(short *)(&DAT_100129c2 + local_8 * 0x4a) == param_3)) {
      if (*(int *)(&DAT_100129b0 + local_8 * 0x4a) != 0) {
        for (local_c = 0; local_c < 0x10; local_c = local_c + 1) {
          if (*(int *)(&DAT_100129b4 + local_c * 0x4a) == *(int *)(&DAT_100129a0 + local_8 * 0x4a))
          {
            *(undefined4 *)(&DAT_100129b4 + local_c * 0x4a) = 0;
          }
        }
      }
      *(undefined4 *)(&DAT_100129a4 + local_8 * 0x4a) = 0;
      *(undefined4 *)(&DAT_100129a0 + local_8 * 0x4a) = 0;
      if (*(int *)(&DAT_100129b4 + local_8 * 0x4a) != 0) {
        uVar1 = *(uint *)(&DAT_100129a0 + local_8 * 0x4a) & 0xff;
        FUN_1000b3be(*(short *)(&DAT_100129c4 + uVar1 * 0x4a),
                     *(short *)(&DAT_100129be + uVar1 * 0x4a),
                     *(short *)(&DAT_100129c2 + uVar1 * 0x4a));
      }
    }
  }
  return;
}

/* 1000b50f  FUN_1000b50f  (analyzer) */
undefined * __cdecl FUN_1000b50f(char *param_1)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  byte bVar5;
  short sVar6;
  ushort *local_44;
  short local_40;
  ushort local_3c;
  ushort local_38;
  short local_34;
  short local_30;
  ushort local_2c;
  ushort *local_28;
  ushort local_24;
  ushort local_14;
  ushort local_10;
  short local_8;
  
  local_44 = (ushort *)(DAT_10012eec + 0x100);
  local_10 = 0xffff;
  local_34 = 1;
  if (DAT_10012f08 == 0) {
    puVar2 = (undefined *)0x0;
  }
  else if (param_1 == (char *)0x0) {
    FUN_1000bbc1();
    puVar2 = (undefined *)0x0;
  }
  else {
    bVar1 = false;
    local_14 = 0;
    local_40 = -1;
    for (local_30 = 1; (int)local_30 < *param_1 + 1; local_30 = local_30 + 1) {
      if (((int)param_1[local_30] & 0x80U) != 0) {
        local_14 = (short)param_1[local_30] & 0xf;
        switch((int)param_1[local_30] & 0xf0) {
        case 0x80:
          local_40 = (short)(char)(&DAT_10012f40)[(short)local_14];
          local_3c = (short)param_1[local_30 + 1] & 0x7f;
          local_24 = 0;
          local_30 = local_30 + 2;
          break;
        case 0x90:
          local_40 = (short)(char)(&DAT_10012f40)[(short)local_14];
          local_3c = (short)param_1[local_30 + 1] & 0x7f;
          local_24 = (short)param_1[local_30 + 2] & 0x7f;
          local_8 = (short)(char)(&DAT_10012f30)[(short)local_14];
          local_30 = local_30 + 2;
          break;
        case 0xb0:
          if (param_1[local_30 + 1] == '7') {
            (&DAT_10012f30)[(short)local_14] = param_1[local_30 + 2] & 0x7f;
          }
          else if (param_1[local_30 + 1] == 'f') {
            local_10 = (short)param_1[local_30 + 2] & 0x7f;
          }
          local_30 = local_30 + 2;
          break;
        case 0xc0:
          (&DAT_10012f40)[(short)local_14] = param_1[local_30 + 1] & 0x7f;
          local_30 = local_30 + 1;
        }
      }
    }
    if (local_40 < 0) {
      puVar2 = (undefined *)0x0;
    }
    else if (local_24 == 0) {
      FUN_1000b3be(local_40,local_14,local_3c);
      puVar2 = (undefined *)0x0;
    }
    else {
      if (0x3f < local_8) {
        local_8 = local_8 + -0x80;
      }
      if (0x20 < local_8) {
        local_8 = 0x40 - local_8;
      }
      if (local_8 < -0x20) {
        local_8 = -0x40 - local_8;
      }
      local_8 = (local_8 + 0x20) * 2;
      if (0x7f < local_8) {
        local_8 = 0x7f;
      }
      if (local_8 < 0x40) {
        local_2c = local_24;
        local_38 = (ushort)((int)((int)(short)local_24 * (int)local_8 +
                                 ((int)(short)local_24 * (int)local_8 >> 0x1f & 0x3fU)) >> 6);
      }
      else {
        local_38 = local_24;
        iVar3 = (int)(short)local_24 * (0x7f - local_8);
        local_2c = (ushort)((int)(iVar3 + (iVar3 >> 0x1f & 0x3fU)) >> 6);
      }
      local_28 = local_44;
      if (DAT_10012eec != 0) {
        while (((!bVar1 && (local_28 != (ushort *)0x0)) && (*local_28 != 0xffff))) {
          if (local_34 == local_40) {
            bVar1 = true;
          }
          else {
            local_44 = (ushort *)((int)local_44 + *(int *)(local_28 + 1));
            local_34 = local_34 + 1;
            local_28 = local_44;
          }
        }
      }
      if (DAT_10012ed4 == 0) {
        FUN_1000aa60();
      }
      if (DAT_10012f04 == 0) {
        puVar2 = (undefined *)0x0;
      }
      else {
        if ((bVar1) && (DAT_10012efc != 0)) {
          for (local_34 = 0; (*(int *)(&DAT_100129a4 + local_34 * 0x4a) != 0 && (local_34 < 0x10));
              local_34 = local_34 + 1) {
          }
          if (local_34 == 0x10) {
            return (undefined *)0x0;
          }
          DAT_10012f0c = DAT_10012f0c + 0x100;
          *(uint *)(&DAT_100129a0 + local_34 * 0x4a) = (int)local_34 + (int)DAT_10012f0c & 0x7fff;
          *(int *)(&DAT_100129da + local_34 * 0x4a) = (int)(short)local_2c;
          *(int *)(&DAT_100129de + local_34 * 0x4a) = (int)(short)local_38;
          *(ushort *)(&DAT_100129bc + local_34 * 0x4a) = (ushort)(byte)local_28[3];
          *(ushort *)(&DAT_100129be + local_34 * 0x4a) = local_14;
          *(short *)(&DAT_100129c4 + local_34 * 0x4a) = local_40;
          *(ushort *)(&DAT_100129c2 + local_34 * 0x4a) = local_3c;
          *(short *)(&DAT_100129c0 + local_34 * 0x4a) = local_8;
          *(uint *)(&DAT_100129b8 + local_34 * 0x4a) = (uint)*local_28;
          *(ushort **)(&DAT_100129c6 + local_34 * 0x4a) = local_28;
          *(ushort **)(&DAT_100129ce + local_34 * 0x4a) = local_28 + 6;
          *(ushort **)(&DAT_100129ca + local_34 * 0x4a) = local_28 + 6;
          *(int *)(&DAT_100129d2 + local_34 * 0x4a) = (int)local_28 + *(int *)(local_28 + 1) + -1;
          *(undefined4 *)(&DAT_100129a8 + local_34 * 0x4a) = 0;
          *(undefined4 *)(&DAT_100129b4 + local_34 * 0x4a) = 0;
          if ((((short)local_10 < 0) || (0xf < (short)local_10)) ||
             (*(int *)(&DAT_100129a4 + (short)local_10 * 0x4a) == 0)) {
            *(undefined4 *)(&DAT_100129b0 + local_34 * 0x4a) = 0;
          }
          else {
            *(undefined4 *)(&DAT_100129b0 + local_34 * 0x4a) = 1;
            *(undefined4 *)(&DAT_100129b4 + (short)local_10 * 0x4a) =
                 *(undefined4 *)(&DAT_100129a0 + local_34 * 0x4a);
          }
          iVar3 = abs((int)(short)local_3c - (uint)(byte)local_28[3]);
          iVar4 = abs((int)(short)local_3c - (uint)(byte)local_28[3]);
          sVar6 = (short)(iVar4 % 0xc);
          bVar5 = (byte)(iVar3 / 0xc);
          if ((int)((int)(short)local_3c - (uint)(byte)local_28[3]) < 0) {
            *(undefined4 *)(&DAT_100129d6 + local_34 * 0x4a) = (&DAT_100119b8)[0xc - sVar6];
            *(int *)(&DAT_100129d6 + local_34 * 0x4a) =
                 *(int *)(&DAT_100129d6 + local_34 * 0x4a) >> (bVar5 + 1 & 0x1f);
          }
          else {
            *(undefined4 *)(&DAT_100129d6 + local_34 * 0x4a) = (&DAT_100119b8)[sVar6];
            *(int *)(&DAT_100129d6 + local_34 * 0x4a) =
                 *(int *)(&DAT_100129d6 + local_34 * 0x4a) << (bVar5 & 0x1f);
          }
          *(undefined4 *)(&DAT_100129a4 + local_34 * 0x4a) = 1;
        }
        puVar2 = &DAT_100129a0 + local_34 * 0x4a;
      }
    }
  }
  return puVar2;
}

/* 1000bbc1  FUN_1000bbc1  (analyzer) */
void FUN_1000bbc1(void)

{
  int local_8;
  
  if ((DAT_10012f08 != 0) && (DAT_10012f50 == 0)) {
    DAT_10012f50 = 1;
    if (DAT_10012ed4 == 1) {
      if (DAT_10012f04 != 0) {
        FUN_1000bcc5();
        FUN_1000d15b();
      }
      local_8 = 0;
      while ((local_8 < 2 &&
             ((*(short *)((&DAT_10012e90)[local_8] + 0xc) == 0 ||
              (*(short *)((&DAT_10012e90)[local_8] + 0xc) == 3))))) {
        local_8 = local_8 + 1;
      }
      if (local_8 < 2) {
        DAT_10011a14 = 0x32;
      }
      else {
        DAT_10011a14 = DAT_10011a14 + -1;
      }
      if (DAT_10011a14 == 0) {
        FUN_1000ac5d();
      }
    }
    else if ((DAT_10012ed4 == 2) && (DAT_10012f04 != 0)) {
      FUN_1000d2ae();
      FUN_1000d58b();
    }
    DAT_10012f50 = 0;
  }
  return;
}

/* 1000bcc5  FUN_1000bcc5  (analyzer) */
void FUN_1000bcc5(void)

{
  short *psVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  char *pcVar5;
  ushort uVar6;
  short sVar7;
  uint uVar8;
  uint uVar9;
  int local_130;
  short local_128;
  short local_124;
  char local_118;
  char *local_114;
  char *local_110;
  short *local_108;
  short local_f8;
  short local_f4;
  char *local_e8;
  char *local_e4;
  short *local_d8;
  short local_cc;
  short local_c8;
  char local_bc;
  uint local_b8;
  uint local_b4;
  short *local_ac;
  short local_9c;
  short local_98;
  short *local_8c;
  short *local_88;
  short *local_7c;
  short *local_6c;
  short local_64;
  short local_60;
  uint local_5c;
  short local_58;
  uint local_54;
  int aiStack_4c [16];
  int local_c;
  int local_8;
  
  if (DAT_10012f54 == 0) {
    DAT_10012f54 = 1;
    if (*(short *)((&DAT_10012e90)[DAT_10012ef4] + 0xc) == 3) {
      waveOutUnprepareHeader(DAT_10012efc,(LPWAVEHDR)(&DAT_10012e90)[DAT_10012ef4],0x20);
      *(uint *)((&DAT_10012e90)[DAT_10012ef4] + 0xc) =
           *(uint *)((&DAT_10012e90)[DAT_10012ef4] + 0xc) & 0xffff0000;
    }
    else if (*(short *)((&DAT_10012e90)[DAT_10012ef4] + 0xc) != 0) {
      DAT_10012f54 = 0;
      return;
    }
    sVar7 = 0x10;
    local_c = 0;
    local_60 = 0;
    for (local_58 = 0; local_58 < 0x10; local_58 = local_58 + 1) {
      if (*(int *)(&DAT_100129a4 + local_58 * 0x4a) != 0) {
        if (sVar7 < local_58) {
        }
        else {
          sVar7 = local_58;
        }
        if (local_58 < local_c) {
          local_130 = local_c;
        }
        else {
          local_130 = (int)local_58;
        }
        local_c = local_130;
        local_60 = local_60 + 1;
      }
    }
    if (0 < local_60) {
      if (DAT_10012f20 == 0) {
        memset((void *)(&DAT_10012ec8)[DAT_10012ef4],0x80,0x4000);
      }
      else {
        memset((void *)(&DAT_10012ec8)[DAT_10012ef4],0,0x4000);
      }
      local_8 = 0;
      for (local_64 = 0; local_64 < 0x10; local_64 = local_64 + 1) {
        aiStack_4c[local_64] = 0;
      }
      for (local_64 = sVar7; local_64 <= local_c; local_64 = local_64 + 1) {
        local_6c = (short *)(&DAT_10012ec8)[DAT_10012ef4];
        local_58 = local_64;
        while (((*(int *)(&DAT_100129a4 + local_58 * 0x4a) != 0 &&
                (*(int *)(&DAT_100129b0 + local_58 * 0x4a) == 0)) && (aiStack_4c[local_58] == 0))) {
          aiStack_4c[local_58] = 1;
          if (*(int *)(&DAT_100129b8 + local_58 * 0x4a) == 1) {
            if (DAT_10012f20 == 0) {
              local_ac = local_6c;
              uVar8 = *(uint *)(&DAT_100129d2 + local_58 * 0x4a);
              local_b8 = *(uint *)(&DAT_100129ce + local_58 * 0x4a);
              local_b4 = *(uint *)(&DAT_100129ca + local_58 * 0x4a);
              iVar2 = *(int *)(&DAT_100129da + local_58 * 0x4a);
              iVar3 = *(int *)(&DAT_100129de + local_58 * 0x4a);
              iVar4 = *(int *)(&DAT_100129d6 + local_58 * 0x4a);
              local_54 = (int)local_6c - (&DAT_10012ec8)[DAT_10012ef4];
              local_5c = 0;
              if (DAT_10012f1c == 0) {
                while( true ) {
                  if (0x3fff < local_54) goto LAB_1000c746;
                  if (uVar8 <= local_b8) break;
                  uVar9 = local_5c >> 0xd & 0xf;
                  local_bc = *(char *)(local_b8 + 1);
                  if (uVar9 != 0) {
                    local_bc = (char)((int)((int)local_bc * (0x10 - uVar9) +
                                           (int)*(char *)(local_b8 + 3) * uVar9) >> 4);
                  }
                  *(char *)local_ac = (char)*local_ac + (char)(local_bc * iVar2 >> 9);
                  local_ac = (short *)((int)local_ac + 1);
                  local_54 = local_54 + 1;
                  local_5c = local_5c + iVar4;
                  local_b8 = local_b4 + (local_5c >> 0xf & 0xfffffffe);
                  if ((uVar8 <= local_b8) && (*(int *)(&DAT_100129a8 + local_58 * 0x4a) != 0)) {
                    local_b8 = *(int *)(&DAT_100129c6 + local_58 * 0x4a) + 0xc;
                    local_5c = 0;
                    local_b4 = local_b8;
                  }
                }
                *(undefined4 *)(&DAT_100129a4 + local_58 * 0x4a) = 0;
                *(int *)(&DAT_100129e2 + local_58 * 0x4a) = (int)DAT_10012ef4;
                if (local_8 < (int)local_ac - (&DAT_10012ec8)[DAT_10012ef4]) {
                  local_8 = (int)local_ac - (&DAT_10012ec8)[DAT_10012ef4];
                }
                if ((*(int *)(&DAT_100129b4 + local_58 * 0x4a) != 0) &&
                   (*(int *)(&DAT_100129a0 +
                            (*(uint *)(&DAT_100129b4 + local_58 * 0x4a) & 0xf) * 0x4a) ==
                    *(int *)(&DAT_100129b4 + local_58 * 0x4a))) {
                  uVar8 = *(uint *)(&DAT_100129b4 + local_58 * 0x4a);
                  *(undefined4 *)(&DAT_100129b0 + (uVar8 & 0xf) * 0x4a) = 0;
                  local_6c = local_ac;
                  local_cc = (short)(uVar8 & 0xf);
                  local_58 = local_cc;
                }
              }
              else {
LAB_1000c2d4:
                if (0x3fff < local_54) {
                  *(uint *)(&DAT_100129ce + local_58 * 0x4a) = local_b8;
                  if (local_8 < (int)local_ac - (&DAT_10012ec8)[DAT_10012ef4]) {
                    local_8 = (int)local_ac - (&DAT_10012ec8)[DAT_10012ef4];
                  }
LAB_1000c746:
                  *(uint *)(&DAT_100129ce + local_58 * 0x4a) = local_b8;
                  if (local_8 < (int)local_ac - (&DAT_10012ec8)[DAT_10012ef4]) {
                    local_8 = (int)local_ac - (&DAT_10012ec8)[DAT_10012ef4];
                  }
                  break;
                }
                if (local_b8 < uVar8) goto LAB_1000c3c2;
                *(undefined4 *)(&DAT_100129a4 + local_58 * 0x4a) = 0;
                *(int *)(&DAT_100129e2 + local_58 * 0x4a) = (int)DAT_10012ef4;
                if (local_8 < (int)local_ac - (&DAT_10012ec8)[DAT_10012ef4]) {
                  local_8 = (int)local_ac - (&DAT_10012ec8)[DAT_10012ef4];
                }
                if ((*(int *)(&DAT_100129b4 + local_58 * 0x4a) != 0) &&
                   (*(int *)(&DAT_100129a0 +
                            (*(uint *)(&DAT_100129b4 + local_58 * 0x4a) & 0xf) * 0x4a) ==
                    *(int *)(&DAT_100129b4 + local_58 * 0x4a))) {
                  uVar8 = *(uint *)(&DAT_100129b4 + local_58 * 0x4a);
                  *(undefined4 *)(&DAT_100129b0 + (uVar8 & 0xf) * 0x4a) = 0;
                  local_6c = local_ac;
                  local_c8 = (short)(uVar8 & 0xf);
                  local_58 = local_c8;
                }
              }
            }
            else {
              local_7c = local_6c;
              psVar1 = *(short **)(&DAT_100129d2 + local_58 * 0x4a);
              local_8c = *(short **)(&DAT_100129ce + local_58 * 0x4a);
              local_88 = *(short **)(&DAT_100129ca + local_58 * 0x4a);
              iVar2 = *(int *)(&DAT_100129da + local_58 * 0x4a);
              iVar3 = *(int *)(&DAT_100129de + local_58 * 0x4a);
              iVar4 = *(int *)(&DAT_100129d6 + local_58 * 0x4a);
              local_54 = (int)local_6c - (&DAT_10012ec8)[DAT_10012ef4];
              local_5c = 0;
              while( true ) {
                if (0x3fff < local_54) {
                  *(short **)(&DAT_100129ce + local_58 * 0x4a) = local_8c;
                  if (local_8 < (int)local_7c - (&DAT_10012ec8)[DAT_10012ef4]) {
                    local_8 = (int)local_7c - (&DAT_10012ec8)[DAT_10012ef4];
                  }
                  goto LAB_1000beb3;
                }
                if (psVar1 <= local_8c) break;
                uVar8 = local_5c >> 0xc & 0xf;
                local_98 = *local_8c;
                if (uVar8 != 0) {
                  local_98 = (short)((int)((int)local_98 * (0x10 - uVar8) + (int)local_8c[1] * uVar8
                                          ) >> 4);
                }
                *local_7c = *local_7c + (short)(local_98 * iVar2 >> 9);
                local_7c[1] = local_7c[1] + (short)(local_98 * iVar3 >> 9);
                local_7c = local_7c + 2;
                local_54 = local_54 + 4;
                local_5c = local_5c + iVar4;
                local_8c = (short *)((int)local_88 + (local_5c >> 0xf & 0xfffffffe));
                if ((psVar1 <= local_8c) && (*(int *)(&DAT_100129a8 + local_58 * 0x4a) != 0)) {
                  local_8c = (short *)(*(int *)(&DAT_100129c6 + local_58 * 0x4a) + 0xc);
                  local_5c = 0;
                  local_88 = local_8c;
                }
              }
              *(undefined4 *)(&DAT_100129a4 + local_58 * 0x4a) = 0;
              *(int *)(&DAT_100129e2 + local_58 * 0x4a) = (int)DAT_10012ef4;
              if (local_8 < (int)local_7c - (&DAT_10012ec8)[DAT_10012ef4]) {
                local_8 = (int)local_7c - (&DAT_10012ec8)[DAT_10012ef4];
              }
              if ((*(int *)(&DAT_100129b4 + local_58 * 0x4a) != 0) &&
                 (*(int *)(&DAT_100129a0 + (*(uint *)(&DAT_100129b4 + local_58 * 0x4a) & 0xf) * 0x4a
                          ) == *(int *)(&DAT_100129b4 + local_58 * 0x4a))) {
                uVar8 = *(uint *)(&DAT_100129b4 + local_58 * 0x4a);
                *(undefined4 *)(&DAT_100129b0 + (uVar8 & 0xf) * 0x4a) = 0;
                local_6c = local_7c;
                local_9c = (short)(uVar8 & 0xf);
                local_58 = local_9c;
              }
            }
          }
          else {
            if (*(int *)(&DAT_100129b8 + local_58 * 0x4a) != 0) break;
            if (DAT_10012f20 == 0) {
              local_108 = local_6c;
              pcVar5 = *(char **)(&DAT_100129d2 + local_58 * 0x4a);
              local_114 = *(char **)(&DAT_100129ce + local_58 * 0x4a);
              local_110 = *(char **)(&DAT_100129ca + local_58 * 0x4a);
              iVar2 = *(int *)(&DAT_100129da + local_58 * 0x4a);
              iVar3 = *(int *)(&DAT_100129de + local_58 * 0x4a);
              iVar4 = *(int *)(&DAT_100129d6 + local_58 * 0x4a);
              local_54 = (int)local_6c - (&DAT_10012ec8)[DAT_10012ef4];
              if (DAT_10012f1c == 0) {
                while( true ) {
                  if (0x3fff < local_54) goto LAB_1000cfd0;
                  if (pcVar5 <= local_114) break;
                  uVar8 = local_5c >> 0xd & 0xf;
                  local_118 = *local_114;
                  if (uVar8 != 0) {
                    local_118 = (char)((int)((int)local_118 * (0x10 - uVar8) +
                                            (int)local_114[1] * uVar8) >> 4);
                  }
                  *(char *)local_108 = (char)*local_108 + (char)(local_118 * iVar2 >> 9);
                  local_108 = (short *)((int)local_108 + 1);
                  local_54 = local_54 + 1;
                  local_5c = local_5c + iVar4;
                  local_114 = local_110 + (local_5c >> 0x10);
                  if ((pcVar5 <= local_114) && (*(int *)(&DAT_100129a8 + local_58 * 0x4a) != 0)) {
                    local_114 = (char *)(*(int *)(&DAT_100129c6 + local_58 * 0x4a) + 0xc);
                    local_5c = 0;
                    local_110 = local_114;
                  }
                }
                *(undefined4 *)(&DAT_100129a4 + local_58 * 0x4a) = 0;
                *(int *)(&DAT_100129e2 + local_58 * 0x4a) = (int)DAT_10012ef4;
                if (local_8 < (int)local_108 - (&DAT_10012ec8)[DAT_10012ef4]) {
                  local_8 = (int)local_108 - (&DAT_10012ec8)[DAT_10012ef4];
                }
                if ((*(int *)(&DAT_100129b4 + local_58 * 0x4a) != 0) &&
                   (*(int *)(&DAT_100129a0 +
                            (*(uint *)(&DAT_100129b4 + local_58 * 0x4a) & 0xf) * 0x4a) ==
                    *(int *)(&DAT_100129b4 + local_58 * 0x4a))) {
                  uVar8 = *(uint *)(&DAT_100129b4 + local_58 * 0x4a);
                  *(undefined4 *)(&DAT_100129b0 + (uVar8 & 0xf) * 0x4a) = 0;
                  local_6c = local_108;
                  local_128 = (short)(uVar8 & 0xf);
                  local_58 = local_128;
                }
              }
              else {
LAB_1000cb64:
                if (0x3fff < local_54) {
                  *(char **)(&DAT_100129ce + local_58 * 0x4a) = local_114;
                  if (local_8 < (int)local_108 - (&DAT_10012ec8)[DAT_10012ef4]) {
                    local_8 = (int)local_108 - (&DAT_10012ec8)[DAT_10012ef4];
                  }
LAB_1000cfd0:
                  *(char **)(&DAT_100129ce + local_58 * 0x4a) = local_114;
                  if (local_8 < (int)local_108 - (&DAT_10012ec8)[DAT_10012ef4]) {
                    local_8 = (int)local_108 - (&DAT_10012ec8)[DAT_10012ef4];
                  }
                  break;
                }
                if (local_114 < pcVar5) goto LAB_1000cc52;
                *(undefined4 *)(&DAT_100129a4 + local_58 * 0x4a) = 0;
                *(int *)(&DAT_100129e2 + local_58 * 0x4a) = (int)DAT_10012ef4;
                if (local_8 < (int)local_108 - (&DAT_10012ec8)[DAT_10012ef4]) {
                  local_8 = (int)local_108 - (&DAT_10012ec8)[DAT_10012ef4];
                }
                if ((*(int *)(&DAT_100129b4 + local_58 * 0x4a) != 0) &&
                   (*(int *)(&DAT_100129a0 +
                            (*(uint *)(&DAT_100129b4 + local_58 * 0x4a) & 0xf) * 0x4a) ==
                    *(int *)(&DAT_100129b4 + local_58 * 0x4a))) {
                  uVar8 = *(uint *)(&DAT_100129b4 + local_58 * 0x4a);
                  *(undefined4 *)(&DAT_100129b0 + (uVar8 & 0xf) * 0x4a) = 0;
                  local_6c = local_108;
                  local_124 = (short)(uVar8 & 0xf);
                  local_58 = local_124;
                }
              }
            }
            else {
              local_d8 = local_6c;
              pcVar5 = *(char **)(&DAT_100129d2 + local_58 * 0x4a);
              local_e8 = *(char **)(&DAT_100129ce + local_58 * 0x4a);
              local_e4 = *(char **)(&DAT_100129ca + local_58 * 0x4a);
              iVar2 = *(int *)(&DAT_100129da + local_58 * 0x4a);
              iVar3 = *(int *)(&DAT_100129de + local_58 * 0x4a);
              iVar4 = *(int *)(&DAT_100129d6 + local_58 * 0x4a);
              local_54 = (int)local_6c - (&DAT_10012ec8)[DAT_10012ef4];
              local_5c = 0;
              while( true ) {
                if (0x3fff < local_54) {
                  *(char **)(&DAT_100129ce + local_58 * 0x4a) = local_e8;
                  if (local_8 < (int)local_d8 - (&DAT_10012ec8)[DAT_10012ef4]) {
                    local_8 = (int)local_d8 - (&DAT_10012ec8)[DAT_10012ef4];
                  }
                  goto LAB_1000beb3;
                }
                if (pcVar5 <= local_e8) break;
                uVar8 = local_5c >> 0xd & 0xf;
                local_f4 = (short)*local_e8 << 8;
                if (uVar8 != 0) {
                  local_f4 = (short)((int)((int)local_f4 * (0x10 - uVar8) +
                                          (int)(short)((short)local_e8[1] << 8) * uVar8) >> 4);
                }
                *local_d8 = *local_d8 + (short)(local_f4 * iVar2 >> 9);
                local_d8[1] = local_d8[1] + (short)(local_f4 * iVar3 >> 9);
                local_d8 = local_d8 + 2;
                local_54 = local_54 + 4;
                local_5c = local_5c + iVar4;
                local_e8 = local_e4 + (local_5c >> 0x10);
                if ((pcVar5 <= local_e8) && (*(int *)(&DAT_100129a8 + local_58 * 0x4a) != 0)) {
                  local_e8 = (char *)(*(int *)(&DAT_100129c6 + local_58 * 0x4a) + 0xc);
                  local_5c = 0;
                  local_e4 = local_e8;
                }
              }
              *(undefined4 *)(&DAT_100129a4 + local_58 * 0x4a) = 0;
              *(int *)(&DAT_100129e2 + local_58 * 0x4a) = (int)DAT_10012ef4;
              if (local_8 < (int)local_d8 - (&DAT_10012ec8)[DAT_10012ef4]) {
                local_8 = (int)local_d8 - (&DAT_10012ec8)[DAT_10012ef4];
              }
              if ((*(int *)(&DAT_100129b4 + local_58 * 0x4a) != 0) &&
                 (*(int *)(&DAT_100129a0 + (*(uint *)(&DAT_100129b4 + local_58 * 0x4a) & 0xf) * 0x4a
                          ) == *(int *)(&DAT_100129b4 + local_58 * 0x4a))) {
                uVar8 = *(uint *)(&DAT_100129b4 + local_58 * 0x4a);
                *(undefined4 *)(&DAT_100129b0 + (uVar8 & 0xf) * 0x4a) = 0;
                local_6c = local_d8;
                local_f8 = (short)(uVar8 & 0xf);
                local_58 = local_f8;
              }
            }
          }
        }
LAB_1000beb3:
      }
      for (local_58 = sVar7; local_58 <= local_c; local_58 = local_58 + 1) {
        if (*(int *)(&DAT_100129a4 + local_58 * 0x4a) == 0) {
          *(undefined4 *)(&DAT_100129ca + local_58 * 0x4a) =
               *(undefined4 *)(&DAT_100129d2 + local_58 * 0x4a);
        }
        else {
          *(undefined4 *)(&DAT_100129ca + local_58 * 0x4a) =
               *(undefined4 *)(&DAT_100129ce + local_58 * 0x4a);
        }
      }
      *(undefined4 *)(&DAT_10012e90)[DAT_10012ef4] = (&DAT_10012ec8)[DAT_10012ef4];
      if (local_8 < 0x1000) {
        local_8 = 0x1000;
      }
      *(uint *)((&DAT_10012e90)[DAT_10012ef4] + 4) = local_8 + 3U & 0xfffffffc;
      *(undefined4 *)((&DAT_10012e90)[DAT_10012ef4] + 0x14) = 0;
      *(undefined4 *)((&DAT_10012e90)[DAT_10012ef4] + 0x10) = 0;
      *(uint *)((&DAT_10012e90)[DAT_10012ef4] + 0xc) =
           *(uint *)((&DAT_10012e90)[DAT_10012ef4] + 0xc) & 0xffff0000 | 1;
      uVar6 = (ushort)(DAT_10012ef4 + 1 >> 0x1f);
      DAT_10012ef4 = (((ushort)(DAT_10012ef4 + 1) ^ uVar6) - uVar6 & 1 ^ uVar6) - uVar6;
    }
    DAT_10012f54 = 0;
  }
  return;
LAB_1000cc52:
  uVar8 = local_5c >> 0xd & 0xf;
  local_118 = *local_114;
  if (uVar8 != 0) {
    local_118 = (char)((int)((int)local_118 * (0x10 - uVar8) + (int)local_114[1] * uVar8) >> 4);
  }
  *(char *)local_108 = (char)*local_108 + (char)(local_118 * iVar2 >> 9);
  *(char *)((int)local_108 + 1) = *(char *)((int)local_108 + 1) + (char)(local_118 * iVar3 >> 9);
  local_108 = local_108 + 1;
  local_54 = local_54 + 2;
  local_5c = local_5c + iVar4;
  local_114 = local_110 + (local_5c >> 0x10 & 0xfffe);
  if ((pcVar5 <= local_114) && (*(int *)(&DAT_100129a8 + local_58 * 0x4a) != 0)) {
    local_114 = (char *)(*(int *)(&DAT_100129c6 + local_58 * 0x4a) + 0xc);
    local_5c = 0;
    local_110 = local_114;
  }
  goto LAB_1000cb64;
LAB_1000c3c2:
  uVar9 = local_5c >> 0xd & 0xf;
  local_bc = *(char *)(local_b8 + 1);
  if (uVar9 != 0) {
    local_bc = (char)((int)((int)local_bc * (0x10 - uVar9) + (int)*(char *)(local_b8 + 3) * uVar9)
                     >> 4);
  }
  *(char *)local_ac = (char)*local_ac + (char)(local_bc * iVar2 >> 9);
  *(char *)((int)local_ac + 1) = *(char *)((int)local_ac + 1) + (char)(local_bc * iVar3 >> 9);
  local_ac = local_ac + 1;
  local_54 = local_54 + 2;
  local_5c = local_5c + iVar4;
  local_b8 = local_b4 + (local_5c >> 0xf & 0xfffffffe);
  if ((uVar8 <= local_b8) && (*(int *)(&DAT_100129a8 + local_58 * 0x4a) != 0)) {
    local_b8 = *(int *)(&DAT_100129c6 + local_58 * 0x4a) + 0xc;
    local_5c = 0;
    local_b4 = local_b8;
  }
  goto LAB_1000c2d4;
}

/* 1000d15b  FUN_1000d15b  (analyzer) */
void FUN_1000d15b(void)

{
  ushort uVar1;
  MMRESULT MVar2;
  
  if (DAT_10012f58 == 0) {
    DAT_10012f58 = 1;
    while (*(short *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) == 1) {
      *(uint *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) =
           *(uint *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) & 0xffff0000 | 2;
      MVar2 = waveOutPrepareHeader(DAT_10012efc,(LPWAVEHDR)(&DAT_10012e90)[DAT_10012ef0],0x20);
      if ((MVar2 & 0xffff) == 0) {
        MVar2 = waveOutWrite(DAT_10012efc,(LPWAVEHDR)(&DAT_10012e90)[DAT_10012ef0],0x20);
        if ((MVar2 & 0xffff) == 0) {
          uVar1 = (ushort)(DAT_10012ef0 + 1 >> 0x1f);
          DAT_10012ef0 = (((ushort)(DAT_10012ef0 + 1) ^ uVar1) - uVar1 & 1 ^ uVar1) - uVar1;
        }
        else {
          waveOutUnprepareHeader(DAT_10012efc,(LPWAVEHDR)(&DAT_10012e90)[DAT_10012ef0],0x20);
          *(uint *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) =
               *(uint *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) & 0xffff0000 | 3;
        }
      }
    }
    DAT_10012f58 = 0;
  }
  return;
}

/* 1000d2ae  FUN_1000d2ae  (analyzer) */
void FUN_1000d2ae(void)

{
  ushort uVar1;
  char *local_34;
  char *local_30;
  undefined2 *local_2c;
  undefined1 *local_28;
  int local_24;
  char *local_20;
  short *local_1c;
  undefined2 *local_18;
  undefined2 *local_14;
  int local_10;
  int local_c;
  int local_8;
  
  if (DAT_10012f5c == 0) {
    while (*(short *)((&DAT_10012e90)[DAT_10012ef4] + 0xc) == 3) {
      local_c = *(int *)((&DAT_10012e90)[DAT_10012ef4] + 8);
      if (DAT_10012ee4 - DAT_10012edc < local_c) {
        local_c = DAT_10012ee4 - DAT_10012edc;
      }
      if (DAT_10012ed8 == 0) {
        local_24 = 1;
        if (DAT_10012f1c != 0) {
          local_24 = 2;
        }
        if (DAT_10012f20 == 0) {
          local_34 = *(char **)(&DAT_10012e90)[DAT_10012ef4];
          local_30 = (char *)(DAT_10012ee8 + DAT_10012edc / local_24);
          for (local_8 = 0; local_8 < local_c; local_8 = local_8 + local_24) {
            *local_30 = *local_34 + -0x80;
            local_30 = local_30 + 1;
            local_34 = local_34 + local_24;
          }
        }
        else {
          local_2c = *(undefined2 **)(&DAT_10012e90)[DAT_10012ef4];
          local_28 = (undefined1 *)(DAT_10012ee8 + DAT_10012edc / (local_24 << 1));
          for (local_8 = 0; local_8 < local_c; local_8 = local_8 + local_24 * 2) {
            *local_28 = (char)((ushort)*local_2c >> 8);
            local_28 = local_28 + 1;
            local_2c = local_2c + local_24;
          }
        }
      }
      else {
        local_10 = 1;
        if (DAT_10012f1c != 0) {
          local_10 = 2;
        }
        if (DAT_10012f20 == 0) {
          local_20 = *(char **)(&DAT_10012e90)[DAT_10012ef4];
          local_1c = (short *)(DAT_10012ee8 + (DAT_10012edc << 1) / local_10);
          for (local_8 = 0; local_8 < local_c; local_8 = local_8 + local_10) {
            *local_1c = (*local_20 + 0x80) * 0x100;
            local_1c = local_1c + 1;
            local_20 = local_20 + local_10;
          }
        }
        else {
          local_18 = *(undefined2 **)(&DAT_10012e90)[DAT_10012ef4];
          local_14 = (undefined2 *)(DAT_10012ee8 + DAT_10012edc / local_10);
          for (local_8 = 0; local_8 < local_c; local_8 = local_8 + local_10 * 2) {
            *local_14 = *local_18;
            local_14 = local_14 + 1;
            local_18 = local_18 + local_10;
          }
        }
      }
      DAT_10012edc = DAT_10012edc + local_c;
      *(uint *)((&DAT_10012e90)[DAT_10012ef4] + 0xc) =
           *(uint *)((&DAT_10012e90)[DAT_10012ef4] + 0xc) & 0xffff0000;
      uVar1 = (ushort)(DAT_10012ef4 + 1 >> 0x1f);
      DAT_10012ef4 = (((ushort)(DAT_10012ef4 + 1) ^ uVar1) - uVar1 & 1 ^ uVar1) - uVar1;
    }
    DAT_10012f5c = 0;
  }
  return;
}

/* 1000d58b  FUN_1000d58b  (analyzer) */
void FUN_1000d58b(void)

{
  ushort uVar1;
  MMRESULT MVar2;
  
  if (DAT_10012f60 == 0) {
    DAT_10012f60 = 1;
    if (DAT_10012ee4 <= DAT_10012edc) {
      FUN_1000adc8();
    }
    while( true ) {
      do {
        if (((DAT_10012ee4 <= DAT_10012ee0) ||
            (*(short *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) == 2)) ||
           (*(short *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) == 3)) goto LAB_1000d775;
        *(undefined4 *)(&DAT_10012e90)[DAT_10012ef0] = (&DAT_10012ec8)[DAT_10012ef0];
        *(undefined4 *)((&DAT_10012e90)[DAT_10012ef0] + 4) = 0x4000;
        *(undefined4 *)((&DAT_10012e90)[DAT_10012ef0] + 0x10) = 0;
        MVar2 = waveInPrepareHeader(DAT_10012f00,(LPWAVEHDR)(&DAT_10012e90)[DAT_10012ef0],0x20);
      } while ((MVar2 & 0xffff) != 0);
      MVar2 = waveInAddBuffer(DAT_10012f00,(LPWAVEHDR)(&DAT_10012e90)[DAT_10012ef0],0x20);
      if ((MVar2 & 0xffff) != 0) break;
      *(uint *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) =
           *(uint *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) & 0xffff0000 | 2;
      DAT_10012ee0 = DAT_10012ee0 + *(int *)((&DAT_10012e90)[DAT_10012ef0] + 4);
      uVar1 = (ushort)(DAT_10012ef0 + 1 >> 0x1f);
      DAT_10012ef0 = (((ushort)(DAT_10012ef0 + 1) ^ uVar1) - uVar1 & 1 ^ uVar1) - uVar1;
    }
    waveInUnprepareHeader(DAT_10012f00,(LPWAVEHDR)(&DAT_10012e90)[DAT_10012ef0],0x20);
    *(uint *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) =
         *(uint *)((&DAT_10012e90)[DAT_10012ef0] + 0xc) & 0xffff0000;
LAB_1000d775:
    DAT_10012f60 = 0;
  }
  return;
}

/* 1000d783  FUN_1000d783  (analyzer) */
void FUN_1000d783(undefined4 param_1,int param_2)

{
  ushort uVar1;
  
  if ((param_2 == 0x3bd) && (DAT_10012efc != 0)) {
    *(uint *)((&DAT_10012e90)[DAT_10012ef8] + 0xc) =
         *(uint *)((&DAT_10012e90)[DAT_10012ef8] + 0xc) & 0xffff0000 | 3;
    uVar1 = (ushort)(DAT_10012ef8 + 1 >> 0x1f);
    DAT_10012ef8 = (((ushort)(DAT_10012ef8 + 1) ^ uVar1) - uVar1 & 1 ^ uVar1) - uVar1;
  }
  return;
}

/* 1000d7f7  FUN_1000d7f7  (analyzer) */
void FUN_1000d7f7(undefined4 param_1,int param_2)

{
  ushort uVar1;
  
  if ((param_2 == 0x3c0) && (DAT_10012f00 != 0)) {
    *(uint *)((&DAT_10012e90)[DAT_10012ef8] + 0xc) =
         *(uint *)((&DAT_10012e90)[DAT_10012ef8] + 0xc) & 0xffff0000 | 3;
    uVar1 = (ushort)(DAT_10012ef8 + 1 >> 0x1f);
    DAT_10012ef8 = (((ushort)(DAT_10012ef8 + 1) ^ uVar1) - uVar1 & 1 ^ uVar1) - uVar1;
  }
  return;
}

/* 1000d86b  FUN_1000d86b  (analyzer) */
void FUN_1000d86b(void)

{
  ushort uVar1;
  bool bVar2;
  bool bVar3;
  int local_c;
  
  bVar2 = false;
  bVar3 = false;
  if (DAT_10012f08 != 0) {
    if (DAT_10012ed4 == 1) {
      for (local_c = 0; local_c < 0x10; local_c = local_c + 1) {
        if (*(int *)(&DAT_100129a4 + local_c * 0x4a) != 0) {
          bVar2 = true;
          if (*(int *)(&DAT_100129ac + local_c * 0x4a) == 0) {
            *(undefined4 *)(&DAT_100129a4 + local_c * 0x4a) = 0;
          }
          else {
            bVar3 = true;
          }
        }
      }
      if (((DAT_10012efc != (HWAVEOUT)0x0) && (bVar2)) && (!bVar3)) {
        waveOutReset(DAT_10012efc);
        for (local_c = 0; local_c < 2; local_c = local_c + 1) {
          uVar1 = *(ushort *)((&DAT_10012e90)[local_c] + 0xc);
          if (((uVar1 != 0) && (uVar1 != 0)) && (uVar1 < 4)) {
            waveOutUnprepareHeader(DAT_10012efc,(LPWAVEHDR)(&DAT_10012e90)[local_c],0x20);
            *(uint *)((&DAT_10012e90)[local_c] + 0xc) =
                 *(uint *)((&DAT_10012e90)[local_c] + 0xc) & 0xffff0000;
          }
        }
      }
    }
    else if (DAT_10012ed4 == 2) {
      DAT_10012ee4 = DAT_10012edc;
      FUN_1000adc8();
    }
  }
  return;
}

/* 1000d9cc  FUN_1000d9cc  (analyzer) */
undefined * __cdecl FUN_1000d9cc(short *param_1)

{
  undefined *puVar1;
  MMRESULT MVar2;
  int local_c;
  
  if (DAT_10012f08 == 0) {
    puVar1 = (undefined *)0x0;
  }
  else if (param_1 == (short *)0x0) {
    puVar1 = (undefined *)0x0;
  }
  else if ((*(int *)(param_1 + 3) == 0) || (*(int *)(param_1 + 1) == 0)) {
    puVar1 = (undefined *)0x0;
  }
  else {
    for (local_c = 0; local_c < 2; local_c = local_c + 1) {
      if ((*(short *)((&DAT_10012e90)[local_c] + 0xc) != 0) &&
         (*(short *)((&DAT_10012e90)[local_c] + 0xc) != 3)) {
        return (undefined *)0x0;
      }
    }
    FUN_1000ac5d();
    MVar2 = FUN_1000acfd();
    if (MVar2 == 0) {
      DAT_10012ed8 = (uint)(*param_1 == 1);
      DAT_10012ee8 = *(undefined4 *)(param_1 + 3);
      DAT_10012edc = 0;
      DAT_10012ee0 = 0;
      DAT_10012ee4 = *(int *)(param_1 + 1);
      if (DAT_10012f20 != 0) {
        DAT_10012ee4 = DAT_10012ee4 << 1;
      }
      if (DAT_10012f1c != 0) {
        DAT_10012ee4 = DAT_10012ee4 << 1;
      }
      FUN_1000bbc1();
      waveInStart(DAT_10012f00);
      puVar1 = &DAT_10011a18;
    }
    else {
      puVar1 = (undefined *)0x0;
    }
  }
  return puVar1;
}

/* 1000daf5  FUN_1000daf5  (analyzer) */
undefined4 * __cdecl FUN_1000daf5(uint *param_1)

{
  ushort uVar1;
  undefined4 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  byte bVar6;
  uint uVar7;
  int iVar8;
  int local_14;
  int local_10;
  int local_c;
  
  DAT_10012ea8 = 0;
  if (DAT_10012f08 == 0) {
    puVar2 = (undefined4 *)0x0;
  }
  else if (param_1 == (uint *)0x0) {
    puVar2 = (undefined4 *)0x0;
  }
  else if (DAT_10012ed4 == 2) {
    if (*param_1 == 0x7fff) {
      DAT_10012ea8 = DAT_10012ee4 - DAT_10012edc;
      if (DAT_10012f1c != 0) {
        DAT_10012ea8 = DAT_10012ea8 / 2;
      }
      if (DAT_10012f20 != 0) {
        DAT_10012ea8 = DAT_10012ea8 / 2;
      }
    }
    puVar2 = &DAT_10012ea8;
  }
  else {
    uVar7 = *param_1 & 0xff;
    if (((uVar7 < 0x10) && (*(uint *)(&DAT_100129a0 + uVar7 * 0x4a) == *param_1)) &&
       (DAT_10012e90 != 0)) {
      if ((param_1[1] & 0x8000) == 0) {
        if ((param_1[1] & 0xff) == 2) {
          if (*(int *)(&DAT_100129a4 + uVar7 * 0x4a) != 0) {
            local_c = *(int *)((int)param_1 + 6);
            local_10 = *(int *)(&DAT_100129da + uVar7 * 0x4a);
            if (0x3f < local_c) {
              local_c = local_c + -0x80;
            }
            if (0x20 < local_c) {
              local_c = 0x40 - local_c;
            }
            if (local_c < -0x20) {
              local_c = -0x40 - local_c;
            }
            local_c = (local_c + 0x20) * 2;
            if (0x7f < local_c) {
              local_c = 0x7f;
            }
            *(undefined2 *)(&DAT_100129c0 + uVar7 * 0x4a) = (undefined2)local_c;
            if (local_10 < *(int *)(&DAT_100129de + uVar7 * 0x4a)) {
              local_10 = *(int *)(&DAT_100129de + uVar7 * 0x4a);
            }
            if (DAT_10012f1c == 0) {
              local_c = 0x40;
            }
            if (local_c < 0x40) {
              *(int *)(&DAT_100129da + uVar7 * 0x4a) = local_10;
              *(int *)(&DAT_100129de + uVar7 * 0x4a) =
                   (int)(local_10 * local_c + (local_10 * local_c >> 0x1f & 0x3fU)) >> 6;
            }
            else {
              *(int *)(&DAT_100129de + uVar7 * 0x4a) = local_10;
              local_10 = local_10 * (0x7f - local_c);
              *(int *)(&DAT_100129da + uVar7 * 0x4a) =
                   (int)(local_10 + (local_10 >> 0x1f & 0x3fU)) >> 6;
            }
            DAT_10012ea8 = 1;
          }
        }
        else if ((param_1[1] & 0xff) == 3) {
          if (*(int *)(&DAT_100129a4 + uVar7 * 0x4a) != 0) {
            iVar3 = *(int *)((int)param_1 + 6);
            local_14 = (int)*(short *)(&DAT_100129c0 + uVar7 * 0x4a);
            if (DAT_10012f1c == 0) {
              local_14 = 0x40;
            }
            if (local_14 < 0x40) {
              *(int *)(&DAT_100129da + uVar7 * 0x4a) = iVar3;
              *(int *)(&DAT_100129de + uVar7 * 0x4a) =
                   (int)(iVar3 * local_14 + (iVar3 * local_14 >> 0x1f & 0x3fU)) >> 6;
            }
            else {
              *(int *)(&DAT_100129de + uVar7 * 0x4a) = iVar3;
              iVar3 = iVar3 * (0x7f - local_14);
              *(int *)(&DAT_100129da + uVar7 * 0x4a) = (int)(iVar3 + (iVar3 >> 0x1f & 0x3fU)) >> 6;
            }
            DAT_10012ea8 = 1;
          }
        }
        else if ((param_1[1] & 0xff) == 1) {
          if (*(int *)(&DAT_100129a4 + uVar7 * 0x4a) != 0) {
            iVar8 = (int)(*(uint *)((int)param_1 + 6) & 0xff00) >> 8;
            uVar4 = *(uint *)((int)param_1 + 6) & 0xff;
            iVar3 = abs(uVar4 - (int)*(short *)(&DAT_100129bc + uVar7 * 0x4a));
            iVar5 = abs(uVar4 - (int)*(short *)(&DAT_100129bc + uVar7 * 0x4a));
            iVar5 = iVar5 % 0xc;
            bVar6 = (byte)(iVar3 / 0xc);
            if ((int)(uVar4 - (int)*(short *)(&DAT_100129bc + uVar7 * 0x4a)) < 0) {
              *(uint *)(&DAT_100129d6 + uVar7 * 0x4a) =
                   (uint)((100 - iVar8) * (&DAT_100119b8)[0xc - iVar5] +
                         iVar8 * *(int *)(&DAT_100119bc + (0xc - iVar5) * 4)) / 100;
              *(int *)(&DAT_100129d6 + uVar7 * 0x4a) =
                   *(int *)(&DAT_100129d6 + uVar7 * 0x4a) >> (bVar6 + 1 & 0x1f);
            }
            else {
              *(uint *)(&DAT_100129d6 + uVar7 * 0x4a) =
                   (uint)((100 - iVar8) * (&DAT_100119b8)[iVar5] +
                         iVar8 * *(int *)(&DAT_100119bc + iVar5 * 4)) / 100;
              *(int *)(&DAT_100129d6 + uVar7 * 0x4a) =
                   *(int *)(&DAT_100129d6 + uVar7 * 0x4a) << (bVar6 & 0x1f);
            }
            DAT_10012ea8 = 1;
          }
        }
        else if (((param_1[1] & 0xff) == 4) && (*(int *)(&DAT_100129a4 + uVar7 * 0x4a) != 0)) {
          *(uint *)(&DAT_100129a8 + uVar7 * 0x4a) = (uint)(*(int *)((int)param_1 + 6) != 0);
          DAT_10012ea8 = 1;
        }
      }
      else {
        if (*(int *)(&DAT_100129a4 + uVar7 * 0x4a) == 0) {
          uVar1 = *(ushort *)((&DAT_10012e90)[*(int *)(&DAT_100129e2 + uVar7 * 0x4a)] + 0xc);
          if ((uVar1 == 0) || ((1 < uVar1 && (uVar1 < 4)))) {
            DAT_10012ea8 = 0;
          }
          else {
            DAT_10012ea8 = *(int *)((&DAT_10012e90)[*(int *)(&DAT_100129e2 + uVar7 * 0x4a)] + 4);
          }
        }
        else {
          DAT_10012ea8 = *(int *)(&DAT_100129d2 + uVar7 * 0x4a) -
                         *(int *)(&DAT_100129ce + uVar7 * 0x4a);
        }
        if (*(int *)(&DAT_100129b8 + uVar7 * 0x4a) == 1) {
          DAT_10012ea8 = DAT_10012ea8 / 2;
        }
      }
      puVar2 = (undefined4 *)(-(uint)(DAT_10012ea8 != 0) & 0x10012ea8);
    }
    else {
      puVar2 = (undefined4 *)0x0;
    }
  }
  return puVar2;
}

/* 1000e063  FUN_1000e063  (analyzer) */
undefined4 __cdecl FUN_1000e063(int *param_1)

{
  int iVar1;
  void *pvVar2;
  size_t _Size;
  short local_8;
  
  iVar1 = param_1[1];
  _Size = ((uint)(*(int *)(iVar1 + 4) * *param_1) / 1000) *
          ((int)(uint)*(ushort *)(iVar1 + 0xe) >> 3);
  local_8 = 1;
  while( true ) {
    if (0xf < local_8) {
      return 0xffffffff;
    }
    if (*(int *)(&DAT_100129a4 + local_8 * 0x4a) == 0) break;
    local_8 = local_8 + 1;
  }
  pvVar2 = malloc(_Size + 0xd);
  memset((void *)((int)pvVar2 + 0xc),0,_Size);
  DAT_10012f0c = DAT_10012f0c + 0x100;
  *(uint *)(&DAT_100129a0 + local_8 * 0x4a) = (int)local_8 + (int)DAT_10012f0c & 0x7fff;
  *(undefined4 *)(&DAT_100129a8 + local_8 * 0x4a) = 1;
  *(undefined4 *)(&DAT_100129b0 + local_8 * 0x4a) = 1;
  *(undefined4 *)(&DAT_100129ac + local_8 * 0x4a) = 1;
  *(undefined4 *)(&DAT_100129b4 + local_8 * 0x4a) = 0;
  *(uint *)(&DAT_100129b8 + local_8 * 0x4a) = (uint)(*(short *)(iVar1 + 0xe) != 8);
  *(undefined2 *)(&DAT_100129be + local_8 * 0x4a) = 0;
  *(undefined2 *)(&DAT_100129c0 + local_8 * 0x4a) = 0x40;
  *(undefined2 *)(&DAT_100129c2 + local_8 * 0x4a) = 0x40;
  *(undefined2 *)(&DAT_100129bc + local_8 * 0x4a) = 0x40;
  *(undefined2 *)(&DAT_100129c4 + local_8 * 0x4a) = 0xffff;
  *(void **)(&DAT_100129c6 + local_8 * 0x4a) = pvVar2;
  *(int *)(&DAT_100129ca + local_8 * 0x4a) = (int)pvVar2 + 0xc;
  *(int *)(&DAT_100129ce + local_8 * 0x4a) = (int)pvVar2 + 0xc;
  *(size_t *)(&DAT_100129d2 + local_8 * 0x4a) = (int)pvVar2 + _Size + 0xb;
  *(undefined4 *)(&DAT_100129d6 + local_8 * 0x4a) = DAT_100119b8;
  *(undefined4 *)(&DAT_100129da + local_8 * 0x4a) = 0x7f;
  *(undefined4 *)(&DAT_100129de + local_8 * 0x4a) = 0x7f;
  *(undefined4 *)(&DAT_100129e2 + local_8 * 0x4a) = 0;
  *(int *)(&DAT_100129e6 + local_8 * 0x4a) = (int)pvVar2 + 0xc;
  if (*(int *)(iVar1 + 4) == 0x5622) {
    *(int *)(&DAT_100129d6 + local_8 * 0x4a) = *(int *)(&DAT_100129d6 + local_8 * 0x4a) << 1;
  }
  if (*(int *)(iVar1 + 4) == 0xac44) {
    *(int *)(&DAT_100129d6 + local_8 * 0x4a) = *(int *)(&DAT_100129d6 + local_8 * 0x4a) << 2;
  }
  if (*(short *)(iVar1 + 2) == 2) {
    *(int *)(&DAT_100129d6 + local_8 * 0x4a) = *(int *)(&DAT_100129d6 + local_8 * 0x4a) << 1;
  }
  *(undefined4 *)(&DAT_100129a4 + local_8 * 0x4a) = 1;
  return *(undefined4 *)(&DAT_100129a0 + local_8 * 0x4a);
}

/* 1000e339  FUN_1000e339  (analyzer) */
int __cdecl FUN_1000e339(uint *param_1)

{
  int iVar1;
  uint uVar2;
  
  uVar2 = *param_1 & 0xff;
  if (((uVar2 < 0x11) && (iVar1 = uVar2 * 0x4a, *(int *)(&DAT_100129ac + iVar1) != 0)) &&
     (*(uint *)(&DAT_100129a0 + uVar2 * 0x4a) == *param_1)) {
    if (param_1[1] != 0) {
      *(int *)(&DAT_100129ca + uVar2 * 0x4a) = *(int *)(&DAT_100129c6 + uVar2 * 0x4a) + 0xc;
      *(undefined4 *)(&DAT_100129ce + uVar2 * 0x4a) = *(undefined4 *)(&DAT_100129ca + uVar2 * 0x4a);
      iVar1 = uVar2 * 0x4a;
      *(undefined4 *)(&DAT_100129e6 + uVar2 * 0x4a) = *(undefined4 *)(&DAT_100129ce + iVar1);
    }
  }
  else {
    iVar1 = -1;
  }
  return iVar1;
}

/* 1000e3e8  FUN_1000e3e8  (analyzer) */
int __cdecl FUN_1000e3e8(uint param_1)

{
  int iVar1;
  uint uVar2;
  
  uVar2 = param_1 & 0xff;
  if (((uVar2 < 0x11) && (*(int *)(&DAT_100129ac + uVar2 * 0x4a) != 0)) &&
     (*(uint *)(&DAT_100129a0 + uVar2 * 0x4a) == param_1)) {
    if (*(uint *)(&DAT_100129e6 + uVar2 * 0x4a) < *(uint *)(&DAT_100129ce + uVar2 * 0x4a)) {
      iVar1 = *(int *)(&DAT_100129ce + uVar2 * 0x4a) - *(int *)(&DAT_100129e6 + uVar2 * 0x4a);
    }
    else {
      iVar1 = (*(int *)(&DAT_100129ce + uVar2 * 0x4a) +
              ((*(int *)(&DAT_100129d2 + uVar2 * 0x4a) + 1) - *(int *)(&DAT_100129e6 + uVar2 * 0x4a)
              )) - (*(int *)(&DAT_100129c6 + uVar2 * 0x4a) + 0xc);
    }
  }
  else {
    iVar1 = -1;
  }
  return iVar1;
}

/* 1000e4a3  FUN_1000e4a3  (analyzer) */
undefined4 __cdecl FUN_1000e4a3(uint param_1)

{
  undefined4 uVar1;
  uint uVar2;
  
  uVar2 = param_1 & 0xff;
  if (((uVar2 < 0x11) && (*(int *)(&DAT_100129ac + uVar2 * 0x4a) != 0)) &&
     (*(uint *)(&DAT_100129a0 + uVar2 * 0x4a) == param_1)) {
    if (DAT_10012ed4 == 0) {
      FUN_1000aa60();
    }
    *(undefined4 *)(&DAT_100129b0 + uVar2 * 0x4a) = 0;
    uVar1 = 1;
  }
  else {
    uVar1 = 0xffffffff;
  }
  return uVar1;
}

/* 1000e515  FUN_1000e515  (analyzer) */
void __cdecl FUN_1000e515(byte *param_1,int param_2)

{
  while (param_2 != 0) {
    *param_1 = *param_1 ^ 0x80;
    param_1 = param_1 + 1;
    param_2 = param_2 + -1;
  }
  return;
}

/* 1000e541  FUN_1000e541  (analyzer) */
uint __cdecl FUN_1000e541(uint *param_1)

{
  byte *_Src;
  uint uVar1;
  size_t local_2c;
  size_t local_28;
  uint local_18;
  uint local_10;
  
  uVar1 = *param_1 & 0xff;
  _Src = (byte *)param_1[1];
  local_10 = param_1[2];
  if (((uVar1 < 0x11) && (*(int *)(&DAT_100129ac + uVar1 * 0x4a) != 0)) &&
     (*(uint *)(&DAT_100129a0 + uVar1 * 0x4a) == *param_1)) {
    if (*(int *)(&DAT_100129b8 + uVar1 * 0x4a) == 0) {
      FUN_1000e515(_Src,local_10);
    }
    if (*(uint *)(&DAT_100129e6 + uVar1 * 0x4a) < *(uint *)(&DAT_100129ce + uVar1 * 0x4a)) {
      local_2c = *(int *)(&DAT_100129ce + uVar1 * 0x4a) - *(int *)(&DAT_100129e6 + uVar1 * 0x4a);
      if (local_10 <
          (uint)(*(int *)(&DAT_100129ce + uVar1 * 0x4a) - *(int *)(&DAT_100129e6 + uVar1 * 0x4a))) {
        local_2c = local_10;
      }
      memcpy(*(void **)(&DAT_100129e6 + uVar1 * 0x4a),_Src,local_2c);
      *(size_t *)(&DAT_100129e6 + uVar1 * 0x4a) = *(int *)(&DAT_100129e6 + uVar1 * 0x4a) + local_2c;
      local_18 = local_2c;
    }
    else {
      local_18 = (*(int *)(&DAT_100129d2 + uVar1 * 0x4a) + 1) -
                 *(int *)(&DAT_100129e6 + uVar1 * 0x4a);
      local_28 = *(int *)(&DAT_100129ce + uVar1 * 0x4a) -
                 (*(int *)(&DAT_100129c6 + uVar1 * 0x4a) + 0xc);
      if (local_10 < local_18) {
        memcpy(*(void **)(&DAT_100129e6 + uVar1 * 0x4a),_Src,local_10);
        *(uint *)(&DAT_100129e6 + uVar1 * 0x4a) = *(int *)(&DAT_100129e6 + uVar1 * 0x4a) + local_10;
        local_18 = local_10;
      }
      else {
        memcpy(*(void **)(&DAT_100129e6 + uVar1 * 0x4a),_Src,local_18);
        local_10 = local_10 - local_18;
        if (local_10 < local_28) {
          local_28 = local_10;
        }
        memcpy((void *)(*(int *)(&DAT_100129c6 + uVar1 * 0x4a) + 0xc),_Src,local_28);
        *(size_t *)(&DAT_100129e6 + uVar1 * 0x4a) =
             *(int *)(&DAT_100129c6 + uVar1 * 0x4a) + 0xc + local_28;
        local_18 = local_18 + local_28;
      }
    }
    if (*(int *)(&DAT_100129b8 + uVar1 * 0x4a) == 0) {
      FUN_1000e515(_Src,local_10);
    }
  }
  else {
    local_18 = 0xffffffff;
  }
  return local_18;
}

/* 1000e781  FUN_1000e781  (analyzer) */
undefined4 __cdecl FUN_1000e781(uint param_1)

{
  undefined4 uVar1;
  uint uVar2;
  
  uVar2 = param_1 & 0xff;
  if (((uVar2 < 0x11) && (*(int *)(&DAT_100129ac + uVar2 * 0x4a) != 0)) &&
     (*(uint *)(&DAT_100129a0 + uVar2 * 0x4a) == param_1)) {
    *(undefined4 *)(&DAT_100129b0 + uVar2 * 0x4a) = 1;
    uVar1 = 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

/* 1000e7e2  FUN_1000e7e2  (analyzer) */
undefined4 __cdecl FUN_1000e7e2(uint param_1)

{
  uint uVar1;
  
  uVar1 = param_1 & 0xff;
  if (((uVar1 < 0x11) && (*(int *)(&DAT_100129ac + uVar1 * 0x4a) != 0)) &&
     (*(uint *)(&DAT_100129a0 + uVar1 * 0x4a) == param_1)) {
    *(undefined4 *)(&DAT_100129a4 + uVar1 * 0x4a) = 0;
    free(*(void **)(&DAT_100129c6 + uVar1 * 0x4a));
    *(undefined4 *)(&DAT_100129a0 + uVar1 * 0x4a) = 0xffffffff;
    *(undefined4 *)(&DAT_100129c6 + uVar1 * 0x4a) = 0;
  }
  return 0;
}

/* 1000e880  FUN_1000e880  (analyzer) */
undefined * FUN_1000e880(void)

{
  MMRESULT MVar1;
  int local_10;
  timecaps_tag local_c;
  
  if (DAT_10013060 == 0) {
    DAT_10013058 = 0;
    for (local_10 = 0; local_10 < 8; local_10 = local_10 + 1) {
      (&DAT_10012f70)[local_10 * 7] = 0;
    }
    MVar1 = timeGetDevCaps(&local_c,8);
    if (MVar1 == 0) {
      if (((local_c.wPeriodMin < 0x65) && (99 < local_c.wPeriodMax)) &&
         (MVar1 = timeBeginPeriod(0x32), MVar1 == 0)) {
        DAT_10013058 = 1;
      }
    }
    else {
      DAT_10013058 = 0;
    }
    if (DAT_10013058 == 0) {
      DAT_1001305c = SetTimer((HWND)0x0,0,100,FUN_1000e98e);
    }
    else {
      DAT_1001305c = timeSetEvent(100,0x32,FUN_1000ea04,0,1);
      if (DAT_1001305c == 0) {
        DAT_10013058 = 0;
        DAT_1001305c = SetTimer((HWND)0x0,0,100,FUN_1000e98e);
      }
      else {
        strcpy(s_Timer_Message_10011a84,s_MM_Timers_10011aa4);
      }
    }
    DAT_10013060 = 1;
  }
  return &DAT_10011a80;
}

/* 1000e98e  FUN_1000e98e  (analyzer) */
void FUN_1000e98e(void)

{
  int in_stack_00000010;
  int local_8;
  
  DAT_10013050 = timeGetTime();
  for (local_8 = 0; local_8 < 8; local_8 = local_8 + 1) {
    if (((&DAT_10012f70)[local_8 * 7] != 0) &&
       ((uint)(&DAT_10012f7c)[local_8 * 7] <=
        (uint)(in_stack_00000010 - (&DAT_10012f78)[local_8 * 7]))) {
      (&DAT_10012f78)[local_8 * 7] = in_stack_00000010;
      (*(code *)(&DAT_10012f88)[local_8 * 7])();
    }
  }
  return;
}

/* 1000ea04  FUN_1000ea04  (analyzer) */
void FUN_1000ea04(void)

{
  int local_c;
  int *local_8;
  
  if ((DAT_10013068 == 0) && (DAT_10013054 == 0)) {
    DAT_10013068 = 1;
    DAT_10013050 = timeGetTime();
    local_8 = &DAT_10012f70;
    for (local_c = 0; local_c < 8; local_c = local_c + 1) {
      if (((*local_8 != 0) && ((uint)local_8[2] <= DAT_10013050)) &&
         (local_8[2] = local_8[2] + local_8[3], local_8[6] != 0)) {
        (*(code *)local_8[6])();
      }
      local_8 = local_8 + 7;
    }
    DAT_10013068 = 0;
  }
  return;
}

/* 1000eaa3  FUN_1000eaa3  (analyzer) */
undefined4 * FUN_1000eaa3(void)

{
  return &DAT_10013050;
}

/* 1000eaad  FUN_1000eaad  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined6 __fastcall FUN_1000eaad(undefined4 param_1,undefined2 param_2,uint param_3)

{
  undefined2 in_AX;
  DWORD DVar1;
  DWORD DVar2;
  
  _DAT_10011a78 = 0;
  if ((param_3 != 0) && (param_3 < 0x2711)) {
    DVar1 = timeGetTime();
    do {
      DVar2 = timeGetTime();
    } while (DVar2 < DVar1 + param_3);
  }
  FUN_10009126();
  DAT_10013050 = timeGetTime();
  _DAT_10011a78 = 1;
  return CONCAT24(param_2,CONCAT22((short)(DAT_10013050 >> 0x10),in_AX));
}

/* 1000eb0b  FUN_1000eb0b  (analyzer) */
void __cdecl FUN_1000eb0b(undefined4 param_1)

{
  int local_8;
  
  if (DAT_10013060 != 0) {
    DAT_10013060 = 0;
    for (local_8 = 0; local_8 < 8; local_8 = local_8 + 1) {
      if (((&DAT_10012f70)[local_8 * 7] != 0) && (*(int *)(&DAT_10012f74 + local_8 * 0x1c) != 0)) {
        (&DAT_10012f70)[local_8 * 7] = 0;
      }
      (&DAT_10012f70)[local_8 * 7] = 0;
    }
    if (DAT_10013058 == 0) {
      if (DAT_1001305c != 0) {
        KillTimer((HWND)0x0,DAT_1001305c);
        if (DAT_1001306c != 0) {
          FUN_10005346(param_1);
        }
      }
    }
    else {
      timeKillEvent(DAT_1001305c);
      timeEndPeriod(0x32);
    }
  }
  return;
}

/* 1000ebce  FUN_1000ebce  (analyzer) */
void __cdecl FUN_1000ebce(int *param_1)

{
  DWORD DVar1;
  int local_c;
  int local_8;
  
  for (local_8 = 0; ((&DAT_10012f70)[local_8 * 7] != 0 && (local_8 < 8)); local_8 = local_8 + 1) {
  }
  if (local_8 < 8) {
    DVar1 = timeGetTime();
    (&DAT_10012f78)[local_8 * 7] = DVar1;
    if (*param_1 < 0x65) {
      local_c = 100;
    }
    else {
      local_c = *param_1;
    }
    (&DAT_10012f7c)[local_8 * 7] = local_c;
    *(int *)(&DAT_10012f80 + local_8 * 0x1c) = param_1[1];
    *(int *)(&DAT_10012f84 + local_8 * 0x1c) = param_1[2];
    (&DAT_10012f88)[local_8 * 7] = param_1[3];
    (&DAT_10012f70)[local_8 * 7] = 1;
  }
  return;
}

/* 1000ec8b  FUN_1000ec8b  (analyzer) */
void __cdecl FUN_1000ec8b(int param_1)

{
  int local_8;
  
  for (local_8 = 0; local_8 < 8; local_8 = local_8 + 1) {
    if (((&DAT_10012f70)[local_8 * 7] != 0) &&
       ((&DAT_10012f88)[local_8 * 7] == *(int *)(param_1 + 0xc))) {
      (&DAT_10012f70)[local_8 * 7] = 0;
    }
  }
  return;
}

/* 1000ece0  FUN_1000ece0  (analyzer) */
undefined1 * FUN_1000ece0(void)

{
  tm *ptVar1;
  time_t local_c;
  
  time(&local_c);
  ptVar1 = localtime(&local_c);
  DAT_10012f68 = (char)ptVar1->tm_sec;
  DAT_10012f69 = (char)ptVar1->tm_min;
  DAT_10012f6a = (char)ptVar1->tm_hour;
  DAT_10012f6b = (char)ptVar1->tm_mday;
  DAT_10012f6c = (char)ptVar1->tm_mon;
  DAT_10012f6d = (char)ptVar1->tm_year;
  return &DAT_10012f68;
}

/* 1000ed51  FUN_1000ed51  (analyzer) */
undefined4 FUN_1000ed51(void)

{
  return 0;
}

/* 1000ed60  FUN_1000ed60  (analyzer) */
int FUN_1000ed60(void)

{
  int iVar1;
  ushort extraout_var;
  
  iVar1 = FUN_10004dea();
  if (iVar1 == 0) {
    iVar1 = 0xffff;
  }
  else {
    FUN_1000edca();
    FUN_1000ee3a();
    FUN_1000eea0();
    FUN_1000f00e();
    FUN_1000ef9e();
    FUN_1000ef2e();
    FUN_1000f116();
    FUN_1000f07e();
    FUN_1000f227();
    FUN_1000f297();
    FUN_1000f307();
    FUN_1000f377();
    FUN_1000f3e7();
    FUN_1000f4d1();
    iVar1 = (uint)extraout_var << 0x10;
  }
  return iVar1;
}

/* 1000edbd  FUN_1000edbd  (analyzer) */
uint FUN_1000edbd(void)

{
  uint uVar1;
  
  uVar1 = FUN_100050c4();
  return uVar1 & 0xffff0000;
}

/* 1000edca  FUN_1000edca  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000edca(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013700 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013700 = FUN_10006611;
  _DAT_10013704 = FUN_1000661b;
  _DAT_1001370c = FUN_1000667b;
  _DAT_10013710 = FUN_100066ef;
  FUN_10001d26(&DAT_10013700,0);
  return 0;
}

/* 1000ee3a  FUN_1000ee3a  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000ee3a(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013480 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013480 = FUN_10006770;
  _DAT_10013484 = FUN_1000677a;
  _DAT_1001348c = SamplePointer;
  FUN_10001d26(&DAT_10013480,1);
  return 0;
}

/* 1000eea0  FUN_1000eea0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000eea0(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013180 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013180 = FUN_1000e880;
  _DAT_10013184 = FUN_1000eaa3;
  _DAT_10013188 = FUN_1000eb0b;
  _DAT_1001318c = FUN_1000ebce;
  _DAT_10013190 = FUN_1000ec8b;
  _DAT_10013194 = FUN_1000ece0;
  _DAT_10013198 = FUN_1000ed51;
  FUN_10001d26(&DAT_10013180,4);
  return 0;
}

/* 1000ef2e  FUN_1000ef2e  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000ef2e(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013300 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013300 = FUN_10009250;
  _DAT_10013304 = FUN_100095cf;
  _DAT_10013308 = FUN_100095f6;
  _DAT_1001330c = FUN_10009612;
  FUN_10001d26(&DAT_10013300,5);
  return 0;
}

/* 1000ef9e  FUN_1000ef9e  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000ef9e(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013580 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013580 = FUN_10009ef0;
  _DAT_10013584 = FUN_1000a1a7;
  _DAT_10013588 = FUN_1000a1ce;
  _DAT_1001358c = FUN_1000a1e9;
  FUN_10001d26(&DAT_10013580,5);
  return 0;
}

/* 1000f00e  FUN_1000f00e  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f00e(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013600 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013600 = LoadMouseMovementProfile;
  _DAT_10013604 = FUN_1000392f;
  _DAT_10013608 = FUN_1000395e;
  _DAT_1001360c = ReadMouseMovement;
  FUN_10001d26(&DAT_10013600,5);
  return 0;
}

/* 1000f07e  FUN_1000f07e  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f07e(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013780 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013780 = FUN_1000aebc;
  _DAT_10013784 = FUN_1000b20c;
  _DAT_10013788 = FUN_1000b2c8;
  _DAT_1001378c = FUN_1000b50f;
  _DAT_10013790 = FUN_1000d86b;
  _DAT_10013794 = FUN_1000d9cc;
  _DAT_10013798 = FUN_1000daf5;
  _DAT_1001379c = FUN_1000bbc1;
  FUN_10001d26(&DAT_10013780,6);
  return 0;
}

/* 1000f116  FUN_1000f116  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f116(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013200 + sVar1 * 4) = FUN_1000f541;
  }
  if (DAT_1001306c == 0) {
    _DAT_10013204 = FUN_10009121;
    _DAT_10013208 = FUN_10008e40;
    DAT_1001320c = FUN_10008a46;
    DAT_10013210 = FUN_10008dcd;
    DAT_10013214 = FUN_10008e94;
    DAT_10013218 = FUN_10008f51;
    _DAT_10013224 = FUN_100090ad;
    _DAT_10013228 = FUN_100090f0;
  }
  else {
    _DAT_10013204 = FUN_10005170;
    _DAT_10013208 = FUN_1000518c;
    DAT_1001320c = FUN_100051a8;
    DAT_10013210 = FUN_100051d6;
    DAT_10013214 = FUN_10005204;
    DAT_10013218 = FUN_10005232;
    _DAT_10013224 = FUN_100052bc;
    _DAT_10013228 = FUN_100052ea;
  }
  _DAT_10013200 = FUN_10008920;
  _DAT_1001321c = FUN_10008fd9;
  _DAT_10013220 = FUN_10009029;
  FUN_10001d26(&DAT_10013200,9);
  return 0;
}

/* 1000f227  FUN_1000f227  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f227(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013500 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013500 = FUN_100054e0;
  _DAT_10013504 = FUN_10005552;
  _DAT_10013508 = FUN_10005697;
  _DAT_1001350c = FUN_1000569c;
  FUN_10001d26(&DAT_10013500,5);
  return 0;
}

/* 1000f297  FUN_1000f297  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f297(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013280 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013280 = FUN_10005b55;
  _DAT_10013284 = FUN_10005bc7;
  _DAT_10013288 = FUN_10005d0a;
  _DAT_1001328c = FUN_10005d0f;
  FUN_10001d26(&DAT_10013280,5);
  return 0;
}

/* 1000f307  FUN_1000f307  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f307(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013080 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013080 = FUN_10002440;
  _DAT_10013084 = FUN_1000270f;
  _DAT_10013088 = FUN_1000273c;
  _DAT_1001308c = FUN_10002940;
  FUN_10001d26(&DAT_10013080,5);
  return 0;
}

/* 1000f377  FUN_1000f377  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f377(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013680 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013680 = FUN_10002cc0;
  _DAT_10013684 = FUN_100031bc;
  _DAT_10013688 = FUN_100031e9;
  _DAT_1001368c = FUN_100033df;
  FUN_10001d26(&DAT_10013680,5);
  return 0;
}

/* 1000f3e7  FUN_1000f3e7  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f3e7(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013100 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013100 = FUN_100069b0;
  _DAT_10013104 = FUN_1000709b;
  _DAT_10013108 = FUN_100070c1;
  _DAT_1001310c = FUN_100072a8;
  _DAT_10013110 = FUN_10007b3e;
  FUN_10001d26(&DAT_10013100,8);
  return 0;
}

/* 1000f461  FUN_1000f461  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f461(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013400 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013400 = FUN_10003ed0;
  _DAT_10013404 = FUN_10004031;
  _DAT_10013408 = FUN_10004060;
  _DAT_1001340c = FUN_10004078;
  FUN_10001d26(&DAT_10013400,5);
  return 0;
}

/* 1000f4d1  FUN_1000f4d1  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 FUN_1000f4d1(void)

{
  short sVar1;
  
  for (sVar1 = 0; sVar1 < 0x20; sVar1 = sVar1 + 1) {
    *(code **)(&DAT_10013380 + sVar1 * 4) = FUN_1000f541;
  }
  _DAT_10013380 = FUN_10004220;
  _DAT_10013384 = FUN_10004676;
  _DAT_10013388 = FUN_100046c5;
  _DAT_1001338c = FUN_1000472e;
  FUN_10001d26(&DAT_10013380,5);
  return 0;
}

/* 1000f541  FUN_1000f541  (analyzer) */
undefined4 __cdecl FUN_1000f541(undefined4 param_1)

{
  return param_1;
}

/* 1000f54a  Netbios  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f550  FUN_1000f550  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_1000f550(undefined4 param_1,int param_2)

{
  undefined4 *_Memory;
  undefined4 *puVar1;
  
  if (param_2 == 0) {
    if (DAT_10013070 < 1) {
      return 0;
    }
    DAT_10013070 = DAT_10013070 + -1;
  }
  _DAT_10014168 = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 == 1) {
    DAT_10014170 = malloc(0x80);
    if (DAT_10014170 == (undefined4 *)0x0) {
      return 0;
    }
    *DAT_10014170 = 0;
    DAT_1001416c = DAT_10014170;
    initterm(&DAT_10011000,&DAT_10011004);
    DAT_10013070 = DAT_10013070 + 1;
    return 1;
  }
  if ((param_2 == 0) && (DAT_10014170 != (undefined4 *)0x0)) {
    puVar1 = DAT_1001416c + -1;
    _Memory = DAT_10014170;
    if (DAT_10014170 <= puVar1) {
      do {
        if ((code *)*puVar1 != (code *)0x0) {
          (*(code *)*puVar1)();
          _Memory = DAT_10014170;
        }
        puVar1 = puVar1 + -1;
      } while (_Memory <= puVar1);
    }
    free(_Memory);
    DAT_10014170 = (undefined4 *)0x0;
  }
  return 1;
}

/* 1000f620  entry  (analyzer) */
int entry(HMODULE param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  
  iVar1 = 1;
  if ((param_2 == 0) && (DAT_10013070 == 0)) {
    return 0;
  }
  if ((param_2 == 1) || (param_2 == 2)) {
    if (DAT_10014174 != (code *)0x0) {
      iVar1 = (*DAT_10014174)(param_1,param_2,param_3);
    }
    if (iVar1 != 0) {
      iVar1 = FUN_1000f550(param_1,param_2);
      if (iVar1 != 0) goto LAB_1000f67e;
    }
    return 0;
  }
LAB_1000f67e:
  iVar1 = FUN_1000f710(param_1,param_2);
  if ((param_2 == 1) && (iVar1 == 0)) {
    FUN_1000f550(param_1,0);
  }
  if ((param_2 == 0) || (param_2 == 3)) {
    iVar2 = FUN_1000f550(param_1,param_2);
    if (iVar2 == 0) {
      iVar1 = 0;
    }
    if ((iVar1 != 0) && (DAT_10014174 != (code *)0x0)) {
      iVar1 = (*DAT_10014174)(param_1,param_2,param_3);
    }
  }
  return iVar1;
}

/* 1000f6d0  memcpy  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f6d6  pow  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f6dc  abs  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f6e2  ftol  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f6e8  strcpy  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f6ee  memset  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f6f4  strlen  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f6fa  strcmp  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f700  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000f710  FUN_1000f710  (analyzer) */
undefined4 FUN_1000f710(HMODULE param_1,int param_2)

{
  if ((param_2 == 1) && (DAT_10014174 == 0)) {
    DisableThreadLibraryCalls(param_1);
  }
  return 1;
}
