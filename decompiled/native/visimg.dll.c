/* visimg.dll | Bitmap and image conversion
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 00410030  APIEntryPoint  (PE export) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl APIEntryPoint(int param_1,undefined4 *param_2,short param_3)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  undefined2 in_DS;
  
  if (param_3 == 0) {
    DAT_004310d8 = param_1;
    DAT_004310dc = param_2;
    if (*(undefined2 **)(param_1 + 0x200) == (undefined2 *)0x0) {
      _DAT_004310e4 = 0;
    }
    else {
      _DAT_004310e4 = **(undefined2 **)(param_1 + 0x200);
    }
    if (*(undefined2 **)(param_1 + 0x204) == (undefined2 *)0x0) {
      _DAT_004310e2 = 0;
    }
    else {
      _DAT_004310e2 = **(undefined2 **)(param_1 + 0x204);
    }
    puVar4 = &DAT_00430810;
    _DAT_004310e0 = in_DS;
    for (iVar2 = 0x232; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar4 = *param_2;
      param_2 = param_2 + 1;
      puVar4 = puVar4 + 1;
    }
    uVar1 = InstallImageCallbacks();
    _DAT_00430134 = (short)uVar1;
    if (_DAT_00430134 == 0) {
      return &DAT_00430134;
    }
    iVar3 = 0x232;
    puVar4 = &DAT_00430810;
    puVar5 = DAT_004310dc;
  }
  else {
    iVar2 = ImageExitStub();
    iVar3 = 0x232;
    puVar4 = &DAT_00430810;
    _DAT_00430134 = (short)iVar2;
    puVar5 = DAT_004310dc;
  }
  for (; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar5 = *puVar4;
    puVar4 = puVar4 + 1;
    puVar5 = puVar5 + 1;
  }
  return &DAT_00430134;
}

/* 00410100  FUN_00410100  (analyzer) */
void __cdecl FUN_00410100(undefined4 param_1,undefined4 param_2)

{
  (*(code *)*DAT_004310d8)(param_1,param_2);
  return;
}

/* 00410160  FUN_00410160  (analyzer) */
void __cdecl FUN_00410160(undefined4 param_1)

{
  (**(code **)(DAT_004310d8 + 0xc))(param_1);
  return;
}

/* 00410180  FUN_00410180  (analyzer) */
void __cdecl FUN_00410180(undefined4 param_1)

{
  (**(code **)(DAT_004310d8 + 0x10))(param_1);
  return;
}

/* 00410280  FUN_00410280  (analyzer) */
void __cdecl FUN_00410280(undefined4 param_1,undefined4 param_2,undefined1 param_3)

{
  undefined1 *local_c;
  
  local_c = &param_3;
  (**(code **)(DAT_004310d8 + 0x30))(param_1,param_2,&local_c);
  return;
}

/* 004102b0  FUN_004102b0  (analyzer) */
void __cdecl FUN_004102b0(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_004310d8 + 0x28))(param_1,param_2);
  return;
}

/* 004104f0  FUN_004104f0  (analyzer) */
void __cdecl
FUN_004104f0(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_004310d8 + 0x6c))(param_1,param_2,param_3,param_4);
  return;
}

/* 00410520  FUN_00410520  (analyzer) */
void __cdecl
FUN_00410520(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_004310d8 + 0x70))(param_1,param_2,param_3,param_4);
  return;
}

/* 00410550  FUN_00410550  (analyzer) */
void __cdecl FUN_00410550(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_004310d8 + 0x74))(param_1,param_2,param_3);
  return;
}

/* 00410570  FUN_00410570  (analyzer) */
void __cdecl FUN_00410570(undefined4 param_1)

{
  (**(code **)(DAT_004310d8 + 0x78))(param_1);
  return;
}

/* 00410890  FUN_00410890  (analyzer) */
void __cdecl FUN_00410890(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_004310d8 + 0xdc))(param_1,param_2);
  return;
}

/* 00410a80  FUN_00410a80  (analyzer) */
void __cdecl FUN_00410a80(undefined4 param_1,char param_2,undefined4 param_3)

{
  (**(code **)(DAT_004310d8 + 0x118))(param_1,(int)param_2,param_3);
  return;
}

/* 00410f60  FUN_00410f60  (analyzer) */
void __cdecl FUN_00410f60(undefined4 param_1)

{
  (**(code **)(DAT_004310d8 + 0x178))(param_1);
  return;
}

/* 00411040  FUN_00411040  (analyzer) */
void __cdecl FUN_00411040(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_004310d8 + 0x194))(param_1,param_2);
  return;
}

/* 00411060  FUN_00411060  (analyzer) */
void __cdecl FUN_00411060(undefined4 param_1)

{
  (**(code **)(DAT_004310d8 + 0x198))(param_1);
  return;
}

/* 004110a0  FUN_004110a0  (analyzer) */
void __cdecl FUN_004110a0(undefined4 param_1)

{
  (**(code **)(DAT_004310d8 + 0x1a0))(param_1);
  return;
}

/* 00411270  FUN_00411270  (analyzer) */
void __cdecl FUN_00411270(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_004310d8 + 0x1d4))();
  (**(code **)(DAT_004310d8 + 0x1d8))(param_1,param_2);
  return;
}

/* 00411810  FUN_00411810  (analyzer) */
void __cdecl FUN_00411810(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_004310dc + 0x80))(param_1,param_2,param_3);
  return;
}

/* 00411830  FUN_00411830  (analyzer) */
void __cdecl
FUN_00411830(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            char param_5)

{
  (**(code **)(DAT_004310dc + 0x84))(param_1,param_2,param_3,param_4,(int)param_5);
  return;
}

/* 00411860  FUN_00411860  (analyzer) */
void __cdecl
FUN_00411860(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            char param_5)

{
  (**(code **)(DAT_004310dc + 0x88))(param_1,param_2,param_3,param_4,(int)param_5);
  return;
}

/* 00411a30  FUN_00411a30  (analyzer) */
void __cdecl FUN_00411a30(undefined4 param_1,undefined4 param_2,short param_3,undefined4 param_4)

{
  (**(code **)(DAT_004310dc + 0x69c))(param_1,param_2,(int)param_3,param_4);
  return;
}

/* 00411ca0  FUN_00411ca0  (analyzer) */
void __cdecl FUN_00411ca0(undefined4 param_1,short param_2,short param_3)

{
  (**(code **)(DAT_004310dc + 0x698))(param_1,(int)param_2,(int)param_3);
  return;
}

/* 00412660  FUN_00412660  (analyzer) */
void __cdecl FUN_00412660(undefined4 param_1)

{
  (**(code **)(DAT_004310dc + 0x668))((int)**(short **)(DAT_004310dc + 0x664),param_1);
  return;
}

/* 00412680  FUN_00412680  (analyzer) */
void __cdecl FUN_00412680(undefined4 param_1)

{
  (**(code **)(DAT_004310dc + 0x66c))(param_1);
  return;
}

/* 00412c60  InstallImageCallbacks  (inferred) */
undefined4 InstallImageCallbacks(void)

{
  int iVar1;
  short sVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar3 = FUN_00412680(PTR_s___VRT_Image_Library___00430154);
  iVar1 = DAT_004310dc;
  if (iVar3 == 0) {
    *(code **)(DAT_004310dc + 0x678) = FUN_00412cf0;
    *(code **)(iVar1 + 0x67c) = FUN_00412de0;
    *(code **)(iVar1 + 0x680) = FUN_00412e30;
    *(code **)(iVar1 + 0x684) = FUN_00413430;
    *(code **)(iVar1 + 0x688) = FUN_00413700;
    for (sVar2 = 0; sVar2 < 4; sVar2 = sVar2 + 1) {
      *(undefined4 *)((int)&DAT_004310f0 + sVar2 * 0x2a) = 0;
    }
    uVar4 = FUN_00412660(&PTR_s___VRT_Image_Library___00430154);
    if ((short)uVar4 == 0) {
      return uVar4;
    }
  }
  return 0xffffffff;
}

/* 00412ce0  ImageExitStub  (inferred) */
int __cdecl ImageExitStub(void)

{
  return 0;
}

/* 00412cf0  FUN_00412cf0  (code operand) */
undefined4 __cdecl FUN_00412cf0(undefined4 *param_1)

{
  short sVar1;
  undefined4 uVar2;
  int iVar3;
  short local_c;
  
  *(undefined1 *)((int)param_1 + 0xf) = 0xff;
  local_c = 0;
  while ((local_c < 4 && (*(int *)((int)&DAT_004310f0 + local_c * 0x2a) != 0))) {
    local_c = local_c + 1;
  }
  if (local_c == 4) {
    uVar2 = 0xffffffff;
  }
  else {
    iVar3 = local_c * 0x2a;
    sVar1 = FUN_00413a10((int *)((int)&DAT_004310f0 + iVar3),*(short *)(param_1 + 2),
                         *(short *)((int)param_1 + 10),(ushort)*(byte *)((int)param_1 + 0xe));
    if (sVar1 != 0) {
      if (**(char **)(DAT_004310dc + 0x674) == '\0') {
        FUN_00411ca0(*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27dc),3,1);
      }
      return 0xffffffff;
    }
    *param_1 = *(undefined4 *)((int)&DAT_004310f0 + iVar3);
    param_1[1] = *(undefined4 *)(&DAT_0043110a + iVar3);
    *(undefined2 *)(param_1 + 2) = *(undefined2 *)(&DAT_00431102 + iVar3);
    *(undefined2 *)((int)param_1 + 10) = *(undefined2 *)(&DAT_00431104 + iVar3);
    *(undefined2 *)(param_1 + 3) = *(undefined2 *)(&DAT_00431106 + iVar3);
    *(undefined *)((int)param_1 + 0xe) = (&DAT_00431108)[iVar3];
    *(undefined1 *)((int)param_1 + 0xf) = (undefined1)local_c;
    uVar2 = 0;
  }
  return uVar2;
}

/* 00412de0  FUN_00412de0  (code operand) */
undefined4 __cdecl FUN_00412de0(int param_1)

{
  int iVar1;
  
  iVar1 = (uint)*(byte *)(param_1 + 0xf) * 0x2a;
  if (*(int *)((int)&DAT_004310f0 + iVar1) != 0) {
    FUN_00413bd0((int *)((int)&DAT_004310f0 + iVar1));
    *(undefined4 *)((int)&DAT_004310f0 + iVar1) = 0;
  }
  return 0;
}

/* 00412e30  FUN_00412e30  (code operand) */
undefined4 __cdecl FUN_00412e30(undefined4 param_1,undefined4 *param_2)

{
  undefined1 uVar1;
  short sVar2;
  int iVar3;
  undefined4 uVar4;
  uint uVar5;
  undefined1 *puVar7;
  undefined1 *puVar6;
  short sVar8;
  undefined4 *puVar9;
  int iVar10;
  int *piVar11;
  int local_e8 [11];
  undefined4 local_bc;
  undefined4 local_b8;
  undefined4 local_b4;
  undefined4 local_ae;
  ushort local_94;
  undefined2 local_92;
  undefined2 uStack_90;
  undefined2 uStack_8e;
  undefined4 local_7c;
  ushort local_78;
  undefined2 local_76;
  undefined2 uStack_74;
  undefined2 uStack_72;
  undefined2 local_66;
  undefined2 uStack_64;
  undefined2 local_62;
  undefined2 uStack_60;
  undefined4 local_54;
  undefined4 local_50;
  undefined2 uStack_4c;
  undefined2 uStack_4a;
  undefined4 local_40;
  ushort local_3c;
  undefined2 local_3a;
  undefined2 uStack_38;
  undefined2 uStack_36;
  undefined2 local_2e;
  short sStack_2c;
  short sStack_2a;
  int local_28;
  uint local_24;
  undefined4 local_20;
  undefined4 local_1c;
  short local_18;
  uint local_14;
  undefined4 local_10;
  
  *(undefined1 *)((int)param_2 + 0xf) = 0xff;
  local_14 = 0xffffffff;
  local_18 = 0;
  while ((local_18 < 4 && (*(int *)((int)&DAT_004310f0 + local_18 * 0x2a) != 0))) {
    local_18 = local_18 + 1;
  }
  if (local_18 == 4) {
    return 0xffffffff;
  }
  iVar3 = FUN_00410100(param_1,&DAT_00430090);
  if (iVar3 == 0) {
    FUN_00413820(param_1,9);
    return 0xffffffff;
  }
  FUN_00410160(iVar3);
  uVar4 = FUN_00416170(param_1,&local_3c);
  if ((short)uVar4 == 0) {
    local_14 = 3;
    local_20 = CONCAT22(uStack_38,local_3a);
    local_1c = CONCAT22(uStack_36,uStack_38);
    local_7c = CONCAT22(sStack_2c,local_2e);
  }
  else {
    uVar5 = FUN_00417610(param_1,&local_bc);
    if ((short)uVar5 == 0) {
      local_20 = local_b8;
      local_1c = local_b4;
      local_10 = local_ae;
      local_14 = uVar5;
      if ((short)local_ae == 4) {
        local_10 = 8;
      }
      goto LAB_0041307f;
    }
    uVar4 = FUN_00418190(param_1,&local_94);
    if ((short)uVar4 == 0) {
      local_20 = CONCAT22(uStack_90,local_92);
      local_1c = CONCAT22(uStack_8e,uStack_90);
      local_14 = 4;
    }
    else {
      uVar4 = FUN_0041a250(param_1,&local_78);
      if ((short)uVar4 == 0) {
        local_20 = CONCAT22(uStack_74,local_76);
        local_1c = CONCAT22(uStack_72,uStack_74);
        local_7c = CONCAT22(uStack_64,local_66);
        local_14 = 2;
      }
      else {
        uVar4 = FUN_0041c930(param_1,&uStack_64);
        if ((short)uVar4 == 0) {
          local_14 = 1;
          local_20 = CONCAT22(local_62,uStack_64);
          local_1c = CONCAT22(uStack_60,local_62);
          local_7c = local_54;
        }
        else {
          uVar4 = FUN_0041ef30(param_1,&local_50);
          if ((short)uVar4 != 0) goto LAB_0041307f;
          local_20 = CONCAT22(uStack_4c,local_50._2_2_);
          local_1c = CONCAT22(uStack_4a,uStack_4c);
          local_14 = 5;
          local_7c = local_40;
        }
      }
    }
  }
  local_10 = local_7c;
LAB_0041307f:
  if (((short)local_14 < 0) ||
     ((((short)local_10 != 1 && ((short)local_10 != 8)) && ((short)local_10 != 0x18)))) {
    if (**(char **)(DAT_004310dc + 0x674) == '\0') {
      FUN_00411ca0(*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27fc),3,1);
    }
    return 0xffffffff;
  }
  piVar11 = (int *)((int)&DAT_004310f0 + local_18 * 0x2a);
  sVar2 = FUN_00413a10(piVar11,(short)local_20,(short)local_1c,(short)local_10);
  if (sVar2 != 0) {
    if (**(char **)(DAT_004310dc + 0x674) == '\0') {
      FUN_00411ca0(*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27dc),3,1);
    }
    return 0xffffffff;
  }
  switch(local_14 & 0xffff) {
  case 0:
    local_24 = FUN_004165c0(param_1,piVar11);
    break;
  case 1:
    local_24 = FUN_0041c7b0(param_1,piVar11);
    break;
  case 2:
    local_24 = FUN_00418710(param_1,piVar11);
    break;
  case 3:
    local_24 = FUN_00415690(param_1,piVar11);
    break;
  case 4:
    local_24 = FUN_004177a0(param_1,piVar11);
    break;
  case 5:
    local_24 = FUN_0041dd80(param_1,piVar11);
  }
  if ((short)local_24 != 0) {
    if (**(char **)(DAT_004310dc + 0x674) == '\0') {
      FUN_00411ca0(*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27fc),3,1);
    }
    return 0xffffffff;
  }
  sStack_2c = (short)local_10;
  sStack_2a = (short)local_10 >> 0xf;
  if ((short)local_10 != 8) {
    local_28 = local_18 * 0x2a;
    sVar2 = (short)local_1c;
    puVar9 = (undefined4 *)((int)&DAT_004310f0 + local_28);
    piVar11 = local_e8;
    for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *piVar11 = *puVar9;
      puVar9 = puVar9 + 1;
      piVar11 = piVar11 + 1;
    }
    *(undefined2 *)piVar11 = *(undefined2 *)puVar9;
    piVar11 = (int *)((int)&DAT_004310f0 + local_28);
    sVar2 = FUN_00413a10(piVar11,(short)local_20,sVar2,8);
    if (sVar2 != 0) {
      FUN_00413bd0(local_e8);
      *(undefined4 *)((int)&DAT_004310f0 + local_28) = 0;
      if (**(char **)(DAT_004310dc + 0x674) == '\0') {
        FUN_00411ca0(*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27dc),3,1);
      }
      return 0xffffffff;
    }
    if (CONCAT22(sStack_2a,sStack_2c) == 0x18) {
      uVar5 = FUN_00414540(0x100,local_e8,piVar11);
      sVar2 = (short)uVar5;
    }
    else {
      uVar4 = FUN_00414b00(local_e8,piVar11);
      sVar2 = (short)uVar4;
    }
    FUN_00413bd0(local_e8);
    if (sVar2 != 0) {
      iVar10 = (int)local_18;
      FUN_00413bd0((int *)((int)&DAT_004310f0 + iVar10 * 0x2a));
      iVar3 = DAT_004310dc;
      *(undefined4 *)((int)&DAT_004310f0 + iVar10 * 0x2a) = 0;
      if (**(char **)(iVar3 + 0x674) == '\0') {
        FUN_00411ca0(*(undefined4 *)(*(int *)(iVar3 + 0x4fc) + 0x27fc),3,1);
      }
      return 0xffffffff;
    }
  }
  puVar6 = *(undefined1 **)(&DAT_0043110a + local_18 * 0x2a);
  if (puVar6 != (undefined1 *)0x0) {
    sVar2 = *(short *)(&DAT_0043110e + local_18 * 0x2a);
    sVar8 = 0;
    puVar7 = puVar6;
    if (0 < sVar2) {
      do {
        puVar6 = puVar7 + 3;
        uVar1 = *puVar7;
        *puVar7 = puVar7[2];
        sVar8 = sVar8 + 1;
        puVar7[2] = uVar1;
        puVar7 = puVar6;
      } while (sVar8 < sVar2);
    }
    if (((short)local_10 == 0x18) && ((short)local_14 == 2)) {
      sVar8 = 0;
      if (0 < sVar2) {
        do {
          uVar1 = puVar6[-1];
          puVar6[-1] = puVar6[-2];
          sVar8 = sVar8 + 1;
          puVar6[-2] = uVar1;
          puVar6 = puVar6 + -3;
        } while (sVar8 < sVar2);
      }
    }
  }
  iVar3 = local_18 * 0x2a;
  *param_2 = *(undefined4 *)((int)&DAT_004310f0 + iVar3);
  param_2[1] = *(undefined4 *)(&DAT_0043110a + iVar3);
  *(undefined2 *)(param_2 + 2) = *(undefined2 *)(&DAT_00431102 + iVar3);
  *(undefined2 *)((int)param_2 + 10) = *(undefined2 *)(&DAT_00431104 + iVar3);
  *(undefined2 *)(param_2 + 3) = *(undefined2 *)(&DAT_00431106 + iVar3);
  *(undefined *)((int)param_2 + 0xe) = (&DAT_00431108)[iVar3];
  *(undefined1 *)((int)param_2 + 0xf) = (undefined1)local_18;
  return 0;
}

/* 00413430  FUN_00413430  (code operand) */
undefined4 __cdecl FUN_00413430(undefined4 param_1,int param_2,char param_3)

{
  undefined1 uVar1;
  short sVar2;
  undefined1 *puVar4;
  undefined1 *puVar3;
  undefined4 uVar5;
  uint uVar6;
  int iVar7;
  short sVar8;
  int *piVar9;
  int *piVar10;
  int local_40 [11];
  int local_14;
  byte local_10;
  
  local_10 = *(byte *)(param_2 + 0xf);
  puVar3 = *(undefined1 **)(&DAT_0043110a + (uint)local_10 * 0x2a);
  if (puVar3 != (undefined1 *)0x0) {
    sVar2 = *(short *)(&DAT_0043110e + (uint)local_10 * 0x2a);
    sVar8 = 0;
    puVar4 = puVar3;
    if (0 < sVar2) {
      do {
        puVar3 = puVar4 + 3;
        uVar1 = *puVar4;
        *puVar4 = puVar4[2];
        sVar8 = sVar8 + 1;
        puVar4[2] = uVar1;
        puVar4 = puVar3;
      } while (sVar8 < sVar2);
    }
    for (; sVar2 < 0x100; sVar2 = sVar2 + 1) {
      puVar3[1] = 0;
      puVar3[2] = puVar3[1];
      *puVar3 = puVar3[1];
      puVar3 = puVar3 + 3;
    }
    *(undefined2 *)(&DAT_0043110e + (uint)local_10 * 0x2a) = 0x100;
    (&DAT_00431110)[(uint)local_10 * 0x2a] = (&DAT_00431110)[(uint)local_10 * 0x2a] & 0xfe;
  }
  if ((param_3 == '\x02') || (param_3 == '\x04')) {
    local_14 = (uint)local_10 * 0x2a;
    sVar2 = *(short *)(&DAT_00431104 + local_14);
    sVar8 = *(short *)(&DAT_00431102 + local_14);
    piVar9 = (int *)((int)&DAT_004310f0 + local_14);
    piVar10 = local_40;
    for (iVar7 = 10; iVar7 != 0; iVar7 = iVar7 + -1) {
      *piVar10 = *piVar9;
      piVar9 = piVar9 + 1;
      piVar10 = piVar10 + 1;
    }
    *(short *)piVar10 = (short)*piVar9;
    sVar2 = FUN_00413a10(local_40,sVar8,sVar2,0x18);
    if (sVar2 != 0) {
      if (**(char **)(DAT_004310dc + 0x674) == '\0') {
        FUN_00411ca0(*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27dc),3,1);
        return 0xffffffff;
      }
      return 0xffffffff;
    }
    uVar5 = FUN_00414970((int *)((int)&DAT_004310f0 + local_14),local_40);
    if ((short)uVar5 != 0) {
      FUN_00413bd0(local_40);
      if (**(char **)(DAT_004310dc + 0x674) == '\0') {
        FUN_00411ca0(*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27fc),3,1);
      }
      return 0xffffffff;
    }
  }
  switch(param_3) {
  case '\0':
    uVar5 = FUN_004170d0(param_1,(int *)((int)&DAT_004310f0 + (uint)local_10 * 0x2a),1);
    sVar2 = (short)uVar5;
    break;
  case '\x01':
    uVar6 = FUN_0041c250(param_1,(int *)((int)&DAT_004310f0 + (uint)local_10 * 0x2a));
    sVar2 = (short)uVar6;
    break;
  case '\x02':
    uVar5 = FUN_00419310(param_1,local_40,100);
    sVar2 = (short)uVar5;
    break;
  case '\x03':
    uVar5 = FUN_00415ce0(param_1,(int *)((int)&DAT_004310f0 + (uint)local_10 * 0x2a));
    sVar2 = (short)uVar5;
    break;
  case '\x04':
    uVar5 = FUN_00417e70(param_1,local_40,1);
    sVar2 = (short)uVar5;
    break;
  case '\x05':
    uVar6 = FUN_0041cdd0(param_1,(int *)((int)&DAT_004310f0 + (uint)local_10 * 0x2a),0);
    sVar2 = (short)uVar6;
    break;
  default:
    if (**(char **)(DAT_004310dc + 0x674) == '\0') {
      FUN_00411ca0(*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27fc),3,1);
    }
    return 0xffffffff;
  }
  if ((param_3 == '\x02') || (param_3 == '\x04')) {
    FUN_00413bd0(local_40);
  }
  if (sVar2 == 0) {
    return 0;
  }
  if (sVar2 == -10) {
    sVar2 = 0x15;
  }
  else if (sVar2 == -3) {
    sVar2 = 0x14;
  }
  else if (sVar2 == -0xe) {
    sVar2 = 0xe;
  }
  FUN_00413820(param_1,sVar2);
  return 0xffffffff;
}

/* 00413700  FUN_00413700  (code operand) */
undefined4 __cdecl FUN_00413700(int param_1,int param_2)

{
  undefined1 uVar1;
  int iVar2;
  uint uVar3;
  undefined1 *puVar5;
  undefined1 *puVar4;
  undefined2 *puVar6;
  short sVar7;
  undefined4 uVar8;
  char acStackY_18306 [98294];
  undefined4 uStack_308;
  undefined1 local_2d8 [720];
  
  if ((param_1 == 0) || (param_2 == 0)) {
    uVar8 = 0xffffffff;
  }
  else {
    uVar3 = FUN_00416280(param_1,(char *)&uStack_308);
    if ((short)uVar3 < 1) {
      uVar3 = FUN_00416f50(param_1,&uStack_308);
      if ((short)uVar3 < 1) {
        uVar3 = FUN_0041cc90(param_1,(int)&uStack_308);
        if ((short)uVar3 < 1) {
          uVar3 = FUN_0041f6b0(param_1,(int)&uStack_308);
          if ((short)uVar3 < 1) {
            uVar3 = FUN_00417d10(param_1,&uStack_308);
          }
        }
      }
    }
    if ((short)uVar3 < 0x11) {
      return 0xffffffff;
    }
    if (0x100 < (short)uVar3) {
      uVar3 = 0x100;
    }
    sVar7 = 0x10;
    puVar4 = local_2d8;
    puVar5 = puVar4;
    if (0x10 < (short)uVar3) {
      do {
        puVar4 = puVar5 + 3;
        uVar1 = *puVar5;
        *puVar5 = puVar5[2];
        sVar7 = sVar7 + 1;
        puVar5[2] = uVar1;
        puVar5 = puVar4;
      } while (sVar7 < (short)uVar3);
    }
    for (; (short)uVar3 < 0x100; uVar3 = uVar3 + 1) {
      puVar4[1] = 0;
      puVar4[2] = puVar4[1];
      *puVar4 = puVar4[1];
      puVar4 = puVar4 + 3;
    }
    puVar6 = (undefined2 *)(param_2 + 0x30);
    for (sVar7 = 0x10; sVar7 < 0x100; sVar7 = sVar7 + 1) {
      iVar2 = sVar7 * 3;
      *puVar6 = *(undefined2 *)(acStackY_18306 + iVar2 + 0x17ffe);
      *(undefined1 *)(puVar6 + 1) = local_2d8[iVar2 + -0x2e];
      puVar6 = (undefined2 *)((int)puVar6 + 3);
    }
    uVar8 = 0;
  }
  return uVar8;
}

/* 00413820  FUN_00413820  (analyzer) */
void __cdecl FUN_00413820(undefined4 param_1,short param_2)

{
  undefined1 local_a0 [100];
  undefined1 local_3c [40];
  undefined1 local_14 [16];
  
  if (**(char **)(DAT_004310dc + 0x674) == '\0') {
    FUN_00411810(param_1,0,local_14);
    FUN_00411a30((int)param_2,local_3c,0x28,*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27ec)
                );
    FUN_00410280(local_a0,*(undefined4 *)(*(int *)(DAT_004310dc + 0x4fc) + 0x27c4),(char)local_14);
    FUN_00411ca0(local_a0,3,1);
  }
  return;
}

/* 004138e0  FUN_004138e0  (analyzer) */
undefined4 FUN_004138e0(short param_1,short param_2,short param_3,int *param_4)

{
  uint uVar1;
  short sVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  
  FUN_00413d00(param_4);
  uVar5 = 0;
  if (((param_1 != 1) && (param_1 != 8)) && (param_1 != 0x18)) {
    return 0xffffffe6;
  }
  if ((param_3 == 0) || (param_2 == 0)) {
    return 0xffffffff;
  }
  iVar3 = (int)param_3 * (int)param_1 + 0x1f;
  iVar4 = iVar3 >> 0x1f;
  uVar1 = ((int)((iVar3 + iVar4 * -0x20) - (uint)(iVar4 << 4 < 0)) >> 5 & 0xffffU) * 4;
  iVar3 = FUN_00411060((int)param_2 * (uVar1 & 0xffff));
  if (iVar3 == 0) {
    uVar5 = 0xfffffff2;
  }
  else {
    *(code **)((int)param_4 + 0x22) = FUN_00413ed0;
    *(code **)((int)param_4 + 0x26) = FUN_00413f80;
    *param_4 = iVar3;
  }
  if ((short)uVar5 == 0) {
    if (param_1 < 9) {
      sVar2 = (short)(1 << ((byte)param_1 & 0x1f));
      *(short *)((int)param_4 + 0x1e) = sVar2;
      iVar3 = FUN_00411060(sVar2 * 3);
      *(int *)((int)param_4 + 0x1a) = iVar3;
      if (iVar3 == 0) {
        FUN_00413bd0(param_4);
        return 0xfffffff2;
      }
    }
    *(short *)(param_4 + 6) = param_1;
    *(short *)((int)param_4 + 0xe) = param_3 + -1;
    *(short *)((int)param_4 + 0x12) = param_3;
    *(short *)((int)param_4 + 0x16) = (short)uVar1;
    *(short *)(param_4 + 4) = param_2 + -1;
    *(short *)(param_4 + 5) = param_2;
    FUN_00413e40((int)param_4);
  }
  return uVar5;
}

/* 00413a10  FUN_00413a10  (code operand) */
void __cdecl FUN_00413a10(int *param_1,short param_2,short param_3,short param_4)

{
  FUN_004138e0(param_4,param_3,param_2,param_1);
  return;
}

/* 00413a30  FUN_00413a30  (code operand) */
void __cdecl FUN_00413a30(int *param_1,short param_2,short param_3,short param_4)

{
  FUN_004138e0(param_4,param_3,param_2,param_1);
  return;
}

/* 00413a50  FUN_00413a50  (code operand) */
void __cdecl FUN_00413a50(int *param_1,short param_2,short param_3,short param_4)

{
  FUN_004138e0(param_4,param_3,param_2,param_1);
  return;
}

/* 00413a70  FUN_00413a70  (code operand) */
void __cdecl FUN_00413a70(int *param_1,short param_2,short param_3,short param_4)

{
  FUN_004138e0(param_4,param_3,param_2,param_1);
  return;
}

/* 00413a90  SelectImageCallbacks  (inferred) */
undefined4 __cdecl
SelectImageCallbacks(undefined4 param_1,short param_2,short param_3,short param_4,short param_5)

{
  ushort uVar1;
  undefined4 unaff_EBX;
  byte bVar2;
  short sVar3;
  short sVar4;
  undefined4 auStackY_2001c [32764];
  undefined4 local_1c [4];
  
  if (param_5 < 0xf) {
    sVar4 = 1;
  }
  else if (param_5 < 0xff) {
    sVar4 = 2;
  }
  else if (param_5 < 0xfff) {
    sVar4 = 3;
  }
  else {
    if (0x4ffe < param_5) {
      return 0xfffffffb;
    }
    sVar4 = 4;
  }
  sVar3 = 0;
  bVar2 = 0;
  if (sVar4 != 0) {
    do {
      uVar1 = (ushort)((int)param_5 >> (bVar2 & 0x1f)) & 0xf;
      if (uVar1 == 1) {
        local_1c[sVar3] = FUN_00413a10;
      }
      else if (uVar1 == 2) {
        local_1c[sVar3] = FUN_00413a50;
      }
      else if (uVar1 == 3) {
        local_1c[sVar3] = FUN_00413a30;
      }
      else {
        if (uVar1 != 4) {
          return 0xfffffffb;
        }
        local_1c[sVar3] = FUN_00413a70;
      }
      sVar3 = sVar3 + 1;
      bVar2 = bVar2 + 4;
    } while (sVar3 < sVar4);
  }
  sVar3 = 0;
  if (sVar4 != 0) {
    do {
      unaff_EBX = (*(code *)local_1c[sVar3])(param_1,(int)param_2,(int)param_3,(int)param_4);
      if ((short)unaff_EBX == 0) {
        return unaff_EBX;
      }
      sVar3 = sVar3 + 1;
    } while (sVar3 < sVar4);
  }
  return unaff_EBX;
}

/* 00413bd0  FUN_00413bd0  (analyzer) */
void __cdecl FUN_00413bd0(int *param_1)

{
  if ((*(ushort *)(param_1 + 6) < 9) && (*(int *)((int)param_1 + 0x1a) != 0)) {
    FUN_004110a0(*(int *)((int)param_1 + 0x1a));
  }
  if (*param_1 != 0) {
    FUN_004110a0(*param_1);
  }
  FUN_00413d00(param_1);
  return;
}

/* 00413ca0  FUN_00413ca0  (analyzer) */
void FUN_00413ca0(short *param_1,short *param_2,int param_3,int param_4)

{
  short sVar1;
  short sVar2;
  
  sVar2 = (*(short *)(param_3 + 0xe) - *(short *)(param_3 + 10)) + 1;
  sVar1 = (*(short *)(param_4 + 0xe) - *(short *)(param_4 + 10)) + 1;
  if (sVar2 < sVar1) {
    sVar1 = sVar2;
  }
  *param_1 = sVar1;
  sVar2 = (*(short *)(param_3 + 0x10) - *(short *)(param_3 + 0xc)) + 1;
  sVar1 = (*(short *)(param_4 + 0x10) - *(short *)(param_4 + 0xc)) + 1;
  if (sVar2 < sVar1) {
    sVar1 = sVar2;
  }
  *param_2 = sVar1;
  return;
}

/* 00413d00  FUN_00413d00  (analyzer) */
void __cdecl FUN_00413d00(undefined4 param_1)

{
  FUN_00410a80(param_1,'\0',0x2a);
  return;
}

/* 00413d20  FUN_00413d20  (analyzer) */
undefined4 FUN_00413d20(int *param_1)

{
  ushort uVar1;
  bool bVar2;
  uint uVar3;
  ushort uVar4;
  int iVar5;
  int iVar6;
  undefined4 uVar7;
  
  uVar7 = 0;
  if ((short)param_1[6] == 1) {
    uVar4 = 0x7e80;
  }
  else {
    uVar4 = 0xfd0;
  }
  if ((((*param_1 == 0) && ((short)param_1[1] == 0)) && (*(short *)((int)param_1 + 6) == 0)) &&
     ((short)param_1[2] == 0)) {
    bVar2 = true;
  }
  else {
    bVar2 = false;
  }
  if (bVar2) {
    return 0xffffffff;
  }
  uVar1 = *(ushort *)((int)param_1 + 0xe);
  if (uVar1 < *(ushort *)((int)param_1 + 10)) {
    *(ushort *)((int)param_1 + 0xe) = *(ushort *)((int)param_1 + 10);
    *(ushort *)((int)param_1 + 10) = uVar1;
  }
  uVar1 = *(ushort *)(param_1 + 4);
  if (uVar1 < *(ushort *)(param_1 + 3)) {
    *(ushort *)(param_1 + 4) = *(ushort *)(param_1 + 3);
    *(ushort *)(param_1 + 3) = uVar1;
  }
  if (((*(ushort *)((int)param_1 + 0x12) <= *(ushort *)((int)param_1 + 0xe)) ||
      (uVar4 <= *(ushort *)((int)param_1 + 0xe))) ||
     ((*(ushort *)(param_1 + 5) <= *(ushort *)(param_1 + 4) || (0x7fff < *(ushort *)(param_1 + 4))))
     ) {
    return 0xffffffff;
  }
  uVar3 = (uint)*(ushort *)(param_1 + 6);
  iVar5 = *(ushort *)((int)param_1 + 0x12) * uVar3;
  iVar6 = iVar5 >> 0x1f;
  if (*(ushort *)((int)param_1 + 0x16) <
      (ushort)((int)((iVar5 + iVar6 * -8) - (uint)(iVar6 << 2 < 0)) >> 3)) {
    return 0xffffffff;
  }
  if ((uVar3 != 8) && (uVar3 != 0x18)) {
    uVar7 = 0xffffffe6;
  }
  return uVar7;
}

/* 00413e10  FUN_00413e10  (analyzer) */
undefined4 FUN_00413e10(int *param_1)

{
  undefined4 uVar1;
  
  uVar1 = FUN_00413d20(param_1);
  if (((short)uVar1 == -0x1a) && ((short)param_1[6] == 1)) {
    uVar1 = 0;
  }
  return uVar1;
}

/* 00413e40  FUN_00413e40  (analyzer) */
void FUN_00413e40(int param_1)

{
  int iVar1;
  undefined1 uVar2;
  short sVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0xff;
  if (*(short *)(param_1 + 0x18) != 0x18) {
    sVar3 = (short)(1 << ((byte)*(short *)(param_1 + 0x18) & 0x1f));
    *(short *)(param_1 + 0x1e) = sVar3;
    if (2 < sVar3) {
      iVar5 = (int)(0x100 / (longlong)(int)sVar3);
      *(undefined2 *)(param_1 + 0x20) = 1;
    }
    sVar3 = 0;
    iVar4 = 0;
    if (0 < *(short *)(param_1 + 0x1e)) {
      do {
        iVar1 = sVar3 * 3;
        uVar2 = (undefined1)iVar4;
        *(undefined1 *)(iVar1 + 2 + *(int *)(param_1 + 0x1a)) = uVar2;
        *(undefined1 *)(iVar1 + 1 + *(int *)(param_1 + 0x1a)) = uVar2;
        *(undefined1 *)(iVar1 + *(int *)(param_1 + 0x1a)) = uVar2;
        sVar3 = sVar3 + 1;
        iVar4 = iVar4 + iVar5;
      } while (sVar3 < *(short *)(param_1 + 0x1e));
    }
  }
  return;
}

/* 00413ed0  FUN_00413ed0  (code operand) */
undefined4 __cdecl
FUN_00413ed0(int *param_1,undefined4 *param_2,short param_3,short param_4,short param_5)

{
  undefined4 uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined4 *puVar8;
  
  if (*param_1 == 0) {
    uVar1 = 0xffffffec;
  }
  else {
    uVar3 = (uint)*(ushort *)(param_1 + 6);
    iVar7 = (int)param_3;
    iVar4 = (int)(uVar3 * iVar7) >> 0x1f;
    if (uVar3 == 0x18) {
      param_5 = param_5 * 3;
    }
    else if (uVar3 == 1) {
      iVar5 = param_5 + iVar7 + -1;
      iVar6 = iVar5 >> 0x1f;
      param_5 = ((short)((int)((iVar5 + iVar6 * -8) - (uint)(iVar6 << 2 < 0)) >> 3) -
                (short)((int)((iVar7 + (iVar7 >> 0x1f) * -8) - (uint)((iVar7 >> 0x1f) << 2 < 0)) >>
                       3)) + *(ushort *)(param_1 + 6);
    }
    puVar8 = (undefined4 *)
             (*param_1 +
             (int)param_4 * (uint)*(ushort *)((int)param_1 + 0x16) +
             ((int)((uVar3 * iVar7 + iVar4 * -8) - (uint)(iVar4 << 2 < 0)) >> 3));
    for (uVar2 = (uint)(int)param_5 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
      *param_2 = *puVar8;
      puVar8 = puVar8 + 1;
      param_2 = param_2 + 1;
    }
    for (uVar3 = (byte)param_5 & 0xffffff03; uVar3 != 0; uVar3 = uVar3 - 1) {
      *(undefined1 *)param_2 = *(undefined1 *)puVar8;
      puVar8 = (undefined4 *)((int)puVar8 + 1);
      param_2 = (undefined4 *)((int)param_2 + 1);
    }
    uVar1 = 0;
  }
  return uVar1;
}

/* 00413f80  FUN_00413f80  (code operand) */
undefined4 __cdecl
FUN_00413f80(int *param_1,undefined4 *param_2,short param_3,short param_4,short param_5)

{
  undefined4 uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined4 *puVar8;
  
  if (*param_1 == 0) {
    uVar1 = 0xffffffec;
  }
  else {
    uVar3 = (uint)*(ushort *)(param_1 + 6);
    iVar7 = (int)param_3;
    iVar4 = (int)(uVar3 * iVar7) >> 0x1f;
    if (uVar3 == 0x18) {
      param_5 = param_5 * 3;
    }
    else if (uVar3 == 1) {
      iVar5 = param_5 + iVar7 + -1;
      iVar6 = iVar5 >> 0x1f;
      param_5 = ((short)((int)((iVar5 + iVar6 * -8) - (uint)(iVar6 << 2 < 0)) >> 3) -
                (short)((int)((iVar7 + (iVar7 >> 0x1f) * -8) - (uint)((iVar7 >> 0x1f) << 2 < 0)) >>
                       3)) + *(ushort *)(param_1 + 6);
    }
    puVar8 = (undefined4 *)
             (*param_1 +
             (int)param_4 * (uint)*(ushort *)((int)param_1 + 0x16) +
             ((int)((uVar3 * iVar7 + iVar4 * -8) - (uint)(iVar4 << 2 < 0)) >> 3));
    for (uVar2 = (uint)(int)param_5 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
      *puVar8 = *param_2;
      param_2 = param_2 + 1;
      puVar8 = puVar8 + 1;
    }
    for (uVar3 = (byte)param_5 & 0xffffff03; uVar3 != 0; uVar3 = uVar3 - 1) {
      *(undefined1 *)puVar8 = *(undefined1 *)param_2;
      param_2 = (undefined4 *)((int)param_2 + 1);
      puVar8 = (undefined4 *)((int)puVar8 + 1);
    }
    uVar1 = 0;
  }
  return uVar1;
}

/* 00414030  FUN_00414030  (analyzer) */
void FUN_00414030(short param_1,byte param_2,byte *param_3,byte *param_4)

{
  byte bVar1;
  byte bVar2;
  byte bVar3;
  ushort uVar4;
  short sVar5;
  int iVar6;
  
  bVar3 = param_2 & 7;
  uVar4 = (ushort)bVar3;
  *param_4 = *param_4 & (&DAT_00430168)[(short)uVar4];
  sVar5 = uVar4 + param_1 + -1;
  bVar1 = (&DAT_00430170)[(short)(ushort)((byte)sVar5 & 7)];
  iVar6 = (int)sVar5 >> 0x1f;
  bVar2 = param_4[(int)(((int)sVar5 + iVar6 * -8) - (uint)(iVar6 << 2 < 0)) >> 3];
  if (0 < param_1) {
    while( true ) {
      *param_4 = *param_4 | (byte)((int)(uint)*param_3 >> bVar3);
      sVar5 = param_1 - (8 - uVar4);
      if (sVar5 < 1) break;
      param_4 = param_4 + 1;
      param_1 = sVar5 - uVar4;
      *param_4 = *param_3 << (8 - bVar3 & 0x1f);
      if ((param_1 < 1) || (param_3 = param_3 + 1, param_1 < 1)) break;
    }
  }
  *param_4 = *param_4 & ~bVar1 | bVar1 & bVar2;
  return;
}

/* 00414100  FUN_00414100  (analyzer) */
void FUN_00414100(short param_1,byte param_2,char *param_3,byte *param_4)

{
  byte bVar1;
  short sVar2;
  ushort uVar3;
  byte local_14;
  
  uVar3 = param_2 & 0xff07;
  bVar1 = (&DAT_00430170)[(int)param_1 - 1U & 7];
  if (0 < param_1) {
    while( true ) {
      *param_4 = *param_3 << (sbyte)uVar3;
      sVar2 = param_1 - (8 - uVar3);
      if (sVar2 < 1) break;
      local_14 = (byte)((int)(uint)(byte)param_3[1] >> (8U - (sbyte)uVar3 & 0x1f));
      param_3 = param_3 + 1;
      param_1 = sVar2 - uVar3;
      *param_4 = *param_4 | local_14;
      if ((param_1 < 1) || (param_4 = param_4 + 1, param_1 < 1)) break;
    }
  }
  *param_4 = *param_4 & ~bVar1;
  return;
}

/* 00414190  FUN_00414190  (analyzer) */
byte FUN_00414190(short param_1,short param_2,int param_3,short param_4)

{
  short sVar1;
  byte bVar2;
  ushort uVar3;
  byte *pbVar4;
  
  if ((int)param_1 < (int)param_2 + (int)param_4) {
    param_2 = param_1 - param_4;
  }
  bVar2 = (byte)param_4 & 7;
  pbVar4 = (byte *)(((int)param_4 >> 3) + param_3);
  sVar1 = 8 - (ushort)bVar2;
  if (param_2 < (short)(8 - (ushort)bVar2)) {
    sVar1 = param_2;
  }
  uVar3 = param_2 - sVar1;
  *pbVar4 = *pbVar4 | (&DAT_00430178)[sVar1] << (8 - (bVar2 + (char)sVar1) & 0x1f);
  if ((int)(short)(ushort)bVar2 + (int)sVar1 == 8) {
    pbVar4 = pbVar4 + 1;
  }
  sVar1 = (short)uVar3 >> 3;
  bVar2 = 0;
  if (sVar1 != 0) {
    uVar3 = (ushort)((byte)uVar3 & 7);
    bVar2 = FUN_00410a80(pbVar4,-1,(int)sVar1);
    pbVar4 = pbVar4 + sVar1;
  }
  if (uVar3 != 0) {
    bVar2 = (&DAT_00430178)[(short)uVar3] << (8U - (char)uVar3 & 0x1f);
    *pbVar4 = *pbVar4 | bVar2;
  }
  return bVar2;
}

/* 00414240  FUN_00414240  (analyzer) */
int __cdecl FUN_00414240(char *param_1,char *param_2,short param_3)

{
  byte bVar1;
  ushort uVar2;
  uint uVar3;
  byte bVar4;
  short sVar5;
  uint uVar6;
  short sVar7;
  char *pcVar8;
  char *pcVar9;
  byte local_9c [132];
  char *local_18;
  int local_14;
  undefined4 local_10;
  
  local_18 = param_1;
  for (; param_3 != 0; param_3 = param_3 - (short)local_14) {
    local_14 = (int)param_3;
    if (0x7e < local_14) {
      local_14 = 0x7f;
    }
    FUN_00414440(param_2,(short *)local_9c,(short)local_14);
    sVar5 = 0;
    sVar7 = 0;
    while( true ) {
      bVar1 = local_9c[sVar7];
      uVar2 = (ushort)bVar1;
      local_10 = CONCAT22(local_10._2_2_,uVar2);
      bVar4 = (byte)sVar5;
      if (uVar2 == 0) break;
      if (uVar2 == 1) {
        if (local_9c[sVar7 + 1] == 1) {
          sVar5 = sVar5 + 2;
          sVar7 = sVar7 + 2;
        }
        else if ((local_9c[sVar7 + 1] == 2) && (local_9c[sVar7 + 2] == 1)) {
          sVar5 = sVar5 + 3;
          sVar7 = sVar7 + 2;
        }
        else {
          bVar1 = (byte)(sVar5 + 1);
          uVar6 = (uint)(short)(sVar5 + 1);
          *param_1 = bVar1 - 1;
          sVar7 = sVar7 + 1;
          pcVar8 = param_2;
          pcVar9 = param_1 + 1;
          for (uVar3 = uVar6 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
            *(undefined4 *)pcVar9 = *(undefined4 *)pcVar8;
            pcVar8 = pcVar8 + 4;
            pcVar9 = pcVar9 + 4;
          }
          for (uVar3 = bVar1 & 0xffffff03; uVar3 != 0; uVar3 = uVar3 - 1) {
            *pcVar9 = *pcVar8;
            pcVar8 = pcVar8 + 1;
            pcVar9 = pcVar9 + 1;
          }
          param_1 = param_1 + 1 + uVar6;
          param_2 = param_2 + uVar6;
          sVar5 = 0;
        }
      }
      else {
        if (sVar5 != 0) {
          uVar6 = (uint)sVar5;
          *param_1 = bVar4 - 1;
          pcVar8 = param_2;
          pcVar9 = param_1 + 1;
          for (uVar3 = uVar6 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
            *(undefined4 *)pcVar9 = *(undefined4 *)pcVar8;
            pcVar8 = pcVar8 + 4;
            pcVar9 = pcVar9 + 4;
          }
          for (uVar3 = bVar4 & 0xffffff03; uVar3 != 0; uVar3 = uVar3 - 1) {
            *pcVar9 = *pcVar8;
            pcVar8 = pcVar8 + 1;
            pcVar9 = pcVar9 + 1;
          }
          param_1 = param_1 + 1 + uVar6;
          param_2 = param_2 + uVar6;
          sVar5 = 0;
        }
        *param_1 = '\x01' - bVar1;
        sVar7 = sVar7 + 1;
        param_1[1] = *param_2;
        param_1 = param_1 + 2;
        param_2 = param_2 + (short)uVar2;
      }
    }
    if (sVar5 != 0) {
      uVar6 = (uint)sVar5;
      *param_1 = bVar4 - 1;
      pcVar8 = param_2;
      pcVar9 = param_1 + 1;
      for (uVar3 = uVar6 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
        *(undefined4 *)pcVar9 = *(undefined4 *)pcVar8;
        pcVar8 = pcVar8 + 4;
        pcVar9 = pcVar9 + 4;
      }
      for (uVar3 = bVar4 & 0xffffff03; uVar3 != 0; uVar3 = uVar3 - 1) {
        *pcVar9 = *pcVar8;
        pcVar8 = pcVar8 + 1;
        pcVar9 = pcVar9 + 1;
      }
      param_1 = param_1 + 1 + uVar6;
      param_2 = param_2 + uVar6;
    }
  }
  return (int)param_1 - (int)local_18;
}

/* 00414440  FUN_00414440  (analyzer) */
void __cdecl FUN_00414440(char *param_1,short *param_2,short param_3)

{
  char cVar1;
  short sVar2;
  char *pcVar3;
  char cVar4;
  
  pcVar3 = param_1 + 1;
  sVar2 = 1;
  cVar4 = *param_1;
  while (param_3 = param_3 + -1, param_3 != 0) {
    cVar1 = *pcVar3;
    pcVar3 = pcVar3 + 1;
    if (cVar1 == cVar4) {
      sVar2 = sVar2 + 1;
    }
    else {
      *(char *)param_2 = (char)sVar2;
      param_2 = (short *)((int)param_2 + 1);
      sVar2 = 1;
      cVar4 = cVar1;
    }
  }
  *param_2 = sVar2;
  return;
}

/* 00414480  FUN_00414480  (analyzer) */
int __cdecl FUN_00414480(byte *param_1,byte *param_2,int param_3)

{
  byte bVar1;
  uint uVar2;
  short sVar3;
  byte *pbVar4;
  byte *pbVar5;
  byte *pbVar6;
  uint local_10;
  
  sVar3 = (short)param_3;
  pbVar5 = param_2;
  while (0 < sVar3) {
    bVar1 = *pbVar5;
    pbVar4 = pbVar5 + 1;
    if ((bVar1 & 0x80) == 0) {
      local_10 = (int)(short)(ushort)bVar1 + 1;
    }
    else {
      local_10 = 0x101 - (int)(short)(ushort)bVar1;
    }
    param_3 = param_3 - local_10;
    sVar3 = (short)param_3;
    if (sVar3 < 0) {
      local_10 = local_10 + param_3;
    }
    if ((bVar1 & 0x80) == 0) {
      pbVar5 = pbVar4;
      pbVar6 = param_1;
      for (uVar2 = (uint)(int)(short)local_10 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
        *(undefined4 *)pbVar6 = *(undefined4 *)pbVar5;
        pbVar5 = pbVar5 + 4;
        pbVar6 = pbVar6 + 4;
      }
      for (uVar2 = local_10 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
        *pbVar6 = *pbVar5;
        pbVar5 = pbVar5 + 1;
        pbVar6 = pbVar6 + 1;
      }
      pbVar5 = pbVar4 + (short)local_10;
    }
    else {
      pbVar5 = pbVar5 + 2;
      FUN_00410a80(param_1,*pbVar4,(int)(short)local_10);
    }
    param_1 = param_1 + (short)local_10;
  }
  return (int)pbVar5 - (int)param_2;
}

/* 00414540  FUN_00414540  (analyzer) */
uint __cdecl FUN_00414540(ushort param_1,int *param_2,int *param_3)

{
  ushort uVar1;
  uint uVar2;
  int iVar3;
  ushort *puVar4;
  ushort uVar5;
  ushort uVar6;
  uint local_18;
  ushort local_14 [2];
  short local_10 [2];
  
  uVar6 = 0;
  local_18 = 0;
  uVar2 = FUN_00413d20(param_2);
  if ((short)uVar2 != 0) {
    return uVar2;
  }
  uVar2 = FUN_00413d20(param_3);
  if ((short)uVar2 != 0) {
    return uVar2;
  }
  if (((short)param_2[6] != 0x18) || ((short)param_3[6] != 8)) {
    return 0xffffffe6;
  }
  if (((*(int *)((int)param_3 + 0x1a) == 0) || ((short)param_1 < 2)) || (0x100 < (short)param_1)) {
    return 0xffffffff;
  }
  FUN_00413ca0((short *)local_14,local_10,(int)param_3,(int)param_2);
  iVar3 = FUN_00411060(0x10000);
  if (iVar3 == 0) {
    return 0xfffffff2;
  }
  FUN_00410a80(iVar3,'\0',0x10000);
  uVar2 = FUN_004147a0(iVar3,(int)param_2,local_10[0],local_14[0]);
  if ((short)uVar2 == 0) {
    while (((uVar2 & 0xffff) < 0x8000 && (uVar6 < 0x7ff9))) {
      uVar1 = *(ushort *)(iVar3 + (uVar2 & 0xffff) * 2);
      if (uVar1 != 0) {
        local_18 = local_18 + uVar1;
        uVar6 = uVar6 + 1;
      }
      uVar2 = uVar2 + 1;
    }
    puVar4 = (ushort *)FUN_00411040((uint)uVar6,2);
    if (puVar4 != (ushort *)0x0) {
      FUN_00415500(iVar3,(int)puVar4,uVar6);
      uVar2 = (uint)(((ulonglong)local_18 / (ulonglong)(uint)uVar6) /
                    (ulonglong)((int)(short)param_1 / 0x1e + 2U & 0xffff));
      do {
        uVar1 = 0;
        uVar5 = (ushort)uVar2;
        if (uVar6 != 0) {
          do {
            if (*(ushort *)(iVar3 + (uint)puVar4[uVar1] * 2) <= uVar5) break;
            uVar1 = uVar1 + 1;
          } while (uVar1 < uVar6);
        }
        if ((param_1 <= uVar1) || (uVar5 == 0)) goto LAB_0041470d;
        uVar2 = (uint)(uVar5 >> 1);
      } while( true );
    }
    uVar2 = 0xfffffff2;
  }
LAB_0041478e:
  FUN_004110a0(iVar3);
  return uVar2;
LAB_0041470d:
  uVar2 = FUN_004151f0((int)param_3,puVar4,uVar1,param_1);
  *(ushort *)((int)param_3 + 0x1e) = param_1;
  FUN_004110a0(puVar4);
  if (((short)uVar2 == 0) &&
     (uVar2 = FUN_00414ce0(*(byte **)((int)param_3 + 0x1a),iVar3,param_1), (short)uVar2 == 0)) {
    uVar2 = FUN_004148a0(iVar3,(int)param_2,local_10[0],local_14[0],(int)param_3);
    *(byte *)(param_3 + 8) = *(byte *)(param_3 + 8) & 0xfe;
  }
  goto LAB_0041478e;
}

/* 004147a0  FUN_004147a0  (analyzer) */
undefined4 __cdecl FUN_004147a0(int param_1,int param_2,short param_3,ushort param_4)

{
  byte *pbVar1;
  short sVar2;
  undefined4 uStack_10;
  
  sVar2 = *(short *)(param_2 + 0xc);
  pbVar1 = (byte *)FUN_00411060((uint)param_4 * 3);
  if (pbVar1 == (byte *)0x0) {
    uStack_10 = 0xfffffff2;
  }
  else {
    while( true ) {
      param_3 = param_3 + -1;
      if (param_3 == -1) break;
      uStack_10 = (**(code **)(param_2 + 0x22))
                            (param_2,pbVar1,(int)*(short *)(param_2 + 10),(int)sVar2,
                             (int)(short)param_4);
      sVar2 = sVar2 + 1;
      if ((short)uStack_10 != 0) break;
      FUN_00414840(param_1,pbVar1,param_4);
    }
    FUN_004110a0(pbVar1);
  }
  return uStack_10;
}

/* 00414840  FUN_00414840  (analyzer) */
void __cdecl FUN_00414840(int param_1,byte *param_2,short param_3)

{
  short sVar1;
  short *psVar2;
  
  while (param_3 = param_3 + -1, param_3 != -1) {
    psVar2 = (short *)((((int)(uint)param_2[2] >> 3) << 10 |
                       ((int)(uint)*param_2 >> 3) << 5 | (int)(uint)param_2[1] >> 3) * 2 + param_1);
    sVar1 = *psVar2;
    param_2 = param_2 + 3;
    if (sVar1 != -2) {
      *psVar2 = sVar1 + 1;
    }
  }
  return;
}

/* 004148a0  FUN_004148a0  (analyzer) */
undefined4 __cdecl FUN_004148a0(int param_1,int param_2,short param_3,short param_4,int param_5)

{
  short sVar1;
  byte *pbVar2;
  int iVar3;
  short sVar4;
  undefined4 unaff_EBX;
  
  sVar4 = *(short *)(param_5 + 0xc);
  sVar1 = *(short *)(param_2 + 0xc);
  pbVar2 = (byte *)FUN_00411060(param_4 * 3);
  if (pbVar2 == (byte *)0x0) {
    unaff_EBX = 0xfffffff2;
  }
  else {
    do {
      param_3 = param_3 + -1;
      if (param_3 == -1) break;
      iVar3 = (int)sVar1;
      sVar1 = sVar1 + 1;
      unaff_EBX = (**(code **)(param_2 + 0x22))
                            (param_2,pbVar2,(int)*(short *)(param_2 + 10),iVar3,(int)param_4);
      if ((short)unaff_EBX != 0) break;
      FUN_00415640(param_1,pbVar2,param_4);
      iVar3 = (int)sVar4;
      sVar4 = sVar4 + 1;
      unaff_EBX = (**(code **)(param_5 + 0x26))
                            (param_5,pbVar2,(int)*(short *)(param_5 + 10),iVar3,(int)param_4);
    } while ((short)unaff_EBX == 0);
    FUN_004110a0(pbVar2);
  }
  return unaff_EBX;
}

/* 00414970  FUN_00414970  (analyzer) */
undefined4 __cdecl FUN_00414970(int *param_1,int *param_2)

{
  int iVar1;
  undefined1 *puVar2;
  undefined2 uVar5;
  int iVar3;
  undefined1 *puVar4;
  ushort uVar6;
  ushort uVar7;
  undefined1 *puVar8;
  uint local_20;
  int local_1c;
  int local_18;
  undefined4 local_14;
  int local_10;
  
  local_14 = FUN_00413d20(param_1);
  if (((short)local_14 == 0) && (local_14 = FUN_00413d20(param_2), (short)local_14 == 0)) {
    if (((short)param_1[6] != 8) || ((short)param_2[6] != 0x18)) {
      return 0xffffffe6;
    }
    if (*(int *)((int)param_1 + 0x1a) == 0) {
      return 0xffffffff;
    }
    FUN_00413ca0((short *)&local_20,(short *)&local_18,(int)param_2,(int)param_1);
    iVar1 = FUN_00411060((local_20 & 0xffff) * 4);
    if (iVar1 == 0) {
      return 0xfffffff2;
    }
    puVar2 = (undefined1 *)(iVar1 + (local_20 & 0xffff));
    uVar5 = (undefined2)((uint)puVar2 >> 0x10);
    local_10 = CONCAT22(uVar5,(short)param_1[3]);
    local_1c = CONCAT22(uVar5,(short)param_2[3]);
    do {
      local_18 = local_18 + -1;
      if ((short)local_18 == -1) break;
      iVar3 = (int)(short)local_10;
      local_10 = local_10 + 1;
      local_14 = (**(code **)((int)param_1 + 0x22))
                           (param_1,iVar1,(int)*(short *)((int)param_1 + 10),iVar3,
                            (int)(short)local_20);
      if ((short)local_14 != 0) break;
      uVar6 = 0;
      uVar7 = (ushort)local_20;
      puVar4 = puVar2;
      if (uVar7 != 0) {
        do {
          puVar8 = (undefined1 *)
                   ((uint)*(byte *)(iVar1 + (uint)uVar6) * 3 + *(int *)((int)param_1 + 0x1a));
          *puVar4 = *puVar8;
          puVar4[1] = puVar8[1];
          uVar6 = uVar6 + 1;
          puVar4[2] = puVar8[2];
          puVar4 = puVar4 + 3;
        } while (uVar6 < uVar7);
      }
      iVar3 = (int)(short)local_1c;
      local_1c = local_1c + 1;
      local_14 = (**(code **)((int)param_2 + 0x26))
                           (param_2,puVar2,(int)*(short *)((int)param_2 + 10),iVar3,
                            (int)(short)uVar7);
    } while ((short)local_14 == 0);
    FUN_004110a0(iVar1);
  }
  return local_14;
}

/* 00414b00  FUN_00414b00  (analyzer) */
undefined4 __cdecl FUN_00414b00(int *param_1,int *param_2)

{
  undefined2 uVar1;
  short sVar2;
  byte *pbVar3;
  short sVar4;
  int iVar5;
  int iVar6;
  ushort local_24;
  undefined4 local_20;
  int local_14;
  ushort local_10 [2];
  
  local_20 = FUN_00413e10(param_1);
  if (((short)local_20 == 0) && (local_20 = FUN_00413d20(param_2), (short)local_20 == 0)) {
    if (((short)param_1[6] != 1) || ((short)param_2[6] != 8)) {
      return 0xffffffe6;
    }
    FUN_00413ca0((short *)local_10,(short *)&local_14,(int)param_2,(int)param_1);
    uVar1 = *(undefined2 *)((int)param_1 + 10);
    iVar5 = (uint)local_10[0] + (uint)*(ushort *)((int)param_1 + 10) + -1;
    iVar6 = iVar5 >> 0x1f;
    iVar5 = (int)(short)(((short)((int)((iVar5 + iVar6 * -8) - (uint)(iVar6 << 2 < 0)) >> 3) -
                         (short)((int)(uint)*(ushort *)((int)param_1 + 10) >> 3)) + 1);
    pbVar3 = (byte *)FUN_00411040(iVar5 * 9 + 8,1);
    if (pbVar3 == (byte *)0x0) {
      return 0xfffffff2;
    }
    sVar4 = (short)param_1[3];
    sVar2 = (short)param_2[3];
    do {
      local_14 = local_14 + -1;
      if ((short)local_14 == -1) break;
      iVar6 = (int)sVar4;
      sVar4 = sVar4 + 1;
      local_20 = (**(code **)((int)param_1 + 0x22))
                           (param_1,pbVar3,(int)*(short *)((int)param_1 + 10),iVar6,
                            (int)(short)local_10[0]);
      if ((short)local_20 != 0) break;
      local_24 = (ushort)(0x80 >> ((byte)uVar1 & 7));
      FUN_00414c90(pbVar3 + iVar5 + 8,pbVar3,local_24,local_10[0]);
      iVar6 = (int)sVar2;
      sVar2 = sVar2 + 1;
      local_20 = (**(code **)((int)param_2 + 0x26))
                           (param_2,pbVar3 + iVar5 + 8,(int)*(short *)((int)param_2 + 10),iVar6,
                            (int)(short)local_10[0]);
    } while ((short)local_20 == 0);
    FUN_004110a0(pbVar3);
    *(byte *)(param_2 + 8) = *(byte *)(param_2 + 8) | 1;
  }
  return local_20;
}

/* 00414c90  FUN_00414c90  (analyzer) */
void __cdecl FUN_00414c90(undefined1 *param_1,byte *param_2,ushort param_3,short param_4)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  
  while( true ) {
    if (param_4 < 1) {
      return;
    }
    if ((*param_2 & param_3) == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = 0xff;
    }
    puVar1 = param_1 + 1;
    param_4 = param_4 + -1;
    *param_1 = uVar2;
    if (param_4 < 1) break;
    param_3 = (short)param_3 >> 1;
    param_1 = puVar1;
    if (param_3 == 0) {
      param_3 = 0x80;
      param_2 = param_2 + 1;
    }
  }
  return;
}

/* 00414ce0  FUN_00414ce0  (analyzer) */
undefined4 __cdecl FUN_00414ce0(byte *param_1,int param_2,ushort param_3)

{
  int iVar1;
  undefined4 uVar2;
  ushort uVar3;
  short sVar4;
  uint uVar5;
  ushort local_14 [2];
  undefined4 local_10;
  
  iVar1 = FUN_00411060(0x400);
  if (iVar1 == 0) {
    local_10 = 0xfffffff2;
  }
  else {
    local_10 = FUN_00415030(param_1,param_3,local_14,iVar1,iVar1 + 0x200);
    if ((short)local_10 == 0) {
      for (uVar3 = 0; uVar3 < 0x8000; uVar3 = uVar3 + 1) {
        uVar5 = (uint)uVar3;
        if (*(short *)(uVar5 * 2 + param_2) != 0) {
          uVar2 = FUN_00414e00((short)((int)uVar5 >> 10),(short)((int)(uint)(uVar3 & 0x3ff) >> 5),
                               (ushort)((byte)uVar3 & 0x1f),(int)param_1,param_3,local_14[0],iVar1,
                               iVar1 + 0x200);
          *(char *)(uVar5 + param_2) = (char)uVar2;
        }
      }
    }
    FUN_004110a0(iVar1);
    sVar4 = 0;
    if (0 < (short)param_3) {
      do {
        iVar1 = sVar4 * 3;
        param_1[iVar1 + 2] = param_1[iVar1 + 2] << 3;
        param_1[iVar1] = param_1[iVar1] << 3;
        sVar4 = sVar4 + 1;
        param_1[iVar1 + 1] = param_1[iVar1 + 1] << 3;
      } while (sVar4 < (short)param_3);
    }
  }
  return local_10;
}

/* 00414e00  FUN_00414e00  (analyzer) */
undefined4 __cdecl
FUN_00414e00(short param_1,short param_2,short param_3,int param_4,short param_5,short param_6,
            int param_7,int param_8)

{
  short sVar1;
  short sVar2;
  short sVar3;
  uint uVar4;
  undefined1 *puVar5;
  uint uVar6;
  short sVar7;
  short sVar8;
  
  sVar2 = param_1;
  if ((param_6 != 2) && (sVar2 = param_3, param_6 == 1)) {
    sVar2 = param_2;
  }
  sVar7 = *(short *)(sVar2 * 2 + param_8);
  uVar4 = FUN_00414fa0((int)param_1,(int)param_2,(int)param_3,
                       (undefined1 *)((uint)*(ushort *)(param_7 + sVar7 * 2) * 3 + param_4));
  sVar3 = (short)uVar4;
  sVar8 = sVar7;
  sVar1 = sVar7;
  while ((sVar3 != 0 && ((-1 < sVar7 || (sVar8 < param_5))))) {
    sVar7 = sVar7 + -1;
    if (-1 < sVar7) {
      puVar5 = (undefined1 *)((uint)*(ushort *)(param_7 + sVar7 * 2) * 3 + param_4);
      uVar6 = (uint)(ushort)(sVar2 - *(short *)(puVar5 + param_6 * 3));
      if ((int)(uVar4 & 0xffff) < (int)(uVar6 * uVar6)) {
        sVar7 = -1;
      }
      else {
        uVar6 = FUN_00414fa0((int)param_1,(int)param_2,(int)param_3,puVar5);
        if ((ushort)uVar6 < (ushort)uVar4) {
          uVar4 = uVar6;
          sVar1 = sVar7;
        }
      }
    }
    sVar8 = sVar8 + 1;
    if (sVar8 < param_5) {
      puVar5 = (undefined1 *)((uint)*(ushort *)(param_7 + sVar8 * 2) * 3 + param_4);
      uVar6 = (uint)(ushort)(sVar2 - *(short *)(puVar5 + param_6 * 3));
      if ((int)(uVar4 & 0xffff) < (int)(uVar6 * uVar6)) {
        sVar8 = param_5;
      }
      else {
        uVar6 = FUN_00414fa0((int)param_1,(int)param_2,(int)param_3,puVar5);
        if ((ushort)uVar6 < (ushort)uVar4) {
          uVar4 = uVar6;
          sVar1 = sVar8;
        }
      }
    }
    sVar3 = (short)uVar4;
  }
  return CONCAT22(sVar1 >> 0xf,*(undefined2 *)(param_7 + sVar1 * 2));
}

/* 00414fa0  FUN_00414fa0  (analyzer) */
int __cdecl FUN_00414fa0(int param_1,int param_2,int param_3,undefined1 *param_4)

{
  undefined3 uVar1;
  undefined4 in_EAX;
  int iVar2;
  int iVar3;
  int iVar4;
  
  uVar1 = (undefined3)((uint)in_EAX >> 8);
  iVar3 = param_1 - (CONCAT31(uVar1,param_4[2]) & 0xffff00ff);
  iVar2 = param_2 - (CONCAT31(uVar1,param_4[1]) & 0xffff00ff);
  iVar2 = iVar2 * iVar2;
  iVar4 = param_3 - (CONCAT31((int3)((uint)iVar2 >> 8),*param_4) & 0xffff00ff);
  return iVar4 * iVar4 + iVar3 * iVar3 + iVar2;
}

/* 00414fe0  FUN_00414fe0  (analyzer) */
int __cdecl FUN_00414fe0(byte *param_1,short param_2)

{
  uint uVar1;
  uint local_4;
  
  uVar1 = 0xff;
  local_4 = local_4 & 0xffff0000;
  while (param_2 = param_2 + -1, param_2 != -1) {
    if (*param_1 < (byte)uVar1) {
      uVar1 = (uint)*param_1;
    }
    if ((byte)local_4 < *param_1) {
      local_4 = CONCAT22(local_4._2_2_,(ushort)*param_1);
    }
    param_1 = param_1 + 3;
  }
  return local_4 - uVar1;
}

/* 00415030  FUN_00415030  (analyzer) */
undefined4 __cdecl
FUN_00415030(byte *param_1,ushort param_2,ushort *param_3,int param_4,int param_5)

{
  ushort uVar1;
  short sVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  short sVar7;
  byte *pbVar8;
  short sVar9;
  short unaff_SI;
  short local_10;
  
  iVar3 = FUN_00414fe0(param_1 + 2,param_2);
  iVar4 = FUN_00414fe0(param_1 + 1,param_2);
  iVar5 = FUN_00414fe0(param_1,param_2);
  local_10 = (short)iVar4;
  if ((short)iVar5 < (short)iVar3) {
    uVar1 = (local_10 <= (short)iVar3) + 1;
  }
  else {
    uVar1 = (ushort)((short)iVar5 < local_10);
  }
  *param_3 = uVar1;
  iVar3 = FUN_00411060(0x200);
  if (iVar3 == 0) {
    uVar6 = 0xfffffff2;
  }
  else {
    sVar2 = 0;
    pbVar8 = param_1 + (short)*param_3;
    if (0 < (short)param_2) {
      do {
        iVar4 = (int)sVar2;
        *(short *)(iVar4 * 2 + param_4) = sVar2;
        sVar2 = sVar2 + 1;
        *(ushort *)(iVar4 * 2 + iVar3) = (ushort)*pbVar8;
        pbVar8 = pbVar8 + 3;
      } while (sVar2 < (short)param_2);
    }
    FUN_00415550(param_4,param_2,iVar3);
    FUN_00410a80(param_5,'\0',0x200);
    sVar7 = param_2 - 1;
    sVar9 = 0;
    sVar2 = *(short *)((uint)*(ushort *)(sVar7 * 2 + param_4) * 2 + iVar3);
    while ((sVar9 < 0x100 && (0 < sVar7))) {
      do {
        if (sVar7 < 1) break;
        sVar7 = sVar7 + -1;
        unaff_SI = *(short *)(iVar3 + (uint)*(ushort *)(sVar7 * 2 + param_4) * 2);
      } while (unaff_SI == sVar2);
      for (; (int)sVar9 <= ((int)unaff_SI - (int)sVar2) / 2 + (int)sVar2; sVar9 = sVar9 + 1) {
        *(short *)(param_5 + sVar9 * 2) = sVar7 + 1;
      }
      for (; sVar9 <= unaff_SI; sVar9 = sVar9 + 1) {
        *(short *)(param_5 + sVar9 * 2) = sVar7;
      }
      sVar2 = unaff_SI;
    }
    FUN_004110a0(iVar3);
    uVar6 = 0;
  }
  return uVar6;
}

/* 004151f0  FUN_004151f0  (analyzer) */
undefined4 __cdecl FUN_004151f0(int param_1,ushort *param_2,ushort param_3,short param_4)

{
  short sVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  uint uVar4;
  int iVar5;
  short sVar6;
  ushort uVar7;
  undefined4 *puVar8;
  int iVar9;
  undefined4 *puVar10;
  uint local_10;
  
  sVar1 = 0;
  sVar6 = 1;
  puVar2 = (undefined4 *)FUN_00411060(0x300);
  if (puVar2 == (undefined4 *)0x0) {
    return 0xfffffff2;
  }
  if (param_4 < 0x11) {
    local_10 = 100;
  }
  else {
    local_10 = param_3 / 0x2f5;
  }
  uVar7 = *param_2;
  *(char *)(*(int *)(param_1 + 0x1a) + 2) = (char)((int)(uint)uVar7 >> 10);
  *(char *)(*(int *)(param_1 + 0x1a) + 1) = (char)((int)(uint)(uVar7 & 0x3e0) >> 5);
  **(byte **)(param_1 + 0x1a) = (byte)uVar7 & 0x1f;
LAB_00415287:
  while (1 < param_3) {
    sVar6 = 1;
    uVar7 = 1;
    do {
      uVar4 = (uint)uVar7;
      uVar7 = uVar7 + 1;
      uVar3 = FUN_00415420((uint)param_2[uVar4],sVar6,(short)local_10,*(byte **)(param_1 + 0x1a));
      if ((short)uVar3 != 0) {
        sVar6 = sVar6 + 1;
      }
      if (param_3 <= uVar7) {
        if (sVar1 == 0) {
          sVar1 = -1;
        }
        if (sVar1 < 0) goto LAB_004152fd;
        if (0 < (short)local_10) {
          puVar8 = puVar2;
          puVar10 = *(undefined4 **)(param_1 + 0x1a);
          for (uVar4 = (uint)(param_4 * 3) >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
            *puVar10 = *puVar8;
            puVar8 = puVar8 + 1;
            puVar10 = puVar10 + 1;
          }
          for (uVar4 = param_4 * 3 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
            *(undefined1 *)puVar10 = *(undefined1 *)puVar8;
            puVar8 = (undefined4 *)((int)puVar8 + 1);
            puVar10 = (undefined4 *)((int)puVar10 + 1);
          }
          sVar6 = param_4;
        }
        goto LAB_0041535d;
      }
    } while (sVar6 < param_4);
    if (sVar1 == 0) {
      sVar1 = 1;
    }
    if (sVar1 < 0) break;
    do {
      local_10 = local_10 + 1;
      uVar3 = FUN_004154d0((int)(short)local_10);
    } while ((short)uVar3 == 0);
    puVar8 = *(undefined4 **)(param_1 + 0x1a);
    puVar10 = puVar2;
    for (uVar4 = (uint)(param_4 * 3) >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
      *puVar10 = *puVar8;
      puVar8 = puVar8 + 1;
      puVar10 = puVar10 + 1;
    }
    for (uVar4 = param_4 * 3 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
      *(undefined1 *)puVar10 = *(undefined1 *)puVar8;
      puVar8 = (undefined4 *)((int)puVar8 + 1);
      puVar10 = (undefined4 *)((int)puVar10 + 1);
    }
  }
  goto LAB_0041535d;
LAB_004152fd:
  do {
    local_10 = local_10 - 1;
    uVar3 = FUN_004154d0((int)(short)local_10);
  } while ((short)uVar3 == 0);
  if ((short)local_10 < 0) {
LAB_0041535d:
    FUN_004110a0(puVar2);
    while (sVar6 < param_4) {
      iVar9 = (int)sVar6;
      sVar6 = sVar6 + 1;
      puVar2 = *(undefined4 **)(param_1 + 0x1a);
      puVar8 = (undefined4 *)(iVar9 * 3 + (int)*(undefined4 **)(param_1 + 0x1a));
      for (iVar5 = 0; iVar5 != 0; iVar5 = iVar5 + -1) {
        *puVar8 = *puVar2;
        puVar2 = puVar2 + 1;
        puVar8 = puVar8 + 1;
      }
      for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
        *(undefined1 *)puVar8 = *(undefined1 *)puVar2;
        puVar2 = (undefined4 *)((int)puVar2 + 1);
        puVar8 = (undefined4 *)((int)puVar8 + 1);
      }
    }
    return 0;
  }
  goto LAB_00415287;
}

/* 00415420  FUN_00415420  (analyzer) */
undefined4 __cdecl FUN_00415420(uint param_1,short param_2,short param_3,byte *param_4)

{
  short sVar1;
  short sVar2;
  short sVar3;
  byte bVar4;
  byte bVar5;
  int iVar6;
  short sVar7;
  byte local_10;
  
  iVar6 = (int)(param_1 & 0xffff) >> 10;
  bVar4 = (byte)((int)(param_1 & 0x3e0) >> 5);
  bVar5 = (byte)param_1 & 0x1f;
  sVar7 = 0;
  if (0 < param_2) {
    do {
      sVar2 = (short)iVar6 - (ushort)param_4[2];
      sVar3 = (ushort)bVar4 - (ushort)param_4[1];
      sVar1 = (ushort)bVar5 - (ushort)*param_4;
      if ((short)(sVar2 * sVar2 + sVar3 * sVar3 + sVar1 * sVar1) <= param_3) {
        return 0;
      }
      sVar7 = sVar7 + 1;
      param_4 = param_4 + 3;
    } while (sVar7 < param_2);
  }
  *param_4 = bVar5;
  param_4[1] = bVar4;
  local_10 = (byte)iVar6;
  param_4[2] = local_10;
  return 1;
}

/* 004154d0  FUN_004154d0  (analyzer) */
undefined4 __cdecl FUN_004154d0(undefined4 param_1)

{
  short sVar1;
  
  sVar1 = (short)param_1;
  if ((sVar1 < 0) || (0x2f < sVar1)) {
    return 1;
  }
  return CONCAT22((short)((uint3)(int3)(char)((uint)param_1 >> 8) >> 8),
                  (ushort)(-1 < (char)(&DAT_00430184)[sVar1]));
}

/* 00415500  FUN_00415500  (analyzer) */
void __cdecl FUN_00415500(int param_1,int param_2,ushort param_3)

{
  ushort uVar1;
  ushort uVar2;
  uint uVar3;
  
  uVar2 = 0;
  for (uVar1 = 0; uVar1 < 0x8000; uVar1 = uVar1 + 1) {
    if (*(short *)(param_1 + (uint)uVar1 * 2) != 0) {
      uVar3 = (uint)uVar2;
      uVar2 = uVar2 + 1;
      *(ushort *)(param_2 + uVar3 * 2) = uVar1;
    }
  }
  FUN_00415550(param_2,param_3,param_1);
  return;
}

/* 00415550  FUN_00415550  (analyzer) */
void __cdecl FUN_00415550(int param_1,ushort param_2,int param_3)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  short sVar4;
  ushort uVar5;
  ushort *puVar6;
  
  for (uVar5 = 1; (uint)uVar5 <= param_2 / 9; uVar5 = uVar5 * 3 + 1) {
  }
  do {
    uVar3 = uVar5;
    if (uVar5 == 0) {
      return;
    }
    for (; uVar3 < param_2; uVar3 = uVar3 + 1) {
      uVar1 = *(ushort *)(param_1 + (uint)uVar3 * 2);
      uVar2 = *(ushort *)((uint)uVar1 * 2 + param_3);
      for (sVar4 = uVar3 - uVar5; -1 < sVar4; sVar4 = sVar4 - uVar5) {
        puVar6 = (ushort *)(sVar4 * 2 + param_1);
        if (uVar2 <= *(ushort *)(param_3 + (uint)*puVar6 * 2)) break;
        *(ushort *)(param_1 + ((int)sVar4 + (uint)uVar5) * 2) = *puVar6;
      }
      *(ushort *)(param_1 + ((uint)uVar5 + (int)sVar4) * 2) = uVar1;
    }
    uVar5 = uVar5 / 3;
  } while( true );
}

/* 00415640  FUN_00415640  (analyzer) */
void __cdecl FUN_00415640(int param_1,byte *param_2,short param_3)

{
  byte *pbVar1;
  byte *pbVar2;
  byte bVar3;
  byte *pbVar4;
  
  pbVar4 = param_2;
  while (param_3 = param_3 + -1, param_3 != -1) {
    bVar3 = *param_2;
    pbVar1 = param_2 + 1;
    pbVar2 = param_2 + 2;
    param_2 = param_2 + 3;
    *pbVar4 = *(byte *)((((int)(uint)*pbVar2 >> 3) << 10 |
                        (int)(uint)*pbVar1 >> 3 | ((int)(uint)bVar3 >> 3) << 5) + param_1);
    pbVar4 = pbVar4 + 1;
  }
  return;
}

/* 00415690  FUN_00415690  (analyzer) */
undefined4 __cdecl FUN_00415690(undefined4 param_1,int *param_2)

{
  char *pcVar1;
  short sVar2;
  undefined4 uVar3;
  int iVar4;
  ushort local_1c;
  ushort uStack_1a;
  ushort local_18;
  
  uVar3 = FUN_00413e10(param_2);
  if ((short)uVar3 == 0) {
    uVar3 = FUN_00416170(param_1,&local_1c);
    if ((short)uVar3 != 0) {
      return uVar3;
    }
    DAT_004311b0 = FUN_00410100(param_1,&DAT_004300d0);
    if (DAT_004311b0 == 0) {
      return 0xfffffffc;
    }
    DAT_004311b4 = ((short)param_2[4] - (short)param_2[3]) + 1;
    if (local_18 < DAT_004311b4) {
      DAT_004311b4 = local_18;
    }
    DAT_004311b8 = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
    if (uStack_1a < DAT_004311b8) {
      DAT_004311b8 = uStack_1a;
    }
    uVar3 = FUN_00415b70((int)&local_1c);
    if ((short)uVar3 == 0) {
      FUN_00410550(DAT_004311b0,0x80,0);
      uVar3 = FUN_00415850((int)&local_1c,(int)param_2);
    }
    FUN_00410160(DAT_004311b0);
    if ((short)uVar3 == 0) {
      if (*(char **)((int)param_2 + 0x1a) == (char *)0x0) {
        sVar2 = 0;
      }
      else {
        iVar4 = FUN_00416280(param_1,*(char **)((int)param_2 + 0x1a));
        sVar2 = (short)iVar4;
      }
      *(short *)((int)param_2 + 0x1e) = sVar2;
      if ((((sVar2 == 2) && (pcVar1 = *(char **)((int)param_2 + 0x1a), pcVar1[2] == pcVar1[5])) &&
          (pcVar1[1] == pcVar1[4])) && (*pcVar1 == pcVar1[3])) {
        *(undefined2 *)((int)param_2 + 0x1e) = 0;
      }
      *(byte *)(param_2 + 8) = *(byte *)(param_2 + 8) & 0xfe;
      if (*(short *)((int)param_2 + 0x1e) == 0) {
        if ((*(int *)((int)param_2 + 0x1a) == 0) || ((DAT_004311b6 != 3 && (DAT_004311b6 != 4)))) {
          FUN_00413e40((int)param_2);
          *(byte *)(param_2 + 8) = *(byte *)(param_2 + 8) | 1;
        }
        else {
          *(undefined2 *)((int)param_2 + 0x1e) = 0x10;
          sVar2 = 0;
          if (0 < *(short *)((int)param_2 + 0x1e)) {
            do {
              iVar4 = sVar2 * 3;
              *(undefined1 *)(*(int *)((int)param_2 + 0x1a) + 2 + iVar4) = (&DAT_004301b4)[iVar4];
              *(undefined1 *)(*(int *)((int)param_2 + 0x1a) + iVar4 + 1) = (&DAT_004301b5)[iVar4];
              *(undefined1 *)(*(int *)((int)param_2 + 0x1a) + iVar4) = (&DAT_004301b6)[iVar4];
              sVar2 = sVar2 + 1;
            } while (sVar2 < *(short *)((int)param_2 + 0x1e));
          }
        }
      }
    }
  }
  return uVar3;
}

/* 00415850  FUN_00415850  (analyzer) */
undefined4 __cdecl FUN_00415850(int param_1,int param_2)

{
  byte *pbVar1;
  short sVar2;
  ushort uVar3;
  short sVar4;
  int iVar5;
  byte *pbVar6;
  int iVar7;
  short sVar8;
  uint uVar9;
  byte *pbVar10;
  byte *pbVar11;
  byte *local_38;
  byte *local_34;
  undefined4 local_2c;
  uint local_28;
  uint local_1c;
  short local_18;
  uint local_10;
  
  local_28 = 0;
  local_10 = 0;
  local_2c = 0;
  local_1c = 0;
  sVar8 = *(short *)(param_2 + 0xc);
  sVar4 = *(short *)(param_1 + 10) * *(short *)(param_1 + 8);
  local_18 = 3;
  iVar5 = FUN_00411060((uint)(ushort)(((byte)(&DAT_004301e3)[DAT_004311b6] + 1) * sVar4 + 0x1fa4));
  if (iVar5 == 0) {
    local_2c = 0xfffffff2;
  }
  else {
    pbVar1 = (byte *)(iVar5 + 0x1fa4);
    pbVar6 = (byte *)(iVar5 + sVar4 + 0x1fa4);
    local_38 = pbVar6;
    if ((DAT_004311b6 == 1) || (local_34 = pbVar6, sVar2 = sVar4, DAT_004311b6 == 5)) {
      sVar2 = *(short *)(param_1 + 10);
      local_34 = pbVar1;
    }
    while (DAT_004311b4 != 0) {
      if ((ushort)local_10 <= (ushort)local_28) {
        FUN_00410550(DAT_004311b0,(local_28 & 0xffff) - (local_1c & 0xffff),1);
        local_1c = FUN_004104f0(iVar5,1,0x1fa4,DAT_004311b0);
        if ((short)local_1c == 0) break;
        uVar9 = (local_1c & 0xffff) + sVar4 * -2;
        local_10 = local_1c;
        if (0 < (int)uVar9) {
          local_10 = uVar9;
        }
        local_28 = 0;
      }
      iVar7 = FUN_00416400(pbVar1,(byte *)((local_28 & 0xffff) + iVar5),sVar2);
      uVar3 = DAT_004311b8;
      local_28 = local_28 + iVar7;
      if (DAT_004311b6 == 3) {
        FUN_00415bf0(pbVar6,pbVar1,*(short *)(param_1 + 10),DAT_004311b8);
        goto LAB_00415ad0;
      }
      if (DAT_004311b6 == 4) {
        FUN_00415b30(DAT_004311b8,pbVar1,pbVar6);
        goto LAB_00415ad0;
      }
      if (DAT_004311b6 == 2) {
        local_2c = (**(code **)(param_2 + 0x22))
                             (param_2,pbVar6,(int)*(short *)(param_2 + 10),(int)sVar8,
                              (int)(short)DAT_004311b8);
        if ((short)local_2c == 0) {
          FUN_00414030(DAT_004311b8,(byte)*(undefined2 *)(param_2 + 10),pbVar1,pbVar6);
          goto LAB_00415ad0;
        }
        break;
      }
      if (DAT_004311b6 != 5) goto LAB_00415ad0;
      pbVar10 = pbVar1;
      pbVar11 = local_38;
      for (uVar9 = (uint)(DAT_004311b8 >> 2); uVar9 != 0; uVar9 = uVar9 - 1) {
        *(undefined4 *)pbVar11 = *(undefined4 *)pbVar10;
        pbVar10 = pbVar10 + 4;
        pbVar11 = pbVar11 + 4;
      }
      for (uVar9 = (byte)uVar3 & 0xffffff03; uVar9 != 0; uVar9 = uVar9 - 1) {
        *pbVar11 = *pbVar10;
        pbVar10 = pbVar10 + 1;
        pbVar11 = pbVar11 + 1;
      }
      local_38 = local_38 + DAT_004311b8;
      local_18 = local_18 + -1;
      if (local_18 == 0) {
        local_18 = 3;
        FUN_00416520((int)pbVar1,(int)pbVar6,DAT_004311b8);
        local_38 = pbVar6;
LAB_00415ad0:
        iVar7 = (int)sVar8;
        sVar8 = sVar8 + 1;
        local_2c = (**(code **)(param_2 + 0x26))
                             (param_2,local_34,(int)*(short *)(param_2 + 10),iVar7,
                              (int)(short)DAT_004311b8);
        if ((short)local_2c != 0) break;
        DAT_004311b4 = DAT_004311b4 + -1;
      }
    }
    FUN_004110a0(iVar5);
  }
  return local_2c;
}

/* 00415b30  FUN_00415b30  (analyzer) */
void FUN_00415b30(short param_1,byte *param_2,byte *param_3)

{
  ushort uVar1;
  byte bVar2;
  
  uVar1 = 0;
  if (0 < param_1) {
    do {
      if ((uVar1 & 1) == 0) {
        bVar2 = (byte)((int)(uint)*param_2 >> 4);
      }
      else {
        bVar2 = *param_2;
        param_2 = param_2 + 1;
        bVar2 = bVar2 & 0xf;
      }
      uVar1 = uVar1 + 1;
      *param_3 = bVar2;
      param_3 = param_3 + 1;
    } while ((short)uVar1 < param_1);
  }
  return;
}

/* 00415b70  FUN_00415b70  (analyzer) */
undefined4 __cdecl FUN_00415b70(int param_1)

{
  short sVar1;
  
  if (*(short *)(param_1 + 8) == 1) {
    sVar1 = *(short *)(param_1 + 6);
    if (sVar1 == 8) {
      DAT_004311b6 = 1;
    }
    else if (sVar1 == 1) {
      DAT_004311b6 = 2;
    }
    else if (sVar1 == 4) {
      DAT_004311b6 = 4;
    }
  }
  else {
    if ((*(short *)(param_1 + 8) == 4) && (*(short *)(param_1 + 6) == 1)) {
      DAT_004311b6 = 3;
      return 0;
    }
    if ((*(short *)(param_1 + 8) != 3) || (*(short *)(param_1 + 6) != 8)) {
      return 0xfffffff0;
    }
    DAT_004311b6 = 5;
  }
  return 0;
}

/* 00415bf0  FUN_00415bf0  (analyzer) */
void __cdecl FUN_00415bf0(byte *param_1,byte *param_2,short param_3,short param_4)

{
  byte bVar1;
  short sVar2;
  ushort local_20;
  ushort local_1c;
  ushort local_18;
  ushort local_14;
  ushort local_10;
  
  sVar2 = -1;
  while( true ) {
    sVar2 = sVar2 + -1;
    if (sVar2 < 0) {
      sVar2 = 7;
      local_1c = (ushort)*param_2;
      local_10 = 0x80;
      local_20 = (ushort)param_2[param_3];
      local_14 = (ushort)param_2[param_3];
      local_18 = (ushort)param_2[param_3 * 3];
      param_2 = param_2 + 1;
    }
    bVar1 = (byte)sVar2;
    param_4 = param_4 + -1;
    *param_1 = (byte)((int)(short)(local_1c & local_10) >> (bVar1 & 0x1f)) |
               (char)((int)(short)(local_20 & local_10) >> (bVar1 & 0x1f)) * '\x02' |
               (char)((int)(short)(local_14 & local_10) >> (bVar1 & 0x1f)) * '\x04' |
               (char)((int)(short)(local_10 & local_18) >> (bVar1 & 0x1f)) * '\b';
    if (param_4 < 1) break;
    local_10 = (short)local_10 >> 1;
    param_1 = param_1 + 1;
  }
  return;
}

/* 00415ce0  FUN_00415ce0  (analyzer) */
undefined4 __cdecl FUN_00415ce0(undefined4 param_1,int *param_2)

{
  uint uVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined4 local_10;
  
  local_10 = FUN_00413e10(param_2);
  if ((short)local_10 == 0) {
    if ((short)param_2[6] == 0x18) {
      return 0xffffffe6;
    }
    DAT_004311b0 = FUN_00410100(param_1,&DAT_004300d4);
    if (DAT_004311b0 == 0) {
      return 0xfffffff6;
    }
    DAT_004311b4 = ((short)param_2[4] - (short)param_2[3]) + 1;
    DAT_004311b8 = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
    uVar1 = FUN_00416030((int)param_2);
    local_10 = FUN_00415e50((int)param_2,(short)uVar1);
    if ((((short)local_10 == 0) && (0x10 < *(short *)((int)param_2 + 0x1e))) &&
       (puVar2 = (undefined1 *)FUN_00411040(0x301,1), puVar2 != (undefined1 *)0x0)) {
      *puVar2 = 0xc;
      FUN_00415e10(*(short *)((int)param_2 + 0x1e),puVar2 + 1,*(undefined1 **)((int)param_2 + 0x1a))
      ;
      iVar3 = FUN_00410520(puVar2,1,0x301,DAT_004311b0);
      if (iVar3 != 0x301) {
        local_10 = 0xfffffffd;
      }
      FUN_004110a0(puVar2);
    }
    FUN_00410160(DAT_004311b0);
    if ((short)local_10 != 0) {
      FUN_00410180(param_1);
    }
  }
  return local_10;
}

/* 00415e10  FUN_00415e10  (analyzer) */
void FUN_00415e10(short param_1,undefined1 *param_2,undefined1 *param_3)

{
  short sVar1;
  
  sVar1 = 0;
  if (0 < param_1) {
    do {
      *param_2 = param_3[2];
      param_2[1] = param_3[1];
      sVar1 = sVar1 + 1;
      param_2[2] = *param_3;
      param_3 = param_3 + 3;
      param_2 = param_2 + 3;
    } while (sVar1 < param_1);
  }
  return;
}

/* 00415e50  FUN_00415e50  (analyzer) */
/* WARNING: Type propagation algorithm not settling */

undefined4 __cdecl FUN_00415e50(int param_1,short param_2)

{
  byte *pbVar1;
  short sVar2;
  short sVar3;
  uint uVar4;
  int iVar5;
  char *pcVar6;
  int iVar7;
  byte *pbVar8;
  ushort uVar9;
  byte *pbVar10;
  ushort local_18;
  undefined4 local_14;
  
  sVar3 = param_2;
  _param_2 = (uint)(ushort)param_2;
  sVar2 = *(short *)(param_1 + 0xc);
  pbVar10 = (byte *)0x0;
  local_14 = 0;
  if (*(short *)(param_1 + 0x18) == 1) {
    uVar9 = (ushort)((int)(DAT_004311b8 + 7) >> 3);
  }
  else {
    uVar9 = DAT_004311b8;
  }
  local_18 = uVar9 * -2 + 0x1fa4;
  uVar4 = _param_2 + 0x1fa8;
  if (*(short *)(param_1 + 0x18) == 1) {
    uVar4 = uVar4 + _param_2 + 4;
  }
  iVar5 = FUN_00411040(uVar4 & 0xffff,1);
  if (iVar5 == 0) {
    local_14 = 0xfffffff2;
  }
  else {
    pbVar1 = (byte *)(iVar5 + 0x1fa4);
    pcVar6 = (char *)(iVar5 + sVar3 + 0x1fa8);
    while( true ) {
      DAT_004311b4 = DAT_004311b4 + -1;
      uVar9 = (ushort)pbVar10;
      if (DAT_004311b4 == -1) break;
      if (local_18 <= uVar9) {
        iVar7 = FUN_00410520(iVar5,1,(int)(short)uVar9,DAT_004311b0);
        if (iVar7 != (short)uVar9) goto LAB_00416002;
        pbVar10 = (byte *)0x0;
      }
      if (*(short *)(param_1 + 0x18) == 1) {
        local_14 = (**(code **)(param_1 + 0x22))
                             (param_1,pcVar6,(int)*(short *)(param_1 + 10),(int)sVar2,
                              (int)(short)DAT_004311b8);
        if ((short)local_14 != 0) goto LAB_0041600a;
        FUN_00414100(DAT_004311b8,(byte)*(undefined2 *)(param_1 + 10),pcVar6,pbVar1);
      }
      else {
        local_14 = (**(code **)(param_1 + 0x22))
                             (param_1,pbVar1,(int)*(short *)(param_1 + 10),(int)sVar2,
                              (int)(short)DAT_004311b8);
        if ((short)local_14 != 0) goto LAB_0041600a;
      }
      sVar2 = sVar2 + 1;
      pbVar8 = FUN_00416470((byte *)(((uint)pbVar10 & 0xffff) + iVar5),pbVar1,sVar3);
      pbVar10 = pbVar10 + (int)pbVar8;
    }
    iVar7 = FUN_00410520(iVar5,1,(int)(short)uVar9,DAT_004311b0);
    if (iVar7 != (short)uVar9) {
LAB_00416002:
      local_14 = 0xfffffffd;
    }
LAB_0041600a:
    FUN_004110a0(iVar5);
  }
  return local_14;
}

/* 00416030  FUN_00416030  (analyzer) */
uint __cdecl FUN_00416030(int param_1)

{
  uint uVar1;
  undefined1 local_88;
  undefined1 local_87;
  undefined1 local_86;
  undefined1 local_85;
  undefined2 local_84;
  undefined2 local_82;
  undefined2 local_80;
  undefined2 local_7e;
  undefined2 local_7c;
  undefined2 local_7a;
  undefined1 local_78 [49];
  undefined1 local_47;
  undefined2 local_46;
  undefined2 local_44;
  
  FUN_00410a80(&local_88,'\0',0x80);
  local_88 = 10;
  if ((*(short *)(param_1 + 0x1e) == 0) || (*(int *)(param_1 + 0x1a) == 0)) {
    local_87 = 3;
  }
  else {
    local_87 = 5;
  }
  local_86 = 1;
  local_85 = *(undefined1 *)(param_1 + 0x18);
  local_84 = *(undefined2 *)(param_1 + 10);
  local_82 = *(undefined2 *)(param_1 + 0xc);
  local_80 = *(undefined2 *)(param_1 + 0xe);
  local_7e = *(undefined2 *)(param_1 + 0x10);
  local_7c = 0x280;
  local_7a = 0x1e0;
  local_47 = 1;
  local_44 = 1;
  if (*(short *)(param_1 + 0x18) == 1) {
    uVar1 = (int)(DAT_004311b8 + 7) >> 3;
  }
  else {
    uVar1 = (uint)DAT_004311b8;
  }
  if ((uVar1 & 1) != 0) {
    uVar1 = uVar1 + 1;
  }
  local_46 = (undefined2)uVar1;
  if ((*(short *)(param_1 + 0x18) == 1) || (*(short *)(param_1 + 0x1e) < 0x11)) {
    if (0x10 < *(short *)(param_1 + 0x1e)) {
      *(undefined2 *)(param_1 + 0x1e) = 0x10;
    }
    FUN_00415e10(*(short *)(param_1 + 0x1e),local_78,*(undefined1 **)(param_1 + 0x1a));
  }
  FUN_00410520(&local_88,1,0x80,DAT_004311b0);
  return uVar1;
}

/* 00416170  FUN_00416170  (analyzer) */
undefined4 __cdecl FUN_00416170(undefined4 param_1,ushort *param_2)

{
  int iVar1;
  undefined4 uVar2;
  char local_8c;
  byte local_8b;
  char local_8a;
  byte local_89;
  short local_88;
  short sStack_86;
  short local_84;
  short sStack_82;
  byte local_4b;
  ushort local_4a;
  ushort uStack_48;
  
  uVar2 = 0;
  iVar1 = FUN_00410100(param_1,&DAT_004300d0);
  if (iVar1 == 0) {
    uVar2 = 0xfffffffc;
  }
  else {
    FUN_00410a80(param_2,'\0',0x10);
    FUN_004104f0(&local_8c,1,0x80,iVar1);
    if ((local_8c == '\n') && (local_8a == '\x01')) {
      *param_2 = (ushort)local_8b;
      param_2[1] = (local_84 - local_88) + 1;
      param_2[2] = (sStack_82 - sStack_86) + 1;
      param_2[4] = (ushort)local_4b;
      param_2[5] = local_4a;
      param_2[6] = uStack_48;
      param_2[3] = (ushort)local_89;
      param_2[7] = (ushort)local_89 * (ushort)local_4b;
      if (((local_89 == 1) && (local_4b == 4)) || (local_89 == 4)) {
        param_2[7] = 8;
      }
    }
    else {
      uVar2 = 0xfffffff0;
    }
    FUN_00410160(iVar1);
  }
  return uVar2;
}

/* 00416280  FUN_00416280  (analyzer) */
int __cdecl FUN_00416280(undefined4 param_1,char *param_2)

{
  short sVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  short sVar5;
  ushort local_1c [3];
  short local_16;
  short sStack_14;
  
  iVar2 = FUN_00416170(param_1,local_1c);
  if ((short)iVar2 != 0) {
    return iVar2;
  }
  if ((local_1c[0] != 5) && (local_1c[0] != 2)) {
    return 0;
  }
  if ((local_16 == 8) && (sStack_14 == 3)) {
    return 0;
  }
  iVar2 = 1 << ((char)local_16 * (char)sStack_14 & 0x1fU);
  pcVar3 = (char *)FUN_00411040(0x302,1);
  if (pcVar3 == (char *)0x0) {
    return -0xe;
  }
  DAT_004311b0 = FUN_00410100(param_1,&DAT_004300d0);
  if (DAT_004311b0 == 0) goto LAB_004163e8;
  if ((short)iVar2 == 0x100) {
    FUN_00410550(DAT_004311b0,0xfffffcff,2);
    FUN_004104f0(pcVar3,1,0x301,DAT_004311b0);
    if (*pcVar3 != '\f') {
LAB_00416360:
      iVar2 = 0x10;
      goto LAB_00416365;
    }
  }
  else {
    if (0x10 < (short)iVar2) goto LAB_00416360;
LAB_00416365:
    FUN_00410550(DAT_004311b0,0x10,0);
    FUN_004104f0(pcVar3 + 1,1,(short)iVar2 * 3,DAT_004311b0);
  }
  sVar5 = (short)iVar2;
  FUN_00410a80(param_2,'\0',sVar5 * 3);
  sVar1 = 0;
  pcVar4 = pcVar3 + 1;
  if (0 < sVar5) {
    do {
      param_2[2] = *pcVar4;
      param_2[1] = pcVar4[1];
      sVar1 = sVar1 + 1;
      *param_2 = pcVar4[2];
      pcVar4 = pcVar4 + 3;
      param_2 = param_2 + 3;
    } while (sVar1 < sVar5);
  }
  FUN_00410160(DAT_004311b0);
LAB_004163e8:
  FUN_004110a0(pcVar3);
  return iVar2;
}

/* 00416400  FUN_00416400  (analyzer) */
int __cdecl FUN_00416400(byte *param_1,byte *param_2,short param_3)

{
  byte bVar1;
  byte *pbVar2;
  ushort uVar3;
  byte *pbVar4;
  
  pbVar4 = param_2;
  while (0 < param_3) {
    uVar3 = 1;
    bVar1 = *pbVar4;
    pbVar2 = pbVar4 + 1;
    if (0xbf < *pbVar4) {
      bVar1 = pbVar4[1];
      uVar3 = (ushort)(*pbVar4 & 0x3f);
      pbVar2 = pbVar4 + 2;
    }
    while (pbVar4 = pbVar2, uVar3 = uVar3 - 1, uVar3 != 0xffff) {
      param_3 = param_3 + -1;
      if (param_3 == -1) goto LAB_00416461;
      *param_1 = bVar1;
      param_1 = param_1 + 1;
      pbVar2 = pbVar4;
    }
  }
LAB_00416461:
  return (int)pbVar4 - (int)param_2;
}

/* 00416470  FUN_00416470  (analyzer) */
byte * __cdecl FUN_00416470(byte *param_1,byte *param_2,short param_3)

{
  byte bVar1;
  short sVar2;
  int iVar3;
  short sVar4;
  byte *pbVar5;
  ushort uVar6;
  byte *pbVar7;
  
  sVar2 = 1;
  pbVar7 = param_2 + 1;
  sVar4 = param_3 + -1;
  pbVar5 = param_1;
  uVar6 = (ushort)*param_2;
  while( true ) {
    sVar4 = sVar4 + -1;
    if (sVar4 == -1) break;
    bVar1 = *pbVar7;
    pbVar7 = pbVar7 + 1;
    if (uVar6 == bVar1) {
      sVar2 = sVar2 + 1;
      if (0x3e < sVar2) {
        iVar3 = FUN_00416580(uVar6,sVar2,pbVar5);
        pbVar5 = pbVar5 + (short)iVar3;
        sVar2 = 0;
      }
    }
    else {
      iVar3 = FUN_00416580(uVar6,sVar2,pbVar5);
      sVar2 = 1;
      pbVar5 = pbVar5 + (short)iVar3;
      uVar6 = (ushort)bVar1;
    }
  }
  iVar3 = FUN_00416580(uVar6,sVar2,pbVar5);
  return pbVar5 + ((int)(short)iVar3 - (int)param_1);
}

/* 00416520  FUN_00416520  (analyzer) */
void __cdecl FUN_00416520(int param_1,int param_2,short param_3)

{
  int iVar1;
  short sVar2;
  undefined1 *puVar3;
  
  sVar2 = 0;
  if (0 < param_3) {
    do {
      iVar1 = (int)sVar2;
      puVar3 = (undefined1 *)(iVar1 * 3 + param_1);
      *puVar3 = *(undefined1 *)(param_2 + param_3 * 2 + iVar1);
      puVar3[1] = *(undefined1 *)(iVar1 + param_2 + param_3);
      sVar2 = sVar2 + 1;
      puVar3[2] = *(undefined1 *)(param_2 + iVar1);
    } while (sVar2 < param_3);
  }
  return;
}

/* 00416580  FUN_00416580  (analyzer) */
int __cdecl FUN_00416580(short param_1,short param_2,byte *param_3)

{
  int iVar1;
  byte *pbVar2;
  
  iVar1 = 0;
  if (param_2 != 0) {
    if ((1 < param_2) || (pbVar2 = param_3, 0xbf < param_1)) {
      pbVar2 = param_3 + 1;
      iVar1 = 1;
      *param_3 = (byte)param_2 | 0xc0;
    }
    iVar1 = iVar1 + 1;
    *pbVar2 = (byte)param_1;
  }
  return iVar1;
}

/* 004165c0  FUN_004165c0  (analyzer) */
undefined4 __cdecl FUN_004165c0(undefined4 param_1,int *param_2)

{
  undefined2 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uStack_34;
  ushort local_30;
  ushort local_2c;
  
  uVar2 = FUN_00413e10(param_2);
  if (((short)uVar2 == 0) && (uVar2 = FUN_00417610(param_1,&uStack_34), (short)uVar2 == 0)) {
    DAT_004311c8 = FUN_00410100(param_1,&DAT_004300d8);
    if (DAT_004311c8 == 0) {
      uVar2 = 0xfffffffc;
    }
    else {
      DAT_004311d0 = ((short)param_2[4] - (short)param_2[3]) + 1;
      if (local_2c < DAT_004311d0) {
        DAT_004311d0 = local_2c;
      }
      DAT_004311d2 = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
      if (local_30 < DAT_004311d2) {
        DAT_004311d2 = local_30;
      }
      uVar2 = FUN_00416f00((int)param_2,(int)&uStack_34);
      if ((short)uVar2 == 0) {
        FUN_00410550(DAT_004311c8,DAT_004311c4,0);
        uVar2 = FUN_004166e0((int)param_2,(int)&uStack_34);
      }
      FUN_00410160(DAT_004311c8);
      if ((short)uVar2 == 0) {
        uVar1 = 0;
        if (*(undefined4 **)((int)param_2 + 0x1a) != (undefined4 *)0x0) {
          uVar3 = FUN_00416f50(param_1,*(undefined4 **)((int)param_2 + 0x1a));
          uVar1 = (undefined2)uVar3;
        }
        *(undefined2 *)((int)param_2 + 0x1e) = uVar1;
        *(byte *)(param_2 + 8) = *(byte *)(param_2 + 8) & 0xfe;
      }
    }
  }
  return uVar2;
}

/* 004166e0  FUN_004166e0  (analyzer) */
undefined4 __cdecl FUN_004166e0(int param_1,int param_2)

{
  byte *pbVar1;
  int iVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint uVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  uint uVar10;
  ushort uVar11;
  uint uVar12;
  short sVar13;
  uint uVar14;
  byte *pbVar15;
  byte *pbVar16;
  uint local_34;
  short local_30;
  ushort local_28;
  undefined4 local_20;
  ushort local_1c;
  uint local_14;
  
  uVar14 = 0;
  sVar4 = *(short *)(param_1 + 0xc) + DAT_004311d0 + -1;
  local_20 = 0;
  local_34 = 0;
  sVar13 = *(short *)(param_2 + 0xe);
  local_14 = 0;
  if (sVar13 == 8) {
    if (*(int *)(param_2 + 0x10) == 0) {
      sVar13 = 3;
    }
    else {
      sVar13 = 6;
    }
  }
  else if (sVar13 == 4) {
    if (*(int *)(param_2 + 0x10) == 0) {
      sVar13 = 2;
    }
    else {
      sVar13 = 5;
    }
  }
  else if (sVar13 == 0x18) {
    sVar13 = 4;
  }
  else {
    sVar13 = 1;
  }
  uVar6 = (uint)*(ushort *)(param_2 + 0xe) * *(int *)(param_2 + 4) + 0x1f >> 5;
  iVar2 = uVar6 * 4;
  iVar7 = FUN_00411060((iVar2 + 4) * (uint)*(byte *)(sVar13 + 0x4301eb) + 0x2f70 & 0xffff);
  if (iVar7 == 0) {
    local_20 = 0xfffffff2;
  }
  else {
    pbVar1 = (byte *)(iVar7 + 0x2f70);
    if (*(ushort *)(param_1 + 0x18) == 1) {
      uVar8 = (int)(DAT_004311d2 + 7) >> 3;
    }
    else {
      uVar8 = (uint)DAT_004311d2 * ((int)(uint)*(ushort *)(param_1 + 0x18) >> 3);
    }
    if (*(ushort *)(param_2 + 8) != 0) {
      uVar3 = *(ushort *)(param_2 + 8);
      do {
        local_30 = (short)iVar2;
        if ((ushort)local_34 <= (ushort)uVar14) {
          FUN_00410550(DAT_004311c8,(uVar14 & 0xffff) - (local_14 & 0xffff),1);
          local_14 = FUN_004104f0(iVar7,1,0x2f70,DAT_004311c8);
          if ((short)local_14 == 0) break;
          if (*(ushort *)(param_2 + 0xe) < 9) {
            iVar9 = local_30 * 2;
          }
          else {
            iVar9 = (int)local_30;
          }
          local_34 = (local_14 & 0xffff) - iVar9;
          if ((int)local_34 < 1) {
            local_34 = local_14;
          }
          uVar14 = 0;
        }
        if ((ushort)(sVar13 - 1U) < 6) {
          uVar12 = iVar2 + uVar14;
          local_1c = (ushort)uVar8;
          switch(sVar13) {
          case 1:
            local_20 = (**(code **)(param_1 + 0x22))
                                 (param_1,pbVar1,(int)*(short *)(param_1 + 10),(int)sVar4,
                                  (int)(short)DAT_004311d2);
            if ((short)local_20 == 0) {
              FUN_00414030(DAT_004311d2,(byte)*(undefined2 *)(param_1 + 10),
                           (byte *)((uVar14 & 0xffff) + iVar7),pbVar1);
              uVar14 = uVar12;
            }
            break;
          case 2:
            FUN_00416ec0(pbVar1,(byte *)((uVar14 & 0xffff) + iVar7),local_1c);
            uVar14 = uVar12;
            break;
          case 3:
            pbVar15 = (byte *)((uVar14 & 0xffff) + iVar7);
            pbVar16 = pbVar1;
            for (uVar10 = (uint)(local_1c >> 2); uVar10 != 0; uVar10 = uVar10 - 1) {
              *(undefined4 *)pbVar16 = *(undefined4 *)pbVar15;
              pbVar15 = pbVar15 + 4;
              pbVar16 = pbVar16 + 4;
            }
            for (uVar14 = uVar8 & 3; uVar14 != 0; uVar14 = uVar14 - 1) {
              *pbVar16 = *pbVar15;
              pbVar15 = pbVar15 + 1;
              pbVar16 = pbVar16 + 1;
            }
            uVar14 = uVar12;
            break;
          case 4:
            pbVar15 = (byte *)((uVar14 & 0xffff) + iVar7);
            pbVar16 = pbVar1;
            for (uVar10 = (uint)(local_1c >> 2); uVar10 != 0; uVar10 = uVar10 - 1) {
              *(undefined4 *)pbVar16 = *(undefined4 *)pbVar15;
              pbVar15 = pbVar15 + 4;
              pbVar16 = pbVar16 + 4;
            }
            for (uVar14 = uVar8 & 3; uVar14 != 0; uVar14 = uVar14 - 1) {
              *pbVar16 = *pbVar15;
              pbVar15 = pbVar15 + 1;
              pbVar16 = pbVar16 + 1;
            }
            uVar14 = uVar12;
            break;
          case 5:
            local_28 = (ushort)(uVar6 << 3);
            iVar9 = FUN_00416dc0(pbVar1,(byte *)((uVar14 & 0xffff) + iVar7),local_28);
            sVar5 = (short)iVar9;
            if (sVar5 < 0) {
LAB_0041694b:
              if (sVar5 != -100) {
                if (sVar5 == -9) {
                  local_20 = 0xfffffff7;
                }
                goto LAB_00416a76;
              }
              DAT_004311d0 = 0;
            }
            else {
              uVar14 = uVar14 + iVar9;
            }
            break;
          case 6:
            iVar9 = FUN_00416a90(pbVar1,(byte *)((uVar14 & 0xffff) + iVar7),(int)local_30);
            sVar5 = (short)iVar9;
            if (sVar5 < 0) goto LAB_0041694b;
            uVar14 = uVar14 + iVar9;
          }
        }
        uVar11 = uVar3 - 1;
        if ((uVar3 <= DAT_004311d0) || (DAT_004311d0 == 0)) {
          iVar9 = (int)sVar4;
          sVar4 = sVar4 + -1;
          local_20 = (**(code **)(param_1 + 0x26))
                               (param_1,pbVar1,(int)*(short *)(param_1 + 10),iVar9,
                                (int)(short)DAT_004311d2);
          if ((short)local_20 != 0) break;
        }
        uVar3 = uVar11;
      } while (uVar11 != 0);
    }
LAB_00416a76:
    FUN_004110a0(iVar7);
  }
  return local_20;
}

/* 00416a90  FUN_00416a90  (analyzer) */
int __cdecl FUN_00416a90(byte *param_1,byte *param_2,uint param_3)

{
  byte bVar1;
  short sVar2;
  uint uVar3;
  byte *pbVar4;
  byte *pbVar5;
  byte *pbVar6;
  uint local_10;
  
  sVar2 = (short)param_3;
  pbVar4 = param_2;
  do {
    if (sVar2 < 0) {
      return -9;
    }
    bVar1 = *pbVar4;
    local_10._0_2_ = (ushort)bVar1;
    if (bVar1 == 0) {
      bVar1 = pbVar4[1];
      local_10 = (uint)bVar1;
      pbVar4 = pbVar4 + 2;
      if (bVar1 < 3) {
        if (bVar1 == 0) {
          return (int)pbVar4 - (int)param_2;
        }
        if (bVar1 == 1) {
          return -100;
        }
        local_10._0_2_ = (ushort)bVar1;
        if (bVar1 == 2) {
          return -9;
        }
      }
      else {
        param_3 = param_3 - local_10;
        if ((short)param_3 < 0) {
          local_10 = param_3;
        }
        pbVar5 = pbVar4 + (short)(ushort)local_10;
        pbVar6 = param_1;
        for (uVar3 = (uint)(int)(short)(ushort)local_10 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
          *(undefined4 *)pbVar6 = *(undefined4 *)pbVar4;
          pbVar4 = pbVar4 + 4;
          pbVar6 = pbVar6 + 4;
        }
        for (uVar3 = local_10 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
          *pbVar6 = *pbVar4;
          pbVar4 = pbVar4 + 1;
          pbVar6 = pbVar6 + 1;
        }
        pbVar4 = pbVar5;
        if (((uint)pbVar5 & 1) != 0) {
          pbVar4 = pbVar5 + 1;
        }
      }
    }
    else {
      param_3 = param_3 - bVar1;
      if ((short)param_3 < 0) {
        local_10._0_2_ = (ushort)bVar1 + (short)param_3;
      }
      FUN_00410a80(param_1,pbVar4[1],(int)(short)(ushort)local_10);
      pbVar4 = pbVar4 + 2;
    }
    param_1 = param_1 + (short)(ushort)local_10;
    sVar2 = (short)param_3;
  } while( true );
}

/* 00416b80  FUN_00416b80  (analyzer) */
int __cdecl FUN_00416b80(undefined2 *param_1,char *param_2,int param_3)

{
  int iVar1;
  short sVar2;
  undefined2 *puVar3;
  byte local_124 [264];
  undefined2 *local_1c;
  int local_18;
  ushort local_14;
  int local_10;
  
  sVar2 = (short)param_3;
  local_1c = param_1;
  while (0 < sVar2) {
    local_18 = (int)(short)param_3;
    if (0xfe < local_18) {
      local_18 = 0xff;
    }
    sVar2 = 0;
    FUN_00416d80(param_2,(short *)local_124,(short)local_18);
    local_10 = 0;
    while( true ) {
      local_14 = (ushort)local_124[(short)local_10];
      if (local_14 == 0) break;
      if (local_124[(short)local_10] == 1) {
        if (local_124[(short)local_10 + 1] == 1) {
          local_10 = local_10 + 2;
          sVar2 = sVar2 + 2;
        }
        else {
          iVar1 = FUN_00416d00((undefined4 *)param_2,(undefined1 *)param_1,(int)(short)(sVar2 + 1));
          local_10 = local_10 + 1;
          param_1 = (undefined2 *)((int)param_1 + (int)(short)iVar1);
          param_2 = param_2 + (short)(sVar2 + 1);
          sVar2 = 0;
        }
      }
      else {
        puVar3 = param_1;
        if (sVar2 != 0) {
          iVar1 = FUN_00416d00((undefined4 *)param_2,(undefined1 *)param_1,(int)sVar2);
          puVar3 = (undefined2 *)((int)param_1 + (int)(short)iVar1);
          param_2 = param_2 + sVar2;
          sVar2 = 0;
        }
        *(undefined1 *)puVar3 = (undefined1)local_14;
        param_1 = puVar3 + 1;
        local_10 = local_10 + 1;
        *(char *)((int)puVar3 + 1) = *param_2;
        param_2 = param_2 + (short)local_14;
      }
    }
    if (sVar2 != 0) {
      iVar1 = FUN_00416d00((undefined4 *)param_2,(undefined1 *)param_1,(int)sVar2);
      param_1 = (undefined2 *)((int)param_1 + (int)(short)iVar1);
      param_2 = param_2 + sVar2;
    }
    param_3 = param_3 - local_18;
    sVar2 = (short)param_3;
  }
  *param_1 = 0;
  return (int)param_1 + (2 - (int)local_1c);
}

/* 00416d00  FUN_00416d00  (analyzer) */
int FUN_00416d00(undefined4 *param_1,undefined1 *param_2,uint param_3)

{
  undefined1 uVar1;
  uint uVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  short sVar5;
  undefined4 *puVar6;
  
  sVar5 = (short)param_3;
  puVar4 = param_2;
  if (sVar5 < 3) {
    while (param_3 = param_3 - 1, (short)param_3 != -1) {
      *puVar4 = 1;
      uVar1 = *(undefined1 *)param_1;
      param_1 = (undefined4 *)((int)param_1 + 1);
      puVar4[1] = uVar1;
      puVar4 = puVar4 + 2;
    }
  }
  else {
    *param_2 = 0;
    param_2[1] = (char)param_3;
    puVar6 = (undefined4 *)(param_2 + 2);
    for (uVar2 = (uint)(int)sVar5 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
      *puVar6 = *param_1;
      param_1 = param_1 + 1;
      puVar6 = puVar6 + 1;
    }
    for (uVar2 = param_3 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
      *(undefined1 *)puVar6 = *(undefined1 *)param_1;
      param_1 = (undefined4 *)((int)param_1 + 1);
      puVar6 = (undefined4 *)((int)puVar6 + 1);
    }
    puVar3 = (undefined1 *)((int)(param_2 + 2) + (int)sVar5);
    puVar4 = puVar3;
    if ((param_3 & 1) != 0) {
      puVar4 = puVar3 + 1;
      *puVar3 = 0;
    }
  }
  return (int)puVar4 - (int)param_2;
}

/* 00416d80  FUN_00416d80  (analyzer) */
void __cdecl FUN_00416d80(char *param_1,short *param_2,short param_3)

{
  char cVar1;
  short sVar2;
  char *pcVar3;
  char cVar4;
  
  pcVar3 = param_1 + 1;
  sVar2 = 1;
  cVar4 = *param_1;
  while (param_3 = param_3 + -1, param_3 != 0) {
    cVar1 = *pcVar3;
    pcVar3 = pcVar3 + 1;
    if (cVar1 == cVar4) {
      sVar2 = sVar2 + 1;
    }
    else {
      *(char *)param_2 = (char)sVar2;
      param_2 = (short *)((int)param_2 + 1);
      sVar2 = 1;
      cVar4 = cVar1;
    }
  }
  *param_2 = sVar2;
  return;
}

/* 00416dc0  FUN_00416dc0  (analyzer) */
int __cdecl FUN_00416dc0(byte *param_1,byte *param_2,ushort param_3)

{
  byte *pbVar1;
  byte *pbVar2;
  byte bVar3;
  short sVar4;
  ushort uVar5;
  ushort uVar6;
  byte local_c [4];
  
  pbVar2 = param_2;
  do {
    while( true ) {
      while( true ) {
        if ((short)param_3 < 0) {
          return -9;
        }
        uVar6 = (ushort)*pbVar2;
        pbVar1 = pbVar2 + 1;
        if (uVar6 == 0) break;
        local_c[0] = (byte)((int)(uint)*pbVar1 >> 4);
        pbVar2 = pbVar2 + 2;
        param_3 = param_3 - uVar6;
        local_c[1] = *pbVar1 & 0xf;
        if ((short)param_3 < 0) {
          uVar6 = param_3;
        }
        sVar4 = 0;
        pbVar1 = param_1;
        if (0 < (short)uVar6) {
          do {
            bVar3 = (byte)sVar4;
            param_1 = pbVar1 + 1;
            sVar4 = sVar4 + 1;
            *pbVar1 = local_c[(short)(ushort)(bVar3 & 1)];
            pbVar1 = param_1;
          } while (sVar4 < (short)uVar6);
        }
      }
      bVar3 = *pbVar1;
      uVar6 = (ushort)bVar3;
      uVar5 = (ushort)bVar3;
      pbVar2 = pbVar2 + 2;
      if (uVar6 < 3) break;
      param_3 = param_3 - uVar6;
      if ((short)param_3 < 0) {
        uVar5 = uVar6 + param_3;
      }
      uVar6 = 0;
      pbVar1 = param_1;
      if (0 < (short)uVar5) {
        do {
          if ((uVar6 & 1) == 0) {
            bVar3 = *pbVar2;
            pbVar2 = pbVar2 + 1;
            bVar3 = (byte)((int)(uint)bVar3 >> 4);
          }
          else {
            bVar3 = pbVar2[-1] & 0xf;
          }
          param_1 = pbVar1 + 1;
          uVar6 = uVar6 + 1;
          *pbVar1 = bVar3;
          pbVar1 = param_1;
        } while ((short)uVar6 < (short)uVar5);
      }
      if (((uint)pbVar2 & 1) != 0) {
        pbVar2 = pbVar2 + 1;
      }
    }
    if (bVar3 == 0) {
      return (int)pbVar2 - (int)param_2;
    }
    if (bVar3 == 1) {
      return -100;
    }
  } while (bVar3 != 2);
  return -9;
}

/* 00416ec0  FUN_00416ec0  (analyzer) */
void __cdecl FUN_00416ec0(byte *param_1,byte *param_2,short param_3)

{
  ushort uVar1;
  byte bVar2;
  
  uVar1 = 0;
  if (0 < param_3) {
    do {
      if ((uVar1 & 1) == 0) {
        bVar2 = (byte)((int)(uint)*param_2 >> 4);
      }
      else {
        bVar2 = *param_2;
        param_2 = param_2 + 1;
        bVar2 = bVar2 & 0xf;
      }
      uVar1 = uVar1 + 1;
      *param_1 = bVar2;
      param_1 = param_1 + 1;
    } while ((short)uVar1 < param_3);
  }
  return;
}

/* 00416f00  FUN_00416f00  (analyzer) */
undefined4 __cdecl FUN_00416f00(int param_1,int param_2)

{
  if ((*(short *)(param_1 + 0x18) != *(short *)(param_2 + 0xe)) &&
     (*(short *)(param_1 + 0x18) != (short)(*(short *)(param_2 + 0xe) * 2))) {
    return 0xffffffe6;
  }
  if (((*(int *)(param_2 + 0x10) == 1) && (*(short *)(param_2 + 0xe) != 8)) ||
     ((*(int *)(param_2 + 0x10) == 2 && (*(short *)(param_2 + 0xe) != 4)))) {
    return 0xfffffff7;
  }
  return 0;
}

/* 00416f50  FUN_00416f50  (analyzer) */
undefined4 __cdecl FUN_00416f50(undefined4 param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined4 unaff_EDI;
  undefined4 auStack_34 [3];
  short local_26;
  
  uVar1 = FUN_00417610(param_1,auStack_34);
  if ((short)uVar1 == 0) {
    if (local_26 == 0x18) {
      uVar1 = 0;
    }
    else {
      DAT_004311c8 = FUN_00410100(param_1,&DAT_004300d8);
      FUN_00410550(DAT_004311c8,DAT_004311c0,0);
      iVar3 = (int)(short)(DAT_004311ce * ((DAT_004311cc != 0) + 3));
      puVar2 = (undefined4 *)FUN_00411060(iVar3);
      uVar1 = unaff_EDI;
      if (puVar2 != (undefined4 *)0x0) {
        FUN_004104f0(puVar2,1,iVar3,DAT_004311c8);
        uVar1 = FUN_00417030(puVar2,param_2,(int)DAT_004311ce);
        FUN_004110a0(puVar2);
      }
      FUN_00410160(DAT_004311c8);
    }
  }
  return uVar1;
}

/* 00417030  FUN_00417030  (analyzer) */
undefined4 __cdecl FUN_00417030(undefined4 *param_1,undefined4 *param_2,undefined4 param_3)

{
  int iVar1;
  short sVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  
  if (0x100 < (short)param_3) {
    param_3 = 0x100;
  }
  uVar4 = (short)param_3 * 3;
  FUN_00410a80(param_2,'\0',uVar4);
  if (DAT_004311cc == 0) {
    for (uVar3 = uVar4 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
      *param_2 = *param_1;
      param_1 = param_1 + 1;
      param_2 = param_2 + 1;
    }
    for (uVar4 = uVar4 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
      *(undefined1 *)param_2 = *(undefined1 *)param_1;
      param_1 = (undefined4 *)((int)param_1 + 1);
      param_2 = (undefined4 *)((int)param_2 + 1);
    }
  }
  else {
    sVar2 = 0;
    if (0 < (short)param_3) {
      do {
        iVar5 = (int)sVar2;
        iVar1 = iVar5 * 3;
        *(undefined1 *)((int)param_2 + iVar1 + 2) = *(undefined1 *)(iVar5 * 4 + 2 + (int)param_1);
        *(undefined1 *)((int)param_2 + iVar1 + 1) = *(undefined1 *)(iVar5 * 4 + 1 + (int)param_1);
        sVar2 = sVar2 + 1;
        *(undefined1 *)((int)param_2 + iVar1) = *(undefined1 *)(param_1 + iVar5);
      } while (sVar2 < (short)param_3);
    }
  }
  return param_3;
}

/* 004170d0  FUN_004170d0  (analyzer) */
undefined4 __cdecl FUN_004170d0(undefined4 param_1,int *param_2,short param_3)

{
  undefined4 uVar1;
  undefined4 local_48;
  uint local_44;
  uint local_40;
  undefined2 local_3c;
  undefined2 local_3a;
  uint local_38;
  int local_34;
  int local_28;
  int local_24;
  undefined2 local_20;
  int local_1e;
  int local_16;
  short local_10 [2];
  
  uVar1 = FUN_00413e10(param_2);
  if ((short)uVar1 == 0) {
    DAT_004311c8 = FUN_00410100(param_1,&DAT_004300dc);
    if (DAT_004311c8 == 0) {
      uVar1 = 0xfffffff6;
    }
    else {
      DAT_004311d2 = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
      DAT_004311d0 = ((short)param_2[4] - (short)param_2[3]) + 1;
      if ((param_3 == 0) || ((short)param_2[6] == 8)) {
        FUN_00410550(DAT_004311c8,0x36,0);
        uVar1 = FUN_004172b0((int)param_2,local_10);
        if (((short)uVar1 == 0) && (uVar1 = FUN_00417380((int)param_2,param_3), (short)uVar1 == 0))
        {
          FUN_00410a80(&local_20,'\0',0xe);
          FUN_00410a80(&local_48,'\0',0x28);
          local_44 = (uint)DAT_004311d2;
          local_48 = 0x28;
          local_40 = (uint)DAT_004311d0;
          local_3c = 1;
          local_3a = (undefined2)param_2[6];
          local_38 = (uint)(param_3 != 0);
          local_28 = (int)local_10[0];
          local_20 = 0x4d42;
          local_16 = local_28 * 4 + 0x36;
          local_24 = local_28;
          local_1e = FUN_00410570(DAT_004311c8);
          local_34 = local_1e - local_16;
          FUN_00410550(DAT_004311c8,0,0);
          FUN_00410520(&local_20,1,0xe,DAT_004311c8);
          FUN_00410520(&local_48,1,0x28,DAT_004311c8);
        }
      }
      else {
        uVar1 = 0xfffffff7;
      }
      FUN_00410160(DAT_004311c8);
      if ((short)uVar1 != 0) {
        FUN_00410180(param_1);
      }
    }
  }
  return uVar1;
}

/* 004172b0  FUN_004172b0  (analyzer) */
undefined4 __cdecl FUN_004172b0(int param_1,short *param_2)

{
  int iVar1;
  short sVar2;
  int iVar3;
  int iVar4;
  short sVar5;
  
  if (*(short *)(param_1 + 0x18) == 0x18) {
    sVar5 = 0;
  }
  else {
    sVar5 = (short)(1 << ((byte)*(short *)(param_1 + 0x18) & 0x1f));
  }
  if (*(short *)(param_1 + 0x1e) <= sVar5) {
    sVar5 = *(short *)(param_1 + 0x1e);
  }
  if (sVar5 != 0) {
    iVar3 = FUN_00411040((int)sVar5,4);
    if (iVar3 == 0) {
      return 0xfffffff2;
    }
    sVar2 = 0;
    if (0 < sVar5) {
      do {
        iVar4 = (int)sVar2;
        iVar1 = iVar4 * 3;
        *(undefined1 *)(iVar3 + 2 + iVar4 * 4) =
             *(undefined1 *)(*(int *)(param_1 + 0x1a) + 2 + iVar1);
        *(undefined1 *)(iVar3 + 1 + iVar4 * 4) =
             *(undefined1 *)(*(int *)(param_1 + 0x1a) + 1 + iVar1);
        sVar2 = sVar2 + 1;
        *(undefined1 *)(iVar3 + iVar4 * 4) = *(undefined1 *)(*(int *)(param_1 + 0x1a) + iVar1);
      } while (sVar2 < sVar5);
    }
    FUN_00410520(iVar3,1,sVar5 * 4,DAT_004311c8);
    FUN_004110a0(iVar3);
  }
  *param_2 = sVar5;
  return 0;
}

/* 00417380  FUN_00417380  (analyzer) */
undefined4 __cdecl FUN_00417380(int param_1,short param_2)

{
  byte *pbVar1;
  short sVar2;
  short sVar3;
  uint uVar4;
  byte *pbVar5;
  short sVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  byte *pbVar10;
  byte *pbVar11;
  undefined4 local_2c;
  int local_28;
  ushort local_14;
  uint local_10;
  
  sVar3 = DAT_004311d0;
  local_2c = 0;
  local_10 = 0;
  sVar6 = *(short *)(param_1 + 0x10);
  if (*(ushort *)(param_1 + 0x18) == 1) {
    uVar4 = (int)(DAT_004311d2 + 7) >> 3;
  }
  else {
    uVar4 = (uint)DAT_004311d2 * (int)(short)((int)(uint)*(ushort *)(param_1 + 0x18) >> 3);
  }
  local_14 = 0x2f70 - (short)uVar4;
  if (param_2 != 0) {
    local_14 = local_14 - DAT_004311d2;
  }
  iVar7 = (uint)DAT_004311d2 * (uint)*(ushort *)(param_1 + 0x18) + 0x1f;
  iVar8 = iVar7 >> 0x1f;
  local_28 = ((int)((iVar7 + iVar8 * -0x20) - (uint)(iVar8 << 4 < 0)) >> 5) * 4;
  sVar2 = (short)local_28;
  iVar7 = FUN_00411040(sVar2 * 2 + 0x2f78,1);
  if (iVar7 == 0) {
    local_2c = 0xfffffff2;
  }
  else {
    pbVar1 = (byte *)(iVar7 + 0x2f70);
    pbVar5 = (byte *)(iVar7 + sVar2 + 0x2f74);
    while( true ) {
      sVar3 = sVar3 + -1;
      if (sVar3 == -1) break;
      if (local_14 <= (ushort)local_10) {
        uVar9 = (uint)(short)(ushort)local_10;
        local_10 = FUN_00410520(iVar7,1,uVar9,DAT_004311c8);
        if (local_10 != uVar9) goto LAB_004175eb;
        local_10 = local_10 ^ uVar9;
      }
      iVar8 = (int)sVar6;
      sVar6 = sVar6 + -1;
      local_2c = (**(code **)(param_1 + 0x22))
                           (param_1,pbVar1,(int)*(short *)(param_1 + 10),iVar8,
                            (int)(short)DAT_004311d2);
      if ((short)local_2c != 0) goto LAB_004175f3;
      if (param_2 == 0) {
        if (*(short *)(param_1 + 0x18) == 1) {
          FUN_00414100(DAT_004311d2,(byte)*(undefined2 *)(param_1 + 10),(char *)pbVar1,pbVar5);
        }
        else {
          pbVar10 = pbVar1;
          pbVar11 = pbVar5;
          for (uVar9 = uVar4 >> 2 & 0x3fff; uVar9 != 0; uVar9 = uVar9 - 1) {
            *(undefined4 *)pbVar11 = *(undefined4 *)pbVar10;
            pbVar10 = pbVar10 + 4;
            pbVar11 = pbVar11 + 4;
          }
          for (uVar9 = uVar4 & 3; uVar9 != 0; uVar9 = uVar9 - 1) {
            *pbVar11 = *pbVar10;
            pbVar10 = pbVar10 + 1;
            pbVar11 = pbVar11 + 1;
          }
        }
        pbVar10 = pbVar5;
        pbVar11 = (byte *)((local_10 & 0xffff) + iVar7);
        for (uVar9 = (uint)(int)sVar2 >> 2; uVar9 != 0; uVar9 = uVar9 - 1) {
          *(undefined4 *)pbVar11 = *(undefined4 *)pbVar10;
          pbVar10 = pbVar10 + 4;
          pbVar11 = pbVar11 + 4;
        }
        for (iVar8 = 0; iVar8 != 0; iVar8 = iVar8 + -1) {
          *pbVar11 = *pbVar10;
          pbVar10 = pbVar10 + 1;
          pbVar11 = pbVar11 + 1;
        }
      }
      else {
        local_28 = FUN_00416b80((undefined2 *)((local_10 & 0xffff) + iVar7),(char *)pbVar1,
                                (int)sVar2);
      }
      local_10 = local_10 + local_28;
    }
    if (param_2 != 0) {
      uVar4 = local_10 & 0xffff;
      local_10._0_2_ = (ushort)local_10 + 2;
      *(undefined2 *)(uVar4 + iVar7) = 0x100;
    }
    iVar8 = FUN_00410520(iVar7,1,(int)(short)(ushort)local_10,DAT_004311c8);
    if (iVar8 != (short)(ushort)local_10) {
LAB_004175eb:
      local_2c = 0xfffffffd;
    }
LAB_004175f3:
    FUN_004110a0(iVar7);
  }
  return local_2c;
}

/* 00417610  FUN_00417610  (analyzer) */
undefined4 __cdecl FUN_00417610(undefined4 param_1,undefined4 *param_2)

{
  int iVar1;
  int iVar2;
  uint *puVar3;
  undefined4 *puVar4;
  uint local_48;
  ushort local_44;
  ushort local_42;
  undefined2 local_40;
  undefined2 uStack_3e;
  short local_20 [5];
  undefined4 local_16;
  undefined4 local_10;
  
  local_10 = 0;
  iVar1 = FUN_00410100(param_1,&DAT_004300d8);
  if (iVar1 == 0) {
    local_10 = 0xfffffffc;
  }
  else {
    FUN_004104f0(local_20,1,0xe,iVar1);
    if (local_20[0] == 0x4d42) {
      DAT_004311c4 = local_16;
      iVar2 = FUN_004104f0(&local_48,1,0x28,iVar1);
      if (iVar2 != 0x28) {
        local_10 = 0xffffffe5;
        FUN_00410160(iVar1);
        return local_10;
      }
      FUN_00410a80(param_2,'\0',0x28);
      if (local_48 < 0xd) {
        *param_2 = 0x28;
        param_2[1] = (uint)local_44;
        param_2[2] = (uint)local_42;
        *(undefined2 *)(param_2 + 3) = local_40;
        param_2[4] = 0;
        DAT_004311cc = 0;
        *(undefined2 *)((int)param_2 + 0xe) = uStack_3e;
      }
      else {
        DAT_004311cc = 1;
        puVar3 = &local_48;
        puVar4 = param_2;
        for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
          *puVar4 = *puVar3;
          puVar3 = puVar3 + 1;
          puVar4 = puVar4 + 1;
        }
        for (iVar2 = 0; iVar2 != 0; iVar2 = iVar2 + -1) {
          *(undefined1 *)puVar4 = *(undefined1 *)puVar3;
          puVar3 = (undefined4 *)((int)puVar3 + 1);
          puVar4 = (undefined4 *)((int)puVar4 + 1);
        }
      }
      if (param_2[8] == 0) {
        if (*(short *)((int)param_2 + 0xe) == 0x18) {
          iVar2 = 0;
        }
        else {
          iVar2 = 1 << ((byte)*(short *)((int)param_2 + 0xe) & 0x1f);
        }
        param_2[8] = iVar2;
      }
      if (param_2[9] == 0) {
        param_2[9] = param_2[8];
      }
      if (param_2[5] == 0) {
        param_2[5] = ((uint)*(ushort *)((int)param_2 + 0xe) * param_2[1] + 0x1f >> 5) * 4 *
                     param_2[2];
      }
      DAT_004311c0 = local_48 + 0xe;
      DAT_004311ce = *(undefined2 *)(param_2 + 8);
    }
    else {
      local_10 = 0xffffffe5;
    }
    FUN_00410160(iVar1);
  }
  return local_10;
}

/* 004177a0  FUN_004177a0  (analyzer) */
undefined4 __cdecl FUN_004177a0(undefined4 param_1,int *param_2)

{
  undefined2 uVar1;
  undefined4 uVar2;
  uint uVar3;
  ushort local_28;
  ushort uStack_26;
  ushort local_24;
  
  uVar2 = FUN_00413d20(param_2);
  if (((short)uVar2 == 0) && (uVar2 = FUN_00418190(param_1,&local_28), (short)uVar2 == 0)) {
    DAT_004311e0 = FUN_00410100(param_1,&DAT_004300f0);
    if (DAT_004311e0 == 0) {
      return 0xfffffffc;
    }
    DAT_004311ec = ((short)param_2[4] - (short)param_2[3]) + 1;
    if (local_24 < DAT_004311ec) {
      DAT_004311ec = local_24;
    }
    DAT_004311ee = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
    if (uStack_26 < DAT_004311ee) {
      DAT_004311ee = uStack_26;
    }
    uVar2 = FUN_00417c80((int)&local_28,(int)param_2);
    if ((short)uVar2 == 0) {
      FUN_00410550(DAT_004311e0,(int)DAT_004311e4,0);
      uVar2 = FUN_004178c0((int)param_2,(int)&local_28);
    }
    FUN_00410160(DAT_004311e0);
  }
  if ((short)uVar2 == 0) {
    if (*(int *)((int)param_2 + 0x1a) == 0) {
      uVar1 = 0;
    }
    else {
      uVar3 = FUN_00417d10(param_1,*(int *)((int)param_2 + 0x1a));
      uVar1 = (undefined2)uVar3;
    }
    *(undefined2 *)((int)param_2 + 0x1e) = uVar1;
    *(byte *)(param_2 + 8) = *(byte *)(param_2 + 8) & 0xfe;
    if (*(short *)((int)param_2 + 0x1e) == 0) {
      FUN_00413e40((int)param_2);
    }
  }
  return uVar2;
}

/* 004178c0  FUN_004178c0  (analyzer) */
undefined4 __cdecl FUN_004178c0(int param_1,int param_2)

{
  undefined4 *puVar1;
  ushort uVar2;
  bool bVar3;
  bool bVar4;
  ushort uVar5;
  short sVar6;
  short sVar7;
  short sVar8;
  uint uVar9;
  undefined4 *puVar10;
  code *pcVar11;
  short sVar12;
  int iVar13;
  int iVar14;
  uint uVar15;
  undefined4 *puVar16;
  ushort uVar17;
  uint uVar18;
  undefined4 *puVar19;
  undefined4 uStack_28;
  uint local_1c;
  
  uVar15 = 0;
  uVar18 = 0;
  local_1c = 0;
  bVar4 = 8 < *(short *)(param_2 + 8);
  iVar13 = *(short *)(param_2 + 0x10) + 7;
  iVar14 = iVar13 >> 0x1f;
  uVar9 = (uint)*(ushort *)(param_2 + 2) * 4 + 0x3f40;
  sVar12 = (short)((int)((iVar13 + iVar14 * -8) - (uint)(iVar14 << 2 < 0)) >> 3);
  if (bVar4) {
    uVar9 = uVar9 + (ushort)(sVar12 * *(short *)(param_2 + 2));
  }
  puVar10 = (undefined4 *)FUN_00411060(uVar9 & 0xffff);
  if (puVar10 == (undefined4 *)0x0) {
    uStack_28 = 0xfffffff2;
  }
  else {
    puVar1 = puVar10 + 0xfd0;
    uVar2 = *(ushort *)(param_2 + 2);
    if (sVar12 == 3) {
      pcVar11 = FUN_00417bd0;
    }
    else if (sVar12 == 2) {
      pcVar11 = FUN_00417b70;
    }
    else if (sVar12 == 1) {
      pcVar11 = FUN_00417c00;
    }
    else {
      pcVar11 = FUN_00417c30;
    }
    sVar7 = *(short *)(param_1 + 0xc) + DAT_004311ec + -1;
    sVar6 = -1;
    uVar5 = *(ushort *)(param_2 + 4);
    if ((*(ushort *)(param_2 + 0x14) & 2) != 0) {
      sVar7 = *(short *)(param_1 + 0xc);
      sVar6 = 1;
      uVar5 = DAT_004311ec;
    }
    while (uVar5 != 0) {
      if ((ushort)local_1c <= (ushort)uVar15) {
        uVar18 = uVar18 - (uVar15 & 0xffff);
        if ((int)uVar18 < 0) {
          uVar18 = 0;
        }
        else {
          uVar18 = uVar18 & 0xffff;
        }
        puVar16 = (undefined4 *)((uVar15 & 0xffff) + (int)puVar10);
        puVar19 = puVar10;
        for (uVar9 = uVar18 >> 2; uVar9 != 0; uVar9 = uVar9 - 1) {
          *puVar19 = *puVar16;
          puVar16 = puVar16 + 1;
          puVar19 = puVar19 + 1;
        }
        for (uVar9 = uVar18 & 3; uVar9 != 0; uVar9 = uVar9 - 1) {
          *(undefined1 *)puVar19 = *(undefined1 *)puVar16;
          puVar16 = (undefined4 *)((int)puVar16 + 1);
          puVar19 = (undefined4 *)((int)puVar19 + 1);
        }
        sVar8 = FUN_004104f0((undefined1 *)(uVar18 + (int)puVar10),1,0x3f40 - uVar18,DAT_004311e0);
        uVar17 = (short)uVar18 + sVar8;
        uVar18 = (uint)uVar17;
        if (uVar17 == 0) break;
        local_1c = (uint)uVar17 - (uint)*(ushort *)(param_2 + 2) * (int)sVar12;
        if ((int)local_1c < 1) {
          local_1c = uVar18;
        }
        uVar15 = 0;
      }
      if (bVar4) {
        iVar13 = FUN_00418340((byte *)(puVar10 + uVar2 + 0xfd0),
                              (byte *)((uVar15 & 0xffff) + (int)puVar10),*(short *)(param_2 + 2),
                              (int)sVar12);
        (*pcVar11)(puVar1,puVar10 + uVar2 + 0xfd0,(int)*(short *)(param_2 + 2));
      }
      else {
        iVar13 = (*pcVar11)(puVar1,(undefined1 *)((uVar15 & 0xffff) + (int)puVar10),
                            (int)*(short *)(param_2 + 2));
      }
      uVar15 = uVar15 + iVar13;
      uVar17 = uVar5 - 1;
      bVar3 = uVar5 <= DAT_004311ec;
      uVar5 = uVar17;
      if (bVar3) {
        uStack_28 = (**(code **)(param_1 + 0x26))
                              (param_1,puVar1,(int)*(short *)(param_1 + 10),(int)sVar7,
                               (int)DAT_004311ee);
        if ((short)uStack_28 != 0) break;
        sVar7 = sVar7 + sVar6;
      }
    }
    FUN_004110a0(puVar10);
  }
  return uStack_28;
}

/* 00417b70  FUN_00417b70  (analyzer) */
int __cdecl FUN_00417b70(char *param_1,ushort *param_2,short param_3)

{
  ushort uVar1;
  ushort *puVar2;
  byte local_c;
  
  puVar2 = param_2;
  while (0 < param_3) {
    uVar1 = *puVar2;
    *param_1 = (char)uVar1 << 3;
    local_c = (byte)((int)(uint)uVar1 >> 2) & 0xf8;
    param_1[1] = local_c;
    puVar2 = puVar2 + 1;
    param_1[2] = (byte)((int)(uint)uVar1 >> 7) & 0xf8;
    param_1 = param_1 + 3;
    param_3 = param_3 + -1;
  }
  return (int)puVar2 - (int)param_2;
}

/* 00417bd0  FUN_00417bd0  (code operand) */
int __cdecl FUN_00417bd0(undefined4 *param_1,undefined4 *param_2,int param_3)

{
  uint uVar1;
  uint uVar2;
  
  uVar2 = (short)param_3 * 3;
  for (uVar1 = uVar2 >> 2; uVar1 != 0; uVar1 = uVar1 - 1) {
    *param_1 = *param_2;
    param_2 = param_2 + 1;
    param_1 = param_1 + 1;
  }
  for (uVar2 = uVar2 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
    *(undefined1 *)param_1 = *(undefined1 *)param_2;
    param_2 = (undefined4 *)((int)param_2 + 1);
    param_1 = (undefined4 *)((int)param_1 + 1);
  }
  return param_3 * 3;
}

/* 00417c00  FUN_00417c00  (code operand) */
uint __cdecl FUN_00417c00(undefined4 *param_1,undefined4 *param_2,uint param_3)

{
  uint uVar1;
  
  for (uVar1 = (uint)(int)(short)param_3 >> 2; uVar1 != 0; uVar1 = uVar1 - 1) {
    *param_1 = *param_2;
    param_2 = param_2 + 1;
    param_1 = param_1 + 1;
  }
  for (uVar1 = param_3 & 3; uVar1 != 0; uVar1 = uVar1 - 1) {
    *(undefined1 *)param_1 = *(undefined1 *)param_2;
    param_2 = (undefined4 *)((int)param_2 + 1);
    param_1 = (undefined4 *)((int)param_1 + 1);
  }
  return param_3;
}

/* 00417c30  FUN_00417c30  (code operand) */
int __cdecl FUN_00417c30(undefined4 *param_1,undefined4 *param_2,short param_3)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
  puVar2 = param_2;
  while (0 < param_3) {
    puVar3 = puVar2;
    puVar4 = param_1;
    for (iVar1 = 0; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar4 = *puVar3;
      puVar3 = puVar3 + 1;
      puVar4 = puVar4 + 1;
    }
    for (iVar1 = 3; iVar1 != 0; iVar1 = iVar1 + -1) {
      *(undefined1 *)puVar4 = *(undefined1 *)puVar3;
      puVar3 = (undefined4 *)((int)puVar3 + 1);
      puVar4 = (undefined4 *)((int)puVar4 + 1);
    }
    param_1 = (undefined4 *)((int)param_1 + 3);
    puVar2 = puVar2 + 1;
    param_3 = param_3 + -1;
  }
  return (int)puVar2 - (int)param_2;
}

/* 00417c80  FUN_00417c80  (analyzer) */
undefined4 __cdecl FUN_00417c80(int param_1,int param_2)

{
  short sVar1;
  ushort uVar2;
  
  uVar2 = *(ushort *)(param_1 + 8) & 7;
  if (uVar2 == 2) {
    if (*(short *)(param_2 + 0x18) != 0x18) {
      return 0xffffffe6;
    }
  }
  else if (*(short *)(param_2 + 0x18) != 8) {
    return 0xffffffe6;
  }
  if (((((uVar2 == 0) || (3 < uVar2)) || (*(short *)(param_1 + 0x16) != 0)) ||
      (((sVar1 = *(short *)(param_1 + 0x10), sVar1 != 8 && (sVar1 != 0x10)) &&
       ((sVar1 != 0x18 && (sVar1 != 0x20)))))) ||
     ((0xfcf < *(ushort *)(param_1 + 2) || (0x7fff < *(ushort *)(param_1 + 4))))) {
    return 0xffffffe7;
  }
  return 0;
}

/* 00417d10  FUN_00417d10  (analyzer) */
uint __cdecl FUN_00417d10(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined4 uVar2;
  undefined2 extraout_var;
  int iVar3;
  int iVar4;
  ushort auStack_28 [3];
  short local_22;
  byte local_20;
  
  uVar1 = FUN_00418190(param_1,auStack_28);
  if ((short)uVar1 == 0) {
    if (((local_20 & 7) == 1) && (local_22 != 0)) {
      if (0x100 < DAT_004311e6) {
        DAT_004311e6 = 0x100;
      }
      uVar2 = FUN_00410100(param_1,&DAT_004300f0);
      FUN_00410550(uVar2,(int)DAT_004311ea,0);
      iVar3 = DAT_004311e8 + 7 >> 0x1f;
      iVar4 = (int)(short)((short)((int)((DAT_004311e8 + 7 + iVar3 * -8) - (uint)(iVar3 << 2 < 0))
                                  >> 3) * DAT_004311e6);
      iVar3 = FUN_00411060(iVar4);
      if (iVar3 != 0) {
        FUN_004104f0(iVar3,1,iVar4,uVar2);
        FUN_00417e00(param_2,iVar3);
        FUN_004110a0(iVar3);
      }
      FUN_00410160(uVar2);
      uVar1 = CONCAT22(extraout_var,DAT_004311e6);
    }
    else {
      uVar1 = 0;
    }
  }
  return uVar1;
}

/* 00417e00  FUN_00417e00  (analyzer) */
void FUN_00417e00(undefined4 param_1,undefined4 param_2)

{
  code *pcVar1;
  
  FUN_00410a80(param_1,'\0',DAT_004311e6 * 3);
  if (DAT_004311e8 == 0x18) {
    pcVar1 = FUN_00417bd0;
  }
  else if (DAT_004311e8 == 0x20) {
    pcVar1 = FUN_00417c30;
  }
  else {
    pcVar1 = FUN_00417b70;
  }
  (*pcVar1)(param_1,param_2,(int)DAT_004311e6);
  return;
}

/* 00417e70  FUN_00417e70  (analyzer) */
undefined4 __cdecl FUN_00417e70(undefined4 param_1,int *param_2,short param_3)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_00413d20(param_2);
  if ((short)uVar1 == 0) {
    if ((short)param_2[6] != 0x18) {
      return 0xffffffe6;
    }
    DAT_004311e0 = FUN_00410100(param_1,&DAT_004300f4);
    if (DAT_004311e0 == 0) {
      return 0xfffffff6;
    }
    DAT_004311ee = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
    DAT_004311ec = ((short)param_2[4] - (short)param_2[3]) + 1;
    FUN_00417f60(DAT_004311ec,DAT_004311ee,param_3);
    uVar1 = FUN_00417ff0((int)param_2,param_3);
    if ((short)uVar1 == 0) {
      iVar2 = FUN_00410520(&DAT_004301f4,1,0x1a,DAT_004311e0);
      if (iVar2 != 0x1a) {
        uVar1 = 0xfffffffd;
      }
    }
    FUN_00410160(DAT_004311e0);
    if ((short)uVar1 != 0) {
      FUN_00410180(param_1);
    }
  }
  return uVar1;
}

/* 00417f60  FUN_00417f60  (analyzer) */
void __cdecl FUN_00417f60(undefined2 param_1,undefined2 param_2,short param_3)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  undefined1 local_48 [2];
  undefined1 local_46;
  undefined2 local_3c;
  undefined2 local_3a;
  undefined1 local_38;
  char local_36 [46];
  
  FUN_00410a80(local_48,'\0',0x40);
  local_48[0] = 0x2e;
  if (param_3 == 0) {
    local_46 = 2;
  }
  else {
    local_46 = 10;
  }
  local_38 = 0x18;
  local_3c = param_2;
  pcVar3 = local_36;
  local_3a = param_1;
  pcVar2 = PTR_s_Victor_Image_00430210;
  do {
    cVar1 = *pcVar2;
    *pcVar3 = cVar1;
    if (cVar1 == '\0') break;
    cVar1 = pcVar2[1];
    pcVar2 = pcVar2 + 2;
    pcVar3[1] = cVar1;
    pcVar3 = pcVar3 + 2;
  } while (cVar1 != '\0');
  FUN_00410520(local_48,1,0x40,DAT_004311e0);
  return;
}

/* 00417ff0  FUN_00417ff0  (analyzer) */
undefined4 __cdecl FUN_00417ff0(int param_1,short param_2)

{
  byte *pbVar1;
  int iVar2;
  int iVar3;
  short sVar4;
  uint uVar5;
  uint uVar6;
  byte *pbVar7;
  byte *pbVar8;
  undefined4 local_20;
  uint local_18;
  ushort local_14;
  int local_10;
  
  local_14 = DAT_004311ee * -3 + 0x3f40;
  local_10 = (uint)DAT_004311ee * 3;
  local_18 = 0;
  iVar2 = FUN_00411060((uint)DAT_004311ee * 3 + 0x3f40);
  if (iVar2 == 0) {
    local_20 = 0xfffffff2;
  }
  else {
    pbVar1 = (byte *)(iVar2 + 0x3f40);
    sVar4 = *(short *)(param_1 + 0x10);
    while( true ) {
      DAT_004311ec = DAT_004311ec + -1;
      if (DAT_004311ec == -1) break;
      if (local_14 <= (ushort)local_18) {
        iVar3 = FUN_00410520(iVar2,1,(int)(short)(ushort)local_18,DAT_004311e0);
        if (iVar3 != (short)(ushort)local_18) goto LAB_00418167;
        local_18 = 0;
      }
      iVar3 = (int)sVar4;
      sVar4 = sVar4 + -1;
      local_20 = (**(code **)(param_1 + 0x22))
                           (param_1,pbVar1,(int)*(short *)(param_1 + 10),iVar3,
                            (int)(short)DAT_004311ee);
      if ((short)local_20 != 0) goto LAB_0041816f;
      if (param_2 == 0) {
        uVar6 = (uint)DAT_004311ee;
        pbVar7 = pbVar1;
        pbVar8 = (byte *)((local_18 & 0xffff) + iVar2);
        for (uVar5 = uVar6 * 3 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
          *(undefined4 *)pbVar8 = *(undefined4 *)pbVar7;
          pbVar7 = pbVar7 + 4;
          pbVar8 = pbVar8 + 4;
        }
        for (uVar6 = uVar6 * 3 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
          *pbVar8 = *pbVar7;
          pbVar7 = pbVar7 + 1;
          pbVar8 = pbVar8 + 1;
        }
      }
      else {
        local_10 = FUN_00418450((byte *)((local_18 & 0xffff) + iVar2),pbVar1,DAT_004311ee,3);
      }
      local_18 = local_18 + local_10;
    }
    iVar3 = FUN_00410520(iVar2,1,(int)(short)(ushort)local_18,DAT_004311e0);
    if (iVar3 != (short)(ushort)local_18) {
LAB_00418167:
      local_20 = 0xfffffffd;
    }
LAB_0041816f:
    FUN_004110a0(iVar2);
  }
  return local_20;
}

/* 00418190  FUN_00418190  (analyzer) */
undefined4 __cdecl FUN_00418190(undefined4 param_1,ushort *param_2)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  ushort uVar4;
  byte *pbVar5;
  char *pcVar6;
  bool bVar7;
  bool bVar8;
  byte local_30 [20];
  byte local_1c;
  byte local_1b;
  byte local_1a;
  short local_17;
  byte bStack_15;
  undefined1 uStack_14;
  undefined1 uStack_13;
  ushort local_12;
  ushort uStack_10;
  ushort local_e;
  byte bStack_c;
  byte bStack_b;
  
  pcVar6 = s_iTRUEVISION_XFILE_004300f7;
  iVar1 = FUN_00410100(param_1,&DAT_004300f0);
  if (iVar1 == 0) {
    uVar2 = 0xfffffffc;
  }
  else {
    FUN_00410a80(param_2,'\0',0x1a);
    FUN_004104f0(&local_1c,1,0x12,iVar1);
    FUN_00410550(iVar1,0xffffffee,2);
    FUN_004104f0(local_30,1,0x12,iVar1);
    FUN_00410160(iVar1);
    if ((local_1a == 0) || (0xb < local_1a)) {
      iVar3 = 0x10;
      bVar7 = false;
      iVar1 = 0;
      bVar8 = true;
      pbVar5 = local_30;
      do {
        pcVar6 = pcVar6 + 1;
        if (iVar3 == 0) break;
        iVar3 = iVar3 + -1;
        bVar7 = *pbVar5 < (byte)*pcVar6;
        bVar8 = *pbVar5 == *pcVar6;
        pbVar5 = pbVar5 + 1;
      } while (bVar8);
      if (!bVar8) {
        iVar1 = (1 - (uint)bVar7) - (uint)(bVar7 != 0);
      }
      if (iVar1 != 0) {
        return 0xffffffe7;
      }
    }
    *param_2 = (ushort)local_1c;
    param_2[3] = (ushort)local_1b;
    param_2[4] = (ushort)local_1a;
    DAT_004311e6 = local_17;
    DAT_004311e8 = (ushort)bStack_15;
    param_2[5] = DAT_004311e8;
    param_2[6] = CONCAT11(uStack_13,uStack_14);
    param_2[7] = local_12;
    param_2[1] = uStack_10;
    param_2[2] = local_e;
    param_2[8] = (ushort)bStack_c;
    param_2[9] = (ushort)(bStack_b & 0xf);
    param_2[10] = (ushort)((int)(uint)bStack_b >> 4);
    param_2[0xb] = (ushort)(bStack_b & 0xc0);
    if (bStack_c == 8) {
      uVar4 = 8;
    }
    else {
      uVar4 = 0x18;
    }
    param_2[0xc] = uVar4;
    DAT_004311ea = *param_2 + 0x12;
    DAT_004311e4 = DAT_004311ea;
    if (param_2[3] != 0) {
      iVar1 = (short)DAT_004311e8 + 7 >> 0x1f;
      DAT_004311e4 = DAT_004311ea +
                     (short)((int)(((short)DAT_004311e8 + 7 + iVar1 * -8) - (uint)(iVar1 << 2 < 0))
                            >> 3) * DAT_004311e6;
    }
    if (param_2[3] == 0) {
      DAT_004311ea = 0;
    }
    uVar2 = 0;
  }
  return uVar2;
}

/* 00418340  FUN_00418340  (analyzer) */
int __cdecl FUN_00418340(byte *param_1,byte *param_2,short param_3,uint param_4)

{
  byte bVar1;
  uint uVar2;
  byte *pbVar3;
  uint uVar4;
  short sVar5;
  byte *pbVar6;
  short sVar7;
  byte *pbVar8;
  ushort local_14;
  
  pbVar3 = param_2;
joined_r0x00418358:
  while( true ) {
    if (param_3 < 1) {
      return (int)pbVar3 - (int)param_2;
    }
    bVar1 = *pbVar3;
    sVar5 = (bVar1 & 0x7f) + 1;
    pbVar3 = pbVar3 + 1;
    param_3 = param_3 - sVar5;
    if (param_3 < 0) {
      sVar5 = sVar5 + param_3;
      local_14 = 0xffffU - param_3 | bVar1 & 0x80;
    }
    if ((bVar1 & 0x80) == 0) goto LAB_004183f6;
    sVar7 = 0;
    if (0 < sVar5) {
      do {
        pbVar6 = pbVar3;
        pbVar8 = param_1;
        for (uVar2 = (uint)(int)(short)param_4 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
          *(undefined4 *)pbVar8 = *(undefined4 *)pbVar6;
          pbVar6 = pbVar6 + 4;
          pbVar8 = pbVar8 + 4;
        }
        for (uVar2 = param_4 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
          *pbVar8 = *pbVar6;
          pbVar6 = pbVar6 + 1;
          pbVar8 = pbVar8 + 1;
        }
        sVar7 = sVar7 + 1;
        param_1 = param_1 + (short)param_4;
      } while (sVar7 < sVar5);
    }
    if (param_3 < 0) break;
    pbVar3 = pbVar3 + (short)param_4;
  }
  goto LAB_00418425;
LAB_004183f6:
  uVar4 = (uint)(short)(sVar5 * (short)param_4);
  pbVar6 = pbVar3;
  pbVar8 = param_1;
  for (uVar2 = uVar4 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
    *(undefined4 *)pbVar8 = *(undefined4 *)pbVar6;
    pbVar6 = pbVar6 + 4;
    pbVar8 = pbVar8 + 4;
  }
  for (uVar2 = (byte)(sVar5 * (short)param_4) & 0xffffff03; uVar2 != 0; uVar2 = uVar2 - 1) {
    *pbVar8 = *pbVar6;
    pbVar6 = pbVar6 + 1;
    pbVar8 = pbVar8 + 1;
  }
  param_1 = param_1 + uVar4;
  pbVar3 = pbVar3 + uVar4;
  if (param_3 < 0) {
LAB_00418425:
    pbVar3 = pbVar3 + -1;
    *pbVar3 = (byte)local_14;
  }
  goto joined_r0x00418358;
}

/* 00418450  FUN_00418450  (analyzer) */
int __cdecl FUN_00418450(byte *param_1,byte *param_2,short param_3,uint param_4)

{
  byte bVar1;
  byte bVar2;
  ushort uVar3;
  uint uVar4;
  short sVar5;
  uint uVar6;
  short sVar7;
  short sVar8;
  byte *pbVar9;
  byte *pbVar10;
  byte local_a0 [132];
  uint local_1c;
  byte *local_18;
  int local_14;
  undefined4 local_10;
  
  local_18 = param_1;
  for (; param_3 != 0; param_3 = param_3 - (short)local_14) {
    local_14 = (int)param_3;
    if (0x7f < local_14) {
      local_14 = 0x80;
    }
    FUN_004186a0(param_2,(short *)local_a0,(short)local_14,(short)param_4);
    sVar5 = 0;
    sVar7 = 0;
    while( true ) {
      sVar8 = (short)param_4 * sVar5;
      bVar1 = local_a0[sVar7];
      uVar3 = (ushort)bVar1;
      local_10 = CONCAT22(local_10._2_2_,uVar3);
      bVar2 = (char)sVar5 - 1;
      if (uVar3 == 0) break;
      if (uVar3 == 1) {
        if (local_a0[sVar7 + 1] == 1) {
          sVar5 = sVar5 + 2;
          sVar7 = sVar7 + 2;
        }
        else if ((local_a0[sVar7 + 1] == 2) && (local_a0[sVar7 + 2] == 1)) {
          sVar5 = sVar5 + 3;
          sVar7 = sVar7 + 2;
        }
        else {
          *param_1 = (char)(sVar5 + 1) - 1;
          sVar5 = (sVar5 + 1) * (short)param_4;
          uVar6 = (uint)sVar5;
          pbVar9 = param_2;
          pbVar10 = param_1 + 1;
          for (uVar4 = uVar6 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
            *(undefined4 *)pbVar10 = *(undefined4 *)pbVar9;
            pbVar9 = pbVar9 + 4;
            pbVar10 = pbVar10 + 4;
          }
          for (uVar4 = (byte)sVar5 & 0xffffff03; uVar4 != 0; uVar4 = uVar4 - 1) {
            *pbVar10 = *pbVar9;
            pbVar9 = pbVar9 + 1;
            pbVar10 = pbVar10 + 1;
          }
          sVar7 = sVar7 + 1;
          param_1 = param_1 + 1 + uVar6;
          param_2 = param_2 + uVar6;
          sVar5 = 0;
        }
      }
      else {
        if (sVar5 != 0) {
          *param_1 = bVar2;
          uVar6 = (uint)sVar8;
          pbVar9 = param_2;
          pbVar10 = param_1 + 1;
          for (uVar4 = uVar6 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
            *(undefined4 *)pbVar10 = *(undefined4 *)pbVar9;
            pbVar9 = pbVar9 + 4;
            pbVar10 = pbVar10 + 4;
          }
          for (uVar4 = (byte)sVar8 & 0xffffff03; uVar4 != 0; uVar4 = uVar4 - 1) {
            *pbVar10 = *pbVar9;
            pbVar9 = pbVar9 + 1;
            pbVar10 = pbVar10 + 1;
          }
          param_1 = param_1 + 1 + uVar6;
          param_2 = param_2 + uVar6;
          sVar5 = 0;
        }
        *param_1 = bVar1 + 0x7f;
        local_1c = (uint)(short)param_4;
        pbVar9 = param_2;
        pbVar10 = param_1 + 1;
        for (uVar4 = local_1c >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
          *(undefined4 *)pbVar10 = *(undefined4 *)pbVar9;
          pbVar9 = pbVar9 + 4;
          pbVar10 = pbVar10 + 4;
        }
        for (uVar4 = param_4 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
          *pbVar10 = *pbVar9;
          pbVar9 = pbVar9 + 1;
          pbVar10 = pbVar10 + 1;
        }
        param_1 = param_1 + 1 + local_1c;
        sVar7 = sVar7 + 1;
        param_2 = param_2 + (int)(short)param_4 * (int)(short)uVar3;
      }
    }
    if (sVar5 != 0) {
      *param_1 = bVar2;
      uVar6 = (uint)sVar8;
      pbVar9 = param_2;
      pbVar10 = param_1 + 1;
      for (uVar4 = uVar6 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
        *(undefined4 *)pbVar10 = *(undefined4 *)pbVar9;
        pbVar9 = pbVar9 + 4;
        pbVar10 = pbVar10 + 4;
      }
      for (uVar4 = (byte)sVar8 & 0xffffff03; uVar4 != 0; uVar4 = uVar4 - 1) {
        *pbVar10 = *pbVar9;
        pbVar9 = pbVar9 + 1;
        pbVar10 = pbVar10 + 1;
      }
      param_1 = param_1 + 1 + uVar6;
      param_2 = param_2 + uVar6;
    }
  }
  return (int)param_1 - (int)local_18;
}

/* 004186a0  FUN_004186a0  (analyzer) */
void __cdecl FUN_004186a0(byte *param_1,short *param_2,short param_3,short param_4)

{
  int iVar1;
  int iVar2;
  short sVar3;
  byte *pbVar4;
  byte *pbVar5;
  byte *pbVar6;
  byte *pbVar7;
  bool bVar8;
  bool bVar9;
  byte *local_10;
  
  sVar3 = 1;
  local_10 = param_1;
  pbVar5 = param_1 + param_4;
  do {
    pbVar4 = pbVar5;
    param_3 = param_3 + -1;
    if (param_3 == 0) {
      *param_2 = sVar3;
      return;
    }
    iVar2 = (int)param_4;
    pbVar5 = pbVar4 + iVar2;
    bVar8 = false;
    iVar1 = 0;
    bVar9 = true;
    pbVar6 = pbVar4;
    pbVar7 = local_10;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar8 = *pbVar6 < *pbVar7;
      bVar9 = *pbVar6 == *pbVar7;
      pbVar6 = pbVar6 + 1;
      pbVar7 = pbVar7 + 1;
    } while (bVar9);
    if (!bVar9) {
      iVar1 = (1 - (uint)bVar8) - (uint)(bVar8 != 0);
    }
    if (iVar1 == 0) {
      sVar3 = sVar3 + 1;
    }
    else {
      *(char *)param_2 = (char)sVar3;
      sVar3 = 1;
      param_2 = (short *)((int)param_2 + 1);
      local_10 = pbVar4;
    }
  } while( true );
}

/* 00418710  FUN_00418710  (analyzer) */
undefined4 __cdecl FUN_00418710(undefined4 param_1,int *param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  ushort local_28;
  ushort uStack_26;
  ushort local_24;
  short sStack_22;
  int local_14;
  int local_10;
  
  uVar1 = FUN_00413d20(param_2);
  if ((short)uVar1 == 0) {
    uVar1 = FUN_0041a250(param_1,&local_28);
    if ((short)uVar1 != 0) {
      return uVar1;
    }
    DAT_0043131c = FUN_00410100(param_1,&DAT_00430114);
    if (DAT_0043131c == 0) {
      return 0xfffffffc;
    }
    iVar2 = CONCAT22((short)((uint)DAT_0043131c >> 0x10),(short)param_2[4] - (short)param_2[3]) + 1;
    local_14 = iVar2;
    if (local_24 < (ushort)iVar2) {
      local_14 = CONCAT22(sStack_22,local_24);
    }
    local_10 = CONCAT22((short)((uint)iVar2 >> 0x10),
                        *(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
    if (uStack_26 < (ushort)local_10) {
      local_10 = CONCAT22(local_24,uStack_26);
    }
    if (sStack_22 == 1) {
      DAT_00431314 = 2;
    }
    else {
      DAT_00431314 = 0;
    }
    FUN_0041b540();
    uVar1 = FUN_00419020();
    if ((short)uVar1 == 0) {
      uVar1 = FUN_00419130();
      if ((short)uVar1 == 0) {
        uVar1 = FUN_0041b1d0((int)&local_28);
        if (((short)uVar1 == 0) &&
           (uVar1 = FUN_00418e70((int)param_2,(short *)&local_28), (short)uVar1 == 0)) {
          FUN_00410550(DAT_0043131c,DAT_00431310,0);
          uVar1 = FUN_00418870(extraout_ECX,extraout_EDX,(ushort)local_14,(ushort)local_10,
                               (int)&local_28,(int)param_2);
        }
      }
    }
    FUN_0041b560();
    FUN_00410160(DAT_0043131c);
    if ((DAT_00431314 == 2) && ((short)uVar1 == 0)) {
      FUN_00413e40((int)param_2);
      *(byte *)(param_2 + 8) = *(byte *)(param_2 + 8) | 1;
    }
  }
  return uVar1;
}

/* 00418870  FUN_00418870  (analyzer) */
undefined4 __fastcall
FUN_00418870(undefined4 param_1,undefined4 param_2,ushort param_3,ushort param_4,int param_5,
            int param_6)

{
  undefined4 uVar1;
  ushort uVar2;
  ushort uVar3;
  uint uVar4;
  ushort uVar5;
  undefined4 uVar6;
  int iVar7;
  uint uVar8;
  undefined1 in_stack_ffffffe4;
  uint local_18;
  
  uVar1 = FUN_00420aa6(param_1,param_2,in_stack_ffffffe4);
  uVar6 = 0;
  DAT_004313ae = (short)uVar1;
  if (DAT_004313ae == 0) {
    uVar8 = (uint)DAT_00431326;
    uVar2 = 0;
    if (param_3 != 0) {
      do {
        local_18 = (uint)DAT_00431324;
        uVar3 = 0;
        if (*(short *)(param_5 + 2) != 0) {
          do {
            if (DAT_004313a2 != 0) {
              if (DAT_004313a4 == 0) {
                FUN_00419220(param_5);
              }
              DAT_004313a4 = DAT_004313a4 + -1;
            }
            uVar5 = 0;
            if (DAT_00431322 != 0) {
              do {
                iVar7 = ((byte)(&DAT_00431388)[uVar5] - 1) * 0x18;
                FUN_0041bf80((int)(&DAT_00431200 + iVar7),(short *)DAT_00431392);
                FUN_0041be20(*(short **)(&DAT_00431206 + iVar7),(short *)DAT_00431392);
                uVar4 = (uint)uVar5;
                uVar5 = uVar5 + 1;
                FUN_0041b9e0((&DAT_00431360)[uVar4],DAT_00431392);
              } while (uVar5 < DAT_00431322);
            }
            FUN_00418be0();
            FUN_0041c100(&DAT_004311f0,&DAT_00431320);
            if ((uint)param_4 < (uint)DAT_00431324 + (uint)uVar3) {
              if (param_4 < uVar3) {
                local_18 = 0;
              }
              else {
                local_18 = (uint)param_4 - (uint)uVar3;
              }
            }
            if ((uint)param_3 < (uint)uVar2 + (uint)DAT_00431326) {
              if (param_3 < uVar2) {
                uVar8 = 0;
              }
              else {
                uVar8 = (uint)param_3 - (uint)uVar2;
              }
            }
            uVar6 = (*DAT_0043139e)(uVar8 & 0xffff,local_18 & 0xffff,
                                    uVar2 + *(short *)(param_6 + 0xc),
                                    uVar3 + *(short *)(param_6 + 10),param_6);
            if ((short)uVar6 != 0) goto LAB_00418a4b;
            uVar3 = uVar3 + DAT_00431324;
          } while (uVar3 < *(ushort *)(param_5 + 2));
        }
        uVar2 = uVar2 + DAT_00431326;
      } while (uVar2 < param_3);
    }
  }
  else {
    uVar6 = 0xffffffd5;
  }
LAB_00418a4b:
  return uVar6;
}

/* 00418a60  FUN_00418a60  (code operand) */
undefined4 FUN_00418a60(short param_1,ushort param_2,short param_3,short param_4,int param_5)

{
  ushort uVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  uint uVar5;
  ushort uVar6;
  undefined4 uVar7;
  int iVar8;
  int local_14;
  int local_10;
  
  uVar1 = param_2;
  iVar8 = DAT_00431328;
  _param_2 = (uint)param_2;
  local_14 = DAT_0043132c;
  uVar7 = 0;
  local_10 = DAT_00431330;
  if (uVar1 == 0) {
    uVar7 = 0;
  }
  else {
    puVar2 = (undefined1 *)FUN_00411060(_param_2 * 3 & 0xffff);
    if (puVar2 == (undefined1 *)0x0) {
      return 0xfffffff2;
    }
    while (param_1 = param_1 + -1, param_1 != -1) {
      uVar6 = 0;
      puVar3 = puVar2;
      if (uVar1 != 0) {
        do {
          uVar5 = (uint)uVar6;
          *puVar3 = *(undefined1 *)(local_10 + uVar5);
          puVar3[1] = *(undefined1 *)(local_14 + uVar5);
          uVar6 = uVar6 + 1;
          puVar3[2] = *(undefined1 *)(uVar5 + iVar8);
          puVar3 = puVar3 + 3;
        } while (uVar6 < uVar1);
      }
      iVar4 = (int)param_3;
      param_3 = param_3 + 1;
      uVar7 = (**(code **)(param_5 + 0x26))(param_5,puVar2,(int)param_4,iVar4,(int)(short)uVar1);
      if ((short)uVar7 != 0) break;
      uVar5 = (uint)DAT_00431324;
      iVar8 = iVar8 + uVar5;
      local_14 = local_14 + uVar5;
      local_10 = local_10 + uVar5;
    }
    FUN_004110a0(puVar2);
  }
  return uVar7;
}

/* 00418b70  FUN_00418b70  (code operand) */
undefined4 FUN_00418b70(short param_1,short param_2,short param_3,short param_4,int param_5)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = 0;
  if (param_2 == 0) {
    uVar2 = 0;
  }
  else {
    iVar3 = DAT_00431328;
    while (param_1 = param_1 + -1, param_1 != -1) {
      iVar1 = (int)param_3;
      param_3 = param_3 + 1;
      uVar2 = (**(code **)(param_5 + 0x26))(param_5,iVar3,(int)param_4,iVar1,(int)param_2);
      if ((short)uVar2 != 0) break;
      iVar3 = iVar3 + (uint)DAT_00431324;
    }
  }
  return uVar2;
}

/* 00418be0  FUN_00418be0  (analyzer) */
void FUN_00418be0(void)

{
  byte bVar1;
  byte bVar2;
  ushort uVar4;
  ushort uVar3;
  int iVar5;
  ushort uVar6;
  uint uVar7;
  ushort uVar8;
  ushort uVar9;
  char *pcVar10;
  ushort uVar11;
  char *pcVar12;
  char *pcVar13;
  char *local_30;
  uint local_18;
  uint local_14;
  short local_10;
  
  bVar2 = 0xff;
  uVar11 = 0;
  if (DAT_00431322 != 0) {
    do {
      uVar7 = (uint)uVar11;
      local_30 = *(char **)(&DAT_00431338 + uVar7 * 4);
      bVar1 = (&DAT_00431388)[uVar7];
      pcVar10 = (char *)(&DAT_00431360)[uVar7];
      if (bVar1 != bVar2) {
        iVar5 = (bVar1 - 1) * 0x18;
        local_18 = (uint)DAT_00431396 / (uint)*(ushort *)(&DAT_00431200 + iVar5);
        local_14 = (uint)DAT_00431398 / (uint)*(ushort *)(&DAT_00431202 + iVar5);
        bVar2 = bVar1;
        if ((DAT_00431396 == *(ushort *)(&DAT_00431200 + iVar5)) &&
           (*(ushort *)(&DAT_00431202 + iVar5) == DAT_00431398)) {
          local_10 = 1;
        }
        else {
          local_10 = 0;
        }
      }
      if (local_10 == 0) {
        uVar4 = (ushort)local_14;
        uVar3 = uVar4 * DAT_00431324;
        for (uVar9 = 0; uVar9 < 8; uVar9 = uVar9 + 1) {
          pcVar13 = local_30;
          for (uVar6 = 0; uVar6 < 8; uVar6 = uVar6 + 1) {
            uVar8 = 0;
            pcVar12 = pcVar13;
            if (uVar4 != 0) {
              do {
                FUN_00410a80(pcVar12,*pcVar10,local_18 & 0xffff);
                uVar8 = uVar8 + 1;
                pcVar12 = pcVar12 + DAT_00431324;
              } while (uVar8 < uVar4);
            }
            pcVar10 = pcVar10 + 1;
            pcVar13 = pcVar13 + (local_18 & 0xffff);
          }
          local_30 = local_30 + uVar3;
        }
      }
      else {
        for (uVar9 = 0; uVar9 < 8; uVar9 = uVar9 + 1) {
          pcVar13 = pcVar10;
          pcVar12 = local_30;
          for (iVar5 = 2; iVar5 != 0; iVar5 = iVar5 + -1) {
            *(undefined4 *)pcVar12 = *(undefined4 *)pcVar13;
            pcVar13 = pcVar13 + 4;
            pcVar12 = pcVar12 + 4;
          }
          for (iVar5 = 0; iVar5 != 0; iVar5 = iVar5 + -1) {
            *pcVar12 = *pcVar13;
            pcVar13 = pcVar13 + 1;
            pcVar12 = pcVar12 + 1;
          }
          local_30 = local_30 + DAT_00431324;
          pcVar10 = pcVar10 + 8;
        }
      }
      uVar11 = uVar11 + 1;
    } while (uVar11 < DAT_00431322);
  }
  return;
}

/* 00418db0  FUN_00418db0  (analyzer) */
uint FUN_00418db0(short param_1)

{
  uint uVar1;
  ushort uVar2;
  
  do {
    if (DAT_004313b0 <= DAT_004313b4) {
      FUN_0041b5b0();
    }
    uVar1 = (uint)DAT_004313b4;
    uVar2 = DAT_004313b4 + 1;
    if ((*(byte *)(DAT_00431318 + uVar1) == 0xff) && (*(char *)(DAT_00431318 + (uint)uVar2) == '\0')
       ) {
      uVar2 = DAT_004313b4 + 2;
    }
    DAT_004313b4 = uVar2;
    DAT_004313a8 = DAT_004313a8 << 8 | (int)(short)(ushort)*(byte *)(DAT_00431318 + uVar1);
    DAT_004313ac = DAT_004313ac + 8;
  } while (DAT_004313ac < 0x19);
  DAT_004313ac = DAT_004313ac - param_1;
  return (1 << ((byte)param_1 & 0x1f)) - 1U &
         (int)(short)(DAT_004313a8 >> ((byte)DAT_004313ac & 0x1f));
}

/* 00418e70  FUN_00418e70  (analyzer) */
undefined4 __cdecl FUN_00418e70(int param_1,short *param_2)

{
  undefined4 uVar1;
  int iVar2;
  ushort uVar3;
  
  if ((*param_2 == 0) || (*param_2 == 1)) {
    if ((0xfcf < (ushort)param_2[1]) || ((0x7fff < (ushort)param_2[2] || (param_2[2] == 0)))) {
      return 0xffffffff;
    }
    if ((param_2[3] != 1) && (param_2[3] != 3)) {
      DAT_004313ae = 0xff9f;
      return 0xffffffd5;
    }
    if (param_2[4] != 8) {
      DAT_004313ae = 0xffa8;
      return 0xffffffd5;
    }
    if (10 < DAT_00431322) {
      DAT_004313ae = 0xffa1;
      return 0xffffffd5;
    }
    uVar3 = 0;
    if (param_2[3] != 0) {
      do {
        iVar2 = (uint)uVar3 * 0x18;
        if (((((((*(ushort *)(&DAT_00431200 + iVar2) == 0) ||
                (4 < *(ushort *)(&DAT_00431200 + iVar2))) ||
               (*(ushort *)(&DAT_00431202 + iVar2) == 0)) ||
              ((4 < *(ushort *)(&DAT_00431202 + iVar2) || (3 < *(ushort *)(&DAT_00431204 + iVar2))))
              ) || ((*(int *)(&DAT_00431206 + iVar2) == 0 ||
                    ((3 < *(ushort *)(&DAT_0043120a + iVar2) ||
                     (*(int *)(&DAT_0043120c + iVar2) == 0)))))) ||
            (3 < *(ushort *)(&DAT_00431210 + iVar2))) || (*(int *)(&DAT_00431212 + iVar2) == 0)) {
          DAT_004313ae = 0xffa2;
          return 0xffffffd5;
        }
        uVar3 = uVar3 + 1;
      } while (uVar3 < (ushort)param_2[3]);
    }
    if (*(short *)(param_1 + 0x18) == 8) {
      if (DAT_00431314 != 2) {
        return 0xffffffe6;
      }
    }
    else if (DAT_00431314 != 0) {
      return 0xffffffe6;
    }
    uVar1 = 0;
  }
  else {
    DAT_004313ae = 0xff9e;
    uVar1 = 0xffffffd5;
  }
  return uVar1;
}

/* 00419020  FUN_00419020  (analyzer) */
undefined4 FUN_00419020(void)

{
  ushort *puVar1;
  uint uVar2;
  ushort uVar3;
  ushort uVar4;
  
  uVar3 = 0;
  while ((uVar3 < 4 && (*(int *)((int)&DAT_00431264 + (uint)uVar3 * 10) != 0))) {
    uVar3 = uVar3 + 1;
  }
  if (uVar3 != 0) {
    puVar1 = (ushort *)FUN_00411040((uint)uVar3 << 6,2);
    if (puVar1 == (ushort *)0x0) {
      return 0xfffffff2;
    }
    uVar4 = 0;
    if (uVar3 != 0) {
      do {
        uVar2 = (uint)uVar4;
        uVar4 = uVar4 + 1;
        FUN_00419090(puVar1,(undefined4 *)((int)&DAT_00431260 + uVar2 * 10));
        puVar1 = puVar1 + 0x40;
      } while (uVar4 < uVar3);
    }
  }
  return 0;
}

/* 00419090  FUN_00419090  (analyzer) */
void FUN_00419090(ushort *param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  ushort *puVar2;
  ushort uVar3;
  ushort *puVar4;
  ushort *puVar5;
  short sVar6;
  ushort local_94 [68];
  
  uVar1 = DAT_0043131c;
  *param_2 = param_1;
  FUN_00410550(uVar1,param_2[1],0);
  FUN_004104f0(local_94,1,0x80,DAT_0043131c);
  puVar2 = local_94;
  puVar5 = local_94;
  for (sVar6 = 0; sVar6 < 0x40; sVar6 = sVar6 + 1) {
    if (*(short *)(param_2 + 2) == 0) {
      puVar4 = (ushort *)((int)puVar5 + 1);
      uVar3 = (ushort)(byte)*puVar5;
    }
    else {
      uVar3 = *puVar2;
      puVar2 = puVar2 + 1;
      uVar3 = uVar3 >> 8 | uVar3 << 8;
      puVar4 = puVar5;
    }
    *param_1 = uVar3;
    puVar5 = puVar4;
    param_1 = param_1 + 1;
  }
  return;
}

/* 00419130  FUN_00419130  (analyzer) */
undefined4 FUN_00419130(void)

{
  ushort uVar1;
  int iVar2;
  uint uVar3;
  ushort uVar4;
  ushort uVar5;
  
  DAT_004313a8 = 0;
  DAT_004313ac = 0;
  uVar1 = 0;
  uVar5 = 0;
  for (uVar4 = 0; uVar4 < 4; uVar4 = uVar4 + 1) {
    if (*(int *)(&DAT_004312b4 + (uint)uVar4 * 10) != 0) {
      uVar5 = uVar5 + 1;
    }
    if (*(int *)(&DAT_0043128c + (uint)uVar4 * 10) != 0) {
      uVar1 = uVar1 + 1;
    }
  }
  uVar4 = (uVar5 + uVar1) * 0x49e;
  if (uVar4 != 0) {
    iVar2 = FUN_00411040((uint)uVar4,1);
    if (iVar2 == 0) {
      return 0xfffffff2;
    }
    uVar4 = 0;
    if (uVar5 != 0) {
      do {
        uVar3 = (uint)uVar4;
        uVar4 = uVar4 + 1;
        FUN_004192a0(iVar2,(int *)((int)&DAT_004312b0 + uVar3 * 10));
        iVar2 = iVar2 + 0x49e;
      } while (uVar4 < uVar5);
    }
    uVar5 = 0;
    if (uVar1 != 0) {
      do {
        uVar3 = (uint)uVar5;
        uVar5 = uVar5 + 1;
        FUN_004192a0(iVar2,(int *)(&DAT_00431288 + uVar3 * 10));
        iVar2 = iVar2 + 0x49e;
      } while (uVar5 < uVar1);
    }
  }
  return 0;
}

/* 00419220  FUN_00419220  (analyzer) */
void FUN_00419220(int param_1)

{
  short sVar1;
  uint uVar2;
  
  DAT_004313ac = DAT_004313ac & 0xf8;
  do {
    do {
      uVar2 = FUN_00418db0(8);
    } while ((short)uVar2 != 0xff);
    do {
      uVar2 = FUN_00418db0(8);
    } while ((short)uVar2 == 0xff);
  } while ((short)uVar2 == 0);
  sVar1 = 0;
  if (0 < *(short *)(param_1 + 6)) {
    do {
      (&DAT_00431216)[sVar1 * 0xc] = 0;
      sVar1 = sVar1 + 1;
    } while (sVar1 < *(short *)(param_1 + 6));
  }
  DAT_004313a4 = DAT_004313a2;
  return;
}

/* 004192a0  FUN_004192a0  (analyzer) */
void FUN_004192a0(int param_1,int *param_2)

{
  undefined4 uVar1;
  undefined4 local_148 [4];
  undefined4 local_138 [76];
  
  uVar1 = DAT_0043131c;
  *param_2 = param_1;
  FUN_00410550(uVar1,param_2[1],0);
  FUN_004104f0(local_148,1,0x140,DAT_0043131c);
  FUN_0041a970(1,*param_2,(short)param_2[2],local_138,local_148);
  return;
}

/* 00419310  FUN_00419310  (analyzer) */
undefined4 __cdecl FUN_00419310(undefined4 param_1,int *param_2,short param_3)

{
  ushort uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  ushort local_18;
  ushort local_10;
  
  local_18 = 3;
  DAT_00431314 = 0;
  if ((short)param_2[6] == 8) {
    if ((*(ushort *)(param_2 + 8) & 1) == 0) {
      DAT_00431314 = 1;
    }
    else {
      local_18 = 1;
      DAT_00431314 = 2;
    }
  }
  uVar2 = FUN_00413d20(param_2);
  if ((short)uVar2 == 0) {
    DAT_0043131c = FUN_00410100(param_1,&DAT_00430118);
    if (DAT_0043131c == 0) {
      return 0xfffffff6;
    }
    FUN_0041b540();
    uVar1 = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
    local_10 = ((short)param_2[4] - (short)param_2[3]) + 1;
    uVar2 = FUN_0041a130(param_3);
    if (((((short)uVar2 == 0) && (uVar2 = FUN_0041ab60(), (short)uVar2 == 0)) &&
        (uVar2 = FUN_0041b0e0(local_18), (short)uVar2 == 0)) &&
       (((uVar2 = FUN_0041ac20(uVar1,local_10), (short)uVar2 == 0 &&
         (uVar2 = FUN_00419480(extraout_ECX,extraout_EDX,local_10,uVar1,(int)param_2),
         (short)uVar2 == 0)) && (iVar3 = FUN_00410520(&DAT_00430434,1,2,DAT_0043131c), iVar3 != 2)))
       ) {
      uVar2 = 0xfffffffd;
    }
    FUN_0041b560();
    FUN_00410160(DAT_0043131c);
    if ((short)uVar2 != 0) {
      FUN_00410180(param_1);
    }
  }
  return uVar2;
}

/* 00419480  FUN_00419480  (analyzer) */
undefined4 __fastcall
FUN_00419480(undefined4 param_1,undefined4 param_2,ushort param_3,ushort param_4,int param_5)

{
  ushort uVar1;
  bool bVar2;
  undefined4 uVar3;
  ushort uVar4;
  ushort uVar5;
  int iVar6;
  undefined4 in_stack_ffffffd8;
  uint local_20;
  uint local_10;
  
  uVar3 = FUN_00420aa6(param_1,param_2,(char)in_stack_ffffffd8);
  DAT_004313ae = (short)uVar3;
  if (DAT_004313ae == 0) {
    uVar5 = 0;
    uVar1 = DAT_00431326;
    if (param_3 != 0) {
      do {
        local_20 = (uint)DAT_00431324;
        bVar2 = false;
        local_10 = 0;
        if (param_4 != 0) {
          do {
            if ((uint)param_4 < DAT_00431324 + local_10) {
              local_20 = param_4 - local_10;
              bVar2 = true;
            }
            if ((uint)param_3 < (uint)DAT_00431326 + (uint)uVar5) {
              bVar2 = true;
              uVar1 = param_3 - uVar5;
            }
            in_stack_ffffffd8 =
                 (*DAT_0043139a)(uVar1,local_20 & 0xffff,uVar5 + *(short *)(param_5 + 0xc),
                                 local_10 + *(ushort *)(param_5 + 10) & 0xffff,param_5);
            if ((short)in_stack_ffffffd8 != 0) goto LAB_0041968a;
            if (bVar2) {
              FUN_00419b30(uVar1,(ushort)local_20);
            }
            FUN_00419d60();
            FUN_00419900();
            uVar4 = 0;
            if (DAT_00431322 != 0) {
              do {
                FUN_0041b660((void *)(&DAT_00431360)[uVar4],(short *)DAT_00431392,
                             (void *)(&DAT_00431360)[uVar4]);
                iVar6 = ((byte)(&DAT_00431388)[uVar4] - 1) * 0x18;
                FUN_0041bda0(*(short **)(&DAT_00431206 + iVar6),(undefined4 *)DAT_00431392);
                uVar4 = uVar4 + 1;
                FUN_00419fb0((int)(&DAT_00431200 + iVar6),DAT_00431392);
              } while (uVar4 < DAT_00431322);
            }
            uVar4 = (short)local_10 + DAT_00431324;
            local_10 = (uint)uVar4;
          } while (uVar4 < param_4);
        }
        uVar5 = uVar5 + DAT_00431326;
      } while (uVar5 < param_3);
    }
    FUN_00419ec0(7,0x7f);
    iVar6 = FUN_00410520(DAT_00431318,1,(int)DAT_004313b4,DAT_0043131c);
    if (iVar6 != DAT_004313b4) {
      in_stack_ffffffd8 = 0xfffffffd;
    }
  }
  else {
    in_stack_ffffffd8 = 0xfffffffd;
  }
LAB_0041968a:
  return in_stack_ffffffd8;
}

/* 004196a0  FUN_004196a0  (code operand) */
undefined4 FUN_004196a0(short param_1,ushort param_2,short param_3,short param_4,int param_5)

{
  ushort uVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  uint uVar6;
  ushort uVar7;
  int iVar8;
  int iVar9;
  int local_18;
  undefined4 uStack_10;
  
  uVar1 = param_2;
  iVar9 = DAT_00431330;
  iVar8 = DAT_0043132c;
  _param_2 = (uint)param_2;
  local_18 = DAT_00431328;
  puVar2 = (undefined1 *)FUN_00411060(_param_2 * 3 & 0xffff);
  if (puVar2 == (undefined1 *)0x0) {
    uStack_10 = 0xfffffff2;
  }
  else {
    while (param_1 = param_1 + -1, param_1 != -1) {
      iVar3 = (int)param_3;
      param_3 = param_3 + 1;
      uStack_10 = (**(code **)(param_5 + 0x22))(param_5,puVar2,(int)param_4,iVar3,(int)(short)uVar1)
      ;
      if ((short)uStack_10 != 0) break;
      uVar7 = 0;
      puVar5 = puVar2;
      if (uVar1 != 0) {
        do {
          uVar6 = (uint)uVar7;
          *(undefined1 *)(iVar9 + uVar6) = *puVar5;
          uVar7 = uVar7 + 1;
          puVar4 = puVar5 + 2;
          *(undefined1 *)(uVar6 + iVar8) = puVar5[1];
          puVar5 = puVar5 + 3;
          *(undefined1 *)(local_18 + uVar6) = *puVar4;
        } while (uVar7 < uVar1);
      }
      uVar6 = (uint)DAT_00431324;
      local_18 = local_18 + uVar6;
      iVar8 = iVar8 + uVar6;
      iVar9 = iVar9 + uVar6;
    }
    FUN_004110a0(puVar2);
  }
  return uStack_10;
}

/* 004197a0  FUN_004197a0  (code operand) */
undefined4 FUN_004197a0(short param_1,ushort param_2,short param_3,short param_4,int param_5)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  ushort uVar4;
  undefined1 *puVar5;
  int iVar6;
  int iVar7;
  int local_14;
  undefined4 uStack_10;
  
  iVar6 = DAT_00431330;
  iVar7 = DAT_00431328;
  local_14 = DAT_0043132c;
  iVar1 = FUN_00411060((uint)param_2);
  if (iVar1 == 0) {
    uStack_10 = 0xfffffff2;
  }
  else {
    while (param_1 = param_1 + -1, param_1 != -1) {
      iVar2 = (int)param_3;
      param_3 = param_3 + 1;
      uStack_10 = (**(code **)(param_5 + 0x22))
                            (param_5,iVar1,(int)param_4,iVar2,(int)(short)param_2);
      if ((short)uStack_10 != 0) break;
      uVar4 = 0;
      if (param_2 != 0) {
        do {
          uVar3 = (uint)uVar4;
          puVar5 = (undefined1 *)((uint)*(byte *)(iVar1 + uVar3) * 3 + *(int *)(param_5 + 0x1a));
          *(undefined1 *)(iVar7 + uVar3) = puVar5[2];
          *(undefined1 *)(local_14 + uVar3) = puVar5[1];
          uVar4 = uVar4 + 1;
          *(undefined1 *)(uVar3 + iVar6) = *puVar5;
        } while (uVar4 < param_2);
      }
      uVar3 = (uint)DAT_00431324;
      iVar7 = iVar7 + uVar3;
      local_14 = local_14 + uVar3;
      iVar6 = iVar6 + uVar3;
    }
    FUN_004110a0(iVar1);
  }
  return uStack_10;
}

/* 00419900  FUN_00419900  (analyzer) */
void FUN_00419900(void)

{
  byte bVar1;
  byte bVar2;
  ushort uVar4;
  ushort uVar3;
  ushort uVar5;
  int iVar6;
  ushort uVar7;
  ushort uVar8;
  undefined4 *puVar9;
  uint uVar10;
  uint uVar11;
  undefined4 *puVar12;
  ushort uVar13;
  ushort uVar14;
  undefined4 *puVar15;
  undefined4 *local_3c;
  undefined4 *local_38;
  uint local_24;
  uint local_1c;
  uint local_18;
  short local_14;
  uint local_10;
  
  bVar2 = 0xff;
  uVar14 = 0;
  if (DAT_00431322 != 0) {
    do {
      uVar10 = (uint)uVar14;
      local_38 = *(undefined4 **)(&DAT_00431338 + uVar10 * 4);
      bVar1 = (&DAT_00431388)[uVar10];
      puVar12 = (undefined4 *)(&DAT_00431360)[uVar10];
      if (bVar1 != bVar2) {
        iVar6 = (bVar1 - 1) * 0x18;
        local_18 = (uint)DAT_00431396 / (uint)*(ushort *)(&DAT_00431200 + iVar6);
        local_1c = (uint)DAT_00431398 / (uint)*(ushort *)(&DAT_00431202 + iVar6);
        local_24 = local_18 * local_1c;
        local_10 = (local_24 & 0xffff) / 2;
        bVar2 = bVar1;
        if ((DAT_00431396 == *(ushort *)(&DAT_00431200 + iVar6)) &&
           (DAT_00431398 == *(ushort *)(&DAT_00431202 + iVar6))) {
          local_14 = 1;
        }
        else {
          local_14 = 0;
        }
      }
      if (local_14 == 0) {
        uVar4 = (ushort)local_1c;
        uVar3 = uVar4 * DAT_00431324;
        for (uVar8 = 0; uVar8 < 8; uVar8 = uVar8 + 1) {
          local_3c = local_38;
          for (uVar7 = 0; uVar7 < 8; uVar7 = uVar7 + 1) {
            uVar10 = 0;
            uVar13 = 0;
            puVar9 = local_3c;
            if (uVar4 != 0) {
              do {
                uVar5 = 0;
                if ((ushort)local_18 != 0) {
                  do {
                    uVar11 = (uint)uVar5;
                    uVar5 = uVar5 + 1;
                    uVar10 = uVar10 + *(byte *)((int)puVar9 + uVar11);
                  } while (uVar5 < (ushort)local_18);
                }
                uVar13 = uVar13 + 1;
                puVar9 = (undefined4 *)((int)puVar9 + (uint)DAT_00431324);
              } while (uVar13 < uVar4);
            }
            *(char *)puVar12 =
                 (char)(((uVar10 & 0xffff) + (local_10 & 0xffff)) / (local_24 & 0xffff));
            local_3c = (undefined4 *)((int)local_3c + (local_18 & 0xffff));
            puVar12 = (undefined4 *)((int)puVar12 + 1);
          }
          local_38 = (undefined4 *)((int)local_38 + (uint)uVar3);
        }
      }
      else {
        for (uVar8 = 0; uVar8 < 8; uVar8 = uVar8 + 1) {
          puVar9 = local_38;
          puVar15 = puVar12;
          for (iVar6 = 2; iVar6 != 0; iVar6 = iVar6 + -1) {
            *puVar15 = *puVar9;
            puVar9 = puVar9 + 1;
            puVar15 = puVar15 + 1;
          }
          for (iVar6 = 0; iVar6 != 0; iVar6 = iVar6 + -1) {
            *(undefined1 *)puVar15 = *(undefined1 *)puVar9;
            puVar9 = (undefined4 *)((int)puVar9 + 1);
            puVar15 = (undefined4 *)((int)puVar15 + 1);
          }
          local_38 = (undefined4 *)((int)local_38 + (uint)DAT_00431324);
          puVar12 = puVar12 + 2;
        }
      }
      uVar14 = uVar14 + 1;
    } while (uVar14 < DAT_00431322);
  }
  return;
}

/* 00419b30  FUN_00419b30  (analyzer) */
void FUN_00419b30(ushort param_1,ushort param_2)

{
  int iVar1;
  ushort uVar2;
  ushort uVar3;
  uint uVar4;
  undefined4 *puVar5;
  ushort uVar6;
  undefined4 *puVar7;
  int iVar8;
  undefined4 *puVar9;
  undefined4 *puVar10;
  
  uVar3 = 0;
  if (DAT_00431320 != 0) {
    do {
      if ((param_2 != 0) && (param_2 < DAT_00431324)) {
        iVar8 = (&DAT_00431328)[uVar3];
        uVar6 = 0;
        if (param_1 != 0) {
          do {
            iVar1 = iVar8 + (uint)param_2;
            uVar6 = uVar6 + 1;
            FUN_00410a80(iVar1,*(char *)(iVar1 + -1),(uint)DAT_00431324 - (uint)param_2);
            iVar8 = iVar8 + (uint)DAT_00431324;
          } while (uVar6 < param_1);
        }
      }
      if ((param_1 != 0) && (param_1 < DAT_00431326)) {
        puVar7 = (undefined4 *)((&DAT_00431328)[uVar3] + (param_1 - 1) * (uint)DAT_00431324);
        puVar5 = (undefined4 *)((uint)DAT_00431324 + (int)puVar7);
        uVar6 = param_1;
        if (param_1 < DAT_00431326) {
          do {
            uVar2 = DAT_00431324;
            puVar9 = puVar7;
            puVar10 = puVar5;
            for (uVar4 = (uint)(DAT_00431324 >> 2); uVar4 != 0; uVar4 = uVar4 - 1) {
              *puVar10 = *puVar9;
              puVar9 = puVar9 + 1;
              puVar10 = puVar10 + 1;
            }
            for (uVar4 = (byte)uVar2 & 0xffffff03; uVar4 != 0; uVar4 = uVar4 - 1) {
              *(undefined1 *)puVar10 = *(undefined1 *)puVar9;
              puVar9 = (undefined4 *)((int)puVar9 + 1);
              puVar10 = (undefined4 *)((int)puVar10 + 1);
            }
            uVar6 = uVar6 + 1;
            puVar5 = (undefined4 *)((int)puVar5 + (uint)DAT_00431324);
          } while (uVar6 < DAT_00431326);
        }
      }
      uVar3 = uVar3 + 1;
    } while (uVar3 < DAT_00431320);
  }
  return;
}

/* 00419c50  FUN_00419c50  (analyzer) */
undefined4 FUN_00419c50(void)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  short sVar6;
  short sVar7;
  
  iVar2 = FUN_00411040(0xc00,1);
  if (iVar2 == 0) {
    uVar3 = 0xfffffff2;
  }
  else {
    DAT_004311f4 = iVar2 + 0x200;
    sVar7 = -0xff;
    DAT_004311f8 = iVar2 + 0x400;
    DAT_004311fc = iVar2 + 0x800;
    DAT_004311f0 = iVar2;
    for (sVar6 = 0; iVar2 = (int)sVar6, iVar2 < 0x100; sVar6 = sVar6 + 1) {
      iVar5 = (int)sVar7;
      iVar1 = (iVar5 * 0x59ba) / 2 + 0x2000;
      iVar4 = iVar1 >> 0x1f;
      *(short *)(DAT_004311f0 + iVar2 * 2) =
           (short)((int)((iVar1 + iVar4 * -0x4000) - (uint)(iVar4 << 0xd < 0)) >> 0xe);
      iVar1 = (iVar5 * 0x7168) / 2 + 0x2000;
      iVar4 = iVar1 >> 0x1f;
      *(short *)(DAT_004311f4 + iVar2 * 2) =
           (short)((int)((iVar1 + iVar4 * -0x4000) - (uint)(iVar4 << 0xd < 0)) >> 0xe);
      *(int *)(DAT_004311fc + iVar2 * 4) = -((iVar5 * 0x1606) / 2);
      sVar7 = sVar7 + 2;
      *(int *)(DAT_004311f8 + iVar2 * 4) = 0x2000 - (iVar5 * 0x2db4) / 2;
    }
    uVar3 = 0;
  }
  return uVar3;
}

/* 00419d60  FUN_00419d60  (analyzer) */
void FUN_00419d60(void)

{
  short sVar1;
  short sVar2;
  uint uVar3;
  byte *pbVar4;
  uint uVar5;
  uint uVar6;
  byte *pbVar7;
  byte *pbVar8;
  byte *local_30;
  byte *local_2c;
  byte *local_20;
  byte local_18;
  byte local_14;
  
  if (2 < DAT_00431320) {
    sVar1 = DAT_00431324 * DAT_00431326;
    local_30 = DAT_00431328;
    local_20 = DAT_0043132c;
    local_2c = DAT_00431330;
    sVar2 = 0;
    pbVar4 = DAT_0043132c;
    pbVar7 = DAT_00431328;
    pbVar8 = DAT_00431330;
    if (0 < sVar1) {
      do {
        uVar6 = (uint)*local_30;
        uVar5 = (uint)*local_20;
        uVar3 = (uint)*local_2c;
        local_20 = local_20 + 1;
        local_14 = (byte)((int)(uVar6 * 0x1323 + uVar5 * 0x2591 + uVar3 * 0x74c + 0x2000) >> 0xe);
        local_30 = local_30 + 1;
        *pbVar7 = local_14;
        local_18 = (byte)((int)(uVar3 * 0x2000 + uVar5 * -0x1533 + uVar6 * -0xacd + 0x200000) >> 0xe
                         );
        *pbVar4 = local_18;
        *pbVar8 = (byte)((int)(uVar6 * 0x2000 + uVar5 * -0x1acc + uVar3 * -0x534 + 0x200000) >> 0xe)
        ;
        local_2c = local_2c + 1;
        sVar2 = sVar2 + 1;
        pbVar4 = pbVar4 + 1;
        pbVar7 = pbVar7 + 1;
        pbVar8 = pbVar8 + 1;
      } while (sVar2 < sVar1);
    }
  }
  return;
}

/* 00419ec0  FUN_00419ec0  (analyzer) */
void FUN_00419ec0(short param_1,ushort param_2)

{
  ushort uVar1;
  int iVar2;
  char cVar3;
  undefined4 unaff_EBP;
  uint uVar4;
  short sVar5;
  
  if (param_1 != 0) {
    sVar5 = param_1 + DAT_004313ac;
    uVar4 = ((1 << ((byte)param_1 & 0x1f)) - 1U & (uint)param_2) << (0x20U - (char)sVar5 & 0x1f) |
            DAT_004313a8;
    for (; 7 < sVar5; sVar5 = sVar5 + -8) {
      if (0x1f8f < DAT_004313b4) {
        iVar2 = FUN_00410520(DAT_00431318,1,(int)(short)DAT_004313b4,DAT_0043131c);
        if (iVar2 != (short)DAT_004313b4) {
          FUN_00411270(0xfffffffd,unaff_EBP);
          return;
        }
        DAT_004313b4 = 0;
      }
      iVar2 = DAT_00431318;
      cVar3 = (char)(uVar4 >> 0x18);
      *(char *)((uint)DAT_004313b4 + DAT_00431318) = cVar3;
      uVar1 = DAT_004313b4 + 1;
      if (cVar3 == -1) {
        *(undefined1 *)((uint)(ushort)(DAT_004313b4 + 1) + iVar2) = 0;
        uVar1 = DAT_004313b4 + 2;
      }
      DAT_004313b4 = uVar1;
      uVar4 = uVar4 << 8;
    }
    DAT_004313a8 = uVar4;
    DAT_004313ac = sVar5;
  }
  return;
}

/* 00419fb0  FUN_00419fb0  (analyzer) */
void FUN_00419fb0(int param_1,ushort *param_2)

{
  short sVar1;
  int iVar2;
  int iVar3;
  ushort uVar4;
  uint uVar5;
  ushort uVar6;
  ushort uVar7;
  ushort uVar8;
  char local_10;
  
  uVar8 = *param_2;
  iVar2 = *(int *)(param_1 + 0xc);
  iVar3 = *(int *)(param_1 + 0x12);
  *param_2 = uVar8 - *(short *)(param_1 + 0x16);
  *(ushort *)(param_1 + 0x16) = uVar8;
  uVar8 = *param_2;
  uVar4 = uVar8;
  if ((short)uVar8 < 0) {
    uVar4 = -uVar8;
    uVar8 = uVar8 - 1;
  }
  uVar6 = 0;
  for (; uVar4 != 0; uVar4 = (short)uVar4 >> 1) {
    uVar6 = uVar6 + 1;
  }
  FUN_00419ec0((short)*(char *)(iVar2 + 0x312 + (uint)uVar6),
               *(ushort *)(iVar2 + 0x112 + (uint)uVar6 * 2));
  local_10 = (char)uVar6;
  FUN_00419ec0((short)local_10,uVar8);
  uVar4 = 0;
  for (uVar8 = 1; uVar8 < 0x40; uVar8 = uVar8 + 1) {
    uVar6 = param_2[uVar8];
    if (uVar6 == 0) {
      uVar4 = uVar4 + 1;
    }
    else {
      for (; 0xf < uVar4; uVar4 = uVar4 - 0x10) {
        FUN_00419ec0((short)*(char *)(iVar3 + 0x402),*(ushort *)(iVar3 + 0x2f2));
      }
      uVar7 = uVar6;
      if ((short)uVar6 < 0) {
        uVar7 = uVar6 - 1;
        uVar6 = -uVar6;
      }
      sVar1 = 1;
      while (uVar6 = (short)uVar6 >> 1, uVar6 != 0) {
        sVar1 = sVar1 + 1;
      }
      uVar5 = (uint)(ushort)(uVar4 * 0x10 + sVar1);
      FUN_00419ec0((short)*(char *)(iVar3 + 0x312 + uVar5),*(ushort *)(iVar3 + 0x112 + uVar5 * 2));
      local_10 = (char)sVar1;
      uVar4 = 0;
      FUN_00419ec0((short)local_10,uVar7);
    }
  }
  if (uVar4 != 0) {
    FUN_00419ec0((short)*(char *)(iVar3 + 0x312),*(ushort *)(iVar3 + 0x112));
  }
  return;
}

/* 0041a130  FUN_0041a130  (analyzer) */
undefined4 FUN_0041a130(short param_1)

{
  undefined2 *puVar1;
  ushort uVar2;
  
  if (param_1 < 1) {
    param_1 = 1;
  }
  else if (100 < param_1) {
    param_1 = 100;
  }
  if (param_1 < 0x32) {
    uVar2 = (ushort)(5000 / (longlong)(int)param_1);
  }
  else {
    uVar2 = param_1 * -2 + 200;
  }
  puVar1 = (undefined2 *)FUN_00411040(0x80,2);
  if (puVar1 == (undefined2 *)0x0) {
    return 0xfffffff2;
  }
  FUN_0041a1d0(uVar2,&DAT_00430214,puVar1,&DAT_00431260);
  FUN_0041a1d0(uVar2,&DAT_00430254,puVar1 + 0x40,&DAT_0043126a);
  return 0;
}

/* 0041a1d0  FUN_0041a1d0  (analyzer) */
/* WARNING: Removing unreachable block (ram,0x0041a1f6) */

void FUN_0041a1d0(ushort param_1,byte *param_2,undefined2 *param_3,undefined4 *param_4)

{
  uint uVar1;
  short sVar2;
  
  *(undefined2 *)(param_4 + 2) = 0;
  sVar2 = 0;
  *param_4 = param_3;
  do {
    uVar1 = ((uint)*param_2 * (uint)param_1 + 0x32) / 100;
    param_2 = param_2 + 1;
    if (uVar1 == 0) {
      uVar1 = 1;
    }
    else if (0x7fff < uVar1) {
      uVar1 = 0x7fff;
    }
    if (0xff < uVar1) {
      *(undefined2 *)(param_4 + 2) = 1;
    }
    sVar2 = sVar2 + 1;
    *param_3 = (short)uVar1;
    param_3 = param_3 + 1;
  } while (sVar2 < 0x40);
  return;
}

/* 0041a250  FUN_0041a250  (analyzer) */
undefined4 __cdecl FUN_0041a250(undefined4 param_1,ushort *param_2)

{
  byte bVar1;
  char cVar2;
  bool bVar3;
  ushort uVar4;
  ushort uVar5;
  undefined4 uVar6;
  int iVar7;
  undefined4 extraout_ECX;
  ushort uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  uint uVar12;
  ushort *puVar13;
  undefined8 uVar14;
  undefined1 uVar15;
  undefined4 in_stack_ffffffd8;
  undefined4 local_24;
  ushort local_14;
  
  local_24 = 0xffffffd5;
  iVar11 = 0;
  bVar3 = true;
  DAT_0043131c = FUN_00410100(param_1,&DAT_00430114);
  if (DAT_0043131c == 0) {
    return 0xfffffffc;
  }
  uVar12 = 0;
  FUN_00410a80(param_2,'\0',0x14);
  *param_2 = 0xffff;
  while( true ) {
    uVar15 = (undefined1)in_stack_ffffffd8;
    uVar9 = uVar12 & 0xffff;
    if (3 < uVar9) break;
    iVar7 = uVar9 * 10;
    FUN_00410a80(&DAT_00431200 + uVar9 * 0x18,'\0',0x18);
    FUN_00410a80((int)&DAT_00431260 + iVar7,'\0',10);
    FUN_00410a80(&DAT_00431288 + iVar7,'\0',10);
    uVar12 = uVar12 + 1;
    FUN_00410a80((int)&DAT_004312b0 + iVar7,'\0',10);
  }
  DAT_004313a2 = 0;
  uVar14 = FUN_00411060(0x1fa0);
  DAT_00431318 = (int)uVar14;
  if (DAT_00431318 == 0) {
    local_24 = 0xfffffff2;
  }
  else {
    DAT_004313b4 = 0;
    DAT_004313b0 = 0;
    DAT_004313b2 = 0;
    DAT_004313b6 = 0;
    uVar6 = FUN_00420aa6(extraout_ECX,(int)((ulonglong)uVar14 >> 0x20),uVar15);
    DAT_004313ae = (short)uVar6;
    if (DAT_004313ae == 0) {
LAB_0041a370:
      while( true ) {
        if (DAT_004313b0 <= DAT_004313b4) {
          FUN_0041b5b0();
        }
        puVar13 = (ushort *)((uint)DAT_004313b4 + DAT_00431318);
        if ((char)*puVar13 == -1) break;
        DAT_004313b4 = DAT_004313b4 + 1;
        iVar11 = iVar11 + 1;
      }
      if (bVar3) {
        if (*puVar13 != 0xd8ff) goto LAB_0041a793;
        bVar3 = false;
      }
      uVar5 = *puVar13;
      if (uVar5 < 0xd1ff) {
        if (0xc2fe < uVar5) {
          if (0xc2ff < uVar5) {
            if (uVar5 < 0xcaff) {
              if ((uVar5 < 0xc3ff) || ((0xc3ff < uVar5 && (uVar5 != 0xc9ff)))) goto LAB_0041a472;
            }
            else if (0xcaff < uVar5) {
              if (0xcbfe < uVar5) {
                if (uVar5 < 0xcc00) goto LAB_0041a5cc;
                if (uVar5 == 0xd0ff) goto LAB_0041a551;
              }
              goto LAB_0041a472;
            }
          }
LAB_0041a5cc:
          uVar5 = puVar13[1];
          uVar9 = (uint)uVar5 << 8;
          uVar12 = (int)(uint)*puVar13 >> 8;
          if ((0xbf < uVar12) && (uVar12 < 0xcc)) {
            *param_2 = (ushort)((byte)(*puVar13 >> 8) & 0xf);
          }
          param_2[4] = (ushort)(byte)puVar13[2];
          param_2[2] = *(ushort *)((int)puVar13 + 5) >> 8 | *(ushort *)((int)puVar13 + 5) << 8;
          param_2[1] = *(ushort *)((int)puVar13 + 7) >> 8 | *(ushort *)((int)puVar13 + 7) << 8;
          param_2[3] = (ushort)*(byte *)((int)puVar13 + 9);
          if (param_2[3] == 1) {
            uVar4 = 8;
          }
          else {
            uVar4 = 0x18;
          }
          param_2[9] = uVar4;
          uVar4 = puVar13[5];
          for (uVar8 = 0; uVar12 = (uint)uVar8, uVar12 < *(byte *)((int)puVar13 + 9);
              uVar8 = uVar8 + 1) {
            bVar1 = *(byte *)((int)puVar13 + uVar12 * 3 + 0xb);
            uVar10 = (uint)*(byte *)((int)puVar13 + uVar12 * 3 + 10) - (uint)((char)uVar4 != '\0') &
                     0xffff;
            param_2[uVar10 + 5] = (ushort)bVar1;
            if (uVar10 < 4) {
              iVar7 = uVar10 * 0x18;
              *(ushort *)(&DAT_00431202 + iVar7) = bVar1 & 0xf;
              *(ushort *)(&DAT_00431200 + iVar7) = (ushort)(byte)((int)(uint)bVar1 >> 4);
              *(ushort *)(&DAT_00431204 + iVar7) =
                   (ushort)*(byte *)((int)puVar13 + uVar12 * 3 + 0xc);
            }
          }
          DAT_004313b4 = DAT_004313b4 + (uVar5 >> 8 | (ushort)uVar9) + 2;
          iVar11 = iVar11 + ((int)(uint)uVar5 >> 8 | uVar9 & 0xffff) + 2;
          goto LAB_0041a370;
        }
        if (uVar5 < 0x1ff) {
          if (uVar5 != 0xff) goto LAB_0041a472;
LAB_0041a551:
          DAT_004313b4 = DAT_004313b4 + 2;
          iVar11 = iVar11 + 2;
          goto LAB_0041a370;
        }
        if (uVar5 < 0x200) goto LAB_0041a551;
        if ((0xc0fe < uVar5) && ((uVar5 < 0xc100 || (uVar5 == 0xc1ff)))) goto LAB_0041a5cc;
LAB_0041a472:
        uVar5 = puVar13[1];
        uVar12 = (uint)uVar5 << 8;
        uVar9 = (int)(uint)uVar5 >> 8;
        local_14 = (ushort)uVar12 | uVar5 >> 8;
        if ((uint)DAT_004313b0 < (uVar12 & 0xffff | uVar9) + (uint)DAT_004313b4) {
          FUN_0041b5b0();
        }
        uVar5 = *puVar13;
        if (uVar5 < 0xdbff) {
          if (uVar5 == 0xc4ff) {
            FUN_0041a830(iVar11,(int)puVar13);
          }
        }
        else if (uVar5 < 0xdc00) {
          FUN_0041a8f0(iVar11,(int)puVar13);
        }
        else if (uVar5 == 0xddff) {
          DAT_004313a2 = puVar13[2] << 8 | puVar13[2] >> 8;
        }
        DAT_004313b4 = DAT_004313b4 + local_14 + 2;
        iVar11 = iVar11 + (uVar12 & 0xffff | uVar9) + 2;
        goto LAB_0041a370;
      }
      if (uVar5 < 0xd200) goto LAB_0041a551;
      if (uVar5 < 0xd7ff) {
        if (uVar5 < 0xd4ff) {
          if ((0xd2fe < uVar5) && ((uVar5 < 0xd300 || (uVar5 == 0xd3ff)))) goto LAB_0041a551;
        }
        else if ((uVar5 < 0xd500) || ((0xd5fe < uVar5 && ((uVar5 < 0xd600 || (uVar5 == 0xd6ff))))))
        goto LAB_0041a551;
        goto LAB_0041a472;
      }
      if (uVar5 < 0xd800) goto LAB_0041a551;
      if (0xdafe < uVar5) {
        if (uVar5 < 0xdb00) {
          cVar2 = *(char *)((int)puVar13 + 5);
          uVar5 = 0;
          while( true ) {
            uVar12 = (uint)uVar5;
            if ((byte)puVar13[2] <= uVar12) break;
            uVar4 = puVar13[uVar12 + 3];
            uVar12 = (uint)*(byte *)((int)puVar13 + uVar12 * 2 + 5) - (uint)(cVar2 != '\0') & 0xffff
            ;
            if (uVar12 < 4) {
              iVar7 = uVar12 * 0x18;
              *(short *)(&DAT_0043120a + iVar7) = (short)((int)(uint)(byte)uVar4 >> 4);
              *(ushort *)(&DAT_00431210 + iVar7) = (byte)uVar4 & 0xf;
            }
            uVar5 = uVar5 + 1;
          }
          DAT_00431310 = iVar11 + (uint)(byte)puVar13[2] * 2 + 8;
          local_24 = 0;
          goto LAB_0041a793;
        }
        if (0xe0fe < uVar5) {
          if (0xe0ff < uVar5) {
            if (uVar5 == 0xffff) goto LAB_0041a551;
            goto LAB_0041a472;
          }
          if ((uVar5 == 0xe0ff) && (iVar7 = FUN_00410890(puVar13 + 2,PTR_DAT_00430430), iVar7 == 0))
          goto LAB_0041a59a;
          goto LAB_0041a58d;
        }
        goto LAB_0041a472;
      }
      if (uVar5 < 0xd8ff) goto LAB_0041a472;
      if (uVar5 < 0xd900) goto LAB_0041a551;
      if (uVar5 != 0xd9ff) goto LAB_0041a472;
LAB_0041a58d:
      local_24 = 0xffffffd5;
    }
    else {
      local_24 = 0xffffffd5;
    }
LAB_0041a793:
    FUN_004110a0(DAT_00431318);
  }
  FUN_00410160(DAT_0043131c);
  return local_24;
LAB_0041a59a:
  uVar5 = puVar13[1];
  uVar12 = (uint)uVar5 << 8;
  DAT_004313b4 = DAT_004313b4 + (uVar5 >> 8 | (ushort)uVar12) + 2;
  iVar11 = iVar11 + ((int)(uint)uVar5 >> 8 | uVar12 & 0xffff) + 2;
  goto LAB_0041a370;
}

/* 0041a830  FUN_0041a830  (analyzer) */
void FUN_0041a830(int param_1,int param_2)

{
  ushort uVar1;
  ushort uVar2;
  byte *pbVar3;
  int iVar4;
  short sVar5;
  ushort uVar6;
  int iVar7;
  
  uVar1 = *(ushort *)(param_2 + 2);
  iVar7 = param_1 + 5;
  uVar6 = 4;
  do {
    sVar5 = 0;
    pbVar3 = (byte *)((uint)uVar6 + param_2);
    for (uVar2 = 0; uVar2 < 0x10; uVar2 = uVar2 + 1) {
      sVar5 = sVar5 + (ushort)pbVar3[uVar2 + 1];
    }
    if ((*pbVar3 & 0xf0) == 0) {
      iVar4 = (uint)(*pbVar3 & 0xf) * 10;
      *(int *)(&DAT_004312b4 + iVar4) = iVar7;
      *(short *)(&DAT_004312b8 + iVar4) = sVar5;
    }
    else {
      iVar4 = (uint)(*pbVar3 & 0xf) * 10;
      *(int *)(&DAT_0043128c + iVar4) = iVar7;
      *(short *)(&DAT_00431290 + iVar4) = sVar5;
    }
    uVar6 = uVar6 + sVar5 + 0x11U;
    iVar7 = iVar7 + (uint)(ushort)(sVar5 + 0x11U);
  } while (uVar6 < (ushort)((uVar1 >> 8 | uVar1 << 8) + 2));
  return;
}

/* 0041a8f0  FUN_0041a8f0  (analyzer) */
void FUN_0041a8f0(int param_1,int param_2)

{
  ushort uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  uVar1 = *(ushort *)(param_2 + 2);
  uVar2 = 4;
  iVar5 = param_1 + 5;
  do {
    iVar3 = (int)(uint)*(byte *)((uVar2 & 0xffff) + param_2) >> 4;
    iVar6 = (iVar3 + 1) * 0x40 + 1;
    iVar4 = (uint)(*(byte *)((uVar2 & 0xffff) + param_2) & 0xf) * 10;
    *(int *)((int)&DAT_00431264 + iVar4) = iVar5;
    *(short *)(&DAT_00431268 + iVar4) = (short)iVar3;
    uVar2 = uVar2 + iVar6;
    iVar5 = iVar5 + iVar6;
  } while ((ushort)uVar2 < (ushort)((uVar1 >> 8 | uVar1 << 8) + 2));
  return;
}

/* 0041a970  FUN_0041a970  (analyzer) */
undefined4
FUN_0041a970(short param_1,int param_2,short param_3,undefined4 *param_4,undefined4 *param_5)

{
  byte bVar1;
  short sVar2;
  char *pcVar3;
  int iVar4;
  uint uVar5;
  short sVar6;
  undefined4 uVar7;
  short sVar8;
  char cVar9;
  undefined4 *puVar10;
  int iVar11;
  undefined4 *puVar12;
  int iVar13;
  
  pcVar3 = (char *)FUN_00411060(0x306);
  if (pcVar3 == (char *)0x0) {
    uVar7 = 0xfffffff2;
  }
  else {
    puVar10 = (undefined4 *)(param_2 + 1);
    for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
      *puVar10 = *param_5;
      param_5 = param_5 + 1;
      puVar10 = puVar10 + 1;
    }
    for (iVar4 = 0; iVar4 != 0; iVar4 = iVar4 + -1) {
      *(undefined1 *)puVar10 = *(undefined1 *)param_5;
      param_5 = (undefined4 *)((int)param_5 + 1);
      puVar10 = (undefined4 *)((int)puVar10 + 1);
    }
    sVar2 = 1;
    puVar10 = param_4;
    puVar12 = (undefined4 *)(param_2 + 0x12);
    for (uVar5 = (uint)(int)param_3 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
      *puVar12 = *puVar10;
      puVar10 = puVar10 + 1;
      puVar12 = puVar12 + 1;
    }
    for (uVar5 = (byte)param_3 & 0xffffff03; uVar5 != 0; uVar5 = uVar5 - 1) {
      *(undefined1 *)puVar12 = *(undefined1 *)puVar10;
      puVar10 = (undefined4 *)((int)puVar10 + 1);
      puVar12 = (undefined4 *)((int)puVar12 + 1);
    }
    sVar8 = 0;
    for (; sVar2 < 0x11; sVar2 = sVar2 + 1) {
      for (sVar6 = 1; sVar6 <= (short)(ushort)*(byte *)(sVar2 + param_2); sVar6 = sVar6 + 1) {
        iVar4 = (int)sVar8;
        sVar8 = sVar8 + 1;
        pcVar3[iVar4] = (char)sVar2;
      }
    }
    pcVar3[sVar8] = '\0';
    sVar6 = 0;
    cVar9 = *pcVar3;
    sVar2 = 0;
    while (pcVar3[sVar6] != '\0') {
      for (; cVar9 == pcVar3[sVar6]; sVar6 = sVar6 + 1) {
        *(short *)(pcVar3 + sVar6 * 2 + 0x102) = sVar2;
        sVar2 = sVar2 + 1;
      }
      cVar9 = cVar9 + '\x01';
      sVar2 = sVar2 * 2;
    }
    sVar2 = 0;
    if (0 < sVar8) {
      do {
        iVar4 = (int)sVar2;
        bVar1 = *(byte *)((int)param_4 + iVar4);
        sVar2 = sVar2 + 1;
        *(undefined2 *)(param_2 + (uint)bVar1 * 2 + 0x112) =
             *(undefined2 *)(pcVar3 + iVar4 * 2 + 0x102);
        *(char *)(param_2 + (short)(ushort)bVar1 + 0x312) = pcVar3[iVar4];
      } while (sVar2 < sVar8);
    }
    if (param_1 != 0) {
      sVar2 = 0;
      for (sVar8 = 1; iVar4 = (int)sVar8, iVar4 < 0x11; sVar8 = sVar8 + 1) {
        iVar13 = param_2 + iVar4 * 4;
        if (*(byte *)(param_2 + iVar4) == 0) {
          *(undefined4 *)(iVar13 + 0x434) = 0xffffffff;
        }
        else {
          iVar11 = iVar4 * 2 + param_2;
          *(short *)(iVar11 + 0x47c) = sVar2;
          *(undefined2 *)(iVar11 + 0x412) = *(undefined2 *)(pcVar3 + sVar2 * 2 + 0x102);
          sVar2 = sVar2 + (ushort)*(byte *)(param_2 + iVar4);
          *(uint *)(iVar13 + 0x434) = (uint)*(ushort *)(pcVar3 + sVar2 * 2 + 0x100);
        }
      }
      *(undefined4 *)(param_2 + 0x478) = 0xfffff;
    }
    FUN_004110a0(pcVar3);
    uVar7 = 0;
  }
  return uVar7;
}

/* 0041ab60  FUN_0041ab60  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_0041ab60(void)

{
  int iVar1;
  
  DAT_004313a8 = 0;
  DAT_004313ac = 0;
  iVar1 = FUN_00411040(0x1278,1);
  if (iVar1 == 0) {
    return 0xfffffff2;
  }
  DAT_004312b0 = iVar1;
  FUN_0041a970(0,iVar1,0xc,&DAT_004302a4,
               (undefined4 *)(s__cB8Bccccccccccccccccccccccccccc_0043025d + 0x37));
  _DAT_00431288 = iVar1 + 0x49e;
  FUN_0041a970(0,_DAT_00431288,0xa2,&DAT_004302dc,&DAT_004302cc);
  DAT_004312ba = iVar1 + 0x93c;
  FUN_0041a970(0,DAT_004312ba,0xc,&DAT_004302c0,&DAT_004302b0);
  DAT_00431292 = iVar1 + 0xdda;
  FUN_0041a970(0,DAT_00431292,0xa2,&DAT_0043038e,&DAT_0043037e);
  return 0;
}

/* 0041ac20  FUN_0041ac20  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_0041ac20(ushort param_1,ushort param_2)

{
  undefined4 uVar1;
  undefined1 uVar2;
  ushort uVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined2 *puVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  ushort uVar10;
  int iVar11;
  char *pcVar12;
  undefined4 *puVar13;
  char *pcVar14;
  undefined4 *puVar15;
  short local_18;
  undefined4 local_14;
  
  local_14 = 0;
  puVar5 = (undefined2 *)FUN_00411040(0x2fd,1);
  puVar13 = (undefined4 *)PTR_DAT_00430430;
  if (puVar5 == (undefined2 *)0x0) {
    local_14 = 0xfffffff2;
  }
  else {
    *puVar5 = 0xd8ff;
    puVar5[1] = 0xe0ff;
    puVar5[2] = 0x1000;
    puVar15 = (undefined4 *)(puVar5 + 3);
    for (iVar9 = 1; iVar9 != 0; iVar9 = iVar9 + -1) {
      *puVar15 = *puVar13;
      puVar13 = puVar13 + 1;
      puVar15 = puVar15 + 1;
    }
    for (iVar9 = 1; iVar9 != 0; iVar9 = iVar9 + -1) {
      *(undefined1 *)puVar15 = *(undefined1 *)puVar13;
      puVar13 = (undefined4 *)((int)puVar13 + 1);
      puVar15 = (undefined4 *)((int)puVar15 + 1);
    }
    *(undefined2 *)((int)puVar5 + 0xb) = 0x101;
    puVar5[7] = 0x100;
    puVar5[8] = 0x100;
    puVar5[10] = 0xdbff;
    if (_DAT_00431268 == 0) {
      iVar9 = 0x40;
    }
    else {
      iVar9 = 0x80;
    }
    puVar5[0xb] = ((short)iVar9 + 3) * 0x100;
    *(char *)(puVar5 + 0xc) = DAT_00431268 << 4;
    FUN_0041b080((ushort *)((int)puVar5 + 0x19),&DAT_00431260);
    puVar6 = (undefined2 *)(iVar9 + 0x19 + (int)puVar5);
    *puVar6 = 0xdbff;
    if (_DAT_00431272 == 0) {
      iVar11 = 0x40;
    }
    else {
      iVar11 = 0x80;
    }
    puVar6[1] = ((short)iVar11 + 3) * 0x100;
    iVar9 = iVar9 + 0x19 + iVar11 + 5;
    *(char *)(puVar6 + 2) = DAT_00431272 * '\x10' + '\x01';
    FUN_0041b080((ushort *)((int)puVar6 + 5),&DAT_0043126a);
    puVar6 = (undefined2 *)(iVar9 + (int)puVar5);
    if (_DAT_00431268 == 0 && _DAT_00431272 == 0) {
      uVar4 = 0xc0ff;
    }
    else {
      uVar4 = 0xc1ff;
    }
    *puVar6 = uVar4;
    iVar11 = (DAT_00431320 - 1) * 3;
    uVar7 = iVar11 + 0xbU & 0xffff;
    puVar6[1] = (ushort)(uVar7 >> 8) | (ushort)(uVar7 << 8);
    uVar7 = iVar9 + iVar11 + 0xd;
    *(ushort *)((int)puVar6 + 7) = param_1 << 8 | param_1 >> 8;
    *(undefined1 *)(puVar6 + 2) = 8;
    uVar3 = DAT_00431320;
    uVar2 = (undefined1)DAT_00431320;
    *(ushort *)((int)puVar6 + 5) = param_2 << 8 | param_2 >> 8;
    uVar10 = 0;
    *(undefined1 *)((int)puVar6 + 9) = uVar2;
    if (uVar3 != 0) {
      do {
        iVar9 = (uint)uVar10 * 3;
        iVar11 = (uint)uVar10 * 0x18;
        *(char *)((int)puVar6 + iVar9 + 10) = (char)uVar10 + '\x01';
        *(byte *)((int)puVar6 + iVar9 + 0xb) =
             (&DAT_00431200)[iVar11] << 4 | (&DAT_00431202)[iVar11] & 0xf;
        uVar3 = DAT_00431320;
        uVar10 = uVar10 + 1;
        *(undefined *)((int)puVar6 + iVar9 + 0xc) = (&DAT_00431204)[iVar11];
      } while (uVar10 < uVar3);
    }
    puVar6 = (undefined2 *)((uVar7 & 0xffff) + (int)puVar5);
    *puVar6 = 0xc4ff;
    puVar6[1] = 0x1f00;
    pcVar12 = s__cB8Bccccccccccccccccccccccccccc_0043025d + 0x37;
    pcVar14 = (char *)((int)puVar6 + 5);
    for (iVar9 = 4; iVar9 != 0; iVar9 = iVar9 + -1) {
      *(undefined4 *)pcVar14 = *(undefined4 *)pcVar12;
      pcVar12 = pcVar12 + 4;
      pcVar14 = pcVar14 + 4;
    }
    for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
      *pcVar14 = *pcVar12;
      pcVar12 = pcVar12 + 1;
      pcVar14 = pcVar14 + 1;
    }
    puVar13 = &DAT_004302a4;
    puVar15 = (undefined4 *)((int)puVar6 + 0x15);
    for (iVar9 = 3; iVar9 != 0; iVar9 = iVar9 + -1) {
      *puVar15 = *puVar13;
      puVar13 = puVar13 + 1;
      puVar15 = puVar15 + 1;
    }
    for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
      *(undefined1 *)puVar15 = *(undefined1 *)puVar13;
      puVar13 = (undefined4 *)((int)puVar13 + 1);
      puVar15 = (undefined4 *)((int)puVar15 + 1);
    }
    puVar6 = (undefined2 *)((uVar7 + 0x21 & 0xffff) + (int)puVar5);
    *puVar6 = 0xc4ff;
    puVar6[1] = 0xb500;
    *(undefined1 *)(puVar6 + 2) = 0x10;
    puVar13 = &DAT_004302cc;
    puVar15 = (undefined4 *)((int)puVar6 + 5);
    for (iVar9 = 4; iVar9 != 0; iVar9 = iVar9 + -1) {
      *puVar15 = *puVar13;
      puVar13 = puVar13 + 1;
      puVar15 = puVar15 + 1;
    }
    for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
      *(undefined1 *)puVar15 = *(undefined1 *)puVar13;
      puVar13 = (undefined4 *)((int)puVar13 + 1);
      puVar15 = (undefined4 *)((int)puVar15 + 1);
    }
    puVar13 = &DAT_004302dc;
    puVar15 = (undefined4 *)((int)puVar6 + 0x15);
    for (iVar9 = 0x28; iVar9 != 0; iVar9 = iVar9 + -1) {
      *puVar15 = *puVar13;
      puVar13 = puVar13 + 1;
      puVar15 = puVar15 + 1;
    }
    for (iVar9 = 2; iVar9 != 0; iVar9 = iVar9 + -1) {
      *(undefined1 *)puVar15 = *(undefined1 *)puVar13;
      puVar13 = (undefined4 *)((int)puVar13 + 1);
      puVar15 = (undefined4 *)((int)puVar15 + 1);
    }
    puVar6 = (undefined2 *)((uVar7 + 0xd8 & 0xffff) + (int)puVar5);
    *puVar6 = 0xc4ff;
    puVar6[1] = 0x1f00;
    *(undefined1 *)(puVar6 + 2) = 1;
    puVar13 = &DAT_004302b0;
    puVar15 = (undefined4 *)((int)puVar6 + 5);
    for (iVar9 = 4; iVar9 != 0; iVar9 = iVar9 + -1) {
      *puVar15 = *puVar13;
      puVar13 = puVar13 + 1;
      puVar15 = puVar15 + 1;
    }
    for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
      *(undefined1 *)puVar15 = *(undefined1 *)puVar13;
      puVar13 = (undefined4 *)((int)puVar13 + 1);
      puVar15 = (undefined4 *)((int)puVar15 + 1);
    }
    puVar13 = &DAT_004302c0;
    puVar15 = (undefined4 *)((int)puVar6 + 0x15);
    for (iVar9 = 3; iVar9 != 0; iVar9 = iVar9 + -1) {
      *puVar15 = *puVar13;
      puVar13 = puVar13 + 1;
      puVar15 = puVar15 + 1;
    }
    for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
      *(undefined1 *)puVar15 = *(undefined1 *)puVar13;
      puVar13 = (undefined4 *)((int)puVar13 + 1);
      puVar15 = (undefined4 *)((int)puVar15 + 1);
    }
    puVar6 = (undefined2 *)((uVar7 + 0xf9 & 0xffff) + (int)puVar5);
    *puVar6 = 0xc4ff;
    puVar6[1] = 0xb500;
    *(undefined1 *)(puVar6 + 2) = 0x11;
    puVar13 = &DAT_0043037e;
    puVar15 = (undefined4 *)((int)puVar6 + 5);
    for (iVar9 = 4; iVar9 != 0; iVar9 = iVar9 + -1) {
      *puVar15 = *puVar13;
      puVar13 = puVar13 + 1;
      puVar15 = puVar15 + 1;
    }
    for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
      *(undefined1 *)puVar15 = *(undefined1 *)puVar13;
      puVar13 = (undefined4 *)((int)puVar13 + 1);
      puVar15 = (undefined4 *)((int)puVar15 + 1);
    }
    puVar13 = &DAT_0043038e;
    puVar15 = (undefined4 *)((int)puVar6 + 0x15);
    for (iVar9 = 0x28; iVar9 != 0; iVar9 = iVar9 + -1) {
      *puVar15 = *puVar13;
      puVar13 = puVar13 + 1;
      puVar15 = puVar15 + 1;
    }
    for (iVar9 = 2; iVar9 != 0; iVar9 = iVar9 + -1) {
      *(undefined1 *)puVar15 = *(undefined1 *)puVar13;
      puVar13 = (undefined4 *)((int)puVar13 + 1);
      puVar15 = (undefined4 *)((int)puVar15 + 1);
    }
    iVar9 = (DAT_00431320 - 1) * 2;
    puVar6 = (undefined2 *)((uVar7 + 0x1b0 & 0xffff) + (int)puVar5);
    *puVar6 = 0xdaff;
    uVar8 = iVar9 + 8U & 0xffff;
    uVar7 = uVar7 + 0x1b0 + iVar9 + 10;
    uVar10 = 0;
    *(undefined1 *)(puVar6 + 2) = (undefined1)DAT_00431320;
    uVar3 = DAT_00431320;
    puVar6[1] = (ushort)(uVar8 << 8) | (ushort)(uVar8 >> 8);
    if (uVar3 != 0) {
      do {
        uVar8 = (uint)uVar10;
        *(char *)((int)puVar6 + uVar8 * 2 + 5) = (char)uVar10 + '\x01';
        uVar10 = uVar10 + 1;
        *(byte *)(puVar6 + uVar8 + 3) =
             (&DAT_00431210)[uVar8 * 0x18] & 0xf | (&DAT_0043120a)[uVar8 * 0x18] << 4;
      } while (uVar10 < DAT_00431320);
    }
    uVar1 = DAT_0043131c;
    local_18 = (short)uVar7;
    *(undefined1 *)(((uVar7 & 0xffff) - 2) + (int)puVar5) = 0x3f;
    iVar9 = FUN_00410520(puVar5,1,(int)local_18,uVar1);
    if (iVar9 != local_18) {
      local_14 = 0xfffffffd;
    }
    FUN_004110a0(puVar5);
  }
  return local_14;
}

/* 0041b080  FUN_0041b080  (analyzer) */
void FUN_0041b080(ushort *param_1,undefined4 *param_2)

{
  ushort uVar1;
  ushort *puVar2;
  short sVar3;
  ushort *puVar4;
  ushort *puVar5;
  undefined1 local_10;
  
  puVar2 = (ushort *)*param_2;
  puVar5 = param_1;
  for (sVar3 = 0; sVar3 < 0x40; sVar3 = sVar3 + 1) {
    uVar1 = *puVar2;
    puVar2 = puVar2 + 1;
    if (*(short *)(param_2 + 2) == 0) {
      puVar4 = (ushort *)((int)puVar5 + 1);
      local_10 = (undefined1)uVar1;
      *(undefined1 *)puVar5 = local_10;
    }
    else {
      *param_1 = uVar1 >> 8 | uVar1 << 8;
      puVar4 = puVar5;
      param_1 = param_1 + 1;
    }
    puVar5 = puVar4;
  }
  return;
}

/* 0041b0e0  FUN_0041b0e0  (analyzer) */
void FUN_0041b0e0(ushort param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  ushort uVar6;
  uint uVar7;
  ushort local_c;
  
  DAT_004313b4 = 0;
  for (uVar7 = 0; (uVar7 & 0xffff) < 4; uVar7 = uVar7 + 1) {
    FUN_00410a80(&DAT_00431200 + (uVar7 & 0xffff) * 0x18,'\0',0x18);
  }
  uVar6 = 0;
  local_c = 0;
  if (param_1 != 0) {
    do {
      if ((uVar6 == 0) && (1 < param_1)) {
        uVar3 = 2;
      }
      else {
        uVar3 = 1;
      }
      iVar4 = (uint)uVar6 * 0x18;
      iVar5 = (uint)local_c * 10;
      *(undefined2 *)(&DAT_00431200 + iVar4) = uVar3;
      uVar1 = *(undefined4 *)((int)&DAT_00431260 + iVar5);
      *(undefined2 *)(&DAT_00431202 + iVar4) = uVar3;
      *(undefined4 *)(&DAT_00431206 + iVar4) = uVar1;
      *(ushort *)(&DAT_00431204 + iVar4) = local_c;
      uVar1 = *(undefined4 *)((int)&DAT_004312b0 + iVar5);
      *(ushort *)(&DAT_0043120a + iVar4) = local_c;
      uVar2 = *(undefined4 *)(&DAT_00431288 + iVar5);
      *(undefined4 *)(&DAT_0043120c + iVar4) = uVar1;
      *(undefined4 *)(&DAT_00431212 + iVar4) = uVar2;
      *(ushort *)(&DAT_00431210 + iVar4) = local_c;
      uVar6 = uVar6 + 1;
      local_c = 1;
    } while (uVar6 < param_1);
  }
  FUN_0041b280(param_1);
  return;
}

/* 0041b1d0  FUN_0041b1d0  (analyzer) */
void FUN_0041b1d0(int param_1)

{
  int iVar1;
  undefined4 uVar2;
  ushort uVar3;
  
  uVar3 = 0;
  DAT_004313b4 = 0;
  DAT_004313b0 = 0;
  DAT_004313b2 = 0;
  DAT_004313a4 = DAT_004313a2;
  DAT_004313b6 = 0;
  if (*(short *)(param_1 + 6) != 0) {
    do {
      iVar1 = (uint)uVar3 * 0x18;
      *(undefined4 *)(&DAT_00431206 + iVar1) =
           *(undefined4 *)((int)&DAT_00431260 + (uint)*(ushort *)(&DAT_00431204 + iVar1) * 10);
      *(undefined4 *)(&DAT_0043120c + iVar1) =
           *(undefined4 *)((int)&DAT_004312b0 + (uint)*(ushort *)(&DAT_0043120a + iVar1) * 10);
      *(undefined4 *)(&DAT_00431212 + iVar1) =
           *(undefined4 *)(&DAT_00431288 + (uint)*(ushort *)(&DAT_00431210 + iVar1) * 10);
      uVar3 = uVar3 + 1;
    } while (uVar3 < *(ushort *)(param_1 + 6));
  }
  uVar2 = FUN_00419c50();
  if ((short)uVar2 == 0) {
    FUN_0041b280(*(ushort *)(param_1 + 6));
  }
  return;
}

/* 0041b280  FUN_0041b280  (analyzer) */
undefined4 FUN_0041b280(ushort param_1)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  ushort uVar4;
  undefined4 uVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  uint uVar9;
  ushort uVar10;
  int iVar11;
  ushort *puVar12;
  ushort uVar13;
  uint local_10;
  
  uVar9 = 0;
  FUN_00410a80(&DAT_00431320,'\0',0x82);
  uVar10 = 0;
  local_10 = 0;
  DAT_00431320 = param_1;
  if (param_1 != 0) {
    do {
      if (DAT_00431396 < *(ushort *)(&DAT_00431200 + (uint)uVar10 * 0x18)) {
        DAT_00431396 = *(ushort *)(&DAT_00431200 + (uint)uVar10 * 0x18);
      }
      if (DAT_00431398 < *(ushort *)(&DAT_00431202 + (uint)uVar10 * 0x18)) {
        DAT_00431398 = *(ushort *)(&DAT_00431202 + (uint)uVar10 * 0x18);
      }
      uVar13 = *(short *)(&DAT_00431200 + (uint)uVar10 * 0x18) *
               *(short *)(&DAT_00431202 + (uint)uVar10 * 0x18);
      DAT_00431322 = DAT_00431322 + uVar13;
      FUN_00410a80(&DAT_00431388 + (local_10 & 0xffff),(char)uVar10 + '\x01',(uint)uVar13);
      uVar10 = uVar10 + 1;
      local_10 = local_10 + uVar13;
    } while (uVar10 < param_1);
  }
  DAT_00431324 = DAT_00431396 * 8;
  DAT_00431326 = DAT_00431398 * 8;
  uVar10 = DAT_00431324 * DAT_00431326;
  iVar3 = FUN_00411040((DAT_00431322 & 0x3ff) * 0x40 + 0x2020 + (uint)uVar10 * (uint)DAT_00431320,1)
  ;
  if (iVar3 == 0) {
    uVar5 = 0xfffffff2;
  }
  else {
    uVar13 = 0;
    if (DAT_00431322 != 0) {
      do {
        (&DAT_00431360)[uVar13] = iVar3;
        uVar13 = uVar13 + 1;
        iVar3 = iVar3 + 0x40;
      } while (uVar13 < DAT_00431322);
    }
    uVar13 = 0;
    if (DAT_00431320 != 0) {
      do {
        (&DAT_00431328)[uVar13] = iVar3;
        uVar13 = uVar13 + 1;
        iVar3 = iVar3 + (uint)uVar10;
      } while (uVar13 < DAT_00431320);
    }
    if (DAT_00431314 == 0) {
      DAT_0043139e = FUN_00418a60;
      DAT_0043139a = FUN_004196a0;
    }
    else {
      DAT_0043139e = FUN_00418b70;
      if (DAT_00431314 == 1) {
        DAT_0043139a = FUN_004197a0;
      }
      else {
        DAT_0043139a = (code *)&DAT_004198a0;
      }
    }
    DAT_00431392 = iVar3 + 0x1fa0;
    uVar10 = 0;
    DAT_00431318 = iVar3;
    if (DAT_00431320 != 0) {
      do {
        iVar11 = (uint)uVar10 * 0x18;
        iVar3 = (&DAT_00431328)[uVar10];
        puVar12 = (ushort *)(&DAT_00431200 + iVar11);
        uVar6 = (uint)DAT_00431324;
        uVar13 = *puVar12;
        uVar7 = (uint)DAT_00431326;
        uVar1 = *(ushort *)(&DAT_00431202 + iVar11);
        uVar4 = 0;
        if (uVar1 != 0) {
          do {
            uVar2 = 0;
            iVar8 = iVar3;
            if (*puVar12 != 0) {
              do {
                *(int *)(&DAT_00431338 + (uVar9 & 0xffff) * 4) = iVar8;
                uVar2 = uVar2 + 1;
                iVar8 = iVar8 + uVar6 / uVar13;
                uVar9 = uVar9 + 1;
              } while (uVar2 < *puVar12);
            }
            iVar3 = iVar3 + (uint)DAT_00431324 * (uVar7 / uVar1);
            uVar4 = uVar4 + 1;
          } while (uVar4 < *(ushort *)(&DAT_00431202 + iVar11));
        }
        uVar10 = uVar10 + 1;
      } while (uVar10 < DAT_00431320);
    }
    uVar5 = 0;
  }
  return uVar5;
}

/* 0041b540  FUN_0041b540  (analyzer) */
void FUN_0041b540(void)

{
  DAT_00431260 = 0;
  DAT_004312b0 = 0;
  DAT_004311f0 = 0;
  DAT_00431360 = 0;
  return;
}

/* 0041b560  FUN_0041b560  (analyzer) */
void FUN_0041b560(void)

{
  if (DAT_00431260 != 0) {
    FUN_004110a0(DAT_00431260);
  }
  if (DAT_004312b0 != 0) {
    FUN_004110a0(DAT_004312b0);
  }
  if (DAT_00431360 != 0) {
    FUN_004110a0(DAT_00431360);
  }
  if (DAT_004311f0 != 0) {
    FUN_004110a0(DAT_004311f0);
  }
  return;
}

/* 0041b5b0  FUN_0041b5b0  (analyzer) */
void FUN_0041b5b0(void)

{
  uint uVar1;
  uint uVar2;
  undefined4 unaff_retaddr;
  
  FUN_00410550(DAT_0043131c,(uint)DAT_004313b4 - (uint)DAT_004313b2,1);
  uVar1 = FUN_004104f0(DAT_00431318,1,0x1fa0,DAT_0043131c);
  DAT_004313b2 = (ushort)uVar1;
  if ((uVar1 & 0xffff) == 0xffffffff) {
    FUN_00411270(0xffffffa4,unaff_retaddr);
    return;
  }
  if ((DAT_004313b2 == 0) && (DAT_004313b6 = DAT_004313b6 + 1, 3 < DAT_004313b6)) {
    FUN_00411270(0xffffffa7,unaff_retaddr);
    return;
  }
  uVar2 = (uVar1 & 0xffff) - 0x20;
  if ((int)uVar2 < 1) {
    uVar2 = uVar1 & 0xffff;
  }
  DAT_004313b0 = (short)uVar2;
  DAT_004313b4 = 0;
  return;
}

/* 0041b660  FUN_0041b660  (analyzer) */
void __thiscall FUN_0041b660(void *this,short *param_1,byte *param_2)

{
  short sVar1;
  short sVar2;
  short sVar3;
  short *psVar4;
  undefined2 uVar6;
  int iVar5;
  short *psVar7;
  short sVar8;
  int iVar9;
  int unaff_EDI;
  undefined2 uVar10;
  short local_d8 [64];
  int local_58;
  int local_54;
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_3c;
  undefined4 local_38;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  
  local_38 = 2;
  for (sVar8 = 0; sVar8 < 0x40; sVar8 = sVar8 + 1) {
    this = (void *)(*param_2 - 0x80);
    param_1[sVar8] = (short)this;
    param_2 = param_2 + 1;
  }
  psVar4 = param_1;
  psVar7 = local_d8;
  do {
    for (sVar8 = 0; sVar8 < 8; sVar8 = sVar8 + 1) {
      local_30 = CONCAT22(sVar8 >> 0xf,psVar4[7] + *psVar4);
      uVar6 = (undefined2)((uint)this >> 0x10);
      local_34 = CONCAT22(sVar8 >> 0xf,psVar4[6]) + CONCAT22(uVar6,psVar4[1]);
      uVar10 = (undefined2)((uint)unaff_EDI >> 0x10);
      local_18 = CONCAT22((short)((uint)local_34 >> 0x10),psVar4[5]) + CONCAT22(uVar10,psVar4[2]);
      iVar5 = CONCAT22(uVar6,psVar4[3]);
      local_1c = CONCAT22((short)((uint)local_18 >> 0x10),psVar4[4]) + iVar5;
      sVar1 = psVar4[4];
      local_40 = CONCAT22((short)((uint)local_1c >> 0x10),psVar4[2]) - CONCAT22(uVar10,psVar4[5]);
      iVar9 = CONCAT22((short)((uint)local_40 >> 0x10),psVar4[1]) - CONCAT22(uVar10,psVar4[6]);
      local_20 = iVar9;
      sVar2 = psVar4[7];
      sVar3 = *psVar4;
      local_10 = local_1c + local_30;
      local_2c = local_18 + local_34;
      local_24 = local_34 - local_18;
      local_4c = local_30 - local_1c;
      local_2c._0_2_ = (short)(local_18 + local_34);
      local_54 = (int)(short)local_2c;
      local_10._0_2_ = (short)(local_1c + local_30);
      *psVar7 = (short)((local_54 + (short)local_10) * 0xb505 + 0x10000 >> 0x11);
      psVar7[0x20] = (short)(((short)local_10 - local_54) * 0xb505 + 0x10000 >> 0x11);
      local_58 = (int)(short)local_4c;
      psVar7[0x10] = (short)(local_58 * 0xec83 + (short)local_24 * 0x61f8 + 0x10000 >> 0x11);
      local_54 = (int)(short)local_20;
      psVar7[0x30] = (short)(local_58 * 0x61f8 + (short)local_24 * -0xec83 + 0x10000 >> 0x11);
      local_48 = (local_54 + (short)local_40) * 0xb505 + 0x2000 >> 0xe;
      local_58 = (local_54 - (short)local_40) * 0xb505 + 0x2000 >> 0xe;
      iVar5 = (iVar5 - CONCAT22(uVar10,sVar1)) * 4;
      local_44 = local_58;
      local_3c = local_58 + iVar5;
      iVar9 = (CONCAT22((short)((uint)iVar9 >> 0x10),sVar3) - CONCAT22(uVar10,sVar2)) * 4;
      local_28 = iVar5 - local_58;
      iVar5 = (int)(short)((short)iVar9 + (short)local_48);
      local_14 = iVar9 - local_48;
      psVar7[8] = (short)(iVar5 * 0x3ec5 + (short)local_3c * 0xc7c + 0x10000 >> 0x11);
      psVar7[0x38] = (short)(iVar5 * 0xc7c + (short)local_3c * -0x3ec5 + 0x10000 >> 0x11);
      unaff_EDI = (short)local_14 * 0x238e;
      local_50 = unaff_EDI;
      psVar4 = psVar4 + 8;
      iVar5 = (short)local_28 * 0x3537 + unaff_EDI + 0x10000;
      this = (void *)(iVar5 >> 0x11);
      psVar7[0x28] = (short)(iVar5 >> 0x11);
      psVar7[0x18] = (short)((short)local_14 * 0x3537 + (short)local_28 * -0x238e + 0x10000 >> 0x11)
      ;
      psVar7 = psVar7 + 1;
    }
    sVar8 = (short)local_38 + -1;
    local_38 = CONCAT22((short)((uint)local_38 >> 0x10),sVar8);
    psVar4 = local_d8;
    psVar7 = param_1;
  } while (sVar8 != 0);
  return;
}

/* 0041b9e0  FUN_0041b9e0  (analyzer) */
void __cdecl FUN_0041b9e0(int param_1,ushort *param_2)

{
  ushort *puVar1;
  int iVar2;
  int iVar3;
  ushort *puVar4;
  short sVar5;
  int iVar6;
  int iVar7;
  ushort local_d4 [64];
  int local_54;
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  
  local_14 = 2;
  puVar1 = param_2;
  puVar4 = local_d4;
  do {
    for (sVar5 = 0; sVar5 < 8; sVar5 = sVar5 + 1) {
      iVar3 = ((int)(short)*puVar1 + (int)(short)puVar1[4]) * 0xb505;
      iVar2 = ((int)(short)*puVar1 - (int)(short)puVar1[4]) * 0xb505;
      local_40 = (int)(short)puVar1[2];
      local_44 = local_40 * 0x61f8;
      local_48 = (short)puVar1[6] * 0x61f8;
      local_4c = local_40 * 0x61f8 + (short)puVar1[6] * -0xec83;
      local_48 = local_40 * 0xec83 + local_48;
      local_50 = iVar3 + local_48;
      iVar3 = iVar3 - local_48;
      iVar7 = local_4c + iVar2;
      local_38 = iVar2 - local_4c;
      local_44 = (int)(short)puVar1[3];
      local_24 = (local_44 + (short)puVar1[5]) * 0xb505 + 0x2000 >> 0xe;
      iVar2 = (local_44 - (short)puVar1[5]) * 0xb505 + 0x2000;
      local_48 = iVar2 >> 0xe;
      local_18 = local_48;
      local_2c = CONCAT22((short)(iVar2 >> 0x1e),puVar1[1]) * 4;
      local_28 = CONCAT22((short)((uint)local_2c >> 0x10),puVar1[7]) * 4;
      local_30 = local_2c + local_24;
      local_20 = local_2c - local_24;
      local_10 = local_28 + local_48;
      local_1c = local_28 - local_48;
      local_30._0_2_ = (short)(local_2c + local_24);
      local_10._0_2_ = (short)(local_28 + local_48);
      local_54 = (short)local_30 * 0x3ec5 + (short)local_10 * 0xc7c;
      local_3c = (short)local_30 * 0xc7c + (short)local_10 * -0x3ec5;
      local_20._0_2_ = (short)(local_2c - local_24);
      local_44 = (short)local_20 * 0x238e;
      local_1c._0_2_ = (short)(local_28 - local_48);
      local_34 = local_44 + (short)local_1c * 0x3537;
      iVar2 = (short)local_20 * 0x3537 + (short)local_1c * -0x238e;
      iVar6 = local_50 + local_54 + 0x10000;
      local_40 = iVar6 >> 0x11;
      *puVar4 = (ushort)(iVar6 >> 0x11);
      puVar4[0x38] = (ushort)((local_50 - local_54) + 0x10000 >> 0x11);
      iVar6 = iVar7 + iVar2 + 0x10000;
      local_48 = iVar6 >> 0x11;
      puVar4[8] = (ushort)(iVar6 >> 0x11);
      puVar4[0x30] = (ushort)((iVar7 - iVar2) + 0x10000 >> 0x11);
      puVar4[0x10] = (ushort)(local_38 + local_34 + 0x10000 >> 0x11);
      puVar4[0x28] = (ushort)((local_38 - local_34) + 0x10000 >> 0x11);
      puVar4[0x18] = (ushort)(local_3c + iVar3 + 0x10000 >> 0x11);
      puVar1 = puVar1 + 8;
      puVar4[0x20] = (ushort)((iVar3 - local_3c) + 0x10000 >> 0x11);
      puVar4 = puVar4 + 1;
    }
    sVar5 = (short)local_14 + -1;
    local_14 = CONCAT22((short)((uint)local_14 >> 0x10),sVar5);
    puVar1 = local_d4;
    puVar4 = param_2;
  } while (sVar5 != 0);
  for (sVar5 = 0; sVar5 < 0x40; sVar5 = sVar5 + 1) {
    iVar2 = *param_2 + 0x80;
    if ((short)iVar2 < 0) {
      iVar2 = local_14;
    }
    else if (0xff < (short)iVar2) {
      iVar2 = 0xff;
    }
    *(char *)(sVar5 + param_1) = (char)iVar2;
    param_2 = param_2 + 1;
  }
  return;
}

/* 0041bda0  FUN_0041bda0  (analyzer) */
void __cdecl FUN_0041bda0(short *param_1,undefined4 *param_2)

{
  short sVar1;
  short sVar2;
  short sVar3;
  short sVar4;
  int iVar5;
  short *psVar6;
  short asStack_10088 [32768];
  short local_88 [64];
  
  for (sVar4 = 0; sVar4 < 0x40; sVar4 = sVar4 + 1) {
    sVar1 = *(short *)((int)param_2 + (uint)(byte)(&DAT_00430436)[sVar4] * 2);
    sVar3 = *param_1 / 2;
    if (sVar1 < 0) {
      sVar3 = -sVar3;
    }
    sVar2 = *param_1;
    param_1 = param_1 + 1;
    local_88[sVar4] = (short)(sVar3 + sVar1) / sVar2;
  }
  psVar6 = local_88;
  for (iVar5 = 0x20; iVar5 != 0; iVar5 = iVar5 + -1) {
    *param_2 = *(undefined4 *)psVar6;
    psVar6 = (short *)((int)psVar6 + 4);
    param_2 = param_2 + 1;
  }
  for (iVar5 = 0; iVar5 != 0; iVar5 = iVar5 + -1) {
    *(undefined1 *)param_2 = *(undefined1 *)psVar6;
    psVar6 = (short *)((int)psVar6 + 1);
    param_2 = (undefined4 *)((int)param_2 + 1);
  }
  return;
}

/* 0041be20  FUN_0041be20  (analyzer) */
void __cdecl FUN_0041be20(short *param_1,short *param_2)

{
  int iVar1;
  short sVar2;
  short *psVar3;
  short *psVar4;
  short local_88 [64];
  
  FUN_00410a80(local_88,'\0',0x80);
  for (sVar2 = 0; sVar2 < 0x40; sVar2 = sVar2 + 1) {
    if (*param_2 != 0) {
      local_88[(byte)(&DAT_00430476)[sVar2]] = *param_2 * *param_1;
    }
    param_2 = param_2 + 1;
    param_1 = param_1 + 1;
  }
  psVar3 = local_88;
  psVar4 = param_2 + -0x40;
  for (iVar1 = 0x20; iVar1 != 0; iVar1 = iVar1 + -1) {
    *(undefined4 *)psVar4 = *(undefined4 *)psVar3;
    psVar3 = (short *)((int)psVar3 + 4);
    psVar4 = psVar4 + 2;
  }
  for (iVar1 = 0; iVar1 != 0; iVar1 = iVar1 + -1) {
    *(undefined1 *)psVar4 = *(undefined1 *)psVar3;
    psVar3 = (short *)((int)psVar3 + 1);
    psVar4 = (short *)((int)psVar4 + 1);
  }
  return;
}

/* 0041bea0  FUN_0041bea0  (analyzer) */
undefined4 FUN_0041bea0(int param_1)

{
  short sVar1;
  ushort uVar2;
  short sVar3;
  uint uVar4;
  undefined4 uVar5;
  undefined4 unaff_EBP;
  int iVar6;
  
  iVar6 = 0;
  uVar4 = 1 << ((byte)DAT_004313ac & 0xf);
  sVar3 = 0;
  do {
    if (DAT_004313ac == 0) {
      uVar4 = FUN_00418db0(1);
      sVar1 = (short)uVar4;
      uVar4 = 1 << ((byte)DAT_004313ac & 0xf);
    }
    else {
      DAT_004313ac = DAT_004313ac + -1;
      uVar4 = uVar4 >> 1 & 0x7fff;
      if ((short)uVar4 == 0) {
        uVar4 = 0x8000;
      }
      if (DAT_004313ac < 0x10) {
        uVar2 = (ushort)DAT_004313a8;
      }
      else {
        uVar2 = (ushort)((uint)DAT_004313a8 >> 0x10);
      }
      sVar1 = 0;
      if ((uVar2 & (ushort)uVar4) != 0) {
        sVar1 = 1;
      }
    }
    sVar3 = sVar3 + 1;
    iVar6 = (int)sVar1 + iVar6 * 2;
  } while (*(int *)(param_1 + 0x434 + sVar3 * 4) < iVar6);
  if (sVar3 < 0x11) {
    sVar3 = *(short *)(param_1 + 0x47c + sVar3 * 2) +
            ((short)iVar6 - *(short *)(param_1 + 0x412 + sVar3 * 2));
    return CONCAT22((short)((uint3)(int3)(char)((ushort)sVar3 >> 8) >> 8),
                    (ushort)*(byte *)(sVar3 + 0x12 + param_1));
  }
  uVar5 = FUN_00411270(0xffffffa3,unaff_EBP);
  return uVar5;
}

/* 0041bf80  FUN_0041bf80  (analyzer) */
void FUN_0041bf80(int param_1,short *param_2)

{
  char cVar1;
  sbyte sVar2;
  byte bVar3;
  short sVar4;
  undefined4 uVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  uint local_14;
  short local_10;
  
  FUN_00410a80(param_2,'\0',0x80);
  uVar5 = FUN_0041bea0(*(int *)(param_1 + 0xc));
  local_10 = (short)uVar5;
  if (local_10 != 0) {
    bVar3 = (byte)uVar5;
    if (DAT_004313ac < local_10) {
      uVar7 = FUN_00418db0(local_10);
    }
    else {
      uVar7 = (1 << (bVar3 & 0x1f)) - 1U & DAT_004313a8 >> ((char)DAT_004313ac - bVar3 & 0x1f);
      DAT_004313ac = DAT_004313ac - local_10;
    }
    local_10 = (short)uVar7;
    if ((uVar7 & 0xffff) < (uint)(1 << (bVar3 - 1 & 0x1f))) {
      local_10 = local_10 + (short)(-1 << (bVar3 & 0x1f)) + 1;
    }
  }
  local_10 = local_10 + *(short *)(param_1 + 0x16);
  uVar7 = 1;
  *(short *)(param_1 + 0x16) = local_10;
  *param_2 = local_10;
  do {
    if (0x3f < (uVar7 & 0xffff)) {
      return;
    }
    uVar6 = FUN_0041bea0(*(int *)(param_1 + 0x12));
    iVar8 = (int)(uVar6 & 0xffff) >> 4;
    local_14 = uVar6 & 0xf;
    if ((uVar6 & 0xf) == 0) {
      if (iVar8 != 0xf) {
        return;
      }
      uVar7 = uVar7 + 0xf;
    }
    else {
      uVar7 = uVar7 + iVar8;
      sVar4 = (short)local_14;
      sVar2 = (sbyte)local_14;
      if (DAT_004313ac < sVar4) {
        uVar6 = FUN_00418db0(sVar4);
      }
      else {
        cVar1 = (char)DAT_004313ac;
        DAT_004313ac = DAT_004313ac - sVar4;
        uVar6 = DAT_004313a8 >> (cVar1 - sVar2 & 0x1fU) & (1 << sVar2) - 1U;
      }
      sVar4 = (short)uVar6;
      if ((uVar6 & 0xffff) < (uint)(1 << (sVar2 - 1U & 0x1f))) {
        sVar4 = sVar4 + (short)(-1 << sVar2) + 1;
      }
      param_2[uVar7 & 0xffff] = sVar4;
    }
    uVar7 = uVar7 + 1;
  } while( true );
}

/* 0041c100  FUN_0041c100  (analyzer) */
void FUN_0041c100(int *param_1,ushort *param_2)

{
  short sVar1;
  byte *pbVar2;
  short sVar3;
  short sVar4;
  byte *pbVar5;
  byte *pbVar6;
  short sVar7;
  byte *local_20;
  byte *local_18;
  byte *local_14;
  
  if (2 < *param_2) {
    sVar3 = param_2[2] * param_2[3];
    pbVar2 = *(byte **)(param_2 + 4);
    pbVar5 = *(byte **)(param_2 + 6);
    pbVar6 = *(byte **)(param_2 + 8);
    local_20 = pbVar5;
    local_18 = pbVar6;
    local_14 = pbVar2;
    while (sVar3 = sVar3 + -1, -1 < sVar3) {
      sVar4 = (ushort)*pbVar2 + *(short *)(*param_1 + (uint)*pbVar6 * 2);
      if (sVar4 < 0) {
        sVar4 = 0;
      }
      else if (0xff < sVar4) {
        sVar4 = 0xff;
      }
      sVar1 = (short)(*(int *)(param_1[3] + (uint)*pbVar5 * 4) +
                      *(int *)(param_1[2] + (uint)*pbVar6 * 4) >> 0xe) + (ushort)*pbVar2;
      if (sVar1 < 0) {
        sVar1 = 0;
      }
      else if (0xff < sVar1) {
        sVar1 = 0xff;
      }
      sVar7 = (ushort)*pbVar2 + *(short *)(param_1[1] + (uint)*pbVar5 * 2);
      if (sVar7 < 0) {
        sVar7 = 0;
      }
      else if (0xff < sVar7) {
        sVar7 = 0xff;
      }
      pbVar2 = pbVar2 + 1;
      *local_14 = (byte)sVar4;
      pbVar5 = pbVar5 + 1;
      *local_18 = (byte)sVar7;
      pbVar6 = pbVar6 + 1;
      *local_20 = (byte)sVar1;
      local_18 = local_18 + 1;
      local_14 = local_14 + 1;
      local_20 = local_20 + 1;
    }
  }
  return;
}

/* 0041c250  FUN_0041c250  (analyzer) */
uint __cdecl FUN_0041c250(undefined4 param_1,int *param_2)

{
  short sVar1;
  uint uVar2;
  int iVar3;
  undefined2 extraout_var;
  int iVar4;
  undefined1 local_10 [4];
  
  local_10[0] = 0x3b;
  uVar2 = FUN_00413d20(param_2);
  if ((short)uVar2 == 0) {
    if ((short)param_2[6] == 0x18) {
      uVar2 = 0xffffffe6;
    }
    else {
      DAT_004313c4 = FUN_00410100(param_1,&DAT_00430124);
      if (DAT_004313c4 == 0) {
        return 0xfffffff6;
      }
      DAT_004313ce = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
      DAT_004313cc = ((short)param_2[4] - (short)param_2[3]) + 1;
      iVar3 = FUN_00411060(DAT_004313ce + 0x6fa0);
      if (iVar3 == 0) {
        uVar2 = 0xfffffff2;
      }
      else {
        uVar2 = FUN_0041c390((int)param_2);
        if ((short)uVar2 == 0) {
          sVar1 = FUN_0041fdba();
          uVar2 = CONCAT22(extraout_var,sVar1);
          if (sVar1 == 0) {
            if (DAT_004304c0 != 0) {
              uVar2 = FUN_0041c6b0(DAT_004313b8);
            }
            if ((short)uVar2 == 0) {
              iVar4 = FUN_00410520(local_10,1,1,DAT_004313c4);
              if (iVar4 != 1) {
                uVar2 = 0xfffffffd;
              }
            }
          }
        }
        FUN_004110a0(iVar3);
      }
      FUN_00410160(DAT_004313c4);
      if ((short)uVar2 != 0) {
        FUN_00410180(param_1);
      }
    }
  }
  return uVar2;
}

/* 0041c390  FUN_0041c390  (analyzer) */
undefined4 FUN_0041c390(int param_1)

{
  undefined2 uVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  int iVar4;
  short sVar5;
  undefined1 *puVar6;
  undefined4 *puVar7;
  short sVar8;
  undefined4 *puVar9;
  
  puVar2 = (undefined4 *)FUN_00411040(0x318,1);
  if (puVar2 == (undefined4 *)0x0) {
    uVar3 = 0xfffffff2;
  }
  else {
    puVar7 = &DAT_004304b8;
    puVar9 = puVar2;
    for (iVar4 = 0; iVar4 != 0; iVar4 = iVar4 + -1) {
      *puVar9 = *puVar7;
      puVar7 = puVar7 + 1;
      puVar9 = puVar9 + 1;
    }
    for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
      *(undefined1 *)puVar9 = *(undefined1 *)puVar7;
      puVar7 = (undefined4 *)((int)puVar7 + 1);
      puVar9 = (undefined4 *)((int)puVar9 + 1);
    }
    puVar7 = &DAT_004304bc;
    puVar9 = (undefined4 *)((int)puVar2 + 3);
    for (iVar4 = 0; iVar4 != 0; iVar4 = iVar4 + -1) {
      *puVar9 = *puVar7;
      puVar7 = puVar7 + 1;
      puVar9 = puVar9 + 1;
    }
    for (iVar4 = 3; uVar1 = DAT_004313ce, iVar4 != 0; iVar4 = iVar4 + -1) {
      *(undefined1 *)puVar9 = *(undefined1 *)puVar7;
      puVar7 = (undefined4 *)((int)puVar7 + 1);
      puVar9 = (undefined4 *)((int)puVar9 + 1);
    }
    *(undefined2 *)((int)puVar2 + 0x312) = DAT_004313ce;
    *(undefined2 *)((int)puVar2 + 6) = uVar1;
    uVar1 = DAT_004313cc;
    *(undefined2 *)(puVar2 + 0xc5) = DAT_004313cc;
    *(undefined2 *)(puVar2 + 2) = uVar1;
    *(undefined1 *)((int)puVar2 + 0x30d) = 0x2c;
    *(undefined1 *)((int)puVar2 + 10) = 0xf7;
    sVar8 = *(short *)(param_1 + 0x1e);
    if (0x100 < sVar8) {
      sVar8 = 0x100;
    }
    sVar5 = 0;
    if (0 < sVar8) {
      do {
        iVar4 = sVar5 * 3;
        puVar6 = (undefined1 *)((int)puVar2 + iVar4 + 0xd);
        *puVar6 = *(undefined1 *)(*(int *)(param_1 + 0x1a) + iVar4 + 2);
        puVar6[1] = *(undefined1 *)(*(int *)(param_1 + 0x1a) + 1 + iVar4);
        sVar5 = sVar5 + 1;
        puVar6[2] = *(undefined1 *)(*(int *)(param_1 + 0x1a) + iVar4);
      } while (sVar5 < sVar8);
    }
    uVar3 = DAT_004313c4;
    *(undefined1 *)((int)puVar2 + 0x317) = 8;
    FUN_00410520(puVar2,1,0x318,uVar3);
    FUN_004110a0(puVar2);
    uVar3 = 0;
  }
  return uVar3;
}

/* 0041c6b0  FUN_0041c6b0  (analyzer) */
undefined4 FUN_0041c6b0(char *param_1)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  char *pcVar4;
  uint local_14;
  uint local_10;
  uint local_c;
  
  local_10 = 0xfe21;
  if (param_1 != (char *)0x0) {
    uVar3 = 0xffffffff;
    pcVar4 = param_1;
    do {
      if (uVar3 == 0) break;
      uVar3 = uVar3 - 1;
      cVar1 = *pcVar4;
      pcVar4 = pcVar4 + 1;
    } while (cVar1 != '\0');
    local_14 = ~uVar3 - 1;
    if ((short)local_14 != 0) {
      FUN_00410520(&local_10,1,2,DAT_004313c4);
      while ((ushort)local_14 != 0) {
        local_c = local_14;
        if (0xff < (ushort)local_14) {
          local_c = 0xff;
        }
        local_14 = local_14 - local_c;
        FUN_00410520(&local_c,1,1,DAT_004313c4);
        iVar2 = FUN_00410520(param_1,1,(int)(short)local_c,DAT_004313c4);
        if (iVar2 != (short)local_c) {
          return 0xfffffffd;
        }
        param_1 = param_1 + (local_c & 0xffff);
      }
      FUN_00410520(&local_14,1,1,DAT_004313c4);
    }
  }
  return 0;
}

/* 0041c7b0  FUN_0041c7b0  (analyzer) */
int __cdecl FUN_0041c7b0(undefined4 param_1,int *param_2)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  void *this;
  ushort local_20;
  ushort uStack_1e;
  short local_14;
  
  iVar2 = FUN_00413d20(param_2);
  if ((short)iVar2 == 0) {
    if ((short)param_2[6] == 0x18) {
      return -0x1a;
    }
    iVar2 = FUN_0041c930(param_1,&local_20);
    if ((short)iVar2 != 0) {
      return iVar2;
    }
    DAT_004313c4 = FUN_00410100(param_1,&DAT_00430128);
    if (DAT_004313c4 == 0) {
      return -4;
    }
    DAT_004313cc = ((short)param_2[4] - (short)param_2[3]) + 1;
    if (uStack_1e < DAT_004313cc) {
      DAT_004313cc = uStack_1e;
    }
    DAT_004313ce = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
    if (local_20 < DAT_004313ce) {
      DAT_004313ce = local_20;
    }
    if ((local_14 < 4) || (8 < local_14)) {
      iVar2 = -0x11;
    }
    else {
      iVar3 = FUN_00411060(local_20 + 0x6f40);
      if (iVar3 == 0) {
        iVar2 = -0xe;
      }
      else {
        FUN_00410550(DAT_004313c4,DAT_004313c8,0);
        iVar2 = FUN_0041f920(this);
        FUN_004110a0(iVar3);
      }
    }
    FUN_00410160(DAT_004313c4);
    if ((short)iVar2 == 0) {
      if (*(int *)((int)param_2 + 0x1a) == 0) {
        uVar1 = 0;
      }
      else {
        iVar3 = FUN_0041cc90(param_1,*(int *)((int)param_2 + 0x1a));
        uVar1 = (undefined2)iVar3;
      }
      *(undefined2 *)((int)param_2 + 0x1e) = uVar1;
      *(byte *)(param_2 + 8) = *(byte *)(param_2 + 8) & 0xfe;
      if (*(short *)((int)param_2 + 0x1e) == 0) {
        FUN_00413e40((int)param_2);
      }
    }
  }
  return iVar2;
}

/* 0041c930  FUN_0041c930  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_0041c930(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  byte *pbVar4;
  byte *pbVar5;
  bool bVar6;
  bool bVar7;
  byte local_110 [5];
  undefined2 local_10b;
  undefined2 uStack_109;
  byte local_107;
  byte local_106;
  byte local_105;
  undefined4 local_10;
  
  local_10 = 0;
  DAT_004313d0 = 0;
  DAT_004313c0 = 0;
  _DAT_004313bc = 0;
  DAT_004313c4 = FUN_00410100(param_1,&DAT_00430128);
  if (DAT_004313c4 == 0) {
    local_10 = 0xfffffffc;
  }
  else {
    FUN_00410a80(param_2,'\0',0x12);
    FUN_004104f0(local_110,1,0x100,DAT_004313c4);
    iVar3 = 3;
    bVar6 = false;
    iVar2 = 0;
    bVar7 = true;
    pbVar4 = local_110;
    pbVar5 = (byte *)&DAT_004304b8;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      bVar6 = *pbVar4 < *pbVar5;
      bVar7 = *pbVar4 == *pbVar5;
      pbVar4 = pbVar4 + 1;
      pbVar5 = pbVar5 + 1;
    } while (bVar7);
    if (!bVar7) {
      iVar2 = (1 - (uint)bVar6) - (uint)(bVar6 != 0);
    }
    if (iVar2 == 0) {
      uVar1 = FUN_00410f60(local_110 + 3);
      param_2[7] = uVar1;
      param_2[2] = (short)((int)(uint)(local_106 & 0x70) >> 4) + 1;
      param_2[3] = (local_106 & 7) + 1;
      param_2[4] = (ushort)local_105;
      if ((local_106 & 0x80) != 0) {
        DAT_004313d0 = (short)(1 << (*(byte *)(param_2 + 3) & 0x1f)) * 3;
        DAT_004313c0 = 0xd;
      }
      iVar2 = FUN_0041cbb0(DAT_004313d0 + 0xd);
      if (iVar2 == -1) {
        local_10 = 0xffffffef;
      }
      else {
        FUN_00410550(DAT_004313c4,iVar2,0);
        FUN_004104f0(local_110,1,0x100,DAT_004313c4);
        *param_2 = local_10b;
        param_2[1] = uStack_109;
        param_2[5] = (short)((int)(uint)(local_107 & 0x40) >> 6);
        if ((local_107 & 0x80) != 0) {
          param_2[3] = (local_107 & 7) + 1;
          DAT_004313c0 = iVar2 + 10;
          DAT_004313d0 = (short)(1 << (*(byte *)(param_2 + 3) & 0x1f)) * 3;
          iVar2 = DAT_004313d0 + iVar2;
        }
        FUN_00410550(DAT_004313c4,iVar2 + 10,0);
        FUN_004104f0(param_2 + 6,1,1,DAT_004313c4);
        DAT_004313c8 = iVar2 + 0xb;
        param_2[8] = 8;
      }
    }
    else {
      local_10 = 0xffffffef;
    }
    FUN_00410160(DAT_004313c4);
  }
  return local_10;
}

/* 0041cb50  FUN_0041cb50  (analyzer) */
int FUN_0041cb50(int param_1)

{
  int iVar1;
  byte local_4 [4];
  
  do {
    FUN_00410550(DAT_004313c4,param_1,0);
    iVar1 = FUN_004104f0(local_4,1,1,DAT_004313c4);
    if (iVar1 != 1) {
      return -1;
    }
    param_1 = param_1 + local_4[0] + 1;
  } while (local_4[0] != 0);
  return param_1;
}

/* 0041cbb0  FUN_0041cbb0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_0041cbb0(int param_1)

{
  int iVar1;
  short sVar2;
  short sVar3;
  char acStackY_8108 [32752];
  char local_108 [256];
  
  FUN_00410550(DAT_004313c4,param_1,0);
  do {
    do {
      sVar2 = FUN_004104f0(local_108,1,0x100,DAT_004313c4);
      if (sVar2 < 1) {
        return -1;
      }
      sVar3 = 0;
    } while (sVar2 < 1);
    do {
      iVar1 = param_1 + sVar3;
      if (local_108[sVar3] == ',') {
        return iVar1;
      }
      if (local_108[sVar3] == '!') {
        FUN_00410550(DAT_004313c4,iVar1,0);
        FUN_004104f0(local_108,1,2,DAT_004313c4);
        if (local_108[1] == -2) {
          _DAT_004313bc = iVar1 + 2;
        }
        param_1 = FUN_0041cb50(iVar1 + 2);
        if (param_1 == -1) {
          return -1;
        }
        break;
      }
      sVar3 = sVar3 + 1;
    } while (sVar3 < sVar2);
  } while( true );
}

/* 0041cc90  FUN_0041cc90  (analyzer) */
int __cdecl FUN_0041cc90(undefined4 param_1,int param_2)

{
  int iVar1;
  short sVar2;
  int iVar3;
  int iVar4;
  short sVar5;
  undefined2 auStack_20 [6];
  short local_14;
  
  iVar3 = FUN_0041c930(param_1,auStack_20);
  if ((short)iVar3 == 0) {
    if ((local_14 < 4) || (8 < local_14)) {
      iVar3 = -0x11;
    }
    else {
      iVar4 = FUN_00411040((int)DAT_004313d0,1);
      if (iVar4 == 0) {
        return -0xe;
      }
      DAT_004313c4 = FUN_00410100(param_1,&DAT_00430128);
      iVar3 = 0;
      if (DAT_004313c4 != 0) {
        iVar3 = (int)DAT_004313d0 / 3;
        if (0x100 < (short)iVar3) {
          iVar3 = 0x100;
        }
        FUN_00410550(DAT_004313c4,DAT_004313c0,0);
        FUN_004104f0(iVar4,1,(int)DAT_004313d0,DAT_004313c4);
        sVar5 = (short)iVar3;
        FUN_00410a80(param_2,'\0',sVar5 * 3);
        sVar2 = 0;
        if (0 < sVar5) {
          do {
            iVar1 = sVar2 * 3;
            *(undefined1 *)(iVar1 + 2 + param_2) = *(undefined1 *)(iVar4 + iVar1);
            *(undefined1 *)(iVar1 + 1 + param_2) = *(undefined1 *)(iVar4 + 1 + iVar1);
            sVar2 = sVar2 + 1;
            *(undefined1 *)(iVar1 + param_2) = *(undefined1 *)(iVar4 + 2 + iVar1);
          } while (sVar2 < sVar5);
        }
        FUN_00410160(DAT_004313c4);
      }
      FUN_004110a0(iVar4);
    }
  }
  return iVar3;
}

/* 0041cdd0  FUN_0041cdd0  (analyzer) */
uint __cdecl FUN_0041cdd0(undefined4 param_1,int *param_2,ushort param_3)

{
  ushort uVar1;
  short sVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  undefined2 extraout_var;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  short local_18;
  
  uVar4 = FUN_00413e10(param_2);
  if ((short)uVar4 == 0) {
    uVar1 = *(ushort *)(param_2 + 6);
    if (((short)param_3 < 0) || (4 < param_3)) {
      uVar4 = 0xfffffff7;
    }
    else {
      DAT_0043144e = *(short *)(&DAT_00430790 + (short)param_3 * 2);
      FUN_0041d7a0((short)param_2[6],DAT_0043144e);
      if (DAT_0043144c == -9) {
        return 0xfffffff7;
      }
      DAT_004313d8 = FUN_00410100(param_1,&DAT_0043012c);
      if (DAT_004313d8 == 0) {
        return 0xfffffff6;
      }
      DAT_0043144a = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
      DAT_0043143e = ((short)param_2[4] - (short)param_2[3]) + 1;
      local_18 = (short)((int)(uint)uVar1 >> 3);
      if ((short)param_2[6] == 1) {
        sVar2 = (short)((int)(DAT_0043144a + 7) >> 3);
      }
      else {
        sVar2 = DAT_0043144a * local_18;
      }
      uVar4 = (uint)DAT_0043143e * (int)sVar2;
      if (uVar4 < 0x2f71) {
        DAT_00431450 = (short)uVar4 / sVar2;
        DAT_004313e4 = 1;
      }
      else {
        DAT_00431450 = (short)(0x2f70 / (ulonglong)(uint)(int)sVar2);
        DAT_004313e4 = (short)((int)((uVar4 - 1) + (int)(short)(DAT_00431450 * sVar2)) /
                              (int)(short)(DAT_00431450 * sVar2));
      }
      uVar4 = FUN_0041f670();
      if ((short)uVar4 == 0) {
        DAT_00431456 = 0;
        if (((*(int *)((int)param_2 + 0x1a) != 0) && ((short)param_2[6] == 8)) &&
           ((*(ushort *)(param_2 + 8) & 1) == 0)) {
          DAT_00431456 = *(short *)((int)param_2 + 0x1e) * 3;
        }
        FUN_00410550(DAT_004313d8,DAT_004313e4 * 8 + 0x10c + DAT_00431456 * 2,0);
        if ((DAT_0043144c == 7) || (DAT_0043144c == 10)) {
          iVar5 = FUN_00411060((uint)DAT_0043144a * (int)local_18 + 0x6fa0);
          if (iVar5 == 0) {
            uVar4 = 0xfffffff2;
          }
          else {
            uVar3 = FUN_004204d5();
            uVar4 = CONCAT22(extraout_var,uVar3);
            FUN_004110a0(iVar5);
          }
        }
        else {
          uVar4 = FUN_0041d080(extraout_ECX,extraout_EDX,(int)param_2,(int)sVar2);
        }
        if ((short)uVar4 == 0) {
          FUN_0041d510((int)param_2);
        }
        FUN_004110a0(DAT_004313f0);
      }
      FUN_00410160(DAT_004313d8);
      if ((short)uVar4 != 0) {
        FUN_00410180(param_1);
      }
    }
  }
  return uVar4;
}

/* 0041d080  FUN_0041d080  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __fastcall FUN_0041d080(undefined4 param_1,undefined4 param_2,int param_3,uint param_4)

{
  byte *pbVar1;
  short sVar2;
  undefined4 uVar3;
  byte *pbVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  short sVar9;
  byte *pbVar10;
  ushort uVar11;
  byte *pbVar12;
  uint uVar13;
  bool bVar14;
  ushort *in_stack_ffffffd0;
  int local_2c [2];
  short local_24;
  uint local_18;
  undefined4 local_14;
  
  sVar9 = *(short *)(param_3 + 0xc);
  uVar3 = FUN_00420aa6(param_1,param_2,(char)in_stack_ffffffd0);
  _DAT_00431440 = (ushort)uVar3;
  if (_DAT_00431440 == 0) {
    sVar2 = (short)param_4;
    DAT_004313de = 0x2f70 - (ushort)(byte)(&DAT_00430799)[DAT_0043144c] * sVar2;
    DAT_004313dc = _DAT_00431440;
    DAT_004313e6 = _DAT_00431440;
    DAT_004313d4 = FUN_00411040((uint)(byte)(&DAT_004307a2)[DAT_0043144c] * (param_4 + 4) + 0x2f70 &
                                0xffff,1);
    if (DAT_004313d4 == 0) {
      return 0xfffffff2;
    }
    local_18 = param_4;
    local_24 = 0;
    if ((((DAT_0043144c != 8) && (DAT_0043144c != 9)) || (local_18 = 0, DAT_0043144c != 9)) ||
       (local_14 = FUN_0041d8e0(local_2c + -1), (short)local_14 != -0xe)) {
      pbVar1 = (byte *)(DAT_004313d4 + 0x2f70);
      pbVar4 = (byte *)(DAT_004313d4 + sVar2 + 0x2f74);
      uVar11 = 0;
      if (DAT_0043143e != 0) {
        do {
          bVar14 = (int)(uint)uVar11 % (int)DAT_00431450 == 0;
          if ((bVar14) || (DAT_004313de <= DAT_004313dc)) {
            if ((bVar14) && (DAT_0043144c == 9)) {
              if (DAT_004313e6 != 0) {
                FUN_0041d800(0x18,0x1001);
                FUN_0041d800(7,0);
              }
              DAT_00431438 = 0;
              DAT_0043143c = 0;
              *in_stack_ffffffd0 = DAT_0043144a;
            }
            iVar8 = (int)(short)DAT_004313dc;
            iVar5 = FUN_00410520(DAT_004313d4,1,iVar8,DAT_004313d8);
            if (iVar5 != iVar8) {
              local_14 = 0xfffffffd;
              goto LAB_0041d4d4;
            }
            if (bVar14) {
              uVar3 = FUN_00410570(DAT_004313d8);
              iVar5 = (int)(short)DAT_004313e6;
              DAT_004313e6 = DAT_004313e6 + 1;
              *(undefined4 *)(DAT_004313ec + iVar5 * 4) = uVar3;
            }
            DAT_004313dc = 0;
          }
          iVar5 = (int)sVar9;
          sVar9 = sVar9 + 1;
          local_14 = (**(code **)(param_3 + 0x22))
                               (param_3,pbVar1,(int)*(short *)(param_3 + 10),iVar5,
                                (int)(short)DAT_0043144a);
          if ((short)local_14 != 0) goto LAB_0041d4d4;
          if (DAT_0043144c == 3) {
            uVar7 = (uint)DAT_004313dc;
            pbVar10 = pbVar1;
            uVar13 = DAT_004313d4;
LAB_0041d41d:
            pbVar12 = (byte *)(uVar13 + uVar7);
            for (uVar6 = (uint)(int)sVar2 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
              *(undefined4 *)pbVar12 = *(undefined4 *)pbVar10;
              pbVar10 = pbVar10 + 4;
              pbVar12 = pbVar12 + 4;
            }
            for (uVar7 = param_4 & 3; uVar7 != 0; uVar7 = uVar7 - 1) {
              *pbVar12 = *pbVar10;
              pbVar10 = pbVar10 + 1;
              pbVar12 = pbVar12 + 1;
            }
          }
          else if (DAT_0043144c == 4) {
            pbVar10 = pbVar1;
            pbVar12 = (byte *)(DAT_004313dc + DAT_004313d4);
            for (uVar7 = (uint)(int)sVar2 >> 2; uVar7 != 0; uVar7 = uVar7 - 1) {
              *(undefined4 *)pbVar12 = *(undefined4 *)pbVar10;
              pbVar10 = pbVar10 + 4;
              pbVar12 = pbVar12 + 4;
            }
            for (uVar7 = param_4 & 3; uVar7 != 0; uVar7 = uVar7 - 1) {
              *pbVar12 = *pbVar10;
              pbVar10 = pbVar10 + 1;
              pbVar12 = pbVar12 + 1;
            }
            FUN_004209a5((undefined1 *)(DAT_004313dc + DAT_004313d4),DAT_0043144a);
          }
          else if (DAT_0043144c == 6) {
            local_18 = FUN_00414240((char *)(DAT_004313dc + DAT_004313d4),(char *)pbVar1,sVar2);
          }
          else {
            FUN_00414100(DAT_0043144a,(byte)*(undefined2 *)(param_3 + 10),(char *)pbVar1,pbVar4);
            if (DAT_0043144c == 5) {
              local_18 = FUN_00414240((char *)(DAT_004313dc + DAT_004313d4),(char *)pbVar4,sVar2);
            }
            else if (DAT_0043144c == 8) {
              FUN_0041d9d0(DAT_0043144a,(int)pbVar4);
            }
            else {
              if (DAT_0043144c != 9) {
                uVar13 = (uint)DAT_004313dc;
                uVar7 = DAT_004313d4;
                pbVar10 = pbVar4;
                goto LAB_0041d41d;
              }
              FUN_0041dae0(local_2c + -1,DAT_0043144a,(int)pbVar4);
            }
          }
          DAT_004313dc = DAT_004313dc + (short)local_18;
          uVar11 = uVar11 + 1;
        } while (uVar11 < DAT_0043143e);
      }
      if (DAT_004313dc != 0) {
        if (DAT_0043144c == 9) {
          FUN_0041d800(0x18,0x1001);
          FUN_0041d800(7,0);
        }
        iVar8 = (int)(short)DAT_004313dc;
        iVar5 = FUN_00410520(DAT_004313d4,1,iVar8,DAT_004313d8);
        if (iVar5 == iVar8) {
          uVar3 = FUN_00410570(DAT_004313d8);
          *(undefined4 *)(DAT_004313ec + (short)DAT_004313e6 * 4) = uVar3;
        }
        else {
          local_14 = 0xfffffffd;
        }
      }
    }
  }
  else {
    local_14 = 0xfffffffd;
    if (_DAT_00431440 == 0xffa5) {
      local_14 = 0xffffffd4;
    }
  }
LAB_0041d4d4:
  if (local_24 != 0) {
    FUN_004110a0(in_stack_ffffffd0);
  }
  FUN_004110a0(DAT_004313d4);
  return local_14;
}

/* 0041d510  FUN_0041d510  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_0041d510(int param_1)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  ushort *puVar4;
  int iVar5;
  int iVar6;
  undefined4 local_14;
  undefined2 local_10;
  
  local_10 = 0x11;
  uVar1 = 0;
  if (DAT_004313e4 != 0) {
    do {
      uVar2 = uVar1 + 1;
      DAT_004313f0[uVar1] = DAT_004313ec[uVar1 + 1] - DAT_004313ec[uVar1];
      uVar1 = uVar2;
    } while (uVar2 < DAT_004313e4);
  }
  iVar5 = 0x10c;
  FUN_00410550(DAT_004313d8,0x10c,0);
  uVar2 = DAT_004313e4;
  _DAT_004306ae = (uint)DAT_0043144a;
  uVar1 = *(ushort *)(param_1 + 0x18);
  _DAT_004306ba = (uint)DAT_0043143e;
  _DAT_004306c2 = 1;
  if (uVar1 == 0x18) {
    _DAT_004306c2 = 3;
    uVar1 = 0xf6;
  }
  _DAT_004306c6 = (uint)uVar1;
  _DAT_004306d2 = (uint)DAT_0043144e;
  if (*(short *)(param_1 + 0x18) == 0x18) {
    _DAT_004306de = 2;
  }
  else if ((DAT_0043144c == 8) || (DAT_0043144c == 9)) {
    _DAT_004306de = 0;
  }
  else if (DAT_00431456 == 0) {
    _DAT_004306de = 1;
  }
  else {
    _DAT_004306de = 3;
  }
  _DAT_004306f2 = (int)(short)DAT_004313e4;
  _DAT_00430716 = _DAT_004306f2;
  if (DAT_004313e4 == 1) {
    local_14 = *DAT_004313ec;
    iVar6 = *DAT_004313f0;
  }
  else {
    iVar3 = (DAT_004313e4 & 0x3fff) << 2;
    local_14 = 0x10c;
    FUN_00410520(DAT_004313ec,1,iVar3,DAT_004313d8);
    iVar5 = (uVar2 & 0x3fff) * 4;
    iVar6 = iVar5 + 0x10c;
    iVar5 = iVar6 + iVar5;
    FUN_00410520(DAT_004313f0,1,iVar3,DAT_004313d8);
  }
  _DAT_004306f6 = local_14;
  if (*(short *)(param_1 + 0x18) == 0x18) {
    _DAT_00430702 = 3;
  }
  else {
    _DAT_00430702 = 1;
  }
  _DAT_0043070e = (int)DAT_00431450;
  _DAT_0043071a = iVar6;
  if ((*(short *)(param_1 + 0x18) == 8) && (DAT_00431456 != 0)) {
    _DAT_0043075e = (int)DAT_00431456;
    uVar1 = DAT_00431456 * 2;
    local_10 = 0x12;
    _DAT_0043075a = 0x30140;
    _DAT_00430762 = iVar5;
    puVar4 = (ushort *)FUN_00411060((uint)uVar1);
    if (puVar4 != (ushort *)0x0) {
      FUN_0041f7c0(*(int *)(param_1 + 0x1a),puVar4,1);
      FUN_00410520(puVar4,1,(uint)uVar1,DAT_004313d8);
      FUN_004110a0(puVar4);
    }
  }
  else {
    _DAT_0043075a = 0;
  }
  _DAT_0043068c = local_10;
  FUN_00410550(DAT_004313d8,0,0);
  FUN_00410520(&DAT_00430684,1,0x10c,DAT_004313d8);
  return;
}

/* 0041d7a0  FUN_0041d7a0  (analyzer) */
void __cdecl FUN_0041d7a0(short param_1,short param_2)

{
  short *psVar1;
  
  if (param_1 == 8) {
    psVar1 = &DAT_004307c6;
  }
  else if (param_1 == 0x18) {
    psVar1 = &DAT_004307d2;
  }
  else {
    psVar1 = &DAT_004307ac;
  }
  while( true ) {
    if (*psVar1 == -1) {
      DAT_0043144c = 0xfff7;
      return;
    }
    if (param_2 == *psVar1) break;
    psVar1 = (short *)((int)psVar1 + 3);
  }
  DAT_0043144c = (ushort)*(byte *)(psVar1 + 1);
  return;
}

/* 0041d800  FUN_0041d800  (analyzer) */
void FUN_0041d800(short param_1,ushort param_2)

{
  undefined1 uVar1;
  int iVar2;
  uint uVar3;
  short sVar4;
  int iVar5;
  uint uVar6;
  undefined4 in_stack_fffffff0;
  
  if (param_1 != 0) {
    sVar4 = param_1 + DAT_0043143c;
    uVar3 = ((uint)param_2 & (1 << ((byte)param_1 & 0x1f)) - 1U) << (0x20U - (char)sVar4 & 0x1f) |
            DAT_00431438;
    for (; 7 < sVar4; sVar4 = sVar4 + -8) {
      if (0x2f5f < DAT_004313dc) {
        iVar5 = (int)(short)DAT_004313dc;
        iVar2 = FUN_00410520(DAT_004313d4,1,iVar5,DAT_004313d8);
        if (iVar2 != iVar5) {
          FUN_00411270(0xfffffffd,in_stack_fffffff0);
          return;
        }
        DAT_004313dc = 0;
      }
      uVar1 = (undefined1)(uVar3 >> 0x18);
      in_stack_fffffff0 = CONCAT31((int3)((uint)in_stack_fffffff0 >> 8),uVar1);
      uVar6 = (uint)DAT_004313dc;
      DAT_004313dc = DAT_004313dc + 1;
      uVar3 = uVar3 << 8;
      *(undefined1 *)(DAT_004313d4 + uVar6) = uVar1;
    }
    DAT_00431438 = uVar3;
    DAT_0043143c = sVar4;
  }
  return;
}

/* 0041d8e0  FUN_0041d8e0  (analyzer) */
undefined4 FUN_0041d8e0(int *param_1)

{
  short sVar1;
  int iVar2;
  
  sVar1 = DAT_0043144a + 1;
  *(short *)(param_1 + 3) = sVar1;
  if (0x2000 < sVar1) {
    *(undefined2 *)(param_1 + 3) = 0x2000;
  }
  iVar2 = FUN_00411060((short)param_1[3] * 4);
  *param_1 = iVar2;
  if (iVar2 == 0) {
    return 0xfffffff2;
  }
  *(int *)((int)param_1 + 6) = iVar2 + (short)param_1[3] * 2;
  *(short *)*param_1 = DAT_0043144a;
  *(undefined2 *)(param_1 + 1) = 1;
  return 0;
}

/* 0041d940  FUN_0041d940  (analyzer) */
void FUN_0041d940(ushort param_1,int param_2,int param_3)

{
  short sVar1;
  ushort uVar2;
  undefined4 in_stack_fffffff0;
  uint uVar3;
  
  uVar2 = 0;
  uVar3 = CONCAT22((short)((uint)in_stack_fffffff0 >> 0x10),1);
  *(undefined2 *)(param_2 + 10) = 0;
  if (0 < (short)param_1) {
    do {
      sVar1 = FUN_004209c4(param_1,param_3,uVar2,(short)uVar3);
      uVar2 = uVar2 + sVar1;
      if (*(short *)(param_2 + 0xc) <= *(short *)(param_2 + 10)) {
        FUN_00411270(0xffffffa5,uVar3);
        return;
      }
      sVar1 = *(short *)(param_2 + 10);
      *(short *)(param_2 + 10) = sVar1 + 1;
      *(ushort *)(*(int *)(param_2 + 6) + sVar1 * 2) = uVar2;
      uVar3 = uVar3 ^ 1;
    } while ((short)uVar2 < (short)param_1);
  }
  return;
}

/* 0041d9d0  FUN_0041d9d0  (analyzer) */
void FUN_0041d9d0(ushort param_1,int param_2)

{
  bool bVar1;
  ushort uVar2;
  undefined *puVar3;
  int iVar4;
  byte *pbVar5;
  int iVar6;
  uint uVar7;
  ushort local_14;
  int local_10;
  
  local_10 = 0;
  DAT_0043143c = 0;
  local_14 = 1;
  DAT_00431438 = 0;
  if (0 < (short)param_1) {
    do {
      uVar2 = FUN_004209c4(param_1,param_2,(ushort)local_10,local_14);
      uVar7 = (uint)uVar2;
      bVar1 = false;
      local_10 = local_10 + uVar7;
      if (local_14 == 1) {
        puVar3 = &DAT_004304d0;
      }
      else {
        puVar3 = &DAT_004305a0;
      }
      do {
        iVar4 = (int)(short)uVar7;
        if (iVar4 < 0xa00) {
          if (iVar4 < 0x40) {
            iVar4 = iVar4 * 2;
            bVar1 = true;
          }
          else {
            iVar6 = iVar4 + -0x40 >> 0x1f;
            iVar6 = (int)((iVar4 + -0x40 + iVar6 * -0x40) - (uint)(iVar6 << 5 < 0)) >> 6;
            iVar4 = (short)iVar6 * 2 + 0x80;
            uVar7 = uVar7 - (iVar6 * 0x40 + 0x40);
          }
          pbVar5 = puVar3 + iVar4;
        }
        else {
          uVar7 = uVar7 - 0xa00;
          pbVar5 = puVar3 + 0xce;
        }
        FUN_0041d800((ushort)pbVar5[1],(ushort)*pbVar5);
      } while (!bVar1);
      local_14 = local_14 ^ 1;
    } while ((short)(ushort)local_10 < (short)param_1);
  }
  FUN_0041d800(7,0);
  return;
}

/* 0041dae0  FUN_0041dae0  (analyzer) */
void FUN_0041dae0(int *param_1,ushort param_2,int param_3)

{
  ushort uVar1;
  short sVar2;
  bool bVar3;
  short sVar4;
  short sVar5;
  bool bVar6;
  short sVar7;
  int iVar8;
  undefined *puVar9;
  int iVar10;
  byte *pbVar11;
  short sVar12;
  uint uVar13;
  short sVar14;
  int iVar15;
  ushort *puVar16;
  undefined4 *puVar17;
  short sVar18;
  undefined4 *puVar19;
  uint local_3c;
  uint local_34;
  uint local_1c;
  uint local_14;
  
  FUN_0041d940(param_2,(int)param_1,param_3);
  sVar4 = 0;
  sVar2 = 0;
  bVar3 = true;
  uVar13 = 0xffffffff;
  sVar12 = 1;
  sVar5 = 1;
  if ((short)param_2 < 0) {
LAB_0041dd53:
    sVar2 = *(short *)((int)param_1 + 10);
    puVar17 = *(undefined4 **)((int)param_1 + 6);
    puVar19 = (undefined4 *)*param_1;
    for (uVar13 = ((int)sVar2 & 0x7fffffffU) >> 1; uVar13 != 0; uVar13 = uVar13 - 1) {
      *puVar19 = *puVar17;
      puVar17 = puVar17 + 1;
      puVar19 = puVar19 + 1;
    }
    for (uVar13 = (byte)((char)sVar2 * '\x02') & 0xffffff03; uVar13 != 0; uVar13 = uVar13 - 1) {
      *(undefined1 *)puVar19 = *(undefined1 *)puVar17;
      puVar17 = (undefined4 *)((int)puVar17 + 1);
      puVar19 = (undefined4 *)((int)puVar19 + 1);
    }
    *(undefined2 *)(param_1 + 1) = *(undefined2 *)((int)param_1 + 10);
    return;
  }
LAB_0041db29:
  local_1c = (uint)DAT_0043144a;
  sVar14 = sVar12;
  sVar7 = sVar5;
  if (bVar3) {
    sVar14 = sVar2;
    sVar7 = sVar4;
  }
  for (; sVar18 = (short)uVar13, local_3c = local_1c, local_34 = local_1c,
      sVar14 < (short)param_1[1]; sVar14 = sVar14 + 2) {
    puVar16 = (ushort *)(sVar14 * 2 + *param_1);
    uVar1 = *puVar16;
    local_3c = (uint)uVar1;
    if (sVar18 < (short)uVar1) {
      if (sVar14 + 1 < (int)(short)param_1[1]) {
        local_34 = (uint)puVar16[1];
      }
      break;
    }
  }
  do {
    local_14 = local_1c;
    if (*(short *)((int)param_1 + 10) <= sVar7) break;
    puVar16 = (ushort *)(*(int *)((int)param_1 + 6) + sVar7 * 2);
    uVar1 = *puVar16;
    local_14 = (uint)uVar1;
    if (sVar18 < (short)uVar1) {
      if (sVar7 + 1 < (int)*(short *)((int)param_1 + 10)) {
        local_1c = (uint)puVar16[1];
      }
      break;
    }
    sVar7 = sVar7 + 2;
  } while( true );
  if (bVar3) {
    sVar2 = sVar14;
    sVar14 = sVar12;
    sVar4 = sVar7;
    sVar7 = sVar5;
  }
  if ((short)local_34 < (short)local_14) {
    FUN_0041d800((ushort)DAT_0043067f,(ushort)DAT_0043067e);
    local_14 = local_34;
  }
  else {
    iVar8 = (int)(short)((short)local_3c - (short)local_14);
    if ((iVar8 < -3) || (3 < iVar8)) {
      iVar8 = local_14 - uVar13;
      FUN_0041d800((ushort)DAT_00430681,(ushort)DAT_00430680);
      sVar12 = 2;
      if (sVar18 == -1) {
        iVar8 = iVar8 + -1;
      }
      do {
        bVar6 = false;
        if (bVar3) {
          puVar9 = &DAT_004304d0;
        }
        else {
          puVar9 = &DAT_004305a0;
        }
        do {
          iVar10 = (int)(short)iVar8;
          if (iVar10 < 0xa00) {
            if (iVar10 < 0x40) {
              iVar10 = iVar10 * 2;
              bVar6 = true;
            }
            else {
              iVar15 = iVar10 + -0x40 >> 0x1f;
              iVar15 = (int)((iVar10 + -0x40 + iVar15 * -0x40) - (uint)(iVar15 << 5 < 0)) >> 6;
              iVar10 = (short)iVar15 * 2 + 0x80;
              iVar8 = iVar8 - (iVar15 * 0x40 + 0x40);
            }
            pbVar11 = puVar9 + iVar10;
          }
          else {
            iVar8 = iVar8 + -0xa00;
            pbVar11 = puVar9 + 0xce;
          }
          FUN_0041d800((ushort)pbVar11[1],(ushort)*pbVar11);
        } while (!bVar6);
        sVar12 = sVar12 + -1;
        bVar3 = (bool)(bVar3 ^ 1);
        iVar8 = local_1c - local_14;
      } while (0 < sVar12);
      local_14 = local_1c;
    }
    else {
      FUN_0041d800((ushort)(byte)(&DAT_00430677)[iVar8 * 2],(ushort)(byte)(&DAT_00430676)[iVar8 * 2]
                  );
      bVar3 = (bool)(bVar3 ^ 1);
    }
  }
  uVar13 = local_14;
  sVar12 = sVar14;
  sVar5 = sVar7;
  if ((short)param_2 <= (short)local_14) goto LAB_0041dd53;
  goto LAB_0041db29;
}

/* 0041dd80  FUN_0041dd80  (analyzer) */
uint __cdecl FUN_0041dd80(undefined4 param_1,int *param_2)

{
  uint uVar1;
  void *this;
  int iVar2;
  int iVar3;
  undefined4 uStack_24;
  ushort uStack_20;
  ushort uStack_1e;
  ushort local_1a;
  int local_10;
  
  uVar1 = FUN_00413e10(param_2);
  if ((short)uVar1 == 0) {
    FUN_00410a80(&DAT_004313d4,'\0',0x10);
    FUN_00410a80(&DAT_004313e4,'\0',0x10);
    uVar1 = FUN_0041ef30(param_1,&uStack_24);
    if ((short)uVar1 == 0) {
      DAT_004313d8 = FUN_00410100(param_1,&DAT_00430130);
      if (DAT_004313d8 == 0) {
        return 0xfffffffc;
      }
      DAT_0043143e = ((short)param_2[4] - (short)param_2[3]) + 1;
      if (uStack_20 < DAT_0043143e) {
        DAT_0043143e = uStack_20;
      }
      DAT_0043144a = (*(short *)((int)param_2 + 0xe) - *(short *)((int)param_2 + 10)) + 1;
      if (uStack_24._2_2_ < DAT_0043144a) {
        DAT_0043144a = uStack_24._2_2_;
      }
      uVar1 = FUN_0041ee10();
      if ((short)uVar1 == 0) {
        uVar1 = FUN_0041ecd0((int)param_2,(int)&uStack_24);
        if ((short)uVar1 == 0) {
          iVar2 = (uint)local_1a * (uint)uStack_24._2_2_ * (uint)uStack_1e + 7;
          iVar3 = iVar2 >> 0x1f;
          if ((DAT_0043144c == 7) || (DAT_0043144c == 10)) {
            iVar2 = FUN_00411060((int)(short)((int)(uint)*(ushort *)(param_2 + 6) >> 3) *
                                 (uint)uStack_24._2_2_ + 0x6f40);
            if (iVar2 == 0) {
              uVar1 = 0xfffffff2;
            }
            else {
              uVar1 = FUN_0042012a();
              FUN_004110a0(iVar2);
            }
          }
          else {
            uVar1 = FUN_0041dfe0(this,(int)param_2,
                                 (int)(short)((int)((iVar2 + iVar3 * -8) - (uint)(iVar3 << 2 < 0))
                                             >> 3),(int)&uStack_24);
          }
        }
        FUN_004110a0(DAT_004313f0);
      }
      FUN_00410160(DAT_004313d8);
      if ((short)uVar1 == 0) {
        if (*(int *)((int)param_2 + 0x1a) == 0) {
          local_10 = 0;
        }
        else {
          iVar2 = FUN_0041f6b0(param_1,*(int *)((int)param_2 + 0x1a));
          local_10 = (int)(short)iVar2;
        }
        *(short *)((int)param_2 + 0x1e) = (short)local_10;
        *(byte *)(param_2 + 8) = *(byte *)(param_2 + 8) & 0xfe;
        if (*(short *)((int)param_2 + 0x1e) == 0) {
          FUN_00413e40((int)param_2);
        }
      }
    }
  }
  return uVar1;
}

/* 0041dfe0  FUN_0041dfe0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __thiscall FUN_0041dfe0(void *this,int param_1,uint param_2,int param_3)

{
  byte *pbVar1;
  short sVar2;
  undefined4 uVar3;
  int iVar4;
  undefined2 extraout_var;
  int iVar5;
  uint uVar6;
  undefined4 uVar7;
  byte *pbVar8;
  byte *pbVar9;
  undefined4 in_stack_ffffffc0;
  int aiStack_3c [2];
  short local_34;
  int local_30;
  int local_2c;
  int local_28;
  int iStack_24;
  byte *local_20;
  undefined4 local_1c;
  uint local_18;
  uint local_14;
  int local_10;
  
  local_10 = CONCAT22((short)((uint)param_1 >> 0x10),*(undefined2 *)(param_1 + 0xc));
  uVar7 = 0;
  local_1c = 1;
  uVar3 = FUN_00420aa6(this,1,(char)in_stack_ffffffc0);
  _DAT_00431440 = (short)uVar3;
  if (_DAT_00431440 == 0) {
    local_34 = 0;
    DAT_0043143c = 0;
    if (*(ushort *)(param_1 + 0x18) == 1) {
      local_14 = (int)(DAT_0043144a + 7) >> 3;
    }
    else {
      local_14 = ((int)(uint)*(ushort *)(param_1 + 0x18) >> 3) * (uint)DAT_0043144a;
    }
    iVar4 = (int)DAT_0043144c;
    iVar5 = (uint)(byte)(&DAT_004307da)[iVar4] * (param_2 + 4);
    uVar6 = iVar5 + 0x2f70;
    if (((iVar4 == 8) || (iVar4 == 9)) || (iVar4 == 0xc)) {
      uVar6 = iVar5 + 0x6ff0;
    }
    DAT_004313d4 = FUN_00411040(uVar6 & 0xffff,1);
    if (DAT_004313d4 == 0) {
      return 0xfffffff2;
    }
    local_20 = (byte *)(DAT_004313d4 + 0x2f70);
    sVar2 = (short)(param_2 + 4);
    pbVar1 = (byte *)(DAT_004313d4 + sVar2 + 0x2f70);
    local_18 = param_2;
    if (((DAT_0043144c == 8) || (DAT_0043144c == 9)) || (DAT_0043144c == 0xc)) {
      local_18 = 0;
      local_1c = 0;
      iVar4 = sVar2 * 2;
      local_30 = DAT_004313d4 + iVar4 + 0x2f70;
      local_2c = DAT_004313d4 + iVar4 + 0x4f70;
      FUN_0041e640('\r',0x68,local_30,0x4304d0);
      FUN_0041e640('\r',0x68,local_2c,0x4305a0);
      if (DAT_0043144c == 9) {
        local_28 = DAT_004313d4 + iVar4 + 0x6f70;
        FUN_0041e640('\a',9,local_28,0x430670);
        uVar7 = FUN_0041d8e0(aiStack_3c + -1);
        if ((short)uVar7 == -0xe) goto LAB_0041e41f;
      }
    }
    while( true ) {
      DAT_0043143e = DAT_0043143e + -1;
      if (DAT_0043143e == -1) break;
      if (DAT_004313de <= DAT_004313dc) {
        FUN_0041e4a0((ushort)param_2);
      }
      pbVar8 = local_20;
      switch(DAT_0043144c) {
      case 1:
        pbVar8 = (byte *)((uint)DAT_004313dc + DAT_004313d4);
        pbVar9 = pbVar1;
        for (uVar6 = (uint)(int)(short)(ushort)param_2 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
          *(undefined4 *)pbVar9 = *(undefined4 *)pbVar8;
          pbVar8 = pbVar8 + 4;
          pbVar9 = pbVar9 + 4;
        }
        for (uVar6 = param_2 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
          *pbVar9 = *pbVar8;
          pbVar8 = pbVar8 + 1;
          pbVar9 = pbVar9 + 1;
        }
        goto LAB_0041e339;
      case 2:
        sVar2 = FUN_004208c9(local_20,(uint)DAT_004313dc + DAT_004313d4,(int)(short)(ushort)param_2,
                             DAT_00431442);
        local_18 = CONCAT22(extraout_var,sVar2);
        break;
      case 4:
        FUN_004209a5((undefined1 *)((uint)DAT_004313dc + DAT_004313d4),DAT_0043144a);
      case 3:
        pbVar8 = (byte *)((uint)DAT_004313dc + DAT_004313d4);
        pbVar9 = local_20;
        for (uVar6 = local_14 >> 2 & 0x3fff; uVar6 != 0; uVar6 = uVar6 - 1) {
          *(undefined4 *)pbVar9 = *(undefined4 *)pbVar8;
          pbVar8 = pbVar8 + 4;
          pbVar9 = pbVar9 + 4;
        }
        for (uVar6 = local_14 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
          *pbVar9 = *pbVar8;
          pbVar8 = pbVar8 + 1;
          pbVar9 = pbVar9 + 1;
        }
        break;
      case 5:
        local_18 = FUN_00414480(pbVar1,(byte *)((uint)DAT_004313dc + DAT_004313d4),
                                (int)(short)(ushort)param_2);
        goto LAB_0041e339;
      case 6:
      case 0xb:
        iStack_24 = (int)(short)(ushort)param_2;
        local_18 = FUN_00414480(local_20,(byte *)((uint)DAT_004313dc + DAT_004313d4),iStack_24);
        if (DAT_0043144c == 0xb) {
          pbVar9 = pbVar1;
          for (uVar6 = (uint)(int)(short)(ushort)param_2 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
            *(undefined4 *)pbVar9 = *(undefined4 *)pbVar8;
            pbVar8 = pbVar8 + 4;
            pbVar9 = pbVar9 + 4;
          }
          for (uVar6 = param_2 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
            *pbVar9 = *pbVar8;
            pbVar8 = pbVar8 + 1;
            pbVar9 = pbVar9 + 1;
          }
          FUN_004208c9(local_20,(int)pbVar1,iStack_24,DAT_00431442);
        }
        break;
      case 8:
      case 0xc:
        FUN_0041e730(&local_30,*(short *)(param_3 + 2),(int)pbVar1);
        goto LAB_0041e339;
      case 9:
        FUN_0041e950(&local_30,*(short *)(param_3 + 2),aiStack_3c + -1,(int)pbVar1);
LAB_0041e339:
        if ((short)local_1c != *(short *)(param_3 + 0xc)) {
          FUN_00420990(pbVar1,(ushort)param_2);
        }
        sVar2 = (**(code **)(param_1 + 0x22))
                          (param_1,local_20,(int)*(short *)(param_1 + 10),(int)(short)local_10,
                           (int)(short)DAT_0043144a);
        if (sVar2 == 0) {
          FUN_00414030(DAT_0043144a,(byte)*(undefined2 *)(param_1 + 10),pbVar1,local_20);
        }
      }
      iVar4 = (int)(short)local_10;
      local_10 = local_10 + 1;
      uVar7 = (**(code **)(param_1 + 0x26))
                        (param_1,local_20,(int)*(short *)(param_1 + 10),iVar4,
                         (int)(short)DAT_0043144a);
      if ((short)uVar7 != 0) break;
      DAT_004313dc = DAT_004313dc + (short)local_18;
    }
  }
  else {
    uVar7 = 0xfffffffa;
    if (_DAT_00431440 == -0x5b) {
      uVar7 = 0xffffffd4;
    }
  }
LAB_0041e41f:
  if (local_34 != 0) {
    FUN_004110a0(in_stack_ffffffc0);
  }
  FUN_004110a0(DAT_004313d4);
  return uVar7;
}

/* 0041e450  FUN_0041e450  (analyzer) */
void __cdecl FUN_0041e450(byte *param_1,short param_2)

{
  ushort uVar1;
  byte bVar2;
  byte bVar3;
  
  while (param_2 = param_2 + -1, param_2 != -1) {
    if ((*param_1 != 0) && (*param_1 != 0xff)) {
      uVar1 = 0x80;
      bVar2 = 1;
      bVar3 = 0;
      do {
        if ((*param_1 & uVar1) != 0) {
          bVar3 = bVar3 | bVar2;
        }
        uVar1 = (short)uVar1 >> 1;
        bVar2 = bVar2 * '\x02';
      } while (uVar1 != 0);
      *param_1 = bVar3;
    }
    param_1 = param_1 + 1;
  }
  return;
}

/* 0041e4a0  FUN_0041e4a0  (analyzer) */
void FUN_0041e4a0(short param_1)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  undefined4 unaff_EBP;
  undefined4 *puVar4;
  short sVar5;
  undefined4 *puVar6;
  
  if ((int)((uint)DAT_004313e0 - (uint)DAT_004313dc) < 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = (uint)DAT_004313e0 - (uint)DAT_004313dc & 0xffff;
  }
  puVar4 = (undefined4 *)((uint)DAT_004313dc + (int)DAT_004313d4);
  puVar6 = DAT_004313d4;
  for (uVar2 = uVar3 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar6 = *puVar4;
    puVar4 = puVar4 + 1;
    puVar6 = puVar6 + 1;
  }
  for (uVar2 = uVar3 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
    *(undefined1 *)puVar6 = *(undefined1 *)puVar4;
    puVar4 = (undefined4 *)((int)puVar4 + 1);
    puVar6 = (undefined4 *)((int)puVar6 + 1);
  }
  sVar5 = 0x2f70 - (short)uVar3;
  if ((DAT_004313e8 == 0) && (DAT_004313e6 < DAT_004313e4)) {
    DAT_004313e8 = *(int *)(DAT_004313f0 + DAT_004313e6 * 4);
    iVar1 = FUN_00410550(DAT_004313d8,*(undefined4 *)(DAT_004313ec + DAT_004313e6 * 4),0);
    if (iVar1 == 0) {
      DAT_004313e6 = DAT_004313e6 + 1;
    }
  }
  if (DAT_004313e8 - sVar5 < 0) {
    sVar5 = (short)DAT_004313e8;
    DAT_004313e8 = 0;
  }
  else {
    DAT_004313e8 = DAT_004313e8 - sVar5;
  }
  sVar5 = FUN_004104f0((undefined1 *)(uVar3 + (int)DAT_004313d4),1,(int)sVar5,DAT_004313d8);
  if (sVar5 == -1) {
    FUN_00411270(0xffffffa4,unaff_EBP);
    return;
  }
  DAT_004313e0 = (short)uVar3 + sVar5;
  if ((DAT_004313e0 == 0) && (DAT_004313e2 = DAT_004313e2 + 1, 7 < DAT_004313e2)) {
    FUN_00411270(0xffffffa7,unaff_EBP);
    return;
  }
  if (DAT_00431458 == 2) {
    FUN_0041e450((byte *)(uVar3 + (int)DAT_004313d4),sVar5);
  }
  uVar3 = (uint)DAT_004313e0 - (uint)(byte)(&DAT_004307e6)[DAT_0043144c] * (int)param_1;
  if ((int)uVar3 < 1) {
    uVar3 = (uint)DAT_004313e0;
  }
  DAT_004313de = (short)uVar3;
  DAT_004313dc = 0;
  return;
}

/* 0041e640  FUN_0041e640  (analyzer) */
void FUN_0041e640(char param_1,short param_2,int param_3,int param_4)

{
  byte bVar1;
  short sVar2;
  short sVar3;
  
  sVar2 = 0;
  if (0 < param_2) {
    do {
      bVar1 = param_1 - *(char *)(param_4 + 1 + sVar2 * 2);
      sVar3 = sVar2 + 1;
      FUN_00410a80((short)((ushort)*(byte *)(param_4 + sVar2 * 2) << (bVar1 & 0x1f)) + param_3,
                   (char)sVar2,(int)(short)(1 << (bVar1 & 0x1f)));
      sVar2 = sVar3;
    } while (sVar3 < param_2);
  }
  return;
}

/* 0041e6a0  FUN_0041e6a0  (analyzer) */
uint FUN_0041e6a0(byte param_1)

{
  uint uVar1;
  
  do {
    if (DAT_004313de <= DAT_004313dc) {
      FUN_0041e4a0(0x20);
    }
    uVar1 = (uint)DAT_004313dc;
    DAT_004313dc = DAT_004313dc + 1;
    DAT_00431438 = DAT_00431438 << 8 | (uint)*(byte *)(uVar1 + DAT_004313d4);
    DAT_0043143c = DAT_0043143c + 8;
  } while (DAT_0043143c < 0x19);
  return (1 << (param_1 & 0x1f)) - 1U &
         (int)(short)(DAT_00431438 >> ((char)DAT_0043143c - param_1 & 0x1f));
}

/* 0041e730  FUN_0041e730  (analyzer) */
void FUN_0041e730(int *param_1,short param_2,int param_3)

{
  byte bVar1;
  bool bVar2;
  ushort uVar3;
  uint uVar4;
  int iVar5;
  undefined *puVar6;
  short sVar7;
  int iVar8;
  int local_14;
  
  local_14 = 0;
  iVar5 = param_2 + 7 >> 0x1f;
  FUN_00410a80(param_3,'\0',(int)((param_2 + 7 + iVar5 * -8) - (uint)(iVar5 << 2 < 0)) >> 3);
  bVar2 = true;
  if (DAT_0043144c == 0xc) {
    sVar7 = (DAT_0043143c + 4 & 7) + 0xc;
    bVar1 = (byte)sVar7;
    if ((short)DAT_0043143c < sVar7) {
      uVar4 = FUN_0041e6a0(bVar1);
      uVar3 = (ushort)uVar4;
    }
    else {
      uVar3 = (short)(1 << bVar1) - 1U &
              (ushort)(DAT_00431438 >> ((char)DAT_0043143c - bVar1 & 0x1f));
    }
    if ((uVar3 & 0xfff) == 1) {
      DAT_0043143c = DAT_0043143c - sVar7;
    }
  }
  for (; (short)local_14 < param_2; local_14 = local_14 + iVar5 + uVar4) {
    iVar5 = 0;
    if (bVar2) {
      puVar6 = &DAT_004304d0;
      iVar8 = *param_1;
    }
    else {
      puVar6 = &DAT_004305a0;
      iVar8 = param_1[1];
    }
    while( true ) {
      if ((short)DAT_0043143c < 0xd) {
        uVar4 = FUN_0041e6a0(0xd);
        uVar3 = (ushort)uVar4;
      }
      else {
        uVar3 = (ushort)(DAT_00431438 >> ((char)DAT_0043143c - 0xdU & 0x1f)) & 0x1fff;
      }
      uVar4 = (uint)*(byte *)(iVar8 + (short)uVar3);
      DAT_0043143c = DAT_0043143c - (byte)puVar6[uVar4 * 2 + 1];
      if (uVar4 < 0x40) break;
      iVar5 = iVar5 + (uVar4 - 0x3f) * 0x40;
    }
    if (bVar2) {
      FUN_00414190(param_2,(short)(iVar5 + uVar4),param_3,(short)local_14);
    }
    bVar2 = (bool)(bVar2 ^ 1);
  }
  if (DAT_0043144c == 8) {
    DAT_0043143c = DAT_0043143c & 0xfff8;
  }
  return;
}

/* 0041e8c0  FUN_0041e8c0  (analyzer) */
void __cdecl FUN_0041e8c0(short param_1,undefined4 *param_2)

{
  short sVar1;
  uint uVar2;
  undefined4 unaff_EBX;
  
  DAT_0043143c = DAT_0043143c + -7;
  if ((short)DAT_0043143c < 0x11) {
    uVar2 = FUN_0041e6a0(0x11);
    sVar1 = (short)uVar2;
  }
  else {
    sVar1 = (short)(DAT_00431438 >> ((char)DAT_0043143c - 0x11U & 0x1f));
  }
  if ((sVar1 == 0x1001) && (param_1 == -1)) {
    DAT_0043143c = DAT_0043143c - 0x11;
    DAT_0043143c = DAT_0043143c & 0xfff8;
    *(undefined2 *)*param_2 = DAT_0043144a;
    *(undefined2 *)(param_2 + 1) = 1;
    return;
  }
  FUN_00411270(0xffffffa3,unaff_EBX);
  return;
}

/* 0041e950  FUN_0041e950  (analyzer) */
void FUN_0041e950(int *param_1,short param_2,int *param_3,int param_4)

{
  bool bVar1;
  uint uVar2;
  ushort uVar3;
  short sVar4;
  int iVar5;
  ushort *puVar6;
  undefined *puVar7;
  short sVar8;
  short sVar9;
  uint uVar10;
  undefined4 *puVar11;
  uint uVar12;
  int iVar13;
  undefined4 *puVar14;
  int iVar15;
  uint local_20;
  int local_10;
  
  sVar4 = 0;
  iVar15 = 0;
  iVar5 = param_2 + 7 >> 0x1f;
  uVar12 = 0xffffffff;
  local_10 = 1;
  FUN_00410a80(param_4,'\0',(int)((param_2 + 7 + iVar5 * -8) - (uint)(iVar5 << 2 < 0)) >> 3);
  bVar1 = true;
  local_20 = 0;
  if (-1 < param_2) {
    do {
      if (DAT_0043143c < 7) {
        uVar2 = FUN_0041e6a0(7);
        uVar3 = (ushort)uVar2;
      }
      else {
        uVar3 = (ushort)(DAT_00431438 >> ((char)DAT_0043143c - 7U & 0x1f)) & 0x7f;
      }
      if (uVar3 == 0) {
        FUN_0041e8c0((short)uVar12,param_3);
      }
      else {
        uVar2 = (uint)*(byte *)(param_1[2] + (int)(short)uVar3);
        DAT_0043143c = DAT_0043143c - (ushort)(byte)(&DAT_00430671)[uVar2 * 2];
        if (uVar2 == 8) {
          sVar8 = 2;
          do {
            iVar5 = 0;
            if (bVar1) {
              puVar7 = &DAT_004304d0;
              iVar13 = *param_1;
            }
            else {
              puVar7 = &DAT_004305a0;
              iVar13 = param_1[1];
            }
            while( true ) {
              if (DAT_0043143c < 0xd) {
                uVar12 = FUN_0041e6a0(0xd);
                uVar3 = (ushort)uVar12;
              }
              else {
                uVar3 = (ushort)(DAT_00431438 >> ((char)DAT_0043143c - 0xdU & 0x1f)) & 0x1fff;
              }
              uVar12 = (uint)*(byte *)(iVar13 + (short)uVar3);
              DAT_0043143c = DAT_0043143c - (ushort)(byte)puVar7[uVar12 * 2 + 1];
              if (uVar12 < 0x40) break;
              iVar5 = iVar5 + (uVar12 - 0x3f) * 0x40;
            }
            if (bVar1) {
              FUN_00414190(param_2,(short)(iVar5 + uVar12),param_4,(short)local_20);
            }
            uVar12 = local_20 + iVar5 + uVar12;
            if ((short)param_3[3] <= sVar4) {
              FUN_00411270(0xffffffa5,iVar15);
              return;
            }
            iVar5 = (int)sVar4;
            sVar4 = sVar4 + 1;
            sVar8 = sVar8 + -1;
            *(short *)(iVar5 * 2 + *(int *)((int)param_3 + 6)) = (short)uVar12;
            bVar1 = (bool)(bVar1 ^ 1);
            local_20 = uVar12;
          } while (0 < sVar8);
        }
        else {
          uVar10 = (uint)DAT_0043144a;
          if (bVar1) {
            iVar5 = iVar15;
          }
          else {
            iVar5 = local_10;
          }
          if ((short)iVar5 < (short)param_3[1]) {
            do {
              puVar6 = (ushort *)((short)iVar5 * 2 + *param_3);
              if ((short)uVar12 < (short)*puVar6) {
                uVar10 = (uint)*puVar6;
                break;
              }
              iVar5 = iVar5 + 2;
            } while ((short)iVar5 < (short)param_3[1]);
          }
          if (bVar1) {
            iVar15 = iVar5;
          }
          else {
            local_10 = iVar5;
          }
          sVar8 = (short)local_20;
          if (*(byte *)(param_1[2] + (int)(short)uVar3) == 7) {
            if ((short)iVar5 + 1 < (int)(short)param_3[1]) {
              uVar12 = (uint)*(short *)(*param_3 + 2 + (short)iVar5 * 2);
            }
            else {
              uVar12 = (uint)DAT_0043144a;
            }
            if (bVar1) {
              FUN_00414190(param_2,(short)uVar12 - sVar8,param_4,sVar8);
            }
          }
          else {
            uVar12 = (uVar10 + 3) - uVar2;
            sVar9 = (short)uVar12 - sVar8;
            if (bVar1) {
              FUN_00414190(param_2,sVar9,param_4,sVar8);
            }
            if ((short)param_3[3] <= sVar4) {
              FUN_00411270(0xffffffa5,iVar15);
              return;
            }
            *(short *)(sVar4 * 2 + *(int *)((int)param_3 + 6)) = sVar9 + sVar8;
            sVar4 = sVar4 + 1;
            bVar1 = (bool)(bVar1 ^ 1);
          }
        }
        local_20 = uVar12;
      }
    } while ((short)uVar12 < param_2);
  }
  puVar11 = *(undefined4 **)((int)param_3 + 6);
  puVar14 = (undefined4 *)*param_3;
  for (uVar12 = ((int)sVar4 & 0x7fffffffU) >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
    *puVar14 = *puVar11;
    puVar11 = puVar11 + 1;
    puVar14 = puVar14 + 1;
  }
  for (uVar12 = (byte)((char)sVar4 * '\x02') & 0xffffff03; uVar12 != 0; uVar12 = uVar12 - 1) {
    *(undefined1 *)puVar14 = *(undefined1 *)puVar11;
    puVar11 = (undefined4 *)((int)puVar11 + 1);
    puVar14 = (undefined4 *)((int)puVar14 + 1);
  }
  *(short *)(param_3 + 1) = sVar4;
  return;
}

/* 0041ecd0  FUN_0041ecd0  (analyzer) */
uint __cdecl FUN_0041ecd0(int param_1,int param_2)

{
  short *psVar1;
  short sVar2;
  uint uVar3;
  
  uVar3 = 0xfffffffa;
  psVar1 = (short *)0x0;
  if (DAT_0043142c != 0) {
    if (DAT_00431442 == 8) {
      psVar1 = &DAT_004307c6;
    }
    else if (DAT_00431442 == 0x18) {
      psVar1 = &DAT_004307d2;
    }
    else if (DAT_00431442 == 1) {
      psVar1 = &DAT_004307ac;
    }
    else if ((3 < DAT_00431442) && (DAT_00431442 < 7)) {
      psVar1 = &DAT_004307bc;
    }
  }
  if (psVar1 != (short *)0x0) {
    uVar3 = 0xfffffff7;
    for (; *psVar1 != -1; psVar1 = (short *)((int)psVar1 + 3)) {
      if (*psVar1 == *(short *)(param_2 + 8)) {
        uVar3 = (uint)*(byte *)(psVar1 + 1);
        break;
      }
    }
  }
  if ((*(short *)(param_2 + 8) == 3) && (DAT_00431446 == 4)) {
    uVar3 = 0xc;
  }
  sVar2 = (short)uVar3;
  if ((((sVar2 == 7) || (sVar2 == 10)) && (DAT_00431444 != 1)) ||
     (((sVar2 == 4 || (sVar2 == 10)) &&
      ((*(short *)(param_2 + 10) != 3 ||
       ((*(short *)(param_2 + 0xc) != 2 || (*(short *)(param_2 + 0xe) != 1)))))))) {
    uVar3 = 0xfffffff7;
  }
  DAT_0043144c = (short)uVar3;
  if ((0 < DAT_0043144c) && (DAT_0043144c < 0xd)) {
    if (((DAT_00431442 != *(ushort *)(param_1 + 0x18)) && (*(short *)(param_1 + 0x18) == 8)) &&
       ((DAT_00431442 < 4 || (6 < DAT_00431442)))) {
      return 0xffffffe6;
    }
    uVar3 = 0;
  }
  return uVar3;
}

/* 0041ee10  FUN_0041ee10  (analyzer) */
undefined4 FUN_0041ee10(void)

{
  undefined4 uVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  short sVar5;
  
  uVar1 = FUN_0041f670();
  if ((short)uVar1 == 0) {
    uVar2 = FUN_00410570(DAT_004313d8);
    FUN_00410550(DAT_004313d8,0,2);
    uVar3 = FUN_00410570(DAT_004313d8);
    FUN_00410550(DAT_004313d8,uVar2,0);
    FUN_0041f460(DAT_004313e4,DAT_004313ec,DAT_00431452,DAT_0043142c);
    if (DAT_00431434 != 0) {
      FUN_0041f460(DAT_004313e4,(undefined2 *)DAT_004313f0,DAT_00431454,DAT_00431434);
    }
    if (((DAT_004313e4 == 1) || (DAT_00431434 == 0)) || (uVar3 < *DAT_004313f0)) {
      for (sVar5 = 0; iVar4 = (int)sVar5, iVar4 < DAT_004313e4 + -1; sVar5 = sVar5 + 1) {
        DAT_004313f0[iVar4] =
             *(int *)(DAT_004313ec + iVar4 * 2 + 2) - *(int *)(DAT_004313ec + iVar4 * 2);
      }
      DAT_004313f0[iVar4] = uVar3 - *(int *)(DAT_004313ec + iVar4 * 2);
    }
  }
  return uVar1;
}

/* 0041ef30  FUN_0041ef30  (analyzer) */
undefined4 __cdecl FUN_0041ef30(undefined4 param_1,undefined4 *param_2)

{
  ushort uVar1;
  undefined2 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 *puVar7;
  ushort *puVar8;
  undefined4 *puVar9;
  undefined2 local_48 [4];
  int local_40;
  undefined4 *local_3c;
  undefined2 *local_38;
  undefined2 *local_34;
  undefined2 *local_30;
  undefined4 *local_2c;
  undefined4 *local_28;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  undefined4 local_10;
  
  local_10 = 0;
  DAT_00431444 = 1;
  DAT_00431458 = 1;
  DAT_00431446 = 0;
  DAT_00431456 = 0;
  DAT_0043142c = 0;
  DAT_00431434 = 0;
  DAT_00431430 = 0;
  DAT_004313d8 = FUN_00410100(param_1,&DAT_00430130);
  if (DAT_004313d8 == 0) {
    uVar3 = 0xfffffffc;
  }
  else {
    puVar7 = &DAT_004307f4;
    puVar9 = param_2;
    for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
      *puVar9 = *puVar7;
      puVar7 = puVar7 + 1;
      puVar9 = puVar9 + 1;
    }
    for (iVar5 = 2; iVar5 != 0; iVar5 = iVar5 + -1) {
      *(undefined1 *)puVar9 = *(undefined1 *)puVar7;
      puVar7 = (undefined4 *)((int)puVar7 + 1);
      puVar9 = (undefined4 *)((int)puVar9 + 1);
    }
    DAT_00431442 = 1;
    uVar3 = FUN_0041f370((undefined2 *)param_2,(undefined2 *)&local_1c);
    if ((short)uVar3 == 0) {
      local_18 = local_1c * 0xc;
      iVar6 = (int)(short)local_18;
      iVar5 = FUN_00411060(iVar6);
      local_24 = iVar5;
      if (iVar5 == 0) {
        uVar3 = 0xfffffff2;
      }
      else {
        iVar4 = FUN_00410570(DAT_004313d8);
        iVar5 = FUN_004104f0(iVar5,1,iVar6,DAT_004313d8);
        if (iVar5 == iVar6) {
          local_14 = 0;
          if (0 < (short)local_18) {
            local_38 = (undefined2 *)((int)param_2 + 2);
            local_2c = param_2 + 1;
            local_28 = param_2 + 2;
            local_3c = param_2 + 3;
            local_34 = (undefined2 *)((int)param_2 + 10);
            local_30 = (undefined2 *)((int)param_2 + 0xe);
            do {
              puVar8 = (ushort *)((short)local_14 + local_24);
              if (DAT_00431448 != 0) {
                FUN_00420947(puVar8,2);
              }
              uVar1 = *puVar8;
              if (uVar1 < 0x111) {
                if (uVar1 < 0x102) {
                  if (0xff < uVar1) {
                    if (uVar1 < 0x101) {
                      uVar3 = FUN_0041f5e0(local_38,(int)puVar8);
                    }
                    else {
                      uVar3 = FUN_0041f5e0((undefined2 *)local_2c,(int)puVar8);
                    }
                  }
                }
                else if (uVar1 < 0x103) {
                  FUN_0041f560((short)local_14 + iVar4,&local_20,(int)puVar8);
                  if (*(uint *)(puVar8 + 2) < 4) {
                    FUN_0041f460(puVar8[2],local_48,puVar8[1],local_20);
                    DAT_00431442 = local_48[0];
                    *(undefined2 *)((int)param_2 + 6) = DAT_00431442;
                    if ((local_40 == 8) && (*(int *)(puVar8 + 2) == 3)) {
                      DAT_00431442 = 0x18;
                    }
                  }
                  else {
                    uVar3 = 0xfffffffa;
                  }
                }
                else if (uVar1 < 0x106) {
                  if (uVar1 == 0x103) {
                    uVar3 = FUN_0041f5e0((undefined2 *)local_28,(int)puVar8);
                  }
                }
                else if (uVar1 < 0x107) {
                  uVar3 = FUN_0041f5e0((undefined2 *)local_3c,(int)puVar8);
                  local_10 = 1;
                }
                else if (uVar1 == 0x10a) {
                  uVar3 = FUN_0041f5e0(&DAT_00431458,(int)puVar8);
                }
              }
              else if (uVar1 < 0x112) {
                FUN_0041f560((short)local_14 + iVar4,&DAT_0043142c,(int)puVar8);
                DAT_00431452 = puVar8[1];
                DAT_004313e4 = puVar8[2];
              }
              else if (uVar1 < 0x11c) {
                if (0x114 < uVar1) {
                  if (uVar1 < 0x116) {
                    uVar3 = FUN_0041f5e0(local_34,(int)puVar8);
                  }
                  else if (uVar1 == 0x117) {
                    FUN_0041f560((short)local_14 + iVar4,&DAT_00431434,(int)puVar8);
                    DAT_00431454 = puVar8[1];
                  }
                }
              }
              else if (uVar1 < 0x11d) {
                uVar3 = FUN_0041f5e0(local_30,(int)puVar8);
              }
              else if (uVar1 < 0x13d) {
                if (uVar1 == 0x124) {
                  uVar3 = FUN_0041f5e0(&DAT_00431446,(int)puVar8);
                }
              }
              else if (uVar1 < 0x13e) {
                uVar3 = FUN_0041f5e0(&DAT_00431444,(int)puVar8);
              }
              else if (uVar1 == 0x140) {
                FUN_0041f560((short)local_14 + iVar4,&DAT_00431430,(int)puVar8);
                DAT_00431456 = puVar8[2];
              }
            } while (((short)uVar3 == 0) &&
                    (local_14 = local_14 + 0xc, (short)local_14 < (short)local_18));
          }
          if (((*(short *)(param_2 + 2) == 2) || (*(short *)(param_2 + 2) == 4)) &&
             ((short)local_10 == 0)) {
            *(undefined2 *)(param_2 + 3) = 0;
          }
          uVar2 = 1;
          if (*(short *)((int)param_2 + 6) != 1) {
            if ((*(short *)((int)param_2 + 6) == 8) && (*(short *)((int)param_2 + 10) == 3)) {
              uVar2 = 0x18;
            }
            else {
              uVar2 = 8;
            }
          }
          *(undefined2 *)(param_2 + 4) = uVar2;
        }
        else {
          uVar3 = 0xfffffffa;
        }
        FUN_004110a0(local_24);
      }
    }
    FUN_00410160(DAT_004313d8);
  }
  return uVar3;
}

/* 0041f370  FUN_0041f370  (analyzer) */
undefined4 __cdecl FUN_0041f370(undefined2 *param_1,undefined2 *param_2)

{
  int iVar1;
  undefined4 local_10;
  undefined4 local_c;
  
  FUN_004104f0(&local_10,1,8,DAT_004313d8);
  if ((local_10 & 0xffff) == 0x4949) {
    DAT_00431448 = 0;
  }
  else {
    if ((local_10 & 0xffff) != 0x4d4d) {
      return 0xfffffffa;
    }
    DAT_00431448 = 1;
    FUN_00420947((undefined2 *)((int)&local_10 + 2),2);
    FUN_00420965((undefined2 *)&local_c,4);
  }
  *param_1 = (short)local_10;
  if (((local_10._2_2_ != 0x2a) || (iVar1 = FUN_00410550(DAT_004313d8,local_c,0), iVar1 != 0)) ||
     (iVar1 = FUN_004104f0(param_2,1,2,DAT_004313d8), iVar1 != 2)) {
    return 0xfffffffa;
  }
  if (DAT_00431448 != 0) {
    FUN_00420947(param_2,2);
  }
  return 0;
}

/* 0041f460  FUN_0041f460  (analyzer) */
void FUN_0041f460(short param_1,undefined2 *param_2,ushort param_3,undefined4 param_4)

{
  ushort uVar1;
  int iVar2;
  ushort *puVar3;
  short sVar4;
  undefined2 *puVar5;
  uint *puVar6;
  
  uVar1 = param_3;
  if (param_3 != 4) {
    uVar1 = 2;
  }
  iVar2 = FUN_00410550(DAT_004313d8,param_4,0);
  if (iVar2 == 0) {
    iVar2 = FUN_004104f0(param_2,1,(int)(short)(uVar1 * param_1),DAT_004313d8);
    if (((iVar2 == (short)(uVar1 * param_1)) && (DAT_00431448 != 0)) &&
       (sVar4 = 0, puVar5 = param_2, 0 < param_1)) {
      do {
        if (param_3 == 4) {
          FUN_00420965(puVar5,uVar1);
        }
        else {
          FUN_00420947(puVar5,uVar1);
        }
        sVar4 = sVar4 + 1;
        puVar5 = (undefined2 *)((int)puVar5 + (int)(short)uVar1);
      } while (sVar4 < param_1);
    }
    if (param_3 == 3) {
      puVar3 = param_2 + param_1 + -1;
      puVar6 = (uint *)(param_2 + param_1 * 2 + -2);
      while (param_1 = param_1 + -1, param_1 != -1) {
        uVar1 = *puVar3;
        puVar3 = puVar3 + -1;
        *puVar6 = (uint)uVar1;
        puVar6 = puVar6 + -1;
      }
    }
  }
  return;
}

/* 0041f560  FUN_0041f560  (analyzer) */
void FUN_0041f560(int param_1,int *param_2,int param_3)

{
  if (DAT_00431448 != 0) {
    FUN_00420947((undefined2 *)(param_3 + 2),2);
    FUN_00420965((undefined2 *)(param_3 + 4),4);
  }
  if ((uint)*(ushort *)(param_3 + 2) * *(int *)(param_3 + 4) < 5) {
    *param_2 = param_1 + 8;
    return;
  }
  if (DAT_00431448 != 0) {
    FUN_00420965((undefined2 *)(param_3 + 8),4);
  }
  *param_2 = *(int *)(param_3 + 8);
  return;
}

/* 0041f5e0  FUN_0041f5e0  (analyzer) */
undefined4 FUN_0041f5e0(undefined2 *param_1,int param_2)

{
  if (DAT_00431448 != 0) {
    FUN_00420947((undefined2 *)(param_2 + 2),2);
    FUN_00420965((undefined2 *)(param_2 + 4),4);
  }
  if (*(int *)(param_2 + 4) != 1) {
    return 0xfffffffa;
  }
  if (*(short *)(param_2 + 2) == 3) {
    if (DAT_00431448 != 0) {
      FUN_00420947((undefined2 *)(param_2 + 8),2);
    }
  }
  else {
    if (*(short *)(param_2 + 2) != 4) {
      return 0xfffffffa;
    }
    if (DAT_00431448 != 0) {
      FUN_00420965((undefined2 *)(param_2 + 8),4);
    }
  }
  *param_1 = *(undefined2 *)(param_2 + 8);
  return 0;
}

/* 0041f670  FUN_0041f670  (analyzer) */
undefined4 FUN_0041f670(void)

{
  undefined4 uVar1;
  
  uVar1 = 0xfffffff2;
  DAT_004313f0 = FUN_00411040(DAT_004313e4 * 2 + 1,4);
  if (DAT_004313f0 != 0) {
    DAT_004313ec = DAT_004313f0 + DAT_004313e4 * 4;
    uVar1 = 0;
  }
  return uVar1;
}

/* 0041f6b0  FUN_0041f6b0  (analyzer) */
int __cdecl FUN_0041f6b0(undefined4 param_1,int param_2)

{
  bool bVar1;
  int iVar2;
  ushort *puVar3;
  undefined4 auStack_18 [2];
  short local_e;
  short local_c;
  
  iVar2 = FUN_0041ef30(param_1,auStack_18);
  if ((short)iVar2 == 0) {
    if ((((local_c == 3) && (local_e == 1)) && (0 < DAT_00431456)) && (DAT_00431456 < 0x301)) {
      bVar1 = false;
    }
    else {
      bVar1 = true;
    }
    if (bVar1) {
      return 0;
    }
    DAT_004313d8 = FUN_00410100(param_1,&DAT_00430130);
    if (DAT_004313d8 == 0) {
      return -4;
    }
    FUN_00410550(DAT_004313d8,DAT_00431430,0);
    puVar3 = (ushort *)FUN_00411060(DAT_00431456 * 2);
    if (puVar3 != (ushort *)0x0) {
      FUN_004104f0(puVar3,1,DAT_00431456 * 2,DAT_004313d8);
      FUN_0041f7c0(param_2,puVar3,0);
      FUN_004110a0(puVar3);
    }
    FUN_00410160(DAT_004313d8);
    iVar2 = (int)DAT_00431456 / 3;
  }
  return iVar2;
}

/* 0041f7c0  FUN_0041f7c0  (analyzer) */
void FUN_0041f7c0(int param_1,ushort *param_2,short param_3)

{
  ushort uVar1;
  short sVar2;
  int iVar3;
  sbyte sVar4;
  sbyte sVar5;
  ushort *puVar6;
  short sVar7;
  
  sVar7 = DAT_00431456 / 3;
  if (param_3 == 1) {
    sVar2 = 0;
    puVar6 = param_2;
    if (0 < sVar7) {
      do {
        iVar3 = (int)sVar2;
        param_2 = puVar6 + 1;
        sVar2 = sVar2 + 1;
        *puVar6 = (ushort)*(byte *)(iVar3 * 3 + 2 + param_1) << 8;
        puVar6 = param_2;
      } while (sVar2 < sVar7);
    }
    sVar2 = 0;
    puVar6 = param_2;
    if (0 < sVar7) {
      do {
        iVar3 = (int)sVar2;
        param_2 = puVar6 + 1;
        sVar2 = sVar2 + 1;
        *puVar6 = (ushort)*(byte *)(iVar3 * 3 + 1 + param_1) << 8;
        puVar6 = param_2;
      } while (sVar2 < sVar7);
    }
    sVar2 = 0;
    if (0 < sVar7) {
      do {
        iVar3 = (int)sVar2;
        sVar2 = sVar2 + 1;
        *param_2 = (ushort)*(byte *)(iVar3 * 3 + param_1) << 8;
        param_2 = param_2 + 1;
      } while (sVar2 < sVar7);
    }
  }
  else {
    FUN_00410a80(param_1,'\0',sVar7 * 3);
    if (DAT_00431448 == 0) {
      sVar4 = 8;
      sVar5 = 8;
    }
    else {
      sVar4 = 0;
      sVar5 = 0;
    }
    sVar2 = 0;
    if (0 < sVar7) {
      do {
        uVar1 = *param_2;
        iVar3 = (int)sVar2;
        param_2 = param_2 + 1;
        sVar2 = sVar2 + 1;
        *(char *)(iVar3 * 3 + 2 + param_1) = (char)((int)(uint)uVar1 >> sVar5);
        sVar4 = sVar5;
      } while (sVar2 < sVar7);
    }
    sVar2 = 0;
    if (0 < sVar7) {
      do {
        uVar1 = *param_2;
        iVar3 = (int)sVar2;
        param_2 = param_2 + 1;
        sVar2 = sVar2 + 1;
        *(char *)(iVar3 * 3 + 1 + param_1) = (char)((int)(uint)uVar1 >> sVar5);
        sVar5 = sVar4;
      } while (sVar2 < sVar7);
    }
    sVar2 = 0;
    if (0 < sVar7) {
      do {
        uVar1 = *param_2;
        iVar3 = (int)sVar2;
        param_2 = param_2 + 1;
        sVar2 = sVar2 + 1;
        *(char *)(iVar3 * 3 + param_1) = (char)((int)(uint)uVar1 >> sVar5);
      } while (sVar2 < sVar7);
    }
  }
  return;
}

/* 0041f920  FUN_0041f920  (analyzer) */
int __thiscall FUN_0041f920(void *this)

{
  ushort extraout_var;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  int in_stack_00000018;
  
  if (*(char *)(in_stack_00000018 + 10) != '\0') {
    FUN_0041fd18(this,*(ushort *)(in_stack_00000018 + 2));
  }
  FUN_0041fb2a(*(byte *)(in_stack_00000018 + 0xc));
  FUN_0041f9ba(extraout_ECX,extraout_EDX);
  return (uint)extraout_var << 0x10;
}

/* 0041f9ba  FUN_0041f9ba  (analyzer) */
void __fastcall FUN_0041f9ba(undefined4 param_1,undefined4 param_2)

{
  ushort uVar1;
  undefined2 uVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar3;
  undefined4 extraout_ECX_01;
  ushort *puVar4;
  int unaff_EBP;
  undefined1 *puVar5;
  undefined1 uVar6;
  bool bVar7;
  
  *(undefined4 *)(unaff_EBP + -0x88) = 0;
  *(undefined2 *)(unaff_EBP + -0xa0) = 0;
  FUN_0041fc75(param_1,param_2);
  *(undefined4 *)(unaff_EBP + -0x50) = *(undefined4 *)(unaff_EBP + -0x80);
  *(undefined4 *)(unaff_EBP + -0x68) = *(undefined4 *)(unaff_EBP + -0x28);
  *(undefined2 *)(unaff_EBP + -0x60) = 0x10;
  *(undefined4 *)(unaff_EBP + -0x54) = *(undefined4 *)(unaff_EBP + -0x38);
  FUN_0041fb4f();
  do {
    while( true ) {
      uVar1 = FUN_0041fa96();
      if (uVar1 == *(ushort *)(unaff_EBP + -0xc)) {
        return;
      }
      uVar6 = uVar1 < *(ushort *)(unaff_EBP + -8);
      if (uVar1 != *(ushort *)(unaff_EBP + -8)) break;
      *(undefined2 *)(unaff_EBP + -0x18) = *(undefined2 *)(unaff_EBP + -0x10);
      uVar2 = FUN_0041fa96();
      *(undefined2 *)(unaff_EBP + -0x44) = uVar2;
      *(char *)(unaff_EBP + -0x20) = (char)uVar2;
      *(char *)(unaff_EBP + -0x48) = (char)uVar2;
      FUN_0041fab3(extraout_ECX_00);
      if ((bool)uVar6) {
        return;
      }
    }
    puVar5 = *(undefined1 **)(unaff_EBP + -0x40);
    *(ushort *)(unaff_EBP + -0x4c) = uVar1;
    if (*(short *)(unaff_EBP + -0x18) <= (short)uVar1) {
      if (*(short *)(unaff_EBP + -0x18) < (short)uVar1) {
        return;
      }
      *puVar5 = *(undefined1 *)(unaff_EBP + -0x48);
      puVar5 = puVar5 + 1;
      uVar1 = *(ushort *)(unaff_EBP + -0x44);
    }
    while (*(short *)(unaff_EBP + -8) <= (short)uVar1) {
      puVar4 = (ushort *)((uint)(ushort)(uVar1 * 3) + *(int *)(unaff_EBP + 8));
      if (puVar5 < *(undefined1 **)(unaff_EBP + -0x84)) {
        *puVar5 = (char)puVar4[1];
        puVar5 = (undefined1 *)CONCAT22((short)((uint)puVar5 >> 0x10),(short)puVar5 + 1);
      }
      uVar1 = *puVar4;
    }
    *(ushort *)(unaff_EBP + -0x1c) = uVar1;
    uVar6 = (undefined1)uVar1;
    *(undefined1 *)(unaff_EBP + -0x48) = uVar6;
    *(undefined1 *)(unaff_EBP + -0x20) = uVar6;
    bVar7 = puVar5 < *(undefined1 **)(unaff_EBP + -0x84);
    uVar3 = extraout_ECX;
    if (bVar7) {
      *puVar5 = uVar6;
    }
    do {
      FUN_0041fab3(uVar3);
      if (bVar7) {
        return;
      }
      puVar5 = puVar5 + -1;
      bVar7 = puVar5 < *(undefined1 **)(unaff_EBP + -0x40);
      uVar3 = extraout_ECX_01;
    } while (!bVar7);
    FUN_0041fb6b();
    *(undefined2 *)(unaff_EBP + -0x44) = *(undefined2 *)(unaff_EBP + -0x4c);
  } while( true );
}

/* 0041fa96  FUN_0041fa96  (analyzer) */
undefined2 FUN_0041fa96(void)

{
  int unaff_EBP;
  undefined2 *puVar1;
  
  *(int *)(unaff_EBP + -0x50) = *(int *)(unaff_EBP + -0x50) + 2;
  puVar1 = *(undefined2 **)(unaff_EBP + -0x50);
  if (*(undefined2 **)(unaff_EBP + -0x80) <= puVar1) {
    FUN_0041fb8d();
    puVar1 = *(undefined2 **)(unaff_EBP + -0x7c);
    *(undefined2 **)(unaff_EBP + -0x50) = puVar1;
  }
  return *puVar1;
}

/* 0041fab3  FUN_0041fab3  (analyzer) */
void __fastcall FUN_0041fab3(undefined4 param_1)

{
  short *psVar1;
  undefined1 *puVar2;
  undefined1 in_AL;
  short sVar3;
  undefined4 extraout_ECX;
  short extraout_DX;
  int unaff_EBP;
  
  puVar2 = *(undefined1 **)(unaff_EBP + -0x54);
  *(int *)(unaff_EBP + -0x54) = *(int *)(unaff_EBP + -0x54) + 1;
  *puVar2 = in_AL;
  psVar1 = (short *)(unaff_EBP + -0x3c);
  sVar3 = *psVar1;
  *psVar1 = *psVar1 + -1;
  if (*psVar1 == 0 || SBORROW2(sVar3,1) != *psVar1 < 0) {
    sVar3 = *(short *)(unaff_EBP + -0x34);
    if (*(char *)(unaff_EBP + -0x90) != '\0') {
      FUN_0041fd65();
      param_1 = extraout_ECX;
      sVar3 = extraout_DX;
    }
    if (sVar3 < *(short *)(unaff_EBP + -0x8c)) {
      sVar3 = FUN_0041fb09(param_1,sVar3);
      if (sVar3 != 0) {
        *(short *)(unaff_EBP + -0x24) = sVar3;
        return;
      }
      psVar1 = (short *)(unaff_EBP + 0x14);
      sVar3 = *psVar1;
      *psVar1 = *psVar1 + -1;
      if (*psVar1 == 0 || SBORROW2(sVar3,1) != *psVar1 < 0) {
        return;
      }
    }
    *(short *)(unaff_EBP + -0x34) = *(short *)(unaff_EBP + -0x34) + 1;
    *(undefined4 *)(unaff_EBP + -0x54) = *(undefined4 *)(unaff_EBP + -0x38);
    *(undefined2 *)(unaff_EBP + -0x3c) = *(undefined2 *)(unaff_EBP + -0x78);
  }
  return;
}

/* 0041fb09  FUN_0041fb09  (analyzer) */
void __fastcall FUN_0041fb09(undefined4 param_1,short param_2)

{
  int iVar1;
  undefined2 in_register_0000000a;
  int unaff_EBP;
  
  iVar1 = *(int *)(unaff_EBP + 0x18);
  (**(code **)(iVar1 + 0x26))
            (iVar1,*(undefined4 *)(unaff_EBP + -0x38),*(undefined2 *)(iVar1 + 10),
             CONCAT22(in_register_0000000a,param_2 + *(short *)(iVar1 + 0xc)),
             *(undefined2 *)(unaff_EBP + 0x10));
  return;
}

/* 0041fb2a  FUN_0041fb2a  (analyzer) */
void __fastcall FUN_0041fb2a(byte param_1)

{
  short sVar1;
  int unaff_EBP;
  
  *(byte *)(unaff_EBP + -4) = param_1;
  sVar1 = 1 << (param_1 & 0x1f);
  *(short *)(unaff_EBP + -0x14) = sVar1 << 1;
  *(short *)(unaff_EBP + -8) = sVar1;
  *(short *)(unaff_EBP + -0xc) = sVar1 + 1;
  *(short *)(unaff_EBP + -0x10) = sVar1 + 2;
  return;
}

/* 0041fb4f  FUN_0041fb4f  (analyzer) */
void FUN_0041fb4f(void)

{
  int unaff_EBP;
  
  *(undefined2 *)(unaff_EBP + -100) = *(undefined2 *)(unaff_EBP + -0x10);
  *(ushort *)(unaff_EBP + -0x5c) = *(byte *)(unaff_EBP + -4) + 1;
  *(undefined2 *)(unaff_EBP + -0x58) = *(undefined2 *)(unaff_EBP + -0x14);
  return;
}

/* 0041fb6b  FUN_0041fb6b  (analyzer) */
void FUN_0041fb6b(void)

{
  ushort uVar1;
  undefined2 *puVar2;
  int unaff_EBP;
  
  uVar1 = *(ushort *)(unaff_EBP + -0x18);
  *(short *)(unaff_EBP + -0x18) = *(short *)(unaff_EBP + -0x18) + 1;
  puVar2 = (undefined2 *)((uint)uVar1 * 3 + *(int *)(unaff_EBP + 8));
  *(undefined1 *)(puVar2 + 1) = *(undefined1 *)(unaff_EBP + -0x20);
  *puVar2 = *(undefined2 *)(unaff_EBP + -0x44);
  return;
}

/* 0041fb8d  FUN_0041fb8d  (analyzer) */
void FUN_0041fb8d(void)

{
  short *psVar1;
  ushort *puVar2;
  ushort uVar3;
  short sVar4;
  undefined4 extraout_ECX;
  undefined4 uVar5;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 extraout_ECX_02;
  undefined4 extraout_ECX_03;
  undefined4 extraout_EDX;
  undefined4 uVar6;
  undefined4 extraout_EDX_00;
  undefined4 extraout_EDX_01;
  short sVar7;
  int unaff_EBP;
  ushort *puVar8;
  ushort *puVar9;
  undefined8 uVar10;
  
  *(undefined2 *)(unaff_EBP + -0x6c) = 0x7e8;
  puVar9 = *(ushort **)(unaff_EBP + -0x7c);
  puVar8 = *(ushort **)(unaff_EBP + -0x68);
  sVar7 = *(short *)(unaff_EBP + -0x60);
  FUN_0041fd06();
  uVar5 = extraout_ECX;
  uVar6 = extraout_EDX;
  while( true ) {
    psVar1 = (short *)(unaff_EBP + -0x6c);
    sVar4 = *psVar1;
    *psVar1 = *psVar1 + -1;
    if (SBORROW2(sVar4,1) != *psVar1 < 0) break;
    uVar5 = CONCAT22((short)((uint)uVar5 >> 0x10),0x10 - sVar7);
    uVar3 = *puVar8 >> ((byte)(0x10 - sVar7) & 0x1f) & (ushort)uVar6;
    if (sVar7 < *(short *)(unaff_EBP + -0x5c)) {
      puVar8 = puVar8 + 1;
      if (*(ushort **)(unaff_EBP + -0x2c) <= puVar8) {
        uVar10 = FUN_0041fc75(uVar5,uVar6);
        uVar6 = (undefined4)((ulonglong)uVar10 >> 0x20);
        if ((short)uVar10 == 0) break;
        puVar8 = *(ushort **)(unaff_EBP + -0x28);
        uVar5 = extraout_ECX_00;
      }
      uVar3 = (*puVar8 << ((byte)sVar7 & 0x1f) | uVar3) & (ushort)uVar6;
      uVar5 = CONCAT22((short)((uint)uVar5 >> 0x10),sVar7);
      sVar7 = (0x10 - *(short *)(unaff_EBP + -0x5c)) + sVar7;
    }
    else if (sVar7 == *(short *)(unaff_EBP + -0x5c)) {
      puVar8 = puVar8 + 1;
      if (*(ushort **)(unaff_EBP + -0x2c) <= puVar8) {
        uVar10 = FUN_0041fc75(uVar5,uVar6);
        uVar6 = (undefined4)((ulonglong)uVar10 >> 0x20);
        if ((short)uVar10 == 0) break;
        puVar8 = *(ushort **)(unaff_EBP + -0x28);
        uVar5 = extraout_ECX_03;
      }
      sVar7 = 0x10;
    }
    else {
      sVar7 = sVar7 - *(short *)(unaff_EBP + -0x5c);
    }
    puVar2 = puVar9 + 1;
    *puVar9 = uVar3;
    puVar9 = puVar2;
    if (uVar3 == *(ushort *)(unaff_EBP + -8)) {
      FUN_0041fb4f();
      FUN_0041fd06();
      uVar5 = extraout_ECX_02;
      uVar6 = extraout_EDX_01;
    }
    else {
      sVar4 = *(short *)(unaff_EBP + -100) + 1;
      *(short *)(unaff_EBP + -100) = sVar4;
      if ((*(short *)(unaff_EBP + -0x58) < sVar4) && (*(short *)(unaff_EBP + -0x5c) < 0xc)) {
        *(short *)(unaff_EBP + -0x5c) = *(short *)(unaff_EBP + -0x5c) + 1;
        *(short *)(unaff_EBP + -0x58) = *(short *)(unaff_EBP + -0x58) << 1;
        FUN_0041fd06();
        uVar5 = extraout_ECX_01;
        uVar6 = extraout_EDX_00;
      }
    }
  }
  *(short *)(unaff_EBP + -0x60) = sVar7;
  *(ushort **)(unaff_EBP + -0x68) = puVar8;
  return;
}

/* 0041fc75  FUN_0041fc75  (analyzer) */
undefined8 __fastcall FUN_0041fc75(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  int iVar2;
  byte *pbVar3;
  undefined2 uVar4;
  undefined4 uVar5;
  uint uVar6;
  int unaff_EBP;
  byte *pbVar7;
  undefined1 *puVar8;
  byte *pbVar9;
  byte *pbVar10;
  
  uVar5 = 0x1fa0;
  puVar1 = *(undefined1 **)(unaff_EBP + -0x28);
  puVar8 = puVar1;
  if ((*(ushort *)(unaff_EBP + -0xa0) & 0xff00) != 0) {
    puVar8 = puVar1 + 1;
    *puVar1 = (char)*(ushort *)(unaff_EBP + -0xa0);
    uVar5 = 0x1f9f;
  }
  iVar2 = FUN_004104f0(puVar8,1,uVar5,*(undefined4 *)(unaff_EBP + 0xc));
  pbVar3 = puVar8 + iVar2;
  pbVar9 = puVar8 + *(int *)(unaff_EBP + -0x88);
  *(undefined4 *)(unaff_EBP + -0x88) = 0;
  pbVar10 = pbVar9;
  while( true ) {
    if (pbVar3 <= pbVar9) goto LAB_0041fce2;
    pbVar7 = pbVar9 + 1;
    if (*pbVar9 == 0) goto LAB_0041fce2;
    uVar6 = (uint)*pbVar9;
    pbVar9 = pbVar7;
    if (pbVar3 < pbVar7 + uVar6) break;
    for (; uVar6 != 0; uVar6 = uVar6 - 1) {
      *pbVar10 = *pbVar9;
      pbVar9 = pbVar9 + 1;
      pbVar10 = pbVar10 + 1;
    }
  }
  iVar2 = (int)pbVar3 - (int)pbVar7;
  *(uint *)(unaff_EBP + -0x88) = uVar6 - iVar2;
  for (; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pbVar10 = *pbVar7;
    pbVar7 = pbVar7 + 1;
    pbVar10 = pbVar10 + 1;
  }
LAB_0041fce2:
  uVar4 = 0;
  uVar6 = (int)pbVar10 - *(int *)(unaff_EBP + -0x28);
  if ((uVar6 & 1) != 0) {
    pbVar10 = pbVar10 + -1;
    uVar6 = uVar6 - 1;
    uVar4 = CONCAT11(0xff,*pbVar10);
  }
  *(undefined2 *)(unaff_EBP + -0xa0) = uVar4;
  *(byte **)(unaff_EBP + -0x2c) = pbVar10;
  return CONCAT44(param_2,uVar6);
}

/* 0041fd06  FUN_0041fd06  (analyzer) */
void FUN_0041fd06(void)

{
  return;
}

/* 0041fd18  FUN_0041fd18  (analyzer) */
void __fastcall FUN_0041fd18(undefined4 param_1,ushort param_2)

{
  short sVar1;
  ushort uVar2;
  int unaff_EBP;
  
  sVar1 = 1;
  for (uVar2 = 8; uVar2 < param_2; uVar2 = uVar2 + 8) {
    sVar1 = sVar1 + 1;
  }
  *(short *)(unaff_EBP + -0x94) = sVar1;
  for (uVar2 = 4; uVar2 < param_2; uVar2 = uVar2 + 8) {
    sVar1 = sVar1 + 1;
  }
  *(short *)(unaff_EBP + -0x98) = sVar1;
  for (uVar2 = 2; uVar2 < param_2; uVar2 = uVar2 + 4) {
    sVar1 = sVar1 + 1;
  }
  *(short *)(unaff_EBP + -0x9c) = sVar1;
  return;
}

/* 0041fd65  FUN_0041fd65  (analyzer) */
void FUN_0041fd65(void)

{
  return;
}

/* 0041fdba  FUN_0041fdba  (analyzer) */
undefined2 FUN_0041fdba(void)

{
  undefined1 auStack_b0 [4];
  
  DAT_00430806 = auStack_b0;
  FUN_0041fb2a(8);
  FUN_0041fe39();
  return 0;
}

/* 0041fe2b  FUN_0041fe2b  (analyzer) */
undefined2 FUN_0041fe2b(void)

{
  int unaff_EBP;
  
  *(undefined2 *)(unaff_EBP + -0x24) = 0xfffd;
  return *(undefined2 *)(unaff_EBP + -0x24);
}

/* 0041fe39  FUN_0041fe39  (analyzer) */
void FUN_0041fe39(void)

{
  undefined1 *puVar1;
  short sVar2;
  ushort uVar3;
  ushort uVar4;
  int unaff_EBP;
  undefined2 *unaff_EDI;
  bool bVar5;
  
  FUN_0041fb4f();
  *(undefined2 *)(unaff_EBP + -0x68) = 0;
  *(undefined2 *)(unaff_EBP + -0x60) = 0x10;
  *(undefined4 *)(unaff_EBP + -0x54) = *(undefined4 *)(unaff_EBP + -0x28);
  sVar2 = FUN_0041ff37();
  if (sVar2 != 0) {
    *(short *)(unaff_EBP + -0x24) = sVar2;
    return;
  }
  FUN_00420110();
  FUN_0041ff6a();
  uVar3 = FUN_0041ff11();
  do {
    uVar4 = uVar3 & 0xff;
    do {
      bVar5 = false;
      *(ushort *)(unaff_EBP + -0x1c) = uVar4;
      uVar3 = FUN_0041ff11();
      if (bVar5) {
        FUN_0041ff6a();
        FUN_0041ff6a();
        FUN_00420004();
        if (*(short *)(unaff_EBP + -0x60) < 0x10) {
          *unaff_EDI = *(undefined2 *)(unaff_EBP + -0x68);
        }
        FUN_004200a7();
        puVar1 = *(undefined1 **)(unaff_EBP + -0x28);
        *puVar1 = 0;
        FUN_00410520(puVar1,1,1,*(undefined4 *)(unaff_EBP + 0xc));
        return;
      }
      *(char *)(unaff_EBP + -0x20) = (char)uVar3;
      uVar4 = *(ushort *)(unaff_EBP + -0x1c);
      FUN_0041ff90();
    } while (!bVar5);
    FUN_0041ffcf();
    FUN_0041ff6a();
    uVar3 = (ushort)*(byte *)(unaff_EBP + -0x20);
    if (0xffd < (short)uVar4) {
      FUN_0041ff6a();
      FUN_00420110();
      uVar3 = (ushort)*(byte *)(unaff_EBP + -0x20);
    }
  } while( true );
}

/* 0041ff11  FUN_0041ff11  (analyzer) */
ushort FUN_0041ff11(void)

{
  short *psVar1;
  short sVar2;
  undefined1 uVar3;
  ushort in_AX;
  ushort uVar4;
  int unaff_EBP;
  
  while( true ) {
    psVar1 = (short *)(unaff_EBP + -0x3c);
    sVar2 = *psVar1;
    *psVar1 = *psVar1 + -1;
    if (SBORROW2(sVar2,1) == *psVar1 < 0) {
      uVar3 = **(undefined1 **)(unaff_EBP + -0x50);
      *(undefined1 **)(unaff_EBP + -0x50) = *(undefined1 **)(unaff_EBP + -0x50) + 1;
      return CONCAT11((char)(in_AX >> 8),uVar3);
    }
    psVar1 = (short *)(unaff_EBP + -0x44);
    sVar2 = *psVar1;
    *psVar1 = *psVar1 + -1;
    if (*psVar1 == 0 || SBORROW2(sVar2,1) != *psVar1 < 0) break;
    uVar4 = FUN_0041ff37();
    in_AX = 0;
    if (uVar4 != 0) {
      *(ushort *)(unaff_EBP + -0x24) = uVar4;
      return uVar4;
    }
  }
  return in_AX;
}

/* 0041ff37  FUN_0041ff37  (analyzer) */
void FUN_0041ff37(void)

{
  int iVar1;
  int unaff_EBP;
  
  iVar1 = *(int *)(unaff_EBP + 0x10);
  (**(code **)(iVar1 + 0x22))
            (iVar1,*(undefined4 *)(unaff_EBP + -0x38),*(undefined2 *)(iVar1 + 10),
             *(undefined2 *)(unaff_EBP + -0x34),*(undefined2 *)(unaff_EBP + -0x40));
  *(short *)(unaff_EBP + -0x34) = *(short *)(unaff_EBP + -0x34) + 1;
  *(undefined2 *)(unaff_EBP + -0x3c) = *(undefined2 *)(unaff_EBP + -0x40);
  *(undefined4 *)(unaff_EBP + -0x50) = *(undefined4 *)(unaff_EBP + -0x38);
  return;
}

/* 0041ff6a  FUN_0041ff6a  (analyzer) */
void FUN_0041ff6a(void)

{
  undefined2 *puVar1;
  undefined2 in_AX;
  int unaff_EBP;
  
  puVar1 = *(undefined2 **)(unaff_EBP + -0x54) + 1;
  **(undefined2 **)(unaff_EBP + -0x54) = in_AX;
  *(undefined2 **)(unaff_EBP + -0x54) = puVar1;
  if (puVar1 < *(undefined2 **)(unaff_EBP + -0x2c)) {
    return;
  }
  FUN_00420004();
  FUN_004200a7();
  *(undefined4 *)(unaff_EBP + -0x54) = *(undefined4 *)(unaff_EBP + -0x28);
  return;
}

/* 0041ff90  FUN_0041ff90  (analyzer) */
void FUN_0041ff90(void)

{
  ushort uVar1;
  char in_AL;
  uint unaff_EBX;
  int unaff_EBP;
  int iVar2;
  
  uVar1 = *(ushort *)((unaff_EBX & 0xffff) * 5 + *(int *)(unaff_EBP + 8));
  while( true ) {
    if (uVar1 == 0xffff) {
      return;
    }
    iVar2 = (uint)uVar1 * 5 + *(int *)(unaff_EBP + 8);
    if (*(char *)(iVar2 + 4) == in_AL) break;
    uVar1 = *(ushort *)(iVar2 + 2);
  }
  return;
}

/* 0041ffcf  FUN_0041ffcf  (analyzer) */
void FUN_0041ffcf(void)

{
  ushort uVar1;
  undefined1 in_AL;
  char in_AH;
  uint unaff_EBX;
  int unaff_EBP;
  ushort *puVar2;
  
  puVar2 = (ushort *)((unaff_EBX & 0xffff) * 5 + *(int *)(unaff_EBP + 8));
  uVar1 = *(ushort *)(unaff_EBP + -0x18);
  *(short *)(unaff_EBP + -0x18) = *(short *)(unaff_EBP + -0x18) + 1;
  if (in_AH == '\0') {
    *puVar2 = uVar1;
  }
  else {
    puVar2[1] = uVar1;
  }
  *(undefined1 *)((uint)uVar1 * 5 + *(int *)(unaff_EBP + 8) + 4) = in_AL;
  return;
}

/* 00420004  FUN_00420004  (analyzer) */
int FUN_00420004(void)

{
  short *psVar1;
  ushort *puVar2;
  ushort uVar3;
  ushort in_AX;
  ushort uVar4;
  short sVar5;
  ushort uVar6;
  ushort extraout_DX;
  short sVar7;
  int unaff_EBP;
  ushort *puVar8;
  ushort *puVar9;
  ushort *puVar10;
  
  *(ushort *)(unaff_EBP + -0x6c) = in_AX >> 1;
  sVar7 = *(short *)(unaff_EBP + -0x60);
  uVar6 = *(ushort *)(unaff_EBP + -0x68);
  puVar8 = *(ushort **)(unaff_EBP + -0x28);
  puVar9 = *(ushort **)(unaff_EBP + -0x28);
  while( true ) {
    psVar1 = (short *)(unaff_EBP + -0x6c);
    sVar5 = *psVar1;
    *psVar1 = *psVar1 + -1;
    if (SBORROW2(sVar5,1) != *psVar1 < 0) break;
    puVar2 = puVar8 + 1;
    uVar3 = *puVar8;
    uVar4 = uVar3 << (0x10 - (byte)sVar7 & 0x1f);
    if (sVar7 < *(short *)(unaff_EBP + -0x5c)) {
      *puVar9 = uVar4 | uVar6;
      uVar6 = uVar3 >> ((byte)sVar7 & 0x1f);
      sVar7 = (0x10 - *(short *)(unaff_EBP + -0x5c)) + sVar7;
      puVar10 = puVar9 + 1;
    }
    else if (sVar7 == *(short *)(unaff_EBP + -0x5c)) {
      puVar10 = puVar9 + 1;
      *puVar9 = uVar4 | uVar6;
      uVar6 = 0;
      sVar7 = 0x10;
    }
    else {
      uVar6 = uVar6 | uVar4;
      sVar7 = sVar7 - *(short *)(unaff_EBP + -0x5c);
      puVar10 = puVar9;
    }
    puVar8 = puVar2;
    puVar9 = puVar10;
    if (uVar3 == *(ushort *)(unaff_EBP + -8)) {
      FUN_0041fb4f();
      uVar6 = extraout_DX;
    }
    else {
      sVar5 = *(short *)(unaff_EBP + -100) + 1;
      *(short *)(unaff_EBP + -100) = sVar5;
      if (*(short *)(unaff_EBP + -0x58) < sVar5) {
        *(short *)(unaff_EBP + -0x5c) = *(short *)(unaff_EBP + -0x5c) + 1;
        *(short *)(unaff_EBP + -0x58) = *(short *)(unaff_EBP + -0x58) << 1;
      }
    }
  }
  *(short *)(unaff_EBP + -0x60) = sVar7;
  *(ushort *)(unaff_EBP + -0x68) = uVar6;
  return (int)puVar9 - *(int *)(unaff_EBP + -0x28);
}

/* 004200a7  FUN_004200a7  (analyzer) */
void FUN_004200a7(void)

{
  uint in_EAX;
  uint uVar1;
  uint uVar2;
  uint uVar3;
  int unaff_EBP;
  undefined1 *puVar4;
  undefined1 *puVar5;
  
  uVar1 = in_EAX & 0xffff;
  puVar4 = (undefined1 *)(*(int *)(unaff_EBP + -0x28) + uVar1);
  puVar5 = (undefined1 *)(*(int *)(unaff_EBP + -0x28) + 0x1f9f);
  for (uVar2 = uVar1; puVar4 = puVar4 + -1, uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar5 = *puVar4;
    puVar5 = puVar5 + -1;
  }
  puVar5 = puVar5 + 1;
  puVar4 = *(undefined1 **)(unaff_EBP + -0x28);
  for (; 0 < (int)uVar1; uVar1 = uVar1 - uVar2) {
    uVar2 = 0xfe;
    if ((int)uVar1 < 0xfe) {
      uVar2 = uVar1;
    }
    *puVar4 = (char)uVar2;
    for (uVar3 = uVar2; puVar4 = puVar4 + 1, uVar3 != 0; uVar3 = uVar3 - 1) {
      *puVar4 = *puVar5;
      puVar5 = puVar5 + 1;
    }
  }
  uVar1 = (int)puVar4 - *(int *)(unaff_EBP + -0x28);
  uVar2 = FUN_00410520(*(int *)(unaff_EBP + -0x28),1,uVar1,*(undefined4 *)(unaff_EBP + 0xc));
  if (uVar2 < uVar1) {
    FUN_0041fe2b();
    return;
  }
  return;
}

/* 00420110  FUN_00420110  (analyzer) */
void FUN_00420110(void)

{
  int iVar1;
  int unaff_EBP;
  undefined2 *puVar2;
  
  puVar2 = *(undefined2 **)(unaff_EBP + 8);
  for (iVar1 = 0x2800; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0xffff;
    puVar2 = puVar2 + 1;
  }
  *(undefined2 *)(unaff_EBP + -0x18) = *(undefined2 *)(unaff_EBP + -0x10);
  return;
}

/* 0042012a  FUN_0042012a  (analyzer) */
int FUN_0042012a(void)

{
  undefined4 uVar1;
  ushort uVar2;
  ushort extraout_var;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  bool bVar3;
  short in_stack_00000010;
  
  uVar1 = FUN_004208a4(8);
  while( true ) {
    uVar2 = (ushort)((uint)uVar1 >> 0x10);
    bVar3 = false;
    if ((in_stack_00000010 < 1) || (FUN_00420492(), uVar2 = extraout_var, bVar3)) break;
    uVar1 = FUN_004201e0(extraout_ECX,extraout_EDX);
  }
  return (uint)uVar2 << 0x10;
}

/* 004201e0  FUN_004201e0  (analyzer) */
void __fastcall FUN_004201e0(undefined4 param_1,undefined4 param_2)

{
  ushort uVar1;
  undefined2 uVar2;
  ushort *puVar3;
  int unaff_EBP;
  undefined1 *puVar4;
  undefined1 uVar5;
  bool bVar6;
  
  FUN_0042045d(param_1,param_2);
  *(undefined4 *)(unaff_EBP + -0x54) = *(undefined4 *)(unaff_EBP + -0x84);
  *(undefined4 *)(unaff_EBP + -0x58) = *(undefined4 *)(unaff_EBP + -0x38);
  *(undefined4 *)(unaff_EBP + -0x6c) = *(undefined4 *)(unaff_EBP + -0x28);
  *(undefined2 *)(unaff_EBP + -100) = 0x10;
  FUN_00420888();
  uVar1 = FUN_004202be();
  uVar5 = uVar1 < *(ushort *)(unaff_EBP + -8);
  if (uVar1 == *(ushort *)(unaff_EBP + -8)) {
    while( true ) {
      *(undefined2 *)(unaff_EBP + -0x18) = *(undefined2 *)(unaff_EBP + -0x10);
      uVar2 = FUN_004202be();
      *(undefined2 *)(unaff_EBP + -0x48) = uVar2;
      *(char *)(unaff_EBP + -0x20) = (char)uVar2;
      *(char *)(unaff_EBP + -0x4c) = (char)uVar2;
      FUN_004202de();
      if ((bool)uVar5) break;
      while( true ) {
        uVar1 = FUN_004202be();
        if (uVar1 == *(ushort *)(unaff_EBP + -0xc)) {
          return;
        }
        uVar5 = uVar1 < *(ushort *)(unaff_EBP + -8);
        if (uVar1 == *(ushort *)(unaff_EBP + -8)) break;
        puVar4 = *(undefined1 **)(unaff_EBP + -0x44);
        *(ushort *)(unaff_EBP + -0x50) = uVar1;
        if (*(short *)(unaff_EBP + -0x18) <= (short)uVar1) {
          if (*(short *)(unaff_EBP + -0x18) < (short)uVar1) {
            return;
          }
          *puVar4 = *(undefined1 *)(unaff_EBP + -0x4c);
          puVar4 = puVar4 + 1;
          uVar1 = *(ushort *)(unaff_EBP + -0x48);
        }
        while (*(short *)(unaff_EBP + -8) <= (short)uVar1) {
          puVar3 = (ushort *)((uint)(ushort)(uVar1 * 3) + *(int *)(unaff_EBP + 8));
          if (puVar4 < *(undefined1 **)(unaff_EBP + -0x88)) {
            *puVar4 = (char)puVar3[1];
            puVar4 = puVar4 + 1;
          }
          uVar1 = *puVar3;
        }
        *(ushort *)(unaff_EBP + -0x1c) = uVar1;
        uVar5 = (undefined1)uVar1;
        *(undefined1 *)(unaff_EBP + -0x4c) = uVar5;
        *(undefined1 *)(unaff_EBP + -0x20) = uVar5;
        bVar6 = puVar4 < *(undefined1 **)(unaff_EBP + -0x88);
        if (bVar6) {
          *puVar4 = uVar5;
        }
        do {
          FUN_004202de();
          if (bVar6) {
            return;
          }
          puVar4 = puVar4 + -1;
          bVar6 = puVar4 < *(undefined1 **)(unaff_EBP + -0x44);
        } while (!bVar6);
        FUN_00420353();
        *(undefined2 *)(unaff_EBP + -0x48) = *(undefined2 *)(unaff_EBP + -0x50);
      }
    }
  }
  else {
    *(undefined2 *)(unaff_EBP + -0x24) = 0xfffa;
  }
  return;
}

/* 004202be  FUN_004202be  (analyzer) */
undefined2 FUN_004202be(void)

{
  int unaff_EBP;
  undefined2 *puVar1;
  
  *(int *)(unaff_EBP + -0x54) = *(int *)(unaff_EBP + -0x54) + 2;
  puVar1 = *(undefined2 **)(unaff_EBP + -0x54);
  if (*(int *)(unaff_EBP + -0x84) <= (int)puVar1) {
    FUN_00420372();
    puVar1 = *(undefined2 **)(unaff_EBP + -0x80);
    *(undefined2 **)(unaff_EBP + -0x54) = puVar1;
  }
  return *puVar1;
}

/* 004202de  FUN_004202de  (analyzer) */
void FUN_004202de(void)

{
  short *psVar1;
  undefined1 *puVar2;
  undefined1 in_AL;
  short sVar3;
  int unaff_EBP;
  
  puVar2 = *(undefined1 **)(unaff_EBP + -0x58);
  *(int *)(unaff_EBP + -0x58) = *(int *)(unaff_EBP + -0x58) + 1;
  *puVar2 = in_AL;
  psVar1 = (short *)(unaff_EBP + -0x3c);
  sVar3 = *psVar1;
  *psVar1 = *psVar1 + -1;
  if (*psVar1 != 0 && SBORROW2(sVar3,1) == *psVar1 < 0) {
    return;
  }
  sVar3 = FUN_00420315();
  if (sVar3 == 0) {
    psVar1 = (short *)(unaff_EBP + 0x14);
    sVar3 = *psVar1;
    *psVar1 = *psVar1 + -1;
    if (*psVar1 != 0 && SBORROW2(sVar3,1) == *psVar1 < 0) {
      *(undefined4 *)(unaff_EBP + -0x58) = *(undefined4 *)(unaff_EBP + -0x38);
      *(undefined2 *)(unaff_EBP + -0x3c) = *(undefined2 *)(unaff_EBP + -0x7c);
      return;
    }
  }
  else {
    *(short *)(unaff_EBP + -0x24) = sVar3;
  }
  return;
}

/* 00420315  FUN_00420315  (analyzer) */
void FUN_00420315(void)

{
  undefined4 in_EAX;
  undefined2 uVar1;
  undefined2 extraout_var;
  int iVar2;
  int unaff_EBP;
  
  uVar1 = (undefined2)((uint)in_EAX >> 0x10);
  iVar2 = *(int *)(unaff_EBP + 0x1c);
  if (*(short *)(unaff_EBP + -0x40) == 3) {
    FUN_004209a5(*(undefined1 **)(unaff_EBP + -0x38),*(ushort *)(unaff_EBP + 0x10));
    uVar1 = extraout_var;
  }
  (**(code **)(iVar2 + 0x26))
            (iVar2,*(undefined4 *)(unaff_EBP + -0x38),CONCAT22(uVar1,*(undefined2 *)(iVar2 + 10)),
             CONCAT22(uVar1,*(undefined2 *)(unaff_EBP + -0x34)),
             CONCAT22(uVar1,*(undefined2 *)(unaff_EBP + 0x10)));
  *(short *)(unaff_EBP + -0x34) = *(short *)(unaff_EBP + -0x34) + 1;
  return;
}

/* 00420353  FUN_00420353  (analyzer) */
void FUN_00420353(void)

{
  ushort uVar1;
  undefined2 *puVar2;
  int unaff_EBP;
  
  uVar1 = *(ushort *)(unaff_EBP + -0x18);
  *(short *)(unaff_EBP + -0x18) = *(short *)(unaff_EBP + -0x18) + 1;
  puVar2 = (undefined2 *)((uint)uVar1 * 3 + *(int *)(unaff_EBP + 8));
  *(undefined1 *)(puVar2 + 1) = *(undefined1 *)(unaff_EBP + -0x20);
  *puVar2 = *(undefined2 *)(unaff_EBP + -0x48);
  return;
}

/* 00420372  FUN_00420372  (analyzer) */
void FUN_00420372(void)

{
  short *psVar1;
  ushort *puVar2;
  ushort uVar3;
  short sVar4;
  undefined4 extraout_ECX;
  undefined2 uVar6;
  undefined4 uVar5;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 extraout_ECX_02;
  undefined4 extraout_ECX_03;
  undefined4 extraout_EDX;
  undefined4 uVar7;
  undefined4 extraout_EDX_00;
  undefined4 extraout_EDX_01;
  short sVar8;
  int unaff_EBP;
  ushort *puVar9;
  ushort *puVar10;
  ushort *puVar11;
  undefined8 uVar12;
  
  *(undefined2 *)(unaff_EBP + -0x70) = 0x7e8;
  puVar11 = *(ushort **)(unaff_EBP + -0x80);
  puVar9 = *(ushort **)(unaff_EBP + -0x6c);
  sVar8 = *(short *)(unaff_EBP + -100);
  FUN_0042044b();
  uVar5 = extraout_ECX;
  uVar7 = extraout_EDX;
  while( true ) {
    psVar1 = (short *)(unaff_EBP + -0x70);
    sVar4 = *psVar1;
    *psVar1 = *psVar1 + -1;
    puVar10 = puVar9;
    if (SBORROW2(sVar4,1) != *psVar1 < 0) break;
    uVar6 = (undefined2)((uint)uVar5 >> 0x10);
    sVar4 = sVar8 - *(short *)(unaff_EBP + -0x60);
    uVar3 = (ushort)uVar7;
    if (sVar8 < *(short *)(unaff_EBP + -0x60)) {
      uVar5 = CONCAT22(uVar6,-sVar4);
      puVar10 = puVar9 + 1;
      uVar3 = *puVar9 << ((byte)-sVar4 & 0x1f) & uVar3;
      if (*(ushort **)(unaff_EBP + -0x2c) <= puVar10) {
        uVar12 = FUN_0042045d(uVar5,uVar7);
        uVar7 = (undefined4)((ulonglong)uVar12 >> 0x20);
        if ((short)uVar12 == 0) break;
        puVar10 = *(ushort **)(unaff_EBP + -0x28);
        uVar5 = extraout_ECX_00;
      }
      sVar4 = 0x10 - (short)uVar5;
      uVar5 = CONCAT22((short)((uint)uVar5 >> 0x10),uVar3);
      uVar3 = *puVar10 >> ((byte)sVar4 & 0x1f) | uVar3;
    }
    else {
      uVar5 = CONCAT22(uVar6,sVar4);
      if (sVar4 == 0) {
        puVar10 = puVar9 + 1;
        uVar3 = *puVar9 & uVar3;
        if (*(ushort **)(unaff_EBP + -0x2c) <= puVar10) {
          uVar12 = FUN_0042045d(uVar5,uVar7);
          uVar7 = (undefined4)((ulonglong)uVar12 >> 0x20);
          if ((short)uVar12 == 0) break;
          puVar10 = *(ushort **)(unaff_EBP + -0x28);
          uVar5 = extraout_ECX_03;
        }
        sVar4 = 0x10;
      }
      else {
        uVar3 = *puVar9 >> ((byte)sVar4 & 0x1f) & uVar3;
      }
    }
    puVar2 = puVar11 + 1;
    *puVar11 = uVar3;
    sVar8 = sVar4;
    puVar9 = puVar10;
    puVar11 = puVar2;
    if (uVar3 == *(ushort *)(unaff_EBP + -8)) {
      FUN_00420888();
      FUN_0042044b();
      uVar5 = extraout_ECX_02;
      uVar7 = extraout_EDX_01;
    }
    else {
      sVar4 = *(short *)(unaff_EBP + -0x68) + 1;
      *(short *)(unaff_EBP + -0x68) = sVar4;
      if ((*(short *)(unaff_EBP + -0x5c) <= sVar4) && (*(short *)(unaff_EBP + -0x60) < 0xc)) {
        *(short *)(unaff_EBP + -0x60) = *(short *)(unaff_EBP + -0x60) + 1;
        *(short *)(unaff_EBP + -0x5c) = *(short *)(unaff_EBP + -0x5c) << 1;
        FUN_0042044b();
        uVar5 = extraout_ECX_01;
        uVar7 = extraout_EDX_00;
      }
    }
  }
  *(short *)(unaff_EBP + -100) = sVar8;
  *(ushort **)(unaff_EBP + -0x6c) = puVar10;
  return;
}

/* 0042044b  FUN_0042044b  (analyzer) */
void FUN_0042044b(void)

{
  return;
}

/* 0042045d  FUN_0042045d  (analyzer) */
undefined8 __fastcall FUN_0042045d(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 extraout_var;
  int iVar2;
  undefined2 *puVar3;
  int unaff_EBP;
  
  uVar1 = FUN_004104f0(*(undefined4 *)(unaff_EBP + -0x28),1,0x1fa0,*(undefined4 *)(unaff_EBP + 0xc))
  ;
  iVar2 = CONCAT22(extraout_var,0xfd0);
  puVar3 = *(undefined2 **)(unaff_EBP + -0x28);
  do {
    *puVar3 = CONCAT11((char)*puVar3,(char)((ushort)*puVar3 >> 8));
    puVar3 = puVar3 + 1;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  return CONCAT44(param_2,uVar1);
}

/* 00420492  FUN_00420492  (analyzer) */
void FUN_00420492(void)

{
  int iVar1;
  undefined2 *puVar2;
  int unaff_EBP;
  
  if (*(ushort *)(unaff_EBP + -0x30) < *(ushort *)(unaff_EBP + 0x18)) {
    iVar1 = (uint)*(ushort *)(unaff_EBP + -0x30) * 4;
    puVar2 = (undefined2 *)(*(int *)(unaff_EBP + 0x24) + iVar1);
    *(undefined2 *)(unaff_EBP + -0x78) = *puVar2;
    *(undefined2 *)(unaff_EBP + -0x74) = puVar2[1];
    FUN_00410550(*(undefined4 *)(unaff_EBP + 0xc),
                 *(undefined4 *)(*(int *)(unaff_EBP + 0x20) + iVar1),0);
    *(short *)(unaff_EBP + -0x30) = *(short *)(unaff_EBP + -0x30) + 1;
  }
  return;
}

/* 004204d5  FUN_004204d5  (analyzer) */
undefined2 FUN_004204d5(void)

{
  short sVar1;
  short sVar2;
  int in_stack_00000010;
  undefined1 auStack_80 [4];
  
  DAT_0043080a = auStack_80;
  FUN_004207f4();
  sVar1 = *(short *)(in_stack_00000010 + 0x10);
  sVar2 = *(short *)(in_stack_00000010 + 0xc);
  FUN_004208a4(8);
  while (0 < (short)((sVar1 - sVar2) + 1)) {
    FUN_0042059c();
    FUN_004207f4();
  }
  return 0;
}

/* 0042058e  FUN_0042058e  (analyzer) */
undefined2 FUN_0042058e(void)

{
  int unaff_EBP;
  
  *(undefined2 *)(unaff_EBP + -0x24) = 0xfffd;
  return *(undefined2 *)(unaff_EBP + -0x24);
}

/* 0042059c  FUN_0042059c  (analyzer) */
void FUN_0042059c(void)

{
  ushort uVar1;
  uint uVar2;
  int unaff_EBP;
  undefined2 *unaff_EDI;
  bool bVar3;
  undefined6 uVar4;
  uint6 uVar5;
  
  FUN_00420888();
  *(undefined2 *)(unaff_EBP + -0x6c) = 0;
  *(undefined2 *)(unaff_EBP + -100) = 0x10;
  *(undefined4 *)(unaff_EBP + -0x58) = *(undefined4 *)(unaff_EBP + -0x28);
  uVar4 = FUN_00420835();
  if ((short)uVar4 != 0) {
    *(short *)(unaff_EBP + -0x24) = (short)uVar4;
    return;
  }
  FUN_0042081b();
  FUN_00420664();
  uVar5 = FUN_0042068a();
  uVar2 = (uint)uVar5;
  do {
    uVar2 = uVar2 & 0xff;
    while( true ) {
      bVar3 = false;
      *(short *)(unaff_EBP + -0x1c) = (short)uVar2;
      uVar5 = FUN_0042068a();
      if (bVar3) {
        FUN_00420664();
        FUN_00420664();
        FUN_00420727();
        if (*(short *)(unaff_EBP + -100) < 0x10) {
          *unaff_EDI = CONCAT11((char)*(undefined2 *)(unaff_EBP + -0x6c),
                                (char)((ushort)*(undefined2 *)(unaff_EBP + -0x6c) >> 8));
        }
        FUN_004207cd();
        return;
      }
      *(char *)(unaff_EBP + -0x20) = (char)uVar5;
      uVar1 = *(ushort *)(unaff_EBP + -0x1c);
      FUN_004206b6();
      if (bVar3) break;
      uVar2 = (uint)uVar1;
    }
    FUN_004206f2();
    FUN_00420664();
    uVar2 = (uint)*(byte *)(unaff_EBP + -0x20);
    if (0xffd < (short)uVar1) {
      FUN_00420664();
      FUN_0042081b();
      uVar2 = (uint)*(byte *)(unaff_EBP + -0x20);
    }
  } while( true );
}

/* 00420664  FUN_00420664  (analyzer) */
void FUN_00420664(void)

{
  undefined2 *puVar1;
  undefined2 in_AX;
  int unaff_EBP;
  
  puVar1 = *(undefined2 **)(unaff_EBP + -0x58) + 1;
  **(undefined2 **)(unaff_EBP + -0x58) = in_AX;
  *(undefined2 **)(unaff_EBP + -0x58) = puVar1;
  if (puVar1 < *(undefined2 **)(unaff_EBP + -0x2c)) {
    return;
  }
  FUN_00420727();
  FUN_004207cd();
  *(undefined4 *)(unaff_EBP + -0x58) = *(undefined4 *)(unaff_EBP + -0x28);
  return;
}

/* 0042068a  FUN_0042068a  (analyzer) */
uint6 FUN_0042068a(void)

{
  short *psVar1;
  short sVar2;
  undefined1 uVar3;
  undefined4 in_EAX;
  undefined2 in_DX;
  int unaff_EBP;
  uint6 uVar4;
  
  uVar4 = CONCAT24(in_DX,in_EAX);
  do {
    psVar1 = (short *)(unaff_EBP + -0x3c);
    sVar2 = *psVar1;
    *psVar1 = *psVar1 + -1;
    if (SBORROW2(sVar2,1) == *psVar1 < 0) {
      uVar3 = **(undefined1 **)(unaff_EBP + -0x54);
      *(undefined1 **)(unaff_EBP + -0x54) = *(undefined1 **)(unaff_EBP + -0x54) + 1;
      return CONCAT24((short)(uVar4 >> 0x20),CONCAT31((int3)(uVar4 >> 8),uVar3));
    }
    psVar1 = (short *)(unaff_EBP + -0x48);
    sVar2 = *psVar1;
    *psVar1 = *psVar1 + -1;
    if (*psVar1 == 0 || SBORROW2(sVar2,1) != *psVar1 < 0) {
      return uVar4;
    }
    psVar1 = (short *)(unaff_EBP + -0x50);
    sVar2 = *psVar1;
    *psVar1 = *psVar1 + -1;
    if (*psVar1 == 0 || SBORROW2(sVar2,1) != *psVar1 < 0) {
      return uVar4;
    }
    uVar4 = FUN_00420835();
  } while ((short)uVar4 == 0);
  *(short *)(unaff_EBP + -0x24) = (short)uVar4;
  return uVar4;
}

/* 004206b6  FUN_004206b6  (analyzer) */
void FUN_004206b6(void)

{
  ushort uVar1;
  char in_AL;
  uint unaff_EBX;
  int unaff_EBP;
  int iVar2;
  
  uVar1 = *(ushort *)((unaff_EBX & 0xffff) * 5 + *(int *)(unaff_EBP + 8));
  while( true ) {
    if (uVar1 == 0xffff) {
      return;
    }
    iVar2 = (uint)uVar1 * 5 + *(int *)(unaff_EBP + 8);
    if (*(char *)(iVar2 + 4) == in_AL) break;
    uVar1 = *(ushort *)(iVar2 + 2);
  }
  return;
}

/* 004206f2  FUN_004206f2  (analyzer) */
void FUN_004206f2(void)

{
  ushort uVar1;
  undefined1 in_AL;
  char in_AH;
  uint unaff_EBX;
  int unaff_EBP;
  ushort *puVar2;
  
  puVar2 = (ushort *)((unaff_EBX & 0xffff) * 5 + *(int *)(unaff_EBP + 8));
  uVar1 = *(ushort *)(unaff_EBP + -0x18);
  *(short *)(unaff_EBP + -0x18) = *(short *)(unaff_EBP + -0x18) + 1;
  if (in_AH == '\0') {
    *puVar2 = uVar1;
  }
  else {
    puVar2[1] = uVar1;
  }
  *(undefined1 *)((uint)uVar1 * 5 + *(int *)(unaff_EBP + 8) + 4) = in_AL;
  return;
}

/* 00420727  FUN_00420727  (analyzer) */
int FUN_00420727(void)

{
  short *psVar1;
  ushort *puVar2;
  ushort uVar3;
  ushort in_AX;
  short sVar4;
  ushort uVar5;
  ushort extraout_DX;
  short sVar6;
  int unaff_EBP;
  ushort *puVar7;
  ushort *puVar8;
  ushort *puVar9;
  
  *(ushort *)(unaff_EBP + -0x70) = in_AX >> 1;
  sVar6 = *(short *)(unaff_EBP + -100);
  uVar5 = *(ushort *)(unaff_EBP + -0x6c);
  puVar7 = *(ushort **)(unaff_EBP + -0x28);
  puVar8 = *(ushort **)(unaff_EBP + -0x28);
  while( true ) {
    psVar1 = (short *)(unaff_EBP + -0x70);
    sVar4 = *psVar1;
    *psVar1 = *psVar1 + -1;
    if (SBORROW2(sVar4,1) != *psVar1 < 0) break;
    puVar2 = puVar7 + 1;
    uVar3 = *puVar7;
    sVar4 = sVar6 - *(short *)(unaff_EBP + -0x60);
    if (sVar6 < *(short *)(unaff_EBP + -0x60)) {
      uVar5 = uVar5 | uVar3 >> (-(byte)sVar4 & 0x1f);
      *puVar8 = CONCAT11((char)uVar5,(char)(uVar5 >> 8));
      sVar6 = sVar4 + 0x10;
      uVar5 = uVar3 << ((byte)sVar6 & 0x1f);
      puVar9 = puVar8 + 1;
    }
    else if (sVar4 == 0) {
      puVar9 = puVar8 + 1;
      *puVar8 = CONCAT11((char)(uVar3 | uVar5),(char)((uVar3 | uVar5) >> 8));
      uVar5 = 0;
      sVar6 = 0x10;
    }
    else {
      uVar5 = uVar5 | uVar3 << ((byte)sVar4 & 0x1f);
      sVar6 = sVar6 - *(short *)(unaff_EBP + -0x60);
      puVar9 = puVar8;
    }
    puVar7 = puVar2;
    puVar8 = puVar9;
    if (uVar3 == *(ushort *)(unaff_EBP + -8)) {
      FUN_00420888();
      uVar5 = extraout_DX;
    }
    else {
      sVar4 = *(short *)(unaff_EBP + -0x68) + 1;
      *(short *)(unaff_EBP + -0x68) = sVar4;
      if (*(short *)(unaff_EBP + -0x5c) <= sVar4) {
        *(short *)(unaff_EBP + -0x60) = *(short *)(unaff_EBP + -0x60) + 1;
        *(short *)(unaff_EBP + -0x5c) = *(short *)(unaff_EBP + -0x5c) << 1;
      }
    }
  }
  *(short *)(unaff_EBP + -100) = sVar6;
  *(ushort *)(unaff_EBP + -0x6c) = uVar5;
  return (int)puVar8 - *(int *)(unaff_EBP + -0x28);
}

/* 004207cd  FUN_004207cd  (analyzer) */
void FUN_004207cd(void)

{
  uint in_EAX;
  uint uVar1;
  int unaff_EBP;
  
  uVar1 = FUN_00410520(*(undefined4 *)(unaff_EBP + -0x28),1,in_EAX & 0xffff,
                       *(undefined4 *)(unaff_EBP + 0xc));
  if (uVar1 < (in_EAX & 0xffff)) {
    FUN_0042058e();
    return;
  }
  return;
}

/* 004207f4  FUN_004207f4  (analyzer) */
void FUN_004207f4(void)

{
  undefined4 uVar1;
  int unaff_EBP;
  
  uVar1 = FUN_00410570(*(undefined4 *)(unaff_EBP + 0xc));
  *(undefined4 *)(*(int *)(unaff_EBP + 0x18) + (uint)*(ushort *)(unaff_EBP + -0x30) * 4) = uVar1;
  *(short *)(unaff_EBP + -0x30) = *(short *)(unaff_EBP + -0x30) + 1;
  return;
}

/* 0042081b  FUN_0042081b  (analyzer) */
void FUN_0042081b(void)

{
  int iVar1;
  int unaff_EBP;
  undefined2 *puVar2;
  
  puVar2 = *(undefined2 **)(unaff_EBP + 8);
  for (iVar1 = 0x2800; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0xffff;
    puVar2 = puVar2 + 1;
  }
  *(undefined2 *)(unaff_EBP + -0x18) = *(undefined2 *)(unaff_EBP + -0x10);
  return;
}

/* 00420835  FUN_00420835  (analyzer) */
undefined6 FUN_00420835(void)

{
  int iVar1;
  undefined4 uVar2;
  uint uVar3;
  int unaff_EBP;
  
  iVar1 = *(int *)(unaff_EBP + 0x14);
  uVar2 = (**(code **)(iVar1 + 0x22))
                    (iVar1,*(undefined4 *)(unaff_EBP + -0x38),*(undefined2 *)(iVar1 + 10),
                     *(undefined2 *)(unaff_EBP + -0x34),*(undefined2 *)(unaff_EBP + -0x44),iVar1);
  *(short *)(unaff_EBP + -0x34) = *(short *)(unaff_EBP + -0x34) + 1;
  uVar3 = (uint)*(ushort *)(unaff_EBP + -0x40);
  if (*(ushort *)(unaff_EBP + -0x40) == 3) {
    FUN_004209a5(*(undefined1 **)(unaff_EBP + -0x38),*(ushort *)(unaff_EBP + -0x44));
  }
  iVar1 = (uVar3 & 0xffff) * (uint)*(ushort *)(unaff_EBP + -0x44);
  *(short *)(unaff_EBP + -0x3c) = (short)iVar1;
  *(undefined4 *)(unaff_EBP + -0x54) = *(undefined4 *)(unaff_EBP + -0x38);
  return CONCAT24((short)((uint)iVar1 >> 0x10),uVar2);
}

/* 00420888  FUN_00420888  (analyzer) */
void FUN_00420888(void)

{
  int unaff_EBP;
  
  *(undefined2 *)(unaff_EBP + -0x68) = *(undefined2 *)(unaff_EBP + -0x10);
  *(ushort *)(unaff_EBP + -0x60) = *(byte *)(unaff_EBP + -4) + 1;
  *(undefined2 *)(unaff_EBP + -0x5c) = *(undefined2 *)(unaff_EBP + -0x14);
  return;
}

/* 004208a4  FUN_004208a4  (analyzer) */
void __fastcall FUN_004208a4(byte param_1)

{
  short sVar1;
  int unaff_EBP;
  
  *(byte *)(unaff_EBP + -4) = param_1;
  sVar1 = 1 << (param_1 & 0x1f);
  *(short *)(unaff_EBP + -0x14) = sVar1 << 1;
  *(short *)(unaff_EBP + -8) = sVar1;
  *(short *)(unaff_EBP + -0xc) = sVar1 + 1;
  *(short *)(unaff_EBP + -0x10) = sVar1 + 2;
  return;
}

/* 004208c9  FUN_004208c9  (analyzer) */
short __cdecl FUN_004208c9(byte *param_1,int param_2,undefined4 param_3,short param_4)

{
  byte bVar1;
  uint uVar2;
  byte bVar3;
  uint uVar4;
  ushort local_c;
  
  uVar4 = (uint)param_3._2_2_;
  bVar3 = (byte)((uint)param_3 >> 0x10);
  uVar2 = 0;
  local_c = (ushort)((short)param_3 << 3) / param_3._2_2_;
  while( true ) {
    if ((short)local_c < 1) break;
    uVar4 = uVar2 >> 3;
    bVar1 = (byte)(CONCAT11((char)*(undefined2 *)(param_2 + uVar4),
                            (char)((ushort)*(undefined2 *)(param_2 + uVar4) >> 8)) >>
                  (0x10 - (((byte)uVar2 & 7) + bVar3) & 0x1f)) & (char)(1 << (bVar3 & 0x1f)) - 1U;
    if (param_4 == 0) {
      bVar1 = bVar1 << (8 - bVar3 & 0x1f);
    }
    *param_1 = bVar1;
    uVar2 = (uint)(ushort)((short)uVar2 + param_3._2_2_);
    param_1 = param_1 + 1;
    local_c = local_c - 1;
  }
  return (short)uVar4 + 1;
}

/* 00420947  FUN_00420947  (analyzer) */
void __cdecl FUN_00420947(undefined2 *param_1,ushort param_2)

{
  uint uVar1;
  
  uVar1 = (uint)(param_2 >> 1);
  if (uVar1 != 0) {
    do {
      *param_1 = CONCAT11((char)*param_1,(char)((ushort)*param_1 >> 8));
      param_1 = param_1 + 1;
      uVar1 = uVar1 - 1;
    } while (uVar1 != 0);
  }
  return;
}

/* 00420965  FUN_00420965  (analyzer) */
void __cdecl FUN_00420965(undefined2 *param_1,ushort param_2)

{
  undefined2 uVar1;
  uint uVar2;
  
  uVar2 = (uint)(param_2 >> 2);
  if (uVar2 != 0) {
    do {
      uVar1 = *param_1;
      *param_1 = CONCAT11((char)param_1[1],(char)((ushort)param_1[1] >> 8));
      param_1[1] = CONCAT11((char)uVar1,(char)((ushort)uVar1 >> 8));
      param_1 = param_1 + 2;
      uVar2 = uVar2 - 1;
    } while (uVar2 != 0);
  }
  return;
}

/* 00420990  FUN_00420990  (analyzer) */
void __cdecl FUN_00420990(byte *param_1,ushort param_2)

{
  uint uVar1;
  
  uVar1 = (uint)param_2;
  if (uVar1 != 0) {
    do {
      *param_1 = ~*param_1;
      param_1 = param_1 + 1;
      uVar1 = uVar1 - 1;
    } while (uVar1 != 0);
  }
  return;
}

/* 004209a5  FUN_004209a5  (analyzer) */
void __cdecl FUN_004209a5(undefined1 *param_1,ushort param_2)

{
  undefined1 uVar1;
  uint uVar2;
  
  uVar2 = (uint)param_2;
  if (uVar2 != 0) {
    do {
      uVar1 = *param_1;
      *param_1 = param_1[2];
      param_1[2] = uVar1;
      param_1 = param_1 + 3;
      uVar2 = uVar2 - 1;
    } while (uVar2 != 0);
  }
  return;
}

/* 004209c4  FUN_004209c4  (analyzer) */
short FUN_004209c4(ushort param_1,int param_2,ushort param_3,short param_4)

{
  byte *pbVar1;
  byte bVar2;
  ushort uVar3;
  ushort uVar4;
  short sVar5;
  byte *pbVar6;
  undefined2 in_ES;
  
  sVar5 = 0;
  param_1 = param_1 - param_3;
  pbVar6 = (byte *)(param_2 + (uint)(param_3 >> 3));
  uVar3 = 8 - (param_3 & 7);
  if ((short)param_1 < (short)uVar3) {
    uVar3 = param_1;
  }
  if ((short)uVar3 < 8) {
    bVar2 = 0x80 >> ((byte)param_3 & 7);
    uVar4 = uVar3;
    if (param_4 == 0) {
      for (; (uVar3 = uVar4 - 1, 0 < (short)uVar4 &&
             (pbVar1 = (byte *)segment(in_ES,(short)pbVar6), (*pbVar1 & bVar2) == 0));
          bVar2 = bVar2 >> 1) {
        sVar5 = sVar5 + 1;
        uVar4 = uVar3;
      }
    }
    else {
      for (; (uVar3 = uVar4 - 1, 0 < (short)uVar4 &&
             (pbVar1 = (byte *)segment(in_ES,(short)pbVar6), (*pbVar1 & bVar2) != 0));
          bVar2 = bVar2 >> 1) {
        sVar5 = sVar5 + 1;
        uVar4 = uVar3;
      }
    }
    param_1 = param_1 - sVar5;
    pbVar6 = pbVar6 + 1;
  }
  if ((uVar3 == 0xffff) || (uVar3 == 8)) {
    bVar2 = 0;
    uVar3 = param_1 >> 3;
    if (param_4 != 0) {
      bVar2 = 0xff;
    }
    for (; (0 < (short)uVar3 && (*pbVar6 == bVar2)); pbVar6 = pbVar6 + 1) {
      sVar5 = sVar5 + 8;
      param_1 = param_1 - 8;
      uVar3 = uVar3 - 1;
    }
    if (param_1 != 0) {
      bVar2 = 0x80;
      if (param_4 == 0) {
        for (; (0 < (short)param_1 && ((*pbVar6 & bVar2) == 0)); bVar2 = bVar2 >> 1) {
          sVar5 = sVar5 + 1;
          param_1 = param_1 - 1;
        }
      }
      else {
        for (; (0 < (short)param_1 &&
               (pbVar1 = (byte *)segment(in_ES,(short)pbVar6), (*pbVar1 & bVar2) != 0));
            bVar2 = bVar2 >> 1) {
          sVar5 = sVar5 + 1;
          param_1 = param_1 - 1;
        }
      }
    }
  }
  return sVar5;
}

/* 00420aa6  FUN_00420aa6  (analyzer) */
undefined4 __fastcall FUN_00420aa6(undefined4 param_1,undefined4 param_2,undefined1 param_3)

{
  undefined4 *in_EAX;
  undefined4 unaff_EBX;
  undefined4 unaff_EBP;
  undefined4 unaff_ESI;
  undefined4 unaff_EDI;
  undefined2 in_ES;
  undefined2 in_CS;
  undefined2 in_SS;
  undefined2 in_DS;
  undefined2 in_FS;
  undefined2 in_GS;
  undefined4 unaff_retaddr;
  
  *in_EAX = unaff_EBX;
  in_EAX[1] = param_1;
  in_EAX[2] = param_2;
  in_EAX[3] = unaff_ESI;
  in_EAX[4] = unaff_EDI;
  in_EAX[5] = unaff_EBP;
  in_EAX[6] = unaff_retaddr;
  in_EAX[7] = &param_3;
  *(undefined2 *)(in_EAX + 8) = in_ES;
  *(undefined2 *)((int)in_EAX + 0x22) = in_DS;
  *(undefined2 *)(in_EAX + 9) = in_CS;
  *(undefined2 *)((int)in_EAX + 0x26) = in_FS;
  *(undefined2 *)(in_EAX + 10) = in_GS;
  *(undefined2 *)((int)in_EAX + 0x2a) = in_SS;
  return 0;
}
