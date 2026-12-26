/* sclvideo.ax | Media video filter
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 1c401000  FUN_1c401000  (analyzer) */
undefined4 * __fastcall FUN_1c401000(undefined4 *param_1)

{
  FUN_1c4021a0(param_1 + 1);
  *param_1 = 0;
  param_1[0x13] = 0;
  return param_1;
}

/* 1c401020  FUN_1c401020  (analyzer) */
void __fastcall FUN_1c401020(int param_1)

{
  void *pvStack_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  puStack_8 = &LAB_1c4072fb;
  pvStack_c = ExceptionList;
  local_4 = 0;
  ExceptionList = &pvStack_c;
  if (*(undefined4 **)(param_1 + 0x4c) != (undefined4 *)0x0) {
    ExceptionList = &pvStack_c;
    (**(code **)**(undefined4 **)(param_1 + 0x4c))(1);
    *(undefined4 *)(param_1 + 0x4c) = 0;
  }
  local_4 = 0xffffffff;
  FUN_1c402199(param_1 + 4);
  ExceptionList = pvStack_c;
  return;
}

/* 1c401080  FUN_1c401080  (analyzer) */
void __thiscall FUN_1c401080(void *this,undefined4 param_1)

{
  *(undefined4 *)this = param_1;
  if (*(int **)((int)this + 0x4c) != (int *)0x0) {
    (**(code **)(**(int **)((int)this + 0x4c) + 4))(param_1);
  }
  return;
}

/* 1c4010a0  FUN_1c4010a0  (analyzer) */
bool __thiscall FUN_1c4010a0(void *this,undefined4 *param_1)

{
  char *this_00;
  short sVar1;
  bool bVar2;
  undefined3 extraout_var;
  void *pvVar3;
  int *piVar4;
  int iVar5;
  char *pcVar6;
  char *pcVar7;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 uStack_4;
  
  uStack_4 = 0xffffffff;
  puStack_8 = &LAB_1c407326;
  local_c = ExceptionList;
  this_00 = (char *)((int)this + 4);
  ExceptionList = &local_c;
  bVar2 = FUN_1c402230(param_1,this_00);
  if (CONCAT31(extraout_var,bVar2) == 0) {
    ExceptionList = local_c;
    return true;
  }
  FUN_1c4021c5(this_00,param_1);
  if (*(undefined4 **)((int)this + 0x4c) != (undefined4 *)0x0) {
    (**(code **)**(undefined4 **)((int)this + 0x4c))(1);
    *(undefined4 *)((int)this + 0x4c) = 0;
  }
  iVar5 = 0x10;
  bVar2 = true;
  pcVar6 = "vids";
  pcVar7 = this_00;
  do {
    if (iVar5 == 0) break;
    iVar5 = iVar5 + -1;
    bVar2 = *pcVar6 == *pcVar7;
    pcVar6 = pcVar6 + 1;
    pcVar7 = pcVar7 + 1;
  } while (bVar2);
  if (bVar2) {
    iVar5 = 0x10;
    bVar2 = true;
    pcVar6 = &DAT_1c408320;
    pcVar7 = (char *)((int)this + 0x14);
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      bVar2 = *pcVar6 == *pcVar7;
      pcVar6 = pcVar6 + 1;
      pcVar7 = pcVar7 + 1;
    } while (bVar2);
    if (!bVar2) {
      iVar5 = 0x10;
      bVar2 = true;
      pcVar6 = &DAT_1c408310;
      pcVar7 = (char *)((int)this + 0x14);
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        bVar2 = *pcVar6 == *pcVar7;
        pcVar6 = pcVar6 + 1;
        pcVar7 = pcVar7 + 1;
      } while (bVar2);
      if (!bVar2) {
        iVar5 = 0x10;
        bVar2 = true;
        pcVar6 = &DAT_1c408300;
        pcVar7 = (char *)((int)this + 0x30);
        do {
          if (iVar5 == 0) break;
          iVar5 = iVar5 + -1;
          bVar2 = *pcVar6 == *pcVar7;
          pcVar6 = pcVar6 + 1;
          pcVar7 = pcVar7 + 1;
        } while (bVar2);
        if ((bVar2) && (*(int *)(*(int *)((int)this + 0x48) + 0x40) == 0)) {
          sVar1 = *(short *)(*(int *)((int)this + 0x48) + 0x3e);
          if (sVar1 == 8) {
            pvVar3 = operator_new(0x10c);
            uStack_4 = 0;
            if (pvVar3 != (void *)0x0) {
              piVar4 = FUN_1c401400(pvVar3,*(undefined4 *)this,this_00);
              *(int **)((int)this + 0x4c) = piVar4;
              ExceptionList = local_c;
              return *(int *)((int)this + 0x4c) != 0;
            }
          }
          else {
            if (sVar1 != 0x18) goto LAB_1c401208;
            pvVar3 = operator_new(0x800c);
            uStack_4 = 1;
            if (pvVar3 != (void *)0x0) {
              piVar4 = FUN_1c4015b0(pvVar3,*(undefined4 *)this,this_00);
              *(int **)((int)this + 0x4c) = piVar4;
              ExceptionList = local_c;
              return *(int *)((int)this + 0x4c) != 0;
            }
          }
          *(undefined4 *)((int)this + 0x4c) = 0;
        }
      }
    }
  }
LAB_1c401208:
  ExceptionList = local_c;
  return *(int *)((int)this + 0x4c) != 0;
}

/* 1c401240  FUN_1c401240  (analyzer) */
void __thiscall FUN_1c401240(void *this,undefined4 param_1,undefined4 param_2)

{
  (**(code **)(**(int **)((int)this + 0x4c) + 8))(param_1,param_2);
  return;
}

/* 1c401260  FUN_1c401260  (analyzer) */
undefined4 FUN_1c401260(char *param_1)

{
  short sVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  char *pcVar5;
  bool bVar6;
  
  iVar3 = 0x10;
  bVar6 = true;
  uVar2 = 0x80070057;
  pcVar4 = "vids";
  pcVar5 = param_1;
  do {
    if (iVar3 == 0) break;
    iVar3 = iVar3 + -1;
    bVar6 = *pcVar4 == *pcVar5;
    pcVar4 = pcVar4 + 1;
    pcVar5 = pcVar5 + 1;
  } while (bVar6);
  if (bVar6) {
    iVar3 = 0x10;
    bVar6 = true;
    pcVar4 = &DAT_1c408320;
    pcVar5 = param_1 + 0x10;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      bVar6 = *pcVar4 == *pcVar5;
      pcVar4 = pcVar4 + 1;
      pcVar5 = pcVar5 + 1;
    } while (bVar6);
    if (!bVar6) {
      iVar3 = 0x10;
      bVar6 = true;
      pcVar4 = &DAT_1c408310;
      pcVar5 = param_1 + 0x10;
      do {
        if (iVar3 == 0) break;
        iVar3 = iVar3 + -1;
        bVar6 = *pcVar4 == *pcVar5;
        pcVar4 = pcVar4 + 1;
        pcVar5 = pcVar5 + 1;
      } while (bVar6);
      if (!bVar6) {
        iVar3 = 0x10;
        bVar6 = true;
        pcVar4 = &DAT_1c408300;
        pcVar5 = param_1 + 0x2c;
        do {
          if (iVar3 == 0) break;
          iVar3 = iVar3 + -1;
          bVar6 = *pcVar4 == *pcVar5;
          pcVar4 = pcVar4 + 1;
          pcVar5 = pcVar5 + 1;
        } while (bVar6);
        if (((bVar6) && (*(int *)(*(int *)(param_1 + 0x44) + 0x40) == 0)) &&
           ((sVar1 = *(short *)(*(int *)(param_1 + 0x44) + 0x3e), sVar1 == 8 || (sVar1 == 0x18)))) {
          uVar2 = 0;
        }
      }
    }
  }
  return uVar2;
}

/* 1c4012e0  FUN_1c4012e0  (analyzer) */
void __thiscall FUN_1c4012e0(void *this,undefined4 param_1,undefined4 param_2)

{
  *(undefined ***)this = &PTR_FUN_1c4080f8;
  *(undefined4 *)((int)this + 4) = param_1;
  *(undefined4 *)((int)this + 8) = param_2;
  return;
}

/* 1c401300  FUN_1c401300  (function table) */
undefined4 * __thiscall FUN_1c401300(void *this,byte param_1)

{
  FUN_1c401320(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c401320  FUN_1c401320  (analyzer) */
void __fastcall FUN_1c401320(undefined4 *param_1)

{
  *param_1 = &PTR_FUN_1c4080f8;
  return;
}

/* 1c401330  FUN_1c401330  (function table) */
undefined4 __thiscall FUN_1c401330(void *this,uint param_1,uint param_2,uint param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  byte *pbVar6;
  uint local_10;
  uint local_c;
  uint local_8;
  uint local_4;
  
  uVar4 = param_1 & 0xff;
  iVar3 = 0x7fffffff;
  local_10 = 0x10;
  pbVar6 = (byte *)(*(int *)((int)this + 4) + 0x30);
  do {
    local_c = (uint)*pbVar6;
    local_4 = (uint)pbVar6[2];
    local_8 = (uint)pbVar6[1];
    iVar1 = uVar4 - local_c;
    iVar2 = (param_2 & 0xff) - local_8;
    iVar5 = (param_3 & 0xff) - local_4;
    iVar1 = (iVar1 * iVar1 + iVar2 * iVar2 * 2) * 3 + iVar5 * iVar5;
    if (iVar1 < iVar3) {
      param_1 = local_10 & 0xff;
      iVar3 = iVar1;
    }
    pbVar6 = pbVar6 + 3;
    local_10 = local_10 + 1;
  } while ((int)local_10 < 0x100);
  return CONCAT31((int3)(local_10 >> 8),(undefined1)param_1);
}

/* 1c401400  FUN_1c401400  (analyzer) */
int * __thiscall FUN_1c401400(void *this,undefined4 param_1,undefined4 param_2)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c407338;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  FUN_1c4012e0(this,param_1,param_2);
  local_4 = 0;
  *(undefined ***)this = &PTR_FUN_1c408108;
  FUN_1c401560(this);
  ExceptionList = local_c;
  return this;
}

/* 1c401460  FUN_1c401460  (function table) */
undefined4 * __thiscall FUN_1c401460(void *this,byte param_1)

{
  FUN_1c401480(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c401480  FUN_1c401480  (analyzer) */
void __fastcall FUN_1c401480(undefined4 *param_1)

{
  *param_1 = &PTR_FUN_1c408108;
  FUN_1c401320(param_1);
  return;
}

/* 1c401490  FUN_1c401490  (function table) */
void __thiscall FUN_1c401490(void *this,int param_1)

{
  *(int *)((int)this + 4) = param_1;
  FUN_1c401560(this);
  return;
}

/* 1c4014a0  FUN_1c4014a0  (function table) */
void __thiscall FUN_1c4014a0(void *this,int param_1,int param_2)

{
  short sVar1;
  short sVar2;
  short sVar3;
  undefined1 *puVar4;
  int iVar5;
  short sVar6;
  int iVar7;
  undefined1 *puVar8;
  int local_14;
  
  puVar8 = *(undefined1 **)(param_1 + 0x12);
  iVar5 = *(int *)(*(int *)((int)this + 8) + 0x44);
  sVar1 = *(short *)(param_1 + 4);
  sVar2 = *(short *)(iVar5 + 0x34);
  sVar3 = *(short *)(iVar5 + 0x38);
  if (*(short *)(param_1 + 6) < sVar3) {
    sVar3 = *(short *)(param_1 + 6);
  }
  sVar6 = sVar1;
  if (sVar2 <= sVar1) {
    sVar6 = sVar2;
  }
  if (0 < sVar3) {
    local_14 = (int)sVar3;
    iVar5 = 0;
    do {
      if (0 < sVar6) {
        iVar7 = (int)sVar6;
        puVar4 = puVar8;
        do {
          iVar7 = iVar7 + -1;
          *puVar4 = *(undefined1 *)
                     ((byte)puVar4[(((short)(sVar3 + -1) - iVar5) * ((int)sVar2 + 3U & 0xfffffffc) +
                                   param_2) - (int)puVar8] + 0xc + (int)this);
          puVar4 = puVar4 + 1;
        } while (iVar7 != 0);
      }
      iVar5 = iVar5 + 1;
      puVar8 = puVar8 + sVar1;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  return;
}

/* 1c401560  FUN_1c401560  (analyzer) */
void __fastcall FUN_1c401560(int *param_1)

{
  undefined1 uVar1;
  uint uVar2;
  uint uVar3;
  undefined1 *puVar4;
  
  uVar3 = *(uint *)(*(int *)(param_1[2] + 0x44) + 0x50);
  if (uVar3 == 0) {
    uVar3 = 0x100;
  }
  uVar2 = 0;
  if (uVar3 != 0) {
    puVar4 = (undefined1 *)(*(int *)(param_1[2] + 0x44) + 0x5a);
    do {
      uVar1 = (**(code **)(*param_1 + 0xc))(*puVar4,puVar4[-1],puVar4[-2]);
      *(undefined1 *)(uVar2 + 0xc + (int)param_1) = uVar1;
      uVar2 = uVar2 + 1;
      puVar4 = puVar4 + 4;
    } while (uVar2 < uVar3);
  }
  return;
}

/* 1c4015b0  FUN_1c4015b0  (analyzer) */
int * __thiscall FUN_1c4015b0(void *this,undefined4 param_1,undefined4 param_2)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c407358;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  FUN_1c4012e0(this,param_1,param_2);
  local_4 = 0;
  *(undefined ***)this = &PTR_FUN_1c408118;
  FUN_1c401760(this);
  ExceptionList = local_c;
  return this;
}

/* 1c401610  FUN_1c401610  (function table) */
undefined4 * __thiscall FUN_1c401610(void *this,byte param_1)

{
  FUN_1c401630(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c401630  FUN_1c401630  (analyzer) */
void __fastcall FUN_1c401630(undefined4 *param_1)

{
  *param_1 = &PTR_FUN_1c408118;
  FUN_1c401320(param_1);
  return;
}

/* 1c401640  FUN_1c401640  (function table) */
void __thiscall FUN_1c401640(void *this,int param_1)

{
  *(int *)((int)this + 4) = param_1;
  FUN_1c401760(this);
  return;
}

/* 1c401650  FUN_1c401650  (function table) */
void __thiscall FUN_1c401650(void *this,int param_1,int param_2)

{
  short sVar1;
  short sVar2;
  short sVar3;
  uint uVar4;
  byte *pbVar5;
  undefined1 *puVar6;
  short sVar7;
  byte *pbVar8;
  int iVar9;
  undefined1 *local_18;
  uint local_14;
  uint local_10;
  uint local_8;
  
  iVar9 = *(int *)(*(int *)((int)this + 8) + 0x44);
  sVar1 = *(short *)(param_1 + 4);
  local_18 = *(undefined1 **)(param_1 + 0x12);
  sVar2 = *(short *)(iVar9 + 0x34);
  sVar3 = *(short *)(iVar9 + 0x38);
  sVar7 = *(short *)(param_1 + 6);
  if (sVar3 <= *(short *)(param_1 + 6)) {
    sVar7 = sVar3;
  }
  sVar3 = sVar1;
  if (sVar2 <= sVar1) {
    sVar3 = sVar2;
  }
  if (0 < sVar7) {
    uVar4 = (int)sVar2 + 3U & 0xfffffffc;
    pbVar8 = (byte *)(param_2 + (int)(short)(sVar7 + -1) * uVar4 * 3);
    param_2 = (int)sVar7;
    do {
      if (0 < sVar3) {
        iVar9 = (int)sVar3;
        pbVar5 = pbVar8;
        puVar6 = local_18;
        do {
          local_8 = (uint)(*pbVar5 >> 3);
          local_10 = (uint)(pbVar5[1] >> 3);
          local_14 = (uint)(pbVar5[2] >> 3);
          pbVar5 = pbVar5 + 3;
          iVar9 = iVar9 + -1;
          *puVar6 = *(undefined1 *)((int)this + local_8 + (local_14 * 0x20 + local_10) * 0x20 + 0xc)
          ;
          puVar6 = puVar6 + 1;
        } while (iVar9 != 0);
      }
      pbVar8 = pbVar8 + uVar4 * -3;
      local_18 = local_18 + sVar1;
      param_2 = param_2 + -1;
    } while (param_2 != 0);
  }
  return;
}

/* 1c401760  FUN_1c401760  (analyzer) */
void __fastcall FUN_1c401760(int *param_1)

{
  undefined1 uVar1;
  int iVar2;
  int *piVar3;
  int local_10;
  int local_c;
  
  local_c = 0;
  piVar3 = param_1 + 3;
  do {
    local_10 = 0;
    do {
      iVar2 = 0;
      do {
        uVar1 = (**(code **)(*param_1 + 0xc))
                          ((char)local_c << 3,(char)local_10 << 3,(char)iVar2 << 3);
        *(undefined1 *)(iVar2 + (int)piVar3) = uVar1;
        iVar2 = iVar2 + 1;
      } while (iVar2 < 0x20);
      piVar3 = piVar3 + 8;
      local_10 = local_10 + 1;
    } while (local_10 < 0x20);
    local_c = local_c + 1;
  } while (local_c < 0x20);
  return;
}

/* 1c4017e0  DllRegisterServer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1c4017f0  DllUnregisterServer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1c401800  FUN_1c401800  (function table) */
undefined4 * FUN_1c401800(int param_1)

{
  void *this;
  undefined4 *puVar1;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c40737b;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  this = operator_new(0x1f8);
  local_4 = 0;
  if (this == (void *)0x0) {
    ExceptionList = local_c;
    return (undefined4 *)0x0;
  }
  puVar1 = FUN_1c401880(this,0,param_1);
  ExceptionList = local_c;
  return puVar1;
}

/* 1c401870  FUN_1c401870  (function table) */
undefined ** FUN_1c401870(void)

{
  return &PTR_DAT_1c40a030;
}

/* 1c401880  FUN_1c401880  (analyzer) */
undefined4 * __thiscall FUN_1c401880(void *this,undefined4 param_1,int param_2)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c4073a6;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  FUN_1c4037fb(this,&DAT_1c408138,param_1,param_2);
  local_4 = 0;
  *(undefined ***)((int)this + 0x148) = &PTR_purecall_1c4082c0;
  FUN_1c4021a0((undefined4 *)((int)this + 0x160));
  local_4 = CONCAT31(local_4._1_3_,1);
  FUN_1c401000((undefined4 *)((int)this + 0x1a8));
  *(undefined4 *)((int)this + 0x14c) = 0;
  *(undefined4 *)((int)this + 0x150) = 0;
  *(undefined4 *)((int)this + 0x154) = 0;
  *(undefined4 *)((int)this + 0x158) = 0;
  *(undefined4 *)((int)this + 0x15c) = 0;
  *(undefined ***)this = &PTR_FUN_1c4081f8;
  *(undefined ***)((int)this + 0xc) = &PTR_FUN_1c4081b8;
  *(undefined ***)((int)this + 0x10) = &PTR_FUN_1c4081a0;
  *(undefined ***)((int)this + 200) = &PTR_FUN_1c408178;
  *(undefined ***)((int)this + 0xcc) = &PTR_FUN_1c408160;
  *(undefined ***)((int)this + 0x148) = &PTR_FUN_1c408148;
  ExceptionList = local_c;
  return this;
}

/* 1c401950  FUN_1c401950  (function table) */
void FUN_1c401950(void)

{
  return;
}

/* 1c401960  FUN_1c401960  (function table) */
void FUN_1c401960(int param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)**(undefined4 **)(param_1 + -8))(*(undefined4 **)(param_1 + -8),param_2,param_3);
  return;
}

/* 1c401980  FUN_1c401980  (function table) */
void FUN_1c401980(int param_1)

{
  (**(code **)(**(int **)(param_1 + -8) + 4))(*(int **)(param_1 + -8));
  return;
}

/* 1c401990  FUN_1c401990  (function table) */
void FUN_1c401990(int param_1)

{
  (**(code **)(**(int **)(param_1 + -8) + 8))(*(int **)(param_1 + -8));
  return;
}

/* 1c4019a0  FUN_1c4019a0  (function table) */
int * __thiscall FUN_1c4019a0(void *this,byte param_1)

{
  FUN_1c4019c0(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c4019c0  FUN_1c4019c0  (analyzer) */
void __fastcall FUN_1c4019c0(int *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  int local_4;
  
  puStack_8 = &LAB_1c4073d4;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  *param_1 = (int)&PTR_FUN_1c4081f8;
  param_1[3] = (int)&PTR_FUN_1c4081b8;
  param_1[4] = (int)&PTR_FUN_1c4081a0;
  param_1[0x32] = (int)&PTR_FUN_1c408178;
  param_1[0x33] = (int)&PTR_FUN_1c408160;
  param_1[0x52] = (int)&PTR_FUN_1c408148;
  local_4 = 2;
  if ((void *)param_1[0x53] != (void *)0x0) {
    operator_delete((void *)param_1[0x53]);
    param_1[0x53] = 0;
    param_1[0x54] = 0;
  }
  local_4._0_1_ = 1;
  FUN_1c401020((int)(param_1 + 0x6a));
  local_4 = (uint)local_4._1_3_ << 8;
  FUN_1c402199((int)(param_1 + 0x58));
  local_4 = 0xffffffff;
  FUN_1c4038af(param_1);
  ExceptionList = local_c;
  return;
}

/* 1c401a80  FUN_1c401a80  (function table) */
void FUN_1c401a80(int *param_1,char *param_2,undefined4 *param_3)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = &DAT_1c408128;
  pcVar3 = param_2;
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (bVar4);
  if (!bVar4) {
    FUN_1c40432b(param_1,param_2,param_3);
    return;
  }
  if (param_1 == (int *)0x0) {
    FUN_1c405e3b((int *)0x0,param_3);
    return;
  }
  FUN_1c405e3b(param_1 + 0x52,param_3);
  return;
}

/* 1c401ae0  FUN_1c401ae0  (function table) */
void FUN_1c401ae0(char *param_1)

{
  FUN_1c401260(param_1);
  return;
}

/* 1c401b00  FUN_1c401b00  (function table) */
int __thiscall FUN_1c401b00(void *this,undefined4 *param_1)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  void *pvVar5;
  undefined4 uVar6;
  int3 extraout_var;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c4073e8;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  EnterCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
  local_4 = 0;
  iVar2 = FUN_1c40540d();
  if (-1 < iVar2) {
    if (*(void **)((int)this + 0x14c) != (void *)0x0) {
      operator_delete(*(void **)((int)this + 0x14c));
      *(undefined4 *)((int)this + 0x14c) = 0;
      *(undefined4 *)((int)this + 0x150) = 0;
    }
    iVar3 = FUN_1c402241((int)param_1);
    if (iVar3 != 0) {
      uVar4 = FUN_1c402241((int)param_1);
      pvVar5 = operator_new(uVar4);
      *(void **)((int)this + 0x14c) = pvVar5;
      if (pvVar5 == (void *)0x0) {
        iVar2 = -0x7ff8fff2;
      }
      else {
        uVar6 = FUN_1c402241((int)param_1);
        *(undefined4 *)((int)this + 0x150) = uVar6;
      }
    }
    if (iVar2 == 0) {
      *(undefined4 *)((int)this + 0x15c) = 1;
      FUN_1c4021c5((void *)((int)this + 0x160),param_1);
      bVar1 = FUN_1c4010a0((void *)((int)this + 0x1a8),param_1);
      iVar2 = CONCAT31(extraout_var,bVar1);
      if ((extraout_var < 0) && (*(void **)((int)this + 0x14c) != (void *)0x0)) {
        operator_delete(*(void **)((int)this + 0x14c));
        *(undefined4 *)((int)this + 0x14c) = 0;
        *(undefined4 *)((int)this + 0x150) = 0;
      }
    }
  }
  local_4 = 0xffffffff;
  LeaveCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
  ExceptionList = local_c;
  return iVar2;
}

/* 1c401c20  FUN_1c401c20  (analyzer) */
void __fastcall FUN_1c401c20(undefined4 *param_1)

{
  LeaveCriticalSection((LPCRITICAL_SECTION)*param_1);
  return;
}

/* 1c401c30  FUN_1c401c30  (analyzer) */
int __thiscall FUN_1c401c30(void *this,int *param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int iVar1;
  uint uVar2;
  void *pvVar3;
  undefined4 uVar4;
  uint uVar5;
  undefined4 *unaff_EBP;
  undefined4 *puVar6;
  void *local_14;
  LPCRITICAL_SECTION local_10;
  void *pvStack_c;
  undefined1 *puStack_8;
  int local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c407408;
  pvStack_c = ExceptionList;
  lpCriticalSection = (LPCRITICAL_SECTION)((int)this + 0x94);
  ExceptionList = &pvStack_c;
  local_10 = lpCriticalSection;
  EnterCriticalSection(lpCriticalSection);
  local_4 = 0;
  local_4 = (**(code **)(*param_1 + 0xc))(param_1,&local_14);
  if (-1 < local_4) {
    iVar1 = (**(code **)(*param_1 + 0x2c))(param_1);
    if (*(int *)((int)this + 0x150) < iVar1) {
      operator_delete(*(void **)((int)this + 0x14c));
      *(undefined4 *)((int)this + 0x14c) = 0;
      *(undefined4 *)((int)this + 0x150) = 0;
      uVar2 = (**(code **)(*param_1 + 0x2c))(param_1);
      pvVar3 = operator_new(uVar2);
      *(void **)((int)this + 0x14c) = pvVar3;
      if (pvVar3 == (void *)0x0) {
        pvStack_c = (void *)0xffffffff;
        LeaveCriticalSection(lpCriticalSection);
        ExceptionList = local_14;
        return -0x7ff8fff2;
      }
      uVar4 = (**(code **)(*param_1 + 0x2c))(param_1);
      *(undefined4 *)((int)this + 0x150) = uVar4;
    }
    uVar2 = (**(code **)(*param_1 + 0x2c))(param_1);
    puVar6 = *(undefined4 **)((int)this + 0x14c);
    for (uVar5 = uVar2 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
      *puVar6 = *unaff_EBP;
      unaff_EBP = unaff_EBP + 1;
      puVar6 = puVar6 + 1;
    }
    for (uVar2 = uVar2 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
      *(undefined1 *)puVar6 = *(undefined1 *)unaff_EBP;
      unaff_EBP = (undefined4 *)((int)unaff_EBP + 1);
      puVar6 = (undefined4 *)((int)puVar6 + 1);
    }
    *(undefined4 *)((int)this + 0x154) = 1;
  }
  iVar1 = local_4;
  pvStack_c = (void *)0xffffffff;
  LeaveCriticalSection(lpCriticalSection);
  ExceptionList = local_14;
  return iVar1;
}

/* 1c401d40  FUN_1c401d40  (function table) */
void __thiscall FUN_1c401d40(void *this,int *param_1)

{
  FUN_1c401c30(this,param_1);
  return;
}

/* 1c401d50  FUN_1c401d50  (function table) */
undefined4 FUN_1c401d50(int param_1,undefined4 param_2)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c407428;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + -0xb4));
  local_4 = 0;
  *(undefined4 *)(param_1 + 0x10) = param_2;
  FUN_1c401080((void *)(param_1 + 0x60),param_2);
  local_4 = 0xffffffff;
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + -0xb4));
  ExceptionList = local_c;
  return 0;
}

/* 1c401dc0  FUN_1c401dc0  (function table) */
undefined4 FUN_1c401dc0(int param_1,undefined4 param_2)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c407448;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + -0xb4));
  local_4 = 0;
  if (*(int *)(param_1 + 0xc) != 0) {
    FUN_1c401240((void *)(param_1 + 0x60),param_2,*(undefined4 *)(param_1 + 4));
    *(undefined4 *)(param_1 + 0xc) = 0;
  }
  local_4 = 0xffffffff;
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + -0xb4));
  ExceptionList = local_c;
  return 0;
}

/* 1c401e40  FUN_1c401e40  (function table) */
void FUN_1c401e40(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c401960(param_1 + -4,param_2,param_3);
  return;
}

/* 1c401e50  FUN_1c401e50  (function table) */
void FUN_1c401e50(int param_1)

{
  FUN_1c401980(param_1 + -4);
  return;
}

/* 1c401e60  FUN_1c401e60  (function table) */
void FUN_1c401e60(int param_1)

{
  FUN_1c401990(param_1 + -4);
  return;
}

/* 1c401e70  FUN_1c401e70  (function table) */
void FUN_1c401e70(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c401960(param_1 + -0xbc,param_2,param_3);
  return;
}

/* 1c401e80  FUN_1c401e80  (function table) */
void FUN_1c401e80(int param_1)

{
  FUN_1c401980(param_1 + -0xbc);
  return;
}

/* 1c401e90  FUN_1c401e90  (function table) */
void FUN_1c401e90(int param_1)

{
  FUN_1c401990(param_1 + -0xbc);
  return;
}

/* 1c401ea0  FUN_1c401ea0  (function table) */
void FUN_1c401ea0(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c401960(param_1 + -0xc0,param_2,param_3);
  return;
}

/* 1c401eb0  FUN_1c401eb0  (function table) */
void FUN_1c401eb0(int param_1)

{
  FUN_1c401980(param_1 + -0xc0);
  return;
}

/* 1c401ec0  FUN_1c401ec0  (function table) */
void FUN_1c401ec0(int param_1)

{
  FUN_1c401990(param_1 + -0xc0);
  return;
}

/* 1c401ed0  FUN_1c401ed0  (function table) */
void FUN_1c401ed0(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c401960(param_1 + -0x13c,param_2,param_3);
  return;
}

/* 1c401ee0  FUN_1c401ee0  (function table) */
void FUN_1c401ee0(int param_1)

{
  FUN_1c401980(param_1 + -0x13c);
  return;
}

/* 1c401ef0  FUN_1c401ef0  (function table) */
void FUN_1c401ef0(int param_1)

{
  FUN_1c401990(param_1 + -0x13c);
  return;
}

/* 1c401efd  FUN_1c401efd  (analyzer) */
undefined4 * __thiscall FUN_1c401efd(void *this,undefined4 param_1)

{
  FUN_1c405d24((undefined4 *)((int)this + 4));
  *(undefined4 *)((int)this + 8) = 0;
  *(undefined4 *)((int)this + 4) = param_1;
  *(undefined ***)this = &PTR_FUN_1c4082e8;
  return this;
}

/* 1c401f24  FUN_1c401f24  (function table) */
undefined4 FUN_1c401f24(int *param_1,char *param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  bool bVar5;
  
  if (param_3 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    *param_3 = 0;
    iVar2 = 0x10;
    bVar5 = true;
    pcVar3 = param_2;
    pcVar4 = "";
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (!bVar5) {
      iVar2 = 0x10;
      bVar5 = true;
      pcVar3 = "\x01";
      do {
        if (iVar2 == 0) break;
        iVar2 = iVar2 + -1;
        bVar5 = *param_2 == *pcVar3;
        param_2 = param_2 + 1;
        pcVar3 = pcVar3 + 1;
      } while (bVar5);
      if (!bVar5) {
        return 0x80004002;
      }
    }
    *param_3 = param_1;
    (**(code **)(*param_1 + 4))(param_1);
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c401f76  FUN_1c401f76  (function table) */
undefined4 FUN_1c401f76(int param_1)

{
  *(int *)(param_1 + 8) = *(int *)(param_1 + 8) + 1;
  return *(undefined4 *)(param_1 + 8);
}

/* 1c401f83  FUN_1c401f83  (function table) */
undefined4 FUN_1c401f83(void *param_1)

{
  int *piVar1;
  undefined4 uVar2;
  
  piVar1 = (int *)((int)param_1 + 8);
  *piVar1 = *piVar1 + -1;
  uVar2 = *(undefined4 *)((int)param_1 + 8);
  if (*piVar1 == 0) {
    if (param_1 != (void *)0x0) {
      FUN_1c405d38();
      operator_delete(param_1);
    }
    uVar2 = 0;
  }
  return uVar2;
}

/* 1c401fa9  FUN_1c401fa9  (function table) */
int FUN_1c401fa9(int param_1,int param_2,char *param_3,int param_4)

{
  int iVar1;
  char *pcVar2;
  int *piVar3;
  char *pcVar4;
  bool bVar5;
  undefined1 uStack00000000;
  int local_8;
  
  if (param_4 == 0) {
    local_8 = -0x7fffbffd;
  }
  else {
    if (param_2 != 0) {
      iVar1 = 0x10;
      bVar5 = true;
      pcVar2 = param_3;
      pcVar4 = "";
      do {
        if (iVar1 == 0) break;
        iVar1 = iVar1 + -1;
        bVar5 = *pcVar2 == *pcVar4;
        pcVar2 = pcVar2 + 1;
        pcVar4 = pcVar4 + 1;
      } while (bVar5);
      if (!bVar5) {
        return -0x7fffbffe;
      }
    }
    local_8 = 0;
    if (&uStack00000000 == (undefined1 *)0x8) {
      piVar3 = (int *)0x0;
    }
    else {
      piVar3 = (int *)(**(code **)(*(int *)(param_1 + 4) + 8))(param_2,&local_8);
    }
    if (piVar3 == (int *)0x0) {
      if (-1 < local_8) {
        local_8 = -0x7ff8fff2;
      }
    }
    else if (local_8 < 0) {
      (**(code **)(*piVar3 + 0xc))(1);
    }
    else {
      (**(code **)(*piVar3 + 4))(piVar3);
      local_8 = (**(code **)*piVar3)(piVar3,param_3,param_4);
      (**(code **)(*piVar3 + 8))(piVar3);
    }
  }
  return local_8;
}

/* 1c40203f  FUN_1c40203f  (function table) */
undefined4 FUN_1c40203f(undefined4 param_1,int param_2)

{
  if (param_2 == 0) {
    DAT_1c40a14c = DAT_1c40a14c + -1;
  }
  else {
    DAT_1c40a14c = DAT_1c40a14c + 1;
  }
  return 0;
}

/* 1c402059  DllGetClassObject  (analyzer) */
HRESULT DllGetClassObject(IID *rclsid,IID *riid,LPVOID *ppv)

{
  void *this;
  int *piVar1;
  int iVar2;
  undefined **ppuVar3;
  IID *pIVar4;
  char *pcVar5;
  bool bVar6;
  
                    /* 0x2059  2  DllGetClassObject */
  iVar2 = 0x10;
  bVar6 = true;
  pIVar4 = riid;
  pcVar5 = "";
  do {
    if (iVar2 == 0) break;
    iVar2 = iVar2 + -1;
    bVar6 = (char)pIVar4->Data1 == *pcVar5;
    pIVar4 = (IID *)((int)&pIVar4->Data1 + 1);
    pcVar5 = pcVar5 + 1;
  } while (bVar6);
  if (!bVar6) {
    iVar2 = 0x10;
    bVar6 = true;
    pcVar5 = "\x01";
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar6 = (char)riid->Data1 == *pcVar5;
      riid = (IID *)((int)&riid->Data1 + 1);
      pcVar5 = pcVar5 + 1;
    } while (bVar6);
    if (!bVar6) {
      return -0x7fffbffe;
    }
  }
  riid = (IID *)0x0;
  if (0 < DAT_1c40a05c) {
    ppuVar3 = &PTR_u_SCL_Video_Renderer_1c40a048;
    do {
      bVar6 = true;
      iVar2 = 0x10;
      pcVar5 = ppuVar3[1];
      pIVar4 = rclsid;
      do {
        if (iVar2 == 0) break;
        iVar2 = iVar2 + -1;
        bVar6 = *pcVar5 == (char)pIVar4->Data1;
        pcVar5 = pcVar5 + 1;
        pIVar4 = (IID *)((int)&pIVar4->Data1 + 1);
      } while (bVar6);
      if (bVar6) {
        this = operator_new(0xc);
        if (this == (void *)0x0) {
          piVar1 = (int *)0x0;
        }
        else {
          piVar1 = FUN_1c401efd(this,ppuVar3);
        }
        *ppv = piVar1;
        if (piVar1 == (int *)0x0) {
          return -0x7ff8fff2;
        }
        (**(code **)(*piVar1 + 4))(piVar1);
        return 0;
      }
      riid = (IID *)((int)&riid->Data1 + 1);
      ppuVar3 = ppuVar3 + 5;
    } while ((int)riid < DAT_1c40a05c);
  }
  return -0x7ffbfeef;
}

/* 1c4020f2  FUN_1c4020f2  (analyzer) */
void FUN_1c4020f2(undefined4 param_1)

{
  undefined4 *puVar1;
  int iVar2;
  
  iVar2 = 0;
  if (0 < DAT_1c40a05c) {
    puVar1 = &DAT_1c40a054;
    do {
      if ((code *)*puVar1 != (code *)0x0) {
        (*(code *)*puVar1)(param_1,puVar1[-2]);
      }
      iVar2 = iVar2 + 1;
      puVar1 = puVar1 + 5;
    } while (iVar2 < DAT_1c40a05c);
  }
  return;
}

/* 1c402123  DllCanUnloadNow  (analyzer) */
HRESULT DllCanUnloadNow(void)

{
                    /* 0x2123  1  DllCanUnloadNow */
  if ((DAT_1c40a14c < 1) && (DAT_1c40a154 == 0)) {
    return 0;
  }
  return 1;
}

/* 1c40213c  entry  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 entry(HMODULE param_1,int param_2)

{
  BOOL BVar1;
  undefined4 uVar2;
  
  if (param_2 == 0) {
    uVar2 = 0;
  }
  else {
    if (param_2 != 1) {
      return 1;
    }
    DisableThreadLibraryCalls(param_1);
    _DAT_1c40a0b4 = 1;
    _DAT_1c40a0b8 = 0x94;
    BVar1 = GetVersionExA((LPOSVERSIONINFOA)&DAT_1c40a0b8);
    if (BVar1 != 0) {
      _DAT_1c40a0b4 = DAT_1c40a0c8;
    }
    DAT_1c40a0b0 = param_1;
    uVar2 = 1;
  }
  FUN_1c4020f2(uVar2);
  return 1;
}

/* 1c402199  FUN_1c402199  (analyzer) */
void __fastcall FUN_1c402199(int param_1)

{
  FUN_1c402390(param_1);
  return;
}

/* 1c4021a0  FUN_1c4021a0  (analyzer) */
undefined4 * __fastcall FUN_1c4021a0(undefined4 *param_1)

{
  FUN_1c40224e(param_1);
  return param_1;
}

/* 1c4021ac  FUN_1c4021ac  (analyzer) */
undefined4 * __thiscall FUN_1c4021ac(void *this,undefined4 *param_1)

{
  FUN_1c402390((int)this);
  FUN_1c402335(this,param_1);
  return this;
}

/* 1c4021c5  FUN_1c4021c5  (analyzer) */
void * __thiscall FUN_1c4021c5(void *this,undefined4 *param_1)

{
  FUN_1c4021ac(this,param_1);
  return this;
}

/* 1c4021d7  FUN_1c4021d7  (analyzer) */
undefined4 __thiscall FUN_1c4021d7(void *this,char *param_1)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = this;
  pcVar3 = param_1;
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (bVar4);
  if (bVar4) {
    iVar1 = 0x10;
    bVar4 = true;
    pcVar2 = (char *)((int)this + 0x10);
    pcVar3 = param_1 + 0x10;
    do {
      if (iVar1 == 0) break;
      iVar1 = iVar1 + -1;
      bVar4 = *pcVar2 == *pcVar3;
      pcVar2 = pcVar2 + 1;
      pcVar3 = pcVar3 + 1;
    } while (bVar4);
    if (bVar4) {
      iVar1 = 0x10;
      bVar4 = true;
      pcVar2 = (char *)((int)this + 0x2c);
      pcVar3 = param_1 + 0x2c;
      do {
        if (iVar1 == 0) break;
        iVar1 = iVar1 + -1;
        bVar4 = *pcVar2 == *pcVar3;
        pcVar2 = pcVar2 + 1;
        pcVar3 = pcVar3 + 1;
      } while (bVar4);
      if ((bVar4) && (iVar1 = *(int *)((int)this + 0x40), iVar1 == *(int *)(param_1 + 0x40))) {
        if (iVar1 != 0) {
          bVar4 = true;
          pcVar2 = *(char **)((int)this + 0x44);
          pcVar3 = *(char **)(param_1 + 0x44);
          do {
            if (iVar1 == 0) break;
            iVar1 = iVar1 + -1;
            bVar4 = *pcVar2 == *pcVar3;
            pcVar2 = pcVar2 + 1;
            pcVar3 = pcVar3 + 1;
          } while (bVar4);
          if (!bVar4) {
            return 0;
          }
        }
        return 1;
      }
    }
  }
  return 0;
}

/* 1c402230  FUN_1c402230  (analyzer) */
bool __thiscall FUN_1c402230(void *this,char *param_1)

{
  int iVar1;
  
  iVar1 = FUN_1c4021d7(this,param_1);
  return (bool)('\x01' - (iVar1 != 0));
}

/* 1c402241  FUN_1c402241  (analyzer) */
undefined4 __fastcall FUN_1c402241(int param_1)

{
  if (*(int *)(param_1 + 0x20) == 0) {
    return 0;
  }
  return *(undefined4 *)(param_1 + 0x28);
}

/* 1c40224e  FUN_1c40224e  (analyzer) */
void __fastcall FUN_1c40224e(undefined4 *param_1)

{
  int iVar1;
  undefined4 *puVar2;
  
  puVar2 = param_1;
  for (iVar1 = 0x12; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  param_1[10] = 1;
  param_1[8] = 1;
  return;
}

/* 1c402265  FUN_1c402265  (analyzer) */
undefined4 __fastcall FUN_1c402265(char *param_1)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = param_1;
  pcVar3 = "";
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (bVar4);
  if (!bVar4) {
    iVar1 = 0x10;
    bVar4 = true;
    pcVar2 = param_1 + 0x2c;
    pcVar3 = "";
    do {
      if (iVar1 == 0) break;
      iVar1 = iVar1 + -1;
      bVar4 = *pcVar2 == *pcVar3;
      pcVar2 = pcVar2 + 1;
      pcVar3 = pcVar3 + 1;
    } while (bVar4);
    if (!bVar4) {
      return 0;
    }
  }
  return 1;
}

/* 1c402291  FUN_1c402291  (analyzer) */
undefined4 __thiscall FUN_1c402291(void *this,char *param_1)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  bool bVar5;
  
  iVar2 = 0x10;
  bVar5 = true;
  pcVar3 = param_1;
  pcVar4 = "";
  do {
    if (iVar2 == 0) break;
    iVar2 = iVar2 + -1;
    bVar5 = *pcVar3 == *pcVar4;
    pcVar3 = pcVar3 + 1;
    pcVar4 = pcVar4 + 1;
  } while (bVar5);
  if (bVar5) {
LAB_1c4022ba:
    iVar2 = 0x10;
    bVar5 = true;
    pcVar3 = param_1 + 0x10;
    pcVar4 = "";
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (!bVar5) {
      iVar2 = 0x10;
      bVar5 = true;
      pcVar3 = (char *)((int)this + 0x10);
      pcVar4 = param_1 + 0x10;
      do {
        if (iVar2 == 0) break;
        iVar2 = iVar2 + -1;
        bVar5 = *pcVar3 == *pcVar4;
        pcVar3 = pcVar3 + 1;
        pcVar4 = pcVar4 + 1;
      } while (bVar5);
      if (!bVar5) goto LAB_1c40230d;
    }
    iVar2 = 0x10;
    bVar5 = true;
    pcVar3 = param_1 + 0x2c;
    pcVar4 = "";
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (!bVar5) {
      iVar2 = 0x10;
      bVar5 = true;
      pcVar3 = (char *)((int)this + 0x2c);
      pcVar4 = param_1 + 0x2c;
      do {
        if (iVar2 == 0) break;
        iVar2 = iVar2 + -1;
        bVar5 = *pcVar3 == *pcVar4;
        pcVar3 = pcVar3 + 1;
        pcVar4 = pcVar4 + 1;
      } while (bVar5);
      if ((!bVar5) || (iVar2 = *(int *)((int)this + 0x40), iVar2 != *(int *)(param_1 + 0x40)))
      goto LAB_1c40230d;
      if (iVar2 != 0) {
        bVar5 = true;
        pcVar3 = *(char **)((int)this + 0x44);
        pcVar4 = *(char **)(param_1 + 0x44);
        do {
          if (iVar2 == 0) break;
          iVar2 = iVar2 + -1;
          bVar5 = *pcVar3 == *pcVar4;
          pcVar3 = pcVar3 + 1;
          pcVar4 = pcVar4 + 1;
        } while (bVar5);
        if (!bVar5) goto LAB_1c40230d;
      }
    }
    uVar1 = 1;
  }
  else {
    iVar2 = 0x10;
    bVar5 = true;
    pcVar3 = this;
    pcVar4 = param_1;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (bVar5) goto LAB_1c4022ba;
LAB_1c40230d:
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c40231b  FUN_1c40231b  (analyzer) */
void FUN_1c40231b(LPVOID param_1)

{
  if (param_1 != (LPVOID)0x0) {
    FUN_1c402390((int)param_1);
    CoTaskMemFree(param_1);
  }
  return;
}

/* 1c402335  FUN_1c402335  (analyzer) */
void FUN_1c402335(undefined4 *param_1,undefined4 *param_2)

{
  int *piVar1;
  undefined4 *puVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  undefined4 *puVar6;
  
  puVar2 = param_2;
  puVar6 = param_1;
  for (iVar3 = 0x12; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar6 = *puVar2;
    puVar2 = puVar2 + 1;
    puVar6 = puVar6 + 1;
  }
  if (param_2[0x10] != 0) {
    puVar2 = CoTaskMemAlloc(param_2[0x10]);
    param_1[0x11] = puVar2;
    if (puVar2 == (undefined4 *)0x0) {
      param_1[0x10] = 0;
    }
    else {
      uVar5 = param_1[0x10];
      puVar6 = (undefined4 *)param_2[0x11];
      for (uVar4 = uVar5 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
        *puVar2 = *puVar6;
        puVar6 = puVar6 + 1;
        puVar2 = puVar2 + 1;
      }
      for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *(undefined1 *)puVar2 = *(undefined1 *)puVar6;
        puVar6 = (undefined4 *)((int)puVar6 + 1);
        puVar2 = (undefined4 *)((int)puVar2 + 1);
      }
    }
  }
  piVar1 = (int *)param_1[0xf];
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 4))(piVar1);
  }
  return;
}

/* 1c402390  FUN_1c402390  (analyzer) */
void FUN_1c402390(int param_1)

{
  int *piVar1;
  
  if (*(int *)(param_1 + 0x40) != 0) {
    CoTaskMemFree(*(LPVOID *)(param_1 + 0x44));
    *(undefined4 *)(param_1 + 0x40) = 0;
    *(undefined4 *)(param_1 + 0x44) = 0;
  }
  piVar1 = *(int **)(param_1 + 0x3c);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
    *(undefined4 *)(param_1 + 0x3c) = 0;
  }
  return;
}

/* 1c4023c1  FUN_1c4023c1  (analyzer) */
undefined4 FUN_1c4023c1(HKEY param_1,LPCSTR param_2)

{
  int iVar1;
  undefined4 uVar2;
  LSTATUS LVar3;
  CHAR local_118 [260];
  _FILETIME local_14;
  DWORD local_c;
  HKEY local_8;
  
  iVar1 = lstrlenA(param_2);
  if (iVar1 == 0) {
    uVar2 = 0x80004005;
  }
  else {
    LVar3 = RegOpenKeyExA(param_1,param_2,0,0x2000000,&local_8);
    if (LVar3 == 0) {
      while( true ) {
        local_c = 0x104;
        LVar3 = RegEnumKeyExA(local_8,0,local_118,&local_c,(LPDWORD)0x0,(LPSTR)0x0,(LPDWORD)0x0,
                              &local_14);
        if (LVar3 != 0) break;
        FUN_1c4023c1(local_8,local_118);
      }
      RegCloseKey(local_8);
      RegDeleteKeyA(param_1,param_2);
    }
    uVar2 = 0;
  }
  return uVar2;
}

/* 1c402473  FUN_1c402473  (analyzer) */
uint FUN_1c402473(GUID param_1,uint param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
                 )

{
  uint uVar1;
  int iVar2;
  OLECHAR local_160 [40];
  BYTE local_110 [260];
  HKEY local_c;
  HKEY local_8;
  
  StringFromGUID2(&param_1,local_160,0x27);
  wsprintfA((LPSTR)local_110,"CLSID\\%ls",local_160);
  uVar1 = RegCreateKeyA((HKEY)0x80000000,(LPCSTR)local_110,&local_8);
  if (uVar1 == 0) {
    wsprintfA((LPSTR)local_110,"%ls",param_2);
    param_2 = RegSetValueA(local_8,(LPCSTR)0x0,1,(LPCSTR)local_110,0x104);
    if (param_2 == 0) {
      wsprintfA((LPSTR)local_110,"%ls",param_5);
      uVar1 = RegCreateKeyA(local_8,(LPCSTR)local_110,&local_c);
      if (uVar1 != 0) {
        RegCloseKey(local_8);
        goto LAB_1c402592;
      }
      wsprintfA((LPSTR)local_110,"%ls",param_3);
      iVar2 = lstrlenA((LPCSTR)local_110);
      param_2 = RegSetValueA(local_c,(LPCSTR)0x0,1,(LPCSTR)local_110,iVar2 + 1);
      if (param_2 == 0) {
        wsprintfA((LPSTR)local_110,"%ls",param_4);
        iVar2 = lstrlenA((LPCSTR)local_110);
        uVar1 = RegSetValueExA(local_c,"ThreadingModel",0,1,local_110,iVar2 + 1);
        RegCloseKey(local_8);
        RegCloseKey(local_c);
        return -(uint)(uVar1 != 0) & (uVar1 & 0xffff | 0x80070000);
      }
      RegCloseKey(local_8);
      RegCloseKey(local_c);
    }
    else {
      RegCloseKey(local_8);
    }
    uVar1 = param_2;
  }
LAB_1c402592:
  return uVar1 & 0xffff | 0x80070000;
}

/* 1c4025ff  FUN_1c4025ff  (analyzer) */
undefined4 FUN_1c4025ff(GUID param_1)

{
  CHAR local_158 [260];
  OLECHAR local_54 [40];
  
  StringFromGUID2(&param_1,local_54,0x27);
  wsprintfA(local_158,"CLSID\\%ls",local_54);
  FUN_1c4023c1((HKEY)0x80000000,local_158);
  return 0;
}

/* 1c402648  FUN_1c402648  (analyzer) */
uint FUN_1c402648(void)

{
  DWORD DVar1;
  int iVar2;
  undefined **ppuVar3;
  uint uVar4;
  WCHAR *lpWideCharStr;
  int cchWideChar;
  WCHAR local_318 [260];
  CHAR local_110 [260];
  int *local_c;
  int local_8;
  
  uVar4 = 0;
  DVar1 = GetModuleFileNameA(DAT_1c40a0b0,local_110,0x104);
  if (DVar1 == 0) {
    DVar1 = GetLastError();
    uVar4 = -(uint)(DVar1 != 0) & (DVar1 & 0xffff | 0x80070000);
  }
  else {
    lpWideCharStr = local_318;
    cchWideChar = 0x208;
    iVar2 = lstrlenA(local_110);
    MultiByteToWideChar(0,0,local_110,iVar2 + 1,lpWideCharStr,cchWideChar);
    local_8 = 0;
    if (0 < DAT_1c40a05c) {
      ppuVar3 = &PTR_DAT_1c40a04c;
      do {
        uVar4 = FUN_1c402473(*(GUID *)*ppuVar3,(uint)ppuVar3[-1],local_318,L"Both",L"InprocServer32"
                            );
        if ((int)uVar4 < 0) break;
        if (ppuVar3[1] != (undefined *)0x0) {
          uVar4 = CoCreateInstance((IID *)*ppuVar3,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c408780,&local_c);
          if ((int)uVar4 < 0) {
            if ((uVar4 == 0x80004002) || (uVar4 == 0x80040202)) {
              uVar4 = 0;
            }
          }
          else {
            uVar4 = (**(code **)(*local_c + 0x10))(local_c);
            if (-1 < (int)uVar4) {
              uVar4 = (**(code **)(*local_c + 0xc))(local_c);
            }
            (**(code **)(*local_c + 8))(local_c);
          }
        }
        if ((int)uVar4 < 0) break;
        local_8 = local_8 + 1;
        ppuVar3 = ppuVar3 + 5;
      } while (local_8 < DAT_1c40a05c);
    }
  }
  return uVar4;
}

/* 1c402771  FUN_1c402771  (analyzer) */
int __fastcall FUN_1c402771(int *param_1)

{
  undefined **ppuVar1;
  int iVar2;
  bool bVar3;
  int local_c;
  int *local_8;
  
  iVar2 = 0;
  if (DAT_1c40a05c != 0) {
    ppuVar1 = &PTR_DAT_1c40a04c + (DAT_1c40a05c + -1) * 5;
    local_c = DAT_1c40a05c + -1;
    local_8 = param_1;
    do {
      if (ppuVar1[1] != (undefined *)0x0) {
        iVar2 = CoCreateInstance((IID *)*ppuVar1,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c408780,&local_8);
        if (iVar2 < 0) {
          if ((iVar2 == -0x7fffbffe) || (iVar2 == -0x7ffbfdfe)) {
            iVar2 = 0;
          }
        }
        else {
          iVar2 = (**(code **)(*local_8 + 0x10))(local_8);
          (**(code **)(*local_8 + 8))(local_8);
        }
      }
      if (iVar2 < 0) {
        return iVar2;
      }
      iVar2 = FUN_1c4025ff(*(GUID *)*ppuVar1);
      if (iVar2 < 0) {
        return iVar2;
      }
      ppuVar1 = ppuVar1 + -5;
      bVar3 = local_c != 0;
      local_c = local_c + -1;
    } while (bVar3);
  }
  return iVar2;
}

/* 1c40280f  FUN_1c40280f  (analyzer) */
undefined4 * __thiscall FUN_1c40280f(void *this,undefined4 *param_1,undefined4 param_2,int param_3)

{
  FUN_1c404503(this,param_2,param_3,(LPCRITICAL_SECTION)((int)this + 0x7c),param_1);
  *(undefined4 *)((int)this + 0x50) = 0;
  FUN_1c405e5b((void *)((int)this + 0x54),0);
  FUN_1c405e5b((void *)((int)this + 0x58),1);
  FUN_1c405e5b((void *)((int)this + 0x5c),1);
  *(undefined4 *)((int)this + 0x60) = 0;
  *(undefined4 *)((int)this + 100) = 0;
  *(undefined4 *)((int)this + 0x68) = 0;
  *(undefined4 *)((int)this + 0x6c) = 0;
  *(undefined4 *)((int)this + 0x70) = 0;
  *(undefined4 *)((int)this + 0x74) = 0;
  *(undefined4 *)((int)this + 0x78) = 0;
  InitializeCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
  InitializeCriticalSection((LPCRITICAL_SECTION)((int)this + 0x94));
  *(undefined4 *)((int)this + 0xb8) = 0;
  *(undefined4 *)((int)this + 0xac) = 0;
  *(undefined4 *)((int)this + 0xb0) = 1;
  *(undefined4 *)((int)this + 0xb4) = 0;
  *(undefined4 *)((int)this + 0xbc) = 0;
  *(undefined4 *)((int)this + 0xc0) = 0;
  *(undefined ***)this = &PTR_FUN_1c4083e8;
  *(undefined ***)((int)this + 0xc) = &PTR_FUN_1c4083a8;
  *(undefined ***)((int)this + 0x10) = &PTR_FUN_1c408390;
  SetEvent(*(HANDLE *)((int)this + 0x5c));
  return this;
}

/* 1c4028bf  FUN_1c4028bf  (function table) */
int * __thiscall FUN_1c4028bf(void *this,byte param_1)

{
  FUN_1c4028db(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c4028db  FUN_1c4028db  (analyzer) */
void __fastcall FUN_1c4028db(int *param_1)

{
  *param_1 = (int)&PTR_FUN_1c4083e8;
  param_1[3] = (int)&PTR_FUN_1c4083a8;
  param_1[4] = (int)&PTR_FUN_1c408390;
  FUN_1c403532(param_1);
  FUN_1c40333e((int)param_1);
  if (param_1[0x14] != 0) {
    (**(code **)(*(int *)(param_1[0x14] + 8) + 0xc))(1);
    param_1[0x14] = 0;
  }
  if ((int *)param_1[0x1e] != (int *)0x0) {
    (**(code **)(*(int *)param_1[0x1e] + 0xc))(1);
    param_1[0x1e] = 0;
  }
  DeleteCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x25));
  DeleteCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x1f));
  FUN_1c405e75(param_1 + 0x17);
  FUN_1c405e75(param_1 + 0x16);
  FUN_1c405e75(param_1 + 0x15);
  FUN_1c40454d((int)param_1);
  return;
}

/* 1c40295d  FUN_1c40295d  (function table) */
undefined4 __thiscall FUN_1c40295d(void *this,undefined4 param_1,undefined4 param_2)

{
  LPCRITICAL_SECTION lpCriticalSection;
  undefined4 uVar1;
  void *this_00;
  int iVar2;
  undefined4 *puVar3;
  void *local_8;
  
  lpCriticalSection = (LPCRITICAL_SECTION)((int)this + 0x7c);
  local_8 = this;
  EnterCriticalSection(lpCriticalSection);
  iVar2 = *(int *)((int)this + 0x50);
  if (iVar2 == 0) {
    local_8 = (void *)0x0;
    this_00 = operator_new(0x50);
    if (this_00 == (void *)0x0) {
      puVar3 = (undefined4 *)0x0;
    }
    else {
      iVar2 = (**(code **)(*(int *)this + 0x1c))(0);
      puVar3 = FUN_1c406d00(this_00,0,*(int *)((int)this + 4),&local_8,
                            -(uint)(iVar2 != 0) & iVar2 + 0xcU);
    }
    *(undefined4 **)((int)this + 0x50) = puVar3;
    if (puVar3 == (undefined4 *)0x0) {
      LeaveCriticalSection(lpCriticalSection);
      return 0x8007000e;
    }
    if ((int)local_8 < 0) {
      if (puVar3 != (undefined4 *)0x0) {
        (**(code **)(puVar3[2] + 0xc))(1);
      }
      *(undefined4 *)((int)this + 0x50) = 0;
      LeaveCriticalSection(lpCriticalSection);
      return 0x80004002;
    }
    uVar1 = (**(code **)(*(int *)this + 0x24))(param_1,param_2);
  }
  else {
    uVar1 = (*(code *)**(undefined4 **)(iVar2 + 8))(iVar2 + 8,param_1,param_2);
  }
  LeaveCriticalSection(lpCriticalSection);
  return uVar1;
}

/* 1c402a20  FUN_1c402a20  (function table) */
void FUN_1c402a20(int *param_1,char *param_2,undefined4 *param_3)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = param_2;
  pcVar3 = &DAT_1c408958;
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (bVar4);
  if (!bVar4) {
    iVar1 = 0x10;
    bVar4 = true;
    pcVar2 = param_2;
    pcVar3 = &DAT_1c408948;
    do {
      if (iVar1 == 0) break;
      iVar1 = iVar1 + -1;
      bVar4 = *pcVar2 == *pcVar3;
      pcVar2 = pcVar2 + 1;
      pcVar3 = pcVar3 + 1;
    } while (bVar4);
    if (!bVar4) {
      FUN_1c404485(param_1,param_2,param_3);
      return;
    }
  }
  (**(code **)(*param_1 + 0x24))(param_2,param_3);
  return;
}

/* 1c402a68  FUN_1c402a68  (function table) */
undefined4 __thiscall FUN_1c402a68(void *this,int param_1)

{
  if (param_1 == 1) {
    ResetEvent(*(HANDLE *)((int)this + 0x58));
  }
  else {
    SetEvent(*(HANDLE *)((int)this + 0x58));
  }
  return 0;
}

/* 1c402a85  FUN_1c402a85  (function table) */
undefined4 __fastcall FUN_1c402a85(int *param_1)

{
  DWORD DVar1;
  undefined4 uVar2;
  HANDLE local_c;
  int local_8;
  
  local_c = (HANDLE)param_1[0x16];
  local_8 = param_1[0x15];
  (**(code **)(*param_1 + 0x48))();
  do {
    DVar1 = WaitForMultipleObjects(2,&local_c,0,10000);
  } while (DVar1 == 0x102);
  (**(code **)(*param_1 + 0x4c))();
  if (DVar1 == 0) {
    uVar2 = 0x80040223;
  }
  else {
    FUN_1c402fdd((int)param_1);
    uVar2 = 0;
  }
  return uVar2;
}

/* 1c402adb  FUN_1c402adb  (analyzer) */
void __fastcall FUN_1c402adb(int param_1)

{
  DWORD DVar1;
  UINT Msg;
  WPARAM wParam;
  LPARAM lParam;
  tagMSG local_1c;
  
  while (*(int *)(param_1 + 0xb4) != 0) {
    PeekMessageA(&local_1c,(HWND)0x0,0,0,0);
    Sleep(1);
  }
  DVar1 = GetQueueStatus(8);
  if ((DVar1 >> 0x10 & 8) != 0) {
    lParam = 0;
    wParam = 0;
    Msg = 0;
    DVar1 = GetCurrentThreadId();
    PostThreadMessageA(DVar1,Msg,wParam,lParam);
  }
  return;
}

/* 1c402b2a  FUN_1c402b2a  (function table) */
undefined4 FUN_1c402b2a(int param_1,DWORD param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  DWORD DVar2;
  
  if (param_3 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    DVar2 = FUN_1c406217(*(HANDLE *)(param_1 + 0x50),param_2,(HWND)0x0,0);
    *param_3 = *(undefined4 *)(param_1 + 8);
    if (DVar2 == 0x102) {
      uVar1 = 0x40237;
    }
    else {
      uVar1 = 0;
    }
  }
  return uVar1;
}

/* 1c402b69  FUN_1c402b69  (function table) */
undefined4 __thiscall FUN_1c402b69(void *this,int param_1)

{
  int iVar1;
  
  if (((*(int *)(*(int *)((int)this + 0x78) + 0x18) == 0) || (*(int *)((int)this + 0x70) == 1)) ||
     ((iVar1 = (**(code **)(*(int *)this + 0xa0))(), iVar1 == 1 && (param_1 != 0)))) {
    SetEvent(*(HANDLE *)((int)this + 0x5c));
    return 0;
  }
  ResetEvent(*(HANDLE *)((int)this + 0x5c));
  return 1;
}

/* 1c402bac  FUN_1c402bac  (function table) */
undefined4 FUN_1c402bac(int param_1)

{
  int *piVar1;
  
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x70));
  if (*(int *)(param_1 + 8) != 0) {
    if (*(int *)(*(int *)(param_1 + 0x6c) + 0x18) == 0) {
      *(undefined4 *)(param_1 + 8) = 0;
    }
    else {
      FUN_1c404623(param_1);
      piVar1 = *(int **)(*(int *)(param_1 + 0x6c) + 0x9c);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 0x18))(piVar1);
      }
      piVar1 = (int *)(param_1 + -0xc);
      FUN_1c40356c(piVar1,1);
      (**(code **)(*piVar1 + 0x80))();
      (**(code **)(*piVar1 + 0x28))(0);
      (**(code **)(*piVar1 + 100))();
      (**(code **)(*piVar1 + 0x6c))();
      SetEvent(*(HANDLE *)(param_1 + 0x50));
      FUN_1c402adb((int)piVar1);
      *(undefined4 *)(param_1 + 0x54) = 0;
    }
  }
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x70));
  return 0;
}

/* 1c402c3a  FUN_1c402c3a  (function table) */
int FUN_1c402c3a(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int *this;
  int *piVar1;
  int iVar2;
  int iVar3;
  
  lpCriticalSection = (LPCRITICAL_SECTION)(param_1 + 0x70);
  EnterCriticalSection(lpCriticalSection);
  iVar2 = *(int *)(param_1 + 8);
  if (iVar2 != 1) {
    if (*(int *)(*(int *)(param_1 + 0x6c) + 0x18) != 0) {
      iVar3 = FUN_1c40469e(param_1);
      if (iVar3 < 0) {
        LeaveCriticalSection(lpCriticalSection);
        return iVar3;
      }
      this = (int *)(param_1 + -0xc);
      FUN_1c40356c(this,1);
      (**(code **)(*this + 0x80))();
      (**(code **)(*this + 0x28))(1);
      (**(code **)(*this + 0x6c))();
      FUN_1c4034bc((int)this);
      piVar1 = *(int **)(*(int *)(param_1 + 0x6c) + 0x9c);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 0x14))(piVar1);
      }
      if (iVar2 == 0) {
        *(undefined4 *)(param_1 + 0x54) = 0;
        (**(code **)(*this + 0x70))();
      }
      iVar2 = (**(code **)(*this + 0x30))(iVar2);
      goto LAB_1c402cf1;
    }
    *(undefined4 *)(param_1 + 8) = 1;
  }
  iVar2 = (**(code **)(*(int *)(param_1 + -0xc) + 0x30))(1);
LAB_1c402cf1:
  LeaveCriticalSection(lpCriticalSection);
  return iVar2;
}

/* 1c402d00  FUN_1c402d00  (function table) */
int FUN_1c402d00(int *param_1,int param_2,int param_3)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int *this;
  int *piVar1;
  int iVar2;
  int iVar3;
  
  lpCriticalSection = (LPCRITICAL_SECTION)(param_1 + 0x1c);
  EnterCriticalSection(lpCriticalSection);
  iVar3 = param_1[2];
  if (iVar3 != 2) {
    if (*(int *)(param_1[0x1b] + 0x18) != 0) {
      SetEvent((HANDLE)param_1[0x14]);
      iVar2 = FUN_1c40471a(param_1,param_2,param_3);
      if (iVar2 < 0) {
        LeaveCriticalSection(lpCriticalSection);
        return iVar2;
      }
      this = param_1 + -3;
      (**(code **)(param_1[-3] + 0x28))(1);
      FUN_1c40356c(this,0);
      piVar1 = *(int **)(param_1[0x1b] + 0x9c);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 0x14))(piVar1);
      }
      if (iVar3 == 0) {
        param_1[0x15] = 0;
        (**(code **)(*this + 0x70))();
      }
      iVar3 = (**(code **)(*this + 0x7c))();
      LeaveCriticalSection(lpCriticalSection);
      return iVar3;
    }
    FUN_1c404922(param_1 + -3,1,0,0);
    param_1[2] = 2;
  }
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c402dc5  FUN_1c402dc5  (function table) */
undefined4 FUN_1c402dc5(void)

{
  return 1;
}

/* 1c402dc9  FUN_1c402dc9  (function table) */
undefined4 __thiscall FUN_1c402dc9(void *this,int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  undefined4 uVar1;
  void *this_00;
  undefined4 *puVar2;
  void *local_8;
  
  lpCriticalSection = (LPCRITICAL_SECTION)((int)this + 0x7c);
  local_8 = this;
  EnterCriticalSection(lpCriticalSection);
  local_8 = (void *)0x0;
  if (param_1 == 0) {
    if (*(int *)((int)this + 0x78) == 0) {
      this_00 = operator_new(0xe0);
      if (this_00 == (void *)0x0) {
        puVar2 = (undefined4 *)0x0;
      }
      else {
        puVar2 = FUN_1c403596(this_00,(int)this,&local_8,(short *)&DAT_1c40849c);
      }
      *(undefined4 **)((int)this + 0x78) = puVar2;
    }
    uVar1 = *(undefined4 *)((int)this + 0x78);
    LeaveCriticalSection(lpCriticalSection);
  }
  else {
    LeaveCriticalSection(lpCriticalSection);
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c402e2f  FUN_1c402e2f  (function table) */
undefined4 FUN_1c402e2f(int param_1,ushort *param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  int iVar2;
  int *piVar3;
  
  if (param_3 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    iVar2 = FUN_1c405ed6(param_2,(ushort *)&DAT_1c40849c);
    if (iVar2 == 0) {
      iVar2 = (**(code **)(*(int *)(param_1 + -0xc) + 0x1c))(0);
      piVar3 = (int *)(-(uint)(iVar2 != 0) & iVar2 + 0xcU);
      *param_3 = piVar3;
      (**(code **)(*piVar3 + 4))(piVar3);
      uVar1 = 0;
    }
    else {
      *param_3 = 0;
      uVar1 = 0x80040216;
    }
  }
  return uVar1;
}

/* 1c402e81  EndOfStream  (function table) */
/* Library Function - Single Match
    public: virtual long __thiscall CBaseRenderer::EndOfStream(void)
   
   Library: Visual Studio 2012 Release */

long __thiscall CBaseRenderer::EndOfStream(CBaseRenderer *this)

{
  if ((*(int *)(this + 0x14) != 0) && (*(undefined4 *)(this + 0x70) = 1, *(int *)(this + 0x6c) == 0)
     ) {
    SetEvent(*(HANDLE *)(this + 0x5c));
    if (*(int *)(this + 100) != 0) {
      (**(code **)(*(int *)this + 0x60))();
    }
  }
  return 0;
}

/* 1c402eb1  BeginFlush  (function table) */
/* Library Function - Single Match
    public: virtual long __thiscall CBaseRenderer::BeginFlush(void)
   
   Library: Visual Studio 2012 Release */

long __thiscall CBaseRenderer::BeginFlush(CBaseRenderer *this)

{
  if (*(int *)(this + 0x14) == 1) {
    ResetEvent(*(HANDLE *)(this + 0x5c));
  }
  (**(code **)(*(int *)this + 0x28))(0);
  (**(code **)(*(int *)this + 0x6c))();
  (**(code **)(*(int *)this + 0x70))();
  FUN_1c402adb((int)this);
  return 0;
}

/* 1c402ee5  FUN_1c402ee5  (function table) */
undefined4 __fastcall FUN_1c402ee5(int *param_1)

{
  if (param_1[0x14] != 0) {
    FUN_1c406ea9(param_1[0x14]);
  }
  (**(code **)(*param_1 + 0x28))(1);
  return 0;
}

/* 1c402f01  FUN_1c402f01  (function table) */
undefined4 __fastcall FUN_1c402f01(void *param_1)

{
  FUN_1c40356c(param_1,1);
  *(undefined4 *)((int)param_1 + 0x60) = 0;
  return 0;
}

/* 1c402f15  FUN_1c402f15  (function table) */
undefined4 __fastcall FUN_1c402f15(int *param_1)

{
  if (param_1[0x14] != 0) {
    FUN_1c406ea9(param_1[0x14]);
  }
  (**(code **)(*param_1 + 0x70))();
  return 0;
}

/* 1c402f2f  FUN_1c402f2f  (function table) */
undefined4 __fastcall FUN_1c402f2f(int *param_1)

{
  int *piVar1;
  undefined4 uVar2;
  
  piVar1 = (int *)param_1[0x2b];
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
    param_1[0x2b] = 0;
  }
  if (*(int *)(param_1[0x1e] + 0x18) == 0) {
    uVar2 = 1;
  }
  else if (param_1[5] == 0) {
    FUN_1c40356c(param_1,0);
    (**(code **)(*param_1 + 100))();
    (**(code **)(*param_1 + 0x70))();
    param_1[0x18] = 0;
    uVar2 = 0;
  }
  else {
    uVar2 = 0x80040224;
  }
  return uVar2;
}

/* 1c402f86  FUN_1c402f86  (function table) */
undefined4 __thiscall FUN_1c402f86(void *this,int *param_1,uint *param_2,uint *param_3)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 unaff_ESI;
  
  iVar1 = (**(code **)(*param_1 + 0x14))(param_1,param_2,param_3);
  if (-1 < iVar1) {
    if (((int)param_3[1] <= (int)param_2[1]) &&
       (((int)param_3[1] < (int)param_2[1] || (*param_3 < *param_2)))) {
      return 0x80040228;
    }
    if (*(int *)((int)this + 0x18) != 0) {
      uVar2 = (**(code **)(*(int *)this + 0x5c))(unaff_ESI,param_2,param_3);
      return uVar2;
    }
  }
  return 0;
}

/* 1c402fd7  FUN_1c402fd7  (function table) */
undefined4 FUN_1c402fd7(void)

{
  return 1;
}

/* 1c402fdd  FUN_1c402fdd  (analyzer) */
void __fastcall FUN_1c402fdd(int param_1)

{
  *(undefined4 *)(param_1 + 0x68) = 0;
  return;
}

/* 1c402fe2  FUN_1c402fe2  (function table) */
bool __fastcall FUN_1c402fe2(int param_1)

{
  int iVar1;
  
  iVar1 = *(int *)(param_1 + 0x68);
  if (iVar1 != 0) {
    (**(code **)(**(int **)(param_1 + 0x18) + 0x18))(*(int **)(param_1 + 0x18),iVar1);
    FUN_1c402fdd(param_1);
  }
  ResetEvent(*(HANDLE *)(param_1 + 0x54));
  return iVar1 == 0;
}

/* 1c403011  FUN_1c403011  (function table) */
bool __thiscall FUN_1c403011(void *this,int param_1)

{
  int iVar1;
  undefined1 local_14 [8];
  undefined4 local_c;
  undefined4 local_8;
  
  if (param_1 != 0) {
    iVar1 = (**(code **)(*(int *)this + 0x58))(param_1,&local_c,local_14);
    if (-1 < iVar1) {
      if (iVar1 == 0) {
        SetEvent(*(HANDLE *)((int)this + 0x54));
        return true;
      }
      iVar1 = (**(code **)(**(int **)((int)this + 0x18) + 0x10))
                        (*(int **)((int)this + 0x18),*(undefined4 *)((int)this + 0x20),
                         *(undefined4 *)((int)this + 0x24),local_c,local_8,
                         *(undefined4 *)((int)this + 0x54),(int)this + 0x68);
      return -1 < iVar1;
    }
  }
  return false;
}

/* 1c403074  FUN_1c403074  (function table) */
undefined4 __thiscall FUN_1c403074(void *this,int param_1)

{
  undefined4 uVar1;
  
  if ((param_1 == 0) || (*(int *)((int)this + 100) == 0)) {
    uVar1 = 1;
  }
  else {
    (**(code **)(*(int *)this + 0x38))(param_1);
    (**(code **)(*(int *)this + 0xac))(param_1);
    (**(code **)(*(int *)this + 0x3c))(param_1);
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c4030ad  FUN_1c4030ad  (function table) */
bool __fastcall FUN_1c4030ad(int param_1)

{
  int iVar1;
  
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  iVar1 = *(int *)(param_1 + 0x6c);
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  return iVar1 != 0;
}

/* 1c4030d4  FUN_1c4030d4  (function table) */
undefined4 __fastcall FUN_1c4030d4(int param_1)

{
  int *piVar1;
  undefined4 uVar2;
  
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  piVar1 = *(int **)(param_1 + 0x6c);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 4))(piVar1);
  }
  uVar2 = *(undefined4 *)(param_1 + 0x6c);
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  return uVar2;
}

/* 1c403101  FUN_1c403101  (function table) */
undefined4 __thiscall FUN_1c403101(void *this,int *param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  LPCRITICAL_SECTION lpCriticalSection_00;
  int iVar1;
  undefined4 uVar2;
  
  lpCriticalSection = (LPCRITICAL_SECTION)((int)this + 0x7c);
  EnterCriticalSection(lpCriticalSection);
  *(undefined4 *)((int)this + 0xb4) = 1;
  iVar1 = FUN_1c405936(*(int *)((int)this + 0x78) + 0x98,param_1);
  if (iVar1 == 0) {
    iVar1 = (*(int **)((int)this + 0x78))[0x33];
    if (iVar1 != 0) {
      (**(code **)(**(int **)((int)this + 0x78) + 0x24))(iVar1);
    }
    lpCriticalSection_00 = (LPCRITICAL_SECTION)((int)this + 0x94);
    EnterCriticalSection(lpCriticalSection_00);
    if (((*(int *)((int)this + 0x6c) == 0) && (*(int *)((int)this + 0x70) == 0)) &&
       (*(int *)((int)this + 0x60) == 0)) {
      if (*(void **)((int)this + 0x50) != (void *)0x0) {
        FUN_1c406d94(*(void **)((int)this + 0x50),param_1);
      }
      if ((*(int *)((int)this + 100) == 1) &&
         (iVar1 = (**(code **)(*(int *)this + 0x54))(param_1), iVar1 == 0)) {
        *(undefined4 *)((int)this + 0xb4) = 0;
        LeaveCriticalSection(lpCriticalSection_00);
        LeaveCriticalSection(lpCriticalSection);
        return 0x8004022b;
      }
      *(undefined4 *)((int)this + 0xb8) = *(undefined4 *)(*(int *)((int)this + 0x78) + 0xc0);
      uVar2 = *(undefined4 *)(*(int *)((int)this + 0x78) + 0xc4);
      *(int **)((int)this + 0x6c) = param_1;
      *(undefined4 *)((int)this + 0xbc) = uVar2;
      (**(code **)(*param_1 + 4))(param_1);
      if (*(int *)((int)this + 100) == 0) {
        FUN_1c40356c(this,1);
      }
      LeaveCriticalSection(lpCriticalSection_00);
      LeaveCriticalSection(lpCriticalSection);
      uVar2 = 0;
    }
    else {
      SetEvent(*(HANDLE *)((int)this + 0x5c));
      *(undefined4 *)((int)this + 0xb4) = 0;
      LeaveCriticalSection(lpCriticalSection_00);
      LeaveCriticalSection(lpCriticalSection);
      uVar2 = 0x8000ffff;
    }
  }
  else {
    *(undefined4 *)((int)this + 0xb4) = 0;
    LeaveCriticalSection(lpCriticalSection);
    uVar2 = 0x80004005;
  }
  return uVar2;
}

/* 1c403237  FUN_1c403237  (function table) */
uint __thiscall FUN_1c403237(void *this,undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  undefined4 unaff_retaddr;
  
  uVar1 = (**(code **)(*(int *)this + 0x98))(param_1);
  if ((int)uVar1 < 0) {
    return -(uint)(uVar1 != 0x8004022b) & uVar1;
  }
  if (*(int *)((int)this + 0x14) == 1) {
    (**(code **)(*(int *)this + 0x50))();
    *(undefined4 *)((int)this + 0xb4) = 0;
    EnterCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
    if (*(int *)((int)this + 0x14) == 0) {
      LeaveCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
      return 0;
    }
    *(undefined4 *)((int)this + 0xb4) = 1;
    EnterCriticalSection((LPCRITICAL_SECTION)((int)this + 0x94));
    (**(code **)(*(int *)this + 0x34))(unaff_retaddr);
    LeaveCriticalSection((LPCRITICAL_SECTION)((int)this + 0x94));
    LeaveCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
    SetEvent(*(HANDLE *)((int)this + 0x5c));
  }
  iVar2 = (**(code **)(*(int *)this + 0x2c))();
  if (iVar2 < 0) {
    *(undefined4 *)((int)this + 0xb4) = 0;
  }
  else {
    (**(code **)(*(int *)this + 0x50))();
    *(undefined4 *)((int)this + 0xb4) = 0;
    EnterCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
    if (*(int *)((int)this + 0x14) != 0) {
      EnterCriticalSection((LPCRITICAL_SECTION)((int)this + 0x94));
      (**(code **)(*(int *)this + 0xa8))(*(undefined4 *)((int)this + 0x6c));
      (**(code **)(*(int *)this + 0x70))();
      (**(code **)(*(int *)this + 0x60))();
      (**(code **)(*(int *)this + 0x6c))();
      LeaveCriticalSection((LPCRITICAL_SECTION)((int)this + 0x94));
    }
    LeaveCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
  }
  return 0;
}

/* 1c40333e  FUN_1c40333e  (function table) */
undefined4 __fastcall FUN_1c40333e(int param_1)

{
  int *piVar1;
  
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  piVar1 = *(int **)(param_1 + 0x6c);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
    *(undefined4 *)(param_1 + 0x6c) = 0;
  }
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  return 0;
}

/* 1c403378  FUN_1c403378  (analyzer) */
void __fastcall FUN_1c403378(int *param_1)

{
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x25));
  if (param_1[0x30] != 0) {
    param_1[0x30] = 0;
    (**(code **)(*param_1 + 0x60))();
  }
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x25));
  return;
}

/* 1c4033ac  FUN_1c4033ac  (function table) */
undefined4 __fastcall FUN_1c4033ac(void *param_1)

{
  int *piVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  MMRESULT MVar6;
  undefined4 uVar7;
  void *pvVar8;
  undefined8 uVar9;
  void *local_c;
  void *local_8;
  
  if (((*(int *)((int)param_1 + 0x70) == 0) || (*(int *)((int)param_1 + 0x74) != 0)) ||
     (*(int *)((int)param_1 + 0xc0) != 0)) {
LAB_1c40342a:
    uVar7 = 0;
  }
  else {
    piVar1 = *(int **)((int)param_1 + 0x18);
    local_c = param_1;
    local_8 = param_1;
    if (piVar1 != (int *)0x0) {
      uVar2 = *(uint *)((int)param_1 + 0x20);
      iVar3 = *(int *)((int)param_1 + 0x24);
      uVar4 = *(uint *)((int)param_1 + 0xb8);
      pvVar8 = (void *)(uVar2 + *(uint *)((int)param_1 + 0xb8));
      iVar5 = *(int *)((int)param_1 + 0xbc);
      (**(code **)(*piVar1 + 0xc))(piVar1,&local_c);
      uVar9 = __alldiv((int)pvVar8 - (int)local_c,
                       ((iVar3 + iVar5 + (uint)CARRY4(uVar2,uVar4)) - (int)local_8) -
                       (uint)(pvVar8 < local_c),10000,0);
      if (0x31 < (int)(UINT)uVar9) {
        MVar6 = timeSetEvent((UINT)uVar9,10,&LAB_1c40336c,(DWORD_PTR)param_1,0);
        *(MMRESULT *)((int)param_1 + 0xc0) = MVar6;
        if (MVar6 != 0) goto LAB_1c40342a;
      }
    }
    uVar7 = FUN_1c403431(param_1);
  }
  return uVar7;
}

/* 1c403431  FUN_1c403431  (analyzer) */
undefined4 __fastcall FUN_1c403431(void *param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  undefined4 uVar1;
  
  lpCriticalSection = (LPCRITICAL_SECTION)((int)param_1 + 0x94);
  EnterCriticalSection(lpCriticalSection);
  if (*(int *)((int)param_1 + 100) == 0) {
    LeaveCriticalSection(lpCriticalSection);
    uVar1 = 0;
  }
  else {
    *(undefined4 *)((int)param_1 + 0xc0) = 0;
    if (*(int **)((int)param_1 + 0x50) != (int *)0x0) {
      FUN_1c406ed8(*(int **)((int)param_1 + 0x50));
    }
    *(undefined4 *)((int)param_1 + 0x74) = 1;
    uVar1 = FUN_1c404922(param_1,1,0,0);
    LeaveCriticalSection(lpCriticalSection);
  }
  return uVar1;
}

/* 1c403486  FUN_1c403486  (function table) */
undefined4 __fastcall FUN_1c403486(int param_1)

{
  FUN_1c4034bc(param_1);
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  *(undefined4 *)(param_1 + 0xb8) = 0;
  *(undefined4 *)(param_1 + 0x70) = 0;
  *(undefined4 *)(param_1 + 0x74) = 0;
  *(undefined4 *)(param_1 + 0xbc) = 0;
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  return 0;
}

/* 1c4034bc  FUN_1c4034bc  (analyzer) */
void __fastcall FUN_1c4034bc(int param_1)

{
  if (*(UINT *)(param_1 + 0xc0) != 0) {
    timeKillEvent(*(UINT *)(param_1 + 0xc0));
    *(undefined4 *)(param_1 + 0xc0) = 0;
  }
  return;
}

/* 1c4034d9  FUN_1c4034d9  (function table) */
undefined4 __fastcall FUN_1c4034d9(int *param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  undefined4 uVar1;
  
  lpCriticalSection = (LPCRITICAL_SECTION)(param_1 + 0x25);
  EnterCriticalSection(lpCriticalSection);
  if (param_1[0x19] != 1) {
    param_1[0x19] = 1;
    timeBeginPeriod(1);
    (**(code **)(*param_1 + 0x40))();
    if (param_1[0x1b] == 0) {
      uVar1 = (**(code **)(*param_1 + 0x60))();
      LeaveCriticalSection(lpCriticalSection);
      return uVar1;
    }
    SetEvent((HANDLE)param_1[0x15]);
  }
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c403532  FUN_1c403532  (function table) */
undefined4 __fastcall FUN_1c403532(int *param_1)

{
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x25));
  param_1[0x1d] = 0;
  if (param_1[0x19] == 1) {
    param_1[0x19] = 0;
    (**(code **)(*param_1 + 0x44))();
    timeEndPeriod(1);
  }
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x25));
  return 0;
}

/* 1c40356c  FUN_1c40356c  (analyzer) */
void __thiscall FUN_1c40356c(void *this,undefined4 param_1)

{
  EnterCriticalSection((LPCRITICAL_SECTION)((int)this + 0x94));
  *(undefined4 *)((int)this + 0xb0) = param_1;
  LeaveCriticalSection((LPCRITICAL_SECTION)((int)this + 0x94));
  return;
}

/* 1c403593  FUN_1c403593  (function table) */
void FUN_1c403593(void)

{
  return;
}

/* 1c403596  FUN_1c403596  (analyzer) */
undefined4 * __thiscall FUN_1c403596(void *this,int param_1,undefined4 param_2,short *param_3)

{
  FUN_1c405793(this,0,param_1,param_1 + 0x7c,param_2,param_3);
  *(int *)((int)this + 0xd8) = param_1;
  *(undefined ***)this = &PTR_FUN_1c408530;
  *(undefined ***)((int)this + 0xc) = &PTR_FUN_1c4084e8;
  *(undefined ***)((int)this + 0x10) = &PTR_FUN_1c4084d0;
  *(undefined ***)((int)this + 0x98) = &PTR_FUN_1c4084a8;
  return this;
}

/* 1c4035dd  FUN_1c4035dd  (function table) */
void * __thiscall FUN_1c4035dd(void *this,byte param_1)

{
  FUN_1c4057da((int)this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c4035f9  FUN_1c4035f9  (function table) */
int FUN_1c4035f9(int param_1)

{
  int iVar1;
  LPCRITICAL_SECTION lpCriticalSection;
  LPCRITICAL_SECTION lpCriticalSection_00;
  
  lpCriticalSection = (LPCRITICAL_SECTION)(*(int *)(param_1 + 0xcc) + 0x7c);
  EnterCriticalSection(lpCriticalSection);
  lpCriticalSection_00 = (LPCRITICAL_SECTION)(*(int *)(param_1 + 0xcc) + 0x94);
  EnterCriticalSection(lpCriticalSection_00);
  iVar1 = (**(code **)(*(int *)(param_1 + -0xc) + 0x38))();
  if (iVar1 == 0) {
    iVar1 = (**(code **)(**(int **)(param_1 + 0xcc) + 0x68))();
    if (-1 < iVar1) {
      iVar1 = FUN_1c405738();
    }
  }
  LeaveCriticalSection(lpCriticalSection_00);
  LeaveCriticalSection(lpCriticalSection);
  return iVar1;
}

/* 1c40365f  FUN_1c40365f  (function table) */
undefined4 FUN_1c40365f(int param_1)

{
  undefined4 uVar1;
  LPCRITICAL_SECTION lpCriticalSection;
  LPCRITICAL_SECTION lpCriticalSection_00;
  
  lpCriticalSection_00 = (LPCRITICAL_SECTION)(*(int *)(param_1 + 0xcc) + 0x7c);
  EnterCriticalSection(lpCriticalSection_00);
  lpCriticalSection = (LPCRITICAL_SECTION)(*(int *)(param_1 + 0xcc) + 0x94);
  EnterCriticalSection(lpCriticalSection);
  FUN_1c405b5b(param_1);
  (**(code **)(**(int **)(param_1 + 0xcc) + 0x84))();
  LeaveCriticalSection(lpCriticalSection);
  uVar1 = (**(code **)(**(int **)(param_1 + 0xcc) + 100))();
  LeaveCriticalSection(lpCriticalSection_00);
  return uVar1;
}

/* 1c4036be  FUN_1c4036be  (function table) */
int FUN_1c4036be(int param_1)

{
  int iVar1;
  LPCRITICAL_SECTION lpCriticalSection;
  LPCRITICAL_SECTION lpCriticalSection_00;
  
  lpCriticalSection = (LPCRITICAL_SECTION)(*(int *)(param_1 + 0xcc) + 0x7c);
  EnterCriticalSection(lpCriticalSection);
  lpCriticalSection_00 = (LPCRITICAL_SECTION)(*(int *)(param_1 + 0xcc) + 0x94);
  EnterCriticalSection(lpCriticalSection_00);
  iVar1 = (**(code **)(**(int **)(param_1 + 0xcc) + 0x88))();
  if (-1 < iVar1) {
    iVar1 = FUN_1c405b80(param_1);
  }
  LeaveCriticalSection(lpCriticalSection_00);
  LeaveCriticalSection(lpCriticalSection);
  return iVar1;
}

/* 1c403718  FUN_1c403718  (function table) */
void FUN_1c403718(int param_1,undefined4 param_2)

{
  (**(code **)(**(int **)(param_1 + 0x40) + 0x9c))(param_2);
  return;
}

/* 1c40372e  FUN_1c40372e  (function table) */
void __fastcall FUN_1c40372e(int param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)(param_1 + 0xd8) + 0x8c))();
  if (-1 < iVar1) {
    FUN_1c40544c();
  }
  return;
}

/* 1c40374c  FUN_1c40374c  (function table) */
void __thiscall FUN_1c40374c(void *this,undefined4 param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)((int)this + 0xd8) + 0x94))(param_1);
  if (-1 < iVar1) {
    FUN_1c40540d();
  }
  return;
}

/* 1c403774  FUN_1c403774  (function table) */
undefined4 FUN_1c403774(undefined4 param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  short *psVar2;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    psVar2 = CoTaskMemAlloc(8);
    *param_2 = psVar2;
    if (psVar2 == (short *)0x0) {
      uVar1 = 0x8007000e;
    }
    else {
      FUN_1c405e83(psVar2,(short *)&DAT_1c40849c);
      uVar1 = 0;
    }
  }
  return uVar1;
}

/* 1c4037aa  FUN_1c4037aa  (function table) */
void __thiscall FUN_1c4037aa(void *this,undefined4 param_1)

{
  (**(code **)(**(int **)((int)this + 0xd8) + 0xb0))(param_1);
  return;
}

/* 1c4037bf  FUN_1c4037bf  (function table) */
void __fastcall FUN_1c4037bf(int param_1)

{
                    /* WARNING: Could not recover jumptable at 0x1c4037c7. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(**(int **)(param_1 + 0xd8) + 0x74))();
  return;
}

/* 1c4037ca  FUN_1c4037ca  (function table) */
void __fastcall FUN_1c4037ca(int param_1)

{
                    /* WARNING: Could not recover jumptable at 0x1c4037d2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(**(int **)(param_1 + 0xd8) + 0x78))();
  return;
}

/* 1c4037d5  FUN_1c4037d5  (function table) */
void __thiscall FUN_1c4037d5(void *this,undefined4 *param_1)

{
  int iVar1;
  
  iVar1 = FUN_1c405412(this,param_1);
  if (-1 < iVar1) {
    (**(code **)(**(int **)((int)this + 0xd8) + 0x90))(param_1);
  }
  return;
}

/* 1c4037fb  FUN_1c4037fb  (analyzer) */
undefined4 * __thiscall FUN_1c4037fb(void *this,undefined4 *param_1,undefined4 param_2,int param_3)

{
  FUN_1c40280f(this,param_1,param_2,param_3);
  *(undefined4 *)((int)this + 0xd4) = 0;
  *(undefined4 *)((int)this + 0x108) = 0;
  *(undefined4 *)((int)this + 0x10c) = 0;
  *(undefined ***)this = &PTR_FUN_1c408608;
  *(undefined ***)((int)this + 0xc) = &PTR_FUN_1c4085c8;
  *(undefined ***)((int)this + 0x10) = &PTR_FUN_1c4085b0;
  *(undefined ***)((int)this + 200) = &PTR_FUN_1c408588;
  *(undefined ***)((int)this + 0xcc) = &PTR_FUN_1c408570;
  FUN_1c4038dc((int)this);
  return this;
}

/* 1c40385c  FUN_1c40385c  (function table) */
void FUN_1c40385c(int param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)**(undefined4 **)(param_1 + -8))(*(undefined4 **)(param_1 + -8),param_2,param_3);
  return;
}

/* 1c403873  FUN_1c403873  (function table) */
void FUN_1c403873(int param_1)

{
  (**(code **)(**(int **)(param_1 + -8) + 4))(*(int **)(param_1 + -8));
  return;
}

/* 1c403883  FUN_1c403883  (function table) */
int * __thiscall FUN_1c403883(void *this,byte param_1)

{
  FUN_1c4038af(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c40389f  FUN_1c40389f  (function table) */
void FUN_1c40389f(int param_1)

{
  (**(code **)(**(int **)(param_1 + -8) + 8))(*(int **)(param_1 + -8));
  return;
}

/* 1c4038af  FUN_1c4038af  (analyzer) */
void __fastcall FUN_1c4038af(int *param_1)

{
  *param_1 = (int)&PTR_FUN_1c408608;
  param_1[3] = (int)&PTR_FUN_1c4085c8;
  param_1[4] = (int)&PTR_FUN_1c4085b0;
  param_1[0x32] = (int)&PTR_FUN_1c408588;
  param_1[0x33] = (int)&PTR_FUN_1c408570;
  FUN_1c4028db(param_1);
  return;
}

/* 1c4038dc  FUN_1c4038dc  (function table) */
void __fastcall FUN_1c4038dc(int param_1)

{
  DWORD DVar1;
  
  *(undefined4 *)(param_1 + 0x120) = 0xfffffc18;
  *(undefined4 *)(param_1 + 0x124) = 0xffffffff;
  DVar1 = timeGetTime();
  *(undefined4 *)(param_1 + 0xf4) = 0xffffffff;
  *(DWORD *)(param_1 + 0x140) = DVar1;
  *(undefined4 *)(param_1 + 0xec) = 0xfffb6c20;
  *(undefined4 *)(param_1 + 0x110) = 0;
  *(undefined4 *)(param_1 + 0x118) = 0;
  *(undefined4 *)(param_1 + 0x128) = 0;
  *(undefined4 *)(param_1 + 0x130) = 0;
  *(undefined4 *)(param_1 + 0x100) = 0;
  *(undefined4 *)(param_1 + 0xdc) = 0;
  *(undefined4 *)(param_1 + 0xf8) = 0;
  *(undefined4 *)(param_1 + 0xe0) = 0;
  *(undefined4 *)(param_1 + 0xf0) = 0;
  *(undefined4 *)(param_1 + 0xe4) = 0;
  *(undefined4 *)(param_1 + 0x10c) = 0;
  *(undefined4 *)(param_1 + 0x108) = 0;
  *(undefined4 *)(param_1 + 0x114) = 0;
  *(undefined4 *)(param_1 + 0x11c) = 0;
  *(undefined4 *)(param_1 + 300) = 0;
  *(undefined4 *)(param_1 + 0x13c) = 0;
  *(undefined4 *)(param_1 + 0x138) = 0;
  *(undefined4 *)(param_1 + 0x134) = 0;
  *(undefined4 *)(param_1 + 0xd0) = 0;
  *(undefined4 *)(param_1 + 0xe8) = 0;
  *(undefined4 *)(param_1 + 0xd8) = 0;
  *(undefined4 *)(param_1 + 0x104) = 0;
  return;
}

/* 1c403995  FUN_1c403995  (function table) */
undefined4 FUN_1c403995(void)

{
  return 0x80004001;
}

/* 1c40399d  FUN_1c40399d  (function table) */
undefined4 __fastcall FUN_1c40399d(int *param_1)

{
  (**(code **)(*param_1 + 0xbc))();
  return 0;
}

/* 1c4039a8  FUN_1c4039a8  (function table) */
undefined4 __fastcall FUN_1c4039a8(int param_1)

{
  DWORD DVar1;
  
  DVar1 = timeGetTime();
  *(int *)(param_1 + 0x140) = DVar1 - *(int *)(param_1 + 0x140);
  return 0;
}

/* 1c4039bd  FUN_1c4039bd  (function table) */
void FUN_1c4039bd(void)

{
  return;
}

/* 1c4039be  FUN_1c4039be  (analyzer) */
void __thiscall FUN_1c4039be(void *this,undefined4 param_1,undefined4 param_2)

{
  *(undefined4 *)((int)this + 0x138) = param_1;
  *(undefined4 *)((int)this + 0x13c) = param_2;
  return;
}

/* 1c4039d5  FUN_1c4039d5  (function table) */
void __thiscall FUN_1c4039d5(void *this,int param_1,int param_2)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  
  uVar4 = param_1 / 10000;
  if ((1000 < (int)uVar4) || ((int)uVar4 < -1000)) {
    if (*(int *)((int)this + 0x10c) < 2) {
      uVar4 = 0;
    }
    else {
      uVar4 = (((int)uVar4 < 1) - 1 & 2000) - 1000;
    }
  }
  iVar3 = *(int *)((int)this + 0x10c);
  if (1 < iVar3) {
    puVar1 = (uint *)((int)this + 0x110);
    uVar2 = *puVar1;
    *puVar1 = *puVar1 + uVar4;
    *(int *)((int)this + 0x114) =
         *(int *)((int)this + 0x114) + ((int)uVar4 >> 0x1f) + (uint)CARRY4(uVar2,uVar4);
    uVar4 = uVar4 * uVar4;
    puVar1 = (uint *)((int)this + 0x118);
    uVar2 = *puVar1;
    *puVar1 = *puVar1 + uVar4;
    *(int *)((int)this + 0x11c) =
         *(int *)((int)this + 0x11c) + ((int)uVar4 >> 0x1f) + (uint)CARRY4(uVar2,uVar4);
  }
  if (2 < iVar3) {
    uVar4 = param_2 / 10000;
    if ((1000 < (int)uVar4) || ((int)uVar4 < 0)) {
      uVar4 = 1000;
    }
    puVar1 = (uint *)((int)this + 0x128);
    uVar5 = uVar4 * uVar4;
    uVar2 = *puVar1;
    *puVar1 = *puVar1 + uVar5;
    *(int *)((int)this + 300) =
         *(int *)((int)this + 300) + ((int)uVar5 >> 0x1f) + (uint)CARRY4(uVar2,uVar5);
    puVar1 = (uint *)((int)this + 0x130);
    uVar2 = *puVar1;
    *puVar1 = *puVar1 + uVar4;
    *(int *)((int)this + 0x134) =
         *(int *)((int)this + 0x134) + ((int)uVar4 >> 0x1f) + (uint)CARRY4(uVar2,uVar4);
  }
  *(int *)((int)this + 0x10c) = iVar3 + 1;
  return;
}

/* 1c403a8b  FUN_1c403a8b  (analyzer) */
void __fastcall FUN_1c403a8b(int param_1)

{
  DWORD dwMilliseconds;
  
  if (*(int *)(param_1 + 0xd8) < 1) {
    dwMilliseconds = 0;
  }
  else {
    dwMilliseconds = *(int *)(param_1 + 0xd8) / 10000;
  }
  Sleep(dwMilliseconds);
  return;
}

/* 1c403aa9  FUN_1c403aa9  (function table) */
void __fastcall FUN_1c403aa9(int *param_1)

{
  param_1[0x37] = 0;
  param_1[0x38] = 5000000;
  (**(code **)(*param_1 + 0xb4))(param_1[0x4e],param_1[0x4f]);
  FUN_1c403a8b((int)param_1);
  return;
}

/* 1c403adc  FUN_1c403adc  (function table) */
void __fastcall FUN_1c403adc(int *param_1)

{
  DWORD DVar1;
  
  (**(code **)(*param_1 + 0xb4))(param_1[0x4e],param_1[0x4f]);
  DVar1 = timeGetTime();
  param_1[0x39] = DVar1;
  return;
}

/* 1c403b03  FUN_1c403b03  (function table) */
void __fastcall FUN_1c403b03(int param_1)

{
  DWORD DVar1;
  int iVar2;
  
  DVar1 = timeGetTime();
  iVar2 = (DVar1 - *(int *)(param_1 + 0xe4)) * 10000;
  if ((iVar2 < *(int *)(param_1 + 0xdc) * 2) || (iVar2 < *(int *)(param_1 + 0xe0) * 2)) {
    *(int *)(param_1 + 0xdc) = (iVar2 + *(int *)(param_1 + 0xdc) * 3) / 4;
  }
  *(int *)(param_1 + 0xe0) = iVar2;
  FUN_1c403a8b(param_1);
  return;
}

/* 1c403b57  FUN_1c403b57  (function table) */
undefined4 FUN_1c403b57(int param_1,undefined4 param_2)

{
  *(undefined4 *)(param_1 + -0x20) = param_2;
  return 0;
}

/* 1c403b67  FUN_1c403b67  (function table) */
undefined4 FUN_1c403b67(int param_1,undefined4 param_2,undefined4 param_3,int param_4)

{
  if (param_4 < 1000) {
    *(int *)(param_1 + 0xc) = (int)(0x172dd680 / (longlong)(param_4 + 0xa7)) + -330000;
  }
  else {
    *(undefined4 *)(param_1 + 0xc) = 0;
  }
  return 0;
}

/* 1c403b9b  FUN_1c403b9b  (function table) */
undefined4 __thiscall
FUN_1c403b9b(void *this,uint param_1,uint param_2,undefined4 param_3,undefined4 param_4)

{
  int *piVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  uint *puVar6;
  uint *puVar7;
  undefined8 uVar8;
  uint auStack_40 [2];
  uint local_1c [4];
  undefined4 local_c;
  undefined4 local_8;
  
  local_c = param_3;
  local_8 = param_4;
  iVar3 = *(int *)((int)this + 0xf4);
  if (iVar3 < 0) {
    local_1c[0] = 0;
  }
  else {
    local_1c[0] = (uint)(iVar3 <= *(int *)((int)this + 0xdc) * 2);
  }
  local_1c[1] = 1000;
  if (-1 < iVar3) {
    if (((int)param_2 < 0) || (((int)param_2 < 1 && (param_1 == 0)))) {
      iVar5 = *(int *)((int)this + 0xf0);
      if ((20000 < iVar5) &&
         ((0x7fffffff < param_2 && (((int)param_2 < -1 || (param_1 < 0xffffb1e0)))))) {
        if ((iVar5 < iVar3) && (iVar5 < iVar3 + 20000)) {
          local_1c[1] = (iVar3 / ((iVar3 - iVar5) + 20000)) * 1000;
        }
        else {
          local_1c[1] = 2000;
        }
        if (2000 < (int)local_1c[1]) {
          local_1c[1] = 2000;
        }
      }
    }
    else {
      auStack_40[1] = 0x1c403c02;
      uVar8 = __alldiv(param_1,param_2,10000,0);
      local_1c[1] = 1000 - (int)uVar8;
      if ((int)local_1c[1] < 500) {
        local_1c[1] = 500;
      }
    }
  }
  uVar2 = *(int *)((int)this + 0xdc) / 2;
  local_1c[2] = uVar2 + param_1;
  local_1c[3] = ((int)uVar2 >> 0x1f) + param_2 + (uint)CARRY4(uVar2,param_1);
  if (*(int *)((int)this + 0xac) == 0) {
    iVar3 = (**(code **)**(undefined4 **)(*(int *)((int)this + 0x78) + 0x18))();
    if (-1 < iVar3) {
      *(undefined4 *)((int)this + 0xac) = 0;
    }
  }
  piVar1 = *(int **)((int)this + 0xac);
  if (piVar1 == (int *)0x0) {
    uVar4 = 1;
  }
  else {
    iVar3 = *piVar1;
    puVar6 = local_1c;
    puVar7 = auStack_40;
    for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
      *puVar7 = *puVar6;
      puVar6 = puVar6 + 1;
      puVar7 = puVar7 + 1;
    }
    uVar4 = (**(code **)(iVar3 + 0xc))(piVar1,-(uint)(this != (void *)0x0) & (int)this + 0xcU);
  }
  return uVar4;
}

/* 1c403ce2  FUN_1c403ce2  (function table) */
uint __thiscall FUN_1c403ce2(void *this,int *param_1,uint *param_2,uint *param_3)

{
  uint uVar1;
  uint *puVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  uint uVar7;
  uint *puVar8;
  bool bVar9;
  int *local_20;
  uint local_18;
  uint local_14;
  int local_10;
  int local_c;
  uint local_8;
  
  puVar2 = param_2;
  uVar3 = param_2[1];
  uVar1 = *param_2;
  if ((-1 < (int)uVar3) && ((0 < (int)uVar3 || (79999 < uVar1)))) {
    *param_2 = uVar1 - 80000;
    param_2[1] = uVar3 - (uVar1 < 80000);
    uVar3 = *param_3;
    *param_3 = *param_3 - 80000;
    param_3[1] = (param_3[1] - 1) + (uint)(79999 < uVar3);
  }
  *(uint *)((int)this + 0x100) = *param_2;
  *(uint *)((int)this + 0x104) = param_2[1];
  (**(code **)(**(int **)((int)this + 0x18) + 0xc))(*(int **)((int)this + 0x18),&local_18);
  bVar9 = local_18 < *(uint *)((int)this + 0x20);
  local_18 = local_18 - *(uint *)((int)this + 0x20);
  local_14 = (local_14 - *(int *)((int)this + 0x24)) - (uint)bVar9;
  puVar8 = (uint *)(local_18 - *param_2);
  uVar3 = (local_14 - param_2[1]) - (uint)(local_18 < *param_2);
  if ((uVar3 < 0x80000000) || ((-2 < (int)uVar3 && ((uint *)0xe2329aff < puVar8)))) {
    if (((int)uVar3 < 0) || (((int)uVar3 < 1 && (puVar8 < (uint *)0x1dcd6501)))) {
      param_2 = puVar8;
    }
    else {
      param_2 = (uint *)0x1dcd6500;
    }
  }
  else {
    param_2 = (uint *)0xe2329b00;
  }
  iVar4 = (**(code **)(*(int *)this + 0xc0))(param_2,(int)param_2 >> 0x1f,local_18,local_14);
  local_8 = (uint)(iVar4 == 0);
  *(uint *)((int)this + 0xd4) = local_8;
  local_c = *(int *)((int)this + 0xf8);
  iVar4 = *param_3 - *puVar2;
  if ((local_c / 0x20 + local_c < iVar4) || (iVar4 < local_c - local_c / 0x20)) {
    *(int *)((int)this + 0xf4) = iVar4;
    *(int *)((int)this + 0xf8) = iVar4;
  }
  if (((local_8 != 0) && (iVar5 = (**(code **)(*param_1 + 0x3c))(param_1), iVar5 == 0)) ||
     (local_8 = 0, *(int *)((int)this + 0xd0) == -1)) {
    local_8 = 1;
  }
  if ((int)param_2 < 1) {
    iVar5 = *(int *)((int)this + 0xe8);
    if (((int)param_2 < iVar5) && (local_8 == 0)) {
      *(int *)((int)this + 0xe8) = iVar5 - iVar5 / 8;
    }
    else {
      *(uint **)((int)this + 0xe8) = param_2;
    }
  }
  else {
    *(undefined4 *)((int)this + 0xe8) = 0;
  }
  if ((int)param_2 < 0) {
    iVar5 = -(int)param_2;
  }
  else {
    iVar5 = 0;
  }
  local_10 = *(int *)((int)this + 0xf0) * 3;
  local_c = (local_10 + iVar5) / 4;
  piVar6 = (int *)(local_18 - *(uint *)((int)this + 0x120));
  iVar5 = (local_14 - *(int *)((int)this + 0x124)) - (uint)(local_18 < *(uint *)((int)this + 0x120))
  ;
  local_20 = piVar6;
  if ((-1 < iVar5) && ((0 < iVar5 || ((int *)0x989680 < piVar6)))) {
    local_20 = (int *)0x989680;
  }
  param_1 = local_20;
  if (*(int *)((int)this + 0xf4) < *(int *)((int)this + 0xdc) * 3) {
    if (*(int *)((int)this + 0xd4) == 0) {
      bVar9 = (int)param_2 * 2 < iVar4;
    }
    else {
      bVar9 = (int)param_2 <= iVar4 * 4;
    }
    if ((((!bVar9) && (*(int *)((int)this + 0xf0) < 0x13881)) && (iVar5 < 1)) &&
       ((iVar5 < 0 || (piVar6 < (int *)0x989681)))) {
      *(undefined4 *)((int)this + 0xd0) = 0xffffffff;
      *(int *)((int)this + 0xf0) = local_c;
      return 0x80004005;
    }
  }
  bVar9 = false;
  if (local_8 == 0) {
    if ((iVar4 / 0x10 + iVar4 < *(int *)((int)this + 0xf4)) && (iVar4 * -10 < (int)param_2)) {
      bVar9 = true;
    }
  }
  else {
    bVar9 = true;
  }
  if ((int)param_2 < -9000000) {
    bVar9 = false;
  }
  if (bVar9) {
    *(undefined4 *)((int)this + 0xd0) = 0;
    *(int *)((int)this + 0xf0) = local_10 / 4;
    *(int *)((int)this + 0xf4) = ((int)local_20 + *(int *)((int)this + 0xf4) * 3) / 4;
    FUN_1c4039be(this,param_2,local_20);
    *(uint *)((int)this + 0x120) = local_18;
    *(uint *)((int)this + 0x124) = local_14;
    if ((int)param_2 < *(int *)((int)this + 0xe8)) {
      *(uint **)((int)this + 0xe8) = param_2;
    }
    param_3 = (uint *)0x0;
  }
  else {
    *(int *)((int)this + 0xd0) = *(int *)((int)this + 0xd0) + 1;
    *(int *)((int)this + 0xf4) = iVar4;
    uVar3 = *(uint *)((int)this + 0xe8);
    if ((int)*(uint *)((int)this + 0xe8) < -iVar4) {
      uVar3 = -iVar4;
    }
    uVar1 = *puVar2;
    *puVar2 = *puVar2 + uVar3;
    puVar2[1] = puVar2[1] + ((int)uVar3 >> 0x1f) + (uint)CARRY4(uVar1,uVar3);
    param_3 = (uint *)(uint)(0 < -(int)param_2);
    *(int *)((int)this + 0xf0) = local_c;
    if (param_3 == (uint *)0x1) {
      uVar1 = *puVar2;
      uVar3 = puVar2[1];
      param_1 = (int *)(uVar1 - *(uint *)((int)this + 0x120));
      uVar7 = (uVar3 - *(int *)((int)this + 0x124)) - (uint)(uVar1 < *(uint *)((int)this + 0x120));
      if ((uVar7 < 0x80000000) || ((-2 < (int)uVar7 && ((int *)0xe2329aff < param_1)))) {
        if ((-1 < (int)uVar7) && ((0 < (int)uVar7 || ((int *)0x1dcd6500 < param_1)))) {
          param_1 = (int *)0x1dcd6500;
        }
      }
      else {
        param_1 = (int *)0xe2329b00;
      }
      *(uint *)((int)this + 0x120) = uVar1;
    }
    else {
      *(uint *)((int)this + 0x120) = local_18;
      uVar3 = local_14;
    }
    *(uint *)((int)this + 0x124) = uVar3;
    if (0 < -(int)param_2) {
      param_2 = (uint *)(*puVar2 - *(uint *)((int)this + 0x100));
      uVar3 = (puVar2[1] - *(int *)((int)this + 0x104)) -
              (uint)(*puVar2 < *(uint *)((int)this + 0x100));
      if ((uVar3 < 0x80000000) || ((-2 < (int)uVar3 && ((uint *)0xe2329aff < param_2)))) {
        if ((-1 < (int)uVar3) && ((0 < (int)uVar3 || ((uint *)0x1dcd6500 < param_2)))) {
          param_2 = (uint *)0x1dcd6500;
        }
      }
      else {
        param_2 = (uint *)0xe2329b00;
      }
    }
    FUN_1c4039be(this,param_2,param_1);
  }
  return (uint)param_3;
}

/* 1c4040b7  FUN_1c4040b7  (function table) */
void FUN_1c4040b7(void)

{
  return;
}

/* 1c4040ba  FUN_1c4040ba  (function table) */
undefined4 FUN_1c4040ba(void)

{
  return 0;
}

/* 1c4040bd  FUN_1c4040bd  (function table) */
void FUN_1c4040bd(void)

{
  return;
}

/* 1c4040be  FUN_1c4040be  (function table) */
bool __thiscall FUN_1c4040be(void *this,int param_1)

{
  bool bVar1;
  undefined3 extraout_var;
  
  bVar1 = FUN_1c403011(this,param_1);
  bVar1 = CONCAT31(extraout_var,bVar1) != 0;
  if (!bVar1) {
    *(int *)((int)this + 0x108) = *(int *)((int)this + 0x108) + 1;
  }
  return bVar1;
}

/* 1c4040dd  FUN_1c4040dd  (function table) */
undefined4 FUN_1c4040dd(int param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + -0x4c));
    *param_2 = *(undefined4 *)(param_1 + 0x40);
    LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + -0x4c));
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c404111  FUN_1c404111  (function table) */
undefined4 FUN_1c404111(int param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + -0x4c));
    *param_2 = *(undefined4 *)(param_1 + 0x44);
    LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + -0x4c));
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c404145  FUN_1c404145  (function table) */
undefined4 FUN_1c404145(int param_1,int *param_2)

{
  undefined4 uVar1;
  DWORD DVar2;
  int iVar3;
  
  if (param_2 == (int *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + -0x4c));
    if (*(int *)(param_1 + -100) == 0) {
      iVar3 = *(int *)(param_1 + 0x78);
    }
    else {
      DVar2 = timeGetTime();
      iVar3 = DVar2 - *(int *)(param_1 + 0x78);
    }
    if (iVar3 < 1) {
      *param_2 = 0;
    }
    else {
      iVar3 = MulDiv(100000,*(int *)(param_1 + 0x44),iVar3);
      *param_2 = iVar3;
    }
    LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + -0x4c));
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c4041a2  FUN_1c4041a2  (function table) */
undefined4 FUN_1c4041a2(int param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  uint uVar2;
  undefined8 uVar3;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + -0x4c));
    if ((*(int *)(param_1 + -0xb0) == 0) || (*(int *)(param_1 + 0x44) < 2)) {
      *param_2 = 0;
    }
    else {
      uVar2 = *(int *)(param_1 + 0x44) - 1;
      uVar3 = __alldiv(*(uint *)(param_1 + 0x48),*(uint *)(param_1 + 0x4c),uVar2,(int)uVar2 >> 0x1f)
      ;
      *param_2 = (int)uVar3;
    }
    LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + -0x4c));
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c4041f8  FUN_1c4041f8  (analyzer) */
int FUN_1c4041f8(int param_1)

{
  int iVar1;
  
  iVar1 = 1;
  if (param_1 < 0x40000001) {
    if (1 < param_1) {
      do {
        iVar1 = iVar1 * 2;
      } while (iVar1 * iVar1 < param_1);
    }
    if (param_1 == 0) {
      iVar1 = 0;
    }
    else {
      iVar1 = (iVar1 * iVar1 + param_1) / (iVar1 * 2);
      if ((-1 < iVar1) && (iVar1 = (iVar1 * iVar1 + param_1) / (iVar1 * 2), -1 < iVar1)) {
        iVar1 = (iVar1 * iVar1 + param_1) / (iVar1 * 2);
      }
    }
  }
  else {
    iVar1 = 0x8000;
  }
  return iVar1;
}

/* 1c40425a  FUN_1c40425a  (analyzer) */
undefined4 __thiscall
FUN_1c40425a(void *this,uint param_1,int *param_2,uint param_3,int param_4,uint param_5,uint param_6
            )

{
  undefined4 uVar1;
  int iVar2;
  longlong lVar3;
  undefined8 uVar4;
  
  if (param_2 == (int *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    EnterCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
    if ((*(int *)((int)this + 0x18) == 0) || ((int)param_1 < 2)) {
      *param_2 = 0;
    }
    else {
      lVar3 = FUN_1c405f21(param_5,param_6,param_5,param_6,param_1,(int)param_1 >> 0x1f,0,0);
      uVar4 = __alldiv(param_3 - (uint)lVar3,
                       (param_4 - (int)((ulonglong)lVar3 >> 0x20)) - (uint)(param_3 < (uint)lVar3),
                       param_1 - 1,(int)(param_1 - 1) >> 0x1f);
      iVar2 = FUN_1c4041f8((int)uVar4);
      *param_2 = iVar2;
    }
    LeaveCriticalSection((LPCRITICAL_SECTION)((int)this + 0x7c));
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c4042dc  FUN_1c4042dc  (function table) */
void FUN_1c4042dc(int param_1,int *param_2)

{
  FUN_1c40425a((void *)(param_1 + -200),*(int *)(param_1 + 0x44) - 1,param_2,
               *(uint *)(param_1 + 0x50),*(int *)(param_1 + 0x54),*(uint *)(param_1 + 0x48),
               *(uint *)(param_1 + 0x4c));
  return;
}

/* 1c404303  FUN_1c404303  (function table) */
void FUN_1c404303(int param_1,int *param_2)

{
  FUN_1c40425a((void *)(param_1 + -200),*(int *)(param_1 + 0x44) - 2,param_2,
               *(uint *)(param_1 + 0x60),*(int *)(param_1 + 100),*(uint *)(param_1 + 0x68),
               *(uint *)(param_1 + 0x6c));
  return;
}

/* 1c40432b  FUN_1c40432b  (function table) */
void FUN_1c40432b(int *param_1,char *param_2,undefined4 *param_3)

{
  int *piVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  bool bVar5;
  
  iVar2 = 0x10;
  bVar5 = true;
  pcVar3 = param_2;
  pcVar4 = &DAT_1c408988;
  do {
    if (iVar2 == 0) break;
    iVar2 = iVar2 + -1;
    bVar5 = *pcVar3 == *pcVar4;
    pcVar3 = pcVar3 + 1;
    pcVar4 = pcVar4 + 1;
  } while (bVar5);
  if (bVar5) {
    piVar1 = param_1 + 0x32;
  }
  else {
    iVar2 = 0x10;
    bVar5 = true;
    pcVar3 = param_2;
    pcVar4 = &DAT_1c408978;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (!bVar5) {
      FUN_1c402a20(param_1,param_2,param_3);
      return;
    }
    piVar1 = param_1 + 0x33;
  }
  FUN_1c405e3b((int *)(-(uint)(param_1 != (int *)0x0) & (uint)piVar1),param_3);
  return;
}

/* 1c40438d  FUN_1c40438d  (function table) */
void FUN_1c40438d(int *param_1,undefined4 *param_2,short *param_3)

{
  int *piVar1;
  
  piVar1 = param_1;
  if ((param_2 == (undefined4 *)0x0) && (param_1[0xd] != 0)) {
    (**(code **)*param_1)(param_1,&DAT_1c408998,&param_1);
    FUN_1c404922(piVar1 + -3,0x15,param_1,0);
    (**(code **)(*param_1 + 8))(param_1);
  }
  FUN_1c40488e((int)piVar1,param_2,param_3);
  return;
}

/* 1c4043d7  FUN_1c4043d7  (function table) */
void FUN_1c4043d7(int param_1)

{
  FUN_1c40389f(param_1 + -4);
  return;
}

/* 1c4043e1  FUN_1c4043e1  (function table) */
void FUN_1c4043e1(int param_1)

{
  FUN_1c403873(param_1 + -4);
  return;
}

/* 1c4043eb  FUN_1c4043eb  (function table) */
void FUN_1c4043eb(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c40385c(param_1 + -0xbc,param_2,param_3);
  return;
}

/* 1c4043f8  FUN_1c4043f8  (function table) */
void FUN_1c4043f8(int param_1)

{
  FUN_1c403873(param_1 + -0xbc);
  return;
}

/* 1c404405  FUN_1c404405  (function table) */
void FUN_1c404405(int param_1)

{
  FUN_1c40389f(param_1 + -0xbc);
  return;
}

/* 1c404412  FUN_1c404412  (function table) */
void FUN_1c404412(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c40385c(param_1 + -0xc0,param_2,param_3);
  return;
}

/* 1c40441f  FUN_1c40441f  (function table) */
void FUN_1c40441f(int param_1)

{
  FUN_1c403873(param_1 + -0xc0);
  return;
}

/* 1c40442c  FUN_1c40442c  (function table) */
void FUN_1c40442c(int param_1)

{
  FUN_1c40389f(param_1 + -0xc0);
  return;
}

/* 1c404439  FUN_1c404439  (function table) */
void FUN_1c404439(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c40385c(param_1 + -4,param_2,param_3);
  return;
}

/* 1c404443  FUN_1c404443  (function table) */
void FUN_1c404443(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c40385c(param_1 + -0x8c,param_2,param_3);
  return;
}

/* 1c404450  FUN_1c404450  (function table) */
void FUN_1c404450(int param_1)

{
  FUN_1c403873(param_1 + -0x8c);
  return;
}

/* 1c40445d  FUN_1c40445d  (function table) */
void FUN_1c40445d(int param_1)

{
  FUN_1c40389f(param_1 + -0x8c);
  return;
}

/* 1c40446a  FUN_1c40446a  (analyzer) */
void FUN_1c40446a(LPVOID *param_1)

{
  CoCreateInstance((IID *)&DAT_1c4089a8,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c4089b8,param_1);
  return;
}

/* 1c404485  FUN_1c404485  (analyzer) */
void FUN_1c404485(int *param_1,char *param_2,undefined4 *param_3)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  char *pcVar5;
  bool bVar6;
  
  iVar3 = 0x10;
  bVar6 = true;
  iVar2 = iVar3;
  pcVar4 = param_2;
  pcVar5 = &DAT_1c408998;
  do {
    if (iVar2 == 0) break;
    iVar2 = iVar2 + -1;
    bVar6 = *pcVar4 == *pcVar5;
    pcVar4 = pcVar4 + 1;
    pcVar5 = pcVar5 + 1;
  } while (bVar6);
  if (!bVar6) {
    bVar6 = true;
    iVar2 = iVar3;
    pcVar4 = param_2;
    pcVar5 = &DAT_1c4089e8;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar6 = *pcVar4 == *pcVar5;
      pcVar4 = pcVar4 + 1;
      pcVar5 = pcVar5 + 1;
    } while (bVar6);
    if (!bVar6) {
      bVar6 = true;
      iVar2 = iVar3;
      pcVar4 = param_2;
      pcVar5 = "\f\x01";
      do {
        if (iVar2 == 0) break;
        iVar2 = iVar2 + -1;
        bVar6 = *pcVar4 == *pcVar5;
        pcVar4 = pcVar4 + 1;
        pcVar5 = pcVar5 + 1;
      } while (bVar6);
      if (!bVar6) {
        bVar6 = true;
        pcVar4 = param_2;
        pcVar5 = &DAT_1c408780;
        do {
          if (iVar3 == 0) break;
          iVar3 = iVar3 + -1;
          bVar6 = *pcVar4 == *pcVar5;
          pcVar4 = pcVar4 + 1;
          pcVar5 = pcVar5 + 1;
        } while (bVar6);
        if (!bVar6) {
          FUN_1c405da5(param_1,param_2,param_3);
          return;
        }
        piVar1 = param_1 + 4;
        goto LAB_1c4044e5;
      }
    }
  }
  piVar1 = param_1 + 3;
LAB_1c4044e5:
  FUN_1c405e3b((int *)(-(uint)(param_1 != (int *)0x0) & (uint)piVar1),param_3);
  return;
}

/* 1c404503  FUN_1c404503  (analyzer) */
void * __thiscall
FUN_1c404503(void *this,undefined4 param_1,int param_2,undefined4 param_3,undefined4 *param_4)

{
  FUN_1c405d79(this,param_1,param_2);
  *(undefined4 *)((int)this + 0x14) = 0;
  *(undefined4 *)((int)this + 0x18) = 0;
  *(undefined4 *)((int)this + 0x20) = 0;
  *(undefined4 *)((int)this + 0x24) = 0;
  *(undefined4 *)((int)this + 0x28) = *param_4;
  *(undefined4 *)((int)this + 0x2c) = param_4[1];
  *(undefined4 *)((int)this + 0x30) = param_4[2];
  *(undefined4 *)((int)this + 0x34) = param_4[3];
  *(undefined4 *)((int)this + 0x3c) = 0;
  *(undefined4 *)((int)this + 0x40) = 0;
  *(undefined4 *)((int)this + 0x44) = 0;
  *(undefined4 *)((int)this + 0x38) = param_3;
  *(undefined4 *)((int)this + 0x48) = 1;
  return this;
}

/* 1c40454d  FUN_1c40454d  (analyzer) */
void __fastcall FUN_1c40454d(int param_1)

{
  int *piVar1;
  
  if (*(void **)(param_1 + 0x3c) != (void *)0x0) {
    operator_delete(*(void **)(param_1 + 0x3c));
  }
  piVar1 = *(int **)(param_1 + 0x18);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
    *(undefined4 *)(param_1 + 0x18) = 0;
  }
  FUN_1c405d38();
  return;
}

/* 1c404581  FUN_1c404581  (function table) */
undefined4 FUN_1c404581(int param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    uVar1 = 0;
    *param_2 = *(undefined4 *)(param_1 + 0x1c);
    param_2[1] = *(undefined4 *)(param_1 + 0x20);
    param_2[2] = *(undefined4 *)(param_1 + 0x24);
    param_2[3] = *(undefined4 *)(param_1 + 0x28);
  }
  return uVar1;
}

/* 1c4045a4  FUN_1c4045a4  (function table) */
undefined4 FUN_1c4045a4(int param_1,int *param_2)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int *piVar1;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x2c);
  EnterCriticalSection(lpCriticalSection);
  if (param_2 != (int *)0x0) {
    (**(code **)(*param_2 + 4))(param_2);
  }
  piVar1 = *(int **)(param_1 + 0xc);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
  }
  *(int **)(param_1 + 0xc) = param_2;
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c4045e2  FUN_1c4045e2  (function table) */
undefined4 FUN_1c4045e2(int param_1,undefined4 *param_2)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int *piVar1;
  undefined4 uVar2;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar2 = 0x80004003;
  }
  else {
    lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x2c);
    EnterCriticalSection(lpCriticalSection);
    piVar1 = *(int **)(param_1 + 0xc);
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 4))(piVar1);
    }
    *param_2 = *(undefined4 *)(param_1 + 0xc);
    LeaveCriticalSection(lpCriticalSection);
    uVar2 = 0;
  }
  return uVar2;
}

/* 1c404623  FUN_1c404623  (analyzer) */
int FUN_1c404623(int param_1)

{
  int *piVar1;
  LPCRITICAL_SECTION lpCriticalSection;
  int iVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  int local_8;
  
  iVar2 = param_1;
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x2c);
  EnterCriticalSection(lpCriticalSection);
  local_8 = 0;
  if (*(int *)(param_1 + 8) != 0) {
    piVar1 = (int *)(param_1 + -0xc);
    iVar3 = (**(code **)(*(int *)(param_1 + -0xc) + 0x18))();
    param_1 = 0;
    if (0 < iVar3) {
      do {
        piVar4 = (int *)(**(code **)(*piVar1 + 0x1c))(param_1);
        if (((piVar4[6] != 0) && (iVar5 = (**(code **)(*piVar4 + 0x18))(), iVar5 < 0)) &&
           (-1 < local_8)) {
          local_8 = iVar5;
        }
        param_1 = param_1 + 1;
      } while (param_1 < iVar3);
    }
  }
  *(undefined4 *)(iVar2 + 8) = 0;
  LeaveCriticalSection(lpCriticalSection);
  return local_8;
}

/* 1c40469e  FUN_1c40469e  (analyzer) */
int FUN_1c40469e(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int iVar1;
  int *piVar2;
  int iVar3;
  int iVar4;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x2c);
  EnterCriticalSection(lpCriticalSection);
  iVar4 = 0;
  if (*(int *)(param_1 + 8) == 0) {
    iVar1 = (**(code **)(*(int *)(param_1 + -0xc) + 0x18))();
    if (0 < iVar1) {
      do {
        piVar2 = (int *)(**(code **)(*(int *)(param_1 + -0xc) + 0x1c))(iVar4);
        if ((piVar2[6] != 0) && (iVar3 = (**(code **)(*piVar2 + 0x14))(), iVar3 < 0)) {
          LeaveCriticalSection(lpCriticalSection);
          return iVar3;
        }
        iVar4 = iVar4 + 1;
      } while (iVar4 < iVar1);
    }
  }
  *(undefined4 *)(param_1 + 8) = 1;
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c40471a  FUN_1c40471a  (analyzer) */
int FUN_1c40471a(int *param_1,int param_2,int param_3)

{
  int *piVar1;
  LPCRITICAL_SECTION lpCriticalSection;
  int *piVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  
  piVar2 = param_1;
  lpCriticalSection = (LPCRITICAL_SECTION)param_1[0xb];
  EnterCriticalSection(lpCriticalSection);
  param_1[5] = param_2;
  param_1[6] = param_3;
  if ((param_1[2] == 0) && (iVar3 = (**(code **)(*param_1 + 0x14))(param_1), iVar3 < 0)) {
    LeaveCriticalSection(lpCriticalSection);
    return iVar3;
  }
  if (param_1[2] != 2) {
    piVar1 = param_1 + -3;
    iVar3 = (**(code **)(param_1[-3] + 0x18))();
    param_1 = (int *)0x0;
    if (0 < iVar3) {
      do {
        piVar4 = (int *)(**(code **)(*piVar1 + 0x1c))(param_1);
        if ((piVar4[6] != 0) && (iVar5 = (**(code **)(*piVar4 + 0x1c))(param_2,param_3), iVar5 < 0))
        {
          LeaveCriticalSection(lpCriticalSection);
          return iVar5;
        }
        param_1 = (int *)((int)param_1 + 1);
      } while ((int)param_1 < iVar3);
    }
  }
  piVar2[2] = 2;
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c4047cb  FUN_1c4047cb  (function table) */
int __thiscall FUN_1c4047cb(void *this,uint *param_1)

{
  uint uVar1;
  int *piVar2;
  uint uVar3;
  int iVar4;
  
  piVar2 = *(int **)((int)this + 0x18);
  if (piVar2 == (int *)0x0) {
    iVar4 = -0x7ffbfded;
  }
  else {
    iVar4 = (**(code **)(*piVar2 + 0xc))(piVar2,param_1);
    if (-1 < iVar4) {
      uVar3 = *(uint *)((int)this + 0x20);
      uVar1 = *param_1;
      *param_1 = *param_1 - uVar3;
      param_1[1] = (param_1[1] - *(int *)((int)this + 0x24)) - (uint)(uVar1 < uVar3);
      iVar4 = 0;
    }
  }
  return iVar4;
}

/* 1c4047fe  FUN_1c4047fe  (function table) */
int FUN_1c4047fe(int param_1,undefined4 *param_2)

{
  int iVar1;
  void *this;
  undefined4 *puVar2;
  
  if (param_2 == (undefined4 *)0x0) {
    iVar1 = -0x7fffbffd;
  }
  else {
    this = operator_new(0x30);
    if (this == (void *)0x0) {
      puVar2 = (undefined4 *)0x0;
    }
    else {
      puVar2 = FUN_1c404a26(this,param_1 + -0xc);
    }
    *param_2 = puVar2;
    iVar1 = (-(uint)(puVar2 != (undefined4 *)0x0) & 0x7ff8fff2) + 0x8007000e;
  }
  return iVar1;
}

/* 1c404843  FUN_1c404843  (function table) */
undefined4 FUN_1c404843(int param_1,short *param_2)

{
  int *piVar1;
  undefined4 uVar2;
  
  if (param_2 == (short *)0x0) {
    uVar2 = 0x80004003;
  }
  else {
    if (*(short **)(param_1 + 0x30) == (short *)0x0) {
      *param_2 = 0;
    }
    else {
      FUN_1c405ea1(param_2,*(short **)(param_1 + 0x30),0x80);
    }
    *(undefined4 *)(param_2 + 0x80) = *(undefined4 *)(param_1 + 0x34);
    piVar1 = *(int **)(param_1 + 0x34);
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 4))(piVar1);
    }
    uVar2 = 0;
  }
  return uVar2;
}

/* 1c40488e  FUN_1c40488e  (function table) */
undefined4 FUN_1c40488e(int param_1,undefined4 *param_2,short *param_3)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int *piVar1;
  int iVar2;
  undefined4 *puVar3;
  uint uVar4;
  uint uVar5;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x2c);
  EnterCriticalSection(lpCriticalSection);
  *(undefined4 **)(param_1 + 0x34) = param_2;
  if (param_2 == (undefined4 *)0x0) {
    *(undefined4 *)(param_1 + 0x38) = 0;
  }
  else {
    iVar2 = (**(code **)*param_2)(param_2,&DAT_1c408968,(undefined4 *)(param_1 + 0x38));
    if (-1 < iVar2) {
      piVar1 = *(int **)(param_1 + 0x38);
      (**(code **)(*piVar1 + 8))(piVar1);
    }
  }
  if (*(void **)(param_1 + 0x30) != (void *)0x0) {
    operator_delete(*(void **)(param_1 + 0x30));
    *(undefined4 *)(param_1 + 0x30) = 0;
  }
  if (param_3 != (short *)0x0) {
    iVar2 = FUN_1c405f0d(param_3);
    uVar5 = (iVar2 + 1U) * 2;
    puVar3 = operator_new(uVar5);
    *(undefined4 **)(param_1 + 0x30) = puVar3;
    if (puVar3 != (undefined4 *)0x0) {
      for (uVar4 = (iVar2 + 1U & 0x7fffffff) >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
        *puVar3 = *(undefined4 *)param_3;
        param_3 = param_3 + 2;
        puVar3 = puVar3 + 1;
      }
      for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *(char *)puVar3 = (char)*param_3;
        param_3 = (short *)((int)param_3 + 1);
        puVar3 = (undefined4 *)((int)puVar3 + 1);
      }
    }
  }
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c404922  FUN_1c404922  (analyzer) */
undefined4 __thiscall
FUN_1c404922(void *this,undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int *piVar1;
  undefined4 uVar2;
  
  piVar1 = *(int **)((int)this + 0x44);
  if (piVar1 == (int *)0x0) {
    uVar2 = 0x80004001;
  }
  else {
    uVar2 = (**(code **)(*piVar1 + 0xc))(piVar1,param_1,param_2,param_3);
  }
  return uVar2;
}

/* 1c404945  FUN_1c404945  (function table) */
undefined4 __fastcall FUN_1c404945(int param_1)

{
  return *(undefined4 *)(param_1 + 0x48);
}

/* 1c404949  FUN_1c404949  (function table) */
undefined4 FUN_1c404949(int *param_1)

{
  undefined4 *puVar1;
  HRESULT HVar2;
  undefined4 uVar3;
  
  puVar1 = (undefined4 *)(**(code **)(param_1[-4] + 0x20))();
  if (puVar1 == (undefined4 *)0x0) {
    uVar3 = 1;
  }
  else {
    CoInitialize((LPVOID)0x0);
    HVar2 = CoCreateInstance((IID *)&DAT_1c408740,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c408750,&param_1);
    if (-1 < HVar2) {
      FUN_1c405beb(puVar1,param_1,1);
      (**(code **)(*param_1 + 8))(param_1);
    }
    CoFreeUnusedLibraries();
    CoUninitialize();
    uVar3 = 0;
  }
  return uVar3;
}

/* 1c4049af  FUN_1c4049af  (function table) */
uint FUN_1c4049af(int *param_1)

{
  undefined4 *puVar1;
  uint uVar2;
  
  puVar1 = (undefined4 *)(**(code **)(param_1[-4] + 0x20))();
  if (puVar1 == (undefined4 *)0x0) {
    uVar2 = 1;
  }
  else {
    CoInitialize((LPVOID)0x0);
    uVar2 = CoCreateInstance((IID *)&DAT_1c408740,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c408750,&param_1);
    if (-1 < (int)uVar2) {
      uVar2 = FUN_1c405beb(puVar1,param_1,0);
      (**(code **)(*param_1 + 8))(param_1);
    }
    CoFreeUnusedLibraries();
    CoUninitialize();
    uVar2 = -(uint)(uVar2 != 0x80070002) & uVar2;
  }
  return uVar2;
}

/* 1c404a26  FUN_1c404a26  (analyzer) */
undefined4 * __thiscall FUN_1c404a26(void *this,int param_1)

{
  int *piVar1;
  undefined4 uVar2;
  
  *(undefined4 *)((int)this + 4) = 0;
  *(undefined4 *)((int)this + 8) = 0;
  *(int *)((int)this + 0xc) = param_1;
  *(undefined4 *)((int)this + 0x14) = 1;
  FUN_1c406f6b((undefined4 *)((int)this + 0x18));
  *(undefined ***)this = &PTR_FUN_1c4086d0;
  piVar1 = (int *)(*(int *)((int)this + 0xc) + 0xc);
  (**(code **)(*piVar1 + 4))(piVar1);
  if (param_1 == 0) {
    uVar2 = (**(code **)(**(int **)((int)this + 0xc) + 0x14))();
    *(undefined4 *)((int)this + 0x10) = uVar2;
    uVar2 = (**(code **)(**(int **)((int)this + 0xc) + 0x18))();
    *(undefined4 *)((int)this + 8) = uVar2;
  }
  else {
    *(undefined4 *)((int)this + 4) = *(undefined4 *)(param_1 + 4);
    *(undefined4 *)((int)this + 8) = *(undefined4 *)(param_1 + 8);
    *(undefined4 *)((int)this + 0x10) = *(undefined4 *)(param_1 + 0x10);
    FUN_1c40705d((undefined4 *)((int)this + 0x18),(undefined4 *)(param_1 + 0x18));
  }
  return this;
}

/* 1c404aa2  FUN_1c404aa2  (function table) */
undefined4 * __thiscall FUN_1c404aa2(void *this,byte param_1)

{
  FUN_1c404abe(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c404abe  FUN_1c404abe  (analyzer) */
void __fastcall FUN_1c404abe(undefined4 *param_1)

{
  *param_1 = &PTR_FUN_1c4086d0;
  (**(code **)(*(int *)(param_1[3] + 0xc) + 8))((int *)(param_1[3] + 0xc));
  FUN_1c406f87(param_1 + 6);
  return;
}

/* 1c404add  FUN_1c404add  (function table) */
undefined4 FUN_1c404add(int *param_1,char *param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  bool bVar5;
  
  if (param_3 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    iVar2 = 0x10;
    bVar5 = true;
    pcVar3 = param_2;
    pcVar4 = &DAT_1c408a08;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (!bVar5) {
      iVar2 = 0x10;
      bVar5 = true;
      pcVar3 = "";
      do {
        if (iVar2 == 0) break;
        iVar2 = iVar2 + -1;
        bVar5 = *param_2 == *pcVar3;
        param_2 = param_2 + 1;
        pcVar3 = pcVar3 + 1;
      } while (bVar5);
      if (!bVar5) {
        return 0x80004002;
      }
    }
    uVar1 = FUN_1c405e3b(param_1,param_3);
  }
  return uVar1;
}

/* 1c404b29  FUN_1c404b29  (function table) */
void FUN_1c404b29(int param_1)

{
  InterlockedIncrement((LONG *)(param_1 + 0x14));
  return;
}

/* 1c404b3a  FUN_1c404b3a  (function table) */
LONG FUN_1c404b3a(int *param_1)

{
  LONG LVar1;
  
  LVar1 = InterlockedDecrement(param_1 + 5);
  if ((LVar1 == 0) && (param_1 != (int *)0x0)) {
    (**(code **)(*param_1 + 0x1c))(1);
  }
  return LVar1;
}

/* 1c404b64  FUN_1c404b64  (function table) */
undefined4 FUN_1c404b64(int param_1,undefined4 *param_2)

{
  bool bVar1;
  undefined4 uVar2;
  undefined3 extraout_var;
  void *this;
  undefined4 *puVar3;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar2 = 0x80004003;
  }
  else {
    uVar2 = 0;
    bVar1 = FUN_1c4053df(param_1);
    if (CONCAT31(extraout_var,bVar1) == 1) {
      *param_2 = 0;
      uVar2 = 0x80040203;
    }
    else {
      this = operator_new(0x30);
      if (this == (void *)0x0) {
        puVar3 = (undefined4 *)0x0;
      }
      else {
        puVar3 = FUN_1c404a26(this,*(int *)(param_1 + 0xc));
      }
      *param_2 = puVar3;
      if (puVar3 == (undefined4 *)0x0) {
        uVar2 = 0x8007000e;
      }
    }
  }
  return uVar2;
}

/* 1c404bbf  FUN_1c404bbf  (function table) */
uint FUN_1c404bbf(uint param_1,uint param_2,int *param_3,uint *param_4)

{
  int *piVar1;
  bool bVar2;
  uint uVar3;
  undefined3 extraout_var;
  int iVar4;
  int iVar5;
  uint local_8;
  
  uVar3 = param_1;
  if (param_3 == (int *)0x0) {
    uVar3 = 0x80004003;
  }
  else {
    if (param_4 == (uint *)0x0) {
      if (1 < param_2) {
        return 0x80070057;
      }
    }
    else {
      *param_4 = 0;
    }
    local_8 = 0;
    bVar2 = FUN_1c4053df(param_1);
    if (CONCAT31(extraout_var,bVar2) == 1) {
      FUN_1c404d0a(param_1);
    }
    param_1 = *(int *)(param_1 + 8) - *(int *)(param_1 + 4);
    if ((int)param_2 <= (int)param_1) {
      param_1 = param_2;
    }
    if (param_1 == 0) {
      uVar3 = 1;
    }
    else {
      do {
        iVar4 = *(int *)(uVar3 + 4);
        if (*(int *)(uVar3 + 8) == iVar4) break;
        *(int *)(uVar3 + 4) = iVar4 + 1;
        iVar4 = (**(code **)(**(int **)(uVar3 + 0xc) + 0x1c))(iVar4);
        if (iVar4 == 0) {
          return 0x80040203;
        }
        iVar5 = FUN_1c406fe5((void *)(uVar3 + 0x18),iVar4);
        if (iVar5 == 0) {
          piVar1 = (int *)(iVar4 + 0xc);
          *param_3 = (int)piVar1;
          (**(code **)(*piVar1 + 4))(piVar1);
          local_8 = local_8 + 1;
          param_3 = param_3 + 1;
          FUN_1c40701a((void *)(uVar3 + 0x18),iVar4);
          param_1 = param_1 - 1;
        }
      } while (param_1 != 0);
      if (param_4 != (uint *)0x0) {
        *param_4 = local_8;
      }
      uVar3 = (uint)(param_2 != local_8);
    }
  }
  return uVar3;
}

/* 1c404ca5  FUN_1c404ca5  (function table) */
undefined4 FUN_1c404ca5(int param_1,uint param_2)

{
  bool bVar1;
  undefined3 extraout_var;
  undefined4 uVar2;
  
  bVar1 = FUN_1c4053df(param_1);
  if (CONCAT31(extraout_var,bVar1) == 1) {
    uVar2 = 0x80040203;
  }
  else if ((uint)(*(int *)(param_1 + 8) - *(int *)(param_1 + 4)) < param_2) {
    uVar2 = 1;
  }
  else {
    uVar2 = 0;
    *(uint *)(param_1 + 4) = param_2 + *(int *)(param_1 + 4);
  }
  return uVar2;
}

/* 1c404cdd  FUN_1c404cdd  (function table) */
undefined4 FUN_1c404cdd(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x14))();
  *(undefined4 *)(param_1 + 0x10) = uVar1;
  uVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x18))();
  *(undefined4 *)(param_1 + 4) = 0;
  *(undefined4 *)(param_1 + 8) = uVar1;
  FUN_1c406f99((undefined4 *)(param_1 + 0x18));
  return 0;
}

/* 1c404d0a  FUN_1c404d0a  (analyzer) */
undefined4 FUN_1c404d0a(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x14))();
  *(undefined4 *)(param_1 + 0x10) = uVar1;
  uVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x18))();
  *(undefined4 *)(param_1 + 4) = 0;
  *(undefined4 *)(param_1 + 8) = uVar1;
  return 0;
}

/* 1c404d2f  FUN_1c404d2f  (analyzer) */
undefined4 * __thiscall FUN_1c404d2f(void *this,int param_1)

{
  undefined4 uVar1;
  
  *(undefined4 *)((int)this + 4) = 0;
  *(int *)((int)this + 8) = param_1;
  *(undefined4 *)((int)this + 0x10) = 1;
  *(undefined ***)this = &PTR_FUN_1c4086f0;
  (**(code **)(*(int *)(param_1 + 0xc) + 4))((int *)(param_1 + 0xc));
  if (param_1 == 0) {
    uVar1 = (**(code **)(**(int **)((int)this + 8) + 0x10))();
  }
  else {
    *(undefined4 *)((int)this + 4) = *(undefined4 *)(param_1 + 4);
    uVar1 = *(undefined4 *)(param_1 + 0xc);
  }
  *(undefined4 *)((int)this + 0xc) = uVar1;
  return this;
}

/* 1c404d77  FUN_1c404d77  (function table) */
undefined4 * __thiscall FUN_1c404d77(void *this,byte param_1)

{
  FUN_1c404d93(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c404d93  FUN_1c404d93  (analyzer) */
void __fastcall FUN_1c404d93(undefined4 *param_1)

{
  *param_1 = &PTR_FUN_1c4086f0;
  (**(code **)(*(int *)(param_1[2] + 0xc) + 8))((int *)(param_1[2] + 0xc));
  return;
}

/* 1c404da6  FUN_1c404da6  (function table) */
undefined4 FUN_1c404da6(int *param_1,char *param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  bool bVar5;
  
  if (param_3 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    iVar2 = 0x10;
    bVar5 = true;
    pcVar3 = param_2;
    pcVar4 = &DAT_1c408a18;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (!bVar5) {
      iVar2 = 0x10;
      bVar5 = true;
      pcVar3 = "";
      do {
        if (iVar2 == 0) break;
        iVar2 = iVar2 + -1;
        bVar5 = *param_2 == *pcVar3;
        param_2 = param_2 + 1;
        pcVar3 = pcVar3 + 1;
      } while (bVar5);
      if (!bVar5) {
        return 0x80004002;
      }
    }
    uVar1 = FUN_1c405e3b(param_1,param_3);
  }
  return uVar1;
}

/* 1c404df2  FUN_1c404df2  (function table) */
void FUN_1c404df2(int param_1)

{
  InterlockedIncrement((LONG *)(param_1 + 0x10));
  return;
}

/* 1c404e03  FUN_1c404e03  (function table) */
LONG FUN_1c404e03(int *param_1)

{
  LONG LVar1;
  
  LVar1 = InterlockedDecrement(param_1 + 4);
  if ((LVar1 == 0) && (param_1 != (int *)0x0)) {
    (**(code **)(*param_1 + 0x1c))(1);
  }
  return LVar1;
}

/* 1c404e2d  FUN_1c404e2d  (function table) */
undefined4 FUN_1c404e2d(int param_1,undefined4 *param_2)

{
  bool bVar1;
  undefined4 uVar2;
  undefined3 extraout_var;
  void *this;
  undefined4 *puVar3;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar2 = 0x80004003;
  }
  else {
    uVar2 = 0;
    bVar1 = FUN_1c4053f6(param_1);
    if (CONCAT31(extraout_var,bVar1) == 1) {
      *param_2 = 0;
      uVar2 = 0x80040203;
    }
    else {
      this = operator_new(0x14);
      if (this == (void *)0x0) {
        puVar3 = (undefined4 *)0x0;
      }
      else {
        puVar3 = FUN_1c404d2f(this,*(int *)(param_1 + 8));
      }
      *param_2 = puVar3;
      if (puVar3 == (undefined4 *)0x0) {
        uVar2 = 0x8007000e;
      }
    }
  }
  return uVar2;
}

/* 1c404e88  FUN_1c404e88  (function table) */
uint FUN_1c404e88(int param_1,uint param_2,undefined4 *param_3,int *param_4)

{
  int iVar1;
  bool bVar2;
  uint uVar3;
  undefined3 extraout_var;
  int iVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  undefined4 local_4c [15];
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  iVar1 = param_1;
  if (param_3 == (undefined4 *)0x0) {
    uVar3 = 0x80004003;
  }
  else {
    bVar2 = FUN_1c4053f6(param_1);
    if (CONCAT31(extraout_var,bVar2) == 1) {
      uVar3 = 0x80040203;
    }
    else {
      if (param_4 == (int *)0x0) {
        if (1 < param_2) {
          return 0x80070057;
        }
      }
      else {
        *param_4 = 0;
      }
      param_1 = 0;
      while (param_2 != 0) {
        FUN_1c4021a0(local_4c);
        iVar4 = *(int *)(iVar1 + 4);
        *(int *)(iVar1 + 4) = iVar4 + 1;
        iVar4 = (**(code **)(**(int **)(iVar1 + 8) + 0x34))(iVar4,local_4c);
        if (iVar4 != 0) {
LAB_1c404f2c:
          FUN_1c402199((int)local_4c);
          break;
        }
        puVar5 = CoTaskMemAlloc(0x48);
        *param_3 = puVar5;
        if (puVar5 == (undefined4 *)0x0) goto LAB_1c404f2c;
        param_3 = param_3 + 1;
        puVar6 = local_4c;
        for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
          *puVar5 = *puVar6;
          puVar6 = puVar6 + 1;
          puVar5 = puVar5 + 1;
        }
        param_1 = param_1 + 1;
        param_2 = param_2 - 1;
        local_8 = 0;
        local_c = 0;
        local_10 = 0;
        FUN_1c402199((int)local_4c);
      }
      if (param_4 != (int *)0x0) {
        *param_4 = param_1;
      }
      uVar3 = (uint)(param_2 != 0);
    }
  }
  return uVar3;
}

/* 1c404f60  FUN_1c404f60  (function table) */
uint FUN_1c404f60(int param_1,int param_2)

{
  bool bVar1;
  undefined3 extraout_var;
  uint uVar2;
  int iVar3;
  undefined4 local_4c [18];
  
  bVar1 = FUN_1c4053f6(param_1);
  if (CONCAT31(extraout_var,bVar1) == 1) {
    uVar2 = 0x80040203;
  }
  else {
    *(int *)(param_1 + 4) = *(int *)(param_1 + 4) + param_2;
    FUN_1c4021a0(local_4c);
    iVar3 = (**(code **)(**(int **)(param_1 + 8) + 0x34))(*(int *)(param_1 + 4) + -1,local_4c);
    uVar2 = (uint)(iVar3 != 0);
    FUN_1c402199((int)local_4c);
  }
  return uVar2;
}

/* 1c404fb3  FUN_1c404fb3  (function table) */
undefined4 FUN_1c404fb3(int param_1)

{
  undefined4 uVar1;
  
  *(undefined4 *)(param_1 + 4) = 0;
  uVar1 = (**(code **)(**(int **)(param_1 + 8) + 0x10))();
  *(undefined4 *)(param_1 + 0xc) = uVar1;
  return 0;
}

/* 1c404fcd  FUN_1c404fcd  (analyzer) */
void * __thiscall
FUN_1c404fcd(void *this,undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            short *param_5,undefined4 param_6)

{
  int iVar1;
  undefined4 *puVar2;
  uint uVar3;
  uint uVar4;
  
  FUN_1c405d79(this,param_1,0);
  *(undefined4 *)((int)this + 0x14) = 0;
  *(undefined4 *)((int)this + 0x18) = 0;
  FUN_1c4021a0((undefined4 *)((int)this + 0x1c));
  *(undefined4 *)((int)this + 0x6c) = 0;
  *(undefined4 *)((int)this + 100) = param_6;
  *(undefined4 *)((int)this + 0x68) = param_3;
  *(undefined4 *)((int)this + 0x70) = param_2;
  *(undefined4 *)((int)this + 0x74) = 0;
  *(undefined4 *)((int)this + 0x78) = 1;
  *(undefined4 *)((int)this + 0x80) = 0;
  *(undefined4 *)((int)this + 0x84) = 0;
  *(undefined4 *)((int)this + 0x88) = 0xffffffff;
  *(undefined4 *)((int)this + 0x8c) = 0x7fffffff;
  *(undefined8 *)((int)this + 0x90) = 0x3ff0000000000000;
  if (param_5 != (short *)0x0) {
    iVar1 = FUN_1c405f0d(param_5);
    uVar4 = (iVar1 + 1U) * 2;
    puVar2 = operator_new(uVar4);
    *(undefined4 **)((int)this + 0x14) = puVar2;
    if (puVar2 != (undefined4 *)0x0) {
      for (uVar3 = (iVar1 + 1U & 0x7fffffff) >> 1; uVar3 != 0; uVar3 = uVar3 - 1) {
        *puVar2 = *(undefined4 *)param_5;
        param_5 = param_5 + 2;
        puVar2 = puVar2 + 1;
      }
      for (uVar4 = uVar4 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
        *(char *)puVar2 = (char)*param_5;
        param_5 = (short *)((int)param_5 + 1);
        puVar2 = (undefined4 *)((int)puVar2 + 1);
      }
    }
  }
  return this;
}

/* 1c40506f  FUN_1c40506f  (analyzer) */
void __fastcall FUN_1c40506f(int param_1)

{
  if (*(void **)(param_1 + 0x14) != (void *)0x0) {
    operator_delete(*(void **)(param_1 + 0x14));
  }
  FUN_1c402199(param_1 + 0x1c);
  FUN_1c405d38();
  return;
}

/* 1c40509a  FUN_1c40509a  (analyzer) */
void FUN_1c40509a(int *param_1,char *param_2,undefined4 *param_3)

{
  int *piVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  bool bVar5;
  
  iVar2 = 0x10;
  bVar5 = true;
  pcVar3 = param_2;
  pcVar4 = &DAT_1c408a28;
  do {
    if (iVar2 == 0) break;
    iVar2 = iVar2 + -1;
    bVar5 = *pcVar3 == *pcVar4;
    pcVar3 = pcVar3 + 1;
    pcVar4 = pcVar4 + 1;
  } while (bVar5);
  if (bVar5) {
    piVar1 = param_1 + 3;
  }
  else {
    iVar2 = 0x10;
    bVar5 = true;
    pcVar3 = param_2;
    pcVar4 = &DAT_1c408978;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (!bVar5) {
      FUN_1c405da5(param_1,param_2,param_3);
      return;
    }
    piVar1 = param_1 + 4;
  }
  FUN_1c405e3b((int *)(-(uint)(param_1 != (int *)0x0) & (uint)piVar1),param_3);
  return;
}

/* 1c4050f8  FUN_1c4050f8  (function table) */
void FUN_1c4050f8(int param_1)

{
  int *piVar1;
  
  piVar1 = (int *)(*(int *)(param_1 + 0x70) + 0xc);
  (**(code **)(*piVar1 + 4))(piVar1);
  return;
}

/* 1c40510b  FUN_1c40510b  (function table) */
void FUN_1c40510b(int param_1)

{
  int *piVar1;
  
  piVar1 = (int *)(*(int *)(param_1 + 0x70) + 0xc);
  (**(code **)(*piVar1 + 8))(piVar1);
  return;
}

/* 1c40511e  FUN_1c40511e  (function table) */
int FUN_1c40511e(int param_1,int *param_2,char *param_3)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int iVar1;
  
  if (param_2 == (int *)0x0) {
    iVar1 = -0x7fffbffd;
  }
  else {
    lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
    EnterCriticalSection(lpCriticalSection);
    if (*(int *)(param_1 + 0xc) == 0) {
      if (*(int *)(*(int *)(param_1 + 100) + 0x14) == 0) {
        iVar1 = FUN_1c405309((int *)(param_1 + -0xc),param_2,param_3);
        if (iVar1 < 0) {
          (**(code **)(*(int *)(param_1 + -0xc) + 0x2c))();
          LeaveCriticalSection(lpCriticalSection);
        }
        else {
          LeaveCriticalSection(lpCriticalSection);
          iVar1 = 0;
        }
      }
      else {
        LeaveCriticalSection(lpCriticalSection);
        iVar1 = -0x7ffbfddc;
      }
    }
    else {
      LeaveCriticalSection(lpCriticalSection);
      iVar1 = -0x7ffbfdfc;
    }
  }
  return iVar1;
}

/* 1c4051a0  FUN_1c4051a0  (analyzer) */
int __thiscall FUN_1c4051a0(void *this,int *param_1)

{
  int *piVar1;
  int iVar2;
  undefined4 unaff_EBX;
  undefined4 unaff_ESI;
  
  iVar2 = (**(code **)(*(int *)this + 0x28))(param_1);
  if (iVar2 < 0) {
    (**(code **)(*(int *)this + 0x2c))();
  }
  else {
    iVar2 = (**(code **)(*(int *)this + 0x20))(param_1);
    if (iVar2 == 0) {
      *(int **)((int)this + 0x18) = param_1;
      (**(code **)(*param_1 + 4))(param_1);
      (**(code **)(*(int *)this + 0x24))(unaff_EBX);
      iVar2 = (**(code **)(*param_1 + 0x10))
                        (param_1,-(uint)(this != (void *)0x0) & (int)this + 0xcU,unaff_ESI);
      if (-1 < iVar2) {
        iVar2 = (**(code **)(*(int *)this + 0x30))(param_1);
        if (-1 < iVar2) {
          return iVar2;
        }
        (**(code **)(*param_1 + 0x14))(param_1);
      }
    }
    else if (((-1 < iVar2) || (iVar2 == -0x7fffbffb)) || (iVar2 == -0x7ff8ffa9)) {
      iVar2 = -0x7ffbfdd6;
    }
    (**(code **)(*(int *)this + 0x2c))();
    piVar1 = *(int **)((int)this + 0x18);
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 8))(piVar1);
      *(undefined4 *)((int)this + 0x18) = 0;
    }
  }
  return iVar2;
}

/* 1c40524d  FUN_1c40524d  (analyzer) */
int __thiscall FUN_1c40524d(void *this,int *param_1,char *param_2,int *param_3)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  void *local_8;
  
  piVar1 = param_3;
  local_8 = this;
  iVar2 = (**(code **)(*param_3 + 0x14))(param_3);
  if (-1 < iVar2) {
    param_3 = (int *)0x0;
    local_8 = (void *)0x0;
    iVar3 = (**(code **)(*piVar1 + 0xc))(piVar1,1,&param_3,&local_8);
    iVar2 = 0;
    while (iVar3 == 0) {
      if ((param_2 == (char *)0x0) || (iVar3 = FUN_1c402291(param_3,param_2), iVar3 != 0)) {
        iVar3 = FUN_1c4051a0(this,param_1);
        if (((iVar3 < 0) && (((-1 < iVar2 && (iVar3 != -0x7fffbffb)) && (iVar3 != -0x7ff8ffa9)))) &&
           (iVar3 != -0x7ffbfdd6)) {
          iVar2 = iVar3;
        }
      }
      else {
        iVar3 = -0x7ffbfdf9;
      }
      FUN_1c40231b(param_3);
      if (iVar3 == 0) {
        return 0;
      }
      iVar3 = (**(code **)(*piVar1 + 0xc))(piVar1,1,&param_3,&local_8);
    }
    if (iVar2 == 0) {
      iVar2 = -0x7ffbfdf9;
    }
  }
  return iVar2;
}

/* 1c405309  FUN_1c405309  (analyzer) */
int __thiscall FUN_1c405309(void *this,int *param_1,char *param_2)

{
  int iVar1;
  int local_c;
  int *local_8;
  
  local_8 = (int *)0x0;
  if ((param_2 != (char *)0x0) && (iVar1 = FUN_1c402265(param_2), iVar1 == 0)) {
    iVar1 = FUN_1c4051a0(this,param_1);
    return iVar1;
  }
  local_c = -0x7ffbfdf9;
  iVar1 = (**(code **)(*param_1 + 0x30))(param_1,&local_8);
  if (iVar1 < 0) {
LAB_1c405387:
    iVar1 = (**(code **)(*(int *)((int)this + 0xc) + 0x30))((int)this + 0xc,&local_8);
    if (iVar1 < 0) goto LAB_1c4053d8;
    iVar1 = FUN_1c40524d(this,param_1,param_2,local_8);
    (**(code **)(*local_8 + 8))(local_8);
    if (iVar1 < 0) {
      if (((iVar1 != -0x7fffbffb) && (iVar1 != -0x7ff8ffa9)) && (iVar1 != -0x7ffbfdd6)) {
        local_c = iVar1;
      }
      goto LAB_1c4053d8;
    }
  }
  else {
    iVar1 = FUN_1c40524d(this,param_1,param_2,local_8);
    (**(code **)(*local_8 + 8))(local_8);
    if (iVar1 < 0) {
      if (((iVar1 != -0x7fffbffb) && (iVar1 != -0x7ff8ffa9)) && (iVar1 != -0x7ffbfdd6)) {
        local_c = iVar1;
      }
      goto LAB_1c405387;
    }
  }
  local_c = 0;
LAB_1c4053d8:
  return local_c;
}

/* 1c4053df  FUN_1c4053df  (analyzer) */
bool __fastcall FUN_1c4053df(int param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x14))();
  return iVar1 != *(int *)(param_1 + 0x10);
}

/* 1c4053f6  FUN_1c4053f6  (analyzer) */
bool __fastcall FUN_1c4053f6(int param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)(param_1 + 8) + 0x10))();
  return iVar1 != *(int *)(param_1 + 0xc);
}

/* 1c40540d  FUN_1c40540d  (function table) */
undefined4 FUN_1c40540d(void)

{
  return 0;
}

/* 1c405412  FUN_1c405412  (analyzer) */
undefined4 __thiscall FUN_1c405412(void *this,undefined4 *param_1)

{
  FUN_1c4021c5((void *)((int)this + 0x1c),param_1);
  return 0;
}

/* 1c405423  FUN_1c405423  (function table) */
undefined4 __thiscall FUN_1c405423(void *this,int *param_1)

{
  undefined4 uVar1;
  
  (**(code **)(*param_1 + 0x24))(param_1,&param_1);
  if (param_1 == *(int **)((int)this + 100)) {
    uVar1 = 0x80040208;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c40544c  FUN_1c40544c  (function table) */
undefined4 FUN_1c40544c(void)

{
  return 0;
}

/* 1c40544f  FUN_1c40544f  (function table) */
int * FUN_1c40544f(int param_1,int *param_2,int param_3)

{
  int *piVar1;
  LPCRITICAL_SECTION lpCriticalSection;
  int *piVar2;
  
  if ((param_2 == (int *)0x0) || (param_3 == 0)) {
    param_2 = (int *)0x80004003;
  }
  else {
    lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
    EnterCriticalSection(lpCriticalSection);
    if (*(int *)(param_1 + 0xc) == 0) {
      if (*(int *)(*(int *)(param_1 + 100) + 0x14) == 0) {
        piVar1 = (int *)(param_1 + -0xc);
        piVar2 = (int *)(**(code **)(*(int *)(param_1 + -0xc) + 0x28))(param_2);
        if ((int)piVar2 < 0) {
          (**(code **)(*piVar1 + 0x2c))();
          param_2 = piVar2;
        }
        else {
          piVar2 = (int *)(**(code **)(*piVar1 + 0x20))(param_3);
          if (piVar2 == (int *)0x0) {
            *(int **)(param_1 + 0xc) = param_2;
            (**(code **)(*param_2 + 4))(param_2);
            (**(code **)(*piVar1 + 0x24))(param_3);
            piVar2 = (int *)(**(code **)(*piVar1 + 0x30))(param_2);
            if ((int)piVar2 < 0) {
              (**(code **)(**(int **)(param_1 + 0xc) + 8))(*(int **)(param_1 + 0xc));
              *(undefined4 *)(param_1 + 0xc) = 0;
              (**(code **)(*piVar1 + 0x2c))();
              LeaveCriticalSection(lpCriticalSection);
              return piVar2;
            }
            LeaveCriticalSection(lpCriticalSection);
            return (int *)0x0;
          }
          (**(code **)(*piVar1 + 0x2c))();
          if (((-1 < (int)piVar2) || (piVar2 == (int *)0x80004005)) ||
             (param_2 = piVar2, piVar2 == (int *)0x80070057)) {
            param_2 = (int *)0x8004022a;
          }
        }
        LeaveCriticalSection(lpCriticalSection);
      }
      else {
        LeaveCriticalSection(lpCriticalSection);
        param_2 = (int *)0x80040224;
      }
    }
    else {
      LeaveCriticalSection(lpCriticalSection);
      param_2 = (int *)0x80040204;
    }
  }
  return param_2;
}

/* 1c405560  FUN_1c405560  (analyzer) */
undefined4 FUN_1c405560(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  undefined4 uVar1;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
  EnterCriticalSection(lpCriticalSection);
  if (*(int *)(*(int *)(param_1 + 100) + 0x14) == 0) {
    if (*(int *)(param_1 + 0xc) == 0) {
      LeaveCriticalSection(lpCriticalSection);
      uVar1 = 1;
    }
    else {
      (**(code **)(*(int *)(param_1 + -0xc) + 0x2c))();
      (**(code **)(**(int **)(param_1 + 0xc) + 8))(*(int **)(param_1 + 0xc));
      *(undefined4 *)(param_1 + 0xc) = 0;
      LeaveCriticalSection(lpCriticalSection);
      uVar1 = 0;
    }
  }
  else {
    LeaveCriticalSection(lpCriticalSection);
    uVar1 = 0x80040224;
  }
  return uVar1;
}

/* 1c4055bd  FUN_1c4055bd  (function table) */
undefined4 FUN_1c4055bd(int param_1,int *param_2)

{
  int *piVar1;
  undefined4 uVar2;
  
  if (param_2 == (int *)0x0) {
    uVar2 = 0x80004003;
  }
  else {
    piVar1 = *(int **)(param_1 + 0xc);
    *param_2 = (int)piVar1;
    if (piVar1 == (int *)0x0) {
      uVar2 = 0x80040209;
    }
    else {
      (**(code **)(*piVar1 + 4))(piVar1);
      uVar2 = 0;
    }
  }
  return uVar2;
}

/* 1c4055eb  FUN_1c4055eb  (function table) */
undefined4 FUN_1c4055eb(int param_1,undefined4 *param_2)

{
  LPCRITICAL_SECTION lpCriticalSection;
  undefined4 uVar1;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
    EnterCriticalSection(lpCriticalSection);
    if (*(int *)(param_1 + 0xc) == 0) {
      FUN_1c40224e(param_2);
      LeaveCriticalSection(lpCriticalSection);
      uVar1 = 0x80040209;
    }
    else {
      FUN_1c402335(param_2,(undefined4 *)(param_1 + 0x10));
      LeaveCriticalSection(lpCriticalSection);
      uVar1 = 0;
    }
  }
  return uVar1;
}

/* 1c405641  FUN_1c405641  (function table) */
undefined4 FUN_1c405641(int param_1,int *param_2)

{
  undefined4 uVar1;
  int iVar2;
  
  if (param_2 == (int *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    if (*(int *)(param_1 + 100) == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = *(int *)(param_1 + 100) + 0xc;
    }
    *param_2 = iVar2;
    iVar2 = *(int *)(param_1 + 100);
    if (iVar2 != 0) {
      (**(code **)(*(int *)(iVar2 + 0xc) + 4))(iVar2 + 0xc);
    }
    if (*(short **)(param_1 + 8) == (short *)0x0) {
      *(undefined2 *)(param_2 + 2) = 0;
    }
    else {
      FUN_1c405e83((short *)(param_2 + 2),*(short **)(param_1 + 8));
    }
    param_2[1] = *(int *)(param_1 + 0x58);
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c40569c  FUN_1c40569c  (function table) */
undefined4 FUN_1c40569c(int param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    *param_2 = *(undefined4 *)(param_1 + 0x58);
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c4056b9  FUN_1c4056b9  (function table) */
int FUN_1c4056b9(int param_1,int param_2)

{
  int iVar1;
  
  if (param_2 == 0) {
    iVar1 = -0x7fffbffd;
  }
  else {
    iVar1 = (**(code **)(*(int *)(param_1 + -0xc) + 0x20))(param_2);
    if (iVar1 < 0) {
      iVar1 = 1;
    }
  }
  return iVar1;
}

/* 1c4056e2  FUN_1c4056e2  (function table) */
int FUN_1c4056e2(int param_1,undefined4 *param_2)

{
  int iVar1;
  void *this;
  undefined4 *puVar2;
  
  if (param_2 == (undefined4 *)0x0) {
    iVar1 = -0x7fffbffd;
  }
  else {
    this = operator_new(0x14);
    if (this == (void *)0x0) {
      puVar2 = (undefined4 *)0x0;
    }
    else {
      puVar2 = FUN_1c404d2f(this,param_1 + -0xc);
    }
    *param_2 = puVar2;
    iVar1 = (-(uint)(puVar2 != (undefined4 *)0x0) & 0x7ff8fff2) + 0x8007000e;
  }
  return iVar1;
}

/* 1c405727  FUN_1c405727  (function table) */
undefined4 FUN_1c405727(void)

{
  return 0x8000ffff;
}

/* 1c40572f  FUN_1c40572f  (function table) */
undefined4 __fastcall FUN_1c40572f(int param_1)

{
  return *(undefined4 *)(param_1 + 0x78);
}

/* 1c405733  FUN_1c405733  (function table) */
undefined4 FUN_1c405733(void)

{
  return 0;
}

/* 1c405738  FUN_1c405738  (analyzer) */
undefined4 FUN_1c405738(void)

{
  return 1;
}

/* 1c40573e  FUN_1c40573e  (function table) */
undefined4 FUN_1c40573e(int param_1,undefined4 param_2)

{
  LPCRITICAL_SECTION lpCriticalSection;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x58);
  EnterCriticalSection(lpCriticalSection);
  *(undefined4 *)(param_1 + 100) = param_2;
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c405763  FUN_1c405763  (function table) */
undefined4
FUN_1c405763(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
            ,undefined8 param_6)

{
  *(undefined4 *)(param_1 + 0x74) = param_2;
  *(undefined4 *)(param_1 + 0x78) = param_3;
  *(undefined4 *)(param_1 + 0x7c) = param_4;
  *(undefined4 *)(param_1 + 0x80) = param_5;
  *(undefined8 *)(param_1 + 0x84) = param_6;
  return 0;
}

/* 1c405793  FUN_1c405793  (analyzer) */
void * __thiscall
FUN_1c405793(void *this,undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            short *param_5)

{
  int iVar1;
  undefined4 *puVar2;
  
  FUN_1c404fcd(this,param_1,param_2,param_3,param_4,param_5,0);
  *(undefined4 *)((int)this + 0x9c) = 0;
  *(undefined1 *)((int)this + 0xa0) = 0;
  *(undefined1 *)((int)this + 0xa1) = 0;
  puVar2 = (undefined4 *)((int)this + 0xa8);
  for (iVar1 = 0xc; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  return this;
}

/* 1c4057da  FUN_1c4057da  (analyzer) */
void __fastcall FUN_1c4057da(int param_1)

{
  int *piVar1;
  
  piVar1 = *(int **)(param_1 + 0x9c);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
    *(undefined4 *)(param_1 + 0x9c) = 0;
  }
  FUN_1c40506f(param_1);
  return;
}

/* 1c405801  FUN_1c405801  (function table) */
void FUN_1c405801(int *param_1,char *param_2,undefined4 *param_3)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = param_2;
  pcVar3 = &DAT_1c408a38;
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (bVar4);
  if (bVar4) {
    FUN_1c405e3b((int *)(-(uint)(param_1 != (int *)0x0) & (uint)(param_1 + 0x26)),param_3);
  }
  else {
    FUN_1c40509a(param_1,param_2,param_3);
  }
  return;
}

/* 1c405843  FUN_1c405843  (function table) */
int FUN_1c405843(int param_1,undefined4 *param_2)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int iVar1;
  LPVOID *ppvVar2;
  
  if (param_2 == (undefined4 *)0x0) {
    iVar1 = -0x7fffbffd;
  }
  else {
    lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + -0x30);
    EnterCriticalSection(lpCriticalSection);
    ppvVar2 = (LPVOID *)(param_1 + 4);
    if ((*ppvVar2 == (LPVOID)0x0) && (iVar1 = FUN_1c40446a(ppvVar2), iVar1 < 0)) {
      LeaveCriticalSection(lpCriticalSection);
      return iVar1;
    }
    *param_2 = *ppvVar2;
    (**(code **)(*(int *)*ppvVar2 + 4))(*ppvVar2);
    LeaveCriticalSection(lpCriticalSection);
    iVar1 = 0;
  }
  return iVar1;
}

/* 1c4058a0  FUN_1c4058a0  (function table) */
undefined4 FUN_1c4058a0(int param_1,int *param_2,undefined1 param_3)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int *piVar1;
  undefined4 uVar2;
  
  if (param_2 == (int *)0x0) {
    uVar2 = 0x80004003;
  }
  else {
    lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + -0x30);
    EnterCriticalSection(lpCriticalSection);
    piVar1 = *(int **)(param_1 + 4);
    (**(code **)(*param_2 + 4))(param_2);
    *(int **)(param_1 + 4) = param_2;
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 8))(piVar1);
    }
    *(undefined1 *)(param_1 + 8) = param_3;
    LeaveCriticalSection(lpCriticalSection);
    uVar2 = 0;
  }
  return uVar2;
}

/* 1c4058f2  FUN_1c4058f2  (function table) */
int FUN_1c4058f2(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int *piVar1;
  int iVar2;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
  EnterCriticalSection(lpCriticalSection);
  iVar2 = FUN_1c405560(param_1);
  if (iVar2 == 0) {
    piVar1 = *(int **)(param_1 + 0x90);
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 8))(piVar1);
      *(undefined4 *)(param_1 + 0x90) = 0;
    }
  }
  LeaveCriticalSection(lpCriticalSection);
  return iVar2;
}

/* 1c405936  FUN_1c405936  (analyzer) */
int FUN_1c405936(int param_1,int *param_2)

{
  int *piVar1;
  int iVar2;
  undefined4 uVar3;
  
  piVar1 = param_2;
  if (param_2 == (int *)0x0) {
    iVar2 = -0x7fffbffd;
  }
  else {
    iVar2 = (**(code **)(*(int *)(param_1 + -0x98) + 0x38))();
    if (iVar2 == 0) {
      iVar2 = (**(code **)*piVar1)(piVar1,&DAT_1c408a48,&param_2);
      if (iVar2 < 0) {
        *(undefined4 *)(param_1 + 0x10) = 0x30;
        *(undefined4 *)(param_1 + 0x14) = 0;
        *(undefined4 *)(param_1 + 0x30) = 0;
        *(undefined4 *)(param_1 + 0x18) = 0;
        iVar2 = (**(code **)(*piVar1 + 0x3c))(piVar1);
        if (iVar2 == 0) {
          *(uint *)(param_1 + 0x18) = *(uint *)(param_1 + 0x18) | 4;
        }
        iVar2 = (**(code **)(*piVar1 + 0x24))(piVar1);
        if (iVar2 == 0) {
          *(uint *)(param_1 + 0x18) = *(uint *)(param_1 + 0x18) | 2;
        }
        iVar2 = (**(code **)(*piVar1 + 0x1c))(piVar1);
        if (iVar2 == 0) {
          *(uint *)(param_1 + 0x18) = *(uint *)(param_1 + 0x18) | 1;
        }
        iVar2 = (**(code **)(*piVar1 + 0x14))(piVar1,param_1 + 0x20,param_1 + 0x28);
        if (-1 < iVar2) {
          *(ushort *)(param_1 + 0x18) = *(ushort *)(param_1 + 0x18) | 0x110;
        }
        iVar2 = (**(code **)(*piVar1 + 0x34))(piVar1,param_1 + 0x34);
        if (iVar2 == 0) {
          *(uint *)(param_1 + 0x18) = *(uint *)(param_1 + 0x18) | 8;
        }
        (**(code **)(*piVar1 + 0xc))(piVar1,param_1 + 0x38);
        uVar3 = (**(code **)(*piVar1 + 0x2c))(piVar1);
        *(undefined4 *)(param_1 + 0x1c) = uVar3;
        uVar3 = (**(code **)(*piVar1 + 0x10))(piVar1);
        *(undefined4 *)(param_1 + 0x3c) = uVar3;
      }
      else {
        iVar2 = (**(code **)(*param_2 + 0x4c))(param_2,0x30,param_1 + 0x10);
        (**(code **)(*param_2 + 8))(param_2);
        if (iVar2 < 0) {
          return iVar2;
        }
      }
      if (((*(byte *)(param_1 + 0x18) & 8) != 0) &&
         (iVar2 = (**(code **)(*(int *)(param_1 + -0x98) + 0x20))(*(undefined4 *)(param_1 + 0x34)),
         iVar2 != 0)) {
        *(undefined4 *)(param_1 + -0x2c) = 1;
        (**(code **)(*(int *)(param_1 + -0x8c) + 0x38))((int *)(param_1 + -0x8c));
        FUN_1c404922(*(void **)(param_1 + -0x28),3,0x8004022a,0);
        return -0x7ffbfe00;
      }
      iVar2 = 0;
    }
  }
  return iVar2;
}

/* 1c405a6e  FUN_1c405a6e  (function table) */
int FUN_1c405a6e(int *param_1,int param_2,int param_3,int *param_4)

{
  int iVar1;
  
  if (param_2 == 0) {
    iVar1 = -0x7fffbffd;
  }
  else {
    *param_4 = 0;
    while (iVar1 = 0, 0 < param_3) {
      param_3 = param_3 + -1;
      iVar1 = (**(code **)(*param_1 + 0x18))(param_1,*(undefined4 *)(param_2 + *param_4 * 4));
      if (iVar1 != 0) {
        return iVar1;
      }
      *param_4 = *param_4 + 1;
    }
  }
  return iVar1;
}

/* 1c405ab8  FUN_1c405ab8  (function table) */
uint FUN_1c405ab8(int param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int local_10;
  int *local_c;
  int *local_8;
  
  iVar2 = param_1;
  iVar3 = (**(code **)(**(int **)(param_1 + -0x28) + 0x18))();
  iVar6 = 0;
  param_1 = 0;
  if (0 < iVar3) {
    do {
      iVar4 = (**(code **)(**(int **)(iVar2 + -0x28) + 0x1c))(iVar6);
      piVar1 = (int *)(iVar4 + 0xc);
      uVar5 = (**(code **)(*piVar1 + 0x24))(piVar1,&local_10);
      if ((int)uVar5 < 0) {
        return uVar5;
      }
      if ((local_10 == 1) && (iVar4 = (**(code **)(*piVar1 + 0x18))(piVar1,&local_8), -1 < iVar4)) {
        param_1 = param_1 + 1;
        iVar4 = (**(code **)*local_8)(local_8,&DAT_1c408a38,&local_c);
        (**(code **)(*local_8 + 8))(local_8);
        if (iVar4 < 0) {
          return 0;
        }
        iVar4 = (**(code **)(*local_c + 0x20))(local_c);
        (**(code **)(*local_c + 8))(local_c);
        if (iVar4 != 1) {
          return 0;
        }
      }
      iVar6 = iVar6 + 1;
    } while (iVar6 < iVar3);
  }
  return (uint)(param_1 != 0);
}

/* 1c405b5b  FUN_1c405b5b  (analyzer) */
undefined4 FUN_1c405b5b(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
  EnterCriticalSection(lpCriticalSection);
  *(undefined1 *)(param_1 + 0x95) = 1;
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c405b80  FUN_1c405b80  (analyzer) */
undefined4 FUN_1c405b80(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
  EnterCriticalSection(lpCriticalSection);
  *(undefined1 *)(param_1 + 0x95) = 0;
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c405ba5  FUN_1c405ba5  (function table) */
int FUN_1c405ba5(undefined4 param_1,int param_2)

{
  return (-(uint)(param_2 != 0) & 0x7fffbffd) + 0x80004003;
}

/* 1c405bba  FUN_1c405bba  (function table) */
undefined4 FUN_1c405bba(void)

{
  return 0x80004001;
}

/* 1c405bc2  FUN_1c405bc2  (function table) */
uint __fastcall FUN_1c405bc2(int param_1)

{
  if (*(int *)(*(int *)(param_1 + 0x70) + 0x14) == 0) {
    return 0x80040227;
  }
  if (*(char *)(param_1 + 0xa1) == '\0') {
    return -(uint)(*(int *)(param_1 + 0x6c) != 0) & 0x8004020b;
  }
  return 1;
}

/* 1c405beb  FUN_1c405beb  (analyzer) */
uint FUN_1c405beb(undefined4 *param_1,int *param_2,uint param_3)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  uint uVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  uint local_8;
  
  puVar3 = param_1;
  if (param_1 == (undefined4 *)0x0) {
    uVar4 = 1;
  }
  else {
    puVar6 = (undefined4 *)*param_1;
    uVar4 = (**(code **)(*param_2 + 0x1c))(param_2,*puVar6,puVar6[1],puVar6[2],puVar6[3]);
    if (param_3 != 0) {
      puVar6 = (undefined4 *)*param_1;
      uVar4 = (**(code **)(*param_2 + 0xc))
                        (param_2,*puVar6,puVar6[1],puVar6[2],puVar6[3],param_1[1],param_1[2]);
      if ((-1 < (int)uVar4) && (local_8 = 0, param_1[3] != 0)) {
        param_1 = (undefined4 *)0x0;
        while( true ) {
          puVar5 = (undefined4 *)(puVar3[4] + (int)param_1);
          puVar6 = (undefined4 *)puVar5[5];
          puVar1 = (undefined4 *)*puVar3;
          uVar4 = (**(code **)(*param_2 + 0x14))
                            (param_2,*puVar1,puVar1[1],puVar1[2],puVar1[3],*puVar5,puVar5[1],
                             puVar5[2],puVar5[3],puVar5[4],*puVar6,puVar6[1],puVar6[2],puVar6[3],
                             puVar5[6]);
          if ((int)uVar4 < 0) break;
          param_3 = 0;
          puVar6 = (undefined4 *)(puVar3[4] + (int)param_1);
          if (puVar6[7] != 0) {
            do {
              puVar1 = *(undefined4 **)(puVar6[8] + 4 + param_3 * 8);
              puVar5 = *(undefined4 **)(puVar6[8] + param_3 * 8);
              puVar2 = (undefined4 *)*puVar3;
              uVar4 = (**(code **)(*param_2 + 0x18))
                                (param_2,*puVar2,puVar2[1],puVar2[2],puVar2[3],*puVar6,*puVar5,
                                 puVar5[1],puVar5[2],puVar5[3],*puVar1,puVar1[1],puVar1[2],puVar1[3]
                                );
              if ((int)uVar4 < 0) goto LAB_1c405d10;
              param_3 = param_3 + 1;
              puVar6 = (undefined4 *)(puVar3[4] + (int)param_1);
            } while (param_3 < (uint)puVar6[7]);
          }
          if ((int)uVar4 < 0) break;
          local_8 = local_8 + 1;
          param_1 = param_1 + 9;
          if ((uint)puVar3[3] <= local_8) break;
        }
      }
    }
LAB_1c405d10:
    uVar4 = -(uint)(uVar4 != 0x80070002) & uVar4;
  }
  return uVar4;
}

/* 1c405d24  FUN_1c405d24  (analyzer) */
undefined4 __fastcall FUN_1c405d24(undefined4 param_1)

{
  InterlockedIncrement(&DAT_1c40a154);
  return param_1;
}

/* 1c405d38  FUN_1c405d38  (analyzer) */
void FUN_1c405d38(void)

{
  LONG LVar1;
  
  LVar1 = InterlockedDecrement(&DAT_1c40a154);
  if ((LVar1 == 0) && (DAT_1c40a150 != (HMODULE)0x0)) {
    FreeLibrary(DAT_1c40a150);
    DAT_1c40a150 = (HMODULE)0x0;
  }
  return;
}

/* 1c405d5f  FUN_1c405d5f  (analyzer) */
void FUN_1c405d5f(void)

{
  if (DAT_1c40a150 == (HMODULE)0x0) {
    DAT_1c40a150 = LoadLibraryA("OleAut32.dll");
  }
  return;
}

/* 1c405d79  FUN_1c405d79  (analyzer) */
int __thiscall FUN_1c405d79(void *this,undefined4 param_1,int param_2)

{
  FUN_1c405d24((undefined4 *)((int)this + 4));
  if (param_2 == 0) {
    param_2 = (int)this;
  }
  *(undefined4 *)((int)this + 4) = param_2;
  *(undefined4 *)((int)this + 8) = 0;
  return (int)this;
}

/* 1c405da5  FUN_1c405da5  (analyzer) */
undefined4 FUN_1c405da5(int *param_1,char *param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  bool bVar4;
  
  if (param_3 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    iVar2 = 0x10;
    bVar4 = true;
    pcVar3 = "";
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar4 = *param_2 == *pcVar3;
      param_2 = param_2 + 1;
      pcVar3 = pcVar3 + 1;
    } while (bVar4);
    if (bVar4) {
      FUN_1c405e3b(param_1,param_3);
      uVar1 = 0;
    }
    else {
      *param_3 = 0;
      uVar1 = 0x80004002;
    }
  }
  return uVar1;
}

/* 1c405de3  FUN_1c405de3  (function table) */
uint FUN_1c405de3(int param_1)

{
  uint uVar1;
  uint uVar2;
  
  InterlockedIncrement((LONG *)(param_1 + 8));
  uVar1 = *(uint *)(param_1 + 8);
  uVar2 = 1;
  if (1 < uVar1) {
    uVar2 = uVar1;
  }
  return uVar2;
}

/* 1c405e01  FUN_1c405e01  (function table) */
uint FUN_1c405e01(int *param_1)

{
  uint *lpAddend;
  LONG LVar1;
  uint uVar2;
  
  lpAddend = (uint *)(param_1 + 2);
  LVar1 = InterlockedDecrement((LONG *)lpAddend);
  if (LVar1 == 0) {
    *lpAddend = *lpAddend + 1;
    if (param_1 != (int *)0x0) {
      (**(code **)(*param_1 + 0xc))(1);
    }
    uVar2 = 0;
  }
  else {
    uVar2 = 1;
    if (1 < *lpAddend) {
      uVar2 = *lpAddend;
    }
  }
  return uVar2;
}

/* 1c405e3b  FUN_1c405e3b  (analyzer) */
undefined4 FUN_1c405e3b(int *param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    *param_2 = param_1;
    (**(code **)(*param_1 + 4))(param_1);
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c405e5b  FUN_1c405e5b  (analyzer) */
undefined4 * __thiscall FUN_1c405e5b(void *this,BOOL param_1)

{
  HANDLE pvVar1;
  
  pvVar1 = CreateEventA((LPSECURITY_ATTRIBUTES)0x0,param_1,0,(LPCSTR)0x0);
  *(HANDLE *)this = pvVar1;
  return this;
}

/* 1c405e75  FUN_1c405e75  (analyzer) */
void __fastcall FUN_1c405e75(undefined4 *param_1)

{
  if ((HANDLE)*param_1 != (HANDLE)0x0) {
    CloseHandle((HANDLE)*param_1);
  }
  return;
}

/* 1c405e83  FUN_1c405e83  (analyzer) */
short * FUN_1c405e83(short *param_1,short *param_2)

{
  short sVar1;
  short *psVar2;
  
  psVar2 = param_1;
  do {
    sVar1 = *param_2;
    *param_1 = sVar1;
    param_1 = param_1 + 1;
    param_2 = param_2 + 1;
  } while (sVar1 != 0);
  return psVar2;
}

/* 1c405ea1  FUN_1c405ea1  (analyzer) */
short * FUN_1c405ea1(short *param_1,short *param_2,int param_3)

{
  short sVar1;
  short *psVar2;
  int iVar3;
  
  psVar2 = param_1;
  if (param_3 != 0) {
    iVar3 = param_3 + -1;
    if (iVar3 != 0) {
      do {
        sVar1 = *param_2;
        *param_1 = sVar1;
        param_1 = param_1 + 1;
        param_2 = param_2 + 1;
        if (sVar1 == 0) break;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
    if (iVar3 == 0) {
      *param_1 = 0;
    }
  }
  return psVar2;
}

/* 1c405ed6  FUN_1c405ed6  (analyzer) */
int FUN_1c405ed6(ushort *param_1,ushort *param_2)

{
  ushort uVar1;
  ushort uVar2;
  
  uVar2 = *param_1;
  while( true ) {
    uVar1 = *param_2;
    if (uVar2 != uVar1) {
      return (uint)uVar2 - (uint)uVar1;
    }
    param_1 = param_1 + 1;
    if ((uVar2 == 0) || (param_2 = param_2 + 1, uVar1 == 0)) break;
    uVar2 = *param_1;
  }
  return 0;
}

/* 1c405f0d  FUN_1c405f0d  (analyzer) */
int FUN_1c405f0d(short *param_1)

{
  int iVar1;
  
  iVar1 = 0;
  for (; *param_1 != 0; param_1 = param_1 + 1) {
    iVar1 = iVar1 + 1;
  }
  return iVar1;
}

/* 1c405f21  FUN_1c405f21  (analyzer) */
/* WARNING: Removing unreachable block (ram,0x1c406101) */

longlong FUN_1c405f21(uint param_1,uint param_2,uint param_3,uint param_4,uint param_5,uint param_6,
                     uint param_7,uint param_8)

{
  ulonglong uVar1;
  byte bVar2;
  byte bVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  bool bVar10;
  bool bVar11;
  bool bVar12;
  ulonglong uVar13;
  longlong lVar14;
  longlong lVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  uint local_34;
  uint local_28;
  uint local_1c;
  int local_18;
  uint local_c;
  uint local_8;
  
  if ((int)param_2 < 0) {
    bVar12 = param_1 != 0;
    param_1 = -param_1;
    uVar5 = -(param_2 + bVar12);
  }
  else {
    uVar5 = param_2;
  }
  if ((int)param_4 < 0) {
    local_c = -param_3;
    local_8 = -(param_4 + (param_3 != 0));
  }
  else {
    local_c = param_3;
    local_8 = param_4;
  }
  if ((int)param_6 < 0) {
    param_3 = -param_5;
    uVar4 = -(param_6 + (param_5 != 0));
  }
  else {
    param_3 = param_5;
    uVar4 = param_6;
  }
  if (((int)param_2 < 1) && ((int)param_2 < 0)) {
    bVar2 = 1;
  }
  else {
    bVar2 = 0;
  }
  if (((int)param_4 < 1) && ((int)param_4 < 0)) {
    bVar3 = 1;
  }
  else {
    bVar3 = 0;
  }
  bVar12 = (bool)(bVar3 ^ bVar2);
  uVar13 = __allmul(param_1,0,local_c,0);
  lVar14 = __allmul(local_8,0,param_1,0);
  lVar15 = __allmul(uVar5,0,local_c,0);
  uVar1 = lVar15 + lVar14 + (uVar13 >> 0x20);
  uVar8 = (uint)uVar1;
  lVar14 = __allmul(uVar5,0,local_8,0);
  local_34 = (uint)uVar13;
  uVar1 = lVar14 + (uVar1 >> 0x20);
  local_28 = (uint)(uVar1 >> 0x20);
  if (param_7 == 0 && param_8 == 0) goto LAB_1c4060e3;
  if (bVar12) {
    uVar6 = -param_7;
    uVar5 = -(param_8 + (param_7 != 0));
    if ((int)param_8 < 0) goto LAB_1c406062;
    if ((int)param_8 < 1) {
      if (param_7 == 0) goto LAB_1c406062;
    }
LAB_1c406058:
    local_1c = 0xffffffff;
    local_18 = -1;
  }
  else {
    uVar5 = param_8;
    uVar6 = param_7;
    if (((int)param_8 < 1) && ((int)param_8 < 0)) goto LAB_1c406058;
LAB_1c406062:
    local_1c = 0;
    local_18 = 0;
  }
  bVar10 = CARRY4(uVar6,local_34);
  local_34 = uVar6 + local_34;
  bVar11 = CARRY4(uVar5,uVar8);
  uVar5 = uVar5 + uVar8;
  uVar8 = bVar10 + uVar5;
  uVar5 = (uint)bVar11 + (uint)CARRY4((uint)bVar10,uVar5);
  lVar14 = CONCAT44(local_18 + (uint)CARRY4(uVar5,local_1c),uVar5 + local_1c);
  lVar15 = uVar1 + lVar14;
  local_28 = (uint)((ulonglong)lVar15 >> 0x20);
  uVar1 = uVar1 + lVar14;
  if (lVar15 < 0) {
    bVar12 = !bVar12;
    uVar5 = ~local_34;
    local_34 = uVar5 + 1;
    uVar8 = ~uVar8 + (uint)(0xfffffffe < uVar5);
    uVar5 = (uint)(local_34 == 0 && uVar8 == 0);
    local_28 = ~local_28 + (uint)CARRY4(~(uint)lVar15,uVar5);
    uVar1 = CONCAT44(local_28,~(uint)lVar15 + uVar5);
  }
LAB_1c4060e3:
  iVar7 = 0;
  if (((int)param_6 < 1) && ((int)param_6 < 0)) {
    bVar12 = !bVar12;
  }
  if (uVar1 < CONCAT44(uVar4,param_3)) {
    if (uVar1 == 0) {
      lVar14 = __aulldiv(local_34,uVar8,param_3,uVar4);
      if (bVar12) {
        lVar14 = CONCAT44(-((int)((ulonglong)lVar14 >> 0x20) + (uint)((int)lVar14 != 0)),
                          -(int)lVar14);
      }
    }
    else if (uVar4 == 0) {
      uVar16 = __aulldiv(uVar8,(uint)uVar1,param_3,0);
      uVar17 = __aullrem(uVar8,(uint)uVar1,param_3,0);
      uVar17 = __aulldiv(local_34,(uint)uVar17,param_3,0);
      iVar9 = (int)uVar17;
      iVar7 = (int)uVar16 + (int)((ulonglong)uVar17 >> 0x20);
      if (bVar12) {
        bVar12 = iVar9 != 0;
        iVar9 = -iVar9;
        iVar7 = -(iVar7 + (uint)bVar12);
      }
      lVar14 = CONCAT44(iVar7,iVar9);
    }
    else {
      param_8 = 0x40;
      do {
        lVar14 = __allshl(1,iVar7);
        lVar15 = __allshl(1,local_28);
        local_28 = (uint)((ulonglong)lVar15 >> 0x20);
        uVar5 = (uint)lVar15;
        if ((uVar8 & 0x80000000) != 0) {
          uVar5 = uVar5 + 1;
        }
        lVar15 = __allshl(1,uVar8);
        uVar8 = (uint)((ulonglong)lVar15 >> 0x20);
        if ((uVar4 <= local_28) && ((uVar4 < local_28 || (param_3 <= uVar5)))) {
          local_28 = (local_28 - uVar4) - (uint)(uVar5 < param_3);
          lVar14 = lVar14 + 1;
        }
        iVar7 = (int)((ulonglong)lVar14 >> 0x20);
        param_5 = (uint)lVar14;
        param_8 = param_8 - 1;
      } while (param_8 != 0);
      if (bVar12) {
        lVar14 = CONCAT44(-(iVar7 + (uint)(param_5 != 0)),-param_5);
      }
    }
  }
  else if (bVar12) {
    lVar14 = -0x8000000000000000;
  }
  else {
    lVar14 = 0x7fffffffffffffff;
  }
  return lVar14;
}

/* 1c406217  FUN_1c406217  (analyzer) */
DWORD FUN_1c406217(HANDLE param_1,DWORD param_2,HWND param_3,UINT param_4)

{
  bool bVar1;
  HWND hWnd;
  DWORD DVar2;
  BOOL BVar3;
  DWORD DVar4;
  HANDLE pvVar5;
  bool bVar6;
  UINT UVar7;
  WPARAM wParam;
  int nPriority;
  LPARAM lParam;
  DWORD local_24;
  uint local_20;
  tagMSG local_1c;
  
  bVar1 = false;
  if ((param_2 != 0xffffffff) && (param_2 != 0)) {
    local_24 = GetTickCount();
  }
  bVar6 = param_3 != (HWND)0x0;
  while( true ) {
    DVar4 = param_2;
    if (10 < param_2) {
      DVar4 = 10;
    }
    DVar2 = MsgWaitForMultipleObjects(1,&param_1,0,DVar4,(-(uint)bVar6 & 8) + 0x40);
    UVar7 = param_4;
    hWnd = param_3;
    if ((DVar2 != 1) && ((DVar2 != 0x102 || (DVar4 == param_2)))) break;
    if (param_3 != (HWND)0x0) {
      while (BVar3 = PeekMessageA(&local_1c,hWnd,UVar7,UVar7,1), BVar3 != 0) {
        DispatchMessageA(&local_1c);
      }
    }
    PeekMessageA(&local_1c,(HWND)0x0,0,0,0);
    if ((param_2 != 0xffffffff) && (param_2 != 0)) {
      DVar4 = GetTickCount();
      if (param_2 < DVar4 - local_24) {
        param_2 = 0;
      }
      else {
        param_2 = param_2 - (DVar4 - local_24);
      }
      local_24 = DVar4;
    }
    if (!bVar1) {
      pvVar5 = GetCurrentThread();
      local_20 = GetThreadPriority(pvVar5);
      if (local_20 < 2) {
        nPriority = 2;
        pvVar5 = GetCurrentThread();
        SetThreadPriority(pvVar5,nPriority);
      }
      bVar1 = true;
    }
  }
  if (bVar1) {
    pvVar5 = GetCurrentThread();
    SetThreadPriority(pvVar5,local_20);
    DVar4 = GetQueueStatus(8);
    if ((DVar4 >> 0x10 & 8) != 0) {
      lParam = 0;
      wParam = 0;
      UVar7 = 0;
      DVar4 = GetCurrentThreadId();
      PostThreadMessageA(DVar4,UVar7,wParam,lParam);
    }
  }
  return DVar2;
}

/* 1c40636e  FUN_1c40636e  (analyzer) */
void __fastcall FUN_1c40636e(int *param_1)

{
  int *piVar1;
  
  piVar1 = (int *)*param_1;
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
  }
  return;
}

/* 1c40637b  FUN_1c40637b  (analyzer) */
undefined4 FUN_1c40637b(undefined4 param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  
  if (param_2 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    *param_2 = 1;
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c406395  FUN_1c406395  (analyzer) */
uint FUN_1c406395(int *param_1,undefined4 param_2,int *param_3,undefined4 param_4,int *param_5)

{
  HMODULE hModule;
  FARPROC pFVar1;
  int iVar2;
  DWORD DVar3;
  uint uVar4;
  
  if (param_5 == (int *)0x0) {
    return 0x80004003;
  }
  *param_5 = 0;
  if (param_3 != (int *)0x0) {
    return 0x8002802b;
  }
  if (*param_1 == 0) {
    hModule = (HMODULE)FUN_1c405d5f();
    if ((hModule == (HMODULE)0x0) ||
       (pFVar1 = GetProcAddress(hModule,"LoadRegTypeLib"), pFVar1 == (FARPROC)0x0)) {
LAB_1c406409:
      DVar3 = GetLastError();
      return -(uint)(DVar3 != 0) & (DVar3 & 0xffff | 0x80070000);
    }
    iVar2 = (*pFVar1)(&DAT_1c408a68,1,0,param_4,&param_3);
    if (iVar2 < 0) {
      pFVar1 = GetProcAddress(hModule,"LoadTypeLib");
      if (pFVar1 == (FARPROC)0x0) goto LAB_1c406409;
      uVar4 = (*pFVar1)(L"control.tlb",&param_3);
      if ((int)uVar4 < 0) {
        return uVar4;
      }
    }
    uVar4 = (**(code **)(*param_3 + 0x18))(param_3,param_2,param_1);
    (**(code **)(*param_3 + 8))(param_3);
    if ((int)uVar4 < 0) {
      return uVar4;
    }
  }
  *param_5 = *param_1;
  (**(code **)(*(int *)*param_1 + 4))((int *)*param_1);
  return 0;
}

/* 1c40646c  FUN_1c40646c  (analyzer) */
uint FUN_1c40646c(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,int *param_5
                 ,undefined4 param_6)

{
  uint uVar1;
  
  uVar1 = FUN_1c406395(param_1,param_2,(int *)0x0,param_5,(int *)&param_5);
  if (-1 < (int)uVar1) {
    uVar1 = (**(code **)(*param_5 + 0x28))(param_5,param_3,param_4,param_6);
    (**(code **)(*param_5 + 8))(param_5);
  }
  return uVar1;
}

/* 1c4064ae  FUN_1c4064ae  (analyzer) */
int __thiscall FUN_1c4064ae(void *this,undefined4 param_1,int param_2)

{
  FUN_1c405d79((void *)((int)this + 4),param_1,param_2);
  *(undefined4 *)((int)this + 0x10) = 0;
  return (int)this;
}

/* 1c4064cb  FUN_1c4064cb  (analyzer) */
void FUN_1c4064cb(int *param_1,char *param_2,undefined4 *param_3)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = param_2;
  pcVar3 = &DAT_1c408958;
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (bVar4);
  if (bVar4) {
    FUN_1c405e3b(param_1 + -1,param_3);
  }
  else {
    FUN_1c405da5(param_1,param_2,param_3);
  }
  return;
}

/* 1c406503  FUN_1c406503  (function table) */
void FUN_1c406503(int param_1,undefined4 *param_2)

{
  FUN_1c40637b(param_1 + 0x10,param_2);
  return;
}

/* 1c406517  FUN_1c406517  (function table) */
void FUN_1c406517(int param_1,int *param_2,undefined4 param_3,int *param_4)

{
  FUN_1c406395((int *)(param_1 + 0x10),&DAT_1c408958,param_2,param_3,param_4);
  return;
}

/* 1c406538  FUN_1c406538  (function table) */
void FUN_1c406538(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,int *param_5,
                 undefined4 param_6)

{
  FUN_1c40646c((int *)(param_1 + 0x10),&DAT_1c408958,param_3,param_4,param_5,param_6);
  return;
}

/* 1c40655c  FUN_1c40655c  (function table) */
int FUN_1c40655c(int *param_1,undefined4 param_2,int *param_3,undefined4 param_4,undefined4 param_5,
                undefined4 param_6,undefined4 param_7,undefined4 param_8,undefined4 param_9)

{
  int iVar1;
  char *pcVar2;
  int *piVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = "";
  piVar3 = param_3;
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == (char)*piVar3;
    pcVar2 = pcVar2 + 1;
    piVar3 = (int *)((int)piVar3 + 1);
  } while (bVar4);
  if (bVar4) {
    iVar1 = (**(code **)(*param_1 + 0x10))(param_1,0,param_4,&param_3);
    if (-1 < iVar1) {
      iVar1 = (**(code **)(*param_3 + 0x2c))
                        (param_3,param_1,param_2,param_5,param_6,param_7,param_8,param_9);
      (**(code **)(*param_3 + 8))(param_3);
    }
  }
  else {
    iVar1 = -0x7ffdffff;
  }
  return iVar1;
}

/* 1c4065be  FUN_1c4065be  (analyzer) */
undefined4 * __thiscall
FUN_1c4065be(void *this,undefined4 param_1,int param_2,undefined4 *param_3,int param_4)

{
  FUN_1c4064ae((undefined4 *)((int)this + 4),param_1,param_2);
  *(undefined ***)this = &PTR_FUN_1c408840;
  *(int *)((int)this + 0x18) = param_4;
  *(undefined4 *)((int)this + 4) = &PTR_FUN_1c4087f8;
  *(undefined ***)((int)this + 8) = &PTR_FUN_1c4087e8;
  if (param_4 == 0) {
    *param_3 = 0x80004003;
  }
  return this;
}

/* 1c406603  FUN_1c406603  (function table) */
void * __thiscall FUN_1c406603(void *this,byte param_1)

{
  void *pvVar1;
  
  pvVar1 = (void *)((int)this + -8);
  FUN_1c406630((-(uint)(pvVar1 != (void *)0x0) & (int)this - 4U) + 4);
  if ((param_1 & 1) != 0) {
    operator_delete(pvVar1);
  }
  return pvVar1;
}

/* 1c406630  FUN_1c406630  (analyzer) */
void __fastcall FUN_1c406630(int param_1)

{
  FUN_1c40636e((int *)(param_1 + 0xc));
  FUN_1c405d38();
  return;
}

/* 1c406654  FUN_1c406654  (function table) */
undefined4 FUN_1c406654(int *param_1,char *param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  bool bVar5;
  
  if (param_3 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    *param_3 = 0;
    iVar2 = 0x10;
    bVar5 = true;
    pcVar3 = param_2;
    pcVar4 = &DAT_1c408948;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (bVar5) {
      uVar1 = FUN_1c405e3b(param_1 + -2,param_3);
    }
    else {
      uVar1 = FUN_1c4064cb(param_1,param_2,param_3);
    }
  }
  return uVar1;
}

/* 1c40669b  FUN_1c40669b  (analyzer) */
undefined4 __thiscall FUN_1c40669b(void *this,int *param_1)

{
  int *piVar1;
  int iVar2;
  void *local_8;
  
  piVar1 = param_1;
  *param_1 = 0;
  local_8 = this;
  iVar2 = (**(code **)(**(int **)((int)this + 0x18) + 0x18))(*(int **)((int)this + 0x18),&param_1);
  if (-1 < iVar2) {
    iVar2 = (**(code **)*param_1)(param_1,&DAT_1c408958,&local_8);
    (**(code **)(*param_1 + 8))(param_1);
    if (-1 < iVar2) {
      *piVar1 = (int)local_8;
      return 0;
    }
  }
  return 0x80004001;
}

/* 1c4066ec  FUN_1c4066ec  (analyzer) */
undefined4 __thiscall FUN_1c4066ec(void *this,int *param_1)

{
  int *piVar1;
  int iVar2;
  void *local_8;
  
  piVar1 = param_1;
  *param_1 = 0;
  local_8 = this;
  iVar2 = (**(code **)(**(int **)((int)this + 0x18) + 0x18))(*(int **)((int)this + 0x18),&param_1);
  if (-1 < iVar2) {
    iVar2 = (**(code **)*param_1)(param_1,&DAT_1c408948,&local_8);
    (**(code **)(*param_1 + 8))(param_1);
    if (-1 < iVar2) {
      *piVar1 = (int)local_8;
      return 0;
    }
  }
  return 0x80004001;
}

/* 1c40673d  FUN_1c40673d  (function table) */
int FUN_1c40673d(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0xc))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c40676f  FUN_1c40676f  (function table) */
int FUN_1c40676f(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x10))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4067a1  FUN_1c4067a1  (function table) */
int FUN_1c4067a1(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x14))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4067d3  FUN_1c4067d3  (function table) */
int FUN_1c4067d3(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x18))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406805  FUN_1c406805  (function table) */
int FUN_1c406805(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x24))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406837  FUN_1c406837  (function table) */
int FUN_1c406837(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x1c))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406869  FUN_1c406869  (function table) */
int FUN_1c406869(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x20))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c40689b  FUN_1c40689b  (function table) */
int FUN_1c40689b(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                undefined4 param_5,undefined4 param_6)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x34))(param_1,param_2,param_3,param_4,param_5,param_6);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4068d9  FUN_1c4068d9  (function table) */
int FUN_1c4068d9(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                undefined4 param_5)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x38))(param_1,param_2,param_3,param_4,param_5);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406914  FUN_1c406914  (function table) */
int FUN_1c406914(int *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x3c))(param_1,param_2,param_3);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406949  FUN_1c406949  (analyzer) */
int __thiscall FUN_1c406949(void *this,undefined *param_1,undefined4 param_2)

{
  int iVar1;
  int *local_8;
  
  local_8 = this;
  iVar1 = FUN_1c4066ec(this,(int *)&local_8);
  if (-1 < iVar1) {
    iVar1 = (*(code *)param_1)(local_8,param_2);
    (**(code **)(*local_8 + 8))(local_8);
  }
  return iVar1;
}

/* 1c406978  FUN_1c406978  (function table) */
int FUN_1c406978(int *param_1,undefined4 param_2)

{
  int iVar1;
  undefined4 unaff_retaddr;
  
  iVar1 = (**(code **)(*param_1 + 0x50))(param_2,0);
  if (iVar1 < 0) {
    iVar1 = FUN_1c406949(param_1,&LAB_1c406f44,unaff_retaddr);
  }
  else {
    iVar1 = 0;
  }
  return iVar1;
}

/* 1c4069a6  FUN_1c4069a6  (function table) */
void FUN_1c4069a6(void *param_1,undefined4 param_2)

{
  FUN_1c406949(param_1,&LAB_1c406f3b,param_2);
  return;
}

/* 1c4069bb  FUN_1c4069bb  (function table) */
void FUN_1c4069bb(void *param_1,undefined4 param_2)

{
  FUN_1c406949(param_1,&LAB_1c406f29,param_2);
  return;
}

/* 1c4069d0  FUN_1c4069d0  (function table) */
void FUN_1c4069d0(void *param_1,undefined4 param_2)

{
  FUN_1c406949(param_1,&LAB_1c406f32,param_2);
  return;
}

/* 1c4069e5  FUN_1c4069e5  (function table) */
int FUN_1c4069e5(int *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x40))(param_1,param_2,param_3);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406a1a  FUN_1c406a1a  (function table) */
int FUN_1c406a1a(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x48))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406a4c  FUN_1c406a4c  (function table) */
int FUN_1c406a4c(int *param_1,double param_2)

{
  int iVar1;
  
  if (param_2 == 0.0) {
    iVar1 = -0x7ff8ffa9;
  }
  else {
    iVar1 = FUN_1c4066ec(param_1,(int *)&param_1);
    if (-1 < iVar1) {
      iVar1 = (**(code **)(*param_1 + 0x44))(param_1,param_2);
      (**(code **)(*param_1 + 8))(param_1);
    }
  }
  return iVar1;
}

/* 1c406a94  FUN_1c406a94  (function table) */
int FUN_1c406a94(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x1c))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406ac9  FUN_1c406ac9  (function table) */
int FUN_1c406ac9(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x24))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406afe  FUN_1c406afe  (function table) */
int FUN_1c406afe(int *param_1,undefined8 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x20))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406b38  FUN_1c406b38  (function table) */
int FUN_1c406b38(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x28))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406b6d  FUN_1c406b6d  (function table) */
int FUN_1c406b6d(int *param_1,undefined8 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x2c))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406ba7  FUN_1c406ba7  (function table) */
int FUN_1c406ba7(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x30))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406bdc  FUN_1c406bdc  (function table) */
int FUN_1c406bdc(int *param_1,undefined8 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x34))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406c16  FUN_1c406c16  (function table) */
int FUN_1c406c16(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x3c))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406c4b  FUN_1c406c4b  (function table) */
int FUN_1c406c4b(int *param_1,double param_2)

{
  int iVar1;
  
  if (param_2 == 0.0) {
    iVar1 = -0x7ff8ffa9;
  }
  else {
    iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
    if (-1 < iVar1) {
      iVar1 = (**(code **)(*param_1 + 0x38))(param_1,param_2);
      (**(code **)(*param_1 + 8))(param_1);
    }
  }
  return iVar1;
}

/* 1c406c96  FUN_1c406c96  (function table) */
int FUN_1c406c96(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x40))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406ccb  FUN_1c406ccb  (function table) */
int FUN_1c406ccb(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c40669b(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x44))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c406d00  FUN_1c406d00  (analyzer) */
undefined4 * __thiscall
FUN_1c406d00(void *this,undefined4 param_1,int param_2,undefined4 *param_3,int param_4)

{
  FUN_1c4065be(this,param_1,param_2,param_3,param_4);
  InitializeCriticalSection((LPCRITICAL_SECTION)((int)this + 0x1c));
  *(undefined4 *)((int)this + 0x48) = 1;
  *(undefined4 *)((int)this + 0x38) = 0;
  *(undefined4 *)((int)this + 0x40) = 0;
  *(undefined4 *)((int)this + 0x3c) = 0;
  *(undefined4 *)((int)this + 0x44) = 0;
  *(undefined ***)this = &PTR_FUN_1c4088f0;
  *(undefined ***)((int)this + 4) = &PTR_FUN_1c4088a8;
  *(undefined ***)((int)this + 8) = &PTR_FUN_1c408898;
  return this;
}

/* 1c406d51  FUN_1c406d51  (function table) */
int __thiscall FUN_1c406d51(void *this,byte param_1)

{
  FUN_1c406d71((int)this);
  if ((param_1 & 1) != 0) {
    operator_delete((void *)((int)this + -8));
  }
  return (int)this + -8;
}

/* 1c406d71  FUN_1c406d71  (analyzer) */
void __fastcall FUN_1c406d71(int param_1)

{
  DeleteCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x14));
  FUN_1c406630((-(uint)(param_1 != 8) & param_1 - 4U) + 4);
  return;
}

/* 1c406d94  FUN_1c406d94  (analyzer) */
int __thiscall FUN_1c406d94(void *this,int *param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int iVar1;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  lpCriticalSection = (LPCRITICAL_SECTION)((int)this + 0x1c);
  EnterCriticalSection(lpCriticalSection);
  iVar1 = (**(code **)(*param_1 + 0x14))(param_1,&local_c,&local_14);
  if (iVar1 < 0) {
    LeaveCriticalSection(lpCriticalSection);
  }
  else {
    *(undefined4 *)((int)this + 0x48) = 0;
    *(undefined4 *)((int)this + 0x38) = local_c;
    *(undefined4 *)((int)this + 0x3c) = local_8;
    *(undefined4 *)((int)this + 0x40) = local_14;
    *(undefined4 *)((int)this + 0x44) = local_10;
    LeaveCriticalSection(lpCriticalSection);
    iVar1 = 0;
  }
  return iVar1;
}

/* 1c406df7  FUN_1c406df7  (function table) */
void FUN_1c406df7(int param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)**(undefined4 **)(param_1 + 0xc))(*(undefined4 **)(param_1 + 0xc),param_2,param_3);
  return;
}

/* 1c406e0e  FUN_1c406e0e  (function table) */
void FUN_1c406e0e(int param_1)

{
  (**(code **)(**(int **)(param_1 + 0xc) + 4))(*(int **)(param_1 + 0xc));
  return;
}

/* 1c406e1e  FUN_1c406e1e  (function table) */
int __thiscall FUN_1c406e1e(void *this,undefined4 param_1,int param_2)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int iVar1;
  
  lpCriticalSection = (LPCRITICAL_SECTION)((int)this + 0x1c);
  EnterCriticalSection(lpCriticalSection);
  if (*(int *)((int)this + 0x48) == 1) {
    LeaveCriticalSection(lpCriticalSection);
    iVar1 = -0x7fffbffb;
  }
  else {
    iVar1 = (**(code **)(*(int *)this + 0x34))
                      (this,param_1,0,*(undefined4 *)((int)this + 0x38),
                       *(undefined4 *)((int)this + 0x3c),&DAT_1c408aa8);
    if ((param_2 != 0) && (-1 < iVar1)) {
      iVar1 = (**(code **)(*(int *)this + 0x34))
                        (this,param_2,0,*(undefined4 *)((int)this + 0x40),
                         *(undefined4 *)((int)this + 0x44),&DAT_1c408aa8);
    }
    LeaveCriticalSection(lpCriticalSection);
  }
  return iVar1;
}

/* 1c406e91  FUN_1c406e91  (function table) */
void FUN_1c406e91(int param_1)

{
  (**(code **)(**(int **)(param_1 + 0xc) + 8))(*(int **)(param_1 + 0xc));
  return;
}

/* 1c406ea1  FUN_1c406ea1  (function table) */
undefined4 FUN_1c406ea1(void)

{
  return 0x80004005;
}

/* 1c406ea9  FUN_1c406ea9  (analyzer) */
undefined4 __fastcall FUN_1c406ea9(int param_1)

{
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x1c));
  *(undefined4 *)(param_1 + 0x38) = 0;
  *(undefined4 *)(param_1 + 0x40) = 0;
  *(undefined4 *)(param_1 + 0x3c) = 0;
  *(undefined4 *)(param_1 + 0x44) = 0;
  *(undefined4 *)(param_1 + 0x48) = 1;
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x1c));
  return 0;
}

/* 1c406ed8  FUN_1c406ed8  (analyzer) */
int __fastcall FUN_1c406ed8(int *param_1)

{
  int iVar1;
  int *local_c;
  int *local_8;
  
  if (param_1[0x12] == 1) {
    iVar1 = -0x7fffbffb;
  }
  else {
    local_c = param_1;
    local_8 = param_1;
    iVar1 = (**(code **)(*param_1 + 0x2c))(param_1,&local_c);
    if (-1 < iVar1) {
      EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 7));
      param_1[0x10] = (int)local_c;
      param_1[0xe] = (int)local_c;
      param_1[0x11] = (int)local_8;
      param_1[0xf] = (int)local_8;
      LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 7));
    }
  }
  return iVar1;
}

/* 1c406f4d  FUN_1c406f4d  (function table) */
void FUN_1c406f4d(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c406df7(param_1 + -4,param_2,param_3);
  return;
}

/* 1c406f57  FUN_1c406f57  (function table) */
void FUN_1c406f57(int param_1)

{
  FUN_1c406e0e(param_1 + -4);
  return;
}

/* 1c406f61  FUN_1c406f61  (function table) */
void FUN_1c406f61(int param_1)

{
  FUN_1c406e91(param_1 + -4);
  return;
}

/* 1c406f6b  FUN_1c406f6b  (analyzer) */
void __fastcall FUN_1c406f6b(undefined4 *param_1)

{
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 10;
  param_1[4] = 0;
  param_1[5] = 0;
  return;
}

/* 1c406f87  FUN_1c406f87  (analyzer) */
void __fastcall FUN_1c406f87(undefined4 *param_1)

{
  FUN_1c406f99(param_1);
  FUN_1c40709d((int)(param_1 + 3));
  return;
}

/* 1c406f99  FUN_1c406f99  (analyzer) */
void __fastcall FUN_1c406f99(undefined4 *param_1)

{
  void *pvVar1;
  void *pvVar2;
  
  pvVar2 = (void *)*param_1;
  while (pvVar2 != (void *)0x0) {
    pvVar1 = *(void **)((int)pvVar2 + 4);
    operator_delete(pvVar2);
    pvVar2 = pvVar1;
  }
  param_1[2] = 0;
  param_1[1] = 0;
  *param_1 = 0;
  return;
}

/* 1c406fbf  FUN_1c406fbf  (analyzer) */
undefined4 __fastcall FUN_1c406fbf(undefined4 *param_1)

{
  return *param_1;
}

/* 1c406fc2  FUN_1c406fc2  (analyzer) */
undefined4 FUN_1c406fc2(int *param_1)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = *param_1;
  uVar2 = 0;
  if (iVar1 != 0) {
    *param_1 = *(int *)(iVar1 + 4);
    uVar2 = *(undefined4 *)(iVar1 + 8);
  }
  return uVar2;
}

/* 1c406fd7  FUN_1c406fd7  (analyzer) */
undefined4 FUN_1c406fd7(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = 0;
  if (param_1 != 0) {
    uVar1 = *(undefined4 *)(param_1 + 8);
  }
  return uVar1;
}

/* 1c406fe5  FUN_1c406fe5  (analyzer) */
int __thiscall FUN_1c406fe5(void *this,int param_1)

{
  int iVar1;
  int iVar2;
  
  iVar1 = FUN_1c406fbf(this);
  while( true ) {
    if (iVar1 == 0) {
      return 0;
    }
    iVar2 = FUN_1c406fd7(iVar1);
    if (iVar2 == param_1) break;
    if (iVar1 == 0) {
      iVar1 = *(int *)this;
    }
    else {
      iVar1 = *(int *)(iVar1 + 4);
    }
  }
  return iVar1;
}

/* 1c40701a  FUN_1c40701a  (analyzer) */
void __thiscall FUN_1c40701a(void *this,undefined4 param_1)

{
  undefined4 *puVar1;
  
  puVar1 = (undefined4 *)FUN_1c4070b5((int)this + 0xc);
  if ((puVar1 == (undefined4 *)0x0) && (puVar1 = operator_new(0xc), puVar1 == (undefined4 *)0x0)) {
    return;
  }
  puVar1[2] = param_1;
  puVar1[1] = 0;
  *puVar1 = *(undefined4 *)((int)this + 4);
  if (*(int *)((int)this + 4) == 0) {
    *(undefined4 **)this = puVar1;
  }
  else {
    *(undefined4 **)(*(int *)((int)this + 4) + 4) = puVar1;
  }
  *(int *)((int)this + 8) = *(int *)((int)this + 8) + 1;
  *(undefined4 **)((int)this + 4) = puVar1;
  return;
}

/* 1c40705d  FUN_1c40705d  (analyzer) */
undefined4 __thiscall FUN_1c40705d(void *this,undefined4 *param_1)

{
  undefined4 uVar1;
  int iVar2;
  void *local_8;
  
  local_8 = this;
  local_8 = (void *)FUN_1c406fbf(param_1);
  do {
    if (local_8 == (void *)0x0) {
      return 1;
    }
    uVar1 = FUN_1c406fc2((int *)&local_8);
    iVar2 = FUN_1c40701a(this,uVar1);
  } while (iVar2 != 0);
  return 0;
}

/* 1c40709d  FUN_1c40709d  (analyzer) */
void __fastcall FUN_1c40709d(int param_1)

{
  void *pvVar1;
  void *pvVar2;
  
  pvVar2 = *(void **)(param_1 + 8);
  while (pvVar2 != (void *)0x0) {
    pvVar1 = *(void **)((int)pvVar2 + 4);
    operator_delete(pvVar2);
    pvVar2 = pvVar1;
  }
  return;
}

/* 1c4070b5  FUN_1c4070b5  (analyzer) */
void __fastcall FUN_1c4070b5(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 8) != 0) {
    uVar1 = *(undefined4 *)(*(int *)(param_1 + 8) + 4);
    *(int *)(param_1 + 4) = *(int *)(param_1 + 4) + -1;
    *(undefined4 *)(param_1 + 8) = uVar1;
  }
  return;
}

/* 1c4070d0  operator_delete  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1c4070d6  operator_new  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1c4070dc  purecall  (function table) */
/* Forwarding thunk. See assembly. */

/* 1c4070f0  __alldiv  (analyzer) */
/* Library Function - Single Match
    __alldiv
   
   Library: Visual Studio */

undefined8 __alldiv(uint param_1,uint param_2,uint param_3,uint param_4)

{
  ulonglong uVar1;
  longlong lVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  bool bVar9;
  char cVar10;
  
  cVar10 = (int)param_2 < 0;
  if ((bool)cVar10) {
    bVar9 = param_1 != 0;
    param_1 = -param_1;
    param_2 = -(uint)bVar9 - param_2;
  }
  if ((int)param_4 < 0) {
    cVar10 = cVar10 + '\x01';
    bVar9 = param_3 != 0;
    param_3 = -param_3;
    param_4 = -(uint)bVar9 - param_4;
  }
  if (param_4 == 0) {
    uVar4 = param_2 / param_3;
    iVar5 = (int)(((ulonglong)param_2 % (ulonglong)param_3 << 0x20 | (ulonglong)param_1) /
                 (ulonglong)param_3);
  }
  else {
    uVar7 = param_1;
    uVar4 = param_3;
    uVar6 = param_2;
    uVar8 = param_4;
    do {
      uVar3 = uVar8 & 1;
      uVar8 = uVar8 >> 1;
      uVar4 = (uint)(CONCAT14(uVar3 != 0,uVar4) >> 1);
      uVar3 = uVar6 & 1;
      uVar6 = uVar6 >> 1;
      uVar7 = (uint)(CONCAT14(uVar3 != 0,uVar7) >> 1);
    } while (uVar8 != 0);
    uVar1 = CONCAT44(uVar6,uVar7) / (ulonglong)uVar4;
    iVar5 = (int)uVar1;
    lVar2 = (ulonglong)param_3 * (uVar1 & 0xffffffff);
    uVar4 = (uint)((ulonglong)lVar2 >> 0x20);
    uVar7 = uVar4 + iVar5 * param_4;
    if (((CARRY4(uVar4,iVar5 * param_4)) || (param_2 < uVar7)) ||
       ((param_2 <= uVar7 && (param_1 < (uint)lVar2)))) {
      iVar5 = iVar5 + -1;
    }
    uVar4 = 0;
  }
  if (cVar10 == '\x01') {
    bVar9 = iVar5 != 0;
    iVar5 = -iVar5;
    uVar4 = -(uint)bVar9 - uVar4;
  }
  return CONCAT44(uVar4,iVar5);
}

/* 1c4071a0  __allshl  (analyzer) */
/* Library Function - Single Match
    __allshl
   
   Library: Visual Studio */

longlong __fastcall __allshl(byte param_1,int param_2)

{
  uint in_EAX;
  
  if (0x3f < param_1) {
    return 0;
  }
  if (param_1 < 0x20) {
    return CONCAT44(param_2 << (param_1 & 0x1f) | in_EAX >> 0x20 - (param_1 & 0x1f),
                    in_EAX << (param_1 & 0x1f));
  }
  return (ulonglong)(in_EAX << (param_1 & 0x1f)) << 0x20;
}

/* 1c4071c0  __aullrem  (analyzer) */
/* Library Function - Single Match
    __aullrem
   
   Library: Visual Studio */

undefined8 __aullrem(uint param_1,uint param_2,uint param_3,uint param_4)

{
  ulonglong uVar1;
  longlong lVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  bool bVar10;
  
  if (param_4 == 0) {
    iVar7 = (int)(((ulonglong)param_2 % (ulonglong)param_3 << 0x20 | (ulonglong)param_1) %
                 (ulonglong)param_3);
    iVar8 = 0;
  }
  else {
    uVar5 = param_1;
    uVar6 = param_4;
    uVar9 = param_2;
    uVar4 = param_3;
    do {
      uVar3 = uVar6 & 1;
      uVar6 = uVar6 >> 1;
      uVar4 = (uint)(CONCAT14(uVar3 != 0,uVar4) >> 1);
      uVar3 = uVar9 & 1;
      uVar9 = uVar9 >> 1;
      uVar5 = (uint)(CONCAT14(uVar3 != 0,uVar5) >> 1);
    } while (uVar6 != 0);
    uVar1 = CONCAT44(uVar9,uVar5) / (ulonglong)uVar4;
    uVar4 = (int)uVar1 * param_4;
    lVar2 = (uVar1 & 0xffffffff) * (ulonglong)param_3;
    uVar6 = (uint)((ulonglong)lVar2 >> 0x20);
    uVar5 = (uint)lVar2;
    uVar9 = uVar6 + uVar4;
    if (((CARRY4(uVar6,uVar4)) || (param_2 < uVar9)) || ((param_2 <= uVar9 && (param_1 < uVar5)))) {
      bVar10 = uVar5 < param_3;
      uVar5 = uVar5 - param_3;
      uVar9 = (uVar9 - param_4) - (uint)bVar10;
    }
    iVar7 = -(uVar5 - param_1);
    iVar8 = -(uint)(uVar5 - param_1 != 0) - ((uVar9 - param_2) - (uint)(uVar5 < param_1));
  }
  return CONCAT44(iVar8,iVar7);
}

/* 1c407240  __aulldiv  (analyzer) */
/* Library Function - Single Match
    __aulldiv
   
   Library: Visual Studio */

undefined8 __aulldiv(uint param_1,uint param_2,uint param_3,uint param_4)

{
  ulonglong uVar1;
  longlong lVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  
  if (param_4 == 0) {
    uVar4 = param_2 / param_3;
    iVar5 = (int)(((ulonglong)param_2 % (ulonglong)param_3 << 0x20 | (ulonglong)param_1) /
                 (ulonglong)param_3);
  }
  else {
    uVar8 = param_1;
    uVar6 = param_4;
    uVar7 = param_2;
    uVar4 = param_3;
    do {
      uVar3 = uVar6 & 1;
      uVar6 = uVar6 >> 1;
      uVar4 = (uint)(CONCAT14(uVar3 != 0,uVar4) >> 1);
      uVar3 = uVar7 & 1;
      uVar7 = uVar7 >> 1;
      uVar8 = (uint)(CONCAT14(uVar3 != 0,uVar8) >> 1);
    } while (uVar6 != 0);
    uVar1 = CONCAT44(uVar7,uVar8) / (ulonglong)uVar4;
    iVar5 = (int)uVar1;
    lVar2 = (ulonglong)param_3 * (uVar1 & 0xffffffff);
    uVar4 = (uint)((ulonglong)lVar2 >> 0x20);
    uVar8 = uVar4 + iVar5 * param_4;
    if (((CARRY4(uVar4,iVar5 * param_4)) || (param_2 < uVar8)) ||
       ((param_2 <= uVar8 && (param_1 < (uint)lVar2)))) {
      iVar5 = iVar5 + -1;
    }
    uVar4 = 0;
  }
  return CONCAT44(uVar4,iVar5);
}

/* 1c4072b0  __allmul  (analyzer) */
/* Library Function - Single Match
    __allmul
   
   Library: Visual Studio */

longlong __allmul(uint param_1,int param_2,uint param_3,int param_4)

{
  if (param_4 == 0 && param_2 == 0) {
    return (ulonglong)param_1 * (ulonglong)param_3;
  }
  return CONCAT44((int)((ulonglong)param_1 * (ulonglong)param_3 >> 0x20) +
                  param_2 * param_3 + param_1 * param_4,
                  (int)((ulonglong)param_1 * (ulonglong)param_3));
}

/* 1c4072f0  Unwind@1c4072f0  (analyzer) */
void Unwind_1c4072f0(void)

{
  int unaff_EBP;
  
  FUN_1c402199(*(int *)(unaff_EBP + -0x10) + 4);
  return;
}

/* 1c407310  Unwind@1c407310  (analyzer) */
void Unwind_1c407310(void)

{
  int unaff_EBP;
  
  operator_delete(*(void **)(unaff_EBP + 4));
  return;
}

/* 1c40731b  Unwind@1c40731b  (analyzer) */
void Unwind_1c40731b(void)

{
  int unaff_EBP;
  
  operator_delete(*(void **)(unaff_EBP + 4));
  return;
}

/* 1c407330  Unwind@1c407330  (analyzer) */
void Unwind_1c407330(void)

{
  int unaff_EBP;
  
  FUN_1c401320(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 1c407350  Unwind@1c407350  (analyzer) */
void Unwind_1c407350(void)

{
  int unaff_EBP;
  
  FUN_1c401320(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 1c407370  Unwind@1c407370  (analyzer) */
void Unwind_1c407370(void)

{
  int unaff_EBP;
  
  operator_delete(*(void **)(unaff_EBP + -0x10));
  return;
}

/* 1c407390  Unwind@1c407390  (analyzer) */
void Unwind_1c407390(void)

{
  int unaff_EBP;
  
  FUN_1c4038af(*(int **)(unaff_EBP + -0x10));
  return;
}

/* 1c407398  Unwind@1c407398  (analyzer) */
void Unwind_1c407398(void)

{
  int unaff_EBP;
  
  FUN_1c402199(*(int *)(unaff_EBP + -0x10) + 0x160);
  return;
}

/* 1c4073b0  Unwind@1c4073b0  (analyzer) */
void Unwind_1c4073b0(void)

{
  int unaff_EBP;
  
  FUN_1c4038af(*(int **)(unaff_EBP + -0x10));
  return;
}

/* 1c4073b8  Unwind@1c4073b8  (analyzer) */
void Unwind_1c4073b8(void)

{
  int unaff_EBP;
  
  FUN_1c402199(*(int *)(unaff_EBP + -0x10) + 0x160);
  return;
}

/* 1c4073c6  Unwind@1c4073c6  (analyzer) */
void Unwind_1c4073c6(void)

{
  int unaff_EBP;
  
  FUN_1c401020(*(int *)(unaff_EBP + -0x10) + 0x1a8);
  return;
}

/* 1c4073e0  Unwind@1c4073e0  (analyzer) */
void Unwind_1c4073e0(void)

{
  int unaff_EBP;
  
  FUN_1c401c20((undefined4 *)(unaff_EBP + -0x10));
  return;
}

/* 1c407400  Unwind@1c407400  (analyzer) */
void Unwind_1c407400(void)

{
  int unaff_EBP;
  
  FUN_1c401c20((undefined4 *)(unaff_EBP + -0x10));
  return;
}

/* 1c407420  Unwind@1c407420  (analyzer) */
void Unwind_1c407420(void)

{
  int unaff_EBP;
  
  FUN_1c401c20((undefined4 *)(unaff_EBP + 4));
  return;
}

/* 1c407440  Unwind@1c407440  (analyzer) */
void Unwind_1c407440(void)

{
  int unaff_EBP;
  
  FUN_1c401c20((undefined4 *)(unaff_EBP + 4));
  return;
}
