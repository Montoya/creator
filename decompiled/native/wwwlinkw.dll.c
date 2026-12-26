/* wwwlinkw.dll | Script events and browser commands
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
  if (((param_2 == 1) || (param_2 == 2)) && (iVar1 = FUN_10002e70(param_1,param_2), iVar1 == 0)) {
    return 0;
  }
  _DAT_100041d0 = param_1;
  if (((param_2 == 0) || (param_2 == 3)) && (iVar1 = FUN_10002e70(param_1,param_2), iVar1 == 0)) {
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
    DAT_10004224 = param_2;
    puVar4 = &DAT_10004240;
    for (iVar3 = 0x232; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar4 = *param_2;
      param_2 = param_2 + 1;
      puVar4 = puVar4 + 1;
    }
    uVar1 = FUN_10002440();
    DAT_10004010 = (short)uVar1;
    if (DAT_10004010 != 0) {
      puVar4 = &DAT_10004240;
      puVar5 = DAT_10004224;
      for (iVar3 = 0x232; iVar3 != 0; iVar3 = iVar3 + -1) {
        *puVar5 = *puVar4;
        puVar4 = puVar4 + 1;
        puVar5 = puVar5 + 1;
      }
    }
  }
  else {
    uVar2 = FUN_1000271e();
    DAT_10004010 = (short)uVar2;
    puVar4 = &DAT_10004240;
    puVar5 = DAT_10004224;
    for (iVar3 = 0x232; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar5 = *puVar4;
      puVar4 = puVar4 + 1;
      puVar5 = puVar5 + 1;
    }
  }
  return &DAT_10004010;
}

/* 100010ed  FUN_100010ed  (analyzer) */
void __cdecl FUN_100010ed(undefined4 param_1,undefined4 param_2)

{
  (*(code *)*DAT_10004224)(param_1,param_2);
  return;
}

/* 10001105  FUN_10001105  (analyzer) */
void __cdecl FUN_10001105(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 4))(param_1);
  return;
}

/* 1000111a  FUN_1000111a  (analyzer) */
void __cdecl FUN_1000111a(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 8))(param_1);
  return;
}

/* 1000112f  FUN_1000112f  (analyzer) */
void __cdecl FUN_1000112f(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0xc))(param_1);
  return;
}

/* 10001144  FUN_10001144  (analyzer) */
void __cdecl FUN_10001144(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10004224 + 0x10))(param_1,param_2,param_3);
  return;
}

/* 10001160  FUN_10001160  (analyzer) */
void __cdecl
FUN_10001160(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 0x14))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001184  FUN_10001184  (analyzer) */
void __cdecl
FUN_10001184(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 0x18))(param_1,param_2,param_3,param_4);
  return;
}

/* 100011a8  FUN_100011a8  (analyzer) */
void __cdecl FUN_100011a8(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x1c))(param_1,param_2,param_3);
  return;
}

/* 100011c5  FUN_100011c5  (analyzer) */
void __cdecl FUN_100011c5(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x20))(param_1,param_2,param_3);
  return;
}

/* 100011e2  FUN_100011e2  (analyzer) */
void FUN_100011e2(void)

{
  (**(code **)(DAT_10004224 + 0x24))();
  return;
}

/* 100011ef  FUN_100011ef  (analyzer) */
void __cdecl FUN_100011ef(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x28))(param_1);
  return;
}

/* 10001204  FUN_10001204  (analyzer) */
void FUN_10001204(void)

{
  (**(code **)(DAT_10004224 + 0x2c))();
  return;
}

/* 10001211  FUN_10001211  (analyzer) */
void FUN_10001211(void)

{
  (**(code **)(DAT_10004224 + 0x30))();
  return;
}

/* 1000121e  FUN_1000121e  (analyzer) */
void FUN_1000121e(void)

{
  (**(code **)(DAT_10004224 + 0x34))();
  return;
}

/* 1000122b  FUN_1000122b  (analyzer) */
void __cdecl FUN_1000122b(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x38))(param_1);
  return;
}

/* 10001240  FUN_10001240  (analyzer) */
void __cdecl
FUN_10001240(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_10004224 + 0x3c))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001269  FUN_10001269  (analyzer) */
void __cdecl FUN_10001269(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x40))(param_1);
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
  (**(code **)(DAT_10004224 + 0x44))
            (CONCAT22(uVar3,param_3),param_4,CONCAT31((int3)((uint)uVar1 >> 8),param_5),
             CONCAT31((int3)((uint)uVar2 >> 8),param_6),param_7,uVar1,uVar2,param_10,param_11);
  return;
}

/* 100012b8  FUN_100012b8  (analyzer) */
void __cdecl FUN_100012b8(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x48))(param_1);
  return;
}

/* 100012cd  FUN_100012cd  (analyzer) */
void FUN_100012cd(void)

{
  (**(code **)(DAT_10004224 + 0x4c))();
  return;
}

/* 100012da  FUN_100012da  (analyzer) */
void __cdecl FUN_100012da(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x50))(param_1);
  return;
}

/* 100012ef  FUN_100012ef  (analyzer) */
void __cdecl FUN_100012ef(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x54))(param_1);
  return;
}

/* 10001304  FUN_10001304  (analyzer) */
void __cdecl FUN_10001304(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0x58))(param_1,param_2);
  return;
}

/* 1000131e  FUN_1000131e  (analyzer) */
void __cdecl FUN_1000131e(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0x5c))(param_1,param_2);
  return;
}

/* 10001338  FUN_10001338  (analyzer) */
void __cdecl FUN_10001338(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0x60))(param_1,param_2);
  return;
}

/* 10001352  PopSclInteger  (inferred) */
int __cdecl PopSclInteger(ushort kind)

{
  int iVar1;
  
  iVar1 = (**(code **)(DAT_10004224 + 100))(kind);
  return iVar1;
}

/* 10001368  FUN_10001368  (analyzer) */
void __cdecl FUN_10001368(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x68))(param_1);
  return;
}

/* 1000137e  FUN_1000137e  (analyzer) */
void __cdecl FUN_1000137e(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10004224 + 0x6c))(param_1,param_2,param_3);
  return;
}

/* 1000139a  FUN_1000139a  (analyzer) */
void __cdecl FUN_1000139a(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10004224 + 0x70))(param_1,param_2,param_3);
  return;
}

/* 100013b6  FUN_100013b6  (analyzer) */
void __cdecl FUN_100013b6(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x74))(param_1);
  return;
}

/* 100013cb  FUN_100013cb  (analyzer) */
void __cdecl FUN_100013cb(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x78))(param_1,param_2,param_3);
  return;
}

/* 100013e8  FUN_100013e8  (analyzer) */
void __cdecl
FUN_100013e8(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 0x7c))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001409  FUN_10001409  (analyzer) */
void __cdecl FUN_10001409(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10004224 + 0x80))(param_1,param_2,param_3);
  return;
}

/* 10001428  FUN_10001428  (analyzer) */
void __cdecl
FUN_10001428(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_10004224 + 0x84))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001450  FUN_10001450  (analyzer) */
void __cdecl
FUN_10001450(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_10004224 + 0x88))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001478  FUN_10001478  (analyzer) */
void __cdecl FUN_10001478(undefined4 param_1,undefined2 param_2,undefined1 param_3)

{
  (**(code **)(DAT_10004224 + 0x8c))(param_1,param_2,param_3);
  return;
}

/* 10001498  FUN_10001498  (analyzer) */
void __cdecl FUN_10001498(undefined4 param_1,undefined4 param_2,undefined1 param_3)

{
  (**(code **)(DAT_10004224 + 0x90))(param_1,param_2,param_3);
  return;
}

/* 100014b7  FUN_100014b7  (analyzer) */
void __cdecl FUN_100014b7(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0x94))(param_1,param_2);
  return;
}

/* 100014d3  FUN_100014d3  (analyzer) */
void __cdecl FUN_100014d3(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x98))(param_1,param_2,param_3);
  return;
}

/* 100014f3  FUN_100014f3  (analyzer) */
void __cdecl FUN_100014f3(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x9c))(param_1,param_2,param_3);
  return;
}

/* 10001513  FUN_10001513  (analyzer) */
void __cdecl FUN_10001513(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0xa0))(param_1,param_2,param_3);
  return;
}

/* 10001533  FUN_10001533  (analyzer) */
void __cdecl
FUN_10001533(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined1 param_4)

{
  (**(code **)(DAT_10004224 + 0xa4))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001558  FUN_10001558  (analyzer) */
void __cdecl FUN_10001558(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0xa8))(param_1,param_2);
  return;
}

/* 10001574  FUN_10001574  (analyzer) */
void __cdecl FUN_10001574(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0xac))(param_1,param_2);
  return;
}

/* 10001590  FUN_10001590  (analyzer) */
void __cdecl FUN_10001590(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0xb0))(param_1,param_2);
  return;
}

/* 100015ac  FUN_100015ac  (analyzer) */
void __cdecl
FUN_100015ac(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 0x69c))(param_1,param_2,param_3,param_4);
  return;
}

/* 100015d1  FUN_100015d1  (analyzer) */
void __cdecl FUN_100015d1(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0xb4))(param_1);
  return;
}

/* 100015e9  FUN_100015e9  (analyzer) */
void __cdecl FUN_100015e9(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0xb8))(param_1);
  return;
}

/* 10001602  FUN_10001602  (analyzer) */
void __cdecl FUN_10001602(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0xbc))(param_1);
  return;
}

/* 1000161b  FUN_1000161b  (analyzer) */
void __cdecl FUN_1000161b(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0xc0))(param_1,param_2);
  return;
}

/* 10001637  FUN_10001637  (analyzer) */
void __cdecl
FUN_10001637(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_10004224 + 0xc4))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000165e  FUN_1000165e  (analyzer) */
void __cdecl
FUN_1000165e(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4,
            undefined1 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  (**(code **)(DAT_10004224 + 200))(param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8)
  ;
  return;
}

/* 10001693  FUN_10001693  (analyzer) */
void __cdecl
FUN_10001693(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 0xcc))(param_1,param_2,param_3,param_4);
  return;
}

/* 100016b7  FUN_100016b7  (analyzer) */
void __cdecl
FUN_100016b7(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  (**(code **)(DAT_10004224 + 0xd0))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 100016e1  FUN_100016e1  (analyzer) */
void __cdecl FUN_100016e1(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0xd4))(param_1);
  return;
}

/* 100016fa  FUN_100016fa  (analyzer) */
void __cdecl
FUN_100016fa(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 0xd8))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000171f  FUN_1000171f  (analyzer) */
void __cdecl FUN_1000171f(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0xdc))(param_1);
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
  (**(code **)(DAT_10004224 + 0xe8))(param_1);
  return;
}

/* 100017a0  FUN_100017a0  (analyzer) */
void __cdecl FUN_100017a0(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0xec))(param_1);
  return;
}

/* 100017b8  FUN_100017b8  (analyzer) */
void __cdecl FUN_100017b8(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0xf0))(param_1);
  return;
}

/* 100017d0  FUN_100017d0  (analyzer) */
void __cdecl FUN_100017d0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x698))(param_1,param_2,param_3);
  return;
}

/* 100017f1  FUN_100017f1  (analyzer) */
void __cdecl FUN_100017f1(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0xf4))(param_1);
  return;
}

/* 10001809  FUN_10001809  (analyzer) */
void __cdecl FUN_10001809(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0xf8))(param_1);
  return;
}

/* 10001821  FUN_10001821  (analyzer) */
void __cdecl FUN_10001821(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0xfc))(param_1);
  return;
}

/* 10001839  FUN_10001839  (analyzer) */
void __cdecl FUN_10001839(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x100))(param_1,param_2,param_3);
  return;
}

/* 1000185a  FUN_1000185a  (analyzer) */
void __cdecl
FUN_1000185a(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 0x104))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000187e  FUN_1000187e  (analyzer) */
void __cdecl
FUN_1000187e(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  (**(code **)(DAT_10004224 + 0x108))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 100018a6  FUN_100018a6  (analyzer) */
void __cdecl
FUN_100018a6(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5,undefined4 param_6)

{
  (**(code **)(DAT_10004224 + 0x10c))(param_1,param_2,param_3,param_4,param_5,param_6);
  return;
}

/* 100018d1  FUN_100018d1  (analyzer) */
void FUN_100018d1(void)

{
  (**(code **)(DAT_10004224 + 0x110))();
  return;
}

/* 100018e1  FUN_100018e1  (analyzer) */
void __cdecl FUN_100018e1(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 0x114))(param_1,param_2);
  return;
}

/* 100018fe  FUN_100018fe  (analyzer) */
void __cdecl FUN_100018fe(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x118))(param_1);
  return;
}

/* 10001916  FUN_10001916  (analyzer) */
void __cdecl FUN_10001916(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x11c))(param_1);
  return;
}

/* 1000192e  FUN_1000192e  (analyzer) */
void FUN_1000192e(void)

{
  (**(code **)(DAT_10004224 + 0x120))();
  return;
}

/* 1000193e  FUN_1000193e  (analyzer) */
void FUN_1000193e(void)

{
  (**(code **)(DAT_10004224 + 0x124))();
  return;
}

/* 1000194e  FUN_1000194e  (analyzer) */
void __cdecl FUN_1000194e(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x128))(param_1);
  return;
}

/* 10001967  FUN_10001967  (analyzer) */
void __cdecl FUN_10001967(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 300))(param_1,param_2);
  return;
}

/* 10001985  RegisterSclExtension  (inferred) */
short __cdecl RegisterSclExtension(byte *descriptor,void *handler)

{
  short sVar1;
  
  sVar1 = (**(code **)(DAT_10004224 + 0x130))(descriptor,handler);
  return sVar1;
}

/* 100019a1  FUN_100019a1  (analyzer) */
void __cdecl FUN_100019a1(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x134))(param_1);
  return;
}

/* 100019ba  FUN_100019ba  (analyzer) */
void __cdecl FUN_100019ba(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x2c4))(param_1);
  return;
}

/* 100019d3  FUN_100019d3  (analyzer) */
void __cdecl FUN_100019d3(undefined1 param_1)

{
  (**(code **)(DAT_10004224 + 0x50c))(param_1);
  return;
}

/* 100019eb  FUN_100019eb  (analyzer) */
void __cdecl FUN_100019eb(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x510))(param_1);
  return;
}

/* 10001a03  FUN_10001a03  (analyzer) */
void __cdecl
FUN_10001a03(undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined1 param_4,
            undefined2 param_5)

{
  (**(code **)(DAT_10004224 + 0x514))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001a2e  FUN_10001a2e  (analyzer) */
void __cdecl
FUN_10001a2e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5,undefined1 param_6)

{
  (**(code **)(DAT_10004224 + 0x518))(param_1,param_2,param_3,param_4,param_5,param_6);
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
  (**(code **)(DAT_10004224 + 0x51c))
            (CONCAT22(uVar3,param_3),param_4,CONCAT31((int3)((uint)uVar1 >> 8),param_5),
             CONCAT31((int3)((uint)uVar2 >> 8),param_6),param_7,uVar1,uVar2,param_10,param_11);
  return;
}

/* 10001a99  FUN_10001a99  (analyzer) */
void __cdecl
FUN_10001a99(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4,
            undefined2 param_5)

{
  (**(code **)(DAT_10004224 + 0x520))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001ac3  FUN_10001ac3  (analyzer) */
void __cdecl FUN_10001ac3(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x524))(param_1);
  return;
}

/* 10001adb  FUN_10001adb  (analyzer) */
void FUN_10001adb(void)

{
  (**(code **)(DAT_10004224 + 0x528))();
  return;
}

/* 10001aeb  FUN_10001aeb  (analyzer) */
void FUN_10001aeb(void)

{
  (**(code **)(DAT_10004224 + 0x52c))();
  return;
}

/* 10001afb  FUN_10001afb  (analyzer) */
void FUN_10001afb(void)

{
  (**(code **)(DAT_10004224 + 0x530))();
  return;
}

/* 10001b0b  FUN_10001b0b  (analyzer) */
void FUN_10001b0b(void)

{
  (**(code **)(DAT_10004224 + 0x534))();
  return;
}

/* 10001b1b  FUN_10001b1b  (analyzer) */
void FUN_10001b1b(void)

{
  (**(code **)(DAT_10004224 + 0x538))();
  return;
}

/* 10001b2b  FUN_10001b2b  (analyzer) */
void FUN_10001b2b(void)

{
  (**(code **)(DAT_10004224 + 0x53c))();
  return;
}

/* 10001b3b  FUN_10001b3b  (analyzer) */
void FUN_10001b3b(void)

{
  (**(code **)(DAT_10004224 + 0x540))();
  return;
}

/* 10001b4b  FUN_10001b4b  (analyzer) */
void FUN_10001b4b(void)

{
  (**(code **)(DAT_10004224 + 0x544))();
  return;
}

/* 10001b5b  FUN_10001b5b  (analyzer) */
void FUN_10001b5b(void)

{
  (**(code **)(DAT_10004224 + 0x548))();
  return;
}

/* 10001b6b  FUN_10001b6b  (analyzer) */
void FUN_10001b6b(void)

{
  (**(code **)(DAT_10004224 + 0x54c))();
  return;
}

/* 10001b7b  FUN_10001b7b  (analyzer) */
void FUN_10001b7b(void)

{
  (**(code **)(DAT_10004224 + 0x550))();
  return;
}

/* 10001b8b  FUN_10001b8b  (analyzer) */
void FUN_10001b8b(void)

{
  (**(code **)(DAT_10004224 + 0x554))();
  return;
}

/* 10001b9b  FUN_10001b9b  (analyzer) */
void FUN_10001b9b(void)

{
  (**(code **)(DAT_10004224 + 0x558))();
  return;
}

/* 10001bab  FUN_10001bab  (analyzer) */
void FUN_10001bab(void)

{
  (**(code **)(DAT_10004224 + 0x55c))();
  return;
}

/* 10001bbb  FUN_10001bbb  (analyzer) */
void FUN_10001bbb(void)

{
  (**(code **)(DAT_10004224 + 0x560))();
  return;
}

/* 10001bcb  FUN_10001bcb  (analyzer) */
void FUN_10001bcb(void)

{
  (**(code **)(DAT_10004224 + 0x564))();
  return;
}

/* 10001bdb  FUN_10001bdb  (analyzer) */
void FUN_10001bdb(void)

{
  (**(code **)(DAT_10004224 + 0x568))();
  return;
}

/* 10001beb  FUN_10001beb  (analyzer) */
void FUN_10001beb(void)

{
  (**(code **)(DAT_10004224 + 0x56c))();
  return;
}

/* 10001bfb  FUN_10001bfb  (analyzer) */
void FUN_10001bfb(void)

{
  (**(code **)(DAT_10004224 + 0x570))();
  return;
}

/* 10001c0b  FUN_10001c0b  (analyzer) */
void FUN_10001c0b(void)

{
  (**(code **)(DAT_10004224 + 0x574))();
  return;
}

/* 10001c1b  FUN_10001c1b  (analyzer) */
void FUN_10001c1b(void)

{
  (**(code **)(DAT_10004224 + 0x578))();
  return;
}

/* 10001c2b  FUN_10001c2b  (analyzer) */
void __cdecl FUN_10001c2b(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x57c))(param_1);
  return;
}

/* 10001c44  FUN_10001c44  (analyzer) */
void FUN_10001c44(void)

{
  (**(code **)(DAT_10004224 + 0x580))();
  return;
}

/* 10001c54  FUN_10001c54  (analyzer) */
void FUN_10001c54(void)

{
  (**(code **)(DAT_10004224 + 0x584))();
  return;
}

/* 10001c64  FUN_10001c64  (analyzer) */
void FUN_10001c64(void)

{
  (**(code **)(DAT_10004224 + 0x588))();
  return;
}

/* 10001c74  FUN_10001c74  (analyzer) */
void FUN_10001c74(void)

{
  (**(code **)(DAT_10004224 + 0x58c))();
  return;
}

/* 10001c84  FUN_10001c84  (analyzer) */
void __cdecl FUN_10001c84(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 0x590))(param_1,param_2);
  return;
}

/* 10001ca2  FUN_10001ca2  (analyzer) */
void __cdecl FUN_10001ca2(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 0x594))(param_1,param_2);
  return;
}

/* 10001cc0  FUN_10001cc0  (analyzer) */
void __cdecl FUN_10001cc0(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  (**(code **)(DAT_10004224 + 0x598))(param_1,param_2,param_3);
  return;
}

/* 10001ce1  FUN_10001ce1  (analyzer) */
void __cdecl FUN_10001ce1(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x59c))(param_1);
  return;
}

/* 10001cf9  FUN_10001cf9  (analyzer) */
void FUN_10001cf9(void)

{
  (**(code **)(DAT_10004224 + 0x5a0))();
  return;
}

/* 10001d09  FUN_10001d09  (analyzer) */
void __cdecl FUN_10001d09(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 0x5a4))(param_1,param_2);
  return;
}

/* 10001d26  FUN_10001d26  (analyzer) */
void __cdecl FUN_10001d26(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 0x5fc))(param_1,param_2);
  return;
}

/* 10001d43  FUN_10001d43  (analyzer) */
void __cdecl FUN_10001d43(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x600))(param_1,param_2,param_3);
  return;
}

/* 10001d64  FUN_10001d64  (analyzer) */
void __cdecl
FUN_10001d64(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  (**(code **)(DAT_10004224 + 0x604))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001d8b  FUN_10001d8b  (analyzer) */
void __cdecl FUN_10001d8b(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 0x614))(param_1,param_2);
  return;
}

/* 10001da8  FUN_10001da8  (analyzer) */
void __cdecl FUN_10001da8(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x618))(param_1);
  return;
}

/* 10001dc1  FUN_10001dc1  (analyzer) */
void __cdecl FUN_10001dc1(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x61c))(param_1,param_2,param_3);
  return;
}

/* 10001de1  FUN_10001de1  (analyzer) */
void __cdecl FUN_10001de1(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x620))(param_1);
  return;
}

/* 10001dfa  FUN_10001dfa  (analyzer) */
void __cdecl FUN_10001dfa(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x624))(param_1,param_2,param_3);
  return;
}

/* 10001e1a  FUN_10001e1a  (analyzer) */
void __cdecl FUN_10001e1a(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x628))(param_1);
  return;
}

/* 10001e33  FUN_10001e33  (analyzer) */
void __cdecl FUN_10001e33(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 0x62c))(param_1,param_2);
  return;
}

/* 10001e50  FUN_10001e50  (analyzer) */
void __cdecl FUN_10001e50(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x630))(param_1);
  return;
}

/* 10001e69  FUN_10001e69  (analyzer) */
void __cdecl FUN_10001e69(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x634))(param_1,param_2,param_3);
  return;
}

/* 10001e8a  FUN_10001e8a  (analyzer) */
void __cdecl FUN_10001e8a(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 0x638))(param_1,param_2);
  return;
}

/* 10001ea8  FUN_10001ea8  (analyzer) */
void __cdecl FUN_10001ea8(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x63c))(param_1,param_2,param_3);
  return;
}

/* 10001ec9  FUN_10001ec9  (analyzer) */
void __cdecl FUN_10001ec9(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_10004224 + 0x640))(param_1,param_2);
  return;
}

/* 10001ee7  FUN_10001ee7  (analyzer) */
void __cdecl FUN_10001ee7(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x644))(param_1,param_2,param_3);
  return;
}

/* 10001f07  FUN_10001f07  (analyzer) */
void __cdecl FUN_10001f07(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x648))(param_1);
  return;
}

/* 10001f20  FUN_10001f20  (analyzer) */
void __cdecl FUN_10001f20(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0x64c))(param_1,param_2);
  return;
}

/* 10001f3c  FUN_10001f3c  (analyzer) */
void __cdecl FUN_10001f3c(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x650))(param_1);
  return;
}

/* 10001f54  FUN_10001f54  (analyzer) */
void __cdecl FUN_10001f54(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_10004224 + 0x654))(param_1,param_2,param_3);
  return;
}

/* 10001f74  FUN_10001f74  (analyzer) */
void __cdecl FUN_10001f74(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x658))(param_1);
  return;
}

/* 10001f8d  FUN_10001f8d  (analyzer) */
void __cdecl FUN_10001f8d(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x65c))(param_1);
  return;
}

/* 10001fa6  FUN_10001fa6  (analyzer) */
void __cdecl FUN_10001fa6(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0x660))(param_1,param_2);
  return;
}

/* 10001fc3  FUN_10001fc3  (analyzer) */
void __cdecl FUN_10001fc3(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x668))(**(undefined2 **)(DAT_10004224 + 0x664),param_1);
  return;
}

/* 10001feb  FUN_10001feb  (analyzer) */
void __cdecl FUN_10001feb(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x66c))(param_1);
  return;
}

/* 10002003  FUN_10002003  (analyzer) */
undefined4 FUN_10002003(void)

{
  undefined4 uVar1;
  
  uVar1 = (**(code **)(DAT_10004224 + 0x68c))();
  return uVar1;
}

/* 10002026  FUN_10002026  (analyzer) */
void __cdecl
FUN_10002026(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_10004224 + 0x690))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000204b  FUN_1000204b  (analyzer) */
void __cdecl FUN_1000204b(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x6ac))(param_1);
  return;
}

/* 10002063  FUN_10002063  (analyzer) */
void FUN_10002063(void)

{
  (**(code **)(DAT_10004224 + 0x6b0))();
  return;
}

/* 10002073  FUN_10002073  (analyzer) */
void __cdecl FUN_10002073(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x6b4))(param_1);
  return;
}

/* 1000208b  FUN_1000208b  (analyzer) */
void FUN_1000208b(void)

{
  (**(code **)(DAT_10004224 + 0x6b8))();
  return;
}

/* 1000209b  FUN_1000209b  (analyzer) */
void FUN_1000209b(void)

{
  (**(code **)(DAT_10004224 + 0x6bc))();
  return;
}

/* 100020ab  FUN_100020ab  (analyzer) */
void FUN_100020ab(void)

{
  (**(code **)(DAT_10004224 + 0x6c0))();
  return;
}

/* 100020bb  FUN_100020bb  (analyzer) */
void FUN_100020bb(void)

{
  (**(code **)(DAT_10004224 + 0x6c4))();
  return;
}

/* 100020cb  FUN_100020cb  (analyzer) */
void FUN_100020cb(void)

{
  (**(code **)(DAT_10004224 + 0x6c8))();
  return;
}

/* 100020db  FUN_100020db  (analyzer) */
void __cdecl FUN_100020db(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0x6cc))(param_1,param_2);
  return;
}

/* 100020f7  FUN_100020f7  (analyzer) */
void __cdecl FUN_100020f7(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0x6d0))(param_1,param_2);
  return;
}

/* 10002113  FUN_10002113  (analyzer) */
void __cdecl FUN_10002113(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x6d4))(param_1);
  return;
}

/* 1000212b  FUN_1000212b  (analyzer) */
void __cdecl
FUN_1000212b(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 0x6d8))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000214f  FUN_1000214f  (analyzer) */
void __cdecl FUN_1000214f(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x6dc))(param_1);
  return;
}

/* 10002167  FUN_10002167  (analyzer) */
void __cdecl FUN_10002167(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x6e0))(param_1);
  return;
}

/* 1000217f  FUN_1000217f  (analyzer) */
void __cdecl
FUN_1000217f(undefined1 param_1,undefined1 param_2,undefined1 param_3,undefined1 param_4)

{
  (**(code **)(DAT_10004224 + 0x6e4))(param_1,param_2,param_3,param_4);
  return;
}

/* 100021a3  FUN_100021a3  (analyzer) */
void __cdecl FUN_100021a3(undefined2 param_1)

{
  (**(code **)(DAT_10004224 + 0x6e8))(param_1);
  return;
}

/* 100021bc  FUN_100021bc  (analyzer) */
void __cdecl FUN_100021bc(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x6ec))(param_1);
  return;
}

/* 100021d4  FUN_100021d4  (analyzer) */
void FUN_100021d4(void)

{
  (**(code **)(DAT_10004224 + 0x6f0))();
  return;
}

/* 100021e4  FUN_100021e4  (analyzer) */
void __cdecl FUN_100021e4(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x6f4))(param_1);
  return;
}

/* 100021fc  FUN_100021fc  (analyzer) */
void FUN_100021fc(void)

{
  (**(code **)(DAT_10004224 + 0x6f8))();
  return;
}

/* 1000220c  FUN_1000220c  (analyzer) */
void __cdecl FUN_1000220c(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x6fc))(param_1);
  return;
}

/* 10002224  FUN_10002224  (analyzer) */
void __cdecl FUN_10002224(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x700))(param_1);
  return;
}

/* 1000223c  FUN_1000223c  (analyzer) */
void __cdecl FUN_1000223c(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_10004224 + 0x704))(param_1,param_2);
  return;
}

/* 10002258  FUN_10002258  (analyzer) */
void __cdecl
FUN_10002258(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_10004224 + 0x7c8))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000227d  FUN_1000227d  (analyzer) */
void __cdecl FUN_1000227d(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x7cc))(param_1);
  return;
}

/* 10002295  FUN_10002295  (analyzer) */
void __cdecl
FUN_10002295(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 2000))(param_1,param_2,param_3,param_4);
  return;
}

/* 100022b9  FUN_100022b9  (analyzer) */
void __cdecl
FUN_100022b9(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_10004224 + 0x7d4))(param_1,param_2,param_3,param_4);
  return;
}

/* 100022dd  FUN_100022dd  (analyzer) */
void __cdecl FUN_100022dd(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x7d8))(param_1);
  return;
}

/* 100022f5  FUN_100022f5  (analyzer) */
void __cdecl FUN_100022f5(undefined4 param_1)

{
  (**(code **)(DAT_10004224 + 0x7dc))(param_1);
  return;
}

/* 1000230d  FUN_1000230d  (analyzer) */
void __cdecl FUN_1000230d(undefined4 param_1)

{
  (*DAT_10004378)(param_1);
  return;
}

/* 1000231f  FUN_1000231f  (analyzer) */
void __cdecl FUN_1000231f(undefined4 param_1)

{
  (*DAT_1000437c)(param_1);
  return;
}

/* 10002331  FUN_10002331  (analyzer) */
void __cdecl FUN_10002331(undefined4 param_1)

{
  (*DAT_10004380)(param_1);
  return;
}

/* 10002343  FUN_10002343  (analyzer) */
void __cdecl FUN_10002343(undefined4 param_1)

{
  (*DAT_10004384)(param_1);
  return;
}

/* 10002355  FUN_10002355  (analyzer) */
void __cdecl FUN_10002355(undefined4 param_1)

{
  (*DAT_10004388)(param_1);
  return;
}

/* 10002367  FUN_10002367  (analyzer) */
void FUN_10002367(void)

{
  (*DAT_1000438c)();
  return;
}

/* 10002372  FUN_10002372  (analyzer) */
void FUN_10002372(void)

{
  (*DAT_10004390)();
  return;
}

/* 1000237d  FUN_1000237d  (analyzer) */
void FUN_1000237d(void)

{
  (*DAT_10004394)();
  return;
}

/* 10002388  FUN_10002388  (analyzer) */
void FUN_10002388(void)

{
  (*DAT_10004398)();
  return;
}

/* 10002393  FUN_10002393  (analyzer) */
void FUN_10002393(void)

{
  (*DAT_1000439c)();
  return;
}

/* 1000239e  FUN_1000239e  (analyzer) */
void FUN_1000239e(void)

{
  (*DAT_100043a0)();
  return;
}

/* 100023a9  FUN_100023a9  (analyzer) */
void FUN_100023a9(void)

{
  (*DAT_100043a4)();
  return;
}

/* 100023b4  FUN_100023b4  (analyzer) */
void FUN_100023b4(void)

{
  (*DAT_100043a8)();
  return;
}

/* 100023bf  FUN_100023bf  (analyzer) */
void FUN_100023bf(void)

{
  (*DAT_100043ac)();
  return;
}

/* 100023ca  FUN_100023ca  (analyzer) */
void FUN_100023ca(void)

{
  (*DAT_100043b0)();
  return;
}

/* 100023d5  FUN_100023d5  (analyzer) */
void FUN_100023d5(void)

{
  (*DAT_100043b4)();
  return;
}

/* 100023e0  FUN_100023e0  (analyzer) */
void FUN_100023e0(void)

{
  (*DAT_100043b8)();
  return;
}

/* 100023eb  FUN_100023eb  (analyzer) */
void FUN_100023eb(void)

{
  (*DAT_100043bc)();
  return;
}

/* 100023f6  FUN_100023f6  (analyzer) */
void FUN_100023f6(void)

{
  (*DAT_100043c0)();
  return;
}

/* 10002401  FUN_10002401  (analyzer) */
void FUN_10002401(void)

{
  (*DAT_100043c4)();
  return;
}

/* 1000240c  FUN_1000240c  (analyzer) */
void FUN_1000240c(void)

{
  (*DAT_100043c8)();
  return;
}

/* 10002417  FUN_10002417  (analyzer) */
void FUN_10002417(void)

{
  (*DAT_100043cc)();
  return;
}

/* 10002422  FUN_10002422  (analyzer) */
void FUN_10002422(void)

{
  (*DAT_100043d0)();
  return;
}

/* 1000242d  FUN_1000242d  (analyzer) */
void __cdecl FUN_1000242d(undefined2 param_1)

{
  (*DAT_10004b04)(param_1);
  return;
}

/* 10002440  FUN_10002440  (analyzer) */
undefined4 FUN_10002440(void)

{
  short sVar1;
  undefined4 uVar2;
  undefined2 extraout_var;
  undefined2 extraout_var_00;
  undefined2 extraout_var_01;
  undefined2 extraout_var_02;
  int iVar3;
  undefined2 extraout_var_03;
  undefined2 extraout_var_04;
  
  DAT_100041e8 = RegisterSclExtension((byte *)s_linkto_10004030,linkto);
  if (DAT_100041e8 < 0) {
    uVar2 = CONCAT22(DAT_100041e8 >> 0xf,0xffff);
  }
  else {
    DAT_10004200 = RegisterSclExtension((byte *)s_statbar_10004050,statbar);
    if (DAT_10004200 < 0) {
      FUN_100019a1(DAT_100041e8);
      uVar2 = CONCAT22(extraout_var,0xffff);
    }
    else {
      DAT_100041e0 = RegisterSclExtension((byte *)s_browcaps_10004070,browcaps);
      if (DAT_100041e0 < 0) {
        FUN_100019a1(DAT_10004200);
        FUN_100019a1(DAT_100041e8);
        uVar2 = CONCAT22(extraout_var_00,0xffff);
      }
      else {
        DAT_100041d8 = RegisterSclExtension((byte *)s_openbrow_10004090,openbrow);
        if (DAT_100041d8 < 0) {
          FUN_100019a1(DAT_100041e0);
          FUN_100019a1(DAT_10004200);
          FUN_100019a1(DAT_100041e8);
          uVar2 = CONCAT22(extraout_var_01,0xffff);
        }
        else {
          DAT_10004218 = RegisterSclExtension((byte *)s_fireevnt_100040b0,fireevnt);
          if (DAT_10004218 < 0) {
            FUN_100019a1(DAT_100041d8);
            FUN_100019a1(DAT_100041e0);
            FUN_100019a1(DAT_10004200);
            FUN_100019a1(DAT_100041e8);
            uVar2 = CONCAT22(extraout_var_02,0xffff);
          }
          else {
            DAT_10004214 = 0;
            DAT_100041dc = 0;
            DAT_10004220 = 0;
            DAT_1000420c = 0;
            DAT_1000421c = 0;
            DAT_100041ec = 0;
            DAT_10004208 = 0;
            DAT_100041f0 = 0;
            DAT_10004204 = 0;
            DAT_100041e4 = 0;
            DAT_100041fc = 0;
            DAT_100041f8 = 0;
            DAT_10004210 = 0;
            DAT_100041f4 = 0;
            iVar3 = FUN_10001feb(PTR_s_WWWLINKW_100040d0);
            if (iVar3 == 0) {
              sVar1 = FUN_10001fc3(&PTR_s_WWWLINKW_100040d0);
              if (sVar1 == 0) {
                uVar2 = 0;
              }
              else {
                FUN_100019a1(DAT_100041e8);
                FUN_100019a1(DAT_10004200);
                FUN_100019a1(DAT_100041e0);
                FUN_100019a1(DAT_100041d8);
                FUN_100019a1(DAT_10004218);
                uVar2 = CONCAT22(extraout_var_04,0xffff);
              }
            }
            else {
              FUN_100019a1(DAT_100041e8);
              FUN_100019a1(DAT_10004200);
              FUN_100019a1(DAT_100041e0);
              FUN_100019a1(DAT_100041d8);
              FUN_100019a1(DAT_10004218);
              uVar2 = CONCAT22(extraout_var_03,0xffff);
            }
          }
        }
      }
    }
  }
  return uVar2;
}

/* 1000271e  FUN_1000271e  (analyzer) */
uint FUN_1000271e(void)

{
  uint uVar1;
  
  FUN_100019a1(DAT_100041e8);
  FUN_100019a1(DAT_10004200);
  FUN_100019a1(DAT_100041e0);
  FUN_100019a1(DAT_100041d8);
  uVar1 = FUN_100019a1(DAT_10004218);
  if (DAT_100041f4 == 0) {
    uVar1 = FreeLibrary((HMODULE)0x0);
  }
  return uVar1 & 0xffff0000;
}

/* 1000278a  linkto  (SCL registration) */
void linkto(void)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  short local_14;
  
  local_14 = 0;
  iVar1 = PopSclInteger(0);
  uVar2 = FUN_100019ba(0x40);
  uVar3 = FUN_100019ba(0x40);
  if (DAT_10004214 != (code *)0x0) {
    local_14 = (*DAT_10004214)(uVar3,uVar2,**(undefined4 **)(DAT_10004224 + 0x7e0));
    if (((local_14 != 0) && ((short)iVar1 == 0)) && (DAT_10004210 == 0)) {
      PostMessageA((HWND)**(undefined4 **)(DAT_10004224 + 0x7bc),0x12,0,0);
    }
  }
  FUN_10001304(0,(int)local_14);
  return;
}

/* 1000282e  statbar  (SCL registration) */
void statbar(void)

{
  undefined4 uVar1;
  undefined4 local_c;
  
  local_c = 0;
  uVar1 = FUN_100019ba(0x40);
  if (DAT_100041dc != (code *)0x0) {
    local_c = (*DAT_100041dc)(uVar1,**(undefined4 **)(DAT_10004224 + 0x7bc));
  }
  FUN_10001304(0,local_c);
  return;
}

/* 1000287e  browcaps  (SCL registration) */
void browcaps(void)

{
  int iVar1;
  undefined4 local_c;
  
  local_c = 0;
  iVar1 = PopSclInteger(0);
  if (DAT_10004208 != (code *)0x0) {
    local_c = (*DAT_10004208)((int)(short)iVar1,**(undefined4 **)(DAT_10004224 + 0x7e0));
  }
  FUN_10001304(0,local_c);
  return;
}

/* 100028d0  openbrow  (SCL registration) */
void openbrow(void)

{
  short sVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  uVar2 = FUN_100019ba(0x40);
  uVar3 = FUN_100019ba(0x40);
  sVar1 = FUN_10002d98(uVar3,uVar2);
  FUN_10001304(0,(int)sVar1);
  return;
}

/* 1000291d  fireevnt  (SCL registration) */
void fireevnt(void)

{
  int lParam;
  WPARAM wParam;
  
  lParam = PopSclInteger(0);
  wParam = PopSclInteger(0);
  SendMessageA((HWND)**(undefined4 **)(DAT_10004224 + 0x7e0),0x417,wParam,lParam);
  return;
}

/* 10002963  FUN_10002963  (analyzer) */
uint __cdecl FUN_10002963(undefined4 param_1,undefined4 *param_2)

{
  short sVar1;
  int iVar2;
  uint uVar3;
  
  switch(param_1) {
  case 0:
    if (DAT_10004214 == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      iVar2 = (*DAT_10004214)(*param_2,param_2[1],**(undefined4 **)(DAT_10004224 + 0x7e0));
      uVar3 = (uint)(short)iVar2;
    }
    break;
  case 1:
    if (DAT_100041f4 == (HMODULE)0x0) {
      DAT_10004210 = 1;
      DAT_100041f4 = LoadLibraryA(s_SS3DNP_DLL_10004134);
      if (DAT_100041f4 != (HMODULE)0x0) {
        DAT_10004214 = GetProcAddress(DAT_100041f4,s_LinkTo_10004140);
        DAT_100041dc = GetProcAddress(DAT_100041f4,s_StatusBar_10004148);
        DAT_10004220 = GetProcAddress(DAT_100041f4,s_URLOpen_10004154);
        DAT_1000420c = GetProcAddress(DAT_100041f4,s_URLClose_1000415c);
        DAT_1000421c = GetProcAddress(DAT_100041f4,s_URLRead_10004168);
        DAT_100041ec = GetProcAddress(DAT_100041f4,s_URLGetC_10004170);
        DAT_10004208 = GetProcAddress(DAT_100041f4,s_BrowserCaps_10004178);
        DAT_100041f0 = GetProcAddress(DAT_100041f4,s_BrowserOpen_10004184);
        DAT_10004204 = GetProcAddress(DAT_100041f4,s_BrowserClose_10004190);
        DAT_100041e4 = GetProcAddress(DAT_100041f4,s_BrowserWrite_100041a0);
        DAT_100041fc = GetProcAddress(DAT_100041f4,s_BrowserPutC_100041b0);
        DAT_100041f8 = GetProcAddress(DAT_100041f4,s_BrowserPutS_100041bc);
      }
      uVar3 = (uint)(DAT_10004214 != (FARPROC)0x0);
    }
    else {
      uVar3 = 0;
    }
    break;
  case 2:
    if (DAT_100041dc == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_100041dc)(param_2,*(undefined4 *)(DAT_10004224 + 0x7bc));
    }
    break;
  case 3:
    if (DAT_10004220 == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_10004220)(*param_2,param_2[1],**(undefined4 **)(DAT_10004224 + 0x7e0));
    }
    break;
  case 4:
    if (DAT_1000420c == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_1000420c)(param_2,**(undefined4 **)(DAT_10004224 + 0x7e0));
    }
    break;
  case 5:
    if (DAT_1000421c == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_1000421c)(*param_2,param_2[1],param_2[2],param_2[3],
                              **(undefined4 **)(DAT_10004224 + 0x7e0));
    }
    break;
  case 6:
    if (DAT_100041ec == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_100041ec)(param_2,**(undefined4 **)(DAT_10004224 + 0x7e0));
    }
    break;
  case 7:
    if (DAT_10004208 == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_10004208)(param_2,**(undefined4 **)(DAT_10004224 + 0x7e0));
    }
    break;
  case 8:
    sVar1 = FUN_10002d98(*param_2,param_2[1]);
    uVar3 = (uint)sVar1;
    break;
  case 9:
    if (DAT_10004204 == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_10004204)(param_2,**(undefined4 **)(DAT_10004224 + 0x7e0));
    }
    break;
  case 10:
    if (DAT_100041e4 == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_100041e4)(*param_2,param_2[1],param_2[2],param_2[3],
                              **(undefined4 **)(DAT_10004224 + 0x7e0));
    }
    break;
  case 0xb:
    if (DAT_100041fc == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_100041fc)(CONCAT31((int3)((uint)param_2 >> 8),*(undefined1 *)param_2),
                              *(undefined4 *)((int)param_2 + 1),
                              **(undefined4 **)(DAT_10004224 + 0x7e0));
    }
    break;
  case 0xc:
    if (DAT_100041f8 == (FARPROC)0x0) {
      uVar3 = 0;
    }
    else {
      uVar3 = (*DAT_100041f8)(*param_2,param_2[1],**(undefined4 **)(DAT_10004224 + 0x7e0));
    }
    break;
  default:
    uVar3 = 0;
  }
  return uVar3;
}

/* 10002d98  FUN_10002d98  (analyzer) */
short __cdecl FUN_10002d98(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  undefined4 uVar2;
  
  if (DAT_100041f0 != (code *)0x0) {
    for (sVar1 = 0; sVar1 < 8; sVar1 = sVar1 + 1) {
      if (*(int *)(*(int *)(DAT_10004224 + 0x350) + sVar1 * 4) == 0) {
        uVar2 = (*DAT_100041f0)(param_1,param_2,**(undefined4 **)(DAT_10004224 + 0x7e0));
        *(undefined4 *)(*(int *)(DAT_10004224 + 0x350) + sVar1 * 4) = uVar2;
        if (*(int *)(*(int *)(DAT_10004224 + 0x350) + sVar1 * 4) == 0) {
          return -1;
        }
        *(undefined4 *)(*(int *)(DAT_10004224 + 0x7e4) + sVar1 * 8) = 0;
        *(undefined4 *)(*(int *)(DAT_10004224 + 0x7e4) + 4 + sVar1 * 8) = 1;
        return sVar1;
      }
    }
  }
  return -1;
}

/* 10002e70  FUN_10002e70  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10002e70(undefined4 param_1,int param_2)

{
  undefined4 *_Memory;
  undefined4 *puVar1;
  
  if (param_2 == 0) {
    if (DAT_100041d4 < 1) {
      return 0;
    }
    DAT_100041d4 = DAT_100041d4 + -1;
  }
  _DAT_10004b08 = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 == 1) {
    DAT_10004b10 = malloc(0x80);
    if (DAT_10004b10 == (undefined4 *)0x0) {
      return 0;
    }
    *DAT_10004b10 = 0;
    DAT_10004b0c = DAT_10004b10;
    initterm(&DAT_10004000,&DAT_10004004);
    DAT_100041d4 = DAT_100041d4 + 1;
    return 1;
  }
  if ((param_2 == 0) && (DAT_10004b10 != (undefined4 *)0x0)) {
    puVar1 = DAT_10004b0c + -1;
    _Memory = DAT_10004b10;
    if (DAT_10004b10 <= puVar1) {
      do {
        if ((code *)*puVar1 != (code *)0x0) {
          (*(code *)*puVar1)();
          _Memory = DAT_10004b10;
        }
        puVar1 = puVar1 + -1;
      } while (_Memory <= puVar1);
    }
    free(_Memory);
    DAT_10004b10 = (undefined4 *)0x0;
  }
  return 1;
}

/* 10002f40  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */
