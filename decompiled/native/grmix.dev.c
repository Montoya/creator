/* grmix.dev | Graphics driver, software rasterizer and Direct3D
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
  if ((param_2 == 1) || (param_2 == 2)) {
    iVar1 = FUN_10023060(param_1,param_2);
    if (iVar1 == 0) {
      return 0;
    }
  }
  _DAT_100288f0 = param_1;
  if ((param_2 == 0) || (param_2 == 3)) {
    iVar1 = FUN_10023060(param_1,param_2);
    if (iVar1 == 0) {
      return 0;
    }
  }
  return 1;
}

/* 10001060  APIEntryPoint  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl APIEntryPoint(undefined4 param_1,undefined4 *param_2,short param_3)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
                    /* 0x1060  1  APIEntryPoint */
  if (param_3 == 0) {
    DAT_1005b75c = param_2;
    puVar3 = &DAT_1005b760;
    for (iVar2 = 0x232; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar3 = *param_2;
      param_2 = param_2 + 1;
      puVar3 = puVar3 + 1;
    }
    uVar1 = FUN_10006730();
    _DAT_10025010 = (short)uVar1;
    if (_DAT_10025010 == 0) goto LAB_100010af;
  }
  else {
    _DAT_10025010 = FUN_10006740();
  }
  puVar3 = &DAT_1005b760;
  puVar4 = DAT_1005b75c;
  for (iVar2 = 0x232; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar4 = *puVar3;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
  }
LAB_100010af:
  return &DAT_10025010;
}

/* 100010c0  FUN_100010c0  (analyzer) */
void __cdecl FUN_100010c0(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_1005b75c + 0x10))(param_1,param_2,param_3);
  return;
}

/* 100010e0  FUN_100010e0  (analyzer) */
void __cdecl
FUN_100010e0(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_1005b75c + 0x14))(param_1,param_2,param_3,param_4);
  return;
}

/* 10001110  FUN_10001110  (analyzer) */
void __cdecl
FUN_10001110(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  (**(code **)(DAT_1005b75c + 200))(param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8)
  ;
  return;
}

/* 10001150  FUN_10001150  (analyzer) */
void __cdecl FUN_10001150(undefined4 param_1)

{
  (**(code **)(DAT_1005b75c + 0x128))(param_1);
  return;
}

/* 10001170  FUN_10001170  (analyzer) */
void __cdecl FUN_10001170(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1005b75c + 300))(param_1,param_2);
  return;
}

/* 10001190  FUN_10001190  (analyzer) */
void __cdecl FUN_10001190(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_1005b75c + 0x5fc))(param_1,param_2);
  return;
}

/* 100011b0  FUN_100011b0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl
FUN_100011b0(uint param_1,undefined4 param_2,uint param_3,uint param_4,int param_5,int param_6,
            float param_7,float param_8)

{
  float fVar1;
  float fVar2;
  float fVar3;
  uint uVar4;
  int *piVar5;
  short sVar6;
  int iVar7;
  int *piVar8;
  int iVar9;
  float *pfVar10;
  undefined4 *puVar11;
  float *pfVar12;
  undefined4 *puVar13;
  longlong lVar14;
  undefined1 unaff_retaddr;
  int iStack00000030;
  float fStack0000003c;
  float in_stack_00000040;
  int iStack00000050;
  float fStack0000005c;
  short sVar15;
  int in_stack_00001020;
  undefined4 uVar16;
  short *in_stack_00001024;
  byte in_stack_00001028;
  float afStack_220 [128];
  
  FUN_100231e0(unaff_retaddr);
  iVar9 = 0;
  param_1 = 0;
  if (DAT_10029260 == 0) {
    return;
  }
  if (*(char *)((int)in_stack_00001024 + 0x13) == -1) {
    return;
  }
  if ((in_stack_00001028 & 0x10) != 0) {
    DAT_1005b6f4 = (int)*in_stack_00001024;
    if (DAT_10028918 != DAT_1005b6f4) {
      if ((DAT_1002890c != 0) && (*(int *)(DAT_10029310 + 0x28 + DAT_1005b6f4 * 0x38) == 0)) {
        if (DAT_10028908 == 0) {
          iVar9 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
          if (iVar9 != 0) {
            return;
          }
          DAT_10028908 = 1;
        }
        FUN_10002080();
      }
      DAT_10025030 = 0xffffffff;
      DAT_10028918 = DAT_1005b6f4;
    }
    FUN_10003ac0((int *)(DAT_10029310 + DAT_1005b6f4 * 0x38));
    DAT_10028914 = *(undefined4 *)(DAT_10029310 + 0x28 + DAT_1005b6f4 * 0x38);
    return;
  }
  iVar7 = in_stack_00001020;
  if (0 < (short)in_stack_00001020) {
    pfVar10 = (float *)(in_stack_00001024 + 2);
    piVar8 = &iStack00000030;
    do {
      sVar6 = *(short *)((int)pfVar10 + -2);
      piVar8[-5] = (int)(float)(int)*(short *)(pfVar10 + -1);
      piVar8[-4] = (int)(float)(int)sVar6;
      if (((iVar9 == 0) || ((float)piVar8[-0xd] != (float)piVar8[-5])) ||
         ((float)piVar8[-0xc] != (float)piVar8[-4])) {
        fVar3 = pfVar10[3];
        piVar8[-1] = (0xff - ((uint)fVar3 >> 0x18)) * 0x1000000 |
                     CONCAT31((int3)((uint)fVar3 >> 8),(char)((uint)fVar3 >> 0x10)) & 0xffff |
                     ((uint)fVar3 & 0xff) << 0x10;
        if (((in_stack_00001028 & 0x80) == 0) || ((*DAT_100580b8 & 0x30) == 0)) {
LAB_100013a1:
          *piVar8 = 0;
          in_stack_00001020 = iVar7;
        }
        else {
          uVar4 = DAT_100580b8[9];
          if ((float)(int)uVar4 < *pfVar10) {
            if ((float)(int)DAT_100580b8[0xb] <= *pfVar10) goto LAB_100013a1;
            lVar14 = ftol(((float10)1.0 -
                          ((float10)*pfVar10 - (float10)(int)uVar4) /
                          (float10)(int)(DAT_100580b8[0xb] - uVar4)) * (float10)255.0);
            *piVar8 = (int)lVar14 << 0x18;
            in_stack_00001020 = iVar7;
          }
          else {
            *piVar8 = -0x1000000;
            in_stack_00001020 = iVar7;
          }
        }
        piVar5 = piVar8 + 8;
        fVar3 = *pfVar10;
        fVar1 = pfVar10[1];
        fVar2 = pfVar10[2];
        iVar7 = in_stack_00001020;
        piVar8[-3] = (int)(1.0 - _DAT_100443b4 / *pfVar10);
        piVar8[-2] = (int)(1.0 / fVar3);
        piVar8[1] = (int)fVar1;
        piVar8[2] = (int)fVar2;
      }
      else {
        iVar9 = iVar9 + -1;
        in_stack_00001020 = in_stack_00001020 + -1;
        piVar5 = piVar8;
        iVar7 = in_stack_00001020;
      }
      pfVar10 = pfVar10 + 5;
      iVar9 = iVar9 + 1;
      piVar8 = piVar5;
    } while (iVar9 < (short)in_stack_00001020);
  }
  sVar6 = (short)in_stack_00001020;
  if (sVar6 != 1) {
    if ((param_7 == afStack_220[sVar6 * 8 + 0x87]) &&
       (param_8 == *(float *)((int)register0x00000010 + sVar6 * 0x20))) {
      iVar7 = in_stack_00001020 + -1;
      sVar6 = (short)iVar7;
    }
    sVar15 = (short)iVar7;
    if (sVar6 != 1) {
      if (sVar6 == 2) {
        if (in_stack_00000040 < param_8) {
          pfVar10 = &param_7;
          pfVar12 = &fStack0000005c;
          for (iVar9 = 8; iVar9 != 0; iVar9 = iVar9 + -1) {
            *pfVar12 = *pfVar10;
            pfVar10 = pfVar10 + 1;
            pfVar12 = pfVar12 + 1;
          }
          pfVar10 = &fStack0000003c;
          pfVar12 = &param_7;
          for (iVar9 = 8; iVar9 != 0; iVar9 = iVar9 + -1) {
            *pfVar12 = *pfVar10;
            pfVar10 = pfVar10 + 1;
            pfVar12 = pfVar12 + 1;
          }
          puVar11 = &fStack0000005c;
          puVar13 = &fStack0000003c;
          for (iVar9 = 8; sVar15 = (short)iVar7, iVar9 != 0; iVar9 = iVar9 + -1) {
            *puVar13 = *puVar11;
            puVar11 = puVar11 + 1;
            puVar13 = puVar13 + 1;
          }
        }
        param_1 = 0x100000;
      }
      goto LAB_10001495;
    }
  }
  uVar16 = 2;
  sVar6 = 2;
  pfVar10 = &param_7;
  pfVar12 = &fStack0000003c;
  for (iVar9 = 8; sVar15 = (short)uVar16, iVar9 != 0; iVar9 = iVar9 + -1) {
    *pfVar12 = *pfVar10;
    pfVar10 = pfVar10 + 1;
    pfVar12 = pfVar12 + 1;
  }
LAB_10001495:
  if ((in_stack_00001028 & 0x80) != 0) {
    param_1 = param_1 | 0x20000;
  }
  if (((in_stack_00001028 & 4) == 0) &&
     (((((byte)DAT_100292d8 & 2) != 0 ||
       (((*DAT_100580b8 & 3) == 0 && ((in_stack_00001028 & 1) != 0)))) &&
      (param_1 = param_1 | 2, DAT_10029570 == 0)))) {
    sVar6 = sVar15;
    FUN_10001fb0();
    param_3 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 8);
    param_4 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0xc);
    param_5 = *(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 10) + 1;
    param_6 = *(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0xe) + 1;
    (**(code **)(*DAT_100596d4 + 0x30))(DAT_100596d4,1,&param_3,2);
    DAT_10029570 = 1;
    sVar15 = sVar6;
  }
  if (((DAT_100292b0 & 0x200) != 0) || ((*DAT_100580b8 & 0x30) != 0)) {
    iVar9 = 1;
    if (1 < sVar6) {
      piVar8 = &iStack00000050;
      piVar5 = (int *)(in_stack_00001024 + 0x12);
      do {
        if ((*piVar5 != *(int *)(in_stack_00001024 + 8)) || (*piVar8 != iStack00000030)) {
          param_1 = param_1 | 0x20;
          break;
        }
        iVar9 = iVar9 + 1;
        piVar5 = piVar5 + 5;
        piVar8 = piVar8 + 8;
      } while (iVar9 < sVar6);
      sVar6 = sVar15;
    }
  }
  uVar4 = *DAT_100580b8;
  if ((uVar4 & 0x200) == 0) {
    param_1 = param_1 | 0x2000;
  }
  if ((uVar4 & 0x400) == 0) {
    param_1 = param_1 | 0x4000;
  }
  if ((uVar4 & 0x800) == 0) {
    param_1 = param_1 | 0x8000;
  }
  FUN_10001950((int)sVar6,&param_7,param_1);
  return;
}

/* 100015f0  FUN_100015f0  (analyzer) */
undefined4 __cdecl
FUN_100015f0(uint param_1,float *param_2,undefined4 *param_3,short *param_4,float *param_5,
            undefined4 *param_6,float param_7,float param_8,float *param_9,undefined4 param_10,
            undefined4 param_11,float param_12,undefined4 param_13,undefined4 param_14,
            undefined4 param_15,undefined4 param_16)

{
  undefined1 *puVar1;
  short *psVar2;
  float fVar3;
  short *psVar4;
  undefined4 uVar5;
  int iVar6;
  float *pfVar7;
  undefined4 *puVar8;
  short sVar9;
  undefined4 *puVar10;
  undefined4 *puVar11;
  float *pfVar12;
  int iVar13;
  undefined1 unaff_retaddr;
  float **ppfVar14;
  int in_stack_00001024;
  
  FUN_100231e0(unaff_retaddr);
  if (DAT_10029260 == 0) {
    return 0;
  }
  param_1 = *(ushort *)(in_stack_00001024 + 4) & 0x7fff;
  if (0x80 < (ushort)param_1) {
    param_1 = 0x80;
  }
  param_4 = (short *)(in_stack_00001024 + 6);
  puVar1 = (undefined1 *)(DAT_10057a84 + (uint)*(byte *)(in_stack_00001024 + 3) * 4);
  param_2 = (float *)CONCAT31(param_2._1_3_,puVar1[1]);
  iVar6 = 0;
  param_7 = (float)CONCAT31(CONCAT21(CONCAT11(-1 - *(char *)(DAT_10057a84 + 3 +
                                                            (uint)*(byte *)(in_stack_00001024 + 3) *
                                                            4),*puVar1),puVar1[1]),puVar1[2]);
  sVar9 = 0;
  if ((short)param_1 != 0) {
    param_3 = &param_15;
    ppfVar14 = &param_9;
    param_2 = &param_8;
    param_6 = &param_14;
    puVar8 = &param_11;
    puVar11 = &param_10;
    puVar10 = &param_13;
    pfVar7 = &param_12;
    do {
      *param_2 = (float)(int)*param_4;
      param_5 = (float *)(float)(int)param_4[1];
      *ppfVar14 = param_5;
      if (((iVar6 == 0) || (param_2[-8] != *param_2)) || ((float)ppfVar14[-8] != (float)param_5)) {
        *pfVar7 = param_7;
        *puVar10 = 0;
        *puVar11 = 0;
        *puVar8 = 0x3f800000;
        *param_6 = 0;
        *param_3 = 0;
      }
      else {
        iVar6 = iVar6 + -1;
        param_2 = param_2 + -8;
        pfVar7 = pfVar7 + -8;
        ppfVar14 = ppfVar14 + -8;
        puVar10 = puVar10 + -8;
        param_6 = param_6 + -8;
        puVar11 = puVar11 + -8;
        puVar8 = puVar8 + -8;
        param_3 = param_3 + -8;
        param_1 = param_1 - 1;
      }
      pfVar7 = pfVar7 + 8;
      ppfVar14 = ppfVar14 + 8;
      param_4 = (short *)((int)param_4 + (int)DAT_10058060);
      param_6 = param_6 + 8;
      iVar6 = iVar6 + 1;
      param_3 = param_3 + 8;
      param_2 = param_2 + 8;
      puVar10 = puVar10 + 8;
      puVar11 = puVar11 + 8;
      puVar8 = puVar8 + 8;
      sVar9 = (short)param_1;
    } while (iVar6 < (short)param_1);
  }
  if (sVar9 != 1) {
    if ((param_8 == *(float *)((int)register0x00000010 + sVar9 * 0x20)) &&
       ((float)param_9 == (float)(&param_1)[sVar9 * 8])) {
      param_1 = param_1 - 1;
    }
    sVar9 = (short)param_1;
    if (sVar9 != 1) goto LAB_10001823;
  }
  param_1 = 2;
  pfVar7 = &param_8;
  pfVar12 = (float *)&param_16;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pfVar12 = *pfVar7;
    pfVar7 = pfVar7 + 1;
    pfVar12 = pfVar12 + 1;
  }
  sVar9 = 2;
LAB_10001823:
  if (2 < sVar9) {
    iVar13 = (int)sVar9;
    param_5 = param_9;
    iVar6 = 0;
    param_7 = param_8;
    if (0 < iVar13) {
      psVar4 = *(short **)((int)register0x00000010 + iVar13 * 0x20);
      pfVar7 = (float *)register0x00000010;
      puVar8 = (undefined4 *)(&param_1)[iVar13 * 8];
      do {
        pfVar12 = pfVar7 + 8;
        param_4 = psVar4;
        psVar2 = (short *)*pfVar12;
        param_3 = puVar8;
        puVar11 = (undefined4 *)pfVar7[9];
        if (iVar6 == iVar13 + -1) {
          param_2 = param_5;
          fVar3 = param_7;
        }
        else {
          fVar3 = pfVar7[0x10];
          param_2 = (float *)pfVar7[0x11];
        }
        if ((((float)param_2 <= (float)puVar11) && ((float)puVar11 <= (float)puVar8)) ||
           ((fVar3 <= (float)psVar2 && ((float)psVar4 <= (float)psVar2)))) {
          *pfVar12 = *pfVar12 - -1.0;
        }
        if ((((float)psVar2 <= fVar3) && ((float)psVar4 <= (float)psVar2)) ||
           (((float)param_2 <= (float)puVar11 && ((float)puVar8 <= (float)puVar11)))) {
          pfVar7[9] = pfVar7[9] - -1.0;
        }
        iVar6 = iVar6 + 1;
        psVar4 = psVar2;
        pfVar7 = pfVar12;
        puVar8 = puVar11;
      } while (iVar6 < iVar13);
      sVar9 = (short)param_1;
    }
  }
  uVar5 = FUN_10001950((int)sVar9,&param_8,0);
  return uVar5;
}

/* 10001950  FUN_10001950  (analyzer) */
void __cdecl FUN_10001950(uint param_1,undefined4 *param_2,uint param_3)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  short sVar5;
  undefined4 *puVar6;
  
  if (((char)((uint)param_2[4] >> 0x18) != -1) || ((param_3 & 0x20000) != 0)) {
    param_3 = param_3 | 0x10000;
  }
  if (DAT_1002890c == 0) {
    iVar1 = (**(code **)(*DAT_10028920 + 0x10))(DAT_10028920,&DAT_1005b700);
    uVar3 = DAT_1005b70c;
    if (iVar1 != 0) {
      return;
    }
    DAT_1005b720 = DAT_1005b710;
    puVar6 = DAT_1005b710;
    for (uVar2 = DAT_1005b70c >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
      *puVar6 = 0;
      puVar6 = puVar6 + 1;
    }
    for (uVar3 = uVar3 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
      *(undefined1 *)puVar6 = 0;
      puVar6 = (undefined4 *)((int)puVar6 + 1);
    }
    DAT_1005b714 = DAT_1005b720;
    DAT_1005b670 = DAT_1005b720 + DAT_1005b758 * 8;
    puVar6 = &DAT_1005b6c0;
    DAT_1005b71c = (short *)DAT_1005b670;
    for (iVar1 = 0xc; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar6 = 0;
      puVar6 = puVar6 + 1;
    }
    DAT_1005b6c0 = 0x30;
    DAT_1005b6c8 = 0;
    *(undefined1 *)DAT_1005b670 = 9;
    *(undefined1 *)((int)DAT_1005b71c + 1) = 0x10;
    *(undefined2 *)((int)DAT_1005b71c + 2) = 1;
    DAT_100288f8 = (undefined4 *)((int)DAT_1005b71c + 4);
    DAT_1005b71c = (short *)DAT_100288f8;
    *DAT_100288f8 = 2;
    *(undefined2 *)((int)DAT_1005b71c + 4) = 0;
    *(undefined2 *)((int)DAT_1005b71c + 6) = 0;
    *(undefined4 *)((int)DAT_1005b71c + 8) = 0;
    *(undefined4 *)((int)DAT_1005b71c + 0xc) = 0;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 0x10);
    DAT_1002890c = 1;
  }
  if ((DAT_10025030 == 0xffffffff) || (DAT_10025030 != param_3)) {
    if (((param_3 & 0x20000) == 0) || ((*DAT_100580b8 & 0x30) == 0)) {
      *(undefined1 *)DAT_1005b71c = 8;
      *(undefined1 *)((int)DAT_1005b71c + 1) = 8;
      *(undefined2 *)((int)DAT_1005b71c + 2) = 0xb;
      DAT_1005b71c = (short *)((int)DAT_1005b71c + 4);
      *(undefined4 *)DAT_1005b71c = 0x1c;
      *(undefined4 *)((int)DAT_1005b71c + 4) = 0;
    }
    else {
      *(undefined1 *)DAT_1005b71c = 8;
      *(undefined1 *)((int)DAT_1005b71c + 1) = 8;
      *(undefined2 *)((int)DAT_1005b71c + 2) = 0xc;
      DAT_1005b71c = (short *)((int)DAT_1005b71c + 4);
      *(undefined4 *)DAT_1005b71c = 0x1c;
      *(undefined4 *)((int)DAT_1005b71c + 4) = 1;
      DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
      *(undefined4 *)DAT_1005b71c = 0x22;
      *(uint *)((int)DAT_1005b71c + 4) =
           ((uint)DAT_100580b8[0x3d] | (DAT_100580b8[0x3c] | 0xffffff00) << 8) << 8 |
           (uint)DAT_100580b8[0x3e];
    }
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 9;
    *(uint *)((int)DAT_1005b71c + 4) = ((param_3 & 0x20) != 0) + 1;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 7;
    *(uint *)((int)DAT_1005b71c + 4) = param_3 >> 1 & 1;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 0x10;
    *(uint *)((int)DAT_1005b71c + 4) = ~param_3 >> 0x14 & 1;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 1;
    *(uint *)((int)DAT_1005b71c + 4) = -(uint)((param_3 & 0x20000) != 0) & DAT_10028914;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 0x1b;
    uVar3 = param_3 >> 0x10 & 1;
    *(uint *)((int)DAT_1005b71c + 4) = uVar3;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 0x29;
    *(uint *)((int)DAT_1005b71c + 4) = uVar3;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 4;
    *(uint *)((int)DAT_1005b71c + 4) = param_3 >> 0xe & 1;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 0x11;
    iVar1 = 2 - (uint)((param_3 & 0x8000) != 0);
    *(int *)((int)DAT_1005b71c + 4) = iVar1;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 0x12;
    *(int *)((int)DAT_1005b71c + 4) = iVar1;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    *(undefined4 *)DAT_1005b71c = 0x1a;
    *(uint *)((int)DAT_1005b71c + 4) = param_3 >> 0xd & 1;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 8);
    DAT_10025030 = param_3;
  }
  iVar1 = DAT_1005b6c8;
  if (DAT_1005b714 != param_2) {
    puVar6 = DAT_1005b714;
    for (iVar4 = (param_1 & 0x7ffffff) << 3; iVar4 != 0; iVar4 = iVar4 + -1) {
      *puVar6 = *param_2;
      param_2 = param_2 + 1;
      puVar6 = puVar6 + 1;
    }
    for (iVar4 = 0; iVar4 != 0; iVar4 = iVar4 + -1) {
      *(undefined1 *)puVar6 = *(undefined1 *)param_2;
      param_2 = (undefined4 *)((int)param_2 + 1);
      puVar6 = (undefined4 *)((int)puVar6 + 1);
    }
  }
  DAT_1005b714 = DAT_1005b714 + param_1 * 8;
  *DAT_100288f8 = 2;
  *(undefined2 *)(DAT_100288f8 + 1) = 0;
  *(undefined2 *)((int)DAT_100288f8 + 6) = 0;
  DAT_100288f8[2] = iVar1 + param_1;
  DAT_100288f8[3] = 0;
  if (((uint)DAT_1005b71c & 7) == 0) {
    *(undefined1 *)DAT_1005b71c = 3;
    *(undefined1 *)((int)DAT_1005b71c + 1) = 8;
    *(undefined2 *)((int)DAT_1005b71c + 2) = 0;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 4);
  }
  sVar5 = (short)iVar1;
  if ((int)param_1 < 3) {
    if (param_1 == 2) {
      *(undefined1 *)DAT_1005b71c = 2;
      *(undefined1 *)((int)DAT_1005b71c + 1) = 4;
      *(undefined2 *)((int)DAT_1005b71c + 2) = 1;
      DAT_1005b71c = (short *)((int)DAT_1005b71c + 4);
      *DAT_1005b71c = sVar5;
      iVar1 = iVar1 + 1;
    }
    else {
      *(undefined1 *)DAT_1005b71c = 1;
      *(undefined1 *)((int)DAT_1005b71c + 1) = 4;
      *(undefined2 *)((int)DAT_1005b71c + 2) = 1;
      DAT_1005b71c = (short *)((int)DAT_1005b71c + 4);
      *DAT_1005b71c = 1;
    }
    DAT_1005b71c[1] = (short)iVar1;
    DAT_1005b71c = DAT_1005b71c + 2;
  }
  else {
    *(undefined1 *)DAT_1005b71c = 3;
    *(undefined1 *)((int)DAT_1005b71c + 1) = 8;
    *(short *)((int)DAT_1005b71c + 2) = (short)param_1 + -2;
    DAT_1005b71c = (short *)((int)DAT_1005b71c + 4);
    for (iVar1 = param_1 - 2; 0 < iVar1; iVar1 = iVar1 + -1) {
      *DAT_1005b71c = sVar5;
      DAT_1005b71c[1] = (short)iVar1 + 1 + sVar5;
      DAT_1005b71c[2] = sVar5 + (short)iVar1;
      if (iVar1 == param_1 - 2) {
        DAT_1005b71c[3] = 0x700;
      }
      else {
        DAT_1005b71c[3] = 0x71f;
      }
      DAT_1005b71c = DAT_1005b71c + 4;
    }
  }
  DAT_1005b6c8 = DAT_1005b6c8 + param_1;
  if ((DAT_1005b758 - 0x80U < DAT_1005b6c8) ||
     ((uint)(DAT_1005b758 * 0x20) < (uint)((int)DAT_1005b71c - (int)DAT_1005b670))) {
    if (DAT_10028908 == 0) {
      iVar1 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
      if (iVar1 != 0) {
        return;
      }
      DAT_10028908 = 1;
    }
    FUN_10002080();
  }
  return;
}

/* 10001ef0  FUN_10001ef0  (analyzer) */
void FUN_10001ef0(void)

{
  int iVar1;
  int *piVar2;
  int local_2c [4];
  int local_1c;
  float local_18;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  float local_8;
  float local_4;
  
  if (DAT_10028904 != 2) {
    DAT_100580b8 = **(int **)(DAT_1005b75c + 0x830);
    piVar2 = local_2c;
    for (iVar1 = 0xb; iVar1 != 0; iVar1 = iVar1 + -1) {
      *piVar2 = 0;
      piVar2 = piVar2 + 1;
    }
    local_2c[1] = 0;
    local_2c[2] = 0;
    local_2c[3] = (int)DAT_100273c0;
    local_1c = (int)DAT_100273c2;
    local_18 = (float)local_2c[3] * 0.5;
    local_2c[0] = 0x2c;
    local_10 = 0x3f800000;
    local_c = 0x3f800000;
    local_14 = (float)local_1c * 0.5;
    local_4 = (float)*(int *)(DAT_100580b8 + 0x18);
    local_8 = (float)*(int *)(DAT_100580b8 + 0x14);
    (**(code **)(*DAT_100596d4 + 0x14))(DAT_100596d4,local_2c);
    DAT_10028904 = 2;
  }
  return;
}

/* 10001fb0  FUN_10001fb0  (analyzer) */
void FUN_10001fb0(void)

{
  int iVar1;
  uint *puVar2;
  uint local_2c [4];
  int local_1c;
  float local_18;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  float local_8;
  float local_4;
  
  if (DAT_10028904 != 3) {
    iVar1 = *(int *)(DAT_1005b75c + 0x194);
    local_2c[1] = (uint)*(ushort *)(iVar1 + 8);
    local_2c[2] = (uint)*(ushort *)(iVar1 + 0xc);
    local_2c[3] = (*(ushort *)(iVar1 + 10) - local_2c[1]) + 1;
    local_1c = (*(ushort *)(iVar1 + 0xe) - local_2c[2]) + 1;
    puVar2 = local_2c;
    for (iVar1 = 0xb; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar2 = 0;
      puVar2 = puVar2 + 1;
    }
    local_18 = (float)(int)local_2c[3] * 0.5;
    local_2c[0] = 0x2c;
    local_14 = (float)local_1c * 0.5;
    local_10 = 0x3f800000;
    local_c = 0x3f800000;
    local_4 = (float)*(int *)(DAT_100580b8 + 0x18);
    local_8 = (float)*(int *)(DAT_100580b8 + 0x14);
    iVar1 = (**(code **)(*DAT_100596d4 + 0x14))(DAT_100596d4,local_2c);
    if (iVar1 == 0) {
      DAT_10028904 = 3;
    }
  }
  return;
}

/* 10002080  FUN_10002080  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10002080(void)

{
  if (DAT_1002890c != 0) {
    *DAT_1005b71c = 0xb;
    DAT_1005b71c[1] = 0;
    *(undefined2 *)(DAT_1005b71c + 2) = 0;
    DAT_1005b71c = DAT_1005b71c + 4;
    (**(code **)(*DAT_10028920 + 0x14))(DAT_10028920);
    FUN_10001ef0();
    _DAT_1005b6cc = DAT_1005b670 - DAT_1005b720;
    _DAT_1005b6d0 = (int)DAT_1005b71c - DAT_1005b670;
    (**(code **)(*DAT_10028920 + 0x18))(DAT_10028920,&DAT_1005b6c0);
    (**(code **)(*DAT_100596cc + 0x20))(DAT_100596cc,DAT_10028920,DAT_100596d4,2);
    DAT_1005b6c8 = 0;
    DAT_1002890c = 0;
  }
  return;
}

/* 10002130  FUN_10002130  (analyzer) */
void __cdecl FUN_10002130(int param_1)

{
  short *psVar1;
  short sVar2;
  int iVar3;
  byte bVar4;
  int *piVar5;
  byte bVar6;
  short sVar7;
  tagRECT tStack_7c;
  int local_6c [26];
  undefined4 local_4;
  
  if (*(char *)(param_1 + 4) == -1) {
    DAT_100288f4 = -1;
    if ((DAT_10029310 != 0) && (iVar3 = 0, 0 < DAT_100292ec)) {
      piVar5 = (int *)(DAT_100292f4 + 4);
      do {
        if (*(int *)(param_1 + 9) == *piVar5) {
          DAT_100288f4 = (short)iVar3;
          break;
        }
        iVar3 = iVar3 + 1;
        piVar5 = piVar5 + 2;
      } while (iVar3 < DAT_100292ec);
    }
    if (DAT_100288f4 != -1) {
      if (DAT_10028910 == (int *)0x0) {
        bVar4 = 0xff;
        for (sVar2 = DAT_100273c0; sVar2 != 0; sVar2 = sVar2 >> 1) {
          bVar4 = bVar4 + 1;
        }
        bVar6 = 0xff;
        for (sVar2 = DAT_100273c2; sVar2 != 0; sVar2 = sVar2 >> 1) {
          bVar6 = bVar6 + 1;
        }
        piVar5 = local_6c;
        for (iVar3 = 0x1b; iVar3 != 0; iVar3 = iVar3 + -1) {
          *piVar5 = 0;
          piVar5 = piVar5 + 1;
        }
        local_6c[2] = 1 << (bVar6 & 0x1f);
        local_6c[0] = 0x6c;
        local_6c[1] = 7;
        local_4 = 0x800;
        local_6c[3] = 1 << (bVar4 & 0x1f);
        iVar3 = (**(code **)(*DAT_10059664 + 0x18))(DAT_10059664,local_6c,&DAT_10028910,0);
        if (iVar3 != 0) {
          return;
        }
      }
      sVar2 = *(short *)(param_1 + 5);
      if (DAT_100273c0 < *(short *)(param_1 + 5)) {
        sVar2 = DAT_100273c0;
      }
      sVar7 = *(short *)(param_1 + 7);
      if (DAT_100273c2 < *(short *)(param_1 + 7)) {
        sVar7 = DAT_100273c2;
      }
      bVar4 = 0xff;
      for (; sVar2 != 0; sVar2 = sVar2 >> 1) {
        bVar4 = bVar4 + 1;
      }
      bVar6 = 0xff;
      for (; sVar7 != 0; sVar7 = sVar7 >> 1) {
        bVar6 = bVar6 + 1;
      }
      DAT_100273c0 = (short)(1 << (bVar4 & 0x1f));
      DAT_100273c2 = (short)(1 << (bVar6 & 0x1f));
      DAT_100288fc = DAT_100273c2;
      DAT_10028900 = DAT_100273c0;
      SetRect(&tStack_7c,0,0,(int)DAT_100273c0,(int)DAT_100273c2);
      (**(code **)(*DAT_10028910 + 0x14))(DAT_10028910,&tStack_7c,DAT_10059670,&tStack_7c,0,0);
      return;
    }
  }
  else if (DAT_100288f4 != -1) {
    psVar1 = (short *)(DAT_10029310 + DAT_100288f4 * 0x38);
    if ((*(short *)(DAT_10029310 + DAT_100288f4 * 0x38) != DAT_10028900) ||
       (psVar1[1] != DAT_100288fc)) {
      *psVar1 = DAT_10028900;
      piVar5 = *(int **)(psVar1 + 0xe);
      psVar1[1] = DAT_100288fc;
      if (piVar5 != (int *)0x0) {
        (**(code **)(*piVar5 + 8))(piVar5);
        psVar1[0xe] = 0;
        psVar1[0xf] = 0;
      }
      piVar5 = *(int **)(psVar1 + 10);
      if (piVar5 != (int *)0x0) {
        (**(code **)(*piVar5 + 8))(piVar5);
        psVar1[10] = 0;
        psVar1[0xb] = 0;
      }
      piVar5 = *(int **)(psVar1 + 0x10);
      if (piVar5 != (int *)0x0) {
        (**(code **)(*piVar5 + 8))(piVar5);
        psVar1[0x10] = 0;
        psVar1[0x11] = 0;
      }
      piVar5 = *(int **)(psVar1 + 0xc);
      if (piVar5 != (int *)0x0) {
        (**(code **)(*piVar5 + 8))(piVar5);
        psVar1[0xc] = 0;
        psVar1[0xd] = 0;
      }
      piVar5 = *(int **)(psVar1 + 8);
      if (piVar5 != (int *)0x0) {
        (**(code **)(*piVar5 + 8))(piVar5);
        psVar1[8] = 0;
        psVar1[9] = 0;
      }
      psVar1[0x14] = 0;
      psVar1[0x15] = 0;
      psVar1[0x18] = 0;
      psVar1[0x19] = 0;
      if (*(void **)(psVar1 + 6) != (void *)0x0) {
        free(*(void **)(psVar1 + 6));
        psVar1[6] = 0;
        psVar1[7] = 0;
      }
    }
    if ((*(int *)(psVar1 + 10) == 0) || (*(int *)(psVar1 + 0xe) == 0)) {
      FUN_10002f40(psVar1);
    }
    if ((*(int *)(psVar1 + 10) != 0) || (*(int *)(psVar1 + 0xe) == 0)) {
      SetRect(&tStack_7c,0,0,(int)DAT_10028900,(int)DAT_100288fc);
      FUN_10003d70(DAT_10059670);
      piVar5 = *(int **)(psVar1 + 0xc);
      if ((piVar5 != (int *)0x0) &&
         ((*(int *)(psVar1 + 0x10) != 0 &&
          (iVar3 = (**(code **)(*piVar5 + 0x14))
                             (piVar5,&tStack_7c,*(undefined4 *)(psVar1 + 10),&tStack_7c,0,0),
          iVar3 != 0)))) {
        return;
      }
    }
    (**(code **)(*DAT_10059670 + 0x14))(DAT_10059670,&tStack_7c,DAT_10028910,&tStack_7c,0,0);
  }
  return;
}

/* 10002430  FUN_10002430  (analyzer) */
undefined4 * __cdecl FUN_10002430(int param_1,int param_2,undefined2 param_3,undefined1 *param_4)

{
  int iVar1;
  undefined1 *puVar2;
  
  if (param_4 == (undefined1 *)0x0) {
    return (undefined4 *)0x0;
  }
  DAT_1005aa0c = &DAT_1005aa20;
  iVar1 = 0;
  do {
    *(undefined1 *)((int)DAT_1005aa0c + iVar1 + 0x2a) = *param_4;
    puVar2 = param_4 + 2;
    *(undefined1 *)((int)DAT_1005aa0c + iVar1 + 0x29) = param_4[1];
    param_4 = param_4 + 3;
    *(undefined1 *)((int)DAT_1005aa0c + iVar1 + 0x28) = *puVar2;
    *(undefined1 *)((int)DAT_1005aa0c + iVar1 + 0x2b) = 0;
    iVar1 = iVar1 + 4;
  } while (iVar1 < 0x400);
  *DAT_1005aa0c = 0x28;
  DAT_1005aa0c[1] = param_1;
  DAT_1005aa0c[2] = -param_2;
  *(undefined2 *)(DAT_1005aa0c + 3) = 1;
  *(undefined2 *)((int)DAT_1005aa0c + 0xe) = param_3;
  DAT_1005aa0c[4] = 0;
  DAT_1005aa0c[5] = param_2 * param_1;
  DAT_1005aa0c[6] = 0;
  DAT_1005aa0c[7] = 0;
  DAT_1005aa0c[8] = 0;
  DAT_1005aa0c[9] = 0;
  return DAT_1005aa0c;
}

/* 10002510  FUN_10002510  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10002510(void)

{
  int *piVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  undefined4 *puVar5;
  undefined4 local_198 [38];
  uint uStack_100;
  undefined4 local_cc [38];
  uint uStack_34;
  
  piVar1 = DAT_100596cc;
  if ((DAT_10029260 != 0) && (DAT_100596cc != (int *)0x0)) {
    puVar5 = local_198;
    for (iVar2 = 0x33; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar5 = 0;
      puVar5 = puVar5 + 1;
    }
    puVar5 = local_cc;
    for (iVar2 = 0x33; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar5 = 0;
      puVar5 = puVar5 + 1;
    }
    local_198[0] = 0xcc;
    local_cc[0] = 0xcc;
    (**(code **)(*DAT_100596cc + 0x10))(DAT_100596cc,local_198,local_cc);
    if ((uStack_100 == 0) && (uStack_34 == 0)) {
      uStack_100 = 64000;
    }
    else if (uStack_34 < uStack_100) {
      uStack_100 = uStack_34;
    }
    _DAT_1005b700 = 0x14;
    _DAT_1005b708 = 0;
    _DAT_1005b704 = 1;
    DAT_1005b758 = (uStack_100 >> 6) - 0x14;
    DAT_1005b710 = (undefined4 *)0x0;
    DAT_1005b70c = uStack_100;
    iVar2 = (**(code **)(*piVar1 + 0x18))(piVar1,&DAT_1005b700,&DAT_1002891c,0);
    if (iVar2 == 0) {
      iVar2 = (**(code **)(*piVar1 + 0x18))(piVar1,&DAT_1005b700,&DAT_10028920,0);
      if (iVar2 == 0) {
        DAT_1002890c = 0;
        iVar2 = (**(code **)(*DAT_100596c4 + 0x1c))(DAT_100596c4,&DAT_100596d4,0);
        if (iVar2 == 0) {
          iVar2 = (**(code **)(*piVar1 + 0x24))(piVar1,DAT_100596d4);
          if (iVar2 == 0) {
            DAT_10028904 = 0;
            FUN_10001ef0();
            iVar2 = FUN_10003950(3.58732e-43);
            if (iVar2 == 0) {
              iVar2 = FUN_10003950(3.60134e-43);
              if (iVar2 == 0) {
                iVar2 = (**(code **)(*DAT_1002891c + 0x10))(DAT_1002891c,&DAT_1005b700);
                uVar4 = DAT_1005b70c;
                if (iVar2 == 0) {
                  _DAT_1005b6f0 = DAT_1005b710;
                  puVar5 = DAT_1005b710;
                  for (uVar3 = DAT_1005b70c >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
                    *puVar5 = 0;
                    puVar5 = puVar5 + 1;
                  }
                  for (uVar4 = uVar4 & 3; DAT_1005b724 = DAT_1005b710, uVar4 != 0; uVar4 = uVar4 - 1
                      ) {
                    *(undefined1 *)puVar5 = 0;
                    puVar5 = (undefined4 *)((int)puVar5 + 1);
                  }
                  puVar5 = &DAT_1005b680;
                  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
                    *puVar5 = 0;
                    puVar5 = puVar5 + 1;
                  }
                  DAT_1005b674 = DAT_1005b724;
                  DAT_1005b680 = 0x30;
                  _DAT_1005b688 = 0;
                  *(undefined1 *)DAT_1005b724 = 7;
                  *(undefined1 *)((int)DAT_1005b724 + 1) = 8;
                  *(undefined2 *)((int)DAT_1005b724 + 2) = 1;
                  DAT_1005b724 = DAT_1005b724 + 1;
                  *DAT_1005b724 = 1;
                  DAT_1005b724[1] = DAT_1005b660;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *(undefined1 *)DAT_1005b724 = 8;
                  *(undefined1 *)((int)DAT_1005b724 + 1) = 8;
                  *(undefined2 *)((int)DAT_1005b724 + 2) = 0x15;
                  DAT_1005b724 = DAT_1005b724 + 1;
                  *DAT_1005b724 = 9;
                  DAT_1005b724[1] = 1;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 4;
                  DAT_1005b724[1] = 1;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 7;
                  DAT_1005b724[1] = 1;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0xe;
                  DAT_1005b724[1] = 1;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x17;
                  DAT_1005b724[1] = 4;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x11;
                  DAT_1005b724[1] = 1;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x12;
                  DAT_1005b724[1] = 1;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x15;
                  DAT_1005b724[1] = 2;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 8;
                  DAT_1005b724[1] = 3;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x1a;
                  DAT_1005b724[1] = 1;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x1d;
                  DAT_1005b724[1] = 0;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 2;
                  DAT_1005b724[1] = 0;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x1c;
                  DAT_1005b724[1] = 0;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x22;
                  DAT_1005b724[1] = 0;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x21;
                  DAT_1005b724[1] = 0;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x1b;
                  DAT_1005b724[1] = 0;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 1;
                  DAT_1005b724[1] = 0;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0xf;
                  DAT_1005b724[1] = 0;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x13;
                  DAT_1005b724[1] = 5;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x14;
                  DAT_1005b724[1] = 6;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  *DAT_1005b724 = 0x10;
                  DAT_1005b724[1] = 1;
                  DAT_1005b724 = DAT_1005b724 + 2;
                  DAT_100292d8 = DAT_100292d8 & 0xffffff3f | 0xe002;
                  DAT_10025030 = 0xffffffff;
                  *(undefined1 *)DAT_1005b724 = 0xb;
                  *(undefined1 *)((int)DAT_1005b724 + 1) = 0;
                  *(undefined2 *)((int)DAT_1005b724 + 2) = 0;
                  DAT_1005b724 = DAT_1005b724 + 1;
                  iVar2 = (**(code **)(*DAT_1002891c + 0x14))(DAT_1002891c);
                  if (iVar2 == 0) {
                    _DAT_1005b68c = 0;
                    _DAT_1005b690 = (int)DAT_1005b724 - (int)DAT_1005b674;
                    iVar2 = (**(code **)(*DAT_1002891c + 0x18))(DAT_1002891c,&DAT_1005b680);
                    if (iVar2 == 0) {
                      iVar2 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
                      if (iVar2 == 0) {
                        iVar2 = (**(code **)(*DAT_100596cc + 0x20))
                                          (DAT_100596cc,DAT_1002891c,DAT_100596d4,1);
                        if (iVar2 == 0) {
                          (**(code **)(*DAT_100596cc + 0x50))(DAT_100596cc);
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return;
}

/* 10002a30  FUN_10002a30  (analyzer) */
void FUN_10002a30(void)

{
  int *piVar1;
  int *piVar2;
  
  if (DAT_1002891c != (int *)0x0) {
    (**(code **)(*DAT_1002891c + 8))(DAT_1002891c);
    DAT_1002891c = (int *)0x0;
  }
  if (DAT_10028920 != (int *)0x0) {
    (**(code **)(*DAT_10028920 + 8))(DAT_10028920);
    DAT_10028920 = (int *)0x0;
  }
  DAT_1002890c = 0;
  piVar2 = &DAT_1005ae64;
  do {
    piVar1 = (int *)*piVar2;
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 8))(piVar1);
      *piVar2 = 0;
    }
    piVar2[-1] = 0;
    piVar2 = piVar2 + 2;
  } while ((int)piVar2 < 0x1005b674);
  if (DAT_100292e0 != (int *)0x0) {
    (**(code **)(*DAT_100292e0 + 8))(DAT_100292e0);
    DAT_100292e0 = (int *)0x0;
  }
  return;
}

/* 10002aa0  FUN_10002aa0  (analyzer) */
void FUN_10002aa0(void)

{
  int *piVar1;
  void *_Memory;
  int iVar2;
  int iVar3;
  
  if ((DAT_10029310 != 0) && (iVar2 = 0, 0 < DAT_100292ec)) {
    iVar3 = 0;
    do {
      piVar1 = *(int **)(DAT_10029310 + 0x1c + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029310 + 0x1c + iVar3) = 0;
      }
      piVar1 = *(int **)(DAT_10029310 + 0x14 + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029310 + 0x14 + iVar3) = 0;
      }
      piVar1 = *(int **)(DAT_10029310 + 0x20 + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029310 + 0x20 + iVar3) = 0;
      }
      piVar1 = *(int **)(DAT_10029310 + 0x18 + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029310 + 0x18 + iVar3) = 0;
      }
      piVar1 = *(int **)(DAT_10029310 + 0x10 + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029310 + 0x10 + iVar3) = 0;
      }
      *(undefined4 *)(DAT_10029310 + 0x28 + iVar3) = 0;
      *(undefined4 *)(DAT_10029310 + 0x30 + iVar3) = 0;
      _Memory = *(void **)(DAT_10029310 + 0xc + iVar3);
      if (_Memory != (void *)0x0) {
        free(_Memory);
        *(undefined4 *)(DAT_10029310 + 0xc + iVar3) = 0;
      }
      iVar2 = iVar2 + 1;
      iVar3 = iVar3 + 0x38;
    } while (iVar2 < DAT_100292ec);
  }
  if (DAT_10028910 != (int *)0x0) {
    (**(code **)(*DAT_10028910 + 8))(DAT_10028910);
    DAT_10028910 = (int *)0x0;
  }
  return;
}

/* 10002bc0  FUN_10002bc0  (analyzer) */
void FUN_10002bc0(void)

{
  int *piVar1;
  void *_Memory;
  int iVar2;
  int iVar3;
  
  if ((DAT_10029314 != 0) && (iVar2 = 0, 0 < DAT_100292f0)) {
    iVar3 = 0;
    do {
      piVar1 = *(int **)(DAT_10029314 + 0x1c + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029314 + 0x1c + iVar3) = 0;
      }
      piVar1 = *(int **)(DAT_10029314 + 0x14 + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029314 + 0x14 + iVar3) = 0;
      }
      piVar1 = *(int **)(DAT_10029314 + 0x20 + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029314 + 0x20 + iVar3) = 0;
      }
      piVar1 = *(int **)(DAT_10029314 + 0x18 + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029314 + 0x18 + iVar3) = 0;
      }
      piVar1 = *(int **)(DAT_10029314 + 0x10 + iVar3);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *(undefined4 *)(DAT_10029314 + 0x10 + iVar3) = 0;
      }
      *(undefined4 *)(DAT_10029314 + 0x28 + iVar3) = 0;
      *(undefined4 *)(DAT_10029314 + 0x30 + iVar3) = 0;
      _Memory = *(void **)(DAT_10029314 + 0xc + iVar3);
      if (_Memory != (void *)0x0) {
        free(_Memory);
        *(undefined4 *)(DAT_10029314 + 0xc + iVar3) = 0;
      }
      iVar2 = iVar2 + 1;
      iVar3 = iVar3 + 0x38;
    } while (iVar2 < DAT_100292f0);
  }
  return;
}

/* 10002cd0  FUN_10002cd0  (analyzer) */
void FUN_10002cd0(void)

{
  HDC hdc;
  
  if (DAT_10059640 != (HPALETTE)0x0) {
    hdc = GetDC(DAT_10059660);
    SelectPalette(hdc,DAT_10059640,DAT_100580bc);
    ReleaseDC(DAT_10059660,hdc);
  }
  if (DAT_10059644 != (HGDIOBJ)0x0) {
    DeleteObject(DAT_10059644);
  }
  if (DAT_100584e0 != (HGDIOBJ)0x0) {
    DeleteObject(DAT_100584e0);
  }
  DAT_100584e0 = (HGDIOBJ)0x0;
  DAT_10059644 = (HGDIOBJ)0x0;
  return;
}

/* 10002d40  FUN_10002d40  (analyzer) */
void FUN_10002d40(void)

{
  if ((DAT_10029290 != (HDC)0x0) && (DAT_10029298 != (HGDIOBJ)0x0)) {
    SelectObject(DAT_10029290,DAT_10029298);
  }
  if (DAT_10029294 != (HGDIOBJ)0x0) {
    DeleteObject(DAT_10029294);
  }
  if (DAT_1002929c != 0) {
    DeleteObject(DAT_10029294);
  }
  if (DAT_10029290 != (HDC)0x0) {
    DeleteDC(DAT_10029290);
  }
  DAT_1002929c = 0;
  DAT_10029294 = (HGDIOBJ)0x0;
  DAT_10029290 = (HDC)0x0;
  if (DAT_1002926c != (HMODULE)0x0) {
    FreeLibrary(DAT_1002926c);
    DAT_1002926c = (HMODULE)0x0;
  }
  return;
}

/* 10002dc0  FUN_10002dc0  (analyzer) */
undefined4 __cdecl FUN_10002dc0(int param_1)

{
  if (DAT_1002926c == (HMODULE)0x0) {
    DAT_1002926c = LoadLibraryA(s_WING32_DLL_100250b0);
    if (DAT_1002926c != (HMODULE)0x0) {
      DAT_10029278 = GetProcAddress(DAT_1002926c,s_WinGCreateDC_100250a0);
      DAT_1002927c = GetProcAddress(DAT_1002926c,s_WinGRecommendDIBFormat_10025088);
      DAT_10029280 = GetProcAddress(DAT_1002926c,s_WinGCreateBitmap_10025074);
      DAT_10029284 = GetProcAddress(DAT_1002926c,s_WinGGetDIBPointer_10025060);
      DAT_10029288 = GetProcAddress(DAT_1002926c,s_WinGBitBlt_10025054);
      DAT_1002928c = GetProcAddress(DAT_1002926c,s_WinGSetDIBColorTable_1002503c);
      if ((((DAT_10029278 == (FARPROC)0x0) || (DAT_1002927c == (FARPROC)0x0)) ||
          (DAT_10029280 == (FARPROC)0x0)) ||
         (((DAT_10029284 == (FARPROC)0x0 || (DAT_10029288 == (FARPROC)0x0)) ||
          (DAT_1002928c == (FARPROC)0x0)))) {
        FreeLibrary(DAT_1002926c);
        DAT_1002926c = (HMODULE)0x0;
      }
    }
    DAT_10029290 = 0;
  }
  if (DAT_1002926c == (HMODULE)0x0) {
    DAT_1002928c = (FARPROC)0x0;
    DAT_10029288 = (FARPROC)0x0;
    DAT_10029284 = (FARPROC)0x0;
    DAT_10029280 = (FARPROC)0x0;
    DAT_1002927c = (FARPROC)0x0;
    DAT_10029278 = (FARPROC)0x0;
    return 0;
  }
  if (param_1 != 0) {
    FreeLibrary(DAT_1002926c);
    DAT_1002926c = (HMODULE)0x0;
    DAT_1002928c = (FARPROC)0x0;
    DAT_10029288 = (FARPROC)0x0;
    DAT_10029284 = (FARPROC)0x0;
    DAT_10029280 = (FARPROC)0x0;
    DAT_1002927c = (FARPROC)0x0;
    DAT_10029278 = (FARPROC)0x0;
    return 1;
  }
  if (DAT_10029290 == 0) {
    DAT_10029290 = (*DAT_10029278)();
  }
  return 1;
}

/* 10002f40  FUN_10002f40  (analyzer) */
void __cdecl FUN_10002f40(short *param_1)

{
  int iVar1;
  int iVar2;
  undefined1 *puVar3;
  byte bVar4;
  int iVar5;
  byte *pbVar6;
  int *unaff_EBP;
  int iVar7;
  int iVar8;
  int *piVar9;
  int iVar10;
  int iVar11;
  int *piVar12;
  undefined4 uVar13;
  byte *local_8c;
  int local_88;
  undefined1 local_84 [4];
  int local_80;
  int local_7c;
  int local_78;
  undefined1 *local_74;
  int local_6c [16];
  uint local_2c;
  uint local_28;
  undefined4 local_4;
  
  bVar4 = 0xff;
  iVar10 = (int)param_1[1];
  iVar7 = (int)*param_1;
  for (iVar1 = iVar7; iVar1 != 0; iVar1 = iVar1 >> 1) {
    bVar4 = bVar4 + 1;
  }
  iVar8 = 1 << (bVar4 & 0x1f);
  bVar4 = 0xff;
  for (iVar1 = iVar10; iVar1 != 0; iVar1 = iVar1 >> 1) {
    bVar4 = bVar4 + 1;
  }
  local_80 = 1 << (bVar4 & 0x1f);
  if (iVar8 < 8) {
    iVar8 = 8;
  }
  if (local_80 < 8) {
    local_80 = 8;
  }
  local_88 = local_80;
  if ((iVar8 == iVar7) && (local_80 == iVar10)) {
    pbVar6 = *(byte **)(param_1 + 4);
    iVar8 = iVar7;
    local_88 = iVar10;
  }
  else {
    if (*(int *)(param_1 + 4) != 0) {
      local_74 = malloc(local_80 * iVar8);
      *(undefined1 **)(param_1 + 6) = local_74;
      if (local_74 == (undefined1 *)0x0) {
        return;
      }
      local_7c = 0;
      if (0 < local_88) {
        iVar1 = local_88 + -1;
        local_78 = 0;
        do {
          if (local_7c == iVar1) {
            iVar2 = iVar10 + -1;
          }
          else {
            iVar2 = local_78 / local_88;
          }
          iVar11 = 0;
          if (0 < iVar8) {
            iVar5 = 0;
            do {
              if (iVar11 == iVar8 + -1) {
                puVar3 = (undefined1 *)(iVar2 * iVar7 + iVar7 + -1 + *(int *)(param_1 + 4));
              }
              else {
                puVar3 = (undefined1 *)(iVar5 / iVar8 + iVar2 * iVar7 + *(int *)(param_1 + 4));
              }
              iVar5 = iVar5 + iVar7;
              *local_74 = *puVar3;
              local_74 = local_74 + 1;
              iVar11 = iVar11 + 1;
            } while (iVar11 < iVar8);
            local_88 = local_80;
          }
          local_7c = local_7c + 1;
          local_78 = local_78 + iVar10;
        } while (local_7c < local_88);
      }
      local_8c = *(byte **)(param_1 + 6);
    }
    pbVar6 = local_8c;
  }
  param_1[3] = (short)local_88;
  param_1[2] = (short)iVar8;
  piVar9 = &DAT_1005a98c;
  piVar12 = local_6c;
  for (iVar1 = 0x1b; iVar1 != 0; iVar1 = iVar1 + -1) {
    *piVar12 = *piVar9;
    piVar9 = piVar9 + 1;
    piVar12 = piVar12 + 1;
  }
  local_6c[0] = 0x6c;
  local_4 = 0x1800;
  local_6c[2] = local_88;
  local_6c[3] = iVar8;
  if ((*(byte *)(param_1 + 0x1a) & 1) == 0) {
    local_6c[1] = 0x1007;
  }
  else {
    local_2c = FUN_10003c30(local_88 * iVar8,pbVar6);
    local_8c = (byte *)CONCAT31(local_8c._1_3_,(char)local_2c);
    local_6c[1] = 0x11007;
    local_2c = local_2c & 0xff;
    local_28 = local_2c;
  }
  uVar13 = 0;
  iVar1 = (**(code **)(*DAT_10059664 + 0x18))(DAT_10059664,local_6c,local_84);
  if (iVar1 == 0) {
    if (pbVar6 != (byte *)0x0) {
      FUN_10003380((byte *)&local_7c,unaff_EBP);
    }
    iVar1 = (**(code **)*unaff_EBP)(unaff_EBP,&DAT_10024218,&local_80);
    if (iVar1 == 0) {
      *(undefined4 *)(param_1 + 10) = uVar13;
      *(byte **)(param_1 + 0xe) = local_8c;
      param_1[0x14] = 0;
      param_1[0x15] = 0;
    }
  }
  return;
}

/* 100031a0  FUN_100031a0  (analyzer) */
void __cdecl FUN_100031a0(short *param_1)

{
  int *piVar1;
  int iVar2;
  undefined4 uVar3;
  int *unaff_EBX;
  int *unaff_ESI;
  undefined4 *puVar4;
  int *piVar5;
  undefined4 local_47c;
  undefined4 local_478;
  undefined4 local_474;
  undefined1 local_470 [4];
  undefined4 local_46c [17];
  byte bStack_428;
  uint uStack_40c;
  undefined4 auStack_408 [258];
  
  local_47c = (int *)0x0;
  local_478 = 0;
  local_474 = 0;
  if ((*(int *)(param_1 + 10) == 0) || (*(int *)(param_1 + 0xe) == 0)) {
    FUN_10002f40(param_1);
  }
  piVar5 = *(int **)(param_1 + 10);
  if (piVar5 == (int *)0x0) {
    return;
  }
  piVar1 = *(int **)(param_1 + 0xe);
  if (piVar1 == (int *)0x0) {
    return;
  }
  if (DAT_1005a47c == 0) {
    (**(code **)(*piVar1 + 0x10))(piVar1,DAT_100596cc,local_470);
    param_1[0xc] = 0;
    param_1[0xd] = 0;
    param_1[0x10] = 0;
    param_1[0x11] = 0;
    *(int **)(param_1 + 0x14) = local_47c;
    return;
  }
  local_46c[0] = 0x6c;
  iVar2 = (**(code **)(*piVar5 + 0x58))(piVar5,local_46c);
  if (iVar2 != 0) goto LAB_1000331f;
  uStack_40c = 0x4001000;
  iVar2 = (**(code **)(*DAT_10059664 + 0x18))(DAT_10059664,&local_474,local_470 + -0x14,0);
  if (iVar2 != 0) goto LAB_1000331f;
  if ((bStack_428 & 0x20) == 0) {
    if ((bStack_428 & 8) != 0) {
      uVar3 = 1;
      goto LAB_10003276;
    }
  }
  else {
    uVar3 = 0x44;
LAB_10003276:
    puVar4 = auStack_408;
    for (iVar2 = 0x100; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar4 = 0;
      puVar4 = puVar4 + 1;
    }
    iVar2 = (**(code **)(*DAT_10059664 + 0x14))(DAT_10059664,uVar3,auStack_408,&local_47c,0);
    if ((iVar2 != 0) || (iVar2 = (**(code **)(*unaff_ESI + 0x7c))(unaff_ESI,local_47c), iVar2 != 0))
    goto LAB_1000331f;
    (**(code **)(*local_47c + 8))(local_47c);
  }
  iVar2 = (**(code **)*unaff_ESI)(unaff_ESI,&DAT_10024218,local_470 + -0x10);
  if ((iVar2 == 0) &&
     (iVar2 = (**(code **)(*unaff_EBX + 0x18))(unaff_EBX,*(undefined4 *)(param_1 + 0xe)), iVar2 == 0
     )) {
    (**(code **)(*unaff_EBX + 0x10))(unaff_EBX,DAT_100596cc,&local_478);
    iVar2 = (**(code **)(*piVar5 + 0x58))(piVar5,local_470 + -0x10);
    if ((iVar2 == 0) && ((uStack_40c & 0x4000) != 0)) {
      *(int **)(param_1 + 0xc) = unaff_ESI;
      *(int **)(param_1 + 0x10) = unaff_EBX;
      *(undefined4 *)(param_1 + 0x14) = local_478;
      return;
    }
  }
LAB_1000331f:
  if (unaff_EBX != (int *)0x0) {
    (**(code **)(*unaff_EBX + 8))(unaff_EBX);
  }
  if (unaff_ESI != (int *)0x0) {
    (**(code **)(*unaff_ESI + 8))(unaff_ESI);
  }
  param_1[0xc] = 0;
  param_1[0xd] = 0;
  param_1[0x10] = 0;
  param_1[0x11] = 0;
  param_1[0x14] = 0;
  param_1[0x15] = 0;
  return;
}

/* 10003380  FUN_10003380  (analyzer) */
void __cdecl FUN_10003380(byte *param_1,int *param_2)

{
  byte bVar1;
  bool bVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  undefined4 *puVar6;
  undefined2 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  byte bVar10;
  byte bVar11;
  int iVar12;
  undefined1 *puVar13;
  int iVar14;
  uint *puVar15;
  int *piVar16;
  int unaff_ESI;
  byte *pbVar17;
  byte *pbVar18;
  byte unaff_DI;
  int unaff_retaddr;
  int *piVar19;
  undefined4 uVar20;
  undefined1 auStack_492 [2];
  byte local_490;
  undefined1 uStack_48e;
  uint uStack_488;
  uint uStack_484;
  undefined4 local_480;
  int iStack_470;
  undefined4 local_46c [4];
  int iStack_45c;
  undefined4 uStack_41c;
  byte *pbStack_10;
  int *piStack_c;
  byte *pbStack_8;
  int iStack_4;
  
  bVar2 = false;
  if ((*(uint *)(param_1 + 0x4c) & 0x20) == 0) {
    if ((*(uint *)(param_1 + 0x4c) & 8) != 0) {
      bVar2 = true;
      local_480 = 1;
    }
  }
  else {
    bVar2 = true;
    local_480 = 0x44;
  }
  puVar6 = local_46c;
  for (iVar12 = 0x1b; iVar12 != 0; iVar12 = iVar12 + -1) {
    *puVar6 = 0;
    puVar6 = puVar6 + 1;
  }
  uVar20 = 0;
  local_46c[0] = 0x6c;
  iVar12 = (**(code **)(*param_2 + 100))(param_2,0,local_46c,0,0);
  if (iVar12 == 0) {
    if (!bVar2) {
      bVar10 = 0;
      for (uVar3 = *(uint *)(param_1 + 0x58); (uVar3 & 1) == 0; uVar3 = uVar3 >> 1) {
        bVar10 = bVar10 + 1;
      }
      bVar11 = 0;
      uVar4 = (uint)(0xff / (ulonglong)(*(uint *)(param_1 + 0x58) >> (bVar10 & 0x1f)));
      for (uVar3 = *(uint *)(param_1 + 0x5c); (uVar3 & 1) == 0; uVar3 = uVar3 >> 1) {
        bVar11 = bVar11 + 1;
      }
      local_490 = 0;
      uVar5 = (uint)(0xff / (ulonglong)(*(uint *)(param_1 + 0x5c) >> (bVar11 & 0x1f)));
      for (uVar3 = *(uint *)(param_1 + 0x60); (uVar3 & 1) == 0; uVar3 = uVar3 >> 1) {
        local_490 = local_490 + 1;
      }
      uVar3 = (uint)(0xff / (ulonglong)(*(uint *)(param_1 + 0x60) >> (local_490 & 0x1f)));
      pbVar17 = param_1;
      if ((*(uint *)(param_1 + 4) & 0x10000) != 0) {
        pbVar17 = pbStack_8 + (uint)unaff_DI * 3;
        uStack_488 = (int)((ulonglong)*pbVar17 / (ulonglong)(longlong)(int)uVar4) << (bVar10 & 0x1f)
                     | pbVar17[2] / uVar3 << (local_490 & 0x1f) |
                     pbVar17[1] / uVar5 << (bVar11 & 0x1f);
        uStack_484 = uStack_488;
        iVar12 = (**(code **)(*piStack_c + 0x74))(piStack_c,8,&uStack_488);
        if (iVar12 != 0) {
          return;
        }
        pbVar17 = pbStack_10;
      }
      if ((((DAT_10025034 != 0) || (DAT_10029248 != *(int *)(pbVar17 + 0x58))) ||
          (DAT_1002924c != *(int *)(pbVar17 + 0x5c))) || (DAT_10029250 != *(int *)(pbVar17 + 0x60)))
      {
        iVar12 = 0x100;
        puVar15 = &DAT_10028e40;
        do {
          bVar1 = *pbStack_8;
          pbVar17 = pbStack_8 + 1;
          pbVar18 = pbStack_8 + 2;
          pbStack_8 = pbStack_8 + 3;
          iVar12 = iVar12 + -1;
          *puVar15 = bVar1 / uVar4 << (bVar10 & 0x1f) | *pbVar18 / uVar3 << (local_490 & 0x1f) |
                     (int)(uint)*pbVar17 / (int)uVar5 << (bVar11 & 0x1f);
          puVar15 = puVar15 + 1;
        } while (iVar12 != 0);
        DAT_10029248 = *(int *)(pbStack_10 + 0x58);
        DAT_1002924c = *(int *)(pbStack_10 + 0x5c);
        DAT_10029250 = *(int *)(pbStack_10 + 0x60);
        DAT_10025034 = 0;
        pbVar17 = pbStack_10;
      }
      switch(*(undefined4 *)(pbVar17 + 0x54)) {
      case 8:
        iVar12 = 0;
        if (0 < unaff_retaddr) {
          do {
            if (0 < iStack_4) {
              puVar9 = (undefined1 *)(iVar12 * iStack_470 + iStack_45c);
              iVar14 = iStack_4;
              do {
                bVar10 = *param_1;
                param_1 = param_1 + 1;
                if (bVar10 == 0) {
                  bVar10 = unaff_DI;
                }
                iVar14 = iVar14 + -1;
                *puVar9 = *(undefined1 *)(&DAT_10028e40 + bVar10);
                puVar9 = puVar9 + 1;
              } while (iVar14 != 0);
            }
            iVar12 = iVar12 + 1;
          } while (iVar12 < unaff_retaddr);
        }
        break;
      case 0x10:
        iVar12 = 0;
        if (0 < unaff_retaddr) {
          do {
            if (0 < iStack_4) {
              puVar7 = (undefined2 *)(iVar12 * iStack_470 + iStack_45c);
              iVar14 = iStack_4;
              do {
                bVar10 = *param_1;
                param_1 = param_1 + 1;
                if (bVar10 == 0) {
                  bVar10 = unaff_DI;
                }
                iVar14 = iVar14 + -1;
                *puVar7 = *(undefined2 *)(&DAT_10028e40 + bVar10);
                puVar7 = puVar7 + 1;
              } while (iVar14 != 0);
            }
            iVar12 = iVar12 + 1;
          } while (iVar12 < unaff_retaddr);
          (**(code **)(*piStack_c + 0x80))(piStack_c,0);
          return;
        }
        break;
      case 0x18:
        iVar12 = 0;
        if (0 < unaff_retaddr) {
          do {
            if (0 < iStack_4) {
              puVar7 = (undefined2 *)(iVar12 * iStack_470 + iStack_45c);
              iVar14 = iStack_4;
              do {
                bVar10 = *param_1;
                param_1 = param_1 + 1;
                if (bVar10 == 0) {
                  bVar10 = unaff_DI;
                }
                iVar14 = iVar14 + -1;
                uVar20 = (&DAT_10028e40)[bVar10];
                *puVar7 = (short)uVar20;
                uStack_48e = (undefined1)((uint)uVar20 >> 0x10);
                *(undefined1 *)(puVar7 + 1) = uStack_48e;
                puVar7 = (undefined2 *)((int)puVar7 + 3);
              } while (iVar14 != 0);
            }
            iVar12 = iVar12 + 1;
          } while (iVar12 < unaff_retaddr);
          (**(code **)(*piStack_c + 0x80))(piStack_c,0);
          return;
        }
        break;
      case 0x20:
        iVar12 = 0;
        if (0 < unaff_retaddr) {
          do {
            if (0 < iStack_4) {
              puVar6 = (undefined4 *)(iVar12 * iStack_470 + iStack_45c);
              iVar14 = iStack_4;
              do {
                bVar10 = *param_1;
                param_1 = param_1 + 1;
                if (bVar10 == 0) {
                  bVar10 = unaff_DI;
                }
                iVar14 = iVar14 + -1;
                *puVar6 = (&DAT_10028e40)[bVar10];
                puVar6 = puVar6 + 1;
              } while (iVar14 != 0);
            }
            iVar12 = iVar12 + 1;
          } while (iVar12 < unaff_retaddr);
          (**(code **)(*piStack_c + 0x80))(piStack_c,0);
          return;
        }
      }
      (**(code **)(*piStack_c + 0x80))(piStack_c,0);
      return;
    }
    iVar12 = 0;
    piVar16 = param_2;
    if (0 < unaff_retaddr) {
      do {
        pbVar17 = (byte *)(iVar12 * iStack_470 + iStack_45c);
        uVar3 = 0;
        if (0 < iStack_4) {
          do {
            uVar4 = (uint)*param_1;
            param_1 = param_1 + 1;
            if (uVar4 == 0) {
              uVar4 = (uint)unaff_DI;
            }
            if (unaff_ESI == 0x10) {
              if ((uVar3 & 1) != 0) {
                *pbVar17 = *pbVar17 | (byte)uVar4 << 4;
                goto LAB_10003867;
              }
              *pbVar17 = (byte)uVar4 & 0xf;
            }
            else {
              if ((param_2 != (int *)0x0) && (uVar4 != unaff_DI)) {
                uVar4 = (uint)(byte)PTR_DAT_100274e8[uVar4];
              }
              *pbVar17 = (byte)uVar4;
LAB_10003867:
              pbVar17 = pbVar17 + 1;
            }
            uVar3 = uVar3 + 1;
          } while ((int)uVar3 < iStack_4);
          piVar16 = piStack_c;
        }
        iVar12 = iVar12 + 1;
      } while (iVar12 < unaff_retaddr);
    }
    piVar19 = (int *)0x0;
    (**(code **)(*piVar16 + 0x80))(piVar16);
    puVar6 = &uStack_41c;
    for (iVar12 = 0x100; iVar12 != 0; iVar12 = iVar12 + -1) {
      *puVar6 = 0;
      puVar6 = puVar6 + 1;
    }
    iVar12 = 0x100;
    puVar9 = (undefined1 *)**(undefined4 **)(DAT_1005b75c + 0x290);
    puVar13 = (undefined1 *)((int)&uStack_41c + 1);
    do {
      puVar13[-1] = *puVar9;
      puVar8 = puVar9 + 2;
      *puVar13 = puVar9[1];
      puVar9 = puVar9 + 3;
      puVar13[1] = *puVar8;
      iVar12 = iVar12 + -1;
      puVar13 = puVar13 + 4;
    } while (iVar12 != 0);
    iVar12 = (**(code **)(*DAT_10059664 + 0x14))
                       (DAT_10059664,(uint)param_1 | 8,&uStack_41c,auStack_492 + -0xe,0);
    if ((iVar12 == 0) && (iVar12 = (**(code **)(*piVar16 + 0x7c))(piVar16,uVar20), iVar12 == 0)) {
      (**(code **)(*piVar19 + 8))(piVar19);
    }
  }
  return;
}

/* 10003950  FUN_10003950  (analyzer) */
undefined4 __cdecl FUN_10003950(float param_1)

{
  undefined4 *puVar1;
  float fVar2;
  float fVar3;
  int iVar4;
  float *pfVar5;
  float local_5c;
  float local_58;
  uint local_54;
  float local_50 [4];
  float local_40;
  float local_3c;
  float local_38;
  float local_34;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_c;
  undefined4 local_8;
  int local_4;
  
  fVar3 = param_1;
  if ((int)param_1 < 0x100) {
    iVar4 = DAT_10057a84 + (int)param_1 * 4;
    param_1 = (float)*(byte *)(DAT_10057a84 + (int)param_1 * 4) * 0.003921569;
    local_54 = (uint)*(byte *)(iVar4 + 3);
    local_5c = (float)*(byte *)(iVar4 + 1) * 0.003921569;
    local_58 = (float)*(byte *)(iVar4 + 2) * 0.003921569;
    fVar2 = 1.0 - (float)local_54 * 0.003921569;
  }
  else {
    fVar2 = 1.0;
    local_58 = 1.0;
    local_5c = 1.0;
    param_1 = 1.0;
  }
  pfVar5 = local_50;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
    *pfVar5 = 0.0;
    pfVar5 = pfVar5 + 1;
  }
  local_50[1] = param_1;
  local_3c = param_1;
  puVar1 = &DAT_1005ae64 + (int)fVar3 * 2;
  local_50[0] = 1.12104e-43;
  local_50[2] = local_5c;
  local_50[3] = local_58;
  local_4 = (-(uint)(fVar3 != 3.60134e-43) & 0xf) + 1;
  local_38 = local_5c;
  local_34 = local_58;
  local_2c = 0x3f800000;
  local_28 = 0x3f800000;
  local_24 = 0x3f800000;
  local_c = 0x41a00000;
  local_8 = 0;
  local_40 = fVar2;
  iVar4 = (**(code **)(*DAT_100596c4 + 0x18))(DAT_100596c4,puVar1,0);
  if (iVar4 == 0) {
    iVar4 = (**(code **)(*(int *)*puVar1 + 0x10))((int *)*puVar1,&local_5c);
    if (iVar4 == 0) {
      iVar4 = (**(code **)(*(int *)*puVar1 + 0x18))
                        ((int *)*puVar1,DAT_100596cc,&DAT_1005ae60 + (int)fVar3 * 2);
      if (iVar4 == 0) {
        return 0;
      }
    }
  }
  return 0x887602e4;
}

/* 10003ac0  FUN_10003ac0  (analyzer) */
void __cdecl FUN_10003ac0(int *param_1)

{
  byte bVar1;
  int iVar2;
  byte *pbVar3;
  int *piVar4;
  int iVar5;
  byte *pbVar6;
  int iVar7;
  bool bVar8;
  short local_14;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined1 local_a;
  undefined1 local_9;
  char *local_8;
  undefined1 local_4;
  
  if (0 < param_1[0xc]) {
    param_1[0xc] = 1;
    return;
  }
  while( true ) {
    FUN_100031a0((short *)param_1);
    if (param_1[10] != 0) {
      param_1[0xc] = 1;
      return;
    }
    iVar7 = 0;
    iVar5 = -1;
    iVar2 = 0;
    if (0 < DAT_100292ec) {
      piVar4 = (int *)(DAT_10029310 + 0x30);
      do {
        if (((piVar4 + -0xc != param_1) && (piVar4[-2] != 0)) && (iVar7 < *piVar4)) {
          iVar5 = iVar2;
          iVar7 = *piVar4;
        }
        iVar2 = iVar2 + 1;
        piVar4 = piVar4 + 0xe;
      } while (iVar2 < DAT_100292ec);
    }
    if (iVar5 == -1) break;
    iVar7 = DAT_10029310 + iVar5 * 0x38;
    piVar4 = *(int **)(DAT_10029310 + 0x20 + iVar5 * 0x38);
    if (piVar4 != (int *)0x0) {
      (**(code **)(*piVar4 + 8))(piVar4);
      *(undefined4 *)(iVar7 + 0x20) = 0;
    }
    piVar4 = *(int **)(iVar7 + 0x18);
    if (piVar4 != (int *)0x0) {
      (**(code **)(*piVar4 + 8))(piVar4);
      *(undefined4 *)(iVar7 + 0x18) = 0;
    }
    *(undefined4 *)(iVar7 + 0x28) = 0;
    *(undefined4 *)(iVar7 + 0x30) = 0;
  }
  pbVar6 = &DAT_100250d0;
  pbVar3 = *(byte **)(DAT_1005b75c + 0x670);
  do {
    bVar1 = *pbVar3;
    bVar8 = bVar1 < *pbVar6;
    if (bVar1 != *pbVar6) {
LAB_10003bca:
      iVar5 = (1 - (uint)bVar8) - (uint)(bVar8 != 0);
      goto LAB_10003bcf;
    }
    if (bVar1 == 0) break;
    bVar1 = pbVar3[1];
    bVar8 = bVar1 < pbVar6[1];
    if (bVar1 != pbVar6[1]) goto LAB_10003bca;
    pbVar3 = pbVar3 + 2;
    pbVar6 = pbVar6 + 2;
  } while (bVar1 != 0);
  iVar5 = 0;
LAB_10003bcf:
  if (iVar5 == 0) {
    local_14 = *(short *)(*(int *)(DAT_1005b75c + 0x194) + 8);
    local_12 = *(undefined2 *)(*(int *)(DAT_1005b75c + 0x194) + 0xc);
    local_10 = 0;
    local_e = 0;
    local_c = 0xffff;
    local_a = 1;
    local_9 = 0xf;
    local_8 = s_No_VRAM_for_texture_100250bc;
    local_4 = 2;
    FUN_100072c0(&local_14);
  }
  return;
}

/* 10003c30  FUN_10003c30  (analyzer) */
undefined4 __cdecl FUN_10003c30(int param_1,byte *param_2)

{
  byte *pbVar1;
  byte *pbVar2;
  byte *pbVar3;
  byte bVar4;
  byte *pbVar5;
  uint uVar6;
  byte *pbVar7;
  int iVar8;
  byte *pbVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  int iVar13;
  char *pcVar14;
  byte *pbVar15;
  int local_118;
  byte *local_114;
  int local_110;
  char local_100 [256];
  
  pcVar14 = local_100;
  for (iVar8 = 0x40; iVar8 != 0; iVar8 = iVar8 + -1) {
    pcVar14[0] = '\0';
    pcVar14[1] = '\0';
    pcVar14[2] = '\0';
    pcVar14[3] = '\0';
    pcVar14 = pcVar14 + 4;
  }
  iVar8 = param_1;
  if (0 < param_1) {
    do {
      bVar4 = *param_2;
      param_2 = param_2 + 1;
      param_1 = param_1 + -1;
      local_100[bVar4] = '\x01';
      iVar8 = 0;
    } while (param_1 != 0);
  }
  pbVar7 = (byte *)CONCAT31((int3)((uint)iVar8 >> 8),local_100[0]);
  local_110 = 0;
  local_110._0_1_ = 0;
  if (local_100[0] != '\0') {
    local_114 = (byte *)0x0;
    local_118 = 1;
    iVar8 = 3;
    do {
      pbVar7 = (byte *)CONCAT31((int3)((uint)pbVar7 >> 8),local_100[local_118]);
      if (local_100[local_118] == '\0') {
        iVar13 = 1;
        pbVar7 = (byte *)**(undefined4 **)(DAT_1005b75c + 0x290);
        pbVar1 = pbVar7 + iVar8;
        pbVar2 = pbVar7 + iVar8 + 1;
        pbVar3 = pbVar7 + iVar8 + 2;
        pbVar15 = (byte *)0x7fff;
        pbVar5 = pbVar7;
        do {
          if ((local_118 != iVar13) &&
             (pbVar7 = (byte *)CONCAT31((int3)((uint)pbVar7 >> 8),local_100[iVar13]),
             local_100[iVar13] != '\0')) {
            uVar10 = (int)((uint)*pbVar2 - (uint)pbVar5[4]) >> 0x1f;
            uVar11 = (int)((uint)*pbVar3 - (uint)pbVar5[5]) >> 0x1f;
            uVar6 = (uint)*pbVar1 - (uint)pbVar5[3];
            uVar12 = (int)uVar6 >> 0x1f;
            pbVar7 = (byte *)((uVar6 ^ uVar12) - uVar12);
            pbVar9 = pbVar7 + (((uint)*pbVar2 - (uint)pbVar5[4] ^ uVar10) - uVar10) +
                              (((uint)*pbVar3 - (uint)pbVar5[5] ^ uVar11) - uVar11);
            if (((int)pbVar9 < (int)pbVar15) &&
               (pbVar7 = local_114, pbVar15 = pbVar9, (int)pbVar9 < (int)local_114)) break;
          }
          pbVar9 = pbVar15;
          iVar13 = iVar13 + 1;
          pbVar15 = pbVar9;
          pbVar5 = pbVar5 + 3;
        } while (iVar13 < 0x100);
        if ((int)local_114 < (int)pbVar9) {
          local_114 = pbVar9;
          local_110 = local_118;
        }
      }
      iVar8 = iVar8 + 3;
      local_118 = local_118 + 1;
    } while (iVar8 < 0x300);
  }
  return CONCAT31((int3)((uint)pbVar7 >> 8),(undefined1)local_110);
}

/* 10003d70  FUN_10003d70  (analyzer) */
void __cdecl FUN_10003d70(int *param_1)

{
  byte bVar1;
  ushort uVar2;
  uint uVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  uint *puVar8;
  ushort *puVar9;
  byte *pbVar10;
  int unaff_EDI;
  undefined4 *puVar11;
  undefined1 *puVar12;
  int *unaff_retaddr;
  int *piVar13;
  undefined1 auStack_da [2];
  undefined4 local_d8 [7];
  int iStack_bc;
  uint uStack_b8;
  uint uStack_b4;
  uint uStack_b0;
  int *piStack_9c;
  int *piStack_94;
  undefined4 auStack_90 [4];
  int iStack_80;
  undefined4 auStack_74 [16];
  int *piStack_34;
  int *piStack_30;
  int *piStack_28;
  undefined4 uStack_10;
  
  local_d8[0] = 0x6c;
  piVar13 = param_1;
  iVar4 = (**(code **)(*param_1 + 0x58))(param_1,local_d8);
  if (iVar4 != 0) {
    return;
  }
  auStack_74[0] = 0x6c;
  iVar4 = (**(code **)(*unaff_retaddr + 0x58))(unaff_retaddr,auStack_74);
  if (iVar4 != 0) {
    return;
  }
  if (piStack_9c == piStack_30) {
    if (((uint)piStack_9c & 0x1838) != 0) {
      iVar4 = (**(code **)(*param_1 + 0x50))(param_1,auStack_da + -0x12);
      if (iVar4 != 0) {
        return;
      }
      iVar4 = (**(code **)(*unaff_retaddr + 0x7c))(unaff_retaddr,piVar13);
      if (iVar4 == 0) {
        (**(code **)(*unaff_retaddr + 0x14))(unaff_retaddr,uStack_10,param_1,uStack_10,0,0);
        return;
      }
      return;
    }
    if ((piStack_9c == piStack_30) && (piStack_94 == piStack_28)) {
      (**(code **)(*unaff_retaddr + 0x14))(unaff_retaddr,unaff_retaddr,param_1,unaff_retaddr,0,0);
      return;
    }
  }
  if (((uint)piStack_30 & 0x20) == 0) {
    return;
  }
  if (((uint)piStack_9c & 0x1838) != 0) {
    return;
  }
  iVar4 = *param_1;
  puVar11 = (undefined4 *)(auStack_da + -0xe);
  for (iVar6 = 0x1b; iVar6 != 0; iVar6 = iVar6 + -1) {
    *puVar11 = 0;
    puVar11 = puVar11 + 1;
  }
  iVar6 = 0;
  iVar4 = (**(code **)(iVar4 + 100))(param_1,0,auStack_da + -0xe,1);
  if (iVar4 != 0) {
    return;
  }
  puVar11 = auStack_90;
  for (iVar4 = 0x1b; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar11 = 0;
    puVar11 = puVar11 + 1;
  }
  auStack_90[0] = 0x6c;
  iVar4 = (**(code **)(*unaff_retaddr + 100))(unaff_retaddr,0,auStack_90,1,0);
  if (iVar4 != 0) {
    return;
  }
  if (iStack_bc == 8) {
    iVar4 = piStack_28[1];
    if (piStack_28[3] <= iVar4) goto LAB_1000405c;
    do {
      pbVar10 = (byte *)(iVar4 * iVar6 + unaff_EDI);
      iVar7 = *piStack_28;
      puVar12 = (undefined1 *)(iVar4 * (int)piStack_94 + iStack_80);
      if (iVar7 < piStack_28[2]) {
        do {
          bVar1 = *pbVar10;
          pbVar10 = pbVar10 + 1;
          uVar5 = FUN_10004080((uint)bVar1,uStack_b8,uStack_b4,uStack_b0);
          *puVar12 = (char)uVar5;
          puVar12 = puVar12 + 1;
          iVar7 = iVar7 + 1;
        } while (iVar7 < piStack_28[2]);
      }
      iVar4 = iVar4 + 1;
    } while (iVar4 < piStack_28[3]);
  }
  else if (iStack_bc == 0x10) {
    iVar4 = piStack_28[1];
    if (piStack_28[3] <= iVar4) goto LAB_1000405c;
    do {
      puVar9 = (ushort *)(iVar4 * iVar6 + unaff_EDI);
      iVar7 = *piStack_28;
      puVar12 = (undefined1 *)(iVar4 * (int)piStack_94 + iStack_80);
      if (iVar7 < piStack_28[2]) {
        do {
          uVar2 = *puVar9;
          puVar9 = puVar9 + 1;
          uVar5 = FUN_10004080((uint)uVar2,uStack_b8,uStack_b4,uStack_b0);
          *puVar12 = (char)uVar5;
          puVar12 = puVar12 + 1;
          iVar7 = iVar7 + 1;
        } while (iVar7 < piStack_28[2]);
      }
      iVar4 = iVar4 + 1;
    } while (iVar4 < piStack_28[3]);
  }
  else {
    if ((iStack_bc != 0x20) || (iVar4 = piStack_28[1], piStack_28[3] <= iVar4)) goto LAB_1000405c;
    do {
      puVar8 = (uint *)(iVar4 * iVar6 + unaff_EDI);
      iVar7 = *piStack_28;
      puVar12 = (undefined1 *)(iVar4 * (int)piStack_94 + iStack_80);
      if (iVar7 < piStack_28[2]) {
        do {
          uVar3 = *puVar8;
          puVar8 = puVar8 + 1;
          uVar5 = FUN_10004080(uVar3,uStack_b8,uStack_b4,uStack_b0);
          *puVar12 = (char)uVar5;
          puVar12 = puVar12 + 1;
          iVar7 = iVar7 + 1;
        } while (iVar7 < piStack_28[2]);
      }
      iVar4 = iVar4 + 1;
    } while (iVar4 < piStack_28[3]);
  }
  param_1 = piStack_34;
  unaff_retaddr = piStack_30;
LAB_1000405c:
  (**(code **)(*param_1 + 0x80))(param_1,0);
  (**(code **)(*unaff_retaddr + 0x80))(unaff_retaddr,0);
  return;
}

/* 10004080  FUN_10004080  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_10004080(uint param_1,uint param_2,uint param_3,uint param_4)

{
  byte *pbVar1;
  int iVar2;
  short sVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  byte bVar8;
  int iVar9;
  uint uVar10;
  uint uVar11;
  uint *puVar12;
  uint local_4;
  
  uVar5 = param_1;
  if ((((DAT_10025038 != 0) || (DAT_10029254 != param_2)) || (DAT_10029258 != param_3)) ||
     (DAT_1002925c != param_4)) {
    DAT_10028e3c = 0;
    for (uVar4 = param_2; (uVar4 & 1) == 0; uVar4 = uVar4 >> 1) {
      DAT_10028e3c = DAT_10028e3c + 1;
    }
    DAT_1002892c = 0;
    _DAT_10029240 = (undefined4)(0xff / (ulonglong)(param_2 >> ((byte)DAT_10028e3c & 0x1f)));
    for (uVar4 = param_3; (uVar4 & 1) == 0; uVar4 = uVar4 >> 1) {
      DAT_1002892c = DAT_1002892c + 1;
    }
    DAT_10028930 = 0;
    _DAT_10029244 = (undefined4)(0xff / (ulonglong)(param_3 >> ((byte)DAT_1002892c & 0x1f)));
    for (uVar4 = param_4; (uVar4 & 1) == 0; uVar4 = uVar4 >> 1) {
      DAT_10028930 = DAT_10028930 + 1;
    }
    DAT_10029258 = param_3;
    DAT_10029254 = param_2;
    _DAT_10028934 = (undefined4)(0xff / (ulonglong)(param_4 >> ((byte)DAT_10028930 & 0x1f)));
    DAT_1002925c = param_4;
    DAT_10028928 = 0;
    DAT_10028e38 = 0;
    DAT_10025038 = 0;
  }
  iVar2 = DAT_10028e38;
  iVar6 = DAT_1002892c;
  iVar9 = 0;
  if (0 < DAT_10028928) {
    puVar12 = &DAT_10028a38;
    do {
      if (*puVar12 == param_1) break;
      iVar9 = iVar9 + 1;
      puVar12 = puVar12 + 1;
    } while (iVar9 < DAT_10028928);
  }
  iVar7 = DAT_10028928;
  if (iVar9 == DAT_10028928) {
    if (DAT_10028928 < 0x100) {
      DAT_10028928 = DAT_10028928 + 1;
    }
    bVar8 = (byte)DAT_10028e3c;
    (&DAT_10028a38)[DAT_10028e38] = param_1;
    iVar9 = 0x7fff;
    param_2 = 1;
    param_3 = (uint)(byte)((char)(param_1 >> (bVar8 & 0x1f)) * DAT_10029240);
    param_1 = (uint)(byte)((char)(param_1 >> ((byte)iVar6 & 0x1f)) * DAT_10029244);
    local_4 = (uint)(byte)((char)(uVar5 >> ((byte)DAT_10028930 & 0x1f)) * DAT_10028934);
    pbVar1 = (byte *)**(undefined4 **)(DAT_1005b75c + 0x290);
    do {
      uVar5 = pbVar1[3] - param_3;
      uVar4 = (int)uVar5 >> 0x1f;
      uVar10 = (int)(pbVar1[4] - param_1) >> 0x1f;
      uVar11 = (int)(pbVar1[5] - local_4) >> 0x1f;
      iVar6 = ((pbVar1[5] - local_4 ^ uVar11) - uVar11) + ((uVar5 ^ uVar4) - uVar4) +
              ((pbVar1[4] - param_1 ^ uVar10) - uVar10);
      sVar3 = (short)iVar6;
      if (sVar3 < (short)iVar9) {
        (&DAT_10028938)[DAT_10028e38] = (undefined1)param_2;
        iVar9 = iVar6;
        if (sVar3 == 0) break;
      }
      param_2 = param_2 + 1;
      pbVar1 = pbVar1 + 3;
    } while ((int)param_2 < 0x100);
    iVar7 = DAT_10028e38 + 1;
    DAT_10028e38 = iVar7;
    if (0xff < iVar7) {
      DAT_10028e38 = 0;
    }
    iVar9 = iVar2;
  }
  return CONCAT31((int3)((uint)iVar7 >> 8),(&DAT_10028938)[iVar9]);
}

/* 100042d0  FUN_100042d0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl
FUN_100042d0(undefined4 param_1,HWND param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5,undefined4 param_6,undefined4 *param_7)

{
  int iVar1;
  int iVar2;
  
  if ((int)DAT_100273e4 < 2) {
    iVar2 = -1;
  }
  else {
    iVar2 = DAT_100273e4 - 2;
  }
  FUN_1000bfd0();
  if (DAT_10029268 != 0) {
    iVar1 = FUN_10005590();
    if ((iVar1 == 0) || (iVar1 = FUN_10006540(), iVar1 == 0)) goto LAB_10004417;
    if ((DAT_100580c4 != 8) && (iVar1 = FUN_10004e70(), iVar1 != 0)) {
      iVar1 = FUN_10004f00();
      if (iVar1 == 0) goto LAB_10004417;
      DAT_10059648 = param_5;
      DAT_1005964c = param_6;
      DAT_100580d0 = param_3;
      DAT_1005965c = param_4;
    }
  }
  *param_7 = &DAT_10059660;
  DAT_10059660 = param_2;
  if (DAT_100596d8 <= iVar2) {
    DAT_100273e4 = 0xffffffff;
  }
  DAT_10057fc8 = 0xffffffff;
  if (DAT_10029268 == 0) {
    if (DAT_100292a0 != 0) {
      DAT_10057fc8 = 0;
    }
  }
  else {
    DAT_10057fc8 = 1;
  }
  if (DAT_10057fc8 == 0xffffffff) {
    DAT_10057fc8 = (DAT_100596d8 < 1) - 1 & 2;
  }
  if (((DAT_100273e4 == 1) && (DAT_10029268 == 0)) || ((DAT_100273e4 == 0 && (DAT_100292a0 == 0))))
  {
    DAT_100273e4 = 0xffffffff;
  }
  if (DAT_100273e4 == 0xffffffff) {
    DAT_100273e4 = DAT_10057fc8;
  }
  FUN_1000c0c0(param_2);
  iVar2 = FUN_100064d0(param_2);
  if (iVar2 != 0) {
    if (DAT_100273e4 == 0) {
      _DAT_100273e8 = 0xc;
      _DAT_100580d4 = 1;
      DAT_100596c0 = 1;
      return 1;
    }
    _DAT_100580d4 = 1;
    DAT_100596c0 = 1;
    _DAT_100273e8 = (-(uint)(DAT_100273e4 != 1) & 0x98) + 0x4c;
    return 1;
  }
LAB_10004417:
  FUN_1000c050();
  if (DAT_100596cc != (int *)0x0) {
    (**(code **)(*DAT_100596cc + 8))(DAT_100596cc);
    DAT_100596cc = (int *)0x0;
  }
  if (DAT_100596d0 != (int *)0x0) {
    (**(code **)(*DAT_100596d0 + 8))(DAT_100596d0);
    DAT_100596d0 = (int *)0x0;
  }
  if (DAT_10059674 != (int *)0x0) {
    (**(code **)(*DAT_10059674 + 8))(DAT_10059674);
    DAT_10059674 = (int *)0x0;
  }
  if (DAT_100580dc != (int *)0x0) {
    (**(code **)(*DAT_100580dc + 8))(DAT_100580dc);
    DAT_100580dc = (int *)0x0;
  }
  if (DAT_10058e20 != (int *)0x0) {
    (**(code **)(*DAT_10058e20 + 8))(DAT_10058e20);
    DAT_10058e20 = (int *)0x0;
  }
  if (DAT_100584e4 != (int *)0x0) {
    (**(code **)(*DAT_100584e4 + 8))(DAT_100584e4);
    DAT_100584e4 = (int *)0x0;
  }
  if (DAT_10059670 != (int *)0x0) {
    (**(code **)(*DAT_10059670 + 8))(DAT_10059670);
    DAT_10059670 = (int *)0x0;
  }
  if (DAT_1005966c != (int *)0x0) {
    (**(code **)(*DAT_1005966c + 8))(DAT_1005966c);
    DAT_1005966c = (int *)0x0;
  }
  if (DAT_100292e4 != (int *)0x0) {
    (**(code **)(*DAT_100292e4 + 8))(DAT_100292e4);
    DAT_100292e4 = (int *)0x0;
  }
  FUN_10002cd0();
  FUN_10002d40();
  return 0;
}

/* 10004540  FUN_10004540  (analyzer) */
undefined4 FUN_10004540(void)

{
  bool bVar1;
  int iVar2;
  char *pcVar3;
  
  bVar1 = false;
  if (DAT_1005966c != (int *)0x0) {
    iVar2 = (**(code **)(*DAT_1005966c + 0x60))(DAT_1005966c);
    if (iVar2 == -0x7789fe3e) {
      DAT_10059654 = (**(code **)(*DAT_1005966c + 0x6c))(DAT_1005966c);
      if (DAT_10059654 != 0) goto LAB_100045cb;
      bVar1 = true;
      DAT_10059654 = 0;
    }
  }
  if (DAT_10059670 != (int *)0x0) {
    iVar2 = (**(code **)(*DAT_10059670 + 0x60))(DAT_10059670);
    if (iVar2 == -0x7789fe3e) {
      DAT_10059654 = (**(code **)(*DAT_10059670 + 0x6c))(DAT_10059670);
      if (DAT_10059654 != 0) goto LAB_100045cb;
      bVar1 = true;
      DAT_10059654 = 0;
    }
  }
  if (DAT_10059674 != (int *)0x0) {
    iVar2 = (**(code **)(*DAT_10059674 + 0x60))(DAT_10059674);
    if (iVar2 == -0x7789fe3e) {
      DAT_10059654 = (**(code **)(*DAT_10059674 + 0x6c))(DAT_10059674);
      if (DAT_10059654 != 0) {
LAB_100045cb:
        pcVar3 = FUN_10004740(DAT_10059654);
        FUN_1000c120(s_Restoring_of_a_lost_surface_fail_100250d4,(char)pcVar3);
        return 0;
      }
      bVar1 = true;
      DAT_10059654 = 0;
    }
  }
  if (bVar1) {
    FUN_100065c0();
  }
  return 1;
}

/* 10004600  FUN_10004600  (analyzer) */
undefined4 * FUN_10004600(void)

{
  return &DAT_10058d20;
}

/* 10004610  FUN_10004610  (analyzer) */
undefined4 FUN_10004610(void)

{
  int iVar1;
  
  DAT_100596c0 = 0;
  DAT_10059660 = 0;
  iVar1 = FUN_1000c050();
  if (iVar1 == 0) {
    return 0;
  }
  if (DAT_100596cc != (int *)0x0) {
    (**(code **)(*DAT_100596cc + 8))(DAT_100596cc);
    DAT_100596cc = (int *)0x0;
  }
  if (DAT_100596d0 != (int *)0x0) {
    (**(code **)(*DAT_100596d0 + 8))(DAT_100596d0);
    DAT_100596d0 = (int *)0x0;
  }
  if (DAT_10059674 != (int *)0x0) {
    (**(code **)(*DAT_10059674 + 8))(DAT_10059674);
    DAT_10059674 = (int *)0x0;
  }
  if (DAT_100580dc != (int *)0x0) {
    (**(code **)(*DAT_100580dc + 8))(DAT_100580dc);
    DAT_100580dc = (int *)0x0;
  }
  if (DAT_10058e20 != (int *)0x0) {
    (**(code **)(*DAT_10058e20 + 8))(DAT_10058e20);
    DAT_10058e20 = (int *)0x0;
  }
  if (DAT_100584e4 != (int *)0x0) {
    (**(code **)(*DAT_100584e4 + 8))(DAT_100584e4);
    DAT_100584e4 = (int *)0x0;
  }
  if (DAT_10059670 != (int *)0x0) {
    (**(code **)(*DAT_10059670 + 8))(DAT_10059670);
    DAT_10059670 = (int *)0x0;
  }
  if (DAT_1005966c != (int *)0x0) {
    (**(code **)(*DAT_1005966c + 8))(DAT_1005966c);
    DAT_1005966c = (int *)0x0;
  }
  if (DAT_100292e4 != (int *)0x0) {
    (**(code **)(*DAT_100292e4 + 8))(DAT_100292e4);
    DAT_100292e4 = (int *)0x0;
  }
  if (DAT_100596c4 != (int *)0x0) {
    (**(code **)(*DAT_100596c4 + 8))(DAT_100596c4);
    DAT_100596c4 = (int *)0x0;
  }
  if (DAT_100596c8 != (int *)0x0) {
    (**(code **)(*DAT_100596c8 + 8))(DAT_100596c8);
    DAT_100596c8 = (int *)0x0;
  }
  if (DAT_10059664 != (int *)0x0) {
    (**(code **)(*DAT_10059664 + 8))(DAT_10059664);
    DAT_10059664 = (int *)0x0;
  }
  FUN_10002cd0();
  FUN_10002d40();
  return 1;
}

/* 10004740  FUN_10004740  (analyzer) */
char * __cdecl FUN_10004740(int param_1)

{
  if (param_1 < -0x7fffbffa) {
    if (param_1 == -0x7fffbffb) {
      return s_Generic_failure__10026f28;
    }
    if (param_1 == -0x7fffbfff) {
      return s_Action_not_supported__10026f3c;
    }
  }
  else if (param_1 < -0x7ff8ffa8) {
    if (param_1 == -0x7ff8ffa9) {
      return s_One_or_more_of_the_parameters_pa_10026e9c;
    }
    if (param_1 == -0x7ff8fff2) {
      return s_DirectDraw_does_not_have_enough_m_10026ee4;
    }
  }
  else if (param_1 < -0x7789fff5) {
    if (param_1 == -0x7789fff6) {
      return s_This_surface_can_not_be_attached_10026e38;
    }
    if (param_1 == -0x7789fffb) {
      return s_This_object_is_already_initializ_10026e74;
    }
  }
  else if (param_1 < -0x7789ffd7) {
    if (param_1 == -0x7789ffd8) {
      return s_Support_is_currently_not_availab_10026dd0;
    }
    if (param_1 == -0x7789ffec) {
      return s_This_surface_can_not_be_detached_10026df8;
    }
  }
  else if (param_1 < -0x7789ffa5) {
    if (param_1 == -0x7789ffa6) {
      return s_Height_of_rectangle_provided_is_n_10026d44;
    }
    if (param_1 == -0x7789ffc9) {
      return s_An_exception_was_encountered_whi_10026d88;
    }
  }
  else if (param_1 < -0x7789ff9b) {
    if (param_1 == -0x7789ff9c) {
      return s_One_or_more_of_the_caps_bits_pas_10026cac;
    }
    if (param_1 == -0x7789ffa1) {
      return s_Unable_to_match_primary_surface_c_10026cf0;
    }
  }
  else if (param_1 < -0x7789ff87) {
    if (param_1 == -0x7789ff88) {
      return s_DirectDraw_does_not_support_the_r_10026c44;
    }
    if (param_1 == -0x7789ff92) {
      return s_DirectDraw_does_not_support_the_p_10026c78;
    }
  }
  else if (param_1 < -0x7789ff6e) {
    if (param_1 == -0x7789ff6f) {
      return s_The_pixel_format_was_invalid_as_s_10026bd0;
    }
    if (param_1 == -0x7789ff7e) {
      return s_DirectDraw_received_a_pointer_th_10026bfc;
    }
  }
  else if (param_1 < -0x7789ff5f) {
    if (param_1 == -0x7789ff60) {
      return s_Operation_could_not_be_carried_o_10026b5c;
    }
    if (param_1 == -0x7789ff6a) {
      return s_Rectangle_provided_was_invalid__10026bac;
    }
  }
  else if (param_1 < -0x7789ff4b) {
    if (param_1 == -0x7789ff4c) {
      return s_Operation_could_not_be_carried_o_10026ad4;
    }
    if (param_1 == -0x7789ff56) {
      return s_There_is_no_3D_present__10026b40;
    }
  }
  else if (param_1 < -0x7789ff2d) {
    if (param_1 == -0x7789ff2e) {
      return s_Operation_could_not_be_carried_o_10026a54;
    }
    if (param_1 == -0x7789ff33) {
      return s_No_cliplist_available__10026abc;
    }
  }
  else if (param_1 < -0x7789ff28) {
    if (param_1 == -0x7789ff29) {
      return s_Surface_doesn_t_currently_have_a_100269cc;
    }
    if (param_1 == -0x7789ff2c) {
      return s_Create_function_called_without_D_100269f8;
    }
  }
  else if (param_1 < -0x7789ff1e) {
    if (param_1 == -0x7789ff1f) {
      return s_Operation_requires_the_applicati_100268f4;
    }
    if (param_1 == -0x7789ff24) {
      return s_Operation_could_not_be_carried_o_10026964;
    }
  }
  else if (param_1 < -0x7789ff0f) {
    if (param_1 == -0x7789ff10) {
      return s_There_is_no_GDI_present__100268a8;
    }
    if (param_1 == -0x7789ff1a) {
      return s_Flipping_visible_surfaces_is_not_100268c4;
    }
  }
  else if (param_1 < -0x7789ff00) {
    if (param_1 == -0x7789ff01) {
      return s_Requested_item_was_not_found__10026830;
    }
    if (param_1 == -0x7789ff06) {
      return s_Operation_could_not_be_carried_o_10026850;
    }
  }
  else if (param_1 < -0x7789fee7) {
    if (param_1 == -0x7789fee8) {
      return s_Operation_could_not_be_carried_o_10026760;
    }
    if (param_1 == -0x7789fefc) {
      return s_Operation_could_not_be_carried_o_100267d0;
    }
  }
  else if (param_1 < -0x7789fec9) {
    if (param_1 == -0x7789feca) {
      return s_Operation_could_not_be_carried_o_100266a4;
    }
    if (param_1 == -0x7789fede) {
      return s_Operation_could_not_be_carried_o_10026700;
    }
  }
  else if (param_1 < -0x7789feb5) {
    if (param_1 == -0x7789feb6) {
      return s_Operation_could_not_be_carried_o_100264f8;
    }
    if (param_1 == -0x7789fec4) {
      return s_DirectDrawSurface_is_not_in_4_bi_10026560;
    }
    if (param_1 == -0x7789fec3) {
      return s_DirectDrawSurface_is_not_in_4_bi_100265cc;
    }
    if (param_1 == -0x7789fec0) {
      return s_DirectDrawSurface_is_not_in_8_bi_10026644;
    }
  }
  else if (param_1 < -0x7789feab) {
    if (param_1 == -0x7789feac) {
      return s_Operation_could_not_be_carried_o_10026420;
    }
    if (param_1 == -0x7789feb1) {
      return s_Operation_could_not_be_carried_o_10026480;
    }
  }
  else if (param_1 < -0x7789fe97) {
    if (param_1 == -0x7789fe98) {
      return s_The_hardware_needed_for_the_requ_10026350;
    }
    if (param_1 == -0x7789fea2) {
      return s_Overlay_surfaces_could_not_be_z_l_100263a0;
    }
  }
  else if (param_1 < -0x7789fe6f) {
    if (param_1 == -0x7789fe70) {
      return s_No_src_color_key_specified_for_t_10026248;
    }
    switch(param_1) {
    case -0x7789fe84:
      return s_DirectDraw_does_not_have_enough_m_10026ee4;
    case -0x7789fe82:
      return s_The_hardware_does_not_support_cl_1002631c;
    case -0x7789fe80:
      return s_Can_only_have_ony_color_key_acti_100262dc;
    case -0x7789fe7d:
      return s_Access_to_this_palette_is_being_r_10026278;
    }
  }
  else if (param_1 < -0x7789fe5b) {
    if (param_1 == -0x7789fe5c) {
      return s_This_surface_is_already_a_depend_100261a4;
    }
    if (param_1 == -0x7789fe66) {
      return s_This_surface_is_already_attached_100261fc;
    }
  }
  else if (param_1 < -0x7789fe47) {
    if (param_1 == -0x7789fe48) {
      return s_Access_to_surface_refused_becaus_10026104;
    }
    if (param_1 == -0x7789fe52) {
      return s_Access_to_this_surface_is_being_r_10026140;
    }
  }
  else if (param_1 < -0x7789fe33) {
    if (param_1 == -0x7789fe34) {
      return s_The_requested_surface_is_not_att_10026034;
    }
    if (param_1 == -0x7789fe3e) {
      return s_Access_to_this_surface_is_being_r_1002605c;
    }
  }
  else if (param_1 < -0x7789fe1f) {
    if (param_1 == -0x7789fe20) {
      return s_Size_requested_by_DirectDraw_is_t_10025fac;
    }
    if (param_1 == -0x7789fe2a) {
      return s_Height_requested_by_DirectDraw_i_10026004;
    }
  }
  else if (param_1 < -0x7789fe01) {
    if (param_1 == -0x7789fe02) {
      return s_FOURCC_format_requested_is_unsup_10025f44;
    }
    if (param_1 == -0x7789fe16) {
      return s_Width_requested_by_DirectDraw_is_10025f7c;
    }
  }
  else if (param_1 < -0x7789fde6) {
    if (param_1 == -0x7789fde7) {
      return s_Vertical_blank_is_in_progress__10025edc;
    }
    if (param_1 == -0x7789fdf8) {
      return s_Bitmask_in_the_pixel_format_requ_10025efc;
    }
  }
  else if (param_1 < -0x7789fdcf) {
    if (param_1 == -0x7789fdd0) {
      return s_Rectangle_provided_was_not_horiz_10025e20;
    }
    if (param_1 == -0x7789fde4) {
      return s_Informs_DirectDraw_that_the_prev_10025e68;
    }
  }
  else if (param_1 < -0x7789fd43) {
    if (param_1 == -0x7789fd44) {
      return s_D3DERR_BADMAJORVERSION_10025530;
    }
    switch(param_1) {
    case -0x7789fdcf:
      return s_The_GUID_passed_to_DirectDrawCre_10025aa4;
    case -0x7789fdce:
      return s_A_DirectDraw_object_representing_10025c8c;
    case -0x7789fdcd:
      return s_A_hardware_only_DirectDraw_objec_10025938;
    case -0x7789fdcc:
      return s_This_process_already_has_created_10025604;
    case -0x7789fdcb:
      return s_Software_emulation_not_available_10025914;
    case -0x7789fdca:
      return s_Region_passed_to_Clipper__GetCli_100255cc;
    case -0x7789fdc9:
      return s_An_attempt_was_made_to_set_a_cli_10025ce8;
    case -0x7789fdc8:
      return s_No_clipper_object_attached_to_su_100259ec;
    case -0x7789fdc7:
      return s_Clipper_notification_requires_an_100258ac;
    case -0x7789fdc6:
      return s_HWND_used_by_DirectDraw_Cooperat_10025b48;
    case -0x7789fdc5:
      return s_The_CooperativeLevel_HWND_has_al_10025bb8;
    case -0x7789fdc4:
      return s_No_palette_object_attached_to_th_100257f8;
    case -0x7789fdc3:
      return s_No_hardware_support_for_16_or_25_100257c4;
    case -0x7789fdc2:
      return s_Return_if_a_clipper_object_is_at_10025dc4;
    case -0x7789fdc1:
      return s_No_blitter_hardware_present__10025a1c;
    case -0x7789fdc0:
      return s_No_DirectDraw_ROP_hardware__100259a0;
    case -0x7789fdbf:
      return s_Returned_when_GetOverlayPosition_1002563c;
    case -0x7789fdbe:
      return s_Returned_when_GetOverlayPosition_10025828;
    case -0x7789fdbd:
      return s_Returned_when_the_position_of_th_10025a3c;
    case -0x7789fdbc:
      return s_Returned_when_an_overlay_member_i_1002577c;
    case -0x7789fdbb:
      return s_An_attempt_was_made_to_set_the_c_10025c34;
    case -0x7789fdba:
      return s_An_attempt_has_been_made_to_flip_10025738;
    case -0x7789fdb9:
      return s_Can_t_duplicate_primary___3D_sur_10025d48;
    case -0x7789fdb8:
      return s_Surface_was_not_locked__An_attem_100256b8;
    case -0x7789fdb7:
      return s_Windows_can_not_create_any_more_D_10025d9c;
    case -0x7789fdb6:
      return s_No_DC_was_ever_created_for_this_s_100259c0;
    case -0x7789fdb5:
      return s_This_surface_can_not_be_restored_10025548;
    case -0x7789fdb4:
      return s_This_surface_can_not_be_restored_10025af8;
    case -0x7789fdb3:
      return s_The_surface_being_used_is_not_a_p_10025680;
    case -0x7789fdb2:
      return s_The_display_is_currently_in_an_u_10025598;
    }
  }
  else if (param_1 < -0x7789fd39) {
    if (param_1 == -0x7789fd3a) {
      return s_D3DERR_EXECUTE_CREATE_FAILED_100254f8;
    }
    if (param_1 == -0x7789fd43) {
      return s_D3DERR_BADMINORVERSION_10025518;
    }
  }
  else if (param_1 < -0x7789fd11) {
    if (param_1 == -0x7789fd12) {
      return s_D3DERR_LIGHT_SET_FAILED_1002524c;
    }
    switch(param_1) {
    case -0x7789fd39:
      return s_D3DERR_EXECUTE_DESTROY_FAILED_100254a4;
    case -0x7789fd38:
      return s_D3DERR_EXECUTE_LOCK_FAILED_10025488;
    case -0x7789fd37:
      return s_D3DERR_EXECUTE_UNLOCK_FAILED_10025468;
    case -0x7789fd36:
      return s_D3DERR_EXECUTE_LOCKED_100254e0;
    case -0x7789fd35:
      return s_D3DERR_EXECUTE_NOT_LOCKED_100254c4;
    case -0x7789fd34:
      return s_D3DERR_EXECUTE_FAILED_10025450;
    case -0x7789fd33:
      return s_D3DERR_EXECUTE_CLIPPED_FAILED_10025430;
    case -0x7789fd30:
      return s_D3DERR_TEXTURE_NO_SUPPORT_10025414;
    case -0x7789fd2f:
      return s_D3DERR_TEXTURE_CREATE_FAILED_100253c0;
    case -0x7789fd2e:
      return s_D3DERR_TEXTURE_DESTROY_FAILED_100253a0;
    case -0x7789fd2d:
      return s_D3DERR_TEXTURE_LOCK_FAILED_10025384;
    case -0x7789fd2c:
      return s_D3DERR_TEXTURE_UNLOCK_FAILED_10025364;
    case -0x7789fd2b:
      return s_D3DERR_TEXTURE_LOAD_FAILED_10025348;
    case -0x7789fd29:
      return s_D3DERR_TEXTURELOCKED_100253e0;
    case -0x7789fd28:
      return s_D3DERR_TEXTURE_NOT_LOCKED_100253f8;
    case -0x7789fd26:
      return s_D3DERR_MATRIX_CREATE_FAILED_10025328;
    case -0x7789fd25:
      return s_D3DERR_MATRIX_DESTROY_FAILED_10025308;
    case -0x7789fd24:
      return s_D3DERR_MATRIX_SETDATA_FAILED_100252e8;
    case -0x7789fd22:
      return s_D3DERR_SETVIEWPORTDATA_FAILED_100252c8;
    case -0x7789fd1c:
      return s_D3DERR_MATERIAL_CREATE_FAILED_100252a8;
    case -0x7789fd1b:
      return s_D3DERR_MATERIAL_DESTROY_FAILED_10025288;
    case -0x7789fd1a:
      return s_D3DERR_MATERIAL_SETDATA_FAILED_10025268;
    }
  }
  else if (param_1 < 1) {
    if (param_1 == 0) {
      return s_No_error__10025118;
    }
    switch(param_1) {
    case -0x7789fcf3:
      return s_D3DRMERR_BADOBJECT_10025238;
    case -0x7789fcf2:
      return s_D3DRMERR_BADTYPE_10025224;
    case -0x7789fcf1:
      return s_D3DRMERR_BADALLOC_10025210;
    case -0x7789fcf0:
      return s_D3DRMERR_FACEUSED_100251fc;
    case -0x7789fcef:
      return s_D3DRMERR_NOTFOUND_100251e8;
    case -0x7789fcee:
      return s_D3DRMERR_NOTDONEYET_100251d0;
    case -0x7789fced:
      return s_The_file_was_not_found__100251b4;
    case -0x7789fcec:
      return s_D3DRMERR_BADFILE_100251a0;
    case -0x7789fceb:
      return s_D3DRMERR_BADDEVICE_1002518c;
    case -0x7789fcea:
      return s_D3DRMERR_BADVALUE_10025178;
    case -0x7789fce9:
      return s_D3DRMERR_BADMAJORVERSION_1002515c;
    case -0x7789fce8:
      return s_D3DRMERR_BADMINORVERSION_10025140;
    case -0x7789fce7:
      return s_D3DRMERR_UNABLETOEXECUTE_10025124;
    }
  }
  return s_Unrecognized_error_value__100250fc;
}

/* 10004e70  FUN_10004e70  (analyzer) */
undefined4 FUN_10004e70(void)

{
  char *pcVar1;
  
  DAT_10059654 = (**(code **)*DAT_10059664)(DAT_10059664,&DAT_100241a8,&DAT_100596c8);
  if (DAT_100596c8 != (undefined4 *)0x0) {
    DAT_10059654 = (**(code **)*DAT_100596c8)(DAT_100596c8,&DAT_10024198,&DAT_100596c4);
  }
  if (DAT_100596c4 == 0) {
    DAT_10059654 = (**(code **)*DAT_10059664)(DAT_10059664,&DAT_10024198,&DAT_100596c4);
    if (DAT_100596c4 == 0) goto LAB_10004ede;
  }
  if (DAT_10059654 == 0) {
    return 1;
  }
LAB_10004ede:
  pcVar1 = FUN_10004740(DAT_10059654);
  FUN_1000c120(s_Creation_of_IDirect3D_failed___s_10026f54,(char)pcVar1);
  return 0;
}

/* 10004f00  FUN_10004f00  (analyzer) */
undefined4 FUN_10004f00(void)

{
  char *pcVar1;
  
  DAT_100596d8 = 0;
  if (DAT_100596c8 == (int *)0x0) {
    DAT_10059654 = (**(code **)(*DAT_100596c4 + 0x10))(DAT_100596c4,FUN_10004f60,0);
  }
  else {
    DAT_10059654 = (**(code **)(*DAT_100596c8 + 0xc))(DAT_100596c8,FUN_10004f60,0);
  }
  if (DAT_10059654 == 0) {
    return 1;
  }
  pcVar1 = FUN_10004740(DAT_10059654);
  FUN_1000c120(s_Enumeration_of_drivers_failed____10026f78,(char)pcVar1);
  return 0;
}

/* 10004f60  FUN_10004f60  (code operand) */
bool FUN_10004f60(undefined4 *param_1,LPCSTR param_2,LPCSTR param_3,undefined4 *param_4,
                 undefined4 *param_5)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  
  if ((param_4[2] != 0) && (DAT_100596b8 != 0)) {
    return true;
  }
  iVar2 = DAT_100596d8 * 0x13c;
  *(undefined4 *)(&DAT_10059814 + iVar2) = *param_1;
  *(undefined4 *)(&DAT_10059818 + iVar2) = param_1[1];
  *(undefined4 *)(&DAT_1005981c + iVar2) = param_1[2];
  *(undefined4 *)(&DAT_10059820 + iVar2) = param_1[3];
  lstrcpyA(&DAT_10059716 + DAT_100596d8 * 0x13c,param_2);
  lstrcpyA((LPSTR)(&DAT_100596f8 + DAT_100596d8 * 0x4f),param_3);
  if (param_4[2] == 0) {
    *(undefined4 *)(&DAT_10059824 + DAT_100596d8 * 0x13c) = 0;
    iVar2 = 0x33;
    puVar3 = (undefined4 *)(&DAT_10059748 + DAT_100596d8 * 0x13c);
  }
  else {
    *(undefined4 *)(&DAT_10059824 + DAT_100596d8 * 0x13c) = 1;
    iVar2 = 0x33;
    param_5 = param_4;
    puVar3 = (undefined4 *)(&DAT_10059748 + DAT_100596d8 * 0x13c);
  }
  for (; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar3 = *param_5;
    param_5 = param_5 + 1;
    puVar3 = puVar3 + 1;
  }
  iVar2 = DAT_100596d8 * 0x13c;
  if (*(int *)(&DAT_10059750 + iVar2) == 1) {
    return true;
  }
  *(uint *)(&DAT_10059828 + iVar2) = *(uint *)(&DAT_100597cc + iVar2) & 1;
  *(uint *)(&DAT_1005982c + DAT_100596d8 * 0x13c) =
       (uint)(*(int *)(&DAT_100597e8 + DAT_100596d8 * 0x13c) != 0);
  iVar2 = DAT_100596d8 * 0x13c;
  uVar1 = FUN_100066a0(DAT_100596f0);
  *(uint *)(&DAT_10059830 + iVar2) = (uint)((uVar1 & *(uint *)(&DAT_100597e4 + iVar2)) != 0);
  if (DAT_10059668 == 0) {
    *(undefined4 *)(&DAT_10059830 + DAT_100596d8 * 0x13c) = 0;
  }
  if (*(int *)(&DAT_10059830 + DAT_100596d8 * 0x13c) == 0) {
    return true;
  }
  DAT_100596d8 = DAT_100596d8 + 1;
  return DAT_100596d8 != 10;
}

/* 10005140  FUN_10005140  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10005140(void)

{
  char *pcVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  int *piVar5;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  DAT_100596e0 = 0;
  piVar5 = DAT_100596cc;
  DAT_10059654 = (**(code **)(*DAT_100596cc + 0x38))(DAT_100596cc,FUN_100051c0,&local_4);
  if (DAT_10059654 != 0) {
    pcVar1 = FUN_10004740(DAT_10059654);
    FUN_1000c120(s_Enumeration_of_texture_formats_f_10026f9c,(char)pcVar1);
    return 0;
  }
  DAT_10059654 = 0;
  puVar3 = (undefined4 *)(&DAT_1005a48c + (int)piVar5 * 0x80);
  puVar4 = &DAT_1005a98c;
  for (iVar2 = 0x20; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar4 = *puVar3;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
  }
  _DAT_100596e4 = piVar5;
  return 1;
}

/* 100051c0  FUN_100051c0  (code operand) */
undefined4 FUN_100051c0(undefined4 *param_1,int *param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  
  puVar5 = (undefined4 *)(&DAT_1005a48c + DAT_100596e0 * 0x80);
  for (iVar2 = 0x20; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar5 = 0;
    puVar5 = puVar5 + 1;
  }
  puVar5 = param_1;
  puVar6 = (undefined4 *)(&DAT_1005a48c + DAT_100596e0 * 0x80);
  for (iVar2 = 0x1b; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar6 = *puVar5;
    puVar5 = puVar5 + 1;
    puVar6 = puVar6 + 1;
  }
  uVar1 = param_1[0x13];
  if ((uVar1 & 0x20) == 0) {
    if ((uVar1 & 8) == 0) {
      if ((uVar1 & 1) != 0) {
        return 1;
      }
      *(undefined4 *)(&DAT_1005a4f8 + DAT_100596e0 * 0x80) = 0;
      *(undefined4 *)(&DAT_1005a508 + DAT_100596e0 * 0x80) = 0;
      for (uVar1 = param_1[0x16]; (uVar1 & 1) == 0; uVar1 = uVar1 >> 1) {
      }
      iVar2 = 0;
      for (; (uVar1 & 1) != 0; uVar1 = uVar1 >> 1) {
        iVar2 = iVar2 + 1;
      }
      for (uVar1 = param_1[0x17]; (uVar1 & 1) == 0; uVar1 = uVar1 >> 1) {
      }
      iVar4 = 0;
      for (; (uVar1 & 1) != 0; uVar1 = uVar1 >> 1) {
        iVar4 = iVar4 + 1;
      }
      for (uVar1 = param_1[0x18]; (uVar1 & 1) == 0; uVar1 = uVar1 >> 1) {
      }
      iVar3 = 0;
      for (; (uVar1 & 1) != 0; uVar1 = uVar1 >> 1) {
        iVar3 = iVar3 + 1;
      }
      *(int *)(&DAT_1005a4fc + DAT_100596e0 * 0x80) = iVar2;
      *(int *)(&DAT_1005a504 + DAT_100596e0 * 0x80) = iVar4;
      *(int *)(&DAT_1005a500 + DAT_100596e0 * 0x80) = iVar3;
    }
    else {
      *(undefined4 *)(&DAT_1005a4f8 + DAT_100596e0 * 0x80) = 1;
      *(undefined4 *)(&DAT_1005a508 + DAT_100596e0 * 0x80) = 4;
    }
  }
  else {
    *(undefined4 *)(&DAT_1005a4f8 + DAT_100596e0 * 0x80) = 1;
    *(undefined4 *)(&DAT_1005a508 + DAT_100596e0 * 0x80) = 8;
  }
  if (*param_2 == -1) {
    *param_2 = DAT_100596e0;
  }
  if ((*(int *)(&DAT_1005a4f8 + DAT_100596e0 * 0x80) != 0) &&
     (*(int *)(&DAT_1005a508 + DAT_100596e0 * 0x80) == 8)) {
    *param_2 = DAT_100596e0;
  }
  DAT_100596e0 = DAT_100596e0 + 1;
  return 1;
}

/* 10005340  FUN_10005340  (analyzer) */
undefined4 __cdecl FUN_10005340(int param_1)

{
  char *pcVar1;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  char unaff_DI;
  undefined4 *puVar5;
  
  if (DAT_100596cc != (int *)0x0) {
    (**(code **)(*DAT_100596cc + 8))(DAT_100596cc);
    DAT_100596cc = (int *)0x0;
  }
  if (DAT_100596d0 != (int *)0x0) {
    (**(code **)(*DAT_100596d0 + 8))(DAT_100596d0);
    DAT_100596d0 = (int *)0x0;
  }
  DAT_100596dc = param_1;
  iVar3 = param_1 * 0x13c;
  if ((*(int *)(&DAT_10059824 + iVar3) == 0) || (DAT_1005967c != 0)) {
    puVar4 = &DAT_100596f8 + param_1 * 0x4f;
    puVar5 = &DAT_1005a350;
    for (iVar2 = 0x4f; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar5 = *puVar4;
      puVar4 = puVar4 + 1;
      puVar5 = puVar5 + 1;
    }
    if (DAT_100596c8 == (int *)0x0) {
      DAT_10059654 = (**(code **)*DAT_10059670)(DAT_10059670,&DAT_10059814 + iVar3,&DAT_100596cc);
    }
    else {
      DAT_10059654 = (**(code **)(*DAT_100596c8 + 0x20))
                               (DAT_100596c8,&DAT_10059814 + iVar3,DAT_10059670,&DAT_100596d0);
      if (DAT_100596d0 != (int *)0x0) {
        DAT_10059654 = (**(code **)*DAT_100596d0)(DAT_100596d0,&DAT_100241f8,&DAT_100596cc);
      }
    }
    if (DAT_10059654 == 0) {
      DAT_100596dc = param_1;
      DAT_100596e0 = 0;
      if ((*(int *)(&DAT_10059828 + iVar3) == 0) || (iVar3 = FUN_10005140(), iVar3 != 0)) {
        return 1;
      }
    }
    else {
      pcVar1 = FUN_10004740(DAT_10059654);
      FUN_1000c120(s_Create_D3D_device_failed___s_10026fc8,(char)pcVar1);
    }
  }
  else {
    FUN_1000c120(s_Could_not_fit_the_rendering_surf_10026fe8,unaff_DI);
  }
  if (DAT_100596cc != (int *)0x0) {
    (**(code **)(*DAT_100596cc + 8))(DAT_100596cc);
    DAT_100596cc = (int *)0x0;
  }
  if (DAT_100596d0 != (int *)0x0) {
    (**(code **)(*DAT_100596d0 + 8))(DAT_100596d0);
    DAT_100596d0 = (int *)0x0;
  }
  return 0;
}

/* 100054a0  FUN_100054a0  (analyzer) */
undefined4 FUN_100054a0(void)

{
  int iVar1;
  
  iVar1 = FUN_100042d0(0,DAT_10059660,FUN_100054e0,0,FUN_100054e0,0,&DAT_10029260);
  if (iVar1 == 0) {
    FUN_10005500();
    return 0;
  }
  return 1;
}

/* 100054e0  FUN_100054e0  (code operand) */
undefined4 FUN_100054e0(void)

{
  return 1;
}

/* 100054f0  FUN_100054f0  (analyzer) */
bool FUN_100054f0(void)

{
  int iVar1;
  
  iVar1 = FUN_10004540();
  return iVar1 != 0;
}

/* 10005500  FUN_10005500  (analyzer) */
void FUN_10005500(void)

{
  undefined4 *puVar1;
  
  if (**(int **)(DAT_1005b75c + 0x7e0) == 0) {
    puVar1 = FUN_10004600();
    FUN_10005530(&DAT_10027038,(char)puVar1);
  }
  return;
}

/* 10005530  FUN_10005530  (analyzer) */
void __cdecl FUN_10005530(LPCSTR param_1,char param_2)

{
  CHAR local_100 [256];
  
  wvsprintfA(local_100,param_1,&param_2);
  lstrcatA(local_100,&DAT_10027048);
  MessageBoxA((HWND)**(undefined4 **)(DAT_1005b75c + 0x7bc),local_100,s_Superscape_1002703c,0);
  return;
}

/* 10005590  FUN_10005590  (analyzer) */
undefined4 FUN_10005590(void)

{
  char *pcVar1;
  HDC hdc;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
  DAT_10059668 = 1;
  DAT_10059654 = (*DAT_10029270)(0,&DAT_10059664,0);
  if (DAT_10059654 != 0) {
    pcVar1 = FUN_10004740(DAT_10059654);
    FUN_1000c120(s_DirectDrawCreate_failed___s_1002704c,(char)pcVar1);
    return 0;
  }
  hdc = GetDC((HWND)0x0);
  GetSystemPaletteEntries(hdc,0,0x100,(LPPALETTEENTRY)&DAT_10058500);
  puVar3 = &DAT_10058500;
  puVar4 = &DAT_10058920;
  for (iVar2 = 0x100; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar4 = *puVar3;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
  }
  ReleaseDC((HWND)0x0,hdc);
  return 1;
}

/* 10005610  FUN_10005610  (analyzer) */
void __cdecl FUN_10005610(int param_1,undefined4 param_2)

{
  if (DAT_100596b4 != 0) {
    *(uint *)(param_1 + 0x68) = *(uint *)(param_1 + 0x68) | 0x800;
  }
  (**(code **)(*DAT_10059664 + 0x18))(DAT_10059664,param_1,param_2,0);
  return;
}

/* 10005640  FUN_10005640  (analyzer) */
void __cdecl FUN_10005640(undefined4 *param_1,int *param_2)

{
  int iVar1;
  undefined4 *puVar2;
  
  puVar2 = param_1;
  for (iVar1 = 0x1b; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  *param_1 = 0x6c;
  (**(code **)(*param_2 + 0x58))(param_2,param_1);
  return;
}

/* 10005670  FUN_10005670  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_10005670(undefined4 param_1,int param_2,int param_3)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  byte bVar4;
  byte bVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  undefined4 *puVar10;
  undefined4 **ppuVar11;
  uint *puVar12;
  longlong lVar13;
  undefined4 uStack_19c;
  uint auStack_198 [11];
  undefined4 *apuStack_16c [13];
  uint uStack_138;
  uint uStack_134;
  uint uStack_130;
  uint uStack_114;
  char acStack_110 [12];
  undefined4 uStack_104;
  undefined4 uStack_c;
  
  auStack_198[1] = 0x28;
  auStack_198[2] = 0x32;
  auStack_198[3] = 0x32;
  auStack_198[4] = 0x80001;
  auStack_198[5] = 0;
  auStack_198[6] = 0;
  auStack_198[7] = 0;
  auStack_198[8] = 0;
  auStack_198[9] = 0;
  auStack_198[10] = 0;
  if (DAT_100584e4 != (int *)0x0) {
    (**(code **)(*DAT_100584e4 + 8))(DAT_100584e4);
    DAT_100584e4 = (int *)0x0;
  }
  if (DAT_10059670 != (int *)0x0) {
    (**(code **)(*DAT_10059670 + 8))(DAT_10059670);
    DAT_10059670 = (int *)0x0;
  }
  if (DAT_1005966c != (int *)0x0) {
    (**(code **)(*DAT_1005966c + 8))(DAT_1005966c);
    DAT_1005966c = (int *)0x0;
  }
  if (DAT_100292e4 != (int *)0x0) {
    (**(code **)(*DAT_100292e4 + 8))(DAT_100292e4);
    DAT_100292e4 = (int *)0x0;
  }
  FUN_10002d40();
  if (param_2 < 0x32) {
    param_2 = 0x32;
  }
  if (param_3 < 0x32) {
    param_3 = 0x32;
  }
  DAT_100580c8 = param_2;
  DAT_100580cc = param_3;
  if (DAT_100273e4 == 0) {
    iVar2 = FUN_10002dc0(0);
    if (iVar2 == 0) {
      return 0;
    }
    DAT_10058900 = 1;
    (*DAT_1002927c)(auStack_198 + 1);
    auStack_198[8] = 0x100;
    auStack_198[9] = 0x100;
    uVar6 = (int)(auStack_198[2] * param_3) >> 0x1f;
    uVar9 = param_2 + 3U & 0xfffffffc;
    auStack_198[2] = -((auStack_198[2] * param_3 ^ uVar6) - uVar6);
    auStack_198[1] = uVar9;
    DAT_10029294 = (HGDIOBJ)(*DAT_10029280)(DAT_10029290,auStack_198,0);
    DAT_10029298 = SelectObject(DAT_10029290,DAT_10029294);
    _DAT_100273d0 = (undefined4 *)(*DAT_10029284)(DAT_10029294,0);
    DAT_10058900 = 0;
    puVar10 = _DAT_100273d0;
    DAT_10029564 = _DAT_100273d0;
    DAT_100562ec = uVar9;
    for (uVar6 = param_3 * uVar9 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
      *puVar10 = 0;
      puVar10 = puVar10 + 1;
    }
    for (iVar2 = 0; iVar2 != 0; iVar2 = iVar2 + -1) {
      *(undefined1 *)puVar10 = 0;
      puVar10 = (undefined4 *)((int)puVar10 + 1);
    }
    return 1;
  }
  ppuVar11 = apuStack_16c;
  for (iVar2 = 0x1b; iVar2 != 0; iVar2 = iVar2 + -1) {
    *ppuVar11 = (undefined4 *)0x0;
    ppuVar11 = ppuVar11 + 1;
  }
  DAT_10058900 = 1;
  apuStack_16c[1] = (undefined4 *)0x1;
  apuStack_16c[0] = (undefined4 *)0x6c;
  uStack_104 = 0x200;
  DAT_10059654 = (**(code **)(*DAT_10059664 + 0x18))(DAT_10059664,apuStack_16c,&DAT_1005966c,0);
  if (DAT_10059654 == 0) {
    auStack_198[8] = 7;
    if ((DAT_100273e8 & 0x80) == 0) {
      uStack_114 = 0x840;
    }
    else {
      uStack_114 = (-(uint)(*(int *)(&DAT_10059824 + DAT_100273e4 * 0x13c) != 0) & 0x3800) + 0x2840;
    }
    auStack_198[9] = param_3;
    auStack_198[10] = param_2;
    DAT_10059654 = FUN_10005610((int)(auStack_198 + 7),&DAT_10059670);
    if (DAT_10059654 == 0) {
      DAT_10059654 = FUN_10005640(auStack_198 + 7,DAT_10059670);
      if (DAT_10059654 == 0) {
        DAT_1005967c = uStack_114 >> 0xe & 1;
        DAT_10059654 = (**(code **)(*DAT_10059664 + 0x10))(DAT_10059664,0,&DAT_100584e4,0);
        if (DAT_10059654 == 0) {
          DAT_10059654 = (**(code **)(*DAT_100584e4 + 0x20))(DAT_100584e4,0,uStack_c);
          if (DAT_10059654 == 0) {
            DAT_10059654 = (**(code **)(*DAT_1005966c + 0x70))(DAT_1005966c,DAT_100584e4);
            if (DAT_10059654 == 0) {
              puVar12 = auStack_198 + 7;
              for (iVar2 = 0x1b; iVar2 != 0; iVar2 = iVar2 + -1) {
                *puVar12 = 0;
                puVar12 = puVar12 + 1;
              }
              DAT_10058900 = 0;
              auStack_198[7] = 0x6c;
              (**(code **)(*DAT_10059670 + 100))(DAT_10059670,0,auStack_198 + 7,0,0);
              _DAT_100273d0 = apuStack_16c[0];
              DAT_10029564 = apuStack_16c[0];
              DAT_100562ec = auStack_198[6];
              if (((uStack_138 == 0) || (uStack_134 == 0)) || (uStack_130 == 0)) {
                DAT_10052fc8 = 0;
                DAT_10054018 = 0;
                DAT_10054010 = 0;
                DAT_100542cc = 0;
                DAT_100563a0 = 0;
                DAT_10056398 = 0;
                DAT_10054014 = 0xff;
                DAT_10056360 = 0xff;
                DAT_10056348 = 0xff;
              }
              else {
                DAT_10056398 = 0;
                for (DAT_10056348 = uStack_138; (DAT_10056348 & 1) == 0;
                    DAT_10056348 = DAT_10056348 >> 1) {
                  DAT_10056398 = DAT_10056398 + 1;
                }
                iVar2 = 0;
                for (uVar6 = DAT_10056348; (uVar6 & 1) != 0; uVar6 = uVar6 >> 1) {
                  iVar2 = iVar2 + 1;
                }
                DAT_10054010 = 8 - iVar2;
                DAT_100563a0 = 0;
                for (DAT_10056360 = uStack_134; (DAT_10056360 & 1) == 0;
                    DAT_10056360 = DAT_10056360 >> 1) {
                  DAT_100563a0 = DAT_100563a0 + 1;
                }
                iVar2 = 0;
                for (uVar6 = DAT_10056360; (uVar6 & 1) != 0; uVar6 = uVar6 >> 1) {
                  iVar2 = iVar2 + 1;
                }
                DAT_100542cc = 0;
                DAT_10054018 = 8 - iVar2;
                for (DAT_10054014 = uStack_130; (DAT_10054014 & 1) == 0;
                    DAT_10054014 = DAT_10054014 >> 1) {
                  DAT_100542cc = DAT_100542cc + 1;
                }
                iVar2 = 0;
                for (uVar6 = DAT_10054014; (uVar6 & 1) != 0; uVar6 = uVar6 >> 1) {
                  iVar2 = iVar2 + 1;
                }
                DAT_10052fc8 = 8 - iVar2;
                if ((byte *)**(undefined4 **)(DAT_1005b75c + 0x290) != (byte *)0x0) {
                  DAT_1005634c = 7;
                  FUN_10009c60(0,0x100,(byte *)**(undefined4 **)(DAT_1005b75c + 0x290),0x10);
                }
              }
              (**(code **)(*DAT_10059670 + 0x80))(DAT_10059670,0);
              uVar6 = DAT_10056348;
              iVar8 = DAT_10054018;
              iVar2 = DAT_10052fc8;
              _DAT_10029558 = 0;
              DAT_10029554 = 0;
              DAT_10029550 = 0;
              DAT_1002954c = 0;
              if ((((DAT_10056398 == 10) && (DAT_100563a0 == 5)) &&
                  ((DAT_100542cc == 0 && ((DAT_10054010 == 3 && (DAT_10054018 == 3)))))) &&
                 (DAT_10052fc8 == 3)) {
                DAT_1002954c = 1;
              }
              else if (((((DAT_10056398 == 0xb) && (DAT_100563a0 == 5)) && (DAT_100542cc == 0)) &&
                       ((DAT_10054010 == 3 && (DAT_10054018 == 2)))) && (DAT_10052fc8 == 3)) {
                DAT_10029550 = 1;
              }
              else if (((DAT_10056398 == 0x10) && (DAT_100563a0 == 8)) &&
                      ((DAT_100542cc == 0 &&
                       (((DAT_10054010 == 0 && (DAT_10054018 == 0)) && (DAT_10052fc8 == 0)))))) {
                DAT_10029554 = 1;
              }
              else if (((((DAT_10056398 == 0) && (DAT_100563a0 == 8)) && (DAT_100542cc == 0x10)) &&
                       ((DAT_10054010 == 0 && (DAT_10054018 == 0)))) && (DAT_10052fc8 == 0)) {
                _DAT_10029558 = 1;
              }
              if ((**(byte **)(DAT_1005b75c + 0x848) & 0x10) != 0) {
                _DAT_10054028 = (DAT_10054010 - DAT_10056398) + 8;
                _DAT_1005402c = _DAT_10054028 >> 0x1f;
                bVar4 = (byte)DAT_10054010;
                uVar9 = DAT_10056348 << (bVar4 & 0x1f);
                _DAT_100542d0 = _DAT_10054028;
                _DAT_100542d4 = _DAT_1005402c;
                _DAT_10056310 = __allmul(uVar9,(int)uVar9 >> 0x1f,0x1000100,0x1000100);
                _DAT_10056378 = __allshl(bVar4 + 8,(int)uVar6 >> 0x1f);
                bVar5 = bVar4 - 2;
                uVar6 = 3 << (bVar5 & 0x1f);
                iVar7 = (int)uVar6 >> 0x1f;
                _DAT_10056300 = __allmul(uVar6,iVar7,0x1000100,0x1000100);
                uVar9 = 1 << (bVar4 & 0x1f);
                _DAT_100562f8 = __allmul(uVar9,(int)uVar9 >> 0x1f,0x1000100,0x1000100);
                uVar9 = 2 << (bVar5 & 0x1f);
                DAT_100285d8 = __allmul(uVar9,(int)uVar9 >> 0x1f,0x100,0x100);
                lVar13 = __allmul(uVar6,iVar7,0x10000,0);
                lVar13 = lVar13 + (1 << (bVar5 & 0x1f));
                DAT_100285f0 = __allmul((uint)lVar13,(int)((ulonglong)lVar13 >> 0x20),0x100,0x100);
                uVar6 = DAT_10056360;
                _DAT_10054260 = iVar8 - DAT_100563a0;
                _DAT_100542d8 = _DAT_10054260 + 8;
                _DAT_100542dc = _DAT_100542d8 >> 0x1f;
                _DAT_10054260 = _DAT_10054260 + 0x18;
                _DAT_10054264 = _DAT_10054260 >> 0x1f;
                bVar4 = (byte)iVar8;
                uVar9 = DAT_10056360 << (bVar4 & 0x1f);
                _DAT_10056330 = __allmul(uVar9,(int)uVar9 >> 0x1f,0x1000100,0x1000100);
                _DAT_10056380 = __allshl(bVar4 + 0x18,(int)uVar6 >> 0x1f);
                bVar5 = bVar4 - 2;
                uVar6 = 3 << (bVar5 & 0x1f);
                iVar8 = (int)uVar6 >> 0x1f;
                DAT_10056320 = __allmul(uVar6,iVar8,0x1000100,0x1000100);
                uVar9 = 1 << (bVar4 & 0x1f);
                _DAT_10056340 = __allmul(uVar9,(int)uVar9 >> 0x1f,0x1000100,0x1000100);
                uVar9 = 2 << (bVar5 & 0x1f);
                DAT_100285e0 = __allmul(uVar9,(int)uVar9 >> 0x1f,0x100,0x100);
                lVar13 = __allmul(uVar6,iVar8,0x10000,0);
                lVar13 = lVar13 + (1 << (bVar5 & 0x1f));
                DAT_100285f8 = __allmul((uint)lVar13,(int)((ulonglong)lVar13 >> 0x20),0x100,0x100);
                uVar6 = DAT_10054014;
                _DAT_10054148 = iVar2 - DAT_100542cc;
                _DAT_100562e0 = _DAT_10054148 + 8;
                _DAT_100562e4 = _DAT_100562e0 >> 0x1f;
                _DAT_10054148 = _DAT_10054148 + 0x28;
                _DAT_1005414c = _DAT_10054148 >> 0x1f;
                bVar4 = (byte)iVar2;
                uVar9 = DAT_10054014 << (bVar4 & 0x1f);
                _DAT_10056338 = __allmul(uVar9,(int)uVar9 >> 0x1f,0x1000100,0x1000100);
                _DAT_10056390 = __allshl(bVar4 + 0x28,(int)uVar6 >> 0x1f);
                bVar5 = bVar4 - 2;
                uVar6 = 3 << (bVar5 & 0x1f);
                _DAT_10056328 = __allmul(uVar6,(int)uVar6 >> 0x1f,0x1000100,0x1000100);
                uVar9 = 1 << (bVar4 & 0x1f);
                _DAT_10056318 = __allmul(uVar9,(int)uVar9 >> 0x1f,0x1000100,0x1000100);
                uVar9 = 2 << (bVar5 & 0x1f);
                DAT_100285e8 = __allmul(uVar9,(int)uVar9 >> 0x1f,0x100,0x100);
                lVar13 = __allmul(uVar6,(int)uVar6 >> 0x1f,0x10000,0);
                lVar13 = lVar13 + (1 << (bVar5 & 0x1f));
                DAT_10028600 = __allmul((uint)lVar13,(int)((ulonglong)lVar13 >> 0x20),0x100,0x100);
              }
              puVar12 = auStack_198;
              for (iVar2 = 0x1b; iVar2 != 0; iVar2 = iVar2 + -1) {
                *puVar12 = 0;
                puVar12 = puVar12 + 1;
              }
              auStack_198[0] = 0x6c;
              (**(code **)(*DAT_1005966c + 100))(DAT_1005966c,0,auStack_198,0,0);
              _DAT_10029568 = auStack_198[4];
              _DAT_100562e8 = uStack_19c;
              (**(code **)(*DAT_1005966c + 0x80))(DAT_1005966c,0);
              FUN_100065c0();
              return 1;
            }
            pcVar3 = FUN_10004740(DAT_10059654);
            cVar1 = (char)pcVar3;
            pcVar3 = s_Attaching_clipper_to_front_buffe_10027068;
          }
          else {
            pcVar3 = FUN_10004740(DAT_10059654);
            cVar1 = (char)pcVar3;
            pcVar3 = s_Attaching_clipper_to_window_fail_10027098;
          }
        }
        else {
          pcVar3 = FUN_10004740(DAT_10059654);
          cVar1 = (char)pcVar3;
          pcVar3 = s_CreateClipper_failed___s_100270c0;
        }
      }
      else {
        pcVar3 = FUN_10004740(DAT_10059654);
        cVar1 = (char)pcVar3;
        pcVar3 = s_Failed_to_get_surface_descriptio_100270dc;
      }
    }
    else {
      pcVar3 = FUN_10004740(DAT_10059654);
      cVar1 = (char)pcVar3;
      pcVar3 = s_Failed_to_get_surface_descriptio_10027114;
    }
  }
  else {
    pcVar3 = FUN_10004740(DAT_10059654);
    sprintf(acStack_110,s__ld___ld___d___d___s_10027184,DAT_10059664,auStack_198 + 7,&DAT_10059660,
            DAT_10059654,pcVar3);
    cVar1 = (char)acStack_110;
    pcVar3 = s_Failed_to_get_surface_descriptio_1002714c;
  }
  FUN_1000c120(pcVar3,cVar1);
  if (DAT_1005966c != (int *)0x0) {
    (**(code **)(*DAT_1005966c + 8))(DAT_1005966c);
    DAT_1005966c = (int *)0x0;
  }
  if (DAT_10059670 != (int *)0x0) {
    (**(code **)(*DAT_10059670 + 8))(DAT_10059670);
    DAT_10059670 = (int *)0x0;
  }
  if (DAT_100292e4 != (int *)0x0) {
    (**(code **)(*DAT_100292e4 + 8))(DAT_100292e4);
    DAT_100292e4 = (int *)0x0;
  }
  if (DAT_100584e4 != (int *)0x0) {
    (**(code **)(*DAT_100584e4 + 8))(DAT_100584e4);
    DAT_100584e4 = (int *)0x0;
  }
  if ((DAT_10029290 != (HDC)0x0) && (DAT_10029294 != (HGDIOBJ)0x0)) {
    SelectObject(DAT_10029290,DAT_10029298);
    DeleteObject(DAT_10029294);
  }
  return 0;
}

/* 100060c0  FUN_100060c0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_100060c0(void)

{
  undefined *puVar1;
  char *pcVar2;
  HDC pHVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  undefined4 local_6c [19];
  uint local_20;
  
  if (DAT_100273e4 == 0) {
    DAT_100580c4 = 8;
    _DAT_100273cc = 8;
    DAT_10059650 = 1;
LAB_100061a7:
    if (DAT_10059650 != 0) {
      if (((DAT_100273e4 == 0) && (DAT_100580c0 != 8)) &&
         (puVar5 = (undefined1 *)**(undefined4 **)(DAT_1005b75c + 0x290),
         puVar5 != (undefined1 *)0x0)) {
        puVar6 = (undefined1 *)((int)&DAT_10058920 + 1);
        do {
          puVar6[-1] = *puVar5;
          puVar7 = puVar6 + 4;
          puVar4 = puVar5 + 2;
          *puVar6 = puVar5[1];
          puVar5 = puVar5 + 3;
          puVar6[1] = *puVar4;
          puVar6 = puVar7;
        } while ((int)puVar7 < 0x10058d21);
      }
      else {
        pHVar3 = GetDC((HWND)0x0);
        GetSystemPaletteEntries(pHVar3,0,0x100,(LPPALETTEENTRY)&DAT_10058920);
        ReleaseDC((HWND)0x0,pHVar3);
      }
      puVar5 = &DAT_1005894b;
      do {
        *puVar5 = 4;
        puVar5 = puVar5 + 4;
      } while ((int)puVar5 < 0x10058cfb);
      iVar10 = 0;
      puVar5 = &DAT_10058949;
      do {
        iVar9 = 0;
        puVar6 = puVar5;
        do {
          iVar8 = 0;
          puVar4 = puVar6 + 0x18;
          do {
            puVar6[-1] = (char)iVar10;
            *puVar6 = (char)iVar9;
            puVar6[1] = (char)iVar8;
            iVar8 = iVar8 + 0x33;
            puVar6 = puVar6 + 4;
          } while (iVar8 < 0x100);
          iVar9 = iVar9 + 0x33;
          puVar6 = puVar4;
        } while (iVar9 < 0x100);
        iVar10 = iVar10 + 0x33;
        puVar5 = puVar5 + 0x90;
      } while (iVar10 < 0x100);
      puVar6 = &DAT_10057aa0;
      iVar10 = 0;
      puVar5 = (undefined1 *)((int)&DAT_10058920 + 1);
      do {
        puVar1 = PTR_DAT_100274ec;
        *puVar6 = puVar5[-1];
        puVar4 = puVar5 + 4;
        puVar6[1] = *puVar5;
        puVar6[2] = puVar5[1];
        puVar6 = puVar6 + 3;
        puVar1[iVar10] = (char)iVar10;
        iVar10 = iVar10 + 1;
        puVar5 = puVar4;
      } while ((int)puVar4 < 0x10058d21);
      FUN_1000bd30(**(int **)(DAT_1005b75c + 0x290),0,0x100);
      _DAT_10059658 = 1;
    }
    return 1;
  }
  if (DAT_10059670 != (int *)0x0) {
    DAT_10059654 = FUN_10005640(local_6c,DAT_10059670);
    if (DAT_10059654 == 0) {
      DAT_10059650 = local_20 >> 5 & 1;
      pHVar3 = GetDC(DAT_100292a8);
      DAT_100580c4 = GetDeviceCaps(pHVar3,0xc);
      _DAT_100273cc = (undefined2)DAT_100580c4;
      ReleaseDC(DAT_100292a8,pHVar3);
      goto LAB_100061a7;
    }
    pcVar2 = FUN_10004740(DAT_10059654);
    FUN_1000c120(s_Failed_to_get_surface_descriptio_1002719c,(char)pcVar2);
  }
  if (DAT_100580dc != (int *)0x0) {
    (**(code **)(*DAT_100580dc + 8))(DAT_100580dc);
    DAT_100580dc = (int *)0x0;
  }
  if (DAT_10058e20 != (int *)0x0) {
    (**(code **)(*DAT_10058e20 + 8))(DAT_10058e20);
    DAT_10058e20 = (int *)0x0;
  }
  FUN_10002cd0();
  return 0;
}

/* 100062e0  FUN_100062e0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_100062e0(undefined4 param_1,undefined4 param_2,int param_3)

{
  uint uVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  char unaff_DI;
  undefined4 *puVar5;
  char cVar6;
  int *piVar7;
  undefined4 *puStack_7c;
  undefined4 local_6c [6];
  undefined4 uStack_54;
  uint uStack_14;
  int iStack_4;
  
  if (DAT_10059674 != (int *)0x0) {
    puStack_7c = (undefined4 *)0x100062f4;
    (**(code **)(*DAT_10059674 + 8))();
    DAT_10059674 = (int *)0x0;
  }
  iVar4 = param_3 * 0x13c;
  if ((*(int *)(&DAT_1005982c + iVar4) != 0) && (DAT_10059670 != (int *)0x0)) {
    puVar5 = local_6c;
    for (iVar3 = 0x1b; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar5 = 0;
      puVar5 = puVar5 + 1;
    }
    local_6c[3] = param_1;
    uVar1 = *(uint *)(&DAT_100597e8 + iVar4);
    iStack_4 = (-(uint)(*(int *)(&DAT_10059824 + iVar4) != 0) & 0x3800) + 0x20800;
    local_6c[0] = 0x6c;
    local_6c[1] = 0x47;
    local_6c[2] = param_2;
    if ((uVar1 & 0x100) == 0) {
      if ((uVar1 & 0x200) == 0) {
        if ((uVar1 & 0x400) == 0) {
          if ((uVar1 & 0x800) == 0) {
            puStack_7c = (undefined4 *)0x100064b4;
            FUN_1000c120(s_Unsupported_Z_buffer_depth_reque_100271e4,unaff_DI);
            return 0;
          }
          uStack_54 = 8;
        }
        else {
          uStack_54 = 0x10;
        }
      }
      else {
        uStack_54 = 0x18;
      }
    }
    else {
      uStack_54 = 0x20;
    }
    puStack_7c = &DAT_10059674;
    piVar7 = DAT_10059664;
    DAT_10059654 = (**(code **)(*DAT_10059664 + 0x18))(DAT_10059664,local_6c);
    cVar6 = (char)piVar7;
    if (DAT_10059654 == 0) {
      DAT_10059654 = (**(code **)(*DAT_10059670 + 0xc))(DAT_10059670,DAT_10059674);
      if (DAT_10059654 == 0) {
        DAT_10059654 = FUN_10005640(&puStack_7c,DAT_10059674);
        if (DAT_10059654 == 0) {
          _DAT_10059680 = uStack_14 >> 0xe & 1;
          if (*(int *)(&DAT_10059824 + iVar4) == 0) {
            return 1;
          }
          if (_DAT_10059680 != 0) {
            return 1;
          }
          FUN_1000c120(s_Could_not_fit_the_Z_buffer_in_vi_10027218,cVar6);
        }
        else {
          pcVar2 = FUN_10004740(DAT_10059654);
          FUN_1000c120(s_Failed_to_get_surface_descriptio_10027260,(char)pcVar2);
        }
      }
      else {
        pcVar2 = FUN_10004740(DAT_10059654);
        FUN_1000c120(s_AddAttachedBuffer_failed_for_Z_B_10027294,(char)pcVar2);
      }
    }
    else {
      pcVar2 = FUN_10004740(DAT_10059654);
      FUN_1000c120(s_CreateSurface_for_Z_buffer_faile_100272c0,(char)pcVar2);
    }
    if (DAT_10059674 != (int *)0x0) {
      (**(code **)(*DAT_10059674 + 8))(DAT_10059674);
      DAT_10059674 = (int *)0x0;
      return 1;
    }
  }
  return 1;
}

/* 100064d0  FUN_100064d0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_100064d0(HWND param_1)

{
  int iVar1;
  HWND pHVar2;
  char *pcVar3;
  undefined4 uVar4;
  
  _DAT_10059678 = 0;
  if (DAT_10059664 != (int *)0x0) {
    DAT_10058900 = 1;
    iVar1 = *DAT_10059664;
    uVar4 = 8;
    pHVar2 = GetParent(param_1);
    DAT_10059654 = (**(code **)(iVar1 + 0x50))(DAT_10059664,pHVar2,uVar4);
    DAT_10058900 = 0;
    if (DAT_10059654 != 0) {
      pcVar3 = FUN_10004740(DAT_10059654);
      FUN_1000c120(s_SetCooperativeLevel_to_normal_fa_100272e8,(char)pcVar3);
      return 0;
    }
  }
  return 1;
}

/* 10006540  FUN_10006540  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10006540(void)

{
  char *pcVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 local_6c [19];
  undefined4 uStack_20;
  
  puVar3 = local_6c;
  for (iVar2 = 0x1b; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar3 = 0;
    puVar3 = puVar3 + 1;
  }
  local_6c[0] = 0x6c;
  DAT_10059654 = (**(code **)(*DAT_10059664 + 0x30))(DAT_10059664,local_6c);
  if (DAT_10059654 == 0) {
    DAT_100596e8 = local_6c[1];
    _DAT_100596ec = local_6c[0];
    DAT_100596f0 = uStack_20;
    return 1;
  }
  pcVar1 = FUN_10004740(DAT_10059654);
  FUN_1000c120(s_Getting_the_current_display_mode_10027314,(char)pcVar1);
  return 0;
}

/* 100065c0  FUN_100065c0  (analyzer) */
undefined4 FUN_100065c0(void)

{
  char *pcVar1;
  int iVar2;
  undefined4 *puVar3;
  tagRECT local_e0;
  undefined4 local_d0 [25];
  undefined4 local_6c [2];
  int local_64;
  int local_60;
  
  if (DAT_10059670 != (int *)0x0) {
    DAT_10059654 = FUN_10005640(local_6c,DAT_10059670);
    if (DAT_10059654 != 0) {
      pcVar1 = FUN_10004740(DAT_10059654);
      FUN_1000c120(s_Failure_while_getting_the_surfac_10027368,(char)pcVar1);
      return 0;
    }
    puVar3 = local_d0;
    for (iVar2 = 0x19; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar3 = 0;
      puVar3 = puVar3 + 1;
    }
    local_d0[0] = 100;
    SetRect(&local_e0,0,0,local_60,local_64);
    DAT_10059654 = (**(code **)(*DAT_10059670 + 0x14))
                             (DAT_10059670,&local_e0,0,0,0x1000400,local_d0);
    if (DAT_10059654 != 0) {
      pcVar1 = FUN_10004740(DAT_10059654);
      FUN_1000c120(s_Clearing_the_front_buffer_failed_10027340,(char)pcVar1);
      return 0;
    }
  }
  return 1;
}

/* 100066a0  FUN_100066a0  (analyzer) */
undefined4 __cdecl FUN_100066a0(undefined4 param_1)

{
  switch(param_1) {
  case 1:
    return 0x4000;
  case 2:
    return 0x2000;
  default:
    return 0xffffff9c;
  case 4:
    return 0x1000;
  case 8:
    return 0x800;
  case 0x10:
    return 0x400;
  case 0x18:
    return 0x200;
  case 0x20:
    return 0x100;
  }
}

/* 10006730  FUN_10006730  (analyzer) */
uint FUN_10006730(void)

{
  uint uVar1;
  
  uVar1 = FUN_10006750();
  return uVar1 & 0xffff0000;
}

/* 10006740  FUN_10006740  (analyzer) */
undefined2 FUN_10006740(void)

{
  return 0;
}

/* 10006750  FUN_10006750  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint FUN_10006750(void)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  
  puVar3 = &DAT_10057fe0;
  for (iVar2 = 0x20; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar3 = FUN_10007340;
    puVar3 = puVar3 + 1;
  }
  DAT_10057fe0 = FUN_10006880;
  DAT_10057fe4 = FUN_10006990;
  _DAT_10057fe8 = FUN_10007030;
  _DAT_10058004 = FUN_100070a0;
  _DAT_10057ff8 = FUN_10007330;
  _DAT_10057fec = FUN_10007230;
  _DAT_10057ff4 = FUN_100072c0;
  _DAT_10057ff0 = FUN_100072a0;
  _DAT_1005800c = FUN_10007250;
  _DAT_10058008 = FUN_10007040;
  _DAT_1005801c = FUN_10007050;
  _DAT_10058020 = FUN_10007060;
  _DAT_10057ffc = FUN_10007070;
  _DAT_10058000 = FUN_10007080;
  _DAT_10058010 = FUN_10007160;
  _DAT_10058018 = FUN_100070b0;
  _DAT_1005802c = FUN_10007490;
  _DAT_10058034 = FUN_10007200;
  _DAT_1005803c = FUN_10007340;
  _DAT_10058040 = FUN_10007350;
  _DAT_10058044 = FUN_100073e0;
  _DAT_10058048 = FUN_10007410;
  FUN_10001190(&DAT_10057fe0,3);
  iVar2 = FUN_100075f0(s_Preferences_10027424,s_DirectDrawCursorFix_10027430,0);
  uVar1 = 0;
  if (iVar2 != 0) {
    uVar1 = DAT_100292b4 | 1;
    DAT_100292b4 = uVar1;
  }
  return uVar1 & 0xffff0000;
}

/* 10006880  FUN_10006880  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10006880(int param_1)

{
  int iVar1;
  HDC hdc;
  
  if (param_1 != 0) {
    iVar1 = *(int *)(param_1 + 0xc);
    DAT_100292a8 = *(HWND *)(iVar1 + 0x23);
    DAT_100292a4 = *(undefined4 *)(iVar1 + 0x12);
    DAT_10058068 = *(undefined4 *)(iVar1 + 0x16);
    DAT_100580bc = *(uint *)(iVar1 + 0xe) >> 1 & 1;
    DAT_100580b8 = **(undefined4 **)(DAT_1005b75c + 0x830);
    hdc = GetDC(DAT_100292a8);
    DAT_100580c0 = GetDeviceCaps(hdc,0xc);
    DAT_100580c4 = DAT_100580c0;
    ReleaseDC(DAT_100292a8,hdc);
    DAT_10029268 = LoadLibraryA(s_DDRAW_DLL_10027470);
    if (DAT_10029268 != (HMODULE)0x0) {
      DAT_10029270 = GetProcAddress(DAT_10029268,s_DirectDrawCreate_1002745c);
      _DAT_10029274 = GetProcAddress(DAT_10029268,s_DirectDrawEnumerateA_10027444);
      if ((DAT_10029270 == (FARPROC)0x0) || (_DAT_10029274 == (FARPROC)0x0)) {
        DAT_10029268 = (HMODULE)0x0;
        _DAT_10029274 = (FARPROC)0x0;
        DAT_10029270 = (FARPROC)0x0;
      }
    }
    DAT_100292a0 = FUN_10002dc0(1);
    if ((DAT_10029268 == (HMODULE)0x0) && (DAT_100292a0 == 0)) {
      _DAT_100273f8 = 1;
    }
  }
  return &DAT_100273f8;
}

/* 10006990  FUN_10006990  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 * __cdecl FUN_10006990(undefined2 *param_1)

{
  int *piVar1;
  char cVar2;
  undefined4 *puVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  undefined4 *puVar7;
  int *piVar8;
  int iVar9;
  int iVar10;
  char *pcVar11;
  tagRECT *ptVar12;
  undefined4 *puVar13;
  char *pcVar14;
  char *pcVar15;
  bool bVar16;
  tagRECT local_10;
  
  if (DAT_10058900 == 0) {
    GetWindowRect(DAT_100292a8,&local_10);
    DAT_100273c0 = (short)local_10.right - (short)local_10.left;
    DAT_100273c2 = (short)local_10.bottom - (short)local_10.top;
    _DAT_100273cc = (undefined2)DAT_100580c4;
    if ((0 < DAT_100273c0) && (0 < DAT_100273c2)) {
      if (DAT_10029260 == 0) {
        DAT_100273e4 = (int)*(char *)(*(int *)((int)param_1 + 0xd) + 6);
        DAT_10059660 = DAT_100292a8;
        _DAT_10027420 = DAT_100273e4;
        FUN_100054a0();
        iVar10 = DAT_100596d8 + -1;
        if (-1 < iVar10) {
          puVar3 = (undefined4 *)(&DAT_10059970 + iVar10 * 0x13c);
          piVar8 = (int *)(&DAT_10057fac + iVar10 * 4);
          iVar10 = DAT_100596d8;
          do {
            puVar7 = puVar3 + -0x9e;
            puVar13 = puVar3;
            for (iVar4 = 0x4f; iVar4 != 0; iVar4 = iVar4 + -1) {
              *puVar13 = *puVar7;
              puVar7 = puVar7 + 1;
              puVar13 = puVar13 + 1;
            }
            piVar1 = puVar3 + -0x53;
            puVar3 = puVar3 + -0x4f;
            iVar10 = iVar10 + -1;
            *piVar8 = (-(uint)(*piVar1 != 0) & 0x200) + 0x52;
            piVar8 = piVar8 + -1;
          } while (iVar10 != 0);
        }
        DAT_100596d8 = DAT_100596d8 + 2;
        DAT_100596f8 = DAT_100274b0;
        DAT_100596dc = DAT_100273e4;
        _DAT_10059824 = 0;
        _DAT_10059828 = 1;
        _DAT_1005982c = 1;
        _DAT_10059830 = 1;
        DAT_100596fc = DAT_100274b4;
        if (DAT_100292a0 == 0) {
          uVar5 = 0xffffffff;
          _DAT_10059830 = 0;
          pcVar11 = s__Not_available__1002749c;
          do {
            pcVar15 = pcVar11;
            if (uVar5 == 0) break;
            uVar5 = uVar5 - 1;
            pcVar15 = pcVar11 + 1;
            cVar2 = *pcVar11;
            pcVar11 = pcVar15;
          } while (cVar2 != '\0');
          uVar5 = ~uVar5;
          iVar10 = -1;
          pcVar11 = (char *)&DAT_100596f8;
          do {
            pcVar14 = pcVar11;
            if (iVar10 == 0) break;
            iVar10 = iVar10 + -1;
            pcVar14 = pcVar11 + 1;
            cVar2 = *pcVar11;
            pcVar11 = pcVar14;
          } while (cVar2 != '\0');
          pcVar11 = pcVar15 + -uVar5;
          pcVar15 = pcVar14 + -1;
          for (uVar6 = uVar5 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
            *(undefined4 *)pcVar15 = *(undefined4 *)pcVar11;
            pcVar11 = pcVar11 + 4;
            pcVar15 = pcVar15 + 4;
          }
          for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
            *pcVar15 = *pcVar11;
            pcVar11 = pcVar11 + 1;
            pcVar15 = pcVar15 + 1;
          }
        }
        DAT_10059834._0_1_ = s_DirectDraw_10027490[0];
        DAT_10059834._1_1_ = s_DirectDraw_10027490[1];
        DAT_10059834._2_1_ = s_DirectDraw_10027490[2];
        DAT_10059834._3_1_ = s_DirectDraw_10027490[3];
        DAT_1005983c = s_DirectDraw_10027490[8];
        DAT_1005983c_1 = s_DirectDraw_10027490[9];
        DAT_10059838 = s_DirectDraw_10027490[4];
        DAT_10059839 = s_DirectDraw_10027490[5];
        DAT_10059838_1._1_1_ = s_DirectDraw_10027490[6];
        DAT_10059838_1._2_1_ = s_DirectDraw_10027490[7];
        _DAT_10057fa4 = 0x49;
        _DAT_10059960 = 0;
        _DAT_10059964 = 1;
        _DAT_10059968 = 1;
        DAT_1005996c = 1;
        DAT_1005983e = s_DirectDraw_10027490[10];
        if (DAT_10029268 == 0) {
          uVar5 = 0xffffffff;
          DAT_1005996c = 0;
          pcVar11 = s__Not_available__1002749c;
          do {
            pcVar15 = pcVar11;
            if (uVar5 == 0) break;
            uVar5 = uVar5 - 1;
            pcVar15 = pcVar11 + 1;
            cVar2 = *pcVar11;
            pcVar11 = pcVar15;
          } while (cVar2 != '\0');
          uVar5 = ~uVar5;
          iVar10 = -1;
          pcVar11 = (char *)&DAT_10059834;
          do {
            pcVar14 = pcVar11;
            if (iVar10 == 0) break;
            iVar10 = iVar10 + -1;
            pcVar14 = pcVar11 + 1;
            cVar2 = *pcVar11;
            pcVar11 = pcVar14;
          } while (cVar2 != '\0');
          pcVar11 = pcVar15 + -uVar5;
          pcVar15 = pcVar14 + -1;
          for (uVar6 = uVar5 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
            *(undefined4 *)pcVar15 = *(undefined4 *)pcVar11;
            pcVar11 = pcVar11 + 4;
            pcVar15 = pcVar15 + 4;
          }
          for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
            *pcVar15 = *pcVar11;
            pcVar11 = pcVar11 + 1;
            pcVar15 = pcVar15 + 1;
          }
          if (DAT_100596d8 == 2) {
            DAT_100596d8 = 1;
          }
        }
        iVar10 = DAT_10057fc8;
        _DAT_1005a344 = 1;
        _DAT_1005a348 = 1;
        _DAT_1005a34c = 1;
        DAT_1005a214 = s_Auto_detect___10027480[0];
        DAT_1005a215 = s_Auto_detect___10027480[1];
        DAT_1005a214_1._1_1_ = s_Auto_detect___10027480[2];
        DAT_1005a214_1._2_1_ = s_Auto_detect___10027480[3];
        DAT_1005a220 = s_Auto_detect___10027480[0xc];
        DAT_1005a220_1 = s_Auto_detect___10027480[0xd];
        DAT_1005a218 = s_Auto_detect___10027480[4];
        DAT_1005a218_1._0_1_ = s_Auto_detect___10027480[5];
        DAT_1005a218_1._1_1_ = s_Auto_detect___10027480[6];
        DAT_1005a218_1._2_1_ = s_Auto_detect___10027480[7];
        DAT_1005a21c = s_Auto_detect___10027480[8];
        DAT_1005a21c_1._0_1_ = s_Auto_detect___10027480[9];
        DAT_1005a21c_1._1_1_ = s_Auto_detect___10027480[10];
        DAT_1005a21c_1._2_1_ = s_Auto_detect___10027480[0xb];
        uVar5 = 0xffffffff;
        _DAT_1005a340 = 0;
        _DAT_10057fa8 = 0x4a;
        _DAT_10058080 = &DAT_1005a214;
        pcVar11 = (char *)(&DAT_100596f8 + DAT_10057fc8 * 0x4f);
        do {
          pcVar15 = pcVar11;
          if (uVar5 == 0) break;
          uVar5 = uVar5 - 1;
          pcVar15 = pcVar11 + 1;
          cVar2 = *pcVar11;
          pcVar11 = pcVar15;
        } while (cVar2 != '\0');
        uVar5 = ~uVar5;
        iVar4 = -1;
        pcVar11 = &DAT_1005a214;
        do {
          pcVar14 = pcVar11;
          if (iVar4 == 0) break;
          iVar4 = iVar4 + -1;
          pcVar14 = pcVar11 + 1;
          cVar2 = *pcVar11;
          pcVar11 = pcVar14;
        } while (cVar2 != '\0');
        pcVar11 = pcVar15 + -uVar5;
        pcVar15 = pcVar14 + -1;
        for (uVar6 = uVar5 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
          *(undefined4 *)pcVar15 = *(undefined4 *)pcVar11;
          pcVar11 = pcVar11 + 4;
          pcVar15 = pcVar15 + 4;
        }
        for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
          *pcVar15 = *pcVar11;
          pcVar11 = pcVar11 + 1;
          pcVar15 = pcVar15 + 1;
        }
        uVar5 = 0xffffffff;
        pcVar11 = (char *)&DAT_1002747c;
        do {
          pcVar15 = pcVar11;
          if (uVar5 == 0) break;
          uVar5 = uVar5 - 1;
          pcVar15 = pcVar11 + 1;
          cVar2 = *pcVar11;
          pcVar11 = pcVar15;
        } while (cVar2 != '\0');
        uVar5 = ~uVar5;
        iVar4 = -1;
        pcVar11 = &DAT_1005a214;
        do {
          pcVar14 = pcVar11;
          if (iVar4 == 0) break;
          iVar4 = iVar4 + -1;
          pcVar14 = pcVar11 + 1;
          cVar2 = *pcVar11;
          pcVar11 = pcVar14;
        } while (cVar2 != '\0');
        pcVar11 = pcVar15 + -uVar5;
        pcVar15 = pcVar14 + -1;
        for (uVar6 = uVar5 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
          *(undefined4 *)pcVar15 = *(undefined4 *)pcVar11;
          pcVar11 = pcVar11 + 4;
          pcVar15 = pcVar15 + 4;
        }
        for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
          *pcVar15 = *pcVar11;
          pcVar11 = pcVar11 + 1;
          pcVar15 = pcVar15 + 1;
        }
        _DAT_10057fa0 = *(undefined4 *)(&DAT_10057fa4 + iVar10 * 4);
        if (0 < DAT_100596d8) {
          puVar7 = &DAT_10058084;
          puVar3 = &DAT_100596f8;
          iVar10 = DAT_100596d8;
          do {
            *puVar7 = puVar3;
            puVar3 = puVar3 + 0x4f;
            puVar7 = puVar7 + 1;
            iVar10 = iVar10 + -1;
          } while (iVar10 != 0);
        }
        FUN_10009570(DAT_100292a8,(int)DAT_100273c0,(int)DAT_100273c2);
        iVar10 = DAT_10029290;
        if (((DAT_100273e4 != 0) &&
            ((DAT_10029260 == 0 || (iVar10 = DAT_10059670, DAT_1005966c == 0)))) || (iVar10 == 0)) {
          if ((HWND)**(undefined4 **)(DAT_1005b75c + 0x7e0) != (HWND)0x0) {
            PostMessageA((HWND)**(undefined4 **)(DAT_1005b75c + 0x7e0),0x402,0,0);
            PostMessageA((HWND)**(undefined4 **)(DAT_1005b75c + 0x7e0),0x411,0,0);
          }
          FUN_10001150(0xffffffff);
        }
        if ((param_1[1] == 0) && (-1 < _DAT_10027420)) {
          *(char *)(*(int *)((int)param_1 + 0xd) + 6) = (char)DAT_100273e4;
        }
        DAT_100273d8 = (short)DAT_100596d8 + 1;
        DAT_100273da = *(char *)(*(int *)((int)param_1 + 0xd) + 6) + 1;
        if ((_DAT_100273e8 & 0x80) != 0) {
          FUN_10002510();
        }
      }
      else {
        if ((*(byte *)(param_1 + 1) & 1) != 0) {
          DAT_10057a84 = &DAT_10057580;
          DAT_100292c8 = 1;
          return &DAT_100273c0;
        }
        DAT_10057a84 = &DAT_10057180;
        if (DAT_100292c8 != 0) {
          DAT_100292c8 = 0;
          return &DAT_100273c0;
        }
        if ((param_1[1] & 2) != 0) {
          if ((_DAT_100273e8 & 8) != 0) {
            FUN_1000ce90((int)param_1);
            return &DAT_100273c0;
          }
          if ((_DAT_100273e8 & 0x20) != 0) {
            FUN_10002130((int)param_1);
            return &DAT_100273c0;
          }
          goto LAB_10006e07;
        }
        if (param_1[1] == 0) {
          iVar10 = (int)*(char *)(*(int *)((int)param_1 + 0xd) + 6);
          if (DAT_100273ec != iVar10) {
            DAT_100273ec = -1;
          }
          if ((iVar10 < 0) || (*(int *)(&DAT_10059830 + iVar10 * 0x13c) != 0)) {
            DAT_100273e4 = iVar10;
            _DAT_10027420 = iVar10;
          }
          else {
            *(undefined1 *)(*(int *)((int)param_1 + 0xd) + 6) = DAT_10027420;
          }
          DAT_100273da = *(char *)(*(int *)((int)param_1 + 0xd) + 6) + 1;
        }
        if (DAT_100273e4 < 0) {
          DAT_100273e4 = DAT_10057fc8;
        }
        if (DAT_100273e4 == DAT_1002741c) {
          iVar10 = 0x10;
          bVar16 = true;
          ptVar12 = &local_10;
          pcVar11 = &DAT_100292b8;
          do {
            if (iVar10 == 0) break;
            iVar10 = iVar10 + -1;
            bVar16 = (char)ptVar12->left == *pcVar11;
            ptVar12 = (tagRECT *)((int)&ptVar12->left + 1);
            pcVar11 = pcVar11 + 1;
          } while (bVar16);
          if (bVar16) goto LAB_10006e07;
        }
        _DAT_100292b8 = local_10.left;
        _DAT_100292bc = local_10.top;
        _DAT_100292c0 = local_10.right;
        _DAT_100292c4 = local_10.bottom;
        if (DAT_100273e4 == 0) {
          _DAT_100273e8 = 0xc;
        }
        else {
          _DAT_100273e8 = (-(uint)(DAT_100273e4 != 1) & 0x98) + 0x4c;
        }
        DAT_100596dc = DAT_100273e4;
        if ((*(byte *)(param_1 + 1) & 0x10) != 0) {
          DAT_100596a4 = 0;
          DAT_100596a0 = 0;
          ClientToScreen(DAT_100292a8,(LPPOINT)&DAT_100596a0);
          return &DAT_100273c0;
        }
        FUN_10009570(DAT_100292a8,(int)DAT_100273c0,(int)DAT_100273c2);
        GetWindowRect(DAT_100292a8,(LPRECT)&DAT_100292b8);
        if ((DAT_1002741c != DAT_100273e4) && (-1 < DAT_1002741c)) {
          FUN_10009ac0();
        }
        DAT_1002741c = (char)DAT_100273e4;
      }
      piVar8 = DAT_10029302;
      DAT_10058060 = *param_1;
      if (DAT_10029302 != (int *)0x0) {
        iVar10 = (int)DAT_100273c0;
        iVar9 = DAT_100580c4 + 7;
        iVar4 = (int)DAT_100273c2;
        DAT_10029302[1] = 0;
        *piVar8 = (iVar9 >> 3) * iVar10 * iVar4 + 10;
      }
      DAT_100580b0 = (int)DAT_100273c2;
      DAT_100580b4 = 0;
      DAT_100580ac = 0;
      DAT_100580a8 = (int)DAT_100273c0;
      return &DAT_100273c0;
    }
    DAT_100273c0 = 0x32;
    DAT_100273c2 = 0x32;
  }
LAB_10006e07:
  return &DAT_100273c0;
}

/* 10007030  FUN_10007030  (code operand) */
undefined4 FUN_10007030(void)

{
  FUN_10007690();
  return 0;
}

/* 10007040  FUN_10007040  (code operand) */
undefined4 __cdecl FUN_10007040(short *param_1)

{
  FUN_10007780(param_1);
  return 0;
}

/* 10007050  FUN_10007050  (code operand) */
undefined4 __cdecl FUN_10007050(short *param_1)

{
  MixPalettePatterns(param_1);
  return 0;
}

/* 10007060  FUN_10007060  (code operand) */
void __cdecl FUN_10007060(short *param_1)

{
  FUN_10007a80(param_1);
  return;
}

/* 10007070  FUN_10007070  (code operand) */
void __cdecl FUN_10007070(short *param_1)

{
  FUN_10007d00(param_1);
  return;
}

/* 10007080  FUN_10007080  (code operand) */
ushort * __cdecl FUN_10007080(ushort *param_1)

{
  FUN_10008380(param_1);
  return param_1;
}

/* 100070a0  FUN_100070a0  (code operand) */
undefined4 FUN_100070a0(void)

{
  FUN_10008620();
  return 0;
}

/* 100070b0  FUN_100070b0  (code operand) */
undefined4 __cdecl FUN_100070b0(int *param_1)

{
  if (param_1 != (int *)0x0) {
    DAT_10058064 = **(undefined4 **)(DAT_1005b75c + 0x840);
    DAT_100580b8 = **(undefined4 **)(DAT_1005b75c + 0x830);
    DAT_100292b0 = **(undefined4 **)(DAT_1005b75c + 0x694);
    if ((DAT_100273e8 & 4) != 0) {
      FUN_1001ba10(param_1);
    }
    DAT_100580ac = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 8);
    DAT_100580b4 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0xc);
    DAT_100580a8 = *(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 10) + 1;
    DAT_100580b0 = *(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0xe) + 1;
  }
  return 0;
}

/* 10007160  FUN_10007160  (code operand) */
undefined4 __cdecl FUN_10007160(int param_1)

{
  int iVar1;
  
  if ((param_1 != 0) && (DAT_10029260 != 0)) {
    if (((DAT_100273e8 & 0x40) != 0) && (iVar1 = FUN_10009980(), iVar1 == 0)) {
      return 0;
    }
    DAT_10058064 = **(undefined4 **)(DAT_1005b75c + 0x840);
    DAT_100580b8 = **(uint **)(DAT_1005b75c + 0x830);
    DAT_100292b0 = **(undefined4 **)(DAT_1005b75c + 0x694);
    if ((DAT_100273e8 & 4) != 0) {
      FUN_1000c170(DAT_100292b0,DAT_100580b8,param_1);
    }
    DAT_100580a8 = (int)DAT_100273c0;
    DAT_100580b0 = (int)DAT_100273c2;
    DAT_100580b4 = 0;
    DAT_100580ac = 0;
  }
  return 0;
}

/* 10007200  FUN_10007200  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __thiscall FUN_10007200(void *this,int *param_1)

{
  _DAT_100292dc = 0;
  _DAT_100292de = 0;
  if ((DAT_100273e8 & 4) != 0) {
    PickDisplayFace(this,param_1);
  }
  return &DAT_100292dc;
}

/* 10007230  FUN_10007230  (code operand) */
short * __cdecl FUN_10007230(short *param_1)

{
  if ((DAT_100273e8 & 0x28) != 0) {
    FUN_10008950(param_1);
  }
  return param_1;
}

/* 10007250  FUN_10007250  (code operand) */
undefined4 __cdecl
FUN_10007250(uint param_1,short *param_2,float *param_3,undefined4 *param_4,float param_5,
            float param_6,float *param_7,undefined4 param_8,undefined4 param_9,float param_10,
            undefined4 param_11,undefined4 param_12,undefined4 param_13,undefined4 param_14)

{
  float *unaff_retaddr;
  
  DAT_10058064 = **(undefined4 **)(DAT_1005b75c + 0x840);
  DAT_100580b8 = **(undefined4 **)(DAT_1005b75c + 0x830);
  if ((DAT_100273e8 & 8) != 0) {
    FUN_1000d200(param_1);
    return 0;
  }
  if ((DAT_100273e8 & 0x20) != 0) {
    FUN_100015f0(param_1,unaff_retaddr,(undefined4 *)param_1,param_2,param_3,param_4,param_5,param_6
                 ,param_7,param_8,param_9,param_10,param_11,param_12,param_13,param_14);
  }
  return 0;
}

/* 100072a0  FUN_100072a0  (code operand) */
undefined4 __cdecl FUN_100072a0(undefined2 *param_1)

{
  if ((DAT_100273e8 & 0x28) != 0) {
    FUN_100089f0(param_1);
  }
  return 0;
}

/* 100072c0  FUN_100072c0  (code operand) */
void __cdecl FUN_100072c0(short *param_1)

{
  void *local_14;
  undefined *puStack_10;
  undefined *puStack_c;
  undefined4 local_8;
  
  puStack_c = &DAT_10024298;
  puStack_10 = &DAT_10023274;
  local_14 = ExceptionList;
  local_8 = 0;
  ExceptionList = &local_14;
  FUN_10008a60(param_1);
  ExceptionList = local_14;
  return;
}

/* 10007330  FUN_10007330  (code operand) */
void __cdecl FUN_10007330(undefined4 *param_1)

{
  FUN_10009240(param_1);
  return;
}

/* 10007340  FUN_10007340  (code operand) */
undefined4 __cdecl FUN_10007340(undefined4 param_1)

{
  return param_1;
}

/* 10007350  FUN_10007350  (code operand) */
int * FUN_10007350(void)

{
  int *piVar1;
  undefined4 local_4;
  
  piVar1 = (int *)0x0;
  local_4 = 0;
  if (DAT_100273e4 == 0) {
    return DAT_10029290;
  }
  if (DAT_10059670 != (int *)0x0) {
    if (DAT_1002890c != 0) {
      if (DAT_10028908 == 0) {
        (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
        DAT_10028908 = 1;
      }
      FUN_10002080();
    }
    if (DAT_10028908 != 0) {
      (**(code **)(*DAT_100596cc + 0x50))(DAT_100596cc);
      DAT_10028908 = 0;
    }
    piVar1 = DAT_10059670;
    (**(code **)(*DAT_10059670 + 0x44))(DAT_10059670,&local_4);
  }
  return piVar1;
}

/* 100073e0  FUN_100073e0  (code operand) */
undefined4 __cdecl FUN_100073e0(undefined4 param_1)

{
  if ((DAT_100273e4 != 0) && (DAT_10059670 != (int *)0x0)) {
    (**(code **)(*DAT_10059670 + 0x68))(DAT_10059670,param_1);
  }
  return param_1;
}

/* 10007410  FUN_10007410  (code operand) */
undefined2 * __cdecl FUN_10007410(short *param_1)

{
  short sVar1;
  int iVar2;
  undefined2 local_14;
  undefined2 local_12;
  undefined1 local_10;
  int local_7;
  
  sVar1 = *param_1;
  if (((-1 < sVar1) && (sVar1 < DAT_100273d8)) && (sVar1 != DAT_100273da)) {
    iVar2 = *(int *)(*(int *)(DAT_1005b75c + 0x5d4) + 0xc0 + **(short **)(DAT_1005b75c + 0x5b4) * 4)
    ;
    local_7 = iVar2 + 5;
    *(char *)(iVar2 + 0xb) = (char)*param_1 + -1;
    local_10 = 0;
    local_12 = 0;
    local_14 = DAT_10058060;
    FUN_10006990(&local_14);
  }
  return &DAT_100273c0;
}

/* 10007490  FUN_10007490  (code operand) */
undefined4 __cdecl FUN_10007490(int *param_1)

{
  undefined1 uVar1;
  HDC hdc;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  
  if ((((*param_1 != DAT_100292a8) && (DAT_10059650 != 0)) && (DAT_100580bc != 0)) &&
     ((**(int **)(DAT_1005b75c + 0x290) != 0 && (DAT_100580c0 == 8)))) {
    hdc = GetDC((HWND)0x0);
    GetSystemPaletteEntries(hdc,0,0x100,(LPPALETTEENTRY)&DAT_10058920);
    ReleaseDC((HWND)0x0,hdc);
    iVar2 = 0;
    puVar4 = &DAT_10058920;
    puVar5 = &DAT_10059240;
    for (iVar3 = 0x100; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar5 = *puVar4;
      puVar4 = puVar4 + 1;
      puVar5 = puVar5 + 1;
    }
    do {
      (&DAT_10058e42)[iVar2] = *(undefined1 *)((int)&DAT_10058920 + iVar2);
      (&DAT_100580e2)[iVar2] = *(undefined1 *)((int)&DAT_10058920 + iVar2);
      uVar1 = *(undefined1 *)((int)&DAT_10058920 + iVar2 + 1);
      (&DAT_10058e41)[iVar2] = uVar1;
      (&DAT_100580e1)[iVar2] = uVar1;
      uVar1 = *(undefined1 *)((int)&DAT_10058920 + iVar2 + 2);
      (&DAT_10058e40)[iVar2] = uVar1;
      (&DAT_100580e0)[iVar2] = uVar1;
      (&DAT_10058e43)[iVar2] = 0;
      (&DAT_100580e3)[iVar2] = 0;
      iVar2 = iVar2 + 4;
    } while (iVar2 < 0x400);
    FUN_1000ba00(**(int **)(DAT_1005b75c + 0x290),0x10058920,0x10057ea0,0,0x100);
    DAT_10056308 = 7;
    puVar4 = &DAT_10057ea0;
    puVar5 = &DAT_10057da0;
    for (iVar2 = 0x40; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar5 = *puVar4;
      puVar4 = puVar4 + 1;
      puVar5 = puVar5 + 1;
    }
    FUN_10009c60(0,0x100,(byte *)**(undefined4 **)(DAT_1005b75c + 0x290),8);
    FUN_1000ba00(0x10057aa0,0x10058920,(int)PTR_DAT_100274ec,0,0x100);
  }
  return 0;
}

/* 100075f0  FUN_100075f0  (analyzer) */
undefined4 __cdecl FUN_100075f0(undefined4 param_1,LPCSTR param_2,undefined4 param_3)

{
  LSTATUS LVar1;
  HKEY local_110;
  undefined4 local_10c;
  DWORD local_108;
  DWORD local_104;
  char local_100 [256];
  
  sprintf(local_100,s__s__s_100274b8,s_Software_Superscape_Superscape_G_100274c0,param_1);
  LVar1 = RegOpenKeyExA((HKEY)0x80000001,local_100,0,1,&local_110);
  if (LVar1 == 0) {
    local_108 = 4;
    LVar1 = RegQueryValueExA(local_110,param_2,(LPDWORD)0x0,&local_104,(LPBYTE)&local_10c,&local_108
                            );
    RegCloseKey(local_110);
    if (LVar1 == 0) {
      return local_10c;
    }
  }
  return param_3;
}

/* 10007690  FUN_10007690  (analyzer) */
undefined4 FUN_10007690(void)

{
  FUN_10002a30();
  if (DAT_10029310 != 0) {
    FUN_10002aa0();
    free((void *)DAT_10029310);
  }
  if (DAT_10029314 != 0) {
    FUN_10002bc0();
    free((void *)DAT_10029314);
  }
  if (DAT_10029520 != 0) {
    free((void *)DAT_10029520);
  }
  if (DAT_10029524 != 0) {
    free((void *)DAT_10029524);
  }
  if (DAT_10029528 != 0) {
    free((void *)DAT_10029528);
  }
  if (DAT_10029530 != 0) {
    free((void *)DAT_10029530);
  }
  if (DAT_10029534 != 0) {
    free((void *)DAT_10029534);
  }
  if (DAT_1002953c != 0) {
    free((void *)DAT_1002953c);
  }
  if (DAT_10029548 != 0) {
    free((void *)DAT_10029548);
  }
  if (DAT_1002956c != 0) {
    free((void *)DAT_1002956c);
  }
  if (DAT_10029318 != 0) {
    free((void *)DAT_10029318);
  }
  if (DAT_100292f4 != 0) {
    free((void *)DAT_100292f4);
  }
  if (DAT_100292f8 != 0) {
    free((void *)DAT_100292f8);
  }
  FUN_10004610();
  return 0;
}

/* 10007780  FUN_10007780  (analyzer) */
undefined4 __cdecl FUN_10007780(short *param_1)

{
  int *piVar1;
  undefined *puVar2;
  undefined1 *puVar3;
  int iVar4;
  int *piVar5;
  byte *pbVar6;
  short sStack_8;
  short sStack_6;
  int iStack_4;
  
  if (param_1 == (short *)0x0) {
    return 0;
  }
  puVar3 = *(undefined1 **)(param_1 + 2);
  iVar4 = (int)*param_1;
  puVar2 = &DAT_10057580 + iVar4 * 4;
  if (iVar4 < param_1[1] + iVar4) {
    do {
      *puVar2 = *puVar3;
      puVar2[1] = puVar3[1];
      puVar2[2] = puVar3[2];
      puVar3 = puVar3 + 3;
      puVar2[3] = 0;
      puVar2 = puVar2 + 4;
      iVar4 = iVar4 + 1;
    } while (iVar4 < (int)*param_1 + (int)param_1[1]);
  }
  DAT_10025038 = 1;
  DAT_10025034 = 1;
  FUN_10002bc0();
  FUN_10002aa0();
  if ((DAT_100273e8 & 0x80) != 0) {
    piVar5 = &DAT_1005ae64;
    do {
      piVar1 = (int *)*piVar5;
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 8))(piVar1);
        *piVar5 = 0;
      }
      piVar5[-1] = 0;
      piVar5 = piVar5 + 2;
    } while ((int)piVar5 < 0x1005b674);
  }
  if (DAT_10059650 == 0) {
    iVar4 = (int)*param_1;
    pbVar6 = *(byte **)(param_1 + 2);
    if (iVar4 < param_1[1] + iVar4) {
      do {
        *(char *)((int)&DAT_10057ea0 + iVar4) = (char)iVar4;
        *(byte *)((int)&DAT_10057da0 + iVar4) =
             ((*pbVar6 / 0x33) * '\x06' + pbVar6[1] / 0x33) * '\x06' + pbVar6[2] / 0x33 + '\n';
        iVar4 = iVar4 + 1;
        pbVar6 = pbVar6 + 3;
      } while (iVar4 < (int)*param_1 + (int)param_1[1]);
    }
    DAT_10056308 = 7;
    FUN_10009c60((int)*param_1,(int)param_1[1],*(byte **)(param_1 + 2),8);
  }
  else {
    FUN_1000bd30(**(int **)(DAT_1005b75c + 0x290),(int)*param_1,(int)param_1[1]);
  }
  DAT_1005634c = 7;
  FUN_10009c60((int)*param_1,(int)param_1[1],*(byte **)(param_1 + 2),0x10);
  sStack_8 = *param_1;
  sStack_6 = param_1[1];
  iStack_4 = **(int **)(DAT_1005b75c + 0x294) + sStack_8 * 8;
  MixPalettePatterns(&sStack_8);
  return 0;
}

/* 10007980  MixPalettePatterns  (inferred) */
undefined4 __cdecl MixPalettePatterns(short *param_1)

{
  byte *pbVar1;
  byte *pbVar2;
  undefined *puVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint local_10;
  int local_c;
  int local_8;
  
  local_8 = 0;
  pbVar2 = *(byte **)(param_1 + 2);
  puVar3 = &DAT_10057180 + *param_1 * 4;
  if (0 < param_1[1]) {
    do {
      uVar5 = 0;
      uVar4 = 0;
      local_10 = 0;
      uVar6 = 0;
      local_c = 4;
      do {
        pbVar1 = pbVar2;
        pbVar2 = (byte *)(**(int **)(DAT_1005b75c + 0x290) + (uint)*pbVar1 * 3);
        uVar5 = uVar5 + *pbVar2;
        uVar4 = uVar4 + pbVar2[2];
        uVar6 = uVar6 + pbVar2[1];
        local_10 = local_10 + pbVar1[4];
        local_c = local_c + -1;
        pbVar2 = pbVar1 + 1;
      } while (local_c != 0);
      pbVar2 = pbVar1 + 5;
      *puVar3 = (char)(uVar5 >> 2);
      puVar3[1] = (char)(uVar6 >> 2);
      puVar3[2] = (char)(uVar4 >> 2);
      puVar3[3] = (char)(local_10 >> 2);
      puVar3 = puVar3 + 4;
      local_8 = local_8 + 1;
    } while (local_8 < param_1[1]);
  }
  if ((((**(char **)(DAT_1005b75c + 0x424) == '`') && (param_1[1] == 1)) && (*param_1 == 5)) &&
     ((pbVar2[-8] == 1 && (pbVar2[-7] == 7)))) {
    puVar3[-1] = 0x80;
  }
  return 0;
}

/* 10007a80  FUN_10007a80  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 * __cdecl FUN_10007a80(short *param_1)

{
  ushort *puVar1;
  char cVar2;
  ushort uVar3;
  int *piVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  ushort *puVar8;
  char *pcVar9;
  undefined4 *puVar10;
  int iVar11;
  int iStack_c;
  undefined2 *puStack_8;
  undefined4 *puStack_4;
  
  if ((*(byte *)(param_1 + 3) & 1) == 0) {
    FUN_10002bc0();
    DAT_100292f0 = (int)*param_1;
    DAT_10029314 = realloc(DAT_10029314,DAT_100292f0 * 0x38);
    puVar10 = DAT_10029314;
    for (uVar5 = (uint)(DAT_100292f0 * 0x38) >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
      *puVar10 = 0;
      puVar10 = puVar10 + 1;
    }
    for (iVar6 = 0; iVar6 != 0; iVar6 = iVar6 + -1) {
      *(undefined1 *)puVar10 = 0;
      puVar10 = (undefined4 *)((int)puVar10 + 1);
    }
    DAT_100292f8 = (*DAT_10058068)(DAT_10029302,(int)*param_1 << 3);
    puStack_4 = DAT_10029314;
    puStack_8 = &DAT_10029300;
    iStack_c = DAT_100292f8;
  }
  else {
    FUN_10002aa0();
    DAT_100292ec = (int)*param_1;
    DAT_10029310 = realloc(DAT_10029310,DAT_100292ec * 0x38);
    puVar10 = DAT_10029310;
    for (uVar5 = (uint)(DAT_100292ec * 0x38) >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
      *puVar10 = 0;
      puVar10 = puVar10 + 1;
    }
    for (iVar6 = 0; iVar6 != 0; iVar6 = iVar6 + -1) {
      *(undefined1 *)puVar10 = 0;
      puVar10 = (undefined4 *)((int)puVar10 + 1);
    }
    DAT_100292f4 = (*DAT_10058068)(DAT_1002930a,DAT_100292ec * 8);
    puStack_4 = DAT_10029310;
    puStack_8 = &DAT_10029308;
    iStack_c = DAT_100292f4;
  }
  iVar6 = 0;
  *puStack_8 = 0;
  *(int *)(puStack_8 + 1) = iStack_c;
  if (0 < *param_1) {
    do {
      iVar7 = iVar6 * 8;
      uVar3 = *(ushort *)(iVar7 + *(int *)(param_1 + 1));
      puVar8 = (ushort *)(iVar7 + *(int *)(param_1 + 1));
      iVar11 = (puVar8[1] & 0x3fff) * (uVar3 & 0x3fff);
      if (iVar11 == 0) {
        *(undefined4 *)(iStack_c + iVar7) = 0;
        *(undefined4 *)(iStack_c + 4 + iVar7) = 0;
      }
      else {
        if ((uVar3 & 0x8000) == 0) {
          *(int *)(iStack_c + iVar7) = (DAT_100580c4 + 7 >> 3) * iVar11 + 10;
          if (((*(byte *)(param_1 + 3) & 1) == 0) && (iVar6 == 0x18)) {
            _DAT_1005b718 = (DAT_100580c4 + 7 >> 3) * iVar11 + 10;
            DAT_10029318 = malloc(_DAT_1005b718);
          }
        }
        else {
          *(undefined4 *)(iStack_c + iVar7) = 0;
        }
        *(undefined4 *)(iStack_c + 4 + iVar7) = *(undefined4 *)(puVar8 + 2);
      }
      iVar7 = 0;
      puVar1 = (ushort *)(puStack_4 + iVar6 * 0xe);
      *(undefined4 *)(puVar1 + 4) = *(undefined4 *)(puVar8 + 2);
      *puVar1 = *puVar8 & 0x3fff;
      puVar1[1] = puVar8[1] & 0x3fff;
      pcVar9 = *(char **)(puVar8 + 2);
      if (iVar11 != 0) {
        do {
          cVar2 = *pcVar9;
          pcVar9 = pcVar9 + 1;
          if (cVar2 == '\0') {
            *(uint *)(puVar1 + 0x1a) = *(uint *)(puVar1 + 0x1a) | 1;
            break;
          }
          iVar7 = iVar7 + 1;
        } while (iVar7 < iVar11);
      }
      iVar6 = iVar6 + 1;
    } while (iVar6 < *param_1);
  }
  piVar4 = DAT_10029302;
  if (DAT_10029302 != (int *)0x0) {
    iVar7 = (int)DAT_100273c0;
    iVar6 = DAT_100580c4 + 7;
    iVar11 = (int)DAT_100273c2;
    DAT_10029302[1] = 0;
    *piVar4 = (iVar6 >> 3) * iVar7 * iVar11 + 10;
  }
  return puStack_8;
}

/* 10007d00  FUN_10007d00  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ushort * __cdecl FUN_10007d00(short *param_1)

{
  ushort *puVar1;
  byte *pbVar2;
  bool bVar3;
  ushort uVar4;
  int iVar5;
  undefined4 *puVar6;
  short sVar7;
  int iVar8;
  int iVar9;
  uint uVar10;
  int iVar11;
  ushort *puVar12;
  byte *pbVar13;
  int iVar14;
  int iVar15;
  uint uVar16;
  short sVar17;
  ushort uVar18;
  byte *unaff_ESI;
  short *psVar19;
  undefined4 *puVar20;
  ushort uVar21;
  byte *unaff_EDI;
  short *psVar22;
  undefined2 uVar24;
  ushort *puVar23;
  int local_c4;
  int *local_c0;
  int iStack_bc;
  byte *local_b8;
  byte *local_b4;
  tagPOINT tStack_9c;
  int iStack_94;
  int iStack_90;
  int local_8c;
  int iStack_88;
  int iStack_84;
  int iStack_80;
  int iStack_7c;
  int iStack_78;
  int iStack_74;
  int iStack_70;
  byte local_6c [8];
  int local_64;
  int local_60;
  int iStack_5c;
  int iStack_48;
  uint local_2c;
  uint local_28;
  undefined4 local_4;
  
  pbVar13 = (byte *)0x0;
  puVar1 = *(ushort **)(param_1 + 7);
  pbVar2 = *(byte **)(param_1 + 9);
  uVar4 = param_1[6];
  local_b8 = (byte *)0x0;
  if ((DAT_100273e4 == 0) && ((uVar4 & 1) != 0)) {
    uVar4 = uVar4 & 0xfffe | 2;
  }
  if (pbVar2 == *(byte **)(DAT_100292f8 + 0xc4)) {
    psVar19 = param_1;
    psVar22 = (short *)&DAT_1005b740;
    for (iVar8 = 5; iVar8 != 0; iVar8 = iVar8 + -1) {
      *(undefined4 *)psVar22 = *(undefined4 *)psVar19;
      psVar19 = psVar19 + 2;
      psVar22 = psVar22 + 2;
    }
    unaff_EDI = (byte *)(psVar22 + 1);
    unaff_ESI = (byte *)(psVar19 + 1);
    *psVar22 = *psVar19;
  }
  uVar24 = (undefined2)((uint)unaff_EDI >> 0x10);
  if (((uVar4 & 3) == 0) || (DAT_10029564 == 0)) {
LAB_10008333:
    if (puVar1 != (ushort *)0x0) {
      puVar1[4] = 0;
      puVar1[3] = 0;
      puVar1[2] = 0;
      puVar1[1] = 0;
      *puVar1 = 0;
    }
    return puVar1;
  }
  if (pbVar2 != (byte *)0x0) {
    iVar8 = 0;
    if (0 < DAT_100292ec) {
      puVar6 = (undefined4 *)(DAT_10029310 + 8);
      do {
        unaff_EDI = pbVar2;
        if ((byte *)*puVar6 == pbVar2) {
          pbVar13 = (byte *)0x1;
          local_b8 = (byte *)0x1;
          local_b4 = (byte *)(DAT_10029310 + iVar8 * 0x38);
          goto LAB_10007dab;
        }
        iVar8 = iVar8 + 1;
        puVar6 = puVar6 + 0xe;
      } while (iVar8 < DAT_100292ec);
    }
LAB_10007dab:
    iVar8 = 0;
    if (0 < DAT_100292f0) {
      pbVar13 = DAT_10029314 + 8;
      do {
        unaff_EDI = DAT_10029314;
        if (*(byte **)pbVar13 == pbVar2) {
          pbVar13 = (byte *)0x1;
          local_b4 = DAT_10029314 + iVar8 * 0x38;
          goto LAB_10007de9;
        }
        iVar8 = iVar8 + 1;
        pbVar13 = pbVar13 + 0x38;
      } while (iVar8 < DAT_100292f0);
      pbVar13 = local_b8;
    }
LAB_10007de9:
    if (pbVar13 == (byte *)0x0) goto LAB_10008333;
    if (((DAT_100273e8 & 0x40) == 0) || (pbVar13 = local_b4 + 0x10, *(int *)(local_b4 + 0x10) != 0))
    {
      bVar3 = false;
    }
    else {
      unaff_EDI = local_6c;
      for (iVar8 = 0x1b; iVar8 != 0; iVar8 = iVar8 + -1) {
        unaff_EDI[0] = 0;
        unaff_EDI[1] = 0;
        unaff_EDI[2] = 0;
        unaff_EDI[3] = 0;
        unaff_EDI = unaff_EDI + 4;
      }
      local_6c[0] = 0x6c;
      local_6c[1] = 0;
      local_6c[2] = 0;
      local_6c[3] = 0;
      local_4 = 0x800;
      local_64 = (int)*(short *)(local_b4 + 2);
      local_60 = (int)*(short *)local_b4;
      if ((local_b4[0x34] & 1) == 0) {
        local_6c[4] = 7;
        local_6c[5] = 0;
        local_6c[6] = 0;
        local_6c[7] = 0;
      }
      else {
        local_2c = FUN_10003c30((int)*(short *)local_b4 * (int)*(short *)(local_b4 + 2),
                                *(byte **)(local_b4 + 8));
        local_6c[4] = 7;
        local_6c[5] = 0;
        local_6c[6] = 1;
        local_6c[7] = 0;
        local_2c = local_2c & 0xff;
        local_28 = local_2c;
      }
      iVar8 = (**(code **)(*DAT_10059664 + 0x18))(DAT_10059664,local_6c,pbVar13,0);
      if (iVar8 != 0) goto LAB_10008333;
      bVar3 = true;
    }
    if (((DAT_100273e8 & 0x40) != 0) && ((**(char **)(DAT_1005b75c + 0x424) == '`' || (bVar3)))) {
      unaff_EDI = local_6c;
      for (iVar8 = 0x1b; iVar8 != 0; iVar8 = iVar8 + -1) {
        unaff_EDI[0] = 0;
        unaff_EDI[1] = 0;
        unaff_EDI[2] = 0;
        unaff_EDI[3] = 0;
        unaff_EDI = unaff_EDI + 4;
      }
      local_6c[0] = 0x6c;
      local_6c[1] = 0;
      local_6c[2] = 0;
      local_6c[3] = 0;
      iVar8 = (**(code **)(**(int **)(local_b4 + 0x10) + 0x58))(*(int **)(local_b4 + 0x10),local_6c)
      ;
      if (iVar8 != 0) goto LAB_10008333;
      FUN_10003380(local_6c,*(int **)(local_b4 + 0x10));
    }
    uVar24 = (undefined2)((uint)unaff_EDI >> 0x10);
    unaff_ESI = local_b4;
  }
  if ((puVar1 != (ushort *)0x0) || (pbVar2 != (byte *)0x0)) {
    iVar5 = CONCAT22(uVar24,*param_1 - param_1[4]);
    sVar17 = param_1[1] - param_1[5];
    iVar14 = CONCAT22((short)((uint)unaff_ESI >> 0x10),sVar17);
    local_c0 = (int *)CONCAT22((short)((uint)pbVar13 >> 0x10),param_1[2]);
    local_c4._0_2_ = param_1[3];
    iVar8 = 0;
    local_8c = 0;
    iStack_84 = 0;
    if (DAT_1002931c == 0) {
      iVar9 = 0;
      iStack_bc._0_2_ = (short)((uint)_DAT_100273c0 >> 0x10);
      iVar11 = _DAT_100273c0;
    }
    else {
      iStack_bc._0_2_ = (short)DAT_100580b0;
      iVar8 = DAT_100580ac;
      iVar9 = DAT_100580b4;
      iVar11 = DAT_100580a8;
    }
    if ((short)(*param_1 - param_1[4]) < (short)iVar8) {
      iStack_84 = iVar8 - iVar5;
      local_c0 = (int *)((int)local_c0 + (iVar5 - iVar8));
      iVar5 = iVar8;
    }
    uVar21 = (ushort)iVar5;
    iVar15 = (int)(short)uVar21;
    if ((int)(short)iVar11 < (short)local_c0 + iVar15) {
      local_c0 = (int *)(iVar11 - iVar5);
    }
    sVar7 = (short)iVar9;
    if (sVar17 < sVar7) {
      local_8c = iVar9 - iVar14;
      local_c4._0_2_ = (ushort)local_c4 + (sVar17 - sVar7);
      iVar14 = iVar9;
    }
    uVar18 = (ushort)iVar14;
    iVar14 = (int)(short)uVar18;
    if ((int)(short)iStack_bc < (short)(ushort)local_c4 + iVar14) {
      local_c4._0_2_ = (short)iStack_bc - uVar18;
    }
    iStack_88 = (int)(short)(ushort)local_c0;
    if ((((iStack_88 + iVar15 <= (int)(short)iVar8) || ((short)iVar11 <= (short)uVar21)) ||
        (iVar8 = (int)(short)(ushort)local_c4, iVar8 + iVar14 <= (int)sVar7)) ||
       ((short)iStack_bc <= (short)uVar18)) goto LAB_10008333;
    iStack_80 = DAT_10028908;
    if (DAT_1002890c != 0) {
      if (DAT_10028908 == 0) {
        iVar5 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
        if (iVar5 != 0) goto LAB_10008333;
        DAT_10028908 = 1;
      }
      FUN_10002080();
    }
    if (DAT_10028908 != 0) {
      iVar5 = (**(code **)(*DAT_100596cc + 0x50))(DAT_100596cc);
      if (iVar5 != 0) goto LAB_10008333;
      DAT_10028908 = 0;
    }
    if (puVar1 != (ushort *)0x0) {
      tStack_9c.x = iVar15;
      tStack_9c.y = iVar14;
      if ((uVar4 & 2) == 0) {
        ClientToScreen(DAT_100292a8,&tStack_9c);
      }
      *puVar1 = uVar4;
      puVar1[1] = uVar21;
      puVar1[2] = uVar18;
      puVar1[3] = (ushort)local_c0;
      puVar1[4] = (ushort)local_c4;
      if ((DAT_100273e8 & 0x40) == 0) {
        iVar5 = DAT_100580c4 >> 3;
        iStack_bc = DAT_100562ec;
        puVar6 = (undefined4 *)(DAT_100562ec * tStack_9c.y + DAT_10029564 + tStack_9c.x * iVar5);
      }
      else {
        pbVar13 = local_6c;
        for (iVar5 = 0x1b; iVar5 != 0; iVar5 = iVar5 + -1) {
          pbVar13[0] = 0;
          pbVar13[1] = 0;
          pbVar13[2] = 0;
          pbVar13[3] = 0;
          pbVar13 = pbVar13 + 4;
        }
        local_6c[0] = 0x6c;
        local_6c[1] = 0;
        local_6c[2] = 0;
        local_6c[3] = 0;
        local_c0 = DAT_10059670;
        if ((uVar4 & 2) == 0) {
          local_c0 = DAT_1005966c;
        }
        iVar5 = (**(code **)(*local_c0 + 100))(local_c0,0,local_6c,0,0);
        if (iVar5 != 0) goto LAB_10008333;
        iVar5 = DAT_100580c4 >> 3;
        iStack_bc = iStack_5c;
        puVar6 = (undefined4 *)(tStack_9c.y * iStack_5c + iStack_48 + tStack_9c.x * iVar5);
      }
      uVar16 = iVar5 * iStack_88;
      puVar12 = puVar1 + 5;
      if (0 < iVar8) {
        local_c4 = iVar8;
        do {
          puVar20 = puVar6;
          puVar23 = puVar12;
          for (uVar10 = uVar16 >> 2; uVar10 != 0; uVar10 = uVar10 - 1) {
            *(undefined4 *)puVar23 = *puVar20;
            puVar20 = puVar20 + 1;
            puVar23 = puVar23 + 2;
          }
          puVar12 = (ushort *)((int)puVar12 + uVar16);
          for (uVar10 = uVar16 & 3; uVar10 != 0; uVar10 = uVar10 - 1) {
            *(undefined1 *)puVar23 = *(undefined1 *)puVar20;
            puVar20 = (undefined4 *)((int)puVar20 + 1);
            puVar23 = (ushort *)((int)puVar23 + 1);
          }
          puVar6 = (undefined4 *)((int)puVar6 + iStack_bc);
          local_c4 = local_c4 + -1;
        } while (local_c4 != 0);
      }
      if (((DAT_100273e8 & 0x40) != 0) &&
         (iVar5 = (**(code **)(*local_c0 + 0x80))(local_c0,0), iVar5 != 0)) goto LAB_10008333;
    }
    iVar5 = iStack_88;
    if (pbVar2 != (byte *)0x0) {
      iStack_7c = (int)(short)iStack_84;
      iStack_78 = (int)(short)local_8c;
      iStack_74 = iStack_7c + iStack_88;
      iStack_70 = iStack_78 + iVar8;
      if ((uVar4 & 2) != 0) {
        if ((DAT_100273e8 & 8) == 0) {
          (**(code **)(*DAT_10059670 + 0x1c))
                    (DAT_10059670,iVar15,iVar14,*(undefined4 *)(local_b4 + 0x10),&iStack_7c,
                     *(uint *)(local_b4 + 0x34) & 1);
        }
        else {
          FUN_1000bb20(iVar15,iVar14,&iStack_7c,*(int *)(local_b4 + 8),(int)*(short *)local_b4);
        }
      }
      if ((uVar4 & 1) != 0) {
        tStack_9c.y = 0;
        tStack_9c.x = 0;
        ClientToScreen(DAT_100292a8,&tStack_9c);
        tStack_9c.x = tStack_9c.x + iVar15;
        tStack_9c.y = tStack_9c.y + iVar14;
        iStack_94 = tStack_9c.x + iVar5;
        iStack_90 = tStack_9c.y + iVar8;
        (**(code **)(*DAT_1005966c + 0x14))
                  (DAT_1005966c,&tStack_9c,*(undefined4 *)(local_b4 + 0x10),&iStack_7c,
                   (*(uint *)(local_b4 + 0x34) & 1) << 0xf,0);
      }
    }
    if (iStack_80 != 0) {
      iVar8 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
      if (iVar8 != 0) goto LAB_10008333;
      DAT_10028908 = 1;
    }
  }
  return puVar1;
}

/* 10008380  FUN_10008380  (analyzer) */
ushort * __cdecl FUN_10008380(ushort *param_1)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  ushort *puVar4;
  undefined4 *puVar5;
  ushort *puVar6;
  undefined4 *puVar7;
  int local_f4;
  ushort *local_f0;
  undefined4 *puStack_ec;
  undefined4 *local_e8;
  int *local_e4;
  tagPOINT tStack_e0;
  undefined4 local_d8 [4];
  int iStack_c8;
  int iStack_b4;
  undefined4 local_6c [4];
  int iStack_5c;
  int iStack_48;
  
  if ((param_1 != (ushort *)0x0) && ((*param_1 & 3) != 0)) {
    local_e4 = (int *)0x0;
    local_f0 = (ushort *)0x0;
    if ((DAT_100273e8 & 0x40) == 0) {
      uVar1 = (int)(short)param_1[3] * (DAT_100580c4 >> 3);
      local_f4 = 0;
      puVar5 = (undefined4 *)
               ((short)param_1[2] * DAT_100562ec +
               DAT_10029564 + (int)(short)param_1[1] * (DAT_100580c4 >> 3));
      local_f0 = param_1 + 5;
      if (0 < (short)param_1[4]) {
        do {
          puVar4 = local_f0;
          puVar7 = puVar5;
          for (uVar3 = uVar1 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
            *puVar7 = *(undefined4 *)puVar4;
            puVar4 = puVar4 + 2;
            puVar7 = puVar7 + 1;
          }
          for (uVar3 = uVar1 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
            *(char *)puVar7 = (char)*puVar4;
            puVar4 = (ushort *)((int)puVar4 + 1);
            puVar7 = (undefined4 *)((int)puVar7 + 1);
          }
          puVar5 = (undefined4 *)((int)puVar5 + DAT_100562ec);
          local_f0 = (ushort *)((int)local_f0 + uVar1);
          local_f4 = local_f4 + 1;
        } while (local_f4 < (short)param_1[4]);
      }
    }
    else {
      if ((*param_1 & 1) != 0) {
        puVar5 = local_d8;
        for (iVar2 = 0x1b; iVar2 != 0; iVar2 = iVar2 + -1) {
          *puVar5 = 0;
          puVar5 = puVar5 + 1;
        }
        local_d8[0] = 0x6c;
        local_e4 = DAT_1005966c;
        iVar2 = (**(code **)(*DAT_1005966c + 100))(DAT_1005966c,0,local_d8,1,0);
        if (iVar2 != 0) {
          return param_1;
        }
        tStack_e0.x = (LONG)(short)param_1[1];
        tStack_e0.y = (LONG)(short)param_1[2];
        ClientToScreen(DAT_100292a8,&tStack_e0);
        local_e8 = (undefined4 *)
                   (tStack_e0.y * iStack_c8 + iStack_b4 + (DAT_100580c4 >> 3) * tStack_e0.x);
      }
      if ((*param_1 & 2) != 0) {
        puVar5 = local_6c;
        for (iVar2 = 0x1b; iVar2 != 0; iVar2 = iVar2 + -1) {
          *puVar5 = 0;
          puVar5 = puVar5 + 1;
        }
        local_6c[0] = 0x6c;
        local_f0 = (ushort *)DAT_10059670;
        iVar2 = (**(code **)(*DAT_10059670 + 100))(DAT_10059670,0,local_6c,1,0);
        if (iVar2 != 0) {
          return param_1;
        }
        puStack_ec = (undefined4 *)
                     ((short)param_1[2] * iStack_5c +
                     iStack_48 + (int)(short)param_1[1] * (DAT_100580c4 >> 3));
      }
      uVar1 = (int)(short)param_1[3] * (DAT_100580c4 >> 3);
      puVar4 = param_1 + 5;
      local_f4 = 0;
      puVar5 = local_e8;
      puVar7 = puStack_ec;
      if (0 < (short)param_1[4]) {
        do {
          if (local_e4 != (int *)0x0) {
            puVar6 = puVar4;
            for (uVar3 = uVar1 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
              *puVar5 = *(undefined4 *)puVar6;
              puVar6 = puVar6 + 2;
              puVar5 = puVar5 + 1;
            }
            for (uVar3 = uVar1 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
              *(char *)puVar5 = (char)*puVar6;
              puVar6 = (ushort *)((int)puVar6 + 1);
              puVar5 = (undefined4 *)((int)puVar5 + 1);
            }
            puVar5 = (undefined4 *)((int)local_e8 + iStack_c8);
            puVar7 = puStack_ec;
            local_e8 = puVar5;
          }
          if (local_f0 != (ushort *)0x0) {
            puVar6 = puVar4;
            for (uVar3 = uVar1 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
              *puVar7 = *(undefined4 *)puVar6;
              puVar6 = puVar6 + 2;
              puVar7 = puVar7 + 1;
            }
            for (uVar3 = uVar1 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
              *(char *)puVar7 = (char)*puVar6;
              puVar6 = (ushort *)((int)puVar6 + 1);
              puVar7 = (undefined4 *)((int)puVar7 + 1);
            }
            puVar7 = (undefined4 *)((int)puStack_ec + iStack_5c);
            puVar5 = local_e8;
            puStack_ec = puVar7;
          }
          puVar4 = (ushort *)((int)puVar4 + uVar1);
          local_f4 = local_f4 + 1;
        } while (local_f4 < (short)param_1[4]);
      }
      if ((local_e4 != (int *)0x0) &&
         (iVar2 = (**(code **)(*local_e4 + 0x80))(local_e4,0), iVar2 != 0)) {
        return param_1;
      }
      if ((local_f0 != (ushort *)0x0) &&
         (iVar2 = (**(code **)(*(int *)local_f0 + 0x80))(local_f0,0), iVar2 != 0)) {
        return param_1;
      }
    }
    if (param_1 == DAT_1005b74e) {
      DAT_1005b74e = (ushort *)0x0;
    }
  }
  return param_1;
}

/* 10008620  FUN_10008620  (analyzer) */
undefined4 FUN_10008620(void)

{
  int iVar1;
  HWND pHVar2;
  HDC hdc;
  char unaff_DI;
  HPALETTE hPal;
  undefined4 *puVar3;
  tagPOINT tStack_8c;
  tagPOINT tStack_84;
  tagRECT tStack_7c;
  undefined4 auStack_6c [27];
  
  if ((DAT_10029260 != 0) && (DAT_100596c0 != 0)) {
    if (DAT_100273e4 != 0) {
      if (**(int **)(DAT_1005b75c + 0x7e0) != 0) {
        DAT_100596a4 = 0;
        DAT_100596a0 = 0;
        ClientToScreen(DAT_100292a8,(LPPOINT)&DAT_100596a0);
      }
      if (DAT_1002890c != 0) {
        if (DAT_10028908 == 0) {
          iVar1 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
          if (iVar1 != 0) {
            return 0;
          }
          DAT_10028908 = 1;
        }
        FUN_10002080();
      }
      if (DAT_10028908 != 0) {
        iVar1 = (**(code **)(*DAT_100596cc + 0x50))(DAT_100596cc);
        if (iVar1 != 0) {
          return 0;
        }
        DAT_10028908 = 0;
      }
      FUN_1000a200(0);
      if (((byte)DAT_100292b4 & 1) != 0) {
        GetCursorPos(&tStack_8c);
        if ((tStack_8c.x != DAT_100274f8) || (tStack_8c.y != DAT_100274fc)) {
          GetClientRect((HWND)**(undefined4 **)(DAT_1005b75c + 0x7c0),&tStack_7c);
          tStack_84.x = tStack_8c.x;
          tStack_84.y = tStack_8c.y;
          ScreenToClient((HWND)**(undefined4 **)(DAT_1005b75c + 0x7c0),&tStack_84);
          pHVar2 = GetFocus();
          if (((pHVar2 == (HWND)0x0) ||
              (((tStack_84.x < tStack_7c.left || (tStack_7c.right < tStack_84.x)) ||
               (tStack_84.y < tStack_7c.top)))) || (tStack_7c.bottom < tStack_84.y)) {
            SetCursorPos(tStack_8c.x,tStack_8c.y);
          }
          else {
            ShowCursor(0);
            ShowCursor(1);
          }
        }
        DAT_100274f8 = tStack_8c.x;
        DAT_100274fc = tStack_8c.y;
      }
    }
    if (DAT_10059650 != 0) {
      if (**(char **)(DAT_1005b75c + 0x424) != '\x10') {
        DAT_100274f0 = DAT_10027590;
      }
      if (DAT_100274f0 == 0) {
        if (DAT_100273e4 == 0) {
          (*DAT_1002928c)(DAT_10029290,0,0x100,&DAT_10058e40);
        }
        hPal = DAT_10059644;
      }
      else {
        if (DAT_100273e4 == 0) {
          (*DAT_1002928c)(DAT_10029290,0,0x100,&DAT_100580e0);
        }
        hPal = DAT_100584e0;
      }
      if (**(char **)(DAT_1005b75c + 0x424) == '\x10') {
        if (DAT_100274f0 != DAT_10027590) {
          FUN_10009ac0();
        }
        DAT_100274f0 = DAT_10027590;
      }
      hdc = GetDC(DAT_10059660);
      SelectPalette(hdc,hPal,DAT_100580bc);
      RealizePalette(hdc);
      if (DAT_100273e4 == 0) {
        FUN_1000a200(hdc);
      }
      ReleaseDC(DAT_10059660,hdc);
    }
    if ((DAT_10059670 != (int *)0x0) && ((DAT_100273e8 & 8) != 0)) {
      puVar3 = auStack_6c;
      for (iVar1 = 0x1b; iVar1 != 0; iVar1 = iVar1 + -1) {
        *puVar3 = 0;
        puVar3 = puVar3 + 1;
      }
      auStack_6c[0] = 0x6c;
      (**(code **)(*DAT_10059670 + 100))(DAT_10059670,0,auStack_6c,0,0);
      (**(code **)(*DAT_10059670 + 0x80))(DAT_10059670,0);
    }
  }
  if (**(int **)(DAT_1005b75c + 0x7e0) == 0) {
    if (DAT_100292ac == 1) {
      DAT_100292ac = 3;
      FUN_10005530(s_Insufficient_video_memory__chang_1002753c,unaff_DI);
      return 0;
    }
    if (DAT_100292ac == 2) {
      DAT_100292ac = 0;
      FUN_10005530(s_Now_sufficient_video_memory__rev_10027504,unaff_DI);
    }
  }
  return 0;
}

/* 10008950  FUN_10008950  (analyzer) */
short * __cdecl FUN_10008950(short *param_1)

{
  short sVar1;
  short sVar2;
  short *psVar3;
  short sVar4;
  undefined4 *unaff_EBX;
  float *unaff_ESI;
  short *unaff_EDI;
  short asStackY_618 [128];
  undefined3 in_stack_fffffaf8;
  float fVar5;
  float fVar6;
  undefined4 in_stack_fffffb00;
  float *pfVar7;
  undefined4 in_stack_fffffb04;
  undefined4 in_stack_fffffb08;
  float in_stack_fffffb0c;
  undefined4 in_stack_fffffb10;
  undefined4 in_stack_fffffb14;
  undefined4 in_stack_fffffb18;
  undefined4 in_stack_fffffb1c;
  
  sVar1 = *param_1;
  sVar4 = param_1[1] + -1 + sVar1;
  sVar2 = param_1[sVar1 * 5 + 7];
  fVar5 = (float)(CONCAT13((char)param_1[2],in_stack_fffffaf8) & 0xff00ffff);
  fVar6 = (float)CONCAT22(param_1[sVar1 * 5 + 6],4);
  psVar3 = (short *)((int)asStackY_618 + DAT_10058060 + 0x116);
  pfVar7 = (float *)CONCAT22((short)((uint)in_stack_fffffb00 >> 0x10),sVar1);
  *psVar3 = param_1[sVar1 * 5 + 6];
  *(short *)((int)asStackY_618 + DAT_10058060 + 0x118) = sVar4;
  psVar3 = (short *)((int)psVar3 + (int)DAT_10058060);
  *psVar3 = sVar2;
  psVar3[1] = sVar4;
  *(short *)((int)psVar3 + (int)DAT_10058060) = sVar2;
  ((short *)((int)psVar3 + (int)DAT_10058060))[1] = sVar1;
  FUN_10007250((uint)(asStackY_618 + 0x88),unaff_EDI,unaff_ESI,unaff_EBX,fVar5,fVar6,pfVar7,
               in_stack_fffffb04,in_stack_fffffb08,in_stack_fffffb0c,in_stack_fffffb10,
               in_stack_fffffb14,in_stack_fffffb18,in_stack_fffffb1c);
  return param_1;
}

/* 100089f0  FUN_100089f0  (analyzer) */
undefined4 __cdecl FUN_100089f0(undefined2 *param_1)

{
  undefined1 uVar1;
  undefined2 uVar2;
  undefined2 auStackY_60c [128];
  ushort in_stack_fffffaf8;
  undefined4 in_stack_fffffb00;
  undefined4 *puVar3;
  float in_stack_fffffb04;
  float in_stack_fffffb08;
  float *in_stack_fffffb0c;
  undefined4 in_stack_fffffb10;
  undefined4 in_stack_fffffb14;
  float in_stack_fffffb18;
  undefined4 in_stack_fffffb1c;
  undefined4 in_stack_fffffb20;
  undefined4 in_stack_fffffb24;
  undefined4 in_stack_fffffb28;
  
  uVar2 = *param_1;
  uVar1 = *(undefined1 *)(param_1 + 8);
  puVar3 = (undefined4 *)CONCAT22((short)((uint)in_stack_fffffb00 >> 0x10),param_1[1]);
  *(undefined2 *)((int)auStackY_60c + DAT_10058060 + 0x10a) = param_1[4];
  *(undefined2 *)((int)auStackY_60c + DAT_10058060 + 0x10c) = param_1[5];
  FUN_10007250((uint)(auStackY_60c + 0x82),(short *)CONCAT13(uVar1,(uint3)in_stack_fffffaf8),
               (float *)CONCAT22(uVar2,2),puVar3,in_stack_fffffb04,in_stack_fffffb08,
               in_stack_fffffb0c,in_stack_fffffb10,in_stack_fffffb14,in_stack_fffffb18,
               in_stack_fffffb1c,in_stack_fffffb20,in_stack_fffffb24,in_stack_fffffb28);
  return 0;
}

/* 10008a60  FUN_10008a60  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 * __cdecl FUN_10008a60(short *param_1)

{
  char cVar1;
  char cVar2;
  ushort uVar3;
  short sVar4;
  ushort *puVar5;
  int iVar6;
  uint uVar7;
  byte *pbVar8;
  short sVar9;
  ushort uVar10;
  short sVar11;
  int iVar12;
  undefined4 uVar13;
  byte bVar14;
  short *psVar15;
  char *pcVar16;
  short *extraout_EDX;
  short *extraout_EDX_00;
  char cVar17;
  ushort uVar18;
  short sVar19;
  short sVar20;
  undefined4 uVar21;
  int iVar22;
  int iVar23;
  short sVar24;
  undefined4 *puVar25;
  bool bVar26;
  undefined8 uVar27;
  byte local_4f2;
  byte local_4f1;
  short *local_4f0;
  uint local_4ec;
  uint local_4e8;
  int iStack_4e4;
  uint uStack_4dc;
  int iStack_4d8;
  short sStack_4cc;
  short sStack_4c8;
  uint uStack_4c4;
  short sStack_4bc;
  short sStack_4b4;
  short sStack_4b0;
  tagPOINT tStack_4a4;
  int iStack_49c;
  int iStack_498;
  uint uStack_494;
  uint uStack_490;
  ushort *local_48c;
  int iStack_488;
  int local_484;
  int local_480;
  int iStack_47c;
  int iStack_478;
  int iStack_474;
  int iStack_470;
  undefined4 auStack_46c [16];
  undefined4 uStack_42c;
  undefined4 uStack_428;
  undefined4 uStack_404;
  char acStack_400 [1024];
  
  local_4f2 = *(byte *)(param_1 + 8);
  local_4ec = 0;
  local_4ec._0_2_ = 0;
  local_4e8 = 0;
  if (DAT_100273e4 == 0) {
    local_4f2 = local_4f2 & 0xfe;
  }
  psVar15 = (short *)(uint)(ushort)param_1[3];
  do {
    sVar24 = (short)psVar15;
    uVar3 = *DAT_100292a4;
    puVar5 = DAT_100292a4;
    while (((uint)uVar3 != (int)sVar24 && (uVar3 != 0xffff))) {
      puVar5 = (ushort *)((int)puVar5 + (uint)puVar5[1]);
      uVar3 = *puVar5;
    }
    if ((uint)*puVar5 != (int)sVar24) {
      puVar5 = DAT_100292a4;
    }
    uVar3 = puVar5[2];
    psVar15 = (short *)CONCAT22(sVar24 >> 0xf,puVar5[3]);
  } while (uVar3 == 0xffff);
  local_484 = (int)psVar15 * ((short)uVar3 + 7 >> 3);
  local_48c = puVar5 + 4;
  if (0x20 < (short)uVar3) {
    uVar3 = 0x20;
  }
  local_4f0 = psVar15;
  if (0x20 < (short)puVar5[3]) {
    local_4f0 = (short *)0x20;
  }
  local_4f1 = local_4f2 & 3;
  if ((local_4f1 == 0) || (param_1[2] != 0)) {
    sVar19 = 0;
    DAT_100292d4 = (int)local_4f0 << 0x10;
    pcVar16 = *(char **)(param_1 + 6);
    sVar9 = 0;
    cVar1 = *pcVar16;
    uVar18 = (ushort)local_4f0;
    for (sVar24 = param_1[4]; (cVar1 != '\0' && (sVar24 != 0)); sVar24 = sVar24 + -1) {
      if (cVar1 == '\r') {
        sVar9 = 0;
        uVar18 = uVar18 + (ushort)local_4f0;
        DAT_100292d4 = CONCAT22(uVar18,(short)DAT_100292d4);
      }
      else {
        sVar9 = sVar9 + uVar3;
        if (sVar19 < sVar9) {
          DAT_100292d4._2_2_ = (short)(DAT_100292d4 >> 0x10);
          DAT_100292d4 = CONCAT22(DAT_100292d4._2_2_,sVar9);
          sVar19 = sVar9;
        }
      }
      cVar1 = pcVar16[1];
      pcVar16 = pcVar16 + 1;
    }
    uVar10 = param_1[2] & 3;
    if (uVar10 == 2) {
      local_4ec = DAT_100292d4;
    }
    else if (uVar10 == 1) {
      local_4ec = (uint)(ushort)(sVar19 >> 1);
    }
    uVar10 = param_1[2] & 0xc;
    psVar15 = param_1;
    if (uVar10 == 8) {
      local_4e8 = (uint)uVar18;
    }
    else if (uVar10 == 4) {
      local_4e8 = CONCAT22((short)((uint)param_1 >> 0x10),(short)uVar18 >> 1);
    }
  }
  DAT_100292d0 = *param_1 - (short)local_4ec;
  DAT_100292d2 = param_1[1] - (short)local_4e8;
  if ((local_4f1 != 0) && (DAT_10029260 != 0)) {
    local_480 = DAT_10028908;
    if (DAT_1002890c != 0) {
      if (DAT_10028908 == 0) {
        iVar6 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
        if (iVar6 != 0) goto LAB_10009228;
        DAT_10028908 = 1;
      }
      FUN_10002080();
      psVar15 = extraout_EDX;
    }
    if (DAT_10028908 != 0) {
      uVar27 = (**(code **)(*DAT_100596cc + 0x50))(DAT_100596cc);
      psVar15 = (short *)((ulonglong)uVar27 >> 0x20);
      if ((int)uVar27 != 0) goto LAB_10009228;
      DAT_10028908 = 0;
    }
    if ((DAT_100273e4 != 0) && (DAT_100292e0 == (int *)0x0)) {
      puVar25 = auStack_46c;
      for (iVar6 = 0x1b; iVar6 != 0; iVar6 = iVar6 + -1) {
        *puVar25 = 0;
        puVar25 = puVar25 + 1;
      }
      auStack_46c[3] = 0x20;
      auStack_46c[2] = 0x20;
      uStack_490 = 0;
      uStack_428 = 0;
      auStack_46c[0] = 0x6c;
      auStack_46c[1] = 0x10007;
      uStack_404 = 0x800;
      uStack_494 = 0;
      uStack_42c = 0;
      uVar27 = (**(code **)(*DAT_10059664 + 0x18))(DAT_10059664,auStack_46c,&DAT_100292e0,0);
      psVar15 = (short *)((ulonglong)uVar27 >> 0x20);
      if ((int)uVar27 != 0) goto LAB_10009228;
    }
    cVar1 = (char)param_1[5];
    cVar2 = *(char *)((int)param_1 + 0xb);
    uStack_4c4 = CONCAT31(uStack_4c4._1_3_,cVar1);
    if (((DAT_100273e8 & 8) == 0) || ((local_4f2 & 1) != 0)) {
      if ((DAT_10059650 == 0) || (DAT_100580dc == 0)) {
        iVar6 = 0;
      }
      else {
        iVar6 = 1;
      }
      bVar26 = cVar2 == '\0';
      if (bVar26) {
        uVar7 = FUN_1000b900(uStack_4c4,iVar6);
        uStack_4dc = uVar7 & 0xff;
        psVar15 = extraout_EDX_00;
      }
      local_4e8 = (uint)bVar26;
      if (cVar1 == '\0') {
        uVar7 = FUN_1000b900(CONCAT31((int3)((uint)psVar15 >> 8),*(undefined1 *)((int)param_1 + 0xb)
                                     ),iVar6);
        uStack_4dc = uVar7 & 0xff;
        local_4e8 = 1;
      }
      if (cVar1 == '\0' || bVar26) {
        uStack_494 = uStack_4dc & 0xff;
        uStack_490 = uStack_494;
        iVar6 = (**(code **)(*DAT_100292e0 + 0x74))(DAT_100292e0,8,&uStack_494);
        if (iVar6 != 0) goto LAB_10009228;
      }
      puVar25 = auStack_46c;
      for (iVar6 = 0x1b; iVar6 != 0; iVar6 = iVar6 + -1) {
        *puVar25 = 0;
        puVar25 = puVar25 + 1;
      }
      auStack_46c[0] = 0x6c;
      iVar6 = (**(code **)(*DAT_100292e0 + 0x58))(DAT_100292e0,auStack_46c);
      if (iVar6 != 0) goto LAB_10009228;
    }
    DAT_100292d4 = (int)local_4f0 << 0x10;
    pbVar8 = *(byte **)(param_1 + 6);
    sVar24 = param_1[4];
    iStack_4e4 = 0;
    sVar19 = 0;
    iStack_488 = (int)(0x20 / (longlong)(int)(short)uVar3);
    iVar6 = (int)DAT_100292d0;
    bVar14 = *pbVar8;
    uStack_4dc = iVar6;
    sVar9 = DAT_100292d2;
    uVar7 = DAT_100292d4;
    for (; (bVar14 != 0 && (sStack_4b4 = (short)iVar6, sVar24 != 0)); sVar24 = sVar24 + -1) {
      DAT_100292d4._0_2_ = (short)uVar7;
      DAT_100292d4._2_2_ = (short)(uVar7 >> 0x10);
      if (bVar14 == 0xd) {
        iVar6 = (int)DAT_100292d0;
        DAT_100292d4._2_2_ = DAT_100292d4._2_2_ + (ushort)local_4f0;
        sVar19 = 0;
        sVar9 = sVar9 + (ushort)local_4f0;
        uStack_4dc = iVar6;
      }
      else {
        sVar19 = sVar19 + uVar3;
        if ((short)DAT_100292d4 < sVar19) {
          DAT_100292d4 = CONCAT22(DAT_100292d4._2_2_,sVar19);
          uVar7 = DAT_100292d4;
        }
        DAT_100292d4 = uVar7;
        iStack_4d8 = (int)(short)(ushort)local_4f0;
        puVar5 = (ushort *)((uint)*pbVar8 * (int)(short)local_484 + (int)local_48c);
        pcVar16 = acStack_400 + iStack_4e4 * (short)uVar3;
        if (0 < iStack_4d8) {
          do {
            bVar14 = 0;
            if (0 < (short)uVar3) {
              iVar12 = (short)(uVar3 - 1) + 1;
              do {
                bVar14 = bVar14 << 1;
                if (bVar14 == 0) {
                  local_4f1 = (byte)*puVar5;
                  puVar5 = (ushort *)((int)puVar5 + 1);
                  bVar14 = 1;
                }
                cVar17 = cVar2;
                if ((local_4f1 & bVar14) == 0) {
                  cVar17 = cVar1;
                }
                *pcVar16 = cVar17;
                pcVar16 = pcVar16 + 1;
                iVar12 = iVar12 + -1;
              } while (iVar12 != 0);
            }
            pcVar16 = pcVar16 + (0x20 - (short)uVar3);
            iStack_4d8 = iStack_4d8 + -1;
          } while (iStack_4d8 != 0);
        }
        iStack_4e4 = iStack_4e4 + 1;
        if ((((pbVar8[1] == 0) || (pbVar8[1] == 0xd)) || (iStack_488 <= iStack_4e4)) ||
           (sVar24 == 1)) {
          sStack_4b0 = 0;
          sStack_4bc = 0;
          if (DAT_1002931c == 0) {
            uVar13 = 0;
            iStack_4d8._0_2_ = 0;
            sStack_4cc = (short)((uint)_DAT_100273c0 >> 0x10);
            uVar21 = _DAT_100273c0;
          }
          else {
            iStack_4d8._0_2_ = (short)DAT_100580b4;
            sStack_4cc = (short)DAT_100580b0;
            uVar13 = DAT_100580ac;
            uVar21 = DAT_100580a8;
          }
          sVar4 = (short)iStack_4e4 * uVar3;
          sVar11 = (short)uVar13;
          if (sStack_4b4 < sVar11) {
            sStack_4b0 = sVar11 - sStack_4b4;
            sVar4 = sVar4 + (sStack_4b4 - sVar11);
            sStack_4b4 = sVar11;
          }
          iVar6 = (int)sStack_4b4;
          sVar20 = (short)uVar21;
          if ((int)sVar20 < sVar4 + iVar6) {
            sVar4 = sVar20 - sStack_4b4;
          }
          uVar18 = (ushort)local_4f0;
          sStack_4c8 = sVar9;
          if (sVar9 < (short)iStack_4d8) {
            sStack_4bc = (short)iStack_4d8 - sVar9;
            uVar18 = ((ushort)local_4f0 + sVar9) - (short)iStack_4d8;
            sStack_4c8 = (short)iStack_4d8;
          }
          iVar12 = (int)sStack_4c8;
          if ((int)sStack_4cc < (short)uVar18 + iVar12) {
            uVar18 = sStack_4cc - sStack_4c8;
          }
          iVar22 = (int)sVar4;
          if ((((int)sVar11 < iVar6 + iVar22) && (sStack_4b4 < sVar20)) &&
             ((iVar23 = (int)(short)uVar18, (int)(short)iStack_4d8 < iVar12 + iVar23 &&
              (sStack_4c8 < sStack_4cc)))) {
            if (((DAT_100273e8 & 8) == 0) || ((local_4f2 & 1) != 0)) {
              FUN_10003380((byte *)auStack_46c,DAT_100292e0);
            }
            iStack_47c = (int)sStack_4b0;
            iStack_478 = (int)sStack_4bc;
            iStack_474 = iStack_47c + iVar22;
            iStack_470 = iStack_478 + iVar23;
            if ((local_4f2 & 2) != 0) {
              if ((DAT_100273e8 & 8) == 0) {
                (**(code **)(*DAT_10059670 + 0x1c))
                          (DAT_10059670,iVar6,iVar12,DAT_100292e0,&iStack_47c,local_4e8 != 0);
              }
              else {
                FUN_1000bb20(iVar6,iVar12,&iStack_47c,(int)acStack_400,0x20);
              }
            }
            if ((local_4f2 & 1) != 0) {
              tStack_4a4.y = 0;
              tStack_4a4.x = 0;
              ClientToScreen(DAT_100292a8,&tStack_4a4);
              tStack_4a4.y = tStack_4a4.y + iVar12;
              tStack_4a4.x = tStack_4a4.x + iVar6;
              iStack_498 = tStack_4a4.y + iVar23;
              iStack_49c = tStack_4a4.x + iVar22;
              (**(code **)(*DAT_1005966c + 0x14))
                        (DAT_1005966c,&tStack_4a4,DAT_100292e0,&iStack_47c,
                         -(uint)(local_4e8 != 0) & 0x8000,0);
            }
          }
          iVar6 = uStack_4dc + iStack_4e4 * (short)uVar3;
          iStack_4e4 = 0;
          uStack_4dc = iVar6;
        }
      }
      pbVar8 = pbVar8 + 1;
      bVar14 = *pbVar8;
      uVar7 = DAT_100292d4;
    }
    DAT_100292d4 = uVar7;
    if ((local_480 != 0) && (iVar6 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc), iVar6 == 0))
    {
      DAT_10028908 = 1;
    }
  }
LAB_10009228:
  return &DAT_100292d0;
}

/* 10009240  FUN_10009240  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10009240(undefined4 *param_1)

{
  char *pcVar1;
  ushort uVar2;
  ushort uVar3;
  int iVar4;
  byte *lpvBits;
  undefined4 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  BITMAPINFO *lpbmi;
  byte bVar8;
  ushort uVar9;
  ushort uVar10;
  DWORD h;
  ushort uVar11;
  byte *pbVar12;
  byte *pbVar13;
  int iVar14;
  char *pcStack_11c;
  HDC pHStack_114;
  int iStack_110;
  DWORD DStack_10c;
  int local_108;
  DWORD DStack_104;
  undefined1 auStack_100 [256];
  
  if (((param_1 == (undefined4 *)0x0) || (pcVar1 = (char *)*param_1, pcVar1 == (char *)0x0)) ||
     (DAT_10029260 == 0)) goto LAB_1000955f;
  if (((*pcVar1 != '\n') || (pcVar1[1] != '\x05')) || (pcVar1[2] != '\x01')) {
    _DAT_10027500 = 1;
    goto LAB_1000955f;
  }
  local_108 = DAT_10028908;
  if (DAT_1002890c != 0) {
    if (DAT_10028908 == 0) {
      iVar4 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
      if (iVar4 != 0) goto LAB_1000955f;
      DAT_10028908 = 1;
    }
    FUN_10002080();
  }
  if (DAT_10028908 != 0) {
    iVar4 = (**(code **)(*DAT_100596cc + 0x50))(DAT_100596cc);
    if (iVar4 != 0) goto LAB_1000955f;
    DAT_10028908 = 0;
  }
  uVar11 = *(ushort *)(pcVar1 + 0x42);
  uVar2 = uVar11;
  if ((int)(uint)*(ushort *)((int)param_1 + 0xe) < (int)(short)uVar11) {
    uVar2 = *(ushort *)((int)param_1 + 0xe);
  }
  uVar9 = uVar2 + 3 & 0xfffc;
  uVar2 = (*(short *)(pcVar1 + 10) - *(short *)(pcVar1 + 6)) + 1;
  if ((int)(uint)*(ushort *)(param_1 + 4) < (int)(short)uVar2) {
    uVar2 = *(ushort *)(param_1 + 4);
  }
  iStack_110 = (int)(short)uVar9;
  h = (DWORD)(short)uVar2;
  DStack_104 = h;
  lpvBits = malloc(iStack_110 * h);
  if (lpvBits == (byte *)0x0) goto LAB_1000955f;
  if (pcVar1[param_1[1] + -0x301] == '\f') {
    pcStack_11c = pcVar1 + param_1[1] + -0x300;
  }
  else {
    pcStack_11c = (char *)**(undefined4 **)(DAT_1005b75c + 0x290);
  }
  pbVar13 = (byte *)(pcVar1 + 0x80);
  if (0 < (int)h) {
    pbVar12 = lpvBits;
    uVar2 = uVar9;
    uVar10 = uVar11;
    DStack_10c = h;
    do {
      while (0 < (short)uVar10) {
        bVar8 = *pbVar13;
        if ((bVar8 & 0xc0) == 0xc0) {
          uVar3 = (ushort)(bVar8 & 0x3f);
          bVar8 = pbVar13[1];
          uVar10 = uVar10 - uVar3;
          pbVar13 = pbVar13 + 2;
        }
        else {
          uVar10 = uVar10 - 1;
          uVar3 = 1;
          pbVar13 = pbVar13 + 1;
        }
        for (; (0 < (short)uVar2 && (0 < (short)uVar3)); uVar3 = uVar3 - 1) {
          uVar2 = uVar2 - 1;
          *pbVar12 = bVar8;
          pbVar12 = pbVar12 + 1;
        }
      }
      pbVar12 = pbVar12 + (short)uVar2;
      DStack_10c = DStack_10c - 1;
      uVar2 = uVar9;
      uVar10 = uVar11;
    } while (DStack_10c != 0);
    DStack_10c = 0;
    h = DStack_104;
  }
  if ((short)uVar9 < (short)uVar11) {
    uVar11 = uVar9;
  }
  if ((DAT_10059650 == 0) || (DAT_10029564 == 0)) {
    lpbmi = (BITMAPINFO *)FUN_10002430((int)(short)uVar11,h,8,pcStack_11c);
    iVar4 = (**(code **)(*DAT_10059670 + 0x44))(DAT_10059670,&pHStack_114);
    if (iVar4 == 0) {
      SetDIBitsToDevice(pHStack_114,(uint)*(ushort *)((int)param_1 + 10),
                        (uint)*(ushort *)(param_1 + 3),(int)(short)uVar11,h,0,0,0,h,lpvBits,lpbmi,0)
      ;
      (**(code **)(*DAT_10059670 + 0x68))(DAT_10059670,pHStack_114);
      goto LAB_1000950e;
    }
  }
  else {
    puVar5 = &DAT_10059240;
    if (DAT_10027590 == 0) {
      puVar5 = &DAT_10058920;
    }
    FUN_1000ba00((int)pcStack_11c,(int)puVar5,(int)auStack_100,0,0x100);
    puVar6 = (undefined1 *)
             ((uint)*(ushort *)((int)param_1 + 10) +
             DAT_10029564 + (uint)*(ushort *)(param_1 + 3) * DAT_100562ec);
    if (0 < (int)h) {
      iVar4 = (int)(short)uVar11;
      pbVar13 = lpvBits;
      do {
        if (0 < iVar4) {
          puVar7 = puVar6;
          iVar14 = iVar4;
          do {
            puVar6 = puVar7 + 1;
            bVar8 = *pbVar13;
            pbVar13 = pbVar13 + 1;
            iVar14 = iVar14 + -1;
            *puVar7 = auStack_100[bVar8];
            puVar7 = puVar6;
          } while (iVar14 != 0);
        }
        puVar6 = puVar6 + (DAT_100562ec - iVar4);
        pbVar13 = pbVar13 + (iStack_110 - iVar4);
        h = h - 1;
      } while (h != 0);
    }
LAB_1000950e:
    _DAT_10027500 = 0;
  }
  free(lpvBits);
  if ((local_108 != 0) && (iVar4 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc), iVar4 == 0)) {
    DAT_10028908 = 1;
    return &DAT_10027500;
  }
LAB_1000955f:
  return &DAT_10027500;
}

/* 10009570  FUN_10009570  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_10009570(HWND param_1,int param_2,int param_3)

{
  int iVar1;
  
  FUN_1000c0c0(param_1);
  if (param_2 < 0x32) {
    param_2 = 0x32;
  }
  if (param_3 < 0x32) {
    param_3 = 0x32;
  }
  DAT_100596c0 = 0;
  DAT_10028908 = 0;
  DAT_1002890c = 0;
  FUN_10002a30();
  FUN_10002bc0();
  FUN_10002aa0();
  if (DAT_100596c4 != (int *)0x0) {
    iVar1 = FUN_1000c050();
    if (iVar1 == 0) goto LAB_10009891;
  }
  if (DAT_100273ec != -1) {
    DAT_100273e4 = DAT_100273ec;
    DAT_100273da = (short)DAT_100273ec + 1;
    _DAT_100273e8 = DAT_100273f0;
    DAT_100273f0 = 0xffffffff;
    DAT_100273ec = -1;
  }
  DAT_100292ac = DAT_100292ac & 0xfffffffe;
  while( true ) {
    if (DAT_100596cc != (int *)0x0) {
      (**(code **)(*DAT_100596cc + 8))(DAT_100596cc);
      DAT_100596cc = (int *)0x0;
    }
    if (DAT_100596d0 != (int *)0x0) {
      (**(code **)(*DAT_100596d0 + 8))(DAT_100596d0);
      DAT_100596d0 = (int *)0x0;
    }
    if (DAT_10059674 != (int *)0x0) {
      (**(code **)(*DAT_10059674 + 8))(DAT_10059674);
      DAT_10059674 = (int *)0x0;
    }
    if (DAT_100580dc != (int *)0x0) {
      (**(code **)(*DAT_100580dc + 8))(DAT_100580dc);
      DAT_100580dc = (int *)0x0;
    }
    if (DAT_10058e20 != (int *)0x0) {
      (**(code **)(*DAT_10058e20 + 8))(DAT_10058e20);
      DAT_10058e20 = (int *)0x0;
    }
    if (DAT_100584e4 != (int *)0x0) {
      (**(code **)(*DAT_100584e4 + 8))(DAT_100584e4);
      DAT_100584e4 = (int *)0x0;
    }
    if (DAT_10059670 != (int *)0x0) {
      (**(code **)(*DAT_10059670 + 8))(DAT_10059670);
      DAT_10059670 = (int *)0x0;
    }
    if (DAT_1005966c != (int *)0x0) {
      (**(code **)(*DAT_1005966c + 8))(DAT_1005966c);
      DAT_1005966c = (int *)0x0;
    }
    if (DAT_100292e4 != (int *)0x0) {
      (**(code **)(*DAT_100292e4 + 8))(DAT_100292e4);
      DAT_100292e4 = (int *)0x0;
    }
    FUN_10002cd0();
    FUN_10002d40();
    if ((_DAT_100273e8 & 0x40) == 0) {
      if (DAT_100596c4 != (int *)0x0) {
        (**(code **)(*DAT_100596c4 + 8))(DAT_100596c4);
        DAT_100596c4 = (int *)0x0;
      }
      if (DAT_100596c8 != (int *)0x0) {
        (**(code **)(*DAT_100596c8 + 8))(DAT_100596c8);
        DAT_100596c8 = (int *)0x0;
      }
      if (DAT_10059664 != (int *)0x0) {
        (**(code **)(*DAT_10059664 + 8))(DAT_10059664);
        DAT_10059664 = (int *)0x0;
      }
    }
    else {
      if (DAT_10059664 == (int *)0x0) {
        iVar1 = FUN_10005590();
        if (iVar1 == 0) goto LAB_10009891;
        iVar1 = FUN_100064d0(param_1);
        if (iVar1 == 0) goto LAB_10009891;
      }
      if ((DAT_100596c4 == (int *)0x0) && ((_DAT_100273e8 & 0x80) != 0)) {
        FUN_10004e70();
      }
    }
    FUN_10005670(param_1,param_2,param_3);
    FUN_100060c0();
    if ((_DAT_100273e8 & 0x80) == 0) break;
    iVar1 = FUN_100062e0(param_2,param_3,DAT_100596dc);
    if (iVar1 == 0) goto LAB_10009891;
    if (DAT_10059674 != (int *)0x0) {
      iVar1 = FUN_10005340(DAT_100596dc);
      if (iVar1 != 0) goto LAB_1000985e;
    }
    DAT_100273ec = DAT_100273e4;
    DAT_100273f0 = _DAT_100273e8;
    DAT_100292ac = DAT_100292ac | 1;
    if (DAT_1005996c == 0) {
      _DAT_100273e8 = 0xc;
      DAT_100273e4 = 0;
      DAT_100273da = 1;
    }
    else {
      DAT_100273e4 = 1;
      _DAT_100273e8 = 0x4c;
      DAT_100273da = 2;
    }
  }
  if ((_DAT_100273e8 & 8) != 0) {
    _DAT_10052fe8 = param_3 * param_2;
    DAT_1002956c = realloc(DAT_1002956c,_DAT_10052fe8 * 2);
    DAT_10029570 = 0;
  }
LAB_1000985e:
  if (**(char **)(DAT_1005b75c + 0x3a0) == '\x04') {
    **(char **)(DAT_1005b75c + 0x3a0) = '\x03';
  }
  if ((_DAT_100273e8 & 0x80) != 0) {
    iVar1 = FUN_1000c080(param_2,param_3);
    if (iVar1 == 0) {
LAB_10009891:
      FUN_1000c050();
      if (DAT_100596cc != (int *)0x0) {
        (**(code **)(*DAT_100596cc + 8))(DAT_100596cc);
        DAT_100596cc = (int *)0x0;
      }
      if (DAT_100596d0 != (int *)0x0) {
        (**(code **)(*DAT_100596d0 + 8))(DAT_100596d0);
        DAT_100596d0 = (int *)0x0;
      }
      if (DAT_10059674 != (int *)0x0) {
        (**(code **)(*DAT_10059674 + 8))(DAT_10059674);
        DAT_10059674 = (int *)0x0;
      }
      if (DAT_100580dc != (int *)0x0) {
        (**(code **)(*DAT_100580dc + 8))(DAT_100580dc);
        DAT_100580dc = (int *)0x0;
      }
      if (DAT_10058e20 != (int *)0x0) {
        (**(code **)(*DAT_10058e20 + 8))(DAT_10058e20);
        DAT_10058e20 = (int *)0x0;
      }
      if (DAT_100584e4 != (int *)0x0) {
        (**(code **)(*DAT_100584e4 + 8))(DAT_100584e4);
        DAT_100584e4 = (int *)0x0;
      }
      if (DAT_10059670 != (int *)0x0) {
        (**(code **)(*DAT_10059670 + 8))(DAT_10059670);
        DAT_10059670 = (int *)0x0;
      }
      if (DAT_1005966c != (int *)0x0) {
        (**(code **)(*DAT_1005966c + 8))(DAT_1005966c);
        DAT_1005966c = (int *)0x0;
      }
      if (DAT_100292e4 != (int *)0x0) {
        (**(code **)(*DAT_100292e4 + 8))(DAT_100292e4);
        DAT_100292e4 = (int *)0x0;
      }
      FUN_10002cd0();
      FUN_10002d40();
      return 0;
    }
    FUN_10002510();
  }
  DAT_100596c0 = 1;
  return 1;
}

/* 10009980  FUN_10009980  (analyzer) */
undefined4 FUN_10009980(void)

{
  int *piVar1;
  bool bVar2;
  undefined3 extraout_var;
  int iVar3;
  int iVar4;
  int iVar5;
  
  bVar2 = FUN_100054f0();
  if (CONCAT31(extraout_var,bVar2) == 0) {
    return 0;
  }
  if ((DAT_10029310 != 0) && (iVar4 = 0, 0 < DAT_100292ec)) {
    iVar5 = 0;
    do {
      piVar1 = *(int **)(DAT_10029310 + 0x18 + iVar5);
      if (piVar1 != (int *)0x0) {
        iVar3 = (**(code **)(*piVar1 + 0x60))(piVar1);
        if (iVar3 == -0x7789fe3e) {
          piVar1 = *(int **)(DAT_10029310 + 0x20 + iVar5);
          if (piVar1 != (int *)0x0) {
            (**(code **)(*piVar1 + 8))(piVar1);
            *(undefined4 *)(DAT_10029310 + 0x20 + iVar5) = 0;
          }
          piVar1 = *(int **)(DAT_10029310 + 0x18 + iVar5);
          if (piVar1 != (int *)0x0) {
            (**(code **)(*piVar1 + 8))(piVar1);
            *(undefined4 *)(DAT_10029310 + 0x18 + iVar5) = 0;
          }
          *(undefined4 *)(DAT_10029310 + 0x28 + iVar5) = 0;
          *(undefined4 *)(DAT_10029310 + 0x30 + iVar5) = 0;
        }
      }
      iVar4 = iVar4 + 1;
      iVar5 = iVar5 + 0x38;
    } while (iVar4 < DAT_100292ec);
  }
  if ((DAT_10029314 != 0) && (iVar4 = 0, 0 < DAT_100292f0)) {
    iVar5 = 0;
    do {
      piVar1 = *(int **)(DAT_10029314 + 0x18 + iVar5);
      if (piVar1 != (int *)0x0) {
        iVar3 = (**(code **)(*piVar1 + 0x60))(piVar1);
        if (iVar3 == -0x7789fe3e) {
          piVar1 = *(int **)(DAT_10029314 + 0x20 + iVar5);
          if (piVar1 != (int *)0x0) {
            (**(code **)(*piVar1 + 8))(piVar1);
            *(undefined4 *)(DAT_10029314 + 0x20 + iVar5) = 0;
          }
          piVar1 = *(int **)(DAT_10029314 + 0x18 + iVar5);
          if (piVar1 != (int *)0x0) {
            (**(code **)(*piVar1 + 8))(piVar1);
            *(undefined4 *)(DAT_10029314 + 0x18 + iVar5) = 0;
          }
          *(undefined4 *)(DAT_10029314 + 0x28 + iVar5) = 0;
          *(undefined4 *)(DAT_10029314 + 0x30 + iVar5) = 0;
        }
      }
      iVar4 = iVar4 + 1;
      iVar5 = iVar5 + 0x38;
    } while (iVar4 < DAT_100292f0);
  }
  return 1;
}

/* 10009ac0  FUN_10009ac0  (analyzer) */
void FUN_10009ac0(void)

{
  undefined1 uVar1;
  short sVar2;
  short sVar3;
  bool bVar4;
  short *psVar5;
  int iVar6;
  int *piVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  undefined4 *puVar11;
  undefined4 *puVar12;
  uint uVar13;
  int local_1c;
  int local_18;
  undefined4 local_14;
  undefined2 local_e;
  undefined2 local_c;
  short local_a;
  short local_8;
  undefined2 local_6;
  undefined2 local_4;
  
  if (DAT_10059650 != 0) {
    uVar1 = PTR_DAT_100274e8[1];
    local_1c = (int)DAT_100273c2;
    if (0 < local_1c) {
      puVar12 = DAT_10029564;
      do {
        uVar13 = (uint)DAT_100273c0;
        puVar11 = puVar12;
        if (0 < (int)uVar13) {
          puVar11 = (undefined4 *)((int)puVar12 + uVar13);
          for (uVar8 = uVar13 >> 2; uVar8 != 0; uVar8 = uVar8 - 1) {
            *puVar12 = CONCAT22(CONCAT11(uVar1,uVar1),CONCAT11(uVar1,uVar1));
            puVar12 = puVar12 + 1;
          }
          for (uVar13 = uVar13 & 3; uVar13 != 0; uVar13 = uVar13 - 1) {
            *(undefined1 *)puVar12 = uVar1;
            puVar12 = (undefined4 *)((int)puVar12 + 1);
          }
        }
        puVar12 = (undefined4 *)((int)puVar11 + (DAT_100562ec - DAT_100273c0));
        local_1c = local_1c + -1;
      } while (local_1c != 0);
    }
  }
  bVar4 = true;
  sVar2 = *(short *)(**(int **)(DAT_1005b75c + 0x1d0) + 0x100);
  psVar5 = (short *)(**(int **)(DAT_1005b75c + 0x1d0) + 0x100);
  iVar10 = DAT_1005b75c;
  iVar9 = local_18;
  while (local_18 = iVar9, -1 < sVar2) {
    sVar3 = psVar5[1];
    if ((sVar2 == 2) && ((*(byte *)((int)psVar5 + 0x5f) & 4) == 0)) {
      if ((bVar4) && (-1 < *(short *)((int)psVar5 + 0x61))) {
        iVar6 = *(short *)((int)psVar5 + 0x61) * 4;
        local_18 = *(int *)(*(int *)(iVar10 + 0x1d8) + iVar6);
        if ((local_18 != 0) && (*(int *)(*(int *)(iVar10 + 0x268) + iVar6) != 0)) {
          local_14 = *(undefined4 *)(*(int *)(iVar10 + 0x268) + iVar6);
          local_4 = 0;
          local_6 = 0;
          local_c = 0;
          local_e = 0;
          local_a = DAT_100273c0;
          local_8 = DAT_100273c2;
          FUN_10009240(&local_18);
          iVar10 = DAT_1005b75c;
          iVar9 = local_18;
        }
      }
      local_18 = iVar9;
      iVar9 = 0;
      if (*(short *)((int)psVar5 + 0x6f) != 0) {
        piVar7 = (int *)((int)psVar5 + 0x8b);
        do {
          iVar9 = iVar9 + 1;
          *piVar7 = *(int *)(*(int *)(iVar10 + 0x2ac) + (uint)*(ushort *)((int)piVar7 + -6) * 4) + 1
          ;
          piVar7 = piVar7 + 5;
          iVar10 = DAT_1005b75c;
        } while (iVar9 < (int)(uint)*(ushort *)((int)psVar5 + 0x6f));
      }
      bVar4 = false;
    }
    sVar2 = *(short *)((int)sVar3 + (int)psVar5);
    psVar5 = (short *)((int)sVar3 + (int)psVar5);
    iVar9 = local_18;
  }
  FUN_10002bc0();
  FUN_10002aa0();
  return;
}

/* 10009c60  FUN_10009c60  (analyzer) */
void __cdecl FUN_10009c60(int param_1,int param_2,byte *param_3,int param_4)

{
  undefined1 uVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  byte bVar7;
  byte bVar8;
  int iVar9;
  uint uVar10;
  undefined4 uVar11;
  int iVar12;
  undefined4 *puVar13;
  uint uVar14;
  uint uVar15;
  undefined4 local_414;
  int local_410;
  byte local_408;
  byte local_404;
  undefined4 local_400;
  
  uVar6 = DAT_10054018;
  uVar5 = DAT_10054010;
  uVar4 = DAT_10052fc8;
  if (param_4 == 0x10) {
    if ((DAT_1005634c < 0) || (7 < DAT_1005634c)) {
      DAT_1005634c = 7;
    }
    iVar9 = param_2 + param_1;
    if (param_1 < iVar9) {
      local_414 = (undefined4 *)(&DAT_100542e0 + (DAT_1005634c * 0x100 + param_1) * 4);
      uVar11 = DAT_10056398;
      while( true ) {
        uVar10 = (uint)(*param_3 >> ((byte)uVar5 & 0x1f));
        local_404 = (byte)uVar6;
        uVar14 = (uint)(param_3[1] >> (local_404 & 0x1f));
        local_408 = (byte)uVar4;
        uVar15 = (uint)(param_3[2] >> (local_408 & 0x1f));
        bVar7 = (byte)DAT_100563a0;
        iVar12 = (uVar10 << ((byte)uVar11 & 0x1f)) + (uVar15 << ((byte)DAT_100542cc & 0x1f)) +
                 (uVar14 << (bVar7 & 0x1f));
        bVar8 = (byte)DAT_10056398;
        (&DAT_10055ee0)[param_1] = iVar12;
        uVar11 = DAT_10056398;
        *(int *)(&DAT_10054ee0 + param_1 * 4) =
             ((iVar12 - (((int)uVar10 >> 2) << (bVar8 & 0x1f))) -
             (((int)uVar14 >> 2) << (bVar7 & 0x1f))) -
             (((int)uVar15 >> 2) << ((byte)DAT_100542cc & 0x1f));
        iVar12 = (((int)uVar10 >> 3) << ((byte)uVar11 & 0x1f)) +
                 (((int)uVar15 >> 3) << ((byte)DAT_100542cc & 0x1f)) +
                 (((int)uVar14 >> 3) << ((byte)DAT_100563a0 & 0x1f));
        *(int *)(&DAT_100546e0 + param_1 * 4) = *(int *)(&DAT_10054ee0 + param_1 * 4) - iVar12;
        uVar11 = DAT_10056398;
        *(int *)(&DAT_100556e0 + param_1 * 4) = (&DAT_10055ee0)[param_1] - iVar12;
        iVar12 = (((int)uVar10 >> 4) << ((byte)uVar11 & 0x1f)) +
                 (((int)uVar14 >> 4) << ((byte)DAT_100563a0 & 0x1f)) +
                 (((int)uVar15 >> 4) << ((byte)DAT_100542cc & 0x1f));
        *(int *)(&DAT_100542e0 + param_1 * 4) = *(int *)(&DAT_100546e0 + param_1 * 4) - iVar12;
        *(int *)(&DAT_10054ae0 + param_1 * 4) = *(int *)(&DAT_10054ee0 + param_1 * 4) - iVar12;
        *(int *)(&DAT_100552e0 + param_1 * 4) = *(int *)(&DAT_100556e0 + param_1 * 4) - iVar12;
        *(int *)(&DAT_10055ae0 + param_1 * 4) = (&DAT_10055ee0)[param_1] - iVar12;
        param_1 = param_1 + 1;
        uVar3 = *local_414;
        local_414 = local_414 + 1;
        *(undefined4 *)(&DAT_100563bc + param_1 * 4) = uVar3;
        if (iVar9 <= param_1) break;
        param_3 = param_3 + 3;
      }
      return;
    }
  }
  else {
    if ((DAT_10056308 < 0) || (0xf < DAT_10056308)) {
      DAT_10056308 = 7;
    }
    if (DAT_100273e4 == 0) {
      iVar9 = 0;
      do {
        uVar1 = (&DAT_100580e1)[iVar9];
        *(undefined1 *)((int)&local_400 + iVar9) = (&DAT_100580e2)[iVar9];
        uVar2 = (&DAT_100580e0)[iVar9];
        *(undefined1 *)((int)&local_400 + iVar9 + 1) = uVar1;
        *(undefined1 *)((int)&local_400 + iVar9 + 2) = uVar2;
        iVar9 = iVar9 + 4;
      } while (iVar9 < 0x400);
      puVar13 = &local_400;
    }
    else {
      puVar13 = &DAT_10059240;
    }
    local_410 = param_2 + param_1;
    if (param_1 < local_410) {
      do {
        uVar4 = local_414;
        (&DAT_10053700)[param_1] = *(undefined1 *)((int)&DAT_10057da0 + param_1);
        (&DAT_10053f00)[param_1] = *(undefined1 *)((int)&DAT_10057ea0 + param_1);
        local_414._0_2_ =
             CONCAT11((char)((int)((uint)param_3[1] * 0xf) >> 4),
                      (char)((int)((uint)*param_3 * 0xf) >> 4));
        local_414._3_1_ = SUB41(uVar4,3);
        local_414._0_3_ = CONCAT12((char)((int)((uint)param_3[2] * 0xf) >> 4),(undefined2)local_414)
        ;
        FUN_1000ba00((int)&local_414,0x10058920,param_1 + 0x10053600,0,1);
        FUN_1000ba00((int)&local_414,(int)puVar13,(int)(&DAT_10053e00 + param_1),0,1);
        local_414._0_2_ =
             CONCAT11((char)((int)((uint)param_3[1] * 7) >> 3),
                      (char)((int)((uint)*param_3 * 7) >> 3));
        local_414._0_3_ = CONCAT12((char)((int)((uint)param_3[2] * 7) >> 3),(undefined2)local_414);
        FUN_1000ba00((int)&local_414,0x10058920,param_1 + 0x10053500,0,1);
        FUN_1000ba00((int)&local_414,(int)puVar13,param_1 + 0x10053d00,0,1);
        local_414._0_2_ =
             CONCAT11((char)((int)((uint)param_3[1] * 0xd) >> 4),
                      (char)((int)((uint)*param_3 * 0xd) >> 4));
        local_414._0_3_ = CONCAT12((char)((int)((uint)param_3[2] * 0xd) >> 4),(undefined2)local_414)
        ;
        FUN_1000ba00((int)&local_414,0x10058920,param_1 + 0x10053400,0,1);
        FUN_1000ba00((int)&local_414,(int)puVar13,param_1 + 0x10053c00,0,1);
        local_414._0_2_ =
             CONCAT11((char)((int)((uint)param_3[1] * 3) >> 2),
                      (char)((int)((uint)*param_3 * 3) >> 2));
        local_414._0_3_ = CONCAT12((char)((int)((uint)param_3[2] * 3) >> 2),(undefined2)local_414);
        FUN_1000ba00((int)&local_414,0x10058920,param_1 + 0x10053300,0,1);
        FUN_1000ba00((int)&local_414,(int)puVar13,param_1 + 0x10053b00,0,1);
        local_414._0_2_ =
             CONCAT11((char)((int)((uint)param_3[1] * 0xb) >> 4),
                      (char)((int)((uint)*param_3 * 0xb) >> 4));
        local_414._0_3_ = CONCAT12((char)((int)((uint)param_3[2] * 0xb) >> 4),(undefined2)local_414)
        ;
        FUN_1000ba00((int)&local_414,0x10058920,param_1 + 0x10053200,0,1);
        FUN_1000ba00((int)&local_414,(int)puVar13,param_1 + 0x10053a00,0,1);
        local_414._0_2_ =
             CONCAT11((char)((int)((uint)param_3[1] * 5) >> 3),
                      (char)((int)((uint)*param_3 * 5) >> 3));
        local_414._0_3_ = CONCAT12((char)((int)((uint)param_3[2] * 5) >> 3),(undefined2)local_414);
        FUN_1000ba00((int)&local_414,0x10058920,param_1 + 0x10053100,0,1);
        FUN_1000ba00((int)&local_414,(int)puVar13,param_1 + 0x10053900,0,1);
        local_414._0_2_ =
             CONCAT11((char)((int)((uint)param_3[1] * 9) >> 4),
                      (char)((int)((uint)*param_3 * 9) >> 4));
        local_414._0_3_ = CONCAT12((char)((int)((uint)param_3[2] * 9) >> 4),(undefined2)local_414);
        FUN_1000ba00((int)&local_414,0x10058920,(int)(&DAT_10053000 + param_1),0,1);
        FUN_1000ba00((int)&local_414,(int)puVar13,param_1 + 0x10053800,0,1);
        param_3 = param_3 + 3;
        (&DAT_10054160)[param_1] = (&DAT_10053000)[param_1 + DAT_10056308 * 0x100];
        param_1 = param_1 + 1;
      } while (param_1 < local_410);
    }
  }
  return;
}

/* 1000a200  FUN_1000a200  (analyzer) */
void __cdecl FUN_1000a200(undefined4 param_1)

{
  int iVar1;
  undefined4 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  undefined4 *puVar7;
  uint uVar8;
  undefined4 *puVar9;
  undefined4 *puVar10;
  int local_e4;
  int *local_e0;
  int local_d8;
  uint local_d4;
  int local_d0;
  undefined4 local_cc;
  undefined2 local_c8;
  undefined2 local_c6;
  undefined4 local_c4;
  undefined4 local_c0;
  undefined4 local_bc;
  undefined4 local_b8;
  undefined4 local_b4;
  undefined4 local_b0;
  LONG LStack_ac;
  int iStack_a8;
  LONG LStack_a4;
  int iStack_a0;
  tagRECT tStack_9c;
  LONG LStack_8c;
  int iStack_88;
  LONG LStack_84;
  int iStack_80;
  tagRECT tStack_7c;
  undefined4 local_6c [4];
  undefined4 *puStack_5c;
  
  iVar4 = DAT_100580cc;
  iVar1 = DAT_100580c8;
  local_e0 = DAT_10059670;
  if ((DAT_100292b0 & 0x8000000) != 0) {
    local_d8 = DAT_100580cc;
    if (DAT_100273e4 == 0) {
      if (DAT_1002929c == (HGDIOBJ)0x0) {
        local_d4 = 0x28;
        local_d0 = 0x32;
        local_cc = 0x32;
        local_c8 = 1;
        local_c6 = 8;
        local_c4 = 0;
        local_c0 = 0;
        local_bc = 0;
        local_b8 = 0;
        local_b4 = 0;
        local_b0 = 0;
        DAT_100292e8 = (undefined4 *)0x0;
        (*DAT_1002927c)(&local_d4);
        local_b8 = 0x100;
        local_b4 = 0x100;
        uVar6 = local_d0 * iVar4 >> 0x1f;
        uVar8 = iVar1 + 3U & 0xfffffffc;
        local_d0 = -((local_d0 * iVar4 ^ uVar6) - uVar6);
        local_d4 = uVar8;
        DAT_1002929c = (HGDIOBJ)(*DAT_10029280)(DAT_10029290,&local_d8,0);
        if (DAT_1002929c != (HGDIOBJ)0x0) {
          DAT_100292e8 = (undefined4 *)(*DAT_10029284)(DAT_1002929c,0);
          DAT_10057a80 = uVar8;
        }
      }
    }
    else if (DAT_1005967c == 0) {
      if ((DAT_100292e4 == (int *)0x0) && (DAT_10059670 != (int *)0x0)) {
        puVar2 = local_6c;
        for (iVar5 = 0x1b; iVar5 != 0; iVar5 = iVar5 + -1) {
          *puVar2 = 0;
          puVar2 = puVar2 + 1;
        }
        DAT_100292e8 = (undefined4 *)0x0;
        local_6c[0] = 0x6c;
        iVar5 = FUN_10005640(local_6c,DAT_10059670);
        if ((iVar5 == 0) && (iVar5 = FUN_10005610((int)local_6c,&DAT_100292e4), iVar5 == 0)) {
          puVar2 = local_6c;
          for (iVar5 = 0x1b; iVar5 != 0; iVar5 = iVar5 + -1) {
            *puVar2 = 0;
            puVar2 = puVar2 + 1;
          }
          local_6c[0] = 0x6c;
          (**(code **)(*DAT_100292e4 + 100))(DAT_100292e4,0,local_6c,0,0);
          DAT_10057a80 = tStack_7c.bottom;
          DAT_100292e8 = puStack_5c;
          (**(code **)(*DAT_100292e4 + 0x80))(DAT_100292e4,0);
        }
      }
      if (DAT_100292e4 != (int *)0x0) {
        local_e0 = DAT_100292e4;
      }
    }
    else {
      DAT_100292e8 = (undefined4 *)0x0;
    }
    if (DAT_100292e8 != (undefined4 *)0x0) {
      local_e4 = 2;
      puVar2 = DAT_100292e8;
      puVar7 = DAT_10029564;
      uVar6 = DAT_10057a80;
      iVar5 = iVar4 + 1;
      do {
        iVar5 = iVar5 >> 1;
        if (0 < iVar5) {
          do {
            uVar8 = (DAT_100580c4 >> 3) * iVar1;
            puVar9 = puVar7;
            puVar10 = puVar2;
            for (uVar6 = uVar8 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
              *puVar10 = *puVar9;
              puVar9 = puVar9 + 1;
              puVar10 = puVar10 + 1;
            }
            for (uVar8 = uVar8 & 3; uVar8 != 0; uVar8 = uVar8 - 1) {
              *(undefined1 *)puVar10 = *(undefined1 *)puVar9;
              puVar9 = (undefined4 *)((int)puVar9 + 1);
              puVar10 = (undefined4 *)((int)puVar10 + 1);
            }
            puVar7 = (undefined4 *)((int)puVar7 + DAT_100562ec);
            iVar5 = iVar5 + -1;
            puVar2 = (undefined4 *)((int)puVar2 + DAT_10057a80 * 2);
          } while (iVar5 != 0);
          iVar4 = local_d8;
          uVar6 = DAT_10057a80;
        }
        puVar2 = (undefined4 *)((int)DAT_100292e8 + uVar6);
        local_e4 = local_e4 + -1;
        iVar5 = iVar4;
      } while (local_e4 != 0);
    }
  }
  if (DAT_100273e4 == 0) {
    if (((DAT_100292b0 & 0x8000000) != 0) && (DAT_1002929c != (HGDIOBJ)0x0)) {
      SelectObject(DAT_10029290,DAT_1002929c);
      puVar3 = &DAT_100580e0;
      if (DAT_10027590 == 0) {
        puVar3 = &DAT_10058e40;
      }
      (*DAT_1002928c)(DAT_10029290,0,0x100,puVar3);
    }
    (*DAT_10029288)(param_1,0,0,(int)DAT_100273c0,(int)DAT_100273c2,DAT_10029290,0,0);
    if (((DAT_100292b0 & 0x8000000) != 0) && (DAT_10029294 != (HGDIOBJ)0x0)) {
      SelectObject(DAT_10029290,DAT_10029294);
      puVar3 = &DAT_100580e0;
      if (DAT_10027590 == 0) {
        puVar3 = &DAT_10058e40;
      }
      (*DAT_1002928c)(DAT_10029290,0,0x100,puVar3);
      return;
    }
  }
  else {
    SetRect(&tStack_7c,0,0,DAT_10059688,DAT_1005968c);
    SetRect(&tStack_9c,DAT_100596a0,DAT_100596a4,DAT_10059688 + DAT_100596a0,
            DAT_100596a4 + DAT_1005968c);
    if (((DAT_100292b0 & 0x8000000) == 0) || (DAT_1005967c == 0)) {
      DAT_10059654 = (**(code **)(*DAT_1005966c + 0x14))
                               (DAT_1005966c,&tStack_9c,local_e0,&tStack_7c,0x1000000,0);
      if (DAT_10059654 != -0x7789fe3e) {
        return;
      }
    }
    else {
      LStack_ac = tStack_7c.left;
      LStack_8c = tStack_9c.left;
      LStack_a4 = tStack_7c.right;
      LStack_84 = tStack_9c.right;
      iStack_a8 = 0;
      if (tStack_7c.bottom < 1) {
        return;
      }
      while( true ) {
        iVar1 = iStack_a8 + 1;
        iVar4 = (int)(tStack_7c.bottom + 1U) / 2;
        if (iStack_a8 < iVar4) {
          iStack_88 = iStack_a8 * 2;
        }
        else {
          iStack_88 = (iStack_a8 - iVar4) * 2 + 1;
        }
        iStack_88 = iStack_88 + tStack_9c.top;
        iStack_80 = iStack_88 + 1;
        iStack_a0 = iVar1;
        DAT_10059654 = (**(code **)(*DAT_1005966c + 0x14))
                                 (DAT_1005966c,&LStack_8c,DAT_10059670,&LStack_ac,0x1000000,0);
        if (DAT_10059654 == -0x7789fe3e) break;
        iStack_a8 = iVar1;
        if (tStack_7c.bottom <= iVar1) {
          return;
        }
      }
    }
    (**(code **)(*DAT_1005966c + 0x6c))(DAT_1005966c);
    (**(code **)(*DAT_10059670 + 0x6c))(DAT_10059670);
    FUN_100065c0();
  }
  return;
}

/* 1000a6b0  SelectDistanceObjects  (inferred) */
int __cdecl SelectDistanceObjects(int param_1)

{
  ushort uVar1;
  int iVar2;
  undefined4 in_EAX;
  int iVar3;
  uint uVar4;
  int iVar5;
  short sVar6;
  int iVar7;
  short sVar8;
  undefined1 local_14 [2];
  undefined1 local_12 [2];
  int local_10;
  int local_c;
  int local_8;
  int local_4;
  
  iVar5 = param_1;
  iVar3 = FUN_10001170(CONCAT22((short)((uint)in_EAX >> 0x10),*(undefined2 *)(param_1 + 6)),4);
  if ((iVar3 == 0) || (*(short *)(iVar5 + 6) == *(short *)(iVar3 + 0xc))) {
    return iVar5;
  }
  local_10 = *(int *)(iVar5 + 0x1a) >> 1;
  local_c = *(int *)(iVar5 + 0x1e) >> 1;
  local_8 = *(int *)(iVar5 + 0x22) >> 1;
  FUN_10001110(&local_10,&local_c,&local_8,
               CONCAT22((short)((uint)iVar3 >> 0x10),*(short *)(iVar5 + 6)),0,local_12,local_14,
               &param_1);
  local_10 = local_10 - *(int *)(*(int *)(DAT_1005b75c + 0x194) + 0x36);
  local_c = local_c - *(int *)(*(int *)(DAT_1005b75c + 0x194) + 0x3a);
  local_8 = local_8 - *(int *)(*(int *)(DAT_1005b75c + 0x194) + 0x3e);
  if (local_10 < 0) {
    local_10 = -local_10;
  }
  iVar7 = local_c;
  if (local_c < 0) {
    iVar7 = -local_c;
  }
  iVar2 = local_8;
  if (local_8 < 0) {
    iVar2 = -local_8;
  }
  local_10 = local_10 + iVar7 + iVar2;
  sVar8 = *(short *)(*(int *)(DAT_1005b75c + 0x194) + 0x34);
  if (sVar8 < 0x4000) {
    do {
      sVar8 = sVar8 * 2;
      local_10 = local_10 >> 1;
    } while (sVar8 < 0x4000);
  }
  sVar8 = **(short **)(DAT_1005b75c + 0x414);
  if (sVar8 < 0) {
    iVar7 = -(int)sVar8;
    do {
      local_10 = local_10 * 5 >> 2;
      iVar7 = iVar7 + -1;
    } while (iVar7 != 0);
  }
  else {
    sVar6 = 0;
    if (0 < sVar8) {
      do {
        local_10 = (local_10 << 2) / 5;
        sVar6 = sVar6 + 1;
      } while (sVar6 < **(short **)(DAT_1005b75c + 0x414));
    }
  }
  local_4 = *(int *)(iVar5 + 0x10);
  uVar4 = (uint)*(ushort *)(iVar5 + 6);
  iVar7 = 0;
  if (iVar5 != 0) {
    while (sVar8 = (short)uVar4, sVar8 != 0) {
      if ((iVar7 == 0) &&
         (((iVar3 == 0 || (local_10 < *(int *)(iVar3 + 4))) ||
          ((local_10 < *(int *)(iVar3 + 8) && ((*(uint *)(iVar5 + 0x3e) & 0x2000000) == 0)))))) {
        uVar4 = *(uint *)(iVar5 + 0x3e) & 0xfdffffff;
        iVar7 = iVar5;
      }
      else {
        uVar4 = *(uint *)(iVar5 + 0x3e) | 0x2000000;
      }
      *(uint *)(iVar5 + 0x3e) = uVar4;
      if (iVar3 == 0) {
        return iVar7;
      }
      uVar1 = *(ushort *)(iVar3 + 0xc);
      uVar4 = CONCAT22((short)(uVar4 >> 0x10),uVar1);
      if ((int)sVar8 == (uint)uVar1) {
        return iVar7;
      }
      if (uVar1 == 0) {
        return iVar7;
      }
      iVar5 = FUN_10001170(uVar4,0);
      if (iVar5 == 0) {
        return iVar7;
      }
      if (*(int *)(iVar5 + 0x10) != local_4) {
        return 0;
      }
      iVar3 = FUN_10001170(uVar4,4);
    }
  }
  return iVar7;
}

/* 1000a8b0  FUN_1000a8b0  (analyzer) */
void FUN_1000a8b0(void)

{
  int iVar1;
  
  iVar1 = DAT_10056930 * 0x40;
  *(undefined4 *)(&DAT_1005699c + iVar1) = 0x3f800000;
  *(undefined4 *)(&DAT_10056988 + iVar1) = 0x3f800000;
  *(undefined4 *)(&DAT_10056974 + iVar1) = 0x3f800000;
  *(undefined4 *)(&DAT_10056960 + iVar1) = 0x3f800000;
  *(undefined4 *)(&DAT_1005698c + iVar1) = 0;
  *(undefined4 *)(&DAT_1005697c + iVar1) = 0;
  *(undefined4 *)(&DAT_1005696c + iVar1) = 0;
  *(undefined4 *)(&DAT_10056998 + iVar1) = 0;
  *(undefined4 *)(&DAT_10056978 + iVar1) = 0;
  *(undefined4 *)(&DAT_10056968 + iVar1) = 0;
  *(undefined4 *)(&DAT_10056994 + iVar1) = 0;
  *(undefined4 *)(&DAT_10056984 + iVar1) = 0;
  *(undefined4 *)(&DAT_10056964 + iVar1) = 0;
  *(undefined4 *)(&DAT_10056990 + iVar1) = 0;
  *(undefined4 *)(&DAT_10056980 + iVar1) = 0;
  *(undefined4 *)(&DAT_10056970 + iVar1) = 0;
  return;
}

/* 1000a900  FUN_1000a900  (analyzer) */
void __cdecl FUN_1000a900(short param_1,short param_2,short param_3)

{
  float fVar1;
  int iVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  float10 fVar6;
  float10 fVar7;
  float local_40 [4];
  float local_30;
  float local_2c;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  
  if (param_3 != 0) {
    iVar2 = DAT_10056930 * 0x40;
    pfVar4 = (float *)(&DAT_10056960 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_3 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_3 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_10056960 + iVar2) =
         (float)((float10)local_40[0] * fVar7 + (float10)local_30 * (float10)fVar1);
    *(float *)(&DAT_10056970 + iVar2) =
         (float)((float10)local_30 * fVar7 - (float10)local_40[0] * (float10)fVar1);
    *(float *)(&DAT_10056964 + iVar2) =
         (float)((float10)local_40[1] * fVar7 + (float10)local_2c * (float10)fVar1);
    *(float *)(&DAT_10056974 + iVar2) =
         (float)((float10)local_2c * fVar7 - (float10)local_40[1] * (float10)fVar1);
    *(float *)(&DAT_10056968 + iVar2) =
         (float)((float10)local_40[2] * fVar7 + (float10)local_28 * (float10)fVar1);
    *(float *)(&DAT_10056978 + iVar2) =
         (float)((float10)local_28 * fVar7 - (float10)local_40[2] * (float10)fVar1);
    *(float *)(&DAT_1005696c + iVar2) =
         (float)((float10)local_40[3] * fVar7 + (float10)local_24 * (float10)fVar1);
    *(float *)(&DAT_1005697c + iVar2) =
         (float)((float10)local_24 * fVar7 - (float10)local_40[3] * (float10)fVar1);
  }
  if (param_1 != 0) {
    iVar2 = DAT_10056930 * 0x40;
    pfVar4 = (float *)(&DAT_10056960 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_1 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_1 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_10056970 + iVar2) =
         (float)((float10)local_30 * fVar7 + (float10)local_20 * (float10)fVar1);
    *(float *)(&DAT_10056980 + iVar2) =
         (float)((float10)local_20 * fVar7 - (float10)local_30 * (float10)fVar1);
    *(float *)(&DAT_10056974 + iVar2) =
         (float)((float10)local_2c * fVar7 + (float10)local_1c * (float10)fVar1);
    *(float *)(&DAT_10056984 + iVar2) =
         (float)((float10)local_1c * fVar7 - (float10)local_2c * (float10)fVar1);
    *(float *)(&DAT_10056978 + iVar2) =
         (float)((float10)local_28 * fVar7 + (float10)local_18 * (float10)fVar1);
    *(float *)(&DAT_10056988 + iVar2) =
         (float)((float10)local_18 * fVar7 - (float10)local_28 * (float10)fVar1);
    *(float *)(&DAT_1005697c + iVar2) =
         (float)((float10)local_24 * fVar7 + (float10)local_14 * (float10)fVar1);
    *(float *)(&DAT_1005698c + iVar2) =
         (float)((float10)local_14 * fVar7 - (float10)local_24 * (float10)fVar1);
  }
  if (param_2 != 0) {
    iVar2 = DAT_10056930 * 0x40;
    pfVar4 = (float *)(&DAT_10056960 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_2 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_2 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_10056960 + iVar2) =
         (float)((float10)local_40[0] * fVar7 - (float10)local_20 * (float10)fVar1);
    *(float *)(&DAT_10056980 + iVar2) =
         (float)((float10)local_20 * fVar7 + (float10)local_40[0] * (float10)fVar1);
    *(float *)(&DAT_10056964 + iVar2) =
         (float)((float10)local_40[1] * fVar7 - (float10)local_1c * (float10)fVar1);
    *(float *)(&DAT_10056984 + iVar2) =
         (float)((float10)local_1c * fVar7 + (float10)local_40[1] * (float10)fVar1);
    *(float *)(&DAT_10056968 + iVar2) =
         (float)((float10)local_40[2] * fVar7 - (float10)local_18 * (float10)fVar1);
    *(float *)(&DAT_10056988 + iVar2) =
         (float)((float10)local_18 * fVar7 + (float10)local_40[2] * (float10)fVar1);
    *(float *)(&DAT_1005696c + iVar2) =
         (float)((float10)local_40[3] * fVar7 - (float10)local_14 * (float10)fVar1);
    *(float *)(&DAT_1005698c + iVar2) =
         (float)((float10)local_14 * fVar7 + (float10)local_40[3] * (float10)fVar1);
  }
  return;
}

/* 1000ac60  FUN_1000ac60  (analyzer) */
void __cdecl FUN_1000ac60(short param_1,short param_2,short param_3)

{
  float fVar1;
  int iVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  float10 fVar6;
  float10 fVar7;
  float local_40 [4];
  float local_30;
  float local_2c;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  
  if (param_2 != 0) {
    iVar2 = DAT_10056930 * 0x40;
    pfVar4 = (float *)(&DAT_10056960 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_2 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_2 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_10056960 + iVar2) =
         (float)((float10)local_40[0] * fVar7 - (float10)local_20 * (float10)fVar1);
    *(float *)(&DAT_10056980 + iVar2) =
         (float)((float10)local_20 * fVar7 + (float10)local_40[0] * (float10)fVar1);
    *(float *)(&DAT_10056964 + iVar2) =
         (float)((float10)local_40[1] * fVar7 - (float10)local_1c * (float10)fVar1);
    *(float *)(&DAT_10056984 + iVar2) =
         (float)((float10)local_1c * fVar7 + (float10)local_40[1] * (float10)fVar1);
    *(float *)(&DAT_10056968 + iVar2) =
         (float)((float10)local_40[2] * fVar7 - (float10)local_18 * (float10)fVar1);
    *(float *)(&DAT_10056988 + iVar2) =
         (float)((float10)local_18 * fVar7 + (float10)local_40[2] * (float10)fVar1);
    *(float *)(&DAT_1005696c + iVar2) =
         (float)((float10)local_40[3] * fVar7 - (float10)local_14 * (float10)fVar1);
    *(float *)(&DAT_1005698c + iVar2) =
         (float)((float10)local_14 * fVar7 + (float10)local_40[3] * (float10)fVar1);
  }
  if (param_1 != 0) {
    iVar2 = DAT_10056930 * 0x40;
    pfVar4 = (float *)(&DAT_10056960 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_1 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_1 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_10056970 + iVar2) =
         (float)((float10)local_30 * fVar7 + (float10)local_20 * (float10)fVar1);
    *(float *)(&DAT_10056980 + iVar2) =
         (float)((float10)local_20 * fVar7 - (float10)local_30 * (float10)fVar1);
    *(float *)(&DAT_10056974 + iVar2) =
         (float)((float10)local_2c * fVar7 + (float10)local_1c * (float10)fVar1);
    *(float *)(&DAT_10056984 + iVar2) =
         (float)((float10)local_1c * fVar7 - (float10)local_2c * (float10)fVar1);
    *(float *)(&DAT_10056978 + iVar2) =
         (float)((float10)local_28 * fVar7 + (float10)local_18 * (float10)fVar1);
    *(float *)(&DAT_10056988 + iVar2) =
         (float)((float10)local_18 * fVar7 - (float10)local_28 * (float10)fVar1);
    *(float *)(&DAT_1005697c + iVar2) =
         (float)((float10)local_24 * fVar7 + (float10)local_14 * (float10)fVar1);
    *(float *)(&DAT_1005698c + iVar2) =
         (float)((float10)local_14 * fVar7 - (float10)local_24 * (float10)fVar1);
  }
  if (param_3 != 0) {
    iVar2 = DAT_10056930 * 0x40;
    pfVar4 = (float *)(&DAT_10056960 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_3 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_3 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_10056960 + iVar2) =
         (float)((float10)local_40[0] * fVar7 + (float10)local_30 * (float10)fVar1);
    *(float *)(&DAT_10056970 + iVar2) =
         (float)((float10)local_30 * fVar7 - (float10)local_40[0] * (float10)fVar1);
    *(float *)(&DAT_10056964 + iVar2) =
         (float)((float10)local_40[1] * fVar7 + (float10)local_2c * (float10)fVar1);
    *(float *)(&DAT_10056974 + iVar2) =
         (float)((float10)local_2c * fVar7 - (float10)local_40[1] * (float10)fVar1);
    *(float *)(&DAT_10056968 + iVar2) =
         (float)((float10)local_40[2] * fVar7 + (float10)local_28 * (float10)fVar1);
    *(float *)(&DAT_10056978 + iVar2) =
         (float)((float10)local_28 * fVar7 - (float10)local_40[2] * (float10)fVar1);
    *(float *)(&DAT_1005696c + iVar2) =
         (float)((float10)local_40[3] * fVar7 + (float10)local_24 * (float10)fVar1);
    *(float *)(&DAT_1005697c + iVar2) =
         (float)((float10)local_24 * fVar7 - (float10)local_40[3] * (float10)fVar1);
  }
  return;
}

/* 1000afc0  FUN_1000afc0  (analyzer) */
void __cdecl FUN_1000afc0(float param_1,float param_2,float param_3)

{
  int iVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  float local_40 [4];
  float local_30;
  float local_2c;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  float local_4;
  
  iVar1 = DAT_10056930 * 0x40;
  pfVar3 = (float *)(&DAT_10056960 + iVar1);
  pfVar4 = local_40;
  for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + 1;
    pfVar4 = pfVar4 + 1;
  }
  *(float *)(&DAT_10056990 + iVar1) =
       local_30 * param_2 + local_20 * param_3 + local_40[0] * param_1 + local_10;
  *(float *)(&DAT_10056994 + iVar1) =
       local_2c * param_2 + local_1c * param_3 + local_40[1] * param_1 + local_c;
  *(float *)(&DAT_10056998 + iVar1) =
       local_28 * param_2 + local_18 * param_3 + local_40[2] * param_1 + local_8;
  *(float *)(&DAT_1005699c + iVar1) =
       local_24 * param_2 + local_14 * param_3 + local_40[3] * param_1 + local_4;
  return;
}

/* 1000b0a0  FUN_1000b0a0  (analyzer) */
void __cdecl FUN_1000b0a0(float *param_1)

{
  int iVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  float local_40 [4];
  float local_30;
  float local_2c;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  float local_4;
  
  iVar2 = DAT_10056930 * 0x40;
  pfVar3 = (float *)(&DAT_10056960 + iVar2);
  pfVar4 = local_40;
  for (iVar1 = 0x10; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + 1;
    pfVar4 = pfVar4 + 1;
  }
  *(float *)(&DAT_10056960 + iVar2) =
       *param_1 * local_40[0] +
       local_10 * param_1[3] + local_20 * param_1[2] + local_30 * param_1[1];
  *(float *)(&DAT_10056970 + iVar2) =
       local_30 * param_1[5] +
       local_40[0] * param_1[4] + local_10 * param_1[7] + local_20 * param_1[6];
  *(float *)(&DAT_10056980 + iVar2) =
       local_10 * param_1[0xb] +
       local_20 * param_1[10] + local_30 * param_1[9] + local_40[0] * param_1[8];
  *(float *)(&DAT_10056990 + iVar2) =
       local_10 * param_1[0xf] +
       local_20 * param_1[0xe] + local_30 * param_1[0xd] + local_40[0] * param_1[0xc];
  *(float *)(&DAT_10056964 + iVar2) =
       *param_1 * local_40[1] + local_c * param_1[3] + local_1c * param_1[2] + local_2c * param_1[1]
  ;
  *(float *)(&DAT_10056974 + iVar2) =
       local_2c * param_1[5] +
       local_40[1] * param_1[4] + local_c * param_1[7] + local_1c * param_1[6];
  *(float *)(&DAT_10056984 + iVar2) =
       local_c * param_1[0xb] +
       local_1c * param_1[10] + local_2c * param_1[9] + local_40[1] * param_1[8];
  *(float *)(&DAT_10056994 + iVar2) =
       local_c * param_1[0xf] +
       local_1c * param_1[0xe] + local_2c * param_1[0xd] + local_40[1] * param_1[0xc];
  *(float *)(&DAT_10056968 + iVar2) =
       *param_1 * local_40[2] + local_8 * param_1[3] + local_18 * param_1[2] + local_28 * param_1[1]
  ;
  *(float *)(&DAT_10056978 + iVar2) =
       local_28 * param_1[5] +
       local_40[2] * param_1[4] + local_8 * param_1[7] + local_18 * param_1[6];
  *(float *)(&DAT_10056988 + iVar2) =
       local_8 * param_1[0xb] +
       local_18 * param_1[10] + local_28 * param_1[9] + local_40[2] * param_1[8];
  *(float *)(&DAT_10056998 + iVar2) =
       local_8 * param_1[0xf] +
       local_18 * param_1[0xe] + local_28 * param_1[0xd] + local_40[2] * param_1[0xc];
  *(float *)(&DAT_1005696c + iVar2) =
       *param_1 * local_40[3] + local_4 * param_1[3] + local_14 * param_1[2] + local_24 * param_1[1]
  ;
  *(float *)(&DAT_1005697c + iVar2) =
       local_24 * param_1[5] +
       local_40[3] * param_1[4] + local_4 * param_1[7] + local_14 * param_1[6];
  *(float *)(&DAT_1005698c + iVar2) =
       local_4 * param_1[0xb] +
       local_14 * param_1[10] + local_24 * param_1[9] + local_40[3] * param_1[8];
  *(float *)(&DAT_1005699c + iVar2) =
       local_4 * param_1[0xf] +
       local_14 * param_1[0xe] + local_24 * param_1[0xd] + local_40[3] * param_1[0xc];
  return;
}

/* 1000b3f0  FUN_1000b3f0  (analyzer) */
void FUN_1000b3f0(void)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  if (DAT_10056930 < 0x1f) {
    puVar2 = (undefined4 *)(&DAT_10056960 + DAT_10056930 * 0x40);
    puVar3 = (undefined4 *)(&DAT_100569a0 + DAT_10056930 * 0x40);
    for (iVar1 = 0x10; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar3 = *puVar2;
      puVar2 = puVar2 + 1;
      puVar3 = puVar3 + 1;
    }
    DAT_10056930 = DAT_10056930 + 1;
  }
  return;
}

/* 1000b420  FUN_1000b420  (analyzer) */
void FUN_1000b420(void)

{
  if (0 < DAT_10056930) {
    DAT_10056930 = DAT_10056930 + -1;
  }
  return;
}

/* 1000b430  FUN_1000b430  (analyzer) */
undefined * FUN_1000b430(void)

{
  return &DAT_10056960 + DAT_10056930 * 0x40;
}

/* 1000b440  FUN_1000b440  (analyzer) */
void __fastcall FUN_1000b440(undefined4 param_1,int param_2,int param_3,int param_4)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int local_2c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  int local_4;
  
  do {
    iVar2 = param_4;
    if ((iVar2 == 0) || (iVar6 = 0, *(short *)(iVar2 + 4) == 0)) {
      return;
    }
    iVar4 = *(int *)(iVar2 + 6);
    param_4 = *(int *)(iVar2 + 10);
    iVar3 = FUN_10001170(CONCAT22((short)((uint)param_2 >> 0x10),*(undefined2 *)(iVar4 + 6)),0x1b);
    local_c = *(int *)(iVar4 + 0x26);
    if (iVar3 == 0) {
      local_8 = *(int *)(iVar4 + 0x2a);
      local_4 = *(int *)(iVar4 + 0x2e);
      local_18 = *(int *)(iVar4 + 0x1a) + local_c;
      local_14 = *(int *)(iVar4 + 0x1e) + local_8;
      local_10 = *(int *)(iVar4 + 0x22) + local_4;
    }
    else {
      local_c = local_c + *(int *)(iVar3 + 4);
      local_4 = *(int *)(iVar4 + 0x2e) + *(int *)(iVar3 + 0xc);
      local_18 = *(int *)(iVar3 + 0x10) + local_c;
      local_8 = *(int *)(iVar4 + 0x2a) + *(int *)(iVar3 + 8);
      local_14 = *(int *)(iVar3 + 0x14) + local_8;
      local_10 = *(int *)(iVar3 + 0x18) + local_4;
    }
    iVar5 = 0;
    iVar3 = 0;
    bVar1 = false;
    local_2c = 0;
    iVar4 = param_3;
    if (param_3 != 0) {
      do {
        local_2c = iVar4;
        iVar4 = *(int *)(local_2c + 6);
        if (iVar4 == 0) {
LAB_1000b5c9:
          iVar4 = *(int *)(local_2c + 10);
        }
        else {
          iVar3 = iVar3 + *(int *)(iVar4 + 0x26);
          iVar6 = iVar6 + *(int *)(iVar4 + 0x2a);
          iVar5 = iVar5 + *(int *)(iVar4 + 0x2e);
          if ((((local_c < iVar3) || (local_8 < iVar6)) || (local_4 < iVar5)) ||
             (((*(int *)(iVar4 + 0x1a) + iVar3 < local_18 ||
               (*(int *)(iVar4 + 0x1e) + iVar6 < local_14)) ||
              (*(int *)(iVar4 + 0x22) + iVar5 < local_10)))) {
            if (((local_18 <= iVar3) || (local_14 <= iVar6)) ||
               ((local_10 <= iVar5 ||
                (((*(int *)(iVar4 + 0x1a) + iVar3 <= local_c ||
                  (*(int *)(iVar4 + 0x1e) + iVar6 <= local_8)) ||
                 (*(int *)(iVar4 + 0x22) + iVar5 <= local_4)))))) {
              iVar3 = iVar3 - *(int *)(iVar4 + 0x26);
              iVar6 = iVar6 - *(int *)(iVar4 + 0x2a);
              iVar5 = iVar5 - *(int *)(iVar4 + 0x2e);
              goto LAB_1000b5c9;
            }
            iVar6 = *(int *)(local_2c + 10);
            *(int *)(local_2c + 10) = iVar2;
            *(int *)(iVar2 + 10) = iVar6;
            if (iVar6 != 0) {
              *(int *)(iVar6 + 0xe) = iVar2;
            }
            *(int *)(iVar2 + 0xe) = local_2c;
            bVar1 = true;
            goto LAB_1000b610;
          }
          iVar4 = *(int *)(local_2c + 0x12);
          if (iVar4 == 0) {
            bVar1 = true;
            *(int *)(local_2c + 0x12) = iVar2;
            *(undefined4 *)(iVar2 + 0xe) = 0;
            *(undefined4 *)(iVar2 + 10) = 0;
            goto LAB_1000b610;
          }
        }
      } while (iVar4 != 0);
      bVar1 = false;
    }
LAB_1000b610:
    param_2 = iVar2;
    if (!bVar1) {
      if (local_2c != 0) {
        *(int *)(local_2c + 10) = iVar2;
        *(int *)(iVar2 + 0xe) = local_2c;
      }
      *(undefined4 *)(iVar2 + 10) = 0;
    }
  } while( true );
}

/* 1000b650  FUN_1000b650  (analyzer) */
void __fastcall FUN_1000b650(short *param_1)

{
  bool bVar1;
  short sVar2;
  undefined2 extraout_var;
  short *psVar3;
  int extraout_ECX;
  undefined2 extraout_var_00;
  int iVar4;
  short *psVar5;
  undefined2 extraout_var_01;
  
  bVar1 = true;
  if (((DAT_100273e8 & 0x20) != 0) && (DAT_1005a480 == 0)) {
    bVar1 = false;
  }
  if (('\x03' < **(char **)(DAT_1005b75c + 0x328)) || (!bVar1)) {
    DAT_1005693c = (short *)0x0;
    DAT_10056938 = (short *)0x0;
    DAT_10056934 = 0;
  }
  else {
    DAT_10056938 = (short *)FUN_10001170((uint)DAT_10056944,0x1a);
    DAT_10056934 = FUN_10001170(CONCAT22(extraout_var,DAT_10056944),0x20);
    DAT_1005693c = (short *)FUN_10001170(CONCAT22(extraout_var_01,DAT_10056944),0x1c);
    if ((DAT_10056934 == 0) && (DAT_10056938 == (short *)0x0)) {
      psVar5 = (short *)0x0;
      sVar2 = *DAT_10056940;
      psVar3 = DAT_10056940;
      while (sVar2 != -1) {
        if (sVar2 == 9) {
          psVar5 = psVar3;
          DAT_10056938 = psVar3;
        }
        else if (sVar2 == 10) {
          param_1 = psVar3;
        }
        psVar3 = (short *)((int)psVar3 + (uint)(ushort)psVar3[1]);
        sVar2 = *psVar3;
      }
      if ((psVar5 != (short *)0x0) && (DAT_1005693c == (short *)0x0)) {
        DAT_1005693c = param_1;
      }
    }
  }
  if ((DAT_10056940 == *(short **)(*(int *)(DAT_1005b75c + 0x844) + 6)) ||
     (DAT_10056940 == (short *)&DAT_100286f8)) {
    DAT_1005692c = 0;
    sVar2 = *DAT_10056940;
    psVar5 = DAT_10056940;
    while (sVar2 != -1) {
      if (sVar2 == 3) {
        DAT_10056928 = psVar5 + -0x77fe;
      }
      psVar5 = (short *)((int)psVar5 + (uint)(ushort)psVar5[1]);
      sVar2 = *psVar5;
    }
  }
  else {
    iVar4 = DAT_1005b75c;
    if (((DAT_100292b0 & 0x200) != 0) && (DAT_1002932c == '\0')) {
      DAT_1005692c = FUN_10001170(CONCAT22((short)(DAT_100292b0 >> 0x10),DAT_10056944),0x17);
      iVar4 = extraout_ECX;
      if (DAT_1005692c != 0) {
        DAT_10056928 = (short *)(DAT_1005692c + 4);
        return;
      }
    }
    DAT_10056928 = (short *)FUN_10001170(CONCAT22((short)((uint)iVar4 >> 0x10),DAT_10056944),10);
    if ((DAT_10056928 != (short *)0x0) && (DAT_1002932c == '\0')) {
      if ((DAT_10056948 == 0) ||
         (iVar4 = (int)*(short *)(DAT_10056948 + 8) >> 8,
         (int)(uint)*(ushort *)((int)DAT_10056928 + 6) < iVar4)) {
        DAT_10056928 = (short *)((int)DAT_10056928 + 8);
        return;
      }
      DAT_10056928 = (short *)((int)DAT_10056928 + 8 +
                              (uint)*(ushort *)((int)DAT_10056928 + 4) * (iVar4 + -1));
      return;
    }
    DAT_10056928 = (short *)FUN_10001170(CONCAT22(extraout_var_00,DAT_10056944),1);
    if ((DAT_10056928 != (short *)0x0) && (DAT_1002932c == '\0')) {
      DAT_10056928 = DAT_10056928 + 2;
      return;
    }
    sVar2 = *DAT_10056940;
    psVar5 = DAT_10056940;
    if (sVar2 != -1) {
      do {
        if (sVar2 == 3) {
          DAT_10056928 = psVar5 + 2;
        }
        else if (sVar2 == 8) {
          if (DAT_10056948 == 0) {
            DAT_10056928 = psVar5 + 4;
            return;
          }
          DAT_10056928 = (short *)((uint)(ushort)psVar5[2] *
                                   (((int)*(short *)(DAT_10056948 + 8) >> 8) + -1) + 8 + (int)psVar5
                                  );
          return;
        }
        psVar5 = (short *)((int)psVar5 + (uint)(ushort)psVar5[1]);
        sVar2 = *psVar5;
      } while (sVar2 != -1);
      return;
    }
  }
  return;
}

/* 1000b900  FUN_1000b900  (analyzer) */
uint __cdecl FUN_1000b900(uint param_1,int param_2)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  byte *pbVar8;
  byte *pbVar9;
  int iVar10;
  undefined4 uStack_4;
  
  uVar3 = param_1 & 0xff;
  pbVar9 = (byte *)**(undefined4 **)(DAT_1005b75c + 0x290);
  iVar10 = 0;
  uStack_4 = 0;
  pbVar8 = pbVar9 + uVar3 * 3;
  iVar7 = (uint)pbVar8[1] + (uint)pbVar8[2] + (uint)*pbVar8;
  if (param_2 != 0) {
    uVar6 = 0;
    pbVar8 = (byte *)((int)&DAT_10058920 + 1);
    do {
      iVar1 = uStack_4;
      if (uVar6 != uVar3) {
        iVar4 = (uint)pbVar8[1] + (uint)pbVar8[-1] + (uint)*pbVar8;
        uVar2 = iVar4 - iVar7;
        uVar5 = (int)uVar2 >> 0x1f;
        param_2 = (uVar2 ^ uVar5) - uVar5;
        if (iVar10 < param_2) {
          uStack_4 = uVar6 << 0x18;
          iVar1 = uStack_4;
          uStack_4._3_1_ = (undefined1)uVar6;
          if ((iVar4 == 0) || (iVar10 = param_2, iVar4 == 0x2fd)) goto LAB_1000b9e7;
        }
      }
      uStack_4 = iVar1;
      pbVar8 = pbVar8 + 4;
      uVar6 = uVar6 + 1;
      if (0xff < (int)uVar6) {
        return CONCAT31((int3)((uint)param_2 >> 8),uStack_4._3_1_);
      }
    } while( true );
  }
  uVar6 = 0;
  param_2 = 0;
  do {
    iVar1 = uStack_4;
    if (uVar6 != uVar3) {
      iVar4 = (uint)pbVar9[1] + (uint)pbVar9[2] + (uint)*pbVar9;
      uVar2 = iVar4 - iVar7;
      uVar5 = (int)uVar2 >> 0x1f;
      param_2 = (uVar2 ^ uVar5) - uVar5;
      if (iVar10 < param_2) {
        uStack_4 = uVar6 << 0x18;
        iVar1 = uStack_4;
        uStack_4._3_1_ = (undefined1)uVar6;
        if ((iVar4 == 0) || (iVar10 = param_2, iVar4 == 0x2fd)) break;
      }
    }
    uStack_4 = iVar1;
    pbVar9 = pbVar9 + 3;
    uVar6 = uVar6 + 1;
  } while ((int)uVar6 < 0x100);
LAB_1000b9e7:
  return CONCAT31((int3)((uint)param_2 >> 8),uStack_4._3_1_);
}

/* 1000ba00  FUN_1000ba00  (analyzer) */
void __cdecl FUN_1000ba00(int param_1,int param_2,int param_3,int param_4,int param_5)

{
  int iVar1;
  short sVar2;
  short sVar3;
  int iVar4;
  int iVar5;
  byte *pbVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  byte *pbVar11;
  uint local_20;
  uint local_1c;
  uint local_18;
  
  pbVar6 = (byte *)(param_4 * 3 + param_1);
  iVar1 = param_5 + param_4;
  sVar2 = (short)param_4;
  iVar5 = param_4;
  do {
    if (iVar1 <= sVar2) {
      return;
    }
    local_20 = (uint)*pbVar6;
    pbVar11 = pbVar6 + 2;
    local_1c = (uint)pbVar6[1];
    pbVar6 = pbVar6 + 3;
    local_18 = (uint)*pbVar11;
    iVar10 = 0x7fff;
    param_4 = 0;
    pbVar11 = (byte *)(param_2 + 2);
    do {
      uVar7 = (int)(pbVar11[-2] - local_20) >> 0x1f;
      uVar8 = (int)(*pbVar11 - local_18) >> 0x1f;
      uVar9 = (int)(pbVar11[-1] - local_1c) >> 0x1f;
      iVar4 = ((pbVar11[-1] - local_1c ^ uVar9) - uVar9) +
              ((pbVar11[-2] - local_20 ^ uVar7) - uVar7) + ((*pbVar11 - local_18 ^ uVar8) - uVar8);
      sVar3 = (short)iVar4;
      if (sVar3 < (short)iVar10) {
        *(undefined1 *)(param_3 + sVar2) = (undefined1)param_4;
        iVar10 = iVar4;
        if (sVar3 == 0) break;
      }
      pbVar11 = pbVar11 + 4;
      param_4 = param_4 + 1;
    } while ((short)param_4 < 0x100);
    iVar5 = iVar5 + 1;
    sVar2 = (short)iVar5;
  } while( true );
}

/* 1000bb20  FUN_1000bb20  (analyzer) */
void __cdecl FUN_1000bb20(int param_1,int param_2,int *param_3,int param_4,int param_5)

{
  undefined4 uVar1;
  byte *pbVar2;
  int iVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined2 *puVar6;
  undefined4 *puVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  
  iVar10 = DAT_100580c4;
  pbVar2 = (byte *)(param_5 * param_3[1] + param_4 + *param_3);
  iVar8 = param_3[2] - *param_3;
  iVar9 = param_3[3] - param_3[1];
  if (DAT_100580c4 == 8) {
    puVar4 = (undefined1 *)(param_2 * DAT_100562ec + param_1 + DAT_10029564);
    if (0 < iVar9) {
      do {
        if (0 < iVar8) {
          iVar10 = iVar8;
          do {
            if (*pbVar2 != 0) {
              *puVar4 = PTR_DAT_100274e8[*pbVar2];
            }
            puVar4 = puVar4 + 1;
            pbVar2 = pbVar2 + 1;
            iVar10 = iVar10 + -1;
          } while (iVar10 != 0);
        }
        puVar4 = puVar4 + (DAT_100562ec - iVar8);
        pbVar2 = pbVar2 + (param_5 - iVar8);
        iVar9 = iVar9 + -1;
      } while (iVar9 != 0);
      return;
    }
  }
  else {
    if (DAT_1005634c != 7) {
      DAT_1005634c = 7;
      iVar5 = 0;
      iVar3 = 0;
      do {
        *(undefined4 *)((int)&DAT_100563c0 + iVar3) = *(undefined4 *)((int)&DAT_10055ee0 + iVar3);
        iVar3 = iVar3 + 4;
        iVar5 = iVar5 + 1;
      } while (iVar5 < 0x100);
    }
    if (iVar10 == 0x10) {
      puVar6 = (undefined2 *)(DAT_10029564 + param_2 * DAT_100562ec + param_1 * 2);
      if (0 < iVar9) {
        do {
          if (0 < iVar8) {
            iVar10 = iVar8;
            do {
              if (*pbVar2 != 0) {
                *puVar6 = *(undefined2 *)(&DAT_100563c0 + *pbVar2);
              }
              puVar6 = puVar6 + 1;
              pbVar2 = pbVar2 + 1;
              iVar10 = iVar10 + -1;
            } while (iVar10 != 0);
          }
          puVar6 = (undefined2 *)((int)puVar6 + DAT_100562ec + iVar8 * -2);
          pbVar2 = pbVar2 + (param_5 - iVar8);
          iVar9 = iVar9 + -1;
        } while (iVar9 != 0);
        return;
      }
    }
    else if (iVar10 == 0x20) {
      puVar7 = (undefined4 *)(DAT_10029564 + param_2 * DAT_100562ec + param_1 * 4);
      if (0 < iVar9) {
        do {
          if (0 < iVar8) {
            iVar10 = iVar8;
            do {
              if (*pbVar2 != 0) {
                *puVar7 = (&DAT_100563c0)[*pbVar2];
              }
              puVar7 = puVar7 + 1;
              pbVar2 = pbVar2 + 1;
              iVar10 = iVar10 + -1;
            } while (iVar10 != 0);
          }
          puVar7 = (undefined4 *)((int)puVar7 + DAT_100562ec + iVar8 * -4);
          pbVar2 = pbVar2 + (param_5 - iVar8);
          iVar9 = iVar9 + -1;
        } while (iVar9 != 0);
        return;
      }
    }
    else if ((iVar10 == 0x18) &&
            (puVar6 = (undefined2 *)(param_1 * 3 + DAT_10029564 + param_2 * DAT_100562ec), 0 < iVar9
            )) {
      do {
        if (0 < iVar8) {
          iVar10 = iVar8;
          do {
            if (*pbVar2 != 0) {
              uVar1 = (&DAT_100563c0)[*pbVar2];
              *puVar6 = (short)uVar1;
              param_2._2_1_ = (undefined1)((uint)uVar1 >> 0x10);
              *(undefined1 *)(puVar6 + 1) = param_2._2_1_;
            }
            puVar6 = (undefined2 *)((int)puVar6 + 3);
            pbVar2 = pbVar2 + 1;
            iVar10 = iVar10 + -1;
          } while (iVar10 != 0);
        }
        puVar6 = (undefined2 *)((int)puVar6 + DAT_100562ec + iVar8 * -3);
        pbVar2 = pbVar2 + (param_5 - iVar8);
        iVar9 = iVar9 + -1;
      } while (iVar9 != 0);
    }
  }
  return;
}

/* 1000bd30  FUN_1000bd30  (analyzer) */
void __cdecl FUN_1000bd30(int param_1,UINT param_2,UINT param_3)

{
  byte *pbVar1;
  HDC hdc;
  UINT UVar2;
  int iVar3;
  undefined1 *puVar4;
  int iVar5;
  byte *pbVar6;
  undefined4 *puVar7;
  undefined1 *puVar8;
  PALETTEENTRY *pPVar9;
  undefined4 *puVar10;
  PALETTEENTRY *pPVar11;
  HPALETTE hPal;
  byte *local_408;
  LOGPALETTE local_404 [128];
  
  if ((-1 < (int)param_2) && (iVar5 = param_3 + param_2, iVar5 < 0x101)) {
    puVar7 = &DAT_10058920 + param_2;
    puVar10 = &DAT_10059240 + param_2;
    for (UVar2 = param_3; UVar2 != 0; UVar2 = UVar2 - 1) {
      *puVar10 = *puVar7;
      puVar7 = puVar7 + 1;
      puVar10 = puVar10 + 1;
    }
    if (param_1 != 0) {
      local_408 = (byte *)(param_1 + param_2 * 3);
      if ((int)param_2 < iVar5) {
        pbVar1 = (byte *)((int)&DAT_10059240 + param_2 * 4 + 1);
        pbVar6 = local_408;
        UVar2 = param_2;
        do {
          if (0x10059618 < (int)pbVar1) break;
          if (0x10059268 < (int)pbVar1) {
            pbVar1[-1] = *pbVar6;
            *pbVar1 = pbVar6[1];
            pbVar1[1] = pbVar6[2];
          }
          pbVar6 = pbVar6 + 3;
          UVar2 = UVar2 + 1;
          pbVar1 = pbVar1 + 4;
        } while ((int)UVar2 < iVar5);
      }
      puVar7 = &DAT_100595c8;
      puVar10 = &DAT_10058ca8;
      for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
        *puVar10 = *puVar7;
        puVar7 = puVar7 + 1;
        puVar10 = puVar10 + 1;
      }
      if ((int)param_2 < iVar5) {
        puVar4 = &DAT_100580e3 + param_2 * 4;
        UVar2 = param_2;
        puVar8 = (undefined1 *)((int)&DAT_10059240 + param_2 * 4 + 1);
        do {
          (&DAT_100580e2)[UVar2 * 4] = *(undefined1 *)(&DAT_10059240 + UVar2);
          (&DAT_100580e1)[UVar2 * 4] = *puVar8;
          puVar4[-3] = *(undefined1 *)((int)&DAT_10059240 + UVar2 * 4 + 2);
          *puVar4 = 0;
          UVar2 = UVar2 + 1;
          puVar4 = puVar4 + 4;
          puVar8 = puVar8 + 4;
        } while ((int)UVar2 < iVar5);
      }
      FUN_1000ba00(param_1,0x10059240,0x10057ea0,param_2,param_3);
      FUN_1000ba00(param_1,0x10058920,0x10057da0,param_2,param_3);
      DAT_10056308 = 7;
      FUN_10009c60(param_2,param_3,local_408,8);
    }
    if ((int)param_2 < iVar5) {
      puVar4 = &DAT_10058e43 + param_2 * 4;
      UVar2 = param_2;
      puVar8 = (undefined1 *)((int)&DAT_10058920 + param_2 * 4 + 1);
      do {
        (&DAT_10058e42)[UVar2 * 4] = *(undefined1 *)(&DAT_10058920 + UVar2);
        (&DAT_10058e41)[UVar2 * 4] = *puVar8;
        puVar4[-3] = *(undefined1 *)((int)&DAT_10058920 + UVar2 * 4 + 2);
        *puVar4 = 0;
        UVar2 = UVar2 + 1;
        puVar4 = puVar4 + 4;
        puVar8 = puVar8 + 4;
      } while ((int)UVar2 < iVar5);
    }
    if ((DAT_100584e0 == (HPALETTE)0x0) || (DAT_10059644 == (HPALETTE)0x0)) {
      local_404[0].palVersion = 0x300;
      local_404[0].palNumEntries = 0x100;
      pPVar9 = (PALETTEENTRY *)&DAT_10058920;
      pPVar11 = local_404[0].palPalEntry;
      for (iVar5 = 0x100; iVar5 != 0; iVar5 = iVar5 + -1) {
        *pPVar11 = *pPVar9;
        pPVar9 = pPVar9 + 1;
        pPVar11 = pPVar11 + 1;
      }
      DAT_10059644 = CreatePalette(local_404);
      pPVar9 = (PALETTEENTRY *)&DAT_10059240;
      pPVar11 = local_404[0].palPalEntry;
      for (iVar5 = 0x100; iVar5 != 0; iVar5 = iVar5 + -1) {
        *pPVar11 = *pPVar9;
        pPVar9 = pPVar9 + 1;
        pPVar11 = pPVar11 + 1;
      }
      DAT_100584e0 = CreatePalette(local_404);
      hPal = DAT_100584e0;
      if (DAT_10027590 == 0) {
        hPal = DAT_10059644;
      }
      if (hPal != (HPALETTE)0x0) {
        hdc = GetDC(DAT_10059660);
        DAT_10059640 = SelectPalette(hdc,hPal,DAT_100580bc);
        RealizePalette(hdc);
        ReleaseDC(DAT_10059660,hdc);
      }
    }
    else {
      SetPaletteEntries(DAT_100584e0,param_2,param_3,(PALETTEENTRY *)(&DAT_10059240 + param_2));
      SetPaletteEntries(DAT_10059644,param_2,param_3,(PALETTEENTRY *)(&DAT_10058920 + param_2));
    }
    if (DAT_100580bc != 0) {
      local_408 = (byte *)0x0;
      FUN_10007490((int *)&local_408);
    }
  }
  return;
}

/* 1000bfd0  FUN_1000bfd0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_1000bfd0(void)

{
  int iVar1;
  undefined4 *puVar2;
  
  puVar2 = &DAT_10059660;
  for (iVar1 = 0x4eb; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  puVar2 = &DAT_10058920;
  for (iVar1 = 0x100; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  puVar2 = &DAT_10058500;
  for (iVar1 = 0x100; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  puVar2 = &DAT_10058d20;
  for (iVar1 = 0x40; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  DAT_100584e4 = 0;
  DAT_100580dc = 0;
  DAT_10058e20 = 0;
  DAT_10059650 = 0;
  _DAT_10059658 = 0;
  DAT_10058900 = 0;
  DAT_10059654 = 0;
  DAT_10059648 = 0;
  DAT_1005964c = 0;
  DAT_100580d0 = 0;
  DAT_1005965c = 0;
  return;
}

/* 1000c050  FUN_1000c050  (analyzer) */
undefined4 FUN_1000c050(void)

{
  undefined4 uVar1;
  
  if ((DAT_10059648 == (code *)0x0) || (DAT_100580d8 == 0)) {
    return 1;
  }
  DAT_100580d8 = DAT_100580d8 + -1;
  uVar1 = (*DAT_10059648)(DAT_1005964c);
  return uVar1;
}

/* 1000c080  FUN_1000c080  (analyzer) */
undefined4 __cdecl FUN_1000c080(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  
  if (DAT_100580d0 == (code *)0x0) {
    return 1;
  }
  DAT_100580d8 = DAT_100580d8 + 1;
  uVar1 = (*DAT_100580d0)(param_1,param_2,&DAT_100596d4,DAT_1005965c);
  return uVar1;
}

/* 1000c0c0  FUN_1000c0c0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_1000c0c0(HWND param_1)

{
  tagRECT local_10;
  
  DAT_100596a4 = 0;
  DAT_100596a0 = 0;
  ClientToScreen(param_1,(LPPOINT)&DAT_100596a0);
  GetClientRect(param_1,&local_10);
  _DAT_1005969c = 0;
  _DAT_10059690 = local_10.right;
  DAT_10059688 = local_10.right;
  _DAT_10059698 = 0;
  _DAT_10059694 = local_10.bottom;
  DAT_1005968c = local_10.bottom;
  return;
}

/* 1000c120  FUN_1000c120  (analyzer) */
void __cdecl FUN_1000c120(LPCSTR param_1,char param_2)

{
  CHAR local_100 [256];
  
  local_100[0] = '\0';
  wvsprintfA(local_100,param_1,&param_2);
  lstrcatA(local_100,&DAT_10027048);
  lstrcpyA((LPSTR)&DAT_10058d20,local_100);
  return;
}

/* 1000c170  FUN_1000c170  (analyzer) */
undefined4 __fastcall FUN_1000c170(undefined4 param_1,uint param_2,int param_3)

{
  int iVar1;
  undefined8 uVar2;
  
  if ((*DAT_100580b8 & 0x30) != 0) {
    DAT_100568ec = (uint)DAT_100580b8[0x3c];
    param_2 = (uint)DAT_100580b8[0x3d];
    DAT_100568e0 = (uint)DAT_100580b8[0x3e];
    DAT_100568e4 = param_2;
  }
  if (((DAT_100273e8 & 0x20) != 0) && (DAT_10028908 == 0)) {
    uVar2 = (**(code **)(*DAT_100596cc + 0x4c))(DAT_100596cc);
    param_2 = (uint)((ulonglong)uVar2 >> 0x20);
    if ((int)uVar2 != 0) {
      return 0;
    }
    DAT_10028908 = 1;
  }
  FUN_1000c760(*(undefined4 *)(param_3 + 4),param_2,(short *)*(undefined4 *)(param_3 + 4),0);
  if ((DAT_100273e8 & 0x20) != 0) {
    if (DAT_1002890c != 0) {
      FUN_10002080();
    }
    iVar1 = (**(code **)(*DAT_100596cc + 0x50))(DAT_100596cc);
    if (iVar1 == 0) {
      DAT_10028908 = 0;
    }
  }
  return 0;
}

/* 1000c210  DrawDisplayList  (inferred) */
void __fastcall
DrawDisplayList(undefined4 param_1,uint param_2,short *param_3,undefined4 param_4,undefined4 param_5
               )

{
  byte *pbVar1;
  ushort uVar2;
  float *pfVar3;
  int iVar4;
  byte *pbVar5;
  byte *extraout_ECX;
  byte *extraout_ECX_00;
  byte *extraout_ECX_01;
  byte *extraout_ECX_02;
  byte *extraout_ECX_03;
  ushort *puVar6;
  byte *extraout_ECX_04;
  byte *extraout_ECX_05;
  byte *extraout_ECX_06;
  byte *extraout_ECX_07;
  byte *extraout_EDX;
  byte *extraout_EDX_00;
  byte *extraout_EDX_01;
  byte *extraout_EDX_02;
  byte *extraout_EDX_03;
  byte *extraout_EDX_04;
  byte *extraout_EDX_05;
  byte *extraout_EDX_06;
  byte *extraout_EDX_07;
  float unaff_EBX;
  ushort *puVar7;
  undefined4 *unaff_EBP;
  float *unaff_ESI;
  ushort *puVar8;
  short sVar9;
  short sVar10;
  short *unaff_EDI;
  float in_stack_fffffad4;
  char cVar11;
  uint in_stack_fffffae0;
  float in_stack_fffffae4;
  undefined3 uVar12;
  undefined4 in_stack_fffffae8;
  undefined4 in_stack_fffffaec;
  undefined4 in_stack_fffffaf0;
  byte *in_stack_fffffaf4;
  undefined1 local_508 [2];
  undefined1 local_506;
  undefined1 local_505;
  undefined2 local_504;
  ushort local_502 [641];
  
  if (param_3 != (short *)0x0) {
    do {
      if (*param_3 != 0) {
        return;
      }
      in_stack_fffffad4 = (float)((uint)in_stack_fffffad4 & 0xffffff);
      pbVar5 = DAT_100580b8;
      pbVar1 = DAT_100292d8;
      if (((*DAT_100580b8 & 3) == 0) && ((*(byte *)(param_3 + 0xb) & 4) != 0)) {
        pbVar5 = (byte *)((uint)DAT_100292d8 | 2);
        pbVar1 = pbVar5;
        in_stack_fffffaf4 = DAT_100292d8;
      }
      DAT_100292d8 = pbVar1;
      puVar7 = (ushort *)((uint)(ushort)param_3[1] + (int)param_3);
      pfVar3 = (float *)CONCAT22((short)((uint)param_3 >> 0x10),*puVar7);
      if (*puVar7 != 0xffff) {
        do {
          sVar9 = (short)param_5;
          sVar10 = (short)pfVar3;
          if ((((sVar9 != 0) && (sVar9 != 1)) && (sVar10 != 1)) && ((sVar10 != 5 && (sVar10 != 8))))
          goto switchD_1000c2c0_caseD_4;
          uVar12 = (undefined3)((uint)in_stack_fffffae4 >> 8);
          switch((uint)pfVar3 & 0xffff) {
          case 1:
          case 5:
            if (sVar10 == 5) {
              in_stack_fffffae0 = CONCAT22(1,DAT_10058060);
              in_stack_fffffae4 = (float)CONCAT31(uVar12,0xff);
              FUN_10006990((undefined2 *)(local_508 + -0x18));
              pbVar5 = extraout_ECX;
              param_2 = (uint)extraout_EDX;
            }
            sVar10 = 0;
            puVar8 = puVar7 + 3;
            if (puVar7[2] != 0) {
              do {
                uVar2 = puVar8[1];
                if (((uVar2 & 0x20) != 0) &&
                   (((sVar9 == 0 ||
                     ((sVar9 == 1 && (((uVar2 & 4) == 0 || ((*puVar8 & 0xf000) == 0)))))) ||
                    ((sVar9 == 2 && (((uVar2 & 4) != 0 && ((*puVar8 & 0xf000) == 0xf000)))))))) {
                  FUN_10007250((uint)puVar8,unaff_EDI,unaff_ESI,unaff_EBP,unaff_EBX,
                               in_stack_fffffad4,pfVar3,param_3,in_stack_fffffae0,in_stack_fffffae4,
                               in_stack_fffffae8,in_stack_fffffaec,in_stack_fffffaf0,
                               in_stack_fffffaf4);
                }
                sVar10 = sVar10 + 1;
                puVar8 = (ushort *)((int)puVar8 + (puVar8[2] & 0x7fff) * (int)DAT_10058060 + 6);
                param_2 = (uint)puVar7[2];
                pbVar5 = (byte *)(int)sVar10;
              } while ((int)pbVar5 < (int)param_2);
            }
            if ((*(short **)(param_3 + 9) != (short *)0x0) &&
               (cVar11 = (char)((uint)in_stack_fffffad4 >> 0x18),
               pbVar5 = (byte *)CONCAT31((int3)((uint)pbVar5 >> 8),cVar11), cVar11 == '\0')) {
              DrawDisplayList(pbVar5,param_2,*(short **)(param_3 + 9),param_3,param_5);
              in_stack_fffffad4 = (float)CONCAT13(1,SUB43(in_stack_fffffad4,0));
              pbVar5 = extraout_ECX_00;
              param_2 = (uint)extraout_EDX_00;
            }
            sVar10 = 0;
            puVar8 = puVar7 + 3;
            if (puVar7[2] != 0) {
              do {
                uVar2 = puVar8[1];
                if (((uVar2 & 0x20) == 0) &&
                   (((sVar9 == 0 ||
                     ((sVar9 == 1 && (((uVar2 & 4) == 0 || ((*puVar8 & 0xf000) == 0)))))) ||
                    ((sVar9 == 2 && (((uVar2 & 4) != 0 && ((*puVar8 & 0xf000) == 0xf000)))))))) {
                  FUN_10007250((uint)puVar8,unaff_EDI,unaff_ESI,unaff_EBP,unaff_EBX,
                               in_stack_fffffad4,pfVar3,param_3,in_stack_fffffae0,in_stack_fffffae4,
                               in_stack_fffffae8,in_stack_fffffaec,in_stack_fffffaf0,
                               in_stack_fffffaf4);
                }
                param_2 = (uint)DAT_10058060;
                sVar10 = sVar10 + 1;
                puVar8 = (ushort *)((int)puVar8 + (puVar8[2] & 0x7fff) * param_2 + 6);
                pbVar5 = (byte *)(uint)puVar7[2];
              } while ((int)sVar10 < (int)pbVar5);
            }
            if ((short)pfVar3 == 5) {
              in_stack_fffffae0 = in_stack_fffffae0 & 0xffff;
              FUN_10006990((undefined2 *)(local_508 + -0x18));
              pbVar5 = extraout_ECX_01;
              param_2 = (uint)extraout_EDX_01;
            }
            break;
          case 2:
            *(int *)(puVar7 + 8) = (int)puVar7 + 0x15;
            DAT_1002931c = 1;
            FUN_100072c0((short *)(puVar7 + 2));
            pbVar5 = extraout_ECX_06;
            param_2 = (uint)extraout_EDX_05;
            goto LAB_1000c6ba;
          case 3:
            DAT_1002931c = 1;
            FUN_10007070((short *)(puVar7 + 2));
            pbVar5 = extraout_ECX_07;
            param_2 = (uint)extraout_EDX_06;
LAB_1000c6ba:
            DAT_1002931c = 0;
            break;
          case 6:
          case 7:
            if (sVar10 == 7) {
              in_stack_fffffae0 = CONCAT22(1,DAT_10058060);
              in_stack_fffffae4 = (float)CONCAT31(uVar12,0xff);
              FUN_10006990((undefined2 *)(local_508 + -0x18));
              pbVar5 = extraout_ECX_03;
              param_2 = (uint)extraout_EDX_03;
            }
            sVar9 = 0;
            if (puVar7[2] != 0) {
              iVar4 = 0;
              do {
                local_506 = 0;
                uVar2 = puVar7[iVar4 * 5 + 5];
                local_505 = (undefined1)puVar7[iVar4 * 5 + 7];
                puVar8 = puVar7 + iVar4 * 5 + 3;
                local_502[0] = *puVar8;
                if (local_502[0] == uVar2) {
                  local_502[1] = puVar8[1];
                  if (local_502[1] != puVar8[3]) {
                    if (local_502[0] != uVar2) goto LAB_1000c5cb;
                    goto LAB_1000c628;
                  }
                  local_504 = 1;
                }
                else {
LAB_1000c5cb:
                  local_502[1] = puVar8[1];
                  if (local_502[1] == puVar8[3]) {
LAB_1000c628:
                    local_502[1] = puVar8[1];
                    local_504 = 2;
                    puVar6 = (ushort *)((int)local_502 + (int)DAT_10058060);
                    *puVar6 = uVar2;
                    uVar2 = puVar8[3];
                  }
                  else {
                    local_504 = 4;
                    iVar4 = (int)DAT_10058060;
                    *(ushort *)((int)local_502 + iVar4) = local_502[0];
                    *(ushort *)((int)local_502 + iVar4 + 2) = puVar8[3];
                    puVar6 = (ushort *)((int)local_502 + DAT_10058060 + iVar4);
                    *puVar6 = puVar8[2];
                    puVar6[1] = puVar8[3];
                    puVar6 = (ushort *)((int)puVar6 + (int)DAT_10058060);
                    *puVar6 = puVar8[2];
                    uVar2 = puVar8[1];
                  }
                  puVar6[1] = uVar2;
                }
                FUN_10007250((uint)local_508,unaff_EDI,unaff_ESI,unaff_EBP,unaff_EBX,
                             in_stack_fffffad4,pfVar3,param_3,in_stack_fffffae0,in_stack_fffffae4,
                             in_stack_fffffae8,in_stack_fffffaec,in_stack_fffffaf0,in_stack_fffffaf4
                            );
                sVar9 = sVar9 + 1;
                iVar4 = (int)sVar9;
                param_2 = (uint)puVar7[2];
                pbVar5 = extraout_ECX_04;
              } while (iVar4 < (int)param_2);
            }
            if ((short)pfVar3 == 7) {
              in_stack_fffffae0 = in_stack_fffffae0 & 0xffff;
              FUN_10006990((undefined2 *)(local_508 + -0x18));
              pbVar5 = extraout_ECX_05;
              param_2 = (uint)extraout_EDX_04;
            }
            break;
          case 8:
            sVar10 = 0;
            puVar8 = puVar7 + 3;
            if (puVar7[2] != 0) {
              do {
                uVar2 = puVar8[1];
                if (((uVar2 & 0x20) != 0) &&
                   (((sVar9 == 0 ||
                     ((sVar9 == 1 && (((uVar2 & 4) == 0 || ((*puVar8 & 0xf000) == 0)))))) ||
                    ((sVar9 == 2 && (((uVar2 & 4) != 0 && ((*puVar8 & 0xf000) == 0xf000)))))))) {
                  RasterizeSolidPolygon
                            (CONCAT22((short)(param_2 >> 0x10),puVar8[2]),(short *)(puVar8 + 3),
                             puVar8);
                }
                param_2 = (uint)puVar7[2];
                sVar10 = sVar10 + 1;
                pbVar5 = (byte *)(int)sVar10;
                puVar8 = puVar8 + (puVar8[2] & 0x7fff) * 10 + 3;
              } while ((int)pbVar5 < (int)param_2);
            }
            if ((*(short **)(param_3 + 9) != (short *)0x0) &&
               (cVar11 = (char)((uint)in_stack_fffffad4 >> 0x18),
               pbVar5 = (byte *)CONCAT31((int3)((uint)pbVar5 >> 8),cVar11), cVar11 == '\0')) {
              DrawDisplayList(pbVar5,param_2,*(short **)(param_3 + 9),param_3,param_5);
              in_stack_fffffad4 = (float)CONCAT13(1,SUB43(in_stack_fffffad4,0));
              pbVar5 = extraout_ECX_02;
              param_2 = (uint)extraout_EDX_02;
            }
            sVar10 = 0;
            puVar8 = puVar7 + 3;
            if (puVar7[2] != 0) {
              do {
                uVar2 = puVar8[1];
                if (((uVar2 & 0x20) == 0) &&
                   (((sVar9 == 0 ||
                     ((sVar9 == 1 && (((uVar2 & 4) == 0 || ((*puVar8 & 0xf000) == 0)))))) ||
                    ((sVar9 == 2 && (((uVar2 & 4) != 0 && ((*puVar8 & 0xf000) == 0xf000)))))))) {
                  RasterizeSolidPolygon
                            (CONCAT22((short)(param_2 >> 0x10),puVar8[2]),(short *)(puVar8 + 3),
                             puVar8);
                }
                param_2 = (uint)puVar7[2];
                sVar10 = sVar10 + 1;
                pbVar5 = (byte *)(int)sVar10;
                puVar8 = puVar8 + (puVar8[2] & 0x7fff) * 10 + 3;
              } while ((int)pbVar5 < (int)param_2);
            }
          }
switchD_1000c2c0_caseD_4:
          puVar7 = (ushort *)((int)puVar7 + (uint)puVar7[1]);
          pfVar3 = (float *)(uint)*puVar7;
        } while (*puVar7 != 0xffff);
      }
      if ((*(short **)(param_3 + 9) != (short *)0x0) &&
         (cVar11 = (char)((uint)in_stack_fffffad4 >> 0x18), cVar11 == '\0')) {
        DrawDisplayList(CONCAT31((int3)((uint)pbVar5 >> 8),cVar11),param_2,*(short **)(param_3 + 9),
                        param_3,param_5);
        param_2 = (uint)extraout_EDX_07;
      }
      if ((*DAT_100580b8 & 3) == 0) {
        if ((*(byte *)(param_3 + 0xb) & 4) != 0) {
          param_2 = (uint)in_stack_fffffaf4;
          DAT_100292d8 = in_stack_fffffaf4;
        }
      }
      param_3 = *(short **)(param_3 + 5);
    } while (param_3 != (short *)0x0);
  }
  return;
}

/* 1000c760  FUN_1000c760  (analyzer) */
void __fastcall FUN_1000c760(undefined4 param_1,uint param_2,short *param_3,uint param_4)

{
  byte *pbVar1;
  undefined4 extraout_ECX;
  uint extraout_EDX;
  
  pbVar1 = *(byte **)(DAT_1005b75c + 0x844);
  if ((*pbVar1 & 1) == 0) {
    DrawDisplayList(pbVar1,param_4,param_3,param_4,0);
    return;
  }
  DrawDisplayList(pbVar1,param_2,param_3,param_4,1);
  DrawDisplayList(extraout_ECX,extraout_EDX,param_3,param_4,2);
  return;
}

/* 1000c7b0  PickDisplayFace  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __thiscall PickDisplayFace(void *this,int *param_1)

{
  undefined2 extraout_var;
  
  DAT_10054004 = (undefined2)param_1[1];
  DAT_10054006 = *(undefined2 *)((int)param_1 + 6);
  _DAT_10054008 = 0x3f800000;
  if ((**(byte **)(DAT_1005b75c + 0x844) & 1) == 0) {
    FUN_1000c830(*param_1,CONCAT22((short)((uint)DAT_1005b75c >> 0x10),(short)param_1[2]),0);
    return &DAT_100292dc;
  }
  FUN_1000c830(*param_1,CONCAT22((short)((uint)this >> 0x10),(short)param_1[2]),1);
  FUN_1000c830(*param_1,CONCAT22(extraout_var,(short)param_1[2]),2);
  return &DAT_100292dc;
}

/* 1000c830  FUN_1000c830  (analyzer) */
void __cdecl FUN_1000c830(int param_1,uint param_2,undefined4 param_3)

{
  ushort uVar1;
  short sVar2;
  ushort *puVar3;
  short *psVar4;
  short sVar5;
  ushort *puVar6;
  uint local_4;
  
  DAT_10052ff0 = 0;
  if (param_1 != 0) {
    do {
      DAT_100562f0 = *(short *)(param_1 + 4);
      if ((int)DAT_100562f0 != (param_2 & 0xffff)) {
        if (((*DAT_100580b8 & 3) == 0) && ((*(byte *)(param_1 + 0x16) & 4) != 0)) {
          local_4 = DAT_100292d8;
          DAT_100292d8 = DAT_100292d8 | 2;
        }
        puVar3 = (ushort *)0x0;
        psVar4 = (short *)((uint)*(ushort *)(param_1 + 2) + param_1);
        sVar2 = *psVar4;
        while (sVar2 != -1) {
          if (sVar2 == 8) {
            puVar3 = (ushort *)(psVar4 + 3);
            break;
          }
          psVar4 = (short *)((int)psVar4 + (uint)(ushort)psVar4[1]);
          sVar2 = *psVar4;
        }
        sVar2 = (short)param_3;
        if ((puVar3 != (ushort *)0x0) && (sVar5 = 0, puVar6 = puVar3, psVar4[2] != 0)) {
          do {
            uVar1 = puVar6[1];
            if (((uVar1 & 0x20) != 0) &&
               (((sVar2 == 0 || ((sVar2 == 1 && (((uVar1 & 4) == 0 || ((*puVar6 & 0xf000) == 0))))))
                || ((sVar2 == 2 && (((uVar1 & 4) != 0 && ((*puVar6 & 0xf000) == 0xf000)))))))) {
              TestProjectedFaces(puVar6);
            }
            sVar5 = sVar5 + 1;
            puVar6 = puVar6 + (puVar6[2] & 0x7fff) * 10 + 3;
          } while ((int)sVar5 < (int)(uint)(ushort)psVar4[2]);
        }
        if (*(int *)(param_1 + 0x12) != 0) {
          FUN_1000c830(*(int *)(param_1 + 0x12),param_2,param_3);
        }
        DAT_100562f0 = *(short *)(param_1 + 4);
        if ((puVar3 != (ushort *)0x0) && (sVar5 = 0, psVar4[2] != 0)) {
          do {
            uVar1 = puVar3[1];
            if (((uVar1 & 0x20) == 0) &&
               (((sVar2 == 0 || ((sVar2 == 1 && (((uVar1 & 4) == 0 || ((*puVar3 & 0xf000) == 0))))))
                || ((sVar2 == 2 && (((uVar1 & 4) != 0 && ((*puVar3 & 0xf000) == 0xf000)))))))) {
              TestProjectedFaces(puVar3);
            }
            sVar5 = sVar5 + 1;
            puVar3 = puVar3 + (puVar3[2] & 0x7fff) * 10 + 3;
          } while ((int)sVar5 < (int)(uint)(ushort)psVar4[2]);
        }
        if (((*DAT_100580b8 & 3) == 0) && ((*(byte *)(param_1 + 0x16) & 4) != 0)) {
          DAT_100292d8 = local_4;
        }
      }
      param_1 = *(int *)(param_1 + 10);
    } while (param_1 != 0);
  }
  return;
}

/* 1000ca10  TestProjectedFaces  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl TestProjectedFaces(undefined2 *param_1)

{
  short *psVar1;
  ushort *puVar2;
  byte bVar3;
  ushort uVar4;
  ushort uVar5;
  ushort uVar6;
  float fVar7;
  bool bVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  char cVar12;
  short sVar13;
  uint uVar14;
  uint uVar15;
  int iVar16;
  ushort uVar17;
  int iVar18;
  byte local_7f;
  char local_7e;
  float local_7c;
  short *local_70;
  int local_6c;
  int local_68;
  float local_64;
  short local_50 [40];
  
  bVar8 = false;
  if (((DAT_100292b0 & 0x40000) != 0) || (*(char *)((int)param_1 + 3) != '\0')) {
    if (DAT_10052ff0 != '\0') {
      DAT_10052ff0 = 0;
      return;
    }
    if ((((byte)DAT_100292d8 & 2) != 0) ||
       (((*DAT_100580b8 & 3) == 0 && ((*(byte *)(param_1 + 1) & 1) != 0)))) {
      bVar8 = true;
    }
    bVar3 = *(byte *)(param_1 + 1);
    if ((bVar3 & 4) != 0) {
      bVar8 = false;
    }
    local_70 = param_1 + 3;
    uVar17 = param_1[2] & 0x7fff;
    if (((bVar3 & 0x10) == 0) && (uVar17 != 0)) {
      if (uVar17 == 1) {
        if ((*local_70 + -2 < (int)DAT_10054004) && ((int)DAT_10054004 < *local_70 + 2)) {
          if (((short)param_1[4] + -2 < (int)DAT_10054006) &&
             ((int)DAT_10054006 < (short)param_1[4] + 2)) {
            if (bVar8) {
              fVar7 = 1.0 - _DAT_100443b4 / *(float *)(param_1 + 5);
              if (_DAT_10054008 < fVar7) {
                return;
              }
              _DAT_10054008 = fVar7;
            }
            _DAT_100292dc = DAT_100562f0;
            _DAT_100292de = *param_1;
            return;
          }
        }
      }
      else {
        if (uVar17 == 2) {
          sVar13 = *local_70;
          local_70 = local_50;
          uVar9 = (int)(short)param_1[0xe] - (int)(short)param_1[4];
          uVar14 = (int)uVar9 >> 0x1f;
          uVar10 = (int)(short)param_1[0xd] - (int)sVar13;
          uVar15 = (int)uVar10 >> 0x1f;
          local_7c = *(float *)(param_1 + 0xf);
          if ((int)((uVar10 ^ uVar15) - uVar15) < (int)((uVar9 ^ uVar14) - uVar14)) {
            if ((short)param_1[4] < (short)param_1[0xe]) {
              local_7c = *(float *)(param_1 + 5);
            }
          }
          else if (sVar13 < (short)param_1[0xd]) {
            local_7c = *(float *)(param_1 + 5);
          }
          uVar17 = 4;
        }
        local_7f = 0;
        local_7e = '\0';
        if (uVar17 != 0) {
          do {
            if (((int)local_7e == (short)uVar17 + -1) && (uVar17 != 1)) {
              cVar12 = '\0';
            }
            else {
              cVar12 = local_7e + '\x01';
            }
            psVar1 = local_70 + local_7e * 10;
            uVar4 = psVar1[1];
            puVar2 = (ushort *)(local_70 + cVar12 * 10);
            uVar5 = puVar2[1];
            if ((short)uVar4 < DAT_10054006) {
LAB_1000cc32:
              if (DAT_10054006 <= (short)uVar5) {
LAB_1000cc3b:
                sVar13 = *psVar1;
                uVar6 = *puVar2;
                fVar7 = 1.0 - _DAT_100443b4 / *(float *)(puVar2 + 2);
                if (uVar4 == uVar5) {
                  if (DAT_10054004 < sVar13) {
LAB_1000cc87:
                    if (DAT_10054004 < (short)uVar6) goto LAB_1000cd20;
                  }
                  else if ((short)uVar6 < DAT_10054004) {
                    if (sVar13 < DAT_10054004) goto LAB_1000cd20;
                    goto LAB_1000cc87;
                  }
                  local_7f = 3;
                }
                else {
                  iVar16 = (int)DAT_10054006 - (int)(short)uVar5;
                  iVar18 = (int)(short)uVar4 - (int)(short)uVar5;
                  iVar11 = (((int)sVar13 - (int)(short)uVar6) * iVar16) / iVar18 + (uint)uVar6;
                  fVar7 = (((1.0 - _DAT_100443b4 / *(float *)(psVar1 + 2)) - fVar7) * (float)iVar16)
                          / (float)iVar18 + fVar7;
                  if ((short)iVar11 == DAT_10054004) {
                    local_7f = 3;
                    local_7c = fVar7;
                    local_6c = iVar11;
                    local_68 = iVar11;
                    local_64 = fVar7;
                  }
                  else if ((short)iVar11 < DAT_10054004) {
                    local_7f = local_7f | 1;
                    local_7c = fVar7;
                    local_68 = iVar11;
                  }
                  else {
                    local_7f = local_7f | 2;
                    local_6c = iVar11;
                    local_64 = fVar7;
                  }
                }
LAB_1000cd20:
                if (local_7f == 3) {
                  if (((bVar3 & 8) != 0) && (DAT_10052ff0 = '\x01', (DAT_100292b0 & 0x40000) == 0))
                  {
                    DAT_10052ff0 = 1;
                    return;
                  }
                  if (bVar8) {
                    sVar13 = (short)local_68;
                    if ((short)local_6c != sVar13) {
                      local_7c = ((local_64 - local_7c) * (float)((int)DAT_10054004 - (int)sVar13))
                                 / (float)((int)(short)local_6c - (int)sVar13) + local_7c;
                    }
                    if (_DAT_10054008 < local_7c) {
                      return;
                    }
                    _DAT_10054008 = local_7c;
                  }
                  _DAT_100292dc = DAT_100562f0;
                  _DAT_100292de = *param_1;
                  return;
                }
              }
            }
            else {
              if ((short)uVar5 <= DAT_10054006) goto LAB_1000cc3b;
              if ((short)uVar4 <= DAT_10054006) goto LAB_1000cc32;
            }
            local_7e = local_7e + '\x01';
            if ((short)uVar17 <= (short)local_7e) {
              return;
            }
          } while( true );
        }
      }
    }
  }
  return;
}

/* 1000ce90  FUN_1000ce90  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_1000ce90(int param_1)

{
  byte *pbVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  byte *pbVar8;
  int local_118;
  int local_114;
  int local_110;
  int local_10c;
  int local_108;
  byte abStack_100 [226];
  byte abStack_1e [30];
  
  iVar2 = DAT_100580c4;
  if (*(char *)(param_1 + 4) == -1) {
    _DAT_100293c8 = (int)DAT_100273c2;
    _DAT_100294e8 = (int)DAT_100273c0;
    DAT_100294dc = DAT_100562ec;
    DAT_100294e0 = DAT_100580c4;
    DAT_100294ac = DAT_10029564;
    DAT_100273c0 = *(short *)(param_1 + 5);
    DAT_100273c2 = *(short *)(param_1 + 7);
    DAT_100562ec = (int)*(short *)(param_1 + 5);
    DAT_10029564 = *(byte **)(param_1 + 9);
    DAT_10029470 = (int)DAT_100273c0 * (int)DAT_100273c2;
    DAT_100580c4 = 8;
    _DAT_100273cc = 8;
    DAT_10029468 = *(undefined4 *)DAT_100580b8;
    DAT_10029464 = PTR_DAT_100274e8;
    DAT_10029414 = PTR_DAT_100274ec;
    if ((iVar2 != 8) || (DAT_100580bc != 0)) {
      PTR_DAT_100274e8 = &DAT_10054040;
      if (((DAT_100292b0 & 0x200) == 0) && ((*DAT_100580b8 & 0x30) == 0)) {
        DAT_10027590 = 1;
        iVar2 = 0xff;
        do {
          PTR_DAT_100274e8[iVar2] = (char)iVar2;
          iVar2 = iVar2 + -1;
        } while (-1 < iVar2);
        return;
      }
      PTR_DAT_100274ec = &DAT_100567e0;
      iVar2 = 0;
      pbVar8 = (byte *)**(undefined4 **)(DAT_1005b75c + 0x290);
      do {
        PTR_DAT_100274e8[iVar2] =
             ((*pbVar8 / 0x33) * '\x06' + pbVar8[1] / 0x33) * '\x06' + pbVar8[2] / 0x33 + '\n';
        PTR_DAT_100274ec[iVar2] = (char)iVar2;
        iVar2 = iVar2 + 1;
        pbVar8 = pbVar8 + 3;
      } while (iVar2 < 0x100);
      DAT_10027590 = 0;
      return;
    }
  }
  else {
    if (DAT_10027590 == 0) {
      local_108 = 0;
      do {
        abStack_100[local_108] = (byte)local_108;
        local_108 = local_108 + 1;
      } while (local_108 < 10);
      local_110 = 0;
      pbVar8 = (byte *)**(undefined4 **)(DAT_1005b75c + 0x290);
      do {
        local_118 = 0;
        do {
          local_10c = 0;
          do {
            iVar2 = 0x7fff;
            local_114 = 1;
            pbVar1 = pbVar8;
            do {
              uVar3 = (uint)pbVar1[3] - local_110;
              uVar5 = (int)uVar3 >> 0x1f;
              uVar6 = (int)((uint)pbVar1[4] - local_118) >> 0x1f;
              uVar7 = (int)((uint)pbVar1[5] - local_10c) >> 0x1f;
              iVar4 = ((uVar3 ^ uVar5) - uVar5) + (((uint)pbVar1[4] - local_118 ^ uVar6) - uVar6) +
                      (((uint)pbVar1[5] - local_10c ^ uVar7) - uVar7);
              if ((iVar4 < iVar2) &&
                 (abStack_100[local_108] = (byte)local_114, iVar2 = iVar4, iVar4 == 0)) break;
              local_114 = local_114 + 1;
              pbVar1 = pbVar1 + 3;
            } while (local_114 < 0x100);
            local_10c = local_10c + 0x33;
            local_108 = local_108 + 1;
          } while (local_10c < 0x100);
          local_118 = local_118 + 0x33;
        } while (local_118 < 0x100);
        local_110 = local_110 + 0x33;
      } while (local_110 < 0x100);
      iVar2 = 0xe2;
      do {
        abStack_100[iVar2] = (byte)iVar2;
        iVar2 = iVar2 + 1;
      } while (iVar2 < 0x100);
      iVar2 = DAT_10029470;
      if (0 < DAT_10029470) {
        do {
          iVar2 = iVar2 + -1;
          *DAT_10029564 = abStack_100[*DAT_10029564];
          DAT_10029564 = DAT_10029564 + 1;
        } while (iVar2 != 0);
      }
    }
    DAT_100273c0 = DAT_100294e8;
    DAT_100562ec = DAT_100294dc;
    DAT_100580c4 = DAT_100294e0;
    _DAT_100273cc = (undefined2)DAT_100294e0;
    DAT_100273c2 = DAT_100293c8;
    DAT_10029564 = DAT_100294ac;
    *(undefined4 *)DAT_100580b8 = DAT_10029468;
  }
  PTR_DAT_100274e8 = DAT_10029464;
  PTR_DAT_100274ec = DAT_10029414;
  return;
}

/* 1000d200  FUN_1000d200  (analyzer) */
undefined4 __cdecl FUN_1000d200(int param_1)

{
  short sVar1;
  short sVar2;
  uint uVar3;
  int iVar4;
  undefined4 uVar5;
  short sVar6;
  short *psVar7;
  short *psVar8;
  short *psVar9;
  short sVar10;
  int unaff_EBP;
  short sVar11;
  int *piVar12;
  int iVar13;
  short sVar14;
  undefined4 *puVar15;
  undefined4 *local_a20;
  undefined4 *local_a1c;
  uint local_a18;
  undefined4 local_a14;
  int local_a10;
  undefined4 local_a0c;
  ushort local_a08;
  undefined1 local_a06;
  byte local_a05;
  short local_a00;
  short sStack_9fe;
  undefined4 local_9fc;
  undefined4 local_9f8;
  undefined4 local_9f4;
  int local_9f0 [6];
  undefined2 auStack_9d8 [1260];
  
  uVar3 = DAT_100292d8;
  if (DAT_10029260 == 0) {
    return 0;
  }
  local_a18 = *(ushort *)(param_1 + 4) & 0x7fff;
  if (0x80 < (ushort)local_a18) {
    local_a18 = 0x80;
  }
  psVar9 = (short *)(param_1 + 6);
  local_a06 = 0;
  local_a05 = *(byte *)(param_1 + 3);
  local_a10 = *(int *)(DAT_10057a84 + (uint)*(byte *)(param_1 + 3) * 2);
  iVar4 = 0;
  psVar8 = DAT_10057a84;
  if ((short)local_a18 != 0) {
    local_a20 = &local_9f4;
    local_a1c = &local_9f8;
    puVar15 = &local_9fc;
    piVar12 = local_9f0;
    psVar7 = &sStack_9fe;
    psVar8 = &local_a00;
    do {
      *psVar8 = *psVar9;
      sVar10 = psVar9[1];
      local_a14 = CONCAT22((short)((uint)unaff_EBP >> 0x10),sVar10);
      *psVar7 = sVar10;
      if (((iVar4 == 0) || (psVar8[-10] != *psVar8)) || (psVar7[-10] != sVar10)) {
        *piVar12 = local_a10;
        *puVar15 = 0;
        *local_a1c = 0;
        *local_a20 = 0;
      }
      else {
        iVar4 = iVar4 + -1;
        local_a1c = local_a1c + -5;
        psVar8 = psVar8 + -10;
        local_a20 = local_a20 + -5;
        psVar7 = psVar7 + -10;
        piVar12 = piVar12 + -5;
        puVar15 = puVar15 + -5;
        local_a18 = local_a18 - 1;
      }
      psVar9 = (short *)((int)psVar9 + (int)DAT_10058060);
      local_a1c = local_a1c + 5;
      iVar4 = iVar4 + 1;
      local_a20 = local_a20 + 5;
      psVar8 = psVar8 + 10;
      psVar7 = psVar7 + 10;
      unaff_EBP = (int)(short)local_a18;
      piVar12 = piVar12 + 5;
      puVar15 = puVar15 + 5;
    } while (iVar4 < unaff_EBP);
  }
  sVar10 = (short)local_a18;
  if (((sVar10 != 1) && (local_a00 == (short)local_9f0[sVar10 * 5 + -9])) &&
     (sStack_9fe == *(short *)((int)local_9f0 + sVar10 * 0x14 + -0x22))) {
    local_a18 = local_a18 - 1;
  }
  sVar10 = (short)local_a18;
  if (2 < sVar10) {
    iVar13 = (int)sVar10;
    iVar4 = 0;
    local_a14 = CONCAT22(sStack_9fe,local_a00);
    if (0 < iVar13) {
      psVar9 = &local_a00;
      local_a10 = iVar13 + -1;
      uVar5 = CONCAT22((short)((uint)psVar8 >> 0x10),
                       *(undefined2 *)((int)local_9f0 + iVar13 * 0x14 + -0x22));
      sVar6 = (short)local_9f0[iVar13 * 5 + -9];
      do {
        sVar1 = psVar9[1];
        sVar2 = *psVar9;
        local_a0c = uVar5;
        if (iVar4 == iVar13 + -1) {
          sVar14 = sStack_9fe;
          sVar11 = local_a00;
        }
        else {
          sVar11 = psVar9[10];
          sVar14 = psVar9[0xb];
        }
        if ((sVar1 < sVar14) || ((short)uVar5 < sVar1)) {
          if (sVar11 <= sVar2) {
            if (sVar6 <= sVar2) goto LAB_1000d3e2;
            goto LAB_1000d3e8;
          }
LAB_1000d3ed:
          if (sVar2 < sVar6) goto LAB_1000d3f4;
LAB_1000d400:
          psVar9[1] = psVar9[1] + 1;
        }
        else {
LAB_1000d3e2:
          *psVar9 = sVar2 + 1;
LAB_1000d3e8:
          if (sVar2 <= sVar11) goto LAB_1000d3ed;
LAB_1000d3f4:
          if ((sVar14 <= sVar1) && ((short)uVar5 <= sVar1)) goto LAB_1000d400;
        }
        iVar4 = iVar4 + 1;
        psVar9 = psVar9 + 10;
        uVar5 = CONCAT22((short)((uint)uVar5 >> 0x10),sVar1);
        sVar6 = sVar2;
      } while (iVar4 < sVar10);
    }
  }
  DAT_100292d8 = DAT_100292d8 & 0xffffffdd;
  DAT_1002955c = 1;
  uVar5 = RasterizeSolidPolygon(local_a18,&local_a00,&local_a08);
  DAT_100292d8 = uVar3;
  DAT_1002955c = 0;
  return uVar5;
}

/* 1000d460  RasterizeSolidPolygon  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl RasterizeSolidPolygon(undefined4 param_1,short *param_2,ushort *param_3)

{
  uint *puVar1;
  byte bVar2;
  byte bVar3;
  undefined1 uVar4;
  short sVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  short *psVar9;
  undefined1 *puVar10;
  uint uVar11;
  int iVar12;
  uint *puVar13;
  undefined4 *puVar14;
  ushort *puVar15;
  int iVar16;
  short sVar17;
  int unaff_EBX;
  undefined8 *puVar18;
  int unaff_ESI;
  int iVar19;
  uint uVar20;
  int iVar21;
  uint uVar22;
  uint unaff_EDI;
  int iVar23;
  uint *puVar24;
  uint uVar25;
  uint uVar26;
  longlong lVar27;
  code *pcVar28;
  float in_stack_ffffffc0;
  float in_stack_ffffffc4;
  ushort local_36;
  uint local_34;
  float local_30;
  short local_2c;
  short local_2a;
  uint local_14;
  uint local_10;
  uint local_c;
  uint local_8;
  
  bVar2 = (byte)param_3[1];
  local_c = CONCAT31(local_c._1_3_,bVar2);
  if ((DAT_100273e8 & 0x20) != 0) {
    if ((bVar2 & 0x48) == 0) {
      FUN_100011b0(param_1,param_2,local_c,unaff_EDI,unaff_ESI,unaff_EBX,in_stack_ffffffc0,
                   in_stack_ffffffc4);
      return;
    }
    return;
  }
  if ((bVar2 & 0x10) != 0) {
    DAT_10056350 = (int)param_2[1];
    _DAT_10056910 = *(undefined4 *)(param_2 + 2);
    _DAT_10056914 = *(undefined4 *)(param_2 + 4);
    _DAT_10056918 = *(undefined4 *)(param_2 + 6);
    iVar8 = *param_2 * 0x16;
    DAT_10052ff4 = *(undefined4 *)
                    (*(int *)(*(int *)(DAT_1005b75c + 0x1ac) +
                             **(short **)(DAT_1005b75c + 0x5b4) * 4) + 0x12 + iVar8);
    DAT_1005400c = (int)*(short *)(*(int *)(*(int *)(DAT_1005b75c + 0x1ac) +
                                           **(short **)(DAT_1005b75c + 0x5b4) * 4) + 4 + iVar8);
    DAT_10056374 = (int)*(short *)(*(int *)(*(int *)(DAT_1005b75c + 0x1ac) +
                                           **(short **)(DAT_1005b75c + 0x5b4) * 4) + 6 + iVar8);
    return;
  }
  _DAT_10054140 = 0;
  puVar1 = (uint *)(param_2 + 8);
  bVar3 = *(byte *)((int)param_2 + 0x13);
  if ((bVar3 != 0) && ((bVar2 & 0x80) == 0)) {
    _DAT_10054140 = 0x10000;
    local_30 = 1.0 - (float)bVar3 * 0.003921569;
  }
  if ((bVar3 == 0xff) && ((bVar2 & 8) == 0)) {
    return;
  }
  if ((bVar2 & 0x80) != 0) {
    _DAT_10054140 = _DAT_10054140 | 0x20000;
  }
  if (((*DAT_100580b8 & 0x200) == 0) && (2 < (short)param_1)) {
    _DAT_10054140 = _DAT_10054140 | 0x2000;
  }
  if ((((DAT_1002956c != 0) && ((bVar2 & 4) == 0)) &&
      ((((byte)DAT_100292d8 & 2) != 0 || (((*DAT_100580b8 & 3) == 0 && ((bVar2 & 1) != 0)))))) &&
     (_DAT_10054140 = _DAT_10054140 | 2, DAT_10029570 == 0)) {
    if (((**(uint **)(DAT_1005b75c + 0x848) & 0x10) == 0) || ((*DAT_100580b8 & 0x2000) != 0)) {
      if (((byte)**(uint **)(DAT_1005b75c + 0x848) & 0xf) < 5) {
        local_10 = DAT_100580b4;
        iVar8 = (DAT_100580a8 - DAT_100580ac) * 2;
        uVar22 = DAT_1002956c + (DAT_100580b4 * DAT_100273c0 + DAT_100580ac) * 2;
        if (DAT_100580b4 < DAT_100580b0) {
          do {
            uVar6 = uVar22 & 3;
            if ((uVar6 != 0) && (3 < iVar8)) {
              iVar12 = -uVar6;
              uVar6 = iVar12 + 4;
              uVar7 = iVar12 + 3;
              uVar20 = uVar6;
              while (uVar11 = uVar7, uVar20 != 0) {
                *(undefined1 *)(uVar11 + uVar22) = 0;
                uVar7 = uVar11 - 1;
                uVar20 = uVar11;
              }
            }
            uVar7 = iVar8 - uVar6;
            puVar14 = (undefined4 *)(uVar22 + uVar6);
            for (uVar20 = uVar7 >> 2; uVar20 != 0; uVar20 = uVar20 - 1) {
              *puVar14 = 0;
              puVar14 = puVar14 + 1;
            }
            for (uVar7 = uVar7 & 3; uVar7 != 0; uVar7 = uVar7 - 1) {
              *(undefined1 *)puVar14 = 0;
              puVar14 = (undefined4 *)((int)puVar14 + 1);
            }
            uVar22 = uVar22 + DAT_100273c0 * 2;
            local_10 = local_10 + 1;
          } while ((int)local_10 < DAT_100580b0);
        }
      }
      else {
        iVar12 = (int)DAT_100273c0;
        puVar18 = (undefined8 *)(DAT_1002956c + (iVar12 * DAT_100580b4 + DAT_100580ac) * 2);
        iVar23 = DAT_100580a8 - DAT_100580ac;
        uVar22 = iVar23 * 2;
        for (iVar8 = DAT_100580b0 - DAT_100580b4; iVar8 != 0; iVar8 = iVar8 + -1) {
          uVar6 = uVar22;
          if (((uint)puVar18 & 7) != 0) {
            iVar19 = -(((uint)puVar18 & 7) - 8);
            do {
              *(undefined1 *)puVar18 = 0;
              uVar6 = uVar6 - 1;
              if (uVar6 == 0) goto LAB_1000d743;
              puVar18 = (undefined8 *)((int)puVar18 + 1);
              iVar19 = iVar19 + -1;
            } while (iVar19 != 0);
          }
          for (uVar20 = uVar6 >> 3; uVar20 != 0; uVar20 = uVar20 - 1) {
            *puVar18 = 0;
            puVar18 = puVar18 + 1;
          }
          for (uVar6 = uVar6 & 7; uVar6 != 0; uVar6 = uVar6 - 1) {
            *(undefined1 *)puVar18 = 0;
            puVar18 = (undefined8 *)((int)puVar18 + 1);
          }
LAB_1000d743:
          puVar18 = (undefined8 *)((int)puVar18 + iVar12 * 2 + iVar23 * -2);
        }
      }
    }
    else {
      iVar12 = (int)DAT_100273c0;
      puVar18 = (undefined8 *)(DAT_1002956c + (iVar12 * DAT_100580b4 + DAT_100580ac) * 2);
      iVar23 = DAT_100580a8 - DAT_100580ac;
      uVar22 = iVar23 * 2;
      for (iVar8 = DAT_100580b0 - DAT_100580b4; iVar8 != 0; iVar8 = iVar8 + -1) {
        uVar6 = uVar22;
        if (((uint)puVar18 & 7) != 0) {
          iVar19 = -(((uint)puVar18 & 7) - 8);
          do {
            *(undefined1 *)puVar18 = 0;
            uVar6 = uVar6 - 1;
            if (uVar6 == 0) goto LAB_1000d6a9;
            puVar18 = (undefined8 *)((int)puVar18 + 1);
            iVar19 = iVar19 + -1;
          } while (iVar19 != 0);
        }
        for (uVar20 = uVar6 >> 3; uVar20 != 0; uVar20 = uVar20 - 1) {
          *puVar18 = 0;
          puVar18 = puVar18 + 1;
        }
        for (uVar6 = uVar6 & 7; uVar6 != 0; uVar6 = uVar6 - 1) {
          *(undefined1 *)puVar18 = 0;
          puVar18 = (undefined8 *)((int)puVar18 + 1);
        }
LAB_1000d6a9:
        puVar18 = (undefined8 *)((int)puVar18 + iVar12 * 2 + iVar23 * -2);
      }
    }
    DAT_10029570 = 1;
  }
  iVar8 = DAT_100580c4;
  puVar24 = DAT_100580b8;
  if (((DAT_100292b0 & 0x200) != 0) || ((*DAT_100580b8 & 0x30) != 0)) {
    iVar12 = 1;
    if (1 < (short)param_1) {
      puVar13 = (uint *)(param_2 + 0x12);
      do {
        if (*puVar13 != *puVar1) {
          _DAT_10054140 = _DAT_10054140 | 0x20;
          break;
        }
        iVar12 = iVar12 + 1;
        puVar13 = puVar13 + 5;
      } while (iVar12 < (short)param_1);
    }
  }
  if ((_DAT_10054140 & 0x20000) == 0) {
LAB_1000d93d:
    if ((iVar8 != 8) && ((*puVar24 & 0x1000) != 0)) {
      _DAT_10054140 = _DAT_10054140 | 0x80000;
    }
  }
  else {
    if ((*DAT_100580b8 & 0x400) == 0) {
      _DAT_10054140 = _DAT_10054140 | 0x4000;
    }
    if (DAT_10056350 != 0) {
      _DAT_10054140 = _DAT_10054140 | 0x40000;
    }
    if (((bVar2 & 2) == 0) || ((*DAT_100580b8 & 0x30) != 0)) {
      if ((*puVar1 == 0xffffff) && ((*DAT_100580b8 & 0x30) == 0)) {
        psVar9 = (short *)0x7;
      }
      else {
        _DAT_10054140 = _DAT_10054140 | 0x20;
        psVar9 = param_2;
      }
    }
    else {
      psVar9 = (short *)((int)((*puVar1 & 0xff) - 0x80) >> 4);
      if ((int)psVar9 < 0) {
        psVar9 = (short *)0x0;
      }
    }
    if ((_DAT_10054140 & 0x20) != 0) goto LAB_1000d93d;
    if ((DAT_100580c4 == 8) && (DAT_10027590 != 0)) {
      psVar9 = psVar9 + 4;
    }
    if ((DAT_10056308 != psVar9) && (DAT_100580c4 == 8)) {
      iVar12 = 0;
      puVar10 = &DAT_10053000 + (int)psVar9 * 0x100;
      DAT_10056308 = psVar9;
      do {
        uVar4 = *puVar10;
        puVar10 = puVar10 + 1;
        (&DAT_10054160)[iVar12] = uVar4;
        iVar12 = iVar12 + 1;
      } while (iVar12 < 0x100);
      puVar24 = DAT_100580b8;
      goto LAB_1000d93d;
    }
    if (DAT_1005634c == psVar9) goto LAB_1000d93d;
    if (DAT_100580c4 != 8) {
      puVar14 = &DAT_100563c0;
      iVar12 = 0x100;
      DAT_1005634c = psVar9;
      do {
        *puVar14 = puVar14[(int)psVar9 * 0x100 + -0x838];
        puVar14 = puVar14 + 1;
        iVar12 = iVar12 + -1;
      } while (iVar12 != 0);
      goto LAB_1000d93d;
    }
  }
  if (((_DAT_10054140 & 0x20) == 0) || ((short)param_1 < 3)) {
    if ((_DAT_10054140 & 0x10000) == 0) {
      local_10 = (uint)(byte)*puVar1;
      local_8 = (uint)*(byte *)((int)param_2 + 0x11);
      local_14 = (uint)*(byte *)(param_2 + 9);
    }
    else {
      lVar27 = ftol((float10)(byte)*puVar1 * (float10)local_30);
      local_10 = (uint)lVar27;
      lVar27 = ftol((float10)*(byte *)((int)param_2 + 0x11) * (float10)local_30);
      local_8 = (uint)lVar27;
      lVar27 = ftol((float10)*(byte *)(param_2 + 9) * (float10)local_30);
      local_14 = (uint)lVar27;
      iVar8 = DAT_100580c4;
    }
    if (iVar8 == 8) {
      if (DAT_10027590 == 0) {
        if ((_DAT_10054140 & 0x2000) != 0) {
          uVar22 = *(uint *)(&DAT_100275d8 + local_8 * 4);
          uVar6 = *(uint *)(&DAT_100275d8 + local_14 * 4);
          uVar20 = *(uint *)(&DAT_100275d8 + local_10 * 4);
          uVar7 = 0;
          puVar15 = (ushort *)((int)register0x00000010 + -0x3e);
          do {
            uVar11 = uVar7 | uVar20;
            uVar25 = uVar7 | uVar22;
            uVar26 = uVar7 | uVar6;
            uVar7 = uVar7 + 4;
            *puVar15 = (ushort)(byte)PTR_DAT_100274ec
                                     [(uint)(ushort)((short)((int)local_14 / 0x33) + 10 +
                                                    ((short)((int)local_8 / 0x33) +
                                                    (short)((int)local_10 / 0x33) * 6) * 6) +
                                      *(int *)(&DAT_10027598 + uVar26 * 4) +
                                      (*(int *)(&DAT_10027598 + uVar25 * 4) +
                                      *(int *)(&DAT_10027598 + uVar11 * 4) * 6) * 6];
            puVar15 = puVar15 + 1;
          } while ((int)uVar7 < 0x10);
        }
      }
      else {
        _DAT_10054140 = _DAT_10054140 & 0xfffeffff | 0x2000;
        local_30 = *(float *)(**(int **)(DAT_1005b75c + 0x294) +
                              (uint)*(byte *)((int)param_3 + 3) * 8 + 4);
      }
    }
    else if ((iVar8 == 0x10) && ((_DAT_10054140 & 0x2000) != 0)) {
      iVar8 = (int)local_10 >> ((byte)DAT_10054010 & 0x1f);
      iVar23 = (int)local_8 >> ((byte)DAT_10054018 & 0x1f);
      iVar12 = (int)local_14 >> ((byte)DAT_10052fc8 & 0x1f);
      uVar22 = 0;
      param_3 = (ushort *)((int)register0x00000010 + -0x3e);
      while( true ) {
        iVar19 = iVar8;
        if (iVar8 != DAT_10056348) {
          iVar19 = iVar8 + *(int *)(&DAT_10027598 +
                                   ((int)local_10 >> ((byte)DAT_10054010 - 2 & 0x1f) & 3U | uVar22)
                                   * 4);
        }
        iVar21 = iVar23;
        if (iVar23 != DAT_10056360) {
          iVar21 = iVar23 + *(int *)(&DAT_10027598 +
                                    ((int)local_8 >> ((byte)DAT_10054018 - 2 & 0x1f) & 3U | uVar22)
                                    * 4);
        }
        iVar16 = iVar12;
        if (iVar12 != DAT_10054014) {
          iVar16 = iVar12 + *(int *)(&DAT_10027598 +
                                    ((int)local_14 >> ((byte)DAT_10052fc8 - 2 & 0x1f) & 3U | uVar22)
                                    * 4);
        }
        uVar22 = uVar22 + 4;
        *param_3 = (ushort)(iVar19 << ((byte)DAT_10056398 & 0x1f)) |
                   (ushort)(iVar21 << ((byte)DAT_100563a0 & 0x1f)) |
                   (ushort)(iVar16 << ((byte)DAT_100542cc & 0x1f));
        if (0xf < (int)uVar22) break;
        param_3 = param_3 + 1;
      }
    }
    if ((short)param_1 < 3) {
      RasterizeLine((int)(short)param_1,param_2,(uint *)((int)register0x00000010 + -0x40));
      return;
    }
  }
  iVar8 = 1;
  uVar22 = (uint)(short)param_1;
  sVar17 = param_2[1];
  local_2c = *param_2;
  psVar9 = param_2;
  local_34._0_2_ = sVar17;
  local_2a = local_2c;
  if (1 < (int)uVar22) {
    do {
      sVar5 = psVar9[0xb];
      if (sVar5 < sVar17) {
        sVar17 = sVar5;
      }
      else if ((short)local_34 < sVar5) {
        local_34._0_2_ = sVar5;
      }
      sVar5 = psVar9[10];
      if (sVar5 < local_2c) {
        local_2c = sVar5;
      }
      else if (local_2a < sVar5) {
        local_2a = sVar5;
      }
      iVar8 = iVar8 + 1;
      psVar9 = psVar9 + 10;
    } while (iVar8 < (int)uVar22);
  }
  if ((bVar2 & 8) != 0) {
    _DAT_10054140 = 0x200000;
    FUN_1000f410(uVar22,(int)param_2,(ushort *)((int)register0x00000010 + -0x40));
    return;
  }
  if ((bVar2 & 0x40) != 0) {
    _DAT_10054140 = _DAT_10054140 | 0x400000;
    FUN_1000f410(uVar22,(int)param_2,(ushort *)((int)register0x00000010 + -0x40));
    return;
  }
  if ((_DAT_10054140 & 0x20000) != 0) {
    FUN_10010ca0();
    FUN_100120d0(uVar22,param_2,(int)register0x00000010 - 0x40);
    FUN_10010fb0();
    return;
  }
  if (DAT_100580c4 != 8) {
    if (DAT_100580c4 == 0x10) {
      uVar6 = _DAT_10054140 & 0x30022;
      if (uVar6 < 0x21) {
        if (uVar6 == 0x20) {
          if (((**(byte **)(DAT_1005b75c + 0x848) & 0x10) != 0) && ((*DAT_100580b8 & 0x2000) == 0))
          {
            WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                             RasterizeSpan_1001ab80);
            return;
          }
          pcVar28 = FUN_10017520;
          goto LAB_1000e360;
        }
        if (uVar6 == 2) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_10018140);
          return;
        }
      }
      else if (uVar6 < 0x10001) {
        if (uVar6 == 0x10000) {
          FUN_1000e380(uVar22,(int)param_2,(ushort *)((int)register0x00000010 + -0x40));
          return;
        }
        if (uVar6 == 0x22) {
          if (((**(byte **)(DAT_1005b75c + 0x848) & 0x10) == 0) || ((*DAT_100580b8 & 0x2000) != 0))
          {
            WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,FUN_10017840);
            return;
          }
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_1001af50);
          return;
        }
      }
      else {
        if (uVar6 == 0x10002) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_100181f0);
          return;
        }
        if (uVar6 == 0x10020) {
          pcVar28 = RasterizeSpan_10017c10;
          goto LAB_1000e360;
        }
        if (uVar6 == 0x10022) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_10017e70);
          return;
        }
      }
      if (4 < ((byte)**(uint **)(DAT_1005b75c + 0x848) & 0xf)) {
        if (((**(uint **)(DAT_1005b75c + 0x848) & 0x10) == 0) || ((*DAT_100580b8 & 0x2000) != 0)) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,FUN_10017440);
          return;
        }
        WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,RasterizeSpan_1001a9b0)
        ;
        return;
      }
      pcVar28 = FUN_100173c0;
    }
    else if (DAT_100580c4 == 0x20) {
      uVar6 = _DAT_10054140 & 0x10022;
      if (uVar6 < 0x21) {
        if (uVar6 == 0x20) {
          pcVar28 = RasterizeSpan_10019620;
          goto LAB_1000e360;
        }
        if (uVar6 == 2) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_10019cb0);
          return;
        }
      }
      else if (uVar6 < 0x10001) {
        if (uVar6 == 0x10000) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_10019d20);
          return;
        }
        if (uVar6 == 0x22) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_10019730);
          return;
        }
      }
      else {
        if (uVar6 == 0x10002) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_10019df0);
          return;
        }
        if (uVar6 == 0x10020) {
          pcVar28 = RasterizeSpan_100198f0;
          goto LAB_1000e360;
        }
        if (uVar6 == 0x10022) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_10019ab0);
          return;
        }
      }
      if (4 < ((byte)**(uint **)(DAT_1005b75c + 0x848) & 0xf)) {
        if (((**(uint **)(DAT_1005b75c + 0x848) & 0x10) == 0) || ((*DAT_100580b8 & 0x2000) != 0)) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_10019590);
          return;
        }
        WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,RasterizeSpan_1001ab20)
        ;
        return;
      }
      pcVar28 = RasterizeSpan_10019560;
    }
    else {
      if (DAT_100580c4 != 0x18) {
        return;
      }
      uVar6 = _DAT_10054140 & 0x10022;
      if (uVar6 < 0x21) {
        if (uVar6 == 0x20) {
          pcVar28 = RasterizeSpan_10019ff0;
          goto LAB_1000e360;
        }
        if (uVar6 == 2) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_1001a6c0);
          return;
        }
      }
      else if (uVar6 < 0x10001) {
        if (uVar6 == 0x10000) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_1001a750);
          return;
        }
        if (uVar6 == 0x22) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_1001a100);
          return;
        }
      }
      else {
        if (uVar6 == 0x10002) {
          pcVar28 = RasterizeSpan_1001a850;
          goto LAB_1000e360;
        }
        if (uVar6 == 0x10020) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_1001a2d0);
          return;
        }
        if (uVar6 == 0x10022) {
          WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,
                           RasterizeSpan_1001a4a0);
          return;
        }
      }
      pcVar28 = RasterizeSpan_10019f30;
    }
    goto LAB_1000e360;
  }
  uVar6 = _DAT_10054140 & 0x30022;
  if (uVar6 < 0x21) {
    if (uVar6 == 0x20) {
      WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,RasterizeSpan_10018470);
      return;
    }
    if (uVar6 == 2) {
      WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,RasterizeSpan_10018850);
      return;
    }
LAB_1000de82:
    if ((((byte)**(uint **)(DAT_1005b75c + 0x848) & 0xf) < 5) || (local_30 != 0.0)) {
      FUN_1000e6e0(uVar22,(int)param_2,(ushort *)((int)register0x00000010 + -0x40));
      return;
    }
    if (((**(uint **)(DAT_1005b75c + 0x848) & 0x10) == 0) || ((*DAT_100580b8 & 0x2000) != 0)) {
      WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,RasterizeSpan_100183a0);
      return;
    }
    WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,RasterizeSpan_1001aa70);
    return;
  }
  if (uVar6 < 0x10001) {
    if (uVar6 == 0x10000) {
      WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,RasterizeSpan_100189e0);
      return;
    }
    if (uVar6 != 0x22) goto LAB_1000de82;
    pcVar28 = RasterizeSpan_10018620;
  }
  else {
    if (uVar6 != 0x10002) {
      if (uVar6 == 0x10020) {
        WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,RasterizeSpan_10018d20)
        ;
        return;
      }
      if (uVar6 == 0x10022) {
        WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,RasterizeSpan_100192f0)
        ;
        return;
      }
      goto LAB_1000de82;
    }
    pcVar28 = RasterizeSpan_10018f30;
  }
LAB_1000e360:
  WalkPolygonEdges(uVar22,(int)param_2,(int)register0x00000010 + -0x40,pcVar28);
  return;
}

/* 1000e380  FUN_1000e380  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_1000e380(uint param_1,int param_2,ushort *param_3)

{
  ushort uVar1;
  bool bVar2;
  float fVar3;
  short sVar4;
  bool bVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  ushort *puVar11;
  ushort *puVar12;
  bool bVar13;
  ushort *local_64;
  uint local_5c;
  uint local_58;
  uint local_54;
  uint local_50;
  uint local_4c;
  uint local_48;
  int local_44;
  uint local_3c;
  uint local_38;
  int local_34;
  int local_30;
  uint local_2c;
  undefined4 local_20;
  undefined4 local_10;
  
  bVar5 = true;
  local_64 = (ushort *)((uint)param_3[5] * DAT_100562ec + DAT_10029564);
  fVar3 = 1.0 - *(float *)(param_3 + 8);
  local_5c = (uint)param_3[7];
  local_54 = (uint)param_3[5];
  local_4c = param_1;
  local_58 = local_5c;
  local_50 = local_54;
  local_48 = local_54;
  do {
    if ((int)(uint)param_3[6] <= (int)local_48) {
      return;
    }
    if ((int)(uint)DAT_100273c2 <= (int)local_48) {
      return;
    }
    puVar11 = param_3;
    if ((int)local_48 < 0) {
      return;
    }
    do {
      if (local_50 != local_48) break;
      uVar7 = local_58;
      if ((int)local_58 < 1) {
        uVar7 = param_1;
      }
      puVar11 = (ushort *)(param_2 + (uVar7 - 1) * 0x14);
      local_50 = (uint)puVar11[1];
      if (local_50 - local_48 != 0 && (int)local_48 <= (int)local_50) {
        local_44 = 1;
        uVar7 = (uint)*(ushort *)(param_2 + local_58 * 0x14);
        local_3c = uVar7 * 0x100;
        iVar6 = (uint)*puVar11 * 0x100 + uVar7 * -0x100;
        local_38 = 0;
        if (iVar6 != 0) {
          local_38 = iVar6 / (int)(local_50 - local_48);
        }
      }
      local_58 = local_58 - 1;
      if ((int)local_58 < 0) {
        local_58 = param_1 - 1;
      }
      uVar7 = local_4c - 1;
      bVar13 = 0 < (int)local_4c;
      local_4c = uVar7;
    } while (uVar7 != 0 && bVar13);
    do {
      bVar13 = SBORROW4(local_54,local_48);
      if (local_54 != local_48) break;
      uVar7 = local_5c + 1;
      if (uVar7 == param_1) {
        uVar7 = 0;
      }
      puVar11 = (ushort *)(param_2 + uVar7 * 0x14);
      local_54 = (uint)puVar11[1];
      if (local_54 - local_48 != 0 && (int)local_48 <= (int)local_54) {
        local_34 = 1;
        uVar7 = (uint)*(ushort *)(param_2 + local_5c * 0x14);
        local_30 = uVar7 * 0x100;
        iVar6 = (uint)*puVar11 * 0x100 + uVar7 * -0x100;
        local_2c = 0;
        if (iVar6 != 0) {
          local_2c = iVar6 / (int)(local_54 - local_48);
        }
      }
      local_5c = local_5c + 1;
      if (local_5c == param_1) {
        local_5c = 0;
      }
      bVar13 = SBORROW4(local_4c,1);
      uVar7 = local_4c - 1;
      bVar2 = 0 < (int)local_4c;
      local_4c = uVar7;
    } while (uVar7 != 0 && bVar2);
    uVar7 = local_30 >> 8;
    if (bVar13 != (int)uVar7 < 0) {
      return;
    }
    uVar9 = (int)local_3c >> 8;
    if ((int)uVar9 < (int)uVar7) {
      return;
    }
    if (uVar9 != uVar7) {
      if ((int)(uint)DAT_100273c0 < (int)uVar9) {
        return;
      }
      puVar12 = local_64 + uVar7;
      iVar6 = uVar9 - uVar7;
      if ((_DAT_10054140 & 0x2000) == 0) {
        uVar10 = CONCAT22(*param_3,*param_3);
      }
      else {
        puVar11 = (ushort *)(local_48 & 1);
        uVar10 = *(uint *)(param_3 + (int)puVar11 * 2 + 1);
        if ((uVar7 & 1) == 0) {
          uVar10 = uVar10 >> 0x10 | uVar10 << 0x10;
        }
      }
      do {
        uVar1 = *puVar12;
        puVar11 = (ushort *)CONCAT22((short)((uint)puVar11 >> 0x10),uVar1);
        if (bVar5) {
          bVar5 = false;
          local_20 = (uint)uVar1;
LAB_1000e59d:
          local_20._2_2_ = (ushort)local_20;
          local_20 = CONCAT22(local_20._2_2_,uVar1);
          uVar8 = (int)ROUND((float)(int)((uint)puVar11 >> ((byte)DAT_10056398 & 0x1f) &
                                         DAT_10056348) * fVar3) << ((byte)DAT_10056398 & 0x1f) |
                  (int)ROUND((float)(int)((uint)puVar11 >> ((byte)DAT_100563a0 & 0x1f) &
                                         DAT_10056360) * fVar3) << ((byte)DAT_100563a0 & 0x1f) |
                  (int)ROUND((float)(int)((uint)puVar11 >> ((byte)DAT_100542cc & 0x1f) &
                                         DAT_10054014) * fVar3) << ((byte)DAT_100542cc & 0x1f);
          local_10._2_2_ = (undefined2)local_10;
          local_10 = CONCAT22(local_10._2_2_,(short)uVar8);
        }
        else {
          uVar8 = local_10;
          if (uVar1 != (ushort)local_20) {
            uVar8 = local_10 >> 0x10;
            if (uVar1 != local_20._2_2_) goto LAB_1000e59d;
          }
        }
        sVar4 = (short)uVar10;
        uVar10 = uVar10 >> 0x10 | uVar10 << 0x10;
        *puVar12 = (short)uVar8 + sVar4;
        puVar12 = puVar12 + 1;
        iVar6 = iVar6 + -1;
      } while (iVar6 != 0);
      if ((_DAT_10054140 & 0x80000) != 0) {
        if (((local_2c != 0) && ((int)(short)param_3[10] < (int)uVar7)) &&
           ((local_34 == 0 || ((int)local_2c < 0)))) {
          FUN_10011b30((int)local_64,uVar7,local_2c);
        }
        if (((local_38 != 0) && ((int)(short)param_3[0xb] != uVar9)) &&
           ((local_44 == 0 || (0 < (int)local_38)))) {
          FUN_10011e00(local_64,uVar9 - 1,local_38,local_3c);
        }
        local_34 = 0;
        local_44 = 0;
      }
    }
    local_64 = (ushort *)((int)local_64 + DAT_100562ec);
    local_3c = local_3c + local_38;
    local_30 = local_30 + local_2c;
    local_48 = local_48 + 1;
  } while( true );
}

/* 1000e6e0  FUN_1000e6e0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_1000e6e0(int param_1,int param_2,ushort *param_3)

{
  ushort uVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  short sVar6;
  uint uVar7;
  uint uVar8;
  uint *puVar9;
  uint uVar10;
  uint *puVar11;
  uint local_38;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  uint local_24;
  int local_20;
  uint local_1c;
  int local_18;
  uint local_14;
  int local_8;
  int local_4;
  
  uVar1 = param_3[5];
  local_24 = (uint)uVar1;
  local_18 = DAT_100562ec * (short)uVar1 + DAT_10029564;
  local_28 = (int)(short)param_3[7];
  local_34 = param_1;
  local_20 = local_28;
  local_1c = local_24;
  local_14 = local_24;
  if ((short)uVar1 < (short)param_3[6]) {
    while ((sVar6 = (short)local_14, sVar6 < DAT_100273c2 && (-1 < sVar6))) {
      iVar5 = local_28;
      uVar1 = (ushort)local_24;
      do {
        if (sVar6 < (short)uVar1) {
          local_28 = iVar5;
          break;
        }
        local_28 = iVar5 + -1;
        iVar2 = local_28;
        if (local_28 < 0) {
          iVar2 = param_1 + -1;
        }
        uVar1 = *(ushort *)(param_2 + 2 + iVar2 * 0x14);
        local_24 = (uint)uVar1;
        if (sVar6 < (short)uVar1) {
          iVar5 = (int)*(short *)(param_2 + iVar5 * 0x14);
          local_30 = iVar5 * 0x100;
          local_8 = (*(short *)(param_2 + iVar2 * 0x14) * 0x100 + iVar5 * -0x100) /
                    ((int)(short)uVar1 - (int)sVar6);
        }
        if (local_28 < 0) {
          local_28 = param_1 + -1;
        }
        local_34 = local_34 + -1;
        iVar5 = local_28;
      } while (0 < local_34);
      iVar5 = local_20;
      uVar1 = (ushort)local_1c;
      do {
        local_20 = iVar5;
        if (sVar6 < (short)uVar1) break;
        local_20 = iVar5 + 1;
        iVar2 = local_20;
        if (local_20 == param_1) {
          iVar2 = 0;
        }
        uVar1 = *(ushort *)(param_2 + 2 + iVar2 * 0x14);
        local_1c = (uint)uVar1;
        if (sVar6 < (short)uVar1) {
          iVar5 = (int)*(short *)(param_2 + iVar5 * 0x14);
          local_2c = iVar5 * 0x100;
          local_4 = (*(short *)(param_2 + iVar2 * 0x14) * 0x100 + iVar5 * -0x100) /
                    ((int)(short)uVar1 - (int)sVar6);
        }
        if (local_20 == param_1) {
          local_20 = 0;
        }
        local_34 = local_34 + -1;
        iVar5 = local_20;
      } while (0 < local_34);
      uVar4 = local_2c >> 8;
      uVar7 = local_30 >> 8;
      if ((int)uVar7 < (int)uVar4) {
        return;
      }
      if ((int)uVar4 < 0) {
        return;
      }
      if ((int)DAT_100273c0 < (int)uVar7) {
        return;
      }
      if (uVar4 != uVar7) {
        uVar8 = uVar7 - uVar4;
        puVar9 = (uint *)(uVar4 + local_18);
        if ((_DAT_10054140 & 0x2000) == 0) {
          uVar3 = (uint)*param_3 * 0x1010101;
        }
        else {
          uVar3 = ((uint)param_3[(local_14 & 1) * 2 + 1] * 0x100 +
                  (uint)param_3[(local_14 & 1) * 2 + 2]) * 0x10001;
        }
        if (DAT_10027590 != 0) {
          uVar10 = *(uint *)(param_3 + 8);
          if ((local_14 & 1) != 0) {
            uVar10 = (int)uVar10 >> 0x10;
          }
          local_38 = uVar10 & 0xffff;
        }
        if ((DAT_10027590 == 0) || (local_38 == 0)) {
          uVar10 = uVar4 & 3;
          if (uVar10 != 0) {
            local_38 = uVar3;
            if ((uVar4 & 1) == 0) {
              local_38 = uVar3 << 8;
            }
            if (0 < (int)(4 - uVar10)) {
              iVar5 = (((uVar4 + uVar8) - uVar7) - uVar10) + 4;
              do {
                if ((int)uVar8 < 1) break;
                *(char *)puVar9 = (char)(local_38 >> 0x18);
                puVar9 = (uint *)((int)puVar9 + 1);
                local_38 = local_38 << 8;
                uVar8 = uVar8 - 1;
                iVar5 = iVar5 + -1;
              } while (0 < iVar5);
            }
          }
          iVar5 = (int)uVar8 >> 2;
          if (0 < iVar5) {
            puVar11 = puVar9;
            for (iVar2 = iVar5; iVar2 != 0; iVar2 = iVar2 + -1) {
              *puVar11 = uVar3;
              puVar11 = puVar11 + 1;
            }
            puVar9 = puVar9 + iVar5;
          }
          for (uVar8 = uVar8 & 3; uVar8 != 0; uVar8 = uVar8 - 1) {
            *(char *)puVar9 = (char)uVar3;
            puVar9 = (uint *)((int)puVar9 + 1);
            uVar3 = (int)uVar3 >> 8;
          }
        }
        else if (((char)local_38 == '\0') || ((char)(local_38 >> 8) == '\0')) {
          if ((uVar4 & 1) != 0) {
            uVar3 = (int)uVar3 >> 8;
            local_38 = (int)local_38 >> 8;
          }
          if ((char)local_38 == '\0') {
            uVar3 = (int)uVar3 >> 8;
            uVar8 = uVar8 - 1;
            puVar9 = (uint *)((int)puVar9 + 1);
          }
          iVar5 = (int)(uVar8 + 1) >> 1;
          if (0 < iVar5) {
            do {
              *(char *)puVar9 = (char)uVar3;
              puVar9 = (uint *)((int)puVar9 + 2);
              iVar5 = iVar5 + -1;
            } while (iVar5 != 0);
          }
        }
      }
      local_18 = local_18 + DAT_100562ec;
      local_2c = local_2c + local_4;
      local_30 = local_30 + local_8;
      local_14 = local_14 + 1;
      if ((short)param_3[6] <= (short)local_14) {
        return;
      }
    }
  }
  return;
}

/* 1000ea10  RasterizeLine  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl RasterizeLine(int param_1,short *param_2,uint *param_3)

{
  short *psVar1;
  ushort *puVar2;
  short sVar3;
  short sVar4;
  bool bVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  byte bVar9;
  byte bVar10;
  byte bVar11;
  int iVar12;
  uint uVar13;
  uint uVar14;
  uint uVar15;
  int iVar16;
  uint *puVar17;
  float10 extraout_ST0;
  float10 fVar18;
  longlong lVar19;
  int local_64;
  short *local_60;
  uint *local_5c;
  int local_58;
  int local_54;
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_38;
  undefined4 local_34;
  int local_30;
  int local_2c;
  uint local_28;
  uint local_1c;
  int local_18;
  int local_14;
  int local_8;
  
  psVar1 = param_2 + 10;
  if ((param_1 == 1) || ((*param_2 == *psVar1 && (param_2[1] == param_2[0xb])))) {
    iVar12 = (int)*param_2;
    if ((DAT_100580ac <= iVar12) &&
       (((iVar12 < DAT_100580a8 && (iVar6 = (int)param_2[1], DAT_100580b4 <= iVar6)) &&
        (iVar6 < DAT_100580b0)))) {
      puVar17 = param_3;
      if (DAT_100580c4 == 0x10) {
        local_60 = (short *)(DAT_10029564 + DAT_100562ec * iVar6 + iVar12 * 2);
      }
      else if (DAT_100580c4 == 0x20) {
        local_5c = (uint *)(DAT_10029564 + DAT_100562ec * iVar6 + iVar12 * 4);
      }
      else if (DAT_100580c4 == 0x18) {
        puVar17 = (uint *)(iVar12 * 3 + DAT_10029564 + DAT_100562ec * iVar6);
      }
      else {
        puVar17 = (uint *)(DAT_100562ec * iVar6 + DAT_10029564 + iVar12);
      }
      if ((_DAT_10054140 & 2) == 0) {
        if (DAT_100580c4 == 0x10) {
          *local_60 = (short)*param_3;
          return;
        }
        if (DAT_100580c4 == 0x20) {
          *local_5c = param_3[6];
          return;
        }
        if (DAT_100580c4 == 0x18) {
          *(short *)puVar17 = (short)param_3[6];
          *(undefined1 *)((int)puVar17 + 2) = *(undefined1 *)((int)param_3 + 0x1a);
          return;
        }
        *(char *)puVar17 = (char)*param_3;
      }
      else {
        puVar2 = (ushort *)(DAT_1002956c + (DAT_100273c0 * iVar6 + iVar12) * 2);
        if (_DAT_100443b4 < *(float *)(param_2 + 2)) {
          lVar19 = ftol((((float10)_DAT_10046468 - (float10)*(float *)(param_2 + 2)) *
                        (((float10)_DAT_100443b4 * (float10)2.6843546e+08) /
                        ((float10)_DAT_10046468 - (float10)_DAT_100443b4))) /
                        (float10)*(float *)(param_2 + 2));
          iVar12 = (int)lVar19;
        }
        else {
          iVar12 = 0xfffffff;
        }
        if ((int)(uint)*puVar2 <= iVar12 >> 0xc) {
          *puVar2 = (ushort)(iVar12 >> 0xc);
          if (DAT_100580c4 == 0x10) {
            *local_60 = (short)*param_3;
            return;
          }
          if (DAT_100580c4 == 0x20) {
            *local_5c = param_3[6];
            return;
          }
          if (DAT_100580c4 == 0x18) {
            *(short *)puVar17 = (short)param_3[6];
            *(undefined1 *)((int)puVar17 + 2) = *(undefined1 *)((int)param_3 + 0x1a);
            return;
          }
          *(char *)puVar17 = (char)*param_3;
          return;
        }
      }
    }
  }
  else {
    local_34 = psVar1;
    if (param_2[0xb] < param_2[1]) {
      local_34 = param_2;
      param_2 = psVar1;
    }
    sVar3 = *param_2;
    sVar4 = *local_34;
    param_1 = (int)sVar3;
    uVar13 = sVar4 - param_1 >> 0x1f;
    local_18 = (sVar4 - param_1 ^ uVar13) - uVar13;
    local_64 = (int)param_2[1];
    iVar12 = local_34[1] - local_64;
    bVar5 = local_18 < iVar12;
    if (bVar5) {
      local_30 = 0;
      local_2c = ((sVar3 <= sVar4) - 1 & 0xfffffffe) + 1;
      local_38 = iVar12;
    }
    else {
      local_30 = ((sVar3 <= sVar4) - 1 & 0xfffffffe) + 1;
      local_2c = 0;
      local_38 = local_18;
      local_18 = iVar12;
    }
    local_1c = (uint)bVar5;
    local_28 = (uint)!bVar5;
    local_14 = local_38 - (uint)(DAT_1002955c == 0);
    if ((_DAT_10054140 & 0x80000) == 0) {
      local_58 = local_38 >> 1;
    }
    else {
      local_58 = 0;
    }
    uVar13 = _DAT_10054140 & 2;
    if (uVar13 != 0) {
      fVar18 = ((float10)_DAT_100443b4 * (float10)2.6843546e+08) /
               ((float10)_DAT_10046468 - (float10)_DAT_100443b4);
      if (_DAT_100443b4 < *(float *)(param_2 + 2)) {
        lVar19 = ftol((((float10)_DAT_10046468 - (float10)*(float *)(param_2 + 2)) * fVar18) /
                      (float10)*(float *)(param_2 + 2));
        local_54 = (int)lVar19;
        fVar18 = extraout_ST0;
      }
      else {
        local_54 = 0xfffffff;
      }
      if (_DAT_100443b4 < *(float *)(local_34 + 2)) {
        lVar19 = ftol((((float10)_DAT_10046468 - (float10)*(float *)(local_34 + 2)) * fVar18) /
                      (float10)*(float *)(local_34 + 2));
        iVar12 = (int)lVar19;
      }
      else {
        iVar12 = 0xfffffff;
      }
      local_8 = (iVar12 - local_54) / local_38;
    }
    if (-1 < local_14) {
      local_44 = param_1 * 3;
      local_50 = local_2c + param_1;
      local_3c = local_28 + local_64;
      local_14 = local_14 + 1;
      local_40 = local_50 * 3;
      local_48 = local_50 * 4;
      local_4c = local_50 * 2;
      iVar12 = DAT_100580c4;
      puVar17 = param_3;
      do {
        if (((DAT_100580ac <= param_1) && (param_1 < DAT_100580a8)) &&
           ((DAT_100580b4 <= local_64 && (local_64 < DAT_100580b0)))) {
          if (iVar12 == 0x10) {
            local_60 = (short *)(DAT_10029564 + local_64 * DAT_100562ec + param_1 * 2);
          }
          else if (iVar12 == 0x20) {
            local_5c = (uint *)(DAT_10029564 + local_64 * DAT_100562ec + param_1 * 4);
          }
          else {
            if (iVar12 == 0x18) {
              iVar7 = local_64 * DAT_100562ec + DAT_10029564;
              iVar6 = local_44;
            }
            else {
              iVar7 = local_64 * DAT_100562ec + param_1;
              iVar6 = DAT_10029564;
            }
            puVar17 = (uint *)(iVar7 + iVar6);
          }
          if (uVar13 == 0) {
            if ((((_DAT_10054140 & 0x80000) == 0) || (local_58 == 0)) || (iVar12 == 8)) {
              if (iVar12 == 0x10) {
                *local_60 = (short)*param_3;
                iVar12 = DAT_100580c4;
              }
              else if (iVar12 == 0x20) {
                *local_5c = param_3[6];
                iVar12 = DAT_100580c4;
              }
              else if (iVar12 == 0x18) {
                *(short *)puVar17 = (short)param_3[6];
                *(undefined1 *)((int)puVar17 + 2) = *(undefined1 *)((int)param_3 + 0x1a);
                iVar12 = DAT_100580c4;
              }
              else {
                *(char *)puVar17 = (char)*param_3;
                iVar12 = DAT_100580c4;
              }
            }
            else {
              iVar6 = (local_58 << 0xb) / local_38;
              iVar16 = (int)*(short *)(*(int *)(DAT_1005b75c + 700) + 0x1000 + iVar6 * 2);
              uVar13 = param_3[6];
              iVar7 = 0x4000 - iVar16;
              if (iVar12 == 0x10) {
                uVar13 = (uint)(ushort)*param_3;
                param_2 = (short *)(int)*local_60;
              }
              else if (iVar12 == 0x20) {
                param_2 = (short *)*local_5c;
              }
              else if (iVar12 == 0x18) {
                param_2 = (short *)(*puVar17 & 0xffffff);
              }
              bVar9 = (byte)DAT_10056398;
              uVar15 = (int)uVar13 >> (bVar9 & 0x1f) & DAT_10056348;
              bVar10 = (byte)DAT_100563a0;
              uVar8 = (int)uVar13 >> (bVar10 & 0x1f) & DAT_10056360;
              bVar11 = (byte)DAT_100542cc;
              uVar13 = (int)uVar13 >> (bVar11 & 0x1f) & DAT_10054014;
              uVar14 = (((int)param_2 >> (bVar11 & 0x1f) & DAT_10054014) * iVar7 + uVar13 * iVar16
                       >> 0xe) << (bVar11 & 0x1f) |
                       (((int)param_2 >> (bVar9 & 0x1f) & DAT_10056348) * iVar7 + uVar15 * iVar16 >>
                       0xe) << (bVar9 & 0x1f) |
                       (((int)param_2 >> (bVar10 & 0x1f) & DAT_10056360) * iVar7 + uVar8 * iVar16 >>
                       0xe) << (bVar10 & 0x1f);
              if (DAT_100580c4 == 0x10) {
                *local_60 = (short)uVar14;
              }
              else if (DAT_100580c4 == 0x20) {
                *local_5c = uVar14;
              }
              else if (DAT_100580c4 == 0x18) {
                *(short *)puVar17 = (short)uVar14;
                local_34._2_1_ = (undefined1)(uVar14 >> 0x10);
                *(undefined1 *)((int)puVar17 + 2) = local_34._2_1_;
              }
              if ((((DAT_100580ac <= local_50) && (local_50 < DAT_100580a8)) &&
                  (DAT_100580b4 <= local_3c)) && (local_3c < DAT_100580b0)) {
                if (DAT_100580c4 == 0x10) {
                  local_60 = (short *)(DAT_100562ec * local_3c + DAT_10029564 + local_4c);
                  param_2 = (short *)(int)*local_60;
                }
                else if (DAT_100580c4 == 0x20) {
                  local_5c = (uint *)(DAT_100562ec * local_3c + DAT_10029564 + local_48);
                  param_2 = (short *)*local_5c;
                }
                else if (DAT_100580c4 == 0x18) {
                  puVar17 = (uint *)(DAT_100562ec * local_3c + DAT_10029564 + local_40);
                  param_2 = (short *)(*puVar17 & 0xffffff);
                }
                iVar6 = (int)*(short *)(*(int *)(DAT_1005b75c + 700) + iVar6 * 2);
                iVar12 = 0x4000 - iVar6;
                uVar13 = (((int)param_2 >> ((byte)DAT_100542cc & 0x1f) & DAT_10054014) * iVar12 +
                          uVar13 * iVar6 >> 0xe) << ((byte)DAT_100542cc & 0x1f) |
                         (((int)param_2 >> ((byte)DAT_10056398 & 0x1f) & DAT_10056348) * iVar12 +
                          uVar15 * iVar6 >> 0xe) << ((byte)DAT_10056398 & 0x1f) |
                         (((int)param_2 >> ((byte)DAT_100563a0 & 0x1f) & DAT_10056360) * iVar12 +
                          uVar8 * iVar6 >> 0xe) << ((byte)DAT_100563a0 & 0x1f);
                if (DAT_100580c4 == 0x10) {
                  *local_60 = (short)uVar13;
                }
                else if (DAT_100580c4 == 0x20) {
                  *local_5c = uVar13;
                }
                else if (DAT_100580c4 == 0x18) {
                  *(short *)puVar17 = (short)uVar13;
                  local_34._2_1_ = (undefined1)(uVar13 >> 0x10);
                  *(undefined1 *)((int)puVar17 + 2) = local_34._2_1_;
                }
              }
              iVar12 = DAT_100580c4;
            }
          }
          else {
            iVar6 = local_64 * DAT_100273c0 + param_1;
            if ((int)(uint)*(ushort *)(DAT_1002956c + iVar6 * 2) <= local_54 >> 0xc) {
              *(short *)(DAT_1002956c + iVar6 * 2) = (short)(local_54 >> 0xc);
              if (DAT_100580c4 == 0x10) {
                *local_60 = (short)*param_3;
                iVar12 = DAT_100580c4;
              }
              else if (DAT_100580c4 == 0x20) {
                *local_5c = param_3[6];
                iVar12 = DAT_100580c4;
              }
              else if (DAT_100580c4 == 0x18) {
                *(short *)puVar17 = (short)param_3[6];
                *(undefined1 *)((int)puVar17 + 2) = *(undefined1 *)((int)param_3 + 0x1a);
                iVar12 = DAT_100580c4;
              }
              else {
                *(char *)puVar17 = (char)*param_3;
                iVar12 = DAT_100580c4;
              }
            }
          }
        }
        param_1 = param_1 + local_30;
        local_50 = local_50 + local_30;
        local_4c = local_4c + local_30 * 2;
        local_48 = local_48 + local_30 * 4;
        local_44 = local_44 + local_30 * 3;
        local_40 = local_40 + local_30 * 3;
        local_64 = local_64 + local_1c;
        local_3c = local_3c + local_1c;
        uVar13 = _DAT_10054140 & 2;
        if (uVar13 != 0) {
          local_54 = local_54 + local_8;
        }
        local_58 = local_58 + local_18;
        if (local_38 <= local_58) {
          local_58 = local_58 - local_38;
          param_1 = param_1 + local_2c;
          local_50 = local_50 + local_2c;
          local_4c = local_4c + local_2c * 2;
          local_48 = local_48 + local_2c * 4;
          local_40 = local_40 + local_2c * 3;
          local_44 = local_44 + local_2c * 3;
          local_64 = local_64 + local_28;
          local_3c = local_3c + local_28;
        }
        local_14 = local_14 + -1;
      } while (local_14 != 0);
      return;
    }
  }
  return;
}

/* 1000f410  FUN_1000f410  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_1000f410(int param_1,int param_2,ushort *param_3)

{
  short *psVar1;
  short *psVar2;
  ushort uVar3;
  float fVar4;
  char cVar5;
  char cVar6;
  char cVar7;
  byte bVar8;
  int iVar9;
  int iVar10;
  uint uVar11;
  uint uVar12;
  int iVar13;
  int iVar14;
  uint uVar15;
  uint uVar16;
  uint uVar17;
  int iVar18;
  uint uVar19;
  short sVar20;
  uint uVar21;
  float10 fVar22;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  float10 extraout_ST0_01;
  float10 extraout_ST0_02;
  float10 extraout_ST0_03;
  float10 extraout_ST0_04;
  float10 extraout_ST0_05;
  float10 extraout_ST0_06;
  longlong lVar23;
  longlong lVar24;
  uint local_154;
  undefined4 local_150;
  int local_14c;
  int local_148;
  int local_144;
  float local_140;
  uint local_138;
  int local_134;
  float local_130;
  int local_12c;
  int local_128;
  int local_124;
  int local_120;
  int local_11c;
  uint *local_118;
  ushort *local_114;
  ushort *local_110;
  int local_10c;
  int local_108;
  uint local_104;
  int local_100;
  int local_fc;
  int local_f8;
  int local_f4;
  int local_f0;
  int local_ec;
  float local_e8;
  int local_e4;
  int local_e0;
  int local_d8;
  float local_d4;
  int local_d0;
  int local_c8;
  int local_c4;
  uint *local_c0;
  int local_bc;
  uint local_b8;
  uint local_b4;
  uint local_ac;
  int local_a8;
  ushort *local_a4;
  float local_a0;
  int local_9c;
  int local_98;
  int local_94;
  int local_90;
  int local_8c;
  uint local_88;
  int local_84;
  int local_80;
  uint local_7c;
  int local_78;
  int local_74;
  int local_70;
  int local_6c;
  int local_68;
  int local_64;
  int local_60;
  int local_5c;
  int local_58;
  int local_54;
  int local_50;
  int local_4c;
  uint local_48;
  int local_44;
  int local_40;
  uint local_3c;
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
  int local_c;
  int local_8;
  int local_4;
  
  iVar13 = (int)(short)param_3[5];
  local_114 = (ushort *)(DAT_100562ec * iVar13 + DAT_10029564);
  if ((_DAT_10054140 & 2) != 0) {
    local_d8 = DAT_1002956c + DAT_100273c0 * iVar13 * 2;
  }
  if ((_DAT_10054140 & 0x20002) != 0) {
    local_130 = _DAT_100443b4 * 2.6843546e+08;
  }
  if ((_DAT_10054140 & 0x10000) != 0) {
    local_140 = *(float *)(param_3 + 8);
    local_c8 = 1;
  }
  if ((_DAT_10054140 & 0x200000) == 0) {
    if (((_DAT_10054140 & 0x400000) != 0) && (DAT_10029548 == 0)) {
      return;
    }
  }
  else {
    DAT_10056900 = (short)param_3[6] + -1;
    DAT_10056904 = iVar13;
    if (DAT_10029544 <= DAT_100273c2) {
      DAT_10029544 = DAT_100273c2 + 0x14;
      DAT_10029548 = (int)realloc((void *)DAT_10029548,DAT_10029544 * 0x2c);
      if ((void *)DAT_10029548 == (void *)0x0) {
        DAT_10029544 = DAT_10029548;
        return;
      }
    }
  }
  local_c4 = (int)(short)param_3[7];
  local_154 = (uint)param_3[5];
  local_bc = param_1;
  uVar12 = _DAT_10054140;
  local_b4 = local_154;
  local_ac = local_154;
  local_98 = local_c4;
  if ((short)param_3[5] < (short)param_3[6]) {
    while ((sVar20 = (short)local_154, sVar20 < DAT_100273c2 && (-1 < sVar20))) {
      iVar13 = local_98;
      if ((short)local_ac <= sVar20) {
        do {
          local_98 = iVar13 + -1;
          iVar14 = local_98;
          if (local_98 < 0) {
            iVar14 = param_1 + -1;
          }
          psVar1 = (short *)(param_2 + iVar14 * 0x14);
          uVar3 = *(ushort *)(param_2 + 2 + iVar14 * 0x14);
          local_ac = (uint)uVar3;
          if (sVar20 < (short)uVar3) {
            iVar14 = (int)(short)uVar3 - (int)sVar20;
            local_4c = 1;
            psVar2 = (short *)(param_2 + iVar13 * 0x14);
            local_b8 = *psVar2 * 0x100;
            local_48 = (*psVar1 * 0x100 + *psVar2 * -0x100) / iVar14;
            if ((uVar12 & 0x20) != 0) {
              if ((uVar12 & 0x10000) == 0) {
                uVar12 = (uint)*(byte *)(psVar2 + 8);
                uVar17 = (uint)*(byte *)(psVar2 + 9);
                uVar21 = (uint)*(byte *)((int)psVar2 + 0x11);
                iVar9 = (uint)*(byte *)(psVar1 + 8) * 0x100 + uVar12 * -0x100;
                iVar10 = (uint)*(byte *)((int)psVar1 + 0x11) * 0x100 + uVar21 * -0x100;
                iVar13 = (uint)*(byte *)(psVar1 + 9) * 0x100 + uVar17 * -0x100;
              }
              else {
                lVar23 = ftol((float10)*(byte *)(psVar2 + 8) * (float10)local_140);
                uVar12 = (uint)lVar23;
                lVar23 = ftol((float10)*(byte *)((int)psVar2 + 0x11) * (float10)local_140);
                uVar21 = (uint)lVar23;
                lVar23 = ftol((float10)*(byte *)(psVar2 + 9) * (float10)local_140);
                uVar17 = (uint)lVar23;
                lVar23 = ftol((float10)*(byte *)(psVar1 + 8) * (float10)local_140);
                iVar9 = (int)lVar23 * 0x100 + uVar12 * -0x100;
                lVar23 = ftol((float10)*(byte *)((int)psVar1 + 0x11) * (float10)local_140);
                iVar10 = (int)lVar23 * 0x100 + uVar21 * -0x100;
                lVar23 = ftol((float10)*(byte *)(psVar1 + 9) * (float10)local_140);
                iVar13 = (int)lVar23 * 0x100 + uVar17 * -0x100;
              }
              local_5c = iVar9 / iVar14;
              local_74 = iVar10 / iVar14;
              local_ec = uVar12 * 0x100;
              local_f4 = uVar17 * 0x100;
              local_f8 = uVar21 * 0x100;
              local_148 = iVar13 / iVar14;
              uVar12 = _DAT_10054140;
            }
            if ((uVar12 & 0x20002) != 0) {
              lVar23 = ftol((float10)*(float *)(psVar2 + 2));
              local_94 = (int)lVar23;
              lVar23 = ftol((float10)*(float *)(psVar1 + 2));
              local_44 = (int)lVar23;
              lVar23 = ftol((float10)local_130 / (float10)local_94);
              local_fc = (int)lVar23;
              lVar23 = ftol((float10)local_130 / (float10)local_44);
              local_30 = ((int)lVar23 - local_fc) / iVar14;
              uVar12 = _DAT_10054140;
            }
            if ((uVar12 & 0x20000) != 0) {
              local_50 = local_44 - local_94;
              lVar23 = ftol((float10)*(float *)(psVar2 + 4) * (float10)65535.0);
              local_e0 = (int)lVar23;
              lVar23 = ftol((float10)*(float *)(psVar2 + 6) * (float10)65535.0);
              local_f0 = (int)lVar23;
              lVar23 = ftol((float10)*(float *)(psVar1 + 4) * (float10)-65535.0);
              local_1c = -(int)lVar23 - local_e0;
              lVar23 = ftol((float10)*(float *)(psVar1 + 6) * (float10)-65535.0);
              local_14 = -(int)lVar23 - local_f0;
              if ((local_50 == 0) || ((_DAT_10054140 & 0x4000) == 0)) {
                local_58 = 1;
                local_2c = local_1c / iVar14;
                local_24 = local_14 / iVar14;
              }
              else {
                local_58 = 0;
              }
              uVar12 = _DAT_10054140;
              local_c = local_e0;
              local_4 = local_f0;
            }
          }
          if (local_98 < 0) {
            local_98 = param_1 + -1;
          }
          local_bc = local_bc + -1;
        } while ((0 < local_bc) && (iVar13 = local_98, (short)uVar3 <= sVar20));
      }
      iVar13 = local_c4;
      uVar3 = (ushort)local_b4;
      do {
        local_c4 = iVar13;
        if (sVar20 < (short)uVar3) break;
        local_c4 = iVar13 + 1;
        iVar14 = local_c4;
        if (local_c4 == param_1) {
          iVar14 = 0;
        }
        psVar1 = (short *)(param_2 + iVar14 * 0x14);
        uVar3 = *(ushort *)(param_2 + 2 + iVar14 * 0x14);
        local_b4 = (uint)uVar3;
        if (sVar20 < (short)uVar3) {
          local_6c = 1;
          iVar14 = (int)(short)uVar3 - (int)sVar20;
          psVar2 = (short *)(param_2 + iVar13 * 0x14);
          local_a8 = *psVar2 * 0x100;
          local_7c = (*psVar1 * 0x100 + *psVar2 * -0x100) / iVar14;
          if ((uVar12 & 0x20) != 0) {
            if ((uVar12 & 0x10000) == 0) {
              uVar12 = (uint)*(byte *)(psVar2 + 8);
              uVar17 = (uint)*(byte *)(psVar2 + 9);
              uVar21 = (uint)*(byte *)((int)psVar2 + 0x11);
              iVar10 = (uint)*(byte *)(psVar1 + 8) * 0x100 + uVar12 * -0x100;
              iVar9 = (uint)*(byte *)((int)psVar1 + 0x11) * 0x100 + uVar21 * -0x100;
              iVar13 = (uint)*(byte *)(psVar1 + 9) * 0x100 + uVar17 * -0x100;
            }
            else {
              lVar23 = ftol((float10)*(byte *)(psVar2 + 8) * (float10)local_140);
              uVar12 = (uint)lVar23;
              lVar23 = ftol((float10)*(byte *)((int)psVar2 + 0x11) * (float10)local_140);
              uVar21 = (uint)lVar23;
              lVar23 = ftol((float10)*(byte *)(psVar2 + 9) * (float10)local_140);
              uVar17 = (uint)lVar23;
              lVar23 = ftol((float10)*(byte *)(psVar1 + 8) * (float10)local_140);
              iVar10 = (int)lVar23 * 0x100 + uVar12 * -0x100;
              lVar23 = ftol((float10)*(byte *)((int)psVar1 + 0x11) * (float10)local_140);
              iVar9 = (int)lVar23 * 0x100 + uVar21 * -0x100;
              lVar23 = ftol((float10)*(byte *)(psVar1 + 9) * (float10)local_140);
              iVar13 = (int)lVar23 * 0x100 + uVar17 * -0x100;
            }
            local_54 = iVar10 / iVar14;
            local_64 = iVar9 / iVar14;
            local_d0 = uVar12 * 0x100;
            local_100 = uVar17 * 0x100;
            local_10c = uVar21 * 0x100;
            local_144 = iVar13 / iVar14;
            uVar12 = _DAT_10054140;
          }
          if ((uVar12 & 0x20002) != 0) {
            lVar23 = ftol((float10)*(float *)(psVar2 + 2));
            local_9c = (int)lVar23;
            lVar23 = ftol((float10)*(float *)(psVar1 + 2));
            local_70 = (int)lVar23;
            lVar23 = ftol((float10)local_130 / (float10)local_9c);
            local_108 = (int)lVar23;
            lVar23 = ftol((float10)local_130 / (float10)local_70);
            local_10 = ((int)lVar23 - local_108) / iVar14;
            uVar12 = _DAT_10054140;
          }
          if ((uVar12 & 0x20000) != 0) {
            local_80 = local_70 - local_9c;
            lVar23 = ftol((float10)*(float *)(psVar2 + 4) * (float10)65535.0);
            local_11c = (int)lVar23;
            lVar23 = ftol((float10)*(float *)(psVar2 + 6) * (float10)65535.0);
            local_120 = (int)lVar23;
            lVar23 = ftol((float10)*(float *)(psVar1 + 4) * (float10)-65535.0);
            local_8 = -(int)lVar23 - local_11c;
            lVar23 = ftol((float10)*(float *)(psVar1 + 6) * (float10)-65535.0);
            local_20 = -(int)lVar23 - local_120;
            if ((local_80 == 0) || ((_DAT_10054140 & 0x4000) == 0)) {
              local_68 = 1;
              local_18 = local_8 / iVar14;
              local_28 = local_20 / iVar14;
            }
            else {
              local_68 = 0;
            }
            uVar12 = _DAT_10054140;
            local_38 = local_11c;
            local_34 = local_120;
          }
        }
        if (local_c4 == param_1) {
          local_c4 = 0;
        }
        local_bc = local_bc + -1;
        iVar13 = local_c4;
      } while (0 < local_bc);
      uVar21 = local_a8 >> 8;
      uVar17 = (int)local_b8 >> 8;
      if ((int)uVar17 < (int)uVar21) {
        return;
      }
      if ((int)uVar21 < 0) {
        return;
      }
      if ((int)DAT_100273c0 < (int)uVar17) {
        return;
      }
      if ((uVar12 & 0x200000) == 0) {
        if (uVar21 != uVar17) {
          if (DAT_100580c4 == 0x10) {
            local_a4 = local_114 + uVar21;
          }
          else if (DAT_100580c4 == 0x20) {
            local_c0 = (uint *)(local_114 + uVar21 * 2);
          }
          else if (DAT_100580c4 == 0x18) {
            local_118 = (uint *)((int)local_114 + uVar21 * 3);
          }
          else {
            local_118 = (uint *)(uVar21 + (int)local_114);
          }
          iVar13 = uVar17 - uVar21;
          local_150 = uVar12 & 0x20;
          if (local_150 != 0) {
            local_128 = local_10c;
            local_12c = local_100;
            local_124 = local_d0;
            local_60 = (local_ec - local_d0) / iVar13;
            local_78 = (local_f8 - local_10c) / iVar13;
            local_40 = (local_f4 - local_100) / iVar13;
          }
          if ((uVar12 & 0x20002) != 0) {
            local_110 = (ushort *)(local_d8 + uVar21 * 2);
            local_134 = local_108;
            local_90 = (local_fc - local_108) / iVar13;
          }
          if ((uVar12 & 0x20000) != 0) {
            if ((local_108 == local_fc) || ((uVar12 & 0x4000) == 0)) {
              fVar4 = (float)iVar13;
              local_e4 = 1;
              local_d4 = (float)(local_e0 - local_11c) / fVar4;
            }
            else {
              local_a0 = local_130 / (float)local_108;
              local_e4 = 0;
              fVar4 = local_130 / (float)local_fc - local_a0;
              local_d4 = (float)(local_e0 - local_11c) / fVar4;
            }
            local_e8 = (float)(local_f0 - local_120) / fVar4;
          }
          if (DAT_100580c4 == 8) {
            if ((int)uVar21 < (int)uVar17) {
              uVar16 = uVar21;
              iVar13 = DAT_10029548;
              iVar14 = DAT_1005400c;
              do {
                if ((((uVar12 & 2) == 0) || ((int)(uint)*local_110 <= local_134 >> 0xc)) &&
                   (((uVar12 & 0x400000) == 0 ||
                    ((((iVar10 = (int)sVar20, iVar10 < DAT_10056904 || (DAT_10056900 < iVar10)) ||
                      ((int)uVar16 < *(int *)(iVar13 + iVar10 * 0x2c))) ||
                     (*(int *)(iVar13 + 4 + iVar10 * 0x2c) <= (int)uVar16)))))) {
                  if ((uVar12 & 0x20000) == 0) {
                    iVar10 = local_128 >> 8;
                    iVar18 = local_124 >> 8;
                    iVar9 = local_12c >> 8;
                    if ((uVar12 & 0x10000) == 0) {
                      if (local_150 == 0) {
                        if (DAT_10027590 == 0) {
                          if ((uVar12 & 0x2000) == 0) {
                            bVar8 = (byte)*param_3;
                          }
                          else {
                            bVar8 = (byte)param_3[(uVar16 & 1) + (local_154 & 1) * 2 + 1];
                          }
                        }
                        else {
                          iVar10 = *(int *)(param_3 + 8);
                          if ((local_154 & 1) != 0) {
                            iVar10 = iVar10 >> 0x10;
                          }
                          if ((uVar16 & 1) != 0) {
                            iVar10 = iVar10 >> 8;
                          }
                          if ((char)iVar10 != '\0') goto LAB_10010344;
                          bVar8 = (byte)param_3[(uVar16 & 1) + (local_154 & 1) * 2 + 1];
                        }
                        goto LAB_10010316;
                      }
                      iVar13 = iVar10 / 0x33 + (iVar18 / 0x33) * 6;
                    }
                    else {
                      local_104 = (uint)(byte)*local_118;
                      if ((local_104 != local_88) || (uVar11 = uVar12, local_c8 != 0)) {
                        local_c8 = 0;
                        lVar23 = ftol((float10)*(byte *)(&DAT_10058920 + local_104) *
                                      ((float10)1.0 - (float10)local_140));
                        local_8c = (int)lVar23;
                        lVar23 = ftol((float10)*(byte *)((int)&DAT_10058920 + local_104 * 4 + 1) *
                                      extraout_ST0_00);
                        local_84 = (int)lVar23;
                        lVar23 = ftol((float10)*(byte *)((int)&DAT_10058920 + local_104 * 4 + 2) *
                                      extraout_ST0_01);
                        local_14c = (int)lVar23;
                        uVar11 = _DAT_10054140;
                        local_88 = local_104;
                      }
                      if (local_150 == 0) {
                        if ((uVar11 & 0x2000) == 0) {
                          uVar3 = *param_3;
                        }
                        else {
                          uVar3 = param_3[(uVar16 & 1) + (local_154 & 1) * 2 + 1];
                        }
                        iVar13 = (uint)uVar3 * 4;
                        iVar14 = local_14c + (uint)*(byte *)((int)&DAT_10058920 + iVar13 + 2);
                        iVar13 = (int)((uint)*(byte *)((int)&DAT_10058920 + iVar13 + 1) + local_84)
                                 / 0x33 + ((int)((uint)*(byte *)(&DAT_10058920 + uVar3) + local_8c)
                                          / 0x33) * 6;
                        goto LAB_100101aa;
                      }
                      iVar18 = local_8c + iVar18;
                      iVar10 = iVar10 + local_84;
                      iVar9 = iVar9 + local_14c;
                      iVar13 = iVar10 / 0x33 + (iVar18 / 0x33) * 6;
                    }
                    iVar13 = iVar9 / 0x33 + 10 + iVar13 * 6;
                    if ((_DAT_10054140 & 0x2000) != 0) {
                      uVar11 = ((uVar16 & 1) + (local_154 & 1) * 2) * 4;
                      iVar13 = iVar13 + *(int *)(&DAT_10027598 +
                                                (*(uint *)(&DAT_100275d8 + iVar9 * 4) | uVar11) * 4)
                                        + (*(int *)(&DAT_10027598 +
                                                   (*(uint *)(&DAT_100275d8 + iVar10 * 4) | uVar11)
                                                   * 4) +
                                          *(int *)(&DAT_10027598 +
                                                  (*(uint *)(&DAT_100275d8 + iVar18 * 4) | uVar11) *
                                                  4) * 6) * 6;
                    }
                    bVar8 = PTR_DAT_100274ec[iVar13];
LAB_10010316:
                    if ((uVar12 & 2) != 0) {
                      *local_110 = (ushort)(local_134 >> 0xc);
                    }
                    *(byte *)local_118 = bVar8;
                    iVar13 = DAT_10029548;
                    iVar14 = DAT_1005400c;
                  }
                  else {
                    if (local_e4 == 0) {
                      fVar22 = (float10)local_130 / (float10)local_134 - (float10)local_a0;
                    }
                    else {
                      fVar22 = (float10)(int)(uVar16 - uVar21);
                    }
                    lVar23 = ftol((float10)local_d4 * fVar22);
                    lVar24 = ftol((float10)local_e8 * extraout_ST0);
                    bVar8 = *(byte *)(((int)(((int)lVar23 + local_11c & 0xffffU) * iVar14) >> 0x10)
                                     + DAT_10052ff4 +
                                       ((int)(((int)lVar24 + local_120 & 0xffffU) * DAT_10056374) >>
                                       0x10) * iVar14);
                    if (bVar8 != 0) {
                      if (local_150 == 0) {
                        bVar8 = PTR_DAT_100274e8[bVar8];
                      }
                      else {
                        iVar14 = (uint)bVar8 * 4;
                        iVar13 = ((int)((uint)(byte)(&DAT_10057581)[iVar14] * local_128) >> 0x10) /
                                 0x33 + (((int)((uint)(byte)(&DAT_10057580)[iVar14] * local_124) >>
                                         0x10) / 0x33) * 6;
                        iVar14 = (int)((uint)(byte)(&DAT_10057582)[iVar14] * local_12c) >> 0x10;
LAB_100101aa:
                        bVar8 = PTR_DAT_100274ec[iVar13 * 6 + iVar14 / 0x33 + 10];
                      }
                      goto LAB_10010316;
                    }
                  }
                  uVar12 = _DAT_10054140;
                }
LAB_10010344:
                local_150 = uVar12 & 0x20;
                if (local_150 != 0) {
                  local_124 = local_124 + local_60;
                  local_128 = local_128 + local_78;
                  local_12c = local_12c + local_40;
                }
                if ((uVar12 & 0x20002) != 0) {
                  local_134 = local_134 + local_90;
                  local_110 = local_110 + 1;
                }
                local_118 = (uint *)((int)local_118 + 1);
                uVar16 = uVar16 + 1;
              } while ((int)uVar16 < (int)uVar17);
            }
          }
          else {
            if ((int)uVar21 < (int)uVar17) {
              uVar16 = DAT_10056348;
              iVar13 = DAT_100580c4;
              local_138 = uVar21;
              do {
                uVar11 = uVar12 & 2;
                if (((uVar11 == 0) || ((int)(uint)*local_110 <= local_134 >> 0xc)) &&
                   ((((uVar12 & 0x400000) == 0 ||
                     (((iVar14 = (int)sVar20, iVar14 < DAT_10056904 || (DAT_10056900 < iVar14)) ||
                      ((int)local_138 < *(int *)(DAT_10029548 + iVar14 * 0x2c))))) ||
                    (*(int *)(DAT_10029548 + 4 + iVar14 * 0x2c) <= (int)local_138)))) {
                  if ((uVar12 & 0x20000) == 0) {
                    if (local_150 == 0) {
                      if (iVar13 == 0x10) {
                        if ((uVar12 & 0x2000) == 0) {
                          local_150 = (uint)*param_3;
                        }
                        else {
                          local_150 = (uint)param_3[(local_138 & 1) + (local_154 & 1) * 2 + 1];
                        }
                      }
                      else {
                        local_150 = *(uint *)(param_3 + 0xc);
                      }
                    }
                    else {
                      cVar6 = (char)DAT_10054010;
                      cVar7 = (char)DAT_10054018;
                      cVar5 = (char)DAT_10052fc8;
                      if ((iVar13 == 0x10) && ((uVar12 & 0x2000) != 0)) {
                        uVar19 = ((local_138 & 1) + (local_154 & 1) * 2) * 4;
                        uVar12 = *(int *)(&DAT_10027598 +
                                         (local_124 >> (cVar6 + 6U & 0x1f) & 3U | uVar19) * 4) +
                                 (local_124 >> (cVar6 + 8U & 0x1f));
                        uVar15 = *(int *)(&DAT_10027598 +
                                         (local_128 >> (cVar7 + 6U & 0x1f) & 3U | uVar19) * 4) +
                                 (local_128 >> (cVar7 + 8U & 0x1f));
                        uVar19 = *(int *)(&DAT_10027598 +
                                         (local_12c >> (cVar5 + 6U & 0x1f) & 3U | uVar19) * 4) +
                                 (local_12c >> (cVar5 + 8U & 0x1f));
                        if ((int)uVar16 < (int)uVar12) {
                          uVar12 = uVar16;
                        }
                        if ((int)uVar16 < (int)uVar15) {
                          uVar15 = DAT_10056360;
                        }
                        if ((int)uVar16 < (int)uVar19) {
                          uVar19 = DAT_10054014;
                        }
                        iVar13 = DAT_100580c4;
                      }
                      else {
                        uVar12 = local_124 >> (cVar6 + 8U & 0x1f);
                        uVar15 = local_128 >> (cVar7 + 8U & 0x1f);
                        uVar19 = local_12c >> (cVar5 + 8U & 0x1f);
                      }
                      local_150 = uVar19 << ((byte)DAT_100542cc & 0x1f) |
                                  uVar15 << ((byte)DAT_100563a0 & 0x1f) |
                                  uVar12 << ((byte)DAT_10056398 & 0x1f);
                      uVar12 = _DAT_10054140;
                    }
                    if ((uVar12 & 0x10000) == 0) goto LAB_100107fb;
                    if (iVar13 == 0x10) {
                      local_104 = (uint)(short)*local_a4;
                    }
                    else if (iVar13 == 0x20) {
                      local_104 = *local_c0;
                    }
                    else if (iVar13 == 0x18) {
                      local_104 = *local_118 & 0xffffff;
                    }
                    if (local_104 == local_88) {
                      if (local_c8 != 0) goto LAB_10010729;
                    }
                    else {
LAB_10010729:
                      local_88 = local_104;
                      local_c8 = 0;
                      lVar23 = ftol((float10)(int)((int)local_104 >> ((byte)DAT_10056398 & 0x1f) &
                                                  uVar16) * ((float10)1.0 - (float10)local_140));
                      local_8c = (int)lVar23;
                      lVar23 = ftol((float10)(int)((int)local_104 >> ((byte)DAT_100563a0 & 0x1f) &
                                                  DAT_10056360) * extraout_ST0_03);
                      local_84 = (int)lVar23;
                      lVar23 = ftol((float10)(int)((int)local_104 >> ((byte)DAT_100542cc & 0x1f) &
                                                  DAT_10054014) * extraout_ST0_04);
                      local_14c = (int)lVar23;
                      local_3c = local_14c << ((byte)DAT_100542cc & 0x1f) |
                                 local_84 << ((byte)DAT_100563a0 & 0x1f) |
                                 local_8c << ((byte)DAT_10056398 & 0x1f);
                      uVar12 = _DAT_10054140;
                      iVar13 = DAT_100580c4;
                    }
                    local_150 = local_150 + local_3c;
LAB_100107fb:
                    if (uVar11 != 0) {
                      *local_110 = (ushort)(local_134 >> 0xc);
                      uVar12 = _DAT_10054140;
                      uVar16 = DAT_10056348;
                      iVar13 = DAT_100580c4;
                    }
                    if (iVar13 == 0x10) {
                      *local_a4 = (ushort)local_150;
                    }
                    else if (iVar13 == 0x20) {
                      *local_c0 = local_150;
                    }
                    else {
                      if (iVar13 != 0x18) goto LAB_10010869;
                      *(ushort *)local_118 = (ushort)local_150;
                      *(byte *)((int)local_118 + 2) = local_150._2_1_;
                    }
                    uVar16 = DAT_10056348;
                    iVar13 = DAT_100580c4;
                  }
                  else {
                    if (local_e4 == 0) {
                      fVar22 = (float10)local_130 / (float10)local_134 - (float10)local_a0;
                    }
                    else {
                      fVar22 = (float10)(int)(local_138 - uVar21);
                    }
                    lVar23 = ftol((float10)local_d4 * fVar22);
                    lVar24 = ftol((float10)local_e8 * extraout_ST0_02);
                    bVar8 = *(byte *)(((int)(((int)lVar23 + local_11c & 0xffffU) * DAT_1005400c) >>
                                      0x10) + DAT_10052ff4 +
                                              ((int)(((int)lVar24 + local_120 & 0xffffU) *
                                                    DAT_10056374) >> 0x10) * DAT_1005400c);
                    if (bVar8 != 0) {
                      uVar12 = _DAT_10054140;
                      if (local_150 == 0) {
                        local_150 = (&DAT_100563c0)[bVar8];
                      }
                      else {
                        iVar14 = (uint)bVar8 * 4;
                        local_150 = ((int)((uint)(byte)(&DAT_10057580)[iVar14] * local_124) >>
                                    ((char)DAT_10054010 + 0x10U & 0x1f)) <<
                                    ((byte)DAT_10056398 & 0x1f) |
                                    ((int)((uint)(byte)(&DAT_10057582)[iVar14] * local_12c) >>
                                    ((char)DAT_10052fc8 + 0x10U & 0x1f)) <<
                                    ((byte)DAT_100542cc & 0x1f) |
                                    ((int)((uint)(byte)(&DAT_10057581)[iVar14] * local_128) >>
                                    ((char)DAT_10054018 + 0x10U & 0x1f)) <<
                                    ((byte)DAT_100563a0 & 0x1f);
                      }
                      goto LAB_100107fb;
                    }
                  }
                  uVar12 = _DAT_10054140;
                }
LAB_10010869:
                local_150 = uVar12 & 0x20;
                if (local_150 != 0) {
                  local_124 = local_124 + local_60;
                  local_128 = local_128 + local_78;
                  local_12c = local_12c + local_40;
                }
                if ((uVar12 & 0x20002) != 0) {
                  local_134 = local_134 + local_90;
                  local_110 = local_110 + 1;
                }
                if (iVar13 == 0x10) {
                  local_a4 = local_a4 + 1;
                }
                else if (iVar13 == 0x20) {
                  local_c0 = local_c0 + 1;
                }
                else if (iVar13 == 0x18) {
                  local_118 = (uint *)((int)local_118 + 3);
                }
                local_138 = local_138 + 1;
              } while ((int)local_138 < (int)uVar17);
            }
            if (((DAT_100580c4 != 8) && ((uVar12 & 0x80000) != 0)) && ((uVar12 & 0x20000) == 0)) {
              if ((((local_7c != 0) && ((int)(short)param_3[10] < (int)uVar21)) &&
                  ((local_6c == 0 || ((int)local_7c < 0)))) &&
                 (((uVar12 & 2) == 0 ||
                  ((int)(uint)*(ushort *)(local_d8 + uVar21 * 2) <= local_108 >> 0xc)))) {
                FUN_10011b30((int)local_114,uVar21,local_7c);
                uVar12 = _DAT_10054140;
              }
              if ((((local_48 != 0) && (uVar17 != (int)(short)param_3[0xb])) &&
                  ((local_4c == 0 || (0 < (int)local_48)))) &&
                 (((uVar12 & 2) == 0 ||
                  ((int)(uint)*(ushort *)(local_d8 + -2 + uVar17 * 2) <= local_134 - local_90 >> 0xc
                  )))) {
                FUN_10011e00(local_114,uVar17 - 1,local_48,local_b8);
                uVar12 = _DAT_10054140;
              }
              local_4c = 0;
              local_6c = 0;
            }
          }
        }
      }
      else {
        *(uint *)(DAT_10029548 + sVar20 * 0x2c) = uVar21;
        *(uint *)(DAT_10029548 + 4 + sVar20 * 0x2c) = uVar17;
        uVar12 = _DAT_10054140;
      }
      if ((uVar12 & 0x20) != 0) {
        local_d0 = local_d0 + local_54;
        local_10c = local_10c + local_64;
        local_100 = local_100 + local_144;
        local_ec = local_ec + local_5c;
        local_f8 = local_f8 + local_74;
        local_f4 = local_f4 + local_148;
      }
      if ((uVar12 & 0x20002) != 0) {
        local_d8 = local_d8 + DAT_100273c0 * 2;
        local_108 = local_108 + local_10;
        local_fc = local_fc + local_30;
      }
      if ((uVar12 & 0x20000) != 0) {
        if (local_68 == 0) {
          lVar23 = ftol((float10)local_8 *
                        (((float10)local_130 / (float10)local_108 - (float10)local_9c) /
                        (float10)local_80));
          local_11c = (int)lVar23 + local_38;
          lVar23 = ftol((float10)local_20 * extraout_ST0_05);
          local_120 = (int)lVar23 + local_34;
          uVar12 = _DAT_10054140;
        }
        else {
          local_11c = local_11c + local_18;
          local_120 = local_120 + local_28;
        }
        if (local_58 == 0) {
          lVar23 = ftol((float10)local_1c *
                        (((float10)local_130 / (float10)local_fc - (float10)local_94) /
                        (float10)local_50));
          local_e0 = (int)lVar23 + local_c;
          lVar23 = ftol((float10)local_14 * extraout_ST0_06);
          local_f0 = (int)lVar23 + local_4;
          uVar12 = _DAT_10054140;
        }
        else {
          local_e0 = local_e0 + local_2c;
          local_f0 = local_f0 + local_24;
        }
      }
      local_b8 = local_b8 + local_48;
      local_114 = (ushort *)((int)local_114 + DAT_100562ec);
      local_a8 = local_a8 + local_7c;
      local_154 = local_154 + 1;
      if ((short)param_3[6] <= (short)local_154) {
        return;
      }
    }
  }
  return;
}

/* 10010ca0  FUN_10010ca0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10010ca0(void)

{
  size_t _NewSize;
  short sVar1;
  int *piVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  float10 extraout_ST0;
  longlong lVar10;
  longlong lVar11;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  int *local_10;
  int *local_c;
  int local_8;
  int local_4;
  
  iVar7 = 0;
  sVar1 = DAT_100273c0;
  if (DAT_100273c0 <= DAT_100273c2) {
    sVar1 = DAT_100273c2;
  }
  iVar8 = sVar1 + 1;
  if (DAT_1002951c < iVar8) {
    _NewSize = iVar8 * 4;
    DAT_10029520 = realloc(DAT_10029520,_NewSize);
    DAT_10029524 = realloc(DAT_10029524,_NewSize);
    DAT_10029528 = realloc(DAT_10029528,_NewSize);
    DAT_1002951c = iVar8;
  }
  if ((_DAT_10054140 & 0x4000) == 0) {
    iVar5 = local_4;
  }
  else {
    lVar10 = ftol(((float10)_DAT_10056914 /
                  SQRT((float10)_DAT_10056918 * (float10)_DAT_10056918 +
                       (float10)_DAT_10056914 * (float10)_DAT_10056914 +
                       (float10)_DAT_10056910 * (float10)_DAT_10056910)) * (float10)-16384.0);
    lVar11 = ftol(((float10)_DAT_10056910 / extraout_ST0) * (float10)-16384.0);
    iVar7 = (int)lVar11;
    iVar5 = (int)lVar10;
  }
  DAT_10052ff8 = 0;
  if (iVar7 == 0) {
    DAT_10054000 = 0;
    if (DAT_100580c4 == 0x18) {
      if (0 < iVar8) {
        iVar5 = 0;
        piVar2 = DAT_10029520;
        piVar3 = DAT_10029524;
        iVar7 = iVar8;
        do {
          *piVar2 = 0;
          *piVar3 = iVar5;
          piVar2 = piVar2 + 1;
          piVar3 = piVar3 + 1;
          iVar5 = iVar5 + 3;
          iVar7 = iVar7 + -1;
        } while (iVar7 != 0);
      }
    }
    else {
      iVar7 = 0;
      piVar2 = DAT_10029520;
      piVar3 = DAT_10029524;
      if (0 < iVar8) {
        do {
          *piVar2 = 0;
          *piVar3 = iVar7;
          piVar2 = piVar2 + 1;
          piVar3 = piVar3 + 1;
          iVar7 = iVar7 + 1;
        } while (iVar7 < iVar8);
      }
    }
    if (((_DAT_10054140 & 2) != 0) && (iVar7 = 0, piVar2 = DAT_10029528, 0 < iVar8)) {
      do {
        *piVar2 = iVar7;
        piVar2 = piVar2 + 1;
        iVar7 = iVar7 + 1;
      } while (iVar7 < iVar8);
      return;
    }
  }
  else {
    if (iVar5 < 0) {
      iVar5 = -iVar5;
      iVar7 = -iVar7;
    }
    iVar4 = DAT_100580c4 >> 3;
    if (iVar7 < 0) {
      local_18 = -1;
      local_24 = -(DAT_100562ec / iVar4);
      local_14 = -(int)DAT_100273c0;
      local_20 = -iVar7;
    }
    else {
      local_24 = DAT_100562ec / iVar4;
      local_14 = (int)DAT_100273c0;
      local_18 = 1;
      local_20 = iVar7;
    }
    if (DAT_100580c4 == 0x18) {
      local_24 = DAT_100562ec;
      if (iVar7 < 0) {
        local_24 = -DAT_100562ec;
      }
      local_1c = 3;
    }
    else {
      local_1c = 1;
    }
    local_8 = 1;
    if (iVar5 < local_20) {
      DAT_10054000 = 1;
      if (iVar7 < 0) {
        iVar7 = -iVar7;
        iVar5 = -iVar5;
      }
      if (iVar5 < 0) {
        local_18 = -1;
        local_20 = -iVar5;
      }
      else {
        local_18 = 1;
        local_20 = iVar5;
      }
      iVar5 = iVar7;
      local_24 = local_18;
      local_1c = DAT_100562ec / iVar4;
      local_14 = local_18;
      local_8 = (int)DAT_100273c0;
      if (DAT_100580c4 == 0x18) {
        local_24 = local_18 * 3;
        local_1c = DAT_100562ec;
      }
    }
    else {
      DAT_10054000 = 0;
    }
    local_c = DAT_10029528;
    local_10 = DAT_10029524;
    iVar9 = 0;
    iVar6 = 0;
    iVar4 = 0;
    iVar7 = iVar5 >> 1;
    if (0 < iVar8) {
      piVar2 = DAT_10029520;
      local_4 = iVar8;
      do {
        *piVar2 = iVar9;
        piVar2 = piVar2 + 1;
        *local_10 = iVar4;
        local_10 = local_10 + 1;
        *local_c = iVar6;
        local_c = local_c + 1;
        iVar7 = iVar7 + local_20;
        iVar4 = iVar4 + local_1c;
        iVar6 = iVar6 + local_8;
        if (iVar5 <= iVar7) {
          iVar7 = iVar7 - iVar5;
          iVar9 = iVar9 + local_18;
          iVar4 = iVar4 + local_24;
          iVar6 = iVar6 + local_14;
          DAT_10052ff8 = 1;
        }
        local_4 = local_4 + -1;
      } while (local_4 != 0);
    }
  }
  return;
}

/* 10010fb0  FUN_10010fb0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10010fb0(void)

{
  undefined4 *puVar1;
  undefined1 *puVar2;
  undefined4 *puVar3;
  undefined2 *puVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  int *piVar8;
  int *piVar9;
  int *piVar10;
  int local_14;
  int *local_10;
  code *local_8;
  
  if (DAT_100580c4 == 0x10) {
    uVar5 = _DAT_10054140 & 0x22;
    if (uVar5 == 2) {
      local_8 = FUN_10012f40;
    }
    else if (uVar5 == 0x20) {
      if (((**(byte **)(DAT_1005b75c + 0x848) & 0x10) == 0) || ((*DAT_100580b8 & 0x2000) != 0)) {
        local_8 = FUN_10013280;
      }
      else {
        local_8 = RasterizeSpan_1001b2b0;
      }
    }
    else if (uVar5 == 0x22) {
      if (((**(byte **)(DAT_1005b75c + 0x848) & 0x10) == 0) || ((*DAT_100580b8 & 0x2000) != 0)) {
        local_8 = FUN_100136d0;
      }
      else {
        local_8 = RasterizeSpan_1001b630;
      }
    }
    else {
      local_8 = FUN_10012d70;
    }
  }
  else if (DAT_100580c4 == 0x20) {
    uVar5 = _DAT_10054140 & 0x22;
    if (uVar5 == 2) {
      local_8 = FUN_10015e60;
    }
    else if (uVar5 == 0x20) {
      local_8 = FUN_100161b0;
    }
    else if (uVar5 == 0x22) {
      local_8 = FUN_100166d0;
    }
    else {
      local_8 = FUN_10015c90;
    }
  }
  else if (DAT_100580c4 == 0x18) {
    uVar5 = _DAT_10054140 & 0x22;
    if (uVar5 == 2) {
      local_8 = FUN_10014df0;
    }
    else if (uVar5 == 0x20) {
      local_8 = FUN_10015140;
    }
    else if (uVar5 == 0x22) {
      local_8 = FUN_10015680;
    }
    else {
      local_8 = FUN_10014c10;
    }
  }
  else {
    uVar5 = _DAT_10054140 & 0x22;
    if (uVar5 == 2) {
      local_8 = FUN_10013d50;
    }
    else if (uVar5 == 0x20) {
      local_8 = FUN_10014090;
    }
    else if (uVar5 == 0x22) {
      local_8 = FUN_100145e0;
    }
    else {
      local_8 = FUN_10013b80;
    }
  }
  local_14 = 0;
  if (-1 < DAT_10056920 - DAT_10056924) {
    local_10 = DAT_10029530 + 0xd;
    piVar8 = DAT_10029530;
    do {
      if (*piVar8 == 1) {
        piVar9 = local_10 + -10;
        piVar10 = local_10;
        for (iVar7 = 10; iVar7 != 0; iVar7 = iVar7 + -1) {
          *piVar10 = *piVar9;
          piVar9 = piVar9 + 1;
          piVar10 = piVar10 + 1;
        }
        *piVar8 = *piVar8 + 1;
      }
      if (*piVar8 == 2) {
        (*local_8)(piVar8,local_14 + DAT_10056924);
      }
      *piVar8 = 0;
      piVar8 = piVar8 + 0x17;
      local_10 = local_10 + 0x17;
      local_14 = local_14 + 1;
    } while (local_14 <= DAT_10056920 - DAT_10056924);
  }
  if (DAT_100580c4 == 8) {
    iVar7 = 0;
    if (0 < DAT_1005639c) {
      iVar6 = 0;
      do {
        iVar7 = iVar7 + 1;
        puVar1 = (undefined4 *)(DAT_10029534 + iVar6);
        puVar2 = (undefined1 *)(DAT_10029534 + 4 + iVar6);
        iVar6 = iVar6 + 0x10;
        *(undefined1 *)*puVar1 = *puVar2;
      } while (iVar7 < DAT_1005639c);
    }
  }
  else if (DAT_100580c4 == 0x10) {
    iVar7 = 0;
    if (0 < DAT_1005639c) {
      iVar6 = 0;
      do {
        iVar7 = iVar7 + 1;
        puVar1 = (undefined4 *)(DAT_10029534 + iVar6);
        puVar4 = (undefined2 *)(DAT_10029534 + 4 + iVar6);
        iVar6 = iVar6 + 0x10;
        *(undefined2 *)*puVar1 = *puVar4;
      } while (iVar7 < DAT_1005639c);
    }
  }
  else if (DAT_100580c4 == 0x20) {
    iVar7 = 0;
    if (0 < DAT_1005639c) {
      iVar6 = 0;
      do {
        iVar7 = iVar7 + 1;
        puVar1 = (undefined4 *)(DAT_10029534 + iVar6);
        puVar3 = (undefined4 *)(DAT_10029534 + 4 + iVar6);
        iVar6 = iVar6 + 0x10;
        *(undefined4 *)*puVar1 = *puVar3;
      } while (iVar7 < DAT_1005639c);
    }
  }
  else if ((DAT_100580c4 == 0x18) && (iVar7 = 0, 0 < DAT_1005639c)) {
    iVar6 = 0;
    do {
      iVar7 = iVar7 + 1;
      puVar1 = (undefined4 *)(DAT_10029534 + iVar6);
      puVar4 = (undefined2 *)(DAT_10029534 + 4 + iVar6);
      iVar6 = iVar6 + 0x10;
      *(undefined2 *)*puVar1 = *puVar4;
      *(undefined1 *)(*(int *)(DAT_10029534 + -0x10 + iVar6) + 2) =
           *(undefined1 *)(DAT_10029534 + -10 + iVar6);
    } while (iVar7 < DAT_1005639c);
  }
  if (((_DAT_10054140 & 2) != 0) && (iVar7 = 0, 0 < DAT_1005639c)) {
    iVar6 = 0;
    do {
      iVar7 = iVar7 + 1;
      puVar1 = (undefined4 *)(DAT_10029534 + 8 + iVar6);
      puVar4 = (undefined2 *)(DAT_10029534 + 0xc + iVar6);
      iVar6 = iVar6 + 0x10;
      *(undefined2 *)*puVar1 = *puVar4;
    } while (iVar7 < DAT_1005639c);
  }
  return;
}

/* 100112e0  FUN_100112e0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FUN_100112e0(int param_1,int param_2,int param_3)

{
  short *psVar1;
  short *psVar2;
  float fVar3;
  short sVar4;
  short sVar5;
  short sVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  int iVar13;
  int iVar14;
  int *piVar15;
  short sVar16;
  int iVar17;
  int local_78;
  float local_74;
  float local_70;
  float local_6c;
  float local_68;
  int local_64;
  int local_60;
  int local_58;
  float local_54;
  float local_50;
  float local_4c;
  float local_48;
  float local_44;
  float local_40;
  float local_3c;
  float local_38;
  int local_34;
  float local_28;
  float local_24;
  int local_20;
  int local_1c;
  float local_10;
  float local_c;
  int local_8;
  float local_4;
  
  fVar11 = (float)DAT_1005400c * 65535.0;
  DAT_10056904 = (int)*(short *)(param_3 + 10);
  fVar12 = (float)DAT_10056374 * 65535.0;
  DAT_10056900 = *(short *)(param_3 + 0xc) + -1;
  if (DAT_10029544 <= DAT_100273c2) {
    DAT_10029544 = DAT_100273c2 + 0x14;
    DAT_10029548 = (int)realloc((void *)DAT_10029548,DAT_10029544 * 0x2c);
    if ((void *)DAT_10029548 == (void *)0x0) {
      DAT_10029544 = DAT_10029548;
      return 0;
    }
  }
  sVar16 = DAT_100273c0;
  if (DAT_100273c0 <= DAT_100273c2) {
    sVar16 = DAT_100273c2;
  }
  if (DAT_10029540 < sVar16) {
    DAT_10029540 = (int)sVar16 + 0x14;
    DAT_1002953c = (int)realloc((void *)DAT_1002953c,DAT_10029540);
    if ((void *)DAT_1002953c == (void *)0x0) {
      DAT_10029540 = DAT_1002953c;
      return 0;
    }
  }
  sVar16 = *(short *)(param_3 + 10);
  if (*(short *)(param_3 + 0xc) <= sVar16) {
    return 0;
  }
  iVar17 = (int)*(short *)(param_3 + 0xe);
  piVar15 = (int *)(DAT_10029548 + sVar16 * 0x2c);
  local_58 = param_1;
  if (sVar16 < *(short *)(param_3 + 0xc)) {
    fVar7 = local_4;
    fVar8 = local_4;
    local_78 = iVar17;
    local_64 = iVar17;
    sVar4 = sVar16;
    sVar6 = sVar16;
    do {
      iVar14 = local_64;
      if (sVar4 <= sVar16) {
        do {
          local_78 = iVar17 + -1;
          iVar13 = local_78;
          if (local_78 < 0) {
            iVar13 = param_1 + -1;
          }
          sVar4 = *(short *)(param_2 + 2 + iVar13 * 0x14);
          psVar1 = (short *)(param_2 + iVar13 * 0x14);
          if (sVar16 < sVar4) {
            fVar3 = *(float *)(psVar1 + 2);
            psVar2 = (short *)(param_2 + iVar17 * 0x14);
            local_68 = *(float *)(psVar2 + 2);
            local_70 = 1.0 / local_68;
            local_60 = *psVar2 * 0x100;
            local_8 = (*psVar1 * 0x100 + *psVar2 * -0x100) / ((int)sVar4 - (int)sVar16);
            fVar10 = (float)((int)sVar4 - (int)sVar16);
            local_10 = (1.0 / fVar3 - local_70) / fVar10;
            local_44 = *(float *)(psVar2 + 4) * fVar11;
            local_40 = *(float *)(psVar2 + 6) * fVar12;
            if (fVar3 <= local_68) {
              fVar9 = local_68 / fVar3;
            }
            else {
              fVar9 = fVar3 / local_68;
            }
            local_3c = local_44;
            local_38 = local_40;
            if ((fVar9 - 1.0 <= fVar10 * 5e-05) || ((_DAT_10054140 & 0x4000) == 0)) {
              local_28 = (*(float *)(psVar1 + 4) * fVar11 - local_44) / fVar10;
              local_1c = 1;
              local_24 = (*(float *)(psVar1 + 6) * fVar12 - local_40) / fVar10;
            }
            else {
              local_28 = (*(float *)(psVar1 + 4) * fVar11 - local_44) / (fVar3 - local_68);
              local_1c = 0;
              local_24 = (*(float *)(psVar1 + 6) * fVar12 - local_40) / (fVar3 - local_68);
            }
          }
          else if (sVar4 == sVar16) {
            psVar2 = (short *)(param_2 + iVar17 * 0x14);
            piVar15[1] = (int)*psVar2;
            sVar5 = *psVar1;
            *piVar15 = (int)sVar5;
            if ((int)sVar5 < piVar15[1]) {
              piVar15[10] = (int)(1.0 / (float)(piVar15[1] - *piVar15));
              if (((DAT_10052ff8 != 0) || (DAT_10054000 != 0)) &&
                 (*(float *)(psVar2 + 2) != *(float *)(psVar1 + 2))) {
                piVar15[5] = (int)(1.0 / *(float *)(psVar2 + 2));
                piVar15[2] = (int)(1.0 / *(float *)(psVar1 + 2));
                piVar15[8] = *(int *)(psVar1 + 2);
                piVar15[9] = (int)(1.0 / ((float)piVar15[5] - (float)piVar15[2]));
              }
              piVar15[6] = (int)(*(float *)(psVar2 + 4) * fVar11);
              piVar15[3] = (int)(*(float *)(psVar1 + 4) * fVar11);
              piVar15[7] = (int)(*(float *)(psVar2 + 6) * fVar12);
              piVar15[4] = (int)(*(float *)(psVar1 + 6) * fVar12);
            }
          }
          if (local_78 < 0) {
            local_78 = param_1 + -1;
          }
          local_58 = local_58 + -1;
          iVar17 = local_78;
        } while ((0 < local_58) && (sVar4 <= sVar16));
      }
      do {
        local_64 = iVar14;
        if (sVar16 < sVar6) break;
        local_64 = iVar14 + 1;
        iVar13 = local_64;
        if (local_64 == param_1) {
          iVar13 = 0;
        }
        sVar6 = *(short *)(param_2 + 2 + iVar13 * 0x14);
        psVar1 = (short *)(param_2 + iVar13 * 0x14);
        if (sVar16 < sVar6) {
          local_6c = *(float *)(param_2 + 4 + iVar14 * 0x14);
          psVar2 = (short *)(param_2 + iVar14 * 0x14);
          local_34 = *psVar2 * 0x100;
          local_4 = (float)((*psVar1 * 0x100 + *psVar2 * -0x100) / ((int)sVar6 - (int)sVar16));
          local_74 = 1.0 / local_6c;
          fVar8 = (float)((int)sVar6 - (int)sVar16);
          fVar3 = *(float *)(psVar1 + 2);
          local_c = (1.0 / *(float *)(psVar1 + 2) - local_74) / fVar8;
          local_54 = *(float *)(psVar2 + 4) * fVar11;
          local_50 = *(float *)(psVar2 + 6) * fVar12;
          if (fVar3 <= local_6c) {
            fVar7 = local_6c / fVar3;
          }
          else {
            fVar7 = fVar3 / local_6c;
          }
          iVar17 = local_78;
          local_4c = local_54;
          local_48 = local_50;
          if ((fVar7 - 1.0 <= fVar8 * 5e-05) || ((_DAT_10054140 & 0x4000) == 0)) {
            fVar7 = (*(float *)(psVar1 + 4) * fVar11 - local_54) / fVar8;
            local_20 = 1;
            fVar8 = (*(float *)(psVar1 + 6) * fVar12 - local_50) / fVar8;
          }
          else {
            fVar7 = (*(float *)(psVar1 + 4) * fVar11 - local_54) / (fVar3 - local_6c);
            local_20 = 0;
            fVar8 = (*(float *)(psVar1 + 6) * fVar12 - local_50) / (fVar3 - local_6c);
          }
        }
        else if (sVar6 == sVar16) {
          psVar2 = (short *)(param_2 + iVar14 * 0x14);
          *piVar15 = (int)*psVar2;
          iVar14 = (int)*psVar1;
          piVar15[1] = iVar14;
          if (*piVar15 < iVar14) {
            piVar15[10] = (int)(1.0 / (float)(iVar14 - *piVar15));
            if (((DAT_10052ff8 != 0) || (DAT_10054000 != 0)) &&
               (*(float *)(psVar2 + 2) != *(float *)(psVar1 + 2))) {
              piVar15[2] = (int)(1.0 / *(float *)(psVar2 + 2));
              piVar15[5] = (int)(1.0 / *(float *)(psVar1 + 2));
              piVar15[8] = *(int *)(psVar2 + 2);
              piVar15[9] = (int)(1.0 / ((float)piVar15[5] - (float)piVar15[2]));
            }
            piVar15[3] = (int)(*(float *)(psVar2 + 4) * fVar11);
            piVar15[6] = (int)(*(float *)(psVar1 + 4) * fVar11);
            piVar15[4] = (int)(*(float *)(psVar2 + 6) * fVar12);
            piVar15[7] = (int)(*(float *)(psVar1 + 6) * fVar12);
          }
        }
        if (local_64 == param_1) {
          local_64 = 0;
        }
        local_58 = local_58 + -1;
        iVar14 = local_64;
      } while (0 < local_58);
      iVar14 = local_34 >> 8;
      if (iVar14 < 0) {
        iVar14 = 0;
      }
      iVar13 = local_60 >> 8;
      if ((int)DAT_100273c0 < local_60 >> 8) {
        iVar13 = (int)DAT_100273c0;
      }
      if (iVar13 < iVar14) {
        iVar13 = iVar14;
      }
      *piVar15 = iVar14;
      piVar15[1] = iVar13;
      if (iVar14 < iVar13) {
        piVar15[2] = (int)local_74;
        piVar15[10] = (int)(1.0 / (float)(iVar13 - iVar14));
        piVar15[5] = (int)local_70;
        if (((DAT_10052ff8 != 0) || (DAT_10054000 != 0)) && (local_74 != local_70)) {
          piVar15[8] = (int)(1.0 / local_74);
          piVar15[9] = (int)(1.0 / (1.0 / local_70 - 1.0 / local_74));
        }
        piVar15[3] = (int)local_4c;
        piVar15[4] = (int)local_48;
        piVar15[6] = (int)local_3c;
        piVar15[7] = (int)local_38;
      }
      local_70 = local_10 + local_70;
      local_74 = local_c + local_74;
      local_60 = local_60 + local_8;
      local_34 = local_34 + (int)local_4;
      if (local_20 == 0) {
        fVar3 = 1.0 / local_74 - local_6c;
        local_4c = fVar7 * fVar3 + local_54;
        local_48 = fVar8 * fVar3 + local_50;
      }
      else {
        local_4c = fVar7 + local_4c;
        local_48 = fVar8 + local_48;
      }
      if (local_1c == 0) {
        fVar3 = 1.0 / local_70 - local_68;
        local_3c = local_28 * fVar3 + local_44;
        local_38 = local_24 * fVar3 + local_40;
      }
      else {
        local_3c = local_28 + local_3c;
        local_38 = local_24 + local_38;
      }
      sVar16 = sVar16 + 1;
      piVar15 = piVar15 + 0xb;
    } while (sVar16 < *(short *)(param_3 + 0xc));
  }
  *piVar15 = local_34 >> 8;
  piVar15[1] = local_60 >> 8;
  return 1;
}

/* 10011b30  FUN_10011b30  (analyzer) */
void __cdecl FUN_10011b30(int param_1,uint param_2,uint param_3)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  float10 fVar11;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  float10 extraout_ST1;
  float10 extraout_ST1_00;
  float10 extraout_ST1_01;
  longlong lVar12;
  longlong lVar13;
  longlong lVar14;
  byte in_stack_00000010;
  ushort *local_20;
  uint *local_1c;
  uint *local_18;
  
  if (DAT_100580c4 == 0x10) {
    local_20 = (ushort *)(param_1 + param_2 * 2);
    param_2 = (uint)*local_20;
  }
  else {
    if (DAT_100580c4 == 0x20) {
      local_1c = (uint *)(param_1 + param_2 * 4);
      param_2 = *(uint *)(param_1 + param_2 * 4);
      goto LAB_10011b96;
    }
    if (DAT_100580c4 != 0x18) goto LAB_10011b96;
    local_18 = (uint *)(param_1 + param_2 * 3);
    param_2 = *local_18 & 0xffffff;
  }
LAB_10011b96:
  fVar11 = (float10)1.0;
  uVar1 = (int)param_2 >> ((byte)DAT_10056398 & 0x1f) & DAT_10056348;
  uVar2 = (int)param_2 >> ((byte)DAT_100563a0 & 0x1f) & DAT_10056360;
  uVar8 = 0;
  uVar3 = (int)param_2 >> ((byte)DAT_100542cc & 0x1f) & DAT_10054014;
  iVar5 = (param_3 ^ (int)param_3 >> 0x1f) - ((int)param_3 >> 0x1f);
  if ((0x100 < iVar5) && (param_1 = (int)(256.0 / (float)(iVar5 + 0x100)), (float)param_1 <= 1.0)) {
    uVar8 = iVar5 >> 8;
  }
  uVar9 = uVar8;
  if (uVar8 == 0) {
    uVar9 = 1;
    param_1 = (int)((float)in_stack_00000010 * 0.00390625);
  }
  if (0x7fffffff < uVar8) {
    return;
  }
  iVar5 = DAT_100580c4;
  uVar8 = param_3;
  _in_stack_00000010 = uVar9;
  do {
    fVar11 = fVar11 - (float10)(float)param_1;
    if (iVar5 == 0x10) {
      local_20 = local_20 + -1;
      uVar8 = (uint)*local_20;
    }
    else if (iVar5 == 0x20) {
      local_1c = local_1c + -1;
      uVar8 = *local_1c;
    }
    else if (iVar5 == 0x18) {
      local_18 = (uint *)((int)local_18 + -3);
      uVar8 = *local_18 & 0xffffff;
    }
    if (param_2 != uVar8) {
      uVar9 = (int)uVar8 >> ((byte)DAT_10056398 & 0x1f) & DAT_10056348;
      uVar4 = uVar9 - uVar1;
      uVar6 = (int)uVar4 >> 0x1f;
      uVar10 = (int)uVar8 >> ((byte)DAT_100563a0 & 0x1f) & DAT_10056360;
      uVar7 = (int)uVar8 >> ((byte)DAT_100542cc & 0x1f) & DAT_10054014;
      if (((1 < (int)((uVar4 ^ uVar6) - uVar6)) ||
          (uVar4 = uVar10 - uVar2, uVar6 = (int)uVar4 >> 0x1f, 1 < (int)((uVar4 ^ uVar6) - uVar6)))
         || (uVar4 = uVar7 - uVar3, uVar6 = (int)uVar4 >> 0x1f, 1 < (int)((uVar4 ^ uVar6) - uVar6)))
      {
        lVar12 = ftol((float10)(int)uVar1 * fVar11 + (float10)(int)uVar9 * ((float10)1.0 - fVar11));
        lVar13 = ftol((float10)(int)uVar2 * extraout_ST1 + (float10)(int)uVar10 * extraout_ST0);
        lVar14 = ftol((float10)(int)uVar3 * extraout_ST1_00 + (float10)(int)uVar7 * extraout_ST0_00)
        ;
        uVar8 = (uint)lVar12;
        if ((int)DAT_10056348 < (int)(uint)lVar12) {
          uVar8 = DAT_10056348;
        }
        uVar9 = (uint)lVar13;
        if ((int)DAT_10056360 < (int)(uint)lVar13) {
          uVar9 = DAT_10056360;
        }
        uVar4 = (uint)lVar14;
        if ((int)DAT_10054014 < (int)(uint)lVar14) {
          uVar4 = DAT_10054014;
        }
        uVar8 = uVar9 << ((byte)DAT_100563a0 & 0x1f) | uVar4 << ((byte)DAT_100542cc & 0x1f) |
                uVar8 << ((byte)DAT_10056398 & 0x1f);
        fVar11 = extraout_ST1_01;
        if (iVar5 == 0x10) {
          *local_20 = (ushort)uVar8;
        }
        else if (iVar5 == 0x20) {
          *local_1c = uVar8;
        }
        else {
          if (iVar5 != 0x18) goto LAB_10011de7;
          param_3._2_1_ = (undefined1)(uVar8 >> 0x10);
          *(ushort *)local_18 = (ushort)uVar8;
          *(undefined1 *)((int)local_18 + 2) = param_3._2_1_;
        }
        iVar5 = DAT_100580c4;
      }
    }
LAB_10011de7:
    _in_stack_00000010 = _in_stack_00000010 - 1;
    if (_in_stack_00000010 == 0) {
      return;
    }
  } while( true );
}

/* 10011e00  FUN_10011e00  (analyzer) */
void __cdecl FUN_10011e00(ushort *param_1,uint param_2,uint param_3,uint param_4)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  float10 fVar11;
  float10 fVar12;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  float10 extraout_ST1;
  float10 extraout_ST1_00;
  float10 extraout_ST1_01;
  longlong lVar13;
  longlong lVar14;
  longlong lVar15;
  uint *local_1c;
  uint *local_18;
  
  if (DAT_100580c4 == 0x10) {
    param_1 = param_1 + param_2;
    param_2 = (uint)*param_1;
  }
  else {
    if (DAT_100580c4 == 0x20) {
      local_1c = (uint *)(param_1 + param_2 * 2);
      param_2 = *(uint *)(param_1 + param_2 * 2);
      goto LAB_10011e66;
    }
    if (DAT_100580c4 != 0x18) goto LAB_10011e66;
    local_18 = (uint *)((int)param_1 + param_2 * 3);
    param_2 = *local_18 & 0xffffff;
  }
LAB_10011e66:
  uVar1 = (int)param_2 >> ((byte)DAT_10056398 & 0x1f) & DAT_10056348;
  uVar2 = (int)param_2 >> ((byte)DAT_100563a0 & 0x1f) & DAT_10056360;
  uVar8 = 0;
  uVar3 = (int)param_2 >> ((byte)DAT_100542cc & 0x1f) & DAT_10054014;
  iVar5 = (param_3 ^ (int)param_3 >> 0x1f) - ((int)param_3 >> 0x1f);
  param_3 = iVar5 + 0x100;
  fVar11 = (float10)256.0 / (float10)(int)param_3;
  if ((float10)1.0 < fVar11) {
    fVar12 = (float10)(float)param_2;
  }
  else {
    fVar12 = (float10)1.0;
    uVar8 = iVar5 >> 8;
  }
  uVar9 = uVar8;
  if (uVar8 == 0) {
    uVar9 = 1;
    fVar11 = (float10)0.0;
    param_3 = param_4 & 0xff;
    fVar12 = (float10)param_3 * (float10)0.00390625;
  }
  if (0x7fffffff < uVar8) {
    return;
  }
  iVar5 = DAT_100580c4;
  uVar8 = param_3;
  param_4 = uVar9;
  do {
    fVar12 = fVar12 - fVar11;
    if (iVar5 == 0x10) {
      param_1 = param_1 + 1;
      uVar8 = (uint)*param_1;
    }
    else if (iVar5 == 0x20) {
      local_1c = local_1c + 1;
      uVar8 = *local_1c;
    }
    else if (iVar5 == 0x18) {
      local_18 = (uint *)((int)local_18 + 3);
      uVar8 = *local_18 & 0xffffff;
    }
    if (param_2 != uVar8) {
      uVar9 = (int)uVar8 >> ((byte)DAT_10056398 & 0x1f) & DAT_10056348;
      uVar4 = uVar9 - uVar1;
      uVar6 = (int)uVar4 >> 0x1f;
      uVar10 = (int)uVar8 >> ((byte)DAT_100563a0 & 0x1f) & DAT_10056360;
      uVar7 = (int)uVar8 >> ((byte)DAT_100542cc & 0x1f) & DAT_10054014;
      if (((1 < (int)((uVar4 ^ uVar6) - uVar6)) ||
          (uVar4 = uVar10 - uVar2, uVar6 = (int)uVar4 >> 0x1f, 1 < (int)((uVar4 ^ uVar6) - uVar6)))
         || (uVar4 = uVar7 - uVar3, uVar6 = (int)uVar4 >> 0x1f, 1 < (int)((uVar4 ^ uVar6) - uVar6)))
      {
        lVar13 = ftol((float10)(int)uVar1 * fVar12 + (float10)(int)uVar9 * ((float10)1.0 - fVar12));
        lVar14 = ftol((float10)(int)uVar2 * extraout_ST1 + (float10)(int)uVar10 * extraout_ST0);
        fVar11 = extraout_ST1_00;
        lVar15 = ftol((float10)(int)uVar3 * extraout_ST1_00 + (float10)(int)uVar7 * extraout_ST0_00)
        ;
        uVar8 = (uint)lVar13;
        if ((int)DAT_10056348 < (int)(uint)lVar13) {
          uVar8 = DAT_10056348;
        }
        uVar9 = (uint)lVar14;
        if ((int)DAT_10056360 < (int)(uint)lVar14) {
          uVar9 = DAT_10056360;
        }
        uVar4 = (uint)lVar15;
        if ((int)DAT_10054014 < (int)(uint)lVar15) {
          uVar4 = DAT_10054014;
        }
        uVar8 = uVar9 << ((byte)DAT_100563a0 & 0x1f) | uVar4 << ((byte)DAT_100542cc & 0x1f) |
                uVar8 << ((byte)DAT_10056398 & 0x1f);
        fVar12 = extraout_ST1_01;
        if (iVar5 == 0x10) {
          *param_1 = (ushort)uVar8;
        }
        else if (iVar5 == 0x20) {
          *local_1c = uVar8;
        }
        else {
          if (iVar5 != 0x18) goto LAB_100120b5;
          param_3._2_1_ = (undefined1)(uVar8 >> 0x10);
          *(ushort *)local_18 = (ushort)uVar8;
          *(undefined1 *)((int)local_18 + 2) = param_3._2_1_;
        }
        iVar5 = DAT_100580c4;
      }
    }
LAB_100120b5:
    param_4 = param_4 - 1;
    if (param_4 == 0) {
      return;
    }
  } while( true );
}

/* 100120d0  FUN_100120d0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_100120d0(int param_1,short *param_2,uint param_3)

{
  short sVar1;
  short sVar2;
  bool bVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  short *psVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  undefined4 *puVar11;
  longlong lVar12;
  int local_b8;
  int local_b4;
  int local_b0;
  int local_ac;
  int local_a8;
  int local_a4;
  int local_a0;
  int local_9c;
  int local_98;
  float local_70;
  float local_6c;
  float local_68;
  uint local_64;
  uint local_60;
  uint local_5c [3];
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  uint local_24;
  int local_20;
  short *local_1c;
  int local_18;
  uint local_14;
  uint local_10;
  int local_c;
  short *local_8;
  
  DAT_1005639c = 0;
  iVar4 = FUN_100112e0(param_1,(int)param_2,param_3);
  if (iVar4 == 0) {
    DAT_10056924 = 0;
    DAT_10056920 = -1;
  }
  else {
    iVar4 = 0x7fff;
    iVar10 = -0x8000;
    if (0 < param_1) {
      local_14 = param_1;
      psVar7 = param_2;
      do {
        if (DAT_10054000 == 0) {
          sVar1 = *psVar7;
          sVar2 = psVar7[1];
        }
        else {
          sVar1 = psVar7[1];
          sVar2 = *psVar7;
        }
        iVar5 = (int)sVar2 - *(int *)(DAT_10029520 + sVar1 * 4);
        if (iVar5 < iVar4) {
          iVar4 = iVar5;
        }
        if (iVar10 < iVar5) {
          iVar10 = iVar5;
        }
        psVar7 = psVar7 + 10;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
      local_14 = 0;
    }
    DAT_10056924 = iVar4 + -1;
    DAT_10056920 = iVar10 + 1;
    *(undefined2 *)(param_3 + 0xe) = 0;
    if (DAT_1002952c < (DAT_10056920 - DAT_10056924) + 1) {
      DAT_1002952c = (DAT_10056920 - DAT_10056924) + 100;
      DAT_10029530 = realloc(DAT_10029530,DAT_1002952c * 0x5c);
      puVar11 = DAT_10029530;
      for (uVar8 = (uint)(DAT_1002952c * 0x5c) >> 2; uVar8 != 0; uVar8 = uVar8 - 1) {
        *puVar11 = 0;
        puVar11 = puVar11 + 1;
      }
      for (iVar4 = 0; iVar4 != 0; iVar4 = iVar4 + -1) {
        *(undefined1 *)puVar11 = 0;
        puVar11 = (undefined4 *)((int)puVar11 + 1);
      }
    }
    if ((DAT_10054140 & 2) != 0) {
      local_68 = (_DAT_100443b4 * 2.6843546e+08) / (_DAT_10046468 - _DAT_100443b4);
    }
    local_2c = param_1;
    local_28 = 1;
    local_1c = param_2;
    uVar8 = param_3;
LAB_10012237:
    if (local_2c != 0) {
      iVar4 = local_28;
      if (param_1 <= local_28) {
        iVar4 = 0;
      }
      uVar9 = (uint)local_1c[1];
      local_14 = (uint)param_2[iVar4 * 10];
      local_8 = param_2 + iVar4 * 10;
      local_5c[0] = (uint)*local_1c;
      local_64 = (uint)local_8[1];
      local_24 = local_64 - uVar9;
      local_60 = local_14 - local_5c[0];
      if ((int)local_24 < 0) {
        local_5c[0] = local_5c[0] - 1;
        local_14 = local_14 - 1;
      }
      if ((local_60 != 0) || (local_24 != 0)) {
        DAT_100568fc = (uint)(-1 < (int)local_60);
        local_20 = ((-1 < (int)local_60) - 1 & 0xfffffffe) + 1;
        local_18 = ((-1 < (int)local_24) - 1 & 0xfffffffe) + 1;
        iVar10 = (local_60 ^ (int)local_60 >> 0x1f) - ((int)local_60 >> 0x1f);
        iVar4 = (local_24 ^ (int)local_24 >> 0x1f) - ((int)local_24 >> 0x1f);
        bVar3 = iVar10 <= iVar4;
        if (bVar3) {
          uVar6 = uVar9;
          local_b4 = local_18;
        }
        else {
          uVar6 = local_5c[0];
          iVar4 = iVar10;
          local_b4 = local_20;
        }
        local_10 = (uint)!bVar3;
        local_b8 = local_b4 + uVar6;
        local_70 = *(float *)(local_1c + 2);
        local_9c = (int)ROUND(local_70);
        local_6c = *(float *)(local_8 + 2);
        local_34 = (int)ROUND(local_6c);
        local_b0 = iVar4;
        local_30 = local_9c;
        if ((DAT_10054140 & 0x20) != 0) {
          local_48 = (uint)*(byte *)((int)local_1c + 0x11) * 0x100;
          local_4c = (uint)*(byte *)(local_1c + 8) * 0x100;
          local_44 = (uint)*(byte *)(local_1c + 9) * 0x100;
          local_ac = (int)((uint)*(byte *)(local_8 + 8) * 0x100 +
                          (uint)*(byte *)(local_1c + 8) * -0x100) / iVar4;
          local_a8 = (int)((uint)*(byte *)((int)local_8 + 0x11) * 0x100 +
                          (uint)*(byte *)((int)local_1c + 0x11) * -0x100) / iVar4;
          local_a4 = (int)((uint)*(byte *)(local_8 + 9) * 0x100 +
                          (uint)*(byte *)(local_1c + 9) * -0x100) / iVar4;
          if ((*DAT_100580b8 & 0x30) == 0) {
            local_a0 = 0;
            local_40 = 0;
          }
          else {
            local_8 = *(short **)(DAT_100580b8 + 0x24);
            if ((int)local_8 < local_9c) {
              if (local_9c < *(int *)(DAT_100580b8 + 0x2c)) {
                iVar10 = local_9c - (int)local_8;
                local_8 = (short *)(*(int *)(DAT_100580b8 + 0x2c) - (int)local_8);
                lVar12 = ftol(((float10)iVar10 * (float10)65535.0) / (float10)(int)local_8);
                local_40 = (int)lVar12;
              }
              else {
                local_40 = 0xffff;
              }
            }
            else {
              local_40 = 0;
            }
            iVar10 = *(int *)(DAT_100580b8 + 0x24);
            if (iVar10 < local_34) {
              if (local_34 < *(int *)(DAT_100580b8 + 0x2c)) {
                local_8 = (short *)(*(int *)(DAT_100580b8 + 0x2c) - iVar10);
                lVar12 = ftol(((float10)(local_34 - iVar10) * (float10)65535.0) /
                              (float10)(int)local_8);
                local_a0 = ((int)lVar12 - local_40) / iVar4;
              }
              else {
                local_a0 = (0xffff - local_40) / iVar4;
              }
            }
            else {
              local_a0 = -local_40 / iVar4;
            }
          }
        }
        if ((DAT_10054140 & 2) != 0) {
          lVar12 = ftol((float10)_DAT_100443b4);
          local_8 = (short *)lVar12;
          if ((int)local_8 < local_30) {
            lVar12 = ftol((((float10)_DAT_10046468 - (float10)local_30) * (float10)local_68) /
                          (float10)local_30);
            local_50 = (int)lVar12;
          }
          else {
            local_50 = 0xfffffff;
          }
          if ((int)local_8 < local_34) {
            lVar12 = ftol((((float10)_DAT_10046468 - (float10)local_34) * (float10)local_68) /
                          (float10)local_34);
            iVar10 = (int)lVar12;
          }
          else {
            iVar10 = 0xfffffff;
          }
          local_98 = (iVar10 - local_50) / iVar4;
        }
        local_38 = local_2c;
        local_28 = local_28 + 1;
        local_1c = local_1c + 10;
        local_2c = local_2c + -1;
        local_c = uVar9 * 0x2c;
        iVar4 = local_18 * 0x2c;
        local_8 = (short *)((uVar9 + 1) * 0x2c);
        do {
          uVar6 = local_5c[0];
          do {
            if (uVar9 == local_64) {
              if (uVar6 == local_14) goto LAB_10012237;
              if (uVar9 != local_64) goto LAB_10012554;
              uVar8 = local_14;
            }
            else {
LAB_10012554:
              if (((int)local_60 < 0) && (0 < (int)local_24)) {
                FUN_100127a0((int *)local_5c,uVar9,param_3);
                local_8 = (short *)((int)local_8 + iVar4);
                uVar9 = uVar9 + local_18;
                iVar10 = local_c + iVar4;
                local_c = iVar10;
                FUN_10012cf0((int *)local_5c,&local_b8,uVar9,local_10);
                uVar8 = *(uint *)(DAT_10029548 + iVar10);
                uVar6 = local_5c[0];
              }
              else if (((int)local_60 < 1) || (-1 < (int)local_24)) {
                if (((int)local_60 < 1) || ((int)local_24 < 1)) {
                  if (((int)local_60 < 0) && ((int)local_24 < 0)) {
                    uVar8 = *(int *)(DAT_10029548 + -0x28 + local_c) - 1;
                  }
                  else if (local_60 == 0) {
                    FUN_100127a0((int *)local_5c,uVar9,param_3);
                    uVar9 = uVar9 + local_18;
                    local_c = local_c + iVar4;
                    local_8 = (short *)((int)local_8 + iVar4);
                    FUN_10012cf0((int *)local_5c,&local_b8,uVar9,local_10);
                    uVar6 = local_5c[0];
                    uVar8 = local_5c[0];
                  }
                }
                else {
                  uVar8 = *(uint *)(DAT_10029548 + (int)local_8);
                }
              }
              else {
                FUN_100127a0((int *)local_5c,uVar9,param_3);
                local_8 = (short *)((int)local_8 + iVar4);
                uVar9 = uVar9 + local_18;
                iVar10 = local_c + iVar4;
                local_c = iVar10;
                FUN_10012cf0((int *)local_5c,&local_b8,uVar9,local_10);
                uVar8 = *(int *)(DAT_10029548 + 4 + iVar10) - 1;
                uVar6 = local_5c[0];
              }
            }
            if ((((int)uVar6 < (int)uVar8) && (0 < local_20)) ||
               (((int)uVar8 < (int)uVar6 && (local_20 < 0)))) {
              if (uVar9 == (int)*(short *)(param_3 + 0xc)) {
                while (uVar6 != uVar8) {
                  FUN_100127a0((int *)local_5c,uVar9 - 1,param_3);
                  local_5c[0] = local_5c[0] + local_20;
                  FUN_10012cf0((int *)local_5c,&local_b8,uVar9,local_10);
                  uVar6 = local_5c[0];
                }
              }
              else {
                while (uVar6 != uVar8) {
                  FUN_100127a0((int *)local_5c,uVar9,param_3);
                  local_5c[0] = local_5c[0] + local_20;
                  FUN_10012cf0((int *)local_5c,&local_b8,uVar9,local_10);
                  uVar6 = local_5c[0];
                }
              }
            }
            if (uVar9 == local_64) goto LAB_10012237;
          } while ((((int)local_60 < 1) || ((int)local_24 < 1)) &&
                  ((-1 < (int)local_60 || (-1 < (int)local_24))));
          if (uVar9 != (int)*(short *)(param_3 + 0xc)) {
            FUN_100127a0((int *)local_5c,uVar9,param_3);
          }
          local_c = local_c + iVar4;
          local_8 = (short *)((int)local_8 + iVar4);
          uVar9 = uVar9 + local_18;
          FUN_10012cf0((int *)local_5c,&local_b8,uVar9,local_10);
        } while( true );
      }
      local_28 = local_28 + 1;
      local_1c = local_1c + 10;
      local_2c = local_2c + -1;
      goto LAB_10012237;
    }
  }
  return;
}

/* 100127a0  FUN_100127a0  (analyzer) */
void __cdecl FUN_100127a0(int *param_1,uint param_2,int param_3)

{
  int *piVar1;
  ushort uVar2;
  float fVar3;
  bool bVar4;
  uint *puVar5;
  uint *puVar6;
  ushort *puVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  uint uVar11;
  int iVar12;
  undefined4 *puVar13;
  uint *puVar14;
  int iVar15;
  int iVar16;
  int local_c;
  uint local_8;
  
  local_8 = param_2;
  bVar4 = true;
  puVar6 = (uint *)(DAT_10029548 + param_2 * 0x2c);
  uVar11 = *param_1;
  uVar8 = (uint)*(short *)(param_3 + 0xc);
  if (param_2 == uVar8) {
    return;
  }
  if ((int)uVar11 < (int)*puVar6) {
    return;
  }
  if ((int)puVar6[1] <= (int)uVar11) {
    return;
  }
  if (DAT_10054000 == 0) {
    iVar9 = *(int *)(DAT_10029520 + uVar11 * 4);
  }
  else {
    iVar9 = *(int *)(DAT_10029520 + param_2 * 4);
    param_2 = uVar11;
  }
  iVar9 = param_2 - iVar9;
  if (iVar9 < DAT_10056924) {
    return;
  }
  if (DAT_10056920 < iVar9) {
    return;
  }
  param_2 = 3;
  if (DAT_10054000 == 0) {
    if ((((int)*(short *)(param_3 + 0x14) < (int)uVar11) &&
        (iVar12 = *(int *)(DAT_10029520 + -4 + uVar11 * 4) + iVar9,
        *(short *)(param_3 + 10) <= iVar12)) && (iVar12 <= (int)uVar8)) {
      piVar1 = (int *)(DAT_10029548 + iVar12 * 0x2c);
      if ((*piVar1 <= (int)(uVar11 - 1)) && ((int)(uVar11 - 1) < piVar1[1])) {
        param_2 = 2;
      }
    }
    local_8 = uVar11;
    if ((int)uVar11 < (int)*(short *)(param_3 + 0x16)) {
      iVar12 = *(int *)(DAT_10029520 + 4 + uVar11 * 4) + iVar9;
      if (((*(short *)(param_3 + 10) <= iVar12) && (iVar12 <= (int)uVar8)) &&
         ((piVar1 = (int *)(DAT_10029548 + iVar12 * 0x2c), *piVar1 <= (int)(uVar11 + 1) &&
          ((int)(uVar11 + 1) < piVar1[1])))) {
        param_2 = param_2 & 0xfffffffd;
      }
    }
  }
  else {
    if (((((int)*(short *)(param_3 + 10) < (int)local_8) &&
         (iVar12 = *(int *)(DAT_10029520 + -4 + local_8 * 4) + iVar9,
         *(short *)(param_3 + 0x14) <= iVar12)) && (iVar12 <= *(short *)(param_3 + 0x16))) &&
       (((int)puVar6[-0xb] <= iVar12 && (iVar12 < (int)puVar6[-10])))) {
      param_2 = 2;
    }
    if ((((int)local_8 < (int)(uVar8 - 1)) &&
        (iVar12 = *(int *)(DAT_10029520 + 4 + local_8 * 4) + iVar9,
        *(short *)(param_3 + 0x14) <= iVar12)) &&
       ((iVar12 <= *(short *)(param_3 + 0x16) &&
        ((*(int *)(DAT_10029548 + local_8 * 0x2c + 0x2c) <= iVar12 && (iVar12 < (int)puVar6[0xc]))))
       )) {
      param_2 = param_2 & 0xfffffffd;
    }
  }
  iVar12 = *(int *)(DAT_10029530 + (iVar9 - DAT_10056924) * 0x5c);
  puVar13 = (undefined4 *)(DAT_10029530 + (iVar9 - DAT_10056924) * 0x5c);
  if (iVar12 == 0) {
    *puVar13 = 1;
    puVar13[1] = local_8;
    puVar13[2] = param_1[9];
    bVar4 = false;
    puVar14 = puVar13 + 3;
  }
  else if (iVar12 == 1) {
    if ((int)local_8 < (int)puVar13[3]) {
      *puVar13 = 2;
      puVar5 = puVar13 + 3;
      puVar14 = puVar13 + 0xd;
      for (iVar12 = 10; iVar12 != 0; iVar12 = iVar12 + -1) {
        *puVar14 = *puVar5;
        puVar5 = puVar5 + 1;
        puVar14 = puVar14 + 1;
      }
      puVar14 = puVar13 + 3;
    }
    else {
      *puVar13 = 2;
      puVar14 = puVar13 + 0xd;
    }
  }
  else {
    puVar5 = puVar13 + 3;
    if ((int)puVar13[3] <= (int)local_8) {
      puVar5 = puVar13 + 0xd;
      puVar14 = (uint *)0x0;
      if ((int)local_8 <= (int)puVar13[0xd]) goto LAB_100129cf;
    }
    puVar14 = puVar5;
  }
LAB_100129cf:
  if (puVar14 != (uint *)0x0) {
    puVar14[8] = param_2;
    *puVar14 = local_8;
    uVar8 = *puVar6;
    if (uVar11 == uVar8) {
      puVar14[1] = (int)ROUND((float)puVar6[3]);
      fVar3 = (float)puVar6[4];
    }
    else {
      if (((DAT_10052ff8 == 0) && (DAT_10054000 == 0)) ||
         ((float)puVar6[5] - (float)puVar6[2] == 0.0)) {
        fVar3 = (float)(int)(uVar11 - uVar8) * (float)puVar6[10];
      }
      else {
        fVar3 = (1.0 / ((float)(int)(uVar11 - uVar8) * (float)puVar6[10] *
                        ((float)puVar6[5] - (float)puVar6[2]) + (float)puVar6[2]) - (float)puVar6[8]
                ) * (float)puVar6[9];
      }
      puVar14[1] = (int)ROUND(((float)puVar6[6] - (float)puVar6[3]) * fVar3 + (float)puVar6[3]);
      fVar3 = ((float)puVar6[7] - (float)puVar6[4]) * fVar3 + (float)puVar6[4];
    }
    puVar14[2] = (int)ROUND(fVar3);
    if ((DAT_10054140 & 2) != 0) {
      puVar14[3] = param_1[3];
    }
    if ((DAT_10054140 & 0x20) != 0) {
      puVar14[4] = param_1[4];
      puVar14[5] = param_1[5];
      puVar14[6] = param_1[6];
      puVar14[7] = param_1[7];
    }
  }
  if (!bVar4) {
    return;
  }
  param_3 = 0;
  local_c = -1;
  if (puVar13[2] != param_1[9]) goto LAB_10012b31;
  if (DAT_100568fc == 0) {
LAB_10012b1b:
    if ((param_2 & 2) == 0) goto LAB_10012b31;
    uVar11 = puVar13[1];
    uVar8 = local_8;
  }
  else {
    if ((param_2 & 1) == 0) {
      if (DAT_100568fc != 0) goto LAB_10012b31;
      goto LAB_10012b1b;
    }
    uVar11 = local_8;
    uVar8 = puVar13[1];
  }
  param_3 = uVar8 + 1;
  local_c = uVar11 - 1;
LAB_10012b31:
  puVar13[1] = local_8;
  puVar13[2] = param_1[9];
  if (param_3 <= local_c) {
    iVar12 = local_c - param_3;
    if (DAT_10029538 <= DAT_1005639c + 1 + iVar12) {
      DAT_10029538 = DAT_10029538 + 0x65 + iVar12;
      DAT_10029534 = (int)realloc((void *)DAT_10029534,DAT_10029538 * 0x10);
      if ((void *)DAT_10029534 == (void *)0x0) {
        DAT_10029538 = DAT_10029534;
        return;
      }
    }
    if (DAT_100580c4 == 0x10) {
      iVar16 = 2;
    }
    else if (DAT_100580c4 == 0x20) {
      iVar16 = 4;
    }
    else {
      iVar16 = (-(uint)(DAT_100580c4 != 0x18) & 0xfffffffe) + 3;
    }
    puVar13 = (undefined4 *)(DAT_1005639c * 0x10 + DAT_10029534);
    if (param_3 <= local_c) {
      param_1 = (int *)(iVar16 * param_3);
      iVar15 = param_3;
      do {
        iVar10 = *(int *)(DAT_10029520 + iVar15 * 4) + iVar9;
        if (DAT_10054000 == 0) {
          puVar6 = (uint *)(iVar10 * DAT_100562ec + DAT_10029564 + (int)param_1);
        }
        else {
          puVar6 = (uint *)(iVar16 * iVar10 + DAT_10029564 + iVar15 * DAT_100562ec);
        }
        if (DAT_100580c4 == 8) {
          uVar11 = (uint)(byte)*puVar6;
        }
        else if (DAT_100580c4 == 0x10) {
          uVar11 = (uint)(short)*puVar6;
        }
        else {
          uVar11 = *puVar6;
        }
        puVar13[1] = uVar11;
        *puVar13 = puVar6;
        puVar13 = puVar13 + 4;
        iVar15 = iVar15 + 1;
        param_1 = (int *)((int)param_1 + iVar16);
      } while (iVar15 <= local_c);
    }
    if (((DAT_10054140 & 2) != 0) && (param_3 <= local_c)) {
      puVar13 = (undefined4 *)(DAT_1005639c * 0x10 + DAT_10029534 + 8);
      do {
        iVar16 = *(int *)(DAT_10029520 + param_3 * 4) + iVar9;
        if (DAT_10054000 == 0) {
          iVar16 = iVar16 * DAT_100273c0 + param_3;
        }
        else {
          iVar16 = param_3 * DAT_100273c0 + iVar16;
        }
        puVar7 = (ushort *)(DAT_1002956c + iVar16 * 2);
        uVar2 = *puVar7;
        *puVar13 = puVar7;
        puVar13[1] = (uint)uVar2;
        param_3 = param_3 + 1;
        puVar13 = puVar13 + 4;
      } while (param_3 <= local_c);
    }
    DAT_1005639c = DAT_1005639c + 1 + iVar12;
  }
  return;
}

/* 10012cf0  FUN_10012cf0  (analyzer) */
void __cdecl FUN_10012cf0(int *param_1,int *param_2,int param_3,int param_4)

{
  if (param_2[2] != 0) {
    if (param_4 != 0) {
      param_3 = *param_1;
    }
    if (param_3 == *param_2) {
      if ((DAT_10054140 & 2) != 0) {
        param_1[3] = param_1[3] + param_2[8];
      }
      if ((DAT_10054140 & 0x20) != 0) {
        param_1[4] = param_1[4] + param_2[3];
        param_1[5] = param_1[5] + param_2[4];
        param_1[6] = param_1[6] + param_2[5];
        param_1[7] = param_1[7] + param_2[6];
      }
      *param_2 = *param_2 + param_2[1];
      param_2[2] = param_2[2] + -1;
    }
  }
  return;
}

/* 10012d70  FUN_10012d70  (code operand) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_10012d70(undefined4 param_1,undefined4 param_2,int param_3,int param_4)

{
  undefined4 in_EAX;
  undefined1 *puVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  short sVar8;
  undefined1 *puVar9;
  uint uVar10;
  byte *pbVar11;
  int iVar12;
  bool bVar13;
  undefined1 auStack_1c [12];
  
  puVar1 = auStack_1c + 0x18;
  iVar5 = *(int *)(param_3 + 0x34) - *(int *)(param_3 + 0xc);
  iVar6 = iVar5 + 1;
  if (iVar6 != 0 && -2 < iVar5) {
    if (DAT_10054000 == 0) {
      uVar4 = DAT_100562ec;
    }
    else {
      uVar4 = DAT_100580c4 >> 3;
    }
    iVar12 = param_4 * uVar4 + DAT_10029564;
    iVar2 = iVar12;
    if (iVar5 != 0) {
      puVar1 = (undefined1 *)((*(int *)(param_3 + 0x38) - *(int *)(param_3 + 0x10)) / iVar5);
      iVar2 = (*(int *)(param_3 + 0x3c) - *(int *)(param_3 + 0x14)) / iVar5;
    }
    if ((_DAT_10054140 & 0x40000) == 0) {
      iVar2 = iVar2 + (uint)(iVar2 < 0);
      pbVar11 = (byte *)((*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c + DAT_10052ff4 +
                        (*(int *)(param_3 + 0x10) >> 0x10));
      uVar10 = CONCAT22((short)*(undefined4 *)(param_3 + 0x10),
                        (ushort)*(undefined4 *)(param_3 + 0x14) >> 1);
      iVar5 = (iVar2 >> 0x10) * DAT_1005400c;
      uVar4 = CONCAT22((short)puVar1,(ushort)iVar2 >> 1);
      piVar7 = (int *)(*(int *)(param_3 + 0xc) * 4 + DAT_10029524);
      while( true ) {
        if (*pbVar11 != 0) {
          *(short *)(iVar12 + *piVar7 * 2) = (short)(&DAT_100563c0)[*pbVar11];
        }
        iVar6 = iVar6 + -1;
        if (iVar6 == 0) break;
        piVar7 = piVar7 + 1;
        bVar13 = CARRY4(uVar10,uVar4);
        uVar10 = uVar10 + uVar4;
        pbVar11 = pbVar11 + (uint)bVar13 + iVar5 + ((int)puVar1 >> 0x10);
        if ((uVar10 & 0x8000) != 0) {
          pbVar11 = pbVar11 + DAT_1005400c;
          uVar10 = uVar10 & 0xffff7fff;
        }
      }
    }
    else {
      puVar9 = *(undefined1 **)(param_3 + 0x10);
      uVar10 = (*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c;
      DAT_1002948c = (undefined1 *)(DAT_1005400c << 0x10);
      DAT_100294ec = DAT_10056374 * DAT_1005400c;
      uVar4 = CONCAT22((short)*(undefined4 *)(param_3 + 0x14),(short)iVar6);
      iVar5 = (iVar2 >> 0x10) * DAT_1005400c;
      _DAT_100294c0 = puVar1;
      piVar7 = (int *)(*(int *)(param_3 + 0xc) * 4 + DAT_10029524);
      do {
        while (DAT_1002948c <= puVar9) {
          if ((int)puVar9 < (int)DAT_1002948c) {
            puVar9 = puVar9 + (int)DAT_1002948c;
          }
          else {
            puVar9 = puVar9 + -(int)DAT_1002948c;
          }
        }
        while (DAT_100294ec <= uVar10) {
          if ((int)uVar10 < (int)DAT_100294ec) {
            uVar10 = uVar10 + DAT_100294ec;
          }
          else {
            uVar10 = uVar10 - DAT_100294ec;
          }
        }
        uVar3 = (uint)puVar9 >> 0x10;
        puVar9 = puVar9 + (int)_DAT_100294c0;
        uVar3 = (uint)*(byte *)(uVar3 + uVar10 + DAT_10052ff4);
        if (uVar3 != 0) {
          *(short *)(iVar12 + *piVar7 * 2) = (short)(&DAT_100563c0)[uVar3];
        }
        iVar6 = uVar4 + iVar2 * 0x10000;
        if (CARRY4(uVar4,iVar2 * 0x10000)) {
          uVar10 = uVar10 + DAT_1005400c;
        }
        uVar10 = uVar10 + iVar5;
        sVar8 = (short)iVar6 + -1;
        uVar4 = CONCAT22((short)((uint)iVar6 >> 0x10),sVar8);
        piVar7 = piVar7 + 1;
      } while (sVar8 != 0);
    }
  }
  return CONCAT44(param_2,in_EAX);
}

/* 10012f40  FUN_10012f40  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10012f40(int param_1,int *param_2)

{
  int *piVar1;
  int *piVar2;
  int *piVar3;
  byte bVar4;
  uint uVar5;
  int *piVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  uint uVar14;
  int *piVar15;
  int iVar16;
  byte *pbVar17;
  uint local_2c;
  uint local_28;
  uint local_24;
  int local_20;
  int local_14;
  
  iVar10 = DAT_1005400c;
  piVar15 = (int *)(param_1 + 0xc);
  iVar8 = *(int *)(param_1 + 0x34) - *piVar15;
  local_14 = iVar8 + 1;
  if (0 < local_14) {
    uVar14 = *(uint *)(param_1 + 0x10);
    uVar5 = *(uint *)(param_1 + 0x14);
    piVar1 = (int *)(param_1 + 0x38);
    piVar2 = (int *)(param_1 + 0x3c);
    piVar3 = (int *)(param_1 + 0x18);
    piVar6 = param_2;
    if (DAT_10054000 == 0) {
      piVar6 = (int *)((int)param_2 * (int)DAT_100273c0);
    }
    param_1 = DAT_1002956c + (int)piVar6 * 2;
    iVar16 = *piVar15 * 4;
    piVar15 = (int *)(DAT_10029528 + iVar16);
    iVar11 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar11 = DAT_100580c4 >> 3;
    }
    local_20 = iVar11 * (int)param_2 + DAT_10029564;
    local_28 = *piVar1 - uVar14;
    param_2 = (int *)(DAT_10029524 + iVar16);
    uVar9 = *piVar2 - uVar5;
    if (2 < local_14) {
      local_28 = (int)local_28 / iVar8;
      uVar9 = (int)uVar9 / iVar8;
    }
    iVar8 = *piVar3 >> 0xc;
    if ((_DAT_10054140 & 0x40000) != 0) {
      local_2c = uVar5 & 0xffff;
      iVar11 = DAT_1005400c * 0x10000;
      iVar12 = DAT_10056374 * DAT_1005400c;
      iVar13 = ((int)uVar9 >> 0x10) * DAT_1005400c;
      iVar16 = ((int)uVar5 >> 0x10) * DAT_1005400c;
      do {
        for (; (int)uVar14 < 0; uVar14 = uVar14 + iVar11) {
        }
        for (; iVar11 <= (int)uVar14; uVar14 = uVar14 + iVar10 * -0x10000) {
        }
        for (; iVar16 < 0; iVar16 = iVar16 + iVar12) {
        }
        for (; iVar12 <= iVar16; iVar16 = iVar16 - iVar12) {
        }
        iVar7 = (int)uVar14 >> 0x10;
        uVar14 = uVar14 + local_28;
        if (((int)(uint)*(ushort *)(param_1 + *piVar15 * 2) <= iVar8) &&
           (bVar4 = *(byte *)(iVar7 + iVar16 + DAT_10052ff4), local_24 = (uint)bVar4, bVar4 != 0)) {
          *(short *)(local_20 + *param_2 * 2) = (short)(&DAT_100563c0)[local_24];
          *(short *)(param_1 + *piVar15 * 2) = (short)iVar8;
        }
        local_2c = local_2c + (uVar9 & 0xffff);
        piVar15 = piVar15 + 1;
        param_2 = param_2 + 1;
        if ((local_2c & 0x10000) != 0) {
          iVar16 = iVar16 + DAT_1005400c;
          local_2c = local_2c & 0xffff;
        }
        iVar16 = iVar16 + iVar13;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
      return;
    }
    pbVar17 = (byte *)(((int)uVar14 >> 0x10) + DAT_10052ff4 + ((int)uVar5 >> 0x10) * DAT_1005400c);
    iVar10 = uVar9 + ((int)uVar9 < 0);
    uVar14 = (uVar14 & 0xfffe) << 0xf | (int)uVar5 >> 1 & 0x7fffU;
    iVar16 = (iVar10 >> 0x10) * DAT_1005400c;
    do {
      if (((int)(uint)*(ushort *)(param_1 + *piVar15 * 2) <= iVar8) &&
         (local_24 = (uint)*pbVar17, *pbVar17 != 0)) {
        *(short *)(local_20 + *param_2 * 2) = (short)(&DAT_100563c0)[local_24];
        *(short *)(param_1 + *piVar15 * 2) = (short)iVar8;
      }
      piVar15 = piVar15 + 1;
      param_2 = param_2 + 1;
      uVar14 = (uVar14 & 0x7fff7fff) + ((local_28 & 0xfffe) << 0xf | iVar10 >> 1 & 0x7fffU);
      pbVar17 = pbVar17 + (uint)((int)uVar14 < 0) + iVar16 + ((int)local_28 >> 0x10);
      if ((uVar14 & 0x8000) != 0) {
        pbVar17 = pbVar17 + DAT_1005400c;
      }
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  return;
}

/* 10013280  FUN_10013280  (code operand) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_10013280(undefined4 param_1,int param_2,int param_3,int param_4)

{
  ushort uVar1;
  undefined4 in_EAX;
  int iVar2;
  undefined1 *puVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  short sVar9;
  undefined1 *puVar10;
  uint uVar11;
  undefined1 *puVar12;
  bool bVar13;
  int iStack_40;
  int iStack_3c;
  undefined1 auStack_38 [24];
  
  puVar3 = auStack_38 + 0x34;
  iVar6 = *(int *)(param_3 + 0x34) - *(int *)(param_3 + 0xc);
  iVar7 = iVar6 + 1;
  iVar2 = param_2;
  if (iVar7 != 0 && -2 < iVar6) {
    if (DAT_10054000 == 0) {
      uVar8 = DAT_100562ec;
    }
    else {
      uVar8 = DAT_100580c4 >> 3;
    }
    iStack_40 = param_4 * uVar8 + DAT_10029564;
    iVar2 = *(int *)(param_3 + 0x1c) - *(int *)(param_3 + 0x44);
    DAT_100294bc = 0;
    if (iVar2 != 0) {
      DAT_100294bc = iVar2 / iVar7;
    }
    DAT_1002938c = *(int *)(param_3 + 0x44) + DAT_100294bc;
    iVar2 = *(int *)(param_3 + 0x20) - *(int *)(param_3 + 0x48);
    DAT_10029424 = 0;
    if (iVar2 != 0) {
      DAT_10029424 = iVar2 / iVar7;
    }
    DAT_100293c0 = *(int *)(param_3 + 0x48) + DAT_10029424;
    iVar2 = *(int *)(param_3 + 0x24) - *(int *)(param_3 + 0x4c);
    DAT_1002950c = 0;
    if (iVar2 != 0) {
      DAT_1002950c = iVar2 / iVar7;
    }
    DAT_100294a4 = *(int *)(param_3 + 0x4c) + DAT_1002950c;
    iVar2 = *(int *)(param_3 + 0x28) - *(int *)(param_3 + 0x50);
    DAT_1002944c = 0;
    if (iVar2 != 0) {
      DAT_1002944c = iVar2 / iVar7;
    }
    DAT_1002936c = *(int *)(param_3 + 0x50) + DAT_1002944c;
    iVar4 = DAT_1002936c;
    if (iVar6 != 0) {
      puVar3 = (undefined1 *)((*(int *)(param_3 + 0x38) - *(int *)(param_3 + 0x10)) / iVar6);
      iVar4 = (*(int *)(param_3 + 0x3c) - *(int *)(param_3 + 0x14)) / iVar6;
    }
    iStack_3c = iVar7;
    if ((_DAT_10054140 & 0x40000) == 0) {
      iVar4 = iVar4 + (uint)(iVar4 < 0);
      puVar12 = (undefined1 *)
                ((*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c + DAT_10052ff4 +
                (*(int *)(param_3 + 0x10) >> 0x10));
      uVar11 = CONCAT22((short)*(undefined4 *)(param_3 + 0x10),
                        (ushort)*(undefined4 *)(param_3 + 0x14) >> 1);
      iVar6 = (iVar4 >> 0x10) * DAT_1005400c;
      uVar8 = CONCAT22((short)puVar3,(ushort)iVar4 >> 1);
      iVar2 = *(int *)(param_3 + 0xc) * 4 + DAT_10029524;
      puVar10 = DAT_1002953c;
      while( true ) {
        *puVar10 = *puVar12;
        puVar10 = puVar10 + 1;
        iVar7 = iVar7 + -1;
        if (iVar7 == 0) break;
        bVar13 = CARRY4(uVar11,uVar8);
        uVar11 = uVar11 + uVar8;
        puVar12 = puVar12 + (uint)bVar13 + iVar6 + ((int)puVar3 >> 0x10);
        if ((uVar11 & 0x8000) != 0) {
          puVar12 = puVar12 + DAT_1005400c;
          uVar11 = uVar11 & 0xffff7fff;
        }
      }
    }
    else {
      puVar10 = *(undefined1 **)(param_3 + 0x10);
      uVar11 = (*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c;
      DAT_1002934c = (undefined1 *)(DAT_1005400c << 0x10);
      DAT_10029514 = DAT_10056374 * DAT_1005400c;
      uVar8 = CONCAT22((short)*(undefined4 *)(param_3 + 0x14),(short)iVar7);
      iVar7 = (iVar4 >> 0x10) * DAT_1005400c;
      iVar2 = *(int *)(param_3 + 0xc) * 4 + DAT_10029524;
      _DAT_1002945c = puVar3;
      puVar3 = DAT_1002953c;
      do {
        while (DAT_1002934c <= puVar10) {
          if ((int)puVar10 < (int)DAT_1002934c) {
            puVar10 = puVar10 + (int)DAT_1002934c;
          }
          else {
            puVar10 = puVar10 + -(int)DAT_1002934c;
          }
        }
        while (DAT_10029514 <= uVar11) {
          if ((int)uVar11 < (int)DAT_10029514) {
            uVar11 = uVar11 + DAT_10029514;
          }
          else {
            uVar11 = uVar11 - DAT_10029514;
          }
        }
        uVar5 = (uint)puVar10 >> 0x10;
        puVar10 = puVar10 + (int)_DAT_1002945c;
        *puVar3 = *(undefined1 *)(uVar5 + uVar11 + DAT_10052ff4);
        puVar3 = puVar3 + 1;
        iVar6 = uVar8 + iVar4 * 0x10000;
        if (CARRY4(uVar8,iVar4 * 0x10000)) {
          uVar11 = uVar11 + DAT_1005400c;
        }
        uVar11 = uVar11 + iVar7;
        sVar9 = (short)iVar6 + -1;
        uVar8 = CONCAT22((short)((uint)iVar6 >> 0x10),sVar9);
      } while (sVar9 != 0);
    }
  }
  puVar3 = DAT_1002953c;
  do {
    uVar8 = (uint)(byte)puVar3[iStack_3c + -1];
    if (uVar8 != 0) {
      uVar11 = (uint)(byte)(&DAT_10057580)[uVar8 * 4] * DAT_1002938c;
      uVar5 = (uint)(byte)(&DAT_10057581)[uVar8 * 4] * DAT_100293c0;
      uVar8 = (uint)(byte)(&DAT_10057582)[uVar8 * 4] * DAT_100294a4;
      uVar1 = (ushort)(uVar8 >> 0x10);
      if (DAT_1002954c == 0) {
        if (DAT_10029550 == 0) {
          if (DAT_1002936c == 0) {
            uVar11 = uVar11 >> ((byte)DAT_10054010 + 0x10 & 0x1f);
            uVar5 = uVar5 >> ((byte)DAT_10054018 + 0x10 & 0x1f);
            uVar8 = uVar8 >> ((byte)DAT_10052fc8 + 0x10 & 0x1f);
          }
          else {
            uVar11 = (int)((uVar11 >> 0x10) +
                          ((int)((DAT_100568ec - (uVar11 >> 0x10)) * DAT_1002936c) >> 0x10)) >>
                     ((byte)DAT_10054010 & 0x1f);
            uVar5 = (int)((uVar5 >> 0x10) +
                         ((int)((DAT_100568e4 - (uVar5 >> 0x10)) * DAT_1002936c) >> 0x10)) >>
                    ((byte)DAT_10054018 & 0x1f);
            uVar8 = (int)((uVar8 >> 0x10) +
                         ((int)((DAT_100568e0 - (uVar8 >> 0x10)) * DAT_1002936c) >> 0x10)) >>
                    ((byte)DAT_10052fc8 & 0x1f);
          }
          uVar1 = (ushort)(uVar11 << ((byte)DAT_10056398 & 0x1f)) |
                  (ushort)(uVar5 << ((byte)DAT_100563a0 & 0x1f)) |
                  (ushort)(uVar8 >> ((byte)DAT_100542cc & 0x1f));
        }
        else {
          if (DAT_1002936c == 0) {
            uVar11 = uVar11 >> 0x13;
            uVar5 = uVar5 >> 0x12;
            uVar1 = uVar1 >> 3;
          }
          else {
            uVar11 = (int)((uVar11 >> 0x10) +
                          ((int)((DAT_100568ec - (uVar11 >> 0x10)) * DAT_1002936c) >> 0x10)) >> 3;
            uVar5 = (int)((uVar5 >> 0x10) +
                         ((int)((DAT_100568e4 - (uVar5 >> 0x10)) * DAT_1002936c) >> 0x10)) >> 2;
            uVar1 = (ushort)((int)((uVar8 >> 0x10) +
                                  ((int)((DAT_100568e0 - (uVar8 >> 0x10)) * DAT_1002936c) >> 0x10))
                            >> 3);
          }
          uVar1 = (ushort)(uVar11 << 0xb) | uVar1 | (ushort)(uVar5 << 5);
        }
      }
      else {
        if (DAT_1002936c == 0) {
          uVar11 = uVar11 >> 0x13;
          uVar5 = uVar5 >> 0x13;
          uVar1 = uVar1 >> 3;
        }
        else {
          uVar11 = (int)((uVar11 >> 0x10) +
                        ((int)((DAT_100568ec - (uVar11 >> 0x10)) * DAT_1002936c) >> 0x10)) >> 3;
          uVar5 = (int)((uVar5 >> 0x10) +
                       ((int)((DAT_100568e4 - (uVar5 >> 0x10)) * DAT_1002936c) >> 0x10)) >> 3;
          uVar1 = (ushort)((int)((uVar8 >> 0x10) +
                                ((int)((DAT_100568e0 - (uVar8 >> 0x10)) * DAT_1002936c) >> 0x10)) >>
                          3);
        }
        uVar1 = (ushort)(uVar11 << 10) | uVar1 | (ushort)(uVar5 << 5);
      }
      *(ushort *)(iStack_40 + *(int *)(iVar2 + -4 + iStack_3c * 4) * 2) = uVar1;
    }
    DAT_1002938c = DAT_1002938c + DAT_100294bc;
    DAT_100293c0 = DAT_100293c0 + DAT_10029424;
    DAT_100294a4 = DAT_100294a4 + DAT_1002950c;
    DAT_1002936c = DAT_1002936c + DAT_1002944c;
    iStack_3c = iStack_3c + -1;
  } while (iStack_3c != 0);
  return CONCAT44(param_2,in_EAX);
}

/* 100136d0  FUN_100136d0  (code operand) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_100136d0(undefined4 param_1,int param_2,int param_3,int param_4)

{
  ushort uVar1;
  undefined4 in_EAX;
  int iVar2;
  undefined1 *puVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  short sVar9;
  undefined1 *puVar10;
  uint uVar11;
  undefined1 *puVar12;
  bool bVar13;
  int iStack_40;
  int iStack_3c;
  undefined1 auStack_38 [24];
  
  puVar3 = auStack_38 + 0x34;
  iVar6 = *(int *)(param_3 + 0x34) - *(int *)(param_3 + 0xc);
  iVar7 = iVar6 + 1;
  iVar2 = param_2;
  if (iVar7 != 0 && -2 < iVar6) {
    if (DAT_10054000 == 0) {
      uVar8 = DAT_100562ec;
    }
    else {
      uVar8 = DAT_100580c4 >> 3;
    }
    iStack_40 = param_4 * uVar8 + DAT_10029564;
    iVar2 = *(int *)(param_3 + 0x1c) - *(int *)(param_3 + 0x44);
    DAT_1002943c = 0;
    if (iVar2 != 0) {
      DAT_1002943c = iVar2 / iVar7;
    }
    DAT_100293c4 = *(int *)(param_3 + 0x44) + DAT_1002943c;
    iVar2 = *(int *)(param_3 + 0x20) - *(int *)(param_3 + 0x48);
    DAT_10029420 = 0;
    if (iVar2 != 0) {
      DAT_10029420 = iVar2 / iVar7;
    }
    DAT_100293ec = *(int *)(param_3 + 0x48) + DAT_10029420;
    iVar2 = *(int *)(param_3 + 0x24) - *(int *)(param_3 + 0x4c);
    DAT_10029410 = 0;
    if (iVar2 != 0) {
      DAT_10029410 = iVar2 / iVar7;
    }
    DAT_10029368 = *(int *)(param_3 + 0x4c) + DAT_10029410;
    iVar2 = *(int *)(param_3 + 0x28) - *(int *)(param_3 + 0x50);
    DAT_100293f0 = 0;
    if (iVar2 != 0) {
      DAT_100293f0 = iVar2 / iVar7;
    }
    DAT_10029518 = *(int *)(param_3 + 0x50) + DAT_100293f0;
    iVar4 = DAT_10029518;
    if (iVar6 != 0) {
      puVar3 = (undefined1 *)((*(int *)(param_3 + 0x38) - *(int *)(param_3 + 0x10)) / iVar6);
      iVar4 = (*(int *)(param_3 + 0x3c) - *(int *)(param_3 + 0x14)) / iVar6;
    }
    iStack_3c = iVar7;
    if ((_DAT_10054140 & 0x40000) == 0) {
      iVar4 = iVar4 + (uint)(iVar4 < 0);
      puVar12 = (undefined1 *)
                ((*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c + DAT_10052ff4 +
                (*(int *)(param_3 + 0x10) >> 0x10));
      uVar11 = CONCAT22((short)*(undefined4 *)(param_3 + 0x10),
                        (ushort)*(undefined4 *)(param_3 + 0x14) >> 1);
      iVar6 = (iVar4 >> 0x10) * DAT_1005400c;
      uVar8 = CONCAT22((short)puVar3,(ushort)iVar4 >> 1);
      iVar2 = *(int *)(param_3 + 0xc) * 4 + DAT_10029524;
      puVar10 = DAT_1002953c;
      while( true ) {
        *puVar10 = *puVar12;
        puVar10 = puVar10 + 1;
        iVar7 = iVar7 + -1;
        if (iVar7 == 0) break;
        bVar13 = CARRY4(uVar11,uVar8);
        uVar11 = uVar11 + uVar8;
        puVar12 = puVar12 + (uint)bVar13 + iVar6 + ((int)puVar3 >> 0x10);
        if ((uVar11 & 0x8000) != 0) {
          puVar12 = puVar12 + DAT_1005400c;
          uVar11 = uVar11 & 0xffff7fff;
        }
      }
    }
    else {
      puVar10 = *(undefined1 **)(param_3 + 0x10);
      uVar11 = (*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c;
      DAT_10029448 = (undefined1 *)(DAT_1005400c << 0x10);
      DAT_1002946c = DAT_10056374 * DAT_1005400c;
      uVar8 = CONCAT22((short)*(undefined4 *)(param_3 + 0x14),(short)iVar7);
      iVar7 = (iVar4 >> 0x10) * DAT_1005400c;
      iVar2 = *(int *)(param_3 + 0xc) * 4 + DAT_10029524;
      _DAT_10029428 = puVar3;
      puVar3 = DAT_1002953c;
      do {
        while (DAT_10029448 <= puVar10) {
          if ((int)puVar10 < (int)DAT_10029448) {
            puVar10 = puVar10 + (int)DAT_10029448;
          }
          else {
            puVar10 = puVar10 + -(int)DAT_10029448;
          }
        }
        while (DAT_1002946c <= uVar11) {
          if ((int)uVar11 < (int)DAT_1002946c) {
            uVar11 = uVar11 + DAT_1002946c;
          }
          else {
            uVar11 = uVar11 - DAT_1002946c;
          }
        }
        uVar5 = (uint)puVar10 >> 0x10;
        puVar10 = puVar10 + (int)_DAT_10029428;
        *puVar3 = *(undefined1 *)(uVar5 + uVar11 + DAT_10052ff4);
        puVar3 = puVar3 + 1;
        iVar6 = uVar8 + iVar4 * 0x10000;
        if (CARRY4(uVar8,iVar4 * 0x10000)) {
          uVar11 = uVar11 + DAT_1005400c;
        }
        uVar11 = uVar11 + iVar7;
        sVar9 = (short)iVar6 + -1;
        uVar8 = CONCAT22((short)((uint)iVar6 >> 0x10),sVar9);
      } while (sVar9 != 0);
    }
  }
  iVar7 = param_4 * 2;
  if (DAT_10054000 == 0) {
    iVar7 = iVar7 * (uint)DAT_100273c0;
  }
  iVar7 = iVar7 + DAT_1002956c;
  DAT_10029498 = *(uint *)(param_3 + 0x18) >> 0xc;
  DAT_10029430 = *(int *)(param_3 + 0xc) * 4 + DAT_10029528;
  do {
    uVar8 = (uint)(byte)DAT_1002953c[iStack_3c + -1];
    if (uVar8 != 0) {
      iVar6 = *(int *)(DAT_10029430 + -4 + iStack_3c * 4);
      if (*(ushort *)(iVar7 + iVar6 * 2) <= (ushort)DAT_10029498) {
        *(ushort *)(iVar7 + iVar6 * 2) = (ushort)DAT_10029498;
        uVar11 = (uint)(byte)(&DAT_10057580)[uVar8 * 4] * DAT_100293c4;
        uVar5 = (uint)(byte)(&DAT_10057581)[uVar8 * 4] * DAT_100293ec;
        uVar8 = (uint)(byte)(&DAT_10057582)[uVar8 * 4] * DAT_10029368;
        uVar1 = (ushort)(uVar8 >> 0x10);
        if (DAT_1002954c == 0) {
          if (DAT_10029550 == 0) {
            if (DAT_10029518 == 0) {
              uVar11 = uVar11 >> ((byte)DAT_10054010 + 0x10 & 0x1f);
              uVar5 = uVar5 >> ((byte)DAT_10054018 + 0x10 & 0x1f);
              uVar8 = uVar8 >> ((byte)DAT_10052fc8 + 0x10 & 0x1f);
            }
            else {
              uVar11 = (int)((uVar11 >> 0x10) +
                            ((int)((DAT_100568ec - (uVar11 >> 0x10)) * DAT_10029518) >> 0x10)) >>
                       ((byte)DAT_10054010 & 0x1f);
              uVar5 = (int)((uVar5 >> 0x10) +
                           ((int)((DAT_100568e4 - (uVar5 >> 0x10)) * DAT_10029518) >> 0x10)) >>
                      ((byte)DAT_10054018 & 0x1f);
              uVar8 = (int)((uVar8 >> 0x10) +
                           ((int)((DAT_100568e0 - (uVar8 >> 0x10)) * DAT_10029518) >> 0x10)) >>
                      ((byte)DAT_10052fc8 & 0x1f);
            }
            uVar1 = (ushort)(uVar11 << ((byte)DAT_10056398 & 0x1f)) |
                    (ushort)(uVar5 << ((byte)DAT_100563a0 & 0x1f)) |
                    (ushort)(uVar8 >> ((byte)DAT_100542cc & 0x1f));
          }
          else {
            if (DAT_10029518 == 0) {
              uVar11 = uVar11 >> 0x13;
              uVar5 = uVar5 >> 0x12;
              uVar1 = uVar1 >> 3;
            }
            else {
              uVar11 = (int)((uVar11 >> 0x10) +
                            ((int)((DAT_100568ec - (uVar11 >> 0x10)) * DAT_10029518) >> 0x10)) >> 3;
              uVar5 = (int)((uVar5 >> 0x10) +
                           ((int)((DAT_100568e4 - (uVar5 >> 0x10)) * DAT_10029518) >> 0x10)) >> 2;
              uVar1 = (ushort)((int)((uVar8 >> 0x10) +
                                    ((int)((DAT_100568e0 - (uVar8 >> 0x10)) * DAT_10029518) >> 0x10)
                                    ) >> 3);
            }
            uVar1 = (ushort)(uVar11 << 0xb) | uVar1 | (ushort)(uVar5 << 5);
          }
        }
        else {
          if (DAT_10029518 == 0) {
            uVar11 = uVar11 >> 0x13;
            uVar5 = uVar5 >> 0x13;
            uVar1 = uVar1 >> 3;
          }
          else {
            uVar11 = (int)((uVar11 >> 0x10) +
                          ((int)((DAT_100568ec - (uVar11 >> 0x10)) * DAT_10029518) >> 0x10)) >> 3;
            uVar5 = (int)((uVar5 >> 0x10) +
                         ((int)((DAT_100568e4 - (uVar5 >> 0x10)) * DAT_10029518) >> 0x10)) >> 3;
            uVar1 = (ushort)((int)((uVar8 >> 0x10) +
                                  ((int)((DAT_100568e0 - (uVar8 >> 0x10)) * DAT_10029518) >> 0x10))
                            >> 3);
          }
          uVar1 = (ushort)(uVar11 << 10) | uVar1 | (ushort)(uVar5 << 5);
        }
        *(ushort *)(iStack_40 + *(int *)(iVar2 + -4 + iStack_3c * 4) * 2) = uVar1;
      }
    }
    DAT_100293c4 = DAT_100293c4 + DAT_1002943c;
    DAT_100293ec = DAT_100293ec + DAT_10029420;
    DAT_10029368 = DAT_10029368 + DAT_10029410;
    DAT_10029518 = DAT_10029518 + DAT_100293f0;
    iStack_3c = iStack_3c + -1;
  } while (iStack_3c != 0);
  return CONCAT44(param_2,in_EAX);
}

/* 10013b80  FUN_10013b80  (code operand) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_10013b80(undefined4 param_1,undefined4 param_2,int param_3,int param_4)

{
  undefined4 in_EAX;
  undefined1 *puVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  short sVar8;
  undefined1 *puVar9;
  uint uVar10;
  byte *pbVar11;
  int iVar12;
  bool bVar13;
  undefined1 auStack_1c [12];
  
  puVar1 = auStack_1c + 0x18;
  iVar5 = *(int *)(param_3 + 0x34) - *(int *)(param_3 + 0xc);
  iVar6 = iVar5 + 1;
  if (iVar6 != 0 && -2 < iVar5) {
    if (DAT_10054000 == 0) {
      uVar4 = DAT_100562ec;
    }
    else {
      uVar4 = DAT_100580c4 >> 3;
    }
    iVar12 = param_4 * uVar4 + DAT_10029564;
    iVar2 = iVar12;
    if (iVar5 != 0) {
      puVar1 = (undefined1 *)((*(int *)(param_3 + 0x38) - *(int *)(param_3 + 0x10)) / iVar5);
      iVar2 = (*(int *)(param_3 + 0x3c) - *(int *)(param_3 + 0x14)) / iVar5;
    }
    if ((_DAT_10054140 & 0x40000) == 0) {
      iVar2 = iVar2 + (uint)(iVar2 < 0);
      pbVar11 = (byte *)((*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c + DAT_10052ff4 +
                        (*(int *)(param_3 + 0x10) >> 0x10));
      uVar10 = CONCAT22((short)*(undefined4 *)(param_3 + 0x10),
                        (ushort)*(undefined4 *)(param_3 + 0x14) >> 1);
      iVar5 = (iVar2 >> 0x10) * DAT_1005400c;
      uVar4 = CONCAT22((short)puVar1,(ushort)iVar2 >> 1);
      piVar7 = (int *)(*(int *)(param_3 + 0xc) * 4 + DAT_10029524);
      while( true ) {
        if (*pbVar11 != 0) {
          *(undefined1 *)(iVar12 + *piVar7) = (&DAT_10054160)[*pbVar11];
        }
        iVar6 = iVar6 + -1;
        if (iVar6 == 0) break;
        piVar7 = piVar7 + 1;
        bVar13 = CARRY4(uVar10,uVar4);
        uVar10 = uVar10 + uVar4;
        pbVar11 = pbVar11 + (uint)bVar13 + iVar5 + ((int)puVar1 >> 0x10);
        if ((uVar10 & 0x8000) != 0) {
          pbVar11 = pbVar11 + DAT_1005400c;
          uVar10 = uVar10 & 0xffff7fff;
        }
      }
    }
    else {
      puVar9 = *(undefined1 **)(param_3 + 0x10);
      uVar10 = (*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c;
      DAT_10029504 = (undefined1 *)(DAT_1005400c << 0x10);
      DAT_100294b8 = DAT_10056374 * DAT_1005400c;
      uVar4 = CONCAT22((short)*(undefined4 *)(param_3 + 0x14),(short)iVar6);
      iVar5 = (iVar2 >> 0x10) * DAT_1005400c;
      _DAT_10029354 = puVar1;
      piVar7 = (int *)(*(int *)(param_3 + 0xc) * 4 + DAT_10029524);
      do {
        while (DAT_10029504 <= puVar9) {
          if ((int)puVar9 < (int)DAT_10029504) {
            puVar9 = puVar9 + (int)DAT_10029504;
          }
          else {
            puVar9 = puVar9 + -(int)DAT_10029504;
          }
        }
        while (DAT_100294b8 <= uVar10) {
          if ((int)uVar10 < (int)DAT_100294b8) {
            uVar10 = uVar10 + DAT_100294b8;
          }
          else {
            uVar10 = uVar10 - DAT_100294b8;
          }
        }
        uVar3 = (uint)puVar9 >> 0x10;
        puVar9 = puVar9 + (int)_DAT_10029354;
        uVar3 = (uint)*(byte *)(uVar3 + uVar10 + DAT_10052ff4);
        if (uVar3 != 0) {
          *(undefined1 *)(iVar12 + *piVar7) = (&DAT_10054160)[uVar3];
        }
        iVar6 = uVar4 + iVar2 * 0x10000;
        if (CARRY4(uVar4,iVar2 * 0x10000)) {
          uVar10 = uVar10 + DAT_1005400c;
        }
        uVar10 = uVar10 + iVar5;
        sVar8 = (short)iVar6 + -1;
        uVar4 = CONCAT22((short)((uint)iVar6 >> 0x10),sVar8);
        piVar7 = piVar7 + 1;
      } while (sVar8 != 0);
    }
  }
  return CONCAT44(param_2,in_EAX);
}

/* 10013d50  FUN_10013d50  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10013d50(int param_1,int *param_2)

{
  int *piVar1;
  int *piVar2;
  int *piVar3;
  byte bVar4;
  uint uVar5;
  int *piVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  uint uVar14;
  int *piVar15;
  int iVar16;
  byte *pbVar17;
  uint local_2c;
  uint local_28;
  uint local_24;
  int local_20;
  int local_14;
  
  iVar10 = DAT_1005400c;
  piVar15 = (int *)(param_1 + 0xc);
  iVar8 = *(int *)(param_1 + 0x34) - *piVar15;
  local_14 = iVar8 + 1;
  if (0 < local_14) {
    uVar14 = *(uint *)(param_1 + 0x10);
    uVar5 = *(uint *)(param_1 + 0x14);
    piVar1 = (int *)(param_1 + 0x38);
    piVar2 = (int *)(param_1 + 0x3c);
    piVar3 = (int *)(param_1 + 0x18);
    piVar6 = param_2;
    if (DAT_10054000 == 0) {
      piVar6 = (int *)((int)param_2 * (int)DAT_100273c0);
    }
    param_1 = DAT_1002956c + (int)piVar6 * 2;
    iVar16 = *piVar15 * 4;
    piVar15 = (int *)(DAT_10029528 + iVar16);
    iVar11 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar11 = DAT_100580c4 >> 3;
    }
    local_20 = iVar11 * (int)param_2 + DAT_10029564;
    local_28 = *piVar1 - uVar14;
    param_2 = (int *)(DAT_10029524 + iVar16);
    uVar9 = *piVar2 - uVar5;
    if (2 < local_14) {
      local_28 = (int)local_28 / iVar8;
      uVar9 = (int)uVar9 / iVar8;
    }
    iVar8 = *piVar3 >> 0xc;
    if ((_DAT_10054140 & 0x40000) != 0) {
      local_2c = uVar5 & 0xffff;
      iVar11 = DAT_1005400c * 0x10000;
      iVar12 = DAT_10056374 * DAT_1005400c;
      iVar13 = ((int)uVar9 >> 0x10) * DAT_1005400c;
      iVar16 = ((int)uVar5 >> 0x10) * DAT_1005400c;
      do {
        for (; (int)uVar14 < 0; uVar14 = uVar14 + iVar11) {
        }
        for (; iVar11 <= (int)uVar14; uVar14 = uVar14 + iVar10 * -0x10000) {
        }
        for (; iVar16 < 0; iVar16 = iVar16 + iVar12) {
        }
        for (; iVar12 <= iVar16; iVar16 = iVar16 - iVar12) {
        }
        iVar7 = (int)uVar14 >> 0x10;
        uVar14 = uVar14 + local_28;
        if (((int)(uint)*(ushort *)(param_1 + *piVar15 * 2) <= iVar8) &&
           (bVar4 = *(byte *)(iVar7 + iVar16 + DAT_10052ff4), local_24 = (uint)bVar4, bVar4 != 0)) {
          *(undefined1 *)(*param_2 + local_20) = (&DAT_10054160)[local_24];
          *(short *)(param_1 + *piVar15 * 2) = (short)iVar8;
        }
        local_2c = local_2c + (uVar9 & 0xffff);
        piVar15 = piVar15 + 1;
        param_2 = param_2 + 1;
        if ((local_2c & 0x10000) != 0) {
          iVar16 = iVar16 + DAT_1005400c;
          local_2c = local_2c & 0xffff;
        }
        iVar16 = iVar16 + iVar13;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
      return;
    }
    pbVar17 = (byte *)(((int)uVar14 >> 0x10) + DAT_10052ff4 + ((int)uVar5 >> 0x10) * DAT_1005400c);
    iVar10 = uVar9 + ((int)uVar9 < 0);
    uVar14 = (uVar14 & 0xfffe) << 0xf | (int)uVar5 >> 1 & 0x7fffU;
    iVar16 = (iVar10 >> 0x10) * DAT_1005400c;
    do {
      if (((int)(uint)*(ushort *)(param_1 + *piVar15 * 2) <= iVar8) &&
         (local_24 = (uint)*pbVar17, *pbVar17 != 0)) {
        *(undefined1 *)(*param_2 + local_20) = (&DAT_10054160)[local_24];
        *(short *)(param_1 + *piVar15 * 2) = (short)iVar8;
      }
      piVar15 = piVar15 + 1;
      param_2 = param_2 + 1;
      uVar14 = (uVar14 & 0x7fff7fff) + ((local_28 & 0xfffe) << 0xf | iVar10 >> 1 & 0x7fffU);
      pbVar17 = pbVar17 + (uint)((int)uVar14 < 0) + iVar16 + ((int)local_28 >> 0x10);
      if ((uVar14 & 0x8000) != 0) {
        pbVar17 = pbVar17 + DAT_1005400c;
      }
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  return;
}

/* 10014090  FUN_10014090  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10014090(int param_1,int *param_2)

{
  byte bVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int local_44;
  int local_40;
  uint local_3c;
  byte *local_38;
  uint local_34;
  uint local_30;
  uint local_2c;
  int local_28;
  int local_18;
  
  iVar13 = DAT_1005400c;
  uVar10 = *(uint *)(param_1 + 0xc);
  iVar17 = *(int *)(param_1 + 0x34) - uVar10;
  local_18 = iVar17 + 1;
  if (0 < local_18) {
    iVar7 = *(int *)(param_1 + 0x20);
    local_44 = *(int *)(param_1 + 0x24);
    local_40 = *(int *)(param_1 + 0x1c);
    iVar3 = (*(int *)(param_1 + 0x44) - local_40) / local_18;
    iVar15 = *(int *)(param_1 + 0x28);
    uVar11 = *(uint *)(param_1 + 0x10);
    local_3c = *(uint *)(param_1 + 0x14);
    iVar4 = (*(int *)(param_1 + 0x48) - iVar7) / local_18;
    iVar5 = (*(int *)(param_1 + 0x4c) - local_44) / local_18;
    iVar6 = (*(int *)(param_1 + 0x50) - iVar15) / local_18;
    local_30 = ((uVar10 & 1) + ((uint)param_2 & 1) * 2) * 4;
    iVar8 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar8 = DAT_100580c4 >> 3;
    }
    local_28 = iVar8 * (int)param_2 + DAT_10029564;
    param_2 = (int *)(DAT_10029524 + uVar10 * 4);
    local_34 = *(int *)(param_1 + 0x38) - uVar11;
    uVar10 = *(int *)(param_1 + 0x3c) - local_3c;
    if (2 < local_18) {
      local_34 = (int)local_34 / iVar17;
      uVar10 = (int)uVar10 / iVar17;
    }
    param_1 = iVar7;
    if ((_DAT_10054140 & 0x40000) != 0) {
      iVar7 = DAT_1005400c * 0x10000;
      iVar8 = DAT_10056374 * DAT_1005400c;
      iVar17 = ((int)local_3c >> 0x10) * DAT_1005400c;
      iVar14 = ((int)uVar10 >> 0x10) * DAT_1005400c;
      local_3c = local_3c & 0xffff;
      do {
        for (; uVar2 = uVar11, (int)uVar11 < 0; uVar11 = uVar11 + iVar7) {
        }
        for (; iVar7 <= (int)uVar2; uVar2 = uVar2 + iVar13 * -0x10000) {
        }
        for (; iVar17 < 0; iVar17 = iVar17 + iVar8) {
        }
        for (; iVar8 <= iVar17; iVar17 = iVar17 - iVar8) {
        }
        uVar11 = uVar2 + local_34;
        bVar1 = *(byte *)(((int)uVar2 >> 0x10) + iVar17 + DAT_10052ff4);
        local_2c = (uint)bVar1;
        if (bVar1 != 0) {
          iVar16 = local_2c * 4;
          iVar9 = (int)((uint)(byte)(&DAT_10057580)[iVar16] * local_40) >> 0x10;
          iVar12 = (int)((uint)(byte)(&DAT_10057581)[iVar16] * param_1) >> 0x10;
          iVar16 = (int)((uint)(byte)(&DAT_10057582)[iVar16] * local_44) >> 0x10;
          if (iVar15 != 0) {
            iVar9 = iVar9 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar9) * iVar15) >> 0x10)
            ;
            iVar12 = iVar12 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar12) * iVar15) >>
                              0x10);
            iVar16 = iVar16 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar16) * iVar15) >>
                              0x10);
          }
          iVar18 = *(int *)(&DAT_10027dd8 + iVar12 * 4) + *(int *)(&DAT_100279d8 + iVar16 * 4) + 10
                   + *(int *)(&DAT_100281d8 + iVar9 * 4);
          if ((_DAT_10054140 & 0x2000) != 0) {
            iVar18 = iVar18 + *(int *)(&DAT_10027598 +
                                      (*(uint *)(&DAT_100275d8 + iVar16 * 4) | local_30) * 4) +
                              (*(int *)(&DAT_10027598 +
                                       (*(uint *)(&DAT_100275d8 + iVar12 * 4) | local_30) * 4) +
                              *(int *)(&DAT_10027598 +
                                      (*(uint *)(&DAT_100275d8 + iVar9 * 4) | local_30) * 4) * 6) *
                              6;
            local_30 = local_30 ^ 4;
          }
          *(undefined *)(*param_2 + local_28) = PTR_DAT_100274ec[iVar18];
        }
        param_2 = param_2 + 1;
        local_3c = local_3c + (uVar10 & 0xffff);
        if ((local_3c & 0x10000) != 0) {
          iVar17 = iVar17 + DAT_1005400c;
          local_3c = local_3c & 0xffff;
        }
        iVar17 = iVar17 + iVar14;
        local_40 = local_40 + iVar3;
        param_1 = param_1 + iVar4;
        local_44 = local_44 + iVar5;
        iVar15 = iVar15 + iVar6;
        local_18 = local_18 + -1;
      } while (local_18 != 0);
      return;
    }
    local_38 = (byte *)(((int)uVar11 >> 0x10) +
                       DAT_10052ff4 + ((int)local_3c >> 0x10) * DAT_1005400c);
    iVar13 = uVar10 + ((int)uVar10 < 0);
    uVar10 = (uVar11 & 0xfffe) << 0xf | (int)local_3c >> 1 & 0x7fffU;
    iVar17 = (iVar13 >> 0x10) * DAT_1005400c;
    do {
      local_2c = (uint)*local_38;
      if (*local_38 != 0) {
        iVar14 = local_2c * 4;
        iVar7 = (int)((uint)(byte)(&DAT_10057580)[iVar14] * local_40) >> 0x10;
        iVar8 = (int)((uint)(byte)(&DAT_10057581)[iVar14] * param_1) >> 0x10;
        iVar14 = (int)((uint)(byte)(&DAT_10057582)[iVar14] * local_44) >> 0x10;
        if (iVar15 != 0) {
          iVar7 = iVar7 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar7) * iVar15) >> 0x10);
          iVar8 = iVar8 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar8) * iVar15) >> 0x10);
          iVar14 = iVar14 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar14) * iVar15) >> 0x10
                            );
        }
        iVar9 = *(int *)(&DAT_10027dd8 + iVar8 * 4) + *(int *)(&DAT_100279d8 + iVar14 * 4) + 10 +
                *(int *)(&DAT_100281d8 + iVar7 * 4);
        if ((_DAT_10054140 & 0x2000) != 0) {
          iVar9 = iVar9 + *(int *)(&DAT_10027598 +
                                  (*(uint *)(&DAT_100275d8 + iVar14 * 4) | local_30) * 4) +
                          (*(int *)(&DAT_10027598 +
                                   (*(uint *)(&DAT_100275d8 + iVar8 * 4) | local_30) * 4) +
                          *(int *)(&DAT_10027598 +
                                  (*(uint *)(&DAT_100275d8 + iVar7 * 4) | local_30) * 4) * 6) * 6;
          local_30 = local_30 ^ 4;
        }
        *(undefined *)(*param_2 + local_28) = PTR_DAT_100274ec[iVar9];
      }
      param_2 = param_2 + 1;
      uVar10 = (uVar10 & 0x7fff7fff) + ((local_34 & 0xfffe) << 0xf | iVar13 >> 1 & 0x7fffU);
      local_38 = local_38 + (uint)((int)uVar10 < 0) + iVar17 + ((int)local_34 >> 0x10);
      if ((uVar10 & 0x8000) != 0) {
        local_38 = local_38 + DAT_1005400c;
      }
      local_40 = local_40 + iVar3;
      param_1 = param_1 + iVar4;
      local_44 = local_44 + iVar5;
      iVar15 = iVar15 + iVar6;
      local_18 = local_18 + -1;
    } while (local_18 != 0);
  }
  return;
}

/* 100145e0  FUN_100145e0  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_100145e0(byte *param_1,uint param_2)

{
  byte bVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  uint uVar11;
  uint uVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  byte *pbVar20;
  int iVar21;
  int iVar22;
  int *local_54;
  int local_50;
  int local_4c;
  int *local_48;
  int local_44;
  uint local_38;
  uint local_34;
  uint local_30;
  int local_20;
  
  iVar14 = DAT_1005400c;
  uVar11 = *(uint *)(param_1 + 0xc);
  iVar22 = *(int *)(param_1 + 0x34) - uVar11;
  local_20 = iVar22 + 1;
  if (0 < local_20) {
    local_50 = *(int *)(param_1 + 0x20);
    local_4c = *(int *)(param_1 + 0x24);
    local_44 = *(int *)(param_1 + 0x1c);
    iVar4 = (*(int *)(param_1 + 0x44) - local_44) / local_20;
    pbVar20 = *(byte **)(param_1 + 0x28);
    uVar12 = *(uint *)(param_1 + 0x10);
    uVar2 = *(uint *)(param_1 + 0x14);
    iVar5 = (*(int *)(param_1 + 0x48) - local_50) / local_20;
    iVar6 = (*(int *)(param_1 + 0x4c) - local_4c) / local_20;
    iVar7 = (*(int *)(param_1 + 0x50) - (int)pbVar20) / local_20;
    local_34 = ((uVar11 & 1) + (param_2 & 1) * 2) * 4;
    uVar3 = param_2;
    if (DAT_10054000 == 0) {
      uVar3 = param_2 * (int)DAT_100273c0;
    }
    iVar15 = DAT_1002956c + uVar3 * 2;
    local_54 = (int *)(DAT_10029528 + uVar11 * 4);
    iVar8 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar8 = DAT_100580c4 >> 3;
    }
    iVar8 = iVar8 * param_2 + DAT_10029564;
    local_48 = (int *)(DAT_10029524 + uVar11 * 4);
    local_38 = *(int *)(param_1 + 0x38) - uVar12;
    uVar11 = *(int *)(param_1 + 0x3c) - uVar2;
    if (2 < local_20) {
      local_38 = (int)local_38 / iVar22;
      uVar11 = (int)uVar11 / iVar22;
    }
    iVar22 = *(int *)(param_1 + 0x18) >> 0xc;
    if ((_DAT_10054140 & 0x40000) != 0) {
      iVar18 = DAT_10056374 * DAT_1005400c;
      iVar19 = ((int)uVar2 >> 0x10) * DAT_1005400c;
      param_2 = uVar2 & 0xffff;
      iVar16 = ((int)uVar11 >> 0x10) * DAT_1005400c;
      iVar9 = DAT_1005400c * 0x10000;
      param_1 = pbVar20;
      do {
        for (; uVar2 = uVar12, (int)uVar12 < 0; uVar12 = uVar12 + iVar9) {
        }
        for (; iVar9 <= (int)uVar2; uVar2 = uVar2 + iVar14 * -0x10000) {
        }
        for (; iVar19 < 0; iVar19 = iVar19 + iVar18) {
        }
        for (; iVar18 <= iVar19; iVar19 = iVar19 - iVar18) {
        }
        uVar12 = uVar2 + local_38;
        if (((int)(uint)*(ushort *)(iVar15 + *local_54 * 2) <= iVar22) &&
           (bVar1 = *(byte *)(((int)uVar2 >> 0x10) + iVar19 + DAT_10052ff4), local_30 = (uint)bVar1,
           bVar1 != 0)) {
          iVar21 = local_30 * 4;
          iVar10 = (int)((uint)(byte)(&DAT_10057580)[iVar21] * local_44) >> 0x10;
          iVar13 = (int)((uint)(byte)(&DAT_10057581)[iVar21] * local_50) >> 0x10;
          iVar21 = (int)((uint)(byte)(&DAT_10057582)[iVar21] * local_4c) >> 0x10;
          if (param_1 != (byte *)0x0) {
            iVar10 = iVar10 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar10) * (int)param_1)
                              >> 0x10);
            iVar13 = iVar13 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar13) * (int)param_1)
                              >> 0x10);
            iVar21 = iVar21 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar21) * (int)param_1)
                              >> 0x10);
          }
          iVar17 = *(int *)(&DAT_100281d8 + iVar10 * 4) + *(int *)(&DAT_10027dd8 + iVar13 * 4) + 10
                   + *(int *)(&DAT_100279d8 + iVar21 * 4);
          if ((_DAT_10054140 & 0x2000) != 0) {
            iVar17 = iVar17 + *(int *)(&DAT_10027598 +
                                      (*(uint *)(&DAT_100275d8 + iVar21 * 4) | local_34) * 4) +
                              (*(int *)(&DAT_10027598 +
                                       (*(uint *)(&DAT_100275d8 + iVar13 * 4) | local_34) * 4) +
                              *(int *)(&DAT_10027598 +
                                      (*(uint *)(&DAT_100275d8 + iVar10 * 4) | local_34) * 4) * 6) *
                              6;
            local_34 = local_34 ^ 4;
          }
          *(undefined *)(*local_48 + iVar8) = PTR_DAT_100274ec[iVar17];
          *(short *)(iVar15 + *local_54 * 2) = (short)iVar22;
        }
        local_54 = local_54 + 1;
        local_48 = local_48 + 1;
        param_2 = param_2 + (uVar11 & 0xffff);
        if ((param_2 & 0x10000) != 0) {
          iVar19 = iVar19 + DAT_1005400c;
          param_2 = param_2 & 0xffff;
        }
        iVar19 = iVar19 + iVar16;
        local_44 = local_44 + iVar4;
        local_50 = local_50 + iVar5;
        local_4c = local_4c + iVar6;
        param_1 = param_1 + iVar7;
        local_20 = local_20 + -1;
      } while (local_20 != 0);
      return;
    }
    param_1 = (byte *)(((int)uVar12 >> 0x10) + DAT_10052ff4 + ((int)uVar2 >> 0x10) * DAT_1005400c);
    iVar14 = uVar11 + ((int)uVar11 < 0);
    uVar11 = (uVar12 & 0xfffe) << 0xf | (int)uVar2 >> 1 & 0x7fffU;
    iVar19 = (iVar14 >> 0x10) * DAT_1005400c;
    do {
      if (((int)(uint)*(ushort *)(iVar15 + *local_54 * 2) <= iVar22) &&
         (local_30 = (uint)*param_1, *param_1 != 0)) {
        iVar18 = local_30 * 4;
        iVar9 = (int)((uint)(byte)(&DAT_10057580)[iVar18] * local_44) >> 0x10;
        iVar16 = (int)((uint)(byte)(&DAT_10057581)[iVar18] * local_50) >> 0x10;
        iVar18 = (int)((uint)(byte)(&DAT_10057582)[iVar18] * local_4c) >> 0x10;
        if (pbVar20 != (byte *)0x0) {
          iVar9 = iVar9 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar9) * (int)pbVar20) >>
                          0x10);
          iVar16 = iVar16 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar16) * (int)pbVar20)
                            >> 0x10);
          iVar18 = iVar18 + ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar18) * (int)pbVar20)
                            >> 0x10);
        }
        iVar10 = *(int *)(&DAT_100281d8 + iVar9 * 4) + *(int *)(&DAT_10027dd8 + iVar16 * 4) + 10 +
                 *(int *)(&DAT_100279d8 + iVar18 * 4);
        if ((_DAT_10054140 & 0x2000) != 0) {
          iVar10 = iVar10 + *(int *)(&DAT_10027598 +
                                    (*(uint *)(&DAT_100275d8 + iVar18 * 4) | local_34) * 4) +
                            (*(int *)(&DAT_10027598 +
                                     (*(uint *)(&DAT_100275d8 + iVar16 * 4) | local_34) * 4) +
                            *(int *)(&DAT_10027598 +
                                    (*(uint *)(&DAT_100275d8 + iVar9 * 4) | local_34) * 4) * 6) * 6;
          local_34 = local_34 ^ 4;
        }
        *(undefined *)(*local_48 + iVar8) = PTR_DAT_100274ec[iVar10];
        *(short *)(iVar15 + *local_54 * 2) = (short)iVar22;
      }
      local_54 = local_54 + 1;
      local_48 = local_48 + 1;
      uVar11 = (uVar11 & 0x7fff7fff) + ((local_38 & 0xfffe) << 0xf | iVar14 >> 1 & 0x7fffU);
      param_1 = param_1 + (uint)((int)uVar11 < 0) + iVar19 + ((int)local_38 >> 0x10);
      if ((uVar11 & 0x8000) != 0) {
        param_1 = param_1 + DAT_1005400c;
      }
      local_44 = local_44 + iVar4;
      local_50 = local_50 + iVar5;
      local_4c = local_4c + iVar6;
      pbVar20 = pbVar20 + iVar7;
      local_20 = local_20 + -1;
    } while (local_20 != 0);
  }
  return;
}

/* 10014c10  FUN_10014c10  (code operand) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_10014c10(undefined4 param_1,undefined4 param_2,int param_3,int param_4)

{
  undefined4 uVar1;
  undefined4 in_EAX;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  int *piVar8;
  short sVar9;
  undefined1 *puVar10;
  uint uVar11;
  byte *pbVar12;
  int iVar13;
  bool bVar14;
  undefined1 auStack_1c [12];
  
  puVar2 = auStack_1c + 0x18;
  iVar6 = *(int *)(param_3 + 0x34) - *(int *)(param_3 + 0xc);
  iVar7 = iVar6 + 1;
  if (iVar7 != 0 && -2 < iVar6) {
    if (DAT_10054000 == 0) {
      uVar5 = DAT_100562ec;
    }
    else {
      uVar5 = DAT_100580c4 >> 3;
    }
    iVar13 = param_4 * uVar5 + DAT_10029564;
    iVar3 = iVar13;
    if (iVar6 != 0) {
      puVar2 = (undefined1 *)((*(int *)(param_3 + 0x38) - *(int *)(param_3 + 0x10)) / iVar6);
      iVar3 = (*(int *)(param_3 + 0x3c) - *(int *)(param_3 + 0x14)) / iVar6;
    }
    if ((_DAT_10054140 & 0x40000) == 0) {
      iVar3 = iVar3 + (uint)(iVar3 < 0);
      pbVar12 = (byte *)((*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c + DAT_10052ff4 +
                        (*(int *)(param_3 + 0x10) >> 0x10));
      uVar11 = CONCAT22((short)*(undefined4 *)(param_3 + 0x10),
                        (ushort)*(undefined4 *)(param_3 + 0x14) >> 1);
      iVar6 = (iVar3 >> 0x10) * DAT_1005400c;
      uVar5 = CONCAT22((short)puVar2,(ushort)iVar3 >> 1);
      piVar8 = (int *)(*(int *)(param_3 + 0xc) * 4 + DAT_10029524);
      while( true ) {
        iVar3 = *piVar8;
        if (*pbVar12 != 0) {
          uVar1 = (&DAT_100563c0)[*pbVar12];
          *(short *)(iVar13 + iVar3) = (short)uVar1;
          *(char *)(iVar13 + 2 + iVar3) = (char)((uint)uVar1 >> 0x10);
        }
        iVar7 = iVar7 + -1;
        if (iVar7 == 0) break;
        piVar8 = piVar8 + 1;
        bVar14 = CARRY4(uVar11,uVar5);
        uVar11 = uVar11 + uVar5;
        pbVar12 = pbVar12 + (uint)bVar14 + iVar6 + ((int)puVar2 >> 0x10);
        if ((uVar11 & 0x8000) != 0) {
          pbVar12 = pbVar12 + DAT_1005400c;
          uVar11 = uVar11 & 0xffff7fff;
        }
      }
    }
    else {
      puVar10 = *(undefined1 **)(param_3 + 0x10);
      uVar11 = (*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c;
      DAT_100293b4 = (undefined1 *)(DAT_1005400c << 0x10);
      DAT_10029378 = DAT_10056374 * DAT_1005400c;
      uVar5 = CONCAT22((short)*(undefined4 *)(param_3 + 0x14),(short)iVar7);
      iVar6 = (iVar3 >> 0x10) * DAT_1005400c;
      _DAT_10029458 = puVar2;
      piVar8 = (int *)(*(int *)(param_3 + 0xc) * 4 + DAT_10029524);
      do {
        while (DAT_100293b4 <= puVar10) {
          if ((int)puVar10 < (int)DAT_100293b4) {
            puVar10 = puVar10 + (int)DAT_100293b4;
          }
          else {
            puVar10 = puVar10 + -(int)DAT_100293b4;
          }
        }
        while (DAT_10029378 <= uVar11) {
          if ((int)uVar11 < (int)DAT_10029378) {
            uVar11 = uVar11 + DAT_10029378;
          }
          else {
            uVar11 = uVar11 - DAT_10029378;
          }
        }
        uVar4 = (uint)puVar10 >> 0x10;
        puVar10 = puVar10 + (int)_DAT_10029458;
        uVar4 = (uint)*(byte *)(uVar4 + uVar11 + DAT_10052ff4);
        iVar7 = *piVar8;
        if (uVar4 != 0) {
          uVar1 = (&DAT_100563c0)[uVar4];
          *(short *)(iVar13 + iVar7) = (short)uVar1;
          *(char *)(iVar13 + 2 + iVar7) = (char)((uint)uVar1 >> 0x10);
        }
        iVar7 = uVar5 + iVar3 * 0x10000;
        if (CARRY4(uVar5,iVar3 * 0x10000)) {
          uVar11 = uVar11 + DAT_1005400c;
        }
        uVar11 = uVar11 + iVar6;
        sVar9 = (short)iVar7 + -1;
        uVar5 = CONCAT22((short)((uint)iVar7 >> 0x10),sVar9);
        piVar8 = piVar8 + 1;
      } while (sVar9 != 0);
    }
  }
  return CONCAT44(param_2,in_EAX);
}

/* 10014df0  FUN_10014df0  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10014df0(int param_1,int *param_2)

{
  int *piVar1;
  int *piVar2;
  int *piVar3;
  byte bVar4;
  uint uVar5;
  undefined4 uVar6;
  int iVar7;
  int *piVar8;
  int iVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int *piVar15;
  uint uVar16;
  int iVar17;
  byte *pbVar18;
  uint local_2c;
  uint local_28;
  uint local_24;
  int local_20;
  int local_14;
  int local_10;
  
  iVar11 = DAT_1005400c;
  piVar15 = (int *)(param_1 + 0xc);
  iVar9 = *(int *)(param_1 + 0x34) - *piVar15;
  local_10 = iVar9 + 1;
  if (0 < local_10) {
    uVar16 = *(uint *)(param_1 + 0x10);
    uVar5 = *(uint *)(param_1 + 0x14);
    piVar1 = (int *)(param_1 + 0x38);
    piVar2 = (int *)(param_1 + 0x3c);
    piVar3 = (int *)(param_1 + 0x18);
    piVar8 = param_2;
    if (DAT_10054000 == 0) {
      piVar8 = (int *)((int)param_2 * (int)DAT_100273c0);
    }
    param_1 = DAT_1002956c + (int)piVar8 * 2;
    iVar17 = *piVar15 * 4;
    piVar15 = (int *)(DAT_10029528 + iVar17);
    iVar12 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar12 = DAT_100580c4 >> 3;
    }
    local_20 = iVar12 * (int)param_2 + DAT_10029564;
    local_28 = *piVar1 - uVar16;
    param_2 = (int *)(DAT_10029524 + iVar17);
    uVar10 = *piVar2 - uVar5;
    if (2 < local_10) {
      local_28 = (int)local_28 / iVar9;
      uVar10 = (int)uVar10 / iVar9;
    }
    iVar9 = *piVar3 >> 0xc;
    if ((_DAT_10054140 & 0x40000) != 0) {
      local_2c = uVar5 & 0xffff;
      iVar12 = DAT_1005400c * 0x10000;
      iVar13 = DAT_10056374 * DAT_1005400c;
      iVar14 = ((int)uVar10 >> 0x10) * DAT_1005400c;
      iVar17 = ((int)uVar5 >> 0x10) * DAT_1005400c;
      local_14 = local_10;
      do {
        for (; uVar5 = uVar16, (int)uVar16 < 0; uVar16 = uVar16 + iVar12) {
        }
        for (; iVar12 <= (int)uVar5; uVar5 = uVar5 + iVar11 * -0x10000) {
        }
        for (; iVar17 < 0; iVar17 = iVar17 + iVar13) {
        }
        for (; iVar13 <= iVar17; iVar17 = iVar17 - iVar13) {
        }
        uVar16 = uVar5 + local_28;
        if (((int)(uint)*(ushort *)(param_1 + *piVar15 * 2) <= iVar9) &&
           (bVar4 = *(byte *)(((int)uVar5 >> 0x10) + iVar17 + DAT_10052ff4), local_24 = (uint)bVar4,
           bVar4 != 0)) {
          uVar6 = (&DAT_100563c0)[local_24];
          iVar7 = *param_2;
          *(undefined2 *)(iVar7 + local_20) = (short)uVar6;
          *(char *)((undefined2 *)(iVar7 + local_20) + 1) = (char)((uint)uVar6 >> 0x10);
          *(short *)(param_1 + *piVar15 * 2) = (short)iVar9;
        }
        local_2c = local_2c + (uVar10 & 0xffff);
        piVar15 = piVar15 + 1;
        param_2 = param_2 + 1;
        if ((local_2c & 0x10000) != 0) {
          iVar17 = iVar17 + DAT_1005400c;
          local_2c = local_2c & 0xffff;
        }
        iVar17 = iVar17 + iVar14;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
      return;
    }
    pbVar18 = (byte *)(((int)uVar16 >> 0x10) + DAT_10052ff4 + ((int)uVar5 >> 0x10) * DAT_1005400c);
    iVar11 = uVar10 + ((int)uVar10 < 0);
    iVar17 = (iVar11 >> 0x10) * DAT_1005400c;
    uVar16 = (uVar16 & 0xfffe) << 0xf | (int)uVar5 >> 1 & 0x7fffU;
    do {
      if (((int)(uint)*(ushort *)(param_1 + *piVar15 * 2) <= iVar9) &&
         (local_24 = (uint)*pbVar18, *pbVar18 != 0)) {
        iVar12 = *param_2;
        uVar6 = (&DAT_100563c0)[local_24];
        *(undefined2 *)(iVar12 + local_20) = (short)uVar6;
        *(char *)((undefined2 *)(iVar12 + local_20) + 1) = (char)((uint)uVar6 >> 0x10);
        *(short *)(param_1 + *piVar15 * 2) = (short)iVar9;
      }
      piVar15 = piVar15 + 1;
      param_2 = param_2 + 1;
      uVar16 = (uVar16 & 0x7fff7fff) + ((local_28 & 0xfffe) << 0xf | iVar11 >> 1 & 0x7fffU);
      pbVar18 = pbVar18 + (uint)((int)uVar16 < 0) + iVar17 + ((int)local_28 >> 0x10);
      if ((uVar16 & 0x8000) != 0) {
        pbVar18 = pbVar18 + DAT_1005400c;
      }
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  return;
}

/* 10015140  FUN_10015140  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10015140(int param_1,uint param_2)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  undefined2 *puVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  uint uVar18;
  int local_44;
  int local_40;
  int *local_3c;
  int local_38;
  int local_34;
  uint local_30;
  uint local_2c;
  byte *local_20;
  
  iVar12 = DAT_1005400c;
  iVar15 = *(int *)(param_1 + 0x34) - *(int *)(param_1 + 0xc);
  iVar16 = iVar15 + 1;
  if (0 < iVar16) {
    local_34 = *(int *)(param_1 + 0x1c);
    iVar13 = *(int *)(param_1 + 0x20);
    local_44 = *(int *)(param_1 + 0x24);
    local_40 = *(int *)(param_1 + 0x28);
    iVar2 = (*(int *)(param_1 + 0x44) - local_34) / iVar16;
    uVar18 = *(uint *)(param_1 + 0x10);
    uVar9 = *(uint *)(param_1 + 0x14);
    iVar3 = (*(int *)(param_1 + 0x48) - iVar13) / iVar16;
    iVar4 = (*(int *)(param_1 + 0x4c) - local_44) / iVar16;
    iVar5 = (*(int *)(param_1 + 0x50) - local_40) / iVar16;
    iVar6 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar6 = DAT_100580c4 >> 3;
    }
    local_30 = *(int *)(param_1 + 0x38) - uVar18;
    iVar6 = iVar6 * param_2 + DAT_10029564;
    local_3c = (int *)(DAT_10029524 + *(int *)(param_1 + 0xc) * 4);
    uVar10 = *(int *)(param_1 + 0x3c) - uVar9;
    if (2 < iVar16) {
      local_30 = (int)local_30 / iVar15;
      uVar10 = (int)uVar10 / iVar15;
    }
    param_1 = iVar13;
    if ((_DAT_10054140 & 0x40000) != 0) {
      iVar13 = DAT_10056374 * DAT_1005400c;
      local_38 = ((int)uVar9 >> 0x10) * DAT_1005400c;
      param_2 = uVar9 & 0xffff;
      iVar15 = ((int)uVar10 >> 0x10) * DAT_1005400c;
      iVar17 = DAT_1005400c * 0x10000;
      do {
        for (; (int)uVar18 < 0; uVar18 = uVar18 + iVar17) {
        }
        for (; iVar17 <= (int)uVar18; uVar18 = uVar18 + iVar12 * -0x10000) {
        }
        if (local_38 < 0) {
          do {
            local_38 = local_38 + iVar13;
          } while (local_38 < 0);
        }
        if (iVar13 <= local_38) {
          do {
            local_38 = local_38 - iVar13;
          } while (iVar13 <= local_38);
        }
        iVar7 = (int)uVar18 >> 0x10;
        uVar18 = uVar18 + local_30;
        bVar1 = *(byte *)(iVar7 + local_38 + DAT_10052ff4);
        local_2c = (uint)bVar1;
        if (bVar1 != 0) {
          iVar7 = local_2c * 4;
          if (local_40 == 0) {
            iVar8 = (int)((uint)(byte)(&DAT_10057580)[iVar7] * local_34) >>
                    ((byte)DAT_10054010 + 0x10 & 0x1f);
            iVar14 = (int)((uint)(byte)(&DAT_10057581)[iVar7] * param_1) >>
                     ((byte)DAT_10054018 + 0x10 & 0x1f);
            iVar7 = (int)((uint)(byte)(&DAT_10057582)[iVar7] * local_44) >>
                    ((byte)DAT_10052fc8 + 0x10 & 0x1f);
          }
          else {
            iVar8 = (int)((uint)(byte)(&DAT_10057580)[iVar7] * local_34) >> 0x10;
            iVar8 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar8) * local_40) >> 0x10) +
                    iVar8 >> ((byte)DAT_10054010 & 0x1f);
            iVar14 = (int)((uint)(byte)(&DAT_10057581)[iVar7] * param_1) >> 0x10;
            iVar14 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar14) * local_40) >> 0x10) +
                     iVar14 >> ((byte)DAT_10054018 & 0x1f);
            iVar7 = (int)((uint)(byte)(&DAT_10057582)[iVar7] * local_44) >> 0x10;
            iVar7 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar7) * local_40) >> 0x10) +
                    iVar7 >> ((byte)DAT_10052fc8 & 0x1f);
          }
          uVar9 = iVar8 << ((byte)DAT_10056398 & 0x1f) | iVar14 << ((byte)DAT_100563a0 & 0x1f) |
                  iVar7 << ((byte)DAT_100542cc & 0x1f);
          puVar11 = (undefined2 *)(iVar6 + *local_3c);
          *puVar11 = (short)uVar9;
          *(char *)(puVar11 + 1) = (char)(uVar9 >> 0x10);
        }
        local_3c = local_3c + 1;
        param_2 = param_2 + (uVar10 & 0xffff);
        if ((param_2 & 0x10000) != 0) {
          local_38 = local_38 + DAT_1005400c;
          param_2 = param_2 & 0xffff;
        }
        local_38 = local_38 + iVar15;
        local_34 = local_34 + iVar2;
        param_1 = param_1 + iVar3;
        local_44 = local_44 + iVar4;
        local_40 = local_40 + iVar5;
        iVar16 = iVar16 + -1;
      } while (iVar16 != 0);
      return;
    }
    local_20 = (byte *)(((int)uVar18 >> 0x10) + DAT_10052ff4 + ((int)uVar9 >> 0x10) * DAT_1005400c);
    iVar12 = uVar10 + ((int)uVar10 < 0);
    uVar18 = (uVar18 & 0xfffe) << 0xf | (int)uVar9 >> 1 & 0x7fffU;
    iVar15 = (iVar12 >> 0x10) * DAT_1005400c;
    do {
      local_2c = (uint)*local_20;
      if (*local_20 != 0) {
        iVar13 = local_2c * 4;
        if (local_40 == 0) {
          iVar17 = (int)((uint)(byte)(&DAT_10057580)[iVar13] * local_34) >>
                   ((byte)DAT_10054010 + 0x10 & 0x1f);
          iVar7 = (int)((uint)(byte)(&DAT_10057581)[iVar13] * param_1) >>
                  ((byte)DAT_10054018 + 0x10 & 0x1f);
          iVar13 = (int)((uint)(byte)(&DAT_10057582)[iVar13] * local_44) >>
                   ((byte)DAT_10052fc8 + 0x10 & 0x1f);
        }
        else {
          iVar17 = (int)((uint)(byte)(&DAT_10057580)[iVar13] * local_34) >> 0x10;
          iVar17 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar17) * local_40) >> 0x10) +
                   iVar17 >> ((byte)DAT_10054010 & 0x1f);
          iVar7 = (int)((uint)(byte)(&DAT_10057581)[iVar13] * param_1) >> 0x10;
          iVar7 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar7) * local_40) >> 0x10) + iVar7
                  >> ((byte)DAT_10054018 & 0x1f);
          iVar13 = (int)((uint)(byte)(&DAT_10057582)[iVar13] * local_44) >> 0x10;
          iVar13 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar13) * local_40) >> 0x10) +
                   iVar13 >> ((byte)DAT_10052fc8 & 0x1f);
        }
        uVar9 = iVar17 << ((byte)DAT_10056398 & 0x1f) | iVar7 << ((byte)DAT_100563a0 & 0x1f) |
                iVar13 << ((byte)DAT_100542cc & 0x1f);
        puVar11 = (undefined2 *)(iVar6 + *local_3c);
        *puVar11 = (short)uVar9;
        *(char *)(puVar11 + 1) = (char)(uVar9 >> 0x10);
      }
      local_3c = local_3c + 1;
      uVar18 = (uVar18 & 0x7fff7fff) + ((local_30 & 0xfffe) << 0xf | iVar12 >> 1 & 0x7fffU);
      local_20 = local_20 + (uint)((int)uVar18 < 0) + iVar15 + ((int)local_30 >> 0x10);
      if ((uVar18 & 0x8000) != 0) {
        local_20 = local_20 + DAT_1005400c;
      }
      local_34 = local_34 + iVar2;
      param_1 = param_1 + iVar3;
      local_44 = local_44 + iVar4;
      local_40 = local_40 + iVar5;
      iVar16 = iVar16 + -1;
    } while (iVar16 != 0);
  }
  return;
}

/* 10015680  FUN_10015680  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10015680(int param_1,int param_2)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  uint uVar10;
  int iVar11;
  uint uVar12;
  uint uVar13;
  undefined2 *puVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int local_54;
  uint local_50;
  int *local_4c;
  int *local_48;
  int local_44;
  byte *local_3c;
  uint local_38;
  uint local_34;
  int local_24;
  int local_20;
  
  iVar15 = DAT_1005400c;
  iVar18 = *(int *)(param_1 + 0x34) - *(int *)(param_1 + 0xc);
  local_20 = iVar18 + 1;
  if (0 < local_20) {
    iVar7 = *(int *)(param_1 + 0x20);
    local_54 = *(int *)(param_1 + 0x24);
    local_44 = *(int *)(param_1 + 0x1c);
    iVar2 = (*(int *)(param_1 + 0x44) - local_44) / local_20;
    iVar19 = *(int *)(param_1 + 0x28);
    uVar13 = *(uint *)(param_1 + 0x10);
    local_50 = *(uint *)(param_1 + 0x14);
    iVar3 = (*(int *)(param_1 + 0x48) - iVar7) / local_20;
    iVar4 = (*(int *)(param_1 + 0x4c) - local_54) / local_20;
    iVar5 = (*(int *)(param_1 + 0x50) - iVar19) / local_20;
    iVar11 = param_2;
    if (DAT_10054000 == 0) {
      iVar11 = param_2 * DAT_100273c0;
    }
    iVar16 = DAT_1002956c + iVar11 * 2;
    iVar6 = *(int *)(param_1 + 0xc) * 4;
    local_4c = (int *)(DAT_10029528 + iVar6);
    iVar11 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar11 = DAT_100580c4 >> 3;
    }
    iVar11 = iVar11 * param_2 + DAT_10029564;
    local_48 = (int *)(DAT_10029524 + iVar6);
    local_38 = *(int *)(param_1 + 0x38) - uVar13;
    uVar12 = *(int *)(param_1 + 0x3c) - local_50;
    if (2 < local_20) {
      local_38 = (int)local_38 / iVar18;
      uVar12 = (int)uVar12 / iVar18;
    }
    iVar18 = *(int *)(param_1 + 0x18) >> 0xc;
    param_1 = iVar7;
    if ((_DAT_10054140 & 0x40000) != 0) {
      iVar7 = DAT_1005400c * 0x10000;
      iVar6 = DAT_10056374 * DAT_1005400c;
      param_2 = ((int)local_50 >> 0x10) * DAT_1005400c;
      iVar8 = ((int)uVar12 >> 0x10) * DAT_1005400c;
      local_50 = local_50 & 0xffff;
      local_24 = local_20;
      do {
        for (; uVar10 = uVar13, (int)uVar13 < 0; uVar13 = uVar13 + iVar7) {
        }
        for (; iVar7 <= (int)uVar10; uVar10 = uVar10 + iVar15 * -0x10000) {
        }
        if (param_2 < 0) {
          do {
            param_2 = param_2 + iVar6;
          } while (param_2 < 0);
        }
        if (iVar6 <= param_2) {
          do {
            param_2 = param_2 - iVar6;
          } while (iVar6 <= param_2);
        }
        uVar13 = uVar10 + local_38;
        if (((int)(uint)*(ushort *)(iVar16 + *local_4c * 2) <= iVar18) &&
           (bVar1 = *(byte *)(((int)uVar10 >> 0x10) + param_2 + DAT_10052ff4),
           local_34 = (uint)bVar1, bVar1 != 0)) {
          iVar9 = local_34 * 4;
          if (iVar19 == 0) {
            iVar17 = (int)((uint)(byte)(&DAT_10057580)[iVar9] * local_44) >>
                     ((byte)DAT_10054010 + 0x10 & 0x1f);
            iVar20 = (int)((uint)(byte)(&DAT_10057581)[iVar9] * param_1) >>
                     ((byte)DAT_10054018 + 0x10 & 0x1f);
            iVar9 = (int)((uint)(byte)(&DAT_10057582)[iVar9] * local_54) >>
                    ((byte)DAT_10052fc8 + 0x10 & 0x1f);
          }
          else {
            iVar17 = (int)((uint)(byte)(&DAT_10057580)[iVar9] * local_44) >> 0x10;
            iVar17 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar17) * iVar19) >> 0x10) +
                     iVar17 >> ((byte)DAT_10054010 & 0x1f);
            iVar20 = (int)((uint)(byte)(&DAT_10057581)[iVar9] * param_1) >> 0x10;
            iVar20 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar20) * iVar19) >> 0x10) +
                     iVar20 >> ((byte)DAT_10054018 & 0x1f);
            iVar9 = (int)((uint)(byte)(&DAT_10057582)[iVar9] * local_54) >> 0x10;
            iVar9 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar9) * iVar19) >> 0x10) + iVar9
                    >> ((byte)DAT_10052fc8 & 0x1f);
          }
          uVar10 = iVar9 << ((byte)DAT_100542cc & 0x1f) | iVar17 << ((byte)DAT_10056398 & 0x1f) |
                   iVar20 << ((byte)DAT_100563a0 & 0x1f);
          puVar14 = (undefined2 *)(iVar11 + *local_48);
          *puVar14 = (short)uVar10;
          *(char *)(puVar14 + 1) = (char)(uVar10 >> 0x10);
          *(short *)(iVar16 + *local_4c * 2) = (short)iVar18;
        }
        local_50 = local_50 + (uVar12 & 0xffff);
        local_4c = local_4c + 1;
        local_48 = local_48 + 1;
        if ((local_50 & 0x10000) != 0) {
          param_2 = param_2 + DAT_1005400c;
          local_50 = local_50 & 0xffff;
        }
        param_2 = param_2 + iVar8;
        local_44 = local_44 + iVar2;
        param_1 = param_1 + iVar3;
        local_54 = local_54 + iVar4;
        iVar19 = iVar19 + iVar5;
        local_24 = local_24 + -1;
      } while (local_24 != 0);
      return;
    }
    local_3c = (byte *)(((int)uVar13 >> 0x10) +
                       DAT_10052ff4 + ((int)local_50 >> 0x10) * DAT_1005400c);
    iVar15 = uVar12 + ((int)uVar12 < 0);
    uVar13 = (uVar13 & 0xfffe) << 0xf | (int)local_50 >> 1 & 0x7fffU;
    iVar7 = (iVar15 >> 0x10) * DAT_1005400c;
    do {
      if (((int)(uint)*(ushort *)(iVar16 + *local_4c * 2) <= iVar18) &&
         (local_34 = (uint)*local_3c, *local_3c != 0)) {
        iVar6 = local_34 * 4;
        if (iVar19 == 0) {
          iVar8 = (int)((uint)(byte)(&DAT_10057580)[iVar6] * local_44) >>
                  ((byte)DAT_10054010 + 0x10 & 0x1f);
          iVar9 = (int)((uint)(byte)(&DAT_10057581)[iVar6] * param_1) >>
                  ((byte)DAT_10054018 + 0x10 & 0x1f);
          iVar6 = (int)((uint)(byte)(&DAT_10057582)[iVar6] * local_54) >>
                  ((byte)DAT_10052fc8 + 0x10 & 0x1f);
        }
        else {
          iVar8 = (int)((uint)(byte)(&DAT_10057580)[iVar6] * local_44) >> 0x10;
          iVar8 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar8) * iVar19) >> 0x10) + iVar8
                  >> ((byte)DAT_10054010 & 0x1f);
          iVar9 = (int)((uint)(byte)(&DAT_10057581)[iVar6] * param_1) >> 0x10;
          iVar9 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar9) * iVar19) >> 0x10) + iVar9
                  >> ((byte)DAT_10054018 & 0x1f);
          iVar6 = (int)((uint)(byte)(&DAT_10057582)[iVar6] * local_54) >> 0x10;
          iVar6 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar6) * iVar19) >> 0x10) + iVar6
                  >> ((byte)DAT_10052fc8 & 0x1f);
        }
        uVar12 = iVar6 << ((byte)DAT_100542cc & 0x1f) | iVar8 << ((byte)DAT_10056398 & 0x1f) |
                 iVar9 << ((byte)DAT_100563a0 & 0x1f);
        puVar14 = (undefined2 *)(iVar11 + *local_48);
        *puVar14 = (short)uVar12;
        *(char *)(puVar14 + 1) = (char)(uVar12 >> 0x10);
        *(short *)(iVar16 + *local_4c * 2) = (short)iVar18;
      }
      local_4c = local_4c + 1;
      local_48 = local_48 + 1;
      uVar13 = (uVar13 & 0x7fff7fff) + ((local_38 & 0xfffe) << 0xf | iVar15 >> 1 & 0x7fffU);
      local_3c = local_3c + (uint)((int)uVar13 < 0) + iVar7 + ((int)local_38 >> 0x10);
      if ((uVar13 & 0x8000) != 0) {
        local_3c = local_3c + DAT_1005400c;
      }
      local_44 = local_44 + iVar2;
      param_1 = param_1 + iVar3;
      local_54 = local_54 + iVar4;
      iVar19 = iVar19 + iVar5;
      local_20 = local_20 + -1;
    } while (local_20 != 0);
  }
  return;
}

/* 10015c90  FUN_10015c90  (code operand) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall FUN_10015c90(undefined4 param_1,undefined4 param_2,int param_3,int param_4)

{
  undefined4 in_EAX;
  undefined1 *puVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  short sVar8;
  undefined1 *puVar9;
  uint uVar10;
  byte *pbVar11;
  int iVar12;
  bool bVar13;
  undefined1 auStack_1c [12];
  
  puVar1 = auStack_1c + 0x18;
  iVar5 = *(int *)(param_3 + 0x34) - *(int *)(param_3 + 0xc);
  iVar6 = iVar5 + 1;
  if (iVar6 != 0 && -2 < iVar5) {
    if (DAT_10054000 == 0) {
      uVar4 = DAT_100562ec;
    }
    else {
      uVar4 = DAT_100580c4 >> 3;
    }
    iVar12 = param_4 * uVar4 + DAT_10029564;
    iVar2 = iVar12;
    if (iVar5 != 0) {
      puVar1 = (undefined1 *)((*(int *)(param_3 + 0x38) - *(int *)(param_3 + 0x10)) / iVar5);
      iVar2 = (*(int *)(param_3 + 0x3c) - *(int *)(param_3 + 0x14)) / iVar5;
    }
    if ((_DAT_10054140 & 0x40000) == 0) {
      iVar2 = iVar2 + (uint)(iVar2 < 0);
      pbVar11 = (byte *)((*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c + DAT_10052ff4 +
                        (*(int *)(param_3 + 0x10) >> 0x10));
      uVar10 = CONCAT22((short)*(undefined4 *)(param_3 + 0x10),
                        (ushort)*(undefined4 *)(param_3 + 0x14) >> 1);
      iVar5 = (iVar2 >> 0x10) * DAT_1005400c;
      uVar4 = CONCAT22((short)puVar1,(ushort)iVar2 >> 1);
      piVar7 = (int *)(*(int *)(param_3 + 0xc) * 4 + DAT_10029524);
      while( true ) {
        if (*pbVar11 != 0) {
          *(undefined4 *)(iVar12 + *piVar7 * 4) = (&DAT_100563c0)[*pbVar11];
        }
        iVar6 = iVar6 + -1;
        if (iVar6 == 0) break;
        piVar7 = piVar7 + 1;
        bVar13 = CARRY4(uVar10,uVar4);
        uVar10 = uVar10 + uVar4;
        pbVar11 = pbVar11 + (uint)bVar13 + iVar5 + ((int)puVar1 >> 0x10);
        if ((uVar10 & 0x8000) != 0) {
          pbVar11 = pbVar11 + DAT_1005400c;
          uVar10 = uVar10 & 0xffff7fff;
        }
      }
    }
    else {
      puVar9 = *(undefined1 **)(param_3 + 0x10);
      uVar10 = (*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c;
      DAT_10029350 = (undefined1 *)(DAT_1005400c << 0x10);
      DAT_10029510 = DAT_10056374 * DAT_1005400c;
      uVar4 = CONCAT22((short)*(undefined4 *)(param_3 + 0x14),(short)iVar6);
      iVar5 = (iVar2 >> 0x10) * DAT_1005400c;
      _DAT_10029484 = puVar1;
      piVar7 = (int *)(*(int *)(param_3 + 0xc) * 4 + DAT_10029524);
      do {
        while (DAT_10029350 <= puVar9) {
          if ((int)puVar9 < (int)DAT_10029350) {
            puVar9 = puVar9 + (int)DAT_10029350;
          }
          else {
            puVar9 = puVar9 + -(int)DAT_10029350;
          }
        }
        while (DAT_10029510 <= uVar10) {
          if ((int)uVar10 < (int)DAT_10029510) {
            uVar10 = uVar10 + DAT_10029510;
          }
          else {
            uVar10 = uVar10 - DAT_10029510;
          }
        }
        uVar3 = (uint)puVar9 >> 0x10;
        puVar9 = puVar9 + (int)_DAT_10029484;
        uVar3 = (uint)*(byte *)(uVar3 + uVar10 + DAT_10052ff4);
        if (uVar3 != 0) {
          *(undefined4 *)(iVar12 + *piVar7 * 4) = (&DAT_100563c0)[uVar3];
        }
        iVar6 = uVar4 + iVar2 * 0x10000;
        if (CARRY4(uVar4,iVar2 * 0x10000)) {
          uVar10 = uVar10 + DAT_1005400c;
        }
        uVar10 = uVar10 + iVar5;
        sVar8 = (short)iVar6 + -1;
        uVar4 = CONCAT22((short)((uint)iVar6 >> 0x10),sVar8);
        piVar7 = piVar7 + 1;
      } while (sVar8 != 0);
    }
  }
  return CONCAT44(param_2,in_EAX);
}

/* 10015e60  FUN_10015e60  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10015e60(int *param_1,int *param_2)

{
  int *piVar1;
  int *piVar2;
  int *piVar3;
  int iVar4;
  byte bVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  uint uVar12;
  int iVar13;
  int *piVar14;
  int iVar15;
  byte *pbVar16;
  uint local_28;
  uint local_24;
  int local_20;
  uint local_1c;
  int local_18;
  
  iVar9 = DAT_1005400c;
  iVar10 = param_1[0xd] - param_1[3];
  local_18 = iVar10 + 1;
  if (0 < local_18) {
    uVar12 = param_1[4];
    local_28 = param_1[5];
    piVar1 = param_1 + 0xe;
    piVar2 = param_1 + 0xf;
    piVar3 = param_1 + 6;
    if (DAT_10054000 == 0) {
      piVar14 = (int *)((int)param_2 * (int)DAT_100273c0);
    }
    else {
      piVar14 = param_2;
    }
    iVar4 = DAT_1002956c + (int)piVar14 * 2;
    iVar6 = param_1[3] * 4;
    param_1 = (int *)(DAT_10029528 + iVar6);
    iVar15 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar15 = DAT_100580c4 >> 3;
    }
    local_20 = iVar15 * (int)param_2 + DAT_10029564;
    local_1c = *piVar1 - uVar12;
    param_2 = (int *)(DAT_10029524 + iVar6);
    uVar8 = *piVar2 - local_28;
    if (2 < local_18) {
      local_1c = (int)local_1c / iVar10;
      uVar8 = (int)uVar8 / iVar10;
    }
    iVar10 = *piVar3 >> 0xc;
    if ((_DAT_10054140 & 0x40000) != 0) {
      iVar11 = DAT_10056374 * DAT_1005400c;
      iVar15 = ((int)local_28 >> 0x10) * DAT_1005400c;
      local_28 = local_28 & 0xffff;
      iVar13 = ((int)uVar8 >> 0x10) * DAT_1005400c;
      iVar6 = DAT_1005400c * 0x10000;
      do {
        for (; (int)uVar12 < 0; uVar12 = uVar12 + iVar6) {
        }
        for (; iVar6 <= (int)uVar12; uVar12 = uVar12 + iVar9 * -0x10000) {
        }
        for (; iVar15 < 0; iVar15 = iVar15 + iVar11) {
        }
        for (; iVar11 <= iVar15; iVar15 = iVar15 - iVar11) {
        }
        iVar7 = (int)uVar12 >> 0x10;
        uVar12 = uVar12 + local_1c;
        if (((int)(uint)*(ushort *)(iVar4 + *param_1 * 2) <= iVar10) &&
           (bVar5 = *(byte *)(iVar7 + iVar15 + DAT_10052ff4), local_24 = (uint)bVar5, bVar5 != 0)) {
          *(undefined4 *)(local_20 + *param_2 * 4) = (&DAT_100563c0)[local_24];
          *(short *)(iVar4 + *param_1 * 2) = (short)iVar10;
        }
        param_1 = param_1 + 1;
        param_2 = param_2 + 1;
        local_28 = local_28 + (uVar8 & 0xffff);
        if ((local_28 & 0x10000) != 0) {
          iVar15 = iVar15 + DAT_1005400c;
          local_28 = local_28 & 0xffff;
        }
        iVar15 = iVar15 + iVar13;
        local_18 = local_18 + -1;
      } while (local_18 != 0);
      return;
    }
    pbVar16 = (byte *)(((int)uVar12 >> 0x10) + DAT_10052ff4 + ((int)local_28 >> 0x10) * DAT_1005400c
                      );
    iVar9 = uVar8 + ((int)uVar8 < 0);
    iVar15 = (iVar9 >> 0x10) * DAT_1005400c;
    uVar12 = (uVar12 & 0xfffe) << 0xf | (int)local_28 >> 1 & 0x7fffU;
    do {
      if (((int)(uint)*(ushort *)(iVar4 + *param_1 * 2) <= iVar10) &&
         (local_24 = (uint)*pbVar16, *pbVar16 != 0)) {
        *(undefined4 *)(local_20 + *param_2 * 4) = (&DAT_100563c0)[local_24];
        *(short *)(iVar4 + *param_1 * 2) = (short)iVar10;
      }
      param_1 = param_1 + 1;
      param_2 = param_2 + 1;
      uVar12 = (uVar12 & 0x7fff7fff) + ((local_1c & 0xfffe) << 0xf | iVar9 >> 1 & 0x7fffU);
      pbVar16 = pbVar16 + (uint)((int)uVar12 < 0) + iVar15 + ((int)local_1c >> 0x10);
      if ((uVar12 & 0x8000) != 0) {
        pbVar16 = pbVar16 + DAT_1005400c;
      }
      local_18 = local_18 + -1;
    } while (local_18 != 0);
  }
  return;
}

/* 100161b0  FUN_100161b0  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_100161b0(int param_1,uint param_2)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  uint uVar17;
  uint uVar18;
  int local_44;
  int *local_40;
  int local_3c;
  int local_38;
  uint local_34;
  uint local_30;
  byte *local_24;
  
  iVar8 = DAT_1005400c;
  iVar13 = *(int *)(param_1 + 0x34) - *(int *)(param_1 + 0xc);
  iVar14 = iVar13 + 1;
  if (0 < iVar14) {
    uVar17 = *(uint *)(param_1 + 0x10);
    iVar10 = *(int *)(param_1 + 0x20);
    local_44 = *(int *)(param_1 + 0x24);
    local_38 = *(int *)(param_1 + 0x1c);
    iVar2 = (*(int *)(param_1 + 0x44) - local_38) / iVar14;
    iVar15 = *(int *)(param_1 + 0x28);
    uVar18 = *(uint *)(param_1 + 0x14);
    iVar3 = (*(int *)(param_1 + 0x48) - iVar10) / iVar14;
    iVar4 = (*(int *)(param_1 + 0x4c) - local_44) / iVar14;
    iVar5 = (*(int *)(param_1 + 0x50) - iVar15) / iVar14;
    iVar6 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar6 = DAT_100580c4 >> 3;
    }
    iVar6 = iVar6 * param_2 + DAT_10029564;
    local_40 = (int *)(DAT_10029524 + *(int *)(param_1 + 0xc) * 4);
    local_30 = *(int *)(param_1 + 0x38) - uVar17;
    uVar9 = *(int *)(param_1 + 0x3c) - uVar18;
    if (2 < iVar14) {
      local_30 = (int)local_30 / iVar13;
      uVar9 = (int)uVar9 / iVar13;
    }
    param_1 = iVar10;
    if ((_DAT_10054140 & 0x40000) != 0) {
      iVar10 = DAT_10056374 * DAT_1005400c;
      local_3c = ((int)uVar18 >> 0x10) * DAT_1005400c;
      param_2 = uVar18 & 0xffff;
      iVar13 = ((int)uVar9 >> 0x10) * DAT_1005400c;
      iVar16 = DAT_1005400c * 0x10000;
      do {
        for (; (int)uVar17 < 0; uVar17 = uVar17 + iVar16) {
        }
        for (; iVar16 <= (int)uVar17; uVar17 = uVar17 + iVar8 * -0x10000) {
        }
        if (local_3c < 0) {
          do {
            local_3c = local_3c + iVar10;
          } while (local_3c < 0);
        }
        if (iVar10 <= local_3c) {
          do {
            local_3c = local_3c - iVar10;
          } while (iVar10 <= local_3c);
        }
        iVar7 = (int)uVar17 >> 0x10;
        uVar17 = uVar17 + local_30;
        bVar1 = *(byte *)(iVar7 + local_3c + DAT_10052ff4);
        local_34 = (uint)bVar1;
        if (bVar1 != 0) {
          iVar7 = local_34 * 4;
          if (iVar15 == 0) {
            iVar12 = (int)((uint)(byte)(&DAT_10057580)[iVar7] * local_38) >>
                     ((byte)DAT_10054010 + 0x10 & 0x1f);
            iVar11 = (int)((uint)(byte)(&DAT_10057581)[iVar7] * param_1) >>
                     ((byte)DAT_10054018 + 0x10 & 0x1f);
            iVar7 = (int)((uint)(byte)(&DAT_10057582)[iVar7] * local_44) >>
                    ((byte)DAT_10052fc8 + 0x10 & 0x1f);
          }
          else {
            iVar11 = (int)((uint)(byte)(&DAT_10057580)[iVar7] * local_38) >> 0x10;
            iVar12 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar11) * iVar15) >> 0x10) +
                     iVar11 >> ((byte)DAT_10054010 & 0x1f);
            iVar11 = (int)((uint)(byte)(&DAT_10057581)[iVar7] * param_1) >> 0x10;
            iVar11 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar11) * iVar15) >> 0x10) +
                     iVar11 >> ((byte)DAT_10054018 & 0x1f);
            iVar7 = (int)((uint)(byte)(&DAT_10057582)[iVar7] * local_44) >> 0x10;
            iVar7 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar7) * iVar15) >> 0x10) + iVar7
                    >> ((byte)DAT_10052fc8 & 0x1f);
          }
          *(int *)(iVar6 + *local_40 * 4) =
               iVar11 << ((byte)DAT_100563a0 & 0x1f) | iVar12 << ((byte)DAT_10056398 & 0x1f) |
               iVar7 << ((byte)DAT_100542cc & 0x1f);
        }
        local_40 = local_40 + 1;
        param_2 = param_2 + (uVar9 & 0xffff);
        if ((param_2 & 0x10000) != 0) {
          local_3c = local_3c + DAT_1005400c;
          param_2 = param_2 & 0xffff;
        }
        local_3c = local_3c + iVar13;
        local_38 = local_38 + iVar2;
        param_1 = param_1 + iVar3;
        local_44 = local_44 + iVar4;
        iVar15 = iVar15 + iVar5;
        iVar14 = iVar14 + -1;
      } while (iVar14 != 0);
      return;
    }
    local_24 = (byte *)(((int)uVar17 >> 0x10) + DAT_10052ff4 + ((int)uVar18 >> 0x10) * DAT_1005400c)
    ;
    uVar18 = (int)uVar18 >> 1 & 0x7fffU | (uVar17 & 0xfffe) << 0xf;
    iVar13 = uVar9 + ((int)uVar9 < 0);
    iVar10 = (iVar13 >> 0x10) * DAT_1005400c;
    uVar17 = local_30 & 0xfffe;
    iVar8 = (int)local_30 >> 0x10;
    local_30 = iVar14;
    do {
      local_34 = (uint)*local_24;
      if (*local_24 != 0) {
        iVar14 = local_34 * 4;
        if (iVar15 == 0) {
          iVar7 = (int)((uint)(byte)(&DAT_10057580)[iVar14] * local_38) >>
                  ((byte)DAT_10054010 + 0x10 & 0x1f);
          iVar16 = (int)((uint)(byte)(&DAT_10057581)[iVar14] * param_1) >>
                   ((byte)DAT_10054018 + 0x10 & 0x1f);
          iVar14 = (int)((uint)(byte)(&DAT_10057582)[iVar14] * local_44) >>
                   ((byte)DAT_10052fc8 + 0x10 & 0x1f);
        }
        else {
          iVar16 = (int)((uint)(byte)(&DAT_10057580)[iVar14] * local_38) >> 0x10;
          iVar7 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar16) * iVar15) >> 0x10) + iVar16
                  >> ((byte)DAT_10054010 & 0x1f);
          iVar16 = (int)((uint)(byte)(&DAT_10057581)[iVar14] * param_1) >> 0x10;
          iVar16 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar16) * iVar15) >> 0x10) +
                   iVar16 >> ((byte)DAT_10054018 & 0x1f);
          iVar14 = (int)((uint)(byte)(&DAT_10057582)[iVar14] * local_44) >> 0x10;
          iVar14 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar14) * iVar15) >> 0x10) +
                   iVar14 >> ((byte)DAT_10052fc8 & 0x1f);
        }
        *(int *)(iVar6 + *local_40 * 4) =
             iVar16 << ((byte)DAT_100563a0 & 0x1f) | iVar7 << ((byte)DAT_10056398 & 0x1f) |
             iVar14 << ((byte)DAT_100542cc & 0x1f);
      }
      local_40 = local_40 + 1;
      uVar18 = (uVar18 & 0x7fff7fff) + (iVar13 >> 1 & 0x7fffU | uVar17 << 0xf);
      local_24 = local_24 + (uint)((int)uVar18 < 0) + iVar10 + iVar8;
      if ((uVar18 & 0x8000) != 0) {
        local_24 = local_24 + DAT_1005400c;
      }
      local_38 = local_38 + iVar2;
      param_1 = param_1 + iVar3;
      iVar15 = iVar15 + iVar5;
      local_44 = local_44 + iVar4;
      local_30 = local_30 + -1;
    } while (local_30 != 0);
  }
  return;
}

/* 100166d0  FUN_100166d0  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_100166d0(int param_1,int param_2)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  uint uVar11;
  uint uVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int local_54;
  int *local_50;
  int *local_4c;
  int local_48;
  uint local_40;
  byte *local_3c;
  uint local_38;
  uint local_34;
  int local_24;
  
  iVar13 = DAT_1005400c;
  iVar18 = *(int *)(param_1 + 0x34) - *(int *)(param_1 + 0xc);
  local_24 = iVar18 + 1;
  if (0 < local_24) {
    iVar7 = *(int *)(param_1 + 0x20);
    local_54 = *(int *)(param_1 + 0x24);
    local_48 = *(int *)(param_1 + 0x1c);
    iVar2 = (*(int *)(param_1 + 0x44) - local_48) / local_24;
    iVar16 = *(int *)(param_1 + 0x28);
    uVar12 = *(uint *)(param_1 + 0x10);
    local_40 = *(uint *)(param_1 + 0x14);
    iVar3 = (*(int *)(param_1 + 0x48) - iVar7) / local_24;
    iVar4 = (*(int *)(param_1 + 0x4c) - local_54) / local_24;
    iVar5 = (*(int *)(param_1 + 0x50) - iVar16) / local_24;
    iVar10 = param_2;
    if (DAT_10054000 == 0) {
      iVar10 = param_2 * DAT_100273c0;
    }
    iVar14 = DAT_1002956c + iVar10 * 2;
    iVar6 = *(int *)(param_1 + 0xc) * 4;
    local_50 = (int *)(DAT_10029528 + iVar6);
    iVar10 = DAT_100562ec;
    if (DAT_10054000 != 0) {
      iVar10 = DAT_100580c4 >> 3;
    }
    iVar10 = iVar10 * param_2 + DAT_10029564;
    local_4c = (int *)(DAT_10029524 + iVar6);
    local_38 = *(int *)(param_1 + 0x38) - uVar12;
    uVar11 = *(int *)(param_1 + 0x3c) - local_40;
    if (2 < local_24) {
      local_38 = (int)local_38 / iVar18;
      uVar11 = (int)uVar11 / iVar18;
    }
    iVar18 = *(int *)(param_1 + 0x18) >> 0xc;
    param_1 = iVar7;
    if ((_DAT_10054140 & 0x40000) != 0) {
      iVar7 = DAT_1005400c * 0x10000;
      iVar6 = DAT_10056374 * DAT_1005400c;
      param_2 = ((int)local_40 >> 0x10) * DAT_1005400c;
      iVar8 = ((int)uVar11 >> 0x10) * DAT_1005400c;
      local_40 = local_40 & 0xffff;
      do {
        for (; (int)uVar12 < 0; uVar12 = uVar12 + iVar7) {
        }
        for (; iVar7 <= (int)uVar12; uVar12 = uVar12 + iVar13 * -0x10000) {
        }
        if (param_2 < 0) {
          do {
            param_2 = param_2 + iVar6;
          } while (param_2 < 0);
        }
        if (iVar6 <= param_2) {
          do {
            param_2 = param_2 - iVar6;
          } while (iVar6 <= param_2);
        }
        iVar9 = (int)uVar12 >> 0x10;
        uVar12 = uVar12 + local_38;
        if (((int)(uint)*(ushort *)(iVar14 + *local_50 * 2) <= iVar18) &&
           (bVar1 = *(byte *)(iVar9 + param_2 + DAT_10052ff4), local_34 = (uint)bVar1, bVar1 != 0))
        {
          iVar9 = local_34 * 4;
          if (iVar16 == 0) {
            iVar15 = (int)((uint)(byte)(&DAT_10057580)[iVar9] * local_48) >>
                     ((byte)DAT_10054010 + 0x10 & 0x1f);
            iVar17 = (int)((uint)(byte)(&DAT_10057581)[iVar9] * param_1) >>
                     ((byte)DAT_10054018 + 0x10 & 0x1f);
            iVar9 = (int)((uint)(byte)(&DAT_10057582)[iVar9] * local_54) >>
                    ((byte)DAT_10052fc8 + 0x10 & 0x1f);
          }
          else {
            iVar15 = (int)((uint)(byte)(&DAT_10057580)[iVar9] * local_48) >> 0x10;
            iVar15 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar15) * iVar16) >> 0x10) +
                     iVar15 >> ((byte)DAT_10054010 & 0x1f);
            iVar17 = (int)((uint)(byte)(&DAT_10057581)[iVar9] * param_1) >> 0x10;
            iVar17 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar17) * iVar16) >> 0x10) +
                     iVar17 >> ((byte)DAT_10054018 & 0x1f);
            iVar9 = (int)((uint)(byte)(&DAT_10057582)[iVar9] * local_54) >> 0x10;
            iVar9 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar9) * iVar16) >> 0x10) + iVar9
                    >> ((byte)DAT_10052fc8 & 0x1f);
          }
          *(int *)(iVar10 + *local_4c * 4) =
               iVar9 << ((byte)DAT_100542cc & 0x1f) | iVar17 << ((byte)DAT_100563a0 & 0x1f) |
               iVar15 << ((byte)DAT_10056398 & 0x1f);
          *(short *)(iVar14 + *local_50 * 2) = (short)iVar18;
        }
        local_50 = local_50 + 1;
        local_4c = local_4c + 1;
        local_40 = local_40 + (uVar11 & 0xffff);
        if ((local_40 & 0x10000) != 0) {
          param_2 = param_2 + DAT_1005400c;
          local_40 = local_40 & 0xffff;
        }
        param_2 = param_2 + iVar8;
        param_1 = param_1 + iVar3;
        local_48 = local_48 + iVar2;
        local_54 = local_54 + iVar4;
        iVar16 = iVar16 + iVar5;
        local_24 = local_24 + -1;
      } while (local_24 != 0);
      return;
    }
    local_3c = (byte *)(((int)uVar12 >> 0x10) +
                       DAT_10052ff4 + ((int)local_40 >> 0x10) * DAT_1005400c);
    iVar13 = uVar11 + ((int)uVar11 < 0);
    iVar7 = (iVar13 >> 0x10) * DAT_1005400c;
    uVar12 = (int)local_40 >> 1 & 0x7fffU | (uVar12 & 0xfffe) << 0xf;
    do {
      if (((int)(uint)*(ushort *)(iVar14 + *local_50 * 2) <= iVar18) &&
         (local_34 = (uint)*local_3c, *local_3c != 0)) {
        iVar6 = local_34 * 4;
        if (iVar16 == 0) {
          iVar8 = (int)((uint)(byte)(&DAT_10057580)[iVar6] * local_48) >>
                  ((byte)DAT_10054010 + 0x10 & 0x1f);
          iVar9 = (int)((uint)(byte)(&DAT_10057581)[iVar6] * param_1) >>
                  ((byte)DAT_10054018 + 0x10 & 0x1f);
          iVar6 = (int)((uint)(byte)(&DAT_10057582)[iVar6] * local_54) >>
                  ((byte)DAT_10052fc8 + 0x10 & 0x1f);
        }
        else {
          iVar8 = (int)((uint)(byte)(&DAT_10057580)[iVar6] * local_48) >> 0x10;
          iVar8 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3c) - iVar8) * iVar16) >> 0x10) + iVar8
                  >> ((byte)DAT_10054010 & 0x1f);
          iVar9 = (int)((uint)(byte)(&DAT_10057581)[iVar6] * param_1) >> 0x10;
          iVar9 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3d) - iVar9) * iVar16) >> 0x10) + iVar9
                  >> ((byte)DAT_10054018 & 0x1f);
          iVar6 = (int)((uint)(byte)(&DAT_10057582)[iVar6] * local_54) >> 0x10;
          iVar6 = ((int)(((uint)*(byte *)(DAT_100580b8 + 0x3e) - iVar6) * iVar16) >> 0x10) + iVar6
                  >> ((byte)DAT_10052fc8 & 0x1f);
        }
        *(int *)(iVar10 + *local_4c * 4) =
             iVar6 << ((byte)DAT_100542cc & 0x1f) | iVar9 << ((byte)DAT_100563a0 & 0x1f) |
             iVar8 << ((byte)DAT_10056398 & 0x1f);
        *(short *)(iVar14 + *local_50 * 2) = (short)iVar18;
      }
      local_4c = local_4c + 1;
      local_50 = local_50 + 1;
      uVar12 = (uVar12 & 0x7fff7fff) + (iVar13 >> 1 & 0x7fffU | (local_38 & 0xfffe) << 0xf);
      local_3c = local_3c + (uint)((int)uVar12 < 0) + iVar7 + ((int)local_38 >> 0x10);
      if ((uVar12 & 0x8000) != 0) {
        local_3c = local_3c + DAT_1005400c;
      }
      local_48 = local_48 + iVar2;
      param_1 = param_1 + iVar3;
      local_54 = local_54 + iVar4;
      iVar16 = iVar16 + iVar5;
      local_24 = local_24 + -1;
    } while (local_24 != 0);
  }
  return;
}

/* 10016cd0  WalkPolygonEdges  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl WalkPolygonEdges(int param_1,int param_2,int param_3,undefined *param_4)

{
  short *psVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined4 *puVar9;
  longlong lVar10;
  longlong lVar11;
  uint local_50;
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
  float local_14;
  uint local_10;
  int local_8;
  int local_4;
  
  DAT_10054288 = (ushort *)(DAT_100562ec * *(short *)(param_3 + 10) + DAT_10029564);
  if ((_DAT_10054140 & 2) != 0) {
    local_14 = (_DAT_100443b4 * 2.6843546e+08) / (_DAT_10046468 - _DAT_100443b4);
    DAT_1005428c = DAT_1002956c + (int)DAT_100273c0 * (int)*(short *)(param_3 + 10) * 2;
    if (0 < param_1) {
      puVar9 = (undefined4 *)(param_2 + 8);
      iVar8 = param_1;
      do {
        lVar10 = ftol((float10)(float)puVar9[-1]);
        local_10 = (uint)lVar10;
        lVar10 = ftol((float10)_DAT_100443b4);
        if ((int)lVar10 < (int)local_10) {
          lVar10 = ftol((((float10)_DAT_10046468 - (float10)(int)local_10) * (float10)local_14) /
                        (float10)(int)local_10);
          *puVar9 = (int)lVar10;
        }
        else {
          *puVar9 = 0xfffffff;
        }
        puVar9 = puVar9 + 5;
        iVar8 = iVar8 + -1;
      } while (iVar8 != 0);
    }
  }
  if ((_DAT_10054140 & 0x10000) == 0) {
    iVar8 = param_1;
  }
  else {
    DAT_100542b8 = 1;
    lVar10 = ftol((float10)*(float *)(param_3 + 0x10) * (float10)255.0);
    lVar11 = ftol(((float10)1.0 - (float10)*(float *)(param_3 + 0x10)) * (float10)255.0);
    DAT_100542bc = (undefined4)lVar11;
    iVar8 = (int)lVar10;
  }
  DAT_10054280 = (int)*(short *)(param_3 + 10);
  local_48 = (int)*(short *)(param_3 + 0xe);
  local_4c = param_1;
  DAT_100542c0 = param_3;
  local_44 = DAT_10054280;
  local_40 = local_48;
  local_3c = DAT_10054280;
  if (DAT_10054280 < *(short *)(param_3 + 0xc)) {
    while ((DAT_10054280 < DAT_100273c2 && (iVar4 = local_48, -1 < DAT_10054280))) {
      do {
        iVar5 = local_40;
        local_48 = iVar4;
        if (DAT_10054280 < local_44) break;
        local_48 = iVar4 + -1;
        iVar3 = local_48;
        if (local_48 < 0) {
          iVar3 = param_1 + -1;
        }
        psVar1 = (short *)(param_2 + iVar3 * 0x14);
        local_44 = (int)*(short *)(param_2 + 2 + iVar3 * 0x14);
        if (DAT_10054280 < local_44) {
          iVar7 = local_44 - DAT_10054280;
          local_34 = 1;
          iVar3 = (int)*(short *)(param_2 + iVar4 * 0x14);
          iVar4 = param_2 + iVar4 * 0x14;
          local_50 = iVar3 * 0x100;
          local_14 = (float)((*psVar1 * 0x100 + iVar3 * -0x100) / iVar7);
          if ((_DAT_10054140 & 0x20) != 0) {
            if ((_DAT_10054140 & 0x10000) == 0) {
              uVar2 = (uint)*(byte *)(iVar4 + 0x10);
              DAT_100542a8 = uVar2 * 0x100;
              DAT_100542ac = (uint)*(byte *)(iVar4 + 0x11) * 0x100;
              DAT_100542b0 = (uint)*(byte *)(iVar4 + 0x12) * 0x100;
              local_20 = (int)((uint)*(byte *)(psVar1 + 8) * 0x100 + uVar2 * -0x100) / iVar7;
              local_1c = (int)((uint)*(byte *)((int)psVar1 + 0x11) * 0x100 +
                              (uint)*(byte *)(iVar4 + 0x11) * -0x100) / iVar7;
              local_18 = (int)((uint)*(byte *)(psVar1 + 9) * 0x100 +
                              (uint)*(byte *)(iVar4 + 0x12) * -0x100) / iVar7;
            }
            else {
              DAT_100542a8 = iVar8 * (uint)*(byte *)(iVar4 + 0x10);
              DAT_100542ac = iVar8 * (uint)*(byte *)(iVar4 + 0x11);
              DAT_100542b0 = (uint)*(byte *)(iVar4 + 0x12) * iVar8;
              local_20 = (int)(iVar8 * (uint)*(byte *)(psVar1 + 8) - DAT_100542a8) / iVar7;
              local_1c = (int)(iVar8 * (uint)*(byte *)((int)psVar1 + 0x11) - DAT_100542ac) / iVar7;
              local_18 = (int)((uint)*(byte *)(psVar1 + 9) * iVar8 - DAT_100542b0) / iVar7;
            }
          }
          if ((_DAT_10054140 & 2) != 0) {
            DAT_100542b4 = *(int *)(iVar4 + 8);
            local_4 = (*(int *)(psVar1 + 4) - DAT_100542b4) / iVar7;
          }
        }
        if (local_48 < 0) {
          local_48 = param_1 + -1;
        }
        local_4c = local_4c + -1;
        iVar4 = local_48;
      } while (0 < local_4c);
      do {
        local_40 = iVar5;
        if (DAT_10054280 < local_3c) break;
        local_40 = iVar5 + 1;
        iVar4 = local_40;
        if (local_40 == param_1) {
          iVar4 = 0;
        }
        psVar1 = (short *)(param_2 + iVar4 * 0x14);
        local_3c = (int)*(short *)(param_2 + 2 + iVar4 * 0x14);
        if (DAT_10054280 < local_3c) {
          iVar7 = local_3c - DAT_10054280;
          local_30 = 1;
          iVar3 = (int)*(short *)(param_2 + iVar5 * 0x14);
          iVar4 = param_2 + iVar5 * 0x14;
          local_38 = iVar3 * 0x100;
          local_10 = (*psVar1 * 0x100 + iVar3 * -0x100) / iVar7;
          if ((_DAT_10054140 & 0x20) != 0) {
            if ((_DAT_10054140 & 0x10000) == 0) {
              uVar2 = (uint)*(byte *)(iVar4 + 0x10);
              DAT_10054294 = uVar2 * 0x100;
              DAT_10054298 = (uint)*(byte *)(iVar4 + 0x11) * 0x100;
              DAT_1005429c = (uint)*(byte *)(iVar4 + 0x12) << 8;
              iVar5 = (uint)*(byte *)(psVar1 + 8) * 0x100 + uVar2 * -0x100;
              iVar3 = (uint)*(byte *)((int)psVar1 + 0x11) * 0x100 +
                      (uint)*(byte *)(iVar4 + 0x11) * -0x100;
              iVar6 = (uint)*(byte *)(psVar1 + 9) << 8;
            }
            else {
              DAT_10054294 = iVar8 * (uint)*(byte *)(iVar4 + 0x10);
              DAT_10054298 = iVar8 * (uint)*(byte *)(iVar4 + 0x11);
              DAT_1005429c = (uint)*(byte *)(iVar4 + 0x12) * iVar8;
              iVar5 = iVar8 * (uint)*(byte *)(psVar1 + 8) - DAT_10054294;
              iVar3 = iVar8 * (uint)*(byte *)((int)psVar1 + 0x11) - DAT_10054298;
              iVar6 = (uint)*(byte *)(psVar1 + 9) * iVar8;
            }
            local_28 = iVar3 / iVar7;
            local_2c = iVar5 / iVar7;
            local_24 = (iVar6 - DAT_1005429c) / iVar7;
          }
          if ((_DAT_10054140 & 2) != 0) {
            DAT_100542a0 = *(int *)(iVar4 + 8);
            local_8 = (*(int *)(psVar1 + 4) - DAT_100542a0) / iVar7;
          }
        }
        if (local_40 == param_1) {
          local_40 = 0;
        }
        local_4c = local_4c + -1;
        iVar5 = local_40;
      } while (0 < local_4c);
      DAT_10054290 = local_38 >> 8;
      DAT_100542a4 = (int)local_50 >> 8;
      if ((int)DAT_100542a4 < (int)DAT_10054290) {
        return;
      }
      if ((int)DAT_10054290 < 0) {
        return;
      }
      if ((int)DAT_100273c0 < (int)DAT_100542a4) {
        return;
      }
      if (((DAT_10054290 != DAT_100542a4) && ((*(code *)param_4)(), (_DAT_10054140 & 0x80000) != 0))
         && (DAT_100580c4 != 8)) {
        if ((((local_10 != 0) && ((int)*(short *)(param_3 + 0x14) < (int)DAT_10054290)) &&
            ((local_30 == 0 || ((int)local_10 < 0)))) &&
           (((_DAT_10054140 & 2) == 0 ||
            ((int)(uint)*(ushort *)(DAT_1005428c + DAT_10054290 * 2) <= DAT_100542a0 >> 0xc)))) {
          FUN_10011b30((int)DAT_10054288,DAT_10054290,local_10);
        }
        if ((((local_14 != 0.0) && (DAT_100542a4 != (int)*(short *)(param_3 + 0x16))) &&
            ((local_34 == 0 || (0 < (int)local_14)))) &&
           (((_DAT_10054140 & 2) == 0 ||
            ((int)(uint)*(ushort *)(DAT_1005428c + -2 + DAT_100542a4 * 2) <= DAT_10054284 >> 0xc))))
        {
          FUN_10011e00(DAT_10054288,DAT_100542a4 - 1,(uint)local_14,local_50);
        }
        local_34 = 0;
        local_30 = 0;
      }
      if ((_DAT_10054140 & 2) != 0) {
        DAT_1005428c = DAT_1005428c + DAT_100273c0 * 2;
        DAT_100542a0 = DAT_100542a0 + local_8;
        DAT_100542b4 = DAT_100542b4 + local_4;
      }
      if ((_DAT_10054140 & 0x20) != 0) {
        DAT_10054294 = DAT_10054294 + local_2c;
        DAT_10054298 = DAT_10054298 + local_28;
        DAT_1005429c = DAT_1005429c + local_24;
        DAT_100542a8 = DAT_100542a8 + local_20;
        DAT_100542ac = DAT_100542ac + local_1c;
        DAT_100542b0 = DAT_100542b0 + local_18;
      }
      DAT_10054288 = (ushort *)((int)DAT_10054288 + DAT_100562ec);
      local_38 = local_38 + local_10;
      local_50 = local_50 + (int)local_14;
      DAT_10054280 = DAT_10054280 + 1;
      if (*(short *)(param_3 + 0xc) <= DAT_10054280) {
        return;
      }
    }
  }
  return;
}

/* 100173c0  FUN_100173c0  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100173c0(void)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  int *piVar4;
  
  piVar4 = (int *)(DAT_10054288 + DAT_10054290 * 2);
  if ((_DAT_10054140 & 0x2000) == 0) {
    iVar1 = (uint)*DAT_100542c0 * 0x10001;
  }
  else {
    iVar1 = *(int *)(DAT_100542c0 + (DAT_10054280 & 1) * 2 + 1);
  }
  uVar3 = DAT_100542a4 - DAT_10054290;
  if ((DAT_10054290 & 1) != 0) {
    uVar3 = uVar3 - 1;
    *(short *)piVar4 = (short)((uint)iVar1 >> 0x10);
    piVar4 = (int *)((int)piVar4 + 2);
  }
  for (iVar2 = (int)uVar3 >> 1; iVar2 != 0; iVar2 = iVar2 + -1) {
    *piVar4 = iVar1;
    piVar4 = piVar4 + 1;
  }
  if ((uVar3 & 1) != 0) {
    *(short *)piVar4 = (short)iVar1;
  }
  return;
}

/* 10017440  FUN_10017440  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10017440(void)

{
  undefined2 uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  undefined2 uVar6;
  uint *puVar7;
  
  puVar7 = (uint *)(DAT_10054288 + DAT_10054290 * 2);
  if ((_DAT_10054140 & 0x2000) == 0) {
    uVar2 = (uint)*DAT_100542c0 * 0x10001;
  }
  else {
    uVar2 = *(uint *)(DAT_100542c0 + (DAT_10054280 & 1) * 2 + 1);
  }
  uVar5 = DAT_100542a4 - DAT_10054290;
  uVar3 = (uint)puVar7 & 7;
  uVar1 = (undefined2)uVar2;
  uVar6 = (undefined2)(uVar2 >> 0x10);
  if (uVar3 != 0) {
    if (uVar3 == 2) {
      *(undefined2 *)puVar7 = uVar6;
      uVar5 = uVar5 - 1;
      if (uVar5 == 0) {
        return;
      }
      puVar7 = (uint *)((int)puVar7 + 2);
      uVar3 = 4;
    }
    if (uVar3 == 4) {
      *(undefined2 *)puVar7 = uVar1;
      uVar5 = uVar5 - 1;
      if (uVar5 == 0) {
        return;
      }
      puVar7 = (uint *)((int)puVar7 + 2);
    }
    *(undefined2 *)puVar7 = uVar6;
    uVar5 = uVar5 - 1;
    if (uVar5 == 0) {
      return;
    }
    puVar7 = (uint *)((int)puVar7 + 2);
  }
  iVar4 = (int)uVar5 >> 2;
  if (iVar4 != 0) {
    if ((uVar2 == 0) || (((uVar2 & 0x7ff00000) != 0 && ((uVar2 & 0x7ff00000) != 0x7ff00000)))) {
      _DAT_100568f0 = CONCAT44(uVar2,uVar2);
      do {
        *(undefined8 *)puVar7 = _DAT_100568f0;
        puVar7 = puVar7 + 2;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
    else {
      do {
        *puVar7 = uVar2;
        puVar7[1] = uVar2;
        puVar7 = puVar7 + 2;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  uVar5 = uVar5 & 3;
  if (((uVar5 != 0) && (*(undefined2 *)puVar7 = uVar1, uVar5 != 1)) &&
     (*(undefined2 *)((int)puVar7 + 2) = uVar6, uVar5 != 2)) {
    *(undefined2 *)(puVar7 + 1) = uVar1;
  }
  return;
}

/* 10017520  FUN_10017520  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10017520(void)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  undefined *puVar6;
  uint uVar7;
  
  iVar4 = DAT_100542a4 - DAT_10054290;
  _DAT_1005401c = 0;
  if (DAT_100542a8 - DAT_10054294 != 0) {
    _DAT_1005401c = (int)(DAT_100542a8 - DAT_10054294) / iVar4;
  }
  DAT_100567d0 = DAT_10054294;
  _DAT_100567c0 = 0;
  if (DAT_100542ac - DAT_10054298 != 0) {
    _DAT_100567c0 = (int)(DAT_100542ac - DAT_10054298) / iVar4;
  }
  DAT_100542c8 = DAT_10054298;
  _DAT_1005691c = 0;
  if (DAT_100542b0 - DAT_1005429c != 0) {
    _DAT_1005691c = (int)(DAT_100542b0 - DAT_1005429c) / iVar4;
  }
  DAT_10056370 = DAT_1005429c;
  iVar1 = DAT_10054288 + DAT_10054290 * 2 + iVar4 * 2;
  iVar4 = -iVar4;
  puVar6 = &DAT_100275c8;
  iVar3 = 0;
  if ((_DAT_10054140 & 0x2000) != 0) {
    puVar6 = &DAT_10027598;
    if ((DAT_10054280 & 1) != 0) {
      puVar6 = &DAT_100275b8;
    }
    iVar3 = 0x10;
    if ((DAT_10054290 & 1) != 0) {
      puVar6 = puVar6 + 0x10;
      iVar3 = -0x10;
    }
  }
  if (DAT_1002954c == 0) {
    if (DAT_10029550 == 0) {
      do {
        uVar2 = DAT_100567d0 >> ((char)DAT_10054010 + 6U & 0x1f);
        uVar2 = (uVar2 >> 2) + *(int *)(puVar6 + (uVar2 & 3) * 4);
        if (DAT_10056348 < uVar2) {
          uVar2 = DAT_10056348;
        }
        uVar5 = DAT_100542c8 >> ((char)DAT_10054018 + 6U & 0x1f);
        uVar5 = (uVar5 >> 2) + *(int *)(puVar6 + (uVar5 & 3) * 4);
        if (DAT_10056360 < uVar5) {
          uVar5 = DAT_10056360;
        }
        uVar7 = DAT_10056370 >> ((char)DAT_10052fc8 + 6U & 0x1f);
        uVar7 = (uVar7 >> 2) + *(int *)(puVar6 + (uVar7 & 3) * 4);
        if (DAT_10054014 < uVar7) {
          uVar7 = DAT_10054014;
        }
        *(ushort *)(iVar1 + iVar4 * 2) =
             (ushort)(uVar2 << ((byte)DAT_10056398 & 0x1f)) |
             (ushort)(uVar5 << ((byte)DAT_100563a0 & 0x1f)) |
             (ushort)(uVar7 << ((byte)DAT_100542cc & 0x1f));
        puVar6 = puVar6 + iVar3;
        iVar3 = -iVar3;
        DAT_100567d0 = DAT_100567d0 + _DAT_1005401c;
        DAT_100542c8 = DAT_100542c8 + _DAT_100567c0;
        DAT_10056370 = DAT_10056370 + _DAT_1005691c;
        iVar4 = iVar4 + 1;
      } while (iVar4 != 0);
    }
    else {
      do {
        uVar2 = (DAT_100567d0 >> 0xb) + *(int *)(puVar6 + (DAT_100567d0 >> 9 & 3) * 4);
        uVar5 = (DAT_100542c8 >> 10) + *(int *)(puVar6 + (DAT_100542c8 >> 8 & 3) * 4);
        if (0x1f < uVar2) {
          uVar2 = 0x1f;
        }
        if (0x3f < uVar5) {
          uVar5 = 0x3f;
        }
        uVar7 = (DAT_10056370 >> 0xb) + *(int *)(puVar6 + (DAT_10056370 >> 9 & 3) * 4);
        if (0x1f < uVar7) {
          uVar7 = 0x1f;
        }
        *(ushort *)(iVar1 + iVar4 * 2) =
             (ushort)(uVar2 << 0xb) | (ushort)(uVar5 << 5) | (ushort)uVar7;
        puVar6 = puVar6 + iVar3;
        iVar3 = -iVar3;
        DAT_100567d0 = DAT_100567d0 + _DAT_1005401c;
        DAT_100542c8 = DAT_100542c8 + _DAT_100567c0;
        DAT_10056370 = DAT_10056370 + _DAT_1005691c;
        iVar4 = iVar4 + 1;
      } while (iVar4 != 0);
    }
  }
  else {
    do {
      uVar2 = (DAT_100567d0 >> 0xb) + *(int *)(puVar6 + (DAT_100567d0 >> 9 & 3) * 4);
      uVar5 = (DAT_100542c8 >> 0xb) + *(int *)(puVar6 + (DAT_100542c8 >> 9 & 3) * 4);
      if (0x1f < uVar2) {
        uVar2 = 0x1f;
      }
      if (0x1f < uVar5) {
        uVar5 = 0x1f;
      }
      uVar7 = (DAT_10056370 >> 0xb) + *(int *)(puVar6 + (DAT_10056370 >> 9 & 3) * 4);
      if (0x1f < uVar7) {
        uVar7 = 0x1f;
      }
      *(ushort *)(iVar1 + iVar4 * 2) = (ushort)(uVar2 << 10) | (ushort)(uVar5 << 5) | (ushort)uVar7;
      puVar6 = puVar6 + iVar3;
      iVar3 = -iVar3;
      DAT_100567d0 = DAT_100567d0 + _DAT_1005401c;
      DAT_100542c8 = DAT_100542c8 + _DAT_100567c0;
      DAT_10056370 = DAT_10056370 + _DAT_1005691c;
      iVar4 = iVar4 + 1;
    } while (iVar4 != 0);
  }
  return;
}

/* 10017840  FUN_10017840  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10017840(void)

{
  int iVar1;
  ushort uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  undefined *puVar7;
  uint uVar8;
  
  iVar5 = DAT_100542a4 - DAT_10054290;
  _DAT_10056388 = 0;
  if (DAT_100542b4 - DAT_100542a0 != 0) {
    _DAT_10056388 = (int)(DAT_100542b4 - DAT_100542a0) / iVar5;
  }
  _DAT_1005401c = 0;
  if (DAT_100542a8 - DAT_10054294 != 0) {
    _DAT_1005401c = (int)(DAT_100542a8 - DAT_10054294) / iVar5;
  }
  DAT_100567d0 = DAT_10054294;
  _DAT_100567c0 = 0;
  if (DAT_100542ac - DAT_10054298 != 0) {
    _DAT_100567c0 = (int)(DAT_100542ac - DAT_10054298) / iVar5;
  }
  DAT_100542c8 = DAT_10054298;
  _DAT_1005691c = 0;
  if (DAT_100542b0 - DAT_1005429c != 0) {
    _DAT_1005691c = (int)(DAT_100542b0 - DAT_1005429c) / iVar5;
  }
  DAT_10056370 = DAT_1005429c;
  iVar1 = DAT_10054288 + DAT_10054290 * 2 + iVar5 * 2;
  DAT_100568f8 = DAT_1005428c + DAT_10054290 * 2 + iVar5 * 2;
  iVar5 = -iVar5;
  puVar7 = &DAT_100275c8;
  iVar4 = 0;
  if ((_DAT_10054140 & 0x2000) != 0) {
    puVar7 = &DAT_10027598;
    if ((DAT_10054280 & 1) != 0) {
      puVar7 = &DAT_100275b8;
    }
    iVar4 = 0x10;
    if ((DAT_10054290 & 1) != 0) {
      puVar7 = puVar7 + 0x10;
      iVar4 = -0x10;
    }
  }
  DAT_10052fec = DAT_100542a0;
  if (DAT_1002954c == 0) {
    if (DAT_10029550 == 0) {
      do {
        uVar2 = (ushort)(DAT_10052fec >> 0xc);
        if (*(ushort *)(DAT_100568f8 + iVar5 * 2) <= uVar2) {
          *(ushort *)(DAT_100568f8 + iVar5 * 2) = uVar2;
          uVar8 = DAT_100567d0 >> ((char)DAT_10054010 + 6U & 0x1f);
          uVar8 = (uVar8 >> 2) + *(int *)(puVar7 + (uVar8 & 3) * 4);
          if (DAT_10056348 < uVar8) {
            uVar8 = DAT_10056348;
          }
          uVar3 = DAT_100542c8 >> ((char)DAT_10054018 + 6U & 0x1f);
          uVar3 = (uVar3 >> 2) + *(int *)(puVar7 + (uVar3 & 3) * 4);
          if (DAT_10056360 < uVar3) {
            uVar3 = DAT_10056360;
          }
          uVar6 = DAT_10056370 >> ((char)DAT_10052fc8 + 6U & 0x1f);
          uVar6 = (uVar6 >> 2) + *(int *)(puVar7 + (uVar6 & 3) * 4);
          if (DAT_10054014 < uVar6) {
            uVar6 = DAT_10054014;
          }
          *(ushort *)(iVar1 + iVar5 * 2) =
               (ushort)(uVar8 << ((byte)DAT_10056398 & 0x1f)) |
               (ushort)(uVar3 << ((byte)DAT_100563a0 & 0x1f)) |
               (ushort)(uVar6 << ((byte)DAT_100542cc & 0x1f));
        }
        puVar7 = puVar7 + iVar4;
        iVar4 = -iVar4;
        DAT_100567d0 = DAT_100567d0 + _DAT_1005401c;
        DAT_100542c8 = DAT_100542c8 + _DAT_100567c0;
        DAT_10056370 = DAT_10056370 + _DAT_1005691c;
        DAT_10052fec = DAT_10052fec + _DAT_10056388;
        iVar5 = iVar5 + 1;
      } while (iVar5 != 0);
    }
    else {
      uVar8 = DAT_1005429c;
      do {
        uVar2 = (ushort)(DAT_10052fec >> 0xc);
        DAT_10056370 = uVar8;
        if (*(ushort *)(DAT_100568f8 + iVar5 * 2) <= uVar2) {
          *(ushort *)(DAT_100568f8 + iVar5 * 2) = uVar2;
          uVar3 = (DAT_100567d0 >> 0xb) + *(int *)(puVar7 + (DAT_100567d0 >> 9 & 3) * 4);
          uVar6 = (DAT_100542c8 >> 10) + *(int *)(puVar7 + (DAT_100542c8 >> 8 & 3) * 4);
          if (0x1f < uVar3) {
            uVar3 = 0x1f;
          }
          if (0x3f < uVar6) {
            uVar6 = 0x3f;
          }
          uVar8 = (uVar8 >> 0xb) + *(int *)(puVar7 + (uVar8 >> 9 & 3) * 4);
          if (0x1f < uVar8) {
            uVar8 = 0x1f;
          }
          *(ushort *)(iVar1 + iVar5 * 2) =
               (ushort)(uVar3 << 0xb) | (ushort)(uVar6 << 5) | (ushort)uVar8;
        }
        puVar7 = puVar7 + iVar4;
        iVar4 = -iVar4;
        DAT_100567d0 = DAT_100567d0 + _DAT_1005401c;
        DAT_100542c8 = DAT_100542c8 + _DAT_100567c0;
        uVar8 = DAT_10056370 + _DAT_1005691c;
        DAT_10052fec = DAT_10052fec + _DAT_10056388;
        iVar5 = iVar5 + 1;
        DAT_10056370 = uVar8;
      } while (iVar5 != 0);
    }
  }
  else {
    uVar8 = DAT_1005429c;
    do {
      uVar2 = (ushort)(DAT_10052fec >> 0xc);
      DAT_10056370 = uVar8;
      if (*(ushort *)(DAT_100568f8 + iVar5 * 2) <= uVar2) {
        *(ushort *)(DAT_100568f8 + iVar5 * 2) = uVar2;
        uVar3 = (DAT_100567d0 >> 0xb) + *(int *)(puVar7 + (DAT_100567d0 >> 9 & 3) * 4);
        uVar6 = (DAT_100542c8 >> 0xb) + *(int *)(puVar7 + (DAT_100542c8 >> 9 & 3) * 4);
        if (0x1f < uVar3) {
          uVar3 = 0x1f;
        }
        if (0x1f < uVar6) {
          uVar6 = 0x1f;
        }
        uVar8 = (uVar8 >> 0xb) + *(int *)(puVar7 + (uVar8 >> 9 & 3) * 4);
        if (0x1f < uVar8) {
          uVar8 = 0x1f;
        }
        *(ushort *)(iVar1 + iVar5 * 2) =
             (ushort)(uVar3 << 10) | (ushort)(uVar6 << 5) | (ushort)uVar8;
      }
      puVar7 = puVar7 + iVar4;
      iVar4 = -iVar4;
      DAT_100567d0 = DAT_100567d0 + _DAT_1005401c;
      DAT_100542c8 = DAT_100542c8 + _DAT_100567c0;
      uVar8 = DAT_10056370 + _DAT_1005691c;
      DAT_10052fec = DAT_10052fec + _DAT_10056388;
      iVar5 = iVar5 + 1;
      DAT_10056370 = uVar8;
    } while (iVar5 != 0);
  }
  DAT_10054284 = DAT_10052fec - _DAT_10056388;
  return;
}

/* 10017c10  RasterizeSpan_10017c10  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_10017c10(void)

{
  short sVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  byte bVar6;
  byte bVar7;
  byte bVar8;
  int iVar9;
  undefined *puVar10;
  int iVar11;
  uint uVar12;
  uint uVar13;
  int iVar14;
  uint uVar15;
  int local_24;
  int local_20;
  short *local_1c;
  uint local_18;
  
  local_1c = (short *)(DAT_10054288 + DAT_10054290 * 2);
  iVar2 = DAT_100542a8 - DAT_10054294;
  iVar9 = DAT_100542a4 - DAT_10054290;
  local_24 = DAT_10054298;
  local_20 = DAT_1005429c;
  iVar3 = DAT_100542ac - DAT_10054298;
  iVar4 = DAT_100542b0 - DAT_1005429c;
  local_18 = DAT_10054290;
  iVar5 = (DAT_10054280 & 1) * 0x20;
  iVar11 = DAT_10054294;
  if ((int)DAT_10054290 < DAT_100542a4) {
    do {
      if ((_DAT_10054140 & 0x2000) == 0) {
        uVar12 = iVar11 >> ((char)DAT_10054010 + 8U & 0x1f);
        uVar15 = local_24 >> ((char)DAT_10054018 + 8U & 0x1f);
        uVar13 = local_20 >> ((char)DAT_10052fc8 + 8U & 0x1f);
      }
      else {
        puVar10 = (undefined *)(iVar5 + 0x100275a8);
        if ((local_18 & 1) == 0) {
          puVar10 = &DAT_10027598 + iVar5;
        }
        uVar12 = iVar11 >> ((char)DAT_10054010 + 6U & 0x1f);
        uVar12 = *(int *)(puVar10 + (uVar12 & 3) * 4) + ((int)uVar12 >> 2);
        uVar13 = local_24 >> ((char)DAT_10054018 + 6U & 0x1f);
        uVar15 = *(int *)(puVar10 + (uVar13 & 3) * 4) + ((int)uVar13 >> 2);
        uVar13 = local_20 >> ((char)DAT_10052fc8 + 6U & 0x1f);
        uVar13 = *(int *)(puVar10 + (uVar13 & 3) * 4) + ((int)uVar13 >> 2);
        if ((int)DAT_10056348 < (int)uVar12) {
          uVar12 = DAT_10056348;
        }
        if ((int)DAT_10056360 < (int)uVar15) {
          uVar15 = DAT_10056360;
        }
        if ((int)DAT_10054014 < (int)uVar13) {
          uVar13 = DAT_10054014;
        }
      }
      bVar6 = (byte)DAT_10056398;
      bVar7 = (byte)DAT_100563a0;
      bVar8 = (byte)DAT_100542cc;
      sVar1 = *local_1c;
      if ((sVar1 != DAT_10029460) || (DAT_100542b8 != 0)) {
        iVar14 = (int)sVar1;
        DAT_100542b8 = 0;
        DAT_100294fc = CONCAT22(DAT_100294fc._2_2_,
                                (ushort)(((int)((iVar14 >> (bVar7 & 0x1f) & DAT_10056360) *
                                               DAT_100542bc) >> 8) << (bVar7 & 0x1f)) |
                                (ushort)(((int)((iVar14 >> (bVar6 & 0x1f) & DAT_10056348) *
                                               DAT_100542bc) >> 8) << (bVar6 & 0x1f)) |
                                (ushort)(((int)((iVar14 >> (bVar8 & 0x1f) & DAT_10054014) *
                                               DAT_100542bc) >> 8) << (bVar8 & 0x1f)));
        DAT_10029460 = sVar1;
      }
      *local_1c = (short)DAT_100294fc +
                  ((ushort)(uVar12 << (bVar6 & 0x1f)) | (ushort)(uVar15 << (bVar7 & 0x1f)) |
                  (ushort)(uVar13 << (bVar8 & 0x1f)));
      local_1c = local_1c + 1;
      local_24 = local_24 + iVar3 / iVar9;
      iVar11 = iVar11 + iVar2 / iVar9;
      local_20 = local_20 + iVar4 / iVar9;
      local_18 = local_18 + 1;
    } while ((int)local_18 < DAT_100542a4);
  }
  return;
}

/* 10017e70  RasterizeSpan_10017e70  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_10017e70(void)

{
  short sVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  byte bVar8;
  byte bVar9;
  byte bVar10;
  int iVar11;
  uint uVar12;
  int iVar13;
  undefined *puVar14;
  int iVar15;
  uint uVar16;
  uint uVar17;
  int iVar18;
  int local_30;
  short *local_2c;
  int local_28;
  ushort *local_20;
  
  local_2c = (short *)(DAT_10054288 + DAT_10054290 * 2);
  iVar11 = DAT_100542a4 - DAT_10054290;
  local_20 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  local_28 = DAT_100542a0;
  iVar2 = (DAT_100542b4 - DAT_100542a0) / iVar11;
  local_30 = DAT_1005429c;
  iVar3 = DAT_100542a8 - DAT_10054294;
  iVar4 = DAT_100542ac - DAT_10054298;
  iVar5 = DAT_100542b0 - DAT_1005429c;
  iVar6 = (DAT_10054280 & 1) * 0x20;
  uVar7 = DAT_10054290;
  iVar15 = DAT_10054294;
  iVar13 = DAT_100542a4;
  iVar18 = DAT_10054298;
  if ((int)DAT_10054290 < DAT_100542a4) {
    do {
      if ((int)(uint)*local_20 <= local_28 >> 0xc) {
        *local_20 = (ushort)(local_28 >> 0xc);
        if ((_DAT_10054140 & 0x2000) == 0) {
          uVar16 = iVar15 >> ((char)DAT_10054010 + 8U & 0x1f);
          uVar12 = iVar18 >> ((char)DAT_10054018 + 8U & 0x1f);
          uVar17 = local_30 >> ((char)DAT_10052fc8 + 8U & 0x1f);
        }
        else {
          if ((uVar7 & 1) == 0) {
            puVar14 = &DAT_10027598 + iVar6;
          }
          else {
            puVar14 = (undefined *)(iVar6 + 0x100275a8);
          }
          uVar12 = iVar15 >> ((char)DAT_10054010 + 6U & 0x1f);
          uVar17 = iVar18 >> ((char)DAT_10054018 + 6U & 0x1f);
          uVar16 = *(int *)(puVar14 + (uVar12 & 3) * 4) + ((int)uVar12 >> 2);
          uVar12 = *(int *)(puVar14 + (uVar17 & 3) * 4) + ((int)uVar17 >> 2);
          uVar17 = local_30 >> ((char)DAT_10052fc8 + 6U & 0x1f);
          uVar17 = *(int *)(puVar14 + (uVar17 & 3) * 4) + ((int)uVar17 >> 2);
          if ((int)DAT_10056348 < (int)uVar16) {
            uVar16 = DAT_10056348;
          }
          if ((int)DAT_10056360 < (int)uVar12) {
            uVar12 = DAT_10056360;
          }
          if ((int)DAT_10054014 < (int)uVar17) {
            uVar17 = DAT_10054014;
          }
        }
        bVar8 = (byte)DAT_100563a0;
        bVar9 = (byte)DAT_10056398;
        bVar10 = (byte)DAT_100542cc;
        sVar1 = *local_2c;
        if ((sVar1 != DAT_10029438) || (DAT_100542b8 != 0)) {
          iVar13 = (int)sVar1;
          DAT_100542b8 = 0;
          DAT_100294d4 = CONCAT22(DAT_100294d4._2_2_,
                                  (ushort)(((int)((iVar13 >> (bVar10 & 0x1f) & DAT_10054014) *
                                                 DAT_100542bc) >> 8) << (bVar10 & 0x1f)) |
                                  (ushort)(((int)((iVar13 >> (bVar9 & 0x1f) & DAT_10056348) *
                                                 DAT_100542bc) >> 8) << (bVar9 & 0x1f)) |
                                  (ushort)(((int)((iVar13 >> (bVar8 & 0x1f) & DAT_10056360) *
                                                 DAT_100542bc) >> 8) << (bVar8 & 0x1f)));
          DAT_10029438 = sVar1;
        }
        *local_2c = (short)DAT_100294d4 +
                    ((ushort)(uVar12 << (bVar8 & 0x1f)) | (ushort)(uVar16 << (bVar9 & 0x1f)) |
                    (ushort)(uVar17 << (bVar10 & 0x1f)));
        iVar13 = DAT_100542a4;
      }
      local_2c = local_2c + 1;
      iVar15 = iVar15 + iVar3 / iVar11;
      local_20 = local_20 + 1;
      iVar18 = iVar18 + iVar4 / iVar11;
      local_30 = local_30 + iVar5 / iVar11;
      local_28 = local_28 + iVar2;
      uVar7 = uVar7 + 1;
    } while ((int)uVar7 < iVar13);
  }
  DAT_10054284 = local_28 - iVar2;
  return;
}

/* 10018140  RasterizeSpan_10018140  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_10018140(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  ushort uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  
  iVar1 = DAT_10054288 + DAT_10054290 * 2;
  iVar8 = DAT_100542a4 - DAT_10054290;
  iVar3 = 0;
  if (DAT_100542b4 - DAT_100542a0 != 0) {
    iVar3 = (int)(DAT_100542b4 - DAT_100542a0) / iVar8;
  }
  if ((_DAT_10054140 & 0x2000) == 0) {
    uVar4 = (uint)*DAT_100542c0 * 0x10001;
  }
  else {
    uVar4 = *(uint *)(DAT_100542c0 + (DAT_10054280 & 1) * 2 + 1);
  }
  if ((DAT_10054290 & 1) == 0) {
    uVar4 = uVar4 >> 0x10 | uVar4 << 0x10;
  }
  iVar2 = DAT_1005428c + DAT_10054290 * 2 + iVar8 * 2;
  iVar7 = -iVar8;
  uVar9 = DAT_100542a0;
  do {
    uVar6 = uVar9 >> 0xc;
    uVar9 = uVar9 + iVar3;
    uVar5 = (ushort)uVar6;
    if (*(ushort *)(iVar2 + iVar7 * 2) <= uVar5) {
      *(ushort *)(iVar2 + iVar7 * 2) = uVar5;
      *(short *)(iVar1 + iVar8 * 2 + iVar7 * 2) = (short)(uVar4 >> 0x10);
    }
    iVar7 = iVar7 + 1;
    uVar4 = uVar4 >> 0x10 | uVar4 << 0x10;
  } while (iVar7 != 0);
  DAT_10054284 = uVar9 - iVar3;
  return;
}

/* 100181f0  RasterizeSpan_100181f0  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_100181f0(void)

{
  short sVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  ushort *local_14;
  short *local_10;
  int local_8;
  
  local_10 = (short *)(DAT_10054288 + DAT_10054290 * 2);
  local_8 = DAT_100542a4 - DAT_10054290;
  local_14 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  iVar2 = (DAT_100542b4 - DAT_100542a0) / local_8;
  if ((_DAT_10054140 & 0x2000) == 0) {
    uVar4 = CONCAT22(*DAT_100542c0,*DAT_100542c0);
  }
  else {
    uVar4 = CONCAT22(DAT_100542c0[(DAT_10054280 & 1) * 2 + 2],
                     DAT_100542c0[(DAT_10054280 & 1) * 2 + 1]);
  }
  if ((DAT_10054290 & 1) != 0) {
    uVar4 = uVar4 >> 0x10 | uVar4 << 0x10;
  }
  iVar3 = DAT_100542a0;
  if (0 < local_8) {
    do {
      if ((int)(uint)*local_14 <= iVar3 >> 0xc) {
        *local_14 = (ushort)(iVar3 >> 0xc);
        sVar1 = *local_10;
        if ((sVar1 != DAT_10029404) || (DAT_100542b8 != 0)) {
          iVar5 = (int)sVar1;
          DAT_100542b8 = 0;
          DAT_100294e4 = CONCAT22(DAT_100294e4._2_2_,
                                  (ushort)(((int)((iVar5 >> ((byte)DAT_10056398 & 0x1f) &
                                                  DAT_10056348) * DAT_100542bc) >> 8) <<
                                          ((byte)DAT_10056398 & 0x1f)) |
                                  (ushort)(((int)((iVar5 >> ((byte)DAT_100563a0 & 0x1f) &
                                                  DAT_10056360) * DAT_100542bc) >> 8) <<
                                          ((byte)DAT_100563a0 & 0x1f)) |
                                  (ushort)(((int)((iVar5 >> ((byte)DAT_100542cc & 0x1f) &
                                                  DAT_10054014) * DAT_100542bc) >> 8) <<
                                          ((byte)DAT_100542cc & 0x1f)));
          DAT_10029404 = sVar1;
        }
        *local_10 = (short)DAT_100294e4 + (short)uVar4;
      }
      local_14 = local_14 + 1;
      local_10 = local_10 + 1;
      iVar3 = iVar3 + iVar2;
      local_8 = local_8 + -1;
      uVar4 = uVar4 >> 0x10 | uVar4 << 0x10;
    } while (local_8 != 0);
  }
  DAT_10054284 = iVar3 - iVar2;
  return;
}

/* 100183a0  RasterizeSpan_100183a0  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_100183a0(void)

{
  undefined4 in_EAX;
  uint uVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint *puVar6;
  
  puVar6 = (uint *)(DAT_10054288 + DAT_10054290);
  if ((_DAT_10054140 & 0x2000) == 0) {
    uVar1 = (uint)CONCAT11(*DAT_100542c0,*DAT_100542c0);
  }
  else {
    uVar1 = CONCAT22((short)((uint)in_EAX >> 0x10),
                     CONCAT11(DAT_100542c0[(DAT_10054280 & 1) * 4 + 4],
                              DAT_100542c0[(DAT_10054280 & 1) * 4 + 2]));
  }
  uVar1 = uVar1 * 0x10001;
  uVar4 = DAT_100542a4 - DAT_10054290;
  if (((uint)puVar6 & 7) != 0) {
    uVar2 = -(((uint)puVar6 & 7) - 8);
    uVar5 = uVar1;
    if ((uVar2 & 1) == 0) goto LAB_10018409;
    do {
      uVar5 = uVar5 >> 8 | uVar5 << 0x18;
LAB_10018409:
      *(char *)puVar6 = (char)uVar5;
      uVar4 = uVar4 - 1;
      if (uVar4 == 0) {
        return;
      }
      puVar6 = (uint *)((int)puVar6 + 1);
      uVar2 = uVar2 - 1;
    } while (uVar2 != 0);
  }
  iVar3 = (int)uVar4 >> 3;
  if (iVar3 != 0) {
    if ((uVar1 == 0) || (((uVar1 & 0x7ff00000) != 0 && ((uVar1 & 0x7ff00000) != 0x7ff00000)))) {
      _DAT_100568f0 = CONCAT44(uVar1,uVar1);
      do {
        *(undefined8 *)puVar6 = _DAT_100568f0;
        puVar6 = puVar6 + 2;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
    else {
      do {
        *puVar6 = uVar1;
        puVar6[1] = uVar1;
        puVar6 = puVar6 + 2;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  for (uVar4 = uVar4 & 7; uVar4 != 0; uVar4 = uVar4 - 1) {
    *(char *)puVar6 = (char)uVar1;
    puVar6 = (uint *)((int)puVar6 + 1);
    uVar1 = uVar1 >> 8 | uVar1 << 0x18;
  }
  return;
}

/* 10018470  RasterizeSpan_10018470  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_10018470(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  uint uVar13;
  undefined1 *local_1c;
  int local_10;
  
  local_1c = (undefined1 *)(DAT_10054288 + DAT_10054290);
  local_10 = DAT_100542a4 - DAT_10054290;
  iVar1 = (DAT_100542a8 - DAT_10054294) / local_10;
  iVar2 = (DAT_100542ac - DAT_10054298) / local_10;
  iVar3 = (DAT_100542b0 - DAT_1005429c) / local_10;
  if ((_DAT_10054140 & 0x2000) == 0) {
    if (0 < local_10) {
      iVar7 = DAT_10054294;
      iVar10 = DAT_10054298;
      iVar12 = DAT_1005429c;
      do {
        iVar5 = iVar12 >> 8;
        iVar12 = iVar12 + iVar3;
        *local_1c = PTR_DAT_100274ec
                    [*(int *)(&DAT_100281d8 + (iVar7 >> 8) * 4) +
                     *(int *)(&DAT_10027dd8 + (iVar10 >> 8) * 4) +
                     *(int *)(&DAT_100279d8 + iVar5 * 4) + 10];
        iVar10 = iVar10 + iVar2;
        iVar7 = iVar7 + iVar1;
        local_10 = local_10 + -1;
        local_1c = local_1c + 1;
      } while (local_10 != 0);
    }
  }
  else {
    uVar13 = ((DAT_10054290 & 1) + (DAT_10054280 & 1) * 2) * 4;
    if (0 < local_10) {
      iVar7 = DAT_10054294;
      iVar10 = DAT_10054298;
      iVar12 = DAT_1005429c;
      do {
        iVar5 = (iVar7 >> 8) * 4;
        iVar6 = (iVar10 >> 8) * 4;
        uVar4 = *(uint *)(&DAT_100275d8 + iVar5) | uVar13;
        uVar8 = *(uint *)(&DAT_100275d8 + iVar6) | uVar13;
        iVar11 = (iVar12 >> 8) * 4;
        uVar9 = *(uint *)(&DAT_100275d8 + iVar11) | uVar13;
        uVar13 = uVar13 ^ 4;
        iVar7 = iVar7 + iVar1;
        *local_1c = PTR_DAT_100274ec
                    [*(int *)(&DAT_10027598 + uVar9 * 4) +
                     (*(int *)(&DAT_10027598 + uVar8 * 4) + *(int *)(&DAT_10027598 + uVar4 * 4) * 6)
                     * 6 + *(int *)(&DAT_100279d8 + iVar11) + *(int *)(&DAT_100281d8 + iVar5) +
                     *(int *)(&DAT_10027dd8 + iVar6) + 10];
        local_1c = local_1c + 1;
        iVar10 = iVar10 + iVar2;
        iVar12 = iVar12 + iVar3;
        local_10 = local_10 + -1;
      } while (local_10 != 0);
      return;
    }
  }
  return;
}

/* 10018620  RasterizeSpan_10018620  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_10018620(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  ushort *puVar12;
  int local_28;
  undefined1 *local_24;
  int local_14;
  
  local_24 = (undefined1 *)(DAT_10054288 + DAT_10054290);
  local_14 = DAT_100542a4 - DAT_10054290;
  puVar12 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  local_28 = DAT_100542a0;
  iVar1 = (DAT_100542b4 - DAT_100542a0) / local_14;
  iVar2 = (DAT_100542a8 - DAT_10054294) / local_14;
  iVar3 = (DAT_100542ac - DAT_10054298) / local_14;
  iVar4 = (DAT_100542b0 - DAT_1005429c) / local_14;
  if ((_DAT_10054140 & 0x2000) == 0) {
    if (0 < local_14) {
      iVar7 = DAT_100542a0;
      iVar9 = DAT_10054294;
      iVar11 = DAT_10054298;
      iVar6 = DAT_1005429c;
      do {
        if ((int)(uint)*puVar12 <= iVar7 >> 0xc) {
          *puVar12 = (ushort)(iVar7 >> 0xc);
          *local_24 = PTR_DAT_100274ec
                      [*(int *)(&DAT_100281d8 + (iVar9 >> 8) * 4) +
                       *(int *)(&DAT_10027dd8 + (iVar11 >> 8) * 4) +
                       *(int *)(&DAT_100279d8 + (iVar6 >> 8) * 4) + 10];
        }
        iVar7 = iVar7 + iVar1;
        iVar9 = iVar9 + iVar2;
        iVar11 = iVar11 + iVar3;
        iVar6 = iVar6 + iVar4;
        puVar12 = puVar12 + 1;
        local_24 = local_24 + 1;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
    }
  }
  else {
    uVar5 = ((DAT_10054290 & 1) + (DAT_10054280 & 1) * 2) * 4;
    if (0 < local_14) {
      iVar7 = DAT_10054294;
      iVar9 = DAT_10054298;
      iVar11 = DAT_1005429c;
      do {
        if ((int)(uint)*puVar12 <= local_28 >> 0xc) {
          *puVar12 = (ushort)(local_28 >> 0xc);
          iVar6 = (iVar7 >> 8) * 4;
          iVar8 = (iVar9 >> 8) * 4;
          iVar10 = (iVar11 >> 8) * 4;
          *local_24 = PTR_DAT_100274ec
                      [*(int *)(&DAT_10027598 + (*(uint *)(&DAT_100275d8 + iVar10) | uVar5) * 4) +
                       (*(int *)(&DAT_10027598 + (*(uint *)(&DAT_100275d8 + iVar8) | uVar5) * 4) +
                       *(int *)(&DAT_10027598 + (*(uint *)(&DAT_100275d8 + iVar6) | uVar5) * 4) * 6)
                       * 6 + *(int *)(&DAT_100279d8 + iVar10) + *(int *)(&DAT_100281d8 + iVar6) +
                       *(int *)(&DAT_10027dd8 + iVar8) + 10];
        }
        puVar12 = puVar12 + 1;
        local_24 = local_24 + 1;
        local_28 = local_28 + iVar1;
        iVar7 = iVar7 + iVar2;
        iVar9 = iVar9 + iVar3;
        uVar5 = uVar5 ^ 4;
        iVar11 = iVar11 + iVar4;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
      return;
    }
  }
  return;
}

/* 10018850  RasterizeSpan_10018850  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_10018850(void)

{
  int iVar1;
  ushort *puVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  int iVar7;
  uint local_8;
  
  puVar6 = (undefined1 *)(DAT_10054288 + DAT_10054290);
  iVar5 = DAT_100542a4 - DAT_10054290;
  iVar1 = (DAT_100542b4 - DAT_100542a0) / iVar5;
  puVar2 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  if ((_DAT_10054140 & 0x2000) == 0) {
    uVar3 = (uint)*DAT_100542c0 * 0x1010101;
  }
  else {
    uVar3 = ((uint)DAT_100542c0[(DAT_10054280 & 1) * 2 + 1] * 0x100 +
            (uint)DAT_100542c0[(DAT_10054280 & 1) * 2 + 2]) * 0x10001;
    if ((DAT_10054290 & 1) != 0) {
      uVar3 = uVar3 >> 8 | (uint)DAT_100542c0[(DAT_10054280 & 1) * 2 + 2] * 0x1000000;
    }
  }
  if (DAT_10027590 != 0) {
    local_8 = *(uint *)(DAT_100542c0 + 8);
    if ((DAT_10054280 & 1) != 0) {
      local_8 = (int)local_8 >> 0x10;
    }
    local_8 = local_8 & 0xffff;
    if ((DAT_10027590 != 0) && (local_8 != 0)) {
      if (((char)local_8 != '\0') && ((char)(local_8 >> 8) != '\0')) {
        return;
      }
      if ((DAT_10054290 & 1) != 0) {
        local_8 = local_8 >> 8;
      }
      iVar5 = DAT_100542a0;
      if ((char)local_8 == '\0') {
        puVar2 = puVar2 + 1;
        uVar3 = (int)uVar3 >> 8;
        DAT_10054290 = DAT_10054290 + 1;
        puVar6 = puVar6 + 1;
        iVar5 = DAT_100542a0 + iVar1;
      }
      if (DAT_100542a4 <= (int)DAT_10054290) {
        return;
      }
      uVar4 = DAT_10054290;
      do {
        if ((int)(uint)*puVar2 <= iVar5 >> 0xc) {
          *puVar2 = (ushort)(iVar5 >> 0xc);
          *puVar6 = (char)uVar3;
        }
        uVar4 = uVar4 + 2;
        iVar5 = iVar5 + iVar1 * 2;
        puVar2 = puVar2 + 2;
        puVar6 = puVar6 + 2;
      } while ((int)uVar4 < DAT_100542a4);
      return;
    }
  }
  iVar7 = DAT_100542a0;
  if (0 < iVar5) {
    do {
      if ((int)(uint)*puVar2 <= iVar7 >> 0xc) {
        *puVar2 = (ushort)(iVar7 >> 0xc);
        *puVar6 = (char)uVar3;
      }
      puVar2 = puVar2 + 1;
      puVar6 = puVar6 + 1;
      iVar7 = iVar7 + iVar1;
      uVar3 = uVar3 >> 8 | uVar3 << 0x18;
      iVar5 = iVar5 + -1;
    } while (iVar5 != 0);
  }
  return;
}

/* 100189e0  RasterizeSpan_100189e0  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_100189e0(void)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  byte *local_8;
  int local_4;
  
  local_8 = (byte *)(DAT_10054288 + DAT_10054290);
  local_4 = DAT_100542a4 - DAT_10054290;
  if ((_DAT_10054140 & 0x2000) == 0) {
    DAT_10029360 = (uint)*(byte *)(&DAT_10058920 + *DAT_100542c0);
    DAT_10029374 = (uint)*(byte *)((int)&DAT_10058920 + (uint)*DAT_100542c0 * 4 + 1);
    DAT_10029488 = (uint)*(byte *)((int)&DAT_10058920 + (uint)*DAT_100542c0 * 4 + 2);
    if (0 < local_4) {
      do {
        uVar1 = (uint)*local_8;
        if ((uVar1 != DAT_10029330) || (DAT_100542b8 != 0)) {
          DAT_10029440 = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar1 * 4 + 2) * DAT_100542bc)
                         >> 8;
          DAT_100542b8 = 0;
          DAT_1002949c = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar1 * 4 + 1) * DAT_100542bc)
                         >> 8;
          DAT_10029344 = (int)((uint)*(byte *)(&DAT_10058920 + uVar1) * DAT_100542bc) >> 8;
          DAT_1002940c = *(int *)(&DAT_100279d8 + (DAT_10029488 + DAT_10029440) * 4) +
                         *(int *)(&DAT_10027dd8 + (DAT_10029374 + DAT_1002949c) * 4) + 10 +
                         *(int *)(&DAT_100281d8 + (DAT_10029360 + DAT_10029344) * 4);
          DAT_10029330 = uVar1;
        }
        local_4 = local_4 + -1;
        *local_8 = PTR_DAT_100274ec[DAT_1002940c & 0xff];
        local_8 = local_8 + 1;
      } while (local_4 != 0);
    }
  }
  else {
    uVar1 = DAT_10054280 & 1;
    DAT_10029360 = (uint)*(byte *)(&DAT_10058920 + DAT_100542c0[uVar1 * 2 + 2]) << 0x10 |
                   (uint)*(byte *)(&DAT_10058920 + DAT_100542c0[uVar1 * 2 + 1]);
    uVar3 = (uint)*(byte *)((int)&DAT_10058920 + (uint)DAT_100542c0[uVar1 * 2 + 2] * 4 + 1);
    uVar4 = (uint)*(byte *)((int)&DAT_10058920 + (uint)DAT_100542c0[uVar1 * 2 + 1] * 4 + 1);
    DAT_10029374 = uVar3 << 0x10 | uVar4;
    uVar5 = (uint)*(byte *)((int)&DAT_10058920 + (uint)DAT_100542c0[uVar1 * 2 + 2] * 4 + 2);
    uVar2 = (uint)*(byte *)((int)&DAT_10058920 + (uint)DAT_100542c0[uVar1 * 2 + 1] * 4 + 2);
    DAT_10029488 = uVar5 << 0x10 | uVar2;
    if ((DAT_10054290 & 1) != 0) {
      DAT_10029360 = (uint)*(byte *)(&DAT_10058920 + DAT_100542c0[uVar1 * 2 + 2]) |
                     (uint)*(byte *)(&DAT_10058920 + DAT_100542c0[uVar1 * 2 + 1]) << 0x10;
      DAT_10029374 = uVar3 | uVar4 << 0x10;
      DAT_10029488 = uVar5 | uVar2 << 0x10;
    }
    if (0 < local_4) {
      do {
        uVar1 = (uint)*local_8;
        if ((uVar1 != DAT_10029330) || (DAT_100542b8 != 0)) {
          DAT_100542b8 = 0;
          DAT_10029344 = (int)((uint)*(byte *)(&DAT_10058920 + uVar1) * DAT_100542bc) >> 8;
          DAT_1002949c = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar1 * 4 + 1) * DAT_100542bc)
                         >> 8;
          DAT_10029440 = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar1 * 4 + 2) * DAT_100542bc)
                         >> 8;
          DAT_10029330 = uVar1;
        }
        DAT_1002940c = *(int *)(&DAT_100281d8 + ((DAT_10029360 & 0xff) + DAT_10029344) * 4) +
                       *(int *)(&DAT_100279d8 + ((DAT_10029488 & 0xff) + DAT_10029440) * 4) + 10 +
                       *(int *)(&DAT_10027dd8 + ((DAT_10029374 & 0xff) + DAT_1002949c) * 4);
        *local_8 = PTR_DAT_100274ec[DAT_1002940c & 0xff];
        local_8 = local_8 + 1;
        DAT_10029360 = DAT_10029360 >> 0x10 | DAT_10029360 << 0x10;
        DAT_10029374 = DAT_10029374 >> 0x10 | DAT_10029374 << 0x10;
        DAT_10029488 = DAT_10029488 >> 0x10 | DAT_10029488 << 0x10;
        local_4 = local_4 + -1;
      } while (local_4 != 0);
      return;
    }
  }
  return;
}

/* 10018d20  RasterizeSpan_10018d20  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_10018d20(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  byte *local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  
  local_20 = (byte *)(DAT_10054288 + DAT_10054290);
  local_10 = DAT_100542a4 - DAT_10054290;
  iVar1 = (DAT_100542a8 - DAT_10054294) / local_10;
  local_1c = DAT_10054294;
  local_18 = DAT_10054298;
  local_14 = DAT_1005429c;
  iVar2 = (DAT_100542ac - DAT_10054298) / local_10;
  iVar3 = (DAT_100542b0 - DAT_1005429c) / local_10;
  uVar7 = ((DAT_10054290 & 1) + (DAT_10054280 & 1) * 2) * 4;
  if (0 < local_10) {
    do {
      uVar4 = (uint)*local_20;
      if ((uVar4 != DAT_100293a4) || (DAT_100542b8 != 0)) {
        DAT_10029434 = (int)((uint)*(byte *)(&DAT_10058920 + uVar4) * DAT_100542bc) >> 8;
        DAT_10029500 = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar4 * 4 + 1) * DAT_100542bc) >>
                       8;
        DAT_100293a0 = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar4 * 4 + 2) * DAT_100542bc) >>
                       8;
        DAT_100542b8 = 0;
        DAT_100293a4 = uVar4;
      }
      _DAT_1002939c = local_18 >> 8;
      _DAT_100294cc = local_14 >> 8;
      _DAT_100293cc = local_1c >> 8;
      iVar5 = (_DAT_1002939c + DAT_10029500) * 4;
      iVar8 = (_DAT_100294cc + DAT_100293a0) * 4;
      iVar6 = (_DAT_100293cc + DAT_10029434) * 4;
      _DAT_100293d4 =
           *(int *)(&DAT_100279d8 + iVar8) + *(int *)(&DAT_10027dd8 + iVar5) + 10 +
           *(int *)(&DAT_100281d8 + iVar6);
      if ((_DAT_10054140 & 0x2000) != 0) {
        _DAT_100293d4 =
             _DAT_100293d4 +
             *(int *)(&DAT_10027598 + (*(uint *)(&DAT_100275d8 + iVar8) | uVar7) * 4) +
             (*(int *)(&DAT_10027598 + (*(uint *)(&DAT_100275d8 + iVar5) | uVar7) * 4) +
             *(int *)(&DAT_10027598 + (*(uint *)(&DAT_100275d8 + iVar6) | uVar7) * 4) * 6) * 6;
      }
      uVar7 = uVar7 ^ 4;
      *local_20 = PTR_DAT_100274ec[_DAT_100293d4 & 0xff];
      local_20 = local_20 + 1;
      local_1c = local_1c + iVar1;
      local_14 = local_14 + iVar3;
      local_18 = local_18 + iVar2;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  return;
}

/* 10018f30  RasterizeSpan_10018f30  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_10018f30(void)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  ushort *puVar7;
  byte *pbVar8;
  uint uVar9;
  int local_c;
  
  pbVar8 = (byte *)(DAT_10054288 + DAT_10054290);
  local_c = DAT_100542a4 - DAT_10054290;
  puVar7 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  iVar1 = (DAT_100542b4 - DAT_100542a0) / local_c;
  if ((_DAT_10054140 & 0x2000) == 0) {
    DAT_100293f4 = (uint)*(byte *)(&DAT_10058920 + *DAT_100542c0);
    DAT_10029478 = (uint)*(byte *)((int)&DAT_10058920 + (uint)*DAT_100542c0 * 4 + 1);
    DAT_10029390 = (uint)*(byte *)((int)&DAT_10058920 + (uint)*DAT_100542c0 * 4 + 2);
    if (0 < local_c) {
      iVar3 = DAT_100542a0;
      do {
        if ((int)(uint)*puVar7 <= iVar3 >> 0xc) {
          *puVar7 = (ushort)(iVar3 >> 0xc);
          uVar2 = (uint)*pbVar8;
          if ((uVar2 != DAT_100293fc) || (DAT_100542b8 != 0)) {
            DAT_100294d0 = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar2 * 4 + 2) * DAT_100542bc)
                           >> 8;
            DAT_100542b8 = 0;
            DAT_1002937c = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar2 * 4 + 1) * DAT_100542bc)
                           >> 8;
            DAT_10029408 = (int)((uint)*(byte *)(&DAT_10058920 + uVar2) * DAT_100542bc) >> 8;
            DAT_10029348 = *(int *)(&DAT_100279d8 + (DAT_10029390 + DAT_100294d0) * 4) +
                           *(int *)(&DAT_10027dd8 + (DAT_10029478 + DAT_1002937c) * 4) + 10 +
                           *(int *)(&DAT_100281d8 + (DAT_100293f4 + DAT_10029408) * 4);
            DAT_100293fc = uVar2;
          }
          *pbVar8 = PTR_DAT_100274ec[DAT_10029348 & 0xff];
        }
        puVar7 = puVar7 + 1;
        pbVar8 = pbVar8 + 1;
        iVar3 = iVar3 + iVar1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
  }
  else {
    uVar9 = DAT_10054280 & 1;
    DAT_100293f4 = (uint)*(byte *)(&DAT_10058920 + DAT_100542c0[uVar9 * 2 + 2]) << 0x10 |
                   (uint)*(byte *)(&DAT_10058920 + DAT_100542c0[uVar9 * 2 + 1]);
    uVar4 = (uint)*(byte *)((int)&DAT_10058920 + (uint)DAT_100542c0[uVar9 * 2 + 2] * 4 + 1);
    uVar5 = (uint)*(byte *)((int)&DAT_10058920 + (uint)DAT_100542c0[uVar9 * 2 + 1] * 4 + 1);
    DAT_10029478 = uVar4 << 0x10 | uVar5;
    uVar6 = (uint)*(byte *)((int)&DAT_10058920 + (uint)DAT_100542c0[uVar9 * 2 + 2] * 4 + 2);
    uVar2 = (uint)*(byte *)((int)&DAT_10058920 + (uint)DAT_100542c0[uVar9 * 2 + 1] * 4 + 2);
    DAT_10029390 = uVar6 << 0x10 | uVar2;
    if ((DAT_10054290 & 1) != 0) {
      DAT_100293f4 = (uint)*(byte *)(&DAT_10058920 + DAT_100542c0[uVar9 * 2 + 2]) |
                     (uint)*(byte *)(&DAT_10058920 + DAT_100542c0[uVar9 * 2 + 1]) << 0x10;
      DAT_10029478 = uVar4 | uVar5 << 0x10;
      DAT_10029390 = uVar6 | uVar2 << 0x10;
    }
    if (0 < local_c) {
      iVar3 = DAT_100542a0;
      do {
        if ((int)(uint)*puVar7 <= iVar3 >> 0xc) {
          *puVar7 = (ushort)(iVar3 >> 0xc);
          uVar2 = (uint)*pbVar8;
          if ((uVar2 != DAT_100293fc) || (DAT_100542b8 != 0)) {
            DAT_10029408 = (int)((uint)*(byte *)(&DAT_10058920 + uVar2) * DAT_100542bc) >> 8;
            DAT_1002937c = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar2 * 4 + 1) * DAT_100542bc)
                           >> 8;
            DAT_100294d0 = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar2 * 4 + 2) * DAT_100542bc)
                           >> 8;
            DAT_100542b8 = 0;
            DAT_100293fc = uVar2;
          }
          DAT_10029348 = *(int *)(&DAT_100281d8 + ((DAT_100293f4 & 0xff) + DAT_10029408) * 4) +
                         *(int *)(&DAT_100279d8 + ((DAT_10029390 & 0xff) + DAT_100294d0) * 4) + 10 +
                         *(int *)(&DAT_10027dd8 + ((DAT_10029478 & 0xff) + DAT_1002937c) * 4);
          *pbVar8 = PTR_DAT_100274ec[DAT_10029348 & 0xff];
        }
        iVar3 = iVar3 + iVar1;
        DAT_100293f4 = DAT_100293f4 >> 0x10 | DAT_100293f4 << 0x10;
        puVar7 = puVar7 + 1;
        pbVar8 = pbVar8 + 1;
        DAT_10029478 = DAT_10029478 >> 0x10 | DAT_10029478 << 0x10;
        DAT_10029390 = DAT_10029390 >> 0x10 | DAT_10029390 << 0x10;
        local_c = local_c + -1;
      } while (local_c != 0);
      return;
    }
  }
  return;
}

/* 100192f0  RasterizeSpan_100192f0  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_100192f0(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  byte *local_2c;
  int local_28;
  int local_24;
  ushort *local_20;
  int local_14;
  
  local_2c = (byte *)(DAT_10054288 + DAT_10054290);
  local_20 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  local_14 = DAT_100542a4 - DAT_10054290;
  iVar1 = (DAT_100542b4 - DAT_100542a0) / local_14;
  local_24 = DAT_1005429c;
  local_28 = DAT_10054298;
  iVar2 = (DAT_100542a8 - DAT_10054294) / local_14;
  iVar3 = (DAT_100542ac - DAT_10054298) / local_14;
  iVar4 = (DAT_100542b0 - DAT_1005429c) / local_14;
  uVar9 = ((DAT_10054290 & 1) + (DAT_10054280 & 1) * 2) * 4;
  if (0 < local_14) {
    iVar8 = DAT_100542a0;
    iVar11 = DAT_10054294;
    do {
      if ((int)(uint)*local_20 <= iVar8 >> 0xc) {
        *local_20 = (ushort)(iVar8 >> 0xc);
        uVar5 = (uint)*local_2c;
        if ((uVar5 != DAT_10029380) || (DAT_100542b8 != 0)) {
          DAT_10029340 = (int)((uint)*(byte *)(&DAT_10058920 + uVar5) * DAT_100542bc) >> 8;
          DAT_10029334 = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar5 * 4 + 1) * DAT_100542bc)
                         >> 8;
          DAT_10029454 = (int)((uint)*(byte *)((int)&DAT_10058920 + uVar5 * 4 + 2) * DAT_100542bc)
                         >> 8;
          DAT_100542b8 = 0;
          DAT_10029380 = uVar5;
        }
        _DAT_100293b8 = iVar11 >> 8;
        _DAT_100293f8 = local_28 >> 8;
        _DAT_1002941c = local_24 >> 8;
        iVar6 = (_DAT_100293b8 + DAT_10029340) * 4;
        iVar10 = (_DAT_100293f8 + DAT_10029334) * 4;
        iVar7 = (_DAT_1002941c + DAT_10029454) * 4;
        _DAT_10029480 =
             *(int *)(&DAT_10027dd8 + iVar10) + *(int *)(&DAT_100281d8 + iVar6) + 10 +
             *(int *)(&DAT_100279d8 + iVar7);
        if ((_DAT_10054140 & 0x2000) != 0) {
          _DAT_10029480 =
               _DAT_10029480 +
               *(int *)(&DAT_10027598 + (*(uint *)(&DAT_100275d8 + iVar7) | uVar9) * 4) +
               (*(int *)(&DAT_10027598 + (*(uint *)(&DAT_100275d8 + iVar10) | uVar9) * 4) +
               *(int *)(&DAT_10027598 + (*(uint *)(&DAT_100275d8 + iVar6) | uVar9) * 4) * 6) * 6;
        }
        *local_2c = PTR_DAT_100274ec[_DAT_10029480 & 0xff];
      }
      local_20 = local_20 + 1;
      local_2c = local_2c + 1;
      iVar8 = iVar8 + iVar1;
      local_28 = local_28 + iVar3;
      iVar11 = iVar11 + iVar2;
      local_24 = local_24 + iVar4;
      uVar9 = uVar9 ^ 4;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  return;
}

/* 10019560  RasterizeSpan_10019560  (inferred) */
void RasterizeSpan_10019560(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 *puVar3;
  
  uVar1 = *(undefined4 *)(DAT_100542c0 + 0x18);
  iVar2 = DAT_100542a4 - DAT_10054290;
  puVar3 = (undefined4 *)(DAT_10054288 + DAT_10054290 * 4);
  if (0 < iVar2) {
    for (; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar3 = uVar1;
      puVar3 = puVar3 + 1;
    }
  }
  return;
}

/* 10019590  RasterizeSpan_10019590  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_10019590(void)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  uint *puVar4;
  
  puVar4 = (uint *)(DAT_10054288 + DAT_10054290 * 4);
  uVar1 = *(uint *)(DAT_100542c0 + 0x18);
  uVar3 = DAT_100542a4 - DAT_10054290;
  if (((uint)puVar4 & 7) != 0) {
    *puVar4 = uVar1;
    uVar3 = uVar3 - 1;
    if (uVar3 == 0) {
      return;
    }
    puVar4 = puVar4 + 1;
  }
  iVar2 = (int)uVar3 >> 1;
  if (iVar2 != 0) {
    if ((uVar1 == 0) || (((uVar1 & 0x7ff00000) != 0 && ((uVar1 & 0x7ff00000) != 0x7ff00000)))) {
      _DAT_100568f0 = CONCAT44(uVar1,uVar1);
      do {
        *(undefined8 *)puVar4 = _DAT_100568f0;
        puVar4 = puVar4 + 2;
        iVar2 = iVar2 + -1;
      } while (iVar2 != 0);
    }
    else {
      do {
        *puVar4 = uVar1;
        puVar4[1] = uVar1;
        puVar4 = puVar4 + 2;
        iVar2 = iVar2 + -1;
      } while (iVar2 != 0);
    }
  }
  if ((uVar3 & 1) != 0) {
    *puVar4 = uVar1;
  }
  return;
}

/* 10019620  RasterizeSpan_10019620  (inferred) */
void RasterizeSpan_10019620(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint *puVar6;
  uint uVar7;
  uint uVar8;
  int local_4;
  
  puVar6 = (uint *)(DAT_10054288 + DAT_10054290 * 4);
  local_4 = DAT_100542a4 - DAT_10054290;
  iVar1 = (int)(DAT_100542a8 - DAT_10054294) / local_4;
  iVar2 = (int)(DAT_100542ac - DAT_10054298) / local_4;
  iVar3 = (DAT_100542b0 - DAT_1005429c) / local_4;
  if (DAT_10029554 == 0) {
    if (0 < local_4) {
      iVar5 = DAT_1005429c;
      uVar7 = DAT_10054294;
      uVar8 = DAT_10054298;
      do {
        iVar4 = iVar5 >> 8;
        iVar5 = iVar5 + iVar3;
        *puVar6 = iVar4 << ((byte)DAT_100542cc & 0x1f) |
                  ((int)uVar7 >> 8) << ((byte)DAT_10056398 & 0x1f) |
                  ((int)uVar8 >> 8) << ((byte)DAT_100563a0 & 0x1f);
        uVar7 = uVar7 + iVar1;
        uVar8 = uVar8 + iVar2;
        local_4 = local_4 + -1;
        puVar6 = puVar6 + 1;
      } while (local_4 != 0);
    }
  }
  else {
    iVar5 = DAT_1005429c;
    uVar7 = DAT_10054294;
    uVar8 = DAT_10054298;
    if (0 < local_4) {
      do {
        *puVar6 = iVar5 >> 8 | (uVar7 & 0xff00) << 8 | uVar8 & 0xff00;
        uVar7 = uVar7 + iVar1;
        uVar8 = uVar8 + iVar2;
        iVar5 = iVar5 + iVar3;
        local_4 = local_4 + -1;
        puVar6 = puVar6 + 1;
      } while (local_4 != 0);
      return;
    }
  }
  return;
}

/* 10019730  RasterizeSpan_10019730  (inferred) */
void RasterizeSpan_10019730(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  ushort *puVar7;
  uint uVar8;
  uint *local_1c;
  int local_18;
  int local_10;
  
  local_1c = (uint *)(DAT_10054288 + DAT_10054290 * 4);
  local_10 = DAT_100542a4 - DAT_10054290;
  puVar7 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  local_18 = DAT_100542a0;
  iVar1 = (DAT_100542b4 - DAT_100542a0) / local_10;
  iVar2 = (int)(DAT_100542a8 - DAT_10054294) / local_10;
  iVar3 = (int)(DAT_100542ac - DAT_10054298) / local_10;
  iVar4 = (DAT_100542b0 - DAT_1005429c) / local_10;
  if (DAT_10029554 == 0) {
    if (0 < local_10) {
      uVar5 = DAT_10054298;
      iVar6 = DAT_1005429c;
      uVar8 = DAT_10054294;
      do {
        if ((int)(uint)*puVar7 <= local_18 >> 0xc) {
          *puVar7 = (ushort)(local_18 >> 0xc);
          *local_1c = (iVar6 >> 8) << ((byte)DAT_100542cc & 0x1f) |
                      ((int)uVar5 >> 8) << ((byte)DAT_100563a0 & 0x1f) |
                      ((int)uVar8 >> 8) << ((byte)DAT_10056398 & 0x1f);
        }
        local_1c = local_1c + 1;
        uVar8 = uVar8 + iVar2;
        iVar6 = iVar6 + iVar4;
        uVar5 = uVar5 + iVar3;
        puVar7 = puVar7 + 1;
        local_18 = local_18 + iVar1;
        local_10 = local_10 + -1;
      } while (local_10 != 0);
    }
  }
  else if (0 < local_10) {
    uVar5 = DAT_10054298;
    iVar6 = DAT_1005429c;
    uVar8 = DAT_10054294;
    do {
      if ((int)(uint)*puVar7 <= local_18 >> 0xc) {
        *puVar7 = (ushort)(local_18 >> 0xc);
        *local_1c = iVar6 >> 8 | (uVar8 & 0xff00) << 8 | uVar5 & 0xff00;
      }
      local_1c = local_1c + 1;
      uVar8 = uVar8 + iVar2;
      iVar6 = iVar6 + iVar4;
      uVar5 = uVar5 + iVar3;
      puVar7 = puVar7 + 1;
      local_18 = local_18 + iVar1;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
    DAT_10054284 = local_18 - iVar1;
    return;
  }
  DAT_10054284 = local_18 - iVar1;
  return;
}

/* 100198f0  RasterizeSpan_100198f0  (inferred) */
void RasterizeSpan_100198f0(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  byte bVar5;
  byte bVar6;
  byte bVar7;
  int iVar8;
  int *piVar9;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  
  piVar9 = (int *)(DAT_10054288 + DAT_10054290 * 4);
  iVar8 = DAT_100542a4 - DAT_10054290;
  iVar2 = DAT_100542a8 - DAT_10054294;
  local_20 = DAT_10054294;
  local_1c = DAT_10054298;
  local_18 = DAT_1005429c;
  iVar3 = DAT_100542ac - DAT_10054298;
  iVar4 = DAT_100542b0 - DAT_1005429c;
  local_14 = DAT_10054290;
  if (DAT_10054290 < DAT_100542a4) {
    do {
      bVar5 = (byte)DAT_10056398;
      bVar6 = (byte)DAT_100563a0;
      iVar1 = *piVar9;
      bVar7 = (byte)DAT_100542cc;
      if ((iVar1 != DAT_100293ac) || (DAT_100542b8 != 0)) {
        DAT_100542b8 = 0;
        DAT_10029388 = ((int)((iVar1 >> (bVar6 & 0x1f) & DAT_10056360) * DAT_100542bc) >> 8) <<
                       (bVar6 & 0x1f) |
                       ((int)((iVar1 >> (bVar5 & 0x1f) & DAT_10056348) * DAT_100542bc) >> 8) <<
                       (bVar5 & 0x1f) |
                       ((int)((iVar1 >> (bVar7 & 0x1f) & DAT_10054014) * DAT_100542bc) >> 8) <<
                       (bVar7 & 0x1f);
        DAT_100293ac = iVar1;
      }
      *piVar9 = DAT_10029388 +
                ((local_20 >> ((char)DAT_10054010 + 8U & 0x1f)) << (bVar5 & 0x1f) |
                 (local_1c >> ((char)DAT_10054018 + 8U & 0x1f)) << (bVar6 & 0x1f) |
                (local_18 >> ((char)DAT_10052fc8 + 8U & 0x1f)) << (bVar7 & 0x1f));
      local_18 = local_18 + iVar4 / iVar8;
      piVar9 = piVar9 + 1;
      local_20 = local_20 + iVar2 / iVar8;
      local_1c = local_1c + iVar3 / iVar8;
      local_14 = local_14 + 1;
    } while (local_14 < DAT_100542a4);
  }
  return;
}

/* 10019ab0  RasterizeSpan_10019ab0  (inferred) */
void RasterizeSpan_10019ab0(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  byte bVar7;
  byte bVar8;
  byte bVar9;
  int iVar10;
  int *piVar11;
  ushort *puVar12;
  int iVar13;
  int iVar14;
  int local_24;
  int local_20;
  
  piVar11 = (int *)(DAT_10054288 + DAT_10054290 * 4);
  iVar10 = DAT_100542a4 - DAT_10054290;
  puVar12 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  local_20 = DAT_100542a0;
  iVar2 = (DAT_100542b4 - DAT_100542a0) / iVar10;
  local_24 = DAT_10054298;
  iVar3 = DAT_100542a8 - DAT_10054294;
  iVar4 = DAT_100542ac - DAT_10054298;
  iVar5 = DAT_100542b0 - DAT_1005429c;
  iVar6 = DAT_10054290;
  iVar13 = DAT_1005429c;
  iVar14 = DAT_10054294;
  if (DAT_10054290 < DAT_100542a4) {
    do {
      if ((int)(uint)*puVar12 <= local_20 >> 0xc) {
        *puVar12 = (ushort)(local_20 >> 0xc);
        bVar7 = (byte)DAT_100542cc;
        bVar8 = (byte)DAT_100563a0;
        iVar1 = *piVar11;
        bVar9 = (byte)DAT_10056398;
        if ((iVar1 != DAT_10029508) || (DAT_100542b8 != 0)) {
          DAT_100542b8 = 0;
          DAT_10029474 = ((int)((iVar1 >> (bVar7 & 0x1f) & DAT_10054014) * DAT_100542bc) >> 8) <<
                         (bVar7 & 0x1f) |
                         ((int)((iVar1 >> (bVar9 & 0x1f) & DAT_10056348) * DAT_100542bc) >> 8) <<
                         (bVar9 & 0x1f) |
                         ((int)((iVar1 >> (bVar8 & 0x1f) & DAT_10056360) * DAT_100542bc) >> 8) <<
                         (bVar8 & 0x1f);
          DAT_10029508 = iVar1;
        }
        *piVar11 = DAT_10029474 +
                   ((iVar13 >> ((char)DAT_10052fc8 + 8U & 0x1f)) << (bVar7 & 0x1f) |
                    (local_24 >> ((char)DAT_10054018 + 8U & 0x1f)) << (bVar8 & 0x1f) |
                   (iVar14 >> ((char)DAT_10054010 + 8U & 0x1f)) << (bVar9 & 0x1f));
      }
      iVar14 = iVar14 + iVar3 / iVar10;
      local_24 = local_24 + iVar4 / iVar10;
      iVar13 = iVar13 + iVar5 / iVar10;
      local_20 = local_20 + iVar2;
      puVar12 = puVar12 + 1;
      piVar11 = piVar11 + 1;
      iVar6 = iVar6 + 1;
    } while (iVar6 < DAT_100542a4);
  }
  DAT_10054284 = local_20 - iVar2;
  return;
}

/* 10019cb0  RasterizeSpan_10019cb0  (inferred) */
void RasterizeSpan_10019cb0(void)

{
  int iVar1;
  ushort *puVar2;
  undefined4 *puVar3;
  int iVar4;
  int iVar5;
  
  puVar3 = (undefined4 *)(DAT_10054288 + DAT_10054290 * 4);
  iVar5 = DAT_100542a4 - DAT_10054290;
  puVar2 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  iVar1 = (DAT_100542b4 - DAT_100542a0) / iVar5;
  iVar4 = DAT_100542a0;
  if (0 < iVar5) {
    do {
      if ((int)(uint)*puVar2 <= iVar4 >> 0xc) {
        *puVar2 = (ushort)(iVar4 >> 0xc);
        *puVar3 = *(undefined4 *)(DAT_100542c0 + 0x18);
      }
      puVar2 = puVar2 + 1;
      puVar3 = puVar3 + 1;
      iVar4 = iVar4 + iVar1;
      iVar5 = iVar5 + -1;
    } while (iVar5 != 0);
  }
  DAT_10054284 = iVar4 - iVar1;
  return;
}

/* 10019d20  RasterizeSpan_10019d20  (inferred) */
void RasterizeSpan_10019d20(void)

{
  int iVar1;
  int *piVar2;
  int local_4;
  
  local_4 = DAT_100542a4 - DAT_10054290;
  if (0 < local_4) {
    piVar2 = (int *)(DAT_10054288 + DAT_10054290 * 4);
    do {
      iVar1 = *piVar2;
      if ((iVar1 != DAT_100293bc) || (DAT_100542b8 != 0)) {
        DAT_100542b8 = 0;
        DAT_10029364 = ((int)((iVar1 >> ((byte)DAT_100542cc & 0x1f) & DAT_10054014) * DAT_100542bc)
                       >> 8) << ((byte)DAT_100542cc & 0x1f) |
                       ((int)((iVar1 >> ((byte)DAT_10056398 & 0x1f) & DAT_10056348) * DAT_100542bc)
                       >> 8) << ((byte)DAT_10056398 & 0x1f) |
                       ((int)((iVar1 >> ((byte)DAT_100563a0 & 0x1f) & DAT_10056360) * DAT_100542bc)
                       >> 8) << ((byte)DAT_100563a0 & 0x1f);
        DAT_100293bc = iVar1;
      }
      *piVar2 = *(int *)(DAT_100542c0 + 0x18) + DAT_10029364;
      local_4 = local_4 + -1;
      piVar2 = piVar2 + 1;
    } while (local_4 != 0);
  }
  return;
}

/* 10019df0  RasterizeSpan_10019df0  (inferred) */
void RasterizeSpan_10019df0(void)

{
  int iVar1;
  int iVar2;
  ushort *puVar3;
  int *piVar4;
  int iVar5;
  int iVar6;
  
  puVar3 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  piVar4 = (int *)(DAT_10054288 + DAT_10054290 * 4);
  iVar1 = (DAT_100542b4 - DAT_100542a0) / (DAT_100542a4 - DAT_10054290);
  iVar2 = DAT_10054290;
  iVar5 = DAT_100542a4;
  iVar6 = DAT_100542a0;
  if (DAT_10054290 < DAT_100542a4) {
    do {
      if ((int)(uint)*puVar3 <= iVar6 >> 0xc) {
        *puVar3 = (ushort)(iVar6 >> 0xc);
        iVar5 = *piVar4;
        if ((iVar5 != DAT_100294d8) || (DAT_100542b8 != 0)) {
          DAT_100542b8 = 0;
          DAT_10029394 = ((int)((iVar5 >> ((byte)DAT_100563a0 & 0x1f) & DAT_10056360) * DAT_100542bc
                               ) >> 8) << ((byte)DAT_100563a0 & 0x1f) |
                         ((int)((iVar5 >> ((byte)DAT_10056398 & 0x1f) & DAT_10056348) * DAT_100542bc
                               ) >> 8) << ((byte)DAT_10056398 & 0x1f) |
                         ((int)((iVar5 >> ((byte)DAT_100542cc & 0x1f) & DAT_10054014) * DAT_100542bc
                               ) >> 8) << ((byte)DAT_100542cc & 0x1f);
          DAT_100294d8 = iVar5;
        }
        *piVar4 = *(int *)(DAT_100542c0 + 0x18) + DAT_10029394;
        iVar5 = DAT_100542a4;
      }
      puVar3 = puVar3 + 1;
      piVar4 = piVar4 + 1;
      iVar6 = iVar6 + iVar1;
      iVar2 = iVar2 + 1;
    } while (iVar2 < iVar5);
  }
  DAT_10054284 = iVar6 - iVar1;
  return;
}

/* 10019f30  RasterizeSpan_10019f30  (inferred) */
void RasterizeSpan_10019f30(void)

{
  undefined1 uVar1;
  byte bVar2;
  undefined2 uVar3;
  int iVar4;
  int *piVar5;
  uint uVar6;
  int iVar7;
  
  uVar6 = DAT_100542a4 - DAT_10054290;
  uVar3 = *(undefined2 *)(DAT_100542c0 + 0x18);
  uVar1 = *(undefined1 *)(DAT_100542c0 + 0x1a);
  for (piVar5 = (int *)(DAT_10054288 + DAT_10054290 * 3);
      (0 < (int)uVar6 && (((uint)piVar5 & 3) != 0)); piVar5 = (int *)((int)piVar5 + 3)) {
    *(undefined2 *)piVar5 = uVar3;
    *(undefined1 *)((int)piVar5 + 2) = uVar1;
    uVar6 = uVar6 - 1;
  }
  iVar7 = (int)uVar6 >> 2;
  if (0 < iVar7) {
    iVar4 = *(int *)(DAT_100542c0 + 0x18);
    bVar2 = *(byte *)(DAT_100542c0 + 0x1a);
    do {
      *piVar5 = iVar4 * 0x1000001;
      piVar5[1] = iVar4 * 0x10000 + (iVar4 >> 8);
      piVar5[2] = (uint)bVar2 + iVar4 * 0x100;
      piVar5 = piVar5 + 3;
      iVar7 = iVar7 + -1;
    } while (iVar7 != 0);
  }
  for (uVar6 = uVar6 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
    *(undefined2 *)piVar5 = uVar3;
    *(undefined1 *)((int)piVar5 + 2) = uVar1;
    piVar5 = (int *)((int)piVar5 + 3);
  }
  return;
}

/* 10019ff0  RasterizeSpan_10019ff0  (inferred) */
void RasterizeSpan_10019ff0(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  undefined2 *puVar7;
  int iVar8;
  int local_c;
  undefined1 uStack_6;
  
  puVar7 = (undefined2 *)(DAT_10054288 + DAT_10054290 * 3);
  local_c = DAT_100542a4 - DAT_10054290;
  iVar1 = (DAT_100542a8 - DAT_10054294) / local_c;
  iVar2 = (DAT_100542ac - DAT_10054298) / local_c;
  iVar3 = (DAT_100542b0 - DAT_1005429c) / local_c;
  if (DAT_10029554 == 0) {
    if (0 < local_c) {
      iVar5 = DAT_10054298;
      iVar6 = DAT_1005429c;
      iVar8 = DAT_10054294;
      do {
        uVar4 = (iVar8 >> 8) << ((byte)DAT_10056398 & 0x1f) |
                (iVar5 >> 8) << ((byte)DAT_100563a0 & 0x1f) |
                (iVar6 >> 8) << ((byte)DAT_100542cc & 0x1f);
        *puVar7 = (short)uVar4;
        uStack_6 = (undefined1)(uVar4 >> 0x10);
        *(undefined1 *)(puVar7 + 1) = uStack_6;
        iVar8 = iVar8 + iVar1;
        iVar5 = iVar5 + iVar2;
        iVar6 = iVar6 + iVar3;
        local_c = local_c + -1;
        puVar7 = (undefined2 *)((int)puVar7 + 3);
      } while (local_c != 0);
    }
  }
  else {
    iVar5 = DAT_10054298;
    iVar6 = DAT_1005429c;
    iVar8 = DAT_10054294;
    if (0 < local_c) {
      do {
        *(char *)puVar7 = (char)((uint)iVar6 >> 8);
        *(char *)((int)puVar7 + 1) = (char)((uint)iVar5 >> 8);
        *(char *)(puVar7 + 1) = (char)((uint)iVar8 >> 8);
        iVar8 = iVar8 + iVar1;
        iVar5 = iVar5 + iVar2;
        iVar6 = iVar6 + iVar3;
        local_c = local_c + -1;
        puVar7 = (undefined2 *)((int)puVar7 + 3);
      } while (local_c != 0);
      return;
    }
  }
  return;
}

/* 1001a100  RasterizeSpan_1001a100  (inferred) */
void RasterizeSpan_1001a100(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined2 *puVar8;
  ushort *puVar9;
  int local_20;
  int local_1c;
  int local_14;
  undefined1 uStack_2;
  
  puVar8 = (undefined2 *)(DAT_10054288 + DAT_10054290 * 3);
  local_14 = DAT_100542a4 - DAT_10054290;
  puVar9 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  local_1c = DAT_100542a0;
  iVar1 = (DAT_100542b4 - DAT_100542a0) / local_14;
  local_20 = DAT_1005429c;
  iVar2 = (DAT_100542a8 - DAT_10054294) / local_14;
  iVar3 = (DAT_100542ac - DAT_10054298) / local_14;
  iVar4 = (DAT_100542b0 - DAT_1005429c) / local_14;
  if (DAT_10029554 == 0) {
    if (0 < local_14) {
      iVar6 = DAT_10054294;
      iVar7 = DAT_10054298;
      do {
        if ((int)(uint)*puVar9 <= local_1c >> 0xc) {
          *puVar9 = (ushort)(local_1c >> 0xc);
          uVar5 = (iVar6 >> 8) << ((byte)DAT_10056398 & 0x1f) |
                  (local_20 >> 8) << ((byte)DAT_100542cc & 0x1f) |
                  (iVar7 >> 8) << ((byte)DAT_100563a0 & 0x1f);
          *puVar8 = (short)uVar5;
          uStack_2 = (undefined1)(uVar5 >> 0x10);
          *(undefined1 *)(puVar8 + 1) = uStack_2;
        }
        iVar6 = iVar6 + iVar2;
        iVar7 = iVar7 + iVar3;
        local_20 = local_20 + iVar4;
        local_1c = local_1c + iVar1;
        puVar9 = puVar9 + 1;
        puVar8 = (undefined2 *)((int)puVar8 + 3);
        local_14 = local_14 + -1;
      } while (local_14 != 0);
    }
  }
  else if (0 < local_14) {
    iVar6 = DAT_10054294;
    iVar7 = DAT_10054298;
    do {
      if ((int)(uint)*puVar9 <= local_1c >> 0xc) {
        *puVar9 = (ushort)(local_1c >> 0xc);
        *(char *)puVar8 = (char)((uint)local_20 >> 8);
        *(char *)((int)puVar8 + 1) = (char)((uint)iVar7 >> 8);
        *(char *)(puVar8 + 1) = (char)((uint)iVar6 >> 8);
      }
      iVar6 = iVar6 + iVar2;
      iVar7 = iVar7 + iVar3;
      local_20 = local_20 + iVar4;
      puVar9 = puVar9 + 1;
      puVar8 = (undefined2 *)((int)puVar8 + 3);
      local_1c = local_1c + iVar1;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
    DAT_10054284 = local_1c - iVar1;
    return;
  }
  DAT_10054284 = local_1c - iVar1;
  return;
}

/* 1001a2d0  RasterizeSpan_1001a2d0  (inferred) */
void RasterizeSpan_1001a2d0(void)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  byte bVar5;
  byte bVar6;
  byte bVar7;
  int iVar8;
  uint *puVar9;
  int iVar10;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  undefined1 uStack_e;
  
  puVar9 = (uint *)(DAT_10054288 + DAT_10054290 * 3);
  iVar8 = DAT_100542a4 - DAT_10054290;
  iVar2 = DAT_100542a8 - DAT_10054294;
  local_20 = DAT_10054294;
  local_1c = DAT_10054298;
  local_18 = DAT_1005429c;
  iVar3 = DAT_100542ac - DAT_10054298;
  iVar4 = DAT_100542b0 - DAT_1005429c;
  local_14 = DAT_10054290;
  if (DAT_10054290 < DAT_100542a4) {
    do {
      bVar5 = (byte)DAT_10056398;
      bVar6 = (byte)DAT_100563a0;
      uVar1 = *puVar9;
      bVar7 = (byte)DAT_100542cc;
      if (((uVar1 & 0xffffff) != DAT_100293e8) || (DAT_100542b8 != 0)) {
        DAT_100542b8 = 0;
        DAT_100293d0 = ((int)(((int)uVar1 >> (bVar6 & 0x1f) & DAT_10056360) * DAT_100542bc) >> 8) <<
                       (bVar6 & 0x1f) |
                       ((int)(((int)uVar1 >> (bVar5 & 0x1f) & DAT_10056348) * DAT_100542bc) >> 8) <<
                       (bVar5 & 0x1f) |
                       ((int)(((int)uVar1 >> (bVar7 & 0x1f) & DAT_10054014) * DAT_100542bc) >> 8) <<
                       (bVar7 & 0x1f);
        DAT_100293e8 = uVar1;
      }
      iVar10 = ((local_20 >> ((char)DAT_10054010 + 8U & 0x1f)) << (bVar5 & 0x1f) |
                (local_1c >> ((char)DAT_10054018 + 8U & 0x1f)) << (bVar6 & 0x1f) |
               (local_18 >> ((char)DAT_10052fc8 + 8U & 0x1f)) << (bVar7 & 0x1f)) + DAT_100293d0;
      uStack_e = (undefined1)((uint)iVar10 >> 0x10);
      *(short *)puVar9 = (short)iVar10;
      *(undefined1 *)((int)puVar9 + 2) = uStack_e;
      local_1c = local_1c + iVar3 / iVar8;
      puVar9 = (uint *)((int)puVar9 + 3);
      local_20 = local_20 + iVar2 / iVar8;
      local_18 = local_18 + iVar4 / iVar8;
      local_14 = local_14 + 1;
    } while (local_14 < DAT_100542a4);
  }
  return;
}

/* 1001a4a0  RasterizeSpan_1001a4a0  (inferred) */
void RasterizeSpan_1001a4a0(void)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  byte bVar7;
  byte bVar8;
  byte bVar9;
  int iVar10;
  uint *puVar11;
  ushort *puVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int local_28;
  int local_24;
  undefined1 uStack_e;
  
  puVar11 = (uint *)(DAT_10054288 + DAT_10054290 * 3);
  iVar10 = DAT_100542a4 - DAT_10054290;
  puVar12 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  local_24 = DAT_100542a0;
  iVar2 = (DAT_100542b4 - DAT_100542a0) / iVar10;
  local_28 = DAT_10054298;
  iVar3 = DAT_100542a8 - DAT_10054294;
  iVar4 = DAT_100542ac - DAT_10054298;
  iVar5 = DAT_100542b0 - DAT_1005429c;
  iVar6 = DAT_10054290;
  iVar14 = DAT_1005429c;
  iVar15 = DAT_10054294;
  if (DAT_10054290 < DAT_100542a4) {
    do {
      if ((int)(uint)*puVar12 <= local_24 >> 0xc) {
        *puVar12 = (ushort)(local_24 >> 0xc);
        bVar7 = (byte)DAT_100542cc;
        bVar8 = (byte)DAT_100563a0;
        uVar1 = *puVar11;
        bVar9 = (byte)DAT_10056398;
        if (((uVar1 & 0xffffff) != DAT_10029370) || (DAT_100542b8 != 0)) {
          DAT_100542b8 = 0;
          DAT_100293e4 = ((int)(((int)uVar1 >> (bVar8 & 0x1f) & DAT_10056360) * DAT_100542bc) >> 8)
                         << (bVar8 & 0x1f) |
                         ((int)(((int)uVar1 >> (bVar9 & 0x1f) & DAT_10056348) * DAT_100542bc) >> 8)
                         << (bVar9 & 0x1f) |
                         ((int)(((int)uVar1 >> (bVar7 & 0x1f) & DAT_10054014) * DAT_100542bc) >> 8)
                         << (bVar7 & 0x1f);
          DAT_10029370 = uVar1;
        }
        iVar13 = ((iVar14 >> ((char)DAT_10052fc8 + 8U & 0x1f)) << (bVar7 & 0x1f) |
                  (local_28 >> ((char)DAT_10054018 + 8U & 0x1f)) << (bVar8 & 0x1f) |
                 (iVar15 >> ((char)DAT_10054010 + 8U & 0x1f)) << (bVar9 & 0x1f)) + DAT_100293e4;
        uStack_e = (undefined1)((uint)iVar13 >> 0x10);
        *(short *)puVar11 = (short)iVar13;
        *(undefined1 *)((int)puVar11 + 2) = uStack_e;
      }
      iVar15 = iVar15 + iVar3 / iVar10;
      local_28 = local_28 + iVar4 / iVar10;
      iVar14 = iVar14 + iVar5 / iVar10;
      puVar12 = puVar12 + 1;
      puVar11 = (uint *)((int)puVar11 + 3);
      local_24 = local_24 + iVar2;
      iVar6 = iVar6 + 1;
    } while (iVar6 < DAT_100542a4);
  }
  DAT_10054284 = local_24 - iVar2;
  return;
}

/* 1001a6c0  RasterizeSpan_1001a6c0  (inferred) */
void RasterizeSpan_1001a6c0(void)

{
  undefined1 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 *puVar4;
  int iVar5;
  ushort *puVar6;
  int iVar7;
  
  puVar4 = (undefined2 *)(DAT_10054288 + DAT_10054290 * 3);
  uVar2 = *(undefined2 *)(DAT_100542c0 + 0x18);
  uVar1 = *(undefined1 *)(DAT_100542c0 + 0x1a);
  iVar7 = DAT_100542a4 - DAT_10054290;
  puVar6 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  iVar3 = (DAT_100542b4 - DAT_100542a0) / iVar7;
  iVar5 = DAT_100542a0;
  if (0 < iVar7) {
    do {
      if ((int)(uint)*puVar6 <= iVar5 >> 0xc) {
        *puVar6 = (ushort)(iVar5 >> 0xc);
        *puVar4 = uVar2;
        *(undefined1 *)(puVar4 + 1) = uVar1;
      }
      puVar6 = puVar6 + 1;
      puVar4 = (undefined2 *)((int)puVar4 + 3);
      iVar5 = iVar5 + iVar3;
      iVar7 = iVar7 + -1;
    } while (iVar7 != 0);
  }
  DAT_10054284 = iVar5 - iVar3;
  return;
}

/* 1001a750  RasterizeSpan_1001a750  (inferred) */
void RasterizeSpan_1001a750(void)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  uint *puVar4;
  undefined1 uStack_2;
  
  puVar4 = (uint *)(DAT_10054288 + DAT_10054290 * 3);
  iVar3 = DAT_10054290;
  if (DAT_10054290 < DAT_100542a4) {
    do {
      uVar1 = *puVar4;
      if (((uVar1 & 0xffffff) != DAT_100294f0) || (DAT_100542b8 != 0)) {
        DAT_100542b8 = 0;
        DAT_1002935c = ((int)(((int)uVar1 >> ((byte)DAT_10056398 & 0x1f) & DAT_10056348) *
                             DAT_100542bc) >> 8) << ((byte)DAT_10056398 & 0x1f) |
                       ((int)(((int)uVar1 >> ((byte)DAT_100563a0 & 0x1f) & DAT_10056360) *
                             DAT_100542bc) >> 8) << ((byte)DAT_100563a0 & 0x1f) |
                       ((int)(((int)uVar1 >> ((byte)DAT_100542cc & 0x1f) & DAT_10054014) *
                             DAT_100542bc) >> 8) << ((byte)DAT_100542cc & 0x1f);
        DAT_100294f0 = uVar1;
      }
      iVar2 = *(int *)(DAT_100542c0 + 0x18) + DAT_1002935c;
      iVar3 = iVar3 + 1;
      *(short *)puVar4 = (short)iVar2;
      uStack_2 = (undefined1)((uint)iVar2 >> 0x10);
      *(undefined1 *)((int)puVar4 + 2) = uStack_2;
      puVar4 = (uint *)((int)puVar4 + 3);
    } while (iVar3 < DAT_100542a4);
  }
  return;
}

/* 1001a850  RasterizeSpan_1001a850  (inferred) */
void RasterizeSpan_1001a850(void)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint *puVar6;
  ushort *local_c;
  undefined1 uStack_6;
  
  puVar6 = (uint *)(DAT_10054288 + DAT_10054290 * 3);
  local_c = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  iVar2 = (DAT_100542b4 - DAT_100542a0) / (DAT_100542a4 - DAT_10054290);
  iVar3 = DAT_100542a0;
  iVar5 = DAT_10054290;
  iVar4 = DAT_100542a4;
  if (DAT_10054290 < DAT_100542a4) {
    do {
      if ((int)(uint)*local_c <= iVar3 >> 0xc) {
        *local_c = (ushort)(iVar3 >> 0xc);
        uVar1 = *puVar6;
        if (((uVar1 & 0xffffff) != DAT_10029358) || (DAT_100542b8 != 0)) {
          DAT_100542b8 = 0;
          DAT_100294c4 = ((int)(((int)uVar1 >> ((byte)DAT_100542cc & 0x1f) & DAT_10054014) *
                               DAT_100542bc) >> 8) << ((byte)DAT_100542cc & 0x1f) |
                         ((int)(((int)uVar1 >> ((byte)DAT_100563a0 & 0x1f) & DAT_10056360) *
                               DAT_100542bc) >> 8) << ((byte)DAT_100563a0 & 0x1f) |
                         ((int)(((int)uVar1 >> ((byte)DAT_10056398 & 0x1f) & DAT_10056348) *
                               DAT_100542bc) >> 8) << ((byte)DAT_10056398 & 0x1f);
          DAT_10029358 = uVar1;
        }
        iVar4 = *(int *)(DAT_100542c0 + 0x18) + DAT_100294c4;
        *(short *)puVar6 = (short)iVar4;
        uStack_6 = (undefined1)((uint)iVar4 >> 0x10);
        *(undefined1 *)((int)puVar6 + 2) = uStack_6;
        iVar4 = DAT_100542a4;
      }
      local_c = local_c + 1;
      puVar6 = (uint *)((int)puVar6 + 3);
      iVar3 = iVar3 + iVar2;
      iVar5 = iVar5 + 1;
    } while (iVar5 < iVar4);
  }
  DAT_10054284 = iVar3 - iVar2;
  return;
}

/* 1001a9b0  RasterizeSpan_1001a9b0  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_1001a9b0(void)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  undefined2 uVar6;
  undefined8 *puVar7;
  
  puVar7 = (undefined8 *)(DAT_10054288 + DAT_10054290 * 2);
  if ((_DAT_10054140 & 0x2000) == 0) {
    iVar2 = (uint)*DAT_100542c0 * 0x10001;
  }
  else {
    iVar2 = *(int *)(DAT_100542c0 + (DAT_10054280 & 1) * 2 + 1);
  }
  uVar5 = DAT_100542a4 - DAT_10054290;
  uVar3 = (uint)puVar7 & 7;
  uVar1 = (undefined2)iVar2;
  uVar6 = (undefined2)((uint)iVar2 >> 0x10);
  if (uVar3 != 0) {
    if (uVar3 == 2) {
      *(undefined2 *)puVar7 = uVar6;
      uVar5 = uVar5 - 1;
      if (uVar5 == 0) {
        return;
      }
      puVar7 = (undefined8 *)((int)puVar7 + 2);
      uVar3 = 4;
    }
    if (uVar3 == 4) {
      *(undefined2 *)puVar7 = uVar1;
      uVar5 = uVar5 - 1;
      if (uVar5 == 0) {
        return;
      }
      puVar7 = (undefined8 *)((int)puVar7 + 2);
    }
    *(undefined2 *)puVar7 = uVar6;
    uVar5 = uVar5 - 1;
    if (uVar5 == 0) {
      return;
    }
    puVar7 = (undefined8 *)((int)puVar7 + 2);
  }
  iVar4 = (int)uVar5 >> 2;
  if (iVar4 != 0) {
    do {
      *puVar7 = CONCAT44(iVar2,iVar2);
      puVar7 = puVar7 + 1;
      iVar4 = iVar4 + -1;
    } while (iVar4 != 0);
  }
  uVar5 = uVar5 & 3;
  if (((uVar5 != 0) && (*(undefined2 *)puVar7 = uVar1, uVar5 != 1)) &&
     (*(undefined2 *)((int)puVar7 + 2) = uVar6, uVar5 != 2)) {
    *(undefined2 *)((int)puVar7 + 4) = uVar1;
  }
  return;
}

/* 1001aa70  RasterizeSpan_1001aa70  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_1001aa70(void)

{
  undefined4 in_EAX;
  uint uVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  undefined8 *puVar6;
  
  puVar6 = (undefined8 *)(DAT_10054288 + DAT_10054290);
  if ((_DAT_10054140 & 0x2000) == 0) {
    uVar1 = (uint)CONCAT11(*DAT_100542c0,*DAT_100542c0);
  }
  else {
    uVar1 = CONCAT22((short)((uint)in_EAX >> 0x10),
                     CONCAT11(DAT_100542c0[(DAT_10054280 & 1) * 4 + 4],
                              DAT_100542c0[(DAT_10054280 & 1) * 4 + 2]));
  }
  uVar1 = uVar1 * 0x10001;
  uVar4 = DAT_100542a4 - DAT_10054290;
  if (((uint)puVar6 & 7) != 0) {
    uVar2 = -(((uint)puVar6 & 7) - 8);
    uVar5 = uVar1;
    if ((uVar2 & 1) == 0) goto LAB_1001aad9;
    do {
      uVar5 = uVar5 >> 8 | uVar5 << 0x18;
LAB_1001aad9:
      *(char *)puVar6 = (char)uVar5;
      uVar4 = uVar4 - 1;
      if (uVar4 == 0) {
        return;
      }
      puVar6 = (undefined8 *)((int)puVar6 + 1);
      uVar2 = uVar2 - 1;
    } while (uVar2 != 0);
  }
  iVar3 = (int)uVar4 >> 3;
  if (iVar3 != 0) {
    do {
      *puVar6 = CONCAT44(uVar1,uVar1);
      puVar6 = puVar6 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  for (uVar4 = uVar4 & 7; uVar4 != 0; uVar4 = uVar4 - 1) {
    *(char *)puVar6 = (char)uVar1;
    puVar6 = (undefined8 *)((int)puVar6 + 1);
    uVar1 = uVar1 >> 8 | uVar1 << 0x18;
  }
  return;
}

/* 1001ab20  RasterizeSpan_1001ab20  (inferred) */
void RasterizeSpan_1001ab20(void)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined8 *puVar4;
  
  puVar4 = (undefined8 *)(DAT_10054288 + DAT_10054290 * 4);
  uVar1 = *(undefined4 *)(DAT_100542c0 + 0x18);
  uVar3 = DAT_100542a4 - DAT_10054290;
  if (((uint)puVar4 & 7) != 0) {
    *(undefined4 *)puVar4 = uVar1;
    uVar3 = uVar3 - 1;
    if (uVar3 == 0) {
      return;
    }
    puVar4 = (undefined8 *)((int)puVar4 + 4);
  }
  iVar2 = (int)uVar3 >> 1;
  if (iVar2 != 0) {
    do {
      *puVar4 = CONCAT44(uVar1,uVar1);
      puVar4 = puVar4 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  if ((uVar3 & 1) != 0) {
    *(undefined4 *)puVar4 = uVar1;
  }
  return;
}

/* 1001ab80  RasterizeSpan_1001ab80  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RasterizeSpan_1001ab80(void)

{
  ulonglong uVar1;
  undefined8 *puVar2;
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
  ulonglong *puVar13;
  ulonglong uVar14;
  ulonglong uVar15;
  ulonglong uVar16;
  ulonglong uVar17;
  undefined8 uVar18;
  ulonglong uVar19;
  ulonglong uVar20;
  
  uVar1 = DAT_10056320;
  puVar13 = (ulonglong *)(DAT_10054288 + DAT_10054290 * 2);
  uVar9 = DAT_100542a4 - DAT_10054290;
  puVar2 = &DAT_10028608;
  if (((_DAT_10054140 & 0x2000) != 0) && (puVar2 = &DAT_100285d8, (DAT_10054280 & 1) != 0)) {
    puVar2 = &DAT_100285f0;
  }
  DAT_10052fd8 = *puVar2;
  DAT_10052fd0 = puVar2[1];
  DAT_10052fe0 = puVar2[2];
  _DAT_100542c4 = 0;
  if (DAT_100542a8 - DAT_10054294 != 0) {
    _DAT_100542c4 = (int)(DAT_100542a8 - DAT_10054294) / (int)uVar9;
  }
  uVar18 = CONCAT44(_DAT_100542c4 * 4,_DAT_100542c4 * 4);
  DAT_10054020 = packssdw(uVar18,uVar18);
  _DAT_10052ffc = 0;
  if (DAT_100542ac - DAT_10054298 != 0) {
    _DAT_10052ffc = (int)(DAT_100542ac - DAT_10054298) / (int)uVar9;
  }
  uVar18 = CONCAT44(_DAT_10052ffc * 4,_DAT_10052ffc * 4);
  DAT_100567c8 = packssdw(uVar18,uVar18);
  _DAT_100568e8 = 0;
  if (DAT_100542b0 - DAT_1005429c != 0) {
    _DAT_100568e8 = (int)(DAT_100542b0 - DAT_1005429c) / (int)uVar9;
  }
  uVar18 = CONCAT44(_DAT_100568e8 * 4,_DAT_100568e8 * 4);
  DAT_10056358 = packssdw(uVar18,uVar18);
  uVar3 = DAT_10054294;
  uVar6 = DAT_10054298;
  uVar10 = DAT_1005429c;
  for (uVar5 = ((uint)puVar13 & 7) >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
    uVar3 = uVar3 - _DAT_100542c4;
    uVar6 = uVar6 - _DAT_10052ffc;
    uVar10 = uVar10 - _DAT_100568e8;
  }
  uVar5 = (uVar3 & 0xffff) + _DAT_100542c4 & 0xffff;
  uVar7 = (uVar6 & 0xffff) + _DAT_10052ffc & 0xffff;
  uVar11 = (uVar10 & 0xffff) + _DAT_100568e8 & 0xffff;
  uVar4 = uVar5 + _DAT_100542c4 & 0xffff;
  uVar8 = uVar7 + _DAT_10052ffc & 0xffff;
  uVar12 = uVar11 + _DAT_100568e8 & 0xffff;
  uVar14 = (ulonglong)(uVar3 & 0xffff) | (ulonglong)uVar5 << 0x10 | (ulonglong)uVar4 << 0x20 |
           (ulonglong)(uVar4 + _DAT_100542c4) << 0x30;
  uVar15 = (ulonglong)(uVar6 & 0xffff) | (ulonglong)uVar7 << 0x10 | (ulonglong)uVar8 << 0x20 |
           (ulonglong)(uVar8 + _DAT_10052ffc) << 0x30;
  uVar16 = (ulonglong)(uVar10 & 0xffff) | (ulonglong)uVar11 << 0x10 | (ulonglong)uVar12 << 0x20 |
           (ulonglong)(uVar12 + _DAT_100568e8) << 0x30;
  uVar5 = ((uint)puVar13 & 7) >> 1;
  if (uVar5 == 0) goto LAB_1001ae7f;
  while( true ) {
    uVar17 = uVar14 & _DAT_10056300;
    uVar17 = paddusw(CONCAT26(-(ushort)((short)((ulonglong)DAT_10052fd8 >> 0x30) <
                                       (short)(uVar17 >> 0x30)),
                              CONCAT24(-(ushort)((short)((ulonglong)DAT_10052fd8 >> 0x20) <
                                                (short)(uVar17 >> 0x20)),
                                       CONCAT22(-(ushort)((short)((ulonglong)DAT_10052fd8 >> 0x10) <
                                                         (short)(uVar17 >> 0x10)),
                                                -(ushort)((short)DAT_10052fd8 < (short)uVar17)))) &
                     _DAT_100562f8,uVar14);
    uVar17 = uVar17 & _DAT_10056310;
    uVar19 = uVar15 & uVar1;
    uVar19 = paddusw(CONCAT26(-(ushort)((short)((ulonglong)DAT_10052fd0 >> 0x30) <
                                       (short)(uVar19 >> 0x30)),
                              CONCAT24(-(ushort)((short)((ulonglong)DAT_10052fd0 >> 0x20) <
                                                (short)(uVar19 >> 0x20)),
                                       CONCAT22(-(ushort)((short)((ulonglong)DAT_10052fd0 >> 0x10) <
                                                         (short)(uVar19 >> 0x10)),
                                                -(ushort)((short)DAT_10052fd0 < (short)uVar19)))) &
                     _DAT_10056340,uVar15);
    uVar19 = uVar19 & _DAT_10056330;
    uVar20 = uVar16 & _DAT_10056328;
    uVar20 = paddusw(CONCAT26(-(ushort)((short)((ulonglong)DAT_10052fe0 >> 0x30) <
                                       (short)(uVar20 >> 0x30)),
                              CONCAT24(-(ushort)((short)((ulonglong)DAT_10052fe0 >> 0x20) <
                                                (short)(uVar20 >> 0x20)),
                                       CONCAT22(-(ushort)((short)((ulonglong)DAT_10052fe0 >> 0x10) <
                                                         (short)(uVar20 >> 0x10)),
                                                -(ushort)((short)DAT_10052fe0 < (short)uVar20)))) &
                     _DAT_10056318,uVar16);
    uVar20 = uVar20 & _DAT_10056338;
    uVar14 = CONCAT26((short)(uVar14 >> 0x30) + (short)((ulonglong)DAT_10054020 >> 0x30),
                      CONCAT24((short)(uVar14 >> 0x20) + (short)((ulonglong)DAT_10054020 >> 0x20),
                               CONCAT22((short)(uVar14 >> 0x10) +
                                        (short)((ulonglong)DAT_10054020 >> 0x10),
                                        (short)uVar14 + (short)DAT_10054020)));
    uVar15 = CONCAT26((short)(uVar15 >> 0x30) + (short)((ulonglong)DAT_100567c8 >> 0x30),
                      CONCAT24((short)(uVar15 >> 0x20) + (short)((ulonglong)DAT_100567c8 >> 0x20),
                               CONCAT22((short)(uVar15 >> 0x10) +
                                        (short)((ulonglong)DAT_100567c8 >> 0x10),
                                        (short)uVar15 + (short)DAT_100567c8)));
    uVar17 = CONCAT26((ushort)(uVar17 >> 0x30) >> _DAT_100542d0,
                      CONCAT24((ushort)(uVar17 >> 0x20) >> _DAT_100542d0,
                               CONCAT22((ushort)(uVar17 >> 0x10) >> _DAT_100542d0,
                                        (ushort)uVar17 >> _DAT_100542d0))) |
             CONCAT26((ushort)(uVar19 >> 0x30) >> _DAT_100542d8,
                      CONCAT24((ushort)(uVar19 >> 0x20) >> _DAT_100542d8,
                               CONCAT22((ushort)(uVar19 >> 0x10) >> _DAT_100542d8,
                                        (ushort)uVar19 >> _DAT_100542d8))) |
             CONCAT26((ushort)(uVar20 >> 0x30) >> _DAT_100562e0,
                      CONCAT24((ushort)(uVar20 >> 0x20) >> _DAT_100562e0,
                               CONCAT22((ushort)(uVar20 >> 0x10) >> _DAT_100562e0,
                                        (ushort)uVar20 >> _DAT_100562e0)));
    uVar16 = CONCAT26((short)(uVar16 >> 0x30) + (short)((ulonglong)DAT_10056358 >> 0x30),
                      CONCAT24((short)(uVar16 >> 0x20) + (short)((ulonglong)DAT_10056358 >> 0x20),
                               CONCAT22((short)(uVar16 >> 0x10) +
                                        (short)((ulonglong)DAT_10056358 >> 0x10),
                                        (short)uVar16 + (short)DAT_10056358)));
    if (uVar5 != 3) {
      if (uVar5 != 2) {
        if (uVar5 != 1) {
          *(short *)puVar13 = (short)uVar17;
          puVar13 = (ulonglong *)((int)puVar13 + 2);
          uVar9 = uVar9 - 1;
          if (uVar9 == 0) {
            return;
          }
        }
        *(short *)puVar13 = (short)(uVar17 >> 0x10);
        puVar13 = (ulonglong *)((int)puVar13 + 2);
        uVar9 = uVar9 - 1;
        if (uVar9 == 0) {
          return;
        }
      }
      *(short *)puVar13 = (short)(uVar17 >> 0x20);
      puVar13 = (ulonglong *)((int)puVar13 + 2);
      uVar9 = uVar9 - 1;
      if (uVar9 == 0) {
        return;
      }
    }
    *(short *)puVar13 = (short)(uVar17 >> 0x30);
    puVar13 = (ulonglong *)((int)puVar13 + 2);
    uVar9 = uVar9 - 1;
    if (uVar9 == 0) {
      return;
    }
LAB_1001ae7f:
    for (uVar5 = uVar9 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
      uVar17 = uVar14 & _DAT_10056300;
      uVar17 = paddusw(CONCAT26(-(ushort)((short)((ulonglong)DAT_10052fd8 >> 0x30) <
                                         (short)(uVar17 >> 0x30)),
                                CONCAT24(-(ushort)((short)((ulonglong)DAT_10052fd8 >> 0x20) <
                                                  (short)(uVar17 >> 0x20)),
                                         CONCAT22(-(ushort)((short)((ulonglong)DAT_10052fd8 >> 0x10)
                                                           < (short)(uVar17 >> 0x10)),
                                                  -(ushort)((short)DAT_10052fd8 < (short)uVar17))))
                       & _DAT_100562f8,uVar14);
      uVar17 = uVar17 & _DAT_10056310;
      uVar19 = uVar15 & uVar1;
      uVar19 = paddusw(CONCAT26(-(ushort)((short)((ulonglong)DAT_10052fd0 >> 0x30) <
                                         (short)(uVar19 >> 0x30)),
                                CONCAT24(-(ushort)((short)((ulonglong)DAT_10052fd0 >> 0x20) <
                                                  (short)(uVar19 >> 0x20)),
                                         CONCAT22(-(ushort)((short)((ulonglong)DAT_10052fd0 >> 0x10)
                                                           < (short)(uVar19 >> 0x10)),
                                                  -(ushort)((short)DAT_10052fd0 < (short)uVar19))))
                       & _DAT_10056340,uVar15);
      uVar19 = uVar19 & _DAT_10056330;
      uVar20 = uVar16 & _DAT_10056328;
      uVar20 = paddusw(CONCAT26(-(ushort)((short)((ulonglong)DAT_10052fe0 >> 0x30) <
                                         (short)(uVar20 >> 0x30)),
                                CONCAT24(-(ushort)((short)((ulonglong)DAT_10052fe0 >> 0x20) <
                                                  (short)(uVar20 >> 0x20)),
                                         CONCAT22(-(ushort)((short)((ulonglong)DAT_10052fe0 >> 0x10)
                                                           < (short)(uVar20 >> 0x10)),
                                                  -(ushort)((short)DAT_10052fe0 < (short)uVar20))))
                       & _DAT_10056318,uVar16);
      uVar20 = uVar20 & _DAT_10056338;
      uVar14 = CONCAT26((short)(uVar14 >> 0x30) + (short)((ulonglong)DAT_10054020 >> 0x30),
                        CONCAT24((short)(uVar14 >> 0x20) + (short)((ulonglong)DAT_10054020 >> 0x20),
                                 CONCAT22((short)(uVar14 >> 0x10) +
                                          (short)((ulonglong)DAT_10054020 >> 0x10),
                                          (short)uVar14 + (short)DAT_10054020)));
      uVar15 = CONCAT26((short)(uVar15 >> 0x30) + (short)((ulonglong)DAT_100567c8 >> 0x30),
                        CONCAT24((short)(uVar15 >> 0x20) + (short)((ulonglong)DAT_100567c8 >> 0x20),
                                 CONCAT22((short)(uVar15 >> 0x10) +
                                          (short)((ulonglong)DAT_100567c8 >> 0x10),
                                          (short)uVar15 + (short)DAT_100567c8)));
      uVar16 = CONCAT26((short)(uVar16 >> 0x30) + (short)((ulonglong)DAT_10056358 >> 0x30),
                        CONCAT24((short)(uVar16 >> 0x20) + (short)((ulonglong)DAT_10056358 >> 0x20),
                                 CONCAT22((short)(uVar16 >> 0x10) +
                                          (short)((ulonglong)DAT_10056358 >> 0x10),
                                          (short)uVar16 + (short)DAT_10056358)));
      *puVar13 = CONCAT26((ushort)(uVar17 >> 0x30) >> _DAT_100542d0,
                          CONCAT24((ushort)(uVar17 >> 0x20) >> _DAT_100542d0,
                                   CONCAT22((ushort)(uVar17 >> 0x10) >> _DAT_100542d0,
                                            (ushort)uVar17 >> _DAT_100542d0))) |
                 CONCAT26((ushort)(uVar19 >> 0x30) >> _DAT_100542d8,
                          CONCAT24((ushort)(uVar19 >> 0x20) >> _DAT_100542d8,
                                   CONCAT22((ushort)(uVar19 >> 0x10) >> _DAT_100542d8,
                                            (ushort)uVar19 >> _DAT_100542d8))) |
                 CONCAT26((ushort)(uVar20 >> 0x30) >> _DAT_100562e0,
                          CONCAT24((ushort)(uVar20 >> 0x20) >> _DAT_100562e0,
                                   CONCAT22((ushort)(uVar20 >> 0x10) >> _DAT_100562e0,
                                            (ushort)uVar20 >> _DAT_100562e0)));
      puVar13 = puVar13 + 1;
    }
    uVar9 = uVar9 & 3;
    if (uVar9 == 0) break;
    uVar5 = 0;
  }
  return;
}

/* 1001af50  RasterizeSpan_1001af50  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint RasterizeSpan_1001af50(void)

{
  ulonglong uVar1;
  uint uVar2;
  undefined8 *puVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint extraout_EDX;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  ushort *puVar11;
  ushort *puVar12;
  uint uVar13;
  uint uVar14;
  undefined2 *puVar15;
  ulonglong uVar16;
  ulonglong uVar17;
  ulonglong uVar18;
  ulonglong uVar19;
  undefined8 uVar20;
  ulonglong uVar21;
  ulonglong uVar22;
  
  uVar6 = DAT_100542a0;
  puVar15 = (undefined2 *)(DAT_10054288 + DAT_10054290 * 2);
  iVar9 = DAT_100542a4 - DAT_10054290;
  puVar12 = (ushort *)(DAT_1005428c + DAT_10054290 * 2);
  uVar2 = 0;
  uVar4 = DAT_100542a0;
  iVar10 = iVar9;
  puVar11 = puVar12;
  if (DAT_100542b4 - DAT_100542a0 != 0) {
    uVar2 = (int)(DAT_100542b4 - DAT_100542a0) / iVar9;
  }
  do {
    uVar1 = DAT_10056320;
    uVar5 = (uint)*puVar11;
    if (uVar4 >> 0xc < uVar5) {
      puVar3 = &DAT_10028608;
      if (((_DAT_10054140 & 0x2000) != 0) && (puVar3 = &DAT_100285d8, (DAT_10054280 & 1) != 0)) {
        puVar3 = &DAT_100285f0;
      }
      DAT_10052fd8 = *puVar3;
      DAT_10052fd0 = puVar3[1];
      DAT_10052fe0 = puVar3[2];
      _DAT_100542c4 = 0;
      if (DAT_100542a8 - DAT_10054294 != 0) {
        _DAT_100542c4 = (int)(DAT_100542a8 - DAT_10054294) / iVar9;
      }
      uVar20 = CONCAT44(_DAT_100542c4 * 4,_DAT_100542c4 * 4);
      DAT_10054020 = packssdw(uVar20,uVar20);
      _DAT_10052ffc = 0;
      if (DAT_100542ac - DAT_10054298 != 0) {
        _DAT_10052ffc = (int)(DAT_100542ac - DAT_10054298) / iVar9;
      }
      uVar20 = CONCAT44(_DAT_10052ffc * 4,_DAT_10052ffc * 4);
      DAT_100567c8 = packssdw(uVar20,uVar20);
      _DAT_100568e8 = 0;
      if (DAT_100542b0 - DAT_1005429c != 0) {
        _DAT_100568e8 = (int)(DAT_100542b0 - DAT_1005429c) / iVar9;
      }
      uVar20 = CONCAT44(_DAT_100568e8 * 4,_DAT_100568e8 * 4);
      DAT_10056358 = packssdw(uVar20,uVar20);
      uVar4 = (DAT_10054294 & 0xffff) + _DAT_100542c4 & 0xffff;
      uVar7 = (DAT_10054298 & 0xffff) + _DAT_10052ffc & 0xffff;
      uVar13 = (DAT_1005429c & 0xffff) + _DAT_100568e8 & 0xffff;
      uVar5 = uVar4 + _DAT_100542c4 & 0xffff;
      uVar8 = uVar7 + _DAT_10052ffc & 0xffff;
      uVar14 = uVar13 + _DAT_100568e8 & 0xffff;
      uVar16 = (ulonglong)(DAT_10054294 & 0xffff) | (ulonglong)uVar4 << 0x10 |
               (ulonglong)uVar5 << 0x20 | (ulonglong)(uVar5 + _DAT_100542c4) << 0x30;
      uVar17 = (ulonglong)(DAT_10054298 & 0xffff) | (ulonglong)uVar7 << 0x10 |
               (ulonglong)uVar8 << 0x20 | (ulonglong)(uVar8 + _DAT_10052ffc) << 0x30;
      uVar18 = (ulonglong)(DAT_1005429c & 0xffff) | (ulonglong)uVar13 << 0x10 |
               (ulonglong)uVar14 << 0x20 | (ulonglong)(uVar14 + _DAT_100568e8) << 0x30;
      uVar5 = uVar6;
      goto LAB_1001b183;
    }
    *puVar11 = (ushort)(uVar4 >> 0xc);
    iVar10 = iVar10 + -1;
    uVar4 = uVar4 + uVar2;
    puVar11 = puVar11 + 1;
  } while (iVar10 != 0);
  RasterizeSpan_1001ab80();
  uVar6 = uVar2;
  uVar2 = extraout_EDX;
  goto LAB_1001b297;
  while( true ) {
    uVar6 = uVar5 >> 0xc;
    if (puVar12[1] <= (ushort)uVar6) {
      puVar12[1] = (ushort)uVar6;
      puVar15[1] = (short)(uVar19 >> 0x10);
    }
    uVar5 = uVar5 + uVar2;
    if (iVar9 == 2) break;
    uVar6 = uVar5 >> 0xc;
    if (puVar12[2] <= (ushort)uVar6) {
      puVar12[2] = (ushort)uVar6;
      puVar15[2] = (short)(uVar19 >> 0x20);
    }
    uVar5 = uVar5 + uVar2;
    if (iVar9 == 3) break;
    uVar6 = uVar5 >> 0xc;
    if (puVar12[3] <= (ushort)uVar6) {
      puVar12[3] = (ushort)uVar6;
      puVar15[3] = (short)(uVar19 >> 0x30);
    }
    puVar12 = puVar12 + 4;
    uVar5 = uVar5 + uVar2;
    puVar15 = puVar15 + 4;
    iVar9 = iVar9 + -4;
    if (iVar9 == 0) break;
LAB_1001b183:
    uVar19 = uVar16 & _DAT_10056300;
    uVar19 = paddusw(CONCAT26(-(ushort)((short)((ulonglong)DAT_10052fd8 >> 0x30) <
                                       (short)(uVar19 >> 0x30)),
                              CONCAT24(-(ushort)((short)((ulonglong)DAT_10052fd8 >> 0x20) <
                                                (short)(uVar19 >> 0x20)),
                                       CONCAT22(-(ushort)((short)((ulonglong)DAT_10052fd8 >> 0x10) <
                                                         (short)(uVar19 >> 0x10)),
                                                -(ushort)((short)DAT_10052fd8 < (short)uVar19)))) &
                     _DAT_100562f8,uVar16);
    uVar19 = uVar19 & _DAT_10056310;
    uVar21 = uVar17 & uVar1;
    uVar21 = paddusw(CONCAT26(-(ushort)((short)((ulonglong)DAT_10052fd0 >> 0x30) <
                                       (short)(uVar21 >> 0x30)),
                              CONCAT24(-(ushort)((short)((ulonglong)DAT_10052fd0 >> 0x20) <
                                                (short)(uVar21 >> 0x20)),
                                       CONCAT22(-(ushort)((short)((ulonglong)DAT_10052fd0 >> 0x10) <
                                                         (short)(uVar21 >> 0x10)),
                                                -(ushort)((short)DAT_10052fd0 < (short)uVar21)))) &
                     _DAT_10056340,uVar17);
    uVar21 = uVar21 & _DAT_10056330;
    uVar22 = uVar18 & _DAT_10056328;
    uVar22 = paddusw(CONCAT26(-(ushort)((short)((ulonglong)DAT_10052fe0 >> 0x30) <
                                       (short)(uVar22 >> 0x30)),
                              CONCAT24(-(ushort)((short)((ulonglong)DAT_10052fe0 >> 0x20) <
                                                (short)(uVar22 >> 0x20)),
                                       CONCAT22(-(ushort)((short)((ulonglong)DAT_10052fe0 >> 0x10) <
                                                         (short)(uVar22 >> 0x10)),
                                                -(ushort)((short)DAT_10052fe0 < (short)uVar22)))) &
                     _DAT_10056318,uVar18);
    uVar22 = uVar22 & _DAT_10056338;
    uVar16 = CONCAT26((short)(uVar16 >> 0x30) + (short)((ulonglong)DAT_10054020 >> 0x30),
                      CONCAT24((short)(uVar16 >> 0x20) + (short)((ulonglong)DAT_10054020 >> 0x20),
                               CONCAT22((short)(uVar16 >> 0x10) +
                                        (short)((ulonglong)DAT_10054020 >> 0x10),
                                        (short)uVar16 + (short)DAT_10054020)));
    uVar17 = CONCAT26((short)(uVar17 >> 0x30) + (short)((ulonglong)DAT_100567c8 >> 0x30),
                      CONCAT24((short)(uVar17 >> 0x20) + (short)((ulonglong)DAT_100567c8 >> 0x20),
                               CONCAT22((short)(uVar17 >> 0x10) +
                                        (short)((ulonglong)DAT_100567c8 >> 0x10),
                                        (short)uVar17 + (short)DAT_100567c8)));
    uVar19 = CONCAT26((ushort)(uVar19 >> 0x30) >> _DAT_100542d0,
                      CONCAT24((ushort)(uVar19 >> 0x20) >> _DAT_100542d0,
                               CONCAT22((ushort)(uVar19 >> 0x10) >> _DAT_100542d0,
                                        (ushort)uVar19 >> _DAT_100542d0))) |
             CONCAT26((ushort)(uVar21 >> 0x30) >> _DAT_100542d8,
                      CONCAT24((ushort)(uVar21 >> 0x20) >> _DAT_100542d8,
                               CONCAT22((ushort)(uVar21 >> 0x10) >> _DAT_100542d8,
                                        (ushort)uVar21 >> _DAT_100542d8))) |
             CONCAT26((ushort)(uVar22 >> 0x30) >> _DAT_100562e0,
                      CONCAT24((ushort)(uVar22 >> 0x20) >> _DAT_100562e0,
                               CONCAT22((ushort)(uVar22 >> 0x10) >> _DAT_100562e0,
                                        (ushort)uVar22 >> _DAT_100562e0)));
    uVar18 = CONCAT26((short)(uVar18 >> 0x30) + (short)((ulonglong)DAT_10056358 >> 0x30),
                      CONCAT24((short)(uVar18 >> 0x20) + (short)((ulonglong)DAT_10056358 >> 0x20),
                               CONCAT22((short)(uVar18 >> 0x10) +
                                        (short)((ulonglong)DAT_10056358 >> 0x10),
                                        (short)uVar18 + (short)DAT_10056358)));
    uVar6 = uVar5 >> 0xc;
    if (*puVar12 <= (ushort)uVar6) {
      *puVar12 = (ushort)uVar6;
      *puVar15 = (short)uVar19;
    }
    uVar5 = uVar5 + uVar2;
    if (iVar9 == 1) break;
  }
LAB_1001b297:
  DAT_10054284 = uVar5 - uVar2;
  return uVar6;
}

/* 1001b2b0  RasterizeSpan_1001b2b0  (inferred) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall RasterizeSpan_1001b2b0(undefined4 param_1,int param_2,int param_3,int param_4)

{
  undefined4 uVar1;
  undefined4 in_EAX;
  int iVar2;
  undefined1 *puVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  short sVar8;
  uint uVar9;
  undefined1 *puVar10;
  uint uVar11;
  undefined1 *puVar12;
  bool bVar13;
  ulonglong uVar14;
  ulonglong uVar15;
  ulonglong uVar16;
  uint5 uVar17;
  ushort uVar18;
  ushort uVar22;
  ushort uVar21;
  ushort uVar25;
  ushort uVar24;
  ulonglong uVar19;
  ushort uVar23;
  ushort uVar26;
  ushort uVar28;
  ushort uVar27;
  ushort uVar29;
  ulonglong uVar20;
  ulonglong uVar30;
  ulonglong uVar31;
  ulonglong uVar32;
  int iStack_40;
  int iStack_3c;
  undefined1 auStack_38 [24];
  
  puVar3 = auStack_38 + 0x34;
  iVar6 = *(int *)(param_3 + 0x34) - *(int *)(param_3 + 0xc);
  iVar7 = iVar6 + 1;
  iVar2 = param_2;
  if (iVar7 != 0 && -2 < iVar6) {
    if (DAT_10054000 == 0) {
      uVar4 = DAT_100562ec;
    }
    else {
      uVar4 = DAT_100580c4 >> 3;
    }
    iStack_40 = param_4 * uVar4 + DAT_10029564;
    iVar2 = *(int *)(param_3 + 0x1c) - *(int *)(param_3 + 0x44);
    DAT_10029400 = 0;
    if (iVar2 != 0) {
      DAT_10029400 = iVar2 / iVar7;
    }
    DAT_1002942c = *(int *)(param_3 + 0x44) + DAT_10029400;
    iVar2 = *(int *)(param_3 + 0x20) - *(int *)(param_3 + 0x48);
    DAT_10029398 = 0;
    if (iVar2 != 0) {
      DAT_10029398 = iVar2 / iVar7;
    }
    DAT_100294a8 = *(int *)(param_3 + 0x48) + DAT_10029398;
    iVar2 = *(int *)(param_3 + 0x24) - *(int *)(param_3 + 0x4c);
    DAT_1002933c = 0;
    if (iVar2 != 0) {
      DAT_1002933c = iVar2 / iVar7;
    }
    DAT_100294f8 = *(int *)(param_3 + 0x4c) + DAT_1002933c;
    iVar2 = *(int *)(param_3 + 0x28) - *(int *)(param_3 + 0x50);
    DAT_100293a8 = 0;
    if (iVar2 != 0) {
      DAT_100293a8 = iVar2 / iVar7;
    }
    DAT_10029494 = *(int *)(param_3 + 0x50) + DAT_100293a8;
    DAT_10056368._4_4_ = DAT_100568e0;
    DAT_10056368._0_4_ = DAT_100568e4 << 0x10 | DAT_100568ec;
    uVar4 = DAT_10029494;
    if (iVar6 != 0) {
      puVar3 = (undefined1 *)((*(int *)(param_3 + 0x38) - *(int *)(param_3 + 0x10)) / iVar6);
      uVar4 = (*(int *)(param_3 + 0x3c) - *(int *)(param_3 + 0x14)) / iVar6;
    }
    iStack_3c = iVar7;
    if ((_DAT_10054140 & 0x40000) == 0) {
      iVar2 = uVar4 + ((int)uVar4 < 0);
      puVar12 = (undefined1 *)
                ((*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c + DAT_10052ff4 +
                (*(int *)(param_3 + 0x10) >> 0x10));
      uVar9 = CONCAT22((short)*(undefined4 *)(param_3 + 0x10),
                       (ushort)*(undefined4 *)(param_3 + 0x14) >> 1);
      iVar6 = (iVar2 >> 0x10) * DAT_1005400c;
      uVar4 = CONCAT22((short)puVar3,(ushort)iVar2 >> 1);
      iVar2 = *(int *)(param_3 + 0xc) * 4 + DAT_10029524;
      puVar10 = DAT_1002953c;
      while( true ) {
        *puVar10 = *puVar12;
        puVar10 = puVar10 + 1;
        iVar7 = iVar7 + -1;
        if (iVar7 == 0) break;
        bVar13 = CARRY4(uVar9,uVar4);
        uVar9 = uVar9 + uVar4;
        puVar12 = puVar12 + (uint)bVar13 + iVar6 + ((int)puVar3 >> 0x10);
        if ((uVar9 & 0x8000) != 0) {
          puVar12 = puVar12 + DAT_1005400c;
          uVar9 = uVar9 & 0xffff7fff;
        }
      }
    }
    else {
      puVar10 = *(undefined1 **)(param_3 + 0x10);
      uVar11 = (*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c;
      DAT_10029338 = (undefined1 *)(DAT_1005400c << 0x10);
      DAT_100294c8 = DAT_10056374 * DAT_1005400c;
      uVar9 = CONCAT22((short)*(undefined4 *)(param_3 + 0x14),(short)iVar7);
      iVar7 = ((int)uVar4 >> 0x10) * DAT_1005400c;
      iVar2 = *(int *)(param_3 + 0xc) * 4 + DAT_10029524;
      _DAT_10029444 = puVar3;
      puVar3 = DAT_1002953c;
      do {
        while (DAT_10029338 <= puVar10) {
          if ((int)puVar10 < (int)DAT_10029338) {
            puVar10 = puVar10 + (int)DAT_10029338;
          }
          else {
            puVar10 = puVar10 + -(int)DAT_10029338;
          }
        }
        while (DAT_100294c8 <= uVar11) {
          if ((int)uVar11 < (int)DAT_100294c8) {
            uVar11 = uVar11 + DAT_100294c8;
          }
          else {
            uVar11 = uVar11 - DAT_100294c8;
          }
        }
        uVar5 = (uint)puVar10 >> 0x10;
        puVar10 = puVar10 + (int)_DAT_10029444;
        *puVar3 = *(undefined1 *)(uVar5 + uVar11 + DAT_10052ff4);
        puVar3 = puVar3 + 1;
        iVar6 = uVar9 + uVar4 * 0x10000;
        if (CARRY4(uVar9,uVar4 * 0x10000)) {
          uVar11 = uVar11 + DAT_1005400c;
        }
        uVar11 = uVar11 + iVar7;
        sVar8 = (short)iVar6 + -1;
        uVar9 = CONCAT22((short)((uint)iVar6 >> 0x10),sVar8);
      } while (sVar8 != 0);
    }
  }
  puVar3 = DAT_1002953c;
  uVar14 = CONCAT44(DAT_100294f8,DAT_1002942c) | (ulonglong)DAT_100294a8 << 0x10;
  uVar15 = DAT_10029400 & _DAT_10028620;
  uVar19 = DAT_1002933c & _DAT_10028620;
  uVar16 = uVar15 | uVar19 << 0x20 | (DAT_10029398 & _DAT_10028620) << 0x10;
  uVar30 = CONCAT44(DAT_10029494,DAT_10029494) | (ulonglong)DAT_10029494 << 0x10;
  uVar31 = DAT_100293a8 & _DAT_10028620;
  uVar32 = uVar31 | uVar31 << 0x20 | uVar31 << 0x10;
  do {
    uVar21 = (ushort)(uVar14 >> 0x10);
    uVar24 = (ushort)(uVar14 >> 0x20);
    uVar27 = (ushort)(uVar14 >> 0x30);
    uVar22 = (ushort)(uVar30 >> 0x10);
    uVar25 = (ushort)(uVar30 >> 0x20);
    uVar28 = (ushort)(uVar30 >> 0x30);
    if ((byte)puVar3[iStack_3c + -1] != 0) {
      uVar1 = *(undefined4 *)(&DAT_10057580 + (uint)(byte)puVar3[iStack_3c + -1] * 4);
      uVar4 = (uint)(CONCAT34((int3)(CONCAT25((short)(((uint7)(byte)((uint)uVar1 >> 0x18) << 0x30)
                                                     >> 0x28),
                                              CONCAT14((char)((uint)uVar1 >> 0x10),uVar1)) >> 0x20),
                              uVar1) >> 0x18);
      uVar17 = (uint5)uVar4 & 0xffffffff00;
      uVar18 = ((ushort)uVar14 >> 8) * ((ushort)uVar1 & 0xff);
      uVar23 = (uVar21 >> 8) *
               ((ushort)(CONCAT43(uVar4,CONCAT12((char)((uint)uVar1 >> 8),(ushort)uVar1)) >> 0x10) &
               0xff);
      uVar26 = (uVar24 >> 8) * (short)(uVar17 >> 8);
      uVar29 = (uVar27 >> 8) * (short)(uVar17 >> 0x18);
      uVar20 = CONCAT26(uVar29,CONCAT24(uVar26,CONCAT22(uVar23,uVar18)));
      if (DAT_10029494 != 0) {
        uVar20 = CONCAT26((uVar28 >> 8) *
                          ((short)((uint)DAT_10056368._4_4_ >> 0x10) - (uVar29 >> 8)) + uVar29,
                          CONCAT24((uVar25 >> 8) * ((short)DAT_10056368._4_4_ - (uVar26 >> 8)) +
                                   uVar26,CONCAT22((uVar22 >> 8) *
                                                   ((short)((uint)DAT_10056368 >> 0x10) -
                                                   (uVar23 >> 8)) + uVar23,
                                                   ((ushort)uVar30 >> 8) *
                                                   ((short)(uint)DAT_10056368 - (uVar18 >> 8)) +
                                                   uVar18)));
      }
      *(ushort *)(iStack_40 + *(int *)(iVar2 + -4 + iStack_3c * 4) * 2) =
           (ushort)((uVar20 & _DAT_10056378) >> _DAT_10054028) |
           (ushort)((uVar20 & _DAT_10056380) >> _DAT_10054260) |
           (ushort)((uVar20 & _DAT_10056390) >> _DAT_10054148);
    }
    uVar14 = CONCAT26(uVar27 + (short)(uVar19 >> 0x10),
                      CONCAT24(uVar24 + (short)(uVar16 >> 0x20),
                               CONCAT22(uVar21 + (short)(uVar16 >> 0x10),
                                        (ushort)uVar14 + (short)uVar15)));
    uVar30 = CONCAT26(uVar28 + (short)(uVar31 >> 0x10),
                      CONCAT24(uVar25 + (short)(uVar32 >> 0x20),
                               CONCAT22(uVar22 + (short)(uVar32 >> 0x10),
                                        (ushort)uVar30 + (short)uVar31)));
    iStack_3c = iStack_3c + -1;
  } while (iStack_3c != 0);
  return CONCAT44(param_2,in_EAX);
}

/* 1001b630  RasterizeSpan_1001b630  (inferred) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __fastcall RasterizeSpan_1001b630(undefined4 param_1,int param_2,int param_3,int param_4)

{
  byte bVar1;
  undefined4 uVar2;
  undefined4 in_EAX;
  int iVar3;
  undefined1 *puVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  short sVar9;
  uint uVar10;
  undefined1 *puVar11;
  uint uVar12;
  undefined1 *puVar13;
  bool bVar14;
  ulonglong uVar15;
  ulonglong uVar16;
  ulonglong uVar17;
  uint5 uVar18;
  ushort uVar19;
  ushort uVar23;
  ushort uVar22;
  ushort uVar26;
  ushort uVar25;
  ulonglong uVar20;
  ushort uVar24;
  ushort uVar27;
  ushort uVar29;
  ushort uVar28;
  ushort uVar30;
  ulonglong uVar21;
  ulonglong uVar31;
  ulonglong uVar32;
  ulonglong uVar33;
  int iStack_40;
  int iStack_3c;
  undefined1 auStack_38 [24];
  
  puVar4 = auStack_38 + 0x34;
  iVar7 = *(int *)(param_3 + 0x34) - *(int *)(param_3 + 0xc);
  iVar8 = iVar7 + 1;
  iVar3 = param_2;
  if (iVar8 != 0 && -2 < iVar7) {
    if (DAT_10054000 == 0) {
      uVar5 = DAT_100562ec;
    }
    else {
      uVar5 = DAT_100580c4 >> 3;
    }
    iStack_40 = param_4 * uVar5 + DAT_10029564;
    iVar3 = *(int *)(param_3 + 0x1c) - *(int *)(param_3 + 0x44);
    DAT_100294f4 = 0;
    if (iVar3 != 0) {
      DAT_100294f4 = iVar3 / iVar8;
    }
    DAT_100293b0 = *(int *)(param_3 + 0x44) + DAT_100294f4;
    iVar3 = *(int *)(param_3 + 0x20) - *(int *)(param_3 + 0x48);
    DAT_10029490 = 0;
    if (iVar3 != 0) {
      DAT_10029490 = iVar3 / iVar8;
    }
    DAT_1002947c = *(int *)(param_3 + 0x48) + DAT_10029490;
    iVar3 = *(int *)(param_3 + 0x24) - *(int *)(param_3 + 0x4c);
    DAT_100294b0 = 0;
    if (iVar3 != 0) {
      DAT_100294b0 = iVar3 / iVar8;
    }
    DAT_100293dc = *(int *)(param_3 + 0x4c) + DAT_100294b0;
    iVar3 = *(int *)(param_3 + 0x28) - *(int *)(param_3 + 0x50);
    DAT_10029384 = 0;
    if (iVar3 != 0) {
      DAT_10029384 = iVar3 / iVar8;
    }
    DAT_100294b4 = *(int *)(param_3 + 0x50) + DAT_10029384;
    DAT_10056368._4_4_ = DAT_100568e0;
    DAT_10056368._0_4_ = DAT_100568e4 << 0x10 | DAT_100568ec;
    uVar5 = DAT_100294b4;
    if (iVar7 != 0) {
      puVar4 = (undefined1 *)((*(int *)(param_3 + 0x38) - *(int *)(param_3 + 0x10)) / iVar7);
      uVar5 = (*(int *)(param_3 + 0x3c) - *(int *)(param_3 + 0x14)) / iVar7;
    }
    iStack_3c = iVar8;
    if ((_DAT_10054140 & 0x40000) == 0) {
      iVar3 = uVar5 + ((int)uVar5 < 0);
      puVar13 = (undefined1 *)
                ((*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c + DAT_10052ff4 +
                (*(int *)(param_3 + 0x10) >> 0x10));
      uVar10 = CONCAT22((short)*(undefined4 *)(param_3 + 0x10),
                        (ushort)*(undefined4 *)(param_3 + 0x14) >> 1);
      iVar7 = (iVar3 >> 0x10) * DAT_1005400c;
      uVar5 = CONCAT22((short)puVar4,(ushort)iVar3 >> 1);
      iVar3 = *(int *)(param_3 + 0xc) * 4 + DAT_10029524;
      puVar11 = DAT_1002953c;
      while( true ) {
        *puVar11 = *puVar13;
        puVar11 = puVar11 + 1;
        iVar8 = iVar8 + -1;
        if (iVar8 == 0) break;
        bVar14 = CARRY4(uVar10,uVar5);
        uVar10 = uVar10 + uVar5;
        puVar13 = puVar13 + (uint)bVar14 + iVar7 + ((int)puVar4 >> 0x10);
        if ((uVar10 & 0x8000) != 0) {
          puVar13 = puVar13 + DAT_1005400c;
          uVar10 = uVar10 & 0xffff7fff;
        }
      }
    }
    else {
      puVar11 = *(undefined1 **)(param_3 + 0x10);
      uVar12 = (*(int *)(param_3 + 0x14) >> 0x10) * DAT_1005400c;
      DAT_100293d8 = (undefined1 *)(DAT_1005400c << 0x10);
      DAT_100293e0 = DAT_10056374 * DAT_1005400c;
      uVar10 = CONCAT22((short)*(undefined4 *)(param_3 + 0x14),(short)iVar8);
      iVar8 = ((int)uVar5 >> 0x10) * DAT_1005400c;
      iVar3 = *(int *)(param_3 + 0xc) * 4 + DAT_10029524;
      _DAT_10029418 = puVar4;
      puVar4 = DAT_1002953c;
      do {
        while (DAT_100293d8 <= puVar11) {
          if ((int)puVar11 < (int)DAT_100293d8) {
            puVar11 = puVar11 + (int)DAT_100293d8;
          }
          else {
            puVar11 = puVar11 + -(int)DAT_100293d8;
          }
        }
        while (DAT_100293e0 <= uVar12) {
          if ((int)uVar12 < (int)DAT_100293e0) {
            uVar12 = uVar12 + DAT_100293e0;
          }
          else {
            uVar12 = uVar12 - DAT_100293e0;
          }
        }
        uVar6 = (uint)puVar11 >> 0x10;
        puVar11 = puVar11 + (int)_DAT_10029418;
        *puVar4 = *(undefined1 *)(uVar6 + uVar12 + DAT_10052ff4);
        puVar4 = puVar4 + 1;
        iVar7 = uVar10 + uVar5 * 0x10000;
        if (CARRY4(uVar10,uVar5 * 0x10000)) {
          uVar12 = uVar12 + DAT_1005400c;
        }
        uVar12 = uVar12 + iVar8;
        sVar9 = (short)iVar7 + -1;
        uVar10 = CONCAT22((short)((uint)iVar7 >> 0x10),sVar9);
      } while (sVar9 != 0);
    }
  }
  iVar8 = param_4 * 2;
  if (DAT_10054000 == 0) {
    iVar8 = iVar8 * (uint)DAT_100273c0;
  }
  iVar8 = iVar8 + DAT_1002956c;
  DAT_100294a0 = *(uint *)(param_3 + 0x18) >> 0xc;
  DAT_10029450 = *(int *)(param_3 + 0xc) * 4 + DAT_10029528;
  uVar15 = CONCAT44(DAT_100293dc,DAT_100293b0) | (ulonglong)DAT_1002947c << 0x10;
  uVar16 = DAT_100294f4 & _DAT_10028628;
  uVar20 = DAT_100294b0 & _DAT_10028628;
  uVar17 = uVar16 | uVar20 << 0x20 | (DAT_10029490 & _DAT_10028628) << 0x10;
  uVar31 = CONCAT44(DAT_100294b4,DAT_100294b4) | (ulonglong)DAT_100294b4 << 0x10;
  uVar32 = DAT_10029384 & _DAT_10028628;
  uVar33 = uVar32 | uVar32 << 0x20 | uVar32 << 0x10;
  do {
    bVar1 = DAT_1002953c[iStack_3c + -1];
    uVar22 = (ushort)(uVar15 >> 0x10);
    uVar25 = (ushort)(uVar15 >> 0x20);
    uVar28 = (ushort)(uVar15 >> 0x30);
    uVar23 = (ushort)(uVar31 >> 0x10);
    uVar26 = (ushort)(uVar31 >> 0x20);
    uVar29 = (ushort)(uVar31 >> 0x30);
    if (bVar1 != 0) {
      iVar7 = *(int *)(DAT_10029450 + -4 + iStack_3c * 4);
      if (*(ushort *)(iVar8 + iVar7 * 2) <= (ushort)DAT_100294a0) {
        *(ushort *)(iVar8 + iVar7 * 2) = (ushort)DAT_100294a0;
        uVar2 = *(undefined4 *)(&DAT_10057580 + (uint)bVar1 * 4);
        uVar5 = (uint)(CONCAT34((int3)(CONCAT25((short)(((uint7)(byte)((uint)uVar2 >> 0x18) << 0x30)
                                                       >> 0x28),
                                                CONCAT14((char)((uint)uVar2 >> 0x10),uVar2)) >> 0x20
                                      ),uVar2) >> 0x18);
        uVar18 = (uint5)uVar5 & 0xffffffff00;
        uVar19 = ((ushort)uVar15 >> 8) * ((ushort)uVar2 & 0xff);
        uVar24 = (uVar22 >> 8) *
                 ((ushort)(CONCAT43(uVar5,CONCAT12((char)((uint)uVar2 >> 8),(ushort)uVar2)) >> 0x10)
                 & 0xff);
        uVar27 = (uVar25 >> 8) * (short)(uVar18 >> 8);
        uVar30 = (uVar28 >> 8) * (short)(uVar18 >> 0x18);
        uVar21 = CONCAT26(uVar30,CONCAT24(uVar27,CONCAT22(uVar24,uVar19)));
        if (DAT_100294b4 != 0) {
          uVar21 = CONCAT26((uVar29 >> 8) *
                            ((short)((uint)DAT_10056368._4_4_ >> 0x10) - (uVar30 >> 8)) + uVar30,
                            CONCAT24((uVar26 >> 8) * ((short)DAT_10056368._4_4_ - (uVar27 >> 8)) +
                                     uVar27,CONCAT22((uVar23 >> 8) *
                                                     ((short)((uint)DAT_10056368 >> 0x10) -
                                                     (uVar24 >> 8)) + uVar24,
                                                     ((ushort)uVar31 >> 8) *
                                                     ((short)(uint)DAT_10056368 - (uVar19 >> 8)) +
                                                     uVar19)));
        }
        *(ushort *)(iStack_40 + *(int *)(iVar3 + -4 + iStack_3c * 4) * 2) =
             (ushort)((uVar21 & _DAT_10056378) >> _DAT_10054028) |
             (ushort)((uVar21 & _DAT_10056380) >> _DAT_10054260) |
             (ushort)((uVar21 & _DAT_10056390) >> _DAT_10054148);
      }
    }
    uVar15 = CONCAT26(uVar28 + (short)(uVar20 >> 0x10),
                      CONCAT24(uVar25 + (short)(uVar17 >> 0x20),
                               CONCAT22(uVar22 + (short)(uVar17 >> 0x10),
                                        (ushort)uVar15 + (short)uVar16)));
    uVar31 = CONCAT26(uVar29 + (short)(uVar32 >> 0x10),
                      CONCAT24(uVar26 + (short)(uVar33 >> 0x20),
                               CONCAT22(uVar23 + (short)(uVar33 >> 0x10),
                                        (ushort)uVar31 + (short)uVar32)));
    iStack_3c = iStack_3c + -1;
  } while (iStack_3c != 0);
  return CONCAT44(param_2,in_EAX);
}

/* 1001ba10  FUN_1001ba10  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_1001ba10(int *param_1)

{
  undefined4 *puVar1;
  int iVar2;
  float fVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 extraout_var;
  int extraout_EDX;
  undefined4 *puVar7;
  int iVar8;
  undefined4 *puVar9;
  undefined4 *puVar10;
  undefined4 local_44;
  undefined4 *puStack_3c;
  undefined2 uStack_38;
  undefined2 uStack_36;
  uint uStack_34;
  undefined4 uStack_30;
  undefined2 uStack_2c;
  undefined4 uStack_28;
  undefined4 uStack_24;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined2 uStack_18;
  undefined1 auStack_14 [20];
  
  DAT_10046444 = *(undefined4 *)((int)param_1 + 6);
  puVar1 = (undefined4 *)*param_1;
  local_44 = CONCAT22(local_44._2_2_,(short)param_1[1]);
  DAT_10052fc4 = *(undefined4 *)((int)param_1 + 10);
  DAT_10046440 = param_1[6];
  _DAT_10029328 = *(undefined2 *)((int)param_1 + 0x12);
  puVar9 = *(undefined4 **)((int)param_1 + 0xe);
  DAT_10029320 = *(ushort *)(param_1 + 5);
  _DAT_10029324 = *(undefined2 *)((int)param_1 + 0x16);
  DAT_100295a0 = param_1[7];
  DAT_1004c780 = param_1[8];
  DAT_100443b8 = param_1[9];
  if (((DAT_100580c4 == 8) && ((DAT_100292b0 & 0x200) == 0)) && ((*DAT_100580b8 & 0x30) == 0)) {
    PTR_DAT_100274e8 = (undefined *)&DAT_10057ea0;
    DAT_10027590 = 1;
  }
  else {
    PTR_DAT_100274e8 = (undefined *)&DAT_10057da0;
    DAT_10027590 = 0;
  }
  DAT_100273c8 = DAT_100273c8 & 0xffffffdf;
  if ((*DAT_100580b8 & 3) == 2) {
    DAT_100292d8 = DAT_100292d8 | 2;
    DAT_100273c8 = DAT_100273c8 | 0x20;
  }
  else if ((*DAT_100580b8 & 3) == 1) {
    DAT_100292d8 = DAT_100292d8 | 2;
  }
  else {
    DAT_100292d8 = DAT_100292d8 & 0xfffffffd;
  }
  DAT_10029570 = 0;
  if (((DAT_100273e8 & 0x20) != 0) && (iVar8 = 0, 0 < DAT_100292ec)) {
    iVar4 = 0;
    iVar5 = DAT_10029310;
    do {
      iVar2 = *(int *)(iVar5 + 0x30 + iVar4);
      if (iVar2 != 0) {
        *(int *)(iVar5 + 0x30 + iVar4) = iVar2 + 1;
        iVar5 = DAT_10029310;
      }
      iVar8 = iVar8 + 1;
      iVar4 = iVar4 + 0x38;
    } while (iVar8 < DAT_100292ec);
  }
  _DAT_100464a8 = 0;
  _DAT_1004649c = 0;
  _DAT_100464a0 = 0;
  **(undefined2 **)(DAT_1005b75c + 0x2e4) = 0;
  DAT_1002932c = 0;
  DAT_100463e0 = 0;
  DAT_10046454 = 0;
  _DAT_1004c788 =
       (float)(*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 10) + 1 +
              (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 8)) * 0.5;
  _DAT_1004cfa0 =
       (float)(*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0xe) + 1 +
              (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0xc)) * 0.5;
  _DAT_100295a8 =
       (float)(int)(((uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 10) -
                    (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 8)) + 1) * 0.5;
  _DAT_100443dc =
       (float)(int)(((uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0xe) -
                    (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0xc)) + 1) * 0.5;
  *(undefined4 *)(*(int *)(DAT_1005b75c + 0x194) + 0x36) =
       *(undefined4 *)(*(int *)(DAT_1005b75c + 0x194) + 0x42);
  *(undefined4 *)(*(int *)(DAT_1005b75c + 0x194) + 0x3a) =
       *(undefined4 *)(*(int *)(DAT_1005b75c + 0x194) + 0x46);
  *(undefined4 *)(*(int *)(DAT_1005b75c + 0x194) + 0x3e) =
       *(undefined4 *)(*(int *)(DAT_1005b75c + 0x194) + 0x4a);
  _DAT_10046498 = (float)(int)*(short *)(*(int *)(DAT_1005b75c + 0x194) + 0x30) * 6.1035156e-05;
  _DAT_100464bc = (float)(int)*(short *)(*(int *)(DAT_1005b75c + 0x194) + 0x32) * 6.1035156e-05;
  _DAT_1004c4e8 = (float)(int)*(short *)(*(int *)(DAT_1005b75c + 0x194) + 0x34) * 6.1035156e-05;
  iVar8 = *(int *)(DAT_1005b75c + 0x194);
  if (DAT_10029320 == 0) {
    FUN_10001110(iVar8 + 0x36,iVar8 + 0x3a,iVar8 + 0x3e,local_44,
                 CONCAT31((int3)((uint)(iVar8 + 0x50) >> 8),*(undefined1 *)(iVar8 + 0x5a)),
                 iVar8 + 0x4e,iVar8 + 0x50,iVar8 + 0x52);
  }
  else {
    *(undefined2 *)(iVar8 + 0x52) = 0;
    *(undefined2 *)(*(int *)(DAT_1005b75c + 0x194) + 0x50) = 0;
    *(undefined2 *)(*(int *)(DAT_1005b75c + 0x194) + 0x4e) = 0;
    if (*(short *)(*(int *)(DAT_1005b75c + 0x194) + 0x32) <
        *(short *)(*(int *)(DAT_1005b75c + 0x194) + 0x30)) {
      iVar8 = (uint)DAT_10029320 << (DAT_10029324 & 0x1f);
      param_1 = (int *)(float)iVar8;
      fVar3 = ((float)iVar8 * _DAT_10046498) / _DAT_100464bc;
    }
    else {
      fVar3 = (float)(int)((uint)DAT_10029320 << (DAT_10029324 & 0x1f));
      param_1 = (int *)((fVar3 * _DAT_100464bc) / _DAT_10046498);
    }
    _DAT_10046498 = 1.0 / ((float)param_1 * _DAT_1004c4e8);
    _DAT_100464bc = 1.0 / (fVar3 * _DAT_1004c4e8);
  }
  _DAT_100443b4 = (float)(int)DAT_100580b8[5];
  _DAT_10046468 = (float)(int)DAT_100580b8[6];
  DAT_10056930 = 0;
  DAT_10046450 = _DAT_1004c4e8 * _DAT_100443b4;
  DAT_100464b4 = _DAT_1004c4e8 * _DAT_10046468;
  FUN_1000a8b0();
  iVar8 = *(int *)(DAT_1005b75c + 0x194);
  FUN_1000a900(-*(short *)(iVar8 + 0x54),*(short *)(iVar8 + 0x56),-*(short *)(iVar8 + 0x58));
  iVar8 = *(int *)(DAT_1005b75c + 0x194);
  FUN_1000a900(-*(short *)(iVar8 + 0x4e),*(short *)(iVar8 + 0x50),-*(short *)(iVar8 + 0x52));
  iVar8 = *(int *)(DAT_1005b75c + 0x194);
  FUN_1000afc0(-(float)*(int *)(iVar8 + 0x36),-(float)*(int *)(iVar8 + 0x3a),
               -(float)*(int *)(iVar8 + 0x3e));
  if ((DAT_100292b0 & 0x2000000) != 0) {
    iVar8 = *(int *)(DAT_1005b75c + 0x194);
    uVar6 = (undefined2)((uint)DAT_1005b75c >> 0x10);
    FUN_100010e0(CONCAT22(uVar6,*(undefined2 *)(iVar8 + 0x4e)),
                 CONCAT22((short)((uint)&puStack_3c >> 0x10),*(undefined2 *)(iVar8 + 0x50)),
                 CONCAT22(uVar6,*(undefined2 *)(iVar8 + 0x52)),&puStack_3c);
    iVar8 = *(int *)(DAT_1005b75c + 0x194);
    FUN_100010e0(CONCAT22(extraout_var,*(undefined2 *)(iVar8 + 0x54)),
                 CONCAT22((short)((uint)&uStack_28 >> 0x10),*(undefined2 *)(iVar8 + 0x56)),
                 CONCAT22(extraout_var,*(undefined2 *)(iVar8 + 0x58)),&uStack_28);
    FUN_100010c0(&uStack_28,&puStack_3c,auStack_14);
    uStack_36 = 0;
    uStack_38 = 0;
    puStack_3c = (undefined4 *)(uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0x30);
    uStack_30 = 0;
    uStack_34 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 0x32);
    uStack_2c = 0x4000;
    FUN_100010c0(&puStack_3c,auStack_14,&uStack_28);
    puVar7 = *(undefined4 **)(DAT_1005b75c + 0x32c);
    *puVar7 = uStack_28;
    puVar7[1] = uStack_24;
    puVar7[2] = uStack_20;
    puVar7[3] = uStack_1c;
    *(undefined2 *)(puVar7 + 4) = uStack_18;
  }
  if ((DAT_100292b0 & 0x200) != 0) {
    fVar3 = (float)**(byte **)(DAT_1005b75c + 0x33c) * 0.003921569;
    _DAT_100464c0 = (float)(byte)DAT_100580b8[0x11] * fVar3 * 0.003921569;
    _DAT_100464c8 = (float)*(byte *)((int)DAT_100580b8 + 0x45) * fVar3 * 0.003921569;
    DAT_10046474 = 0;
    _DAT_100464c4 = (float)*(byte *)((int)DAT_100580b8 + 0x46) * fVar3 * 0.003921569;
    FUN_1001c880((int)puVar1);
  }
  if (puVar1[2] != 0) {
    FUN_1001c0b0((int)puVar1 + puVar1[2],puVar9,0);
  }
  puVar7 = (undefined4 *)*puVar9;
  if (puVar7 == puStack_3c) {
    puVar9 = &DAT_10027578;
    puVar10 = puVar7;
    for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
      *puVar10 = *puVar9;
      puVar9 = puVar9 + 1;
      puVar10 = puVar10 + 1;
    }
    *(undefined2 *)(puVar7 + 6) = 0xffff;
    puVar7 = puVar7 + 7;
    *puVar1 = puVar7;
    puVar9 = puVar1;
  }
  if ((*(int *)(uStack_34 + 0xc) != 0) &&
     (FUN_1001c0b0(uStack_34 + *(int *)(uStack_34 + 0xc),puVar9,0), (undefined4 *)*puVar9 != puVar7)
     ) {
    FUN_1000b440(uStack_30,extraout_EDX,uStack_30,(int)puVar7);
  }
  return 0;
}

/* 1001be14  WorldToView  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 WorldToView(void)

{
  float fVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 extraout_var;
  int extraout_EDX;
  short sVar4;
  int unaff_EBX;
  int unaff_EBP;
  undefined4 *puVar5;
  undefined4 *puVar6;
  undefined4 *unaff_EDI;
  undefined4 *puVar7;
  undefined4 *in_stack_00000010;
  undefined4 *in_stack_00000014;
  int in_stack_0000001c;
  undefined4 uStack00000020;
  short in_stack_00000024;
  short in_stack_00000026;
  undefined2 in_stack_00000028;
  short in_stack_0000002a;
  short in_stack_0000002c;
  short in_stack_0000002e;
  undefined2 in_stack_00000030;
  undefined4 uStack00000034;
  undefined4 in_stack_00000038;
  undefined4 in_stack_0000003c;
  undefined4 in_stack_00000040;
  undefined2 in_stack_00000044;
  undefined1 uStack00000048;
  uint in_stack_00000060;
  
  FUN_1000a8b0();
  iVar2 = *(int *)(DAT_1005b75c + 0x194);
  FUN_1000a900(-*(short *)(iVar2 + 0x54),*(short *)(iVar2 + 0x56),-*(short *)(iVar2 + 0x58));
  iVar2 = *(int *)(DAT_1005b75c + 0x194);
  FUN_1000a900(-*(short *)(iVar2 + 0x4e),*(short *)(iVar2 + 0x50),-*(short *)(iVar2 + 0x52));
  iVar2 = *(int *)(DAT_1005b75c + 0x194);
  FUN_1000afc0(-(float)*(int *)(iVar2 + 0x36),-(float)*(int *)(iVar2 + 0x3a),
               -(float)*(int *)(iVar2 + 0x3e));
  sVar4 = (short)unaff_EBX;
  if ((DAT_100292b0 & 0x2000000) != 0) {
    iVar2 = *(int *)(DAT_1005b75c + 0x194);
    uVar3 = (undefined2)((uint)DAT_1005b75c >> 0x10);
    FUN_100010e0(CONCAT22(uVar3,*(undefined2 *)(iVar2 + 0x4e)),
                 CONCAT22((short)((uint)&uStack00000020 >> 0x10),*(undefined2 *)(iVar2 + 0x50)),
                 CONCAT22(uVar3,*(undefined2 *)(iVar2 + 0x52)),&uStack00000020);
    iVar2 = *(int *)(DAT_1005b75c + 0x194);
    FUN_100010e0(CONCAT22(extraout_var,*(undefined2 *)(iVar2 + 0x54)),
                 CONCAT22((short)((uint)&uStack00000034 >> 0x10),*(undefined2 *)(iVar2 + 0x56)),
                 CONCAT22(extraout_var,*(undefined2 *)(iVar2 + 0x58)),&uStack00000034);
    FUN_100010c0(&uStack00000034,&uStack00000020,&uStack00000048);
    uStack00000020 = CONCAT22(sVar4,*(undefined2 *)(*(int *)(DAT_1005b75c + 0x194) + 0x30));
    in_stack_00000028 = *(undefined2 *)(*(int *)(DAT_1005b75c + 0x194) + 0x32);
    in_stack_00000030 = 0x4000;
    in_stack_00000024 = sVar4;
    in_stack_00000026 = sVar4;
    in_stack_0000002a = sVar4;
    in_stack_0000002c = sVar4;
    in_stack_0000002e = sVar4;
    FUN_100010c0(&uStack00000020,&uStack00000048,&uStack00000034);
    puVar5 = *(undefined4 **)(DAT_1005b75c + 0x32c);
    *puVar5 = uStack00000034;
    puVar5[1] = in_stack_00000038;
    puVar5[2] = in_stack_0000003c;
    puVar5[3] = in_stack_00000040;
    *(undefined2 *)(puVar5 + 4) = in_stack_00000044;
  }
  if ((DAT_100292b0 & 0x200) != 0) {
    fVar1 = (float)**(byte **)(DAT_1005b75c + 0x33c) * 0.003921569;
    _DAT_100464c0 = (float)*(byte *)(DAT_100580b8 + 0x44) * fVar1 * 0.003921569;
    _DAT_100464c8 = (float)*(byte *)(DAT_100580b8 + 0x45) * fVar1 * 0.003921569;
    in_stack_00000060 = (uint)*(byte *)(DAT_100580b8 + 0x46);
    _DAT_100464c4 = (float)in_stack_00000060 * fVar1 * 0.003921569;
    DAT_10046474 = unaff_EBX;
    FUN_1001c880(unaff_EBP);
  }
  if (*(int *)(unaff_EBP + 8) != unaff_EBX) {
    FUN_1001c0b0(unaff_EBP + *(int *)(unaff_EBP + 8),unaff_EDI,sVar4);
  }
  puVar5 = (undefined4 *)*unaff_EDI;
  if (puVar5 == in_stack_00000014) {
    puVar6 = &DAT_10027578;
    puVar7 = puVar5;
    for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar7 = *puVar6;
      puVar6 = puVar6 + 1;
      puVar7 = puVar7 + 1;
    }
    *(undefined2 *)(puVar5 + 6) = 0xffff;
    puVar5 = puVar5 + 7;
    *in_stack_00000010 = puVar5;
    unaff_EDI = in_stack_00000010;
  }
  if (*(int *)(in_stack_0000001c + 0xc) != unaff_EBX) {
    FUN_1001c0b0(in_stack_0000001c + *(int *)(in_stack_0000001c + 0xc),unaff_EDI,sVar4);
    if ((undefined4 *)*unaff_EDI != puVar5) {
      FUN_1000b440(uStack00000020,extraout_EDX,uStack00000020,(int)puVar5);
    }
  }
  return 0;
}

/* 1001c0b0  FUN_1001c0b0  (analyzer) */
uint FUN_1001c0b0(int param_1,undefined4 *param_2,short param_3)

{
  int *piVar1;
  undefined2 uVar2;
  char cVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  ushort *puVar8;
  int iVar9;
  undefined4 uVar10;
  undefined2 *puVar11;
  undefined2 *puVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  undefined2 *local_2c;
  int local_28;
  float fStack_24;
  float fStack_20;
  float fStack_1c;
  float fStack_18;
  float fStack_14;
  int local_10;
  float fStack_c;
  float fStack_8;
  undefined2 *puStack_4;
  
  DAT_1004644c = (undefined2 *)*param_2;
  local_28 = 0;
  local_2c = (undefined2 *)0x0;
  do {
    if ((*(uint *)(param_1 + 0x3e) & 0x80000000) == 0) {
      if (((((*(uint *)(param_1 + 0x3a) & 0x10000000) == 0) &&
           (iVar4 = SelectDistanceObjects(param_1), iVar4 != 0)) &&
          (DAT_1004644c <
           (undefined2 *)
           (**(int **)(DAT_1005b75c + 0x2e0) + -5000 + **(int **)(DAT_1005b75c + 0x2d4)))) &&
         (param_3 == 0)) {
        uVar2 = *(undefined2 *)(iVar4 + 6);
        uVar10 = CONCAT22(0x8000,uVar2);
        DAT_10056944 = uVar2;
        DAT_10057160 = FUN_10001170(uVar10,0x10);
        DAT_10056948 = FUN_10001170(uVar10,7);
        if (*(ushort *)(iVar4 + 0x36) == 0xffff) {
          DAT_10056940 = *(short **)(**(int **)(DAT_1005b75c + 0x4f8) + -4);
          puVar8 = (ushort *)*DAT_10046444;
          DAT_10052fc0 = (byte *)*DAT_10052fc4;
          DAT_1004c4f4 = 0;
        }
        else {
          DAT_10056940 = *(short **)
                          (**(int **)(DAT_1005b75c + 0x4f8) + (uint)*(ushort *)(iVar4 + 0x36) * 4);
          if (DAT_10056940 == (short *)0x0) {
            DAT_10056940 = *(short **)(**(int **)(DAT_1005b75c + 0x4f8) + -4);
          }
          puVar8 = (ushort *)DAT_10046444[*(ushort *)(iVar4 + 0x36) + 1];
          DAT_10052fc0 = (byte *)DAT_10052fc4[*(ushort *)(iVar4 + 0x36) + 1];
          DAT_1004c4f4 = *(undefined4 *)(DAT_10046440 + 4 + (uint)*(ushort *)(iVar4 + 0x36) * 4);
        }
        if (*DAT_10056940 == 0) {
          local_10 = CONCAT22(local_10._2_2_,DAT_10056940[2]);
        }
        else {
          local_10 = 0;
        }
        if (((puVar8 != (ushort *)0x0) && ((short)local_10 + 8 < 0x801)) &&
           (DAT_1004c4ec = *puVar8, DAT_1004c4ec < 0x801)) {
          DAT_100463e8 = puVar8 + 1;
          uVar5 = ComposeObjectFrame();
          return uVar5;
        }
        DAT_10056940 = (short *)0x0;
        DAT_1004c4ec = 0;
        DAT_100463e8 = (ushort *)0x0;
        DAT_10052fc0 = (byte *)0x0;
        FUN_1000b3f0();
        fStack_14 = (float)*(int *)(iVar4 + 0x26);
        fStack_18 = (float)*(int *)(iVar4 + 0x2a);
        fStack_1c = (float)*(int *)(iVar4 + 0x2e);
        puStack_4 = (undefined2 *)(float)*(int *)(iVar4 + 0x1a);
        fStack_8 = (float)*(int *)(iVar4 + 0x1e);
        fStack_c = (float)*(int *)(iVar4 + 0x22);
        iVar6 = FUN_10001170(uVar10,3);
        if ((iVar6 == 0) ||
           (((*(short *)(iVar6 + 4) == 0 && (*(short *)(iVar6 + 6) == 0)) &&
            (*(short *)(iVar6 + 8) == 0)))) {
          fVar13 = fStack_14;
          fVar14 = fStack_18;
          fVar15 = fStack_1c;
        }
        else {
          fStack_24 = (float)*(int *)(iVar6 + 0x1a);
          fStack_20 = (float)*(int *)(iVar6 + 0x16);
          fVar13 = fStack_24 + fStack_1c;
          fStack_1c = (float)*(int *)(iVar6 + 0x12);
          FUN_1000afc0((float)*(int *)(iVar6 + 0x12) + fStack_14,fStack_20 + fStack_18,fVar13);
          FUN_1000ac60(-*(short *)(iVar6 + 4),*(short *)(iVar6 + 6),-*(short *)(iVar6 + 8));
          fVar13 = -fStack_1c;
          fVar14 = -fStack_20;
          fVar15 = -fStack_24;
        }
        FUN_1000afc0(fVar13,fVar14,fVar15);
        cVar3 = TransformShape(0.0,0.0,0.0,(float)puStack_4,fStack_8,fStack_c);
        if ((cVar3 == '\0') || ((*(uint *)(iVar4 + 0x3a) & 0x4000000) != 0)) {
          local_28 = local_28 + 1;
          FUN_1001f4d0(DAT_10056940);
          puStack_4 = local_2c;
          puVar12 = DAT_1004644c;
          local_2c = DAT_1004644c;
          *DAT_1004644c = 0;
          puVar12[1] = 0x18;
          puVar12[2] = uVar2;
          *(int *)(puVar12 + 3) = iVar4;
          puVar12[0xb] = 0;
          *(undefined2 **)(puVar12 + 7) = puStack_4;
          *(undefined4 *)(puVar12 + 5) = 0;
          *(undefined4 *)(puVar12 + 9) = 0;
          if (puStack_4 != (undefined2 *)0x0) {
            *(undefined2 **)(puStack_4 + 5) = puVar12;
          }
          iVar6 = FUN_10001170(uVar10,0xb);
          if (iVar6 == 0) {
            uVar5 = (uint)(ushort)local_2c[1];
          }
          else {
            uVar5 = (uint)(ushort)local_2c[1];
            *(undefined2 *)(uVar5 + (int)local_2c) = 4;
            *(short *)((int)local_2c + uVar5 + 2) = (*(short *)(iVar6 + 4) + 2) * 2;
            iVar9 = 0;
            if (*(short *)(iVar6 + 4) != 0) {
              puVar12 = (undefined2 *)((int)local_2c + uVar5 + 4);
              puVar11 = (undefined2 *)(iVar6 + 8);
              do {
                iVar9 = iVar9 + 1;
                *puVar12 = *puVar11;
                puVar12 = puVar12 + 1;
                puVar11 = puVar11 + 3;
              } while (iVar9 < (int)(uint)*(ushort *)(iVar6 + 4));
            }
            uVar5 = *(ushort *)((int)local_2c + uVar5 + 2) + uVar5;
          }
          puVar12 = (undefined2 *)((int)local_2c + uVar5);
          DAT_1004644c = puVar12 + 3;
          *puVar12 = 8;
          puVar12[1] = 6;
          puVar12[2] = 0;
          *DAT_1004644c = 0xffff;
          if ((1 << ((byte)*(ushort *)(iVar4 + 0x38) & 0xf) &
              (uint)*(ushort *)
                     (*(int *)(DAT_1005b75c + 0x410) + (uint)(*(ushort *)(iVar4 + 0x38) >> 4) * 2))
              == 0) {
            if (DAT_10052fc0 != (byte *)0x0) {
              FUN_1001d7b0(DAT_10052fc0,(int)DAT_100463e8,&DAT_1004644c,&local_2c,local_10);
            }
            if ((*(byte *)(local_2c + 0xb) & 8) != 0) {
              DAT_10029580 = CONCAT22(DAT_10029580._2_2_,1);
            }
            FUN_100206d0(iVar4,local_2c,0);
            FUN_1001cd90();
            if (DAT_100295a0 != 0) {
              FUN_10022140((short)local_10 + 8);
            }
          }
          uVar5 = DAT_10029580;
          DAT_1004644c = DAT_1004644c + 1;
          iVar6 = *(int *)(iVar4 + 8);
          if (iVar6 != 0) {
            DAT_10029580 = DAT_10029580 & 0xffff0000;
            *(undefined2 **)(local_2c + 9) = DAT_1004644c;
            uVar7 = FUN_1001c0b0(iVar4 + iVar6,&DAT_1004644c,0);
            if ((short)uVar7 == 0) {
              *(undefined4 *)((int)fStack_20 + 0x12) = 0;
            }
            if ((ushort)DAT_10029580 != 0) {
              *(byte *)((int)fStack_20 + 0x16) = *(byte *)((int)fStack_20 + 0x16) | 8;
            }
            DAT_10029580._0_2_ = (ushort)DAT_10029580 | (ushort)uVar5;
          }
          if (((*(int *)(local_2c + 9) == 0) && (puVar12[2] == 0)) && (DAT_100295a0 == 0)) {
            DAT_1004644c = local_2c;
            local_2c = puStack_4;
            if (puStack_4 != (undefined2 *)0x0) {
              *(undefined4 *)(puStack_4 + 5) = 0;
            }
            local_28 = local_28 + -1;
          }
        }
        goto LAB_1001c846;
      }
      if (((*(uint *)(param_1 + 0x3e) & 0x80000000) != 0) || (param_3 != 0)) goto LAB_1001c5cd;
    }
    else {
LAB_1001c5cd:
      if (((DAT_100292b0 & 0x1000000) != 0) &&
         ((iVar4 = SelectDistanceObjects(param_1), iVar4 != 0 &&
          (DAT_1004644c <
           (undefined2 *)
           (**(int **)(DAT_1005b75c + 0x2e0) + -5000 + **(int **)(DAT_1005b75c + 0x2d4)))))) {
        uVar2 = *(undefined2 *)(iVar4 + 6);
        DAT_10056944 = uVar2;
        FUN_1000b3f0();
        fStack_14 = (float)*(int *)(iVar4 + 0x26);
        fStack_18 = (float)*(int *)(iVar4 + 0x2a);
        fStack_1c = (float)*(int *)(iVar4 + 0x2e);
        puStack_4 = (undefined2 *)(float)*(int *)(iVar4 + 0x1a);
        fStack_8 = (float)*(int *)(iVar4 + 0x1e);
        fStack_c = (float)*(int *)(iVar4 + 0x22);
        iVar6 = FUN_10001170(CONCAT22(0x8000,uVar2),3);
        if ((iVar6 == 0) ||
           (((*(short *)(iVar6 + 4) == 0 && (*(short *)(iVar6 + 6) == 0)) &&
            (*(short *)(iVar6 + 8) == 0)))) {
          fVar13 = fStack_14;
          fVar14 = fStack_18;
          fVar15 = fStack_1c;
        }
        else {
          fStack_24 = (float)*(int *)(iVar6 + 0x1a);
          fStack_20 = (float)*(int *)(iVar6 + 0x16);
          fVar13 = fStack_24 + fStack_1c;
          fStack_1c = (float)*(int *)(iVar6 + 0x12);
          FUN_1000afc0((float)*(int *)(iVar6 + 0x12) + fStack_14,fStack_20 + fStack_18,fVar13);
          FUN_1000ac60(-*(short *)(iVar6 + 4),*(short *)(iVar6 + 6),-*(short *)(iVar6 + 8));
          fVar13 = -fStack_1c;
          fVar14 = -fStack_20;
          fVar15 = -fStack_24;
        }
        FUN_1000afc0(fVar13,fVar14,fVar15);
        cVar3 = TransformShape(0.0,0.0,0.0,(float)puStack_4,fStack_8,fStack_c);
        puVar11 = local_2c;
        puVar12 = DAT_1004644c;
        if ((cVar3 == '\0') || ((*(uint *)(iVar4 + 0x3a) & 0x4000000) != 0)) {
          local_2c = DAT_1004644c;
          *DAT_1004644c = 0;
          local_28 = local_28 + 1;
          DAT_1004644c[1] = 0x18;
          DAT_1004644c[2] = uVar2;
          *(int *)(DAT_1004644c + 3) = iVar4;
          DAT_1004644c[0xb] = 0;
          *(undefined2 **)(DAT_1004644c + 7) = puVar11;
          *(undefined4 *)(DAT_1004644c + 5) = 0;
          *(undefined4 *)(DAT_1004644c + 9) = 0;
          if (puVar11 != (undefined2 *)0x0) {
            *(undefined2 **)(puVar11 + 5) = DAT_1004644c;
          }
          uVar5 = (uint)(ushort)DAT_1004644c[1];
          *(undefined2 *)(uVar5 + (int)DAT_1004644c) = 8;
          *(undefined2 *)((int)DAT_1004644c + uVar5 + 2) = 6;
          *(undefined2 *)((int)DAT_1004644c + uVar5 + 4) = 0;
          DAT_1004644c = (undefined2 *)((int)DAT_1004644c + uVar5 + 6);
          *DAT_1004644c = 0xffff;
          if ((1 << ((byte)*(ushort *)(iVar4 + 0x38) & 0xf) &
              (uint)*(ushort *)
                     (*(int *)(DAT_1005b75c + 0x410) + (uint)(*(ushort *)(iVar4 + 0x38) >> 4) * 2))
              == 0) {
            FUN_100206d0(iVar4,puVar12,1);
          }
          DAT_1004644c = DAT_1004644c + 1;
          iVar6 = *(int *)(iVar4 + 8);
          if (iVar6 != 0) {
            *(undefined2 **)(local_2c + 9) = DAT_1004644c;
            uVar5 = FUN_1001c0b0(iVar4 + iVar6,&DAT_1004644c,1);
            if ((short)uVar5 == 0) {
              *(undefined4 *)((int)fStack_20 + 0x12) = 0;
            }
          }
        }
LAB_1001c846:
        FUN_1000b420();
      }
    }
    puVar12 = DAT_1004644c;
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
    if (*piVar1 == 0) {
      *param_2 = DAT_1004644c;
      return CONCAT22((short)((uint)puVar12 >> 0x10),(undefined2)local_28);
    }
  } while( true );
}

/* 1001c26e  ComposeObjectFrame  (inferred) */
uint ComposeObjectFrame(void)

{
  undefined4 *puVar1;
  ushort uVar2;
  undefined4 uVar3;
  char cVar4;
  ushort *puVar5;
  uint uVar6;
  ushort *puVar7;
  int iVar8;
  ushort uVar9;
  short sVar10;
  ushort *unaff_EBX;
  undefined4 unaff_EBP;
  ushort *puVar11;
  ushort *unaff_ESI;
  undefined2 *puVar12;
  undefined4 uStack00000010;
  undefined2 uStack00000014;
  float in_stack_00000018;
  float in_stack_0000001c;
  float in_stack_00000020;
  float in_stack_00000024;
  float in_stack_00000028;
  short sStack0000002c;
  undefined2 uStack0000002e;
  float in_stack_00000030;
  float in_stack_00000034;
  ushort *in_stack_00000038;
  int in_stack_00000040;
  undefined4 *in_stack_00000044;
  ushort in_stack_00000048;
  float fVar13;
  float fVar14;
  float fVar15;
  
code_r0x1001c26e:
  FUN_1000b3f0();
  in_stack_00000028 = (float)*(int *)(unaff_ESI + 0x13);
  in_stack_00000024 = (float)*(int *)(unaff_ESI + 0x15);
  in_stack_00000020 = (float)*(int *)(unaff_ESI + 0x17);
  in_stack_00000038 = (ushort *)(float)*(int *)(unaff_ESI + 0xd);
  in_stack_00000034 = (float)*(int *)(unaff_ESI + 0xf);
  in_stack_00000030 = (float)*(int *)(unaff_ESI + 0x11);
  puVar5 = (ushort *)FUN_10001170(unaff_EBP,3);
  uVar9 = (ushort)unaff_EBX;
  if ((puVar5 == unaff_EBX) ||
     (((puVar5[2] == uVar9 && (puVar5[3] == uVar9)) && (puVar5[4] == uVar9)))) {
    fVar13 = in_stack_00000028;
    fVar14 = in_stack_00000024;
    fVar15 = in_stack_00000020;
  }
  else {
    in_stack_00000018 = (float)*(int *)(puVar5 + 0xd);
    in_stack_0000001c = (float)*(int *)(puVar5 + 0xb);
    fVar13 = in_stack_00000018 + in_stack_00000020;
    in_stack_00000020 = (float)*(int *)(puVar5 + 9);
    FUN_1000afc0((float)*(int *)(puVar5 + 9) + in_stack_00000028,
                 in_stack_0000001c + in_stack_00000024,fVar13);
    FUN_1000ac60(-puVar5[2],puVar5[3],-puVar5[4]);
    fVar13 = -in_stack_00000020;
    fVar14 = -in_stack_0000001c;
    fVar15 = -in_stack_00000018;
  }
  FUN_1000afc0(fVar13,fVar14,fVar15);
  cVar4 = TransformShape((float)unaff_EBX,(float)unaff_EBX,(float)unaff_EBX,(float)in_stack_00000038
                         ,in_stack_00000034,in_stack_00000030);
  if ((cVar4 == (char)unaff_EBX) || ((*(uint *)(unaff_ESI + 0x1d) & 0x4000000) != 0)) {
    _uStack00000014 = _uStack00000014 + 1;
    FUN_1001f4d0((short *)DAT_10056940);
    in_stack_00000038 = uStack00000010;
    puVar5 = DAT_1004644c;
    uStack00000010 = DAT_1004644c;
    *DAT_1004644c = uVar9;
    puVar5[1] = 0x18;
    puVar5[2] = (ushort)unaff_EBP;
    *(ushort **)(puVar5 + 3) = unaff_ESI;
    puVar5[0xb] = uVar9;
    *(ushort **)(puVar5 + 7) = in_stack_00000038;
    *(ushort **)(puVar5 + 5) = unaff_EBX;
    *(ushort **)(puVar5 + 9) = unaff_EBX;
    if (in_stack_00000038 != unaff_EBX) {
      *(ushort **)(in_stack_00000038 + 5) = puVar5;
    }
    puVar5 = (ushort *)FUN_10001170(unaff_EBP,0xb);
    if (puVar5 == unaff_EBX) {
      uVar6 = (uint)uStack00000010[1];
    }
    else {
      uVar6 = (uint)uStack00000010[1];
      *(undefined2 *)(uVar6 + (int)uStack00000010) = 4;
      *(ushort *)((int)uStack00000010 + uVar6 + 2) = (puVar5[2] + 2) * 2;
      iVar8 = 0;
      if (uVar9 < puVar5[2]) {
        puVar7 = (ushort *)((int)uStack00000010 + uVar6 + 4);
        puVar11 = puVar5 + 4;
        do {
          iVar8 = iVar8 + 1;
          *puVar7 = *puVar11;
          puVar7 = puVar7 + 1;
          puVar11 = puVar11 + 3;
        } while (iVar8 < (int)(uint)puVar5[2]);
        unaff_EBX = (ushort *)0x0;
      }
      uVar6 = *(ushort *)((int)uStack00000010 + uVar6 + 2) + uVar6;
    }
    puVar12 = (undefined2 *)((int)uStack00000010 + uVar6);
    DAT_1004644c = puVar12 + 3;
    *puVar12 = 8;
    puVar12[1] = 6;
    sVar10 = (short)unaff_EBX;
    puVar12[2] = sVar10;
    *DAT_1004644c = 0xffff;
    if ((1 << ((byte)unaff_ESI[0x1c] & 0xf) &
        (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x410) + (uint)(unaff_ESI[0x1c] >> 4) * 2)) == 0)
    {
      if (DAT_10052fc0 != unaff_EBX) {
        FUN_1001d7b0((byte *)DAT_10052fc0,(int)DAT_100463e8,&DAT_1004644c,&uStack00000010,
                     (int)_sStack0000002c);
      }
      if ((uStack00000010[0xb] & 8) != 0) {
        DAT_10029580 = CONCAT22(DAT_10029580._2_2_,1);
      }
      FUN_100206d0((int)unaff_ESI,uStack00000010,sVar10);
      FUN_1001cd90();
      if (DAT_100295a0 != unaff_EBX) {
        FUN_10022140(sStack0000002c + 8);
      }
    }
    uVar3 = DAT_10029580;
    DAT_1004644c = DAT_1004644c + 1;
    puVar5 = *(ushort **)(unaff_ESI + 4);
    if (puVar5 != unaff_EBX) {
      DAT_10029580 = CONCAT22(DAT_10029580._2_2_,sVar10);
      *(ushort **)(uStack00000010 + 9) = DAT_1004644c;
      uVar6 = FUN_1001c0b0((int)unaff_ESI + (int)puVar5,&DAT_1004644c,sVar10);
      if ((short)uVar6 == 0) {
        *(ushort **)((int)in_stack_0000001c + 0x12) = unaff_EBX;
      }
      if ((ushort)DAT_10029580 != sVar10) {
        *(byte *)((int)in_stack_0000001c + 0x16) = *(byte *)((int)in_stack_0000001c + 0x16) | 8;
      }
      DAT_10029580._0_2_ = (ushort)DAT_10029580 | (ushort)uVar3;
    }
    if (((*(ushort **)(uStack00000010 + 9) == unaff_EBX) && (puVar12[2] == sVar10)) &&
       (DAT_100295a0 == unaff_EBX)) {
      DAT_1004644c = uStack00000010;
      uStack00000010 = in_stack_00000038;
      if (in_stack_00000038 != unaff_EBX) {
        *(ushort **)(in_stack_00000038 + 5) = unaff_EBX;
      }
      _uStack00000014 = _uStack00000014 + -1;
    }
  }
  do {
    FUN_1000b420();
    iVar8 = in_stack_00000040;
LAB_1001c84f:
    do {
      do {
        puVar5 = DAT_1004644c;
        puVar1 = (undefined4 *)(iVar8 + 0xc);
        iVar8 = iVar8 + (int)*puVar1;
        if ((ushort *)*puVar1 == unaff_EBX) {
          *in_stack_00000044 = DAT_1004644c;
          return CONCAT22((short)((uint)puVar5 >> 0x10),uStack00000014);
        }
        uVar9 = (ushort)unaff_EBX;
        in_stack_00000040 = iVar8;
        if ((*(uint *)(iVar8 + 0x3e) & 0x80000000) == 0) {
          if ((*(uint *)(iVar8 + 0x3a) & 0x10000000) == 0) {
            unaff_ESI = (ushort *)SelectDistanceObjects(iVar8);
            if (((unaff_ESI != unaff_EBX) &&
                (DAT_1004644c <
                 (ushort *)
                 (**(int **)(DAT_1005b75c + 0x2e0) + -5000 + **(int **)(DAT_1005b75c + 0x2d4)))) &&
               (in_stack_00000048 == uVar9)) {
              DAT_10056944 = unaff_ESI[3];
              unaff_EBP = CONCAT22(0x8000,DAT_10056944);
              DAT_10057160 = FUN_10001170(unaff_EBP,0x10);
              DAT_10056948 = FUN_10001170(unaff_EBP,7);
              if (unaff_ESI[0x1b] == 0xffff) {
                DAT_10056940 = *(ushort **)(**(int **)(DAT_1005b75c + 0x4f8) + -4);
                puVar5 = (ushort *)*DAT_10046444;
                DAT_10052fc0 = (ushort *)*DAT_10052fc4;
                DAT_1004c4f4 = unaff_EBX;
              }
              else {
                DAT_10056940 = *(ushort **)
                                (**(int **)(DAT_1005b75c + 0x4f8) + (uint)unaff_ESI[0x1b] * 4);
                if (DAT_10056940 == unaff_EBX) {
                  DAT_10056940 = *(ushort **)(**(int **)(DAT_1005b75c + 0x4f8) + -4);
                }
                puVar5 = (ushort *)DAT_10046444[unaff_ESI[0x1b] + 1];
                DAT_10052fc0 = (ushort *)DAT_10052fc4[unaff_ESI[0x1b] + 1];
                DAT_1004c4f4 = *(ushort **)(DAT_10046440 + 4 + (uint)unaff_ESI[0x1b] * 4);
              }
              if (*DAT_10056940 == uVar9) {
                _sStack0000002c = (ushort *)CONCAT22(uStack0000002e,DAT_10056940[2]);
              }
              else {
                _sStack0000002c = unaff_EBX;
              }
              if (((puVar5 != unaff_EBX) && (sStack0000002c + 8 < 0x801)) &&
                 (DAT_1004c4ec = *puVar5, DAT_1004c4ec < 0x801)) {
                DAT_100463e8 = puVar5 + 1;
                uVar6 = ComposeObjectFrame();
                return uVar6;
              }
              DAT_100463e8 = unaff_EBX;
              DAT_1004c4ec = uVar9;
              DAT_10052fc0 = unaff_EBX;
              DAT_10056940 = unaff_EBX;
              goto code_r0x1001c26e;
            }
          }
          if (((*(uint *)(iVar8 + 0x3e) & 0x80000000) == 0) && (in_stack_00000048 == uVar9))
          goto LAB_1001c84f;
        }
      } while ((DAT_100292b0 & 0x1000000) == 0);
      puVar5 = (ushort *)SelectDistanceObjects(iVar8);
    } while ((puVar5 == unaff_EBX) ||
            ((ushort *)(**(int **)(DAT_1005b75c + 0x2e0) + -5000 + **(int **)(DAT_1005b75c + 0x2d4))
             <= DAT_1004644c));
    uVar2 = puVar5[3];
    DAT_10056944 = uVar2;
    FUN_1000b3f0();
    in_stack_00000028 = (float)*(int *)(puVar5 + 0x13);
    in_stack_00000024 = (float)*(int *)(puVar5 + 0x15);
    in_stack_00000020 = (float)*(int *)(puVar5 + 0x17);
    in_stack_00000038 = (ushort *)(float)*(int *)(puVar5 + 0xd);
    in_stack_00000034 = (float)*(int *)(puVar5 + 0xf);
    in_stack_00000030 = (float)*(int *)(puVar5 + 0x11);
    puVar7 = (ushort *)FUN_10001170(CONCAT22(0x8000,uVar2),3);
    if ((puVar7 == unaff_EBX) ||
       (((puVar7[2] == uVar9 && (puVar7[3] == uVar9)) && (puVar7[4] == uVar9)))) {
      fVar13 = in_stack_00000028;
      fVar14 = in_stack_00000024;
      fVar15 = in_stack_00000020;
    }
    else {
      in_stack_00000018 = (float)*(int *)(puVar7 + 0xd);
      in_stack_0000001c = (float)*(int *)(puVar7 + 0xb);
      fVar13 = in_stack_00000018 + in_stack_00000020;
      in_stack_00000020 = (float)*(int *)(puVar7 + 9);
      FUN_1000afc0((float)*(int *)(puVar7 + 9) + in_stack_00000028,
                   in_stack_0000001c + in_stack_00000024,fVar13);
      FUN_1000ac60(-puVar7[2],puVar7[3],-puVar7[4]);
      fVar13 = -in_stack_00000020;
      fVar14 = -in_stack_0000001c;
      fVar15 = -in_stack_00000018;
    }
    FUN_1000afc0(fVar13,fVar14,fVar15);
    cVar4 = TransformShape((float)unaff_EBX,(float)unaff_EBX,(float)unaff_EBX,
                           (float)in_stack_00000038,in_stack_00000034,in_stack_00000030);
    puVar11 = uStack00000010;
    puVar7 = DAT_1004644c;
    if ((cVar4 == (char)unaff_EBX) || ((*(uint *)(puVar5 + 0x1d) & 0x4000000) != 0)) {
      uStack00000010 = DAT_1004644c;
      *DAT_1004644c = uVar9;
      _uStack00000014 = _uStack00000014 + 1;
      DAT_1004644c[1] = 0x18;
      DAT_1004644c[2] = uVar2;
      *(ushort **)(DAT_1004644c + 3) = puVar5;
      DAT_1004644c[0xb] = uVar9;
      *(ushort **)(DAT_1004644c + 7) = puVar11;
      *(ushort **)(DAT_1004644c + 5) = unaff_EBX;
      *(ushort **)(DAT_1004644c + 9) = unaff_EBX;
      if (puVar11 != unaff_EBX) {
        *(ushort **)(puVar11 + 5) = DAT_1004644c;
      }
      uVar6 = (uint)DAT_1004644c[1];
      *(undefined2 *)(uVar6 + (int)DAT_1004644c) = 8;
      *(undefined2 *)((int)DAT_1004644c + uVar6 + 2) = 6;
      *(ushort *)((int)DAT_1004644c + uVar6 + 4) = uVar9;
      DAT_1004644c = (ushort *)((int)DAT_1004644c + uVar6 + 6);
      *DAT_1004644c = 0xffff;
      if ((1 << ((byte)puVar5[0x1c] & 0xf) &
          (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x410) + (uint)(puVar5[0x1c] >> 4) * 2)) == 0) {
        FUN_100206d0((int)puVar5,puVar7,1);
      }
      DAT_1004644c = DAT_1004644c + 1;
      puVar7 = *(ushort **)(puVar5 + 4);
      if (puVar7 != unaff_EBX) {
        *(ushort **)(uStack00000010 + 9) = DAT_1004644c;
        uVar6 = FUN_1001c0b0((int)puVar5 + (int)puVar7,&DAT_1004644c,1);
        if ((short)uVar6 == 0) {
          *(ushort **)((int)in_stack_0000001c + 0x12) = unaff_EBX;
        }
      }
    }
  } while( true );
}

/* 1001c880  FUN_1001c880  (analyzer) */
void __cdecl FUN_1001c880(int param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined *puVar8;
  float *pfVar9;
  int unaff_EDI;
  undefined4 uVar10;
  float10 fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float local_8;
  
  iVar7 = DAT_10046474;
  if (**(char **)(DAT_1005b75c + 0x424) == '0') {
    iVar6 = DAT_10046474 * 0x40;
    *(undefined4 *)(&DAT_1004c526 + iVar6) = 0;
    (&DAT_1004c52a)[iVar7 * 0x10] = 0;
    (&DAT_1004c51a)[iVar7 * 0x10] = 0;
    (&DAT_1004c516)[iVar7 * 0x10] = 0;
    (&DAT_1004c512)[iVar7 * 0x10] = 0;
    (&DAT_1004c50e)[iVar7 * 0x10] = 0;
    *(undefined4 *)(&DAT_1004c50a + iVar6) = 0;
    *(undefined4 *)(&DAT_1004c506 + iVar6) = 0;
    *(undefined4 *)(&DAT_1004c502 + iVar6) = 0;
    (&DAT_1004c53c)[iVar7 * 0x10] = 0x3f800000;
    (&DAT_1004c538)[iVar7 * 0x10] = 0x3f800000;
    (&DAT_1004c534)[iVar7 * 0x10] = 0x3f800000;
    (&DAT_1004c532)[iVar7 * 0x20] = 0x200;
    DAT_10046474 = DAT_10046474 + 1;
    return;
  }
  do {
    FUN_1000b3f0();
    fVar12 = (float)*(int *)(param_1 + 0x26);
    uVar4 = *(undefined2 *)(param_1 + 6);
    uVar10 = CONCAT22((short)((uint)unaff_EDI >> 0x10),uVar4);
    fVar13 = (float)*(int *)(param_1 + 0x2a);
    fVar14 = (float)*(int *)(param_1 + 0x2e);
    iVar7 = FUN_10001170(uVar10,3);
    if ((iVar7 != 0) &&
       (((*(short *)(iVar7 + 4) != 0 || (*(short *)(iVar7 + 6) != 0)) ||
        (*(short *)(iVar7 + 8) != 0)))) {
      iVar6 = *(int *)(iVar7 + 0x1a);
      iVar2 = *(int *)(iVar7 + 0x16);
      iVar3 = *(int *)(iVar7 + 0x12);
      FUN_1000afc0((float)iVar3 + fVar12,(float)iVar2 + fVar13,(float)iVar6 + fVar14);
      FUN_1000ac60(-*(short *)(iVar7 + 4),*(short *)(iVar7 + 6),-*(short *)(iVar7 + 8));
      fVar14 = -(float)iVar6;
      fVar13 = -(float)iVar2;
      fVar12 = -(float)iVar3;
    }
    FUN_1000afc0(fVar12,fVar13,fVar14);
    unaff_EDI = FUN_10001170(uVar10,0xe);
    iVar7 = DAT_10046474;
    if (((unaff_EDI != 0) && (DAT_10046474 < 10)) &&
       (((*(ushort *)(unaff_EDI + 0xc) & 0x8000) != 0 && (0 < *(int *)(unaff_EDI + 4))))) {
      iVar6 = DAT_10046474 * 0x40;
      if ((*(ushort *)(unaff_EDI + 0xc) & 0x200) == 0) {
        pfVar9 = (float *)FUN_1000b430();
        fVar12 = (float)*(int *)(unaff_EDI + 0xe);
        fVar14 = (float)*(int *)(unaff_EDI + 0x12);
        fVar13 = (float)*(int *)(unaff_EDI + 0x16);
        *(float *)(&DAT_1004c502 + iVar6) =
             pfVar9[8] * fVar13 + pfVar9[4] * fVar14 + fVar12 * *pfVar9 + pfVar9[0xc];
        *(float *)(&DAT_1004c506 + iVar6) =
             pfVar9[9] * fVar13 + pfVar9[5] * fVar14 + pfVar9[1] * fVar12 + pfVar9[0xd];
        *(float *)(&DAT_1004c50a + iVar6) =
             pfVar9[10] * fVar13 + pfVar9[2] * fVar12 + pfVar9[6] * fVar14 + pfVar9[0xe];
        if (((*(ushort *)(unaff_EDI + 0xc) & 0x2000) == 0) ||
           ((*(ushort *)(unaff_EDI + 0xc) & 0x400) != 0)) {
          FUN_1000b3f0();
          FUN_1000ac60(*(short *)(unaff_EDI + 0x26),*(short *)(unaff_EDI + 0x28),
                       *(short *)(unaff_EDI + 0x2a));
          puVar8 = FUN_1000b430();
          FUN_1000b420();
          (&DAT_1004c50e)[iVar7 * 0x10] = -*(float *)(puVar8 + 0x20);
          (&DAT_1004c512)[iVar7 * 0x10] = -*(float *)(puVar8 + 0x24);
          fVar12 = -*(float *)(puVar8 + 0x28);
        }
        else {
          fVar13 = *(float *)(&DAT_1004c506 + iVar6);
          fVar12 = *(float *)(&DAT_1004c50a + iVar6);
          (&DAT_1004c50e)[iVar7 * 0x10] = *(float *)(&DAT_1004c502 + iVar6) - pfVar9[0xc];
          (&DAT_1004c512)[iVar7 * 0x10] = fVar13 - pfVar9[0xd];
          fVar12 = fVar12 - pfVar9[0xe];
        }
        (&DAT_1004c516)[iVar7 * 0x10] = fVar12;
      }
      else {
        *(undefined4 *)(&DAT_1004c50a + iVar6) = 0;
        *(undefined4 *)(&DAT_1004c506 + iVar6) = 0;
        *(undefined4 *)(&DAT_1004c502 + iVar6) = 0;
        FUN_1000b3f0();
        iVar2 = *(int *)(DAT_1005b75c + 0x194);
        FUN_1000ac60(-*(short *)(iVar2 + 0x54),*(short *)(iVar2 + 0x56),-*(short *)(iVar2 + 0x58));
        puVar8 = FUN_1000b430();
        FUN_1000b420();
        (&DAT_1004c50e)[iVar7 * 0x10] = -*(float *)(puVar8 + 0x20);
        (&DAT_1004c512)[iVar7 * 0x10] = -*(float *)(puVar8 + 0x24);
        (&DAT_1004c516)[iVar7 * 0x10] = *(undefined4 *)(puVar8 + 0x28);
      }
      fVar12 = SQRT((float)(&DAT_1004c516)[iVar7 * 0x10] * (float)(&DAT_1004c516)[iVar7 * 0x10] +
                    (float)(&DAT_1004c512)[iVar7 * 0x10] * (float)(&DAT_1004c512)[iVar7 * 0x10] +
                    (float)(&DAT_1004c50e)[iVar7 * 0x10] * (float)(&DAT_1004c50e)[iVar7 * 0x10]);
      (&DAT_1004c50e)[iVar7 * 0x10] = (float)(&DAT_1004c50e)[iVar7 * 0x10] / fVar12;
      (&DAT_1004c512)[iVar7 * 0x10] = (float)(&DAT_1004c512)[iVar7 * 0x10] / fVar12;
      (&DAT_1004c516)[iVar7 * 0x10] = (float)(&DAT_1004c516)[iVar7 * 0x10] / fVar12;
      (&DAT_1004c534)[iVar7 * 0x10] = (float)*(byte *)(unaff_EDI + 0x3a) * 0.003921569;
      (&DAT_1004c538)[iVar7 * 0x10] = (float)*(byte *)(unaff_EDI + 0x3b) * 0.003921569;
      (&DAT_1004c53c)[iVar7 * 0x10] = (float)*(byte *)(unaff_EDI + 0x3c) * 0.003921569;
      uVar5 = *(undefined2 *)(unaff_EDI + 0xc);
      *(undefined2 *)(&DAT_1004c500 + iVar6) = uVar4;
      (&DAT_1004c532)[iVar7 * 0x20] = uVar5;
      (&DAT_1004c51a)[iVar7 * 0x10] = (float)*(ushort *)(unaff_EDI + 0x32) * 0.01;
      (&DAT_1004c52a)[iVar7 * 0x10] = (float)*(ushort *)(unaff_EDI + 0x36) * 0.01;
      if ((float)(&DAT_1004c51a)[iVar7 * 0x10] < 0.0) {
        (&DAT_1004c51a)[iVar7 * 0x10] = 0;
      }
      if ((float)(&DAT_1004c52a)[iVar7 * 0x10] < 0.0) {
        (&DAT_1004c52a)[iVar7 * 0x10] = 0;
      }
      iVar6 = *(int *)(unaff_EDI + 4);
      fVar11 = (float10)_CIpow();
      fVar11 = (float10)1.0 - (float10)1.0 / fVar11;
      (&DAT_1004c52e)[iVar7 * 0x10] = (float)fVar11;
      if (1.5 <= (float)(&DAT_1004c52a)[iVar7 * 0x10]) {
        (&DAT_1004c52e)[iVar7 * 0x10] =
             (float)(fVar11 / ((float10)iVar6 * (float10)iVar6 * (float10)16.0));
      }
      else {
        (&DAT_1004c52e)[iVar7 * 0x10] = (float)(fVar11 / (float10)iVar6);
      }
      if (0.001 <= (float)(&DAT_1004c51a)[iVar7 * 0x10]) {
        fVar12 = 1.0 - (float)*(ushort *)(unaff_EDI + 0x40) * -0.01;
        if (fVar12 <= 20.0) {
          local_8 = 1.0 - (20.0 - fVar12) * -0.05;
        }
        else {
          local_8 = 1.0;
        }
        fVar11 = (float10)_CIpow();
        (&DAT_1004c522)[iVar7 * 0x10] = (float)fVar11;
        fVar11 = (float10)_CIacos();
        fVar11 = (float10)fcos(fVar11 / (float10)local_8);
        (&DAT_1004c51e)[iVar7 * 0x10] = (float)fVar11;
      }
      DAT_10046474 = DAT_10046474 + 1;
      if (10 < DAT_10046474) {
        return;
      }
    }
    if (*(int *)(param_1 + 8) != 0) {
      FUN_1001c880(*(int *)(param_1 + 8) + param_1);
    }
    FUN_1000b420();
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
    if (*piVar1 == 0) {
      return;
    }
  } while( true );
}

/* 1001cd90  FUN_1001cd90  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_1001cd90(void)

{
  char cVar1;
  ushort uVar2;
  ushort *puVar3;
  int iVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  undefined2 *puVar8;
  undefined4 in_EAX;
  int iVar9;
  int iVar10;
  undefined2 *puVar11;
  uint uVar12;
  short sVar13;
  char *pcVar14;
  char *pcVar15;
  longlong lVar16;
  float local_c;
  
  iVar9 = FUN_10001170(CONCAT22((short)((uint)in_EAX >> 0x10),DAT_10056944),0x12);
  if (iVar9 != 0) {
    fVar6 = (_DAT_1004653c + DAT_100464e8) * 0.5;
    fVar7 = (_DAT_10046534 + DAT_100464e0) * 0.5;
    fVar5 = (_DAT_10046538 + DAT_100464e4) * 0.5;
    if (0.0 <= fVar6) {
      puVar3 = *(ushort **)(DAT_1005b75c + 0x194);
      if (DAT_10029320 == 0) {
        uVar2 = puVar3[3];
        local_c = ((float)*puVar3 * fVar7) / fVar6 + (float)puVar3[2];
        fVar5 = ((float)puVar3[1] * fVar5) / fVar6;
      }
      else {
        uVar2 = puVar3[3];
        local_c = (float)*puVar3 * fVar7 + (float)puVar3[2];
        fVar5 = (float)puVar3[1] * fVar5;
      }
      sVar13 = *(short *)(iVar9 + 8);
      if (-1 < sVar13) {
        iVar10 = FUN_10001170(CONCAT22((short)((uint)puVar3 >> 0x10),DAT_10056944),0x1c);
        puVar8 = DAT_1004644c;
        if ((iVar10 != 0) && ((int)sVar13 < (int)(uint)*(ushort *)(iVar10 + 4))) {
          sVar13 = *(short *)(iVar10 + 6 + sVar13 * 2);
        }
        if ((0 < sVar13) && (sVar13 < **(short **)(DAT_1005b75c + 0x1b4))) {
          iVar4 = *(int *)(DAT_1005b75c + 0x194);
          iVar10 = *(int *)(*(int *)(DAT_1005b75c + 0x1ac) + **(short **)(DAT_1005b75c + 0x5b4) * 4)
                   + sVar13 * 0x16;
          fVar6 = (float)(int)*(short *)(iVar9 + 4) + local_c;
          fVar7 = (float)(int)*(short *)(iVar9 + 6) + ((float)uVar2 - fVar5);
          if (((float)*(ushort *)(iVar4 + 8) < (float)(int)*(short *)(iVar10 + 4) + fVar6) &&
             (((fVar6 <= (float)*(ushort *)(iVar4 + 10) &&
               ((float)*(ushort *)(iVar4 + 0xc) < (float)(int)*(short *)(iVar10 + 6) + fVar7)) &&
              (fVar7 <= (float)*(ushort *)(iVar4 + 0xe))))) {
            DAT_1004644c[1] = 0x1a;
            lVar16 = ftol((float10)fVar6);
            puVar8[2] = (short)lVar16;
            lVar16 = ftol((float10)fVar7);
            puVar8[3] = (short)lVar16;
            puVar8[4] = *(undefined2 *)(iVar10 + 4);
            puVar8[5] = *(undefined2 *)(iVar10 + 6);
            puVar8[6] = *(undefined2 *)(iVar10 + 8);
            puVar8[7] = *(undefined2 *)(iVar10 + 10);
            puVar8[8] = 2;
            *(undefined4 *)(puVar8 + 9) = 0;
            *(undefined4 *)(puVar8 + 0xb) = *(undefined4 *)(iVar10 + 0x12);
            *puVar8 = 3;
            DAT_1004644c = puVar8 + 0xd;
            *DAT_1004644c = 0xffff;
          }
        }
      }
      puVar8 = DAT_1004644c;
      pcVar14 = *(char **)(iVar9 + 0xe);
      if (pcVar14 != (char *)0x0) {
        uVar12 = 0xffffffff;
        pcVar15 = pcVar14;
        do {
          if (uVar12 == 0) break;
          uVar12 = uVar12 - 1;
          cVar1 = *pcVar15;
          pcVar15 = pcVar15 + 1;
        } while (cVar1 != '\0');
        local_c = (float)(int)*(short *)(iVar9 + 10) + local_c;
        fVar5 = (float)(int)*(short *)(iVar9 + 0xc) + ((float)uVar2 - fVar5);
        uVar12 = ~uVar12 + 3 & 0x7ffc;
        DAT_1004644c[1] = (short)uVar12 + 0x16;
        lVar16 = ftol((float10)local_c);
        puVar8[2] = (short)lVar16;
        lVar16 = ftol((float10)fVar5);
        puVar8[3] = (short)lVar16;
        puVar8[4] = 0;
        puVar8[5] = 1;
        puVar8[6] = 0xffff;
        *(undefined1 *)((int)puVar8 + 0xf) = *(undefined1 *)(iVar9 + 0x15);
        *(undefined1 *)(puVar8 + 7) = *(undefined1 *)(iVar9 + 0x14);
        *(char **)(puVar8 + 8) = (char *)((int)puVar8 + 0x15);
        *(undefined1 *)(puVar8 + 10) = 0;
        *puVar8 = 2;
        pcVar15 = (char *)((int)puVar8 + 0x15);
        for (uVar12 = uVar12 >> 2; uVar12 != 0; uVar12 = uVar12 - 1) {
          *(undefined4 *)pcVar15 = *(undefined4 *)pcVar14;
          pcVar14 = pcVar14 + 4;
          pcVar15 = pcVar15 + 4;
        }
        for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
          *pcVar15 = *pcVar14;
          pcVar14 = pcVar14 + 1;
          pcVar15 = pcVar15 + 1;
        }
        puVar11 = FUN_10008a60(puVar8 + 2);
        iVar9 = *(int *)(DAT_1005b75c + 0x194);
        if ((((float)*(ushort *)(iVar9 + 8) < (float)(int)(short)puVar11[2] + local_c) &&
            (local_c <= (float)*(ushort *)(iVar9 + 10))) &&
           (((float)*(ushort *)(iVar9 + 0xc) < (float)(int)(short)puVar11[3] + fVar5 &&
            (fVar5 <= (float)*(ushort *)(iVar9 + 0xe))))) {
          *(undefined1 *)(puVar8 + 10) = 2;
          DAT_1004644c = (undefined2 *)((int)puVar8 + (uint)(ushort)puVar8[1]);
        }
      }
      *DAT_1004644c = 0xffff;
      return;
    }
  }
  return;
}

/* 1001d1d0  FUN_1001d1d0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_1001d1d0(int param_1,int param_2)

{
  ushort uVar1;
  float fVar2;
  float fVar3;
  short sVar4;
  int iVar5;
  int iVar6;
  short sVar7;
  int iVar8;
  short sVar9;
  
  uVar1 = *(ushort *)(param_1 + 4);
  if ((uVar1 & 0x8000) == 0) {
    sVar9 = *(short *)(param_2 + (short)uVar1 * 4);
  }
  else {
    sVar9 = *(short *)(param_2 + 2 + (uVar1 & 0x7fff) * 4);
  }
  uVar1 = *(ushort *)(param_1 + 6);
  if ((uVar1 & 0x8000) == 0) {
    sVar4 = *(short *)(param_2 + (short)uVar1 * 4);
  }
  else {
    sVar4 = *(short *)(param_2 + 2 + (uVar1 & 0x7fff) * 4);
  }
  uVar1 = *(ushort *)(param_1 + 8);
  if ((uVar1 & 0x8000) == 0) {
    sVar7 = *(short *)(param_2 + (short)uVar1 * 4);
  }
  else {
    sVar7 = *(short *)(param_2 + 2 + (uVar1 & 0x7fff) * 4);
  }
  iVar5 = (int)sVar4;
  iVar6 = (int)sVar9;
  DAT_100443c0 = 2;
  iVar8 = (int)sVar7;
  _DAT_10046464 = (float)(&DAT_1004cfc0)[iVar5 * 3] - (float)(&DAT_1004cfc0)[iVar6 * 3];
  _DAT_10046470 = (float)(&DAT_1004cfc8)[iVar5 * 3] - (float)(&DAT_1004cfc8)[iVar6 * 3];
  _DAT_10046458 = (float)(&DAT_1004cfc0)[iVar8 * 3] - (float)(&DAT_1004cfc0)[iVar5 * 3];
  _DAT_100464a4 = (&DAT_1004cfc0)[iVar6 * 3];
  _DAT_100464ac = (&DAT_1004cfc4)[iVar6 * 3];
  _DAT_1004646c = (float)(&DAT_1004cfc4)[iVar5 * 3] - (float)(&DAT_1004cfc4)[iVar6 * 3];
  _DAT_10046460 = (float)(&DAT_1004cfc8)[iVar8 * 3] - (float)(&DAT_1004cfc8)[iVar5 * 3];
  _DAT_1004645c = (float)(&DAT_1004cfc4)[iVar8 * 3] - (float)(&DAT_1004cfc4)[iVar5 * 3];
  fVar2 = _DAT_10046470 * _DAT_10046458 - _DAT_10046464 * _DAT_10046460;
  _DAT_1004c784 = _DAT_10046470 * _DAT_1004645c - _DAT_1004646c * _DAT_10046460;
  fVar3 = _DAT_1004646c * _DAT_10046458 - _DAT_10046464 * _DAT_1004645c;
  _DAT_100464b0 = (&DAT_1004cfc8)[iVar6 * 3];
  if (ABS(_DAT_1004c784) < ABS(fVar2)) {
    DAT_100443c0 = 1;
    _DAT_1004c784 = fVar2;
  }
  if (ABS(_DAT_1004c784) < ABS(fVar3)) {
    DAT_100443c0 = 0;
    _DAT_1004c784 = fVar3;
  }
  return;
}

/* 1001d3c0  FUN_1001d3c0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_1001d3c0(float *param_1,float *param_2,float *param_3)

{
  float fVar1;
  float fVar2;
  float fVar3;
  
  if (DAT_100443c0 == 0) {
    fVar1 = _DAT_10046458 * (param_1[1] - _DAT_100464ac);
    fVar3 = _DAT_1004646c * (*param_1 - _DAT_100464a4) -
            _DAT_10046464 * (param_1[1] - _DAT_100464ac);
    fVar2 = _DAT_1004645c * (*param_1 - _DAT_100464a4);
  }
  else if (DAT_100443c0 == 1) {
    fVar2 = param_1[2] - _DAT_100464b0;
    fVar1 = _DAT_10046458 * fVar2;
    fVar3 = _DAT_10046470 * (*param_1 - _DAT_100464a4) - _DAT_10046464 * fVar2;
    fVar2 = _DAT_10046460 * (*param_1 - _DAT_100464a4);
  }
  else {
    fVar2 = param_1[2] - _DAT_100464b0;
    fVar1 = _DAT_1004645c * fVar2;
    fVar3 = _DAT_10046470 * (param_1[1] - _DAT_100464ac) - _DAT_1004646c * fVar2;
    fVar2 = _DAT_10046460 * (param_1[1] - _DAT_100464ac);
  }
  param_1 = (float *)(fVar3 / _DAT_1004c784);
  fVar1 = (fVar1 - fVar2) / _DAT_1004c784;
  if (DAT_100443b0 == 0) {
    if (0.0 <= (float)param_1) {
      if (1.0 < (float)param_1) {
        param_1 = (float *)0x3f800000;
      }
    }
    else {
      param_1 = (float *)0x0;
    }
    if (0.0 <= fVar1) {
      if (1.0 < fVar1) {
        fVar1 = 1.0;
      }
    }
    else {
      fVar1 = 0.0;
    }
  }
  *param_2 = (float)param_1 * _DAT_10046490 + _DAT_1004c4e4;
  *param_3 = fVar1 * _DAT_1004648c + _DAT_1004c4e0;
  return;
}

/* 1001d560  TransformShape  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl
TransformShape(float param_1,float param_2,float param_3,float param_4,float param_5,float param_6)

{
  float *pfVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  
  _DAT_1004cff0 = param_4 + param_1;
  _DAT_1004cfdc = param_5 + param_2;
  _DAT_1004cfd4 = param_6 + param_3;
  _DAT_1004d000 = param_2;
  _DAT_1004cff4 = param_2;
  _DAT_1004cfd0 = param_2;
  DAT_1004cfc4 = param_2;
  _DAT_1004d010 = param_3;
  _DAT_1004cff8 = param_3;
  DAT_10046480 = param_4;
  DAT_10046484 = param_5;
  _DAT_1004cfe0 = param_3;
  DAT_1004cfc8 = param_3;
  DAT_10046488 = param_6;
  _DAT_1004cfd8 = param_1;
  _DAT_1004cfe4 = param_1;
  _DAT_1004cfcc = param_1;
  DAT_1004cfc0 = param_1;
  _DAT_1004cfe8 = _DAT_1004cfdc;
  _DAT_1004cfec = _DAT_1004cfd4;
  _DAT_1004cffc = _DAT_1004cff0;
  _DAT_1004d004 = _DAT_1004cfd4;
  _DAT_1004d008 = _DAT_1004cff0;
  _DAT_1004d00c = _DAT_1004cfdc;
  _DAT_1004d014 = _DAT_1004cff0;
  DAT_1004d018 = _DAT_1004cfdc;
  _DAT_1004d01c = _DAT_1004cfd4;
  pfVar1 = (float *)FUN_1000b430();
  pfVar3 = pfVar1;
  pfVar4 = (float *)&DAT_10046400;
  DAT_1004c4f0 = pfVar1;
  for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + 1;
    pfVar4 = pfVar4 + 1;
  }
  pfVar3 = &DAT_1004cfc0;
  iVar2 = 8;
  while( true ) {
    FUN_1001fb80(pfVar3,pfVar1);
    pfVar3 = pfVar3 + 3;
    iVar2 = iVar2 + -1;
    if (iVar2 == 0) break;
    pfVar1 = DAT_1004c4f0;
  }
  _DAT_100295c0 = _DAT_1004cff0 - DAT_1004cfc0;
  _DAT_100295f0 = DAT_1004cfc0;
  _DAT_100295c4 = _DAT_1004cff4 - DAT_1004cfc4;
  _DAT_100295c8 = _DAT_1004cff8 - DAT_1004cfc8;
  _DAT_100295d0 = _DAT_1004cfd8 - DAT_1004cfc0;
  _DAT_100295d4 = _DAT_1004cfdc - DAT_1004cfc4;
  _DAT_100295d8 = _DAT_1004cfe0 - DAT_1004cfc8;
  _DAT_100295e0 = _DAT_1004cfcc - DAT_1004cfc0;
  _DAT_100295e4 = _DAT_1004cfd0 - DAT_1004cfc4;
  _DAT_100295e8 = _DAT_1004cfd4 - DAT_1004cfc8;
  _DAT_100295f4 = DAT_1004cfc4;
  _DAT_100295f8 = DAT_1004cfc8;
  FUN_1001fc00(0,8);
  return;
}

/* 1001d7b0  FUN_1001d7b0  (analyzer) */
void __cdecl
FUN_1001d7b0(byte *param_1,int param_2,undefined4 *param_3,undefined4 *param_4,int param_5)

{
  int *piVar1;
  int *piVar2;
  byte bVar3;
  ushort uVar4;
  float fVar5;
  bool bVar6;
  bool bVar7;
  short sVar8;
  short *psVar9;
  undefined2 *puVar10;
  undefined4 uVar11;
  int iVar12;
  ushort *puVar13;
  uint uVar14;
  int iVar15;
  short *psVar16;
  int iVar17;
  int iVar18;
  ushort *puVar19;
  int local_44;
  short *local_40;
  int local_3c;
  int local_38;
  float local_34;
  int local_30;
  int local_2c;
  int local_28;
  ushort *local_24;
  short *local_20;
  uint local_1c;
  ushort local_14;
  int local_10;
  int local_c;
  int local_8;
  
  local_20 = (short *)*param_4;
  psVar16 = (short *)0x0;
  DAT_100464d0 = 0;
  DAT_100463e4 = (short *)*param_3;
  local_40 = (short *)0x0;
  local_3c = 0;
  bVar7 = false;
  local_1c = 0;
  if (DAT_1002932c == '\0') {
    local_44 = FUN_10001170(CONCAT22((short)((uint)param_4 >> 0x10),DAT_10056944),0xb);
  }
  else {
    local_44 = 0;
  }
  psVar9 = (short *)((int)local_20 + (uint)(ushort)local_20[1]);
  sVar8 = *psVar9;
  while (sVar8 != -1) {
    if (sVar8 == 8) {
      psVar16 = psVar9;
    }
    else if (sVar8 == 4) {
      local_40 = psVar9;
    }
    psVar9 = (short *)((int)psVar9 + (uint)(ushort)psVar9[1]);
    sVar8 = *psVar9;
  }
  if (psVar16 != (short *)0x0) {
    DAT_10046448 = psVar16[2];
    sVar8 = *(short *)param_1;
    param_1 = param_1 + 2;
    FUN_1000b650((short *)0xffff);
    if ((DAT_100292b0 & 0x200) != 0) {
      if ((DAT_1002932c != '\0') ||
         ((((*DAT_100580b8 & 8) != 0 && (DAT_1005692c == 0)) &&
          (**(char **)(DAT_1005b75c + 0x424) != '0')))) {
        DAT_100292b0 = DAT_100292b0 & 0xfffffdff;
        bVar7 = true;
      }
      if ((DAT_100292b0 & 0x200) != 0) {
        if (DAT_1004c4f4 == 0) {
          local_3c = 0;
        }
        else {
          local_3c = DAT_1004c4f4 + 0xc;
        }
        local_38 = 0;
        if ((DAT_10056948 != 0) && (DAT_1004c4f4 != 0)) {
          iVar12 = (uint)*(ushort *)(DAT_1004c4f4 + 4) *
                   (((int)*(short *)(DAT_10056948 + 8) >> 8) + -1);
          local_3c = local_3c + (iVar12 + (iVar12 / 0x2aa8) * 2) * 6;
          local_38 = iVar12 % 0x2aa8;
        }
      }
    }
    iVar12 = (short)param_5 + 8;
    puVar10 = &DAT_100443e0;
    if (0 < iVar12) {
      do {
        *puVar10 = 0xffff;
        puVar10 = puVar10 + 2;
        iVar12 = iVar12 + -1;
      } while (iVar12 != 0);
    }
    local_8 = (int)sVar8;
    DAT_100443c4 = 0;
    DAT_10046494 = 0;
    if (0 < local_8) {
      iVar12 = param_5;
      do {
        DAT_1004c4ec = (ushort)*param_1;
        local_14 = 0;
        if ((param_1[1] & 0x10) == 0) {
          uVar11 = FaceNormal(param_1,param_2);
          sVar8 = DAT_10046448;
          psVar9 = DAT_100463e4;
          uVar14 = (uint)(short)uVar11;
          bVar3 = param_1[1];
          if ((bVar3 & 2) == 0) {
            if ((bVar3 & 0x40) == 0) {
              local_1c = (bVar3 & 0x20) >> 5 ^ uVar14;
            }
            else {
              uVar14 = (bVar3 & 0x20) >> 5 ^ local_1c;
            }
          }
          else {
            local_14 = (ushort)(uVar14 == 0);
            uVar14 = 1;
            local_1c = 1;
          }
          if ((bVar3 & 8) != 0) {
            DAT_100443c4 = 2;
          }
          if ((DAT_10046494 == 0) || (((byte)*(undefined4 *)DAT_100580b8 & 3) != 3)) {
            if (uVar14 == 0) {
              if ((((local_44 == 0) || (*(short *)(local_44 + 4) == 0)) ||
                  (local_40 == (short *)0x0)) || (local_30 = 0, *(short *)(local_44 + 4) == 0))
              goto LAB_1001ddaa;
              puVar19 = (ushort *)(local_44 + 8);
              do {
                if ((puVar19[-1] == *(ushort *)(param_1 + 2)) &&
                   (iVar12 = 0, 0 < (int)((ushort)local_40[1] - 4) / 2)) {
                  puVar13 = (ushort *)(local_40 + 2);
                  do {
                    if (*puVar13 == *puVar19) {
                      *puVar13 = *puVar13 | 0x8000;
                    }
                    iVar12 = iVar12 + 1;
                    puVar13 = puVar13 + 1;
                  } while (iVar12 < (int)((ushort)local_40[1] - 4) / 2);
                }
                local_30 = local_30 + 1;
                puVar19 = puVar19 + 3;
              } while (local_30 < (int)(uint)*(ushort *)(local_44 + 4));
            }
            else {
              FUN_1001e550();
              if ((short *)(**(int **)(DAT_1005b75c + 0x2e0) + -5000 +
                           **(int **)(DAT_1005b75c + 0x2d4)) < DAT_100463e4) {
                DAT_100463e4 = psVar9;
                DAT_10046448 = sVar8;
                goto LAB_1001e1b9;
              }
              if (0xf400 < (int)DAT_100463e4 - (int)psVar16) {
                psVar16[1] = (short)DAT_100463e4 - (short)psVar16;
                psVar16[2] = DAT_10046448;
                psVar16 = DAT_100463e4;
                DAT_10046448 = 0;
                psVar9 = DAT_100463e4 + 3;
                *DAT_100463e4 = 8;
                DAT_100463e4[1] = 6;
                DAT_100463e4[2] = 0;
                DAT_100463e4 = psVar9;
                *psVar9 = -1;
              }
            }
            iVar12 = param_5;
          }
          else {
            if (((param_1[1] & 1) == 0) || (local_2c == -1)) {
              if (uVar14 == 0) {
                local_2c = -1;
              }
              else {
                local_2c = 0;
                local_c = iVar12;
              }
            }
            else if (uVar14 != 0) {
              local_2c = 1;
            }
            bVar6 = false;
            iVar15 = iVar12 * 0x2c;
            piVar1 = (int *)(&DAT_10029600 + iVar15);
            *(undefined2 *)(&DAT_10029610 + iVar15) = 0;
            if ((((local_44 != 0) && (*(short *)(local_44 + 4) != 0)) && (local_40 != (short *)0x0))
               && (local_30 = 0, *(short *)(local_44 + 4) != 0)) {
              local_24 = (ushort *)(local_44 + 8);
              do {
                if (local_24[-1] == *(ushort *)(param_1 + 2)) {
                  iVar18 = 0;
                  if (0 < (int)((ushort)local_40[1] - 4) / 2) {
                    puVar19 = (ushort *)(local_40 + 2);
                    do {
                      uVar4 = *puVar19;
                      if (uVar4 == *local_24) {
                        bVar6 = true;
                        *(ushort *)(&DAT_10029610 + iVar15) = uVar4;
                        if (uVar14 == 0) {
                          *(ushort *)(&DAT_10029610 + iVar15) = uVar4 | 0x8000;
                        }
                      }
                      iVar18 = iVar18 + 1;
                      puVar19 = puVar19 + 1;
                    } while (iVar18 < (int)((ushort)local_40[1] - 4) / 2);
                    iVar12 = param_5;
                  }
                }
                local_24 = local_24 + 3;
                local_30 = local_30 + 1;
              } while (local_30 < (int)(uint)*(ushort *)(local_44 + 4));
            }
            if ((uVar14 != 0) || (bVar6)) {
              if (local_2c == 1) {
                *(undefined4 *)(&DAT_10029608 + iVar15) = 0xbf800000;
                iVar18 = *(int *)(&DAT_10029604 + local_c * 0x2c);
                *(int *)(&DAT_10029604 + iVar15) = iVar18;
                *(int *)(&DAT_10029600 + iVar18 * 0x2c) = iVar12;
                *(int *)(&DAT_10029604 + local_c * 0x2c) = iVar12;
                *piVar1 = local_c;
                local_c = iVar12;
              }
              else {
                iVar18 = (int)(short)DAT_1004c4ec;
                local_34 = 0.0;
                puVar19 = (ushort *)(param_1 + 4);
                if (0 < iVar18) {
                  do {
                    uVar4 = *puVar19;
                    puVar19 = puVar19 + 1;
                    if ((uVar4 & 0x8000) == 0) {
                      sVar8 = *(short *)(param_2 + (short)uVar4 * 4);
                    }
                    else {
                      sVar8 = *(short *)(param_2 + 2 + (uVar4 & 0x7fff) * 4);
                    }
                    if (local_34 < (float)(&DAT_1004cfc8)[sVar8 * 3]) {
                      local_34 = (float)(&DAT_1004cfc8)[sVar8 * 3];
                    }
                    iVar18 = iVar18 + -1;
                  } while (iVar18 != 0);
                }
                *(float *)(&DAT_10029608 + iVar15) = local_34;
                if (local_28 == -1) {
                  *(undefined4 *)(&DAT_10029604 + iVar15) = 0xffffffff;
                  *piVar1 = -1;
                  local_28 = iVar12;
                }
                else {
                  iVar18 = local_28;
                  while( true ) {
                    fVar5 = *(float *)(&DAT_10029608 + iVar18 * 0x2c);
                    iVar17 = iVar18 * 0x2c;
                    piVar2 = (int *)(&DAT_10029600 + iVar17);
                    if (((fVar5 <= local_34) && (fVar5 != -1.0)) &&
                       ((local_34 != fVar5 || (*(short *)(&DAT_10029610 + iVar15) == 0)))) {
                      iVar17 = *piVar2;
                      *piVar1 = iVar17;
                      if (iVar17 == -1) {
                        *piVar2 = iVar12;
                        *(int *)(&DAT_10029604 + iVar15) = iVar18;
                        local_28 = iVar12;
                      }
                      else {
                        *(int *)(&DAT_10029604 + iVar17 * 0x2c) = iVar12;
                        *piVar2 = iVar12;
                        *(int *)(&DAT_10029604 + iVar15) = iVar18;
                      }
                      goto LAB_1001dc95;
                    }
                    if (*(int *)(&DAT_10029604 + iVar17) == -1) break;
                    iVar18 = *(int *)(&DAT_10029604 + iVar17);
                  }
                  *(int *)(&DAT_10029604 + iVar17) = iVar12;
                  *(undefined4 *)(&DAT_10029604 + iVar15) = 0xffffffff;
                  *piVar1 = iVar18;
                }
              }
LAB_1001dc95:
              *(byte **)(&DAT_10029614 + iVar15) = param_1;
              *(int *)(&DAT_1002961c + iVar15) = local_3c;
              *(int *)(&DAT_10029618 + iVar15) = local_38;
              *(ushort *)(&DAT_10029612 + iVar15) = local_14;
              param_5 = iVar12 + 1;
              *(undefined4 *)(&DAT_10029620 + iVar15) = DAT_100443d0;
              *(undefined4 *)(&DAT_10029624 + iVar15) = DAT_100443d4;
              *(undefined4 *)(&DAT_10029628 + iVar15) = DAT_100443d8;
              *(undefined4 *)(&DAT_1002960c + iVar15) = DAT_100464b8;
              iVar12 = param_5;
            }
          }
        }
        else if ((DAT_1004c4ec == 4) &&
                (DAT_10046494 = (uint)*(ushort *)(param_1 + 6) * (uint)*(ushort *)(param_1 + 4) + 1,
                ((byte)*(undefined4 *)DAT_100580b8 & 3) == 3)) {
          iVar12 = 0;
          local_28 = -1;
          local_2c = -1;
          param_5 = 0;
          if (0x9c4 < DAT_10046494) {
            DAT_10046494 = 0x9c4;
          }
        }
LAB_1001ddaa:
        if (((((byte)*(undefined4 *)DAT_100580b8 & 3) == 3) && (0 < DAT_10046494)) &&
           (DAT_10046494 = DAT_10046494 + -1, DAT_10046494 == 0)) {
          iVar15 = local_28;
          if (local_28 != -1) {
            do {
              sVar8 = DAT_10046448;
              psVar9 = DAT_100463e4;
              iVar18 = iVar15 * 0x2c;
              iVar12 = param_5;
              if (((&DAT_10029611)[iVar15 * 0x2c] & 0x80) == 0) {
                if (*(int *)(&DAT_1002961c + iVar18) == 0) {
                  DAT_100443d0 = *(undefined4 *)(&DAT_10029620 + iVar18);
                  DAT_100443d4 = *(undefined4 *)(&DAT_10029624 + iVar18);
                  DAT_100443d8 = *(undefined4 *)(&DAT_10029628 + iVar18);
                  DAT_100464b8 = *(undefined4 *)(&DAT_1002960c + iVar18);
                }
                FUN_1001e550();
                if ((short *)(**(int **)(DAT_1005b75c + 0x2e0) + -5000 +
                             **(int **)(DAT_1005b75c + 0x2d4)) < DAT_100463e4) {
                  DAT_100463e4 = psVar9;
                  DAT_10046448 = sVar8;
                  goto LAB_1001e133;
                }
                if (0xf400 < (int)DAT_100463e4 - (int)psVar16) {
                  psVar16[1] = (short)DAT_100463e4 - (short)psVar16;
                  psVar16[2] = DAT_10046448;
                  psVar16 = DAT_100463e4;
                  DAT_10046448 = 0;
                  DAT_100463e4[2] = 0;
                  psVar9 = DAT_100463e4 + 3;
                  *DAT_100463e4 = 8;
                  DAT_100463e4[1] = 6;
                  DAT_100463e4 = psVar9;
                  *psVar9 = -1;
                }
              }
              if (*(short *)(&DAT_10029610 + iVar18) != 0) {
                iVar15 = 0;
                if (DAT_10046448 == 0) {
                  if ((local_40 != (short *)0x0) && (local_10 = 0, *(short *)(local_44 + 4) != 0)) {
                    puVar19 = (ushort *)(local_44 + 8);
                    do {
                      if ((puVar19[-1] == *(ushort *)(*(int *)(&DAT_10029614 + iVar18) + 2)) &&
                         (iVar15 = 0, 0 < (int)((ushort)local_40[1] - 4) / 2)) {
                        puVar13 = (ushort *)(local_40 + 2);
                        do {
                          if (*puVar13 == *puVar19) {
                            *puVar13 = *puVar13 | 0x8000;
                          }
                          iVar15 = iVar15 + 1;
                          puVar13 = puVar13 + 1;
                        } while (iVar15 < (int)((ushort)local_40[1] - 4) / 2);
                      }
                      local_10 = local_10 + 1;
                      puVar19 = puVar19 + 3;
                    } while (local_10 < (int)(uint)*(ushort *)(local_44 + 4));
                  }
                }
                else {
                  psVar16[1] = (short)DAT_100463e4 - (short)psVar16;
                  psVar16[2] = DAT_10046448;
                  DAT_10046448 = 0;
                  *DAT_100463e4 = -1;
                  DAT_100463e4 = DAT_100463e4 + 1;
                  uVar4 = local_20[1];
                  psVar16 = local_20;
                  psVar9 = DAT_100463e4;
                  for (uVar14 = (uint)(uVar4 >> 2); uVar14 != 0; uVar14 = uVar14 - 1) {
                    *(undefined4 *)psVar9 = *(undefined4 *)psVar16;
                    psVar16 = psVar16 + 2;
                    psVar9 = psVar9 + 2;
                  }
                  for (uVar14 = uVar4 & 3; uVar14 != 0; uVar14 = uVar14 - 1) {
                    *(char *)psVar9 = (char)*psVar16;
                    psVar16 = (short *)((int)psVar16 + 1);
                    psVar9 = (short *)((int)psVar9 + 1);
                  }
                  *(short **)(local_20 + 5) = DAT_100463e4;
                  *(short **)(DAT_100463e4 + 7) = local_20;
                  if (DAT_100464d0 != 0) {
                    *(byte *)(local_20 + 0xb) = *(byte *)(local_20 + 0xb) | 8;
                    DAT_100464d0 = 0;
                  }
                  local_20 = DAT_100463e4;
                  DAT_100463e4 = (short *)((int)DAT_100463e4 + (uint)(ushort)DAT_100463e4[1]);
                  if (local_40 != (short *)0x0) {
                    uVar4 = local_40[1];
                    psVar16 = DAT_100463e4;
                    for (uVar14 = (uint)(uVar4 >> 2); uVar14 != 0; uVar14 = uVar14 - 1) {
                      *(undefined4 *)psVar16 = *(undefined4 *)local_40;
                      local_40 = local_40 + 2;
                      psVar16 = psVar16 + 2;
                    }
                    for (uVar14 = uVar4 & 3; psVar9 = DAT_100463e4, uVar14 != 0; uVar14 = uVar14 - 1
                        ) {
                      *(char *)psVar16 = (char)*local_40;
                      local_40 = (short *)((int)local_40 + 1);
                      psVar16 = (short *)((int)psVar16 + 1);
                    }
                    local_40 = DAT_100463e4;
                    DAT_100463e4 = (short *)((int)DAT_100463e4 + (uint)(ushort)DAT_100463e4[1]);
                    if (*(short *)(local_44 + 4) != 0) {
                      puVar19 = (ushort *)(local_44 + 8);
                      do {
                        if ((puVar19[-1] == *(ushort *)(*(int *)(&DAT_10029614 + iVar18) + 2)) &&
                           (iVar17 = 0, 0 < (int)((ushort)psVar9[1] - 4) / 2)) {
                          puVar13 = (ushort *)(psVar9 + 2);
                          do {
                            if (*puVar13 == *puVar19) {
                              *puVar13 = *puVar13 | 0x8000;
                            }
                            iVar17 = iVar17 + 1;
                            puVar13 = puVar13 + 1;
                          } while (iVar17 < (int)((ushort)psVar9[1] - 4) / 2);
                        }
                        iVar15 = iVar15 + 1;
                        puVar19 = puVar19 + 3;
                      } while (iVar15 < (int)(uint)*(ushort *)(local_44 + 4));
                    }
                  }
                  psVar16 = DAT_100463e4;
                  *DAT_100463e4 = 8;
                  psVar16[1] = 6;
                  psVar16[2] = 0;
                  DAT_100463e4 = DAT_100463e4 + 3;
                  *DAT_100463e4 = -1;
                }
              }
              iVar15 = *(int *)(&DAT_10029604 + iVar18);
            } while (iVar15 != -1);
          }
        }
        else if ((((byte)*(undefined4 *)DAT_100580b8 & 3) != 3) && (0 < DAT_10046494)) {
          DAT_10046494 = DAT_10046494 + -1;
        }
LAB_1001e133:
        iVar15 = (int)(short)DAT_1004c4ec;
        param_1 = param_1 + iVar15 * 2 + 4;
        if (local_3c != 0) {
          local_3c = local_3c + iVar15 * 6;
          local_38 = local_38 + iVar15;
          if (0x2aa7 < local_38) {
            local_3c = local_3c + 0xc;
            local_38 = local_38 + -0x2aa8;
          }
        }
        if (0 < DAT_100443c4) {
          DAT_100443c4 = DAT_100443c4 + -1;
        }
        local_8 = local_8 + -1;
      } while (0 < local_8);
    }
LAB_1001e1b9:
    if (bVar7) {
      DAT_100292b0 = DAT_100292b0 | 0x200;
    }
    psVar16[1] = (short)DAT_100463e4 - (short)psVar16;
    psVar16[2] = DAT_10046448;
    *DAT_100463e4 = -1;
    if (DAT_100464d0 != 0) {
      *(byte *)(local_20 + 0xb) = *(byte *)(local_20 + 0xb) | 8;
    }
    *param_4 = local_20;
    *param_3 = DAT_100463e4;
  }
  return;
}

/* 1001e320  FaceNormal  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl FaceNormal(byte *param_1,int param_2)

{
  float fVar1;
  ushort uVar2;
  float fVar3;
  float fVar4;
  undefined4 in_EAX;
  uint uVar5;
  uint uVar6;
  
  if (*param_1 < 3) {
    return CONCAT22((short)((uint)in_EAX >> 0x10),1);
  }
  uVar2 = *(ushort *)(param_1 + 6);
  if ((uVar2 & 0x8000) == 0) {
    uVar2 = *(ushort *)(param_2 + (short)uVar2 * 4);
  }
  else {
    uVar2 = *(ushort *)(param_2 + 2 + (uVar2 & 0x7fff) * 4);
  }
  uVar5 = uVar2 & 0x7fff;
  fVar1 = (float)(&DAT_1004cfc0)[uVar5 * 3];
  fVar3 = (float)(&DAT_1004cfc4)[uVar5 * 3];
  fVar4 = (float)(&DAT_1004cfc8)[uVar5 * 3];
  uVar2 = *(ushort *)(param_1 + 4);
  if ((uVar2 & 0x8000) == 0) {
    uVar2 = *(ushort *)(param_2 + (short)uVar2 * 4);
  }
  else {
    uVar2 = *(ushort *)(param_2 + 2 + (uVar2 & 0x7fff) * 4);
  }
  uVar5 = uVar2 & 0x7fff;
  uVar2 = *(ushort *)(param_1 + 8);
  if ((uVar2 & 0x8000) == 0) {
    uVar2 = *(ushort *)(param_2 + (short)uVar2 * 4);
  }
  else {
    uVar2 = *(ushort *)(param_2 + 2 + (uVar2 & 0x7fff) * 4);
  }
  uVar6 = uVar2 & 0x7fff;
  DAT_100443d0 = ((float)(&DAT_1004cfc8)[uVar6 * 3] - fVar4) *
                 ((float)(&DAT_1004cfc4)[uVar5 * 3] - fVar3) -
                 ((float)(&DAT_1004cfc4)[uVar6 * 3] - fVar3) *
                 ((float)(&DAT_1004cfc8)[uVar5 * 3] - fVar4);
  DAT_100443d4 = ((float)(&DAT_1004cfc0)[uVar6 * 3] - fVar1) *
                 ((float)(&DAT_1004cfc8)[uVar5 * 3] - fVar4) -
                 ((float)(&DAT_1004cfc8)[uVar6 * 3] - fVar4) *
                 ((float)(&DAT_1004cfc0)[uVar5 * 3] - fVar1);
  DAT_100443d8 = ((float)(&DAT_1004cfc4)[uVar6 * 3] - fVar3) *
                 ((float)(&DAT_1004cfc0)[uVar5 * 3] - fVar1) -
                 ((float)(&DAT_1004cfc0)[uVar6 * 3] - fVar1) *
                 ((float)(&DAT_1004cfc4)[uVar5 * 3] - fVar3);
  if ((DAT_1004c4f4 == 0) && ((DAT_100292b0 & 0x200) != 0)) {
    DAT_100464b8 = SQRT(DAT_100443d8 * DAT_100443d8 +
                        DAT_100443d4 * DAT_100443d4 + DAT_100443d0 * DAT_100443d0);
  }
  else {
    DAT_100464b8 = 0.0;
  }
  _DAT_100464cc = fVar1 * DAT_100443d0 + fVar3 * DAT_100443d4 + fVar4 * DAT_100443d8;
  if (DAT_10029320 == 0) {
    if (0.0 <= _DAT_100464cc) {
      return 0;
    }
  }
  else if (0.0 <= DAT_100443d8) {
    return 0;
  }
  return 1;
}

/* 1001e550  FUN_1001e550  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_1001e550(void)

{
  float fVar1;
  char cVar2;
  ushort uVar3;
  undefined4 uVar4;
  float fVar5;
  short sVar6;
  short sVar7;
  undefined4 *puVar8;
  short *psVar9;
  undefined1 uVar10;
  ushort uVar11;
  int iVar12;
  uint uVar13;
  ushort *puVar14;
  short *psVar15;
  uint uVar16;
  byte bVar17;
  int iVar18;
  uint uVar19;
  float *pfVar20;
  short *psVar21;
  int iVar22;
  short *psVar23;
  longlong lVar24;
  undefined1 unaff_retaddr;
  char cStack00000007;
  short sStack00000008;
  short *psStack0000000c;
  ushort *puStack00000010;
  uint uStack0000001c;
  short *psStack00000024;
  undefined4 uStack00000034;
  undefined1 uStack00000048;
  byte *in_stack_00001d6c;
  int in_stack_00001d70;
  int in_stack_00001d74;
  short *in_stack_00001d78;
  int in_stack_00001d7c;
  int in_stack_00001d80;
  float afStack_7ffffffc [536870904];
  
  FUN_100231e0(unaff_retaddr);
  sVar6 = 0;
  uVar19 = 0;
  _sStack00000008 = 0;
  DAT_100443bc = 0;
  iVar18 = in_stack_00001d70;
  if ((DAT_10056934 == 0) || (*in_stack_00001d6c < 3)) {
    if ((DAT_10056938 != 0) && (2 < *in_stack_00001d6c)) {
      if (*(short *)(DAT_10056938 + 4) != 0) {
        iVar22 = 0;
        do {
          iVar12 = DAT_10056938 + iVar22 * 0x1a;
          if (*(short *)(DAT_10056938 + 6 + iVar22 * 0x1a) == *(short *)(in_stack_00001d6c + 2)) {
            if (3 < (int)**(char **)(DAT_1005b75c + 0x328) + (int)*(short *)(iVar12 + 0x12)) break;
            uVar19 = (uint)*(short *)(iVar12 + 8);
            DAT_100443bc = uVar19;
            if (-1 < (int)uVar19) {
              if ((DAT_1005693c != 0) && ((int)uVar19 < (int)(uint)*(ushort *)(DAT_1005693c + 4))) {
                DAT_100443bc = (uint)*(ushort *)(DAT_1005693c + 6 + uVar19 * 2);
              }
              iVar22 = DAT_10056938 + sVar6 * 0x1a;
              _DAT_10046490 = (float)(int)*(short *)(iVar22 + 10) * 0.00390625;
              _DAT_1004648c = (float)(int)*(short *)(iVar22 + 0xc) * 0.00390625;
              _DAT_1004c4e4 = (float)*(byte *)(iVar22 + 0xe) * 0.00390625;
              _DAT_1004c4e0 = (float)*(byte *)(iVar22 + 0x10) * 0.00390625;
              uVar19 = DAT_100443bc;
              if ((((_DAT_10046490 < 0.0) || (1.0 < _DAT_1004c4e4 + _DAT_10046490)) ||
                  (_DAT_1004648c < 0.0)) || (DAT_100443b0 = 0, 1.0 < _DAT_1004c4e0 + _DAT_1004648c))
              {
                DAT_100443b0 = 1;
              }
              break;
            }
          }
          sVar6 = sVar6 + 1;
          iVar22 = (int)sVar6;
        } while (iVar22 < (int)(uint)*(ushort *)(DAT_10056938 + 4));
      }
      if ((((int)uVar19 < 1) || (DAT_100292ec <= (int)uVar19)) ||
         ((*(short *)(DAT_10029310 + uVar19 * 0x38) == 0 ||
          (*(short *)(DAT_10029310 + uVar19 * 0x38 + 2) == 0)))) {
        DAT_100443bc = 0;
        uVar19 = 0;
      }
      else {
        sVar6 = 0;
        puVar14 = (ushort *)(in_stack_00001d6c + 4);
        if (*in_stack_00001d6c != 0) {
          do {
            if (sVar6 < 3) {
              iVar22 = (int)sVar6;
              fVar1 = (float)(&DAT_10028634)[iVar22 * 2];
              *(float *)(&uStack00000048 + iVar22 * 4) =
                   (float)(&DAT_10028630)[iVar22 * 2] * _DAT_10046490 + _DAT_1004c4e4;
              *(float *)((int)register0x00000010 + iVar22 * 4 + 0x248) =
                   fVar1 * _DAT_1004648c + _DAT_1004c4e0;
            }
            else {
              if (sVar6 == 3) {
                FUN_1001d1d0((int)in_stack_00001d6c,in_stack_00001d70);
              }
              uVar11 = *puVar14;
              if ((uVar11 & 0x8000) == 0) {
                sVar7 = *(short *)(in_stack_00001d70 + (short)uVar11 * 4);
              }
              else {
                sVar7 = *(short *)(in_stack_00001d70 + 2 + (uVar11 & 0x7fff) * 4);
              }
              FUN_1001d3c0((float *)(&DAT_1004cfc0 + sVar7 * 3),
                           (float *)(&uStack00000048 + sVar6 * 4),
                           (float *)((int)register0x00000010 + sVar6 * 4 + 0x248));
              uVar19 = DAT_100443bc;
            }
            puVar14 = puVar14 + 1;
            sVar6 = sVar6 + 1;
          } while (sVar6 < (short)(ushort)*in_stack_00001d6c);
        }
      }
    }
  }
  else {
    psVar9 = (short *)(DAT_10056934 + 8);
    if (*(short *)(DAT_10056934 + 4) != 0) {
      do {
        if (*psVar9 == *(short *)(in_stack_00001d6c + 2)) {
          if (3 < (int)psVar9[4] + (int)**(char **)(DAT_1005b75c + 0x328)) break;
          uVar19 = (uint)psVar9[2];
          DAT_100443bc = uVar19;
          if (-1 < (int)uVar19) {
            if ((DAT_1005693c != 0) && ((int)uVar19 < (int)(uint)*(ushort *)(DAT_1005693c + 4))) {
              DAT_100443bc = (uint)*(ushort *)(DAT_1005693c + 6 + uVar19 * 2);
            }
            if ((((int)DAT_100443bc < DAT_100292ec) &&
                (*(short *)(DAT_10029310 + DAT_100443bc * 0x38) != 0)) &&
               (*(short *)(DAT_10029310 + DAT_100443bc * 0x38 + 2) != 0)) {
              _sStack00000008 = (uint)((*(byte *)(DAT_10056934 + 6) & 0x10) != 0);
              DAT_100443b0 = 0;
              sVar6 = 0;
              _DAT_10046490 = (float)(int)psVar9[6] * 0.00390625;
              _DAT_1004648c = (float)(int)psVar9[7] * 0.00390625;
              _DAT_1004c4e4 = (float)*(byte *)(psVar9 + 8) * 0.00390625;
              _DAT_1004c4e0 = (float)*(byte *)(psVar9 + 9) * 0.00390625;
              if (psVar9[1] != 0) {
                iVar22 = 0;
                do {
                  pfVar20 = (float *)(&uStack00000048 + iVar22 * 4);
                  *pfVar20 = *(float *)(psVar9 + iVar22 * 4 + 10) * _DAT_10046490 + _DAT_1004c4e4;
                  fVar1 = *pfVar20;
                  fVar5 = *(float *)(psVar9 + iVar22 * 4 + 0xc) * _DAT_1004648c + _DAT_1004c4e0;
                  *(float *)((int)register0x00000010 + iVar22 * 4 + 0x248) = fVar5;
                  if (((fVar1 < 0.0) || (1.0 < *pfVar20)) || ((fVar5 < 0.0 || (1.0 < fVar5)))) {
                    DAT_100443b0 = 1;
                  }
                  sVar6 = sVar6 + 1;
                  iVar22 = (int)sVar6;
                } while (iVar22 < (int)(uint)(ushort)psVar9[1]);
              }
              uVar19 = DAT_100443bc;
              if (psVar9[1] < (short)(ushort)*in_stack_00001d6c) {
                iVar22 = (int)psVar9[1];
                uVar16 = (short)(ushort)*in_stack_00001d6c - iVar22;
                puVar8 = (undefined4 *)(&uStack00000048 + iVar22 * 4);
                for (uVar13 = uVar16 & 0x3fffffff; uVar13 != 0; uVar13 = uVar13 - 1) {
                  *puVar8 = 0;
                  puVar8 = puVar8 + 1;
                }
                puVar8 = (undefined4 *)((int)register0x00000010 + iVar22 * 4 + 0x248);
                for (uVar16 = uVar16 & 0x3fffffff; uVar16 != 0; uVar16 = uVar16 - 1) {
                  *puVar8 = 0;
                  puVar8 = puVar8 + 1;
                }
              }
            }
            else {
              DAT_100443bc = 0;
              uVar19 = 0;
            }
            break;
          }
        }
        sVar6 = sVar6 + 1;
        psVar9 = psVar9 + (uint)(ushort)psVar9[1] * 4 + 10;
      } while ((int)sVar6 < (int)(uint)*(ushort *)(DAT_10056934 + 4));
    }
  }
  sVar6 = (short)in_stack_00001d74;
  if (((uVar19 != 0) || (sVar6 != 0)) ||
     (((in_stack_00001d6c[1] & 8) != 0 || ((DAT_100292b0 & 0x40000) != 0)))) {
    uVar11 = (ushort)*in_stack_00001d6c;
    puStack00000010 = (ushort *)(in_stack_00001d6c + 4);
    cStack00000007 = '\0';
    puVar14 = puStack00000010;
    if (*in_stack_00001d6c != 0) {
      do {
        uVar3 = *puVar14;
        puVar14 = puVar14 + 1;
        if ((uVar3 & 0x8000) == 0) {
          sVar7 = *(short *)(in_stack_00001d70 + (short)uVar3 * 4);
        }
        else {
          sVar7 = *(short *)(in_stack_00001d70 + 2 + (uVar3 & 0x7fff) * 4);
        }
        if ((&DAT_1004c7a0)[sVar7] != '\0') {
          cStack00000007 = '\x01';
          break;
        }
        uVar11 = uVar11 - 1;
      } while (0 < (short)uVar11);
    }
    bVar17 = in_stack_00001d6c[1] & 0x2c;
    if (DAT_100443c4 == 1) {
      bVar17 = bVar17 | 0x40;
    }
    if ((((byte)*DAT_100580b8 & 3) != 3) && (0 < DAT_10046494)) {
      bVar17 = bVar17 | 1;
    }
    if ((DAT_1002932c == '\0') && (DAT_10056940 != *(int *)(**(int **)(DAT_1005b75c + 0x4f8) + -4)))
    {
      bVar17 = bVar17 & 0xfb;
    }
    if (uVar19 == 0) {
      if ((((DAT_100292b0 & 0x200) != 0) && (DAT_1005692c == 0)) && ((*DAT_100580b8 & 4) != 0)) {
        iVar22 = **(int **)(DAT_1005b75c + 0x298);
        cVar2 = *(char *)(sVar6 + -1 + iVar22);
        while ('\0' < cVar2) {
          in_stack_00001d74 = in_stack_00001d74 + -1;
          cVar2 = *(char *)((short)in_stack_00001d74 + -1 + iVar22);
        }
        in_stack_00001d74 =
             in_stack_00001d74 + (*(char *)((short)in_stack_00001d74 + iVar22) * 3 >> 2);
      }
      uStack0000001c = *(uint *)(DAT_10057a84 + (short)in_stack_00001d74 * 4);
      if ((uStack0000001c & 0xff000000) != 0) {
        DAT_100464d0 = 1;
      }
    }
    else if ((_sStack00000008 == 0) || ((DAT_100292b0 & 0x200) != 0)) {
      uStack0000001c = 0xffffff;
      bVar17 = bVar17 | 0x80;
    }
    else if ((sVar6 < 1) || (*(char *)(**(int **)(DAT_1005b75c + 0x298) + -1 + (int)sVar6) != '\0'))
    {
      iVar22 = **(int **)(DAT_1005b75c + 0x298);
      cVar2 = *(char *)(sVar6 + -1 + iVar22);
      while ('\0' < cVar2) {
        in_stack_00001d74 = in_stack_00001d74 + -1;
        cVar2 = *(char *)((short)in_stack_00001d74 + -1 + iVar22);
      }
      iVar12 = (int)*(char *)((short)in_stack_00001d74 + iVar22);
      uStack0000001c = (((*(char *)(sVar6 + iVar22) - iVar12) * 0x80) / iVar12 + 0xff) * 0x10101;
      bVar17 = bVar17 | 0x82;
    }
    else {
      uStack0000001c = 0xffffff;
      bVar17 = bVar17 | 0x82;
    }
    uVar19 = uStack0000001c;
    uVar10 = (undefined1)in_stack_00001d74;
    if (cStack00000007 == '\0') {
      if (DAT_100443bc != 0) {
        *DAT_100463e4 = *(short *)(in_stack_00001d6c + 2);
        *(undefined1 *)((int)DAT_100463e4 + 3) = uVar10;
        DAT_100463e4[2] = 1;
        *(byte *)(DAT_100463e4 + 1) = bVar17 | 0x10;
        DAT_100463e4 = DAT_100463e4 + 3;
        *DAT_100463e4 = (short)DAT_100443bc;
        DAT_100463e4[1] = (short)DAT_100443b0;
        *(undefined4 *)(DAT_100463e4 + 2) = DAT_100443d0;
        *(undefined4 *)(DAT_100463e4 + 4) = DAT_100443d4;
        *(undefined4 *)(DAT_100463e4 + 6) = DAT_100443d8;
        psVar9 = DAT_100463e4;
        psVar9[8] = -1;
        psVar9[9] = 0xff;
        DAT_100463e4 = DAT_100463e4 + 10;
        DAT_10046448 = DAT_10046448 + 1;
      }
      _sStack00000008 = 0;
      *DAT_100463e4 = *(short *)(in_stack_00001d6c + 2);
      *(undefined1 *)((int)DAT_100463e4 + 3) = uVar10;
      DAT_100463e4[2] = (ushort)*in_stack_00001d6c;
      *(byte *)(DAT_100463e4 + 1) = bVar17;
      psStack0000000c = DAT_100463e4;
      DAT_100463e4 = DAT_100463e4 + 3;
      psVar9 = DAT_100463e4;
      if (*in_stack_00001d6c != 0) {
        do {
          uVar11 = *puStack00000010;
          puStack00000010 = puStack00000010 + 1;
          if ((uVar11 & 0x8000) == 0) {
            sVar6 = *(short *)(iVar18 + (short)uVar11 * 4);
          }
          else {
            sVar6 = *(short *)(iVar18 + 2 + (uVar11 & 0x7fff) * 4);
          }
          iVar22 = (int)sVar6;
          if ((&DAT_100443e0)[iVar22 * 2] == -1) {
            if (DAT_10029320 == 0) {
              if ((float)(&DAT_100464e8)[iVar22 * 3] <= 0.0) {
                sVar6 = *(short *)(*(int *)(DAT_1005b75c + 0x194) + 4);
              }
              else {
                lVar24 = ftol((((float10)(float)(&DAT_100464e0)[iVar22 * 3] * (float10)_DAT_100295a8
                               ) / (float10)(float)(&DAT_100464e8)[iVar22 * 3] +
                              (float10)_DAT_1004c788) - (float10)-0.1);
                sVar6 = (short)lVar24;
              }
              (&DAT_100443e0)[iVar22 * 2] = sVar6;
              *DAT_100463e4 = sVar6;
              if ((float)(&DAT_100464e8)[iVar22 * 3] <= 0.0) {
                sVar6 = *(short *)(*(int *)(DAT_1005b75c + 0x194) + 6);
              }
              else {
                lVar24 = ftol(((float10)_DAT_1004cfa0 - (float10)-0.1) -
                              ((float10)(float)(&DAT_100464e4)[iVar22 * 3] * (float10)_DAT_100443dc)
                              / (float10)(float)(&DAT_100464e8)[iVar22 * 3]);
                sVar6 = (short)lVar24;
              }
              *(short *)(&DAT_100443e2 + iVar22 * 4) = sVar6;
              DAT_100463e4[1] = sVar6;
            }
            else {
              lVar24 = ftol(((float10)(float)(&DAT_100464e0)[iVar22 * 3] * (float10)_DAT_100295a8 +
                            (float10)_DAT_1004c788) - (float10)-0.1);
              (&DAT_100443e0)[iVar22 * 2] = (short)lVar24;
              *DAT_100463e4 = (short)lVar24;
              lVar24 = ftol(((float10)_DAT_1004cfa0 - (float10)-0.1) -
                            (float10)(float)(&DAT_100464e4)[iVar22 * 3] * (float10)_DAT_100443dc);
              *(short *)(&DAT_100443e2 + iVar22 * 4) = (short)lVar24;
              DAT_100463e4[1] = (short)lVar24;
            }
          }
          else {
            *DAT_100463e4 = (&DAT_100443e0)[iVar22 * 2];
            DAT_100463e4[1] = *(short *)(&DAT_100443e2 + iVar22 * 4);
          }
          *(undefined4 *)(DAT_100463e4 + 2) = (&DAT_1004cfc8)[iVar22 * 3];
          *(undefined4 *)(DAT_100463e4 + 4) = *(undefined4 *)(&uStack00000048 + sStack00000008 * 4);
          *(undefined4 *)(DAT_100463e4 + 6) =
               *(undefined4 *)((int)register0x00000010 + sStack00000008 * 4 + 0x248);
          *(uint *)(DAT_100463e4 + 8) = uStack0000001c;
          iVar12 = in_stack_00001d7c;
          if ((DAT_100292b0 & 0x200) != 0) {
            FUN_1001fe50();
            iVar12 = in_stack_00001d7c;
          }
          if ((DAT_100443bc == 0) && ((*DAT_100580b8 & 0x30) != 0)) {
            FUN_10020250((int)(&DAT_1004cfc0 + iVar22 * 3));
          }
          psVar15 = in_stack_00001d78;
          in_stack_00001d7c = iVar12;
          if (in_stack_00001d78 != (short *)0x0) {
            psVar15 = in_stack_00001d78 + 3;
            in_stack_00001d7c = iVar12 + 1;
            if (0x2aa7 < in_stack_00001d7c) {
              psVar15 = in_stack_00001d78 + 9;
              in_stack_00001d7c = iVar12 + -0x2aa7;
            }
          }
          DAT_100463e4 = DAT_100463e4 + 10;
          _sStack00000008 = _sStack00000008 + 1;
          in_stack_00001d78 = psVar15;
        } while ((short)_sStack00000008 < (short)(ushort)*in_stack_00001d6c);
      }
      DAT_10046448 = DAT_10046448 + 1;
      **(short **)(DAT_1005b75c + 0x2e4) = **(short **)(DAT_1005b75c + 0x2e4) + 1;
    }
    else {
      psStack00000024 = DAT_100463e4;
      if (DAT_100443bc != 0) {
        *DAT_100463e4 = *(short *)(in_stack_00001d6c + 2);
        *(undefined1 *)((int)DAT_100463e4 + 3) = uVar10;
        DAT_100463e4[2] = 1;
        *(byte *)(DAT_100463e4 + 1) = bVar17 | 0x10;
        DAT_100463e4 = DAT_100463e4 + 3;
        *DAT_100463e4 = (short)DAT_100443bc;
        DAT_100463e4[1] = (short)DAT_100443b0;
        *(undefined4 *)(DAT_100463e4 + 2) = DAT_100443d0;
        *(undefined4 *)(DAT_100463e4 + 4) = DAT_100443d4;
        *(undefined4 *)(DAT_100463e4 + 6) = DAT_100443d8;
        psVar9 = DAT_100463e4;
        psVar9[8] = -1;
        psVar9[9] = 0xff;
        DAT_100463e4 = DAT_100463e4 + 10;
        DAT_10046448 = DAT_10046448 + 1;
      }
      *DAT_100463e4 = *(short *)(in_stack_00001d6c + 2);
      *(undefined1 *)((int)DAT_100463e4 + 3) = uVar10;
      DAT_100463e4[2] = 0;
      *(byte *)(DAT_100463e4 + 1) = bVar17;
      psStack0000000c = DAT_100463e4;
      DAT_100463e4 = DAT_100463e4 + 3;
      if (*in_stack_00001d6c != 0) {
        _sStack00000008 = (uint)(short)(ushort)*in_stack_00001d6c;
        iVar22 = 0;
        puVar8 = (undefined4 *)((int)register0x00000010 + 0x46c);
        while( true ) {
          uVar11 = *puStack00000010;
          puStack00000010 = puStack00000010 + 1;
          if ((uVar11 & 0x8000) == 0) {
            sVar6 = *(short *)(iVar18 + (short)uVar11 * 4);
          }
          else {
            sVar6 = *(short *)(iVar18 + 2 + (uVar11 & 0x7fff) * 4);
          }
          iVar12 = (int)sVar6;
          puVar8[-9] = (&DAT_1004cfc0)[iVar12 * 3];
          puVar8[-8] = (&DAT_1004cfc4)[iVar12 * 3];
          puVar8[-7] = (&DAT_1004cfc8)[iVar12 * 3];
          puVar8[-6] = (&DAT_100464e0)[iVar12 * 3];
          uVar4 = (&DAT_100464e8)[iVar12 * 3];
          puVar8[-5] = (&DAT_100464e4)[iVar12 * 3];
          puVar8[-4] = uVar4;
          *puVar8 = *(undefined4 *)(&uStack00000048 + iVar22);
          puVar8[1] = *(undefined4 *)((int)register0x00000010 + iVar22 + 0x248);
          psVar9 = in_stack_00001d78;
          iVar12 = in_stack_00001d7c;
          if (((DAT_100292b0 & 0x200) != 0) && (in_stack_00001d78 != (short *)0x0)) {
            sVar6 = in_stack_00001d78[1];
            puVar8[-3] = (float)(int)*in_stack_00001d78;
            sVar7 = in_stack_00001d78[2];
            puVar8[-2] = (float)(int)sVar6;
            psVar9 = in_stack_00001d78 + 3;
            iVar12 = in_stack_00001d7c + 1;
            puVar8[-1] = -(float)(int)sVar7;
            if (0x2aa7 < iVar12) {
              psVar9 = in_stack_00001d78 + 9;
              iVar12 = in_stack_00001d7c + -0x2aa7;
            }
          }
          puVar8 = puVar8 + 0xc;
          iVar22 = iVar22 + 4;
          _sStack00000008 = _sStack00000008 + -1;
          if (_sStack00000008 == 0) break;
          in_stack_00001d78 = psVar9;
          in_stack_00001d7c = iVar12;
        }
        _sStack00000008 = 0;
      }
      sVar6 = 0;
      psVar9 = DAT_100463e4;
      do {
        iVar18 = ClipFace();
        if (iVar18 == 0) break;
        sVar6 = sVar6 + 1;
      } while (sVar6 < 6);
      sVar6 = 0;
      if (0 < iVar18) {
        pfVar20 = (float *)((int)register0x00000010 + 0x45c);
        do {
          psStack0000000c[2] = psStack0000000c[2] + 1;
          if (DAT_10029320 == 0) {
            if (*pfVar20 <= 0.0) {
              sVar7 = *(short *)(*(int *)(DAT_1005b75c + 0x194) + 4);
            }
            else {
              lVar24 = ftol((((float10)pfVar20[-2] * (float10)_DAT_100295a8) / (float10)*pfVar20 +
                            (float10)_DAT_1004c788) - (float10)-0.1);
              sVar7 = (short)lVar24;
            }
            *DAT_100463e4 = sVar7;
            if (*pfVar20 <= 0.0) {
              sVar7 = *(short *)(*(int *)(DAT_1005b75c + 0x194) + 6);
            }
            else {
              lVar24 = ftol(((float10)_DAT_1004cfa0 - (float10)-0.1) -
                            ((float10)pfVar20[-1] * (float10)_DAT_100443dc) / (float10)*pfVar20);
              sVar7 = (short)lVar24;
            }
          }
          else {
            lVar24 = ftol(((float10)pfVar20[-2] * (float10)_DAT_100295a8 + (float10)_DAT_1004c788) -
                          (float10)-0.1);
            *DAT_100463e4 = (short)lVar24;
            lVar24 = ftol(((float10)_DAT_1004cfa0 - (float10)-0.1) -
                          (float10)pfVar20[-1] * (float10)_DAT_100443dc);
            sVar7 = (short)lVar24;
          }
          DAT_100463e4[1] = sVar7;
          *(float *)(DAT_100463e4 + 2) = pfVar20[-3];
          *(float *)(DAT_100463e4 + 4) = pfVar20[4];
          *(float *)(DAT_100463e4 + 6) = pfVar20[5];
          *(uint *)(DAT_100463e4 + 8) = uVar19;
          if ((DAT_100292b0 & 0x200) != 0) {
            FUN_1001fe50();
          }
          if ((DAT_100443bc == 0) && ((*DAT_100580b8 & 0x30) != 0)) {
            FUN_10020250((int)(pfVar20 + -5));
          }
          pfVar20 = pfVar20 + 0xc;
          DAT_100463e4 = DAT_100463e4 + 10;
          sVar6 = sVar6 + 1;
        } while (sVar6 < iVar18);
      }
      if (psStack0000000c[2] == 0) {
        DAT_100463e4 = psStack00000024;
        if (DAT_100443bc != 0) {
          DAT_10046448 = DAT_10046448 + -1;
        }
        in_stack_00001d80 = 0;
        DAT_100443c4 = 0;
      }
      else {
        DAT_10046448 = DAT_10046448 + 1;
        **(short **)(DAT_1005b75c + 0x2e4) = **(short **)(DAT_1005b75c + 0x2e4) + 1;
      }
    }
    if (in_stack_00001d80 != 0) {
      uVar11 = (ushort)psStack0000000c[2] >> 1;
      if (uVar11 != 0) {
        iVar18 = (int)(short)uVar11;
        psVar15 = psVar9 + (uint)(ushort)psStack0000000c[2] * 10 + -10;
        do {
          psVar21 = psVar9;
          puVar8 = &uStack00000034;
          for (iVar22 = 5; iVar22 != 0; iVar22 = iVar22 + -1) {
            *puVar8 = *(undefined4 *)psVar21;
            psVar21 = psVar21 + 2;
            puVar8 = puVar8 + 1;
          }
          psVar21 = psVar15;
          psVar23 = psVar9;
          for (iVar22 = 5; iVar22 != 0; iVar22 = iVar22 + -1) {
            *(undefined4 *)psVar23 = *(undefined4 *)psVar21;
            psVar21 = psVar21 + 2;
            psVar23 = psVar23 + 2;
          }
          iVar18 = iVar18 + -1;
          puVar8 = &uStack00000034;
          psVar21 = psVar15;
          for (iVar22 = 5; iVar22 != 0; iVar22 = iVar22 + -1) {
            *(undefined4 *)psVar21 = *puVar8;
            puVar8 = puVar8 + 1;
            psVar21 = psVar21 + 2;
          }
          psVar9 = psVar9 + 10;
          psVar15 = psVar15 + -10;
        } while (iVar18 != 0);
      }
    }
  }
  return;
}

/* 1001f4d0  FUN_1001f4d0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_1001f4d0(short *param_1)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  ushort uVar13;
  float *pfVar14;
  int iVar15;
  ushort *puVar16;
  ushort *puVar17;
  float *pfVar18;
  uint uVar19;
  short *psVar20;
  undefined4 *puVar21;
  undefined4 *puVar22;
  uint local_7c;
  uint local_78;
  undefined4 local_60 [24];
  
  if ((param_1 == (short *)0x0) || (*param_1 != 0)) {
    local_7c = 0;
  }
  else {
    if (DAT_10057160 != 0) {
      puVar21 = &DAT_1004cfc0;
      puVar22 = local_60;
      for (iVar15 = 0x18; iVar15 != 0; iVar15 = iVar15 + -1) {
        *puVar22 = *puVar21;
        puVar21 = puVar21 + 1;
        puVar22 = puVar22 + 1;
      }
      _DAT_1004cfe4 = 0;
      _DAT_1004d014 = DAT_10046480;
      _DAT_1004cffc = DAT_10046480;
      _DAT_1004d008 = DAT_10046480;
      _DAT_1004cff0 = DAT_10046480;
      DAT_1004d018 = DAT_10046484;
      _DAT_1004cfe8 = DAT_10046484;
      _DAT_1004d00c = DAT_10046484;
      _DAT_1004cfdc = DAT_10046484;
      _DAT_1004cfd8 = 0;
      _DAT_1004cfcc = 0;
      DAT_1004cfc0 = 0;
      _DAT_1004d000 = 0;
      _DAT_1004cff4 = 0;
      _DAT_1004cfd0 = 0;
      DAT_1004cfc4 = 0;
      _DAT_1004d010 = 0;
      _DAT_1004cff8 = 0;
      _DAT_1004cfe0 = 0;
      DAT_1004cfc8 = 0;
      _DAT_1004d01c = DAT_10046488;
      _DAT_1004d004 = DAT_10046488;
      _DAT_1004cfec = DAT_10046488;
      _DAT_1004cfd4 = DAT_10046488;
    }
    uVar13 = param_1[3];
    puVar17 = (ushort *)(param_1 + 4);
    pfVar14 = (float *)&DAT_1004d020;
    local_7c = (uint)(ushort)param_1[2];
    puVar16 = puVar17;
    for (uVar19 = local_7c; uVar19 != 0; uVar19 = uVar19 - 1) {
      if ((*puVar16 & 7) == 2) {
        pfVar14 = pfVar14 + 3;
      }
      else {
        pfVar14 = TransformShapeEdges(puVar16,pfVar14);
      }
      if ((*puVar16 & 0x8000) == 0) {
        puVar16 = puVar16 + 3;
      }
      else {
        puVar16 = puVar16 + (uint)uVar13 * 3;
      }
      puVar16 = puVar16 + 1;
    }
    pfVar14 = (float *)&DAT_1004d020;
    if (local_7c != 0) {
      uVar19 = local_7c;
      do {
        if ((*puVar17 & 7) == 2) {
          pfVar14 = TransformShapeEdges(puVar17,pfVar14);
        }
        else {
          pfVar14 = pfVar14 + 3;
        }
        if ((*puVar17 & 0x8000) == 0) {
          puVar17 = puVar17 + 3;
        }
        else {
          puVar17 = puVar17 + (uint)uVar13 * 3;
        }
        uVar19 = uVar19 - 1;
        puVar17 = puVar17 + 1;
      } while (uVar19 != 0);
    }
    if (DAT_10057160 != 0) {
      FUN_1000b3f0();
      local_78 = (uint)*(ushort *)(DAT_10057160 + 4);
      if (local_78 != 0) {
        psVar20 = (short *)(DAT_10057160 + 6 + local_78 * 0x12);
        do {
          FUN_1000a8b0();
          uVar19 = (uint)(ushort)psVar20[-1];
          FUN_1000afc0((float)(&DAT_1004cfc0)[uVar19 * 3],(float)(&DAT_1004cfc4)[uVar19 * 3],
                       (float)(&DAT_1004cfc8)[uVar19 * 3]);
          FUN_1000ac60(-psVar20[-9],psVar20[-8],-psVar20[-7]);
          uVar19 = (uint)(ushort)psVar20[-1];
          FUN_1000afc0(-(float)(&DAT_1004cfc0)[uVar19 * 3],-(float)(&DAT_1004cfc4)[uVar19 * 3],
                       -(float)(&DAT_1004cfc8)[uVar19 * 3]);
          pfVar14 = (float *)FUN_1000b430();
          uVar19 = (uint)(ushort)psVar20[-3];
          if (uVar19 <= (ushort)psVar20[-2]) {
            pfVar18 = (float *)(&DAT_1004cfc4 + uVar19 * 3);
            do {
              pfVar1 = pfVar18 + -1;
              uVar19 = uVar19 + 1;
              fVar2 = *pfVar1;
              fVar3 = pfVar14[9];
              fVar4 = pfVar14[1];
              fVar5 = *pfVar1;
              fVar6 = pfVar14[5];
              fVar7 = pfVar14[10];
              fVar8 = pfVar14[2];
              fVar9 = pfVar14[0xd];
              fVar10 = *pfVar18;
              fVar11 = pfVar14[6];
              fVar12 = pfVar14[0xe];
              *pfVar1 = *pfVar18 * pfVar14[4] + pfVar18[1] * pfVar14[8] + *pfVar14 * pfVar18[-1] +
                        pfVar14[0xc];
              *pfVar18 = *pfVar18 * fVar6 + fVar2 * fVar4 + pfVar18[1] * fVar3 + fVar9;
              pfVar18[1] = fVar10 * fVar11 + fVar5 * fVar8 + pfVar18[1] * fVar7 + fVar12;
              pfVar18 = pfVar18 + 3;
            } while ((int)uVar19 <= (int)(uint)(ushort)psVar20[-2]);
          }
          local_78 = local_78 - 1;
          psVar20 = psVar20 + -9;
        } while (local_78 != 0);
      }
      FUN_1000b420();
      if (local_7c != 0) {
        pfVar14 = (float *)&DAT_1004d028;
        uVar19 = local_7c;
        do {
          pfVar14[-2] = pfVar14[-2] / DAT_10046480;
          pfVar14[-1] = pfVar14[-1] / DAT_10046484;
          *pfVar14 = *pfVar14 / DAT_10046488;
          FUN_1001fb80(pfVar14 + -2,(float *)&DAT_100295c0);
          pfVar14 = pfVar14 + 3;
          uVar19 = uVar19 - 1;
        } while (uVar19 != 0);
      }
      puVar21 = local_60;
      puVar22 = &DAT_1004cfc0;
      for (iVar15 = 0x18; iVar15 != 0; iVar15 = iVar15 + -1) {
        *puVar22 = *puVar21;
        puVar21 = puVar21 + 1;
        puVar22 = puVar22 + 1;
      }
    }
  }
  FUN_1001fc00(8,local_7c);
  return;
}

/* 1001f880  TransformShapeEdges  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

float * __cdecl TransformShapeEdges(ushort *param_1,float *param_2)

{
  float *pfVar1;
  byte bVar2;
  ushort uVar3;
  undefined4 uVar4;
  ushort *puVar5;
  short sVar6;
  longlong lVar7;
  
  uVar3 = *param_1;
  puVar5 = param_1 + 1;
  _DAT_10029584 = CONCAT22(DAT_10029584_2,uVar3);
  uVar4 = _DAT_10029584;
  if (((uVar3 & 0x8000) != 0) && (DAT_10056948 != 0)) {
    DAT_10029584 = (char)uVar3;
    DAT_10029594 = CONCAT22(DAT_10029594._2_2_,(ushort)(byte)(DAT_10029584 >> 3)) & 0xffff0007;
    sVar6 = (*(short *)(DAT_10056948 + 8 + (short)((byte)(DAT_10029584 >> 3) & 7) * 0xe) >> 8) + -1;
    DAT_1002958c = CONCAT22(DAT_1002958c._2_2_,sVar6);
    if (-1 < sVar6) {
      puVar5 = puVar5 + sVar6 * 3;
    }
  }
  _DAT_10029584 = uVar4;
  switch(uVar3 & 7) {
  case 0:
  case 3:
    break;
  case 1:
    if (DAT_10057160 == 0) {
      *param_2 = (float)(int)(short)*puVar5 * 6.1035156e-05;
      param_2[1] = (float)(int)(short)puVar5[1] * 6.1035156e-05;
      param_2[2] = (float)(int)(short)puVar5[2] * 6.1035156e-05;
      FUN_1001fb80(param_2,(float *)&DAT_100295c0);
      return param_2 + 3;
    }
    *param_2 = (float)(int)(short)*puVar5 * DAT_10046480 * 6.1035156e-05;
    param_2[1] = (float)(int)(short)puVar5[1] * DAT_10046484 * 6.1035156e-05;
    param_2[2] = (float)(int)(short)puVar5[2] * DAT_10046488 * 6.1035156e-05;
    return param_2 + 3;
  case 2:
    DAT_1002958c = CONCAT22(DAT_1002958c._2_2_,*puVar5);
    DAT_10029594 = CONCAT22(DAT_10029594._2_2_,puVar5[1]);
    pfVar1 = &DAT_1004cfc0 + (*puVar5 & 0x7fff) * 3;
    DAT_10029578 = &DAT_1004cfc0 + (puVar5[1] & 0x7fff) * 3;
    _DAT_10029574 = (ushort)(byte)puVar5[2];
    bVar2 = *(byte *)((int)puVar5 + 5);
    DAT_10029590 = (ushort)bVar2;
    DAT_1002957c = pfVar1;
    if (DAT_10029590 == 0) {
      lVar7 = ftol((float10)*DAT_10029578 - (float10)*pfVar1);
      *param_2 = (float)((int)lVar7 >> (DAT_10029574 & 0x1f)) + *pfVar1;
      pfVar1 = DAT_1002957c;
      lVar7 = ftol((float10)DAT_10029578[1] - (float10)DAT_1002957c[1]);
      param_2[1] = (float)((int)lVar7 >> (DAT_10029574 & 0x1f)) + pfVar1[1];
      pfVar1 = DAT_1002957c;
      lVar7 = ftol((float10)DAT_10029578[2] - (float10)DAT_1002957c[2]);
      param_2[2] = (float)((int)lVar7 >> (DAT_10029574 & 0x1f)) + pfVar1[2];
      return param_2 + 3;
    }
    lVar7 = ftol((float10)*DAT_10029578 - (float10)*pfVar1);
    *param_2 = (float)((int)lVar7 * (int)(short)(ushort)bVar2 >> (DAT_10029574 & 0x1f)) + *pfVar1;
    pfVar1 = DAT_1002957c;
    lVar7 = ftol((float10)DAT_10029578[1] - (float10)DAT_1002957c[1]);
    param_2[1] = (float)((int)lVar7 * (int)(short)DAT_10029590 >> (DAT_10029574 & 0x1f)) + pfVar1[1]
    ;
    pfVar1 = DAT_1002957c;
    lVar7 = ftol((float10)DAT_10029578[2] - (float10)DAT_1002957c[2]);
    param_2[2] = (float)((int)lVar7 * (int)(short)DAT_10029590 >> (DAT_10029574 & 0x1f)) + pfVar1[2]
    ;
  default:
    return param_2 + 3;
  }
  if (DAT_10057160 == 0) {
    *param_2 = DAT_1004cfc0;
    param_2[1] = DAT_1004cfc4;
    param_2[2] = DAT_1004cfc8;
    return param_2 + 3;
  }
  param_2[2] = 0.0;
  param_2[1] = 0.0;
  *param_2 = 0.0;
  return param_2 + 3;
}

/* 1001fb80  FUN_1001fb80  (analyzer) */
void __cdecl FUN_1001fb80(float *param_1,float *param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
  
  fVar1 = *param_1;
  fVar2 = param_1[2];
  fVar3 = param_1[1];
  *param_1 = param_2[4] * fVar3 + param_2[8] * fVar2 + fVar1 * *param_2 + param_2[0xc];
  param_1[1] = param_2[1] * fVar1 + param_2[5] * fVar3 + param_2[9] * fVar2 + param_2[0xd];
  param_1[2] = param_2[2] * fVar1 + param_2[6] * fVar3 + param_2[10] * fVar2 + param_2[0xe];
  return;
}

/* 1001fc00  FUN_1001fc00  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

short __cdecl FUN_1001fc00(int param_1,int param_2)

{
  float fVar1;
  bool bVar2;
  bool bVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  ushort uVar7;
  int iVar8;
  char cVar9;
  byte bVar10;
  byte bVar11;
  byte *pbVar12;
  float *pfVar13;
  bool bVar14;
  byte local_14;
  int local_8;
  
  pbVar12 = &DAT_1004c7a0 + param_1;
  uVar7 = 0;
  pfVar13 = (float *)(&DAT_1004cfc0 + param_1 * 3);
  bVar11 = 0xff;
  if (0 < param_2) {
    iVar8 = (int)&DAT_100464e0 + (param_1 * 0xc - (int)pfVar13);
    local_8 = param_2;
    do {
      fVar4 = *pfVar13 * _DAT_10046498;
      fVar5 = pfVar13[1] * _DAT_100464bc;
      fVar1 = pfVar13[2];
      fVar6 = _DAT_1004c4e8 * pfVar13[2];
      *(float *)((int)pfVar13 + iVar8) = fVar4;
      *(float *)((int)pfVar13 + iVar8 + 4) = fVar5;
      *(float *)((int)pfVar13 + iVar8 + 8) = fVar6;
      if (DAT_10029320 == 0) {
        bVar2 = fVar5 <= fVar6;
        bVar14 = -fVar4 <= fVar6;
        bVar3 = fVar4 <= fVar6;
        cVar9 = ((_DAT_10046468 < fVar1) * '\x02' + (fVar1 < _DAT_100443b4)) * '\x02' +
                (fVar6 < -fVar5);
      }
      else {
        bVar2 = fVar5 <= 1.0;
        bVar14 = -1.0 <= fVar4;
        bVar3 = fVar4 <= 1.0;
        cVar9 = ((_DAT_10046468 < fVar1) * '\x02' + (fVar1 < _DAT_100443b4)) * '\x02' +
                (fVar5 < -1.0);
      }
      pfVar13 = pfVar13 + 3;
      bVar10 = ((cVar9 * '\x02' + !bVar2) * '\x02' + !bVar14) * '\x02' + !bVar3;
      local_14 = (byte)uVar7;
      *pbVar12 = bVar10;
      uVar7 = (ushort)(local_14 | bVar10);
      bVar11 = bVar11 & bVar10;
      pbVar12 = pbVar12 + 1;
      local_8 = local_8 + -1;
    } while (local_8 != 0);
  }
  return uVar7 * 0x100 + (ushort)bVar11;
}

/* 1001fe50  FUN_1001fe50  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_1001fe50(void)

{
  undefined1 *puVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  int iVar5;
  float *pfVar6;
  float *pfVar7;
  int iVar8;
  float10 value;
  longlong lVar9;
  float *in_stack_00000004;
  float *in_stack_00000008;
  float local_30;
  float local_28;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  float local_4;
  
  pfVar6 = in_stack_00000004;
  iVar5 = DAT_100463e4;
  puVar1 = (undefined1 *)(DAT_100463e4 + 0x10);
  fVar2 = (float)*(byte *)(DAT_100463e4 + 0x10) * _DAT_100464c0;
  local_30 = (float)*(byte *)(DAT_100463e4 + 0x11) * _DAT_100464c8;
  if (((in_stack_00000008 == (float *)0x0) || (DAT_1004c4f4 == 0)) ||
     (in_stack_00000008 == &DAT_100443d0)) {
    local_c = DAT_100443d0;
    local_8 = DAT_100443d4;
    local_4 = DAT_100443d8;
    fVar4 = DAT_100464b8;
  }
  else {
    local_c = *in_stack_00000008 * DAT_10046400 +
              _DAT_10046410 * in_stack_00000008[1] + _DAT_10046420 * in_stack_00000008[2];
    local_8 = *in_stack_00000008 * DAT_10046404 +
              _DAT_10046414 * in_stack_00000008[1] + _DAT_10046424 * in_stack_00000008[2];
    local_4 = *in_stack_00000008 * _DAT_10046408 +
              _DAT_10046418 * in_stack_00000008[1] + _DAT_10046428 * in_stack_00000008[2];
    fVar4 = SQRT(local_4 * local_4 + local_8 * local_8 + local_c * local_c);
  }
  in_stack_00000008 = (float *)fVar2;
  if (0 < DAT_10046474) {
    pfVar7 = (float *)&DAT_1004c506;
    iVar8 = DAT_10046474;
    do {
      if (((uint)pfVar7[0xb] & 0x2000) == 0) {
        local_18 = pfVar7[-1] - *pfVar6;
        local_14 = *pfVar7 - pfVar6[1];
        local_10 = pfVar7[1] - pfVar6[2];
        local_28 = local_10 * local_10 + local_14 * local_14 + local_18 * local_18;
        in_stack_00000004 = (float *)SQRT(local_28);
      }
      else {
        local_18 = pfVar7[2];
        local_28 = 1.0;
        local_14 = pfVar7[3];
        local_10 = pfVar7[4];
        in_stack_00000004 = (float *)0x3f800000;
      }
      if (pfVar7[5] < 0.001) {
LAB_100200b5:
        fVar2 = 1.0;
      }
      else {
        fVar2 = (pfVar7[3] * local_14 + pfVar7[2] * local_18 + pfVar7[4] * local_10) /
                (float)in_stack_00000004;
        if (fVar2 <= pfVar7[6]) {
          if (fVar2 <= pfVar7[7]) {
            fVar2 = 0.0;
          }
          else {
            fVar2 = (fVar2 - pfVar7[7]) / (pfVar7[6] - pfVar7[7]);
          }
        }
        else {
          fVar2 = 1.0;
        }
        if (1.0 < fVar2) goto LAB_100200b5;
      }
      if (((uint)pfVar7[0xb] & 0x2200) == 0) {
        if (1.5 <= pfVar7[9]) {
        }
        else {
          local_28 = (float)in_stack_00000004;
        }
        fVar2 = (1.0 - pfVar7[10] * local_28) * fVar2;
      }
      if ((0.0001 <= fVar2) &&
         (fVar3 = (local_10 * local_4 + local_14 * local_8 + local_18 * local_c) /
                  ((float)in_stack_00000004 * fVar4), 0.0 < fVar3)) {
        fVar2 = fVar2 * fVar3;
        in_stack_00000008 =
             (float *)(*(float *)((int)pfVar7 + 0x2e) * (float)*(byte *)(DAT_100463e4 + 0x10) *
                       fVar2 + (float)in_stack_00000008);
        local_30 = *(float *)((int)pfVar7 + 0x32) * (float)*(byte *)(DAT_100463e4 + 0x11) * fVar2 +
                   local_30;
      }
      pfVar7 = pfVar7 + 0x10;
      iVar8 = iVar8 + -1;
    } while (iVar8 != 0);
  }
  if (0.0 <= (float)in_stack_00000008) {
    if (255.0 < (float)in_stack_00000008) {
      in_stack_00000008 = (float *)0x437f0000;
    }
  }
  else {
    in_stack_00000008 = (float *)0x0;
  }
  if (0.0 <= local_30) {
    if (255.0 < local_30) {
      local_30 = 255.0;
    }
  }
  else {
    local_30 = 0.0;
  }
  lVar9 = ftol((float10)(float)in_stack_00000008);
  *puVar1 = (char)lVar9;
  lVar9 = ftol((float10)local_30);
  *(char *)(iVar5 + 0x11) = (char)lVar9;
  lVar9 = ftol(value);
  *(char *)(iVar5 + 0x12) = (char)lVar9;
  return;
}

/* 10020250  FUN_10020250  (analyzer) */
void __cdecl FUN_10020250(int param_1)

{
  byte bVar1;
  byte bVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  longlong lVar9;
  
  iVar5 = DAT_100580b8;
  iVar4 = DAT_100463e4;
  iVar3 = *(int *)(DAT_100580b8 + 0x24);
  if ((float)iVar3 < *(float *)(param_1 + 8)) {
    if ((float)*(int *)(DAT_100580b8 + 0x2c) <= *(float *)(param_1 + 8)) {
      uVar8 = (uint)*(byte *)(DAT_100580b8 + 0x3c);
      uVar7 = (uint)*(byte *)(DAT_100580b8 + 0x3d);
      uVar6 = (uint)*(byte *)(DAT_100580b8 + 0x3e);
    }
    else {
      bVar1 = *(byte *)(DAT_100463e4 + 0x10);
      lVar9 = ftol((float10)(int)((uint)*(byte *)(DAT_100580b8 + 0x3c) - (uint)bVar1) *
                   (((float10)*(float *)(param_1 + 8) - (float10)iVar3) /
                   (float10)(*(int *)(DAT_100580b8 + 0x2c) - iVar3)));
      bVar2 = *(byte *)(iVar4 + 0x11);
      uVar8 = (int)lVar9 + (uint)bVar1;
      lVar9 = ftol((float10)(int)((uint)*(byte *)(iVar5 + 0x3d) - (uint)bVar2) * extraout_ST0);
      uVar7 = (int)lVar9 + (uint)bVar2;
      bVar1 = *(byte *)(iVar4 + 0x12);
      lVar9 = ftol((float10)(int)((uint)*(byte *)(iVar5 + 0x3e) - (uint)bVar1) * extraout_ST0_00);
      uVar6 = (int)lVar9 + (uint)bVar1;
    }
    *(uint *)(iVar4 + 0x10) =
         (((uint)*(byte *)(iVar4 + 0x13) * 0x100 + uVar6) * 0x100 + uVar7) * 0x100 + uVar8;
  }
  return;
}

/* 10020350  FUN_10020350  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10020350(byte *param_1,undefined4 param_2,int *param_3,byte *param_4)

{
  short sVar1;
  int iVar2;
  undefined4 uVar3;
  byte *pbVar4;
  byte bVar5;
  byte *pbVar6;
  byte *pbVar7;
  uint uVar8;
  
  pbVar4 = param_1;
  uVar3 = DAT_10056940;
  uVar8 = 0;
  DAT_10056940 = param_1;
  pbVar7 = param_4;
  if (*(short *)param_1 != -1) {
    bVar5 = (byte)param_4;
    pbVar6 = param_1;
    do {
      sVar1 = *(short *)pbVar6;
      if (sVar1 == 0) {
        uVar8 = (uint)*(ushort *)(pbVar6 + 4);
        pbVar7 = pbVar6;
      }
      else if (sVar1 == 1) {
        param_4 = pbVar6 + 6;
      }
      else if (sVar1 == 2) {
        param_1 = pbVar6 + 4;
      }
      else if ((sVar1 == 3) && (bVar5 != 0)) {
        pbVar6[4] = bVar5;
      }
      pbVar6 = pbVar6 + *(ushort *)(pbVar6 + 2);
    } while (*(short *)pbVar6 != -1);
  }
  TransformShape((float)*param_3,(float)param_3[1],(float)param_3[2],(float)param_3[3],
                 (float)param_3[4],(float)param_3[5]);
  if ((short)uVar8 != 0) {
    iVar2 = *(int *)(DAT_1005b75c + 0x844);
    FUN_1001f4d0((short *)pbVar7);
    if ((pbVar4 == *(byte **)(iVar2 + 6)) && (*(int *)(iVar2 + 0x16) != 0)) {
      _DAT_1004d380 = (float)*(int *)(iVar2 + 10);
      _DAT_1004d384 = (float)*(int *)(iVar2 + 0xe);
      _DAT_1004d388 = (float)*(int *)(iVar2 + 0x12);
      _DAT_1004d390 = (float)*(int *)(iVar2 + 0xe) - (float)*(int *)(iVar2 + 0x16);
      _DAT_1004d398 = (float)*(int *)(iVar2 + 0x1a);
      _DAT_1004d3a4 = (float)*(int *)(iVar2 + 0x1e);
      _DAT_1004d3b8 = (float)*(int *)(iVar2 + 0x22);
      _DAT_1004d3c4 = (float)*(int *)(iVar2 + 0x26);
      _DAT_1004d38c = _DAT_1004d380;
      _DAT_1004d394 = _DAT_1004d388;
      _DAT_1004d39c = _DAT_1004d390;
      _DAT_1004d3a0 = _DAT_1004d388;
      _DAT_1004d3a8 = _DAT_1004d390;
      _DAT_1004d3ac = _DAT_1004d388;
      _DAT_1004d3b0 = _DAT_1004d380;
      _DAT_1004d3b4 = _DAT_1004d390;
      _DAT_1004d3bc = _DAT_1004d380;
      _DAT_1004d3c0 = _DAT_1004d390;
      FUN_1001fb80((float *)&DAT_1004d380,(float *)(&DAT_10056920 + DAT_10056930 * 0x10));
      FUN_1001fb80((float *)&DAT_1004d38c,(float *)(&DAT_10056920 + DAT_10056930 * 0x10));
      FUN_1001fb80((float *)&DAT_1004d398,(float *)(&DAT_10056920 + DAT_10056930 * 0x10));
      FUN_1001fb80((float *)&DAT_1004d3a4,(float *)(&DAT_10056920 + DAT_10056930 * 0x10));
      FUN_1001fb80((float *)&DAT_1004d3b0,(float *)(&DAT_10056920 + DAT_10056930 * 0x10));
      FUN_1001fb80((float *)&DAT_1004d3bc,(float *)(&DAT_10056920 + DAT_10056930 * 0x10));
      FUN_1001fc00(0x50,6);
    }
  }
  FUN_1001d7b0(param_1,(int)param_4,&DAT_1004644c,&param_2,uVar8);
  DAT_10056940 = (byte *)uVar3;
  return;
}

/* 100205b0  FUN_100205b0  (analyzer) */
void __cdecl FUN_100205b0(undefined4 param_1,int *param_2,byte *param_3)

{
  FUN_10020350(&DAT_10028648,param_1,param_2,param_3);
  return;
}

/* 100205d0  FUN_100205d0  (analyzer) */
void __cdecl FUN_100205d0(undefined4 param_1,int *param_2,byte *param_3)

{
  FUN_10020350(&DAT_100286f8,param_1,param_2,param_3);
  return;
}

/* 100205f0  FUN_100205f0  (analyzer) */
void __cdecl FUN_100205f0(undefined4 param_1,int *param_2)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  int *piVar4;
  int local_18 [4];
  int local_8;
  int local_4;
  
  iVar1 = *(int *)(DAT_1005b75c + 0x844);
  piVar3 = param_2;
  piVar4 = local_18;
  for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
    *piVar4 = *piVar3;
    piVar3 = piVar3 + 1;
    piVar4 = piVar4 + 1;
  }
  iVar2 = local_18[3];
  if (local_18[3] < local_8) {
    iVar2 = local_8;
  }
  if (iVar2 < local_4) {
    iVar2 = local_4;
  }
  iVar2 = (int)(iVar2 + (iVar2 >> 0x1f & 0xfU)) >> 4;
  if (iVar2 < 0x80) {
    iVar2 = 0x80;
  }
  if (local_18[3] < iVar2) {
    local_18[0] = local_18[0] - (iVar2 - param_2[3]) / 2;
    local_18[3] = iVar2;
  }
  if (local_8 < iVar2) {
    local_18[1] = local_18[1] - (iVar2 - param_2[4]) / 2;
    local_8 = iVar2;
  }
  if (local_4 < iVar2) {
    local_18[2] = local_18[2] - (iVar2 - param_2[5]) / 2;
    local_4 = iVar2;
  }
  FUN_10020350(*(byte **)(iVar1 + 6),param_1,local_18,(byte *)0x0);
  return;
}

/* 100206d0  FUN_100206d0  (analyzer) */
void __cdecl FUN_100206d0(int param_1,undefined4 param_2,short param_3)

{
  short *psVar1;
  bool bVar2;
  undefined2 uVar3;
  short sVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  byte *pbVar8;
  int iVar9;
  int iVar10;
  undefined2 extraout_var;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar11;
  undefined4 extraout_ECX_01;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  undefined4 extraout_EDX_01;
  undefined2 extraout_var_00;
  int *piVar12;
  undefined4 local_94;
  int local_90;
  int local_8c;
  int local_88;
  int local_84;
  int local_80;
  int local_7c;
  undefined4 local_78;
  byte *local_74;
  int local_70;
  int local_6c;
  int local_68;
  int local_64;
  int local_60;
  int local_5c;
  int local_58;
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
  uint local_10;
  int local_c;
  int local_8;
  int local_4;
  
  pbVar8 = *(byte **)(DAT_1005b75c + 0x844);
  local_10 = local_10 & 0xffffff00;
  if (**(char **)(DAT_1005b75c + 0x424) == '0') {
    if (DAT_100463e0 != '\0') {
      return;
    }
    DAT_100463e0 = '\x01';
  }
  DAT_1002932c = 1;
  if (((DAT_100292b0 & 0x800) != 0) &&
     ((*(short *)(param_1 + 0x36) != -1 || ((DAT_100292b0 & 0x4000) == 0)))) {
    local_84 = *(int *)(param_1 + 0x1a);
    local_80 = *(int *)(param_1 + 0x1e);
    local_7c = *(int *)(param_1 + 0x22);
    local_88 = 0;
    local_8c = 0;
    local_90 = 0;
    FUN_100205b0(param_2,&local_90,
                 (byte *)CONCAT31((int3)((uint)local_80 >> 8),*(undefined1 *)(DAT_10058064 + 3)));
  }
  psVar1 = *(short **)(pbVar8 + 2);
  sVar4 = *psVar1;
  if (sVar4 == 0) {
LAB_100207a2:
    if ((*(int *)(pbVar8 + 0x16) != 0) &&
       ((int)*(short *)(pbVar8 + 0x2a) == (uint)*(ushort *)(param_1 + 6))) {
      sVar4 = -1;
    }
    if (sVar4 != 0) goto LAB_100207c1;
  }
  else {
    do {
      if ((psVar1[sVar4] & 0x7fffU) == *(ushort *)(param_1 + 6)) break;
      sVar4 = sVar4 + -1;
    } while (sVar4 != 0);
    if (sVar4 == 0) goto LAB_100207a2;
LAB_100207c1:
    local_74 = (byte *)CONCAT31(local_74._1_3_,((sVar4 < 1) - 1U & 2) + 9);
    if (((sVar4 == -1) && ((*pbVar8 & 2) != 0)) ||
       ((0 < sVar4 && ((*(byte *)((int)psVar1 + sVar4 * 2 + 1) & 0x80) != 0)))) {
      local_84 = *(int *)(param_1 + 0x1a);
      local_80 = *(int *)(param_1 + 0x1e);
      local_7c = *(int *)(param_1 + 0x22);
      local_88 = 0;
      local_8c = 0;
      local_90 = 0;
      FUN_100205d0(param_2,&local_90,local_74);
    }
    else {
      iVar5 = FUN_10001170((uint)DAT_10056944,3);
      if ((((*(uint *)(param_1 + 0x3a) & 0x800000) == 0) || (iVar5 == 0)) ||
         ((*(short *)(iVar5 + 4) == 0 &&
          ((*(short *)(iVar5 + 6) == 0 && (*(short *)(iVar5 + 8) == 0)))))) {
        local_90 = *(int *)(param_1 + 0x26);
        local_8c = *(int *)(param_1 + 0x2a);
        local_88 = *(int *)(param_1 + 0x2e);
        local_84 = *(int *)(param_1 + 0x1a);
        local_80 = *(int *)(param_1 + 0x1e);
        local_7c = *(int *)(param_1 + 0x22);
      }
      else {
        local_64 = *(int *)(param_1 + 0x1a);
        local_54 = *(int *)(param_1 + 0x1e);
        local_38 = *(int *)(param_1 + 0x22);
        local_78 = *(undefined4 *)(param_1 + 0x10);
        *(undefined4 *)(param_1 + 0x10) = 0;
        local_50 = 0;
        local_5c = 0;
        local_68 = 0;
        local_3c = 0;
        local_60 = 0;
        local_6c = 0;
        local_40 = 0;
        local_58 = 0;
        local_70 = 0;
        FUN_10001110(&local_70,&local_6c,&local_68,
                     CONCAT22((short)((uint)&local_94 >> 0x10),DAT_10056944),0,&local_94,&local_94,
                     &local_94);
        FUN_10001110(&local_64,&local_60,&local_5c,
                     CONCAT22((short)((uint)&local_94 >> 0x10),DAT_10056944),0,&local_94,&local_94,
                     &local_94);
        FUN_10001110(&local_58,&local_54,&local_50,
                     CONCAT22((short)((uint)&local_94 >> 0x10),DAT_10056944),0,&local_94,&local_94,
                     &local_94);
        FUN_10001110(&local_40,&local_3c,&local_38,
                     CONCAT22((short)((uint)&local_94 >> 0x10),DAT_10056944),0,&local_94,&local_94,
                     &local_94);
        local_4c = (local_64 + local_58) - local_70;
        local_84 = local_70;
        local_48 = (local_60 + local_54) - local_6c;
        local_44 = (local_5c + local_50) - local_68;
        local_30 = (local_60 + local_3c) - local_6c;
        local_34 = (local_64 + local_40) - local_70;
        local_2c = (local_5c + local_38) - local_68;
        local_80 = local_6c;
        local_28 = (local_58 + local_40) - local_70;
        local_24 = (local_54 + local_3c) - local_6c;
        local_7c = local_68;
        local_20 = (local_38 + local_50) - local_68;
        local_94 = 8;
        local_1c = (local_58 + local_34) - local_70;
        local_18 = (local_54 + local_30) - local_6c;
        *(int *)(param_1 + 0x10) = local_78;
        local_14 = (local_50 + local_2c) - local_68;
        piVar12 = &local_60;
        local_78 = 7;
        local_90 = local_70;
        local_8c = local_6c;
        local_88 = local_68;
        do {
          iVar5 = piVar12[-1];
          if (iVar5 < local_90) {
            local_90 = iVar5;
          }
          if (local_84 < iVar5) {
            local_84 = iVar5;
          }
          iVar5 = *piVar12;
          if (iVar5 < local_8c) {
            local_8c = iVar5;
          }
          if (local_80 < iVar5) {
            local_80 = iVar5;
          }
          iVar5 = piVar12[1];
          if (iVar5 < local_88) {
            local_88 = iVar5;
          }
          if (local_7c < iVar5) {
            local_7c = iVar5;
          }
          piVar12 = piVar12 + 3;
          local_78 = local_78 + -1;
        } while (local_78 != 0);
        local_84 = local_84 - local_90;
        local_80 = local_80 - local_8c;
        local_7c = local_7c - local_88;
        local_78 = 0;
      }
      FUN_1000b3f0();
      FUN_1000a8b0();
      if (1 < DAT_10056930) {
        FUN_1000b0a0((float *)(&DAT_10056960 + (DAT_10056930 + -2) * 0x40));
      }
      FUN_100205d0(param_2,&local_90,local_74);
      FUN_1000b420();
    }
  }
  if ((DAT_100292b0 & 0x1000) != 0) {
    iVar5 = FUN_10001170(CONCAT22((short)(DAT_100292b0 >> 0x10),DAT_10056944),0x1b);
    iVar6 = FUN_10001170(CONCAT22(extraout_var,DAT_10056944),3);
    uVar7 = *(uint *)(param_1 + 0x3a) & 0x800000;
    if (((uVar7 == 0) || (iVar6 == 0)) ||
       ((*(short *)(iVar6 + 4) == 0 &&
        ((*(short *)(iVar6 + 6) == 0 && (*(short *)(iVar6 + 8) == 0)))))) {
      if (iVar5 == 0) {
        if (uVar7 == 0) goto LAB_10020fde;
        local_90 = *(int *)(param_1 + 0x26);
        local_8c = *(int *)(param_1 + 0x2a);
        local_88 = *(int *)(param_1 + 0x2e);
        local_84 = *(int *)(param_1 + 0x1a);
        local_80 = *(int *)(param_1 + 0x1e);
        local_7c = *(int *)(param_1 + 0x22);
        FUN_1000b3f0();
        FUN_1000a8b0();
        iVar5 = DAT_10056930;
        if (1 < DAT_10056930) {
          iVar5 = FUN_1000b0a0((float *)(&DAT_10056960 + (DAT_10056930 + -2) * 0x40));
        }
        pbVar8 = (byte *)CONCAT31((int3)((uint)iVar5 >> 8),*(undefined1 *)(DAT_10058064 + 9));
      }
      else {
        local_90 = *(int *)(iVar5 + 4);
        local_8c = *(int *)(iVar5 + 8);
        local_88 = *(int *)(iVar5 + 0xc);
        local_84 = *(int *)(iVar5 + 0x10);
        local_80 = *(int *)(iVar5 + 0x14);
        local_7c = *(int *)(iVar5 + 0x18);
        FUN_1000b3f0();
        uVar11 = extraout_EDX;
        if ((iVar6 != 0) &&
           (((*(short *)(iVar6 + 4) != 0 || (*(short *)(iVar6 + 6) != 0)) ||
            (*(short *)(iVar6 + 8) != 0)))) {
          local_8c = local_8c + *(int *)(param_1 + 0x2a);
          local_90 = local_90 + *(int *)(param_1 + 0x26);
          local_88 = local_88 + *(int *)(param_1 + 0x2e);
          FUN_1000a8b0();
          uVar11 = extraout_EDX_00;
          if (1 < DAT_10056930) {
            FUN_1000b0a0((float *)(&DAT_10056960 + (DAT_10056930 + -2) * 0x40));
            uVar11 = extraout_EDX_01;
          }
        }
        pbVar8 = (byte *)CONCAT31((int3)((uint)uVar11 >> 8),*(undefined1 *)(DAT_10058064 + 9));
      }
    }
    else {
      if (iVar5 == 0) {
        local_64 = *(int *)(param_1 + 0x1a);
        local_54 = *(int *)(param_1 + 0x1e);
        local_38 = *(int *)(param_1 + 0x22);
        local_50 = 0;
        local_3c = 0;
        local_40 = 0;
      }
      else {
        local_40 = *(int *)(iVar5 + 4);
        local_3c = *(int *)(iVar5 + 8);
        local_50 = *(int *)(iVar5 + 0xc);
        local_64 = *(int *)(iVar5 + 0x10) + local_40;
        local_54 = *(int *)(iVar5 + 0x14) + local_3c;
        local_38 = *(int *)(iVar5 + 0x18) + local_50;
      }
      local_78 = *(undefined4 *)(param_1 + 0x10);
      *(undefined4 *)(param_1 + 0x10) = 0;
      local_70 = local_40;
      local_6c = local_3c;
      local_68 = local_50;
      local_60 = local_3c;
      local_5c = local_50;
      local_58 = local_40;
      FUN_10001110(&local_70,&local_6c,&local_68,
                   CONCAT22((short)((uint)&local_94 >> 0x10),DAT_10056944),0,&local_94,&local_94,
                   &local_94);
      FUN_10001110(&local_64,&local_60,&local_5c,
                   CONCAT22((short)((uint)&local_94 >> 0x10),DAT_10056944),0,&local_94,&local_94,
                   &local_94);
      FUN_10001110(&local_58,&local_54,&local_50,
                   CONCAT22((short)((uint)&local_94 >> 0x10),DAT_10056944),0,&local_94,&local_94,
                   &local_94);
      FUN_10001110(&local_40,&local_3c,&local_38,
                   CONCAT22((short)((uint)&local_94 >> 0x10),DAT_10056944),0,&local_94,&local_94,
                   &local_94);
      local_4c = (local_64 + local_58) - local_70;
      local_84 = local_70;
      local_48 = (local_60 + local_54) - local_6c;
      local_44 = (local_5c + local_50) - local_68;
      local_30 = (local_60 + local_3c) - local_6c;
      local_34 = (local_64 + local_40) - local_70;
      local_2c = (local_5c + local_38) - local_68;
      local_80 = local_6c;
      local_28 = (local_58 + local_40) - local_70;
      local_24 = (local_54 + local_3c) - local_6c;
      local_7c = local_68;
      local_20 = (local_38 + local_50) - local_68;
      local_94 = 8;
      local_1c = (local_58 + local_34) - local_70;
      local_18 = (local_54 + local_30) - local_6c;
      *(int *)(param_1 + 0x10) = local_78;
      local_14 = (local_50 + local_2c) - local_68;
      piVar12 = &local_60;
      local_78 = 7;
      local_90 = local_70;
      local_8c = local_6c;
      local_88 = local_68;
      do {
        iVar5 = piVar12[-1];
        if (iVar5 < local_90) {
          local_90 = iVar5;
        }
        if (local_84 < iVar5) {
          local_84 = iVar5;
        }
        iVar5 = *piVar12;
        if (iVar5 < local_8c) {
          local_8c = iVar5;
        }
        if (local_80 < iVar5) {
          local_80 = iVar5;
        }
        iVar5 = piVar12[1];
        if (iVar5 < local_88) {
          local_88 = iVar5;
        }
        if (local_7c < iVar5) {
          local_7c = iVar5;
        }
        piVar12 = piVar12 + 3;
        local_78 = local_78 + -1;
      } while (local_78 != 0);
      local_84 = local_84 - local_90;
      local_80 = local_80 - local_8c;
      local_7c = local_7c - local_88;
      FUN_1000b3f0();
      FUN_1000a8b0();
      uVar11 = extraout_ECX;
      if (1 < DAT_10056930) {
        FUN_1000b0a0((float *)(&DAT_10056960 + (DAT_10056930 + -2) * 0x40));
        uVar11 = extraout_ECX_00;
      }
      pbVar8 = (byte *)CONCAT31((int3)((uint)uVar11 >> 8),*(undefined1 *)(DAT_10058064 + 9));
    }
    FUN_100205b0(param_2,&local_90,pbVar8);
    FUN_1000b420();
  }
LAB_10020fde:
  if (((DAT_100292b0 & 0x2000) != 0) && ((*(uint *)(param_1 + 0x3a) & 0x40000000) == 0)) {
    iVar5 = *(int *)(param_1 + 0x10);
    bVar2 = true;
    while( true ) {
      if ((iVar5 == 0) || (*(short *)(iVar5 + 6) == 0)) goto LAB_1002101f;
      if ((*(uint *)(iVar5 + 0x3a) & 0x40000000) == 0) break;
      iVar5 = *(int *)(iVar5 + 0x10);
    }
    bVar2 = false;
LAB_1002101f:
    if (bVar2) {
      if ((*(uint *)(param_1 + 0x3a) & 0x1000000) != 0) {
        local_10 = CONCAT31(local_10._1_3_,7);
      }
      local_4 = FUN_10001170(CONCAT22((short)((uint)iVar5 >> 0x10),DAT_10056944),0x14);
      if (local_4 == 0) {
        sVar4 = 1;
      }
      else {
        sVar4 = *(short *)(local_4 + 4);
      }
      if (0 < sVar4) {
        local_74 = (byte *)(local_4 + 0x16);
        local_8 = (int)sVar4;
        do {
          uVar7 = local_10;
          uVar3 = local_78._2_2_;
          local_78 = CONCAT22(local_78._2_2_,DAT_10056944);
          iVar5 = local_78;
          if (local_4 == 0) {
            local_64 = *(int *)(param_1 + 0x1a);
            local_54 = *(int *)(param_1 + 0x1e);
            local_50 = 0;
            local_3c = 0;
            local_40 = 0;
            local_38 = *(int *)(param_1 + 0x22);
          }
          else {
            local_70 = *(int *)(local_74 + -4);
            local_6c = *(int *)local_74;
            local_68 = *(int *)(local_74 + 4);
            if ((char)local_10 == '\0') {
              iVar6 = FUN_10001170(local_78,3);
              if ((((iVar6 == 0) && (iVar6 = FUN_10001170(iVar5,0x16), iVar6 != 0)) &&
                  (iVar9 = FUN_10001170(CONCAT22(extraout_var_00,*(undefined2 *)(iVar6 + 0x1a)),0),
                  iVar9 != 0)) &&
                 (iVar10 = FUN_10001170(CONCAT22((short)((uint)iVar9 >> 0x10),
                                                 *(undefined2 *)(iVar6 + 0x1a)),3), iVar10 != 0)) {
                iVar5 = CONCAT22(uVar3,*(undefined2 *)(iVar6 + 0x1a));
                local_70 = local_70 - *(int *)(iVar9 + 0x26);
                local_6c = local_6c - *(int *)(iVar9 + 0x2a);
                local_10 = local_10 & 0xffffff00;
                local_68 = local_68 - *(int *)(iVar9 + 0x2e);
                uVar7 = local_10;
                local_78 = iVar5;
              }
            }
            local_64 = *(int *)(local_74 + -0x10) + local_70;
            local_54 = *(int *)(local_74 + -0xc) + local_6c;
            local_38 = *(int *)(local_74 + -8) + local_68;
            local_50 = local_68;
            local_40 = local_70;
            local_3c = local_6c;
          }
          local_70 = local_40;
          local_6c = local_3c;
          local_68 = local_50;
          local_60 = local_3c;
          local_5c = local_50;
          local_58 = local_40;
          FUN_10001110(&local_70,&local_6c,&local_68,iVar5,uVar7,&local_94,&local_94,&local_94);
          FUN_10001110(&local_64,&local_60,&local_5c,iVar5,uVar7,&local_94,&local_94,&local_94);
          FUN_10001110(&local_58,&local_54,&local_50,iVar5,uVar7,&local_94,&local_94,&local_94);
          FUN_10001110(&local_40,&local_3c,&local_38,iVar5,uVar7,&local_94,&local_94,&local_94);
          local_4c = (local_64 + local_58) - local_70;
          local_48 = (local_54 + local_60) - local_6c;
          local_44 = (local_5c + local_50) - local_68;
          local_2c = (local_5c + local_38) - local_68;
          local_34 = (local_64 + local_40) - local_70;
          local_28 = (local_58 + local_40) - local_70;
          local_30 = (local_60 + local_3c) - local_6c;
          local_24 = (local_54 + local_3c) - local_6c;
          local_20 = (local_38 + local_50) - local_68;
          local_1c = (local_58 + local_34) - local_70;
          local_18 = (local_54 + local_30) - local_6c;
          local_80 = local_6c;
          local_14 = (local_50 + local_2c) - local_68;
          local_7c = local_68;
          piVar12 = &local_60;
          local_c = 7;
          local_94 = 8;
          local_90 = local_70;
          local_8c = local_6c;
          local_88 = local_68;
          local_84 = local_70;
          do {
            iVar5 = piVar12[-1];
            if (iVar5 < local_90) {
              local_90 = iVar5;
            }
            if (local_84 < iVar5) {
              local_84 = iVar5;
            }
            iVar5 = *piVar12;
            if (iVar5 < local_8c) {
              local_8c = iVar5;
            }
            if (local_80 < iVar5) {
              local_80 = iVar5;
            }
            iVar5 = piVar12[1];
            if (iVar5 < local_88) {
              local_88 = iVar5;
            }
            if (local_7c < iVar5) {
              local_7c = iVar5;
            }
            piVar12 = piVar12 + 3;
            local_c = local_c + -1;
          } while (local_c != 0);
          local_80 = local_80 - local_8c;
          local_84 = local_84 - local_90;
          local_7c = local_7c - local_88;
          FUN_1000b3f0();
          FUN_1000a8b0();
          FUN_1000b0a0((float *)&DAT_10056960);
          FUN_100205b0(param_2,&local_90,
                       (byte *)CONCAT31((int3)((uint)extraout_ECX_01 >> 8),
                                        *(undefined1 *)(DAT_10058064 + 8)));
          FUN_1000b420();
          local_74 = local_74 + 0x30;
          local_8 = local_8 + -1;
        } while (local_8 != 0);
        local_8 = 0;
      }
    }
  }
  if (((**(char **)(DAT_1005b75c + 0x424) == ' ') && ((DAT_100292b0 & 0x800000) != 0)) &&
     ((**(int **)(DAT_1005b75c + 0x83c) != 0 &&
      (*(short *)(param_1 + 6) == *(short *)(**(int **)(DAT_1005b75c + 0x83c) + 6))))) {
    local_84 = *(undefined4 *)(param_1 + 0x1a);
    local_88 = 0;
    local_8c = 0;
    local_90 = 0;
    local_80 = *(undefined4 *)(param_1 + 0x1e);
    local_7c = *(undefined4 *)(param_1 + 0x22);
    if ((**(byte **)(DAT_1005b75c + 0x844) & 1) != 0) {
      FUN_100205f0(param_2,&local_90);
      DAT_1002932c = 0;
      return;
    }
    pbVar8 = (byte *)CONCAT31((int3)((uint)*(byte **)(DAT_1005b75c + 0x844) >> 8),
                              *(undefined1 *)(DAT_10058064 + 0x1b));
  }
  else {
    if ((DAT_100292b0 & 0x1000000) == 0) {
      DAT_1002932c = 0;
      return;
    }
    if (((*(uint *)(param_1 + 0x3e) & 0x80000000) == 0) && (param_3 == 0)) {
      DAT_1002932c = 0;
      return;
    }
    local_84 = *(undefined4 *)(param_1 + 0x1a);
    local_7c = *(undefined4 *)(param_1 + 0x22);
    local_80 = *(undefined4 *)(param_1 + 0x1e);
    pbVar8 = (byte *)CONCAT31((int3)((uint)local_80 >> 8),*(undefined1 *)(DAT_10058064 + 0x1c));
  }
  local_88 = 0;
  local_8c = 0;
  local_90 = 0;
  FUN_100205b0(param_2,&local_90,pbVar8);
  DAT_1002932c = 0;
  return;
}

/* 10021550  ClipFace  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int ClipFace(void)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  bool bVar7;
  float fVar8;
  float fVar9;
  bool bVar10;
  int iVar11;
  uint uVar12;
  float *pfVar13;
  float *pfVar14;
  float *pfVar15;
  float *pfVar16;
  float *pfVar17;
  undefined1 unaff_retaddr;
  float in_stack_00000018;
  float in_stack_00000024;
  float in_stack_00000028;
  int iStack0000002c;
  int iStack00000034;
  float fStack0000003c;
  int in_stack_00001960;
  float *in_stack_00001964;
  int in_stack_00001968;
  
  FUN_100231e0(unaff_retaddr);
  iStack0000002c = 0;
  pfVar15 = &fStack0000003c;
  iStack00000034 = 0;
  if (0 < in_stack_00001960) {
    do {
      pfVar13 = in_stack_00001964 + iStack00000034 * 0xc;
      if (iStack00000034 == in_stack_00001960 + -1) {
        pfVar16 = in_stack_00001964;
      }
      else {
        pfVar16 = in_stack_00001964 + (iStack00000034 + 1) * 0xc;
      }
      fVar1 = pfVar13[4];
      fVar2 = pfVar13[3];
      fVar3 = pfVar16[3];
      fVar4 = pfVar16[5];
      fVar5 = pfVar13[5];
      fVar6 = pfVar16[4];
      bVar7 = false;
      bVar10 = false;
      if (DAT_10029320 == 0) {
        if (in_stack_00001968 == 0) {
          if ((fVar5 < fVar2) && (fVar4 < fVar3)) goto LAB_10022010;
          bVar7 = fVar2 <= fVar5;
          if ((fVar5 < fVar2) || (fVar4 < fVar3)) {
            fVar8 = ((fVar3 - fVar2) - fVar4) + fVar5;
            in_stack_00000024 = ((fVar4 - fVar5) * (fVar5 - fVar2)) / fVar8 + fVar5;
            in_stack_00000018 = ((fVar6 - fVar1) * (fVar5 - fVar2)) / fVar8 + fVar1;
            in_stack_00000028 = in_stack_00000024;
LAB_10021c5f:
            bVar10 = true;
          }
        }
        else if (in_stack_00001968 == 1) {
          if ((fVar2 < -fVar5) && (fVar3 < -fVar4)) goto LAB_10022010;
          bVar7 = -fVar5 <= fVar2;
          if ((!bVar7) || (fVar3 < -fVar4)) {
            fVar8 = ((fVar2 - fVar3) - fVar4) + fVar5;
            in_stack_00000024 = ((fVar4 - fVar5) * (fVar5 + fVar2)) / fVar8 + fVar5;
            in_stack_00000018 = ((fVar6 - fVar1) * (fVar5 + fVar2)) / fVar8 + fVar1;
            in_stack_00000028 = -in_stack_00000024;
            goto LAB_10021c5f;
          }
        }
        else if (in_stack_00001968 == 2) {
          if ((fVar5 < fVar1) && (fVar4 < fVar6)) goto LAB_10022010;
          bVar7 = fVar1 <= fVar5;
          if ((fVar5 < fVar1) || (fVar4 < fVar6)) {
            fVar8 = ((fVar6 - fVar1) - fVar4) + fVar5;
            in_stack_00000018 = ((fVar4 - fVar5) * (fVar5 - fVar1)) / fVar8 + fVar5;
            in_stack_00000028 = ((fVar3 - fVar2) * (fVar5 - fVar1)) / fVar8 + fVar2;
            in_stack_00000024 = in_stack_00000018;
            goto LAB_10021c5f;
          }
        }
        else if (in_stack_00001968 == 3) {
          if ((fVar1 < -fVar5) && (fVar6 < -fVar4)) goto LAB_10022010;
          bVar7 = -fVar5 <= fVar1;
          if ((!bVar7) || (fVar6 < -fVar4)) {
            fVar8 = ((fVar1 - fVar6) - fVar4) + fVar5;
            in_stack_00000024 = ((fVar4 - fVar5) * (fVar5 + fVar1)) / fVar8 + fVar5;
            in_stack_00000028 = ((fVar3 - fVar2) * (fVar5 + fVar1)) / fVar8 + fVar2;
            in_stack_00000018 = -in_stack_00000024;
            goto LAB_10021c5f;
          }
        }
LAB_10021c61:
        if (in_stack_00001968 == 4) {
          if ((fVar5 < DAT_10046450) && (fVar4 < DAT_10046450)) goto LAB_10022010;
          if ((fVar5 < DAT_10046450) || (bVar7 = true, fVar4 < DAT_10046450)) {
            fVar8 = ((fVar3 - fVar2) * (DAT_10046450 - fVar5)) / (fVar4 - fVar5);
            fVar3 = ((fVar6 - fVar1) * (DAT_10046450 - fVar5)) / (fVar4 - fVar5);
            in_stack_00000024 = DAT_10046450;
LAB_10021de6:
            in_stack_00000028 = fVar8 + fVar2;
            in_stack_00000018 = fVar3 + fVar1;
            bVar10 = true;
          }
        }
        else if (in_stack_00001968 == 5) {
          if ((DAT_100464b4 < fVar5) && (DAT_100464b4 < fVar4)) goto LAB_10022010;
          if ((DAT_100464b4 < fVar5) || (bVar7 = true, DAT_100464b4 < fVar4)) {
            fVar8 = ((fVar3 - fVar2) * (DAT_100464b4 - fVar5)) / (fVar4 - fVar5);
            fVar3 = ((fVar6 - fVar1) * (DAT_100464b4 - fVar5)) / (fVar4 - fVar5);
            in_stack_00000024 = DAT_100464b4;
            goto LAB_10021de6;
          }
        }
        pfVar14 = pfVar15;
        if (bVar7) {
          pfVar14 = pfVar15 + 0xc;
          iStack0000002c = iStack0000002c + 1;
          pfVar17 = pfVar13;
          for (iVar11 = 0xc; iVar11 != 0; iVar11 = iVar11 + -1) {
            *pfVar15 = *pfVar17;
            pfVar17 = pfVar17 + 1;
            pfVar15 = pfVar15 + 1;
          }
        }
        pfVar15 = pfVar14;
        if (bVar10) {
          pfVar14[4] = in_stack_00000018;
          pfVar14[3] = in_stack_00000028;
          pfVar14[5] = in_stack_00000024;
          *pfVar14 = in_stack_00000028 / _DAT_10046498;
          pfVar14[1] = in_stack_00000018 / _DAT_100464bc;
          pfVar14[2] = in_stack_00000024 / _DAT_1004c4e8;
          if (((DAT_100292b0 & 0x200) != 0) && (DAT_1004c4f4 != 0)) {
            fVar1 = pfVar16[6];
            fVar3 = pfVar13[7];
            fVar2 = pfVar13[6];
            pfVar14[6] = pfVar13[6];
            pfVar14[8] = pfVar13[8];
            pfVar14[7] = fVar3;
            if ((fVar1 != fVar2) && (pfVar16[3] != pfVar13[3])) {
              pfVar14[6] = ((pfVar16[6] - pfVar13[6]) * (in_stack_00000028 - pfVar13[3])) /
                           (pfVar16[3] - pfVar13[3]) + pfVar14[6];
            }
            if ((pfVar16[7] != pfVar13[7]) && (pfVar16[4] != pfVar13[4])) {
              pfVar14[7] = ((pfVar16[7] - pfVar13[7]) * (in_stack_00000018 - pfVar13[4])) /
                           (pfVar16[4] - pfVar13[4]) + pfVar14[7];
            }
            if ((pfVar16[8] != pfVar13[8]) && (pfVar16[5] != pfVar13[5])) {
              pfVar14[8] = ((pfVar16[8] - pfVar13[8]) * (in_stack_00000024 - pfVar13[5])) /
                           (pfVar16[5] - pfVar13[5]) + pfVar14[8];
            }
          }
          if (DAT_100443bc == 0) {
LAB_10022123:
            pfVar15 = pfVar14 + 0xc;
            iStack0000002c = iStack0000002c + 1;
          }
          else {
            fVar2 = *pfVar14 - *pfVar13;
            fVar3 = pfVar14[1] - pfVar13[1];
            fVar4 = pfVar14[2] - pfVar13[2];
            fVar5 = pfVar16[9] - pfVar13[9];
            fVar6 = pfVar16[10] - pfVar13[10];
            fVar1 = pfVar13[10];
            pfVar14[9] = pfVar13[9];
            pfVar14[10] = fVar1;
            if (((fVar2 == 0.0) || (ABS(fVar2) <= ABS(fVar3))) || (ABS(fVar2) <= ABS(fVar4))) {
              if ((fVar3 == 0.0) || (ABS(fVar3) <= ABS(fVar4))) {
                if (fVar4 == 0.0) goto LAB_10022123;
                fVar1 = pfVar16[2];
                fVar2 = pfVar13[2];
                pfVar15 = pfVar14 + 0xc;
                iStack0000002c = iStack0000002c + 1;
                pfVar14[9] = (fVar5 * fVar4) / (fVar1 - fVar2) + pfVar14[9];
                pfVar14[10] = (fVar6 * fVar4) / (fVar1 - fVar2) + pfVar14[10];
              }
              else {
                fVar1 = pfVar16[1];
                fVar2 = pfVar13[1];
                pfVar15 = pfVar14 + 0xc;
                iStack0000002c = iStack0000002c + 1;
                pfVar14[9] = (fVar5 * fVar3) / (fVar1 - fVar2) + pfVar14[9];
                pfVar14[10] = (fVar6 * fVar3) / (fVar1 - fVar2) + pfVar14[10];
              }
            }
            else {
              fVar1 = *pfVar16;
              fVar3 = *pfVar13;
              pfVar15 = pfVar14 + 0xc;
              iStack0000002c = iStack0000002c + 1;
              pfVar14[9] = (fVar5 * fVar2) / (fVar1 - fVar3) + pfVar14[9];
              pfVar14[10] = (fVar6 * fVar2) / (fVar1 - fVar3) + pfVar14[10];
            }
          }
        }
      }
      else {
        if (in_stack_00001968 != 0) {
          if (in_stack_00001968 == 1) {
            if ((fVar2 < -1.0) && (fVar3 < -1.0)) goto LAB_10022010;
            bVar7 = -1.0 <= fVar2;
            if ((!bVar7) || (fVar3 < -1.0)) {
              fVar8 = (-1.0 - fVar2) / (fVar3 - fVar2);
              in_stack_00000028 = -1.0;
              fVar9 = (fVar4 - fVar5) * fVar8;
              fVar8 = (fVar6 - fVar1) * fVar8;
              goto LAB_10021acf;
            }
          }
          else if (in_stack_00001968 == 2) {
            if ((1.0 < fVar1) && (1.0 < fVar6)) goto LAB_10022010;
            bVar7 = fVar1 <= 1.0;
            if ((1.0 < fVar1) || (1.0 < fVar6)) {
              fVar8 = (1.0 - fVar1) / (fVar6 - fVar1);
              in_stack_00000018 = 1.0;
              fVar9 = (fVar4 - fVar5) * fVar8;
              fVar8 = (fVar3 - fVar2) * fVar8;
LAB_10021c4f:
              in_stack_00000024 = fVar9 + fVar5;
              in_stack_00000028 = fVar8 + fVar2;
              goto LAB_10021c5f;
            }
          }
          else if (in_stack_00001968 == 3) {
            if ((fVar1 < -1.0) && (fVar6 < -1.0)) goto LAB_10022010;
            bVar7 = -1.0 <= fVar1;
            if ((!bVar7) || (fVar6 < -1.0)) {
              fVar8 = (-1.0 - fVar1) / (fVar6 - fVar1);
              in_stack_00000018 = -1.0;
              fVar9 = (fVar4 - fVar5) * fVar8;
              fVar8 = (fVar3 - fVar2) * fVar8;
              goto LAB_10021c4f;
            }
          }
          goto LAB_10021c61;
        }
        if ((fVar2 <= 1.0) || (fVar3 <= 1.0)) {
          bVar7 = fVar2 <= 1.0;
          if ((1.0 < fVar2) || (1.0 < fVar3)) {
            fVar8 = (1.0 - fVar2) / (fVar3 - fVar2);
            in_stack_00000028 = 1.0;
            fVar9 = (fVar4 - fVar5) * fVar8;
            fVar8 = (fVar6 - fVar1) * fVar8;
LAB_10021acf:
            in_stack_00000024 = fVar9 + fVar5;
            in_stack_00000018 = fVar8 + fVar1;
            goto LAB_10021c5f;
          }
          goto LAB_10021c61;
        }
      }
LAB_10022010:
      iStack00000034 = iStack00000034 + 1;
    } while (iStack00000034 < in_stack_00001960);
  }
  if ((in_stack_00001960 == 2) && (2 < iStack0000002c)) {
    iStack0000002c = 2;
  }
  if (0 < iStack0000002c) {
    pfVar15 = &fStack0000003c;
    for (uVar12 = (uint)(iStack0000002c * 0x30) >> 2; uVar12 != 0; uVar12 = uVar12 - 1) {
      *in_stack_00001964 = *pfVar15;
      pfVar15 = pfVar15 + 1;
      in_stack_00001964 = in_stack_00001964 + 1;
    }
  }
  return iStack0000002c;
}

/* 10022140  FUN_10022140  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10022140(int param_1)

{
  float fVar1;
  ushort uVar2;
  float10 fVar3;
  byte bVar4;
  undefined2 uVar5;
  short sVar6;
  uint uVar7;
  int iVar8;
  uint uVar9;
  ushort uVar10;
  short sVar11;
  byte *pbVar12;
  short sVar13;
  ushort *puVar14;
  int iVar15;
  short sVar16;
  float10 fVar17;
  longlong lVar18;
  ushort *local_48;
  float local_40;
  float local_3c;
  ushort *local_38;
  ushort *local_34;
  int local_30;
  short local_28;
  short sStack_26;
  short local_20;
  short sStack_1e;
  undefined4 local_18;
  char local_14 [20];
  
  iVar8 = DAT_1005b75c;
  if (**(char **)(DAT_1005b75c + 0x424) == '0') {
    if (DAT_10046454 != '\0') {
      return;
    }
    DAT_10046454 = '\x01';
  }
  sVar11 = 0;
  if (0 < param_1) {
    iVar15 = 0;
    do {
      if ((&DAT_1004c7a0)[iVar15] == '\0') {
        if (DAT_10029320 == 0) {
          if ((float)(&DAT_100464e8)[iVar15 * 3] <= 0.0) {
            uVar5 = *(undefined2 *)(*(int *)(iVar8 + 0x194) + 4);
          }
          else {
            lVar18 = ftol((((float10)(float)(&DAT_100464e0)[iVar15 * 3] * (float10)_DAT_100295a8) /
                           (float10)(float)(&DAT_100464e8)[iVar15 * 3] + (float10)_DAT_1004c788) -
                          (float10)-0.1);
            uVar5 = (undefined2)lVar18;
          }
          fVar1 = (float)(&DAT_100464e8)[iVar15 * 3];
          (&DAT_100443e0)[iVar15 * 2] = uVar5;
          if (fVar1 <= 0.0) {
            uVar5 = *(undefined2 *)(*(int *)(iVar8 + 0x194) + 6);
          }
          else {
            lVar18 = ftol(((float10)_DAT_1004cfa0 - (float10)-0.1) -
                          ((float10)(float)(&DAT_100464e4)[iVar15 * 3] * (float10)_DAT_100443dc) /
                          (float10)(float)(&DAT_100464e8)[iVar15 * 3]);
            uVar5 = (undefined2)lVar18;
          }
          *(undefined2 *)(&DAT_100443e2 + iVar15 * 4) = uVar5;
        }
        else {
          lVar18 = ftol(((float10)(float)(&DAT_100464e0)[iVar15 * 3] * (float10)_DAT_100295a8 +
                        (float10)_DAT_1004c788) - (float10)-0.1);
          fVar1 = (float)(&DAT_100464e4)[iVar15 * 3];
          fVar17 = (float10)_DAT_1004cfa0;
          fVar3 = (float10)_DAT_100443dc;
          (&DAT_100443e0)[iVar15 * 2] = (short)lVar18;
          lVar18 = ftol((fVar17 - (float10)-0.1) - (float10)fVar1 * fVar3);
          *(short *)(&DAT_100443e2 + iVar15 * 4) = (short)lVar18;
        }
      }
      sVar11 = sVar11 + 1;
      iVar15 = (int)sVar11;
    } while (iVar15 < param_1);
  }
  DAT_1004c78c = DAT_1004644c;
  *DAT_1004644c = 1;
  DAT_1004c78c[1] = 6;
  DAT_1004c78c[2] = 0;
  DAT_1004644c = (undefined2 *)((uint)(ushort)DAT_1004c78c[1] + (int)DAT_1004c78c);
  *DAT_1004644c = 0xffff;
  if (((DAT_100295a0 & 8) != 0) && (param_1 != 0)) {
    local_3c = 0.0;
    local_38 = &DAT_100287aa;
    local_48 = (ushort *)0x3;
    do {
      uVar9 = (uint)local_38[-1];
      if (((&DAT_1004c7a0)[uVar9] == '\0') &&
         (uVar7 = (uint)*local_38, (&DAT_1004c7a0)[uVar7] == '\0')) {
        local_28 = (&DAT_100443e0)[uVar9 * 2];
        sStack_26 = *(short *)(&DAT_100443e2 + uVar9 * 4);
        local_20 = (&DAT_100443e0)[uVar7 * 2];
        sStack_1e = *(short *)(&DAT_100443e2 + uVar7 * 4);
        if (local_3c == 0.0) {
          local_18 = CONCAT31(local_18._1_3_,DAT_10058064[4]);
        }
        else if (local_3c == 1.4013e-45) {
          local_18 = CONCAT31(local_18._1_3_,DAT_10058064[5]);
        }
        else if (local_3c == 2.8026e-45) {
          local_18 = CONCAT31(local_18._1_3_,DAT_10058064[6]);
        }
        FUN_10022e90(&local_28);
        sVar6 = local_28 - local_20;
        sVar16 = (short)((short)(sStack_26 - sStack_1e) + 0x10 >> 5);
        sVar11 = (short)(sVar6 + 4 >> 3);
        local_28 = local_20 + sVar16 + sVar11;
        sVar13 = (short)((short)(sStack_26 - sStack_1e) + 4 >> 3);
        sVar6 = (short)(sVar6 + 0x10 >> 5);
        sStack_26 = (sStack_1e + sVar13) - sVar6;
        iVar8 = *(int *)(DAT_1005b75c + 0x194);
        if (((((int)(uint)*(ushort *)(iVar8 + 8) <= (int)local_28) &&
             ((int)local_28 <= (int)(uint)*(ushort *)(iVar8 + 10))) &&
            ((int)(uint)*(ushort *)(iVar8 + 0xc) <= (int)sStack_26)) &&
           ((int)sStack_26 <= (int)(uint)*(ushort *)(iVar8 + 0xe))) {
          FUN_10022e90(&local_28);
        }
        local_28 = (sVar11 + local_20) - sVar16;
        sStack_26 = sVar6 + sStack_1e + sVar13;
        iVar8 = *(int *)(DAT_1005b75c + 0x194);
        if ((((int)(uint)*(ushort *)(iVar8 + 8) <= (int)local_28) &&
            ((int)local_28 <= (int)(uint)*(ushort *)(iVar8 + 10))) &&
           (((int)(uint)*(ushort *)(iVar8 + 0xc) <= (int)sStack_26 &&
            ((int)sStack_26 <= (int)(uint)*(ushort *)(iVar8 + 0xe))))) {
          FUN_10022e90(&local_28);
        }
      }
      local_3c = (float)((int)local_3c + 1);
      local_38 = local_38 + 2;
      local_48 = (ushort *)((int)local_48 + -1);
    } while (local_48 != (ushort *)0x0);
  }
  sVar11 = 0;
  local_40 = -3.4028235e+38;
  local_3c = 3.4028235e+38;
  if (0 < param_1) {
    iVar8 = 0;
    do {
      if (((&DAT_1004c7a0)[iVar8] == '\0') && (*(char *)(DAT_1004c780 + iVar8) != '\0')) {
        fVar1 = (float)(&DAT_100464e8)[iVar8 * 3];
        if (local_40 < fVar1) {
          local_40 = fVar1;
        }
        if (fVar1 < local_3c) {
          local_3c = fVar1;
        }
      }
      sVar11 = sVar11 + 1;
      iVar8 = (int)sVar11;
    } while (iVar8 < param_1);
  }
  if (local_40 == local_3c) {
    local_40 = local_40 - -1.0;
  }
  if (DAT_10056940 != 0) {
    local_48 = (ushort *)(DAT_10056940 + 8);
    sVar11 = *(short *)(DAT_10056940 + 6);
    if (sVar11 == 0) {
      sVar11 = 1;
    }
    for (uVar10 = (byte)~(byte)(DAT_100295a0 >> 1) & 8; iVar8 = (int)(short)uVar10, iVar8 < param_1;
        uVar10 = uVar10 + 1) {
      if (7 < (short)uVar10) {
        uVar2 = *local_48;
        local_48 = local_48 + 1;
        local_38 = (ushort *)(uint)uVar2;
      }
      if (((&DAT_1004c7a0)[iVar8] == '\0') && (*(char *)(DAT_1004c780 + iVar8) != '\0')) {
        sVar6 = *(short *)(&DAT_100443e2 + iVar8 * 4);
        sVar13 = (&DAT_100443e0)[iVar8 * 2];
        iVar15 = *(int *)(DAT_1005b75c + 0x194);
        if ((int)sVar13 <= (int)(uint)*(ushort *)(iVar15 + 8)) {
          sVar13 = *(ushort *)(iVar15 + 8) + 1;
        }
        if ((int)sVar6 <= (int)(uint)*(ushort *)(iVar15 + 0xc)) {
          sVar6 = *(ushort *)(iVar15 + 0xc) + 1;
        }
        if ((int)(uint)*(ushort *)(iVar15 + 10) <= (int)sVar13) {
          sVar13 = *(ushort *)(iVar15 + 10) - 1;
        }
        if ((int)(uint)*(ushort *)(iVar15 + 0xe) <= (int)sVar6) {
          sVar6 = *(ushort *)(iVar15 + 0xe) - 1;
        }
        local_18._1_3_ = (undefined3)((uint)local_18 >> 8);
        if ((short)uVar10 < 8) {
          local_38 = (ushort *)0x1;
          local_18 = CONCAT31(local_18._1_3_,DAT_10058064[2]);
        }
        else {
          if (((uint)local_38 & 0x8000) == 0) {
            local_34 = local_48;
          }
          else {
            local_34 = local_48 + ((int)*(short *)(DAT_10056948 + 8) >> 8) * 3 + -3;
          }
          if (((uint)local_38 & 3) == 1) {
            bVar4 = *DAT_10058064;
          }
          else if (((uint)local_38 & 3) == 2) {
            bVar4 = DAT_10058064[1];
          }
          else {
            bVar4 = DAT_10058064[2];
          }
          local_18 = CONCAT31(local_18._1_3_,bVar4);
          if ((DAT_100295a0 & 0x80) == 0) {
            lVar18 = ftol(((float10)(int)*(char *)(**(int **)(DAT_1005b75c + 0x298) + (uint)bVar4) *
                          ((float10)(float)(&DAT_100464e8)[iVar8 * 3] - (float10)local_3c)) /
                          ((float10)local_40 - (float10)local_3c));
            local_18 = CONCAT31(local_18._1_3_,(char)local_18 + (char)lVar18);
          }
        }
        if (*(short *)(DAT_100443b8 + iVar8 * 2) == -1) {
          if (((DAT_100295a0 & 0x20) != 0) && (((byte)local_38 & 3) == 2)) {
            local_18 = CONCAT31(local_18._1_3_,DAT_10058064[0x1a]);
            local_28 = sVar13;
            sStack_26 = sVar6;
            if ((&DAT_1004c7a0)[(short)*local_34] == '\0') {
              local_20 = (&DAT_100443e0)[(short)*local_34 * 2];
              sStack_1e = *(short *)(&DAT_100443e2 + (short)*local_34 * 4);
              FUN_10022e90(&local_28);
            }
            if ((&DAT_1004c7a0)[(short)local_34[1]] == '\0') {
              local_20 = (&DAT_100443e0)[(short)local_34[1] * 2];
              sStack_1e = *(short *)(&DAT_100443e2 + (short)local_34[1] * 4);
              FUN_10022e90(&local_28);
            }
          }
          if (((7 < (short)uVar10) && ((DAT_100295a0 & 1) != 0)) ||
             (((short)uVar10 < 8 && ((DAT_100295a0 & 0x10) != 0)))) {
            sVar16 = 0;
            iVar8 = (short)((ushort)((int)DAT_100295a0 >> 7) & 0x1fe) * 0x11;
            if ('\0' < (char)(&DAT_100287d8)[iVar8]) {
              do {
                iVar15 = iVar8 + sVar16 * 4;
                local_28 = (char)(&DAT_100287d9)[iVar15] + sVar13;
                sStack_26 = (char)(&DAT_100287da)[iVar15] + sVar6;
                local_20 = (char)(&DAT_100287db)[iVar15] + sVar13;
                sStack_1e = (char)(&DAT_100287dc)[iVar15] + sVar6;
                FUN_10022e90(&local_28);
                sVar16 = sVar16 + 1;
              } while (sVar16 < (char)(&DAT_100287d8)[iVar8]);
            }
          }
        }
        else {
          if (((DAT_100295a0 & 2) != 0) && (((byte)local_38 & 3) == 2)) {
            local_18 = CONCAT31(local_18._1_3_,DAT_10058064[0x1a]);
            local_28 = sVar13;
            sStack_26 = sVar6;
            if ((&DAT_1004c7a0)[(short)*local_34] == '\0') {
              local_20 = (&DAT_100443e0)[(short)*local_34 * 2];
              sStack_1e = *(short *)(&DAT_100443e2 + (short)*local_34 * 4);
              FUN_10022e90(&local_28);
            }
            if ((&DAT_1004c7a0)[(short)local_34[1]] == '\0') {
              local_20 = (&DAT_100443e0)[(short)local_34[1] * 2];
              sStack_1e = *(short *)(&DAT_100443e2 + (short)local_34[1] * 4);
              FUN_10022e90(&local_28);
            }
          }
          sVar16 = 0;
          local_18 = CONCAT31(local_18._1_3_,DAT_10058064[0x15]);
          iVar8 = (short)(((ushort)((int)DAT_100295a0 >> 7) & 0x1fe) + 1) * 0x11;
          if ('\0' < (char)(&DAT_100287d8)[iVar8]) {
            do {
              iVar15 = iVar8 + sVar16 * 4;
              local_28 = (char)(&DAT_100287d9)[iVar15] + sVar13;
              sStack_26 = (char)(&DAT_100287da)[iVar15] + sVar6;
              local_20 = (char)(&DAT_100287db)[iVar15] + sVar13;
              sStack_1e = (char)(&DAT_100287dc)[iVar15] + sVar6;
              FUN_10022e90(&local_28);
              sVar16 = sVar16 + 1;
            } while (sVar16 < (char)(&DAT_100287d8)[iVar8]);
          }
        }
      }
      if (7 < (short)uVar10) {
        if (((uint)local_38 & 0x8000) == 0) {
          local_48 = local_48 + 3;
        }
        else {
          local_48 = local_48 + sVar11 * 3;
        }
      }
    }
  }
  DAT_1004c78c[1] = (short)DAT_1004644c - (short)DAT_1004c78c;
  if (DAT_1004c78c[2] == 0) {
    DAT_1004644c = DAT_1004c78c;
  }
  if ((DAT_100295a0 & 4) != 0) {
    for (uVar10 = (byte)~(byte)(DAT_100295a0 >> 1) & 8; iVar8 = (int)(short)uVar10, iVar8 < param_1;
        uVar10 = uVar10 + 1) {
      if (((&DAT_1004c7a0)[iVar8] == '\0') && (*(char *)(DAT_1004c780 + iVar8) != '\0')) {
        sVar11 = (&DAT_100443e0)[iVar8 * 2];
        sVar13 = *(short *)(&DAT_100443e2 + iVar8 * 4);
        sprintf(local_14,*(char **)(*(int *)(DAT_1005b75c + 0x4fc) + 0x994),iVar8);
        FUN_10022fa0(sVar11 + -2,sVar13 + -2,DAT_10058064[0x18],0,2,5,10,2,local_14);
      }
    }
  }
  if (((DAT_100295a0 & 8) != 0) && (param_1 != 0)) {
    if (DAT_1004c7a0 == '\0') {
      uVar9 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 6);
      sVar11 = _DAT_100443e2 + -2;
      if ((int)uVar9 <= (int)_DAT_100443e2) {
        sVar11 = _DAT_100443e2 + 2;
      }
      uVar7 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 4);
      sVar6 = (short)_DAT_100443e0;
      sVar13 = sVar6 + -2;
      if ((int)uVar7 <= (int)sVar6) {
        sVar13 = sVar6 + 2;
      }
      FUN_10022fa0(sVar13,sVar11,DAT_10058064[0x19],0,2,5,
                   (((int)uVar7 <= (int)sVar6) - 1 & 2) +
                   (((int)uVar9 <= (int)_DAT_100443e2) - 1 & 8),2,
                   *(char **)(*(int *)(DAT_1005b75c + 0x4fc) + 0x984));
    }
    if (DAT_1004c7a1 == '\0') {
      uVar9 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 6);
      sVar11 = _DAT_100443e6 + -2;
      if ((int)uVar9 <= (int)_DAT_100443e6) {
        sVar11 = _DAT_100443e6 + 2;
      }
      uVar7 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 4);
      sVar6 = (short)_DAT_100443e4;
      sVar13 = sVar6 + -2;
      if ((int)uVar7 <= (int)sVar6) {
        sVar13 = sVar6 + 2;
      }
      FUN_10022fa0(sVar13,sVar11,DAT_10058064[0x19],0,2,5,
                   (((int)uVar7 <= (int)sVar6) - 1 & 2) +
                   (((int)uVar9 <= (int)_DAT_100443e6) - 1 & 8),2,
                   *(char **)(*(int *)(DAT_1005b75c + 0x4fc) + 0x990));
    }
    if (DAT_1004c7a2 == '\0') {
      uVar9 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 6);
      sVar11 = DAT_100443e8._2_2_ + -2;
      if ((int)uVar9 <= (int)DAT_100443e8._2_2_) {
        sVar11 = DAT_100443e8._2_2_ + 2;
      }
      uVar7 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 4);
      sVar6 = (short)DAT_100443e8;
      sVar13 = sVar6 + -2;
      if ((int)uVar7 <= (int)sVar6) {
        sVar13 = sVar6 + 2;
      }
      FUN_10022fa0(sVar13,sVar11,DAT_10058064[0x19],0,2,5,
                   (((int)uVar7 <= (int)sVar6) - 1 & 2) +
                   (((int)uVar9 <= (int)DAT_100443e8._2_2_) - 1 & 8),2,
                   *(char **)(*(int *)(DAT_1005b75c + 0x4fc) + 0x98c));
    }
    if (DAT_1004c7a4 == '\0') {
      uVar9 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 6);
      sVar11 = DAT_100443f0._2_2_ + -2;
      if ((int)uVar9 <= (int)DAT_100443f0._2_2_) {
        sVar11 = DAT_100443f0._2_2_ + 2;
      }
      uVar7 = (uint)*(ushort *)(*(int *)(DAT_1005b75c + 0x194) + 4);
      sVar6 = (short)DAT_100443f0;
      sVar13 = sVar6 + -2;
      if ((int)uVar7 <= (int)sVar6) {
        sVar13 = sVar6 + 2;
      }
      FUN_10022fa0(sVar13,sVar11,DAT_10058064[0x19],0,2,5,
                   (((int)uVar7 <= (int)sVar6) - 1 & 2) +
                   (((int)uVar9 <= (int)DAT_100443f0._2_2_) - 1 & 8),2,
                   *(char **)(*(int *)(DAT_1005b75c + 0x4fc) + 0x988));
    }
  }
  if (((DAT_100295a0 & 0x40) != 0) && (DAT_10052fc0 != (short *)0x0)) {
    pbVar12 = (byte *)(DAT_10052fc0 + 1);
    sVar11 = 0;
    if (0 < *DAT_10052fc0) {
      do {
        sVar13 = 0;
        sVar6 = 0;
        uVar10 = 0;
        if (*pbVar12 != 0) {
          puVar14 = (ushort *)(pbVar12 + 4);
          param_1._0_1_ = pbVar12[1] & 0x10;
          local_30 = (int)(short)(ushort)*pbVar12;
          uVar10 = 0;
          do {
            if ((byte)param_1 == 0) {
              uVar2 = *puVar14;
              if ((uVar2 & 0x8000) == 0) {
                sVar16 = *(short *)(DAT_100463e8 + (uVar2 & 0x7fff) * 4);
              }
              else {
                sVar16 = *(short *)(DAT_100463e8 + 2 + (uVar2 & 0x7fff) * 4);
              }
              iVar8 = (int)sVar16;
              if ((&DAT_1004c7a0)[iVar8] == '\0') {
                sVar13 = sVar13 + (&DAT_100443e0)[iVar8 * 2];
                sVar6 = sVar6 + *(short *)(&DAT_100443e2 + iVar8 * 4);
                uVar10 = uVar10 + 1;
              }
            }
            puVar14 = puVar14 + 1;
            local_30 = local_30 + -1;
          } while (local_30 != 0);
        }
        if (uVar10 == *pbVar12) {
          sprintf(local_14,*(char **)(*(int *)(DAT_1005b75c + 0x4fc) + 0x994),
                  (uint)*(ushort *)(pbVar12 + 2));
          FUN_10022fa0(sVar13 / (short)uVar10,sVar6 / (short)uVar10,DAT_10058064[0x17],0,2,5,5,2,
                       local_14);
        }
        pbVar12 = pbVar12 + (uint)*pbVar12 * 2 + 4;
        sVar11 = sVar11 + 1;
      } while (sVar11 < *DAT_10052fc0);
    }
  }
  *DAT_1004644c = 0xffff;
  return;
}

/* 10022e90  FUN_10022e90  (analyzer) */
void __cdecl FUN_10022e90(undefined2 *param_1)

{
  undefined2 *puVar1;
  
  if (DAT_1004644c <=
      (undefined2 *)(**(int **)(DAT_1005b75c + 0x2e0) + -5000 + **(int **)(DAT_1005b75c + 0x2d4))) {
    if (0xf000 < (int)DAT_1004644c - (int)DAT_1004c78c) {
      DAT_1004c78c[1] = (short)DAT_1004644c - (short)DAT_1004c78c;
      DAT_1004c78c = DAT_1004644c;
      *DAT_1004644c = 1;
      DAT_1004c78c[1] = 6;
      DAT_1004c78c[2] = 0;
      DAT_1004644c = (undefined2 *)((uint)(ushort)DAT_1004c78c[1] + (int)DAT_1004c78c);
      *DAT_1004644c = 0xffff;
    }
    *DAT_1004644c = 0;
    *(undefined1 *)((int)DAT_1004644c + 3) = *(undefined1 *)(param_1 + 8);
    DAT_1004644c[2] = 2;
    *(undefined1 *)(DAT_1004644c + 1) = 4;
    DAT_1004644c[3] = *param_1;
    DAT_1004644c[4] = param_1[1];
    *(undefined4 *)(DAT_1004644c + 6) = *(undefined4 *)(param_1 + 2);
    *(undefined1 *)(DAT_1004644c + 5) = *(undefined1 *)((int)param_1 + 0x11);
    puVar1 = (undefined2 *)((int)(DAT_1004644c + 3) + (int)DAT_10058060);
    *puVar1 = param_1[4];
    puVar1[1] = param_1[5];
    *(undefined4 *)(puVar1 + 3) = *(undefined4 *)(param_1 + 6);
    *(undefined1 *)(puVar1 + 2) = *(undefined1 *)((int)param_1 + 0x11);
    DAT_1004644c = (undefined2 *)((int)puVar1 + (int)DAT_10058060);
    DAT_1004c78c[2] = DAT_1004c78c[2] + 1;
  }
  return;
}

/* 10022fa0  FUN_10022fa0  (analyzer) */
void __cdecl
FUN_10022fa0(undefined2 param_1,undefined2 param_2,undefined1 param_3,undefined1 param_4,
            undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined1 param_8,
            char *param_9)

{
  char cVar1;
  ushort uVar2;
  int iVar3;
  uint uVar4;
  char *pcVar5;
  
  if (DAT_1004644c <=
      (undefined2 *)(**(int **)(DAT_1005b75c + 0x2e0) + -5000 + **(int **)(DAT_1005b75c + 0x2d4))) {
    iVar3 = -1;
    pcVar5 = param_9;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      cVar1 = *pcVar5;
      pcVar5 = pcVar5 + 1;
    } while (cVar1 != '\0');
    uVar2 = ~(ushort)iVar3;
    DAT_1004644c[1] = uVar2 + 0x15;
    DAT_1004644c[2] = param_1;
    DAT_1004644c[3] = param_2;
    DAT_1004644c[4] = param_7;
    DAT_1004644c[5] = param_5;
    DAT_1004644c[6] = param_6;
    *(undefined1 *)((int)DAT_1004644c + 0xf) = param_3;
    *(undefined1 *)(DAT_1004644c + 7) = param_4;
    *(undefined1 *)(DAT_1004644c + 10) = param_8;
    *DAT_1004644c = 2;
    *(char **)(DAT_1004644c + 8) = (char *)((int)DAT_1004644c + 0x15);
    pcVar5 = (char *)((int)DAT_1004644c + 0x15);
    for (uVar4 = (uint)(int)(short)uVar2 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
      *(undefined4 *)pcVar5 = *(undefined4 *)param_9;
      param_9 = param_9 + 4;
      pcVar5 = pcVar5 + 4;
    }
    for (uVar4 = (int)(short)uVar2 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
      *pcVar5 = *param_9;
      param_9 = param_9 + 1;
      pcVar5 = pcVar5 + 1;
    }
    DAT_1004644c = (undefined2 *)((int)DAT_1004644c + (uint)(ushort)DAT_1004644c[1]);
  }
  return;
}

/* 10023060  FUN_10023060  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10023060(undefined4 param_1,int param_2)

{
  undefined4 *_Memory;
  undefined4 *puVar1;
  
  if (param_2 == 0) {
    if (DAT_100295a4 < 1) {
      return 0;
    }
    DAT_100295a4 = DAT_100295a4 + -1;
  }
  _DAT_1005c028 = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 == 1) {
    DAT_1005c030 = malloc(0x80);
    if (DAT_1005c030 == (undefined4 *)0x0) {
      return 0;
    }
    *DAT_1005c030 = 0;
    DAT_1005c02c = DAT_1005c030;
    initterm(&DAT_10025000,&DAT_10025004);
    DAT_100295a4 = DAT_100295a4 + 1;
    return 1;
  }
  if ((param_2 == 0) && (DAT_1005c030 != (undefined4 *)0x0)) {
    puVar1 = DAT_1005c02c + -1;
    _Memory = DAT_1005c030;
    if (DAT_1005c030 <= puVar1) {
      do {
        if ((code *)*puVar1 != (code *)0x0) {
          (*(code *)*puVar1)();
          _Memory = DAT_1005c030;
        }
        puVar1 = puVar1 + -1;
      } while (_Memory <= puVar1);
    }
    free(_Memory);
    DAT_1005c030 = (undefined4 *)0x0;
  }
  return 1;
}

/* 10023130  entry  (analyzer) */
int entry(HMODULE param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  
  iVar1 = 1;
  if ((param_2 == 0) && (DAT_100295a4 == 0)) {
    return 0;
  }
  if ((param_2 == 1) || (param_2 == 2)) {
    if (DAT_1005c034 != (code *)0x0) {
      iVar1 = (*DAT_1005c034)(param_1,param_2,param_3);
    }
    if (iVar1 != 0) {
      iVar1 = FUN_10023060(param_1,param_2);
      if (iVar1 != 0) goto LAB_1002318e;
    }
    return 0;
  }
LAB_1002318e:
  iVar1 = FUN_10023290(param_1,param_2);
  if ((param_2 == 1) && (iVar1 == 0)) {
    FUN_10023060(param_1,0);
  }
  if ((param_2 == 0) || (param_2 == 3)) {
    iVar2 = FUN_10023060(param_1,param_2);
    if (iVar2 == 0) {
      iVar1 = 0;
    }
    if ((iVar1 != 0) && (DAT_1005c034 != (code *)0x0)) {
      iVar1 = (*DAT_1005c034)(param_1,param_2,param_3);
    }
  }
  return iVar1;
}

/* 100231e0  FUN_100231e0  (analyzer) */
/* WARNING: Unable to track spacebase fully for stack */

void __cdecl FUN_100231e0(undefined1 param_1)

{
  uint in_EAX;
  undefined1 *puVar1;
  undefined4 unaff_retaddr;
  
  puVar1 = &param_1;
  for (; 0xfff < in_EAX; in_EAX = in_EAX - 0x1000) {
    puVar1 = puVar1 + -0x1000;
  }
  *(undefined4 *)(puVar1 + (-4 - in_EAX)) = unaff_retaddr;
  return;
}

/* 10023210  ftol  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10023220  __allshl  (analyzer) */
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

/* 10023240  __allmul  (analyzer) */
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

/* 1002327a  _CIacos  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10023280  _CIpow  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10023286  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10023290  FUN_10023290  (analyzer) */
undefined4 FUN_10023290(HMODULE param_1,int param_2)

{
  if ((param_2 == 1) && (DAT_1005c034 == 0)) {
    DisableThreadLibraryCalls(param_1);
  }
  return 1;
}
