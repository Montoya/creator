/* legocad.dll | Construction, collisions, selection, undo and Play groups
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 10001000  _DllEntryPoint@12  (analyzer) */
undefined4 _DllEntryPoint_12(undefined4 param_1,int param_2)

{
  int iVar1;
  
                    /* 0x1000  2  _DllEntryPoint@12 */
  if ((param_2 == 1) || (param_2 == 2)) {
    iVar1 = FUN_10019d60(param_1,param_2);
    if (iVar1 == 0) {
      return 0;
    }
  }
  DAT_1001bbe0 = param_1;
  if ((param_2 == 0) || (param_2 == 3)) {
    iVar1 = FUN_10019d60(param_1,param_2);
    if (iVar1 == 0) {
      return 0;
    }
  }
  return 1;
}

/* 10001060  APIEntryPoint  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl APIEntryPoint(int param_1,undefined4 *param_2,short param_3)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  
                    /* 0x1060  1  APIEntryPoint */
  if (param_3 == 0) {
    DeviceCallbacks = param_1;
    ViewerCallbacks = param_2;
    if (*(undefined2 **)(param_1 + 0x200) == (undefined2 *)0x0) {
      _DAT_1003dac8 = 0;
    }
    else {
      _DAT_1003dac8 = **(undefined2 **)(param_1 + 0x200);
    }
    if (*(undefined2 **)(param_1 + 0x204) == (undefined2 *)0x0) {
      _DAT_1003d1f8 = 0;
    }
    else {
      _DAT_1003d1f8 = **(undefined2 **)(param_1 + 0x204);
    }
    puVar4 = &DAT_1003d200;
    for (iVar3 = 0x232; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar4 = *param_2;
      param_2 = param_2 + 1;
      puVar4 = puVar4 + 1;
    }
    uVar1 = FUN_10002980();
    _DAT_1001b010 = (short)uVar1;
    if (_DAT_1001b010 == 0) goto LAB_100010f6;
  }
  else {
    uVar2 = FUN_10003050();
    _DAT_1001b010 = (short)uVar2;
  }
  puVar4 = &DAT_1003d200;
  puVar5 = ViewerCallbacks;
  for (iVar3 = 0x232; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar5 = *puVar4;
    puVar4 = puVar4 + 1;
    puVar5 = puVar5 + 1;
  }
LAB_100010f6:
  return &DAT_1001b010;
}

/* 10001100  HeapAllocate  (inferred) */
void __cdecl HeapAllocate(undefined4 param_1)

{
  (**(code **)(DeviceCallbacks + 0x198))(param_1);
  return;
}

/* 10001120  HeapResize  (inferred) */
void __cdecl HeapResize(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DeviceCallbacks + 0x19c))(param_1,param_2);
  return;
}

/* 10001140  HeapRelease  (inferred) */
void __cdecl HeapRelease(undefined4 param_1)

{
  (**(code **)(DeviceCallbacks + 0x1a0))(param_1);
  return;
}

/* 10001160  FUN_10001160  (call target) */
void __cdecl FUN_10001160(undefined4 param_1)

{
  (**(code **)(ViewerCallbacks + 4))(param_1);
  return;
}

/* 10001180  ComposeWorldToLocal  (inferred) */
void __cdecl
ComposeWorldToLocal(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(ViewerCallbacks + 0x14))(param_1,param_2,param_3,param_4);
  return;
}

/* 100011b0  ComposeLocalToWorld  (inferred) */
void __cdecl
ComposeLocalToWorld(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(ViewerCallbacks + 0x18))(param_1,param_2,param_3,param_4);
  return;
}

/* 100011e0  TransformVector  (inferred) */
void __cdecl TransformVector(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(ViewerCallbacks + 0x20))(param_1,param_2,param_3);
  return;
}

/* 10001200  FUN_10001200  (call target) */
void __cdecl FUN_10001200(undefined4 param_1)

{
  (**(code **)(ViewerCallbacks + 0x28))(param_1);
  return;
}

/* 10001220  PushScl  (inferred) */
void __cdecl PushScl(int valueType,int value)

{
  (**(code **)(ViewerCallbacks + 0x58))(valueType,value);
  return;
}

/* 10001240  PopScl  (inferred) */
int __cdecl PopScl(int objectExpected)

{
  int iVar1;
  
  iVar1 = (**(code **)(ViewerCallbacks + 100))(objectExpected);
  return iVar1;
}

/* 10001260  AbsolutePosition  (inferred) */
void __cdecl
AbsolutePosition(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                undefined4 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  (**(code **)(ViewerCallbacks + 200))
            (param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8);
  return;
}

/* 100012a0  FUN_100012a0  (call target) */
void __cdecl
FUN_100012a0(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(ViewerCallbacks + 0xcc))(param_1,param_2,param_3,param_4);
  return;
}

/* 100012d0  FUN_100012d0  (call target) */
void __cdecl
FUN_100012d0(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  (**(code **)(ViewerCallbacks + 0xd0))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10001300  FUN_10001300  (call target) */
void __cdecl FUN_10001300(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(ViewerCallbacks + 0x698))(param_1,param_2,param_3);
  return;
}

/* 10001320  FUN_10001320  (call target) */
void __cdecl
FUN_10001320(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5,undefined4 param_6)

{
  (**(code **)(ViewerCallbacks + 0x10c))(param_1,param_2,param_3,param_4,param_5,param_6);
  return;
}

/* 10001350  FUN_10001350  (analyzer) */
void __cdecl FUN_10001350(undefined4 param_1)

{
  (**(code **)(ViewerCallbacks + 0x128))(param_1);
  return;
}

/* 10001370  GetObjectRecord  (inferred) */
void * __cdecl GetObjectRecord(short objectId,short property)

{
  void *pvVar1;
  undefined2 in_stack_00000006;
  undefined2 in_stack_0000000a;
  
  pvVar1 = (void *)(**(code **)(ViewerCallbacks + 300))(_objectId,_property);
  return pvVar1;
}

/* 10001390  FUN_10001390  (analyzer) */
void __cdecl FUN_10001390(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(ViewerCallbacks + 0x130))(param_1,param_2);
  return;
}

/* 100013b0  FUN_100013b0  (analyzer) */
void __cdecl FUN_100013b0(undefined4 param_1)

{
  (**(code **)(ViewerCallbacks + 0x134))(param_1);
  return;
}

/* 100013d0  FUN_100013d0  (call target) */
void __cdecl FUN_100013d0(undefined4 param_1)

{
  (**(code **)(ViewerCallbacks + 0x2c4))(param_1);
  return;
}

/* 100013f0  FUN_100013f0  (call target) */
void __cdecl FUN_100013f0(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(ViewerCallbacks + 0x590))(param_1,param_2);
  return;
}

/* 10001410  CreateObject  (inferred) */
void __cdecl CreateObject(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(ViewerCallbacks + 0x61c))(param_1,param_2,param_3);
  return;
}

/* 10001430  DeleteObject  (inferred) */
BOOL DeleteObject(HGDIOBJ ho)

{
  BOOL BVar1;
  
  BVar1 = (**(code **)(ViewerCallbacks + 0x620))(ho);
  return BVar1;
}

/* 10001450  FUN_10001450  (call target) */
void FUN_10001450(void)

{
  (**(code **)(ViewerCallbacks + 0x68c))();
  return;
}

/* 10001460  DelMulti  (registered) */
void DelMulti(void)

{
  undefined2 *puVar1;
  short sVar2;
  bool bVar3;
  int iVar4;
  short *psVar5;
  short *psVar6;
  void *pvVar7;
  short *psVar8;
  short *psVar9;
  int iVar10;
  short *psVar11;
  short sVar12;
  int iVar13;
  int iVar14;
  
  DAT_1001bbf0 = 1;
  iVar4 = PopScl(1);
  psVar5 = GetObjectRecord((short)iVar4,0);
  if (*(int *)(psVar5 + 4) != 0) {
    iVar13 = (int)psVar5 + *(int *)(psVar5 + 4);
    while( true ) {
      if (*(int *)(iVar13 + 8) != 0) {
        FUN_10001690(iVar13,(int)psVar5);
      }
      if (*(int *)(iVar13 + 0xc) == 0) break;
      iVar13 = iVar13 + *(int *)(iVar13 + 0xc);
    }
    iVar13 = *(int *)(psVar5 + 4);
    iVar14 = (int)psVar5 + iVar13;
    while( true ) {
      psVar6 = (short *)FUN_100013f0(CONCAT22((short)((uint)iVar13 >> 0x10),
                                              *(undefined2 *)(iVar14 + 6)),0);
      if (psVar6 != (short *)0x0) {
        sVar12 = 2;
        sVar2 = *psVar6;
        psVar8 = psVar6;
        while (sVar2 != -1) {
          sVar12 = sVar12 + psVar8[1];
          psVar8 = (short *)((int)psVar8 + (int)psVar8[1]);
          sVar2 = *psVar8;
        }
        pvVar7 = (void *)((int)psVar6 + (int)sVar12);
        memmove(psVar6,pvVar7,
                (**(int **)(ViewerCallbacks + 0x25c) + **(int **)(ViewerCallbacks + 0x1c8)) -
                (int)pvVar7);
        **(int **)(ViewerCallbacks + 0x25c) = **(int **)(ViewerCallbacks + 0x25c) - (int)sVar12;
      }
      iVar13 = *(int *)(iVar14 + 0xc);
      if (iVar13 == 0) break;
      iVar14 = iVar14 + iVar13;
    }
    do {
      bVar3 = false;
      iVar13 = *(int *)((short *)((int)psVar5 + *(int *)(psVar5 + 4)) + 6);
      psVar8 = (short *)((int)psVar5 + *(int *)(psVar5 + 4));
      psVar6 = psVar5;
      while (psVar11 = psVar8, iVar13 != 0) {
        psVar9 = (short *)(iVar13 + (int)psVar11);
        if (psVar9 < psVar11) {
          if (psVar6 == psVar5) {
            *(int *)(psVar6 + 4) = (int)psVar9 - (int)psVar6;
          }
          else {
            *(int *)(psVar6 + 6) = (int)psVar9 - (int)psVar6;
          }
          psVar8 = psVar11;
          if (*(int *)(psVar9 + 6) == 0) {
            psVar11[6] = 0;
            psVar11[7] = 0;
            bVar3 = true;
            *(int *)(psVar9 + 6) = (int)psVar11 - (int)psVar9;
            psVar11 = psVar9;
          }
          else {
            *(int *)(psVar11 + 6) = (int)psVar9 + (*(int *)(psVar9 + 6) - (int)psVar11);
            *(int *)(psVar9 + 6) = (int)psVar11 - (int)psVar9;
            bVar3 = true;
            psVar11 = psVar9;
          }
        }
        else {
          psVar8 = psVar9;
        }
        iVar13 = *(int *)(psVar8 + 6);
        psVar6 = psVar11;
      }
    } while (bVar3);
    iVar13 = *(int *)(psVar5 + 4);
    psVar6 = psVar5;
    do {
      psVar6 = (short *)((int)psVar6 + iVar13);
      sVar2 = *psVar6;
      psVar8 = psVar6;
      while (sVar2 != -1) {
        psVar8 = (short *)((int)psVar8 + (uint)(ushort)psVar8[1]);
        sVar2 = *psVar8;
      }
      psVar6[2] = ((short)psVar8 - (short)psVar6) + 2;
      iVar13 = *(int *)(psVar6 + 6);
    } while (iVar13 != 0);
    iVar13 = *(int *)((int)psVar5 + *(int *)(psVar5 + 4) + 0xc);
    iVar14 = (int)psVar5 + *(int *)(psVar5 + 4);
    while (iVar13 != 0) {
      iVar10 = iVar13 + iVar14;
      if (((iVar10 - iVar14) - (uint)*(ushort *)(iVar14 + 4) < 0x44) &&
         (iVar13 = ((uint)*(ushort *)(iVar10 + 4) + iVar10) - iVar14, iVar13 < 0x8000)) {
        puVar1 = (undefined2 *)(iVar14 + -2 + (uint)*(ushort *)(iVar14 + 4));
        if (*(int *)(iVar10 + 0xc) == 0) {
          *(undefined4 *)(iVar14 + 0xc) = 0;
        }
        else {
          *(int *)(iVar14 + 0xc) = (iVar10 - iVar14) + *(int *)(iVar10 + 0xc);
        }
        *(short *)(iVar14 + 4) = (short)iVar13;
        sVar2 = *(short *)(iVar10 + 2);
        *puVar1 = 1;
        puVar1[1] = (sVar2 + (short)iVar10) - (short)puVar1;
        iVar10 = iVar14;
      }
      iVar14 = iVar10;
      iVar13 = *(int *)(iVar10 + 0xc);
    }
    while( true ) {
      pvVar7 = GetObjectRecord((short)iVar4,0);
      iVar13 = *(int *)((int)pvVar7 + 8);
      if (iVar13 == 0) break;
      DeleteObject((HGDIOBJ)CONCAT22((short)((uint)iVar13 >> 0x10),
                                     *(undefined2 *)((int)pvVar7 + iVar13 + 6)));
      PopScl(0);
    }
  }
  DAT_1001bbf0 = 0;
  return;
}

/* 10001690  FUN_10001690  (call target) */
void __cdecl FUN_10001690(int param_1,int param_2)

{
  int iVar1;
  
  iVar1 = *(int *)(param_1 + 8);
  while (iVar1 != 0) {
    FUN_10001690(param_1 + iVar1,param_2);
    FUN_10018080((void *)(param_1 + iVar1),param_2);
    iVar1 = *(int *)(param_1 + 8);
  }
  return;
}

/* 100016d0  Explode  (registered) */
void Explode(void)

{
  int iVar1;
  void *pvVar2;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(0);
  pvVar2 = (void *)PopScl(1);
  if ((short)pvVar2 == 0) {
    UpdateFragment();
    DAT_1001bbf0 = 0;
    return;
  }
  if (iVar1 == -1) {
    DAT_1001b030 = (short)pvVar2;
    DAT_1001bbf0 = 0;
    return;
  }
  ApplyBlast(pvVar2,iVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10001740  PlayCadSound  (inferred) */
int __cdecl PlayCadSound(int sample,int pitch,int volume,int channel)

{
  int iVar1;
  
  PushScl(0,sample);
  PushScl(0,pitch);
  PushScl(0,volume);
  PushScl(0,channel);
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x5c0))();
  iVar1 = PopScl(0);
  return iVar1;
}

/* 100017a0  SetCadSoundLoop  (inferred) */
void __cdecl SetCadSoundLoop(int sound,int repeat)

{
  PushScl(0,sound);
  PushScl(0,repeat);
                    /* WARNING: Could not recover jumptable at 0x100017ca. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0xbc8))();
  return;
}

/* 100017d0  SetCadSoundVolume  (inferred) */
void __cdecl SetCadSoundVolume(int sound,int volume)

{
  PushScl(0,sound);
  PushScl(0,volume);
                    /* WARNING: Could not recover jumptable at 0x100017fa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x5c4))();
  return;
}

/* 10001800  SetCadSoundPitch  (inferred) */
void __cdecl SetCadSoundPitch(int sound,int pitch)

{
  PushScl(0,sound);
  PushScl(0,pitch);
                    /* WARNING: Could not recover jumptable at 0x1000182a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x5cc))();
  return;
}

/* 10001830  UpdateFragmentSound  (inferred) */
void UpdateFragmentSound(void)

{
  uint uVar1;
  int volume;
  
  if (FragmentCount == 0) {
    if (-1 < FragmentVoiceA) {
      SetCadSoundLoop(FragmentVoiceA,0);
      SetCadSoundVolume(FragmentVoiceA,0);
      FragmentVoiceA = -1;
    }
    if (-1 < FragmentVoiceB) {
      SetCadSoundLoop(FragmentVoiceB,0);
      SetCadSoundVolume(FragmentVoiceB,0);
      FragmentVoiceB = -1;
    }
    if (-1 < FragmentVoiceC) {
      SetCadSoundLoop(FragmentVoiceC,0);
      SetCadSoundVolume(FragmentVoiceC,0);
      FragmentVoiceC = -1;
      return;
    }
  }
  else {
    if (FragmentVoiceA < 0) {
      FragmentVoiceA = PlayCadSound(0x24,0x34,0x7f,8);
      SetCadSoundLoop(FragmentVoiceA,1);
    }
    if (FragmentVoiceB < 0) {
      FragmentVoiceB = PlayCadSound(0x24,0x34,0x7f,9);
      SetCadSoundLoop(FragmentVoiceB,1);
    }
    if (FragmentVoiceC < 0) {
      FragmentVoiceC = PlayCadSound(0x24,0x34,0x7f,0);
      SetCadSoundLoop(FragmentVoiceC,1);
    }
    volume = FragmentCount * 2;
    if (0x7f < volume) {
      volume = 0x7f;
    }
    SetCadSoundVolume(FragmentVoiceA,volume);
    SetCadSoundVolume(FragmentVoiceB,volume);
    SetCadSoundVolume(FragmentVoiceC,volume);
    uVar1 = rand();
    SetCadSoundPitch(FragmentVoiceA,(uVar1 & 0x1f) + 0x30);
    uVar1 = rand();
    SetCadSoundPitch(FragmentVoiceB,(uVar1 & 0x1f) + 0x30);
    uVar1 = rand();
    SetCadSoundPitch(FragmentVoiceC,(uVar1 & 0x1f) + 0x30);
  }
  return;
}

/* 100019e0  ApplyBlast  (inferred) */
void __cdecl ApplyBlast(void *param_1,int param_2)

{
  int *piVar1;
  short *psVar2;
  undefined2 *puVar3;
  void *pvVar4;
  void *pvVar5;
  short objectId;
  void *pvVar6;
  void *pvVar7;
  ushort *puVar8;
  int iVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  short sVar13;
  int unaff_EBX;
  short sVar14;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  longlong lVar15;
  ushort objectId_00;
  int local_5c;
  int local_58;
  undefined4 uStack_54;
  undefined4 uStack_50;
  undefined4 uStack_4c;
  undefined4 uStack_48;
  undefined4 uStack_44;
  undefined4 uStack_40;
  int iStack_3c;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  int local_24;
  short sStack_20;
  short sStack_1e;
  undefined4 uStack_1c;
  uint uStack_18;
  uint uStack_14;
  uint uStack_10;
  undefined4 uStack_c;
  undefined4 uStack_8;
  undefined4 uStack_4;
  
  pvVar7 = param_1;
  objectId_00 = (ushort)param_1;
  pvVar6 = GetObjectRecord(objectId_00,0);
  if ((pvVar6 != (void *)0x0) && (iVar9 = *(int *)(CadRecords + (short)objectId_00 * 4), iVar9 != 0)
     ) {
    SelectionCount = 0;
    local_38 = *(int *)(iVar9 + 0x28) / 2;
    local_34 = *(int *)(iVar9 + 0x2c) / 2;
    local_30 = *(int *)(iVar9 + 0x30) / 2;
    AbsolutePosition(&local_38,&local_34,&local_30,pvVar7,0,&local_5c,&local_5c,&local_5c);
    SelectBodies(objectId_00,0x803);
    iVar9 = param_2;
    if (0 < param_2) {
      local_5c = 0;
      puVar8 = DAT_1001bc5c;
      if (-1 < DAT_1001bc6c) {
        do {
          if (*puVar8 != 0) {
            local_2c = *(int *)(puVar8 + 0x14) / 2;
            local_28 = *(int *)(puVar8 + 0x16) / 2;
            local_24 = *(int *)(puVar8 + 0x18) / 2;
            AbsolutePosition(&local_2c,&local_28,&local_24,
                             CONCAT22((short)((uint)&local_58 >> 0x10),*puVar8),0,&local_58,
                             &local_58,&local_58);
            unaff_EBX = *(int *)(puVar8 + 0x16);
            uVar10 = local_2c - local_38 >> 0x1f;
            uVar11 = local_28 - local_34 >> 0x1f;
            uVar12 = local_24 - local_30 >> 0x1f;
            if ((int)(((local_2c - local_38 ^ uVar10) - uVar10) +
                      ((local_28 - local_34 ^ uVar11) - uVar11) +
                      ((local_24 - local_30 ^ uVar12) - uVar12) +
                     (*(int *)(puVar8 + 0x18) + unaff_EBX + *(int *)(puVar8 + 0x14)) / 2) <= iVar9)
            {
              SelectBodies(*puVar8,0x800);
            }
          }
          puVar8 = puVar8 + 0x4c;
          local_5c = local_5c + 1;
        } while ((short)local_5c <= DAT_1001bc6c);
      }
      local_34 = local_34 - iVar9;
    }
    local_5c = 0;
    if (0 < SelectionCount) {
      do {
        pvVar7 = GetObjectRecord(*(short *)(SelectionList + (short)local_5c * 4),0);
        pvVar6 = *(void **)((int)pvVar7 + 0x10);
        while ((pvVar5 = pvVar6, pvVar5 != (void *)0x0 && (*(short *)((int)pvVar5 + 6) != 0))) {
          pvVar7 = pvVar5;
          pvVar6 = *(void **)((int)pvVar5 + 0x10);
        }
        if (((byte)*(undefined4 *)((int)pvVar7 + 0x3a) & 0xc) == 0xc) {
          RemoveShadowCaster(*(short *)((int)pvVar7 + 6));
          SelectBodies(*(ushort *)(SelectionList + (short)local_5c * 4),0x805);
        }
        local_5c = local_5c + 1;
      } while ((short)local_5c < SelectionCount);
    }
    if (DAT_1001bbf0 == 0) {
      **(undefined2 **)(ViewerCallbacks + 0x360) = 0;
    }
    (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x308))();
    puVar8 = (ushort *)FUN_100013d0(0x41);
    local_5c = CONCAT22((short)((uint)puVar8 >> 0x10),*puVar8);
    SelectBodies(*puVar8,0x1000);
    local_5c = 0;
    if (0 < SelectionCount) {
      do {
        psVar2 = *(short **)(CadRecords + *(int *)(SelectionList + (short)local_5c * 4) * 4);
        if ((psVar2 != (short *)0x0) &&
           (pvVar7 = GetObjectRecord(*psVar2,0),
           ((byte)*(undefined4 *)((int)pvVar7 + 0x3a) & 0x68) == 0x40)) {
          local_58 = CONCAT22(local_58._2_2_,psVar2[1]);
          while( true ) {
            pvVar7 = GetObjectRecord((short)local_58,0);
            iVar9 = *(int *)((int)pvVar7 + 8);
            if (iVar9 == 0) break;
            pvVar6 = (void *)((int)pvVar7 + iVar9);
            if (*(short *)((int)pvVar7 + iVar9 + 6) == *psVar2) {
              if (*(int *)((int)pvVar6 + 0xc) == 0) break;
              pvVar6 = (void *)((int)pvVar6 + *(int *)((int)pvVar6 + 0xc));
            }
            iVar9 = *(int *)(CadRecords + (uint)*(ushort *)((int)pvVar6 + 6) * 4);
            if (iVar9 != 0) {
              *(undefined2 *)(iVar9 + 2) = 0;
            }
            pvVar7 = GetObjectRecord(0,0);
            AttachSectionLoad(pvVar6,(int)pvVar7);
          }
        }
        local_5c = local_5c + 1;
      } while ((short)local_5c < SelectionCount);
    }
    local_5c = 0;
    if (0 < SelectionCount) {
      pvVar7 = param_1;
      do {
        iVar9 = *(int *)(SelectionList + (short)local_5c * 4);
        if (iVar9 != -1) {
          puVar3 = *(undefined2 **)(CadRecords + iVar9 * 4);
          unaff_EBX = CONCAT22((short)((uint)unaff_EBX >> 0x10),*puVar3);
          sVar13 = puVar3[1];
          while (sVar13 != 0) {
            pvVar6 = GetObjectRecord(sVar13,0);
            if (((byte)*(undefined4 *)((int)pvVar6 + 0x3a) & 7) != 6) break;
            unaff_EBX = CONCAT22((short)((uint)unaff_EBX >> 0x10),puVar3[1]);
            puVar3 = *(undefined2 **)(CadRecords + (short)puVar3[1] * 4);
            sVar13 = puVar3[1];
          }
          sVar13 = (short)unaff_EBX;
          if (((int)sVar13 != *(int *)(SelectionList + (short)local_5c * 4)) &&
             (local_58 = 0, 0 < SelectionCount)) {
            do {
              iVar9 = *(int *)(SelectionList + (short)local_58 * 4);
              if ((iVar9 != -1) && ((short)local_58 != (short)local_5c)) {
                psVar2 = *(short **)(CadRecords + iVar9 * 4);
                sVar14 = *psVar2;
                objectId = psVar2[1];
                if (objectId != 0) {
                  do {
                    pvVar6 = GetObjectRecord(objectId,0);
                    if (((byte)*(undefined4 *)((int)pvVar6 + 0x3a) & 7) != 6) break;
                    sVar14 = psVar2[1];
                    psVar2 = *(short **)(CadRecords + sVar14 * 4);
                    objectId = psVar2[1];
                  } while (objectId != 0);
                }
                if (sVar14 == sVar13) {
                  *(undefined4 *)(SelectionList + (short)local_58 * 4) = 0xffffffff;
                }
              }
              local_58 = local_58 + 1;
            } while ((short)local_58 < SelectionCount);
          }
          pvVar6 = GetObjectRecord(sVar13,0);
          if ((*(int *)((int)pvVar6 + 0x1e) != 0) && ((*(uint *)((int)pvVar6 + 0x3a) & 0x4000) == 0)
             ) {
            local_58 = 0;
            if (0 < FragmentCount) {
              iVar9 = 0;
              do {
                if (*(short *)(iVar9 * 0x20 + FragmentList) == sVar13) break;
                local_58 = local_58 + 1;
                iVar9 = (int)(short)local_58;
              } while (iVar9 < FragmentCount);
            }
            if ((short)local_58 == FragmentCount) {
              pvVar6 = GetObjectRecord(sVar13,0);
              uVar10 = *(uint *)((int)pvVar6 + 0x3a);
              if (((uVar10 & 0x8020) == 0) && (((byte)uVar10 & 0xe) != 0xe)) {
                *(uint *)((int)pvVar6 + 0x3e) = *(uint *)((int)pvVar6 + 0x3e) | 0x20000000;
              }
              else {
                *(uint *)((int)pvVar6 + 0x3a) = uVar10 | 0x4000;
              }
              pvVar5 = *(void **)((int)pvVar6 + 0x10);
              while ((pvVar4 = pvVar5, pvVar4 != (void *)0x0 && (*(short *)((int)pvVar4 + 6) != 0)))
              {
                pvVar6 = pvVar4;
                pvVar5 = *(void **)((int)pvVar4 + 0x10);
              }
              if (((byte)*(undefined4 *)((int)pvVar6 + 0x3a) & 0xc) == 0xc) {
                RemoveShadowCaster(*(short *)((int)pvVar6 + 6));
              }
              sVar14 = -1;
              if (((0 < DAT_1001b030) &&
                  (pvVar6 = GetObjectRecord(DAT_1001b030,0), pvVar6 != (void *)0x0)) &&
                 (iVar9 = *(int *)((int)pvVar6 + 8), iVar9 != 0)) {
                sVar14 = *(short *)((int)pvVar6 + iVar9 + 6);
                pvVar7 = (void *)((int)pvVar6 + iVar9);
              }
              if (sVar14 < 1) {
                uStack_40 = 0;
                uStack_44 = 0;
                uStack_48 = 0;
                AbsolutePosition(&uStack_48,&uStack_44,&uStack_40,unaff_EBX,0,&param_2,&param_2,
                                 &param_2);
                pvVar7 = GetObjectRecord(sVar13,0);
                if ((*(byte *)((int)pvVar7 + 0x3a) & 2) == 0) {
                  pvVar6 = GetObjectRecord(0,0);
                  AttachSectionLoad(pvVar7,(int)pvVar6);
                }
                else {
                  pvVar6 = GetObjectRecord(0,0);
                  ReparentSelectionBody(pvVar7,(int)pvVar6);
                }
                GetObjectRecord(sVar13,0);
                pvVar7 = GetObjectRecord(sVar13,0);
                *(undefined4 *)((int)pvVar7 + 0x26) = uStack_48;
                *(undefined4 *)((int)pvVar7 + 0x2a) = uStack_44;
                *(undefined4 *)((int)pvVar7 + 0x2e) = uStack_40;
              }
              else {
                pvVar6 = GetObjectRecord(0,0);
                AttachSectionLoad(pvVar7,(int)pvVar6);
                *(undefined4 *)((int)pvVar7 + 0x2e) = 0;
                *(undefined4 *)((int)pvVar7 + 0x2a) = 0;
                *(undefined4 *)((int)pvVar7 + 0x26) = 0;
                *(undefined4 *)((int)pvVar7 + 0x3e) = 0;
                *(undefined4 *)((int)pvVar7 + 0x3a) = 0x800000;
                uStack_4c = 0;
                uStack_50 = 0;
                uStack_54 = 0;
                AbsolutePosition(&uStack_54,&uStack_50,&uStack_4c,unaff_EBX,0,&param_1,&param_1,
                                 &param_1);
                pvVar6 = GetObjectRecord(sVar13,0);
                ReparentSelectionBody(pvVar6,(int)pvVar7);
                pvVar7 = GetObjectRecord(sVar13,0);
                *(undefined4 *)((int)pvVar7 + 0x26) = uStack_54;
                *(undefined4 *)((int)pvVar7 + 0x2a) = uStack_50;
                *(undefined4 *)((int)pvVar7 + 0x2e) = uStack_4c;
                pvVar7 = GetObjectRecord(sVar14,0);
                WrapAssembly((int)pvVar7,1);
                pvVar6 = GetObjectRecord(sVar14,5);
                if (pvVar6 != (void *)0x0) {
                  iVar9 = rand();
                  *(ushort *)((int)pvVar6 + 4) = ((ushort)iVar9 & 0xfff) - 0x800;
                  iVar9 = rand();
                  *(ushort *)((int)pvVar6 + 6) = ((ushort)iVar9 & 0xfff) - 0x800;
                  iVar9 = rand();
                  *(ushort *)((int)pvVar6 + 8) = ((ushort)iVar9 & 0xfff) - 0x800;
                }
                pvVar6 = GetObjectRecord(sVar14,3);
                if (pvVar6 != (void *)0x0) {
                  *(undefined2 *)((int)pvVar6 + 8) = 0;
                  *(undefined2 *)((int)pvVar6 + 6) = 0;
                  *(undefined2 *)((int)pvVar6 + 4) = 0;
                  *(int *)((int)pvVar6 + 0x12) = *(int *)((int)pvVar7 + 0x1a) / 2;
                  *(int *)((int)pvVar6 + 0x16) = *(int *)((int)pvVar7 + 0x1e) / 2;
                  *(int *)((int)pvVar6 + 0x1a) = *(int *)((int)pvVar7 + 0x22) / 2;
                }
              }
              if (sVar14 < 1) {
                sStack_1e = sVar13;
              }
              else {
                sStack_1e = sVar14;
              }
              uStack_1c = 0xffffffff;
              uStack_c = *(undefined4 *)((int)pvVar7 + 0x26);
              uStack_8 = *(undefined4 *)((int)pvVar7 + 0x2a);
              uStack_4 = *(undefined4 *)((int)pvVar7 + 0x2e);
              uStack_18 = (*(int *)((int)pvVar7 + 0x1a) / 2 - local_38) +
                          *(int *)((int)pvVar7 + 0x26);
              uStack_14 = (*(int *)((int)pvVar7 + 0x1e) / 2 - local_34) +
                          *(int *)((int)pvVar7 + 0x2a);
              uStack_10 = (*(int *)((int)pvVar7 + 0x22) / 2 - local_30) +
                          *(int *)((int)pvVar7 + 0x2e);
              iStack_3c = ((uStack_18 ^ (int)uStack_18 >> 0x1f) - ((int)uStack_18 >> 0x1f)) +
                          ((uStack_14 ^ (int)uStack_14 >> 0x1f) - ((int)uStack_14 >> 0x1f)) +
                          ((uStack_10 ^ (int)uStack_10 >> 0x1f) - ((int)uStack_10 >> 0x1f));
              sStack_20 = sVar13;
              if (iStack_3c == 0) {
                uStack_14 = 0xa00;
              }
              else {
                lVar15 = ftol(((float10)(int)uStack_18 * (float10)4096.0) / (float10)iStack_3c);
                uStack_18 = (uint)lVar15;
                lVar15 = ftol(((float10)(int)uStack_14 * (float10)4096.0) / extraout_ST0);
                uStack_14 = (uint)lVar15;
                lVar15 = ftol(((float10)(int)uStack_10 * (float10)4096.0) / extraout_ST0_00);
                uStack_10 = (uint)lVar15;
              }
              uVar10 = rand();
              iVar9 = (uVar10 & 0x7f) + 0x80;
              uStack_18 = uStack_18 * iVar9;
              uStack_10 = uStack_10 * iVar9;
              uStack_14 = uStack_14 * iVar9 * 2;
              uVar10 = rand();
              uStack_18 = uStack_18 + ((uVar10 & 0x3fff) - 0x1fff) * 0x40;
              uVar10 = rand();
              uStack_14 = uStack_14 + ((uVar10 & 0x3fff) - 0x1fff) * 0x40;
              uVar10 = rand();
              uStack_10 = uStack_10 + ((uVar10 & 0x3fff) - 0x1fff) * 0x40;
              AppendFragment((int *)&sStack_20);
            }
          }
        }
        local_5c = local_5c + 1;
      } while ((short)local_5c < SelectionCount);
    }
    iVar9 = ReadFragmentTime();
    local_5c = 0;
    if (0 < FragmentCount) {
      do {
        piVar1 = (int *)((short)local_5c * 0x20 + 4 + FragmentList);
        if (*piVar1 == -1) {
          *piVar1 = iVar9;
        }
        local_5c = local_5c + 1;
      } while ((short)local_5c < FragmentCount);
    }
    PlayCadSound(0x23,0x40,0x7f,0);
    PlayCadSound(0x23,0x33,0x7f,9);
    PlayCadSound(0x23,0x35,0x7f,8);
  }
  return;
}

/* 10002310  AppendFragment  (inferred) */
void __cdecl AppendFragment(int *fragment)

{
  int iVar1;
  int *piVar2;
  
  if (FragmentCapacity <= FragmentCount) {
    FragmentCapacity = FragmentCapacity + 0x14;
    FragmentList = (int)realloc((void *)FragmentList,FragmentCapacity * 0x20);
    if ((void *)FragmentList == (void *)0x0) {
      FragmentCapacity = 0;
      FragmentCount = 0;
      return;
    }
  }
  piVar2 = (int *)(FragmentCount * 0x20 + FragmentList);
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
    *piVar2 = *fragment;
    fragment = fragment + 1;
    piVar2 = piVar2 + 1;
  }
  FragmentCount = FragmentCount + 1;
  return;
}

/* 10002380  ReadFragmentTime  (inferred) */
undefined4 ReadFragmentTime(void)

{
  undefined4 *puVar1;
  
  if (DAT_1001bbf0 == 0) {
    **(undefined2 **)(ViewerCallbacks + 0x360) = 0;
  }
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x274))();
  puVar1 = (undefined4 *)FUN_100013d0(0x43);
  return *puVar1;
}

/* 100023c0  UpdateFragment  (inferred) */
void UpdateFragment(void)

{
  short *psVar1;
  short sVar2;
  float fVar3;
  int iVar4;
  void *pvVar5;
  void *pvVar6;
  uint uVar7;
  int iVar8;
  undefined2 extraout_var;
  undefined2 extraout_var_00;
  undefined2 extraout_var_01;
  undefined2 uVar9;
  undefined4 *puVar10;
  undefined4 *puVar11;
  longlong lVar12;
  int local_10;
  int local_8;
  
  if (FragmentCount != 0) {
    iVar4 = ReadFragmentTime();
    local_8 = 0;
    if (0 < FragmentCount) {
      local_10 = 0;
      do {
        psVar1 = (short *)(FragmentList + local_10);
        pvVar5 = GetObjectRecord(*(short *)(FragmentList + 2 + local_10),0);
        if (pvVar5 == (void *)0x0) {
LAB_10002697:
          puVar10 = (undefined4 *)(FragmentList + 0x20 + local_10);
          puVar11 = (undefined4 *)(FragmentList + local_10);
          for (iVar8 = ((FragmentCount - local_8) - 1U & 0x7ffffff) << 3; iVar8 != 0;
              iVar8 = iVar8 + -1) {
            *puVar11 = *puVar10;
            puVar10 = puVar10 + 1;
            puVar11 = puVar11 + 1;
          }
          for (iVar8 = 0; iVar8 != 0; iVar8 = iVar8 + -1) {
            *(undefined1 *)puVar11 = *(undefined1 *)puVar10;
            puVar10 = (undefined4 *)((int)puVar10 + 1);
            puVar11 = (undefined4 *)((int)puVar11 + 1);
          }
          FragmentCount = FragmentCount + -1;
          local_8 = local_8 + -1;
          local_10 = local_10 + -0x20;
        }
        else {
          fVar3 = (float)(iVar4 - *(int *)(psVar1 + 2)) * 0.001;
          lVar12 = ftol((float10)*(int *)(psVar1 + 10) -
                        (float10)*(int *)(psVar1 + 4) * (float10)fVar3 * (float10)-0.0016666667);
          *(int *)((int)pvVar5 + 0x26) = (int)lVar12;
          lVar12 = ftol(((float10)(*(int *)(psVar1 + 6) / 600) - (float10)fVar3 * (float10)800.0) *
                        (float10)fVar3 + (float10)*(int *)(psVar1 + 0xc));
          *(int *)((int)pvVar5 + 0x2a) = (int)lVar12;
          lVar12 = ftol((float10)*(int *)(psVar1 + 0xe) -
                        (float10)*(int *)(psVar1 + 8) * (float10)fVar3 * (float10)-0.0016666667);
          *(int *)((int)pvVar5 + 0x2e) = (int)lVar12;
          if (*(int *)((int)pvVar5 + 0x2a) < 0) {
            if (*(int *)(psVar1 + 6) < 0x3a99) {
              if (*(int *)(psVar1 + 6) != 0) {
                *(undefined4 *)((int)pvVar5 + 0x2a) = 0;
                psVar1[8] = 0;
                psVar1[9] = 0;
                psVar1[6] = 0;
                psVar1[7] = 0;
                psVar1[4] = 0;
                psVar1[5] = 0;
                *(undefined4 *)(psVar1 + 10) = *(undefined4 *)((int)pvVar5 + 0x26);
                *(undefined4 *)(psVar1 + 0xc) = *(undefined4 *)((int)pvVar5 + 0x2a);
                *(undefined4 *)(psVar1 + 0xe) = *(undefined4 *)((int)pvVar5 + 0x2e);
                uVar7 = rand();
                *(uint *)(psVar1 + 2) = (iVar4 - (uVar7 & 0x7ff)) + -7000;
                pvVar6 = GetObjectRecord(psVar1[1],5);
                if (pvVar6 != (void *)0x0) {
                  *(undefined2 *)((int)pvVar6 + 8) = 0;
                  *(undefined2 *)((int)pvVar6 + 6) = 0;
                  *(undefined2 *)((int)pvVar6 + 4) = 0;
                }
              }
            }
            else {
              *(int *)((int)pvVar5 + 0x2a) = -*(int *)((int)pvVar5 + 0x2a);
              *(int *)(psVar1 + 6) = *(int *)(psVar1 + 6) / 2;
              *(undefined4 *)(psVar1 + 10) = *(undefined4 *)((int)pvVar5 + 0x26);
              *(undefined4 *)(psVar1 + 0xc) = *(undefined4 *)((int)pvVar5 + 0x2a);
              *(undefined4 *)(psVar1 + 0xe) = *(undefined4 *)((int)pvVar5 + 0x2e);
              *(int *)(psVar1 + 2) = iVar4;
              pvVar6 = GetObjectRecord(psVar1[1],5);
              if (pvVar6 != (void *)0x0) {
                sVar2 = *(short *)((int)pvVar6 + 4);
                *(short *)((int)pvVar6 + 4) = *(short *)((int)pvVar6 + 6) / 2;
                *(short *)((int)pvVar6 + 6) = *(short *)((int)pvVar6 + 8) / 2;
                *(short *)((int)pvVar6 + 8) = sVar2 / 2;
              }
            }
          }
          if (pvVar5 == (void *)0x0) goto LAB_10002697;
          if ((*(int *)((int)pvVar5 + 0x2a) < 0) || (10.0 <= fVar3)) {
            if (pvVar5 != (void *)0x0) {
              pvVar5 = GetObjectRecord(*psVar1,0);
              *(uint *)((int)pvVar5 + 0x3e) = *(uint *)((int)pvVar5 + 0x3e) | 0x80000000;
              if ((*(uint *)((int)pvVar5 + 0x3a) & 0x100) == 0x100) {
                FUN_1000b450(CONCAT22(extraout_var,*psVar1));
              }
              iVar8 = *(int *)(CadRecords + *psVar1 * 4);
              if (iVar8 != 0) {
                *(undefined4 *)((int)pvVar5 + 0x26) = *(undefined4 *)(iVar8 + 0x1c);
                *(undefined4 *)((int)pvVar5 + 0x2a) = *(undefined4 *)(iVar8 + 0x20);
                *(undefined4 *)((int)pvVar5 + 0x2e) = *(undefined4 *)(iVar8 + 0x24);
                pvVar6 = GetObjectRecord(*psVar1,0x15);
                if (pvVar6 != (void *)0x0) {
                  *(undefined4 *)((int)pvVar6 + 4) = *(undefined4 *)((int)pvVar5 + 0x26);
                  *(undefined4 *)((int)pvVar6 + 8) = *(undefined4 *)((int)pvVar5 + 0x2a);
                  *(undefined4 *)((int)pvVar6 + 0xc) = *(undefined4 *)((int)pvVar5 + 0x2e);
                }
                *(undefined2 *)(iVar8 + 2) = 0;
              }
              pvVar6 = GetObjectRecord(0,0);
              FUN_10018080(pvVar5,(int)pvVar6);
              if (psVar1[1] != *psVar1) {
                pvVar5 = GetObjectRecord(psVar1[1],0);
                uVar9 = extraout_var_00;
                if (0 < DAT_1001b030) {
                  pvVar6 = GetObjectRecord(DAT_1001b030,0);
                  uVar9 = extraout_var_01;
                  if (pvVar6 != (void *)0x0) {
                    FUN_10018080(pvVar5,(int)pvVar6);
                    goto LAB_10002697;
                  }
                }
                DeleteObject((HGDIOBJ)CONCAT22(uVar9,*(undefined2 *)((int)pvVar5 + 6)));
                PopScl(0);
              }
            }
            goto LAB_10002697;
          }
        }
        local_8 = local_8 + 1;
        local_10 = local_10 + 0x20;
      } while (local_8 < FragmentCount);
    }
    UpdateFragmentSound();
  }
  return;
}

/* 10002700  RestoreFragments  (inferred) */
void RestoreFragments(void)

{
  short *psVar1;
  int iVar2;
  void *pvVar3;
  void *pvVar4;
  undefined2 extraout_var;
  undefined2 extraout_var_00;
  undefined2 extraout_var_01;
  undefined2 uVar5;
  int local_8;
  int local_4;
  
  local_4 = 0;
  if (0 < FragmentCount) {
    local_8 = 0;
    do {
      psVar1 = (short *)(FragmentList + local_8);
      pvVar3 = GetObjectRecord(*(short *)(FragmentList + 2 + local_8),0);
      if (pvVar3 != (void *)0x0) {
        pvVar3 = GetObjectRecord(*psVar1,0);
        if ((*(uint *)((int)pvVar3 + 0x3a) & 0x100) == 0x100) {
          FUN_1000b450(CONCAT22(extraout_var,*psVar1));
        }
        iVar2 = *(int *)(CadRecords + *psVar1 * 4);
        if (iVar2 != 0) {
          *(undefined4 *)((int)pvVar3 + 0x26) = *(undefined4 *)(iVar2 + 0x1c);
          *(undefined4 *)((int)pvVar3 + 0x2a) = *(undefined4 *)(iVar2 + 0x20);
          *(undefined4 *)((int)pvVar3 + 0x2e) = *(undefined4 *)(iVar2 + 0x24);
          pvVar4 = GetObjectRecord(*psVar1,0x15);
          if (pvVar4 != (void *)0x0) {
            *(undefined4 *)((int)pvVar4 + 4) = *(undefined4 *)((int)pvVar3 + 0x26);
            *(undefined4 *)((int)pvVar4 + 8) = *(undefined4 *)((int)pvVar3 + 0x2a);
            *(undefined4 *)((int)pvVar4 + 0xc) = *(undefined4 *)((int)pvVar3 + 0x2e);
          }
          *(undefined2 *)(iVar2 + 2) = 0;
        }
        pvVar4 = GetObjectRecord(0,0);
        FUN_10018080(pvVar3,(int)pvVar4);
        if (psVar1[1] != *psVar1) {
          pvVar3 = GetObjectRecord(psVar1[1],0);
          uVar5 = extraout_var_00;
          if ((DAT_1001b030 < 1) ||
             (pvVar4 = GetObjectRecord(DAT_1001b030,0), uVar5 = extraout_var_01,
             pvVar4 == (void *)0x0)) {
            DeleteObject((HGDIOBJ)CONCAT22(uVar5,*(undefined2 *)((int)pvVar3 + 6)));
            PopScl(0);
          }
          else {
            FUN_10018080(pvVar3,(int)pvVar4);
          }
        }
      }
      local_4 = local_4 + 1;
      local_8 = local_8 + 0x20;
    } while (local_4 < FragmentCount);
  }
  FragmentCount = 0;
  UpdateFragmentSound();
  return;
}

/* 10002850  Joystick  (registered) */
void Joystick(void)

{
  int iVar1;
  undefined4 *puVar2;
  DWORD *pDVar3;
  DWORD *pDVar4;
  DWORD *pDVar5;
  MMRESULT MVar6;
  joyinfoex_tag local_34;
  
  iVar1 = PopScl(0);
  puVar2 = (undefined4 *)FUN_100013d0(0x43);
  pDVar3 = (DWORD *)FUN_100013d0(0x43);
  pDVar4 = (DWORD *)FUN_100013d0(0x43);
  pDVar5 = (DWORD *)FUN_100013d0(0x43);
  if ((iVar1 != 1) && (iVar1 != 2)) {
    FUN_10001300(s_Invalid_joystick_reference_1001b0b8,1,0);
    return;
  }
  local_34.dwFlags = 0xff;
  local_34.dwSize = 0x34;
  MVar6 = joyGetPosEx((uint)(iVar1 != 1),&local_34);
  if (MVar6 == 0) {
    if (pDVar5 != (DWORD *)0x0) {
      *pDVar5 = local_34.dwXpos;
    }
    if (pDVar4 != (DWORD *)0x0) {
      *pDVar4 = local_34.dwYpos;
    }
    if (pDVar3 != (DWORD *)0x0) {
      *pDVar3 = local_34.dwZpos;
    }
    if (puVar2 != (undefined4 *)0x0) {
      *puVar2 = 0;
      switch(local_34.dwButtonNumber) {
      case 1:
        *puVar2 = 0x3e9;
        return;
      case 2:
        *puVar2 = 0x3ea;
        return;
      case 4:
        *puVar2 = 0x3eb;
        return;
      case 8:
        *puVar2 = 0x3ec;
      }
    }
  }
  return;
}

/* 10002980  FUN_10002980  (analyzer) */
undefined4 FUN_10002980(void)

{
  uint uVar1;
  bool bVar2;
  undefined3 extraout_var;
  undefined3 extraout_var_00;
  undefined2 extraout_var_01;
  undefined4 uVar3;
  
  bVar2 = FUN_10003530();
  if (CONCAT31(extraout_var,bVar2) == 0) {
    FUN_10001300(s_Access_Denied_1001b65c,3,1);
    bVar2 = FUN_10003530();
    if (CONCAT31(extraout_var_00,bVar2) == 0) {
      FUN_10001350(0);
      return CONCAT22(extraout_var_01,0xffff);
    }
  }
  DAT_1001b0f4 = FUN_10001390(s_RColl_1001b0d8,RColl);
  DAT_1001b114 = FUN_10001390(s_Intersct_1001b0f8,Intersct);
  DAT_1001b134 = FUN_10001390(s_HiLite_1001b118,HiLite);
  DAT_1001b154 = FUN_10001390(s_StudInit_1001b138,StudInit);
  DAT_1001b174 = FUN_10001390(s_StudDisp_1001b158,StudDisp);
  DAT_1001b194 = FUN_10001390(s_AddBrick_1001b178,AddBrick);
  DAT_1001b1b4 = FUN_10001390(s_DelBrick_1001b198,DelBrick);
  DAT_1001b1d4 = FUN_10001390(s_RotBrick_1001b1b8,RotBrick);
  DAT_1001b1f4 = FUN_10001390(s_ColBrick_1001b1d8,ColBrick);
  DAT_1001b214 = FUN_10001390(s_Mouse3D_1001b1f8,Mouse3D);
  DAT_1001b234 = FUN_10001390(s_Select_1001b218,Select);
  DAT_1001b254 = FUN_10001390(&DAT_1001b238,Link);
  DAT_1001b274 = FUN_10001390(s_Unlink_1001b258,Unlink);
  DAT_1001b294 = FUN_10001390(s_MoveBy_1001b278,MoveBy);
  DAT_1001b2b4 = FUN_10001390(s_LegoInit_1001b298,LegoInit);
  DAT_1001b2d4 = FUN_10001390(s_Selected_1001b2b8,Selected);
  DAT_1001b2f4 = FUN_10001390(s_MouseB_1001b2d8,MouseB);
  DAT_1001b314 = FUN_10001390(s_Shadow_1001b2f8,Shadow);
  DAT_1001b334 = FUN_10001390(s_LegoMode_1001b318,LegoMode);
  DAT_1001b354 = FUN_10001390(s_BuildIns_1001b338,BuildIns);
  DAT_1001b374 = FUN_10001390(s_Joystick_1001b358,Joystick);
  DAT_1001b394 = FUN_10001390(s_IsLinked_1001b378,IsLinked);
  DAT_1001b3b4 = FUN_10001390(s_KbdShift_1001b398,KbdShift);
  DAT_1001b3d4 = FUN_10001390(s_MakePin_1001b3b8,MakePin);
  DAT_1001b3f4 = FUN_10001390(s_CueSound_1001b3d8,CueSound);
  DAT_1001b414 = FUN_10001390(s_TxSel_1001b3f8,TxSel);
  DAT_1001b434 = FUN_10001390(s_HingeRot_1001b418,HingeRot);
  DAT_1001b454 = FUN_10001390(s_SavePic_1001b438,SavePic);
  DAT_1001b474 = FUN_10001390(s_SetWSize_1001b458,SetWSize);
  DAT_1001b494 = FUN_10001390(s_LegoUndo_1001b478,LegoUndo);
  DAT_1001b4b4 = FUN_10001390(s_Explode_1001b498,Explode);
  DAT_1001b4d4 = FUN_10001390(s_SetArena_1001b4b8,SetArena);
  DAT_1001b4f4 = FUN_10001390(s_LoadWav_1001b4d8,LoadWav);
  DAT_1001b514 = FUN_10001390(s_LinkedTo_1001b4f8,LinkedTo);
  DAT_1001b534 = FUN_10001390(s_RoadSeg_1001b518,RoadSeg);
  DAT_1001b554 = FUN_10001390(&DAT_1001b538,Wrap);
  DAT_1001b574 = FUN_10001390(s_ShutUp_1001b558,ShutUp);
  DAT_1001b594 = FUN_10001390(s_ActHinge_1001b578,ActHinge);
  DAT_1001b5b4 = FUN_10001390(s_StrucDim_1001b598,StrucDim);
  DAT_1001b5d4 = FUN_10001390(s_TempPath_1001b5b8,TempPath);
  DAT_1001b5f4 = FUN_10001390(s_OnChkBrd_1001b5d8,OnChkBrd);
  DAT_1001b614 = FUN_10001390(s_CanUndo_1001b5f8,CanUndo);
  DAT_1001b634 = FUN_10001390(s_NewCol_1001b618,NewCol);
  uVar3 = FUN_10001390(s_DelMulti_1001b638,DelMulti);
  uVar1 = ViewerCallbacks;
  DAT_1001b654 = (short)uVar3;
  if (((((((((DAT_1001b0f4 < 0) || (DAT_1001b114 < 0)) || (DAT_1001b134 < 0)) ||
          ((DAT_1001b154 < 0 || (DAT_1001b174 < 0)))) ||
         ((DAT_1001b194 < 0 || ((DAT_1001b1b4 < 0 || (DAT_1001b1d4 < 0)))))) || (DAT_1001b1f4 < 0))
       || ((((DAT_1001b214 < 0 || (DAT_1001b234 < 0)) || (DAT_1001b254 < 0)) ||
           (((DAT_1001b274 < 0 || (DAT_1001b294 < 0)) ||
            ((DAT_1001b2b4 < 0 || ((DAT_1001b2d4 < 0 || (DAT_1001b2f4 < 0)))))))))) ||
      (((DAT_1001b314 < 0 || (((DAT_1001b334 < 0 || (DAT_1001b354 < 0)) || (DAT_1001b374 < 0)))) ||
       (((DAT_1001b394 < 0 || (DAT_1001b3b4 < 0)) ||
        (((DAT_1001b3d4 < 0 || ((DAT_1001b3f4 < 0 || (DAT_1001b414 < 0)))) || (DAT_1001b434 < 0)))))
       ))) || ((((((((DAT_1001b454 < 0 || (DAT_1001b474 < 0)) || (DAT_1001b494 < 0)) ||
                   ((DAT_1001b4b4 < 0 || (DAT_1001b4d4 < 0)))) || (DAT_1001b4f4 < 0)) ||
                 (((DAT_1001b514 < 0 || (DAT_1001b534 < 0)) ||
                  ((DAT_1001b554 < 0 ||
                   (((DAT_1001b574 < 0 || (DAT_1001b594 < 0)) || (DAT_1001b5b4 < 0)))))))) ||
                ((DAT_1001b5d4 < 0 || (DAT_1001b5f4 < 0)))) ||
               ((DAT_1001b614 < 0 || ((DAT_1001b634 < 0 || (DAT_1001b654 < 0)))))))) {
    return CONCAT22((short)((uint)uVar3 >> 0x10),0xffff);
  }
  *(code **)(ViewerCallbacks + 0x184) = DrawOverlays;
  *(code **)(ViewerCallbacks + 0x174) = UpdateStuds;
  *(code **)(ViewerCallbacks + 0x188) = EndOverlay;
  return uVar1 & 0xffff0000;
}

/* 10003050  FUN_10003050  (analyzer) */
uint FUN_10003050(void)

{
  undefined4 in_EAX;
  undefined2 extraout_var;
  undefined2 extraout_var_00;
  undefined2 extraout_var_01;
  undefined2 extraout_var_02;
  undefined2 extraout_var_03;
  undefined2 extraout_var_04;
  undefined2 extraout_var_05;
  undefined2 extraout_var_06;
  undefined2 extraout_var_07;
  undefined2 extraout_var_08;
  undefined2 extraout_var_09;
  undefined2 extraout_var_10;
  undefined2 extraout_var_11;
  undefined2 extraout_var_12;
  uint uVar1;
  undefined2 extraout_var_13;
  undefined2 extraout_var_14;
  undefined2 extraout_var_15;
  undefined2 extraout_var_16;
  undefined2 extraout_var_17;
  undefined2 extraout_var_18;
  undefined2 extraout_var_19;
  undefined2 extraout_var_20;
  undefined2 extraout_var_21;
  undefined2 extraout_var_22;
  undefined2 extraout_var_23;
  undefined2 extraout_var_24;
  undefined2 extraout_var_25;
  undefined2 extraout_var_26;
  undefined2 extraout_var_27;
  undefined2 extraout_var_28;
  undefined2 extraout_var_29;
  undefined2 extraout_var_30;
  undefined2 extraout_var_31;
  undefined2 extraout_var_32;
  undefined2 extraout_var_33;
  undefined2 extraout_var_34;
  undefined2 extraout_var_35;
  undefined2 extraout_var_36;
  undefined2 extraout_var_37;
  undefined2 extraout_var_38;
  undefined2 extraout_var_39;
  undefined2 extraout_var_40;
  undefined2 extraout_var_41;
  
  FUN_100013b0(CONCAT22((short)((uint)in_EAX >> 0x10),DAT_1001b194));
  FUN_100013b0(CONCAT22(extraout_var_13,DAT_1001b1b4));
  FUN_100013b0(CONCAT22(extraout_var_28,DAT_1001b1d4));
  FUN_100013b0(CONCAT22(extraout_var,DAT_1001b1f4));
  FUN_100013b0(CONCAT22(extraout_var_14,DAT_1001b154));
  FUN_100013b0(CONCAT22(extraout_var_29,DAT_1001b174));
  FUN_100013b0(CONCAT22(extraout_var_00,DAT_1001b0f4));
  FUN_100013b0(CONCAT22(extraout_var_15,DAT_1001b114));
  FUN_100013b0(CONCAT22(extraout_var_30,DAT_1001b134));
  FUN_100013b0(CONCAT22(extraout_var_01,DAT_1001b214));
  FUN_100013b0(CONCAT22(extraout_var_16,DAT_1001b234));
  FUN_100013b0(CONCAT22(extraout_var_31,DAT_1001b254));
  FUN_100013b0(CONCAT22(extraout_var_02,DAT_1001b274));
  FUN_100013b0(CONCAT22(extraout_var_17,DAT_1001b294));
  FUN_100013b0(CONCAT22(extraout_var_32,DAT_1001b2b4));
  FUN_100013b0(CONCAT22(extraout_var_03,DAT_1001b2d4));
  FUN_100013b0(CONCAT22(extraout_var_18,DAT_1001b2f4));
  FUN_100013b0(CONCAT22(extraout_var_33,DAT_1001b314));
  FUN_100013b0(CONCAT22(extraout_var_04,DAT_1001b334));
  FUN_100013b0(CONCAT22(extraout_var_19,DAT_1001b354));
  FUN_100013b0(CONCAT22(extraout_var_34,DAT_1001b374));
  FUN_100013b0(CONCAT22(extraout_var_05,DAT_1001b394));
  FUN_100013b0(CONCAT22(extraout_var_20,DAT_1001b3b4));
  FUN_100013b0(CONCAT22(extraout_var_35,DAT_1001b3d4));
  FUN_100013b0(CONCAT22(extraout_var_06,DAT_1001b3f4));
  FUN_100013b0(CONCAT22(extraout_var_21,DAT_1001b414));
  FUN_100013b0(CONCAT22(extraout_var_36,DAT_1001b434));
  FUN_100013b0(CONCAT22(extraout_var_07,DAT_1001b454));
  FUN_100013b0(CONCAT22(extraout_var_22,DAT_1001b474));
  FUN_100013b0(CONCAT22(extraout_var_37,DAT_1001b494));
  FUN_100013b0(CONCAT22(extraout_var_08,DAT_1001b4b4));
  FUN_100013b0(CONCAT22(extraout_var_23,DAT_1001b4d4));
  FUN_100013b0(CONCAT22(extraout_var_38,DAT_1001b4f4));
  FUN_100013b0(CONCAT22(extraout_var_09,DAT_1001b514));
  FUN_100013b0(CONCAT22(extraout_var_24,DAT_1001b534));
  FUN_100013b0(CONCAT22(extraout_var_39,DAT_1001b554));
  FUN_100013b0(CONCAT22(extraout_var_10,DAT_1001b574));
  FUN_100013b0(CONCAT22(extraout_var_25,DAT_1001b594));
  FUN_100013b0(CONCAT22(extraout_var_40,DAT_1001b5b4));
  FUN_100013b0(CONCAT22(extraout_var_11,DAT_1001b5d4));
  FUN_100013b0(CONCAT22(extraout_var_26,DAT_1001b5f4));
  FUN_100013b0(CONCAT22(extraout_var_41,DAT_1001b614));
  FUN_100013b0(CONCAT22(extraout_var_12,DAT_1001b634));
  FUN_100013b0(CONCAT22(extraout_var_27,DAT_1001b654));
  FUN_100176d0();
  FUN_10004570();
  uVar1 = FUN_100165d0();
  return uVar1 & 0xffff0000;
}

/* 10003320  FUN_10003320  (call target) */
void FUN_10003320(void)

{
  byte bVar1;
  bool bVar2;
  ushort uVar3;
  ushort uVar4;
  HWND hWnd;
  byte *pbVar5;
  int iVar6;
  byte *pbVar7;
  bool bVar8;
  byte local_14 [20];
  
  bVar2 = false;
  hWnd = GetFocus();
  if ((hWnd != (HWND)0x0) && (hWnd != (HWND)**(int **)(ViewerCallbacks + 0x7c0))) {
    GetWindowTextA(hWnd,(LPSTR)local_14,0x13);
    pbVar7 = &DAT_1001b66c;
    pbVar5 = local_14;
    do {
      bVar1 = *pbVar5;
      bVar8 = bVar1 < *pbVar7;
      if (bVar1 != *pbVar7) {
LAB_10003381:
        iVar6 = (1 - (uint)bVar8) - (uint)(bVar8 != 0);
        goto LAB_10003386;
      }
      if (bVar1 == 0) break;
      bVar1 = pbVar5[1];
      bVar8 = bVar1 < pbVar7[1];
      if (bVar1 != pbVar7[1]) goto LAB_10003381;
      pbVar5 = pbVar5 + 2;
      pbVar7 = pbVar7 + 2;
    } while (bVar1 != 0);
    iVar6 = 0;
LAB_10003386:
    if (iVar6 != 0) {
      uVar3 = GetAsyncKeyState(2);
      uVar4 = GetAsyncKeyState(1);
      if (-1 < (short)(uVar3 | uVar4)) {
        bVar2 = true;
      }
    }
  }
  if (bVar2) {
    if (DAT_1001b658 < 0) {
      iVar6 = ReadFragmentTime();
      DAT_1001b658 = iVar6 + 500;
      return;
    }
    iVar6 = ReadFragmentTime();
    if (DAT_1001b658 <= iVar6) {
      SetFocus((HWND)**(undefined4 **)(ViewerCallbacks + 0x7c0));
      return;
    }
  }
  else {
    DAT_1001b658 = -1;
  }
  return;
}

/* 10003410  DrawOverlays  (viewer hook) */
void DrawOverlays(void)

{
  SystemParametersInfoA(0x10,0,&DAT_1001bbf4,0);
  if (DAT_1001bbf4 != 0) {
    SystemParametersInfoA(0x11,0,(PVOID)0x0,2);
  }
  ProjectShadowFaces();
  DrawSelection();
  DrawFloorStudsAndShadows();
  return;
}

/* 10003450  EndOverlay  (viewer hook) */
void EndOverlay(void)

{
  if (DAT_1001bbf4 != 0) {
    SystemParametersInfoA(0x11,1,(PVOID)0x0,2);
  }
  if (*(char *)(*(int *)(ViewerCallbacks + 0x2a0) + 0xf) == '\0') {
    FUN_10003320();
  }
  FUN_100179a0();
  return;
}

/* 10003490  TempPath  (registered) */
void TempPath(void)

{
  char cVar1;
  CHAR CVar2;
  DWORD nBufferLength;
  LPSTR lpBuffer;
  DWORD DVar3;
  LPSTR lpBuffer_00;
  uint uVar4;
  
  nBufferLength = PopScl(0);
  lpBuffer = (LPSTR)FUN_100013d0(0x40);
  DVar3 = GetTempPathA(0,(LPSTR)0x0);
  if ((int)nBufferLength < (int)DVar3) {
    lpBuffer_00 = malloc(DVar3 + 5);
    GetTempPathA(DVar3 + 5,lpBuffer_00);
    if ((lpBuffer_00[1] == ':') && ((lpBuffer_00[2] == '\\' || (lpBuffer_00[2] == '/')))) {
      *(undefined2 *)lpBuffer = *(undefined2 *)lpBuffer_00;
      CVar2 = lpBuffer_00[2];
      lpBuffer[3] = '\0';
      lpBuffer[2] = CVar2;
    }
    else {
      *lpBuffer = '\0';
    }
    free(lpBuffer_00);
  }
  else {
    GetTempPathA(nBufferLength,lpBuffer);
  }
  uVar4 = 0xffffffff;
  do {
    if (uVar4 == 0) break;
    uVar4 = uVar4 - 1;
    cVar1 = *lpBuffer;
    lpBuffer = lpBuffer + 1;
  } while (cVar1 != '\0');
  PushScl(0,~uVar4 - 1);
  return;
}

/* 10003530  FUN_10003530  (analyzer) */
bool FUN_10003530(void)

{
  int iVar1;
  
  if (**(int **)(ViewerCallbacks + 0x7e0) == 0) {
    iVar1 = FUN_10003570(s_Configuration_1001b674,s_EditCode_1001b684,0);
    return iVar1 == 0xb1cab0b;
  }
  return true;
}

/* 10003570  FUN_10003570  (analyzer) */
undefined4 __cdecl FUN_10003570(undefined4 param_1,LPCSTR param_2,undefined4 param_3)

{
  LSTATUS LVar1;
  HKEY local_110;
  undefined4 local_10c;
  DWORD local_108;
  DWORD local_104;
  char local_100 [256];
  
  sprintf(local_100,s__s__s_1001b690,s_Software_VB_and_VBA_Program_Sett_1001b698,param_1);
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

/* 10003610  LegoInit  (registered) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void LegoInit(void)

{
  int iVar1;
  void *pvVar2;
  short *psVar3;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(1);
  DAT_1001bca0 = (undefined2)iVar1;
  iVar1 = PopScl(1);
  DAT_1001bc9c = (undefined2)iVar1;
  DAT_1001b6dc = PopScl(0);
  DAT_1001b6d4 = PopScl(0);
  DAT_1001b6d0 = PopScl(0);
  DAT_1001b6d8 = DAT_1001b6d0 * 2;
  DAT_1001b6e0 = (float)DAT_1001b6d8;
  PlayMode = 0;
  DAT_1003b998 = 0;
  DAT_1003b9b0 = 0;
  _DAT_1001bce8 = 0;
  _DAT_1001b6e4 = (float)DAT_1001b6dc;
  DAT_1001bce4 = 0;
  DAT_1001bc88 = 0;
  FUN_10004570();
  FUN_10004a00();
  iVar1 = 0;
  psVar3 = DAT_1001bc5c;
  if (-1 < DAT_1001bc6c) {
    do {
      pvVar2 = GetObjectRecord(*psVar3,0);
      if (pvVar2 != (void *)0x0) {
        *(uint *)((int)pvVar2 + 0x3e) = *(uint *)((int)pvVar2 + 0x3e) & 0x7fffffff;
      }
      iVar1 = iVar1 + 1;
      psVar3 = psVar3 + 0x4c;
    } while (iVar1 <= DAT_1001bc6c);
  }
  SelectionCount = 0;
  FUN_100193a0(2);
  PushScl(0,0);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003720  LegoMode  (registered) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void LegoMode(void)

{
  int iVar1;
  void *pvVar2;
  void *pvVar3;
  int iVar4;
  undefined4 *puVar5;
  short *psVar6;
  undefined4 *puVar7;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(0);
  if (PlayMode != iVar1) {
    if (PlayMode == 1) {
      RestoreFragments();
      FUN_1000b410(*(int **)(ViewerCallbacks + 0x1c8),**(int **)(ViewerCallbacks + 0x1c8) + 0x100);
      FUN_100094b0(**(int **)(ViewerCallbacks + 0x1c8) + 0x100);
      FUN_1000b040();
      FUN_1000a380();
      FUN_1000bc30();
      iVar4 = 0;
      psVar6 = DAT_1001bc5c;
      if (-1 < DAT_1001bc6c) {
        do {
          pvVar2 = GetObjectRecord(*psVar6,0);
          if (pvVar2 != (void *)0x0) {
            if (((*(uint *)((int)pvVar2 + 0x3e) & 0x20000000) != 0) &&
               (pvVar3 = GetObjectRecord(*psVar6,6), pvVar3 != (void *)0x0)) {
              FUN_10001160(pvVar3);
            }
            *(uint *)((int)pvVar2 + 0x3e) = *(uint *)((int)pvVar2 + 0x3e) & 0x5fffffff;
          }
          iVar4 = iVar4 + 1;
          psVar6 = psVar6 + 0x4c;
        } while (iVar4 <= DAT_1001bc6c);
      }
      DAT_1001bce4 = 0xffff;
      _DAT_1001bce8 = 0;
      FUN_10011420(0);
      if (DAT_1001bca4 == (undefined4 *)0x0) {
        SelectionCount = 0;
      }
      else {
        SelectionCount = DAT_1001bca8;
        puVar5 = DAT_1001bca4;
        puVar7 = SelectionList;
        for (iVar4 = DAT_1001bca8; iVar4 != 0; iVar4 = iVar4 + -1) {
          *puVar7 = *puVar5;
          puVar5 = puVar5 + 1;
          puVar7 = puVar7 + 1;
        }
        free(DAT_1001bca4);
        DAT_1001bca4 = (undefined4 *)0x0;
      }
    }
    else if (PlayMode == 3) {
      DAT_1001bc88 = 0;
      if (DAT_1001bc84 != (uint *)0x0) {
        free(DAT_1001bc84);
        DAT_1001bc84 = (uint *)0x0;
      }
      iVar4 = 0;
      psVar6 = DAT_1001bc5c;
      if (-1 < DAT_1001bc6c) {
        do {
          pvVar2 = GetObjectRecord(*psVar6,0);
          if ((pvVar2 != (void *)0x0) &&
             (*(uint *)((int)pvVar2 + 0x3e) = *(uint *)((int)pvVar2 + 0x3e) & 0x7fffffff,
             (*(uint *)(psVar6 + 0x42) & 0x4000000) != 0)) {
            RestoreStudTextures((int)pvVar2,(int)psVar6,1);
          }
          psVar6 = psVar6 + 0x4c;
          iVar4 = iVar4 + 1;
        } while (iVar4 <= DAT_1001bc6c);
      }
    }
    if (iVar1 == 1) {
      DAT_1001bca8 = 0;
      if ((0 < SelectionCount) &&
         (DAT_1001bca4 = malloc(SelectionCount * 4), DAT_1001bca4 != (undefined4 *)0x0)) {
        puVar5 = SelectionList;
        puVar7 = DAT_1001bca4;
        for (iVar4 = SelectionCount; iVar4 != 0; iVar4 = iVar4 + -1) {
          *puVar7 = *puVar5;
          puVar5 = puVar5 + 1;
          puVar7 = puVar7 + 1;
        }
        DAT_1001bca8 = SelectionCount;
      }
      AttachChassisLoads();
      FUN_10009d70();
      ActivateHingeGroup();
      _DAT_1001bce8 = 2;
      PreparePlayShadows();
    }
    else if (((iVar1 == 3) && (DAT_1001bc88 = 0, 0 < SelectionCount)) &&
            (DAT_1001bc84 = malloc(SelectionCount << 2), DAT_1001bc84 != (uint *)0x0)) {
      FUN_1000bca0(0x60000000);
      DAT_1001bc88 = OrderConstructionSteps(DAT_1001bc88,DAT_1001bc84,SelectionCount);
      FUN_1000bce0(0x70000000);
      iVar4 = 0;
      psVar6 = DAT_1001bc5c;
      if (-1 < DAT_1001bc6c) {
        do {
          pvVar2 = GetObjectRecord(*psVar6,0);
          if (((pvVar2 != (void *)0x0) && (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 7) == 2)) &&
             (*(uint *)((int)pvVar2 + 0x3e) = *(uint *)((int)pvVar2 + 0x3e) | 0x80000000,
             (*(uint *)(psVar6 + 0x42) & 0x4000000) != 0)) {
            RestoreStudTextures((int)pvVar2,(int)psVar6,0);
          }
          iVar4 = iVar4 + 1;
          psVar6 = psVar6 + 0x4c;
        } while (iVar4 <= DAT_1001bc6c);
      }
      iVar4 = 0;
      if (0 < DAT_1001bc88) {
        do {
          psVar6 = *(short **)(CadRecords + (DAT_1001bc84[iVar4] & 0x7fff) * 4);
          if ((psVar6 != (short *)0x0) &&
             (pvVar2 = GetObjectRecord(*psVar6,0), pvVar2 != (void *)0x0)) {
            *(uint *)((int)pvVar2 + 0x3e) = *(uint *)((int)pvVar2 + 0x3e) & 0x7fffffff;
          }
          iVar4 = iVar4 + 1;
        } while (iVar4 < DAT_1001bc88);
      }
    }
    PlayMode = iVar1;
  }
  DAT_1001bbf0 = 0;
  return;
}

/* 10003a80  AddBrick  (registered) */
void AddBrick(void)

{
  uint uVar1;
  uint uVar2;
  int value;
  undefined2 local_10 [8];
  
  DAT_1001bbf0 = 1;
  uVar1 = PopScl(0);
  uVar2 = PopScl(1);
  local_10[0] = (undefined2)uVar2;
  FUN_10019510(4,0xe,(undefined4 *)local_10);
  value = FUN_10004a60(uVar2,uVar1);
  PushScl(0,value);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003af0  DelBrick  (registered) */
void DelBrick(void)

{
  uint uVar1;
  int value;
  void *pvVar2;
  void *pvVar3;
  short local_10;
  undefined4 local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  DAT_1001bbf0 = 1;
  uVar1 = PopScl(1);
  value = FUN_10004b70(uVar1);
  PushScl(0,value);
  pvVar2 = GetObjectRecord((short)uVar1,0);
  if (pvVar2 != (void *)0x0) {
    pvVar3 = GetObjectRecord(DAT_1001bca0,0);
    if (pvVar3 != (void *)0x0) {
      FUN_10018080(pvVar2,(int)pvVar3);
      local_e = *(undefined4 *)((int)pvVar2 + 0x26);
      local_a = *(undefined4 *)((int)pvVar2 + 0x2a);
      local_6 = *(undefined4 *)((int)pvVar2 + 0x2e);
      *(undefined4 *)((int)pvVar2 + 0x2e) = 0;
      *(undefined4 *)((int)pvVar2 + 0x2a) = 0;
      *(undefined4 *)((int)pvVar2 + 0x26) = 0;
    }
  }
  local_10 = (short)uVar1;
  FUN_10019510(5,0xe,(undefined4 *)&local_10);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003b90  RotBrick  (registered) */
void RotBrick(void)

{
  uint uVar1;
  int iVar2;
  
  DAT_1001bbf0 = 1;
  uVar1 = PopScl(0);
  if (-1 < (int)uVar1) {
    uVar1 = uVar1 & 3;
  }
  iVar2 = PopScl(1);
  iVar2 = FUN_10004ca0((ushort)iVar2,uVar1);
  PushScl(0,iVar2);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003be0  ColBrick  (registered) */
void ColBrick(void)

{
  uint uVar1;
  uint uVar2;
  
  DAT_1001bbf0 = 1;
  uVar1 = PopScl(0);
  uVar2 = PopScl(1);
  uVar1 = FUN_100053b0(uVar2,uVar1);
  PushScl(0,uVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003c30  Select  (registered) */
void Select(void)

{
  uint uVar1;
  int iVar2;
  
  DAT_1001bbf0 = 1;
  uVar1 = PopScl(0);
  FUN_10019510(3,0,(undefined4 *)0x0);
  FUN_10019510(-1,4,&SelectionCount);
  FUN_10019510(-1,SelectionCount * 4,SelectionList);
  iVar2 = PopScl(1);
  iVar2 = SelectBodies((ushort)iVar2,uVar1);
  PushScl(1,iVar2);
  FUN_10019510(-1,4,&SelectionCount);
  FUN_10019510(-1,SelectionCount * 4,SelectionList);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003ce0  Selected  (registered) */
void Selected(void)

{
  uint uVar1;
  int value;
  
  DAT_1001bbf0 = 1;
  uVar1 = PopScl(1);
  value = FUN_10008410(uVar1);
  PushScl(0,value);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003d20  Link  (registered) */
void Link(void)

{
  int iVar1;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(0);
  iVar1 = FUN_100084e0((byte)iVar1);
  PushScl(0,iVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003d60  Unlink  (registered) */
void Unlink(void)

{
  ushort uVar1;
  
  DAT_1001bbf0 = 1;
  uVar1 = GroupSelection(0);
  PushScl(1,(uint)uVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003d90  IsLinked  (registered) */
void IsLinked(void)

{
  int value;
  
  DAT_1001bbf0 = 1;
  value = FUN_100081e0();
  PushScl(0,value);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003dc0  KbdShift  (registered) */
void KbdShift(void)

{
  DAT_1001bbf0 = 1;
  PushScl(0,(int)*(char *)(**(int **)(ViewerCallbacks + 0x3c8) + 0x30));
  DAT_1001bbf0 = 0;
  return;
}

/* 10003e00  MakePin  (registered) */
void MakePin(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(0);
  iVar2 = PopScl(0);
  iVar3 = PopScl(0);
  iVar4 = PopScl(1);
  iVar5 = PopScl(1);
  FUN_1000b240((short)iVar5,iVar4,iVar3,iVar2,iVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003e70  MouseB  (registered) */
void MouseB(void)

{
  short *psVar1;
  int iVar2;
  ushort uVar3;
  HWND pHVar4;
  uint value;
  
  DAT_1001bbf0 = 1;
  pHVar4 = GetFocus();
  if (pHVar4 == (HWND)**(int **)(ViewerCallbacks + 0x7c0)) {
    uVar3 = *(ushort *)(**(int **)(ViewerCallbacks + 0x1a4) + 4);
    (**(code **)(*(int *)(*(int *)(ViewerCallbacks + 0x2b8) + 0x40 +
                         **(short **)(ViewerCallbacks + 0x5ac) * 4) + 0xc))(0);
    (**(code **)(*(int *)(*(int *)(ViewerCallbacks + 0x2b8) + 0x40 +
                         **(short **)(ViewerCallbacks + 0x5ac) * 4) + 0xc))(0);
    *(ushort *)(**(int **)(ViewerCallbacks + 0x1a4) + 4) =
         uVar3 | *(ushort *)(**(int **)(ViewerCallbacks + 0x1a4) + 4);
  }
  else {
    *(undefined2 *)(**(int **)(ViewerCallbacks + 0x1a4) + 4) = 0;
  }
  if ((**(byte **)(ViewerCallbacks + 0x608) & 0x10) == 0) {
    psVar1 = (short *)**(undefined4 **)(ViewerCallbacks + 0x1a4);
    value = (uint)psVar1[2];
    if (value == 0) {
      DAT_1001bcac = value;
    }
    else if (DAT_1001bcac == 0) {
      iVar2 = *(int *)(ViewerCallbacks + 0x194);
      if (((((int)*psVar1 < (int)(uint)*(ushort *)(iVar2 + 8)) ||
           ((int)(uint)*(ushort *)(iVar2 + 10) < (int)*psVar1)) ||
          ((int)psVar1[1] < (int)(uint)*(ushort *)(iVar2 + 0xc))) ||
         ((int)(uint)*(ushort *)(iVar2 + 0xe) < (int)psVar1[1])) {
        value = 0;
      }
      else {
        DAT_1001bcac = value;
      }
    }
  }
  else {
    value = 0;
    DAT_1001bcac = 0;
  }
  if ((value & 1) == 0) {
    uVar3 = GetAsyncKeyState(1);
    if ((uVar3 & 0x8000) != 0) {
      value = value | 4;
    }
  }
  if ((value & 2) == 0) {
    uVar3 = GetAsyncKeyState(2);
    if ((uVar3 & 0x8000) != 0) {
      value = value | 8;
    }
  }
  PushScl(0,value);
  DAT_1001bbf0 = 0;
  return;
}

/* 10003fc0  BuildIns  (registered) */
void BuildIns(void)

{
  short *psVar1;
  int iVar2;
  void *pvVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  
  iVar6 = 1;
  DAT_1001bbf0 = 1;
  iVar2 = PopScl(0);
  iVar7 = 0;
  if (iVar2 == -1) {
    iVar2 = DAT_1001bc88;
  }
  if ((((DAT_1001bc84 != 0) && (0 < DAT_1001bc88)) && (-1 < iVar2)) &&
     ((iVar2 <= DAT_1001bc88 && (iVar7 = 1, iVar5 = DAT_1001bc88, 0 < DAT_1001bc88)))) {
    do {
      psVar1 = *(short **)
                (CadRecords + (*(uint *)(DAT_1001bc84 + (iVar5 - iVar6) * 4) & 0x7fff) * 4);
      if (psVar1 != (short *)0x0) {
        pvVar3 = GetObjectRecord(*psVar1,0);
        if (pvVar3 != (void *)0x0) {
          if (iVar2 < iVar7) {
            uVar4 = *(uint *)((int)pvVar3 + 0x3e) | 0x80000000;
          }
          else {
            uVar4 = *(uint *)((int)pvVar3 + 0x3e) & 0x7fffffff;
          }
          *(uint *)((int)pvVar3 + 0x3e) = uVar4;
        }
        iVar5 = DAT_1001bc88;
      }
      if ((*(byte *)(DAT_1001bc84 + 1 + (iVar5 - iVar6) * 4) & 0x80) == 0) {
        iVar7 = iVar7 + 1;
      }
      iVar6 = iVar6 + 1;
    } while (iVar6 <= iVar5);
  }
  PushScl(0,iVar7 + -1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10004080  TxSel  (registered) */
void TxSel(void)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  void *pvVar11;
  short sVar12;
  short sVar13;
  short local_c;
  
  DAT_1001bbf0 = 1;
  iVar6 = PopScl(0);
  iVar7 = PopScl(0);
  iVar8 = PopScl(0);
  iVar9 = PopScl(0);
  iVar10 = PopScl(1);
  pvVar11 = GetObjectRecord((short)iVar10,0x20);
  if (pvVar11 != (void *)0x0) {
    iVar10 = (int)pvVar11 + 8;
    iVar7 = (int)(short)iVar7;
    fVar2 = (float)iVar7;
    sVar13 = 0;
    fVar3 = (float)(int)(short)iVar6;
    if (*(short *)((int)pvVar11 + 4) != 0) {
      do {
        local_c = (short)iVar8;
        if (*(short *)(iVar10 + 4) == local_c) {
          fVar5 = 0.0;
          if (0.0 <= *(float *)(iVar10 + 0x14)) {
            fVar5 = 0.0;
            do {
              fVar5 = fVar5 + 1.0 / fVar2;
            } while (fVar5 <= *(float *)(iVar10 + 0x14));
          }
          fVar4 = 0.0;
          if (0.0 <= *(float *)(iVar10 + 0x18)) {
            fVar4 = 0.0;
            do {
              fVar4 = fVar4 + 1.0 / fVar3;
            } while (fVar4 <= *(float *)(iVar10 + 0x18));
          }
          sVar12 = 0;
          if (*(short *)(iVar10 + 2) != 0) {
            iVar6 = 0;
            do {
              sVar12 = sVar12 + 1;
              *(float *)(iVar10 + 0x14 + iVar6 * 8) =
                   ((float)((int)(short)iVar9 % iVar7) / fVar2 - (fVar5 - 1.0 / fVar2)) +
                   *(float *)(iVar10 + 0x14 + iVar6 * 8);
              pfVar1 = (float *)(iVar10 + 0x18 + iVar6 * 8);
              *pfVar1 = ((float)((int)(short)iVar9 / iVar7) / fVar3 - (fVar4 - 1.0 / fVar3)) +
                        *pfVar1;
              iVar6 = (int)sVar12;
            } while (iVar6 < (int)(uint)*(ushort *)(iVar10 + 2));
          }
        }
        sVar13 = sVar13 + 1;
        iVar10 = iVar10 + 0x14 + (uint)*(ushort *)(iVar10 + 2) * 8;
      } while ((int)sVar13 < (int)(uint)*(ushort *)((int)pvVar11 + 4));
    }
    DAT_1001bbf0 = 0;
  }
  return;
}

/* 10004250  HingeRot  (registered) */
void HingeRot(void)

{
  short sVar1;
  int mode;
  int iVar2;
  int iVar3;
  int iVar4;
  
  DAT_1001bbf0 = 1;
  mode = PopScl(0);
  iVar2 = PopScl(0);
  iVar3 = PopScl(0);
  iVar4 = PopScl(1);
  sVar1 = ApplyHingeRotation((short)iVar4,(short)iVar3,(short)iVar2,mode);
  PushScl(0,(int)sVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 100042c0  SetArena  (registered) */
void SetArena(void)

{
  DAT_1001bbf0 = 1;
  DAT_1001b984 = PopScl(0);
  DAT_1001b97c = PopScl(0);
  DAT_1001b980 = PopScl(0);
  DAT_1001b978 = PopScl(0);
  DAT_1001bbf0 = 0;
  return;
}

/* 10004320  LinkedTo  (registered) */
void LinkedTo(void)

{
  short sVar1;
  int ordinal;
  int upper;
  int iVar2;
  
  DAT_1001bbf0 = 1;
  ordinal = PopScl(0);
  upper = PopScl(0);
  iVar2 = PopScl(1);
  sVar1 = FindLinkedBody((short)iVar2,upper,ordinal);
  PushScl(1,(int)sVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10004380  RoadSeg  (registered) */
void RoadSeg(void)

{
  uint *puVar1;
  int iVar2;
  uint uVar3;
  
  DAT_1001bbf0 = 1;
  puVar1 = (uint *)FUN_100013d0(0x43);
  iVar2 = PopScl(0);
  uVar3 = FUN_1000bfe0((short)iVar2,puVar1);
  PushScl(1,(int)(short)uVar3);
  DAT_1001bbf0 = 0;
  return;
}

/* 100043d0  ActHinge  (registered) */
void ActHinge(void)

{
  ushort uVar1;
  int iVar2;
  undefined2 extraout_var;
  
  DAT_1001bbf0 = 1;
  iVar2 = PopScl(1);
  uVar1 = DetectHingeAnchor((short)iVar2);
  PushScl(0,CONCAT22(extraout_var,uVar1));
  DAT_1001bbf0 = 0;
  return;
}

/* 10004410  StrucDim  (registered) */
void StrucDim(void)

{
  int *piVar1;
  int *piVar2;
  int *piVar3;
  int *piVar4;
  int *piVar5;
  int *piVar6;
  int iVar7;
  
  DAT_1001bbf0 = 1;
  piVar1 = (int *)FUN_100013d0(0x43);
  piVar2 = (int *)FUN_100013d0(0x43);
  piVar3 = (int *)FUN_100013d0(0x43);
  piVar4 = (int *)FUN_100013d0(0x43);
  piVar5 = (int *)FUN_100013d0(0x43);
  piVar6 = (int *)FUN_100013d0(0x43);
  iVar7 = PopScl(1);
  MeasureStructure((ushort)iVar7,piVar6,piVar5,piVar4,piVar3,piVar2,piVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 100044a0  Wrap  (registered) */
void Wrap(void)

{
  int iVar1;
  void *pvVar2;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(1);
  pvVar2 = GetObjectRecord((short)iVar1,0);
  if (pvVar2 != (void *)0x0) {
    WrapAssembly((int)pvVar2,0);
  }
  DAT_1001bbf0 = 0;
  return;
}

/* 100044e0  OnChkBrd  (registered) */
void OnChkBrd(void)

{
  int iVar1;
  uint value;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(1);
  value = FirstTopSurface((short)iVar1);
  PushScl(0,value);
  DAT_1001bbf0 = 0;
  return;
}

/* 10004520  NewCol  (registered) */
void NewCol(void)

{
  int iVar1;
  int iVar2;
  uint value;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(0);
  iVar2 = PopScl(1);
  value = FUN_100055c0((ushort)iVar2,(short)iVar1);
  PushScl(0,value);
  DAT_1001bbf0 = 0;
  return;
}

/* 10004570  FUN_10004570  (call target) */
void FUN_10004570(void)

{
  if (CadRecords != 0) {
    free((void *)CadRecords);
  }
  if (DAT_1001bc5c != 0) {
    free((void *)DAT_1001bc5c);
  }
  if (DAT_1001bc60 != 0) {
    free((void *)DAT_1001bc60);
  }
  if (SelectionList != 0) {
    free((void *)SelectionList);
  }
  if (DAT_1003b9ec != 0) {
    free((void *)DAT_1003b9ec);
  }
  CadRecords = 0;
  DAT_1001bc5c = 0;
  DAT_1001bc60 = 0;
  SelectionList = 0;
  DAT_1003b9ec = 0;
  DAT_1001bc64 = 0;
  DAT_1001bc68 = 0;
  DAT_1001bc6c = 0;
  DAT_1001bc70 = 0;
  SelectionCount = 0;
  DAT_1001bc7c = 0;
  return;
}

/* 10004610  FUN_10004610  (call target) */
undefined4 __cdecl FUN_10004610(uint param_1,uint param_2)

{
  void *pvVar1;
  uint uVar2;
  void *pvVar3;
  int iVar4;
  undefined2 extraout_var;
  ushort *puVar5;
  undefined4 *puVar6;
  ushort objectId;
  undefined4 *puVar7;
  undefined4 *local_28;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  int local_c;
  int local_8;
  
  objectId = (ushort)param_1;
  if ((0x7fbb < objectId) || (pvVar1 = GetObjectRecord(objectId,0), pvVar1 == (void *)0x0)) {
    return 0xffffffff;
  }
  if (CadRecords == (undefined4 *)0x0) {
    CadRecords = malloc(0x1fef0);
    if (CadRecords == (undefined4 *)0x0) {
      return 0xffffffff;
    }
    puVar6 = CadRecords;
    for (iVar4 = 0x7fbc; iVar4 != 0; iVar4 = iVar4 + -1) {
      *puVar6 = 0;
      puVar6 = puVar6 + 1;
    }
    DAT_1001bc70 = 0;
    DAT_1001bc6c = 0;
    DAT_1001bc5c = 0;
  }
  uVar2 = param_1 & 0xffff;
  local_28 = (undefined4 *)(uVar2 * 4);
  puVar5 = (ushort *)CadRecords[uVar2];
  if (puVar5 == (ushort *)0x0) {
    if (DAT_1001bc70 <= DAT_1001bc6c) {
      DAT_1001bc5c = (int)realloc((void *)DAT_1001bc5c,(DAT_1001bc70 + 100) * 0x98);
      if ((void *)DAT_1001bc5c == (void *)0x0) {
        return 0xffffffff;
      }
      puVar6 = (undefined4 *)(DAT_1001bc5c + DAT_1001bc70 * 0x98);
      for (iVar4 = 100; iVar4 != 0; iVar4 = iVar4 + -1) {
        *puVar6 = 0;
        puVar6 = puVar6 + 1;
      }
      DAT_1001bc70 = DAT_1001bc70 + 100;
      FUN_10005670();
    }
    CadRecords[uVar2] = DAT_1001bc5c + DAT_1001bc6c * 0x98;
    puVar5 = (ushort *)CadRecords[uVar2];
    puVar5[0x48] = 0;
    puVar5[0x49] = 0;
    puVar5[0x30] = 0;
    puVar5[0x31] = 0;
    puVar5[0x2e] = 0;
    puVar5[0x2f] = 0;
    puVar5[0x46] = 0;
    puVar5[0x47] = 0;
    puVar5[0x44] = 0;
    puVar5[0x45] = 0;
    puVar5[0x3e] = 0;
    puVar5[0x3f] = 0;
    puVar5[0x2c] = 0;
    puVar5[0x2d] = 0;
    puVar5[0x2a] = 0;
    puVar5[0x2b] = 0;
    puVar5[0x28] = 0;
    puVar5[0x29] = 0;
    puVar5[0x26] = 0;
    puVar5[0x27] = 0;
    puVar5[0x38] = 0;
    puVar5[0x39] = 0;
    puVar5[0x36] = 0;
    puVar5[0x37] = 0;
    puVar5[0x34] = 0;
    puVar5[0x35] = 0;
    puVar5[0x32] = 0;
    puVar5[0x33] = 0;
    puVar5[0x3c] = 0;
    puVar5[0x3d] = 0;
    puVar5[0x3a] = 0;
    puVar5[0x3b] = 0;
    puVar5[0x40] = 0;
    puVar5[0x41] = 0;
    puVar5[0x4a] = 0;
    puVar5[0x4b] = 0;
    DAT_1001bc6c = DAT_1001bc6c + 1;
  }
  else {
    FUN_100056c0((int)puVar5);
  }
  *puVar5 = objectId;
  puVar5[1] = 0;
  *(undefined1 *)((int)puVar5 + 7) = 8;
  *(undefined1 *)(puVar5 + 3) = 8;
  puVar5[4] = 0;
  puVar5[5] = 0;
  puVar5[0x42] = 0;
  puVar5[0x43] = 0;
  puVar5[6] = 0;
  puVar5[7] = 0;
  puVar5[0xc] = 0;
  puVar5[0xd] = 0;
  puVar5[10] = 0;
  puVar5[0xb] = 0;
  puVar5[8] = 0;
  puVar5[9] = 0;
  FUN_10009170((short *)puVar5);
  if (objectId == 0) {
    local_20 = 0;
    local_18 = 0xc05;
    local_1c = 0;
    local_10 = 0;
    local_14 = 0;
    local_c = (int)(0x7fffffff / (longlong)DAT_1001b6d0) + 1;
    local_8 = local_c;
    FUN_100070e0((int)puVar5,&local_20,0x10);
    return 0;
  }
  if (((byte)*(undefined4 *)((int)pvVar1 + 0x3a) & 7) == 6) {
    while( true ) {
      pvVar3 = GetObjectRecord(*(short *)((int)pvVar1 + 6),3);
      if (pvVar3 != (void *)0x0) {
        *(uint *)(puVar5 + 6) =
             -(CONCAT22(extraout_var,*(undefined2 *)((int)pvVar3 + 6)) >> 0xe) & 3;
        return 0;
      }
      if (*(int *)((int)pvVar1 + 8) == 0) break;
      pvVar1 = (void *)((int)pvVar1 + *(int *)((int)pvVar1 + 8));
    }
  }
  else {
    if (*(int *)((int)pvVar1 + 8) != 0) {
      DAT_1003d1ec = 0;
      DAT_1003d1e4 = 0;
      DAT_1003d1e0 = 0;
      GetGridOffset((int)pvVar1 + *(int *)((int)pvVar1 + 8),puVar5);
      local_28 = *(undefined4 **)(puVar5 + 6);
      if (local_28 != (undefined4 *)0x0) {
        FUN_100056c0((int)puVar5);
        TurnObject(objectId,4 - (int)local_28);
        DAT_1003d1ec = 0;
        DAT_1003d1e4 = 0;
        DAT_1003d1e0 = 0;
        GetGridOffset((int)pvVar1 + *(int *)((int)pvVar1 + 8),puVar5);
        TurnObject(objectId,(int)local_28);
      }
    }
    if ((*(uint *)((int)pvVar1 + 0x3a) & 0x10000) == 0) {
      uVar2 = (byte)((byte)puVar5[3] >> 3) - 2;
      if ((int)uVar2 < 0) {
        uVar2 = 0;
      }
      *(byte *)(puVar5 + 3) = (byte)puVar5[3] + 1;
      FUN_100053b0(param_1,uVar2);
    }
    else {
      FUN_100074c0((int)pvVar1 + *(int *)((int)pvVar1 + 8),(int)puVar5);
    }
    if ((param_2 & 1) == 0) {
      param_2 = 0;
      if ((0 < (int)SelectionCount) &&
         (local_28 = malloc(SelectionCount * 4), local_28 != (undefined4 *)0x0)) {
        param_2 = SelectionCount;
        puVar6 = SelectionList;
        puVar7 = local_28;
        for (uVar2 = SelectionCount; uVar2 != 0; uVar2 = uVar2 - 1) {
          *puVar7 = *puVar6;
          puVar6 = puVar6 + 1;
          puVar7 = puVar7 + 1;
        }
      }
      *(uint *)((int)pvVar1 + 0x3a) = *(uint *)((int)pvVar1 + 0x3a) | 2;
      *(uint *)(puVar5 + 0x42) = *(uint *)(puVar5 + 0x42) | 2;
      SelectBodies(objectId,0x4000);
      FUN_100084e0(2);
      SelectionCount = param_2;
      if (0 < (int)param_2) {
        puVar6 = local_28;
        puVar7 = SelectionList;
        for (; param_2 != 0; param_2 = param_2 - 1) {
          *puVar7 = *puVar6;
          puVar6 = puVar6 + 1;
          puVar7 = puVar7 + 1;
        }
        free(local_28);
      }
    }
    else {
      *(uint *)((int)pvVar1 + 0x3a) = *(uint *)((int)pvVar1 + 0x3a) | 1;
      *(uint *)(puVar5 + 0x42) = *(uint *)(puVar5 + 0x42) | 1;
    }
    if ((*(uint *)((int)pvVar1 + 0x3a) & 0x4000) != 0) {
      *(uint *)(puVar5 + 0x42) = *(uint *)(puVar5 + 0x42) | 0x800000;
    }
  }
  return 0;
}

/* 10004a00  FUN_10004a00  (call target) */
void FUN_10004a00(void)

{
  void *pvVar1;
  int iVar2;
  int iVar3;
  
  FUN_10004610(0,0);
  pvVar1 = GetObjectRecord(0,0);
  iVar2 = *(int *)((int)pvVar1 + 8);
  if (iVar2 != 0) {
    iVar3 = (int)pvVar1 + iVar2;
    while( true ) {
      if ((*(byte *)(iVar3 + 0x3a) & 7) != 0) {
        FUN_10004a60(CONCAT22((short)((uint)iVar2 >> 0x10),*(undefined2 *)(iVar3 + 6)),0);
      }
      iVar2 = *(int *)(iVar3 + 0xc);
      if (iVar2 == 0) break;
      iVar3 = iVar3 + iVar2;
    }
  }
  FUN_1000b040();
  FUN_1000a380();
  return;
}

/* 10004a60  FUN_10004a60  (call target) */
undefined4 __cdecl FUN_10004a60(uint param_1,uint param_2)

{
  uint uVar1;
  void *pvVar2;
  undefined4 uVar3;
  
  pvVar2 = GetObjectRecord((short)param_1,0);
  if (pvVar2 == (void *)0x0) {
    return 0xffffffff;
  }
  if (param_2 == 0) {
    param_2 = *(uint *)((int)pvVar2 + 0x3a) & 7;
  }
  if ((param_2 & 4) == 0) {
    uVar3 = FUN_10004610(param_1,param_2);
    return uVar3;
  }
  uVar1 = *(uint *)((int)pvVar2 + 0x3a);
  *(uint *)((int)pvVar2 + 0x3a) = uVar1 | 4;
  if ((param_2 & 2) != 0) {
    *(uint *)((int)pvVar2 + 0x3a) = uVar1 | 6;
    FUN_10004610(CONCAT22((short)(param_2 >> 0x10),*(undefined2 *)((int)pvVar2 + 6)),param_2);
  }
  uVar3 = 0;
  if (*(int *)((int)pvVar2 + 8) != 0) {
    uVar3 = FUN_10004ae0((int)pvVar2 + *(int *)((int)pvVar2 + 8),param_1,param_1);
  }
  return uVar3;
}

/* 10004ae0  FUN_10004ae0  (call target) */
void __cdecl FUN_10004ae0(int param_1,uint param_2,uint param_3)

{
  int *piVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  
  do {
    uVar3 = *(uint *)(param_1 + 0x3a);
    uVar4 = param_2;
    if ((uVar3 & 8) != 0) {
      uVar4 = 0;
      param_3 = param_2;
    }
    if ((uVar3 & 2) != 0) {
      FUN_10004610((uint)*(ushort *)(param_1 + 6),uVar3 & 1);
      iVar2 = *(int *)(CadRecords + (uint)*(ushort *)(param_1 + 6) * 4);
      if (iVar2 != 0) {
        if ((*(byte *)(param_1 + 0x3a) & 0x80) == 0) {
          *(short *)(iVar2 + 2) = (short)uVar4;
        }
        else {
          *(short *)(iVar2 + 2) = (short)param_3;
        }
      }
    }
    if (*(int *)(param_1 + 8) != 0) {
      uVar3 = uVar4;
      if (((byte)*(undefined4 *)(param_1 + 0x3a) & 7) == 6) {
        uVar3 = CONCAT22((short)(uVar4 >> 0x10),*(undefined2 *)(param_1 + 6));
      }
      FUN_10004ae0(*(int *)(param_1 + 8) + param_1,uVar3,param_3);
    }
    param_2 = uVar4;
    if ((*(byte *)(param_1 + 0x3a) & 8) != 0) {
      param_2 = param_3;
    }
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
  } while (*piVar1 != 0);
  return;
}

/* 10004b70  FUN_10004b70  (call target) */
undefined4 __cdecl FUN_10004b70(uint param_1)

{
  undefined2 *puVar1;
  uint uVar2;
  void *_Dst;
  int iVar3;
  undefined4 uVar4;
  uint *puVar5;
  uint uVar6;
  void *pvVar7;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar8;
  undefined4 extraout_ECX_01;
  
  uVar6 = param_1;
  if (((0x7fbb < (ushort)param_1) || (CadRecords == 0)) ||
     (pvVar7 = GetObjectRecord((ushort)param_1,0), puVar5 = SelectionList, uVar4 = SelectionCount,
     pvVar7 == (void *)0x0)) {
    return 0xffffffff;
  }
  uVar2 = *(uint *)((int)pvVar7 + 0x3a);
  if ((uVar2 & 7) != 0) {
    uVar8 = extraout_ECX;
    if ((uVar2 & 2) != 0) {
      SelectionList = &param_1;
      SelectionCount = 1;
      param_1 = uVar6 & 0xffff;
      FUN_100084e0(0x12);
      _Dst = *(void **)(CadRecords + (uVar6 & 0xffff) * 4);
      SelectionCount = uVar4;
      SelectionList = puVar5;
      if (_Dst != (void *)0x0) {
        FUN_100056c0((int)_Dst);
        memmove(_Dst,(void *)((int)_Dst + 0x98),
                (DAT_1001bc6c - ((int)_Dst + (0x98 - DAT_1001bc5c)) / 0x98) * 0x98);
        DAT_1001bc6c = DAT_1001bc6c + -1;
      }
      FUN_10005670();
      uVar8 = extraout_ECX_00;
    }
    if ((uVar2 & 4) != 0) {
      iVar3 = *(int *)((int)pvVar7 + 8);
      while (iVar3 != 0) {
        puVar1 = (undefined2 *)((int)pvVar7 + iVar3 + 6);
        pvVar7 = (void *)((int)pvVar7 + iVar3);
        FUN_10004b70(CONCAT22((short)((uint)uVar8 >> 0x10),*puVar1));
        uVar8 = extraout_ECX_01;
        iVar3 = *(int *)((int)pvVar7 + 0xc);
      }
    }
  }
  return 0;
}

/* 10004ca0  FUN_10004ca0  (call target) */
undefined4 __cdecl FUN_10004ca0(ushort param_1,uint param_2)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  ushort uVar4;
  ushort uVar5;
  void *pvVar6;
  void *pvVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  void *pvVar11;
  int iVar12;
  bool bVar13;
  int local_2c;
  int local_28;
  int local_24;
  uint local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  int local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  uVar4 = param_1;
  if (((int)param_2 < 1) || (param_1 == 0)) {
    return 0;
  }
  pvVar6 = GetObjectRecord(param_1,0);
  if (pvVar6 == (void *)0x0) {
    return 0xffffffff;
  }
  local_1c = param_2;
  local_18 = *(undefined4 *)((int)pvVar6 + 0x26);
  local_14 = *(undefined4 *)((int)pvVar6 + 0x2a);
  local_10 = *(undefined4 *)((int)pvVar6 + 0x2e);
  local_28 = 0;
  local_2c = 0;
  if ((*(int *)((int)pvVar6 + 0x1a) / DAT_1001b6d0 & 1U) != 0) {
    local_2c = DAT_1001b6d0 / 2;
  }
  if ((*(int *)((int)pvVar6 + 0x22) / DAT_1001b6d0 & 1U) != 0) {
    local_28 = DAT_1001b6d0 / 2;
  }
  local_24 = DAT_1001b6d0;
  pvVar7 = GetObjectRecord(*(short *)((int)pvVar6 + 6),3);
  bVar13 = false;
  pvVar11 = pvVar6;
  if (pvVar7 == (void *)0x0) {
    do {
      if (*(int *)((int)pvVar11 + 8) == 0) break;
      pvVar11 = (void *)((int)pvVar11 + *(int *)((int)pvVar11 + 8));
      pvVar7 = GetObjectRecord(*(short *)((int)pvVar11 + 6),3);
    } while (pvVar7 == (void *)0x0);
    bVar13 = pvVar7 == (void *)0x0;
  }
  if (!bVar13) {
    uVar5 = *(ushort *)((int)pvVar7 + 6) & 0xc000;
    if (uVar5 == 0x4000) {
      local_24 = -DAT_1001b6d0;
    }
    else {
      if (uVar5 != 0x8000) {
        if (uVar5 == 0xc000) {
          local_24 = -DAT_1001b6d0;
          local_2c = -local_2c;
        }
        goto LAB_10004dc0;
      }
      local_24 = DAT_1001b6d0;
      local_2c = -local_2c;
    }
    local_28 = -local_28;
  }
LAB_10004dc0:
  iVar1 = *(int *)((int)pvVar6 + 0x1a);
  iVar2 = *(int *)((int)pvVar6 + 0x22);
  local_2c = iVar1 / 2 + local_2c;
  local_28 = iVar2 / 2 + local_28;
  iVar9 = local_2c - local_2c % DAT_1001b6d0;
  local_28 = local_28 - local_28 % DAT_1001b6d0;
  iVar12 = local_28 + *(int *)((int)pvVar6 + 0x2e);
  iVar10 = iVar9 + *(int *)((int)pvVar6 + 0x26);
  if (((iVar12 / DAT_1001b6d0 ^ iVar10 / DAT_1001b6d0) & 1U) != 0) {
    iVar12 = iVar12 + local_24;
    local_28 = local_28 + local_24;
  }
  uVar8 = param_2 & 3;
  if (uVar8 == 1) {
    local_2c = iVar2 - local_28;
    local_28 = iVar9;
  }
  else if (uVar8 == 2) {
    local_2c = iVar1 - iVar9;
    local_28 = iVar2 - local_28;
  }
  else {
    local_2c = iVar9;
    if (uVar8 == 3) {
      local_2c = local_28;
      local_28 = iVar1 - iVar9;
    }
  }
  if (((byte)*(undefined4 *)((int)pvVar6 + 0x3a) & 7) == 2) {
    _param_1 = TurnObject(param_1,param_2);
  }
  else {
    do {
      if (*(int *)((int)pvVar6 + 8) != 0) {
        FUN_10004f70((int)pvVar6 + *(int *)((int)pvVar6 + 8));
      }
      uVar3 = *(undefined4 *)((int)pvVar6 + 0x1a);
      *(undefined4 *)((int)pvVar6 + 0x1a) = *(undefined4 *)((int)pvVar6 + 0x22);
      *(undefined4 *)((int)pvVar6 + 0x22) = uVar3;
      pvVar11 = GetObjectRecord(param_1,3);
      if (pvVar11 != (void *)0x0) {
        iVar1 = *(int *)((int)pvVar6 + 0x1a);
        iVar2 = *(int *)((int)pvVar11 + 0x1a);
        *(undefined4 *)((int)pvVar11 + 0x1a) = *(undefined4 *)((int)pvVar11 + 0x12);
        *(int *)((int)pvVar11 + 0x12) = iVar1 - iVar2;
      }
      param_2 = param_2 - 1;
    } while (param_2 != 0);
    _param_1 = 0;
  }
  local_c = iVar10 - local_2c;
  *(int *)((int)pvVar6 + 0x26) = local_c;
  *(int *)((int)pvVar6 + 0x2e) = iVar12 - local_28;
  local_8 = *(undefined4 *)((int)pvVar6 + 0x2a);
  local_4 = *(undefined4 *)((int)pvVar6 + 0x2e);
  FUN_10019510(7,0x1c,&local_1c);
  if (((byte)*(undefined4 *)((int)pvVar6 + 0x3a) & 7) == 6) {
    FUN_10009170(*(short **)(CadRecords + (uint)uVar4 * 4));
  }
  return _param_1;
}

/* 10004f70  FUN_10004f70  (call target) */
void __cdecl FUN_10004f70(int param_1)

{
  int *piVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  void *pvVar5;
  
  do {
    if (((byte)*(undefined4 *)(param_1 + 0x3a) & 7) == 2) {
      TurnObject(**(ushort **)(CadRecords + (uint)*(ushort *)(param_1 + 6) * 4),1);
    }
    else {
      if (*(int *)(param_1 + 8) != 0) {
        FUN_10004f70(*(int *)(param_1 + 8) + param_1);
      }
      uVar2 = *(undefined4 *)(param_1 + 0x22);
      *(undefined4 *)(param_1 + 0x22) = *(undefined4 *)(param_1 + 0x1a);
      *(undefined4 *)(param_1 + 0x1a) = uVar2;
      pvVar5 = GetObjectRecord(*(short *)(param_1 + 6),3);
      if (pvVar5 != (void *)0x0) {
        uVar2 = *(undefined4 *)((int)pvVar5 + 0x12);
        *(int *)((int)pvVar5 + 0x12) = *(int *)(param_1 + 0x1a) - *(int *)((int)pvVar5 + 0x1a);
        *(undefined4 *)((int)pvVar5 + 0x1a) = uVar2;
      }
    }
    if (*(int *)(param_1 + 0x10) != 0) {
      iVar3 = *(int *)(*(int *)(param_1 + 0x10) + 0x22);
      iVar4 = *(int *)(param_1 + 0x2e);
      *(undefined4 *)(param_1 + 0x2e) = *(undefined4 *)(param_1 + 0x26);
      *(int *)(param_1 + 0x26) = (iVar3 - *(int *)(param_1 + 0x1a)) - iVar4;
      pvVar5 = GetObjectRecord(*(short *)(param_1 + 6),0x15);
      if (pvVar5 != (void *)0x0) {
        *(undefined4 *)((int)pvVar5 + 4) = *(undefined4 *)(param_1 + 0x26);
        *(undefined4 *)((int)pvVar5 + 8) = *(undefined4 *)(param_1 + 0x2a);
        *(undefined4 *)((int)pvVar5 + 0xc) = *(undefined4 *)(param_1 + 0x2e);
      }
    }
    pvVar5 = GetObjectRecord(*(short *)(param_1 + 6),0xf);
    if (pvVar5 != (void *)0x0) {
      *(undefined4 *)((int)pvVar5 + 4) = *(undefined4 *)(param_1 + 0x1a);
      *(undefined4 *)((int)pvVar5 + 8) = *(undefined4 *)(param_1 + 0x1e);
      *(undefined4 *)((int)pvVar5 + 0xc) = *(undefined4 *)(param_1 + 0x22);
    }
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
  } while (*piVar1 != 0);
  return;
}

/* 10005060  TurnObject  (inferred) */
undefined4 __cdecl TurnObject(ushort param_1,int param_2)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  void *pvVar6;
  void *pvVar7;
  int *piVar8;
  ushort *puVar9;
  int *piVar10;
  uint uVar11;
  int iVar12;
  uint uVar13;
  short sVar14;
  int iVar15;
  
  if ((((0x7fbb < param_1) || (pvVar6 = GetObjectRecord(param_1,0), pvVar6 == (void *)0x0)) ||
      (CadRecords == 0)) || (iVar2 = *(int *)(CadRecords + (uint)param_1 * 4), iVar2 == 0)) {
    return 0xffffffff;
  }
  if (param_2 < 1) {
    return *(undefined4 *)(iVar2 + 0xc);
  }
  do {
    *(uint *)(iVar2 + 0xc) = *(int *)(iVar2 + 0xc) + 1U & 3;
    if (*(int *)((int)pvVar6 + 8) != 0) {
      UndoQuarterTurn(*(int *)((int)pvVar6 + 8) + (int)pvVar6,iVar2);
    }
    pvVar7 = GetObjectRecord(param_1,0x14);
    if (pvVar7 != (void *)0x0) {
      iVar15 = 0;
      piVar10 = (int *)((int)pvVar7 + 6);
      if (*(short *)((int)pvVar7 + 4) != 0) {
        do {
          iVar12 = *(int *)(iVar2 + 0x30);
          iVar3 = piVar10[2];
          iVar4 = piVar10[3];
          piVar10[8] = *piVar10;
          iVar12 = (iVar12 - piVar10[5]) - iVar3;
          piVar10[2] = *piVar10;
          piVar10[9] = iVar12;
          piVar10[3] = iVar12;
          piVar10[0xb] = iVar4;
          piVar10[5] = iVar4;
          piVar10[6] = iVar3;
          *piVar10 = iVar3;
          piVar10 = piVar10 + 0xc;
          iVar15 = iVar15 + 1;
        } while (iVar15 < (int)(uint)*(ushort *)((int)pvVar7 + 4));
      }
    }
    pvVar7 = GetObjectRecord(param_1,3);
    if (pvVar7 != (void *)0x0) {
      uVar5 = *(undefined4 *)((int)pvVar7 + 0x12);
      *(int *)((int)pvVar7 + 0x12) = *(int *)(iVar2 + 0x30) - *(int *)((int)pvVar7 + 0x1a);
      *(undefined4 *)((int)pvVar7 + 0x1a) = uVar5;
      uVar1 = *(undefined2 *)((int)pvVar7 + 4);
      *(short *)((int)pvVar7 + 4) = -*(short *)((int)pvVar7 + 8);
      *(undefined2 *)((int)pvVar7 + 8) = uVar1;
      uVar1 = *(undefined2 *)((int)pvVar7 + 10);
      *(short *)((int)pvVar7 + 10) = -*(short *)((int)pvVar7 + 0xe);
      *(undefined2 *)((int)pvVar7 + 0xe) = uVar1;
    }
    if (*(int *)(iVar2 + 0x80) != 0) {
      piVar10 = (int *)(*(int *)(iVar2 + 0x80) + 4);
      sVar14 = 0;
      if (0 < *(int *)(iVar2 + 0x7c)) {
        do {
          iVar15 = 0;
          piVar8 = piVar10 + 4;
          if (0 < piVar10[1]) {
            do {
              iVar12 = *(int *)(iVar2 + 0x30);
              iVar3 = piVar8[2];
              piVar8[2] = *piVar8;
              *piVar8 = iVar12 - iVar3;
              piVar8 = piVar8 + 3;
              iVar15 = iVar15 + 1;
            } while (iVar15 < piVar10[1]);
          }
          piVar10 = (int *)((int)piVar10 + *piVar10);
          sVar14 = sVar14 + 1;
        } while ((int)sVar14 < *(int *)(iVar2 + 0x7c));
      }
    }
    iVar12 = 0;
    iVar15 = *(int *)(iVar2 + 100);
    if (0 < *(int *)(iVar2 + 0x4c)) {
      do {
        TurnGrid(iVar15,iVar2);
        iVar12 = iVar12 + 1;
        iVar15 = iVar15 + 0x20;
      } while (iVar12 < *(int *)(iVar2 + 0x4c));
    }
    iVar12 = 0;
    iVar15 = *(int *)(iVar2 + 0x68);
    if (0 < *(int *)(iVar2 + 0x50)) {
      do {
        TurnGrid(iVar15,iVar2);
        iVar12 = iVar12 + 1;
        iVar15 = iVar15 + 0x20;
      } while (iVar12 < *(int *)(iVar2 + 0x50));
    }
    iVar12 = 0;
    iVar15 = *(int *)(iVar2 + 0x6c);
    if (0 < *(int *)(iVar2 + 0x54)) {
      do {
        TurnGrid(iVar15,iVar2);
        iVar12 = iVar12 + 1;
        iVar15 = iVar15 + 0x20;
      } while (iVar12 < *(int *)(iVar2 + 0x54));
    }
    iVar12 = 0;
    iVar15 = *(int *)(iVar2 + 0x70);
    if (0 < *(int *)(iVar2 + 0x58)) {
      do {
        TurnGrid(iVar15,iVar2);
        iVar12 = iVar12 + 1;
        iVar15 = iVar15 + 0x20;
      } while (iVar12 < *(int *)(iVar2 + 0x58));
    }
    puVar9 = *(ushort **)(iVar2 + 0x94);
    if (puVar9 != (ushort *)0x0) {
      uVar13 = (uint)*puVar9;
      puVar9 = puVar9 + 1;
      if (uVar13 != 0) {
        do {
          for (uVar11 = (uint)puVar9[1]; puVar9 = puVar9 + 2, uVar11 != 0; uVar11 = uVar11 - 1) {
            *puVar9 = *(ushort *)(&DAT_1001b840 + (uint)*puVar9 * 2);
          }
          uVar13 = uVar13 - 1;
        } while (uVar13 != 0);
      }
    }
    iVar15 = *(int *)((int)pvVar6 + 0x22);
    *(int *)(iVar2 + 0x28) = iVar15;
    *(undefined4 *)(iVar2 + 0x30) = *(undefined4 *)((int)pvVar6 + 0x1a);
    *(int *)((int)pvVar6 + 0x1a) = iVar15;
    *(undefined4 *)((int)pvVar6 + 0x22) = *(undefined4 *)(iVar2 + 0x30);
    *(int *)(iVar2 + 0x34) = iVar15 / DAT_1001b6d0;
    *(int *)(iVar2 + 0x3c) = *(int *)((int)pvVar6 + 0x22) / DAT_1001b6d0;
    param_2 = param_2 + -1;
  } while (param_2 != 0);
  return *(undefined4 *)(iVar2 + 0xc);
}

/* 10005300  FUN_10005300  (call target) */
uint __cdecl FUN_10005300(ushort param_1)

{
  void *pvVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  
  if (param_1 < 0x7fbc) {
    pvVar1 = GetObjectRecord(param_1,0);
    if (pvVar1 != (void *)0x0) {
      uVar2 = *(uint *)((int)pvVar1 + 0x3a) & 7;
      if (((uVar2 == 4) || (uVar2 == 6)) && (*(int *)((int)pvVar1 + 8) != 0)) {
        uVar2 = 0;
        iVar4 = (int)pvVar1 + *(int *)((int)pvVar1 + 8);
        while( true ) {
          uVar3 = FUN_10005300(*(ushort *)(iVar4 + 6));
          uVar2 = uVar2 | uVar3;
          if (*(int *)(iVar4 + 0xc) == 0) break;
          iVar4 = iVar4 + *(int *)(iVar4 + 0xc);
        }
        return uVar2;
      }
      if (((uVar2 == 2) && ((*(uint *)((int)pvVar1 + 0x3a) & 0x10000) == 0)) &&
         ((CadRecords != 0 && (iVar4 = *(int *)(CadRecords + (uint)param_1 * 4), iVar4 != 0)))) {
        return ~(1 << ((*(byte *)(iVar4 + 6) >> 3) - 2 & 0x1f)) & *(uint *)(iVar4 + 8);
      }
    }
  }
  return 0;
}

/* 100053b0  FUN_100053b0  (call target) */
uint __cdecl FUN_100053b0(uint param_1,uint param_2)

{
  undefined2 *puVar1;
  int iVar2;
  short *psVar3;
  bool bVar4;
  uint uVar5;
  uint uVar6;
  void *pvVar7;
  uint uVar8;
  uint uVar9;
  uint extraout_ECX;
  uint extraout_ECX_00;
  byte bVar10;
  int iVar11;
  ushort *puVar12;
  ushort uVar13;
  
  uVar5 = param_2;
  uVar6 = param_1;
  uVar13 = (ushort)param_1;
  if (param_2 == 0xfffffffe) {
    uVar6 = FUN_10005300(uVar13);
    return uVar6;
  }
  pvVar7 = GetObjectRecord(uVar13,0);
  if (pvVar7 == (void *)0x0) {
    return 0;
  }
  uVar8 = *(uint *)((int)pvVar7 + 0x3a) & 7;
  if ((uVar8 == 4) || (uVar8 == 6)) {
    uVar8 = 0xffffffff;
    bVar4 = false;
    iVar2 = *(int *)((int)pvVar7 + 8);
    uVar6 = extraout_ECX;
    while (iVar2 != 0) {
      puVar1 = (undefined2 *)((int)pvVar7 + iVar2 + 6);
      pvVar7 = (void *)((int)pvVar7 + iVar2);
      uVar9 = FUN_100053b0(CONCAT22((short)(uVar6 >> 0x10),*puVar1),uVar5);
      uVar6 = extraout_ECX_00;
      if ((((-1 < (int)uVar5) && (uVar9 == uVar5)) || ((uVar5 == 0xffffffff && (-1 < (int)uVar9))))
         && (!bVar4)) {
        for (uVar6 = *(uint *)(*(int *)(CadRecords + (uint)*(ushort *)((int)pvVar7 + 6) * 4) + 8);
            (uVar6 != 0 && ((uVar6 & 1) == 0)); uVar6 = (int)uVar6 >> 1) {
        }
        uVar8 = uVar9;
        if (uVar6 != 1) {
          bVar4 = true;
        }
      }
      iVar2 = *(int *)((int)pvVar7 + 0xc);
    }
    return uVar8;
  }
  if ((((0x7fbb < uVar13) || (pvVar7 = GetObjectRecord(uVar13,0), pvVar7 == (void *)0x0)) ||
      (CadRecords == 0)) ||
     ((iVar2 = *(int *)(CadRecords + (uVar6 & 0xffff) * 4), iVar2 == 0 || (0x14 < (int)uVar5)))) {
    return 0xffffffff;
  }
  if ((*(uint *)((int)pvVar7 + 0x3a) & 0x10000) != 0) {
    return 0xffffffff;
  }
  if (uVar5 == 0xffffffff) {
    return (*(byte *)(iVar2 + 6) >> 3) - 2;
  }
  if ((*(uint *)(iVar2 + 8) & 1 << ((byte)uVar5 & 0x1f)) == 0) {
    if ((*(uint *)(iVar2 + 8) & 1 << ((*(byte *)(iVar2 + 6) >> 3) - 2 & 0x1f)) != 0) {
      return 0xffffffff;
    }
    bVar10 = *(byte *)(iVar2 + 7);
  }
  else {
    bVar10 = ((byte)uVar5 + 2) * '\b';
  }
  if (*(byte *)(iVar2 + 6) != bVar10) {
    param_1 = CONCAT13((bVar10 >> 3) - 2,CONCAT12((*(byte *)(iVar2 + 6) >> 3) - 2,uVar13));
    FUN_10019510(6,4,&param_1);
    *(byte *)(iVar2 + 6) = bVar10;
    if (*(int *)((int)pvVar7 + 8) != 0) {
      FUN_100074c0((int)pvVar7 + *(int *)((int)pvVar7 + 8),iVar2);
    }
    if (((0xe < param_1._3_1_) && (param_1._2_1_ < 0xf)) ||
       ((0xe < param_1._2_1_ && (param_1._3_1_ < 0xf)))) {
      puVar12 = *(ushort **)(iVar2 + 0x78);
      iVar11 = 0;
      if (0 < *(int *)(iVar2 + 0x60)) {
        do {
          uVar13 = *puVar12;
          puVar12 = puVar12 + 1;
          psVar3 = *(short **)(CadRecords + (uint)uVar13 * 4);
          if (psVar3 != (short *)0x0) {
            ClipCoveredSurface(psVar3);
          }
          iVar11 = iVar11 + 1;
        } while (iVar11 < *(int *)(iVar2 + 0x60));
      }
    }
  }
  return (*(byte *)(iVar2 + 6) >> 3) - 2;
}

/* 100055c0  FUN_100055c0  (call target) */
uint __cdecl FUN_100055c0(ushort param_1,short param_2)

{
  uint uVar1;
  int iVar2;
  undefined4 *_Memory;
  uint uVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  
  _Memory = (undefined4 *)0x0;
  uVar3 = 0;
  iVar2 = 0;
  if (0 < SelectionCount) {
    _Memory = malloc(SelectionCount << 2);
    iVar4 = SelectionCount;
    if (_Memory != (undefined4 *)0x0) {
      puVar5 = SelectionList;
      puVar6 = _Memory;
      for (iVar2 = SelectionCount; iVar2 != 0; iVar2 = iVar2 + -1) {
        *puVar6 = *puVar5;
        puVar5 = puVar5 + 1;
        puVar6 = puVar6 + 1;
      }
      iVar2 = iVar4;
    }
  }
  SelectBodies(param_1,(int)param_2);
  iVar4 = 0;
  if (0 < SelectionCount) {
    do {
      uVar1 = FUN_10005300(*(ushort *)(SelectionList + iVar4));
      uVar3 = uVar3 | uVar1;
      iVar4 = iVar4 + 1;
    } while (iVar4 < SelectionCount);
  }
  SelectionCount = iVar2;
  if (0 < iVar2) {
    puVar5 = _Memory;
    puVar6 = SelectionList;
    for (; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar6 = *puVar5;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
    }
    free(_Memory);
  }
  return uVar3;
}

/* 10005670  FUN_10005670  (call target) */
void FUN_10005670(void)

{
  int iVar1;
  int iVar2;
  ushort *puVar3;
  undefined4 *puVar4;
  
  puVar3 = DAT_1001bc5c;
  iVar1 = 0;
  puVar4 = CadRecords;
  for (iVar2 = 0x7fbc; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
  }
  if (0 < DAT_1001bc6c) {
    do {
      CadRecords[*puVar3] = puVar3;
      puVar3 = puVar3 + 0x4c;
      iVar1 = iVar1 + 1;
    } while (iVar1 < DAT_1001bc6c);
  }
  return;
}

/* 100056c0  FUN_100056c0  (call target) */
void __cdecl FUN_100056c0(int param_1)

{
  int *piVar1;
  
  if (*(void **)(param_1 + 100) != (void *)0x0) {
    FUN_100058e0(*(void **)(param_1 + 100),*(int *)(param_1 + 0x4c) << 5);
  }
  if (*(void **)(param_1 + 0x68) != (void *)0x0) {
    FUN_100058e0(*(void **)(param_1 + 0x68),*(int *)(param_1 + 0x50) << 5);
  }
  if (*(void **)(param_1 + 0x6c) != (void *)0x0) {
    FUN_100058e0(*(void **)(param_1 + 0x6c),*(int *)(param_1 + 0x54) << 5);
  }
  if (*(void **)(param_1 + 0x70) != (void *)0x0) {
    FUN_100058e0(*(void **)(param_1 + 0x70),*(int *)(param_1 + 0x58) << 5);
  }
  if (*(void **)(param_1 + 0x74) != (void *)0x0) {
    FUN_100058e0(*(void **)(param_1 + 0x74),*(int *)(param_1 + 0x5c) << 1);
  }
  if (*(void **)(param_1 + 0x78) != (void *)0x0) {
    FUN_100058e0(*(void **)(param_1 + 0x78),*(int *)(param_1 + 0x60) << 1);
  }
  piVar1 = *(int **)(param_1 + 0x80);
  if (piVar1 != (int *)0x0) {
    FUN_100058e0(piVar1,*piVar1);
  }
  if (*(void **)(param_1 + 0x94) != (void *)0x0) {
    FUN_100058e0(*(void **)(param_1 + 0x94),*(int *)(param_1 + 0x8c) << 1);
  }
  *(undefined4 *)(param_1 + 0x90) = 0;
  *(undefined4 *)(param_1 + 0x60) = 0;
  *(undefined4 *)(param_1 + 0x5c) = 0;
  *(undefined4 *)(param_1 + 0x8c) = 0;
  *(undefined4 *)(param_1 + 0x88) = 0;
  *(undefined4 *)(param_1 + 0x7c) = 0;
  *(undefined4 *)(param_1 + 0x58) = 0;
  *(undefined4 *)(param_1 + 0x54) = 0;
  *(undefined4 *)(param_1 + 0x50) = 0;
  *(undefined4 *)(param_1 + 0x4c) = 0;
  *(undefined4 *)(param_1 + 0x70) = 0;
  *(undefined4 *)(param_1 + 0x6c) = 0;
  *(undefined4 *)(param_1 + 0x68) = 0;
  *(undefined4 *)(param_1 + 100) = 0;
  *(undefined4 *)(param_1 + 0x78) = 0;
  *(undefined4 *)(param_1 + 0x74) = 0;
  *(undefined4 *)(param_1 + 0x80) = 0;
  *(undefined4 *)(param_1 + 0x94) = 0;
  return;
}

/* 100057d0  FUN_100057d0  (call target) */
void __cdecl FUN_100057d0(undefined4 *param_1,undefined4 *param_2,uint param_3)

{
  int iVar1;
  uint *puVar2;
  uint uVar3;
  int iVar4;
  undefined4 *puVar5;
  
  iVar1 = DAT_1001bc5c;
  if ((((DAT_1001bc60 != (undefined4 *)0x0) && (DAT_1001bc60 <= param_1)) && (0 < (int)param_3)) &&
     ((void *)(param_3 + (int)param_1) <= (void *)(DAT_1001bc68 + (int)DAT_1001bc60))) {
    memmove((void *)(param_3 + (int)param_1),param_1,
            (DAT_1001bc64 - (int)param_1) + (int)DAT_1001bc60);
    puVar5 = param_1;
    for (uVar3 = param_3 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
      *puVar5 = *param_2;
      param_2 = param_2 + 1;
      puVar5 = puVar5 + 1;
    }
    iVar4 = 0;
    for (uVar3 = param_3 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
      *(undefined1 *)puVar5 = *(undefined1 *)param_2;
      param_2 = (undefined4 *)((int)param_2 + 1);
      puVar5 = (undefined4 *)((int)puVar5 + 1);
    }
    DAT_1001bc64 = DAT_1001bc64 + param_3;
    if (0 < DAT_1001bc6c) {
      puVar2 = (uint *)(iVar1 + 0x68);
      do {
        if (param_1 <= (undefined4 *)puVar2[-1]) {
          puVar2[-1] = (int)puVar2[-1] + param_3;
        }
        if (param_1 <= (undefined4 *)*puVar2) {
          *puVar2 = (int)*puVar2 + param_3;
        }
        if (param_1 <= (undefined4 *)puVar2[1]) {
          puVar2[1] = (int)puVar2[1] + param_3;
        }
        if (param_1 <= (undefined4 *)puVar2[2]) {
          puVar2[2] = (int)puVar2[2] + param_3;
        }
        if (param_1 <= (undefined4 *)puVar2[3]) {
          puVar2[3] = (int)puVar2[3] + param_3;
        }
        if (param_1 <= (undefined4 *)puVar2[4]) {
          puVar2[4] = (int)puVar2[4] + param_3;
        }
        if (param_1 <= (undefined4 *)puVar2[6]) {
          puVar2[6] = (int)puVar2[6] + param_3;
        }
        if (param_1 <= (undefined4 *)puVar2[0xb]) {
          puVar2[0xb] = (int)puVar2[0xb] + param_3;
        }
        puVar2 = puVar2 + 0x26;
        iVar4 = iVar4 + 1;
      } while (iVar4 < DAT_1001bc6c);
    }
  }
  return;
}

/* 100058e0  FUN_100058e0  (call target) */
void __cdecl FUN_100058e0(void *param_1,int param_2)

{
  int iVar1;
  uint *puVar2;
  int iVar3;
  
  iVar1 = DAT_1001bc5c;
  if (((DAT_1001bc60 != (void *)0x0) && (DAT_1001bc60 <= param_1)) && (0 < param_2)) {
    if ((void *)(param_2 + (int)param_1) <= (void *)(DAT_1001bc64 + (int)DAT_1001bc60)) {
      memmove(param_1,(void *)(param_2 + (int)param_1),
              ((DAT_1001bc64 - (int)param_1) - param_2) + (int)DAT_1001bc60);
      DAT_1001bc64 = DAT_1001bc64 - param_2;
      iVar3 = 0;
      if (0 < DAT_1001bc6c) {
        puVar2 = (uint *)(iVar1 + 0x68);
        do {
          if (param_1 < (void *)puVar2[-1]) {
            puVar2[-1] = (int)puVar2[-1] - param_2;
          }
          if (param_1 < (void *)*puVar2) {
            *puVar2 = (int)*puVar2 - param_2;
          }
          if (param_1 < (void *)puVar2[1]) {
            puVar2[1] = (int)puVar2[1] - param_2;
          }
          if (param_1 < (void *)puVar2[2]) {
            puVar2[2] = (int)puVar2[2] - param_2;
          }
          if (param_1 < (void *)puVar2[3]) {
            puVar2[3] = (int)puVar2[3] - param_2;
          }
          if (param_1 < (void *)puVar2[4]) {
            puVar2[4] = (int)puVar2[4] - param_2;
          }
          if (param_1 < (void *)puVar2[6]) {
            puVar2[6] = (int)puVar2[6] - param_2;
          }
          if (param_1 < (void *)puVar2[0xb]) {
            puVar2[0xb] = (int)puVar2[0xb] - param_2;
          }
          puVar2 = puVar2 + 0x26;
          iVar3 = iVar3 + 1;
        } while (iVar3 < DAT_1001bc6c);
      }
    }
  }
  return;
}

/* 100059d0  GetGridOffset  (inferred) */
void __cdecl GetGridOffset(int param_1,ushort *param_2)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  ushort *puVar5;
  void *pvVar6;
  undefined2 extraout_var;
  
  do {
    iVar2 = *(int *)(param_1 + 0x26) / DAT_1001b6d0;
    iVar3 = *(int *)(param_1 + 0x2a) / DAT_1001b6d4;
    iVar4 = *(int *)(param_1 + 0x2e) / DAT_1001b6d0;
    DAT_1003d1e4 = DAT_1003d1e4 + iVar3;
    DAT_1003d1e0 = DAT_1003d1e0 + iVar2;
    DAT_1003d1ec = DAT_1003d1ec + iVar4;
    puVar5 = FUN_10005b40(param_1);
    if (puVar5 != (ushort *)0x0) {
      pvVar6 = GetObjectRecord(*(short *)(param_1 + 6),3);
      if (pvVar6 != (void *)0x0) {
        *(uint *)(param_2 + 6) =
             -(CONCAT22(extraout_var,*(undefined2 *)((int)pvVar6 + 6)) >> 0xe) & 3;
      }
      FUN_10005d60(puVar5,param_2,param_1);
    }
    ReadBrickColour(param_1,(int)param_2,8,1);
    if (*(int *)(param_1 + 8) != 0) {
      GetGridOffset(*(int *)(param_1 + 8) + param_1,param_2);
    }
    DAT_1003d1e0 = DAT_1003d1e0 - iVar2;
    DAT_1003d1e4 = DAT_1003d1e4 - iVar3;
    DAT_1003d1ec = DAT_1003d1ec - iVar4;
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
  } while (*piVar1 != 0);
  return;
}

/* 10005ad0  FUN_10005ad0  (call target) */
ushort * __cdecl FUN_10005ad0(int param_1,uint param_2)

{
  ushort *puVar1;
  ushort uVar2;
  ushort *puVar3;
  uint uVar4;
  uint uVar5;
  
  uVar5 = 0xffffffff;
  puVar3 = (ushort *)(**(int **)(ViewerCallbacks + 0x1cc) + 0x100);
  uVar2 = *puVar3;
  uVar4 = (uint)uVar2;
  if (uVar2 != 0xffff) {
    if (uVar2 == 0xffff) goto LAB_10005b27;
    do {
      do {
        if ((uVar5 == *(ushort *)(param_1 + 0x36)) && (uVar4 == param_2)) {
          return puVar3;
        }
        puVar3 = (ushort *)((int)puVar3 + (uint)puVar3[1]);
        uVar4 = (uint)*puVar3;
      } while (*puVar3 != 0xffff);
LAB_10005b27:
      puVar1 = puVar3 + 1;
      uVar4 = (uint)*puVar1;
      puVar3 = puVar3 + 1;
      uVar5 = uVar5 + 1;
    } while (*puVar1 != 0xffff);
  }
  return (ushort *)0x0;
}

/* 10005b40  FUN_10005b40  (call target) */
ushort * __cdecl FUN_10005b40(int param_1)

{
  void *pvVar1;
  ushort *puVar2;
  
  pvVar1 = GetObjectRecord(*(short *)(param_1 + 6),0xd);
  if (pvVar1 != (void *)0x0) {
    return (ushort *)((int)pvVar1 + 4);
  }
  puVar2 = FUN_10005ad0(param_1,5);
  if (puVar2 == (ushort *)0x0) {
    return (ushort *)0x0;
  }
  return puVar2 + 2;
}

/* 10005b80  ReadBrickColour  (inferred) */
void __cdecl ReadBrickColour(int param_1,int param_2,uint param_3,int param_4)

{
  ushort uVar1;
  byte bVar2;
  void *pvVar3;
  byte *pbVar4;
  byte *pbVar5;
  uint uVar6;
  ushort *puVar7;
  byte *pbVar8;
  uint uVar9;
  int iVar10;
  
  pvVar3 = GetObjectRecord(*(short *)(param_1 + 6),1);
  if (pvVar3 == (void *)0x0) {
    return;
  }
  uVar9 = 0xffffffff;
  puVar7 = (ushort *)(**(int **)(ViewerCallbacks + 0x1cc) + 0x100);
  uVar1 = *puVar7;
  if (uVar1 == 0xffff) {
    return;
  }
  do {
    if (uVar1 == 0xffff) {
      if (uVar9 == *(ushort *)(param_1 + 0x36)) {
        return;
      }
      uVar1 = puVar7[1];
      puVar7 = puVar7 + 1;
      uVar9 = uVar9 + 1;
      if (uVar1 == 0xffff) {
        return;
      }
    }
    if ((uVar9 == *(ushort *)(param_1 + 0x36)) && (uVar1 == param_3)) {
      if (param_3 == 8) {
        if ((int)(uint)puVar7[3] <= *(int *)(param_2 + 0xc)) {
          return;
        }
        uVar9 = (uint)puVar7[2];
        pbVar8 = (byte *)(uVar9 * *(int *)(param_2 + 0xc) + 8 + (int)puVar7);
        uVar6 = *(ushort *)((int)pvVar3 + 2) - 4;
        if ((int)uVar6 < (int)uVar9) {
          uVar9 = uVar6;
        }
        if (param_4 == 2) {
          pbVar4 = (byte *)((int)pvVar3 + 4);
          pbVar5 = pbVar4;
          for (uVar6 = uVar9 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
            *(undefined4 *)pbVar5 = *(undefined4 *)pbVar8;
            pbVar8 = pbVar8 + 4;
            pbVar5 = pbVar5 + 4;
          }
          for (uVar6 = uVar9 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
            *pbVar5 = *pbVar8;
            pbVar8 = pbVar8 + 1;
            pbVar5 = pbVar5 + 1;
          }
          if ((int)uVar9 < 1) {
            return;
          }
          do {
            if ((*pbVar4 & 0xf8) == *(byte *)(param_2 + 7)) {
              *pbVar4 = *(char *)(param_2 + 6) + (*pbVar4 & 7);
            }
            pbVar4 = pbVar4 + 1;
            uVar9 = uVar9 - 1;
          } while (uVar9 != 0);
          return;
        }
        if (param_4 == 3) {
          pbVar4 = (byte *)((int)pvVar3 + 4);
          pbVar5 = pbVar4;
          for (uVar6 = uVar9 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
            *(undefined4 *)pbVar5 = *(undefined4 *)pbVar8;
            pbVar8 = pbVar8 + 4;
            pbVar5 = pbVar5 + 4;
          }
          for (uVar6 = uVar9 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
            *pbVar5 = *pbVar8;
            pbVar8 = pbVar8 + 1;
            pbVar5 = pbVar5 + 1;
          }
          if ((int)uVar9 < 1) {
            return;
          }
          do {
            *pbVar4 = (*pbVar4 & 7) + *(char *)(param_2 + 6);
            pbVar4 = pbVar4 + 1;
            uVar9 = uVar9 - 1;
          } while (uVar9 != 0);
          return;
        }
        iVar10 = 0;
        if ((int)uVar9 < 1) {
          return;
        }
        break;
      }
      if (param_3 == 3) {
        uVar6 = *(ushort *)((int)pvVar3 + 2) - 4;
        uVar9 = puVar7[1] - 4;
        if ((int)uVar6 < (int)(puVar7[1] - 4)) {
          uVar9 = uVar6;
        }
        pbVar5 = (byte *)((int)pvVar3 + 4);
        pbVar8 = pbVar5;
        for (uVar6 = uVar9 >> 2; puVar7 = puVar7 + 2, uVar6 != 0; uVar6 = uVar6 - 1) {
          *(undefined4 *)pbVar8 = *(undefined4 *)puVar7;
          pbVar8 = pbVar8 + 4;
        }
        for (uVar6 = uVar9 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
          *pbVar8 = (byte)*puVar7;
          puVar7 = (ushort *)((int)puVar7 + 1);
          pbVar8 = pbVar8 + 1;
        }
        if ((int)uVar9 < 1) {
          return;
        }
        do {
          *pbVar5 = (*pbVar5 & 7) + *(char *)(param_2 + 6);
          pbVar5 = pbVar5 + 1;
          uVar9 = uVar9 - 1;
        } while (uVar9 != 0);
        return;
      }
    }
    puVar7 = (ushort *)((int)puVar7 + (uint)puVar7[1]);
    uVar1 = *puVar7;
  } while( true );
  while( true ) {
    pbVar8 = pbVar8 + 1;
    uVar9 = uVar9 - 1;
    iVar10 = iVar10 + 1;
    if ((int)uVar9 < 1) break;
    if ((*pbVar8 & 0xf8) == *(byte *)(param_2 + 7)) break;
  }
  if (((int)uVar9 < 1) || (bVar2 = *(byte *)(iVar10 + 4 + (int)pvVar3) & 0xf8, bVar2 < 0x10)) {
    return;
  }
  *(byte *)(param_2 + 6) = bVar2;
  return;
}

/* 10005d60  FUN_10005d60  (call target) */
void __cdecl FUN_10005d60(ushort *param_1,ushort *param_2,int param_3)

{
  byte bVar1;
  bool bVar2;
  ushort *puVar3;
  char *pcVar4;
  int iVar5;
  byte *pbVar6;
  undefined **ppuVar7;
  uint uVar8;
  byte *pbVar9;
  char *pcVar10;
  bool bVar11;
  bool bVar12;
  uint local_28;
  int local_24;
  uint local_20;
  int local_1c;
  uint local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  int local_4;
  
  local_20 = (uint)*param_2;
  local_24 = -1;
  bVar2 = false;
  bVar12 = false;
LAB_10005d84:
  puVar3 = param_1;
LAB_10005d88:
  do {
    if (bVar12 == true) {
      FUN_100070e0((int)param_2,&local_20,0xf);
      local_18 = local_18 & 0xfffff7ff;
    }
    puVar3 = (ushort *)FUN_100067d0((char *)puVar3,&DAT_1001bc08);
    if (puVar3 == (ushort *)0x0) {
      return;
    }
    pbVar9 = &DAT_1001b968;
    pcVar4 = &DAT_1001bc08;
    do {
      bVar1 = *pcVar4;
      bVar11 = bVar1 < *pbVar9;
      if (bVar1 != *pbVar9) {
LAB_10005e04:
        iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
        goto LAB_10005e09;
      }
      if (bVar1 == 0) break;
      bVar1 = pcVar4[1];
      bVar11 = bVar1 < pbVar9[1];
      if (bVar1 != pbVar9[1]) goto LAB_10005e04;
      pcVar4 = pcVar4 + 2;
      pbVar9 = pbVar9 + 2;
    } while (bVar1 != 0);
    iVar5 = 0;
LAB_10005e09:
    if (iVar5 == 0) {
      if ((local_24 != -1) && (local_24 == DAT_1001bc74)) {
        return;
      }
      puVar3 = (ushort *)FUN_10006830((char *)puVar3,&local_24);
      if (puVar3 == (ushort *)0x0) {
        return;
      }
    }
  } while ((local_24 != -1) && (DAT_1001bc74 != local_24));
  pbVar9 = &DAT_1001b960;
  pcVar4 = &DAT_1001bc08;
  do {
    bVar1 = *pcVar4;
    bVar11 = bVar1 < *pbVar9;
    if (bVar1 != *pbVar9) {
LAB_10005e82:
      iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
      goto LAB_10005e87;
    }
    if (bVar1 == 0) break;
    bVar1 = pcVar4[1];
    bVar11 = bVar1 < pbVar9[1];
    if (bVar1 != pbVar9[1]) goto LAB_10005e82;
    pcVar4 = pcVar4 + 2;
    pbVar9 = pbVar9 + 2;
  } while (bVar1 != 0);
  iVar5 = 0;
LAB_10005e87:
  if (iVar5 == 0) {
    puVar3 = (ushort *)FUN_10006830((char *)puVar3,&local_1c);
    if (puVar3 == (ushort *)0x0) {
      return;
    }
    local_1c = local_1c + DAT_1003d1e4;
    local_18 = 0x800;
    bVar2 = false;
    bVar12 = true;
    goto LAB_10005d88;
  }
  pbVar9 = &DAT_1001b958;
  pcVar4 = &DAT_1001bc08;
  do {
    bVar1 = *pcVar4;
    bVar11 = bVar1 < *pbVar9;
    if (bVar1 != *pbVar9) {
LAB_10005efb:
      iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
      goto LAB_10005f00;
    }
    if (bVar1 == 0) break;
    bVar1 = pcVar4[1];
    bVar11 = bVar1 < pbVar9[1];
    if (bVar1 != pbVar9[1]) goto LAB_10005efb;
    pcVar4 = pcVar4 + 2;
    pbVar9 = pbVar9 + 2;
  } while (bVar1 != 0);
  iVar5 = 0;
LAB_10005f00:
  if (iVar5 == 0) {
    puVar3 = (ushort *)FUN_10006830((char *)puVar3,&local_1c);
    if (puVar3 == (ushort *)0x0) {
      return;
    }
    local_1c = local_1c + DAT_1003d1e4;
    local_18 = 0x800;
    bVar2 = false;
    bVar12 = true;
    goto LAB_10005d88;
  }
  pbVar9 = &DAT_1001b950;
  pcVar4 = &DAT_1001bc08;
  do {
    bVar1 = *pcVar4;
    bVar11 = bVar1 < *pbVar9;
    if (bVar1 != *pbVar9) {
LAB_10005f74:
      iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
      goto LAB_10005f79;
    }
    if (bVar1 == 0) break;
    bVar1 = pcVar4[1];
    bVar11 = bVar1 < pbVar9[1];
    if (bVar1 != pbVar9[1]) goto LAB_10005f74;
    pcVar4 = pcVar4 + 2;
    pbVar9 = pbVar9 + 2;
  } while (bVar1 != 0);
  iVar5 = 0;
LAB_10005f79:
  if (iVar5 == 0) {
    puVar3 = (ushort *)FUN_10006830((char *)puVar3,&local_1c);
    if (puVar3 == (ushort *)0x0) {
      return;
    }
    local_1c = local_1c + DAT_1003d1e4;
    local_18 = 0x800;
    bVar2 = true;
    bVar12 = true;
    goto LAB_10005d88;
  }
  if (bVar12) {
    pcVar10 = s_Type__1001b948;
    pcVar4 = &DAT_1001bc08;
    do {
      bVar1 = *pcVar4;
      bVar11 = bVar1 < (byte)*pcVar10;
      if (bVar1 != *pcVar10) {
LAB_10005ffa:
        iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
        goto LAB_10005fff;
      }
      if (bVar1 == 0) break;
      bVar1 = pcVar4[1];
      bVar11 = bVar1 < (byte)pcVar10[1];
      if (bVar1 != pcVar10[1]) goto LAB_10005ffa;
      pcVar4 = pcVar4 + 2;
      pcVar10 = pcVar10 + 2;
    } while (bVar1 != 0);
    iVar5 = 0;
LAB_10005fff:
    if (iVar5 == 0) goto code_r0x10006007;
  }
  if (bVar12) {
    pbVar9 = &DAT_1001b940;
    pcVar4 = &DAT_1001bc08;
    do {
      bVar1 = *pcVar4;
      bVar11 = bVar1 < *pbVar9;
      if (bVar1 != *pbVar9) {
LAB_1000615c:
        iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
        goto LAB_10006161;
      }
      if (bVar1 == 0) break;
      bVar1 = pcVar4[1];
      bVar11 = bVar1 < pbVar9[1];
      if (bVar1 != pbVar9[1]) goto LAB_1000615c;
      pcVar4 = pcVar4 + 2;
      pbVar9 = pbVar9 + 2;
    } while (bVar1 != 0);
    iVar5 = 0;
LAB_10006161:
    if (iVar5 == 0) {
      pcVar4 = (char *)FUN_10006830((char *)puVar3,&local_14);
      if (pcVar4 == (char *)0x0) {
        return;
      }
      puVar3 = (ushort *)FUN_10006830(pcVar4,&local_10);
      if (puVar3 == (ushort *)0x0) {
        return;
      }
      local_10 = local_10 + DAT_1003d1ec;
      local_14 = local_14 + DAT_1003d1e0;
      goto LAB_10005d88;
    }
    pcVar10 = s_Size__1001b938;
    pcVar4 = &DAT_1001bc08;
    do {
      bVar1 = *pcVar4;
      bVar11 = bVar1 < (byte)*pcVar10;
      if (bVar1 != *pcVar10) {
LAB_100061fd:
        iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
        goto LAB_10006202;
      }
      if (bVar1 == 0) break;
      bVar1 = pcVar4[1];
      bVar11 = bVar1 < (byte)pcVar10[1];
      if (bVar1 != pcVar10[1]) goto LAB_100061fd;
      pcVar4 = pcVar4 + 2;
      pcVar10 = pcVar10 + 2;
    } while (bVar1 != 0);
    iVar5 = 0;
LAB_10006202:
    if (iVar5 == 0) {
      pcVar4 = (char *)FUN_10006830((char *)puVar3,&local_c);
      if (pcVar4 == (char *)0x0) {
        return;
      }
      if (bVar2) {
        pcVar4 = (char *)FUN_10006830(pcVar4,&local_4);
        if (pcVar4 == (char *)0x0) {
          return;
        }
      }
      else {
        local_4 = 0;
      }
      puVar3 = (ushort *)FUN_10006830(pcVar4,&local_8);
      if (puVar3 == (ushort *)0x0) {
        return;
      }
      goto LAB_10005d88;
    }
  }
  pbVar9 = &DAT_1001b930;
  pcVar4 = &DAT_1001bc08;
  do {
    bVar1 = *pcVar4;
    bVar12 = bVar1 < *pbVar9;
    if (bVar1 != *pbVar9) {
LAB_1000629f:
      iVar5 = (1 - (uint)bVar12) - (uint)(bVar12 != 0);
      goto LAB_100062a4;
    }
    if (bVar1 == 0) break;
    bVar1 = pcVar4[1];
    bVar12 = bVar1 < pbVar9[1];
    if (bVar1 != pbVar9[1]) goto LAB_1000629f;
    pcVar4 = pcVar4 + 2;
    pbVar9 = pbVar9 + 2;
  } while (bVar1 != 0);
  iVar5 = 0;
LAB_100062a4:
  if (iVar5 == 0) {
    bVar2 = false;
    bVar12 = false;
    param_2[4] = 0;
    param_2[5] = 0;
    pcVar4 = (char *)FUN_100067d0((char *)puVar3,&DAT_1001bc08);
    if (pcVar4 == (char *)0x0) {
      return;
    }
    pbVar9 = &DAT_1001b92c;
    pcVar10 = &DAT_1001bc08;
    do {
      bVar1 = *pcVar10;
      bVar11 = bVar1 < *pbVar9;
      if (bVar1 != *pbVar9) {
LAB_10006303:
        iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
        goto LAB_10006308;
      }
      if (bVar1 == 0) break;
      bVar1 = pcVar10[1];
      bVar11 = bVar1 < pbVar9[1];
      if (bVar1 != pbVar9[1]) goto LAB_10006303;
      pcVar10 = pcVar10 + 2;
      pbVar9 = pbVar9 + 2;
    } while (bVar1 != 0);
    iVar5 = 0;
LAB_10006308:
    if (iVar5 != 0) {
      return;
    }
    puVar3 = (ushort *)FUN_100067d0(pcVar4,&DAT_1001bc08);
    if (puVar3 == (ushort *)0x0) {
      return;
    }
    pbVar9 = &DAT_1001b928;
    pcVar4 = &DAT_1001bc08;
    do {
      bVar1 = *pcVar4;
      bVar11 = bVar1 < *pbVar9;
      if (bVar1 != *pbVar9) {
LAB_10006356:
        iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
        goto joined_r0x1000635d;
      }
      if (bVar1 == 0) break;
      bVar1 = pcVar4[1];
      bVar11 = bVar1 < pbVar9[1];
      if (bVar1 != pbVar9[1]) goto LAB_10006356;
      pcVar4 = pcVar4 + 2;
      pbVar9 = pbVar9 + 2;
    } while (bVar1 != 0);
    iVar5 = 0;
joined_r0x1000635d:
    if (iVar5 != 0) {
      local_28 = 0;
      ppuVar7 = &PTR_DAT_1001b728;
      do {
        pbVar9 = *ppuVar7;
        pcVar4 = &DAT_1001bc08;
        do {
          bVar1 = *pcVar4;
          bVar11 = bVar1 < *pbVar9;
          if (bVar1 != *pbVar9) {
LAB_1000639b:
            iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
            goto LAB_100063a0;
          }
          if (bVar1 == 0) break;
          bVar1 = pcVar4[1];
          bVar11 = bVar1 < pbVar9[1];
          if (bVar1 != pbVar9[1]) goto LAB_1000639b;
          pcVar4 = pcVar4 + 2;
          pbVar9 = pbVar9 + 2;
        } while (bVar1 != 0);
        iVar5 = 0;
LAB_100063a0:
        if (iVar5 == 0) {
          if (*(uint *)(param_2 + 4) == 0) {
            *(byte *)((int)param_2 + 7) = ((byte)local_28 + 2) * '\b';
          }
          *(uint *)(param_2 + 4) = 1 << ((byte)local_28 & 0x1f) | *(uint *)(param_2 + 4);
          break;
        }
        ppuVar7 = ppuVar7 + 1;
        local_28 = local_28 + 1;
      } while ((int)ppuVar7 < 0x1001b77c);
      if (local_28 == 0x15) {
        return;
      }
      puVar3 = (ushort *)FUN_100067d0((char *)puVar3,&DAT_1001bc08);
      if (puVar3 == (ushort *)0x0) {
        return;
      }
      pbVar9 = &DAT_1001b928;
      pcVar4 = &DAT_1001bc08;
      do {
        bVar1 = *pcVar4;
        bVar11 = bVar1 < *pbVar9;
        if (bVar1 != *pbVar9) {
LAB_10006433:
          iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
          goto joined_r0x1000635d;
        }
        if (bVar1 == 0) break;
        bVar1 = pcVar4[1];
        bVar11 = bVar1 < pbVar9[1];
        if (bVar1 != pbVar9[1]) goto LAB_10006433;
        pcVar4 = pcVar4 + 2;
        pbVar9 = pbVar9 + 2;
      } while (bVar1 != 0);
      iVar5 = 0;
      goto joined_r0x1000635d;
    }
  }
  else {
    pbVar9 = &DAT_1001b920;
    pcVar4 = &DAT_1001bc08;
    do {
      bVar1 = *pcVar4;
      bVar12 = bVar1 < *pbVar9;
      if (bVar1 != *pbVar9) {
LAB_10006473:
        iVar5 = (1 - (uint)bVar12) - (uint)(bVar12 != 0);
        goto LAB_10006478;
      }
      if (bVar1 == 0) break;
      bVar1 = pcVar4[1];
      bVar12 = bVar1 < pbVar9[1];
      if (bVar1 != pbVar9[1]) goto LAB_10006473;
      pcVar4 = pcVar4 + 2;
      pbVar9 = pbVar9 + 2;
    } while (bVar1 != 0);
    iVar5 = 0;
LAB_10006478:
    if (iVar5 == 0) {
      uVar8 = 0;
      param_1 = (ushort *)0x0;
      bVar2 = false;
      bVar12 = false;
      pcVar4 = (char *)FUN_100067d0((char *)puVar3,&DAT_1001bc08);
      if (pcVar4 == (char *)0x0) {
        return;
      }
      pbVar9 = &DAT_1001b92c;
      pcVar10 = &DAT_1001bc08;
      do {
        bVar1 = *pcVar10;
        bVar11 = bVar1 < *pbVar9;
        if (bVar1 != *pbVar9) {
LAB_100064d4:
          iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
          goto LAB_100064d9;
        }
        if (bVar1 == 0) break;
        bVar1 = pcVar10[1];
        bVar11 = bVar1 < pbVar9[1];
        if (bVar1 != pbVar9[1]) goto LAB_100064d4;
        pcVar10 = pcVar10 + 2;
        pbVar9 = pbVar9 + 2;
      } while (bVar1 != 0);
      iVar5 = 0;
LAB_100064d9:
      if (iVar5 != 0) {
        return;
      }
      puVar3 = (ushort *)FUN_100067d0(pcVar4,&DAT_1001bc08);
      if (puVar3 == (ushort *)0x0) {
        return;
      }
      pbVar9 = &DAT_1001b928;
      pcVar4 = &DAT_1001bc08;
      do {
        bVar1 = *pcVar4;
        bVar11 = bVar1 < *pbVar9;
        if (bVar1 != *pbVar9) {
LAB_10006527:
          iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
          goto joined_r0x1000652e;
        }
        if (bVar1 == 0) break;
        bVar1 = pcVar4[1];
        bVar11 = bVar1 < pbVar9[1];
        if (bVar1 != pbVar9[1]) goto LAB_10006527;
        pcVar4 = pcVar4 + 2;
        pbVar9 = pbVar9 + 2;
      } while (bVar1 != 0);
      iVar5 = 0;
joined_r0x1000652e:
      if (iVar5 != 0) {
        if (param_1 == (ushort *)0x0) {
          FUN_10006830(&DAT_1001bc08,(int *)&param_1);
        }
        else {
          local_28 = 0;
          ppuVar7 = &PTR_DAT_1001b728;
          do {
            pbVar9 = *ppuVar7;
            pcVar4 = &DAT_1001bc08;
            do {
              bVar1 = *pcVar4;
              bVar11 = bVar1 < *pbVar9;
              if (bVar1 != *pbVar9) {
LAB_1000658d:
                iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
                goto LAB_10006592;
              }
              if (bVar1 == 0) break;
              bVar1 = pcVar4[1];
              bVar11 = bVar1 < pbVar9[1];
              if (bVar1 != pbVar9[1]) goto LAB_1000658d;
              pcVar4 = pcVar4 + 2;
              pbVar9 = pbVar9 + 2;
            } while (bVar1 != 0);
            iVar5 = 0;
LAB_10006592:
            if (iVar5 == 0) {
              uVar8 = uVar8 | 1 << ((byte)local_28 & 0x1f);
              break;
            }
            ppuVar7 = ppuVar7 + 1;
            local_28 = local_28 + 1;
          } while ((int)ppuVar7 < 0x1001b77c);
        }
        if (local_28 == 0x15) {
          return;
        }
        puVar3 = (ushort *)FUN_100067d0((char *)puVar3,&DAT_1001bc08);
        if (puVar3 == (ushort *)0x0) goto LAB_10006613;
        pbVar9 = &DAT_1001b928;
        pcVar4 = &DAT_1001bc08;
        do {
          bVar1 = *pcVar4;
          bVar11 = bVar1 < *pbVar9;
          if (bVar1 != *pbVar9) {
LAB_10006606:
            iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
            goto joined_r0x1000652e;
          }
          if (bVar1 == 0) break;
          bVar1 = pcVar4[1];
          bVar11 = bVar1 < pbVar9[1];
          if (bVar1 != pbVar9[1]) goto LAB_10006606;
          pcVar4 = pcVar4 + 2;
          pbVar9 = pbVar9 + 2;
        } while (bVar1 != 0);
        iVar5 = 0;
        goto joined_r0x1000652e;
      }
LAB_10006613:
      if (uVar8 == 0) {
        DAT_1001bc08 = '\0';
        return;
      }
      iVar5 = DecodeCollisionHulls((int)param_2,param_3,param_1,uVar8);
      if (iVar5 != 0) {
        return;
      }
    }
    else {
      pbVar9 = &DAT_1001b918;
      pcVar4 = &DAT_1001bc08;
      do {
        bVar1 = *pcVar4;
        bVar12 = bVar1 < *pbVar9;
        if (bVar1 != *pbVar9) {
LAB_1000666e:
          iVar5 = (1 - (uint)bVar12) - (uint)(bVar12 != 0);
          goto LAB_10006673;
        }
        if (bVar1 == 0) break;
        bVar1 = pcVar4[1];
        bVar12 = bVar1 < pbVar9[1];
        if (bVar1 != pbVar9[1]) goto LAB_1000666e;
        pcVar4 = pcVar4 + 2;
        pbVar9 = pbVar9 + 2;
      } while (bVar1 != 0);
      iVar5 = 0;
LAB_10006673:
      if (iVar5 != 0) {
        return;
      }
      bVar2 = false;
      bVar12 = false;
      param_2[0x48] = 0;
      param_2[0x49] = 0;
      pcVar4 = (char *)FUN_100067d0((char *)puVar3,&DAT_1001bc08);
      if (pcVar4 == (char *)0x0) {
        return;
      }
      pbVar9 = &DAT_1001b92c;
      pcVar10 = &DAT_1001bc08;
      do {
        bVar1 = *pcVar10;
        bVar11 = bVar1 < *pbVar9;
        if (bVar1 != *pbVar9) {
LAB_100066d5:
          iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
          goto LAB_100066da;
        }
        if (bVar1 == 0) break;
        bVar1 = pcVar10[1];
        bVar11 = bVar1 < pbVar9[1];
        if (bVar1 != pbVar9[1]) goto LAB_100066d5;
        pcVar10 = pcVar10 + 2;
        pbVar9 = pbVar9 + 2;
      } while (bVar1 != 0);
      iVar5 = 0;
LAB_100066da:
      if (iVar5 != 0) {
        return;
      }
      puVar3 = (ushort *)FUN_100067d0(pcVar4,&DAT_1001bc08);
      if (puVar3 == (ushort *)0x0) {
        return;
      }
      pbVar9 = &DAT_1001b928;
      pcVar4 = &DAT_1001bc08;
      do {
        bVar1 = *pcVar4;
        bVar11 = bVar1 < *pbVar9;
        if (bVar1 != *pbVar9) {
LAB_10006728:
          iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
          goto joined_r0x1000672f;
        }
        if (bVar1 == 0) break;
        bVar1 = pcVar4[1];
        bVar11 = bVar1 < pbVar9[1];
        if (bVar1 != pbVar9[1]) goto LAB_10006728;
        pcVar4 = pcVar4 + 2;
        pbVar9 = pbVar9 + 2;
      } while (bVar1 != 0);
      iVar5 = 0;
joined_r0x1000672f:
      if (iVar5 != 0) {
        local_28 = atoi(&DAT_1001bc08);
        if ((int)local_28 < 0) {
          return;
        }
        if (0x13 < (int)local_28) {
          return;
        }
        *(uint *)(param_2 + 0x48) = *(uint *)(param_2 + 0x48) | 1 << ((byte)local_28 & 0x1f);
        puVar3 = (ushort *)FUN_100067d0((char *)puVar3,&DAT_1001bc08);
        if (puVar3 == (ushort *)0x0) {
          return;
        }
        pbVar9 = &DAT_1001b928;
        pcVar4 = &DAT_1001bc08;
        do {
          bVar1 = *pcVar4;
          bVar11 = bVar1 < *pbVar9;
          if (bVar1 != *pbVar9) {
LAB_100067ad:
            iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
            goto joined_r0x1000672f;
          }
          if (bVar1 == 0) break;
          bVar1 = pcVar4[1];
          bVar11 = bVar1 < pbVar9[1];
          if (bVar1 != pbVar9[1]) goto LAB_100067ad;
          pcVar4 = pcVar4 + 2;
          pbVar9 = pbVar9 + 2;
        } while (bVar1 != 0);
        iVar5 = 0;
        goto joined_r0x1000672f;
      }
    }
  }
  goto LAB_10005d88;
code_r0x10006007:
  param_1 = (ushort *)FUN_100067d0((char *)puVar3,&DAT_1001bc08);
  if (param_1 == (ushort *)0x0) {
    return;
  }
  local_18 = local_18 & 0xfffff8ff;
  pcVar4 = &DAT_1001bc08;
  if (DAT_1001bc08 == '+') {
    local_18 = local_18 | 0x100;
    pcVar4 = &DAT_1001bc09;
  }
  else if (DAT_1001bc08 == '-') {
    local_18 = local_18 | 0x200;
    pcVar4 = &DAT_1001bc09;
  }
  else {
    local_18 = local_18 | 0x400;
  }
  local_28 = 0;
  ppuVar7 = &PTR_DAT_1001b700;
  do {
    pbVar9 = *ppuVar7;
    pbVar6 = (byte *)pcVar4;
    do {
      bVar1 = *pbVar6;
      bVar11 = bVar1 < *pbVar9;
      if (bVar1 != *pbVar9) {
LAB_1000609f:
        iVar5 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
        goto LAB_100060a4;
      }
      if (bVar1 == 0) break;
      bVar1 = pbVar6[1];
      bVar11 = bVar1 < pbVar9[1];
      if (bVar1 != pbVar9[1]) goto LAB_1000609f;
      pbVar6 = pbVar6 + 2;
      pbVar9 = pbVar9 + 2;
    } while (bVar1 != 0);
    iVar5 = 0;
LAB_100060a4:
    if (iVar5 == 0) {
      local_18 = local_18 & 0xffffff00 | local_28;
      break;
    }
    ppuVar7 = ppuVar7 + 1;
    local_28 = local_28 + 1;
  } while ((int)ppuVar7 < 0x1001b728);
  if (local_28 == 10) {
    return;
  }
  if (bVar2) {
    if ((local_18 & 0xff) == 7) {
      local_18 = local_18 & 0xffffff0a | 10;
    }
    else if ((local_18 & 0xff) == 8) {
      local_18 = local_18 & 0xffffff0b | 0xb;
    }
  }
  goto LAB_10005d84;
}

/* 100067d0  FUN_100067d0  (call target) */
uint __cdecl FUN_100067d0(char *param_1,char *param_2)

{
  char cVar1;
  char *pcVar2;
  
  if ((param_1 == (char *)0x0) || (param_2 == (char *)0x0)) {
    return 0;
  }
  cVar1 = *param_1;
  while ((pcVar2 = param_1 + 1, cVar1 != '\0' && ((cVar1 < '!' || (cVar1 == ';'))))) {
    if (cVar1 == ';') {
      cVar1 = *pcVar2;
      pcVar2 = param_1 + 2;
      while (((cVar1 != '\0' && (cVar1 != '\r')) && (cVar1 != '\n'))) {
        cVar1 = *pcVar2;
        pcVar2 = pcVar2 + 1;
      }
    }
    param_1 = pcVar2;
    cVar1 = *pcVar2;
  }
  while (' ' < cVar1) {
    *param_2 = cVar1;
    param_2 = param_2 + 1;
    cVar1 = *pcVar2;
    pcVar2 = pcVar2 + 1;
  }
  *param_2 = '\0';
  return -(uint)(cVar1 != '\0') & (uint)pcVar2;
}

/* 10006830  FUN_10006830  (call target) */
uint __cdecl FUN_10006830(char *param_1,int *param_2)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  
  if ((param_1 != (char *)0x0) && (param_2 != (int *)0x0)) {
    cVar1 = *param_1;
    while ((pcVar3 = param_1 + 1, cVar1 != '\0' && ((cVar1 < '!' || (cVar1 == ';'))))) {
      if (cVar1 == ';') {
        cVar1 = *pcVar3;
        pcVar3 = param_1 + 2;
        while (((cVar1 != '\0' && (cVar1 != '\r')) && (cVar1 != '\n'))) {
          cVar1 = *pcVar3;
          pcVar3 = pcVar3 + 1;
        }
      }
      param_1 = pcVar3;
      cVar1 = *pcVar3;
    }
    if (('/' < *param_1) && (*param_1 < ':')) {
      iVar2 = atoi(param_1);
      *param_2 = iVar2;
      cVar1 = *pcVar3;
      pcVar3 = param_1 + 2;
      while ((cVar1 != '\0' && (' ' < cVar1))) {
        cVar1 = *pcVar3;
        pcVar3 = pcVar3 + 1;
      }
      return -(uint)(cVar1 != '\0') & (uint)pcVar3;
    }
  }
  return 0;
}

/* 100068b0  DecodeCollisionHulls  (inferred) */
undefined4 __cdecl DecodeCollisionHulls(int param_1,int param_2,ushort *param_3,uint param_4)

{
  int *piVar1;
  byte bVar2;
  ushort uVar3;
  bool bVar4;
  ushort *puVar5;
  ushort uVar6;
  ushort uVar7;
  ushort *puVar8;
  ushort *puVar9;
  ushort *puVar10;
  ushort *puVar11;
  void *_Memory;
  undefined4 *_Memory_00;
  ushort *_Memory_01;
  undefined4 *_Memory_02;
  uint uVar12;
  short *psVar13;
  undefined2 *puVar14;
  undefined4 *puVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  ushort *puVar19;
  int iVar20;
  ushort *puVar21;
  ushort uVar22;
  short sVar23;
  longlong lVar24;
  short *local_50;
  undefined4 local_38;
  int local_34;
  int local_2c;
  int local_28;
  int local_24;
  int local_20;
  undefined4 local_18 [6];
  
  puVar5 = param_3;
  puVar8 = FUN_10005ad0(param_2,0);
  puVar9 = FUN_10005ad0(param_2,1);
  puVar10 = FUN_10005ad0(param_2,2);
  puVar11 = FUN_10005ad0(param_2,8);
  sVar23 = 8;
  uVar6 = 1;
  if (puVar11 != (ushort *)0x0) {
    uVar6 = puVar11[3];
  }
  if (puVar8 != (ushort *)0x0) {
    uVar6 = puVar8[3];
    sVar23 = puVar8[2] + 8;
  }
  if ((((puVar9 == (ushort *)0x0) || (puVar10 == (ushort *)0x0)) || (puVar11 == (ushort *)0x0)) ||
     ((int)(short)uVar6 < (int)param_3)) {
    return 0xffffffff;
  }
  iVar20 = (int)sVar23;
  _Memory = malloc(iVar20 * 8);
  _Memory_00 = malloc(iVar20 * 0xc);
  _Memory_01 = malloc((uint)puVar9[2] << 2);
  _Memory_02 = malloc((uint)puVar10[2] * 6);
  puVar21 = puVar8 + 4;
  if (sVar23 < 9) {
    puVar21 = param_3;
  }
  uVar12 = 0;
  puVar14 = (undefined2 *)((int)_Memory + 4);
  do {
    puVar14[-2] = 1;
    puVar14[-1] = (short)((uVar12 & 4) << 0xc);
    *puVar14 = (short)((uVar12 & 2) << 0xd);
    puVar14[1] = (short)((uVar12 & 1) << 0xe);
    uVar12 = uVar12 + 1;
    puVar14 = puVar14 + 4;
  } while ((int)uVar12 < 8);
  iVar17 = iVar20 + -8;
  if (0 < iVar17) {
    puVar15 = (undefined4 *)((int)_Memory + 0x42);
    do {
      *(ushort *)((int)puVar15 + -2) = (byte)*puVar21 & 7;
      if ((*puVar21 & 0x8000) == 0) {
        *puVar15 = *(undefined4 *)(puVar21 + 1);
        *(ushort *)(puVar15 + 1) = puVar21[3];
      }
      else {
        *puVar15 = *(undefined4 *)(puVar21 + (int)param_3 * 3 + -2);
        *(ushort *)(puVar15 + 1) = (puVar21 + (int)param_3 * 3 + -2)[2];
        puVar21 = puVar21 + (uint)puVar8[3] * 3 + -3;
      }
      puVar21 = puVar21 + 4;
      puVar15 = puVar15 + 2;
      iVar17 = iVar17 + -1;
    } while (iVar17 != 0);
  }
  do {
    bVar4 = false;
    if (0 < iVar20) {
      psVar13 = (short *)((int)_Memory + 2);
      local_50 = (short *)iVar20;
      do {
        if (psVar13[-1] == 2) {
          iVar17 = (int)*psVar13;
          if ((*(short *)((int)_Memory + iVar17 * 8) == 2) ||
             (iVar18 = (int)psVar13[1], *(short *)((int)_Memory + iVar18 * 8) == 2)) {
            bVar4 = true;
          }
          else {
            uVar12 = (uint)*(byte *)((int)psVar13 + 5);
            bVar2 = *(byte *)(psVar13 + 2);
            psVar13[-1] = 1;
            if (*(byte *)((int)psVar13 + 5) == 0) {
              uVar12 = 1;
            }
            *psVar13 = (short)((int)(((int)*(short *)((int)_Memory + iVar18 * 8 + 2) -
                                     (int)*(short *)((int)_Memory + iVar17 * 8 + 2)) * uVar12) >>
                              (bVar2 & 0x1f)) + *(short *)((int)_Memory + iVar17 * 8 + 2);
            psVar13[1] = (short)((int)(((int)*(short *)((int)_Memory + iVar18 * 8 + 4) -
                                       (int)*(short *)((int)_Memory + iVar17 * 8 + 4)) * uVar12) >>
                                (bVar2 & 0x1f)) + *(short *)((int)_Memory + iVar17 * 8 + 4);
            sVar23 = *(short *)((int)_Memory + iVar17 * 8 + 6);
            psVar13[2] = (short)((int)(((int)*(short *)((int)_Memory + iVar18 * 8 + 6) - (int)sVar23
                                       ) * uVar12) >> (bVar2 & 0x1f)) + sVar23;
          }
        }
        psVar13 = psVar13 + 4;
        local_50 = (short *)((int)local_50 + -1);
      } while (local_50 != (short *)0x0);
    }
  } while (bVar4);
  param_3 = (ushort *)0x10;
  uVar6 = puVar11[2];
  do {
    if (param_4 == 0) {
      free(_Memory);
      free(_Memory_00);
      free(_Memory_01);
      free(_Memory_02);
      return 0;
    }
    if ((param_4 & 1) != 0) {
      iVar17 = 0;
      local_2c = 0;
      local_28 = 0;
      local_24 = 0;
      local_20 = 0;
      puVar8 = puVar10 + 3;
      local_34 = 0;
      if (puVar10[2] != 0) {
        do {
          if ((((*puVar8 & 0x1800) == 0) && (2 < (byte)*puVar8)) &&
             ((*(byte *)((int)puVar11 + (uint)puVar8[1] + ((int)puVar5 + -1) * (uint)uVar6 + 7) &
              0xf8) == (byte)param_3)) {
            local_50 = (short *)0x0;
            if ((byte)*puVar8 != 0) {
              puVar21 = puVar8 + 2;
              do {
                iVar18 = 0;
                local_38 = CONCAT22(puVar9[(*puVar21 & 0x7fff) * 2 + 4],
                                    puVar9[(*puVar21 & 0x7fff) * 2 + 3]);
                if (0 < iVar17) {
                  puVar19 = _Memory_01;
                  do {
                    if ((*puVar19 == puVar9[(*puVar21 & 0x7fff) * 2 + 3]) &&
                       (puVar19[1] == puVar9[(*puVar21 & 0x7fff) * 2 + 4])) break;
                    iVar18 = iVar18 + 1;
                    puVar19 = puVar19 + 2;
                  } while (iVar18 < iVar17);
                }
                if (iVar18 == iVar17) {
                  *(undefined4 *)(_Memory_01 + iVar18 * 2) = local_38;
                  iVar17 = local_24 + 1;
                  local_24 = iVar17;
                }
                local_50 = (short *)((int)local_50 + 1);
                puVar21 = puVar21 + 1;
              } while ((int)local_50 < (int)(uint)(byte)*puVar8);
            }
            uVar12 = (uint)puVar8[2];
            if ((puVar8[2] & 0x8000) == 0) {
              uVar22 = puVar9[uVar12 * 2 + 3];
              uVar7 = puVar9[uVar12 * 2 + 4];
            }
            else {
              uVar22 = puVar9[(uVar12 & 0x7fff) * 2 + 4];
              uVar7 = puVar9[(uVar12 & 0x7fff) * 2 + 3];
            }
            uVar3 = puVar8[3];
            if ((uVar3 & 0x8000) == 0) {
              uVar3 = puVar9[(uint)uVar3 * 2 + 4];
            }
            else {
              uVar3 = puVar9[(uVar3 & 0x7fff) * 2 + 3];
            }
            puVar21 = (ushort *)((int)_Memory_02 + local_20 * 6);
            *puVar21 = uVar7;
            puVar21[1] = uVar22;
            puVar21[2] = uVar3;
            local_20 = local_20 + 1;
            iVar17 = local_24;
          }
          local_34 = local_34 + 1;
          puVar8 = puVar8 + (byte)*puVar8 + 2;
        } while (local_34 < (int)(uint)puVar10[2]);
      }
      iVar18 = 0;
      uVar12 = 0;
      if (0 < iVar20) {
        local_50 = (short *)((int)_Memory + 4);
        do {
          iVar16 = 0;
          if (0 < iVar17) {
            puVar8 = _Memory_01;
LAB_10006d10:
            if ((*puVar8 != uVar12) && (puVar8[1] != uVar12)) goto code_r0x10006d23;
            piVar1 = _Memory_00 + iVar18 * 3;
            lVar24 = ftol((float10)(int)local_50[-1] * (float10)*(int *)(param_2 + 0x1a) *
                          (float10)-6.103515625e-05);
            *piVar1 = *(int *)(param_2 + 0x26) - (int)lVar24;
            lVar24 = ftol((float10)(int)*local_50 * (float10)*(int *)(param_2 + 0x1e) *
                          (float10)-6.103515625e-05);
            piVar1[1] = *(int *)(param_2 + 0x2a) - (int)lVar24;
            lVar24 = ftol((float10)(int)local_50[1] * (float10)*(int *)(param_2 + 0x22) *
                          (float10)-6.103515625e-05);
            piVar1[2] = *(int *)(param_2 + 0x2e) - (int)lVar24;
            iVar17 = 0;
            uVar22 = (ushort)iVar18;
            if (0 < local_24) {
              puVar8 = _Memory_01;
              do {
                if (*puVar8 == uVar12) {
                  *puVar8 = uVar22;
                }
                if (puVar8[1] == uVar12) {
                  puVar8[1] = uVar22;
                }
                iVar17 = iVar17 + 1;
                puVar8 = puVar8 + 2;
              } while (iVar17 < local_24);
            }
            iVar17 = 0;
            if (0 < local_20) {
              puVar8 = (ushort *)(_Memory_02 + 1);
              do {
                if (puVar8[-2] == uVar12) {
                  puVar8[-2] = uVar22;
                }
                if (puVar8[-1] == uVar12) {
                  puVar8[-1] = uVar22;
                }
                if (*puVar8 == uVar12) {
                  *puVar8 = uVar22;
                }
                iVar17 = iVar17 + 1;
                puVar8 = puVar8 + 3;
              } while (iVar17 < local_20);
            }
            iVar18 = local_28 + 1;
            iVar17 = local_24;
            local_28 = iVar18;
          }
LAB_10006e42:
          uVar12 = uVar12 + 1;
          local_50 = local_50 + 4;
        } while ((int)uVar12 < iVar20);
      }
      iVar17 = iVar17 * 4 + 0x10 + (local_20 + iVar18 * 2) * 6;
      local_2c = iVar17;
      iVar18 = FUN_10006fe0(iVar17 + 0x15);
      if (iVar18 == -1) {
        free(_Memory);
        free(_Memory_00);
        free(_Memory_01);
        free(_Memory_02);
        return 0xffffffff;
      }
      if (*(int *)(param_1 + 0x80) == 0) {
        puVar15 = (undefined4 *)(DAT_1001bc64 + DAT_1001bc60);
        local_18[0] = 4;
        FUN_100057d0(puVar15,local_18,4);
        *(undefined4 **)(param_1 + 0x80) = puVar15;
      }
      puVar15 = (undefined4 *)(**(int **)(param_1 + 0x80) + (int)*(int **)(param_1 + 0x80));
      FUN_100057d0(puVar15,&local_2c,0x10);
      puVar15 = puVar15 + 4;
      FUN_100057d0(puVar15,_Memory_00,local_28 * 0xc);
      iVar18 = local_28 * 3;
      FUN_100057d0(puVar15 + iVar18,(undefined4 *)_Memory_01,local_24 * 4);
      FUN_100057d0(puVar15 + iVar18 + local_24,_Memory_02,local_20 * 6);
      **(int **)(param_1 + 0x80) = **(int **)(param_1 + 0x80) + iVar17;
      *(int *)(param_1 + 0x7c) = *(int *)(param_1 + 0x7c) + 1;
    }
    param_4 = (int)param_4 >> 1;
    param_3 = (ushort *)(uint)(byte)((byte)param_3 + 8);
  } while( true );
code_r0x10006d23:
  iVar16 = iVar16 + 1;
  puVar8 = puVar8 + 2;
  if (iVar17 <= iVar16) goto LAB_10006e42;
  goto LAB_10006d10;
}

/* 10006fe0  FUN_10006fe0  (call target) */
undefined4 __cdecl FUN_10006fe0(int param_1)

{
  void *pvVar1;
  int *piVar2;
  int iVar3;
  
  if (DAT_1001bc68 - DAT_1001bc64 < param_1) {
    if (param_1 < 5000) {
      iVar3 = 5000;
    }
    else {
      iVar3 = param_1 + 1000;
    }
    pvVar1 = realloc((void *)DAT_1001bc60,iVar3 + DAT_1001bc68);
    if (pvVar1 == (void *)0x0) {
      return 0xffffffff;
    }
    DAT_1001bc68 = DAT_1001bc68 + iVar3;
    if (pvVar1 != (void *)DAT_1001bc60) {
      iVar3 = 0;
      if (0 < DAT_1001bc6c) {
        piVar2 = (int *)(DAT_1001bc5c + 0x68);
        do {
          if (piVar2[-1] != 0) {
            piVar2[-1] = (int)pvVar1 + (piVar2[-1] - DAT_1001bc60);
          }
          if (*piVar2 != 0) {
            *piVar2 = (int)pvVar1 + (*piVar2 - DAT_1001bc60);
          }
          if (piVar2[1] != 0) {
            piVar2[1] = (int)pvVar1 + (piVar2[1] - DAT_1001bc60);
          }
          if (piVar2[2] != 0) {
            piVar2[2] = (int)pvVar1 + (piVar2[2] - DAT_1001bc60);
          }
          if (piVar2[3] != 0) {
            piVar2[3] = (int)pvVar1 + (piVar2[3] - DAT_1001bc60);
          }
          if (piVar2[4] != 0) {
            piVar2[4] = (int)pvVar1 + (piVar2[4] - DAT_1001bc60);
          }
          if (piVar2[6] != 0) {
            piVar2[6] = (int)pvVar1 + (piVar2[6] - DAT_1001bc60);
          }
          if (piVar2[0xb] != 0) {
            piVar2[0xb] = (int)pvVar1 + (piVar2[0xb] - DAT_1001bc60);
          }
          piVar2 = piVar2 + 0x26;
          iVar3 = iVar3 + 1;
        } while (iVar3 < DAT_1001bc6c);
      }
    }
    DAT_1001bc60 = (int)pvVar1;
  }
  return 0;
}

/* 100070e0  FUN_100070e0  (call target) */
undefined4 __cdecl FUN_100070e0(int param_1,undefined4 *param_2,byte param_3)

{
  uint *puVar1;
  int iVar2;
  int iVar3;
  
  if ((param_1 != 0) && (param_2 != (undefined4 *)0x0)) {
    iVar2 = FUN_10006fe0(0x20);
    if (iVar2 != -1) {
      param_2[2] = param_2[2] | 0x1000;
      if ((param_3 & 0x10) != 0) {
        iVar2 = *(int *)(param_1 + 100);
        if (iVar2 == 0) {
          iVar2 = DAT_1001bc64 + DAT_1001bc60;
        }
        FUN_100057d0((undefined4 *)(*(int *)(param_1 + 0x4c) * 0x20 + iVar2),param_2,0x20);
        if ((*(int *)(param_1 + 0x4c) != 0) && ((param_2[2] & 0x800) == 0)) {
          puVar1 = (uint *)(*(int *)(param_1 + 0x4c) * 0x20 + -0x18 + *(int *)(param_1 + 100));
          *puVar1 = *puVar1 & 0xffffefff;
        }
        *(int *)(param_1 + 100) = iVar2;
        *(int *)(param_1 + 0x4c) = *(int *)(param_1 + 0x4c) + 1;
        return 0;
      }
      if ((param_3 & 0x20) != 0) {
        iVar2 = *(int *)(param_1 + 0x68);
        if (iVar2 == 0) {
          iVar2 = DAT_1001bc64 + DAT_1001bc60;
        }
        FUN_100057d0((undefined4 *)(*(int *)(param_1 + 0x50) * 0x20 + iVar2),param_2,0x20);
        if ((*(int *)(param_1 + 0x50) != 0) && ((param_2[2] & 0x800) == 0)) {
          iVar3 = *(int *)(param_1 + 0x50) * 0x20;
          *(uint *)(iVar3 + -0x18 + *(int *)(param_1 + 0x68)) =
               *(uint *)(iVar3 + -0x18 + *(int *)(param_1 + 0x68)) & 0xffffefff;
        }
        *(int *)(param_1 + 0x68) = iVar2;
        *(int *)(param_1 + 0x50) = *(int *)(param_1 + 0x50) + 1;
        return 0;
      }
      if ((param_3 & 0x40) != 0) {
        iVar2 = *(int *)(param_1 + 0x6c);
        if (iVar2 == 0) {
          iVar2 = DAT_1001bc64 + DAT_1001bc60;
        }
        FUN_100057d0((undefined4 *)(*(int *)(param_1 + 0x54) * 0x20 + iVar2),param_2,0x20);
        if ((*(int *)(param_1 + 0x54) != 0) && ((param_2[2] & 0x800) == 0)) {
          puVar1 = (uint *)(*(int *)(param_1 + 0x54) * 0x20 + -0x18 + *(int *)(param_1 + 0x6c));
          *puVar1 = *puVar1 & 0xffffefff;
        }
        *(int *)(param_1 + 0x6c) = iVar2;
        *(int *)(param_1 + 0x54) = *(int *)(param_1 + 0x54) + 1;
        return 0;
      }
      if ((param_3 & 0x80) != 0) {
        iVar2 = *(int *)(param_1 + 0x70);
        if (iVar2 == 0) {
          iVar2 = DAT_1001bc64 + DAT_1001bc60;
        }
        FUN_100057d0((undefined4 *)(*(int *)(param_1 + 0x58) * 0x20 + iVar2),param_2,0x20);
        if ((*(int *)(param_1 + 0x58) != 0) && ((param_2[2] & 0x800) == 0)) {
          iVar3 = *(int *)(param_1 + 0x58) * 0x20;
          *(uint *)(iVar3 + -0x18 + *(int *)(param_1 + 0x70)) =
               *(uint *)(iVar3 + -0x18 + *(int *)(param_1 + 0x70)) & 0xffffefff;
        }
        *(int *)(param_1 + 0x70) = iVar2;
        *(int *)(param_1 + 0x58) = *(int *)(param_1 + 0x58) + 1;
      }
      return 0;
    }
  }
  return 0xffffffff;
}

/* 100072a0  FUN_100072a0  (call target) */
undefined4 __cdecl FUN_100072a0(int param_1,short param_2,byte param_3)

{
  void *pvVar1;
  int *piVar2;
  int iVar3;
  
  if ((param_1 == 0) || (param_2 == 0)) {
    return 0xffffffff;
  }
  if ((uint)(DAT_1001bc68 - DAT_1001bc64) < 2) {
    pvVar1 = realloc((void *)DAT_1001bc60,DAT_1001bc68 + 5000);
    if (pvVar1 == (void *)0x0) {
      return 0xffffffff;
    }
    DAT_1001bc68 = DAT_1001bc68 + 5000;
    if ((pvVar1 != (void *)DAT_1001bc60) && (iVar3 = 0, 0 < DAT_1001bc6c)) {
      piVar2 = (int *)(DAT_1001bc5c + 0x68);
      do {
        if (piVar2[-1] != 0) {
          piVar2[-1] = (int)pvVar1 + (piVar2[-1] - DAT_1001bc60);
        }
        if (*piVar2 != 0) {
          *piVar2 = (int)pvVar1 + (*piVar2 - DAT_1001bc60);
        }
        if (piVar2[1] != 0) {
          piVar2[1] = (int)pvVar1 + (piVar2[1] - DAT_1001bc60);
        }
        if (piVar2[2] != 0) {
          piVar2[2] = (int)pvVar1 + (piVar2[2] - DAT_1001bc60);
        }
        if (piVar2[3] != 0) {
          piVar2[3] = (int)pvVar1 + (piVar2[3] - DAT_1001bc60);
        }
        if (piVar2[4] != 0) {
          piVar2[4] = (int)pvVar1 + (piVar2[4] - DAT_1001bc60);
        }
        if (piVar2[6] != 0) {
          piVar2[6] = (int)pvVar1 + (piVar2[6] - DAT_1001bc60);
        }
        if (piVar2[0xb] != 0) {
          piVar2[0xb] = (int)pvVar1 + (piVar2[0xb] - DAT_1001bc60);
        }
        piVar2 = piVar2 + 0x26;
        iVar3 = iVar3 + 1;
      } while (iVar3 < DAT_1001bc6c);
    }
    DAT_1001bc60 = (int)pvVar1;
  }
  if ((param_3 & 4) != 0) {
    iVar3 = *(int *)(param_1 + 0x74);
    if (iVar3 == 0) {
      iVar3 = DAT_1001bc64 + DAT_1001bc60;
    }
    FUN_100057d0((undefined4 *)(iVar3 + *(int *)(param_1 + 0x5c) * 2),(undefined4 *)&param_2,2);
    *(int *)(param_1 + 0x74) = iVar3;
    *(int *)(param_1 + 0x5c) = *(int *)(param_1 + 0x5c) + 1;
    return 0;
  }
  if ((param_3 & 8) != 0) {
    iVar3 = *(int *)(param_1 + 0x78);
    if (iVar3 == 0) {
      iVar3 = DAT_1001bc64 + DAT_1001bc60;
    }
    FUN_100057d0((undefined4 *)(iVar3 + *(int *)(param_1 + 0x60) * 2),(undefined4 *)&param_2,2);
    *(int *)(param_1 + 0x78) = iVar3;
    *(int *)(param_1 + 0x60) = *(int *)(param_1 + 0x60) + 1;
  }
  return 0;
}

/* 10007420  UndoQuarterTurn  (inferred) */
void __cdecl UndoQuarterTurn(int param_1,int param_2)

{
  int *piVar1;
  int iVar2;
  void *pvVar3;
  
  do {
    pvVar3 = GetObjectRecord(*(short *)(param_1 + 6),3);
    if (pvVar3 == (void *)0x0) {
      if (*(int *)(param_1 + 8) != 0) {
        UndoQuarterTurn(*(int *)(param_1 + 8) + param_1,param_2);
      }
    }
    else {
      iVar2 = *(int *)(param_1 + 0x26);
      *(int *)(param_1 + 0x26) =
           ((-*(int *)((int)pvVar3 + 0x1a) - *(int *)(param_1 + 0x1a) / 2) +
           *(int *)(param_2 + 0x30)) - *(int *)(param_1 + 0x2e);
      *(int *)(param_1 + 0x2e) =
           (*(int *)((int)pvVar3 + 0x12) - *(int *)(param_1 + 0x22) / 2) + iVar2;
      *(short *)((int)pvVar3 + 6) = *(short *)((int)pvVar3 + 6) + -0x4000;
      *(short *)((int)pvVar3 + 0xc) = *(short *)((int)pvVar3 + 0xc) + -0x4000;
      ReadBrickColour(param_1,param_2,8,2);
      PaintCoveredStuds(param_1,param_2);
    }
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
  } while (*piVar1 != 0);
  return;
}

/* 100074c0  FUN_100074c0  (call target) */
void __cdecl FUN_100074c0(int param_1,int param_2)

{
  int *piVar1;
  
  do {
    ReadBrickColour(param_1,param_2,8,2);
    PaintCoveredStuds(param_1,param_2);
    if (*(int *)(param_1 + 8) != 0) {
      FUN_100074c0(*(int *)(param_1 + 8) + param_1,param_2);
    }
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
  } while (*piVar1 != 0);
  return;
}

/* 10007510  FUN_10007510  (call target) */
int __cdecl FUN_10007510(int param_1,int param_2,uint param_3)

{
  int iVar1;
  
  iVar1 = 0;
  if ((param_3 & 0x10) == 0) {
    if ((param_3 & 0x20) == 0) {
      if ((param_3 & 0x40) != 0) {
        iVar1 = *(int *)(param_1 + 0x6c);
        param_3 = *(uint *)(param_1 + 0x54);
      }
    }
    else {
      iVar1 = *(int *)(param_1 + 0x68);
      param_3 = *(uint *)(param_1 + 0x50);
    }
  }
  else {
    iVar1 = *(int *)(param_1 + 100);
    param_3 = *(uint *)(param_1 + 0x4c);
  }
  DAT_1003d1e8 = param_1;
  if (0 < (int)param_3) {
    do {
      if ((*(uint *)(iVar1 + 8) & 0x800) != 0) {
        if (param_2 == 0) {
          return iVar1;
        }
        param_2 = param_2 + -1;
      }
      iVar1 = iVar1 + 0x20;
      param_3 = param_3 - 1;
    } while (0 < (int)param_3);
  }
  return 0;
}

/* 10007570  FUN_10007570  (call target) */
uint __cdecl FUN_10007570(int param_1,uint param_2,uint param_3,uint param_4)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  short *psVar6;
  uint uVar7;
  uint uVar8;
  void *pvVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int *piVar13;
  uint local_c;
  
  iVar3 = *(int *)(param_1 + 4);
  uVar10 = param_3 - *(int *)(param_1 + 0x10);
  uVar11 = param_2 - *(int *)(param_1 + 0xc);
  uVar7 = *(uint *)(param_1 + 8) & 0xff;
  local_c = 0;
  iVar12 = param_1;
  if (((((uVar7 != 9) && (uVar7 != 0)) && (uVar7 != 1)) && ((uVar7 != 2 && (uVar7 != 3)))) &&
     ((uVar7 != 4 && ((uVar7 != 6 && (((uVar10 ^ uVar11) & 1) != 0)))))) {
    return 0xff;
  }
  do {
    uVar4 = *(uint *)(iVar12 + 0xc);
    uVar5 = *(uint *)(iVar12 + 0x10);
    uVar7 = *(int *)(iVar12 + 0x14) + -1 + uVar4;
    uVar2 = (uVar5 - 1) + *(int *)(iVar12 + 0x18);
    if (((((int)uVar4 <= (int)param_2) && ((int)param_2 <= (int)uVar7)) &&
        ((int)uVar5 <= (int)param_3)) && ((int)param_3 <= (int)uVar2)) {
      uVar8 = *(uint *)(iVar12 + 8) & 0xff;
      param_1._0_1_ = (byte)uVar10;
      switch(uVar8) {
      case 0:
      case 1:
      case 2:
      case 3:
      case 4:
      case 6:
        break;
      case 5:
        if (((uVar11 & 1) == 0) || ((uVar10 & 1) == 0)) {
          uVar8 = 4;
          if ((param_2 == uVar4) || (param_2 == uVar7)) {
            uVar8 = 2;
          }
          if ((param_3 == uVar5) || (param_3 == uVar2)) {
            uVar8 = (int)uVar8 >> 1;
          }
        }
        break;
      case 7:
        if ((((param_2 == uVar4) || (param_2 == uVar7)) || (param_3 == uVar5)) || (param_3 == uVar2)
           ) goto LAB_10007827;
        uVar8 = 4;
        break;
      case 8:
        if (((param_2 != uVar4) && (param_2 != uVar7)) && ((param_3 != uVar5 && (param_3 != uVar2)))
           ) {
          if (((param_2 & 3) != 0) || (((byte)param_3 & 3) != 2)) {
            if (((param_2 & 3) == 2) && ((param_3 & 3) == 0)) {
              uVar8 = 6;
            }
            else {
              uVar8 = 4;
            }
            break;
          }
        }
LAB_10007827:
        uVar8 = 6;
        break;
      case 9:
        if (((uVar10 ^ uVar11) & 1) == 0) {
          uVar8 = 0;
        }
        break;
      case 10:
        if ((uVar11 & 1) == 0) goto switchD_1000761f_default;
        if ((uVar10 & 1) == 0) {
          uVar8 = 0;
        }
        break;
      case 0xb:
        if (((((byte)uVar11 & 1) != 1) || (((byte)param_1 & 1) != 1)) ||
           (((uVar10 ^ uVar11) & 3) != 0)) goto switchD_1000761f_default;
        uVar8 = 10;
        break;
      default:
switchD_1000761f_default:
        uVar8 = 0;
      }
      if ((*(uint *)(iVar12 + 8) & 0x400) == 0) {
        if ((*(uint *)(iVar12 + 8) & 0x100) == 0) {
          uVar8 = -uVar8;
        }
        local_c = local_c + uVar8;
      }
      else {
        local_c = uVar8;
      }
    }
    puVar1 = (uint *)(iVar12 + 8);
    iVar12 = iVar12 + 0x20;
  } while ((*puVar1 & 0x1000) == 0);
  if ((param_4 & 1) == 0) {
    param_4 = DAT_1003d1e8;
    if ((*(byte *)(DAT_1003d1e8 + 0x84) & 1) != 0) {
      param_2 = param_2 + *(int *)(DAT_1003d1e8 + 0x40);
      param_3 = param_3 + *(int *)(DAT_1003d1e8 + 0x48);
      param_4 = *CadRecords;
      if (param_4 == 0) {
        return local_c;
      }
    }
    uVar7 = 0;
    param_1 = 0;
    uVar10 = uVar7;
    piVar13 = (int *)(*(int *)(param_4 + 0x70) + -0x20);
    if (0 < *(int *)(param_4 + 0x58)) {
      do {
        if (((piVar13[10] & 0x800U) != 0) && (uVar10 != 0)) {
          uVar7 = 0xff;
          break;
        }
        uVar7 = uVar10;
        if ((((((iVar3 == piVar13[9]) && (piVar13[0xb] <= (int)param_2)) &&
              ((int)param_2 <= piVar13[0xd] + -1 + piVar13[0xb])) &&
             ((piVar13[0xc] <= (int)param_3 && ((int)param_3 <= piVar13[0xe] + -1 + piVar13[0xc]))))
            && ((psVar6 = (short *)CadRecords[piVar13[8]], psVar6 == (short *)0x0 ||
                ((int)((*(byte *)(psVar6 + 3) >> 3) - 2) < 0xf)))) &&
           ((pvVar9 = GetObjectRecord(*psVar6,0), pvVar9 == (void *)0x0 ||
            ((*(uint *)((int)pvVar9 + 0x3e) & 0x80000000) == 0)))) {
          uVar11 = piVar13[10];
          uVar7 = uVar11 & 0xff;
          if ((uVar11 & 0x400) == 0) {
            if ((uVar11 & 0x100) == 0) {
              uVar7 = uVar10 - uVar7;
            }
            else {
              uVar7 = uVar10 + uVar7;
            }
          }
        }
        param_1 = param_1 + 1;
        uVar10 = uVar7;
        piVar13 = piVar13 + 8;
      } while (param_1 < *(int *)(param_4 + 0x58));
    }
    if (uVar7 != 0) {
      return 0xff;
    }
  }
  return local_c;
}

/* 100078c0  TurnGrid  (inferred) */
void __cdecl TurnGrid(int param_1,int param_2)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = *(int *)(param_1 + 0x10);
  *(undefined4 *)(param_1 + 0x10) = *(undefined4 *)(param_1 + 0xc);
  *(int *)(param_1 + 0xc) =
       ((*(int *)(param_2 + 0x30) / DAT_1001b6d0 - iVar1) - *(int *)(param_1 + 0x18)) + 1;
  uVar2 = *(undefined4 *)(param_1 + 0x14);
  *(int *)(param_1 + 0x14) = *(int *)(param_1 + 0x18);
  *(undefined4 *)(param_1 + 0x18) = uVar2;
  return;
}

/* 10007900  SelectBodies  (inferred) */
undefined4 __cdecl SelectBodies(ushort param_1,uint param_2)

{
  undefined4 *puVar1;
  ushort uVar2;
  ushort uVar3;
  int iVar4;
  byte bVar5;
  uint uVar6;
  uint uVar7;
  void *pvVar8;
  int iVar9;
  int *_Memory;
  ushort *puVar10;
  uint uVar11;
  void *pvVar12;
  int *piVar13;
  uint uVar14;
  uint uVar15;
  int iVar16;
  int *piVar17;
  bool bVar18;
  bool bVar19;
  int local_24;
  int *local_1c;
  uint local_14;
  
  if (SelectionList == (int *)0x0) {
    SelectionList = malloc(400);
    if (SelectionList == (int *)0x0) {
      return 0xffffffff;
    }
    DAT_1001bc7c = 100;
    SelectionCount = 0;
  }
  if ((param_2 & 0x2000) != 0) {
    SelectionCount = 0;
    return 0;
  }
  if (((param_1 & 0x8000) != 0) || (CadRecords == 0)) {
    return 0xffffffff;
  }
  pvVar8 = GetObjectRecord(param_1,0);
  uVar2 = param_1;
  if ((pvVar8 == (void *)0x0) || ((*(uint *)((int)pvVar8 + 0x3a) & 4) == 0)) {
    uVar11 = *(uint *)(CadRecords + (uint)param_1 * 4);
    while (uVar11 == 0) {
      pvVar8 = GetObjectRecord(uVar2,0);
      if (pvVar8 == (void *)0x0) {
        return 0xffffffff;
      }
      pvVar8 = *(void **)((int)pvVar8 + 0x10);
      if (pvVar8 == (void *)0x0) {
        return 0xffffffff;
      }
      uVar2 = *(ushort *)((int)pvVar8 + 6);
      uVar11 = *(uint *)(CadRecords + (uint)uVar2 * 4);
    }
  }
  else {
    if (((byte)param_2 & 0xf) != 7) {
      if (((byte)*(uint *)((int)pvVar8 + 0x3a) & 7) == 6) {
        param_2 = param_2 & 0xffffbfff;
      }
      else {
        param_2 = param_2 & 0xfffffff5 | 5;
      }
      uVar2 = 0;
      iVar9 = *(int *)((int)pvVar8 + 8);
      while (iVar9 != 0) {
        pvVar8 = (void *)((int)pvVar8 + iVar9);
        if ((*(byte *)((int)pvVar8 + 0x3a) & 2) != 0) {
          uVar2 = *(ushort *)((int)pvVar8 + 6);
          break;
        }
        iVar9 = *(int *)((int)pvVar8 + 0xc);
      }
      if (uVar2 == 0) {
        return 0xffffffff;
      }
    }
    uVar11 = param_2;
  }
  if (uVar2 == 0) {
    iVar9 = 0;
    if (0 < DAT_1003b9e8) {
      puVar10 = DAT_1003b9d8;
      do {
        if (*puVar10 == param_1) {
          uVar2 = DAT_1003b9d8[iVar9 * 2 + 1];
          break;
        }
        iVar9 = iVar9 + 1;
        puVar10 = puVar10 + 2;
      } while (iVar9 < DAT_1003b9e8);
    }
    if (uVar2 == 0) {
      return 0xffffffff;
    }
    uVar11 = *(uint *)(CadRecords + (uint)uVar2 * 4);
    if (uVar11 == 0) {
      return 0xffffffff;
    }
  }
  uVar14 = param_2 & 0xf;
  if ((param_2 & 0x1800) != 0) {
    local_1c = malloc(SelectionCount * 4);
    local_14 = SelectionCount;
    piVar13 = SelectionList;
    piVar17 = local_1c;
    for (; SelectionCount != 0; SelectionCount = SelectionCount - 1) {
      *piVar17 = *piVar13;
      piVar13 = piVar13 + 1;
      piVar17 = piVar17 + 1;
    }
  }
  bVar18 = uVar14 == 8;
  SelectionCount = 0;
  if (uVar14 == 6) {
    param_1 = (ushort)*(byte *)(uVar11 + 6);
  }
  if (uVar14 == 0) {
    FUN_100080a0((uint)uVar2);
  }
  else if (uVar14 == 7) {
    bVar5 = (byte)*(undefined4 *)((int)pvVar8 + 0x3a);
    for (pvVar12 = pvVar8; ((bVar5 & 7) != 2 && (iVar9 = *(int *)((int)pvVar12 + 8), iVar9 != 0));
        pvVar12 = (void *)((int)pvVar12 + iVar9)) {
      bVar5 = (byte)*(undefined4 *)((int)pvVar12 + iVar9 + 0x3a);
    }
    while( true ) {
      if (((byte)*(undefined4 *)((int)pvVar12 + 0x3a) & 7) == 2) {
        FUN_100080a0((uint)*(ushort *)((int)pvVar12 + 6));
      }
      if (pvVar12 == pvVar8) break;
      iVar9 = *(int *)((int)pvVar12 + 0xc);
      if (iVar9 == 0) {
        pvVar12 = *(void **)((int)pvVar12 + 0x10);
      }
      else {
        puVar1 = (undefined4 *)((int)pvVar12 + iVar9 + 0x3a);
        pvVar12 = (void *)((int)pvVar12 + iVar9);
        bVar5 = (byte)*puVar1;
        while (((bVar5 & 7) != 2 && (*(int *)((int)pvVar12 + 8) != 0))) {
          pvVar12 = (void *)((int)pvVar12 + *(int *)((int)pvVar12 + 8));
          bVar5 = (byte)*(undefined4 *)((int)pvVar12 + 0x3a);
        }
      }
    }
  }
  else {
    pvVar8 = GetObjectRecord(uVar2,0);
    uVar15 = SelectionCount;
    bVar19 = *(int *)((int)pvVar8 + 0x1e) == 0;
    if (uVar14 == 1) {
      local_24 = *(int *)(uVar11 + 0x20);
    }
    else if (uVar14 == 2) {
      local_24 = *(int *)(uVar11 + 0x2c) + *(int *)(uVar11 + 0x20);
    }
    FUN_100080a0((uint)uVar2);
    uVar11 = param_2 & 0x4000;
    if (uVar11 == 0) {
      FindAssembly((ushort)bVar18);
    }
    while( true ) {
      uVar7 = SelectionCount;
      uVar6 = uVar15;
      if (uVar14 != 4) {
        for (; (int)uVar6 < (int)uVar7; uVar6 = uVar6 + 1) {
          iVar9 = *(int *)(CadRecords + SelectionList[uVar6] * 4);
          if (iVar9 != 0) {
            puVar10 = *(ushort **)(iVar9 + 0x74);
            iVar16 = 0;
            if (0 < *(int *)(iVar9 + 0x5c)) {
              do {
                uVar3 = *puVar10;
                puVar10 = puVar10 + 1;
                iVar4 = *(int *)(CadRecords + (uint)uVar3 * 4);
                if ((((((iVar4 != 0) && ((*(uint *)(iVar4 + 0x84) & 0x8000000) == 0)) &&
                      ((uVar14 != 1 || (local_24 <= *(int *)(iVar4 + 0x20))))) &&
                     ((uVar14 != 2 || (*(int *)(iVar4 + 0x2c) + *(int *)(iVar4 + 0x20) <= local_24))
                     )) && ((*(int *)(iVar4 + 0x2c) != 0 || (bVar19)))) &&
                   (FUN_100080a0((uint)uVar3), uVar11 == 0)) {
                  FindAssembly((ushort)bVar18);
                }
                iVar16 = iVar16 + 1;
              } while (iVar16 < *(int *)(iVar9 + 0x5c));
            }
          }
        }
      }
      if (uVar14 != 3) {
        for (; (int)uVar15 < (int)uVar7; uVar15 = uVar15 + 1) {
          iVar9 = *(int *)(CadRecords + SelectionList[uVar15] * 4);
          if (iVar9 != 0) {
            puVar10 = *(ushort **)(iVar9 + 0x78);
            iVar16 = 0;
            if (0 < *(int *)(iVar9 + 0x60)) {
              do {
                uVar3 = *puVar10;
                puVar10 = puVar10 + 1;
                iVar4 = *(int *)(CadRecords + (uint)uVar3 * 4);
                if (((((iVar4 != 0) && ((*(uint *)(iVar4 + 0x84) & 0x8000000) == 0)) &&
                     ((uVar14 != 1 || (local_24 <= *(int *)(iVar4 + 0x20))))) &&
                    (((uVar14 != 2 || (*(int *)(iVar4 + 0x2c) + *(int *)(iVar4 + 0x20) <= local_24))
                     && ((*(int *)(iVar4 + 0x2c) != 0 || (bVar19)))))) &&
                   (FUN_100080a0((uint)uVar3), uVar11 == 0)) {
                  FindAssembly((ushort)bVar18);
                }
                iVar16 = iVar16 + 1;
              } while (iVar16 < *(int *)(iVar9 + 0x60));
            }
          }
        }
      }
      if (uVar7 == SelectionCount) break;
      uVar15 = uVar7;
    }
  }
  if (uVar14 == 6) {
    iVar9 = 0;
    if (0 < (int)SelectionCount) {
      iVar16 = 0x3fffffff;
      do {
        iVar4 = *(int *)(CadRecords + SelectionList[iVar9] * 4);
        if (*(char *)(iVar4 + 6) != (char)param_1) {
          *(uint *)(iVar4 + 0x84) = *(uint *)(iVar4 + 0x84) & 0xf7ffffff;
          memmove(SelectionList + iVar9,SelectionList + iVar9 + 1,(SelectionCount + iVar16) * 4);
          SelectionCount = SelectionCount - 1;
          iVar9 = iVar9 + -1;
          iVar16 = iVar16 + -0x3fffffff;
        }
        iVar9 = iVar9 + 1;
        iVar16 = iVar16 + 0x3fffffff;
      } while (iVar9 < (int)SelectionCount);
    }
  }
  else if (uVar14 == 8) {
    FUN_10008160((uint)uVar2);
  }
  if ((param_2 & 0x4000) == 0) {
    FindAssembly((ushort)bVar18);
  }
  uVar11 = SelectionCount;
  if ((param_2 & 0x800) == 0) {
    if ((param_2 & 0x1000) != 0) {
      _Memory = malloc(SelectionCount * 4);
      piVar13 = SelectionList;
      piVar17 = _Memory;
      for (uVar14 = uVar11 & 0x3fffffff; uVar14 != 0; uVar14 = uVar14 - 1) {
        *piVar17 = *piVar13;
        piVar13 = piVar13 + 1;
        piVar17 = piVar17 + 1;
      }
      for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
        *(char *)piVar17 = (char)*piVar13;
        piVar13 = (int *)((int)piVar13 + 1);
        piVar17 = (int *)((int)piVar17 + 1);
      }
      FUN_1000bce0(0x8000000);
      SelectionCount = local_14;
      piVar13 = local_1c;
      piVar17 = SelectionList;
      for (; local_14 != 0; local_14 = local_14 - 1) {
        *piVar17 = *piVar13;
        piVar13 = piVar13 + 1;
        piVar17 = piVar17 + 1;
      }
      if (0 < (int)uVar11) {
        piVar13 = _Memory;
        do {
          FUN_10008160(*piVar13);
          piVar13 = piVar13 + 1;
          uVar11 = uVar11 - 1;
        } while (uVar11 != 0);
      }
      free(local_1c);
      free(_Memory);
    }
  }
  else {
    if (0 < (int)local_14) {
      piVar13 = local_1c;
      do {
        FUN_100080a0(*piVar13);
        piVar13 = piVar13 + 1;
        local_14 = local_14 - 1;
      } while (local_14 != 0);
    }
    free(local_1c);
  }
  FUN_1000bce0(0x8000000);
  return 0;
}

/* 10007f90  FindAssembly  (inferred) */
void __cdecl FindAssembly(short param_1)

{
  short objectId;
  int iVar1;
  byte bVar2;
  int iVar3;
  void *pvVar4;
  void *pvVar5;
  
  iVar3 = (int)param_1;
  if (iVar3 < SelectionCount) {
    do {
      iVar3 = *(int *)(CadRecords + *(int *)(SelectionList + iVar3 * 4) * 4);
      objectId = *(short *)(iVar3 + 2);
      while (objectId != 0) {
        pvVar4 = GetObjectRecord(objectId,0);
        if (((byte)*(undefined4 *)((int)pvVar4 + 0x3a) & 7) != 6) break;
        pvVar5 = GetObjectRecord(*(ushort *)(iVar3 + 2),0);
        bVar2 = (byte)*(undefined4 *)((int)pvVar5 + 0x3a);
        for (pvVar4 = pvVar5; ((bVar2 & 7) != 2 && (iVar1 = *(int *)((int)pvVar4 + 8), iVar1 != 0));
            pvVar4 = (void *)((int)pvVar4 + iVar1)) {
          bVar2 = (byte)*(undefined4 *)((int)pvVar4 + iVar1 + 0x3a);
        }
        while( true ) {
          if (((byte)*(undefined4 *)((int)pvVar4 + 0x3a) & 7) == 2) {
            FUN_100080a0((uint)*(ushort *)((int)pvVar4 + 6));
          }
          if (pvVar4 == pvVar5) break;
          iVar1 = *(int *)((int)pvVar4 + 0xc);
          if (iVar1 == 0) {
            pvVar4 = *(void **)((int)pvVar4 + 0x10);
          }
          else {
            bVar2 = (byte)*(undefined4 *)((int)pvVar4 + iVar1 + 0x3a);
            for (pvVar4 = (void *)((int)pvVar4 + iVar1);
                ((bVar2 & 7) != 2 && (iVar1 = *(int *)((int)pvVar4 + 8), iVar1 != 0));
                pvVar4 = (void *)((int)pvVar4 + iVar1)) {
              bVar2 = (byte)*(undefined4 *)((int)pvVar4 + iVar1 + 0x3a);
            }
          }
        }
        iVar3 = *(int *)(CadRecords + (uint)*(ushort *)(iVar3 + 2) * 4);
        objectId = *(short *)(iVar3 + 2);
      }
      param_1 = param_1 + 1;
      iVar3 = (int)param_1;
    } while (iVar3 < SelectionCount);
  }
  return;
}

/* 100080a0  FUN_100080a0  (call target) */
undefined4 __cdecl FUN_100080a0(int param_1)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = *(int *)(CadRecords + param_1 * 4);
  if (iVar1 == 0) {
    return 0xffffffff;
  }
  uVar2 = *(uint *)(iVar1 + 0x84);
  if ((((uVar2 & 0x8000000) == 0) && ((uVar2 & 0x800000) == 0)) &&
     ((DAT_1001bc84 == 0 || ((uVar2 & 0x10000000) == 0)))) {
    if (DAT_1001bc7c <= SelectionCount) {
      SelectionList = (int)realloc((void *)SelectionList,DAT_1001bc7c * 4 + 400);
      if ((void *)SelectionList == (void *)0x0) {
        return 0xffffffff;
      }
      DAT_1001bc7c = DAT_1001bc7c + 100;
    }
    *(int *)(SelectionList + SelectionCount * 4) = param_1;
    SelectionCount = SelectionCount + 1;
    *(uint *)(iVar1 + 0x84) = *(uint *)(iVar1 + 0x84) | 0x8000000;
  }
  return 0;
}

/* 10008160  FUN_10008160  (call target) */
int __cdecl FUN_10008160(int param_1)

{
  uint *puVar1;
  int iVar2;
  int *piVar3;
  
  iVar2 = 0;
  if (0 < SelectionCount) {
    piVar3 = SelectionList;
    while (*piVar3 != param_1) {
      iVar2 = iVar2 + 1;
      piVar3 = piVar3 + 1;
      if (SelectionCount <= iVar2) {
        return iVar2;
      }
    }
    memmove(SelectionList + iVar2,SelectionList + iVar2 + 1,
            ((iVar2 + 1) * 0x3fffffff + SelectionCount) * 4);
    SelectionCount = SelectionCount + -1;
    iVar2 = *(int *)(CadRecords + param_1 * 4);
    if (iVar2 != 0) {
      puVar1 = (uint *)(iVar2 + 0x84);
      *puVar1 = *puVar1 & 0xf7ffffff;
    }
  }
  return 0;
}

/* 100081e0  FUN_100081e0  (call target) */
undefined4 FUN_100081e0(void)

{
  short sVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  short sVar5;
  int iVar6;
  short sVar7;
  
  iVar2 = 0;
  if ((SelectionList == 0) || (sVar1 = 0, iVar6 = SelectionCount, SelectionCount < 1)) {
    return 0;
  }
  do {
    iVar2 = *(int *)(CadRecords + *(int *)(SelectionList + iVar2 * 4) * 4);
    iVar3 = 0;
    if (iVar2 != 0) {
      sVar7 = 0;
      if (0 < *(int *)(iVar2 + 0x5c)) {
        do {
          sVar5 = 0;
          if (0 < iVar6) {
            iVar4 = 0;
            do {
              if (*(int *)(SelectionList + iVar4 * 4) ==
                  (int)*(short *)(*(int *)(iVar2 + 0x74) + iVar3 * 2)) break;
              sVar5 = sVar5 + 1;
              iVar4 = (int)sVar5;
            } while (iVar4 < iVar6);
          }
          if (sVar5 == iVar6) {
            return 1;
          }
          sVar7 = sVar7 + 1;
          iVar3 = (int)sVar7;
        } while (iVar3 < *(int *)(iVar2 + 0x5c));
      }
      sVar7 = 0;
      if (0 < *(int *)(iVar2 + 0x60)) {
        iVar3 = 0;
        do {
          sVar5 = 0;
          if (0 < iVar6) {
            iVar4 = 0;
            do {
              if (*(int *)(SelectionList + iVar4 * 4) ==
                  (int)*(short *)(*(int *)(iVar2 + 0x78) + iVar3 * 2)) break;
              sVar5 = sVar5 + 1;
              iVar4 = (int)sVar5;
            } while (iVar4 < iVar6);
          }
          if (sVar5 == iVar6) {
            return 1;
          }
          sVar7 = sVar7 + 1;
          iVar3 = (int)sVar7;
        } while (iVar3 < *(int *)(iVar2 + 0x60));
      }
      iVar2 = TouchesFloor(iVar2);
      if (iVar2 != 0) {
        return 1;
      }
      iVar6 = SelectionCount;
    }
    sVar1 = sVar1 + 1;
    iVar2 = (int)sVar1;
    if (iVar6 <= iVar2) {
      return 0;
    }
  } while( true );
}

/* 10008310  FindLinkedBody  (inferred) */
short __cdecl FindLinkedBody(short objectId,int upper,int ordinal)

{
  int iVar1;
  short *psVar2;
  ushort *puVar3;
  int iVar4;
  
  iVar1 = *(int *)(CadRecords + objectId * 4);
  if (iVar1 == 0) {
    return 0;
  }
  if (upper == 0) {
    iVar4 = 0;
    if (*(int *)(iVar1 + 0x60) < 1) {
      return 0;
    }
    puVar3 = *(ushort **)(iVar1 + 0x78);
    while ((((psVar2 = *(short **)(CadRecords + (uint)*puVar3 * 4), psVar2 == (short *)0x0 ||
             (*(int *)(psVar2 + 0x16) == 0)) || ((*(byte *)(psVar2 + 0x42) & 1) != 0)) ||
           (ordinal = ordinal + -1, ordinal != 0))) {
      iVar4 = iVar4 + 1;
      puVar3 = puVar3 + 1;
      if (*(int *)(iVar1 + 0x60) <= iVar4) {
        return 0;
      }
    }
  }
  else {
    iVar4 = 0;
    if (*(int *)(iVar1 + 0x5c) < 1) {
      return 0;
    }
    puVar3 = *(ushort **)(iVar1 + 0x74);
    while (((psVar2 = *(short **)(CadRecords + (uint)*puVar3 * 4), psVar2 == (short *)0x0 ||
            (*(int *)(psVar2 + 0x16) == 0)) ||
           (((*(byte *)(psVar2 + 0x42) & 1) != 0 || (ordinal = ordinal + -1, ordinal != 0))))) {
      iVar4 = iVar4 + 1;
      puVar3 = puVar3 + 1;
      if (*(int *)(iVar1 + 0x5c) <= iVar4) {
        return 0;
      }
    }
  }
  return *psVar2;
}

/* 100083c0  TouchesFloor  (inferred) */
undefined4 __cdecl TouchesFloor(int param_1)

{
  int iVar1;
  short sVar2;
  
  if (param_1 != 0) {
    sVar2 = 0;
    if (0 < *(int *)(param_1 + 0x50)) {
      iVar1 = 0;
      do {
        if (*(int *)(iVar1 * 0x20 + *(int *)(param_1 + 0x68) + 4) + *(int *)(param_1 + 0x44) == 0) {
          return 1;
        }
        sVar2 = sVar2 + 1;
        iVar1 = (int)sVar2;
      } while (iVar1 < *(int *)(param_1 + 0x50));
      return 0;
    }
  }
  return 0;
}

/* 10008410  FUN_10008410  (call target) */
undefined4 __cdecl FUN_10008410(uint param_1)

{
  byte bVar1;
  void *pvVar2;
  int iVar3;
  uint *puVar4;
  
  pvVar2 = GetObjectRecord((short)param_1,0);
  if ((pvVar2 != (void *)0x0) && (SelectionCount != 0)) {
    if (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 7) == 6) {
      iVar3 = *(int *)((int)pvVar2 + 8);
      while (iVar3 != 0) {
        pvVar2 = (void *)((int)pvVar2 + iVar3);
        iVar3 = *(int *)((int)pvVar2 + 8);
      }
      bVar1 = *(byte *)((int)pvVar2 + 0x3a);
      while ((bVar1 & 2) == 0) {
        if (*(int *)((int)pvVar2 + 0xc) == 0) {
          pvVar2 = *(void **)((int)pvVar2 + 0x10);
        }
        else {
          pvVar2 = (void *)((int)pvVar2 + *(int *)((int)pvVar2 + 0xc));
          iVar3 = *(int *)((int)pvVar2 + 8);
          while (iVar3 != 0) {
            pvVar2 = (void *)((int)pvVar2 + iVar3);
            iVar3 = *(int *)((int)pvVar2 + 8);
          }
        }
        bVar1 = *(byte *)((int)pvVar2 + 0x3a);
      }
      param_1 = (uint)*(ushort *)((int)pvVar2 + 6);
    }
    iVar3 = *(int *)(CadRecords + (param_1 & 0xffff) * 4);
    while (iVar3 == 0) {
      pvVar2 = *(void **)((int)pvVar2 + 0x10);
      if (pvVar2 == (void *)0x0) {
        return 0;
      }
      param_1 = (uint)*(ushort *)((int)pvVar2 + 6);
      iVar3 = *(int *)(CadRecords + param_1 * 4);
    }
    iVar3 = 0;
    if (0 < SelectionCount) {
      puVar4 = SelectionList;
      do {
        if (*puVar4 == (param_1 & 0xffff)) {
          return 1;
        }
        iVar3 = iVar3 + 1;
        puVar4 = puVar4 + 1;
      } while (iVar3 < SelectionCount);
      return 0;
    }
  }
  return 0;
}

/* 100084e0  FUN_100084e0  (call target) */
undefined4 __cdecl FUN_100084e0(byte param_1)

{
  int iVar1;
  uint uVar2;
  byte bVar3;
  int iVar4;
  ushort *puVar5;
  ushort *puVar6;
  int *piVar7;
  int *piVar8;
  short *psVar9;
  int *piVar10;
  ushort *puVar11;
  int local_10;
  int local_c;
  undefined4 local_8;
  
  local_8 = 0;
  FUN_1000bca0(0x40000000);
  bVar3 = 1;
  local_10 = 0;
  do {
    local_c = 0;
    if (0 < SelectionCount) {
      do {
        puVar11 = *(ushort **)(CadRecords + *(int *)(SelectionList + local_c * 4) * 4);
        if ((puVar11 != (ushort *)0x0) && ((puVar11[0x42] & 1) == 0)) {
          if (local_10 == 0) {
            FUN_10009170((short *)puVar11);
          }
          iVar4 = 0;
          puVar5 = (ushort *)(DAT_1001bc5c + -0x4c);
          if (0 < DAT_1001bc6c) {
            do {
              puVar6 = puVar5 + 0x4c;
              if ((*(uint *)(puVar5 + 0x8e) & 0x40000001) == 0) {
                if ((*(int *)(puVar11 + 0x20) < *(int *)(puVar5 + 0x6c) + *(int *)(puVar5 + 0x66))
                   && (*(int *)(puVar5 + 0x6c) < *(int *)(puVar11 + 0x1a) + *(int *)(puVar11 + 0x20)
                      )) {
                  if ((*(int *)(puVar11 + 0x22) <= *(int *)(puVar5 + 0x68) + *(int *)(puVar5 + 0x6e)
                      ) && (*(int *)(puVar5 + 0x6e) <=
                            *(int *)(puVar11 + 0x1c) + *(int *)(puVar11 + 0x22))) {
                    if ((((*(int *)(puVar11 + 0x24) <
                           *(int *)(puVar5 + 0x6a) + *(int *)(puVar5 + 0x70)) &&
                         (*(int *)(puVar5 + 0x70) <
                          *(int *)(puVar11 + 0x1e) + *(int *)(puVar11 + 0x24))) &&
                        ((param_1 & 0x10) == 0)) &&
                       ((iVar1 = MatchStudSurfaces(puVar11,puVar6,bVar3), iVar1 == -1 ||
                        (iVar1 = MatchStudSurfaces(puVar6,puVar11,bVar3), iVar1 == -1)))) {
                      local_8 = 0xffffffff;
                      goto LAB_1000879c;
                    }
                  }
                }
              }
              iVar4 = iVar4 + 1;
              puVar5 = puVar6;
            } while (iVar4 < DAT_1001bc6c);
          }
        }
        local_c = local_c + 1;
      } while (local_c < SelectionCount);
    }
    if ((param_1 & 2) == 0) goto LAB_100087ec;
    if (local_10 == 1) break;
    bVar3 = 2;
    local_c = 0;
    if (0 < DAT_1001bc6c) {
      piVar7 = (int *)(DAT_1001bc5c + -0x20);
      do {
        piVar8 = piVar7 + 0x26;
        if ((piVar7[0x31] & 1U) == 0) {
          piVar10 = (int *)piVar7[0x2c];
          uVar2 = piVar7[0x31] & 0x40000000;
          iVar4 = *piVar8;
          if (0 < iVar4) {
            do {
              if ((*(uint *)(*(int *)(CadRecords + *piVar10 * 4) + 0x84) & 0x40000000) == uVar2) {
                piVar10 = piVar10 + 8;
              }
              else {
                FUN_100058e0(piVar10,0x20);
                piVar7[0x31] = piVar7[0x31] | 0x2000000;
                *piVar8 = *piVar8 + -1;
              }
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          if (*piVar8 == 0) {
            piVar7[0x2c] = 0;
          }
          iVar4 = piVar7[0x27];
          puVar11 = (ushort *)piVar7[0x2d];
          if (0 < iVar4) {
            do {
              if ((*(uint *)(*(int *)(CadRecords + (uint)*puVar11 * 4) + 0x84) & 0x40000000) ==
                  uVar2) {
                puVar11 = puVar11 + 1;
              }
              else {
                FUN_100058e0(puVar11,2);
                piVar7[0x27] = piVar7[0x27] + -1;
              }
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          if (piVar7[0x27] == 0) {
            piVar7[0x2d] = 0;
          }
          iVar4 = piVar7[0x28];
          puVar11 = (ushort *)piVar7[0x2e];
          if (0 < iVar4) {
            do {
              if ((*(uint *)(*(int *)(CadRecords + (uint)*puVar11 * 4) + 0x84) & 0x40000000) ==
                  uVar2) {
                puVar11 = puVar11 + 1;
              }
              else {
                FUN_100058e0(puVar11,2);
                piVar7[0x28] = piVar7[0x28] + -1;
              }
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          if (piVar7[0x28] == 0) {
            piVar7[0x2e] = 0;
          }
        }
        local_c = local_c + 1;
        piVar7 = piVar8;
      } while (local_c < DAT_1001bc6c);
    }
    local_10 = local_10 + 1;
  } while (local_10 < 2);
LAB_1000879c:
  if ((param_1 & 2) != 0) {
    iVar4 = 0;
    psVar9 = DAT_1001bc5c;
    if (0 < DAT_1001bc6c) {
      do {
        if ((*(uint *)(psVar9 + 0x42) & 0x2000000) != 0) {
          ClipCoveredSurface(psVar9);
          *(uint *)(psVar9 + 0x42) = *(uint *)(psVar9 + 0x42) & 0xfdffffff;
        }
        iVar4 = iVar4 + 1;
        psVar9 = psVar9 + 0x4c;
      } while (iVar4 < DAT_1001bc6c);
    }
  }
LAB_100087ec:
  FUN_1000bce0(0x40000000);
  return local_8;
}

/* 10008810  MatchStudSurfaces  (inferred) */
undefined4 __cdecl MatchStudSurfaces(ushort *param_1,ushort *param_2,byte param_3)

{
  int iVar1;
  ushort *puVar2;
  ushort *puVar3;
  int iVar4;
  int iVar5;
  bool bVar6;
  ushort *puVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  ushort *puVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int local_5c;
  int local_58;
  int local_54;
  int local_50;
  int local_40;
  int local_3c;
  int local_38;
  int local_34;
  uint local_20;
  undefined4 local_1c;
  undefined4 local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  puVar7 = param_2;
  local_34 = 0;
  if (*(int *)(param_1 + 0x28) < 1) {
    return 0;
  }
  local_50 = 0;
  do {
    local_40 = local_50 + *(int *)(param_1 + 0x34);
    if ((*(uint *)(local_40 + 8) & 0x800) != 0) {
      iVar4 = *(int *)(local_40 + 4);
      iVar5 = *(int *)(param_1 + 0x22);
      iVar13 = *(int *)(local_40 + 0xc) + *(int *)(param_1 + 0x20);
      iVar17 = *(int *)(local_40 + 0x10) + *(int *)(param_1 + 0x24);
      iVar1 = *(int *)(local_40 + 0x14) + -1 + iVar13;
      puVar2 = (ushort *)(*(int *)(local_40 + 0x18) + -1 + iVar17);
      local_3c = 0;
      if (0 < *(int *)(puVar7 + 0x26)) {
        local_38 = 0;
        do {
          iVar8 = local_38 + *(int *)(puVar7 + 0x32);
          if (((*(uint *)(iVar8 + 8) & 0x800) != 0) &&
             (*(int *)(puVar7 + 0x22) + *(int *)(iVar8 + 4) == iVar4 + iVar5)) {
            iVar15 = *(int *)(iVar8 + 0xc) + *(int *)(puVar7 + 0x20);
            local_54 = iVar15;
            if (iVar15 <= iVar13) {
              local_54 = iVar13;
            }
            iVar14 = *(int *)(iVar8 + 0x10) + *(int *)(puVar7 + 0x24);
            if (iVar17 < iVar14) {
              local_58 = iVar14;
            }
            else {
              local_58 = iVar17;
            }
            iVar15 = *(int *)(iVar8 + 0x14) + -1 + iVar15;
            if (iVar1 <= iVar15) {
              iVar15 = iVar1;
            }
            param_2 = (ushort *)(*(int *)(iVar8 + 0x18) + -1 + iVar14);
            if ((int)puVar2 <= (int)param_2) {
              param_2 = puVar2;
            }
            bVar6 = false;
            for (iVar14 = local_54; iVar14 <= iVar15; iVar14 = iVar14 + 1) {
              iVar16 = local_58;
              if (local_58 <= (int)param_2) {
                do {
                  DAT_1003d1e8 = puVar7;
                  uVar9 = FUN_10007570(iVar8,iVar14 - *(int *)(puVar7 + 0x20),
                                       iVar16 - *(int *)(puVar7 + 0x24),1);
                  if (((uVar9 == 5) || (uVar9 == 4)) || (uVar9 == 0xff)) {
                    DAT_1003d1e8 = param_1;
                    uVar10 = FUN_10007570(local_40,iVar14 - *(int *)(param_1 + 0x20),
                                          iVar16 - *(int *)(param_1 + 0x24),1);
                    if (((uVar9 == 5) && (4 < (int)uVar10)) || ((uVar9 == 0xff && (uVar10 == 4)))) {
                      return 0xffffffff;
                    }
                    if (uVar10 == 4) {
                      bVar6 = true;
                    }
                  }
                  iVar16 = iVar16 + 1;
                } while (iVar16 <= (int)param_2);
              }
            }
            if ((param_3 & 2) != 0) {
              local_1c = *(undefined4 *)(iVar8 + 4);
              local_20 = (uint)*param_1;
              local_5c = local_50;
              do {
                iVar11 = *(int *)(param_1 + 0x34) + local_5c;
                iVar16 = *(int *)(*(int *)(param_1 + 0x34) + 0x10 + local_5c) +
                         *(int *)(param_1 + 0x24);
                iVar14 = *(int *)(iVar11 + 0xc) + *(int *)(param_1 + 0x20);
                puVar3 = (ushort *)(*(int *)(iVar11 + 0x18) + -1 + iVar16);
                iVar8 = *(int *)(iVar11 + 0x14) + -1 + iVar14;
                if (((iVar14 <= iVar15) && (iVar16 <= (int)param_2)) &&
                   ((local_54 <= iVar8 && (local_58 <= (int)puVar3)))) {
                  local_18 = *(undefined4 *)(iVar11 + 8);
                  if ((char)local_18 != '\0') {
                    local_18 = CONCAT31((int3)((uint)local_18 >> 8),0xff);
                  }
                  if (iVar14 <= local_54) {
                    iVar14 = local_54;
                  }
                  if (iVar16 <= local_58) {
                    iVar16 = local_58;
                  }
                  if (iVar15 <= iVar8) {
                    iVar8 = iVar15;
                  }
                  local_c = (iVar8 - iVar14) + 1;
                  puVar12 = param_2;
                  if ((int)puVar3 < (int)param_2) {
                    puVar12 = puVar3;
                  }
                  local_8 = (int)puVar12 + (1 - iVar16);
                  local_10 = iVar16 - *(int *)(puVar7 + 0x24);
                  local_14 = iVar14 - *(int *)(puVar7 + 0x20);
                  FUN_100070e0((int)puVar7,&local_20,0x80);
                  *(uint *)(puVar7 + 0x42) = *(uint *)(puVar7 + 0x42) | 0x2000000;
                  iVar11 = *(int *)(param_1 + 0x34) + local_5c;
                }
                local_5c = local_5c + 0x20;
              } while ((*(uint *)(iVar11 + 8) & 0x1000) == 0);
              if (bVar6) {
                FUN_100072a0((int)puVar7,*param_1,4);
                FUN_100072a0((int)param_1,*puVar7,8);
              }
              local_40 = local_50 + *(int *)(param_1 + 0x34);
            }
          }
          local_3c = local_3c + 1;
          local_38 = local_38 + 0x20;
        } while (local_3c < *(int *)(puVar7 + 0x26));
      }
    }
    local_34 = local_34 + 1;
    local_50 = local_50 + 0x20;
    if (*(int *)(param_1 + 0x28) <= local_34) {
      return 0;
    }
  } while( true );
}

/* 10008bc0  CreateSelectionAssembly  (inferred) */
void * __cdecl CreateSelectionAssembly(int param_1)

{
  ushort objectId;
  short objectId_00;
  int iVar1;
  short objectId_01;
  undefined *puVar2;
  void *pvVar3;
  void *pvVar4;
  void *pvVar5;
  int iVar6;
  
  puVar2 = &DAT_1001b7c8;
  if (param_1 == 0) {
    puVar2 = &DAT_1001b780;
  }
  objectId_01 = CreateObject(puVar2,0,0xffffffff);
  pvVar3 = GetObjectRecord(objectId_01,0);
  if (pvVar3 == (void *)0x0) {
    return (void *)0x0;
  }
  iVar6 = 0;
  if (0 < SelectionCount) {
    do {
      objectId = *(ushort *)(SelectionList + iVar6 * 4);
      pvVar4 = GetObjectRecord(objectId,0);
      if ((pvVar4 != (void *)0x0) && (iVar1 = *(int *)(CadRecords + (uint)objectId * 4), iVar1 != 0)
         ) {
        objectId_00 = *(short *)(iVar1 + 2);
        while ((objectId_00 != 0 &&
               (pvVar5 = GetObjectRecord(objectId_00,0),
               ((byte)*(undefined4 *)((int)pvVar5 + 0x3a) & 7) == 6))) {
          pvVar4 = GetObjectRecord(*(ushort *)(iVar1 + 2),0);
          iVar1 = *(int *)(CadRecords + (uint)*(ushort *)(iVar1 + 2) * 4);
          objectId_00 = *(short *)(iVar1 + 2);
        }
        ReparentSelectionBody(pvVar4,(int)pvVar3);
        pvVar3 = GetObjectRecord(objectId_01,0);
        if (pvVar3 == (void *)0x0) {
          return (void *)0x0;
        }
      }
      iVar6 = iVar6 + 1;
    } while (iVar6 < SelectionCount);
  }
  WrapAssembly((int)pvVar3,1);
  if ((param_1 != 0) && (pvVar4 = GetObjectRecord(objectId_01,3), pvVar4 != (void *)0x0)) {
    *(int *)((int)pvVar4 + 0x12) = *(int *)((int)pvVar3 + 0x1a) / 2;
    *(int *)((int)pvVar4 + 0x16) = *(int *)((int)pvVar3 + 0x1e) / 2;
    *(int *)((int)pvVar4 + 0x1a) = *(int *)((int)pvVar3 + 0x22) / 2;
  }
  return pvVar3;
}

/* 10008d10  CreateAssembly  (inferred) */
void * CreateAssembly(void)

{
  short objectId;
  uint uVar1;
  void *pvVar2;
  void *pvVar3;
  short objectId_00;
  void *pvVar4;
  void *pvVar5;
  void *pvVar6;
  ushort uVar7;
  int iVar8;
  int iVar9;
  void *local_8;
  ushort local_4;
  
  iVar9 = 0;
  if (0 < SelectionCount) {
    do {
      pvVar4 = GetObjectRecord(*(short *)(SelectionList + iVar9 * 4),0);
      if (pvVar4 != (void *)0x0) {
        uVar1 = *(uint *)((int)pvVar4 + 0x3a);
        if ((uVar1 & 0x600) != 0) {
          while ((uVar1 & 0x100) == 0) {
            pvVar4 = *(void **)((int)pvVar4 + 0x10);
            uVar1 = *(uint *)((int)pvVar4 + 0x3a);
          }
        }
        if (iVar9 == 0) {
          local_4 = 0;
          local_8 = *(void **)((int)pvVar4 + 0x10);
          for (pvVar4 = local_8; pvVar4 != (void *)0x0; pvVar4 = *(void **)((int)pvVar4 + 0x10)) {
            local_4 = local_4 + 1;
          }
        }
        else {
          uVar7 = 0;
          for (pvVar5 = pvVar4; pvVar5 != (void *)0x0; pvVar5 = *(void **)((int)pvVar5 + 0x10)) {
            uVar7 = uVar7 + 1;
          }
          if (local_4 < uVar7) {
            iVar8 = (uint)uVar7 - (uint)local_4;
            do {
              pvVar4 = *(void **)((int)pvVar4 + 0x10);
              uVar7 = uVar7 - 1;
              iVar8 = iVar8 + -1;
            } while (iVar8 != 0);
          }
          if (uVar7 < local_4) {
            iVar8 = (uint)local_4 - (uint)uVar7;
            do {
              local_8 = *(void **)((int)local_8 + 0x10);
              local_4 = local_4 - 1;
              iVar8 = iVar8 + -1;
            } while (iVar8 != 0);
          }
          if (local_8 != pvVar4) {
            do {
              pvVar4 = *(void **)((int)pvVar4 + 0x10);
              local_8 = *(void **)((int)local_8 + 0x10);
              local_4 = local_4 - 1;
            } while (local_8 != pvVar4);
          }
        }
      }
      iVar9 = iVar9 + 1;
    } while (iVar9 < SelectionCount);
  }
  if (local_8 != (void *)0x0) {
    objectId = *(short *)((int)local_8 + 6);
    objectId_00 = CreateObject(&DAT_1001b7c8,0,0xffffffff);
    pvVar4 = GetObjectRecord(objectId_00,0);
    if (pvVar4 != (void *)0x0) {
      pvVar4 = GetObjectRecord(objectId,0);
      pvVar5 = GetObjectRecord(objectId_00,0);
      AttachSectionLoad(pvVar5,(int)pvVar4);
      pvVar4 = GetObjectRecord(objectId,0);
      pvVar5 = GetObjectRecord(objectId_00,0);
      local_8 = (void *)0x0;
      if (0 < SelectionCount) {
        do {
          pvVar6 = GetObjectRecord(*(short *)(SelectionList + (int)local_8 * 4),0);
          if (pvVar6 != (void *)0x0) {
            pvVar3 = *(void **)((int)pvVar6 + 0x10);
            while (pvVar2 = pvVar3, pvVar2 != pvVar4) {
              pvVar6 = pvVar2;
              pvVar3 = *(void **)((int)pvVar2 + 0x10);
            }
            if (pvVar6 != pvVar5) {
              AttachSectionLoad(pvVar6,(int)pvVar5);
              iVar9 = *(int *)(CadRecords + (uint)*(ushort *)((int)pvVar6 + 6) * 4);
              if (iVar9 != 0) {
                *(short *)(iVar9 + 2) = objectId_00;
              }
              pvVar4 = GetObjectRecord(objectId,0);
              pvVar5 = GetObjectRecord(objectId_00,0);
            }
          }
          local_8 = (void *)((int)local_8 + 1);
        } while ((int)local_8 < SelectionCount);
      }
      WrapAssembly((int)pvVar5,1);
      return pvVar5;
    }
  }
  return (void *)0x0;
}

/* 10008f30  FUN_10008f30  (call target) */
int __cdecl FUN_10008f30(short param_1)

{
  short *psVar1;
  void *pvVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  pvVar2 = GetObjectRecord(param_1,0);
  if (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 7) == 2) {
    return 1;
  }
  iVar3 = *(int *)((int)pvVar2 + 8);
  if (iVar3 == 0) {
    return 0;
  }
  do {
    psVar1 = (short *)((int)pvVar2 + iVar3 + 6);
    pvVar2 = (void *)((int)pvVar2 + iVar3);
    iVar3 = FUN_10008f30(*psVar1);
    iVar4 = iVar4 + iVar3;
    iVar3 = *(int *)((int)pvVar2 + 0xc);
  } while (iVar3 != 0);
  return iVar4;
}

/* 10008f90  GroupSelection  (inferred) */
ushort __cdecl GroupSelection(int param_1)

{
  ushort uVar1;
  int iVar2;
  void *pvVar3;
  void *pvVar4;
  int iVar5;
  ushort *puVar6;
  ushort uVar7;
  
  if (SelectionCount < 1) {
    return 0;
  }
  iVar5 = *(int *)(CadRecords + *(int *)SelectionList * 4);
  if ((iVar5 != 0) && (uVar7 = *(ushort *)(iVar5 + 2), uVar7 != 0)) {
    iVar2 = FUN_10008f30(uVar7);
    if (iVar2 < SelectionCount) {
      while (((param_1 == 0 ||
              (pvVar3 = GetObjectRecord(uVar7,0),
              ((byte)*(undefined4 *)((int)pvVar3 + 0x3a) & 7) == 6)) &&
             (iVar5 = *(int *)(CadRecords + (uint)*(ushort *)(iVar5 + 2) * 4), iVar5 != 0))) {
        uVar1 = *(ushort *)(iVar5 + 2);
        if ((uVar1 == 0) || (iVar2 = FUN_10008f30(uVar1), uVar7 = uVar1, SelectionCount <= iVar2))
        break;
      }
    }
    if ((iVar2 == SelectionCount) &&
       ((param_1 == 0 ||
        (pvVar3 = GetObjectRecord(uVar7,0), ((byte)*(undefined4 *)((int)pvVar3 + 0x3a) & 7) == 6))))
    {
      iVar5 = 0;
      if (0 < SelectionCount) {
        puVar6 = SelectionList;
        while (iVar2 = *(int *)(CadRecords + *(int *)puVar6 * 4), iVar2 != 0) {
          do {
            uVar1 = *(ushort *)(iVar2 + 2);
            if ((uVar1 == uVar7) || (uVar1 == 0)) break;
            iVar2 = *(int *)(CadRecords + (uint)uVar1 * 4);
          } while (iVar2 != 0);
          if ((iVar2 == 0) || (*(ushort *)(iVar2 + 2) != uVar7)) break;
          iVar5 = iVar5 + 1;
          puVar6 = puVar6 + 2;
          if (SelectionCount <= iVar5) break;
        }
      }
      if (iVar5 == SelectionCount) {
        pvVar3 = GetObjectRecord(0,0);
        if (pvVar3 == (void *)0x0) {
          return 0;
        }
        pvVar4 = GetObjectRecord(uVar7,0);
        if (pvVar4 == (void *)0x0) {
          return 0;
        }
        if (*(void **)((int)pvVar4 + 0x10) != pvVar3) {
          ReparentSelectionBody(pvVar4,(int)pvVar3);
        }
        return uVar7;
      }
    }
  }
  if ((SelectionCount == 1) && (param_1 == 0)) {
    uVar7 = *SelectionList;
    pvVar3 = GetObjectRecord(uVar7,0);
    if ((pvVar3 != (void *)0x0) && (pvVar4 = GetObjectRecord(0,0), pvVar4 != (void *)0x0)) {
      ReparentSelectionBody(pvVar3,(int)pvVar4);
      return uVar7;
    }
  }
  else {
    pvVar3 = CreateSelectionAssembly(param_1);
    if (pvVar3 != (void *)0x0) {
      *(uint *)((int)pvVar3 + 0x3a) = *(uint *)((int)pvVar3 + 0x3a) | 4;
      return *(ushort *)((int)pvVar3 + 6);
    }
  }
  return 0;
}

/* 10009170  FUN_10009170  (call target) */
void __cdecl FUN_10009170(short *param_1)

{
  short *psVar1;
  void *pvVar2;
  int local_c;
  int local_8;
  int local_4;
  
  psVar1 = param_1;
  if (param_1 != (short *)0x0) {
    pvVar2 = GetObjectRecord(*param_1,0);
    if (pvVar2 != (void *)0x0) {
      local_4 = 0;
      local_8 = 0;
      local_c = 0;
      AbsolutePosition(&local_c,&local_8,&local_4,CONCAT22((short)((uint)&param_1 >> 0x10),*psVar1),
                       0,&param_1,&param_1,&param_1);
      *(int *)(psVar1 + 0xe) = local_c;
      *(int *)(psVar1 + 0x10) = local_8;
      *(int *)(psVar1 + 0x12) = local_4;
      *(undefined4 *)(psVar1 + 0x14) = *(undefined4 *)((int)pvVar2 + 0x1a);
      *(undefined4 *)(psVar1 + 0x16) = *(undefined4 *)((int)pvVar2 + 0x1e);
      *(undefined4 *)(psVar1 + 0x18) = *(undefined4 *)((int)pvVar2 + 0x22);
      *(int *)(psVar1 + 0x20) = local_c / DAT_1001b6d0;
      *(int *)(psVar1 + 0x22) = local_8 / DAT_1001b6d4;
      *(int *)(psVar1 + 0x24) = local_4 / DAT_1001b6d0;
      *(int *)(psVar1 + 0x1a) = *(int *)((int)pvVar2 + 0x1a) / DAT_1001b6d0;
      *(int *)(psVar1 + 0x1c) = *(int *)((int)pvVar2 + 0x1e) / DAT_1001b6d4;
      *(int *)(psVar1 + 0x1e) = *(int *)((int)pvVar2 + 0x22) / DAT_1001b6d0;
      if (psVar1[1] != 0) {
        pvVar2 = GetObjectRecord(psVar1[1],0);
        if (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 7) == 6) {
          FUN_10009170(*(short **)(CadRecords + (uint)(ushort)psVar1[1] * 4));
        }
      }
    }
  }
  return;
}

/* 10009290  ReparentSelectionBody  (inferred) */
/* WARNING: Removing unreachable block (ram,0x10009383) */
/* WARNING: Removing unreachable block (ram,0x100093c4) */
/* WARNING: Removing unreachable block (ram,0x100093e5) */

undefined4 __cdecl ReparentSelectionBody(void *param_1,int param_2)

{
  ushort objectId;
  short objectId_00;
  void *pvVar1;
  short *psVar2;
  int iVar3;
  short objectId_01;
  int iVar4;
  
  objectId = *(ushort *)((int)param_1 + 6);
  objectId_00 = *(short *)(param_2 + 6);
  iVar3 = *(int *)(CadRecords + (uint)objectId * 4);
  if (iVar3 == 0) {
    return 0xffffffff;
  }
  if (*(short *)(iVar3 + 2) != objectId_00) {
    *(int *)((int)param_1 + 0x26) = *(int *)(iVar3 + 0x1c) - *(int *)(param_2 + 0x26);
    *(int *)((int)param_1 + 0x2a) = *(int *)(iVar3 + 0x20) - *(int *)(param_2 + 0x2a);
    *(int *)((int)param_1 + 0x2e) = *(int *)(iVar3 + 0x24) - *(int *)(param_2 + 0x2e);
    pvVar1 = GetObjectRecord(objectId,0x15);
    if (pvVar1 != (void *)0x0) {
      *(undefined4 *)((int)pvVar1 + 4) = *(undefined4 *)((int)param_1 + 0x26);
      *(undefined4 *)((int)pvVar1 + 8) = *(undefined4 *)((int)param_1 + 0x2a);
      *(undefined4 *)((int)pvVar1 + 0xc) = *(undefined4 *)((int)param_1 + 0x2e);
    }
    if (*(short *)(iVar3 + 2) == 0) {
      FUN_10018080(param_1,param_2);
      *(short *)(iVar3 + 2) = objectId_00;
      return 0;
    }
    pvVar1 = *(void **)((int)param_1 + 0x10);
    FUN_10018080(param_1,param_2);
    *(short *)(iVar3 + 2) = objectId_00;
    while (*(short *)((int)pvVar1 + 0x36) == -1) {
      iVar3 = 0;
      if (*(int *)((int)pvVar1 + 8) != 0) {
        iVar4 = (int)pvVar1 + *(int *)((int)pvVar1 + 8);
        while( true ) {
          iVar3 = iVar3 + 1;
          if (*(int *)(iVar4 + 0xc) == 0) break;
          iVar4 = iVar4 + *(int *)(iVar4 + 0xc);
        }
      }
      if (0 < iVar3) {
        WrapAssembly((int)pvVar1,1);
        return 0;
      }
      iVar3 = 0;
      if (0 < DAT_1001bc6c) {
        psVar2 = (short *)(DAT_1001bc5c + 2);
        do {
          if (*psVar2 == *(short *)((int)pvVar1 + 6)) {
            *psVar2 = 0;
          }
          psVar2 = psVar2 + 0x4c;
          iVar3 = iVar3 + 1;
        } while (iVar3 < DAT_1001bc6c);
      }
      iVar3 = *(int *)((int)pvVar1 + 0x10);
      if (iVar3 == 0) {
        objectId_01 = 0;
      }
      else {
        objectId_01 = *(short *)(iVar3 + 6);
      }
      DeleteObject((HGDIOBJ)CONCAT22((short)((uint)iVar3 >> 0x10),*(undefined2 *)((int)pvVar1 + 6)))
      ;
      PopScl(0);
      if (objectId_01 == 0) {
        return 0;
      }
      pvVar1 = GetObjectRecord(objectId,0);
      if (((pvVar1 == (void *)0x0) ||
          (pvVar1 = GetObjectRecord(objectId_00,0), pvVar1 == (void *)0x0)) ||
         (pvVar1 = GetObjectRecord(objectId_01,0), pvVar1 == (void *)0x0)) {
        return 0xffffffff;
      }
    }
  }
  return 0;
}

/* 100094b0  FUN_100094b0  (call target) */
void __cdecl FUN_100094b0(int param_1)

{
  int *piVar1;
  short objectId;
  short *psVar2;
  void *pvVar3;
  
  if (*(short *)(param_1 + 6) != 0) goto LAB_1000955d;
  if (DAT_1001bbf0 == 0) {
    **(undefined2 **)(ViewerCallbacks + 0x360) = 0;
  }
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x308))();
  psVar2 = (short *)FUN_100013d0(0x41);
  DAT_1001b84c = *psVar2;
  if (DAT_1001b84c == 0) {
LAB_10009512:
    DAT_1001b84c = -1;
  }
  else {
    pvVar3 = GetObjectRecord(DAT_1001b84c,0);
    if (pvVar3 == (void *)0x0) goto LAB_10009512;
  }
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x2c8))();
  psVar2 = (short *)FUN_100013d0(0x41);
  DAT_1001b850 = *psVar2;
  if (DAT_1001b850 != 0) {
    pvVar3 = GetObjectRecord(DAT_1001b850,0);
    if (pvVar3 != (void *)0x0) goto LAB_1000955d;
  }
  DAT_1001b850 = -1;
LAB_1000955d:
  do {
    objectId = *(short *)(param_1 + 6);
    if ((objectId != DAT_1001b84c) && (objectId != DAT_1001b850)) {
      pvVar3 = GetObjectRecord(objectId,0x15);
      if (pvVar3 != (void *)0x0) {
        *(undefined4 *)(param_1 + 0x26) = *(undefined4 *)((int)pvVar3 + 4);
        *(undefined4 *)(param_1 + 0x2a) = *(undefined4 *)((int)pvVar3 + 8);
        *(undefined4 *)(param_1 + 0x2e) = *(undefined4 *)((int)pvVar3 + 0xc);
      }
      pvVar3 = GetObjectRecord(*(short *)(param_1 + 6),3);
      if (pvVar3 != (void *)0x0) {
        *(undefined2 *)((int)pvVar3 + 4) = *(undefined2 *)((int)pvVar3 + 10);
        *(undefined2 *)((int)pvVar3 + 6) = *(undefined2 *)((int)pvVar3 + 0xc);
        *(undefined2 *)((int)pvVar3 + 8) = *(undefined2 *)((int)pvVar3 + 0xe);
      }
      pvVar3 = GetObjectRecord(*(short *)(param_1 + 6),0xf);
      if (pvVar3 != (void *)0x0) {
        *(undefined4 *)(param_1 + 0x1a) = *(undefined4 *)((int)pvVar3 + 4);
        *(undefined4 *)(param_1 + 0x1e) = *(undefined4 *)((int)pvVar3 + 8);
        *(undefined4 *)(param_1 + 0x22) = *(undefined4 *)((int)pvVar3 + 0xc);
      }
    }
    if (*(int *)(param_1 + 8) != 0) {
      FUN_100094b0(*(int *)(param_1 + 8) + param_1);
    }
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
  } while (*piVar1 != 0);
  return;
}

/* 10009610  OrderConstructionSteps  (inferred) */
int __cdecl OrderConstructionSteps(int param_1,uint *param_2,int param_3)

{
  int iVar1;
  void *pvVar2;
  uint *puVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  ushort *puVar7;
  int iVar8;
  int iVar9;
  ushort *puVar10;
  int iVar11;
  int iVar12;
  undefined4 *puVar13;
  uint *puVar14;
  ushort *puVar15;
  ushort *puVar16;
  uint *puVar17;
  uint *local_18;
  ushort *local_14;
  ushort *local_10;
  int local_c;
  int local_8;
  uint *local_4;
  
  iVar8 = param_1;
  do {
    if (param_3 <= iVar8) {
      return iVar8;
    }
    iVar11 = 0x7fffffff;
    puVar7 = (ushort *)0x80000000;
    puVar10 = (ushort *)0x0;
    local_8 = 0x7fffffff;
    local_c = 0x7fffffff;
    local_10 = (ushort *)0x80000000;
    if (0 < SelectionCount) {
      local_18 = SelectionList;
      local_4 = (uint *)SelectionCount;
      do {
        puVar16 = *(ushort **)(CadRecords + *local_18 * 4);
        if (puVar16 != (ushort *)0x0) {
          if ((*(uint *)(puVar16 + 0x42) & 0x20000000) != 0) {
            if (puVar10 == (ushort *)0x0) {
              puVar10 = puVar16;
            }
            iVar12 = *(int *)(puVar16 + 0x2e);
            local_14 = (ushort *)0x0;
            if (0 < iVar12) {
              puVar15 = *(ushort **)(puVar16 + 0x3a);
              if (puVar15 != (ushort *)0x0) {
                if (0 < iVar12) {
                  do {
                    iVar11 = 0;
                    puVar3 = SelectionList;
                    do {
                      if ((uint)*puVar15 == *puVar3) {
                        iVar11 = *(int *)(CadRecords + (uint)*puVar15 * 4);
                        if ((iVar11 != 0) && ((*(uint *)(iVar11 + 0x84) & 0x10000000) == 0)) {
                          local_14 = (ushort *)((int)local_14 + 1);
                        }
                        break;
                      }
                      iVar11 = iVar11 + 1;
                      puVar3 = puVar3 + 1;
                    } while (iVar11 < SelectionCount);
                    puVar15 = puVar15 + 1;
                    iVar12 = iVar12 + -1;
                  } while (iVar12 != 0);
                  puVar7 = local_10;
                  iVar11 = local_c;
                }
              }
            }
            if (local_14 == (ushort *)0x0) {
              iVar12 = *(int *)(puVar16 + 0x16) + *(int *)(puVar16 + 0x10);
              if ((int)puVar7 < iVar12) {
LAB_10009716:
                iVar11 = *(int *)(puVar16 + 0xe);
                local_8 = *(int *)(puVar16 + 0x12);
                puVar7 = (ushort *)iVar12;
                puVar10 = puVar16;
                local_10 = (ushort *)iVar12;
                local_c = iVar11;
              }
              else if ((ushort *)iVar12 == puVar7) {
                if (*(int *)(puVar16 + 0xe) < iVar11) goto LAB_10009716;
                if (*(int *)(puVar16 + 0xe) == iVar11) {
                  if (*(int *)(puVar16 + 0x12) < local_8) goto LAB_10009716;
                }
              }
            }
          }
        }
        local_18 = local_18 + 1;
        local_4 = (uint *)((int)local_4 + -1);
      } while (local_4 != (uint *)0x0);
    }
    if (puVar10 == (ushort *)0x0) {
      return iVar8;
    }
    param_1 = iVar8 + 1;
    param_2[iVar8] = (uint)*puVar10;
    *(uint *)(puVar10 + 0x42) = *(uint *)(puVar10 + 0x42) & 0xdfffffff | 0x10000000;
    uVar6 = *(uint *)(puVar10 + 0x30);
    DAT_1001bc88 = param_1;
    local_14 = malloc(uVar6 * 2);
    puVar13 = *(undefined4 **)(puVar10 + 0x3c);
    puVar7 = local_14;
    for (uVar4 = (uVar6 & 0x7fffffff) >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
      *(undefined4 *)puVar7 = *puVar13;
      puVar13 = puVar13 + 1;
      puVar7 = puVar7 + 2;
    }
    local_10 = puVar10 + 1;
    for (uVar4 = uVar6 * 2 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
      *(undefined1 *)puVar7 = *(undefined1 *)puVar13;
      puVar13 = (undefined4 *)((int)puVar13 + 1);
      puVar7 = (ushort *)((int)puVar7 + 1);
    }
    if (*local_10 != 0) {
      do {
        pvVar2 = GetObjectRecord(*local_10,0);
        if (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 7) != 6) break;
        pvVar2 = GetObjectRecord(*local_10,0);
        local_18 = pvVar2;
        if (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 7) != 2) {
          do {
            iVar8 = *(int *)((int)local_18 + 8);
            if (iVar8 == 0) break;
            puVar13 = (undefined4 *)((int)local_18 + iVar8 + 0x3a);
            local_18 = (uint *)((int)local_18 + iVar8);
          } while (((byte)*puVar13 & 7) != 2);
        }
        local_4 = param_2 + param_1;
LAB_1000982a:
        if (((((byte)*(undefined4 *)((int)local_18 + 0x3a) & 7) == 2) &&
            (iVar8 = *(int *)(CadRecords + (uint)*(ushort *)((int)local_18 + 6) * 4), iVar8 != 0))
           && ((*(uint *)(iVar8 + 0x84) & 0x20000000) != 0)) {
          local_14 = realloc(local_14,(uVar6 + *(int *)(iVar8 + 0x60) + *(int *)(iVar8 + 0x5c)) * 2)
          ;
          uVar4 = *(uint *)(iVar8 + 0x60);
          puVar13 = *(undefined4 **)(iVar8 + 0x78);
          puVar7 = local_14 + uVar6;
          for (uVar5 = (uVar4 & 0x7fffffff) >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
            *(undefined4 *)puVar7 = *puVar13;
            puVar13 = puVar13 + 1;
            puVar7 = puVar7 + 2;
          }
          for (iVar11 = (uVar4 & 1) << 1; iVar11 != 0; iVar11 = iVar11 + -1) {
            *(undefined1 *)puVar7 = *(undefined1 *)puVar13;
            puVar13 = (undefined4 *)((int)puVar13 + 1);
            puVar7 = (ushort *)((int)puVar7 + 1);
          }
          uVar4 = *(uint *)(iVar8 + 0x5c);
          iVar11 = uVar6 + *(int *)(iVar8 + 0x60);
          puVar13 = *(undefined4 **)(iVar8 + 0x74);
          puVar7 = local_14 + iVar11;
          for (uVar6 = (uVar4 & 0x7fffffff) >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
            *(undefined4 *)puVar7 = *puVar13;
            puVar13 = puVar13 + 1;
            puVar7 = puVar7 + 2;
          }
          for (iVar12 = (uVar4 & 1) << 1; iVar12 != 0; iVar12 = iVar12 + -1) {
            *(undefined1 *)puVar7 = *(undefined1 *)puVar13;
            puVar13 = (undefined4 *)((int)puVar13 + 1);
            puVar7 = (ushort *)((int)puVar7 + 1);
          }
          uVar6 = iVar11 + *(int *)(iVar8 + 0x5c);
          *local_4 = (uint)(*(ushort *)((int)local_18 + 6) | 0x8000);
          param_1 = param_1 + 1;
          local_4 = local_4 + 1;
          DAT_1001bc88 = param_1;
          *(uint *)(iVar8 + 0x84) = *(uint *)(iVar8 + 0x84) & 0xdfffffff | 0x10000000;
        }
        if (local_18 != pvVar2) {
          iVar8 = *(int *)((int)local_18 + 0xc);
          if (iVar8 == 0) {
            local_18 = *(uint **)((int)local_18 + 0x10);
          }
          else {
            puVar13 = (undefined4 *)((int)local_18 + iVar8 + 0x3a);
            local_18 = (uint *)((int)local_18 + iVar8);
            if (((byte)*puVar13 & 7) != 2) {
              do {
                if (*(int *)((int)local_18 + 8) == 0) break;
                local_18 = (uint *)((int)local_18 + *(int *)((int)local_18 + 8));
              } while (((byte)*(undefined4 *)((int)local_18 + 0x3a) & 7) != 2);
            }
          }
          goto LAB_1000982a;
        }
        local_10 = (ushort *)(*(int *)(CadRecords + (uint)*local_10 * 4) + 2);
      } while (*local_10 != 0);
    }
    iVar8 = 0;
    if (0 < (int)uVar6) {
      puVar10 = local_14;
      puVar7 = local_14;
      do {
        local_18 = (uint *)(puVar7 + 1);
        local_10 = (ushort *)0x0;
        if (0 < param_1) {
          puVar3 = param_2;
LAB_100099b7:
          if ((*puVar3 & 0x7fff) != (uint)*puVar10) goto code_r0x100099c3;
          uVar4 = (uVar6 - iVar8) * 2 - 2;
          puVar16 = puVar10;
          for (uVar5 = uVar4 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
            *(uint *)puVar16 = *local_18;
            local_18 = (uint *)((int)local_18 + 4);
            puVar16 = puVar16 + 2;
          }
          uVar6 = uVar6 - 1;
          for (uVar4 = uVar4 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
            *(char *)puVar16 = (char)*(ushort *)local_18;
            local_18 = (uint *)((int)local_18 + 1);
            puVar16 = (ushort *)((int)puVar16 + 1);
          }
          iVar8 = iVar8 + -1;
          puVar10 = puVar10 + -1;
          local_18 = (uint *)puVar7;
        }
LAB_10009a01:
        if (local_10 == (ushort *)param_1) {
          iVar11 = 0;
          if (0 < SelectionCount) {
            puVar3 = SelectionList;
            do {
              if (*puVar3 == (uint)*puVar10) break;
              iVar11 = iVar11 + 1;
              puVar3 = puVar3 + 1;
            } while (iVar11 < SelectionCount);
          }
          if (iVar11 == SelectionCount) {
            uVar4 = (uVar6 - iVar8) * 2 - 2;
            puVar3 = local_18;
            puVar7 = puVar10;
            for (uVar5 = uVar4 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
              *(uint *)puVar7 = *puVar3;
              puVar3 = (uint *)((int)puVar3 + 4);
              puVar7 = puVar7 + 2;
            }
            uVar6 = uVar6 - 1;
            for (uVar4 = uVar4 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
              *(char *)puVar7 = (char)*(ushort *)puVar3;
              puVar3 = (uint *)((int)puVar3 + 1);
              puVar7 = (ushort *)((int)puVar7 + 1);
            }
            iVar8 = iVar8 + -1;
            local_18 = (uint *)((int)local_18 + -2);
            puVar10 = puVar10 + -1;
          }
        }
        iVar8 = iVar8 + 1;
        puVar10 = puVar10 + 1;
        puVar7 = (ushort *)local_18;
      } while (iVar8 < (int)uVar6);
    }
    if (((1 < (int)uVar6) && (local_14 != (ushort *)0x0)) &&
       (puVar3 = malloc(SelectionCount * 4), puVar3 != (uint *)0x0)) {
      FUN_1000bce0(0x40000000);
      puVar14 = SelectionList;
      puVar17 = puVar3;
      for (iVar8 = SelectionCount; iVar11 = SelectionCount, iVar8 != 0; iVar8 = iVar8 + -1) {
        *puVar17 = *puVar14;
        puVar14 = puVar14 + 1;
        puVar17 = puVar17 + 1;
      }
      SelectBodies(*local_14,5);
      FUN_1000bca0(0x40000000);
      uVar4 = 0;
      puVar7 = local_14;
      if (0 < (int)uVar6) {
        do {
          iVar8 = *(int *)(CadRecords + (uint)*puVar7 * 4);
          if ((iVar8 != 0) && ((*(uint *)(iVar8 + 0x84) & 0x40000000) == 0)) break;
          uVar4 = uVar4 + 1;
          puVar7 = puVar7 + 1;
        } while ((int)uVar4 < (int)uVar6);
      }
      if ((uVar4 != uVar6) && (0 < (int)uVar6)) {
        puVar7 = local_14;
        local_4 = (uint *)uVar6;
        do {
          iVar8 = *(int *)(CadRecords + (uint)*puVar7 * 4);
          if (iVar8 != 0) {
            iVar12 = *(int *)(iVar8 + 0x5c);
            if ((0 < iVar12) && (puVar10 = *(ushort **)(iVar8 + 0x74), puVar10 != (ushort *)0x0)) {
              iVar9 = 0;
              if (0 < iVar12) {
                do {
                  iVar1 = *(int *)(CadRecords + (uint)*puVar10 * 4);
                  if ((iVar1 != 0) && ((*(byte *)(iVar1 + 0x87) & 0x20) != 0)) break;
                  iVar9 = iVar9 + 1;
                  puVar10 = puVar10 + 1;
                } while (iVar9 < iVar12);
              }
              if (iVar9 != iVar12) goto LAB_10009bdb;
            }
            if ((iVar8 != 0) && ((*(uint *)(iVar8 + 0x84) & 0x10000000) == 0)) {
              FUN_1000bce0(0x40000000);
              SelectBodies(*puVar7,5);
              FUN_1000bca0(0x40000000);
              DAT_1001bc88 = OrderConstructionSteps(param_1,param_2,param_3);
              param_1 = DAT_1001bc88;
            }
          }
LAB_10009bdb:
          puVar7 = puVar7 + 1;
          local_4 = (uint *)((int)local_4 - 1);
        } while (local_4 != (uint *)0x0);
      }
      FUN_1000bce0(0x40000000);
      puVar14 = puVar3;
      puVar17 = SelectionList;
      SelectionCount = iVar11;
      for (; iVar11 != 0; iVar11 = iVar11 + -1) {
        *puVar17 = *puVar14;
        puVar14 = puVar14 + 1;
        puVar17 = puVar17 + 1;
      }
      FUN_1000bca0(0x40000000);
      free(puVar3);
    }
    free(local_14);
    iVar8 = param_1;
  } while( true );
code_r0x100099c3:
  local_10 = (ushort *)((int)local_10 + 1);
  puVar3 = puVar3 + 1;
  if (param_1 <= (int)local_10) goto LAB_10009a01;
  goto LAB_100099b7;
}

/* 10009c60  AttachSectionLoad  (inferred) */
void __cdecl AttachSectionLoad(void *param_1,int param_2)

{
  void *pvVar1;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  int local_4;
  
  pvVar1 = param_1;
  local_4 = 0;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = 0;
  local_18 = 0;
  AbsolutePosition(&local_18,&local_14,&local_10,
                   CONCAT22((short)((uint)&param_1 >> 0x10),*(undefined2 *)((int)param_1 + 6)),0,
                   &param_1,&param_1,&param_1);
  FUN_10018080(pvVar1,param_2);
  AbsolutePosition(&local_c,&local_8,&local_4,
                   CONCAT22((short)((uint)&param_1 >> 0x10),*(undefined2 *)((int)pvVar1 + 6)),0,
                   &param_1,&param_1,&param_1);
  local_18 = local_18 - local_c;
  local_14 = local_14 - local_8;
  local_10 = local_10 - local_4;
  *(int *)((int)pvVar1 + 0x2a) = *(int *)((int)pvVar1 + 0x2a) + local_14;
  *(int *)((int)pvVar1 + 0x26) = *(int *)((int)pvVar1 + 0x26) + local_18;
  *(int *)((int)pvVar1 + 0x2e) = *(int *)((int)pvVar1 + 0x2e) + local_10;
  pvVar1 = GetObjectRecord(*(short *)((int)pvVar1 + 6),0x15);
  if (pvVar1 != (void *)0x0) {
    *(int *)((int)pvVar1 + 4) = *(int *)((int)pvVar1 + 4) + local_18;
    *(int *)((int)pvVar1 + 8) = *(int *)((int)pvVar1 + 8) + local_14;
    *(int *)((int)pvVar1 + 0xc) = *(int *)((int)pvVar1 + 0xc) + local_10;
  }
  return;
}

/* 10009d70  FUN_10009d70  (call target) */
void FUN_10009d70(void)

{
  uint *puVar1;
  ushort *puVar2;
  uint uVar3;
  short *psVar4;
  ushort uVar5;
  int iVar6;
  void *pvVar7;
  void *pvVar8;
  void *pvVar9;
  short sVar10;
  short sVar11;
  short sVar12;
  
  DAT_1001bc90 = 0;
  sVar11 = 0;
  if (0 < DAT_1001bc6c) {
    iVar6 = 0;
    do {
      puVar2 = (ushort *)(DAT_1001bc5c + iVar6 * 0x98);
      if ((puVar2 != (ushort *)0x0) &&
         (pvVar7 = GetObjectRecord(*puVar2,0), ((byte)*(undefined4 *)((int)pvVar7 + 0x3a) & 7) == 2)
         ) {
        if (*(int *)(puVar2 + 0x16) == 0) {
          if (*(int *)(puVar2 + 0x48) != 0) {
            if (DAT_1001bc94 <= DAT_1001bc90) {
              DAT_1001bc94 = DAT_1001bc90 + 10;
              DAT_1001bc98 = (int)realloc((void *)DAT_1001bc98,DAT_1001bc94 * 2);
            }
            *(ushort *)(DAT_1001bc98 + DAT_1001bc90 * 2) = *puVar2;
            DAT_1001bc90 = DAT_1001bc90 + 1;
          }
        }
        else if ((*(uint *)(puVar2 + 0x42) & 0x80000000) == 0) {
          SelectionCount = 0;
          SelectBodies(*puVar2,5);
          if (0 < SelectionCount) {
            sVar10 = -1;
            sVar12 = 0;
            if (0 < SelectionCount) {
              iVar6 = 0;
              do {
                pvVar7 = GetObjectRecord(*(short *)(SelectionList + iVar6 * 4),0);
                if ((*(uint *)((int)pvVar7 + 0x3a) & 0x1020) == 0x20) {
                  sVar10 = *(short *)(SelectionList + sVar12 * 4);
                  break;
                }
                iVar6 = *(int *)(CadRecords + *(int *)(SelectionList + iVar6 * 4) * 4);
                if (((iVar6 != 0) && (*(short *)(iVar6 + 2) != 0)) &&
                   (pvVar7 = GetObjectRecord(*(short *)(iVar6 + 2),0),
                   (*(uint *)((int)pvVar7 + 0x3a) & 0x1020) == 0x20)) {
                  sVar10 = *(short *)(iVar6 + 2);
                  break;
                }
                sVar12 = sVar12 + 1;
                iVar6 = (int)sVar12;
              } while (iVar6 < SelectionCount);
            }
            uVar5 = GroupSelection((uint)(-1 < sVar10));
            pvVar7 = GetObjectRecord(uVar5,0);
            if (sVar10 < 0) {
              FUN_100084e0(2);
            }
            else {
              *(uint *)((int)pvVar7 + 0x3a) = *(uint *)((int)pvVar7 + 0x3a) | 8;
              *(int *)((int)pvVar7 + 0x2a) = *(int *)((int)pvVar7 + 0x2a) + -10000000;
              FUN_100084e0(2);
              *(int *)((int)pvVar7 + 0x2a) = *(int *)((int)pvVar7 + 0x2a) + 10000000;
              sVar12 = 0;
              if (0 < SelectionCount) {
                iVar6 = 0;
                do {
                  psVar4 = *(short **)(CadRecords + *(int *)(SelectionList + iVar6 * 4) * 4);
                  if (psVar4 != (short *)0x0) {
                    FUN_10009170(psVar4);
                  }
                  sVar12 = sVar12 + 1;
                  iVar6 = (int)sVar12;
                } while (iVar6 < SelectionCount);
              }
              pvVar7 = GetObjectRecord(sVar10,0);
              *(uint *)((int)pvVar7 + 0x3a) = *(uint *)((int)pvVar7 + 0x3a) | 0x80;
              pvVar8 = GetObjectRecord(uVar5,0);
              if (((byte)*(undefined4 *)((int)pvVar8 + 0x3a) & 7) != 6) {
                pvVar8 = GetObjectRecord(sVar10,3);
                pvVar9 = GetObjectRecord(uVar5,3);
                if (pvVar9 != (void *)0x0) {
                  if (pvVar8 == (void *)0x0) {
                    *(int *)((int)pvVar9 + 0x12) =
                         *(int *)((int)pvVar7 + 0x26) + *(int *)((int)pvVar7 + 0x1a) / 2;
                    *(int *)((int)pvVar9 + 0x16) =
                         *(int *)((int)pvVar7 + 0x2a) + *(int *)((int)pvVar7 + 0x1e) / 2;
                    *(int *)((int)pvVar9 + 0x1a) =
                         *(int *)((int)pvVar7 + 0x2e) + *(int *)((int)pvVar7 + 0x22) / 2;
                  }
                  else {
                    *(int *)((int)pvVar9 + 0x12) =
                         *(int *)((int)pvVar8 + 0x12) + *(int *)((int)pvVar7 + 0x26);
                    *(int *)((int)pvVar9 + 0x16) =
                         *(int *)((int)pvVar8 + 0x16) + *(int *)((int)pvVar7 + 0x2a);
                    *(int *)((int)pvVar9 + 0x1a) =
                         *(int *)((int)pvVar7 + 0x2e) + *(int *)((int)pvVar8 + 0x1a);
                  }
                }
              }
            }
            sVar10 = 0;
            if (0 < SelectionCount) {
              iVar6 = 0;
              do {
                iVar6 = *(int *)(CadRecords + *(int *)(SelectionList + iVar6 * 4) * 4);
                if (iVar6 != 0) {
                  puVar1 = (uint *)(iVar6 + 0x84);
                  *puVar1 = *puVar1 | 0x80000000;
                }
                sVar10 = sVar10 + 1;
                iVar6 = (int)sVar10;
              } while (iVar6 < SelectionCount);
            }
          }
        }
      }
      sVar11 = sVar11 + 1;
      iVar6 = (int)sVar11;
    } while (iVar6 < DAT_1001bc6c);
  }
  sVar11 = 0;
  if (0 < DAT_1001bc6c) {
    iVar6 = 0;
    do {
      puVar2 = (ushort *)(DAT_1001bc5c + iVar6 * 0x98);
      if ((puVar2 != (ushort *)0x0) &&
         (pvVar7 = GetObjectRecord(*puVar2,0), (*(uint *)((int)pvVar7 + 0x3a) & 0x1020) == 0x1020))
      {
        SelectionCount = 0;
        uVar5 = *puVar2;
        pvVar7 = GetObjectRecord(uVar5,0);
        while (((pvVar7 != (void *)0x0 && (((byte)*(undefined4 *)((int)pvVar7 + 0x3a) & 7) == 6)) &&
               (*(int *)((int)pvVar7 + 8) != 0))) {
          pvVar7 = (void *)((int)pvVar7 + *(int *)((int)pvVar7 + 8));
          uVar5 = *(ushort *)((int)pvVar7 + 6);
          uVar3 = *(uint *)((int)pvVar7 + 0x3a);
          while ((uVar3 & 7) != 2) {
            if (((uVar3 & 7) != 6) && (iVar6 = *(int *)((int)pvVar7 + 0xc), iVar6 != 0)) {
              uVar5 = *(ushort *)((int)pvVar7 + iVar6 + 6);
              pvVar7 = (void *)((int)pvVar7 + iVar6);
            }
            uVar3 = *(uint *)((int)pvVar7 + 0x3a);
          }
        }
        SelectBodies(uVar5,0);
        pvVar7 = GetObjectRecord(*puVar2,0);
        *(uint *)((int)pvVar7 + 0x3a) = *(uint *)((int)pvVar7 + 0x3a) | 0x80;
        uVar5 = GroupSelection(1);
        pvVar7 = GetObjectRecord(uVar5,0);
        *(uint *)((int)pvVar7 + 0x3a) = *(uint *)((int)pvVar7 + 0x3a) | 8;
        *(int *)((int)pvVar7 + 0x2a) = *(int *)((int)pvVar7 + 0x2a) + -10000000;
        FUN_100084e0(2);
        *(int *)((int)pvVar7 + 0x2a) = *(int *)((int)pvVar7 + 0x2a) + 10000000;
        sVar10 = 0;
        if (0 < SelectionCount) {
          iVar6 = 0;
          do {
            psVar4 = *(short **)(CadRecords + *(int *)(SelectionList + iVar6 * 4) * 4);
            if (psVar4 != (short *)0x0) {
              FUN_10009170(psVar4);
            }
            sVar10 = sVar10 + 1;
            iVar6 = (int)sVar10;
          } while (iVar6 < SelectionCount);
        }
      }
      sVar11 = sVar11 + 1;
      iVar6 = (int)sVar11;
    } while (iVar6 < DAT_1001bc6c);
  }
  sVar11 = 0;
  if (0 < DAT_1001bc6c) {
    iVar6 = 0;
    do {
      iVar6 = DAT_1001bc5c + iVar6 * 0x98;
      if (iVar6 != 0) {
        puVar1 = (uint *)(iVar6 + 0x84);
        *puVar1 = *puVar1 & 0x7fffffff;
      }
      sVar11 = sVar11 + 1;
      iVar6 = (int)sVar11;
    } while (iVar6 < DAT_1001bc6c);
  }
  return;
}

/* 1000a200  AttachChassisLoads  (inferred) */
void AttachChassisLoads(void)

{
  ushort *puVar1;
  ushort objectId;
  void *pvVar2;
  byte bVar3;
  void *pvVar4;
  short sVar5;
  short sVar6;
  int iVar7;
  void *pvVar8;
  void *pvVar9;
  undefined2 extraout_var;
  
  sVar6 = 0;
  if (0 < DAT_1001bc6c) {
    iVar7 = 0;
    do {
      puVar1 = (ushort *)(DAT_1001bc5c + iVar7 * 0x98);
      if ((puVar1 != (ushort *)0x0) &&
         (pvVar8 = GetObjectRecord(*puVar1,0),
         ((byte)*(undefined4 *)((int)pvVar8 + 0x3a) & 0x68) == 0x40)) {
        GetObjectRecord(*puVar1,0);
        objectId = puVar1[1];
        puVar1[1] = 0;
        SelectionCount = 0;
        SelectBodies(*puVar1,5);
        puVar1[1] = objectId;
        sVar5 = 0;
        if (0 < SelectionCount) {
          iVar7 = 0;
          do {
            pvVar9 = GetObjectRecord(objectId,0);
            pvVar8 = GetObjectRecord(*(short *)(SelectionList + iVar7 * 4),0);
            if ((pvVar8 != (void *)0x0) && (pvVar9 != (void *)0x0)) {
              bVar3 = (byte)*(undefined4 *)((int)*(void **)((int)pvVar8 + 0x10) + 0x3a);
              pvVar2 = *(void **)((int)pvVar8 + 0x10);
              while (pvVar4 = pvVar2, (bVar3 & 7) == 6) {
                if (pvVar8 == pvVar9) goto LAB_1000a337;
                pvVar2 = *(void **)((int)pvVar4 + 0x10);
                bVar3 = (byte)*(undefined4 *)((int)pvVar2 + 0x3a);
                pvVar8 = pvVar4;
              }
              if (((pvVar8 != pvVar9) && (*(void **)((int)pvVar8 + 0x10) != pvVar9)) &&
                 ((*(uint *)((int)pvVar8 + 0x3a) & 0x1020) != 0x1020)) {
                iVar7 = *(int *)(CadRecords + (uint)*(ushort *)((int)pvVar8 + 6) * 4);
                if (iVar7 != 0) {
                  *(ushort *)(iVar7 + 2) = objectId;
                }
                iVar7 = *(int *)((int)pvVar8 + 0x10);
                AttachSectionLoad(pvVar8,(int)pvVar9);
                if (*(int *)(iVar7 + 8) == 0) {
                  DeleteObject((HGDIOBJ)CONCAT22(extraout_var,*(undefined2 *)(iVar7 + 6)));
                  PopScl(0);
                }
              }
            }
LAB_1000a337:
            sVar5 = sVar5 + 1;
            iVar7 = (int)sVar5;
          } while (iVar7 < SelectionCount);
        }
      }
      sVar6 = sVar6 + 1;
      iVar7 = (int)sVar6;
    } while (iVar7 < DAT_1001bc6c);
  }
  return;
}

/* 1000a380  FUN_1000a380  (call target) */
void FUN_1000a380(void)

{
  short *psVar1;
  short objectId;
  int iVar2;
  void *pvVar3;
  short sVar4;
  void *pvVar5;
  
  sVar4 = 0;
  if (0 < DAT_1001bc6c) {
    iVar2 = 0;
    do {
      psVar1 = (short *)(DAT_1001bc5c + iVar2 * 0x98);
      if (psVar1 != (short *)0x0) {
        pvVar3 = GetObjectRecord(*psVar1,0);
        if (pvVar3 != (void *)0x0) {
          *(uint *)((int)pvVar3 + 0x3a) = *(uint *)((int)pvVar3 + 0x3a) & 0xffffff7f;
        }
      }
      sVar4 = sVar4 + 1;
      iVar2 = (int)sVar4;
    } while (iVar2 < DAT_1001bc6c);
  }
  pvVar3 = GetObjectRecord(0,0);
  if (*(int *)((int)pvVar3 + 8) != 0) {
    iVar2 = (int)pvVar3 + *(int *)((int)pvVar3 + 8);
    while( true ) {
      if ((*(byte *)(iVar2 + 0x3a) & 8) != 0) {
        pvVar3 = GetObjectRecord(*(short *)(iVar2 + 6),3);
        if (pvVar3 != (void *)0x0) {
          *(undefined2 *)((int)pvVar3 + 8) = 0;
          *(undefined2 *)((int)pvVar3 + 6) = 0;
          *(undefined2 *)((int)pvVar3 + 4) = 0;
        }
        *(uint *)(iVar2 + 0x3a) = *(uint *)(iVar2 + 0x3a) & 0xfffffff7;
        SelectBodies(*(ushort *)(iVar2 + 6),5);
        FUN_100084e0(2);
      }
      if (*(int *)(iVar2 + 0xc) == 0) break;
      iVar2 = iVar2 + *(int *)(iVar2 + 0xc);
    }
  }
  sVar4 = 0;
  if (0 < DAT_1001bc6c) {
    iVar2 = 0;
    do {
      psVar1 = (short *)(DAT_1001bc5c + iVar2 * 0x98);
      if (psVar1 != (short *)0x0) {
        pvVar3 = GetObjectRecord(*psVar1,0);
        if (((byte)*(undefined4 *)((int)pvVar3 + 0x3a) & 0x68) == 0x40) {
          objectId = psVar1[1];
          while( true ) {
            pvVar3 = GetObjectRecord(objectId,0);
            iVar2 = *(int *)((int)pvVar3 + 8);
            if (iVar2 == 0) break;
            pvVar5 = (void *)((int)pvVar3 + iVar2);
            if (*(short *)((int)pvVar3 + iVar2 + 6) == *psVar1) {
              if (*(int *)((int)pvVar5 + 0xc) == 0) break;
              pvVar5 = (void *)((int)pvVar5 + *(int *)((int)pvVar5 + 0xc));
            }
            iVar2 = *(int *)(CadRecords + (uint)*(ushort *)((int)pvVar5 + 6) * 4);
            if (iVar2 != 0) {
              *(undefined2 *)(iVar2 + 2) = 0;
            }
            pvVar3 = GetObjectRecord(0,0);
            AttachSectionLoad(pvVar5,(int)pvVar3);
          }
        }
      }
      sVar4 = sVar4 + 1;
      iVar2 = (int)sVar4;
    } while (iVar2 < DAT_1001bc6c);
  }
  SelectionCount = 0;
  return;
}

/* 1000a500  FindHingeLeaves  (inferred) */
void __cdecl FindHingeLeaves(int param_1,undefined2 *param_2,undefined2 *param_3)

{
  int iVar1;
  
  if (((byte)*(uint *)(param_1 + 0x3a) & 7) == 2) {
    if ((*(uint *)(param_1 + 0x3a) & 0x200) != 0) {
      *param_2 = *(undefined2 *)(param_1 + 6);
    }
    if ((*(uint *)(param_1 + 0x3a) & 0x400) != 0) {
      *param_3 = *(undefined2 *)(param_1 + 6);
    }
  }
  else if (*(int *)(param_1 + 8) != 0) {
    iVar1 = param_1 + *(int *)(param_1 + 8);
    while( true ) {
      FindHingeLeaves(iVar1,param_2,param_3);
      if (*(int *)(iVar1 + 0xc) == 0) break;
      iVar1 = iVar1 + *(int *)(iVar1 + 0xc);
    }
  }
  return;
}

/* 1000a570  ActivateHingeGroup  (inferred) */
void ActivateHingeGroup(void)

{
  uint uVar1;
  int iVar2;
  void *pvVar3;
  void *pvVar4;
  void *pvVar5;
  void *pvVar6;
  short sVar7;
  short sVar8;
  ushort uVar9;
  uint uVar10;
  int iVar11;
  short *psVar12;
  undefined4 *puVar13;
  undefined4 *puVar14;
  uint uVar15;
  undefined4 uVar16;
  undefined4 local_30;
  short *local_2c;
  uint local_28;
  undefined4 local_24;
  undefined4 *local_20;
  undefined4 *local_1c;
  uint local_18;
  undefined4 local_14;
  undefined4 local_10;
  int local_c;
  void *local_8;
  void *local_4;
  
  iVar2 = 0;
  local_1c = (undefined4 *)0x0;
  local_20 = (undefined4 *)0x0;
  local_c = 0;
  if (0 < DAT_1001bc6c) {
    do {
      local_2c = (short *)(DAT_1001bc5c + iVar2 * 0x98);
      if ((local_2c != (short *)0x0) &&
         (pvVar3 = GetObjectRecord(*local_2c,0), (*(uint *)((int)pvVar3 + 0x3a) & 0x100) == 0x100))
      {
        local_30 = 0;
        local_24 = 0;
        pvVar3 = GetObjectRecord(*local_2c,0);
        FindHingeLeaves((int)pvVar3,(undefined2 *)&local_24,(undefined2 *)&local_30);
        if (((short)local_24 != 0) && ((short)local_30 != 0)) {
          *(uint *)(local_2c + 0x42) = *(uint *)(local_2c + 0x42) & 0xfeffffff;
          pvVar3 = GetObjectRecord(*local_2c,0);
          iVar2 = *(int *)((int)pvVar3 + 0x10);
          uVar1 = *(uint *)(iVar2 + 0x3a);
          *(uint *)(iVar2 + 0x3a) = uVar1 & 0xfffffffd;
          local_8 = GetObjectRecord((short)local_24,0);
          local_4 = GetObjectRecord((short)local_30,0);
          SelectionCount = 0;
          SelectBodies((ushort)local_24,8);
          uVar10 = SelectionCount;
          local_18 = SelectionCount;
          if (SelectionCount != 0) {
            local_20 = realloc(local_20,SelectionCount * 4);
            puVar13 = SelectionList;
            puVar14 = local_20;
            for (uVar10 = uVar10 & 0x3fffffff; uVar10 != 0; uVar10 = uVar10 - 1) {
              *puVar14 = *puVar13;
              puVar13 = puVar13 + 1;
              puVar14 = puVar14 + 1;
            }
            for (iVar11 = 0; iVar11 != 0; iVar11 = iVar11 + -1) {
              *(undefined1 *)puVar14 = *(undefined1 *)puVar13;
              puVar13 = (undefined4 *)((int)puVar13 + 1);
              puVar14 = (undefined4 *)((int)puVar14 + 1);
            }
          }
          uVar15 = local_18;
          SelectionCount = 0;
          SelectBodies((ushort)local_30,8);
          uVar10 = SelectionCount;
          local_28 = SelectionCount;
          if (SelectionCount != 0) {
            local_1c = realloc(local_1c,SelectionCount * 4);
            puVar13 = SelectionList;
            puVar14 = local_1c;
            for (uVar10 = uVar10 & 0x3fffffff; uVar10 != 0; uVar10 = uVar10 - 1) {
              *puVar14 = *puVar13;
              puVar13 = puVar13 + 1;
              puVar14 = puVar14 + 1;
            }
            for (iVar11 = 0; iVar11 != 0; iVar11 = iVar11 + -1) {
              *(undefined1 *)puVar14 = *(undefined1 *)puVar13;
              puVar13 = (undefined4 *)((int)puVar13 + 1);
              puVar14 = (undefined4 *)((int)puVar14 + 1);
            }
            uVar15 = local_18;
          }
          sVar7 = 0;
          *(uint *)(iVar2 + 0x3a) = uVar1;
          uVar9 = 0;
          if (0 < (int)uVar15) {
            iVar2 = 0;
            do {
              if (local_20[iVar2] == (int)(short)local_30) goto LAB_1000abe6;
              sVar7 = sVar7 + 1;
              iVar2 = (int)sVar7;
              uVar15 = local_18;
            } while (iVar2 < (int)local_18);
          }
          iVar2 = TouchesFloor(*(int *)(CadRecords + (short)local_24 * 4));
          puVar13 = local_20;
          if (iVar2 == 0) {
            sVar7 = 0;
            if (0 < (int)uVar15) {
              iVar2 = 0;
              do {
                iVar2 = TouchesFloor(*(int *)(CadRecords + puVar13[iVar2] * 4));
                if (iVar2 != 0) goto LAB_1000a799;
                sVar7 = sVar7 + 1;
                iVar2 = (int)sVar7;
              } while (iVar2 < (int)uVar15);
            }
          }
          else {
LAB_1000a799:
            uVar9 = 2;
          }
          iVar2 = TouchesFloor(*(int *)(CadRecords + (short)local_30 * 4));
          puVar13 = local_1c;
          uVar1 = local_28;
          if (iVar2 == 0) {
            sVar7 = 0;
            if (0 < (int)local_28) {
              iVar2 = 0;
              do {
                iVar2 = TouchesFloor(*(int *)(CadRecords + puVar13[iVar2] * 4));
                if (iVar2 != 0) goto LAB_1000a7ed;
                sVar7 = sVar7 + 1;
                iVar2 = (int)sVar7;
              } while (iVar2 < (int)uVar1);
            }
          }
          else {
LAB_1000a7ed:
            uVar9 = uVar9 | 1;
          }
          psVar12 = local_2c;
          if ((uVar9 == 0) && (pvVar3 = GetObjectRecord(*local_2c,0), pvVar3 != (void *)0x0)) {
            while (*(short *)((int)pvVar3 + 6) != 0) {
              if (((*(uint *)((int)pvVar3 + 0x3a) & 0x804) == 0x804) ||
                 (pvVar3 = *(void **)((int)pvVar3 + 0x10), pvVar3 == (void *)0x0)) break;
            }
            if ((pvVar3 != (void *)0x0) &&
               ((*(short *)((int)pvVar3 + 6) != 0 && (*(int *)((int)pvVar3 + 8) != 0)))) {
              iVar2 = (int)pvVar3 + *(int *)((int)pvVar3 + 8);
              while( true ) {
                if (((*(uint *)(iVar2 + 0x3a) & 0x100) == 0x100) && (*(int *)(iVar2 + 8) != 0)) {
                  local_10 = 0;
                  local_14 = 0;
                  FindHingeLeaves(iVar2,(undefined2 *)&local_10,(undefined2 *)&local_14);
                  if ((((short)local_10 != 0) && ((short)local_14 != 0)) &&
                     (((pvVar3 = GetObjectRecord((short)local_10,0), pvVar3 != (void *)0x0 &&
                       ((*(uint *)((int)pvVar3 + 0x3a) & 0x800) != 0)) ||
                      ((pvVar3 = GetObjectRecord((short)local_14,0), pvVar3 != (void *)0x0 &&
                       ((*(uint *)((int)pvVar3 + 0x3a) & 0x800) != 0)))))) goto LAB_1000a8e1;
                }
                if (*(int *)(iVar2 + 0xc) == 0) break;
                iVar2 = iVar2 + *(int *)(iVar2 + 0xc);
              }
              pvVar3 = (void *)0x0;
LAB_1000a8e1:
              if (pvVar3 != (void *)0x0) {
                sVar7 = *(short *)((int)pvVar3 + 6);
                iVar2 = *(int *)(CadRecords + sVar7 * 4);
                sVar8 = 0;
                if (0 < (int)uVar15) {
                  iVar11 = 0;
                  do {
                    if (*(short *)(local_20 + iVar11) == sVar7) {
                      uVar9 = 2;
                      if ((*(uint *)(iVar2 + 0x84) & 0x1000000) != 0) {
                        *(uint *)(psVar12 + 0x42) = *(uint *)(psVar12 + 0x42) | 0x1000000;
                      }
                      break;
                    }
                    sVar8 = sVar8 + 1;
                    iVar11 = (int)sVar8;
                  } while (iVar11 < (int)uVar15);
                }
                sVar8 = 0;
                if (0 < (int)local_28) {
                  iVar11 = 0;
                  do {
                    psVar12 = local_2c;
                    if (*(short *)(local_1c + iVar11) == sVar7) {
                      uVar9 = uVar9 | 1;
                      if ((*(uint *)(iVar2 + 0x84) & 0x1000000) != 0) {
                        *(uint *)(local_2c + 0x42) = *(uint *)(local_2c + 0x42) | 0x1000000;
                      }
                      break;
                    }
                    sVar8 = sVar8 + 1;
                    iVar11 = (int)sVar8;
                  } while (iVar11 < (int)local_28);
                }
              }
            }
          }
          if (uVar9 == 0) {
            sVar7 = 0;
            if (0 < (int)uVar15) {
              iVar2 = 0;
              do {
                pvVar3 = GetObjectRecord(*(short *)(local_20 + iVar2),0);
                if (((byte)*(undefined4 *)((int)pvVar3 + 0x3a) & 0x68) == 0x40) {
                  uVar9 = 2;
                  *(uint *)(psVar12 + 0x42) = *(uint *)(psVar12 + 0x42) | 0x1000000;
                  break;
                }
                sVar7 = sVar7 + 1;
                iVar2 = (int)sVar7;
              } while (iVar2 < (int)uVar15);
            }
            sVar7 = 0;
            if (0 < (int)local_28) {
              iVar2 = 0;
              do {
                pvVar3 = GetObjectRecord(*(short *)(local_1c + iVar2),0);
                if (((byte)*(undefined4 *)((int)pvVar3 + 0x3a) & 0x68) == 0x40) {
                  uVar9 = uVar9 | 1;
                  *(uint *)(psVar12 + 0x42) = *(uint *)(psVar12 + 0x42) | 0x1000000;
                  break;
                }
                sVar7 = sVar7 + 1;
                iVar2 = (int)sVar7;
              } while (iVar2 < (int)local_28);
            }
            puVar13 = local_20;
            if (uVar9 == 0) {
              sVar7 = 0;
              if (0 < (int)uVar15) {
                iVar2 = 0;
                do {
                  iVar2 = FUN_1000ac50(*(short *)(puVar13 + iVar2));
                  if (iVar2 != 0) {
                    uVar9 = 2;
                    break;
                  }
                  sVar7 = sVar7 + 1;
                  iVar2 = (int)sVar7;
                } while (iVar2 < (int)uVar15);
              }
              puVar13 = local_1c;
              uVar1 = local_28;
              sVar7 = 0;
              if (0 < (int)local_28) {
                iVar2 = 0;
                do {
                  iVar2 = FUN_1000ac50(*(short *)(puVar13 + iVar2));
                  if (iVar2 != 0) {
                    uVar9 = uVar9 | 1;
                    break;
                  }
                  sVar7 = sVar7 + 1;
                  iVar2 = (int)sVar7;
                } while (iVar2 < (int)uVar1);
              }
            }
          }
          if (uVar9 == 0) {
            uVar9 = 1;
          }
          if ((uVar9 == 1) || (uVar9 == 2)) {
            pvVar3 = GetObjectRecord(*psVar12,0);
            iVar2 = *(int *)((int)pvVar3 + 0x10);
            uVar1 = *(uint *)(iVar2 + 0x3a);
            *(uint *)(iVar2 + 0x3a) = uVar1 & 0xfffffffd;
            SelectionCount = 0;
            if (uVar9 == 1) {
              *(uint *)((int)local_8 + 0x3a) = *(uint *)((int)local_8 + 0x3a) | 0x800;
              SelectBodies((ushort)local_24,8);
              uVar16 = local_24;
            }
            else {
              *(uint *)((int)local_4 + 0x3a) = *(uint *)((int)local_4 + 0x3a) | 0x800;
              SelectBodies((ushort)local_30,8);
              uVar16 = local_30;
            }
            SelectBodies((ushort)uVar16,0x800);
            *(uint *)(iVar2 + 0x3a) = uVar1;
            pvVar3 = CreateAssembly();
            if (pvVar3 != (void *)0x0) {
              *(uint *)((int)pvVar3 + 0x3a) = *(uint *)((int)pvVar3 + 0x3a) | 0x804;
              pvVar4 = GetObjectRecord(*(short *)((int)pvVar3 + 6),3);
              if (uVar9 == 1) {
                pvVar5 = GetObjectRecord((short)local_24,0);
                pvVar5 = *(void **)((int)pvVar5 + 0x10);
                sVar7 = *(short *)((int)pvVar5 + 6);
              }
              else {
                pvVar5 = GetObjectRecord((short)local_30,0);
                pvVar5 = *(void **)((int)pvVar5 + 0x10);
                sVar7 = *(short *)((int)pvVar5 + 6);
              }
              pvVar6 = GetObjectRecord(sVar7,3);
              if ((pvVar4 != (void *)0x0) && (pvVar6 != (void *)0x0)) {
                *(undefined4 *)((int)pvVar4 + 0x12) = *(undefined4 *)((int)pvVar6 + 0x12);
                *(undefined4 *)((int)pvVar4 + 0x16) = *(undefined4 *)((int)pvVar6 + 0x16);
                *(undefined4 *)((int)pvVar4 + 0x1a) = *(undefined4 *)((int)pvVar6 + 0x1a);
                for (; pvVar5 != pvVar3; pvVar5 = *(void **)((int)pvVar5 + 0x10)) {
                  *(int *)((int)pvVar4 + 0x12) =
                       *(int *)((int)pvVar4 + 0x12) + *(int *)((int)pvVar5 + 0x26);
                  *(int *)((int)pvVar4 + 0x16) =
                       *(int *)((int)pvVar4 + 0x16) + *(int *)((int)pvVar5 + 0x2a);
                  *(int *)((int)pvVar4 + 0x1a) =
                       *(int *)((int)pvVar4 + 0x1a) + *(int *)((int)pvVar5 + 0x2e);
                }
              }
            }
          }
          else {
            *(uint *)(psVar12 + 0x42) = *(uint *)(psVar12 + 0x42) & 0xfeffffff;
          }
        }
      }
LAB_1000abe6:
      local_c = local_c + 1;
      iVar2 = (int)(short)local_c;
    } while (iVar2 < DAT_1001bc6c);
  }
  puVar13 = local_1c;
  if (local_20 != (undefined4 *)0x0) {
    free(local_20);
  }
  if (puVar13 != (undefined4 *)0x0) {
    free(puVar13);
  }
  return;
}

/* 1000ac50  FUN_1000ac50  (call target) */
undefined4 __cdecl FUN_1000ac50(short param_1)

{
  short objectId;
  int iVar1;
  void *pvVar2;
  
  iVar1 = *(int *)(CadRecords + param_1 * 4);
  if ((iVar1 != 0) && (objectId = *(short *)(iVar1 + 2), objectId != 0)) {
    pvVar2 = GetObjectRecord(objectId,0);
    if (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 0x68) == 0x20) {
      return 1;
    }
  }
  return 0;
}

/* 1000ac90  DetectHingeAnchor  (inferred) */
ushort __cdecl DetectHingeAnchor(short param_1)

{
  ushort uVar1;
  void *pvVar2;
  short sVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  undefined4 *puVar8;
  undefined4 *puVar9;
  undefined4 *local_18;
  undefined4 local_14;
  undefined4 *local_10;
  undefined4 local_c;
  undefined4 *local_8;
  uint local_4;
  
  uVar7 = SelectionCount;
  uVar1 = 0;
  local_18 = (undefined4 *)0x0;
  local_10 = (undefined4 *)0x0;
  local_8 = (undefined4 *)0x0;
  local_4 = SelectionCount;
  if (SelectionCount != 0) {
    local_8 = malloc(SelectionCount * 4);
    puVar8 = SelectionList;
    puVar9 = local_8;
    for (uVar4 = uVar7 & 0x3fffffff; uVar4 != 0; uVar4 = uVar4 - 1) {
      *puVar9 = *puVar8;
      puVar8 = puVar8 + 1;
      puVar9 = puVar9 + 1;
    }
    for (iVar5 = 0; iVar5 != 0; iVar5 = iVar5 + -1) {
      *(undefined1 *)puVar9 = *(undefined1 *)puVar8;
      puVar8 = (undefined4 *)((int)puVar8 + 1);
      puVar9 = (undefined4 *)((int)puVar9 + 1);
    }
  }
  pvVar2 = GetObjectRecord(param_1,0);
  if ((*(uint *)((int)pvVar2 + 0x3a) & 0x100) == 0x100) {
    local_14 = 0;
    local_c = 0;
    pvVar2 = GetObjectRecord(param_1,0);
    FindHingeLeaves((int)pvVar2,(undefined2 *)&local_c,(undefined2 *)&local_14);
    if (((ushort)local_c != 0) && ((short)local_14 != 0)) {
      SelectionCount = 0;
      SelectBodies((ushort)local_c,8);
      uVar7 = SelectionCount;
      if (SelectionCount != 0) {
        local_18 = realloc((void *)0x0,SelectionCount * 4);
        puVar8 = SelectionList;
        puVar9 = local_18;
        for (uVar4 = uVar7 & 0x3fffffff; uVar4 != 0; uVar4 = uVar4 - 1) {
          *puVar9 = *puVar8;
          puVar8 = puVar8 + 1;
          puVar9 = puVar9 + 1;
        }
        for (iVar5 = 0; iVar5 != 0; iVar5 = iVar5 + -1) {
          *(undefined1 *)puVar9 = *(undefined1 *)puVar8;
          puVar8 = (undefined4 *)((int)puVar8 + 1);
          puVar9 = (undefined4 *)((int)puVar9 + 1);
        }
      }
      SelectionCount = 0;
      SelectBodies((ushort)local_14,8);
      uVar4 = SelectionCount;
      if (SelectionCount != 0) {
        local_10 = realloc((void *)0x0,SelectionCount * 4);
        puVar8 = SelectionList;
        puVar9 = local_10;
        for (uVar6 = uVar4 & 0x3fffffff; uVar6 != 0; uVar6 = uVar6 - 1) {
          *puVar9 = *puVar8;
          puVar8 = puVar8 + 1;
          puVar9 = puVar9 + 1;
        }
        for (iVar5 = 0; iVar5 != 0; iVar5 = iVar5 + -1) {
          *(undefined1 *)puVar9 = *(undefined1 *)puVar8;
          puVar8 = (undefined4 *)((int)puVar8 + 1);
          puVar9 = (undefined4 *)((int)puVar9 + 1);
        }
      }
      puVar8 = local_10;
      iVar5 = 0;
      sVar3 = 0;
      uVar1 = 0;
      if (0 < (int)uVar7) {
        do {
          if (local_18[iVar5] == (int)(short)local_14) goto LAB_1000af88;
          sVar3 = sVar3 + 1;
          iVar5 = (int)sVar3;
        } while (iVar5 < (int)uVar7);
      }
      iVar5 = TouchesFloor(*(int *)(CadRecords + (short)local_c * 4));
      if (iVar5 == 0) {
        sVar3 = 0;
        if (0 < (int)uVar7) {
          iVar5 = 0;
          do {
            iVar5 = TouchesFloor(*(int *)(CadRecords + local_18[iVar5] * 4));
            if (iVar5 != 0) {
              uVar1 = 2;
              break;
            }
            sVar3 = sVar3 + 1;
            iVar5 = (int)sVar3;
          } while (iVar5 < (int)uVar7);
        }
      }
      else {
        uVar1 = 2;
      }
      iVar5 = TouchesFloor(*(int *)(CadRecords + (short)local_14 * 4));
      if (iVar5 == 0) {
        sVar3 = 0;
        if (0 < (int)uVar4) {
          iVar5 = 0;
          do {
            iVar5 = TouchesFloor(*(int *)(CadRecords + puVar8[iVar5] * 4));
            if (iVar5 != 0) goto LAB_1000ae8d;
            sVar3 = sVar3 + 1;
            iVar5 = (int)sVar3;
          } while (iVar5 < (int)uVar4);
        }
      }
      else {
LAB_1000ae8d:
        uVar1 = uVar1 | 1;
      }
      if (uVar1 == 0) {
        sVar3 = 0;
        if (0 < (int)uVar7) {
          iVar5 = 0;
          do {
            pvVar2 = GetObjectRecord(*(short *)(local_18 + iVar5),0);
            if (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 0x68) == 0x40) {
              uVar1 = 2;
              break;
            }
            sVar3 = sVar3 + 1;
            iVar5 = (int)sVar3;
          } while (iVar5 < (int)uVar7);
        }
        sVar3 = 0;
        if (0 < (int)uVar4) {
          iVar5 = 0;
          do {
            pvVar2 = GetObjectRecord(*(short *)(puVar8 + iVar5),0);
            if (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 0x68) == 0x40) {
              uVar1 = uVar1 | 1;
              break;
            }
            sVar3 = sVar3 + 1;
            iVar5 = (int)sVar3;
          } while (iVar5 < (int)uVar4);
        }
        if (uVar1 == 0) {
          sVar3 = 0;
          if (0 < (int)uVar7) {
            iVar5 = 0;
            do {
              iVar5 = FUN_1000ac50(*(short *)(local_18 + iVar5));
              if (iVar5 != 0) {
                uVar1 = 2;
                break;
              }
              sVar3 = sVar3 + 1;
              iVar5 = (int)sVar3;
            } while (iVar5 < (int)uVar7);
          }
          sVar3 = 0;
          if (0 < (int)uVar4) {
            iVar5 = 0;
            do {
              iVar5 = FUN_1000ac50(*(short *)(puVar8 + iVar5));
              if (iVar5 != 0) {
                uVar1 = uVar1 | 1;
                break;
              }
              sVar3 = sVar3 + 1;
              iVar5 = (int)sVar3;
            } while (iVar5 < (int)uVar4);
          }
          if (uVar1 == 0) {
            uVar1 = 1;
          }
        }
      }
LAB_1000af88:
      uVar7 = local_4;
    }
  }
  SelectionCount = uVar7;
  if (uVar7 != 0) {
    puVar8 = local_8;
    puVar9 = SelectionList;
    for (; uVar7 != 0; uVar7 = uVar7 - 1) {
      *puVar9 = *puVar8;
      puVar8 = puVar8 + 1;
      puVar9 = puVar9 + 1;
    }
  }
  if (local_8 != (undefined4 *)0x0) {
    free(local_8);
  }
  if (local_18 != (undefined4 *)0x0) {
    free(local_18);
  }
  if (local_10 != (undefined4 *)0x0) {
    free(local_10);
  }
  if (uVar1 == 3) {
    uVar1 = 0;
  }
  return uVar1;
}

/* 1000b040  FUN_1000b040  (call target) */
void FUN_1000b040(void)

{
  uint *puVar1;
  short sVar2;
  int iVar3;
  uint uVar4;
  void *pvVar5;
  short *psVar6;
  short sVar7;
  void *pvVar8;
  void *pvVar9;
  undefined4 local_8;
  undefined4 local_4;
  
  do {
    pvVar5 = GetObjectRecord(0,0);
    iVar3 = *(int *)((int)pvVar5 + 8);
    while ((iVar3 != 0 && (((byte)*(undefined4 *)((int)pvVar5 + 0x3a) & 7) != 2))) {
      pvVar5 = (void *)((int)pvVar5 + iVar3);
      iVar3 = *(int *)((int)pvVar5 + 8);
    }
    if (pvVar5 == (void *)0x0) {
      return;
    }
    do {
      uVar4 = *(uint *)((int)pvVar5 + 0x3a);
      if (((byte)uVar4 & 7) == 2) {
        *(uint *)((int)pvVar5 + 0x3a) = uVar4 & 0xfffff7ff;
      }
      else if ((uVar4 & 0x100) == 0x100) {
        iVar3 = *(int *)(CadRecords + (uint)*(ushort *)((int)pvVar5 + 6) * 4);
        if (iVar3 != 0) {
          puVar1 = (uint *)(iVar3 + 0x84);
          *puVar1 = *puVar1 & 0xfeffffff;
        }
        local_8 = 0;
        local_4 = 0;
        FindHingeLeaves((int)pvVar5,(undefined2 *)&local_4,(undefined2 *)&local_8);
        if (((short)local_4 != 0) && ((short)local_8 != 0)) {
          pvVar8 = GetObjectRecord((short)local_4,3);
          if (pvVar8 != (void *)0x0) {
            *(undefined2 *)((int)pvVar8 + 4) = 0;
            *(undefined2 *)((int)pvVar8 + 6) = 0;
            *(undefined2 *)((int)pvVar8 + 8) = 0;
          }
          pvVar8 = GetObjectRecord((short)local_8,3);
          if (pvVar8 != (void *)0x0) {
            *(undefined2 *)((int)pvVar8 + 4) = 0;
            *(undefined2 *)((int)pvVar8 + 6) = 0;
            *(undefined2 *)((int)pvVar8 + 8) = 0;
          }
        }
        sVar2 = *(short *)((int)pvVar5 + 6);
        pvVar8 = pvVar5;
        while (sVar2 != 0) {
          WrapAssembly((int)pvVar8,1);
          pvVar8 = *(void **)((int)pvVar8 + 0x10);
          sVar2 = *(short *)((int)pvVar8 + 6);
        }
      }
      else if ((uVar4 & 0x800) != 0) {
        *(uint *)((int)pvVar5 + 0x3a) = *(uint *)((int)pvVar5 + 0x3a) & 0xfffff7ff;
        pvVar8 = pvVar5;
        if (*(int *)((int)pvVar5 + 8) != 0) {
          iVar3 = *(int *)((int)pvVar5 + 0x10);
          pvVar8 = (void *)((int)pvVar5 + *(int *)((int)pvVar5 + 8));
          while( true ) {
            if (*(int *)((int)pvVar8 + 0xc) == 0) {
              pvVar9 = (void *)0x0;
            }
            else {
              pvVar9 = (void *)((int)pvVar8 + *(int *)((int)pvVar8 + 0xc));
            }
            AttachSectionLoad(pvVar8,iVar3);
            if (pvVar9 == (void *)0x0) break;
            pvVar8 = pvVar9;
          }
          sVar2 = *(short *)(iVar3 + 6);
          sVar7 = 0;
          psVar6 = DAT_1001bc5c;
          if (0 < DAT_1001bc6c) {
            psVar6 = DAT_1001bc5c + 1;
            do {
              if (*psVar6 == *(short *)((int)pvVar5 + 6)) {
                *psVar6 = sVar2;
              }
              psVar6 = psVar6 + 0x4c;
              sVar7 = sVar7 + 1;
            } while (sVar7 < DAT_1001bc6c);
          }
          DeleteObject((HGDIOBJ)CONCAT22((short)((uint)psVar6 >> 0x10),
                                         *(undefined2 *)((int)pvVar5 + 6)));
          PopScl(0);
          if (sVar2 != 0) {
            pvVar5 = GetObjectRecord(sVar2,0);
            WrapAssembly((int)pvVar5,1);
          }
        }
        break;
      }
      if (*(int *)((int)pvVar5 + 0xc) == 0) {
        pvVar8 = *(void **)((int)pvVar5 + 0x10);
      }
      else {
        pvVar8 = (void *)((int)pvVar5 + *(int *)((int)pvVar5 + 0xc));
        iVar3 = *(int *)((int)pvVar8 + 8);
        while ((iVar3 != 0 && (((byte)*(undefined4 *)((int)pvVar8 + 0x3a) & 7) != 2))) {
          pvVar8 = (void *)((int)pvVar8 + iVar3);
          iVar3 = *(int *)((int)pvVar8 + 8);
        }
      }
      pvVar5 = pvVar8;
    } while (pvVar8 != (void *)0x0);
    if (pvVar8 == (void *)0x0) {
      return;
    }
  } while( true );
}

/* 1000b240  FUN_1000b240  (call target) */
void __cdecl FUN_1000b240(short param_1,undefined4 param_2,int param_3,int param_4,int param_5)

{
  bool bVar1;
  undefined4 uVar2;
  void *pvVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  void *local_4;
  
  uVar2 = param_2;
  pvVar3 = GetObjectRecord((short)param_2,0);
  local_4 = GetObjectRecord(param_1,0);
  if ((pvVar3 != (void *)0x0) && (local_4 != (void *)0x0)) {
    local_1c = param_4;
    local_18 = *(int *)((int)pvVar3 + 0x1a) / 2 + param_3;
    local_14 = *(int *)((int)pvVar3 + 0x22) / 2 + param_5;
    AbsolutePosition(&local_18,&local_1c,&local_14,uVar2,0,&param_2,&param_2,&param_2);
    _param_1 = local_1c;
    iVar5 = SelectionCount;
    iVar6 = local_18;
    do {
      bVar1 = false;
      param_4 = 0;
      if (0 < iVar5) {
        iVar4 = 0;
        do {
          pvVar3 = GetObjectRecord(*(short *)(SelectionList + iVar4 * 4),0);
          local_c = 0;
          local_8 = 0;
          local_10 = 0;
          AbsolutePosition(&local_10,&local_8,&local_c,
                           CONCAT22((short)((uint)&param_2 >> 0x10),
                                    *(undefined2 *)(SelectionList + iVar4 * 4)),0,&param_2,&param_2,
                           &param_2);
          if ((local_10 <= local_18) && (local_18 <= *(int *)((int)pvVar3 + 0x1a) + local_10)) {
            if ((local_c <= local_14) && (local_14 <= *(int *)((int)pvVar3 + 0x22) + local_c)) {
              if ((local_8 <= local_1c + 1) &&
                 (iVar5 = *(int *)((int)pvVar3 + 0x1e) + local_8, local_1c + 1 <= iVar5)) {
                bVar1 = true;
                local_1c = iVar5;
              }
              if ((local_8 <= _param_1 + -1) &&
                 (_param_1 + -1 <= *(int *)((int)pvVar3 + 0x1e) + local_8)) {
                _param_1 = local_8;
                bVar1 = true;
              }
            }
          }
          param_4 = param_4 + 1;
          iVar4 = (int)(short)param_4;
          iVar5 = SelectionCount;
          iVar6 = local_18;
        } while (iVar4 < SelectionCount);
      }
    } while (bVar1);
    *(int *)((int)local_4 + 0x26) = iVar6 - *(int *)((int)local_4 + 0x1a) / 2;
    *(int *)((int)local_4 + 0x2a) = _param_1;
    *(int *)((int)local_4 + 0x2e) = local_14 - *(int *)((int)local_4 + 0x22) / 2;
    *(int *)((int)local_4 + 0x1e) = local_1c - _param_1;
  }
  return;
}

/* 1000b410  FUN_1000b410  (call target) */
void __thiscall FUN_1000b410(void *this,int param_1)

{
  int *piVar1;
  void *extraout_ECX;
  void *extraout_ECX_00;
  
  do {
    if ((*(uint *)(param_1 + 0x3a) & 0x100) == 0x100) {
      FUN_1000b450(CONCAT22((short)((uint)this >> 0x10),*(undefined2 *)(param_1 + 6)));
      this = extraout_ECX;
    }
    if (*(int *)(param_1 + 8) != 0) {
      FUN_1000b410(this,*(int *)(param_1 + 8) + param_1);
      this = extraout_ECX_00;
    }
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
  } while (*piVar1 != 0);
  return;
}

/* 1000b450  FUN_1000b450  (call target) */
void __cdecl FUN_1000b450(undefined4 param_1)

{
  int iVar1;
  void *pvVar2;
  void *pvVar3;
  short sVar4;
  undefined4 local_4;
  
  sVar4 = (short)param_1;
  pvVar2 = GetObjectRecord(sVar4,0);
  if ((pvVar2 != (void *)0x0) &&
     (iVar1 = *(int *)((int)pvVar2 + 0x10), (*(uint *)((int)pvVar2 + 0x3a) & 0x100) == 0x100)) {
    param_1 = 0;
    local_4 = 0;
    FindHingeLeaves((int)pvVar2,(undefined2 *)&local_4,(undefined2 *)&param_1);
    if (((short)local_4 != 0) && ((short)param_1 != 0)) {
      pvVar3 = GetObjectRecord((short)local_4,0);
      pvVar3 = GetObjectRecord(*(short *)(*(int *)((int)pvVar3 + 0x10) + 6),3);
      if (pvVar3 != (void *)0x0) {
        *(undefined2 *)((int)pvVar3 + 4) = 0;
        *(undefined2 *)((int)pvVar3 + 6) = 0;
        *(undefined2 *)((int)pvVar3 + 8) = 0;
      }
      pvVar3 = GetObjectRecord((short)param_1,0);
      pvVar3 = GetObjectRecord(*(short *)(*(int *)((int)pvVar3 + 0x10) + 6),3);
      if (pvVar3 != (void *)0x0) {
        *(undefined2 *)((int)pvVar3 + 4) = 0;
        *(undefined2 *)((int)pvVar3 + 6) = 0;
        *(undefined2 *)((int)pvVar3 + 8) = 0;
      }
    }
    pvVar3 = GetObjectRecord(sVar4,3);
    if (pvVar3 != (void *)0x0) {
      *(undefined2 *)((int)pvVar3 + 4) = 0;
      *(undefined2 *)((int)pvVar3 + 6) = 0;
      *(undefined2 *)((int)pvVar3 + 8) = 0;
    }
    if (((*(uint *)(iVar1 + 0x3a) & 0x800) != 0) &&
       (pvVar3 = GetObjectRecord(*(short *)(iVar1 + 6),3), pvVar3 != (void *)0x0)) {
      *(undefined2 *)((int)pvVar3 + 4) = 0;
      *(undefined2 *)((int)pvVar3 + 6) = 0;
      *(undefined2 *)((int)pvVar3 + 8) = 0;
    }
    sVar4 = *(short *)((int)pvVar2 + 6);
    while (sVar4 != 0) {
      WrapAssembly((int)pvVar2,1);
      pvVar2 = *(void **)((int)pvVar2 + 0x10);
      sVar4 = *(short *)((int)pvVar2 + 6);
    }
  }
  return;
}

/* 1000b580  TestGroupBounds  (inferred) */
undefined4 __cdecl TestGroupBounds(int param_1)

{
  ushort uVar1;
  void *pvVar2;
  undefined2 extraout_var;
  int iVar3;
  int iVar4;
  int local_3c;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  undefined1 local_14 [20];
  
  local_34 = *(int *)(param_1 + 0x2a);
  local_30 = *(int *)(param_1 + 0x2e);
  local_38 = *(int *)(param_1 + 0x26);
  local_2c = local_34 + *(int *)(param_1 + 0x1e);
  local_24 = local_30 + *(int *)(param_1 + 0x22);
  local_3c = local_38 + *(int *)(param_1 + 0x1a);
  pvVar2 = GetObjectRecord(*(short *)(param_1 + 6),3);
  if ((pvVar2 != (void *)0x0) &&
     (((*(short *)((int)pvVar2 + 4) != 0 || (*(short *)((int)pvVar2 + 8) != 0)) ||
      (*(short *)((int)pvVar2 + 6) != 0)))) {
    ComposeWorldToLocal(CONCAT22((short)((uint)pvVar2 >> 0x10),*(short *)((int)pvVar2 + 4)),
                        CONCAT22((short)((uint)local_14 >> 0x10),*(undefined2 *)((int)pvVar2 + 6)),
                        CONCAT22(extraout_var,*(undefined2 *)((int)pvVar2 + 8)),local_14);
    iVar4 = *(int *)((int)pvVar2 + 0x12);
    iVar3 = *(int *)((int)pvVar2 + 0x16);
    uVar1 = 0;
    do {
      local_20 = 0;
      local_1c = 0;
      local_18 = 0;
      if ((uVar1 & 1) != 0) {
        local_20 = *(int *)(param_1 + 0x1a);
      }
      if ((uVar1 & 2) != 0) {
        local_1c = *(int *)(param_1 + 0x1e);
      }
      if ((uVar1 & 4) != 0) {
        local_18 = *(int *)(param_1 + 0x22);
      }
      local_20 = local_20 - iVar4;
      local_1c = local_1c - iVar3;
      local_18 = local_18 - *(int *)((int)pvVar2 + 0x1a);
      TransformVector(&local_20,local_14,0xffffffff);
      iVar4 = *(int *)((int)pvVar2 + 0x12);
      iVar3 = *(int *)((int)pvVar2 + 0x16);
      local_20 = local_20 + iVar4;
      local_1c = local_1c + iVar3;
      local_18 = local_18 + *(int *)((int)pvVar2 + 0x1a);
      if (uVar1 == 0) {
        local_3c = local_20;
        local_38 = local_20;
        local_34 = local_1c;
        local_30 = local_18;
        local_2c = local_1c;
        local_24 = local_18;
      }
      else {
        if (local_20 < local_38) {
          local_38 = local_20;
        }
        if (local_1c < local_34) {
          local_34 = local_1c;
        }
        if (local_18 < local_30) {
          local_30 = local_18;
        }
        if (local_3c < local_20) {
          local_3c = local_20;
        }
        if (local_2c < local_1c) {
          local_2c = local_1c;
        }
        if (local_24 < local_18) {
          local_24 = local_18;
        }
      }
      uVar1 = uVar1 + 1;
    } while ((short)uVar1 < 8);
    local_3c = local_3c + *(int *)(param_1 + 0x26);
    local_24 = local_24 + *(int *)(param_1 + 0x2e);
    local_2c = local_2c + *(int *)(param_1 + 0x2a);
    local_34 = local_34 + *(int *)(param_1 + 0x2a);
    local_38 = local_38 + *(int *)(param_1 + 0x26);
    local_30 = local_30 + *(int *)(param_1 + 0x2e);
  }
  iVar4 = *(int *)(param_1 + 0x10);
  if ((((local_38 < 0) || (local_34 < 0)) ||
      ((local_30 < 0 || ((*(int *)(iVar4 + 0x1a) < local_3c || (*(int *)(iVar4 + 0x1e) < local_2c)))
       ))) || (*(int *)(iVar4 + 0x22) < local_24)) {
    return 1;
  }
  return 0;
}

/* 1000b790  ApplyHingeRotation  (inferred) */
short __cdecl ApplyHingeRotation(short objectId,short axis,short degrees,int mode)

{
  int iVar1;
  short sVar2;
  void *pvVar3;
  void *pvVar4;
  void *pvVar5;
  uint uVar6;
  int iVar7;
  short sVar8;
  float10 fVar9;
  longlong lVar10;
  uint local_24;
  undefined4 local_20;
  undefined4 local_1c;
  int local_18;
  void *local_14;
  int local_10;
  int local_c;
  int local_8;
  void *local_4;
  
  local_24 = 0;
  pvVar3 = GetObjectRecord(objectId,0);
  if (pvVar3 == (void *)0x0) {
    return 0;
  }
  iVar7 = *(int *)((int)pvVar3 + 0x10);
  if ((*(uint *)((int)pvVar3 + 0x3a) & 0x100) != 0x100) {
    return 0;
  }
  if ((*(uint *)(iVar7 + 0x3a) & 0x800) == 0) {
    return 0;
  }
  local_20 = 0;
  local_1c = 0;
  local_18 = iVar7;
  FindHingeLeaves((int)pvVar3,(undefined2 *)&local_1c,(undefined2 *)&local_20);
  if ((short)local_1c == 0) {
    return 0;
  }
  if ((short)local_20 == 0) {
    return 0;
  }
  local_c = *(int *)(CadRecords + objectId * 4);
  pvVar3 = GetObjectRecord((short)local_1c,0);
  local_4 = pvVar3;
  pvVar4 = GetObjectRecord((short)local_20,0);
  local_8 = *(int *)(CadRecords + (short)local_1c * 4);
  if (((*(uint *)((int)pvVar4 + 0x3a) ^ *(uint *)((int)pvVar3 + 0x3a)) & 0x800) == 0) {
    return 0;
  }
  iVar1 = *(int *)(local_8 + 0xc);
  if (iVar1 == 1) {
    if (axis == 2) {
      degrees = -degrees;
    }
    if (axis != 1) {
      axis = 2 - axis;
    }
  }
  else if (iVar1 == 2) {
    if ((axis == 0) || (axis == 2)) {
      degrees = -degrees;
    }
  }
  else if (iVar1 == 3) {
    if (axis == 0) {
      degrees = -degrees;
    }
    if (axis != 1) {
      axis = 2 - axis;
    }
  }
  pvVar5 = GetObjectRecord(*(short *)(iVar7 + 6),3);
  if ((*(uint *)((int)pvVar3 + 0x3a) & 0x800) == 0) {
    iVar7 = *(int *)((int)pvVar3 + 0x10);
    degrees = -degrees;
  }
  else {
    iVar7 = *(int *)((int)pvVar4 + 0x10);
  }
  pvVar3 = GetObjectRecord(*(short *)(iVar7 + 6),3);
  if ((pvVar5 == (void *)0x0) || (pvVar3 == (void *)0x0)) {
    return 0;
  }
  iVar7 = (int)axis;
  if (iVar7 == 0) {
    local_24 = (uint)*(ushort *)((int)pvVar5 + 4);
  }
  else if (iVar7 == 1) {
    local_24 = (uint)*(ushort *)((int)pvVar5 + 6);
  }
  else if (iVar7 == 2) {
    local_24 = (uint)*(ushort *)((int)pvVar5 + 8);
  }
  if ((double)(int)degrees < 0.0) {
    fVar9 = (float10)-0.5;
  }
  else {
    fVar9 = (float10)0.5;
  }
  local_14 = pvVar3;
  local_10 = iVar7;
  lVar10 = ftol(fVar9 - (float10)(int)degrees * (float10)-182.04445);
  sVar8 = 0;
  uVar6 = (uint)lVar10;
  do {
    sVar2 = (short)uVar6;
    if (iVar7 == 0) {
      *(short *)((int)pvVar5 + 4) = sVar2;
      *(short *)((int)pvVar3 + 4) = -sVar2;
    }
    else if (iVar7 == 1) {
      *(short *)((int)pvVar5 + 6) = sVar2;
      *(short *)((int)pvVar3 + 6) = -sVar2;
    }
    else if (iVar7 == 2) {
      *(short *)((int)pvVar5 + 8) = sVar2;
      *(short *)((int)pvVar3 + 8) = -sVar2;
    }
    pvVar3 = GetObjectRecord(objectId,0);
    if (*(short *)((int)pvVar3 + 6) == 0) {
LAB_1000ba3b:
      iVar7 = FindCollision(*(short *)(local_18 + 6));
      if ((iVar7 == 0) && (iVar7 = FindCollision(objectId), iVar7 == 0)) {
LAB_1000ba78:
        if ((double)(int)sVar2 < 0.0) {
          fVar9 = (float10)-0.5;
        }
        else {
          fVar9 = (float10)0.5;
        }
        lVar10 = ftol(fVar9 - (float10)(int)sVar2 * (float10)-0.005493164);
        sVar8 = (short)lVar10;
        iVar7 = *(int *)(local_8 + 0xc);
        if ((((iVar7 == 2) && ((axis == 0 || (axis == 2)))) || ((iVar7 == 3 && (axis == 2)))) ||
           ((iVar7 == 1 && (axis == 0)))) {
          sVar8 = -sVar8;
        }
        if ((*(uint *)((int)local_4 + 0x3a) & 0x800) == 0) {
          sVar8 = -sVar8;
        }
        if (sVar8 < 0) {
          sVar8 = sVar8 + (short)((0x167U - (int)sVar8) / 0x168) * 0x168;
        }
        return sVar8 % 0x168;
      }
    }
    else {
      do {
        WrapAssembly((int)pvVar3,1);
        pvVar4 = *(void **)((int)pvVar3 + 0x10);
        if (((*(uint *)(local_c + 0x84) & 0x1000000) != 0) &&
           (((byte)*(undefined4 *)((int)pvVar4 + 0x3a) & 7) == 6)) {
          iVar7 = TestGroupBounds((int)pvVar3);
          if (iVar7 != 0) break;
        }
        pvVar3 = pvVar4;
      } while (*(short *)((int)pvVar4 + 6) != 0);
      if (*(short *)((int)pvVar3 + 6) == 0) goto LAB_1000ba3b;
    }
    sVar8 = sVar8 + 1;
    if (1 < sVar8) goto LAB_1000ba78;
    uVar6 = local_24;
    iVar7 = local_10;
    pvVar3 = local_14;
  } while( true );
}

/* 1000bb40  PaintCoveredStuds  (inferred) */
void __cdecl PaintCoveredStuds(int param_1,int param_2)

{
  ushort uVar1;
  void *pvVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  pvVar2 = GetObjectRecord(*(short *)(param_1 + 6),0x20);
  if ((pvVar2 != (void *)0x0) && (iVar5 = (*(byte *)(param_2 + 6) >> 3) - 2, -1 < iVar5)) {
    iVar4 = (int)pvVar2 + 8;
    param_1 = 0;
    if (*(short *)((int)pvVar2 + 4) != 0) {
      do {
        uVar1 = *(ushort *)(iVar4 + 4);
        if ((uVar1 & 0xfff) < 0x7a) {
          if (iVar5 < 0xf) {
            iVar3 = (uVar1 & 0xfff) - 1;
            iVar3 = iVar3 + (1 - iVar3 % 0x14);
            if ((iVar3 != 0x15) && (iVar3 != 0x29)) {
              iVar3 = *(int *)(&DAT_1001b858 + *(int *)(param_2 + 0xc) * 4);
            }
            uVar1 = (short)iVar5 + (short)iVar3;
            *(ushort *)(iVar4 + 4) = uVar1;
            if ((*(uint *)(param_2 + 0x84) & 0x4000000) == 0) goto LAB_1000bbf6;
            uVar1 = uVar1 | 0x6000;
          }
          else {
            uVar1 = uVar1 | 0x7000;
          }
          *(ushort *)(iVar4 + 4) = uVar1;
        }
LAB_1000bbf6:
        param_1 = param_1 + 1;
        iVar4 = iVar4 + 0x14 + (uint)*(ushort *)(iVar4 + 2) * 8;
      } while (param_1 < (int)(uint)*(ushort *)((int)pvVar2 + 4));
    }
  }
  return;
}

/* 1000bc30  FUN_1000bc30  (call target) */
void FUN_1000bc30(void)

{
  void *pvVar1;
  short objectId;
  
  pvVar1 = GetObjectRecord(0,0);
  if (*(int *)((int)pvVar1 + 8) != 0) {
    pvVar1 = (void *)((int)pvVar1 + *(int *)((int)pvVar1 + 8));
    while( true ) {
      objectId = 0;
      if (*(int *)((int)pvVar1 + 0xc) != 0) {
        objectId = *(short *)((int)pvVar1 + *(int *)((int)pvVar1 + 0xc) + 6);
      }
      if ((*(short *)((int)pvVar1 + 0x36) == -1) && (*(int *)((int)pvVar1 + 8) == 0)) {
        DeleteObject((HGDIOBJ)CONCAT22((short)((uint)pvVar1 >> 0x10),
                                       *(undefined2 *)((int)pvVar1 + 6)));
        PopScl(0);
      }
      if (objectId == 0) break;
      pvVar1 = GetObjectRecord(objectId,0);
    }
  }
  return;
}

/* 1000bca0  FUN_1000bca0  (call target) */
void __cdecl FUN_1000bca0(uint param_1)

{
  uint *puVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = 0;
  if (0 < SelectionCount) {
    do {
      iVar2 = *(int *)(CadRecords + *(int *)(SelectionList + iVar3 * 4) * 4);
      if (iVar2 != 0) {
        puVar1 = (uint *)(iVar2 + 0x84);
        *puVar1 = *puVar1 | param_1;
      }
      iVar3 = iVar3 + 1;
    } while (iVar3 < SelectionCount);
  }
  return;
}

/* 1000bce0  FUN_1000bce0  (call target) */
void __cdecl FUN_1000bce0(uint param_1)

{
  int iVar1;
  int iVar2;
  
  iVar2 = 0;
  if (0 < SelectionCount) {
    do {
      iVar1 = *(int *)(CadRecords + *(int *)(SelectionList + iVar2 * 4) * 4);
      if (iVar1 != 0) {
        *(uint *)(iVar1 + 0x84) = *(uint *)(iVar1 + 0x84) & ~param_1;
      }
      iVar2 = iVar2 + 1;
    } while (iVar2 < SelectionCount);
  }
  return;
}

/* 1000bd30  ClipCoveredSurface  (inferred) */
undefined4 __cdecl ClipCoveredSurface(short *param_1)

{
  short *psVar1;
  int iVar2;
  void *pvVar3;
  void *pvVar4;
  int iVar5;
  char cVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int local_38;
  int *local_34;
  int local_30;
  int local_20;
  int local_18;
  int local_14;
  
  local_38 = 0;
  if ((param_1 == (short *)0x0) || (pvVar3 = GetObjectRecord(*param_1,0), pvVar3 == (void *)0x0)) {
    return 0xffffffff;
  }
  iVar10 = 0;
  if ((*(int *)(param_1 + 0x26) == 1) && (0 < *(int *)(param_1 + 0x2c))) {
    iVar10 = *(int *)(param_1 + 0x32);
    local_34 = *(int **)(param_1 + 0x38);
    local_30 = 0;
    iVar7 = *(int *)(iVar10 + 0xc);
    local_18 = *(int *)(iVar10 + 0x10);
    iVar8 = *(int *)(iVar10 + 0x14) + iVar7;
    iVar10 = *(int *)(iVar10 + 0x18) + local_18;
    local_20 = iVar7;
    local_14 = iVar10;
    if (0 < *(int *)(param_1 + 0x2c)) {
      do {
        psVar1 = *(short **)(CadRecords + *local_34 * 4);
        if ((psVar1 == (short *)0x0) ||
           (((int)((*(byte *)(psVar1 + 3) >> 3) - 2) < 0xf &&
            (((psVar1 == (short *)0x0 ||
              (pvVar4 = GetObjectRecord(*psVar1,0), pvVar4 == (void *)0x0)) ||
             ((*(uint *)((int)pvVar4 + 0x3e) & 0x80000000) == 0)))))) {
          iVar11 = local_34[3];
          iVar2 = local_34[4];
          iVar5 = local_34[5] + iVar11;
          iVar9 = local_34[6] + iVar2;
          if ((((iVar11 <= iVar7) && (iVar8 <= iVar5)) && (iVar2 <= local_18)) && (iVar10 <= iVar9))
          {
            local_38 = 1;
            break;
          }
          cVar6 = iVar5 < iVar8;
          if ((bool)cVar6) {
            iVar7 = iVar5;
          }
          iVar5 = iVar8;
          if (iVar7 < iVar11) {
            cVar6 = cVar6 + '\x01';
            iVar5 = iVar11;
          }
          iVar11 = local_18;
          if (iVar9 < iVar10) {
            cVar6 = cVar6 + '\x01';
            iVar11 = iVar9;
          }
          if (iVar11 < iVar2) {
            cVar6 = cVar6 + '\x01';
            iVar10 = iVar2;
          }
          if (cVar6 == '\x01') {
            iVar8 = iVar5;
            local_20 = iVar7;
            local_18 = iVar11;
            local_14 = iVar10;
          }
          iVar10 = local_14;
          iVar7 = local_20;
        }
        local_30 = local_30 + 1;
        local_34 = local_34 + 8;
      } while (local_30 < *(int *)(param_1 + 0x2c));
    }
    iVar10 = local_38;
  }
  if (iVar10 != 0) {
    if ((*(uint *)(param_1 + 0x42) & 0x4000000) != 0) {
      return 0xffffffff;
    }
    if (iVar10 != 0) goto LAB_1000bed0;
  }
  if ((*(uint *)(param_1 + 0x42) & 0x4000000) == 0) {
    return 0;
  }
LAB_1000bed0:
  RestoreStudTextures((int)pvVar3,(int)param_1,iVar10);
  if (iVar10 == 0) {
    *(uint *)(param_1 + 0x42) = *(uint *)(param_1 + 0x42) & 0xfbffffff;
    return 0;
  }
  *(uint *)(param_1 + 0x42) = *(uint *)(param_1 + 0x42) | 0x4000000;
  return 0xffffffff;
}

/* 1000bf20  RestoreStudTextures  (inferred) */
void __cdecl RestoreStudTextures(int param_1,int param_2,int param_3)

{
  void *pvVar1;
  ushort uVar2;
  ushort uVar3;
  int iVar4;
  int iVar5;
  
  if ((int)((*(byte *)(param_2 + 6) >> 3) - 2) < 0xf) {
    iVar4 = *(int *)(param_1 + 8);
    while (iVar4 != 0) {
      iVar5 = param_1 + 6;
      param_1 = param_1 + iVar4;
      pvVar1 = GetObjectRecord(*(short *)(iVar5 + iVar4),0x20);
      if (pvVar1 != (void *)0x0) {
        iVar5 = 0;
        iVar4 = (int)pvVar1 + 8;
        if (*(short *)((int)pvVar1 + 4) != 0) {
          do {
            uVar2 = *(ushort *)(iVar4 + 4);
            uVar3 = uVar2 & 0xfff;
            if ((uVar3 < 0x7a) && ((uVar3 < 0x15 || (0x3c < uVar3)))) {
              if (param_3 == 0) {
                if ((uVar2 & 0xf000) == 0x6000) {
                  uVar2 = uVar2 & 0xfff;
LAB_1000bfb3:
                  *(ushort *)(iVar4 + 4) = uVar2;
                }
              }
              else if ((uVar2 & 0xf000) == 0) {
                uVar2 = uVar2 | 0x6000;
                goto LAB_1000bfb3;
              }
            }
            iVar5 = iVar5 + 1;
            iVar4 = iVar4 + 0x14 + (uint)*(ushort *)(iVar4 + 2) * 8;
          } while (iVar5 < (int)(uint)*(ushort *)((int)pvVar1 + 4));
        }
      }
      iVar4 = *(int *)(param_1 + 0xc);
    }
  }
  return;
}

/* 1000bfe0  FUN_1000bfe0  (call target) */
uint __cdecl FUN_1000bfe0(short param_1,uint *param_2)

{
  short sVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  
  if ((PlayMode == 1) && (param_1 < DAT_1001bc90)) {
    sVar1 = *(short *)(DAT_1001bc98 + param_1 * 2);
    uVar2 = CONCAT22(param_1 >> 0xf,sVar1);
    if (param_2 != (uint *)0x0) {
      uVar3 = 0;
      iVar4 = *(int *)(CadRecords + sVar1 * 4);
      if (iVar4 != 0) {
        uVar3 = *(uint *)(iVar4 + 0x90);
        for (iVar4 = *(int *)(iVar4 + 0xc); iVar4 != 0; iVar4 = iVar4 + -1) {
          uVar3 = (int)uVar3 >> 3 & 0x11111U | (uVar3 & 0xfff77777) << 1;
        }
      }
      *param_2 = uVar3;
      return uVar2;
    }
  }
  else {
    if (param_2 != (uint *)0x0) {
      *param_2 = 0;
    }
    uVar2 = (uint)param_2 & 0xffff0000;
  }
  return uVar2;
}

/* 1000c060  MeasureStructure  (inferred) */
void __cdecl
MeasureStructure(ushort param_1,int *param_2,int *param_3,int *param_4,int *param_5,int *param_6,
                int *param_7)

{
  uint uVar1;
  undefined4 *puVar2;
  int iVar3;
  int iVar4;
  undefined4 *puVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined1 local_2a [2];
  int local_28;
  int local_24;
  int local_20;
  uint local_1c;
  undefined4 *local_18;
  undefined4 *local_14;
  void *local_10;
  int local_c;
  int local_8;
  int local_4;
  
  iVar3 = 0;
  local_18 = (undefined4 *)0x0;
  local_14 = (undefined4 *)0x0;
  if ((0 < (int)SelectionCount) &&
     (local_18 = malloc((int)SelectionCount << 2), local_18 != (undefined4 *)0x0)) {
    puVar5 = SelectionList;
    puVar7 = local_18;
    for (puVar2 = SelectionCount; puVar2 != (undefined4 *)0x0;
        puVar2 = (undefined4 *)((int)puVar2 + -1)) {
      *puVar7 = *puVar5;
      puVar5 = puVar5 + 1;
      puVar7 = puVar7 + 1;
    }
    local_14 = SelectionCount;
  }
  SelectBodies(param_1,5);
  iVar4 = 0;
  iVar6 = 0;
  local_4 = 0;
  local_8 = 0;
  local_c = 0;
  _param_1 = 0;
  if (0 < (int)SelectionCount) {
    do {
      local_10 = GetObjectRecord(*(short *)(SelectionList + _param_1),0);
      local_1c = 0;
      do {
        uVar1 = local_1c;
        local_20 = 0;
        local_24 = 0;
        local_28 = 0;
        if ((local_1c & 1) != 0) {
          local_28 = *(int *)((int)local_10 + 0x1a);
        }
        if ((local_1c & 2) != 0) {
          local_24 = *(int *)((int)local_10 + 0x1e);
        }
        if ((local_1c & 4) != 0) {
          local_20 = *(int *)((int)local_10 + 0x22);
        }
        AbsolutePosition(&local_28,&local_24,&local_20,
                         CONCAT22((short)((uint)local_2a >> 0x10),
                                  *(undefined2 *)(SelectionList + _param_1)),0,local_2a,local_2a,
                         local_2a);
        if ((_param_1 == 0) && (uVar1 == 0)) {
          local_c = local_28;
          local_8 = local_24;
          local_4 = local_20;
          local_1c = uVar1;
          iVar3 = local_28;
          iVar4 = local_20;
          iVar6 = local_24;
        }
        else {
          if (local_28 < local_c) {
            local_c = local_28;
          }
          if (local_24 < local_8) {
            local_8 = local_24;
          }
          if (local_20 < local_4) {
            local_4 = local_20;
          }
          if (iVar3 < local_28) {
            iVar3 = local_28;
          }
          if (iVar6 < local_24) {
            iVar6 = local_24;
          }
          if (iVar4 < local_20) {
            iVar4 = local_20;
          }
        }
        local_1c = local_1c + 1;
      } while ((int)local_1c < 8);
      _param_1 = _param_1 + 1;
    } while (_param_1 < (int)SelectionCount);
  }
  *param_2 = local_c;
  *param_3 = local_8;
  *param_4 = local_4;
  *param_5 = iVar3 - local_c;
  *param_6 = iVar6 - local_8;
  *param_7 = iVar4 - local_4;
  if (local_18 == (undefined4 *)0x0) {
    SelectionCount = local_18;
    return;
  }
  SelectionCount = local_14;
  puVar5 = local_18;
  puVar7 = SelectionList;
  for (puVar2 = local_14; puVar2 != (undefined4 *)0x0; puVar2 = (undefined4 *)((int)puVar2 + -1)) {
    *puVar7 = *puVar5;
    puVar5 = puVar5 + 1;
    puVar7 = puVar7 + 1;
  }
  free(local_18);
  return;
}

/* 1000c280  FUN_1000c280  (call target) */
float10 __cdecl FUN_1000c280(float *param_1,float *param_2)

{
  return (float10)*param_1 * (float10)*param_2 +
         (float10)param_2[2] * (float10)param_1[2] + (float10)param_2[1] * (float10)param_1[1];
}

/* 1000c2b0  FUN_1000c2b0  (call target) */
void __cdecl FUN_1000c2b0(float *param_1,float *param_2,float *param_3)

{
  *param_3 = param_1[1] * param_2[2] - param_2[1] * param_1[2];
  param_3[1] = *param_2 * param_1[2] - *param_1 * param_2[2];
  param_3[2] = *param_1 * param_2[1] - *param_2 * param_1[1];
  return;
}

/* 1000c300  FUN_1000c300  (call target) */
void __cdecl FUN_1000c300(float *param_1)

{
  float fVar1;
  
  fVar1 = SQRT(*param_1 * *param_1 + param_1[2] * param_1[2] + param_1[1] * param_1[1]);
  if (fVar1 == 0.0) {
    return;
  }
  fVar1 = 1.0 / fVar1;
  *param_1 = fVar1 * *param_1;
  param_1[1] = fVar1 * param_1[1];
  param_1[2] = fVar1 * param_1[2];
  return;
}

/* 1000c370  FUN_1000c370  (call target) */
void __cdecl FUN_1000c370(short param_1,short param_2,float *param_3)

{
  ushort *puVar1;
  float fVar2;
  float10 fVar3;
  float10 fVar4;
  float local_c;
  float local_8;
  float local_4;
  
  local_4 = 1.0;
  puVar1 = *(ushort **)(ViewerCallbacks + 0x194);
  local_c = (((float)(int)param_1 - (float)puVar1[2]) * (float)(int)(short)puVar1[0x1a]) /
            (float)(int)((int)(short)puVar1[0x18] * (uint)*puVar1);
  local_8 = -(((float)(int)param_2 - (float)puVar1[3]) * (float)(int)(short)puVar1[0x1a]) /
            (float)(int)((int)(short)puVar1[0x19] * (uint)puVar1[1]);
  if (puVar1[0x2c] != 0) {
    fVar3 = (float10)(int)(short)puVar1[0x2c] * (float10)9.587379924e-05;
    fVar4 = (float10)fcos(fVar3);
    fVar3 = (float10)fsin((float10)(double)fVar3);
    fVar2 = local_8 * (float)fVar3;
    local_8 = local_c * (float)fVar3 + local_8 * (float)fVar4;
    local_c = local_c * (float)fVar4 - fVar2;
  }
  if (puVar1[0x2a] != 0) {
    fVar3 = (float10)(int)(short)puVar1[0x2a] * (float10)9.587379924e-05;
    fVar4 = (float10)fcos(fVar3);
    fVar3 = (float10)fsin(fVar3);
    local_4 = local_8 * (float)fVar3;
    local_8 = local_8 * (float)fVar4 - (float)fVar3;
    local_4 = local_4 + (float)fVar4;
  }
  if (puVar1[0x2b] != 0) {
    fVar3 = (float10)(int)(short)puVar1[0x2b] * (float10)9.587379924e-05;
    fVar4 = (float10)fcos(fVar3);
    fVar3 = (float10)fsin((float10)(double)fVar3);
    fVar2 = local_c * (float)fVar3;
    local_c = local_c * (float)fVar4 - local_4 * (float)fVar3;
    local_4 = fVar2 + local_4 * (float)fVar4;
  }
  if (puVar1[0x29] != 0) {
    fVar3 = (float10)(int)(short)puVar1[0x29] * (float10)9.587379924e-05;
    fVar4 = (float10)fcos(fVar3);
    fVar3 = (float10)fsin((float10)(double)fVar3);
    fVar2 = local_8 * (float)fVar3;
    local_8 = local_c * (float)fVar3 + local_8 * (float)fVar4;
    local_c = local_c * (float)fVar4 - fVar2;
  }
  if (puVar1[0x27] != 0) {
    fVar3 = (float10)(int)(short)puVar1[0x27] * (float10)9.587379924e-05;
    fVar4 = (float10)fcos(fVar3);
    fVar3 = (float10)fsin((float10)(double)fVar3);
    fVar2 = local_4 * (float)fVar3;
    local_4 = local_8 * (float)fVar3 + local_4 * (float)fVar4;
    local_8 = local_8 * (float)fVar4 - fVar2;
  }
  if (puVar1[0x28] != 0) {
    fVar3 = (float10)(int)(short)puVar1[0x28] * (float10)9.587379924e-05;
    fVar4 = (float10)fcos(fVar3);
    fVar3 = (float10)fsin((float10)(double)fVar3);
    fVar2 = local_c * (float)fVar3;
    local_c = local_c * (float)fVar4 - local_4 * (float)fVar3;
    local_4 = fVar2 + local_4 * (float)fVar4;
  }
  *param_3 = local_c;
  param_3[1] = local_8;
  param_3[2] = local_4;
  return;
}

/* 1000c6a0  FUN_1000c6a0  (call target) */
undefined4 __cdecl
FUN_1000c6a0(short param_1,short param_2,undefined4 *param_3,int *param_4,undefined4 *param_5,
            float *param_6)

{
  ushort extraout_var;
  ushort extraout_var_00;
  ushort uVar1;
  float10 fVar2;
  float10 fVar3;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  longlong lVar4;
  float local_30;
  float local_2c;
  float local_28;
  float local_24;
  float local_1c;
  float local_18 [4];
  float local_8;
  float local_4;
  
  FUN_1000c370(param_1,param_2,&local_30);
  FUN_1000c300(&local_30);
  local_24 = (float)DAT_1001bcb8;
  local_1c = (float)DAT_1001bcc0;
  local_8 = (float)DAT_1001bcbc - (float)*param_4;
  local_18[2] = 0.0;
  local_18[0] = 0.0;
  local_18[1] = 1.0;
  local_18[3] = local_24;
  local_4 = local_1c;
  fVar2 = FUN_1000c280(&local_30,local_18);
  uVar1 = extraout_var;
  if ((float10)0.005 <= ABS(fVar2)) {
    fVar3 = FUN_1000c280(local_18 + 3,local_18);
    uVar1 = extraout_var_00;
    if (fVar3 / (float10)(float)fVar2 < (float10)0.0) {
      lVar4 = ftol((float10)local_24 - (fVar3 / (float10)(float)fVar2) * (float10)local_30);
      *param_3 = (int)lVar4;
      lVar4 = ftol((float10)local_1c - extraout_ST0 * (float10)local_28);
      *param_5 = (int)lVar4;
      if (param_6 != (float *)0x0) {
        *param_6 = (float)(((float10)local_28 * (float10)local_28 +
                           (float10)local_30 * (float10)local_30 +
                           (float10)local_2c * (float10)local_2c) *
                          extraout_ST0_00 * extraout_ST0_00);
      }
      return CONCAT22((short)((ulonglong)lVar4 >> 0x10),1);
    }
  }
  return (uint)uVar1 << 0x10;
}

/* 1000c7e0  FUN_1000c7e0  (call target) */
int __cdecl FUN_1000c7e0(short param_1,short param_2,int *param_3,int *param_4,int *param_5)

{
  ushort extraout_var;
  float10 fVar1;
  float10 fVar2;
  longlong lVar3;
  float local_48;
  float local_44;
  float local_40;
  float local_3c [4];
  float local_2c;
  float local_28;
  float local_24 [3];
  float local_18 [3];
  float local_c [3];
  
  FUN_1000c370(param_1,param_2,local_18);
  FUN_1000c300(local_c);
  local_48 = (float)DAT_1001bcb8;
  local_44 = (float)DAT_1001bcbc;
  local_3c[0] = 0.0;
  local_3c[1] = 1.0;
  local_40 = (float)DAT_1001bcc0;
  local_3c[2] = 0.0;
  local_3c[3] = local_48 - (float)*param_3;
  local_2c = local_44 - (float)*param_4;
  local_28 = local_40 - (float)*param_5;
  FUN_1000c2b0(local_3c,local_18,local_24);
  fVar1 = FUN_1000c280(local_24,local_24);
  if (fVar1 <= (float10)1e-06) {
    return (uint)extraout_var << 0x10;
  }
  FUN_1000c2b0(local_3c + 3,local_18,&local_48);
  fVar2 = FUN_1000c280(&local_48,local_24);
  lVar3 = ftol((float10)*param_4 + fVar2 / (float10)(float)fVar1);
  *param_4 = (int)lVar3;
  return CONCAT22((short)((ulonglong)lVar3 >> 0x10),1);
}

/* 1000c8f0  PickBody  (inferred) */
uint __cdecl
PickBody(short param_1,short param_2,undefined4 *param_3,undefined4 *param_4,undefined4 *param_5,
        short param_6,float *param_7)

{
  int *piVar1;
  int *piVar2;
  float fVar3;
  short sVar4;
  void *pvVar5;
  int iVar6;
  void *pvVar7;
  float *pfVar8;
  undefined2 extraout_var;
  int iVar9;
  undefined2 extraout_var_00;
  ushort uVar10;
  int *piVar11;
  int iVar12;
  float10 fVar13;
  float10 fVar14;
  float10 extraout_ST0;
  longlong lVar15;
  int aiStackY_60078 [98268];
  short local_e8;
  int local_e0;
  short local_dc;
  short local_d8;
  float local_d4;
  float local_d0;
  float local_cc;
  float *local_c8;
  float local_c4;
  float local_c0;
  float local_bc;
  int local_b8;
  uint local_b4;
  void *local_b0;
  int *local_ac;
  float local_a8;
  float local_a4;
  float local_a0;
  float local_9c [3];
  float local_90;
  float local_8c;
  float local_88;
  float local_84;
  float local_80;
  float local_7c;
  int local_78 [4];
  int local_68 [17];
  int local_24;
  int local_20;
  int local_1c;
  float local_18;
  undefined1 local_14 [20];
  
  piVar11 = (int *)0x0;
  local_ac = (int *)0x0;
  FUN_1000c370(param_1,param_2,&local_c4);
  if (param_7 == (float *)0x0) {
    param_7 = &local_18;
  }
  pvVar5 = GetObjectRecord(param_6,0);
  if (pvVar5 == (void *)0x0) {
    return 0xffff;
  }
  uVar10 = 1;
  local_b4 = 1;
  local_b0 = GetObjectRecord(param_6,0x14);
  if (local_b0 == (void *)0x0) {
    iVar12 = *(int *)(CadRecords + param_6 * 4);
    if ((iVar12 != 0) && (0 < *(int *)(iVar12 + 0x7c))) {
      uVar10 = *(ushort *)(iVar12 + 0x7c);
      local_b4 = (uint)uVar10;
      piVar11 = (int *)(*(int *)(iVar12 + 0x80) + 4);
      local_ac = piVar11;
    }
  }
  else {
    uVar10 = *(ushort *)((int)local_b0 + 4);
    local_b4 = (uint)uVar10;
  }
  local_b8 = 0;
  if (param_7 != (float *)0x0) {
    *param_7 = 1e+36;
  }
  local_c8 = (float *)0x0;
  pfVar8 = param_7;
  if ((short)uVar10 < 1) {
LAB_1000d183:
    return CONCAT22((short)((uint)pfVar8 >> 0x10),(undefined2)local_b8);
  }
  do {
    pvVar7 = local_b0;
    pvVar5 = GetObjectRecord(param_6,0);
    if (pvVar7 == (void *)0x0) {
      if (piVar11 == (int *)0x0) {
        if (param_6 == 0) {
          uVar10 = 0;
          piVar11 = local_78 + 1;
          do {
            piVar11[-1] = DAT_1001b978;
            *piVar11 = 0;
            piVar11[1] = DAT_1001b980;
            if ((uVar10 & 1) != 0) {
              piVar11[-1] = DAT_1001b97c;
            }
            if ((uVar10 & 4) != 0) {
              *piVar11 = 0x7fffffff;
            }
            if ((uVar10 & 2) != 0) {
              piVar11[1] = DAT_1001b984;
            }
            uVar10 = uVar10 + 1;
            piVar11 = piVar11 + 3;
          } while ((short)uVar10 < 8);
        }
        else {
          iVar12 = *(int *)((int)pvVar5 + 0x1a);
          iVar9 = *(int *)((int)pvVar5 + 0x1e);
          iVar6 = *(int *)((int)pvVar5 + 0x22);
          uVar10 = 0;
          piVar11 = local_78 + 1;
          do {
            piVar11[-1] = 0;
            *piVar11 = 0;
            piVar11[1] = 0;
            if ((uVar10 & 1) != 0) {
              piVar11[-1] = iVar12;
            }
            if ((uVar10 & 4) != 0) {
              *piVar11 = iVar9;
            }
            if ((uVar10 & 2) != 0) {
              piVar11[1] = iVar6;
            }
            uVar10 = uVar10 + 1;
            piVar11 = piVar11 + 3;
          } while ((short)uVar10 < 8);
        }
      }
      else {
        if (0 < (short)local_c8) {
          iVar12 = (int)(short)local_c8;
          do {
            piVar11 = (int *)((int)piVar11 + *piVar11);
            iVar12 = iVar12 + -1;
          } while (iVar12 != 0);
        }
        piVar1 = piVar11 + 4;
        iVar12 = *piVar1;
        local_24 = iVar12;
        local_20 = piVar11[5];
        local_1c = piVar11[6];
        iVar9 = *piVar1;
        local_78[0] = iVar9;
        local_78[1] = piVar11[5];
        local_78[2] = piVar11[6];
        iVar6 = 1;
        sVar4 = 1;
        if (1 < piVar11[1]) {
          do {
            piVar2 = piVar1 + iVar6 * 3;
            iVar6 = piVar1[iVar6 * 3];
            if (iVar6 < iVar9) {
              local_78[0] = iVar6;
              iVar9 = iVar6;
            }
            if (piVar2[1] < local_78[1]) {
              local_78[1] = piVar2[1];
            }
            if (piVar2[2] < local_78[2]) {
              local_78[2] = piVar2[2];
            }
            iVar6 = *piVar2;
            if (iVar12 < iVar6) {
              local_24 = iVar6;
              iVar12 = iVar6;
            }
            if (local_20 < piVar2[1]) {
              local_20 = piVar2[1];
            }
            if (local_1c < piVar2[2]) {
              local_1c = piVar2[2];
            }
            sVar4 = sVar4 + 1;
            iVar6 = (int)sVar4;
          } while (iVar6 < piVar11[1]);
        }
        uVar10 = 1;
        piVar11 = local_78 + 4;
        while( true ) {
          if ((uVar10 & 1) == 0) {
            piVar11[-1] = iVar9;
          }
          else {
            piVar11[-1] = iVar12;
          }
          iVar12 = local_20;
          if ((uVar10 & 4) == 0) {
            iVar12 = local_78[1];
          }
          *piVar11 = iVar12;
          iVar12 = local_1c;
          if ((uVar10 & 2) == 0) {
            iVar12 = local_78[2];
          }
          piVar11[1] = iVar12;
          uVar10 = uVar10 + 1;
          piVar11 = piVar11 + 3;
          if (6 < (short)uVar10) break;
          iVar12 = local_24;
          iVar9 = local_78[0];
        }
      }
    }
    else {
      uVar10 = 0;
      piVar11 = local_78 + 1;
      iVar12 = *(int *)((int)local_b0 + (short)local_c8 * 0x30 + 6);
      iVar9 = *(int *)((int)local_b0 + (short)local_c8 * 0x30 + 10);
      iVar6 = *(int *)((int)local_b0 + (short)local_c8 * 0x30 + 0xe);
      do {
        piVar11[-1] = *(int *)((int)local_b0 + (short)local_c8 * 0x30 + 0x12);
        *piVar11 = *(int *)((int)local_b0 + (short)local_c8 * 0x30 + 0x16);
        piVar11[1] = *(int *)((int)local_b0 + (short)local_c8 * 0x30 + 0x1a);
        if ((uVar10 & 1) != 0) {
          piVar11[-1] = piVar11[-1] + iVar12;
        }
        if ((uVar10 & 4) != 0) {
          *piVar11 = *piVar11 + iVar9;
        }
        if ((uVar10 & 2) != 0) {
          piVar11[1] = piVar11[1] + iVar6;
        }
        uVar10 = uVar10 + 1;
        piVar11 = piVar11 + 3;
      } while ((short)uVar10 < 8);
    }
    if ((local_b0 == (void *)0x0) ||
       (((1 < local_24 - local_78[0] && (1 < local_20 - local_78[1])) &&
        (1 < local_1c - local_78[2])))) {
      iVar12 = *(int *)((int)pvVar5 + 0x10);
      while (iVar12 != 0) {
        pvVar7 = GetObjectRecord(*(short *)((int)pvVar5 + 6),3);
        if (pvVar7 != (void *)0x0) {
          if ((*(short *)((int)pvVar7 + 8) != 0 || *(short *)((int)pvVar7 + 6) != 0) ||
              *(short *)((int)pvVar7 + 4) != 0) {
            ComposeLocalToWorld(CONCAT22((short)((uint)pvVar7 >> 0x10),*(short *)((int)pvVar7 + 4)),
                                CONCAT22(extraout_var,*(short *)((int)pvVar7 + 6)),
                                CONCAT22(extraout_var_00,*(short *)((int)pvVar7 + 8)),local_14);
            iVar12 = 8;
            piVar11 = local_78;
            do {
              *piVar11 = *piVar11 - *(int *)((int)pvVar7 + 0x12);
              piVar11[1] = piVar11[1] - *(int *)((int)pvVar7 + 0x16);
              piVar11[2] = piVar11[2] - *(int *)((int)pvVar7 + 0x1a);
              TransformVector(piVar11,local_14,0xffffffff);
              *piVar11 = *piVar11 + *(int *)((int)pvVar7 + 0x12);
              piVar11[1] = piVar11[1] + *(int *)((int)pvVar7 + 0x16);
              iVar12 = iVar12 + -1;
              piVar11[2] = piVar11[2] + *(int *)((int)pvVar7 + 0x1a);
              piVar11 = piVar11 + 3;
            } while (iVar12 != 0);
          }
        }
        iVar12 = 8;
        piVar11 = local_78 + 1;
        do {
          piVar11[-1] = piVar11[-1] + *(int *)((int)pvVar5 + 0x26);
          *piVar11 = *piVar11 + *(int *)((int)pvVar5 + 0x2a);
          iVar12 = iVar12 + -1;
          piVar11[1] = piVar11[1] + *(int *)((int)pvVar5 + 0x2e);
          piVar11 = piVar11 + 3;
        } while (iVar12 != 0);
        pvVar5 = *(void **)((int)pvVar5 + 0x10);
        iVar12 = *(int *)((int)pvVar5 + 0x10);
      }
      local_e0 = 1;
      do {
        sVar4 = local_e8;
        switch((short)local_e0) {
        case 1:
          local_dc = 0;
          sVar4 = 2;
          local_d8 = 1;
          break;
        case 2:
          local_dc = 0;
          sVar4 = 1;
          local_d8 = 4;
          break;
        case 3:
          local_dc = 0;
          sVar4 = 4;
          local_d8 = 2;
          break;
        case 4:
          local_dc = 7;
          sVar4 = 5;
          local_d8 = 3;
          break;
        case 5:
          local_dc = 7;
          sVar4 = 3;
          local_d8 = 6;
          break;
        case 6:
          local_dc = 7;
          sVar4 = 6;
          local_d8 = 5;
        }
        local_e8 = sVar4;
        if (param_6 == 0) {
          local_e8 = local_d8;
          local_d8 = sVar4;
        }
        iVar12 = (int)local_dc;
        iVar9 = (int)local_e8;
        local_d4 = (float)local_78[iVar12 * 3];
        local_d0 = (float)local_78[iVar12 * 3 + 1];
        local_cc = (float)local_78[iVar12 * 3 + 2];
        iVar12 = (int)local_d8;
        local_88 = (float)local_78[iVar9 * 3 + 2] - local_cc;
        local_90 = (float)local_78[iVar9 * 3] - local_d4;
        local_8c = (float)local_78[iVar9 * 3 + 1] - local_d0;
        local_84 = (float)local_78[iVar12 * 3] - local_d4;
        local_80 = (float)local_78[iVar12 * 3 + 1] - local_d0;
        local_7c = (float)local_78[iVar12 * 3 + 2] - local_cc;
        FUN_1000c2b0(&local_90,&local_84,local_9c);
        local_a8 = (float)DAT_1001bcb8;
        local_a4 = (float)DAT_1001bcbc;
        local_a0 = (float)DAT_1001bcc0;
        local_d4 = local_a8 - local_d4;
        local_d0 = local_a4 - local_d0;
        local_cc = local_a0 - local_cc;
        fVar13 = FUN_1000c280(&local_c4,local_9c);
        if ((float10)0.0 < fVar13) {
          fVar14 = FUN_1000c280(&local_d4,local_9c);
          fVar13 = -(fVar14 / (float10)(float)fVar13);
        }
        else {
          fVar13 = (float10)-1.0;
        }
        fVar3 = (float)fVar13;
        if ((float10)0.0 < fVar13) {
          FUN_1000c2b0(&local_84,&local_c4,local_9c);
          fVar13 = FUN_1000c280(&local_90,local_9c);
          if (fVar13 != (float10)0.0) {
            fVar14 = FUN_1000c280(&local_d4,local_9c);
            if (((float10)0.0 <= fVar14 / (float10)(float)fVar13) &&
               (fVar14 / (float10)(float)fVar13 <= (float10)1.0)) {
              FUN_1000c2b0(&local_90,&local_c4,local_9c);
              fVar13 = FUN_1000c280(&local_84,local_9c);
              if (fVar13 != (float10)0.0) {
                fVar14 = FUN_1000c280(&local_d4,local_9c);
                if (((float10)0.0 <= fVar14 / (float10)(float)fVar13) &&
                   (fVar14 / (float10)(float)fVar13 <= (float10)1.0)) {
                  if (fVar3 * fVar3 *
                      (local_c0 * local_c0 + local_c4 * local_c4 + local_bc * local_bc) < *param_7)
                  {
                    lVar15 = ftol((float10)fVar3 * (float10)local_c4 + (float10)local_a8);
                    *param_3 = (int)lVar15;
                    lVar15 = ftol((float10)fVar3 * (float10)local_c0 + (float10)local_a4);
                    *param_4 = (int)lVar15;
                    lVar15 = ftol((float10)fVar3 * (float10)local_bc + (float10)local_a0);
                    *param_5 = (int)lVar15;
                    *param_7 = (float)extraout_ST0;
                    if (param_6 == 0) {
                      local_b8 = 7 - local_e0;
                    }
                    else {
                      local_b8 = local_e0;
                    }
                  }
                  break;
                }
              }
            }
          }
        }
        local_e0 = local_e0 + 1;
      } while ((short)local_e0 < 7);
    }
    pfVar8 = (float *)((int)local_c8 + 1);
    if ((short)local_b4 <= (short)pfVar8) goto LAB_1000d183;
    piVar11 = local_ac;
    local_c8 = pfVar8;
  } while( true );
}

/* 1000d1b0  PickDistance  (inferred) */
undefined4 __cdecl
PickDistance(short param_1,short param_2,int *param_3,int *param_4,int *param_5,short param_6,
            float *param_7)

{
  float fVar1;
  void *pvVar2;
  longlong lVar3;
  float local_c;
  float local_8;
  float local_4;
  
  pvVar2 = GetObjectRecord(param_6,0);
  fVar1 = SQRT((float)*(int *)((int)pvVar2 + 0x22) * (float)*(int *)((int)pvVar2 + 0x22) +
               (float)*(int *)((int)pvVar2 + 0x1e) * (float)*(int *)((int)pvVar2 + 0x1e) +
               (float)*(int *)((int)pvVar2 + 0x1a) * (float)*(int *)((int)pvVar2 + 0x1a)) * 30.0;
  FUN_1000c370(param_1,param_2,&local_c);
  lVar3 = ftol((float10)local_c * (float10)fVar1);
  *param_3 = (int)lVar3 + DAT_1001bcb8;
  lVar3 = ftol((float10)local_8 * (float10)fVar1);
  *param_4 = (int)lVar3 + DAT_1001bcbc;
  lVar3 = ftol((float10)local_4 * (float10)fVar1);
  *param_5 = (int)lVar3 + DAT_1001bcc0;
  *param_7 = fVar1 * fVar1;
  return CONCAT22((short)((ulonglong)lVar3 >> 0x10),7);
}

/* 1000d280  FUN_1000d280  (call target) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

short __cdecl
FUN_1000d280(undefined4 param_1,undefined4 param_2,int *param_3,int *param_4,int *param_5,
            short param_6,undefined4 param_7,short *param_8)

{
  int iVar1;
  void *pvVar2;
  undefined4 uVar3;
  void *pvVar4;
  uint uVar5;
  short sVar6;
  short sVar7;
  float local_10;
  int local_c;
  int local_8;
  int local_4;
  
  pvVar2 = GetObjectRecord(param_6,0);
  if (pvVar2 == (void *)0x0) {
    return -1;
  }
  sVar6 = (short)param_1;
  sVar7 = (short)param_2;
  if (param_6 == 0) {
    uVar3 = PickDistance(sVar6,sVar7,param_3,param_4,param_5,(short)param_7,(float *)&DAT_1001bcb4);
    DAT_1001bcb0 = (short)uVar3;
    *param_8 = 0;
  }
  else {
    pvVar4 = GetObjectRecord(param_6,0);
    if (((byte)*(undefined4 *)((int)pvVar4 + 0x3a) & 7) == 2) {
      uVar5 = PickBody(sVar6,sVar7,&local_c,&local_8,&local_4,param_6,&local_10);
      if ((0 < (short)uVar5) && (local_10 < _DAT_1001bcb4)) {
        *param_3 = local_c;
        *param_4 = local_8;
        *param_5 = local_4;
        _DAT_1001bcb4 = local_10;
        DAT_1001bcb0 = (short)uVar5;
        *param_8 = *(short *)((int)pvVar2 + 6);
      }
      goto LAB_1000d3c7;
    }
  }
  iVar1 = *(int *)((int)pvVar2 + 8);
  while (iVar1 != 0) {
    pvVar2 = (void *)((int)pvVar2 + iVar1);
    if ((uint)*(ushort *)((int)pvVar2 + 6) != (int)(short)param_7) {
      FUN_1000d280(param_1,param_2,param_3,param_4,param_5,*(ushort *)((int)pvVar2 + 6),param_7,
                   param_8);
    }
    iVar1 = *(int *)((int)pvVar2 + 0xc);
  }
LAB_1000d3c7:
  if ((param_6 == 0) && (*param_8 == 0)) {
    uVar5 = PickBody(sVar6,sVar7,&local_c,&local_8,&local_4,0,&local_10);
    if ((0 < (short)uVar5) && (local_10 < _DAT_1001bcb4)) {
      *param_3 = local_c;
      *param_4 = local_8;
      *param_5 = local_4;
      _DAT_1001bcb4 = local_10;
      DAT_1001bcb0 = (short)uVar5;
      *param_8 = 0;
    }
  }
  return DAT_1001bcb0;
}

/* 1000d460  Mouse3D  (registered) */
void Mouse3D(void)

{
  short sVar1;
  int *piVar2;
  int *piVar3;
  int *piVar4;
  short *psVar5;
  undefined4 uVar6;
  uint uVar7;
  int value;
  undefined2 extraout_var;
  short sVar8;
  short local_12;
  undefined4 local_10;
  undefined4 local_c;
  int local_8;
  int local_4;
  
  DAT_1001bbf0 = 1;
  piVar2 = (int *)FUN_100013d0(0x43);
  piVar3 = (int *)FUN_100013d0(0x43);
  piVar4 = (int *)FUN_100013d0(0x43);
  psVar5 = (short *)FUN_100013d0(0x46);
  local_4 = PopScl(0);
  local_c = CONCAT22(local_c._2_2_,*(undefined2 *)**(undefined4 **)(ViewerCallbacks + 0x1a4));
  local_10 = CONCAT22(local_10._2_2_,((undefined2 *)**(undefined4 **)(ViewerCallbacks + 0x1a4))[1]);
  if (psVar5 == (short *)0x0) {
    psVar5 = &local_12;
  }
  if (piVar4 == (int *)0x0) {
    piVar4 = &local_8;
  }
  if (piVar3 == (int *)0x0) {
    piVar3 = &local_8;
  }
  if (piVar2 == (int *)0x0) {
    piVar2 = &local_8;
  }
  AbsoluteEyePosition(&DAT_1001bcb8,&DAT_1001bcbc,&DAT_1001bcc0);
  sVar1 = (short)local_c;
  sVar8 = (short)local_10;
  switch((undefined2)local_4) {
  case 0:
    uVar6 = FUN_1000c6a0(sVar1,sVar8,piVar4,piVar3,piVar2,(float *)0x0);
    value = (int)(short)uVar6;
    break;
  case 1:
    uVar6 = FUN_1000c7e0(sVar1,sVar8,piVar4,piVar3,piVar2);
    value = (int)(short)uVar6;
    break;
  case 2:
    uVar7 = PickBody(sVar1,sVar8,piVar4,piVar3,piVar2,*psVar5,(float *)0x0);
    value = (int)(short)uVar7;
    break;
  case 3:
    sVar1 = FUN_1000d280(local_c,local_10,piVar4,piVar3,piVar2,0,CONCAT22(extraout_var,*psVar5),
                         psVar5);
    value = (int)sVar1;
    break;
  default:
    value = local_4;
  }
  PushScl(0,value);
  DAT_1001bbf0 = 0;
  return;
}

/* 1000d5c0  MoveBy  (registered) */
void MoveBy(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  void *pvVar6;
  void *pvVar7;
  void *pvVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  void *pvVar16;
  short objectId;
  int local_4c;
  int local_48;
  int local_40;
  uint local_24;
  uint local_20;
  uint local_1c;
  int local_18;
  int local_14;
  int local_10;
  undefined4 local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  iVar2 = PopScl(0);
  iVar3 = PopScl(0);
  iVar4 = PopScl(0);
  iVar5 = PopScl(1);
  objectId = (short)iVar5;
  pvVar6 = GetObjectRecord(objectId,0);
  if (pvVar6 == (void *)0x0) {
    PushScl(0,-1);
    return;
  }
  pvVar7 = GetObjectRecord(objectId,0x15);
  local_18 = *(int *)((int)pvVar6 + 0x26);
  local_14 = *(int *)((int)pvVar6 + 0x2a);
  local_10 = *(int *)((int)pvVar6 + 0x2e);
  iVar5 = local_18 - local_18 % DAT_1001b6d0;
  iVar14 = local_14 - local_14 % DAT_1001b6d4;
  iVar12 = local_10 - local_10 % DAT_1001b6d0;
  iVar15 = (iVar4 / DAT_1001b6d0) * DAT_1001b6d0;
  iVar13 = (iVar2 / DAT_1001b6d0) * DAT_1001b6d0;
  iVar3 = (iVar3 / DAT_1001b6d4) * DAT_1001b6d4;
  if (((iVar15 / DAT_1001b6d0 ^ iVar13 / DAT_1001b6d0) & 1U) != 0) {
    uVar10 = iVar2 - iVar13 >> 0x1f;
    uVar11 = iVar4 - iVar15 >> 0x1f;
    if ((int)((iVar4 - iVar15 ^ uVar11) - uVar11) < (int)((iVar2 - iVar13 ^ uVar10) - uVar10)) {
      iVar4 = DAT_1001b6d0;
      if (iVar2 <= iVar13) {
        iVar4 = -DAT_1001b6d0;
      }
      iVar13 = iVar13 + iVar4;
    }
    else {
      iVar2 = DAT_1001b6d0;
      if (iVar4 <= iVar15) {
        iVar2 = -DAT_1001b6d0;
      }
      iVar15 = iVar15 + iVar2;
    }
  }
  *(int *)((int)pvVar6 + 0x26) = iVar5 + iVar15;
  *(int *)((int)pvVar6 + 0x2a) = iVar14 + iVar3;
  *(int *)((int)pvVar6 + 0x2e) = iVar12 + iVar13;
  iVar2 = FindCollision(objectId);
  if (iVar2 == 0) {
    iVar2 = FUN_100084e0(2);
    if (iVar2 == 0) {
LAB_1000db07:
      PushScl(0,0);
      goto joined_r0x1000db44;
    }
    local_40 = 1;
    pvVar8 = GetObjectRecord(*(short *)((int)pvVar6 + 6),3);
    pvVar16 = pvVar6;
    if (pvVar8 == (void *)0x0) {
      do {
        if (*(int *)((int)pvVar16 + 8) == 0) break;
        pvVar16 = (void *)((int)pvVar16 + *(int *)((int)pvVar16 + 8));
        pvVar8 = GetObjectRecord(*(short *)((int)pvVar16 + 6),3);
      } while (pvVar8 == (void *)0x0);
      if (pvVar8 != (void *)0x0) goto LAB_1000d769;
    }
    else {
LAB_1000d769:
      uVar1 = *(ushort *)((int)pvVar8 + 6) & 0xc000;
      if (uVar1 == 0x4000) {
LAB_1000d78b:
        local_40 = -1;
      }
      else if (uVar1 == 0x8000) {
        local_40 = 1;
      }
      else if (uVar1 == 0xc000) goto LAB_1000d78b;
    }
    local_48 = -1;
    do {
      local_4c = -1;
      iVar2 = -local_40;
      do {
        if ((local_48 != 0) || (local_4c != 0)) {
          *(int *)((int)pvVar6 + 0x26) = local_40 * local_48 * DAT_1001b6d0 + iVar5 + iVar15;
          *(int *)((int)pvVar6 + 0x2e) = DAT_1001b6d0 * iVar2 + iVar12 + iVar13;
          iVar4 = FindCollision(objectId);
          if ((iVar4 == 0) && (iVar4 = FUN_100084e0(2), iVar4 == 0)) goto LAB_1000d94f;
        }
        local_4c = local_4c + 1;
        iVar2 = iVar2 + local_40;
      } while (local_4c < 2);
      local_48 = local_48 + 1;
    } while (local_48 < 2);
  }
  uVar10 = iVar15 / DAT_1001b6d0;
  uVar11 = iVar3 / DAT_1001b6d4;
  uVar9 = iVar13 / DAT_1001b6d0;
  iVar2 = (uVar10 ^ (int)uVar10 >> 0x1f) - ((int)uVar10 >> 0x1f);
  iVar4 = (uVar9 ^ (int)uVar9 >> 0x1f) - ((int)uVar9 >> 0x1f);
  if (iVar2 < iVar4) {
    iVar2 = iVar4;
  }
  iVar4 = (uVar11 ^ (int)uVar11 >> 0x1f) - ((int)uVar11 >> 0x1f);
  if (iVar2 < iVar4) {
    iVar2 = iVar4;
  }
  local_40 = 1;
  local_24 = uVar10;
  local_20 = uVar11;
  local_1c = uVar9;
  do {
    if (iVar2 <= local_40) break;
    *(int *)((int)pvVar6 + 0x26) = (iVar5 - ((int)local_24 / iVar2) * DAT_1001b6d0) + iVar15;
    *(int *)((int)pvVar6 + 0x2a) = (iVar14 - ((int)local_20 / iVar2) * DAT_1001b6d4) + iVar3;
    *(int *)((int)pvVar6 + 0x2e) = (iVar12 - ((int)local_1c / iVar2) * DAT_1001b6d0) + iVar13;
    iVar4 = FindCollision(objectId);
    if ((iVar4 == 0) && (iVar4 = FUN_100084e0(2), iVar4 == 0)) {
LAB_1000d94f:
      PushScl(0,0);
      if (pvVar7 != (void *)0x0) {
        *(undefined4 *)((int)pvVar7 + 4) = *(undefined4 *)((int)pvVar6 + 0x26);
        *(undefined4 *)((int)pvVar7 + 8) = *(undefined4 *)((int)pvVar6 + 0x2a);
        *(undefined4 *)((int)pvVar7 + 0xc) = *(undefined4 *)((int)pvVar6 + 0x2e);
      }
      local_c = *(undefined4 *)((int)pvVar6 + 0x26);
      local_8 = *(undefined4 *)((int)pvVar6 + 0x2a);
      local_4 = *(undefined4 *)((int)pvVar6 + 0x2e);
      FUN_10019510(8,0x18,&local_18);
      return;
    }
    local_24 = local_24 + uVar10;
    local_40 = local_40 + 1;
    local_20 = local_20 + uVar11;
    local_1c = local_1c + uVar9;
  } while (local_40 < 10);
  *(int *)((int)pvVar6 + 0x2e) = iVar12;
  *(int *)((int)pvVar6 + 0x26) = iVar5;
  *(int *)((int)pvVar6 + 0x2a) = iVar14;
  local_40 = 0;
  do {
    if ((((local_40 == 0) && (uVar10 != 0)) || ((local_40 == 1 && (uVar11 != 0)))) ||
       ((local_40 == 2 && (uVar9 != 0)))) {
      iVar3 = 10;
      if (iVar2 < 10) {
        iVar3 = iVar2;
      }
      if (-1 < iVar3) {
        local_20 = iVar3 * uVar9;
        local_1c = iVar3 * uVar11;
        iVar4 = iVar3 * uVar10;
        do {
          if (local_40 == 0) {
            *(int *)((int)pvVar6 + 0x26) = (iVar4 / iVar2) * DAT_1001b6d0 + iVar5;
          }
          if (local_40 == 1) {
            *(int *)((int)pvVar6 + 0x2a) = ((int)local_1c / iVar2) * DAT_1001b6d4 + iVar14;
          }
          if (local_40 == 2) {
            *(int *)((int)pvVar6 + 0x2e) = ((int)local_20 / iVar2) * DAT_1001b6d0 + iVar12;
          }
          iVar13 = FindCollision(objectId);
          if ((iVar13 == 0) && (iVar13 = FUN_100084e0(2), iVar13 == 0)) {
            if (((local_40 == 2) || ((local_40 == 1 && (uVar9 == 0)))) ||
               ((local_40 == 0 && ((uVar11 == 0 && (uVar9 == 0)))))) goto LAB_1000db07;
            break;
          }
          local_1c = local_1c - uVar11;
          iVar4 = iVar4 - uVar10;
          iVar3 = iVar3 + -1;
          local_20 = local_20 - uVar9;
        } while (-1 < iVar3);
      }
    }
    local_40 = local_40 + 1;
  } while (local_40 < 3);
  *(int *)((int)pvVar6 + 0x26) = iVar5;
  *(int *)((int)pvVar6 + 0x2a) = iVar14;
  *(int *)((int)pvVar6 + 0x2e) = iVar12;
  PushScl(0,-1);
joined_r0x1000db44:
  if (pvVar7 != (void *)0x0) {
    *(undefined4 *)((int)pvVar7 + 4) = *(undefined4 *)((int)pvVar6 + 0x26);
    *(undefined4 *)((int)pvVar7 + 8) = *(undefined4 *)((int)pvVar6 + 0x2a);
    *(undefined4 *)((int)pvVar7 + 0xc) = *(undefined4 *)((int)pvVar6 + 0x2e);
  }
  local_c = *(undefined4 *)((int)pvVar6 + 0x26);
  local_8 = *(undefined4 *)((int)pvVar6 + 0x2a);
  local_4 = *(undefined4 *)((int)pvVar6 + 0x2e);
  FUN_10019510(8,0x18,&local_18);
  return;
}

/* 1000db90  FUN_1000db90  (call target) */
void FUN_1000db90(void)

{
  int iVar1;
  
  iVar1 = DAT_1003c9cc * 0x40;
  *(undefined4 *)(&DAT_1003ca1c + iVar1) = 0x3f800000;
  *(undefined4 *)(&DAT_1003ca08 + iVar1) = 0x3f800000;
  *(undefined4 *)(&DAT_1003c9f4 + iVar1) = 0x3f800000;
  *(undefined4 *)(&DAT_1003c9e0 + iVar1) = 0x3f800000;
  *(undefined4 *)(&DAT_1003ca0c + iVar1) = 0;
  *(undefined4 *)(&DAT_1003c9fc + iVar1) = 0;
  *(undefined4 *)(&DAT_1003c9ec + iVar1) = 0;
  *(undefined4 *)(&DAT_1003ca18 + iVar1) = 0;
  *(undefined4 *)(&DAT_1003c9f8 + iVar1) = 0;
  *(undefined4 *)(&DAT_1003c9e8 + iVar1) = 0;
  *(undefined4 *)(&DAT_1003ca14 + iVar1) = 0;
  *(undefined4 *)(&DAT_1003ca04 + iVar1) = 0;
  *(undefined4 *)(&DAT_1003c9e4 + iVar1) = 0;
  *(undefined4 *)(&DAT_1003ca10 + iVar1) = 0;
  *(undefined4 *)(&DAT_1003ca00 + iVar1) = 0;
  *(undefined4 *)(&DAT_1003c9f0 + iVar1) = 0;
  return;
}

/* 1000dbe0  FUN_1000dbe0  (call target) */
void __cdecl FUN_1000dbe0(short param_1,short param_2,short param_3)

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
    iVar2 = DAT_1003c9cc * 0x40;
    pfVar4 = (float *)(&DAT_1003c9e0 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_3 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_3 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_1003c9e0 + iVar2) =
         (float)((float10)local_40[0] * fVar7 + (float10)local_30 * (float10)fVar1);
    *(float *)(&DAT_1003c9f0 + iVar2) =
         (float)((float10)local_30 * fVar7 - (float10)local_40[0] * (float10)fVar1);
    *(float *)(&DAT_1003c9e4 + iVar2) =
         (float)((float10)local_40[1] * fVar7 + (float10)local_2c * (float10)fVar1);
    *(float *)(&DAT_1003c9f4 + iVar2) =
         (float)((float10)local_2c * fVar7 - (float10)local_40[1] * (float10)fVar1);
    *(float *)(&DAT_1003c9e8 + iVar2) =
         (float)((float10)local_40[2] * fVar7 + (float10)local_28 * (float10)fVar1);
    *(float *)(&DAT_1003c9f8 + iVar2) =
         (float)((float10)local_28 * fVar7 - (float10)local_40[2] * (float10)fVar1);
    *(float *)(&DAT_1003c9ec + iVar2) =
         (float)((float10)local_40[3] * fVar7 + (float10)local_24 * (float10)fVar1);
    *(float *)(&DAT_1003c9fc + iVar2) =
         (float)((float10)local_24 * fVar7 - (float10)local_40[3] * (float10)fVar1);
  }
  if (param_1 != 0) {
    iVar2 = DAT_1003c9cc * 0x40;
    pfVar4 = (float *)(&DAT_1003c9e0 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_1 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_1 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_1003c9f0 + iVar2) =
         (float)((float10)local_30 * fVar7 + (float10)local_20 * (float10)fVar1);
    *(float *)(&DAT_1003ca00 + iVar2) =
         (float)((float10)local_20 * fVar7 - (float10)local_30 * (float10)fVar1);
    *(float *)(&DAT_1003c9f4 + iVar2) =
         (float)((float10)local_2c * fVar7 + (float10)local_1c * (float10)fVar1);
    *(float *)(&DAT_1003ca04 + iVar2) =
         (float)((float10)local_1c * fVar7 - (float10)local_2c * (float10)fVar1);
    *(float *)(&DAT_1003c9f8 + iVar2) =
         (float)((float10)local_28 * fVar7 + (float10)local_18 * (float10)fVar1);
    *(float *)(&DAT_1003ca08 + iVar2) =
         (float)((float10)local_18 * fVar7 - (float10)local_28 * (float10)fVar1);
    *(float *)(&DAT_1003c9fc + iVar2) =
         (float)((float10)local_24 * fVar7 + (float10)local_14 * (float10)fVar1);
    *(float *)(&DAT_1003ca0c + iVar2) =
         (float)((float10)local_14 * fVar7 - (float10)local_24 * (float10)fVar1);
  }
  if (param_2 != 0) {
    iVar2 = DAT_1003c9cc * 0x40;
    pfVar4 = (float *)(&DAT_1003c9e0 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_2 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_2 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_1003c9e0 + iVar2) =
         (float)((float10)local_40[0] * fVar7 - (float10)local_20 * (float10)fVar1);
    *(float *)(&DAT_1003ca00 + iVar2) =
         (float)((float10)local_20 * fVar7 + (float10)local_40[0] * (float10)fVar1);
    *(float *)(&DAT_1003c9e4 + iVar2) =
         (float)((float10)local_40[1] * fVar7 - (float10)local_1c * (float10)fVar1);
    *(float *)(&DAT_1003ca04 + iVar2) =
         (float)((float10)local_1c * fVar7 + (float10)local_40[1] * (float10)fVar1);
    *(float *)(&DAT_1003c9e8 + iVar2) =
         (float)((float10)local_40[2] * fVar7 - (float10)local_18 * (float10)fVar1);
    *(float *)(&DAT_1003ca08 + iVar2) =
         (float)((float10)local_18 * fVar7 + (float10)local_40[2] * (float10)fVar1);
    *(float *)(&DAT_1003c9ec + iVar2) =
         (float)((float10)local_40[3] * fVar7 - (float10)local_14 * (float10)fVar1);
    *(float *)(&DAT_1003ca0c + iVar2) =
         (float)((float10)local_14 * fVar7 + (float10)local_40[3] * (float10)fVar1);
  }
  return;
}

/* 1000df40  FUN_1000df40  (call target) */
void __cdecl FUN_1000df40(short param_1,short param_2,short param_3)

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
    iVar2 = DAT_1003c9cc * 0x40;
    pfVar4 = (float *)(&DAT_1003c9e0 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_2 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_2 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_1003c9e0 + iVar2) =
         (float)((float10)local_40[0] * fVar7 - (float10)local_20 * (float10)fVar1);
    *(float *)(&DAT_1003ca00 + iVar2) =
         (float)((float10)local_20 * fVar7 + (float10)local_40[0] * (float10)fVar1);
    *(float *)(&DAT_1003c9e4 + iVar2) =
         (float)((float10)local_40[1] * fVar7 - (float10)local_1c * (float10)fVar1);
    *(float *)(&DAT_1003ca04 + iVar2) =
         (float)((float10)local_1c * fVar7 + (float10)local_40[1] * (float10)fVar1);
    *(float *)(&DAT_1003c9e8 + iVar2) =
         (float)((float10)local_40[2] * fVar7 - (float10)local_18 * (float10)fVar1);
    *(float *)(&DAT_1003ca08 + iVar2) =
         (float)((float10)local_18 * fVar7 + (float10)local_40[2] * (float10)fVar1);
    *(float *)(&DAT_1003c9ec + iVar2) =
         (float)((float10)local_40[3] * fVar7 - (float10)local_14 * (float10)fVar1);
    *(float *)(&DAT_1003ca0c + iVar2) =
         (float)((float10)local_14 * fVar7 + (float10)local_40[3] * (float10)fVar1);
  }
  if (param_1 != 0) {
    iVar2 = DAT_1003c9cc * 0x40;
    pfVar4 = (float *)(&DAT_1003c9e0 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_1 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_1 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_1003c9f0 + iVar2) =
         (float)((float10)local_30 * fVar7 + (float10)local_20 * (float10)fVar1);
    *(float *)(&DAT_1003ca00 + iVar2) =
         (float)((float10)local_20 * fVar7 - (float10)local_30 * (float10)fVar1);
    *(float *)(&DAT_1003c9f4 + iVar2) =
         (float)((float10)local_2c * fVar7 + (float10)local_1c * (float10)fVar1);
    *(float *)(&DAT_1003ca04 + iVar2) =
         (float)((float10)local_1c * fVar7 - (float10)local_2c * (float10)fVar1);
    *(float *)(&DAT_1003c9f8 + iVar2) =
         (float)((float10)local_28 * fVar7 + (float10)local_18 * (float10)fVar1);
    *(float *)(&DAT_1003ca08 + iVar2) =
         (float)((float10)local_18 * fVar7 - (float10)local_28 * (float10)fVar1);
    *(float *)(&DAT_1003c9fc + iVar2) =
         (float)((float10)local_24 * fVar7 + (float10)local_14 * (float10)fVar1);
    *(float *)(&DAT_1003ca0c + iVar2) =
         (float)((float10)local_14 * fVar7 - (float10)local_24 * (float10)fVar1);
  }
  if (param_3 != 0) {
    iVar2 = DAT_1003c9cc * 0x40;
    pfVar4 = (float *)(&DAT_1003c9e0 + iVar2);
    pfVar5 = local_40;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    fVar6 = (float10)fsin((float10)(int)param_3 * (float10)9.587379924e-05);
    fVar7 = (float10)fcos((float10)(int)param_3 * (float10)9.587379924e-05);
    fVar1 = (float)fVar6;
    *(float *)(&DAT_1003c9e0 + iVar2) =
         (float)((float10)local_40[0] * fVar7 + (float10)local_30 * (float10)fVar1);
    *(float *)(&DAT_1003c9f0 + iVar2) =
         (float)((float10)local_30 * fVar7 - (float10)local_40[0] * (float10)fVar1);
    *(float *)(&DAT_1003c9e4 + iVar2) =
         (float)((float10)local_40[1] * fVar7 + (float10)local_2c * (float10)fVar1);
    *(float *)(&DAT_1003c9f4 + iVar2) =
         (float)((float10)local_2c * fVar7 - (float10)local_40[1] * (float10)fVar1);
    *(float *)(&DAT_1003c9e8 + iVar2) =
         (float)((float10)local_40[2] * fVar7 + (float10)local_28 * (float10)fVar1);
    *(float *)(&DAT_1003c9f8 + iVar2) =
         (float)((float10)local_28 * fVar7 - (float10)local_40[2] * (float10)fVar1);
    *(float *)(&DAT_1003c9ec + iVar2) =
         (float)((float10)local_40[3] * fVar7 + (float10)local_24 * (float10)fVar1);
    *(float *)(&DAT_1003c9fc + iVar2) =
         (float)((float10)local_24 * fVar7 - (float10)local_40[3] * (float10)fVar1);
  }
  return;
}

/* 1000e2a0  FUN_1000e2a0  (call target) */
void __cdecl FUN_1000e2a0(float param_1,float param_2,float param_3)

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
  
  iVar1 = DAT_1003c9cc * 0x40;
  pfVar3 = (float *)(&DAT_1003c9e0 + iVar1);
  pfVar4 = local_40;
  for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + 1;
    pfVar4 = pfVar4 + 1;
  }
  *(float *)(&DAT_1003ca10 + iVar1) =
       local_30 * param_2 + local_20 * param_3 + local_40[0] * param_1 + local_10;
  *(float *)(&DAT_1003ca14 + iVar1) =
       local_2c * param_2 + local_1c * param_3 + local_40[1] * param_1 + local_c;
  *(float *)(&DAT_1003ca18 + iVar1) =
       local_28 * param_2 + local_18 * param_3 + local_40[2] * param_1 + local_8;
  *(float *)(&DAT_1003ca1c + iVar1) =
       local_24 * param_2 + local_14 * param_3 + local_40[3] * param_1 + local_4;
  return;
}

/* 1000e380  FUN_1000e380  (call target) */
void __cdecl FUN_1000e380(float param_1,float param_2,float param_3)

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
  
  iVar1 = DAT_1003c9cc * 0x40;
  pfVar3 = (float *)(&DAT_1003c9e0 + iVar1);
  pfVar4 = local_40;
  for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + 1;
    pfVar4 = pfVar4 + 1;
  }
  *(float *)(&DAT_1003c9e0 + iVar1) = local_40[0] * param_1;
  *(float *)(&DAT_1003c9f0 + iVar1) = local_30 * param_2;
  *(float *)(&DAT_1003ca00 + iVar1) = local_20 * param_3;
  *(float *)(&DAT_1003c9e4 + iVar1) = local_40[1] * param_1;
  *(float *)(&DAT_1003c9f4 + iVar1) = local_2c * param_2;
  *(float *)(&DAT_1003ca04 + iVar1) = local_1c * param_3;
  *(float *)(&DAT_1003c9e8 + iVar1) = local_40[2] * param_1;
  *(float *)(&DAT_1003c9f8 + iVar1) = local_28 * param_2;
  *(float *)(&DAT_1003ca08 + iVar1) = local_18 * param_3;
  *(float *)(&DAT_1003c9ec + iVar1) = local_40[3] * param_1;
  *(float *)(&DAT_1003c9fc + iVar1) = local_24 * param_2;
  *(float *)(&DAT_1003ca0c + iVar1) = local_14 * param_3;
  return;
}

/* 1000e450  FUN_1000e450  (call target) */
void FUN_1000e450(void)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  if (DAT_1003c9cc < 0x1f) {
    puVar2 = (undefined4 *)(&DAT_1003c9e0 + DAT_1003c9cc * 0x40);
    puVar3 = (undefined4 *)(&DAT_1003ca20 + DAT_1003c9cc * 0x40);
    for (iVar1 = 0x10; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar3 = *puVar2;
      puVar2 = puVar2 + 1;
      puVar3 = puVar3 + 1;
    }
    DAT_1003c9cc = DAT_1003c9cc + 1;
  }
  return;
}

/* 1000e480  FUN_1000e480  (call target) */
void FUN_1000e480(void)

{
  if (0 < DAT_1003c9cc) {
    DAT_1003c9cc = DAT_1003c9cc + -1;
  }
  return;
}

/* 1000e490  FUN_1000e490  (call target) */
undefined * FUN_1000e490(void)

{
  return &DAT_1003c9e0 + DAT_1003c9cc * 0x40;
}

/* 1000e4a0  TransformPointInPlace  (inferred) */
void __cdecl TransformPointInPlace(float *param_1,float *param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
  
  fVar1 = *param_1;
  fVar2 = param_1[2];
  fVar3 = param_1[1];
  *param_1 = param_2[4] * fVar3 + param_2[8] * fVar2 + fVar1 * *param_2 + param_2[0xc];
  param_1[1] = param_2[5] * fVar3 + param_2[1] * fVar1 + param_2[9] * fVar2 + param_2[0xd];
  param_1[2] = param_2[6] * fVar3 + param_2[2] * fVar1 + param_2[10] * fVar2 + param_2[0xe];
  return;
}

/* 1000e520  BuildViewMatrix  (inferred) */
void BuildViewMatrix(void)

{
  short sVar1;
  short sVar2;
  short sVar3;
  int iVar4;
  undefined2 *puVar5;
  
  *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x36) =
       *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x42);
  *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x3a) =
       *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x46);
  *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x3e) =
       *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x4a);
  iVar4 = *(int *)(ViewerCallbacks + 0x194);
  sVar1 = *(short *)(iVar4 + 0x30);
  sVar2 = *(short *)(iVar4 + 0x32);
  sVar3 = *(short *)(iVar4 + 0x34);
  if (DAT_1001bbf0 == 0) {
    **(undefined2 **)(ViewerCallbacks + 0x360) = 0;
  }
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x2c8))();
  puVar5 = (undefined2 *)FUN_100013d0(0x41);
  iVar4 = *(int *)(ViewerCallbacks + 0x194);
  AbsolutePosition(iVar4 + 0x36,iVar4 + 0x3a,iVar4 + 0x3e,
                   CONCAT22((short)((uint)puVar5 >> 0x10),*puVar5),
                   CONCAT31((int3)((uint)(iVar4 + 0x4e) >> 8),*(undefined1 *)(iVar4 + 0x5a)),
                   iVar4 + 0x4e,iVar4 + 0x50,iVar4 + 0x52);
  FUN_1000db90();
  FUN_1000e380((float)(int)sVar1 * 6.1035156e-05,(float)(int)sVar2 * 6.1035156e-05,
               (float)(int)sVar3 * 6.1035156e-05);
  iVar4 = *(int *)(ViewerCallbacks + 0x194);
  FUN_1000dbe0(-*(short *)(iVar4 + 0x54),*(short *)(iVar4 + 0x56),-*(short *)(iVar4 + 0x58));
  iVar4 = *(int *)(ViewerCallbacks + 0x194);
  FUN_1000dbe0(-*(short *)(iVar4 + 0x4e),*(short *)(iVar4 + 0x50),-*(short *)(iVar4 + 0x52));
  iVar4 = *(int *)(ViewerCallbacks + 0x194);
  FUN_1000e2a0(-(float)*(int *)(iVar4 + 0x36),-(float)*(int *)(iVar4 + 0x3a),
               -(float)*(int *)(iVar4 + 0x3e));
  return;
}

/* 1000e6b0  FUN_1000e6b0  (call target) */
void __cdecl FUN_1000e6b0(float *param_1,float *param_2,float *param_3)

{
  int iVar1;
  undefined2 *puVar2;
  
  *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x36) =
       *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x42);
  *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x3a) =
       *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x46);
  *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x3e) =
       *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x4a);
  *param_1 = (float)(int)*(short *)(*(int *)(ViewerCallbacks + 0x194) + 0x30) * 6.1035156e-05;
  *param_2 = (float)(int)*(short *)(*(int *)(ViewerCallbacks + 0x194) + 0x32) * 6.1035156e-05;
  *param_3 = (float)(int)*(short *)(*(int *)(ViewerCallbacks + 0x194) + 0x34) * 6.1035156e-05;
  if (DAT_1001bbf0 == 0) {
    **(undefined2 **)(ViewerCallbacks + 0x360) = 0;
  }
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x2c8))();
  puVar2 = (undefined2 *)FUN_100013d0(0x41);
  iVar1 = *(int *)(ViewerCallbacks + 0x194);
  AbsolutePosition(iVar1 + 0x36,iVar1 + 0x3a,iVar1 + 0x3e,
                   CONCAT22((short)((uint)puVar2 >> 0x10),*puVar2),
                   CONCAT31((int3)((uint)(iVar1 + 0x4e) >> 8),*(undefined1 *)(iVar1 + 0x5a)),
                   iVar1 + 0x4e,iVar1 + 0x50,iVar1 + 0x52);
  FUN_1000db90();
  iVar1 = *(int *)(ViewerCallbacks + 0x194);
  FUN_1000dbe0(-*(short *)(iVar1 + 0x54),*(short *)(iVar1 + 0x56),-*(short *)(iVar1 + 0x58));
  iVar1 = *(int *)(ViewerCallbacks + 0x194);
  FUN_1000dbe0(-*(short *)(iVar1 + 0x4e),*(short *)(iVar1 + 0x50),-*(short *)(iVar1 + 0x52));
  iVar1 = *(int *)(ViewerCallbacks + 0x194);
  FUN_1000e2a0(-(float)*(int *)(iVar1 + 0x36),-(float)*(int *)(iVar1 + 0x3a),
               -(float)*(int *)(iVar1 + 0x3e));
  return;
}

/* 1000e850  AbsoluteEyePosition  (inferred) */
void __cdecl AbsoluteEyePosition(undefined4 *param_1,undefined4 *param_2,undefined4 *param_3)

{
  undefined2 *puVar1;
  undefined1 auStack_e [2];
  undefined4 local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  local_c = *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x42);
  local_8 = *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x46);
  local_4 = *(undefined4 *)(*(int *)(ViewerCallbacks + 0x194) + 0x4a);
  if (DAT_1001bbf0 == 0) {
    **(undefined2 **)(ViewerCallbacks + 0x360) = 0;
  }
  (**(code **)(*(int *)(ViewerCallbacks + 0x6a0) + 0x2c8))();
  puVar1 = (undefined2 *)FUN_100013d0(0x41);
  AbsolutePosition(&local_c,&local_8,&local_4,
                   CONCAT22((short)((uint)*(int *)(ViewerCallbacks + 0x194) >> 0x10),*puVar1),
                   CONCAT31((int3)((uint)ViewerCallbacks >> 8),
                            *(undefined1 *)(*(int *)(ViewerCallbacks + 0x194) + 0x5a)),auStack_e,
                   auStack_e,auStack_e);
  if (param_1 != (undefined4 *)0x0) {
    *param_1 = local_c;
  }
  if (param_2 != (undefined4 *)0x0) {
    *param_2 = local_8;
  }
  if (param_3 != (undefined4 *)0x0) {
    *param_3 = local_4;
  }
  return;
}

/* 1000e920  FUN_1000e920  (call target) */
void __cdecl FUN_1000e920(short param_1,undefined4 *param_2,int param_3,char param_4,short param_5)

{
  char cVar1;
  undefined2 *puVar2;
  short *psVar3;
  short sVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  char *pcVar9;
  int iVar10;
  undefined4 *puVar11;
  char *pcVar12;
  short *psVar13;
  
  if ((param_2 != (undefined4 *)0x0) && (sVar4 = (short)param_3, sVar4 != 0)) {
    iVar8 = (int)param_5;
    iVar10 = iVar8 * 4;
    uVar7 = (uint)sVar4;
    iVar6 = ViewerCallbacks;
    if (**(int **)(ViewerCallbacks + 0x2e0) < (int)(*(int *)(&DAT_1001bd20 + iVar10) + 1000 + uVar7)
       ) {
      *(int *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) =
           *(int *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) + 2;
      FUN_10001200(*(undefined4 *)(*(int *)(ViewerCallbacks + 0x2d8) + iVar10));
      iVar6 = ViewerCallbacks;
      *(undefined4 *)(&DAT_1001bcf0 + iVar10) = 0;
      *(undefined4 *)(&DAT_1001bd00 + iVar10) = 0;
      *(undefined4 *)(&DAT_1001bd10 + iVar10) = 0;
      *(undefined4 *)(&DAT_1001bd20 + iVar10) = 0;
    }
    if (*(int *)(&DAT_1001bcf0 + iVar10) == 0) {
      puVar2 = *(undefined2 **)(*(int *)(iVar6 + 0x2d8) + iVar10);
      *(undefined2 **)(&DAT_1001bcf0 + iVar10) = puVar2;
      *puVar2 = 0;
      *(undefined2 *)(*(int *)(&DAT_1001bcf0 + iVar10) + 0x16) = 0;
      *(undefined2 *)(*(int *)(&DAT_1001bcf0 + iVar10) + 4) = 0;
      *(undefined2 *)(&DAT_1001bd20 + iVar10) = 0x18;
      *(undefined2 *)(*(int *)(&DAT_1001bcf0 + iVar10) + 2) = 0x18;
      *(undefined4 *)(*(int *)(&DAT_1001bcf0 + iVar10) + 10) = 0;
      *(undefined4 *)(*(int *)(&DAT_1001bcf0 + iVar10) + 0x12) = 0;
      *(undefined4 *)(*(int *)(&DAT_1001bcf0 + iVar10) + 6) = 0;
      *(int *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) = *(int *)(&DAT_1001bcf0 + iVar10) + 0x18
      ;
      **(undefined2 **)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) = 0xffff;
      iVar6 = ViewerCallbacks;
      *(undefined2 *)(&DAT_1001b970 + iVar8 * 2) = 0;
    }
    switch(param_1) {
    case 1:
    case 5:
    case 8:
      if ((*(short *)(&DAT_1001b970 + iVar8 * 2) != param_1) ||
         (65000 < (int)(*(ushort *)(*(int *)(&DAT_1001bd00 + iVar10) + 2) + uVar7))) {
        psVar3 = *(short **)(*(int *)(iVar6 + 0x2dc) + iVar10);
        *(short **)(&DAT_1001bd00 + iVar10) = psVar3;
        *psVar3 = param_1;
        *(undefined2 *)(*(int *)(&DAT_1001bd00 + iVar10) + 2) = 6;
        *(undefined2 *)(*(int *)(&DAT_1001bd00 + iVar10) + 4) = 0;
        *(uint *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) =
             (uint)*(ushort *)(*(int *)(&DAT_1001bd00 + iVar10) + 2) +
             *(int *)(&DAT_1001bd00 + iVar10);
        *(uint *)(&DAT_1001bd20 + iVar10) =
             *(int *)(&DAT_1001bd20 + iVar10) +
             (uint)*(ushort *)(*(int *)(&DAT_1001bd00 + iVar10) + 2);
        iVar6 = ViewerCallbacks;
      }
      puVar11 = *(undefined4 **)(*(int *)(iVar6 + 0x2dc) + iVar10);
      for (uVar5 = uVar7 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
        *puVar11 = *param_2;
        param_2 = param_2 + 1;
        puVar11 = puVar11 + 1;
      }
      for (uVar5 = uVar7 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *(undefined1 *)puVar11 = *(undefined1 *)param_2;
        param_2 = (undefined4 *)((int)param_2 + 1);
        puVar11 = (undefined4 *)((int)puVar11 + 1);
      }
      *(short *)(*(int *)(&DAT_1001bd00 + iVar10) + 4) =
           *(short *)(*(int *)(&DAT_1001bd00 + iVar10) + 4) + 1;
      *(short *)(*(int *)(&DAT_1001bd00 + iVar10) + 2) =
           *(short *)(*(int *)(&DAT_1001bd00 + iVar10) + 2) + sVar4;
      *(uint *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) =
           *(int *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) + uVar7;
      *(uint *)(&DAT_1001bd20 + iVar10) = *(int *)(&DAT_1001bd20 + iVar10) + uVar7;
      iVar6 = ViewerCallbacks;
      break;
    case 2:
      psVar3 = *(short **)(*(int *)(iVar6 + 0x2dc) + iVar10);
      *psVar3 = param_1;
      psVar13 = psVar3;
      for (uVar5 = uVar7 >> 2; psVar13 = psVar13 + 2, uVar5 != 0; uVar5 = uVar5 - 1) {
        *(undefined4 *)psVar13 = *param_2;
        param_2 = param_2 + 1;
      }
      for (uVar7 = uVar7 & 3; uVar7 != 0; uVar7 = uVar7 - 1) {
        *(undefined1 *)psVar13 = *(undefined1 *)param_2;
        param_2 = (undefined4 *)((int)param_2 + 1);
        psVar13 = (short *)((int)psVar13 + 1);
      }
      uVar7 = 0xffffffff;
      pcVar9 = *(char **)(psVar3 + 8);
      do {
        if (uVar7 == 0) break;
        uVar7 = uVar7 - 1;
        cVar1 = *pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (cVar1 != '\0');
      uVar7 = ~uVar7;
      sVar4 = psVar3[6];
      if ((-1 < sVar4) && ((int)sVar4 < (int)uVar7)) {
        uVar7 = (int)sVar4;
      }
      pcVar9 = *(char **)(psVar3 + 8);
      pcVar12 = (char *)((int)psVar3 + 0x15);
      for (uVar5 = uVar7 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
        *(undefined4 *)pcVar12 = *(undefined4 *)pcVar9;
        pcVar9 = pcVar9 + 4;
        pcVar12 = pcVar12 + 4;
      }
      for (uVar5 = uVar7 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *pcVar12 = *pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar12 = pcVar12 + 1;
      }
      uVar7 = uVar7 + 4 + param_3;
      psVar3[1] = (short)uVar7;
      *(undefined1 **)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) =
           (undefined1 *)((int)psVar3 + (uVar7 & 0xffff));
      iVar6 = ViewerCallbacks;
      *(uint *)(&DAT_1001bd20 + iVar10) = *(int *)(&DAT_1001bd20 + iVar10) + (uint)(ushort)psVar3[1]
      ;
      break;
    case 3:
      psVar3 = *(short **)(*(int *)(iVar6 + 0x2dc) + iVar10);
      psVar3[1] = sVar4 + 4;
      *psVar3 = param_1;
      psVar13 = psVar3;
      for (uVar5 = uVar7 >> 2; psVar13 = psVar13 + 2, uVar5 != 0; uVar5 = uVar5 - 1) {
        *(undefined4 *)psVar13 = *param_2;
        param_2 = param_2 + 1;
      }
      for (uVar7 = uVar7 & 3; uVar7 != 0; uVar7 = uVar7 - 1) {
        *(undefined1 *)psVar13 = *(undefined1 *)param_2;
        param_2 = (undefined4 *)((int)param_2 + 1);
        psVar13 = (short *)((int)psVar13 + 1);
      }
      *(undefined1 **)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) =
           (undefined1 *)((int)psVar3 + (uint)(ushort)psVar3[1]);
      *(uint *)(&DAT_1001bd20 + iVar10) = *(int *)(&DAT_1001bd20 + iVar10) + (uint)(ushort)psVar3[1]
      ;
      iVar6 = ViewerCallbacks;
      break;
    case 6:
    case 7:
      if ((*(short *)(&DAT_1001b970 + iVar8 * 2) != param_1) ||
         (65000 < (int)(*(ushort *)(*(int *)(&DAT_1001bd10 + iVar10) + 2) + uVar7))) {
        psVar3 = *(short **)(*(int *)(iVar6 + 0x2dc) + iVar10);
        *(short **)(&DAT_1001bd10 + iVar10) = psVar3;
        *psVar3 = param_1;
        *(undefined2 *)(*(int *)(&DAT_1001bd10 + iVar10) + 2) = 6;
        *(undefined2 *)(*(int *)(&DAT_1001bd10 + iVar10) + 4) = 0;
        *(uint *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) =
             (uint)*(ushort *)(*(int *)(&DAT_1001bd10 + iVar10) + 2) +
             *(int *)(&DAT_1001bd10 + iVar10);
        *(uint *)(&DAT_1001bd20 + iVar10) =
             *(int *)(&DAT_1001bd20 + iVar10) +
             (uint)*(ushort *)(*(int *)(&DAT_1001bd10 + iVar10) + 2);
        iVar6 = ViewerCallbacks;
      }
      puVar11 = *(undefined4 **)(*(int *)(iVar6 + 0x2dc) + iVar10);
      for (uVar5 = uVar7 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
        *puVar11 = *param_2;
        param_2 = param_2 + 1;
        puVar11 = puVar11 + 1;
      }
      for (uVar5 = uVar7 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *(undefined1 *)puVar11 = *(undefined1 *)param_2;
        param_2 = (undefined4 *)((int)param_2 + 1);
        puVar11 = (undefined4 *)((int)puVar11 + 1);
      }
      *(short *)(*(int *)(&DAT_1001bd10 + iVar10) + 4) =
           *(short *)(*(int *)(&DAT_1001bd10 + iVar10) + 4) + 1;
      *(short *)(*(int *)(&DAT_1001bd10 + iVar10) + 2) =
           *(short *)(*(int *)(&DAT_1001bd10 + iVar10) + 2) + sVar4;
      *(uint *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) =
           *(int *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) + uVar7;
      *(uint *)(&DAT_1001bd20 + iVar10) = *(int *)(&DAT_1001bd20 + iVar10) + uVar7;
      iVar6 = ViewerCallbacks;
    }
    *(short *)(&DAT_1001b970 + iVar8 * 2) = param_1;
    **(undefined2 **)(*(int *)(iVar6 + 0x2dc) + iVar10) = 0xffff;
  }
  if ((param_4 != '\0') && (iVar10 = param_5 * 4, *(int *)(&DAT_1001bcf0 + iVar10) != 0)) {
    iVar6 = *(int *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10);
    if (iVar6 != *(int *)(*(int *)(ViewerCallbacks + 0x2d8) + iVar10)) {
      *(int *)(*(int *)(ViewerCallbacks + 0x2dc) + iVar10) = iVar6 + 2;
      FUN_10001200(*(undefined4 *)(*(int *)(ViewerCallbacks + 0x2d8) + iVar10));
      *(undefined4 *)(&DAT_1001bcf0 + iVar10) = 0;
      *(undefined4 *)(&DAT_1001bd00 + iVar10) = 0;
      *(undefined4 *)(&DAT_1001bd10 + iVar10) = 0;
      *(undefined4 *)(&DAT_1001bd20 + iVar10) = 0;
    }
  }
  return;
}

/* 1000edf0  FUN_1000edf0  (call target) */
int __cdecl FUN_1000edf0(int param_1,float *param_2,int param_3)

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
  float fVar10;
  float fVar11;
  bool bVar12;
  float *pfVar13;
  uint uVar14;
  int iVar15;
  float *pfVar16;
  float *pfVar17;
  float local_674;
  float local_668;
  float local_65c;
  int local_650;
  float local_648 [402];
  
  iVar15 = 0;
  pfVar17 = local_648;
  local_650 = 0;
  fVar8 = (float)*(int *)(**(int **)(ViewerCallbacks + 0x830) + 0x14);
  fVar9 = (float)*(int *)(**(int **)(ViewerCallbacks + 0x830) + 0x18);
  if (0 < param_1) {
    pfVar16 = param_2 + 1;
    do {
      pfVar13 = param_2;
      if (local_650 != param_1 + -1) {
        pfVar13 = pfVar16 + 2;
      }
      fVar1 = pfVar16[-1];
      fVar2 = *pfVar16;
      fVar3 = pfVar16[1];
      fVar4 = *pfVar13;
      fVar5 = pfVar13[1];
      fVar6 = pfVar13[2];
      bVar12 = false;
      bVar7 = false;
      if (param_3 == 0) {
        if ((fVar1 <= fVar3) || (fVar4 <= fVar6)) {
          bVar7 = fVar1 <= fVar3;
          if ((fVar3 < fVar1) || (fVar6 < fVar4)) {
            fVar10 = ((fVar4 - fVar1) - fVar6) + fVar3;
            local_668 = ((fVar6 - fVar3) * (fVar3 - fVar1)) / fVar10 + fVar3;
            local_674 = ((fVar5 - fVar2) * (fVar3 - fVar1)) / fVar10 + fVar2;
            local_65c = local_668;
LAB_1000f1de:
            bVar12 = true;
          }
          goto LAB_1000f1e0;
        }
      }
      else {
        if (param_3 == 1) {
          if ((fVar1 < -fVar3) && (fVar4 < -fVar6)) goto LAB_1000f38d;
          bVar7 = -fVar3 <= fVar1;
          if ((!bVar7) || (fVar4 < -fVar6)) {
            fVar10 = ((fVar1 - fVar4) - fVar6) + fVar3;
            local_668 = ((fVar6 - fVar3) * (fVar3 + fVar1)) / fVar10 + fVar3;
            local_674 = ((fVar5 - fVar2) * (fVar3 + fVar1)) / fVar10 + fVar2;
            local_65c = -local_668;
            goto LAB_1000f1de;
          }
        }
        else if (param_3 == 2) {
          if ((fVar3 < fVar2) && (fVar6 < fVar5)) goto LAB_1000f38d;
          bVar7 = fVar2 <= fVar3;
          if ((fVar3 < fVar2) || (fVar6 < fVar5)) {
            fVar11 = ((fVar5 - fVar2) - fVar6) + fVar3;
            fVar10 = ((fVar4 - fVar1) * (fVar3 - fVar2)) / fVar11;
            local_674 = ((fVar6 - fVar3) * (fVar3 - fVar2)) / fVar11 + fVar3;
            local_668 = local_674;
LAB_1000f1da:
            local_65c = fVar10 + fVar1;
            goto LAB_1000f1de;
          }
        }
        else if (param_3 == 3) {
          if ((fVar2 < -fVar3) && (fVar5 < -fVar6)) goto LAB_1000f38d;
          bVar7 = -fVar3 <= fVar2;
          if ((!bVar7) || (fVar5 < -fVar6)) {
            fVar11 = ((fVar2 - fVar5) - fVar6) + fVar3;
            fVar10 = ((fVar4 - fVar1) * (fVar3 + fVar2)) / fVar11;
            local_668 = ((fVar6 - fVar3) * (fVar3 + fVar2)) / fVar11 + fVar3;
            local_674 = -local_668;
            goto LAB_1000f1da;
          }
        }
LAB_1000f1e0:
        if (param_3 == 4) {
          if ((fVar3 < fVar8) && (fVar6 < fVar8)) goto LAB_1000f38d;
          if ((fVar3 < fVar8) || (bVar7 = true, fVar6 < fVar8)) {
            fVar4 = ((fVar4 - fVar1) * (fVar8 - fVar3)) / (fVar6 - fVar3);
            fVar3 = ((fVar5 - fVar2) * (fVar8 - fVar3)) / (fVar6 - fVar3);
            local_668 = fVar8;
LAB_1000f345:
            local_65c = fVar4 + fVar1;
            local_674 = fVar3 + fVar2;
            bVar12 = true;
          }
        }
        else if (param_3 == 5) {
          if ((fVar9 < fVar3) && (fVar9 < fVar6)) goto LAB_1000f38d;
          if ((fVar9 < fVar3) || (bVar7 = true, fVar9 < fVar6)) {
            fVar4 = ((fVar4 - fVar1) * (fVar9 - fVar3)) / (fVar6 - fVar3);
            fVar3 = ((fVar5 - fVar2) * (fVar9 - fVar3)) / (fVar6 - fVar3);
            local_668 = fVar9;
            goto LAB_1000f345;
          }
        }
        if (bVar7) {
          iVar15 = iVar15 + 1;
          *pfVar17 = pfVar16[-1];
          pfVar17[1] = *pfVar16;
          pfVar17[2] = pfVar16[1];
          pfVar17 = pfVar17 + 3;
        }
        if (bVar12) {
          *pfVar17 = local_65c;
          pfVar17[1] = local_674;
          pfVar17[2] = local_668;
          pfVar17 = pfVar17 + 3;
          iVar15 = iVar15 + 1;
        }
      }
LAB_1000f38d:
      local_650 = local_650 + 1;
      pfVar16 = pfVar16 + 3;
    } while (local_650 < param_1);
  }
  if ((param_1 == 2) && (2 < iVar15)) {
    iVar15 = 2;
  }
  if (0 < iVar15) {
    pfVar17 = local_648;
    for (uVar14 = (uint)(iVar15 * 0xc) >> 2; uVar14 != 0; uVar14 = uVar14 - 1) {
      *param_2 = *pfVar17;
      pfVar17 = pfVar17 + 1;
      param_2 = param_2 + 1;
    }
  }
  return iVar15;
}

/* 1000f3e0  ProjectFloor  (inferred) */
void __cdecl ProjectFloor(float *param_1,int param_2,byte param_3,short param_4)

{
  float fVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  short sVar5;
  float *pfVar6;
  undefined4 *puVar7;
  longlong lVar8;
  int local_d4;
  undefined4 local_d0;
  short local_cc;
  undefined4 local_be [47];
  
  if (0 < (short)param_2) {
    iVar3 = (int)(short)param_2;
    pfVar6 = param_1;
    do {
      TransformPointInPlace(pfVar6,DAT_1003c9bc);
      pfVar6 = pfVar6 + 3;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  sVar5 = 0;
  do {
    param_2 = FUN_1000edf0((int)(short)param_2,param_1,(int)sVar5);
    iVar3 = ViewerCallbacks;
    local_cc = (short)param_2;
    if (local_cc == 0) {
      return;
    }
    sVar5 = sVar5 + 1;
  } while (sVar5 < 6);
  if (local_cc == 0) {
    return;
  }
  if (param_3 == 0) {
    uVar4 = 0x80000000;
    param_3 = 0xe2;
  }
  else {
    uVar4 = (uint)*(uint3 *)((uint)param_3 * 3 + **(int **)(ViewerCallbacks + 0x290));
  }
  if (0 < local_cc) {
    local_d4 = (int)local_cc;
    puVar7 = local_be;
    pfVar6 = param_1 + 2;
    do {
      if (*pfVar6 <= 0.0) {
        uVar2 = *(undefined2 *)(*(int *)(iVar3 + 0x194) + 4);
      }
      else {
        lVar8 = ftol(((float10)**(ushort **)(iVar3 + 0x194) * (float10)pfVar6[-2]) /
                     (float10)*pfVar6 + (float10)(*(ushort **)(iVar3 + 0x194))[2]);
        uVar2 = (undefined2)lVar8;
      }
      fVar1 = *pfVar6;
      *(undefined2 *)(puVar7 + -3) = uVar2;
      if (fVar1 <= 0.0) {
        uVar2 = *(undefined2 *)(*(int *)(iVar3 + 0x194) + 6);
      }
      else {
        lVar8 = ftol((float10)*(ushort *)(*(int *)(iVar3 + 0x194) + 6) -
                     ((float10)*(ushort *)(*(int *)(iVar3 + 0x194) + 2) * (float10)pfVar6[-1]) /
                     (float10)*pfVar6);
        uVar2 = (undefined2)lVar8;
      }
      *(undefined2 *)((int)puVar7 + -10) = uVar2;
      *puVar7 = 0;
      puVar7[-1] = 0;
      puVar7[-2] = 0;
      puVar7[1] = uVar4;
      pfVar6 = pfVar6 + 3;
      puVar7 = puVar7 + 5;
      local_d4 = local_d4 + -1;
    } while (local_d4 != 0);
  }
  local_d0._3_1_ = param_3;
  local_d0._2_1_ = 0;
  FUN_1000e920(8,&local_d0,param_2 * 0x14 + 6,'\0',param_4);
  return;
}

/* 1000f5d0  DrawFloorStudsAndShadows  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void DrawFloorStudsAndShadows(void)

{
  byte bVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int *piVar9;
  int iVar10;
  int iVar11;
  float10 fVar12;
  longlong lVar13;
  float local_b4;
  float local_b0;
  float local_ac;
  int local_9c;
  int local_88;
  float local_84 [6];
  float local_6c;
  undefined4 local_68;
  float local_64;
  float local_60;
  undefined4 local_5c;
  float local_58;
  int local_c;
  int local_8;
  int local_4;
  
  iVar8 = 0;
  if (((DAT_1003b9e4 & 1) != 0) || (((DAT_1001bbb8 & 2) != 0 && (0 < DAT_1003b998)))) {
    DAT_1003c9cc = 0;
    BuildViewMatrix();
    DAT_1003c9bc = FUN_1000e490();
    if ((DAT_1003b9e4 & 1) != 0) {
      bVar1 = **(byte **)(ViewerCallbacks + 0x390);
      AbsoluteEyePosition(&local_4,&local_88,&local_c);
      if (0 < local_88) {
        iVar6 = *(int *)(ViewerCallbacks + 0x194);
        fVar12 = (float10)local_88 *
                 ((((float10)*(ushort *)(iVar6 + 2) - (float10)-0.5) *
                   (float10)(int)*(short *)(iVar6 + 0x32) * (float10)DAT_1001b6e0 * (float10)0.25) /
                 (float10)(int)*(short *)(iVar6 + 0x34)) - (float10)(local_88 * local_88);
        if ((float10)0.0 <= fVar12) {
          lVar13 = ftol(SQRT(fVar12));
          iVar8 = (int)lVar13;
        }
      }
      if (5000 < iVar8) {
        iVar8 = 5000;
      }
      iVar8 = iVar8 - iVar8 % DAT_1001b6d8;
      iVar6 = (((int)(DAT_1001b6d8 + (DAT_1001b6d8 >> 0x1f & 3U)) >> 2) - local_4 % DAT_1001b6d8) +
              local_4;
      iVar7 = (-(local_c % DAT_1001b6d8) - ((int)(DAT_1001b6d8 + (DAT_1001b6d8 >> 0x1f & 3U)) >> 2))
              + local_c;
      iVar10 = -iVar8;
      if (iVar8 * -2 == 0 || SBORROW4(iVar10,iVar8) != iVar8 * -2 < 0) {
        local_8 = -(iVar8 / 2);
        local_b4 = (float)(iVar8 / 2);
        local_9c = iVar10;
        do {
          local_5c = 0;
          local_84[0] = (float)iVar6 + (float)local_9c;
          local_6c = (float)(DAT_1001b6d8 / 2) + (float)iVar6 + (float)local_9c;
          local_68 = 0;
          local_84[4] = 0.0;
          local_84[1] = 0.0;
          if (iVar8 / 2 < local_9c) {
            local_b4 = (float)((int)local_b4 - DAT_1001b6d8);
          }
          local_84[2] = (float)iVar7 + (float)(int)local_b4;
          local_84[5] = (float)iVar7 - (float)(int)local_b4;
          if ((local_9c < local_8) && ((int)local_b4 < iVar8)) {
            local_b4 = (float)((int)local_b4 + DAT_1001b6d8);
          }
          local_84[3] = local_84[0];
          local_64 = local_84[5];
          local_60 = local_6c;
          local_58 = local_84[2];
          ProjectFloor(local_84,4,bVar1 + 1,1);
          local_9c = local_9c + DAT_1001b6d8;
        } while (local_9c <= iVar8);
      }
      if (iVar10 <= iVar8) {
        fVar2 = (float)iVar6 - (float)iVar8;
        local_9c = iVar10;
        do {
          local_84[2] = (float)local_9c + (float)iVar7;
          local_84[5] = (float)(DAT_1001b6d8 / 2) + (float)local_9c + (float)iVar7;
          local_84[0] = DAT_1001b6e0 + (float)iVar8 + (float)iVar6;
          local_84[1] = 0.0;
          local_5c = 0;
          local_68 = 0;
          local_84[4] = 0.0;
          local_84[3] = local_84[0];
          local_6c = fVar2;
          local_64 = local_84[5];
          local_60 = fVar2;
          local_58 = local_84[2];
          ProjectFloor(local_84,4,bVar1,1);
          local_9c = local_9c + DAT_1001b6d8;
        } while (local_9c <= iVar8);
      }
      local_b4 = 0.0;
      iVar11 = (iVar8 >> 1) + iVar8 + DAT_1001b6d8;
      fVar5 = DAT_1001b6e0 * 0.5;
      iVar11 = iVar11 - iVar11 % DAT_1001b6d8;
      iVar10 = (int)(DAT_1001b6d8 + (DAT_1001b6d8 >> 0x1f & 3U)) >> 2;
      iVar7 = iVar7 + iVar10;
      local_ac = (float)iVar7 - fVar5;
      iVar8 = iVar11 / (DAT_1001b6d8 / 2);
      local_b0 = (float)(iVar7 - iVar11) - fVar5;
      fVar3 = (float)(iVar6 - iVar10);
      fVar2 = fVar3 - 13.0;
      fVar3 = fVar3 - -13.0;
      fVar4 = (float)iVar11;
      if (-1 < iVar8) {
        iVar8 = iVar8 + 1;
        do {
          local_60 = fVar3 + local_b4;
          local_6c = fVar2 + local_b4;
          local_84[0] = local_60 - fVar4;
          local_84[3] = local_6c - fVar4;
          local_5c = 0;
          local_68 = 0;
          local_84[4] = 0.0;
          local_84[1] = 0.0;
          local_84[5] = local_ac;
          local_84[2] = local_ac;
          local_64 = local_b0;
          local_58 = local_b0;
          ProjectFloor(local_84,4,bVar1,1);
          local_84[3] = fVar3 - local_b4;
          local_84[0] = fVar2 - local_b4;
          local_60 = (fVar4 + fVar2) - local_b4;
          local_6c = (fVar4 + fVar3) - local_b4;
          local_5c = 0;
          local_68 = 0;
          local_84[4] = 0.0;
          local_84[1] = 0.0;
          local_84[5] = local_b0;
          local_84[2] = local_b0;
          local_64 = local_ac;
          local_58 = local_ac;
          ProjectFloor(local_84,4,bVar1,1);
          local_b4 = fVar5 + local_b4;
          local_ac = fVar5 + local_ac;
          local_b0 = fVar5 + local_b0;
          iVar8 = iVar8 + -1;
        } while (iVar8 != 0);
      }
    }
    if (((((DAT_1001bce8 & 2) != 0) && ((DAT_1001bbb8 & 2) != 0)) && (0 < DAT_1003b998)) &&
       (iVar8 = 0, 0 < DAT_1003b998)) {
      piVar9 = (int *)(DAT_1003b9ac + 4);
      iVar6 = DAT_1003b998;
      do {
        if ((((*(byte *)((int)piVar9 + -2) & 2) == 0) && (piVar9[0xb] == piVar9[0xe])) &&
           (iVar7 = 0, 0 < *piVar9)) {
          iVar10 = 0;
          do {
            iVar7 = iVar7 + 1;
            *(float *)((int)local_84 + iVar10) = (float)*(int *)(piVar9[2] + iVar10) + _DAT_1003ba40
            ;
            *(undefined4 *)((int)local_84 + iVar10 + 4) = 0;
            *(float *)((int)local_84 + iVar10 + 8) =
                 (float)*(int *)(piVar9[2] + -4 + iVar10 + 0xc) + _DAT_1003ba48;
            iVar10 = iVar10 + 0xc;
          } while (iVar7 < *piVar9);
          if (0 < *piVar9) {
            ProjectFloor(local_84,CONCAT22((short)((uint)iVar6 >> 0x10),(short)*piVar9),0,1);
            iVar6 = DAT_1003b998;
          }
        }
        piVar9 = piVar9 + 0x11;
        iVar8 = iVar8 + 1;
      } while (iVar8 < iVar6);
    }
    FUN_1000e920(-1,(undefined4 *)0x0,0,'\x01',1);
  }
  return;
}

/* 1000fc50  AttachHighlightLines  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl AttachHighlightLines(short *param_1,int param_2)

{
  short sVar1;
  ushort uVar2;
  float fVar3;
  bool bVar4;
  bool bVar5;
  float fVar6;
  void *pvVar7;
  uint uVar8;
  int iVar9;
  short *psVar10;
  int *piVar11;
  float *pfVar12;
  int iVar13;
  float *pfVar14;
  undefined2 *puVar15;
  longlong lVar16;
  int local_38;
  uint local_34;
  uint local_30;
  uint local_2c;
  uint local_28;
  undefined2 *local_24;
  short *local_20;
  short *local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  float local_4;
  
  fVar6 = (float)*(int *)(**(int **)(ViewerCallbacks + 0x830) + 0x14);
  if (param_2 == 0) {
    AbsoluteEyePosition((undefined4 *)&DAT_1001bcc8,(undefined4 *)&DAT_1001bccc,
                        (undefined4 *)&DAT_1001bcd0);
  }
  if (param_1 != (short *)0x0) {
    iVar9 = DAT_1001bcdc;
    do {
      if (*param_1 != 0) {
        return;
      }
      iVar13 = 0;
      local_38 = 0;
      if (0 < iVar9) {
        piVar11 = (int *)(DAT_1001bcd8 + 0x18);
        do {
          if (((param_1[2] == (short)piVar11[2]) && (*piVar11 != 0)) && (piVar11[1] % 3 != 0)) {
            local_38 = iVar13;
            goto LAB_1000fcec;
          }
          iVar13 = iVar13 + 1;
          piVar11 = piVar11 + 9;
        } while (iVar13 < iVar9);
        local_38 = iVar13;
      }
LAB_1000fcec:
      local_1c = param_1;
      if (local_38 == iVar9) {
LAB_1001028b:
        if (*(short **)(param_1 + 9) != (short *)0x0) {
          AttachHighlightLines(*(short **)(param_1 + 9),(int)param_1);
          goto LAB_1001029c;
        }
      }
      else {
        pvVar7 = GetObjectRecord(param_1[2],0);
        if (pvVar7 == (void *)0x0) {
          iVar9 = DAT_1001bcdc;
          goto LAB_1001028b;
        }
        psVar10 = (short *)**(undefined4 **)(ViewerCallbacks + 0x2dc);
        if ((**(int **)(ViewerCallbacks + 0x2e0) + **(int **)(ViewerCallbacks + 0x2d4)) -
            (int)psVar10 < 5000) {
          return;
        }
        *psVar10 = 0;
        psVar10[1] = 0x18;
        psVar10[2] = 0;
        psVar10[3] = 0;
        psVar10[4] = 0;
        psVar10[0xb] = param_1[0xb];
        *(undefined4 *)(psVar10 + 5) = *(undefined4 *)(param_1 + 5);
        *(undefined4 *)(psVar10 + 7) = *(undefined4 *)(param_1 + 7);
        *(short **)(psVar10 + 9) = param_1;
        if (*(int *)(param_1 + 7) == 0) {
          if (param_2 != 0) {
            *(short **)(param_2 + 0x12) = psVar10;
          }
        }
        else {
          *(short **)(*(int *)(param_1 + 7) + 10) = psVar10;
        }
        if (*(int *)(param_1 + 5) != 0) {
          *(short **)(*(int *)(param_1 + 5) + 0xe) = psVar10;
        }
        param_1[7] = 0;
        param_1[8] = 0;
        param_1[5] = 0;
        param_1[6] = 0;
        puVar15 = (undefined2 *)((int)psVar10 + (uint)(ushort)psVar10[1]);
        *puVar15 = 8;
        puVar15[1] = 6;
        puVar15[2] = 0;
        local_24 = puVar15 + 3;
        local_20 = psVar10;
        if (local_38 != DAT_1001bcdc) {
          pfVar14 = (float *)(puVar15 + 8);
          iVar13 = local_38 * 0x24;
          iVar9 = DAT_1001bcd8;
          do {
            if ((param_1[2] == *(short *)(iVar9 + 0x20 + iVar13)) &&
               (*(int *)(iVar9 + 0x18 + iVar13) != 0)) {
              if (*(int *)(iVar9 + 0x1c + iVar13) % 3 != 0) {
                *(undefined1 *)(pfVar14 + -2) = 0;
                *(undefined1 *)((int)pfVar14 + -7) = 0xf;
                *(undefined2 *)((int)pfVar14 + -6) = 2;
                *local_24 = 0;
                pfVar12 = (float *)(DAT_1001bcd8 + iVar13);
                local_18 = *pfVar12 + DAT_1003c9b0;
                local_14 = pfVar12[1] + DAT_1003c9b4;
                uVar8 = 0xffffffff;
                local_10 = pfVar12[2] + DAT_1003c9b8;
                local_c = pfVar12[3] + DAT_1003c9b0;
                local_8 = pfVar12[4] + DAT_1003c9b4;
                local_4 = pfVar12[5] + DAT_1003c9b8;
                fVar3 = pfVar12[6];
                if (fVar3 == 1.4013e-45) {
                  bVar5 = (float)_DAT_1001bccc < local_14;
                  if (local_10 <= (float)_DAT_1001bcd0) {
                    if (bVar5) {
                      uVar8 = 2;
                      goto LAB_1000ff1a;
                    }
LAB_1000ff15:
                    uVar8 = 1;
                  }
                  else {
LAB_1000fef6:
                    if (bVar5) {
                      uVar8 = 4;
                    }
                    else {
                      uVar8 = 8;
                    }
                  }
                }
                else if (fVar3 == 2.8026e-45) {
                  bVar4 = (float)_DAT_1001bcd0 < local_10;
LAB_1000feba:
                  bVar5 = (float)_DAT_1001bcc8 < local_18;
                  if (bVar4) goto LAB_1000fef6;
                  if (!bVar5) goto LAB_1000ff15;
                  uVar8 = 2;
                }
                else if (fVar3 == 4.2039e-45) {
                  bVar4 = (float)_DAT_1001bccc < local_14;
                  goto LAB_1000feba;
                }
LAB_1000ff1a:
                if (*(ushort *)((int)pfVar12 + 0x22) == uVar8) {
                  *(undefined1 *)(pfVar14 + -2) = 0x20;
                }
                TransformPointInPlace(&local_18,DAT_1003c9bc);
                TransformPointInPlace(&local_c,DAT_1003c9bc);
                iVar9 = ViewerCallbacks;
                if ((fVar6 <= local_10) || (fVar6 <= local_4)) {
                  if (local_4 < fVar6) {
                    local_1c = (short *)(local_4 - local_10);
                    local_c = ((local_c - local_18) * (fVar6 - local_10)) / (float)local_1c +
                              local_18;
                    local_8 = ((local_8 - local_14) * (fVar6 - local_10)) / (float)local_1c +
                              local_14;
                    local_4 = fVar6;
                  }
                  if (local_10 < fVar6) {
                    local_1c = (short *)(local_10 - local_4);
                    local_18 = ((local_18 - local_c) * (fVar6 - local_4)) / (float)local_1c +
                               local_c;
                    local_14 = ((local_14 - local_8) * (fVar6 - local_4)) / (float)local_1c +
                               local_8;
                    local_10 = fVar6;
                  }
                  if (local_10 <= 0.0) {
                    local_34 = (uint)*(ushort *)(*(int *)(ViewerCallbacks + 0x194) + 4);
                  }
                  else {
                    lVar16 = ftol((((float10)local_18 * (float10)_DAT_1003ba10) / (float10)local_10
                                  + (float10)_DAT_1003ba28) - (float10)-0.1);
                    local_34 = (uint)(short)lVar16;
                  }
                  if (local_10 <= 0.0) {
                    local_30 = (uint)*(ushort *)(*(int *)(iVar9 + 0x194) + 6);
                  }
                  else {
                    lVar16 = ftol(((float10)_DAT_1003ba30 - (float10)-0.1) -
                                  ((float10)local_14 * (float10)_DAT_1003ba14) / (float10)local_10);
                    local_30 = (uint)(short)lVar16;
                  }
                  if (local_4 <= 0.0) {
                    local_2c = (uint)*(ushort *)(*(int *)(iVar9 + 0x194) + 4);
                  }
                  else {
                    lVar16 = ftol((((float10)local_c * (float10)_DAT_1003ba10) / (float10)local_4 +
                                  (float10)_DAT_1003ba28) - (float10)-0.1);
                    local_2c = (uint)(short)lVar16;
                  }
                  if (local_4 <= 0.0) {
                    local_28 = (uint)*(ushort *)(*(int *)(iVar9 + 0x194) + 6);
                  }
                  else {
                    lVar16 = ftol(((float10)_DAT_1003ba30 - (float10)-0.1) -
                                  ((float10)local_8 * (float10)_DAT_1003ba14) / (float10)local_4);
                    local_28 = (uint)(short)lVar16;
                  }
                  iVar9 = ClipHighlightLine(&local_34,&local_30,&local_2c,&local_28);
                  if (iVar9 != 0) {
                    *(undefined2 *)(pfVar14 + -1) = (undefined2)local_34;
                    *(undefined2 *)((int)pfVar14 + -2) = (undefined2)local_30;
                    sVar1 = *(short *)(*(int *)(ViewerCallbacks + 0x194) + 0x34);
                    pfVar14[3] = 2.3509886e-38;
                    *pfVar14 = (local_10 * 16000.0) / (float)(int)sVar1;
                    *(undefined2 *)(pfVar14 + 4) = (undefined2)local_2c;
                    *(undefined2 *)((int)pfVar14 + 0x12) = (undefined2)local_28;
                    local_1c = (short *)(int)*(short *)(*(int *)(ViewerCallbacks + 0x194) + 0x34);
                    pfVar14[8] = 2.3509886e-38;
                    local_24 = local_24 + 0x17;
                    pfVar14[5] = (local_4 * 16000.0) / (float)(int)local_1c;
                    puVar15[1] = puVar15[1] + 0x2e;
                    puVar15[2] = puVar15[2] + 1;
                    pfVar14 = (float *)((int)pfVar14 + 0x2e);
                  }
                }
                iVar9 = DAT_1001bcd8;
              }
              psVar10 = local_20;
            }
            iVar13 = iVar13 + 0x24;
            local_38 = local_38 + 1;
          } while (local_38 != DAT_1001bcdc);
        }
        uVar2 = puVar15[1];
        *(undefined2 *)((int)puVar15 + (uint)uVar2) = 0xffff;
        **(undefined4 **)(ViewerCallbacks + 0x2dc) = (undefined2 *)((int)puVar15 + (uint)uVar2) + 1;
        local_1c = psVar10;
LAB_1001029c:
        iVar9 = DAT_1001bcdc;
      }
      param_1 = *(short **)(local_1c + 5);
    } while (param_1 != (short *)0x0);
  }
  return;
}

/* 100102d0  ClipHighlightLine  (inferred) */
undefined4 __cdecl ClipHighlightLine(uint *param_1,uint *param_2,uint *param_3,uint *param_4)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  
  uVar8 = (uint)*(ushort *)(DAT_1001bcd4 + 0xe);
  uVar7 = (uint)*(ushort *)(DAT_1001bcd4 + 8);
  uVar6 = (uint)*(ushort *)(DAT_1001bcd4 + 10);
  uVar1 = (uint)*(ushort *)(DAT_1001bcd4 + 0xc);
  uVar4 = *param_1;
  uVar2 = *param_2;
  uVar3 = *param_4;
  uVar5 = *param_3;
  if ((int)uVar4 < (int)uVar7) {
    if ((int)uVar5 < (int)uVar7) {
      return 0;
    }
    if ((int)uVar4 < (int)uVar7) {
      uVar2 = (int)((uVar2 - uVar3) * (uVar5 - uVar7)) / (int)(uVar5 - uVar4) + uVar3;
      uVar4 = uVar7;
    }
  }
  if ((int)uVar5 < (int)uVar7) {
    uVar3 = (int)((uVar4 - uVar7) * (uVar3 - uVar2)) / (int)(uVar4 - uVar5) + uVar2;
    uVar5 = uVar7;
  }
  if ((int)uVar6 < (int)uVar4) {
    if ((int)uVar6 < (int)uVar5) {
      return 0;
    }
    if ((int)uVar6 < (int)uVar4) {
      uVar2 = (int)((uVar5 - uVar6) * (uVar2 - uVar3)) / (int)(uVar5 - uVar4) + uVar3;
      uVar4 = uVar6;
    }
  }
  if ((int)uVar6 < (int)uVar5) {
    uVar3 = (int)((uVar4 - uVar6) * (uVar3 - uVar2)) / (int)(uVar4 - uVar5) + uVar2;
    uVar5 = uVar6;
  }
  if ((int)uVar2 < (int)uVar1) {
    if ((int)uVar3 < (int)uVar1) {
      return 0;
    }
    if ((int)uVar2 < (int)uVar1) {
      uVar4 = (int)((uVar3 - uVar1) * (uVar4 - uVar5)) / (int)(uVar3 - uVar2) + uVar5;
      uVar2 = uVar1;
    }
  }
  if ((int)uVar3 < (int)uVar1) {
    uVar5 = (int)((uVar2 - uVar1) * (uVar5 - uVar4)) / (int)(uVar2 - uVar3) + uVar4;
    uVar3 = uVar1;
  }
  if ((int)uVar8 < (int)uVar2) {
    if ((int)uVar8 < (int)uVar3) {
      return 0;
    }
    if ((int)uVar8 < (int)uVar2) {
      uVar4 = (int)((uVar3 - uVar8) * (uVar4 - uVar5)) / (int)(uVar3 - uVar2) + uVar5;
      uVar2 = uVar8;
    }
  }
  if ((int)uVar8 < (int)uVar3) {
    uVar5 = (int)((uVar2 - uVar8) * (uVar5 - uVar4)) / (int)(uVar2 - uVar3) + uVar4;
    uVar3 = uVar8;
  }
  *param_1 = uVar4;
  *param_2 = uVar2;
  *param_3 = uVar5;
  *param_4 = uVar3;
  return 1;
}

/* 100104a0  DrawSelection  (inferred) */
void DrawSelection(void)

{
  void *pvVar1;
  
  if (0 < DAT_1001bce4) {
    pvVar1 = GetObjectRecord(DAT_1001bce4,0);
    if (pvVar1 != (void *)0x0) {
      DAT_1003c9b0 = (float)*(int *)((int)pvVar1 + 0x26);
      DAT_1003c9b4 = (float)*(int *)((int)pvVar1 + 0x2a);
      DAT_1003c9b8 = (float)*(int *)((int)pvVar1 + 0x2e);
      DAT_1001bcd4 = *(undefined4 *)(ViewerCallbacks + 0x194);
      DAT_1003c9cc = 0;
      BuildViewMatrix();
      DAT_1003c9bc = FUN_1000e490();
      if (((DAT_1001bce8 & 1) != 0) &&
         ((short *)**(undefined4 **)(ViewerCallbacks + 0x2d4) != (short *)0x0)) {
        AttachHighlightLines((short *)**(undefined4 **)(ViewerCallbacks + 0x2d4),0);
      }
    }
  }
  return;
}

/* 10010530  SplitOutlineSpans  (inferred) */
void __cdecl
SplitOutlineSpans(float param_1,float param_2,float param_3,float param_4,float param_5,
                 float param_6,uint param_7,undefined4 param_8,undefined4 param_9)

{
  bool bVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  float *pfVar5;
  float *pfVar6;
  float *pfVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  uint uVar11;
  undefined4 uVar12;
  undefined4 uVar13;
  int local_b0;
  int local_a8;
  int local_a4;
  float local_9c [4];
  float local_8c;
  float local_88;
  uint local_80;
  undefined2 uStack_7c;
  undefined2 local_7a;
  undefined2 uStack_78;
  float local_74 [4];
  float local_64;
  float local_60;
  uint local_58;
  undefined2 uStack_54;
  undefined2 local_52;
  undefined2 uStack_50;
  float local_4c [4];
  float local_3c;
  float local_38;
  uint local_30;
  undefined2 uStack_2c;
  undefined2 local_2a;
  undefined2 uStack_28;
  float local_24 [4];
  float local_14;
  float local_10;
  float local_c;
  uint local_8;
  undefined2 local_4;
  undefined2 local_2;
  
  fVar10 = param_6;
  fVar9 = param_5;
  fVar8 = param_4;
  local_a4 = -1;
  if (DAT_1001bce0 <= DAT_1001bcdc) {
    DAT_1001bce0 = DAT_1001bce0 + 500;
    DAT_1001bcd8 = (int)realloc((void *)DAT_1001bcd8,DAT_1001bce0 * 0x24);
  }
  iVar4 = DAT_1001bcdc;
  if ((param_1 == param_4) && (param_2 == param_5)) {
    if (param_6 < param_3) {
      param_4 = param_1;
      param_5 = param_2;
      param_6 = param_3;
      param_1 = fVar8;
      param_2 = fVar9;
      param_3 = fVar10;
    }
    local_c = 4.2039e-45;
  }
  else if ((param_2 == param_5) && (param_3 == param_6)) {
    if (param_4 < param_1) {
      param_4 = param_1;
      param_5 = param_2;
      param_6 = param_3;
      param_1 = fVar8;
      param_2 = fVar9;
      param_3 = fVar10;
    }
    local_c = 1.4013e-45;
  }
  else if ((param_3 == param_6) && (param_1 == param_4)) {
    if (param_5 < param_2) {
      param_4 = param_1;
      param_5 = param_2;
      param_6 = param_3;
      param_1 = fVar8;
      param_2 = fVar9;
      param_3 = fVar10;
    }
    local_c = 2.8026e-45;
  }
  local_24[1] = param_2;
  local_14 = param_5;
  local_24[0] = param_1;
  local_24[2] = param_3;
  local_2 = (undefined2)param_9;
  local_24[3] = param_4;
  local_10 = param_6;
  bVar2 = false;
  local_8 = param_7;
  local_4 = (undefined2)param_8;
  bVar1 = false;
  local_a8 = 0;
  iVar3 = -1;
  if (0 < DAT_1001bcdc) {
    local_b0 = 0;
    do {
      pfVar5 = (float *)(DAT_1001bcd8 + local_b0);
      if (pfVar5[6] == local_c) {
        if (local_c == 1.4013e-45) {
          if ((((param_2 == pfVar5[1]) && (param_3 == pfVar5[2])) && (param_1 < pfVar5[3])) &&
             (*pfVar5 < param_4)) {
            fVar8 = pfVar5[7];
            pfVar6 = pfVar5;
            pfVar7 = local_4c;
            for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
              *pfVar7 = *pfVar6;
              pfVar6 = pfVar6 + 1;
              pfVar7 = pfVar7 + 1;
            }
            pfVar5[7] = (float)((uint)fVar8 | param_7);
            if (*(float *)(DAT_1001bcd8 + local_b0) < param_1) {
              *(float *)(DAT_1001bcd8 + local_b0) = param_1;
            }
            if (param_4 < *(float *)(DAT_1001bcd8 + 0xc + local_b0)) {
              *(float *)(DAT_1001bcd8 + 0xc + local_b0) = param_4;
            }
            if (param_1 < local_4c[0]) {
              SplitOutlineSpans(param_1,param_2,param_3,local_4c[0],local_4c[1],local_4c[2],param_7,
                                param_8,param_9);
            }
            fVar8 = local_4c[3];
            if (local_4c[3] < param_4) {
              SplitOutlineSpans(local_4c[3],local_3c,local_38,param_4,param_5,param_6,param_7,
                                param_8,param_9);
            }
            uVar11 = local_30;
            uVar13 = CONCAT22(uStack_28,local_2a);
            uVar12 = CONCAT22(local_2a,uStack_2c);
            if (local_4c[0] < param_1) {
              SplitOutlineSpans(local_4c[0],local_4c[1],local_4c[2],param_1,param_2,param_3,local_30
                                ,uVar12,uVar13);
            }
            if (param_4 < local_4c[3]) {
              fVar9 = local_3c;
              fVar10 = local_38;
              goto LAB_10010f0f;
            }
            goto LAB_10010f17;
          }
        }
        else if (local_c == 2.8026e-45) {
          if (((param_1 == *pfVar5) && (param_3 == pfVar5[2])) &&
             ((param_2 < pfVar5[4] && (pfVar5[1] < param_5)))) {
            fVar8 = pfVar5[7];
            pfVar6 = pfVar5;
            pfVar7 = local_74;
            for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
              *pfVar7 = *pfVar6;
              pfVar6 = pfVar6 + 1;
              pfVar7 = pfVar7 + 1;
            }
            pfVar5[7] = (float)((uint)fVar8 | param_7);
            if (*(float *)(DAT_1001bcd8 + 4 + local_b0) < param_2) {
              *(float *)(DAT_1001bcd8 + 4 + local_b0) = param_2;
            }
            if (param_5 < *(float *)(DAT_1001bcd8 + 0x10 + local_b0)) {
              *(float *)(DAT_1001bcd8 + 0x10 + local_b0) = param_5;
            }
            if (param_2 < local_74[1]) {
              SplitOutlineSpans(param_1,param_2,param_3,local_74[0],local_74[1],local_74[2],param_7,
                                param_8,param_9);
            }
            fVar8 = local_74[3];
            if (local_64 < param_5) {
              SplitOutlineSpans(local_74[3],local_64,local_60,param_4,param_5,param_6,param_7,
                                param_8,param_9);
            }
            uVar11 = local_58;
            uVar13 = CONCAT22(uStack_50,local_52);
            uVar12 = CONCAT22(local_52,uStack_54);
            if (local_74[1] < param_2) {
              SplitOutlineSpans(local_74[0],local_74[1],local_74[2],param_1,param_2,param_3,local_58
                                ,uVar12,uVar13);
            }
            if (param_5 < local_64) {
              fVar9 = local_64;
              fVar10 = local_60;
              goto LAB_10010f0f;
            }
            goto LAB_10010f17;
          }
        }
        else if (((local_c == 4.2039e-45) && (param_1 == *pfVar5)) &&
                ((param_2 == pfVar5[1] && ((param_3 < pfVar5[5] && (pfVar5[2] < param_6)))))) {
          fVar8 = pfVar5[7];
          pfVar6 = pfVar5;
          pfVar7 = local_9c;
          for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
            *pfVar7 = *pfVar6;
            pfVar6 = pfVar6 + 1;
            pfVar7 = pfVar7 + 1;
          }
          pfVar5[7] = (float)((uint)fVar8 | param_7);
          if (*(float *)(DAT_1001bcd8 + 8 + local_b0) < param_3) {
            *(float *)(DAT_1001bcd8 + 8 + local_b0) = param_3;
          }
          if (param_6 < *(float *)(DAT_1001bcd8 + 0x14 + local_b0)) {
            *(float *)(DAT_1001bcd8 + 0x14 + local_b0) = param_6;
          }
          if (param_3 < local_9c[2]) {
            SplitOutlineSpans(param_1,param_2,param_3,local_9c[0],local_9c[1],local_9c[2],param_7,
                              param_8,param_9);
          }
          fVar8 = local_9c[3];
          if (local_88 < param_6) {
            SplitOutlineSpans(local_9c[3],local_8c,local_88,param_4,param_5,param_6,param_7,param_8,
                              param_9);
          }
          uVar11 = local_80;
          uVar13 = CONCAT22(uStack_78,local_7a);
          uVar12 = CONCAT22(local_7a,uStack_7c);
          if (local_9c[2] < param_3) {
            SplitOutlineSpans(local_9c[0],local_9c[1],local_9c[2],param_1,param_2,param_3,local_80,
                              uVar12,uVar13);
          }
          if (param_6 < local_88) {
            fVar9 = local_8c;
            fVar10 = local_88;
LAB_10010f0f:
            SplitOutlineSpans(param_4,param_5,param_6,fVar8,fVar9,fVar10,uVar11,uVar12,uVar13);
          }
LAB_10010f17:
          bVar1 = true;
        }
        bVar2 = bVar1;
        if ((!bVar1) &&
           (((((iVar3 = *(int *)(DAT_1001bcd8 + 0x1c + local_b0), iVar3 == 0 || (iVar3 == 3)) ||
              (iVar3 == 6)) || ((iVar3 == 9 || (iVar3 == 0xc)))) || (iVar3 == 0xf)))) {
          local_a4 = local_a8;
        }
      }
      local_a8 = local_a8 + 1;
      local_b0 = local_b0 + 0x24;
    } while (local_a8 < iVar4);
    iVar3 = local_a4;
  }
  if (!bVar2) {
    if (-1 < iVar3) {
      pfVar5 = local_24;
      pfVar6 = (float *)(DAT_1001bcd8 + iVar3 * 0x24);
      for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
        *pfVar6 = *pfVar5;
        pfVar5 = pfVar5 + 1;
        pfVar6 = pfVar6 + 1;
      }
      return;
    }
    pfVar5 = local_24;
    pfVar6 = (float *)(DAT_1001bcd8 + DAT_1001bcdc * 0x24);
    for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
      *pfVar6 = *pfVar5;
      pfVar5 = pfVar5 + 1;
      pfVar6 = pfVar6 + 1;
    }
    DAT_1001bcdc = DAT_1001bcdc + 1;
  }
  return;
}

/* 10010fe0  OutlineBody  (inferred) */
void __cdecl OutlineBody(int param_1)

{
  int iVar1;
  uint uVar2;
  ushort uVar3;
  int iVar4;
  undefined4 unaff_ESI;
  undefined4 uVar5;
  float *pfVar6;
  int local_6c;
  int local_68;
  int local_64;
  float local_60;
  float local_5c;
  float local_58;
  float local_54;
  float local_50;
  float local_4c;
  float local_48;
  float local_44;
  float local_40;
  float local_3c;
  float local_38;
  float local_34;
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
  
  iVar1 = param_1;
  uVar5 = CONCAT22((short)((uint)unaff_ESI >> 0x10),*(undefined2 *)(param_1 + 6));
  uVar2 = *(uint *)(param_1 + 0x3a) & 7;
  if ((uVar2 == 2) || (uVar2 == 6)) {
    uVar3 = 0;
    pfVar6 = &local_5c;
    do {
      local_64 = 0;
      local_68 = 0;
      local_6c = 0;
      if ((uVar3 & 1) != 0) {
        local_6c = *(int *)(iVar1 + 0x1a);
      }
      if ((uVar3 & 2) != 0) {
        local_64 = *(int *)(iVar1 + 0x22);
      }
      if ((uVar3 & 4) != 0) {
        local_68 = *(int *)(iVar1 + 0x1e);
      }
      AbsolutePosition(&local_6c,&local_68,&local_64,(uint)*(ushort *)(iVar1 + 6),0,&param_1,
                       &param_1,&param_1);
      uVar3 = uVar3 + 1;
      pfVar6[-1] = (float)local_6c - DAT_1003c9b0;
      *pfVar6 = (float)local_68 - DAT_1003c9b4;
      pfVar6[1] = (float)local_64 - DAT_1003c9b8;
      pfVar6 = pfVar6 + 3;
    } while ((short)uVar3 < 8);
    if (0 < *(int *)(iVar1 + 0x1e)) {
      SplitOutlineSpans(local_60,local_5c,local_58,local_54,local_50,local_4c,1,uVar5,1);
      SplitOutlineSpans(local_54,local_50,local_4c,local_24,local_20,local_1c,2,uVar5,2);
      SplitOutlineSpans(local_30,local_2c,local_28,local_60,local_5c,local_58,1,uVar5,1);
      SplitOutlineSpans(local_48,local_44,local_40,local_3c,local_38,local_34,8,uVar5,8);
      SplitOutlineSpans(local_3c,local_38,local_34,local_c,local_8,local_4,4,uVar5,4);
      SplitOutlineSpans(local_18,local_14,local_10,local_48,local_44,local_40,8,uVar5,8);
      SplitOutlineSpans(local_60,local_5c,local_58,local_48,local_44,local_40,1,uVar5,1);
      SplitOutlineSpans(local_54,local_50,local_4c,local_3c,local_38,local_34,2,uVar5,2);
    }
    SplitOutlineSpans(local_24,local_20,local_1c,local_30,local_2c,local_28,2,uVar5,2);
    SplitOutlineSpans(local_c,local_8,local_4,local_18,local_14,local_10,4,uVar5,4);
    SplitOutlineSpans(local_30,local_2c,local_28,local_18,local_14,local_10,8,uVar5,8);
    SplitOutlineSpans(local_24,local_20,local_1c,local_c,local_8,local_4,4,uVar5,4);
  }
  else {
    iVar1 = *(int *)(param_1 + 8);
    iVar4 = param_1;
    while (iVar1 != 0) {
      iVar4 = iVar4 + iVar1;
      OutlineBody(iVar4);
      iVar1 = *(int *)(iVar4 + 0xc);
    }
  }
  return;
}

/* 100113e0  HiLite  (registered) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void HiLite(void)

{
  int iVar1;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(0);
  _DAT_1001bce8 = (undefined2)iVar1;
  iVar1 = PopScl(1);
  FUN_10011420((short)iVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10011420  FUN_10011420  (call target) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10011420(short param_1)

{
  short objectId;
  int iVar1;
  void *pvVar2;
  short sVar3;
  
  if (param_1 == DAT_1001bce4) {
    return;
  }
  DAT_1003ba34 = param_1;
  DAT_1001bce4 = param_1;
  DAT_1001bcdc = 0;
  DAT_1003b998 = 0;
  if (param_1 == -1) {
    sVar3 = 0;
    if (0 < SelectionCount) {
      iVar1 = 0;
      do {
        objectId = *(short *)(SelectionList + iVar1 * 4);
        pvVar2 = GetObjectRecord(objectId,0);
        if (pvVar2 != (void *)0x0) {
          if (sVar3 == 0) {
            _DAT_1003ba40 = (float)*(int *)((int)pvVar2 + 0x26);
            _DAT_1003ba44 = (float)*(int *)((int)pvVar2 + 0x2a);
            _DAT_1003ba48 = (float)*(int *)((int)pvVar2 + 0x2e);
            _DAT_1003c9c0 = (float)*(int *)((int)pvVar2 + 0x1a);
            _DAT_1003c9c4 = (float)*(int *)((int)pvVar2 + 0x1e);
            _DAT_1003c9c8 = (float)*(int *)((int)pvVar2 + 0x22);
            DAT_1001bce4 = objectId;
            DAT_1003ba34 = objectId;
            DAT_1003c9b0 = _DAT_1003ba40;
            DAT_1003c9b4 = _DAT_1003ba44;
            DAT_1003c9b8 = _DAT_1003ba48;
          }
          OutlineBody((int)pvVar2);
          CollectShadowFootprints((int)pvVar2);
        }
        sVar3 = sVar3 + 1;
        iVar1 = (int)sVar3;
      } while (iVar1 < SelectionCount);
      MergeShadowFootprints(0);
      return;
    }
  }
  else {
    if (param_1 < 1) {
      DAT_1001bcdc = 0;
      DAT_1003b998 = 0;
      return;
    }
    pvVar2 = GetObjectRecord(param_1,0);
    if (pvVar2 == (void *)0x0) {
      return;
    }
    _DAT_1003ba40 = (float)*(int *)((int)pvVar2 + 0x26);
    _DAT_1003ba44 = (float)*(int *)((int)pvVar2 + 0x2a);
    _DAT_1003ba48 = (float)*(int *)((int)pvVar2 + 0x2e);
    _DAT_1003c9c0 = (float)*(int *)((int)pvVar2 + 0x1a);
    _DAT_1003c9c4 = (float)*(int *)((int)pvVar2 + 0x1e);
    _DAT_1003c9c8 = (float)*(int *)((int)pvVar2 + 0x22);
    DAT_1003ba34 = param_1;
    DAT_1001bce4 = param_1;
    DAT_1003c9b0 = _DAT_1003ba40;
    DAT_1003c9b4 = _DAT_1003ba44;
    DAT_1003c9b8 = _DAT_1003ba48;
    OutlineBody((int)pvVar2);
    CollectShadowFootprints((int)pvVar2);
  }
  MergeShadowFootprints(0);
  return;
}

/* 100115d0  RColl  (registered) */
void RColl(void)

{
  int iVar1;
  int iVar2;
  byte *right;
  byte *left;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(1);
  iVar2 = PopScl(1);
  right = GetObjectRecord((short)iVar1,0);
  left = GetObjectRecord((short)iVar2,0);
  iVar1 = BodiesIntersect(left,right);
  PushScl(0,(uint)(iVar1 != 0));
  DAT_1001bbf0 = 0;
  return;
}

/* 10011640  BodiesIntersect  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __cdecl BodiesIntersect(byte *left,byte *right)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  byte bVar6;
  byte bVar7;
  void *pvVar8;
  int iVar9;
  int *piVar10;
  byte *pbVar11;
  int *piVar12;
  undefined2 extraout_var;
  uint uVar13;
  undefined2 extraout_var_00;
  int iVar14;
  uint uVar15;
  ushort uVar16;
  short sVar17;
  undefined2 extraout_var_01;
  uint uVar18;
  undefined2 extraout_var_02;
  byte *pbVar19;
  undefined *puVar20;
  undefined *puVar21;
  int iVar22;
  int aiStackY_603c0 [60];
  int aiStackY_602d0 [98190];
  undefined4 uVar23;
  uint local_468;
  uint local_464;
  uint local_460;
  byte *local_45c;
  uint local_458;
  int local_454;
  int local_450;
  int *local_44c;
  int local_448;
  uint local_444;
  int local_440;
  undefined *local_43c;
  ushort local_436;
  int *local_434;
  int *local_430;
  int local_42c;
  int *local_428;
  int *local_424;
  int local_420;
  int local_41c;
  int local_418;
  int local_414;
  float *local_410;
  int local_40c;
  int *local_408;
  int local_404;
  int *local_400;
  int local_3fc;
  float *local_3f8;
  int local_3f4;
  int *local_3f0;
  int local_3ec;
  int *local_3e8;
  int local_3e4;
  int local_3e0;
  int local_3dc;
  void *local_3d8;
  undefined1 local_3d4 [20];
  int local_3c0 [60];
  int local_2d0 [60];
  float local_1e0 [60];
  float local_f0 [60];
  
  if ((*(uint *)(left + 0x3e) & 0x82000000) != 0) {
    return 0;
  }
  if ((*(uint *)(right + 0x3e) & 0x82000000) != 0) {
    return 0;
  }
  if (*(int *)(left + 0x1e) == 0) {
    local_444 = 0;
    local_458 = 0;
    local_43c = (undefined *)0x0;
    AbsolutePosition(&local_444,&local_458,&local_43c,
                     CONCAT22((short)((uint)&local_464 >> 0x10),*(undefined2 *)(left + 6)),0,
                     &local_464,&local_464,&local_464);
    if (local_458 != 0) {
      return 1;
    }
  }
  if (*(int *)(right + 0x1e) == 0) {
    local_444 = 0;
    local_458 = 0;
    local_43c = (undefined *)0x0;
    AbsolutePosition(&local_444,&local_458,&local_43c,
                     CONCAT22((short)((uint)&local_464 >> 0x10),*(undefined2 *)(right + 6)),0,
                     &local_464,&local_464,&local_464);
    if (local_458 != 0) {
      return 1;
    }
  }
  if ((((*(uint *)(left + 0x3a) & 1) == 0) && ((*(uint *)(right + 0x3a) & 1) == 0)) &&
     (*(short *)(right + 6) != 0)) {
    bVar6 = (byte)*(uint *)(right + 0x3a);
    if ((*(int *)(left + 0x1e) != 0) || ((*(int *)(right + 0x1e) != 0 && ((bVar6 & 7) == 2)))) {
      bVar7 = (byte)*(uint *)(left + 0x3a);
      if ((*(int *)(right + 0x1e) != 0) || ((bVar7 & 7) == 2)) {
        if ((*(int *)(left + 0x1e) == 0) && ((bVar6 & 7) == 2)) {
          return 0;
        }
        if ((*(int *)(right + 0x1e) == 0) && ((bVar7 & 7) == 2)) {
          return 0;
        }
        goto LAB_1001189f;
      }
    }
    local_418 = 0;
    local_41c = 0;
    local_420 = 0;
    local_3dc = 0;
    local_3e0 = 0;
    local_3e4 = 0;
    AbsolutePosition(&local_3e4,&local_3e0,&local_3dc,
                     CONCAT22((short)((uint)&local_464 >> 0x10),*(undefined2 *)(left + 6)),0,
                     &local_464,&local_464,&local_464);
    AbsolutePosition(&local_420,&local_41c,&local_418,
                     CONCAT22((short)((uint)&local_464 >> 0x10),*(undefined2 *)(right + 6)),0,
                     &local_464,&local_464,&local_464);
    if (((((local_41c < 1) && (local_3e0 < 1)) && (local_420 < *(int *)(left + 0x1a) + local_3e4))
        && ((local_3e4 < *(int *)(right + 0x1a) + local_420 &&
            (local_418 < *(int *)(left + 0x22) + local_3dc)))) &&
       (local_3dc < *(int *)(right + 0x22) + local_418)) {
      return 1;
    }
  }
LAB_1001189f:
  iVar22 = 3;
  if (((*(uint *)(left + 0x3a) & 0x600) == 0) ||
     (local_440 = 3, (*(uint *)(left + 0x3a) & 0x800) != 0)) {
    local_440 = 0;
  }
  if (((*(uint *)(right + 0x3a) & 0x600) == 0) || ((*(uint *)(right + 0x3a) & 0x800) != 0)) {
    local_454 = 0;
    iVar22 = 0;
  }
  else {
    local_454 = 3;
  }
  pvVar8 = GetObjectRecord(*(short *)(left + 6),0x14);
  local_3d8 = pvVar8;
  local_43c = GetObjectRecord(*(short *)(right + 6),0x14);
  if (*(short *)(right + 6) == 0) {
    local_43c = &DAT_1001b9e0;
    if (PlayMode == 1) {
      DAT_1001b9e4 = 1;
    }
    else {
      _DAT_1001ba16 = DAT_1001b978 - DAT_1001ba22;
      _DAT_1001ba4e = DAT_1001b980 - DAT_1001ba5a;
      DAT_1001ba76 = DAT_1001ba76 + (DAT_1001ba82 - DAT_1001b97c);
      DAT_1001ba82 = DAT_1001b97c;
      DAT_1001b9e4 = 5;
      DAT_1001baae = DAT_1001baae + (DAT_1001baba - DAT_1001b984);
      DAT_1001baba = DAT_1001b984;
    }
  }
  uVar16 = 1;
  local_424 = (int *)0x0;
  local_428 = (int *)0x0;
  local_444 = 1;
  local_458 = 1;
  if (pvVar8 == (void *)0x0) {
    local_468 = (uint)*(ushort *)(left + 6);
    iVar9 = *(int *)(CadRecords + (short)*(ushort *)(left + 6) * 4);
    if ((iVar9 != 0) && (0 < *(int *)(iVar9 + 0x7c))) {
      uVar16 = *(ushort *)(iVar9 + 0x7c);
      local_458 = (uint)uVar16;
      local_428 = (int *)(*(int *)(iVar9 + 0x80) + 4);
    }
  }
  else {
    uVar16 = *(ushort *)((int)pvVar8 + 4);
    local_458 = (uint)uVar16;
  }
  if (local_43c == (undefined *)0x0) {
    local_468 = (uint)*(ushort *)(right + 6);
    iVar9 = *(int *)(CadRecords + (short)*(ushort *)(right + 6) * 4);
    if ((iVar9 != 0) && (0 < *(int *)(iVar9 + 0x7c))) {
      local_424 = (int *)(*(int *)(iVar9 + 0x80) + 4);
      local_444 = (uint)*(ushort *)(iVar9 + 0x7c);
    }
  }
  else {
    local_444 = (uint)*(ushort *)(local_43c + 4);
  }
  local_42c = 0;
  if ((short)uVar16 < 1) {
    return 0;
  }
  do {
    puVar20 = &DAT_1001b988;
    local_460 = 3;
    local_464 = 0;
    iVar9 = FUN_100130c0((int)left,(short)local_42c,local_3c0,(short *)&local_450,&local_434,
                         (ushort *)&local_468,&local_436);
    pvVar8 = local_3d8;
    if (iVar9 == 0) {
      sVar17 = (short)local_42c;
      if (local_3d8 == (void *)0x0) {
        if (local_428 == (int *)0x0) {
          local_468 = 0;
          local_450 = 8;
          piVar12 = local_3c0 + 1;
          do {
            piVar12[-1] = local_440;
            *piVar12 = local_440;
            piVar12[1] = local_440;
            if ((local_468 & 1) != 0) {
              puVar20 = (undefined *)(*(int *)(left + 0x1a) + local_440 * -2);
              piVar12[-1] = (int)puVar20;
            }
            if ((local_468 & 4) != 0) {
              puVar20 = (undefined *)(*(int *)(left + 0x1e) + local_440 * -2);
              *piVar12 = (int)puVar20;
            }
            if ((local_468 & 2) != 0) {
              puVar20 = (undefined *)(*(int *)(left + 0x22) + local_440 * -2);
              piVar12[1] = (int)puVar20;
            }
            local_468 = local_468 + 1;
            piVar12 = piVar12 + 3;
          } while ((short)local_468 < 8);
          goto LAB_10011c6e;
        }
        sVar17 = 0;
        local_434 = local_428;
        if (0 < (short)local_42c) {
          do {
            local_434 = (int *)((int)local_434 + *local_434);
            sVar17 = sVar17 + 1;
          } while (sVar17 < (short)local_42c);
        }
        piVar12 = local_434;
        sVar17 = (short)local_434[1];
        iVar22 = CONCAT22((short)((uint)local_42c >> 0x10),sVar17);
        uVar15 = 0;
        local_468 = 0;
        local_450 = iVar22;
        if (0 < sVar17) {
          do {
            iVar9 = (int)(short)uVar15;
            uVar15 = uVar15 + 1;
            piVar1 = piVar12 + iVar9 * 3 + 4;
            local_3c0[iVar9 * 3] = *piVar1;
            local_3c0[iVar9 * 3 + 1] = piVar1[1];
            local_468 = uVar15;
            local_3c0[iVar9 * 3 + 2] = piVar1[2];
          } while ((short)uVar15 < sVar17);
        }
      }
      else {
        uVar15 = 0;
        local_450 = 8;
        local_468 = 0;
        do {
          iVar22 = local_440;
          iVar9 = (int)(short)uVar15;
          piVar12 = local_3c0 + iVar9 * 3;
          *piVar12 = local_440 + *(int *)((int)pvVar8 + sVar17 * 0x30 + 0x12);
          piVar1 = local_3c0 + iVar9 * 3 + 1;
          piVar10 = local_3c0 + iVar9 * 3 + 2;
          local_44c = piVar10;
          *piVar1 = iVar22 + *(int *)((int)pvVar8 + sVar17 * 0x30 + 0x16);
          puVar20 = (undefined *)(local_440 + *(int *)((int)pvVar8 + sVar17 * 0x30 + 0x1a));
          *piVar10 = (int)puVar20;
          if ((uVar15 & 1) != 0) {
            puVar20 = (undefined *)(*(int *)((int)pvVar8 + sVar17 * 0x30 + 6) + local_440 * -2);
            *piVar12 = (int)(puVar20 + *piVar12);
            piVar10 = local_44c;
          }
          if ((uVar15 & 4) != 0) {
            puVar20 = (undefined *)(*(int *)((int)pvVar8 + sVar17 * 0x30 + 10) + local_440 * -2);
            *piVar1 = (int)(puVar20 + *piVar1);
          }
          if ((uVar15 & 2) != 0) {
            *piVar10 = *piVar10 + *(int *)((int)pvVar8 + sVar17 * 0x30 + 0xe) + local_440 * -2;
          }
          uVar15 = uVar15 + 1;
          local_468 = uVar15;
        } while ((short)uVar15 < 8);
LAB_10011c6e:
        iVar22 = 8;
        piVar12 = local_434;
      }
      sVar17 = (short)iVar22;
      local_45c = left + 0x10;
      pbVar11 = left;
      if (*(int *)(left + 0x10) != 0) {
        do {
          pbVar19 = local_45c;
          pvVar8 = GetObjectRecord(*(short *)(pbVar11 + 6),3);
          if (pvVar8 == (void *)0x0) {
LAB_10012647:
            iVar22 = local_450;
          }
          else {
            uVar18 = CONCAT22(extraout_var_01,*(undefined2 *)((int)pvVar8 + 8));
            puVar20 = (undefined *)
                      CONCAT22((short)((uint)puVar20 >> 0x10),*(undefined2 *)((int)pvVar8 + 6));
            uVar13 = CONCAT22(extraout_var,*(undefined2 *)((int)pvVar8 + 4));
            uVar15 = uVar18 | (uint)puVar20 | uVar13;
            if ((short)uVar15 == 0) goto LAB_10012647;
            local_464 = local_464 | 1;
            if ((uVar15 & 0x3fff) != 0) {
              local_460 = local_460 & 0xfffffffe;
            }
            ComposeLocalToWorld(uVar13,puVar20,uVar18,local_3d4);
            local_468 = 0;
            iVar22 = local_450;
            if (0 < (short)local_450) {
              do {
                iVar22 = (int)(short)local_468;
                uVar23 = 0xffffffff;
                local_3c0[iVar22 * 3] = local_3c0[iVar22 * 3] - *(int *)((int)pvVar8 + 0x12);
                local_3c0[iVar22 * 3 + 1] = local_3c0[iVar22 * 3 + 1] - *(int *)((int)pvVar8 + 0x16)
                ;
                local_3c0[iVar22 * 3 + 2] = local_3c0[iVar22 * 3 + 2] - *(int *)((int)pvVar8 + 0x1a)
                ;
                TransformVector(local_3c0 + iVar22 * 3,local_3d4,uVar23);
                iVar9 = (int)(short)local_468;
                local_3c0[iVar9 * 3] = local_3c0[iVar9 * 3] + *(int *)((int)pvVar8 + 0x12);
                puVar20 = (undefined *)(local_3c0[iVar9 * 3 + 1] + *(int *)((int)pvVar8 + 0x16));
                local_3c0[iVar9 * 3 + 1] = (int)puVar20;
                iVar22 = local_450;
                uVar15 = local_468 + 1;
                local_3c0[iVar9 * 3 + 2] = local_3c0[iVar9 * 3 + 2] + *(int *)((int)pvVar8 + 0x1a);
                local_468 = uVar15;
              } while ((short)uVar15 < (short)iVar22);
            }
            pbVar19 = local_45c;
          }
          uVar15 = 0;
          sVar17 = (short)iVar22;
          local_468 = 0;
          if (0 < sVar17) {
            do {
              iVar22 = (int)(short)uVar15;
              local_3c0[iVar22 * 3] = local_3c0[iVar22 * 3] + *(int *)(pbVar11 + 0x26);
              local_3c0[iVar22 * 3 + 1] = local_3c0[iVar22 * 3 + 1] + *(int *)(pbVar11 + 0x2a);
              puVar20 = (undefined *)(local_3c0[iVar22 * 3 + 2] + *(int *)(pbVar11 + 0x2e));
              uVar15 = uVar15 + 1;
              local_3c0[iVar22 * 3 + 2] = (int)puVar20;
              local_468 = uVar15;
            } while ((short)uVar15 < sVar17);
          }
          pbVar11 = *(byte **)pbVar19;
          local_45c = pbVar11 + 0x10;
        } while (*(int *)(pbVar11 + 0x10) != 0);
        piVar12 = local_434;
      }
      FUN_10013180((int)left,(short)local_42c,local_3c0,sVar17,piVar12,(ushort)local_460 & 1,
                   (ushort)local_464 & 1);
      iVar22 = local_454;
    }
    else {
      if ((short)local_468 == 0) {
        local_460 = 2;
      }
      if (local_436 != 0) {
        local_464 = 1;
      }
    }
    local_44c = (int *)0x0;
    if (0 < (short)local_444) {
      do {
        puVar21 = &DAT_1001b988;
        local_460 = local_460 | 2;
        local_464 = local_464 & 0xfffffffd;
        iVar9 = FUN_100130c0((int)right,(short)local_44c,local_2d0,(short *)&local_448,&local_430,
                             (ushort *)&local_468,&local_436);
        puVar20 = local_43c;
        if (iVar9 == 0) {
          sVar17 = (short)local_44c;
          if (local_43c == (undefined *)0x0) {
            if (local_424 == (int *)0x0) {
              local_448 = 8;
              local_468 = 0;
              piVar12 = local_2d0 + 1;
              do {
                piVar12[-1] = iVar22;
                *piVar12 = iVar22;
                piVar12[1] = iVar22;
                if ((local_468 & 1) != 0) {
                  puVar21 = (undefined *)(*(int *)(right + 0x1a) + iVar22 * -2);
                  piVar12[-1] = (int)puVar21;
                }
                if ((local_468 & 4) != 0) {
                  puVar21 = (undefined *)(*(int *)(right + 0x1e) + iVar22 * -2);
                  *piVar12 = (int)puVar21;
                }
                if ((local_468 & 2) != 0) {
                  puVar21 = (undefined *)(*(int *)(right + 0x22) + iVar22 * -2);
                  piVar12[1] = (int)puVar21;
                }
                local_468 = local_468 + 1;
                piVar12 = piVar12 + 3;
              } while ((short)local_468 < 8);
              goto LAB_10012088;
            }
            sVar17 = 0;
            local_430 = local_424;
            if (0 < (short)local_44c) {
              do {
                local_430 = (int *)((int)local_430 + *local_430);
                sVar17 = sVar17 + 1;
              } while (sVar17 < (short)local_44c);
            }
            piVar12 = local_430;
            sVar17 = (short)local_430[1];
            iVar22 = CONCAT22((short)((uint)local_44c >> 0x10),sVar17);
            uVar15 = 0;
            local_468 = 0;
            local_448 = iVar22;
            if (0 < sVar17) {
              do {
                iVar9 = (int)(short)uVar15;
                uVar15 = uVar15 + 1;
                piVar1 = piVar12 + iVar9 * 3 + 4;
                local_2d0[iVar9 * 3] = *piVar1;
                local_2d0[iVar9 * 3 + 1] = piVar1[1];
                local_468 = uVar15;
                local_2d0[iVar9 * 3 + 2] = piVar1[2];
              } while ((short)uVar15 < sVar17);
            }
          }
          else {
            uVar15 = 0;
            local_468 = 0;
            local_448 = 8;
            do {
              iVar22 = local_454;
              iVar9 = (int)(short)uVar15;
              piVar12 = local_2d0 + iVar9 * 3;
              *piVar12 = local_454 + *(int *)(puVar20 + sVar17 * 0x30 + 0x12);
              piVar1 = local_2d0 + iVar9 * 3 + 1;
              pbVar11 = (byte *)(local_2d0 + iVar9 * 3 + 2);
              local_45c = pbVar11;
              *piVar1 = iVar22 + *(int *)(puVar20 + sVar17 * 0x30 + 0x16);
              puVar21 = (undefined *)(local_454 + *(int *)(puVar20 + sVar17 * 0x30 + 0x1a));
              *(undefined **)pbVar11 = puVar21;
              if ((uVar15 & 1) != 0) {
                puVar21 = (undefined *)(*(int *)(puVar20 + sVar17 * 0x30 + 6) + local_454 * -2);
                *piVar12 = (int)(puVar21 + *piVar12);
                pbVar11 = local_45c;
              }
              if ((uVar15 & 4) != 0) {
                puVar21 = (undefined *)(*(int *)(puVar20 + sVar17 * 0x30 + 10) + local_454 * -2);
                *piVar1 = (int)(puVar21 + *piVar1);
              }
              if ((uVar15 & 2) != 0) {
                *(int *)pbVar11 =
                     *(int *)pbVar11 + *(int *)(puVar20 + sVar17 * 0x30 + 0xe) + local_454 * -2;
              }
              uVar15 = uVar15 + 1;
              local_468 = uVar15;
            } while ((short)uVar15 < 8);
LAB_10012088:
            iVar22 = 8;
            piVar12 = local_430;
          }
          sVar17 = (short)iVar22;
          local_45c = right + 0x10;
          pbVar11 = right;
          if (*(int *)(right + 0x10) != 0) {
            do {
              pbVar19 = local_45c;
              pvVar8 = GetObjectRecord(*(short *)(pbVar11 + 6),3);
              if (pvVar8 == (void *)0x0) {
LAB_100121d3:
                iVar22 = local_448;
              }
              else {
                uVar18 = CONCAT22(extraout_var_02,*(undefined2 *)((int)pvVar8 + 8));
                puVar21 = (undefined *)
                          CONCAT22((short)((uint)puVar21 >> 0x10),*(undefined2 *)((int)pvVar8 + 6));
                uVar13 = CONCAT22(extraout_var_00,*(undefined2 *)((int)pvVar8 + 4));
                uVar15 = uVar18 | (uint)puVar21 | uVar13;
                if ((short)uVar15 == 0) goto LAB_100121d3;
                local_464 = local_464 | 2;
                if ((uVar15 & 0x3fff) != 0) {
                  local_460 = local_460 & 0xfffffffd;
                }
                ComposeLocalToWorld(uVar13,puVar21,uVar18,local_3d4);
                local_468 = 0;
                iVar22 = local_448;
                if (0 < (short)local_448) {
                  do {
                    iVar22 = (int)(short)local_468;
                    uVar23 = 0xffffffff;
                    local_2d0[iVar22 * 3] = local_2d0[iVar22 * 3] - *(int *)((int)pvVar8 + 0x12);
                    local_2d0[iVar22 * 3 + 1] =
                         local_2d0[iVar22 * 3 + 1] - *(int *)((int)pvVar8 + 0x16);
                    local_2d0[iVar22 * 3 + 2] =
                         local_2d0[iVar22 * 3 + 2] - *(int *)((int)pvVar8 + 0x1a);
                    TransformVector(local_2d0 + iVar22 * 3,local_3d4,uVar23);
                    iVar9 = (int)(short)local_468;
                    local_2d0[iVar9 * 3] = local_2d0[iVar9 * 3] + *(int *)((int)pvVar8 + 0x12);
                    puVar21 = (undefined *)(local_2d0[iVar9 * 3 + 1] + *(int *)((int)pvVar8 + 0x16))
                    ;
                    local_2d0[iVar9 * 3 + 1] = (int)puVar21;
                    iVar22 = local_448;
                    uVar15 = local_468 + 1;
                    local_2d0[iVar9 * 3 + 2] =
                         local_2d0[iVar9 * 3 + 2] + *(int *)((int)pvVar8 + 0x1a);
                    local_468 = uVar15;
                  } while ((short)uVar15 < (short)iVar22);
                }
                pbVar19 = local_45c;
              }
              uVar15 = 0;
              sVar17 = (short)iVar22;
              local_468 = 0;
              if (0 < sVar17) {
                do {
                  iVar22 = (int)(short)uVar15;
                  local_2d0[iVar22 * 3] = local_2d0[iVar22 * 3] + *(int *)(pbVar11 + 0x26);
                  local_2d0[iVar22 * 3 + 1] = local_2d0[iVar22 * 3 + 1] + *(int *)(pbVar11 + 0x2a);
                  puVar21 = (undefined *)(local_2d0[iVar22 * 3 + 2] + *(int *)(pbVar11 + 0x2e));
                  uVar15 = uVar15 + 1;
                  local_2d0[iVar22 * 3 + 2] = (int)puVar21;
                  local_468 = uVar15;
                } while ((short)uVar15 < sVar17);
              }
              pbVar11 = *(byte **)pbVar19;
              local_45c = pbVar11 + 0x10;
            } while (*(int *)(pbVar11 + 0x10) != 0);
            piVar12 = local_430;
          }
          FUN_10013180((int)right,(short)local_44c,local_2d0,sVar17,piVar12,(ushort)local_460 & 2,
                       (ushort)local_464 & 2);
          iVar22 = local_454;
        }
        else {
          if ((short)local_468 == 0) {
            local_460 = local_460 & 0xfffffffd;
          }
          if (local_436 != 0) {
            local_464 = local_464 | 2;
          }
        }
        if ((local_428 == (int *)0x0) && (local_424 == (int *)0x0)) {
          iVar9 = BoundsOverlap(local_3c0,8,local_2d0,8,local_464);
          if (iVar9 != 0) {
            if ((short)local_460 == 3) {
              return 1;
            }
            local_45c = (byte *)(float)local_3c0[2];
            iVar14 = 8;
            local_468 = 8;
            iVar9 = 0;
            do {
              iVar2 = *(int *)((int)local_3c0 + iVar9 + 4);
              iVar3 = *(int *)((int)local_2d0 + iVar9 + 4);
              iVar4 = *(int *)((int)local_3c0 + iVar9 + 8);
              iVar5 = *(int *)((int)local_2d0 + iVar9 + 8);
              iVar14 = iVar14 + -1;
              *(float *)((int)local_1e0 + iVar9) =
                   (float)*(int *)((int)local_3c0 + iVar9) - (float)local_3c0[0];
              *(float *)((int)local_f0 + iVar9) =
                   (float)*(int *)((int)local_2d0 + iVar9) - (float)local_3c0[0];
              *(float *)((int)local_1e0 + iVar9 + 4) = (float)iVar2 - (float)local_3c0[1];
              *(float *)((int)local_f0 + iVar9 + 4) = (float)iVar3 - (float)local_3c0[1];
              *(float *)((int)local_1e0 + iVar9 + 8) = (float)iVar4 - (float)local_45c;
              *(float *)((int)local_f0 + iVar9 + 8) = (float)iVar5 - (float)local_45c;
              iVar9 = iVar9 + 0xc;
            } while (iVar14 != 0);
            local_3f8 = local_1e0;
            local_3f4 = 0xc;
            local_40c = 0xc;
            local_3fc = 8;
            local_414 = 8;
            local_410 = local_f0;
            local_3f0 = (int *)&DAT_1001b988;
            local_3ec = 6;
            local_3e8 = (int *)&DAT_1001b9b8;
            local_408 = (int *)&DAT_1001b988;
            local_404 = 6;
            local_400 = (int *)&DAT_1001b9b8;
            iVar9 = ConvexContact((byte *)&local_3fc,(byte *)&local_414);
joined_r0x100125f3:
            if (iVar9 != 0) {
              return 1;
            }
          }
        }
        else {
          iVar9 = BoundsOverlap(local_3c0,local_450,local_2d0,local_448,3);
          if (iVar9 != 0) {
            sVar17 = (short)local_450;
            if (0 < sVar17) {
              local_468 = (uint)sVar17;
              iVar9 = 0;
              do {
                iVar14 = *(int *)((int)local_3c0 + iVar9 + 4);
                iVar2 = *(int *)((int)local_3c0 + iVar9 + 8);
                *(float *)((int)local_1e0 + iVar9) =
                     (float)*(int *)((int)local_3c0 + iVar9) - (float)local_3c0[0];
                *(float *)((int)local_1e0 + iVar9 + 4) = (float)iVar14 - (float)local_3c0[1];
                *(float *)((int)local_1e0 + iVar9 + 8) = (float)iVar2 - (float)local_3c0[2];
                iVar9 = iVar9 + 0xc;
                local_468 = local_468 - 1;
              } while (local_468 != 0);
            }
            local_3f8 = local_1e0;
            local_3fc = (int)sVar17;
            if (local_428 == (int *)0x0) {
              local_3f4 = 0xc;
              local_3f0 = (int *)&DAT_1001b988;
              local_3ec = 6;
              local_3e8 = (int *)&DAT_1001b9b8;
            }
            else {
              local_3f4 = local_434[2];
              local_3f0 = local_434 + local_434[1] * 3 + 4;
              local_3ec = local_434[3];
              local_3e8 = local_434 + local_434[1] * 3 + 4 + local_434[2];
            }
            local_468 = 0;
            sVar17 = (short)local_448;
            if (0 < sVar17) {
              uVar15 = (uint)sVar17;
              iVar9 = 0;
              local_468 = uVar15;
              do {
                iVar14 = *(int *)((int)local_2d0 + iVar9 + 4);
                iVar2 = *(int *)((int)local_2d0 + iVar9 + 8);
                *(float *)((int)local_f0 + iVar9) =
                     (float)*(int *)((int)local_2d0 + iVar9) - (float)local_3c0[0];
                *(float *)((int)local_f0 + iVar9 + 4) = (float)iVar14 - (float)local_3c0[1];
                *(float *)((int)local_f0 + iVar9 + 8) = (float)iVar2 - (float)local_3c0[2];
                iVar9 = iVar9 + 0xc;
                uVar15 = uVar15 - 1;
              } while (uVar15 != 0);
            }
            local_410 = local_f0;
            local_414 = (int)sVar17;
            if (local_424 == (int *)0x0) {
              local_40c = 0xc;
              local_408 = (int *)&DAT_1001b988;
              local_404 = 6;
              local_400 = (int *)&DAT_1001b9b8;
            }
            else {
              local_40c = local_430[2];
              local_408 = local_430 + local_430[1] * 3 + 4;
              local_404 = local_430[3];
              local_400 = local_408 + local_430[2];
            }
            iVar9 = ConvexContact((byte *)&local_3fc,(byte *)&local_414);
            goto joined_r0x100125f3;
          }
        }
        local_44c = (int *)((int)local_44c + 1);
      } while ((short)local_44c < (short)local_444);
    }
    local_42c = local_42c + 1;
    if ((short)local_458 <= (short)local_42c) {
      return 0;
    }
  } while( true );
}

/* 10012650  BoundsOverlap  (inferred) */
int __cdecl BoundsOverlap(int *a,int aCount,int *b,int bCount,int rotated)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_8;
  int local_4;
  
  local_18 = *a;
  if ((rotated & 1U) == 0) {
    local_20 = a[1];
    local_1c = a[2];
    local_14 = a[0x16];
    local_10 = a[0x17];
    local_24 = local_18;
    local_18 = a[0x15];
  }
  else {
    local_14 = a[1];
    local_10 = a[2];
    local_24 = *a;
    local_20 = a[1];
    local_1c = a[2];
    if (1 < (short)aCount) {
      iVar2 = (short)aCount + -1;
      do {
        iVar3 = a[3];
        if (iVar3 < local_24) {
          local_24 = iVar3;
        }
        else if (local_18 < iVar3) {
          local_18 = iVar3;
        }
        iVar3 = a[4];
        if (iVar3 < local_20) {
          local_20 = iVar3;
        }
        else if (local_14 < iVar3) {
          local_14 = iVar3;
        }
        iVar3 = a[5];
        if (iVar3 < local_1c) {
          local_1c = iVar3;
        }
        else if (local_10 < iVar3) {
          local_10 = iVar3;
        }
        iVar2 = iVar2 + -1;
        a = a + 3;
      } while (iVar2 != 0);
    }
  }
  if ((rotated & 2U) == 0) {
    iVar2 = *b;
    iVar3 = b[0x15];
    iVar4 = b[1];
    local_8 = b[0x16];
    iVar5 = b[2];
    local_4 = b[0x17];
  }
  else {
    iVar3 = *b;
    local_8 = b[1];
    local_4 = b[2];
    iVar2 = *b;
    iVar4 = b[1];
    iVar5 = b[2];
    if (1 < (short)bCount) {
      rotated = (short)bCount + -1;
      do {
        iVar1 = b[3];
        if (iVar1 < iVar2) {
          iVar2 = iVar1;
        }
        else if (iVar3 < iVar1) {
          iVar3 = iVar1;
        }
        iVar1 = b[4];
        if (iVar1 < iVar4) {
          iVar4 = iVar1;
        }
        else if (local_8 < iVar1) {
          local_8 = iVar1;
        }
        iVar1 = b[5];
        if (iVar1 < iVar5) {
          iVar5 = iVar1;
        }
        else if (local_4 < iVar1) {
          local_4 = iVar1;
        }
        rotated = rotated + -1;
        b = b + 3;
      } while (rotated != 0);
    }
  }
  if ((((local_24 < iVar3) && (iVar2 < local_18)) && (local_20 < local_8)) &&
     (((iVar4 < local_14 && (local_1c < local_4)) && (iVar5 < local_10)))) {
    return 1;
  }
  return 0;
}

/* 10012810  ConvexContact  (inferred) */
int __cdecl ConvexContact(byte *left,byte *right)

{
  float *pfVar1;
  short *psVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte *pbVar15;
  short sVar16;
  short sVar17;
  int iVar18;
  float *pfVar19;
  short sVar20;
  byte *pbVar21;
  float10 fVar22;
  float10 fVar23;
  float local_8c;
  float local_68;
  float local_64;
  float local_60;
  float local_5c;
  float local_58;
  float local_54;
  float local_50;
  float local_4c;
  float local_48;
  float local_44;
  float local_40;
  float local_3c;
  float local_38;
  float local_34;
  float local_30;
  float local_2c;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c [3];
  
  sVar20 = 0;
  pbVar15 = right;
  pbVar21 = left;
  do {
    iVar11 = 0;
    sVar17 = 0;
    if (0 < *(int *)(pbVar21 + 0x10)) {
      iVar13 = *(int *)(pbVar21 + 4);
      do {
        iVar12 = *(int *)(pbVar21 + 0x14) + iVar11 * 6;
        iVar14 = (int)*(short *)(iVar12 + 2);
        iVar18 = *(short *)(*(int *)(pbVar21 + 0x14) + iVar11 * 6) * 0xc;
        local_58 = *(float *)(iVar13 + iVar14 * 0xc) - *(float *)(iVar18 + iVar13);
        iVar11 = iVar13 + iVar14 * 0xc;
        local_54 = *(float *)(iVar11 + 4) - *(float *)(iVar18 + 4 + iVar13);
        pfVar19 = (float *)(iVar13 + *(short *)(iVar12 + 4) * 0xc);
        local_50 = *(float *)(iVar11 + 8) - *(float *)(iVar18 + 8 + iVar13);
        local_28 = *pfVar19 - *(float *)(iVar18 + iVar13);
        local_24 = pfVar19[1] - *(float *)(iVar18 + 4 + iVar13);
        local_20 = pfVar19[2] - *(float *)(iVar18 + 8 + iVar13);
        if ((((local_58 != 0.0) || (local_54 != 0.0)) || (local_50 != 0.0)) &&
           (((local_28 != 0.0 || (local_24 != 0.0)) || (local_20 != 0.0)))) {
          FUN_1000c2b0(&local_58,&local_28,&local_40);
          iVar13 = *(int *)(pbVar21 + 4);
          pfVar19 = (float *)(iVar18 + iVar13);
          local_34 = *pfVar19;
          local_30 = pfVar19[1];
          local_2c = pfVar19[2];
          sVar16 = 0;
          if (0 < *(int *)pbVar15) {
            iVar11 = *(int *)(pbVar15 + 4);
            iVar12 = 0;
            do {
              local_8c = (*(float *)(iVar11 + iVar12 * 0xc + 8) - local_2c) * local_38 +
                         (*(float *)(iVar11 + 4 + iVar12 * 0xc) - local_30) * local_3c +
                         (*(float *)(iVar11 + iVar12 * 0xc) - local_34) * local_40;
              if (local_8c < 0.0) break;
              sVar16 = sVar16 + 1;
              iVar12 = (int)sVar16;
            } while (iVar12 < *(int *)pbVar15);
          }
          if (0.0 <= local_8c) {
            return 0;
          }
        }
        sVar17 = sVar17 + 1;
        iVar11 = (int)sVar17;
      } while (iVar11 < *(int *)(pbVar21 + 0x10));
    }
    sVar20 = sVar20 + 1;
    pbVar15 = left;
    pbVar21 = right;
    if (1 < sVar20) {
      iVar11 = 0;
      local_68 = 1e+36;
      sVar20 = 0;
      if (0 < *(int *)(left + 8)) {
        do {
          pfVar19 = (float *)(*(int *)(left + 4) +
                             *(short *)(*(int *)(left + 0xc) + iVar11 * 4) * 0xc);
          pfVar1 = (float *)(*(int *)(left + 4) +
                            *(short *)(*(int *)(left + 0xc) + iVar11 * 4 + 2) * 0xc);
          fVar5 = *pfVar19;
          fVar6 = pfVar19[1];
          sVar17 = 0;
          fVar7 = pfVar19[2];
          local_58 = *pfVar1 - fVar5;
          local_54 = pfVar1[1] - fVar6;
          local_50 = pfVar1[2] - fVar7;
          if (0 < *(int *)(right + 8)) {
            iVar11 = 0;
            do {
              psVar2 = (short *)(*(int *)(right + 0xc) + iVar11 * 4);
              pfVar19 = (float *)(*(int *)(right + 4) + *psVar2 * 0xc);
              pfVar1 = (float *)(*(int *)(right + 4) + psVar2[1] * 0xc);
              fVar8 = *pfVar19;
              fVar9 = pfVar19[1];
              fVar10 = pfVar19[2];
              local_64 = *pfVar1;
              local_28 = local_64 - fVar8;
              local_60 = pfVar1[1];
              local_5c = pfVar1[2];
              local_24 = local_60 - fVar9;
              local_20 = local_5c - fVar10;
              FUN_1000c2b0(&local_58,&local_28,&local_4c);
              fVar22 = FUN_1000c280(&local_4c,&local_4c);
              if ((float10)1e-10 < fVar22) {
                local_18 = fVar8 - fVar5;
                local_14 = fVar9 - fVar6;
                local_10 = fVar10 - fVar7;
                FUN_1000c2b0(&local_18,&local_28,local_c);
                fVar23 = FUN_1000c280(local_c,&local_4c);
                fVar3 = (float)(fVar23 / (float10)(float)fVar22);
                FUN_1000c2b0(&local_18,&local_58,local_c);
                fVar23 = FUN_1000c280(local_c,&local_4c);
                fVar4 = (float)(fVar23 / (float10)(float)fVar22);
                if (((0.0 <= fVar3) && (fVar3 <= 1.0)) && ((0.0 <= fVar4 && (fVar4 <= 1.0)))) {
                  fVar8 = fVar4 * local_28 + fVar8;
                  fVar9 = fVar4 * local_24 + fVar9;
                  fVar10 = fVar4 * local_20 + fVar10;
                  local_64 = (fVar3 * local_58 + fVar5) - fVar8;
                  local_60 = (fVar3 * local_54 + fVar6) - fVar9;
                  local_5c = (fVar3 * local_50 + fVar7) - fVar10;
                  fVar22 = FUN_1000c280(&local_64,&local_64);
                  if (fVar22 < (float10)local_68) {
                    local_40 = local_4c;
                    local_68 = (float)fVar22;
                    local_3c = local_48;
                    local_38 = local_44;
                    local_34 = fVar8;
                    local_30 = fVar9;
                    local_2c = fVar10;
                  }
                }
              }
              sVar17 = sVar17 + 1;
              iVar11 = (int)sVar17;
            } while (iVar11 < *(int *)(right + 8));
          }
          sVar20 = sVar20 + 1;
          iVar11 = (int)sVar20;
        } while (iVar11 < *(int *)(left + 8));
      }
      local_8c = 2.8026e-45;
      pbVar15 = right;
      pbVar21 = left;
      do {
        iVar11 = 0;
        sVar20 = 0;
        if (0 < *(int *)(pbVar21 + 8)) {
          do {
            pfVar19 = (float *)(*(int *)(pbVar21 + 4) +
                               *(short *)(*(int *)(pbVar21 + 0xc) + iVar11 * 4) * 0xc);
            pfVar1 = (float *)(*(int *)(pbVar21 + 4) +
                              *(short *)(*(int *)(pbVar21 + 0xc) + iVar11 * 4 + 2) * 0xc);
            fVar5 = *pfVar19;
            fVar6 = pfVar19[1];
            fVar7 = pfVar19[2];
            local_64 = *pfVar1;
            local_58 = local_64 - fVar5;
            local_60 = pfVar1[1];
            iVar11 = 0;
            local_5c = pfVar1[2];
            sVar17 = 0;
            local_54 = local_60 - fVar6;
            local_50 = local_5c - fVar7;
            if (0 < *(int *)pbVar15) {
              do {
                pfVar19 = (float *)(*(int *)(pbVar15 + 4) + iVar11 * 0xc);
                fVar8 = *pfVar19;
                local_4c = fVar8 - fVar5;
                fVar9 = pfVar19[1];
                fVar10 = pfVar19[2];
                local_48 = fVar9 - fVar6;
                local_44 = fVar10 - fVar7;
                fVar22 = FUN_1000c280(&local_58,&local_4c);
                local_1c = (float)fVar22;
                fVar22 = FUN_1000c280(&local_58,&local_58);
                fVar22 = (float10)local_1c / fVar22;
                if ((float10)0.0 <= fVar22) {
                  if ((float10)1.0 < fVar22) {
                    fVar22 = (float10)1.0;
                  }
                }
                else {
                  fVar22 = (float10)0.0;
                }
                local_4c = (float)((fVar22 * (float10)local_58 + (float10)fVar5) - (float10)fVar8);
                local_48 = (float)((fVar22 * (float10)local_54 + (float10)fVar6) - (float10)fVar9);
                local_44 = (float)((fVar22 * (float10)local_50 + (float10)fVar7) - (float10)fVar10);
                fVar22 = FUN_1000c280(&local_4c,&local_4c);
                if (fVar22 < (float10)local_68) {
                  local_68 = (float)fVar22;
                  local_40 = local_4c;
                  local_3c = local_48;
                  local_38 = local_44;
                  local_34 = fVar8;
                  local_30 = fVar9;
                  local_2c = fVar10;
                }
                sVar17 = sVar17 + 1;
                iVar11 = (int)sVar17;
              } while (iVar11 < *(int *)pbVar15);
            }
            sVar20 = sVar20 + 1;
            iVar11 = (int)sVar20;
          } while (iVar11 < *(int *)(pbVar21 + 8));
        }
        local_8c = (float)((int)local_8c + -1);
        pbVar15 = left;
        pbVar21 = right;
      } while (local_8c != 0.0);
      if (((local_40 == 0.0) && (local_3c == 0.0)) && (local_38 == 0.0)) {
        return 1;
      }
      fVar5 = 0.0;
      sVar20 = 0;
      do {
        sVar17 = 0;
        if (0 < *(int *)left) {
          iVar11 = *(int *)(left + 4);
          iVar13 = 0;
          do {
            fVar6 = (*(float *)(iVar11 + iVar13 * 0xc + 8) - local_2c) * local_38 +
                    (*(float *)(iVar11 + 4 + iVar13 * 0xc) - local_30) * local_3c +
                    (*(float *)(iVar11 + iVar13 * 0xc) - local_34) * local_40;
            if (((0.0 < fVar6) && (fVar5 < 0.0)) || ((fVar6 < 0.0 && (0.0 < fVar5)))) {
              return 1;
            }
            if (fVar6 != 0.0) {
              fVar5 = fVar6;
            }
            sVar17 = sVar17 + 1;
            iVar13 = (int)sVar17;
          } while (iVar13 < *(int *)left);
        }
        sVar20 = sVar20 + 1;
        fVar5 = -fVar5;
        left = right;
        if (1 < sVar20) {
          return 0;
        }
      } while( true );
    }
  } while( true );
}

/* 100130c0  FUN_100130c0  (call target) */
undefined4 __cdecl
FUN_100130c0(int param_1,short param_2,undefined4 *param_3,short *param_4,undefined4 *param_5,
            ushort *param_6,ushort *param_7)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  short sVar4;
  undefined4 *puVar5;
  
  sVar4 = 0;
  if (DAT_1003b980 < 1) {
    return 0;
  }
  while ((*(int *)((int)&DAT_1001bd78 + sVar4 * 0xfe) != param_1 ||
         ((&DAT_1001bd7c)[sVar4 * 0x7f] != param_2))) {
    sVar4 = sVar4 + 1;
    if (DAT_1003b980 <= sVar4) {
      return 0;
    }
  }
  iVar1 = sVar4 * 0xfe;
  sVar4 = *(short *)(&DAT_1001bd7e + iVar1);
  *param_4 = sVar4;
  puVar5 = (undefined4 *)(&DAT_1001bd86 + iVar1);
  for (uVar2 = (uint)(sVar4 * 0xc) >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
    *param_3 = *puVar5;
    puVar5 = puVar5 + 1;
    param_3 = param_3 + 1;
  }
  for (iVar3 = 0; iVar3 != 0; iVar3 = iVar3 + -1) {
    *(undefined1 *)param_3 = *(undefined1 *)puVar5;
    puVar5 = (undefined4 *)((int)puVar5 + 1);
    param_3 = (undefined4 *)((int)param_3 + 1);
  }
  *param_6 = (byte)(&DAT_1001bd80)[iVar1] & 1;
  *param_7 = (byte)(&DAT_1001bd80)[iVar1] & 2;
  *param_5 = *(undefined4 *)(&DAT_1001bd82 + iVar1);
  return 1;
}

/* 10013180  FUN_10013180  (call target) */
void __cdecl
FUN_10013180(int param_1,undefined2 param_2,undefined4 *param_3,short param_4,undefined4 param_5,
            short param_6,short param_7)

{
  int iVar1;
  uint uVar2;
  undefined4 *puVar3;
  
  if (param_1 == 0) {
    DAT_1003b980 = 0;
    return;
  }
  if (DAT_1003b980 < DAT_1001bad8) {
    iVar1 = DAT_1003b980 * 0xfe;
    *(int *)((int)&DAT_1001bd78 + iVar1) = param_1;
    (&DAT_1001bd7c)[DAT_1003b980 * 0x7f] = param_2;
    *(short *)(&DAT_1001bd7e + iVar1) = param_4;
    *(undefined4 *)(&DAT_1001bd82 + iVar1) = param_5;
    *(ushort *)(&DAT_1001bd80 + iVar1) = -(ushort)(param_7 != 0) & 2 | (ushort)(param_6 != 0);
    puVar3 = (undefined4 *)(&DAT_1001bd86 + iVar1);
    for (uVar2 = (uint)(param_4 * 0xc) >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
      *puVar3 = *param_3;
      param_3 = param_3 + 1;
      puVar3 = puVar3 + 1;
    }
    DAT_1003b980 = DAT_1003b980 + 1;
    for (iVar1 = 0; iVar1 != 0; iVar1 = iVar1 + -1) {
      *(undefined1 *)puVar3 = *(undefined1 *)param_3;
      param_3 = (undefined4 *)((int)param_3 + 1);
      puVar3 = (undefined4 *)((int)puVar3 + 1);
    }
  }
  return;
}

/* 10013230  FirstTopSurface  (inferred) */
uint __cdecl FirstTopSurface(short param_1)

{
  int *piVar1;
  int *piVar2;
  void *pvVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  pvVar3 = GetObjectRecord(param_1,0);
  iVar6 = *(int *)((int)pvVar3 + 8);
  iVar4 = *(int *)((int)pvVar3 + 0x26);
  iVar5 = *(int *)((int)pvVar3 + 0x2e);
  while ((iVar6 != 0 && (((byte)*(undefined4 *)((int)pvVar3 + 0x3a) & 7) != 2))) {
    piVar2 = (int *)((int)pvVar3 + iVar6 + 0x26);
    pvVar3 = (void *)((int)pvVar3 + iVar6);
    iVar4 = iVar4 + *piVar2;
    iVar5 = iVar5 + *(int *)((int)pvVar3 + 0x2e);
    iVar6 = *(int *)((int)pvVar3 + 8);
  }
  do {
    do {
      while( true ) {
        iVar6 = *(int *)(CadRecords + (uint)*(ushort *)((int)pvVar3 + 6) * 4);
        if ((iVar6 != 0) && (0 < *(int *)(iVar6 + 0x4c))) {
          return ((iVar5 + *(int *)(*(int *)(iVar6 + 100) + 0x10) * DAT_1001b6d0) / DAT_1001b6d0 ^
                 ~((iVar4 + *(int *)(*(int *)(iVar6 + 100) + 0xc) * DAT_1001b6d0) / DAT_1001b6d0)) &
                 1;
        }
        if ((uint)*(ushort *)((int)pvVar3 + 6) == (int)param_1) {
          return 1;
        }
        piVar2 = (int *)((int)pvVar3 + 0x26);
        if (*(int *)((int)pvVar3 + 0xc) != 0) break;
        piVar1 = (int *)((int)pvVar3 + 0x2e);
        pvVar3 = *(void **)((int)pvVar3 + 0x10);
        iVar4 = iVar4 - *piVar2;
        iVar5 = iVar5 - *piVar1;
      }
      piVar1 = (int *)((int)pvVar3 + 0x2e);
      pvVar3 = (void *)((int)pvVar3 + *(int *)((int)pvVar3 + 0xc));
      iVar5 = (iVar5 - *piVar1) + *(int *)((int)pvVar3 + 0x2e);
      iVar6 = *(int *)((int)pvVar3 + 8);
      iVar4 = (iVar4 - *piVar2) + *(int *)((int)pvVar3 + 0x26);
    } while (iVar6 == 0);
    do {
      if (((byte)*(undefined4 *)((int)pvVar3 + 0x3a) & 7) == 2) break;
      piVar2 = (int *)((int)pvVar3 + iVar6 + 0x26);
      pvVar3 = (void *)((int)pvVar3 + iVar6);
      iVar4 = iVar4 + *piVar2;
      iVar5 = iVar5 + *(int *)((int)pvVar3 + 0x2e);
      iVar6 = *(int *)((int)pvVar3 + 8);
    } while (iVar6 != 0);
  } while( true );
}

/* 10013330  RememberContact  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void RememberContact(void)

{
  int iVar1;
  int iVar2;
  
  iVar1 = 0;
  iVar2 = 9;
  do {
    *(undefined2 *)((int)&RecentContacts + iVar1) = *(undefined2 *)((int)&DAT_1001bd32 + iVar1);
    *(undefined2 *)((int)&DAT_1001bd60 + iVar1) = *(undefined2 *)((int)&DAT_1001bd62 + iVar1);
    *(undefined2 *)((int)&DAT_1001bd48 + iVar1) = *(undefined2 *)((int)&DAT_1001bd4a + iVar1);
    iVar1 = iVar1 + 2;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  _DAT_1001bd42 = DAT_1001bd44;
  _DAT_1001bd72 = ContactSource;
  _DAT_1001bd5a = ContactTarget;
  return;
}

/* 10013390  FindCollision  (inferred) */
int __cdecl FindCollision(short objectId)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined4 uVar3;
  byte *pbVar4;
  byte *pbVar5;
  int iVar6;
  void *pvVar7;
  int iVar8;
  short sVar9;
  short sVar10;
  undefined2 in_stack_00000006;
  int local_c;
  int local_8;
  int local_4;
  
  FUN_10013180(0,0,(undefined4 *)0x0,0,0,0,0);
  uVar3 = _objectId;
  sVar9 = 0;
  do {
    sVar10 = (short)uVar3;
    if (((sVar10 == (&RecentContacts)[sVar9]) && ((&DAT_1001bd60)[sVar9] != 0)) &&
       ((&DAT_1001bd48)[sVar9] != 0)) {
      pbVar4 = GetObjectRecord((&DAT_1001bd60)[sVar9],0);
      pbVar5 = GetObjectRecord((&DAT_1001bd48)[sVar9],0);
      if (((pbVar4 != (byte *)0x0) && (pbVar5 != (byte *)0x0)) &&
         (iVar6 = IntersectTree(pbVar4,pbVar5), iVar6 != 0)) {
        iVar8 = (int)sVar9;
        iVar6 = iVar8 * 2;
        uVar1 = (&DAT_1001bd60)[iVar8];
        sVar10 = (&DAT_1001bd48)[iVar8];
        uVar2 = (&RecentContacts)[iVar8];
        if (sVar9 < 9) {
          iVar8 = 9 - iVar8;
          sVar9 = sVar9 + (short)iVar8;
          do {
            *(undefined2 *)((int)&DAT_1001bd60 + iVar6) =
                 *(undefined2 *)((int)&DAT_1001bd62 + iVar6);
            *(undefined2 *)((int)&DAT_1001bd48 + iVar6) =
                 *(undefined2 *)((int)&DAT_1001bd4a + iVar6);
            *(undefined2 *)((int)&RecentContacts + iVar6) =
                 *(undefined2 *)((int)&DAT_1001bd32 + iVar6);
            iVar6 = iVar6 + 2;
            iVar8 = iVar8 + -1;
          } while (iVar8 != 0);
        }
        (&DAT_1001bd60)[sVar9] = uVar1;
        (&DAT_1001bd48)[sVar9] = sVar10;
        (&RecentContacts)[sVar9] = uVar2;
        return (int)sVar10;
      }
    }
    else {
      (&DAT_1001bd48)[sVar9] = 0xffff;
      (&DAT_1001bd60)[sVar9] = 0xffff;
      (&RecentContacts)[sVar9] = 0xffff;
    }
    sVar9 = sVar9 + 1;
  } while (sVar9 < 10);
  ContactTarget = 0;
  ContactSource = 0;
  DAT_1001bd44 = sVar10;
  pbVar4 = GetObjectRecord(sVar10,0);
  pvVar7 = GetObjectRecord(0,0);
  if (pbVar4 != (byte *)0x0) {
    if (*(int *)((int)pvVar7 + 8) == 0) {
      if (*(int *)((int)pvVar7 + 0xc) == 0) {
        pbVar5 = (byte *)0x0;
      }
      else {
        pbVar5 = (byte *)((int)pvVar7 + *(int *)((int)pvVar7 + 0xc));
      }
    }
    else {
      pbVar5 = (byte *)((int)pvVar7 + *(int *)((int)pvVar7 + 8));
    }
    while (pbVar5 != (byte *)0x0) {
      if ((pbVar4 != pbVar5) && (iVar6 = IntersectTree(pbVar4,pbVar5), iVar6 != 0)) {
        RememberContact();
        return (int)ContactTarget;
      }
      if (*(int *)(pbVar5 + 0xc) == 0) {
        iVar6 = *(int *)(pbVar5 + 0x10);
        if ((iVar6 == 0) || (*(int *)(iVar6 + 0xc) == 0)) {
          pbVar5 = (byte *)0x0;
        }
        else {
          pbVar5 = (byte *)(iVar6 + *(int *)(iVar6 + 0xc));
        }
      }
      else {
        pbVar5 = pbVar5 + *(int *)(pbVar5 + 0xc);
      }
    }
    iVar6 = *(int *)(pbVar4 + 8);
    pbVar5 = pbVar4;
    while ((iVar6 != 0 && (((byte)*(undefined4 *)(pbVar5 + 0x3a) & 7) != 2))) {
      pbVar5 = pbVar5 + *(int *)(pbVar5 + 8);
      iVar6 = *(int *)(pbVar5 + 8);
    }
    while( true ) {
      if ((((byte)*(undefined4 *)(pbVar5 + 0x3a) & 7) == 2) && (*(int *)(pbVar5 + 0x1e) == 0)) {
        local_4 = 0;
        local_c = 0;
        local_8 = 0;
        AbsolutePosition(&local_4,&local_c,&local_8,
                         CONCAT22((short)((uint)&objectId >> 0x10),*(undefined2 *)(pbVar5 + 6)),0,
                         &objectId,&objectId,&objectId);
        if (local_c != 0) {
          return -1;
        }
      }
      if (pbVar5 == pbVar4) break;
      if ((*(int *)(pbVar5 + 8) == 0) || (((byte)*(undefined4 *)(pbVar5 + 0x3a) & 7) == 2)) {
        if (*(int *)(pbVar5 + 0xc) == 0) {
          do {
            pbVar5 = *(byte **)(pbVar5 + 0x10);
            if (pbVar5 == pbVar4) goto LAB_100135e8;
          } while (*(int *)(pbVar5 + 0xc) == 0);
          if (pbVar5 == pbVar4) break;
          pbVar5 = pbVar5 + *(int *)(pbVar5 + 0xc);
        }
        else {
          pbVar5 = pbVar5 + *(int *)(pbVar5 + 0xc);
        }
      }
      else {
        pbVar5 = pbVar5 + *(int *)(pbVar5 + 8);
      }
    }
LAB_100135e8:
    pbVar5 = GetObjectRecord(0,0);
    iVar6 = IntersectTree(pbVar4,pbVar5);
    if (iVar6 != 0) {
      RememberContact();
      return -1;
    }
  }
  return 0;
}

/* 10013640  IntersectTree  (inferred) */
int __cdecl IntersectTree(byte *moving,byte *target)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  short sVar4;
  short sVar5;
  byte *pbVar6;
  
  if ((moving == target) || (iVar1 = BodiesIntersect(moving,target), iVar1 == 0)) {
    return 0;
  }
  sVar5 = *(short *)(target + 6);
  if ((sVar5 == 0) ||
     ((((byte)*(undefined4 *)(target + 0x3a) & 7) == 2 || (*(int *)(target + 8) == 0)))) {
    if ((*(uint *)(moving + 0x3a) & 7) != 2) {
      if (*(int *)(moving + 8) != 0) {
        pbVar6 = moving + *(int *)(moving + 8);
        while( true ) {
          iVar1 = IntersectTree(pbVar6,target);
          if (iVar1 != 0) {
            return 1;
          }
          if (*(int *)(pbVar6 + 0xc) == 0) break;
          pbVar6 = pbVar6 + *(int *)(pbVar6 + 0xc);
        }
        return 0;
      }
      if ((*(uint *)(moving + 0x3a) & 7) != 2) {
        return 0;
      }
    }
    if ((sVar5 != 0) && (((byte)*(undefined4 *)(target + 0x3a) & 7) != 2)) {
      return 0;
    }
    if (PlayMode == 1) {
      if (((byte)*(undefined4 *)(target + 0x3a) & 7) == 2) {
        uVar2 = (uint)*(short *)(moving + 6);
        iVar1 = *(int *)(CadRecords + uVar2 * 4);
        if (iVar1 != 0) {
          sVar4 = 0;
          if (0 < *(int *)(iVar1 + 0x5c)) {
            iVar3 = 0;
            do {
              if ((uint)*(ushort *)(*(int *)(iVar1 + 0x74) + iVar3 * 2) == (int)sVar5) {
                return 0;
              }
              sVar4 = sVar4 + 1;
              iVar3 = (int)sVar4;
            } while (iVar3 < *(int *)(iVar1 + 0x5c));
          }
          sVar4 = 0;
          if (0 < *(int *)(iVar1 + 0x60)) {
            iVar3 = 0;
            do {
              if ((uint)*(ushort *)(*(int *)(iVar1 + 0x78) + iVar3 * 2) == (int)sVar5) {
                return 0;
              }
              sVar4 = sVar4 + 1;
              iVar3 = (int)sVar4;
            } while (iVar3 < *(int *)(iVar1 + 0x60));
          }
        }
        iVar1 = *(int *)(CadRecords + sVar5 * 4);
        if (iVar1 != 0) {
          sVar5 = 0;
          if (0 < *(int *)(iVar1 + 0x5c)) {
            iVar3 = 0;
            do {
              if (*(ushort *)(*(int *)(iVar1 + 0x74) + iVar3 * 2) == uVar2) {
                return 0;
              }
              sVar5 = sVar5 + 1;
              iVar3 = (int)sVar5;
            } while (iVar3 < *(int *)(iVar1 + 0x5c));
          }
          sVar5 = 0;
          if (0 < *(int *)(iVar1 + 0x60)) {
            iVar3 = 0;
            do {
              if (*(ushort *)(*(int *)(iVar1 + 0x78) + iVar3 * 2) == uVar2) {
                return 0;
              }
              sVar5 = sVar5 + 1;
              iVar3 = (int)sVar5;
            } while (iVar3 < *(int *)(iVar1 + 0x60));
          }
        }
      }
      else if ((sVar5 == 0) &&
              (iVar1 = TouchesFloor(*(int *)(CadRecords + *(short *)(moving + 6) * 4)), iVar1 != 0))
      {
        return 0;
      }
    }
    ContactSource = *(undefined2 *)(moving + 6);
    ContactTarget = *(undefined2 *)(target + 6);
  }
  else {
    pbVar6 = target + *(int *)(target + 8);
    while (iVar1 = IntersectTree(moving,pbVar6), iVar1 == 0) {
      if (*(int *)(pbVar6 + 0xc) == 0) {
        return 0;
      }
      pbVar6 = pbVar6 + *(int *)(pbVar6 + 0xc);
    }
  }
  return 1;
}

/* 10013840  Intersct  (registered) */
void Intersct(void)

{
  int iVar1;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(1);
  iVar1 = FindCollision((short)iVar1);
  PushScl(0,iVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10013880  SavePic  (registered) */
void SavePic(void)

{
  char *pcVar1;
  BITMAPINFO *_Memory;
  int iVar2;
  int value;
  HGDIOBJ local_8;
  void *local_4;
  
  DAT_1001bbf0 = 1;
  value = -1;
  PopScl(0);
  pcVar1 = (char *)FUN_100013d0(0x40);
  _Memory = CaptureIndexedFrame(&local_8,&local_4);
  if (_Memory != (BITMAPINFO *)0x0) {
    if (pcVar1 == (char *)0x0) {
      iVar2 = FUN_10013ef0((int)_Memory,local_8,(int)local_4);
    }
    else {
      iVar2 = WriteBitmap(pcVar1,(int)_Memory);
    }
    if (iVar2 == 0) {
      value = 0;
    }
    free(_Memory);
    DeleteObject(local_8);
  }
  PushScl(0,value);
  DAT_1001bbf0 = 0;
  return;
}

/* 10013920  SetWSize  (registered) */
void SetWSize(void)

{
  byte *pbVar1;
  uint uVar2;
  short *psVar3;
  short sVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  short sVar11;
  uint uVar12;
  short sVar13;
  short sVar14;
  
  DAT_1001bbf0 = 1;
  iVar5 = PopScl(0);
  iVar6 = PopScl(0);
  uVar7 = PopScl(0);
  uVar8 = PopScl(0);
  psVar3 = *(short **)
            (*(int *)(ViewerCallbacks + 0x330) + **(short **)(ViewerCallbacks + 0x5b4) * 4);
  iVar10 = (int)*psVar3;
  iVar9 = (int)psVar3[1];
  if ((iVar6 < 0) || (iVar5 < 0)) {
    uVar7 = 0;
    uVar8 = 0;
    pbVar1 = (byte *)(*(int *)(ViewerCallbacks + 0x194) + 0x5b);
    *pbVar1 = *pbVar1 | 1;
  }
  else {
    if ((int)uVar8 < 0) {
      iVar6 = iVar6 + uVar8;
      uVar8 = 0;
    }
    if (iVar10 < (int)(iVar6 + uVar8)) {
      iVar6 = iVar10 - uVar8;
    }
    if ((int)uVar7 < 0) {
      iVar5 = iVar5 + uVar7;
      uVar7 = 0;
    }
    if (iVar9 < (int)(iVar5 + uVar7)) {
      iVar5 = iVar9 - uVar7;
    }
    pbVar1 = (byte *)(*(int *)(ViewerCallbacks + 0x194) + 0x5b);
    *pbVar1 = *pbVar1 & 0xfe;
    iVar9 = iVar5;
    iVar10 = iVar6;
  }
  uVar12 = iVar10 + -1 + uVar8;
  uVar2 = iVar9 + -1 + uVar7;
  psVar3 = *(short **)(ViewerCallbacks + 0x194);
  sVar4 = (short)uVar12;
  psVar3[5] = sVar4;
  psVar3[0xc] = sVar4;
  psVar3[0x14] = sVar4;
  psVar3[10] = sVar4;
  psVar3[0x12] = sVar4;
  sVar4 = (short)uVar2;
  psVar3[7] = sVar4;
  psVar3[0xb] = sVar4;
  psVar3[0x13] = sVar4;
  uVar12 = (int)(((uVar12 & 0xffff) - (uVar8 & 0xffff)) + 1) / 2;
  psVar3[9] = sVar4;
  psVar3[0x11] = sVar4;
  sVar13 = (short)uVar7;
  psVar3[6] = sVar13;
  uVar7 = (int)(((uVar2 & 0xffff) - (uVar7 & 0xffff)) + 1) / 2;
  psVar3[0xf] = sVar13;
  psVar3[0x17] = sVar13;
  psVar3[0xd] = sVar13;
  psVar3[0x15] = sVar13;
  sVar11 = (short)uVar7;
  psVar3[1] = sVar11;
  sVar14 = (short)uVar8;
  psVar3[4] = sVar14;
  uVar7 = ((uVar12 & 0xffff) << 0xe) / (uVar7 & 0xffff);
  psVar3[0xe] = sVar14;
  psVar3[0x16] = sVar14;
  psVar3[8] = sVar14;
  psVar3[0x10] = sVar14;
  sVar4 = (short)uVar12;
  psVar3[3] = sVar13 + sVar11;
  psVar3[2] = sVar14 + sVar4;
  *psVar3 = sVar4;
  psVar3[0x18] = 0x4000;
  if (uVar7 < 0x4001) {
    psVar3[0x19] = (short)uVar7;
  }
  else {
    psVar3[0x19] = 0x4000;
    psVar3[0x18] = (short)(0x10000000 / (ulonglong)(longlong)(int)uVar7);
  }
  PushScl(0,0);
  DAT_1001bbf0 = 0;
  return;
}

/* 10013ad0  FUN_10013ad0  (call target) */
void __cdecl FUN_10013ad0(int param_1,int *param_2)

{
  int iVar1;
  
  if (param_1 != 0) {
    iVar1 = (**(code **)(*(int *)(*(int *)(ViewerCallbacks + 0x2b8) + 0xc0 +
                                 **(short **)(ViewerCallbacks + 0x5b4) * 4) + 0x60))(0);
    *param_2 = iVar1;
    return;
  }
  if (*param_2 != 0) {
    (**(code **)(*(int *)(*(int *)(ViewerCallbacks + 0x2b8) + 0xc0 +
                         **(short **)(ViewerCallbacks + 0x5b4) * 4) + 100))(*param_2);
  }
  return;
}

/* 10013b30  FUN_10013b30  (call target) */
void __cdecl FUN_10013b30(undefined4 param_1,undefined4 *param_2)

{
  undefined4 local_118 [70];
  
  findfirst(param_1,local_118);
  *param_2 = local_118[0];
  return;
}

/* 10013b60  CaptureIndexedFrame  (inferred) */
BITMAPINFO * __cdecl CaptureIndexedFrame(undefined4 *param_1,void **param_2)

{
  BITMAPINFO *lpbmi;
  BYTE *pBVar1;
  HDC hdc;
  HBITMAP h;
  HGDIOBJ h_00;
  BYTE *pBVar2;
  uint uVar3;
  int iVar4;
  int cx;
  LONG *pLVar5;
  int iVar6;
  DWORD *pDVar7;
  HDC local_10;
  uint local_c;
  uint local_8;
  uint local_4;
  
  *param_1 = 0;
  *param_2 = (void *)0x0;
  FUN_10013ad0(1,(int *)&local_10);
  if (local_10 == (HDC)0x0) {
    return (BITMAPINFO *)0x0;
  }
  iVar6 = *(int *)(ViewerCallbacks + 0x194);
  local_8 = (uint)*(ushort *)(iVar6 + 8);
  local_c = (uint)*(ushort *)(iVar6 + 0xc);
  iVar4 = *(ushort *)(iVar6 + 10) - local_8;
  cx = iVar4 + 1;
  iVar6 = (*(ushort *)(iVar6 + 0xe) - local_c) + 1;
  local_4 = (iVar4 + 4U & 0xfffffffc) * iVar6;
  lpbmi = malloc(local_4 + 0x428);
  if (lpbmi == (BITMAPINFO *)0x0) {
    FUN_10013ad0(0,(int *)&local_10);
    return (BITMAPINFO *)0x0;
  }
  pBVar2 = (BYTE *)**(undefined4 **)(ViewerCallbacks + 0x290);
  (lpbmi->bmiHeader).biHeight = -iVar6;
  (lpbmi->bmiHeader).biSizeImage = iVar6 * cx;
  (lpbmi->bmiHeader).biSize = 0x28;
  (lpbmi->bmiHeader).biWidth = cx;
  (lpbmi->bmiHeader).biPlanes = 1;
  (lpbmi->bmiHeader).biBitCount = 8;
  (lpbmi->bmiHeader).biCompression = 0;
  (lpbmi->bmiHeader).biXPelsPerMeter = 0;
  (lpbmi->bmiHeader).biYPelsPerMeter = 0;
  (lpbmi->bmiHeader).biClrUsed = 0;
  (lpbmi->bmiHeader).biClrImportant = 0;
  pBVar1 = &lpbmi->bmiColors[0].rgbGreen;
  iVar4 = 0x100;
  do {
    pBVar1[1] = *pBVar2;
    *pBVar1 = pBVar2[1];
    ((RGBQUAD *)(pBVar1 + -1))->rgbBlue = pBVar2[2];
    pBVar1[2] = '\0';
    pBVar1 = pBVar1 + 4;
    iVar4 = iVar4 + -1;
    pBVar2 = pBVar2 + 3;
  } while (iVar4 != 0);
  hdc = CreateCompatibleDC(local_10);
  h = CreateDIBSection((HDC)0x0,lpbmi,0,param_2,(HANDLE)0x0,0);
  *param_1 = h;
  h_00 = SelectObject(hdc,h);
  BitBlt(hdc,0,0,cx,iVar6,local_10,local_8,local_c,0xcc0020);
  pLVar5 = *param_2;
  pDVar7 = (DWORD *)&lpbmi[0x18].bmiHeader.biHeight;
  for (uVar3 = local_4 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
    *pDVar7 = *pLVar5;
    pLVar5 = pLVar5 + 1;
    pDVar7 = pDVar7 + 1;
  }
  for (uVar3 = local_4 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
    *(char *)pDVar7 = (char)*pLVar5;
    pLVar5 = (LONG *)((int)pLVar5 + 1);
    pDVar7 = (DWORD *)((int)pDVar7 + 1);
  }
  FUN_10013ad0(0,(int *)&local_10);
  SelectObject(hdc,h_00);
  DeleteObject(hdc);
  return lpbmi;
}

/* 10013d10  WriteBitmap  (inferred) */
undefined4 __cdecl WriteBitmap(char *param_1,int param_2)

{
  short sVar1;
  FILE *_File;
  size_t sVar2;
  int iVar3;
  uint uVar4;
  undefined4 *puVar5;
  uint unaff_EBX;
  undefined4 *puVar6;
  undefined4 *puVar7;
  char local_50 [52];
  undefined4 *local_1c;
  undefined4 *local_18;
  ushort local_14;
  ushort uStack_12;
  undefined2 local_10;
  undefined1 uStack_e;
  uint local_c;
  undefined1 local_5;
  
  if (param_1 != (char *)0x0) {
    _File = fopen(param_1,&DAT_1001bb08);
    if ((_File != (FILE *)0x0) && (sVar2 = fread(&local_5,1,1,_File), sVar2 == 1)) {
      fclose(_File);
      FUN_10013b30(param_1,&local_c);
      if (((byte)local_c & 1) != 0) {
        sprintf(local_50,s__s_is_a_read_only_file_1001baf0,param_1);
        FUN_10001300(local_50,3,1);
        return 0xffffffff;
      }
      sprintf(local_50,s__s_already_exists_1001badc,param_1);
      iVar3 = FUN_10001300(local_50,2,3);
      if (iVar3 == 0x58000002) {
        return 0xffffffff;
      }
    }
    sVar1 = FUN_10001450();
    if (sVar1 == 0) {
      local_c = *(int *)(param_2 + 4) + 3U & 0xfffffffc;
      iVar3 = *(int *)(param_2 + 8);
      if (iVar3 < 0) {
        iVar3 = -iVar3;
      }
      local_14 = (ushort)*(int *)(param_2 + 4);
      uStack_12 = (ushort)iVar3;
      uStack_e = 8;
      iVar3 = (**(code **)(ViewerCallbacks + 0x678))(&local_1c);
      if ((iVar3 == 0) && (local_1c != (undefined4 *)0x0)) {
        if (local_18 != (undefined4 *)0x0) {
          puVar5 = (undefined4 *)**(undefined4 **)(ViewerCallbacks + 0x290);
          for (iVar3 = 0xc0; iVar3 != 0; iVar3 = iVar3 + -1) {
            *local_18 = *puVar5;
            puVar5 = puVar5 + 1;
            local_18 = local_18 + 1;
          }
        }
        puVar5 = (undefined4 *)(param_2 + 0x428);
        param_2 = 0;
        if (uStack_12 != 0) {
          do {
            unaff_EBX = (uint)local_14;
            puVar6 = puVar5;
            puVar7 = local_1c;
            for (uVar4 = (uint)(local_14 >> 2); uVar4 != 0; uVar4 = uVar4 - 1) {
              *puVar7 = *puVar6;
              puVar6 = puVar6 + 1;
              puVar7 = puVar7 + 1;
            }
            for (uVar4 = local_14 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
              *(undefined1 *)puVar7 = *(undefined1 *)puVar6;
              puVar6 = (undefined4 *)((int)puVar6 + 1);
              puVar7 = (undefined4 *)((int)puVar7 + 1);
            }
            local_1c = (undefined4 *)((int)local_1c + (CONCAT12(uStack_e,local_10) & 0xffff));
            puVar5 = (undefined4 *)((int)puVar5 + local_c);
            param_2 = param_2 + 1;
          } while (param_2 < (int)(uint)uStack_12);
        }
        (**(code **)(ViewerCallbacks + 0x684))(param_1,&local_1c,0,unaff_EBX);
        (**(code **)(ViewerCallbacks + 0x67c))(&local_1c,unaff_EBX);
        return 0;
      }
    }
  }
  return 0xffffffff;
}

/* 10013ef0  FUN_10013ef0  (call target) */
undefined4 __cdecl FUN_10013ef0(int param_1,HGDIOBJ param_2,int param_3)

{
  char cVar1;
  BOOL BVar2;
  uint uVar3;
  HWND hWndParent;
  HDC pHVar4;
  int iVar5;
  HGDIOBJ pvVar6;
  undefined1 *puVar7;
  undefined *puVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  undefined4 *puVar12;
  float fVar13;
  int iVar14;
  byte *pbVar15;
  tagPDA *ptVar16;
  longlong lVar17;
  code *pcVar18;
  LPARAM dwInitParam;
  BITMAPINFO local_f8;
  undefined1 local_cc;
  undefined1 local_cb;
  undefined1 local_ca;
  int local_c8;
  int local_c4;
  uint local_c0;
  int local_bc;
  uint local_b8;
  HBITMAP local_b4;
  int local_b0;
  byte *local_ac;
  int local_a8;
  tagPDA local_a4;
  int local_60;
  uint local_5c;
  uint local_58;
  int local_54;
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  byte *local_40;
  int local_3c;
  DOCINFOA local_38;
  byte *local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  HDC local_10;
  int local_c;
  
  ptVar16 = &local_a4;
  for (iVar11 = 0x10; iVar11 != 0; iVar11 = iVar11 + -1) {
    ptVar16->lStructSize = 0;
    ptVar16 = (tagPDA *)&ptVar16->hwndOwner;
  }
  *(undefined2 *)&ptVar16->lStructSize = 0;
  local_a4.lStructSize = 0x42;
  local_a4.hwndOwner = (HWND)**(undefined4 **)(ViewerCallbacks + 0x7bc);
  local_a4.hDevMode = (HGLOBAL)0x0;
  local_a4.hDevNames = (HGLOBAL)0x0;
  local_a4.Flags = 0x40100;
  local_a4.nCopies = 1;
  local_a4.nFromPage = 0xffff;
  local_a4.nToPage = 0xffff;
  local_a4.nMinPage = 1;
  local_a4.nMaxPage = 0xffff;
  BVar2 = PrintDlgA(&local_a4);
  if (BVar2 == 0) {
    return 0xffffffff;
  }
  if (local_a4.hDevMode != (HGLOBAL)0x0) {
    GlobalFree(local_a4.hDevMode);
  }
  if (local_a4.hDevNames != (HGLOBAL)0x0) {
    GlobalFree(local_a4.hDevNames);
  }
  uVar3 = GetDeviceCaps(local_a4.hDC,0x26);
  if ((uVar3 & 0xa01) == 0) {
    DeleteDC(local_a4.hDC);
    MessageBoxA((HWND)**(undefined4 **)(ViewerCallbacks + 0x7bc),
                s_Printer_cannot_display_bitmaps__1001bb84,s_Device_Error_1001bba4,0);
    return 0xffffffff;
  }
  iVar11 = GetDeviceCaps(local_a4.hDC,0xc);
  local_48 = GetDeviceCaps(local_a4.hDC,0xe);
  local_48 = iVar11 * local_48;
  DAT_1003c9a0 = 1;
  iVar11 = SetAbortProc(local_a4.hDC,FUN_10014790);
  if (iVar11 < 0) {
    DeleteDC(local_a4.hDC);
    MessageBoxA((HWND)**(undefined4 **)(ViewerCallbacks + 0x7bc),
                s_Error_Occurred_in_Setting_Abort_P_1001bb48,s_Superscape_1001bb78,0);
    return 0xffffffff;
  }
  dwInitParam = 0;
  pcVar18 = FUN_10014810;
  hWndParent = GetFocus();
  DAT_1003c580 = CreateDialogParamA(DAT_1001bbe0,(LPCSTR)0x65,hWndParent,pcVar18,dwInitParam);
  if (DAT_1003c580 == (HWND)0x0) {
    DeleteDC(local_a4.hDC);
    MessageBoxA((HWND)**(undefined4 **)(ViewerCallbacks + 0x7bc),
                s_Error_Occurred_in_Creating_Dialo_1001bb20,s_Superscape_1001bb78,0);
    return 0xffffffff;
  }
  EnableWindow((HWND)**(undefined4 **)(ViewerCallbacks + 0x7bc),0);
  local_38.cbSize = 0x14;
  local_38.lpszDocName = s_LegoCAD_Printing_1001bb0c;
  local_38.lpszOutput = (LPCSTR)0x0;
  local_38.lpszDatatype = (LPCSTR)0x0;
  local_38.fwType = 0;
  iVar11 = StartDocA(local_a4.hDC,&local_38);
  if ((iVar11 == -1) || (iVar11 = StartPage(local_a4.hDC), iVar11 < 1)) {
LAB_10014707:
    pcVar18 = DeleteDC_exref;
  }
  else {
    iVar11 = 0x58;
    pHVar4 = GetDC((HWND)0x0);
    local_c = GetDeviceCaps(pHVar4,iVar11);
    iVar11 = 0x5a;
    local_10 = (HDC)(float)local_c;
    pHVar4 = GetDC((HWND)0x0);
    local_c = GetDeviceCaps(pHVar4,iVar11);
    local_20 = (float)local_c;
    local_c = GetDeviceCaps(local_a4.hDC,0x58);
    local_1c = (float)local_c;
    local_c = GetDeviceCaps(local_a4.hDC,0x5a);
    local_14 = (float)local_c;
    if ((float)local_10 <= local_1c) {
      local_10 = (HDC)(local_1c / (float)local_10);
    }
    else {
      local_10 = (HDC)((float)local_10 / local_1c);
    }
    if (local_20 <= local_14) {
      local_18 = local_14 / local_20;
    }
    else {
      local_18 = local_20 / local_14;
    }
    iVar11 = *(int *)(param_1 + 4);
    param_1 = *(int *)(param_1 + 8);
    if (param_1 < 0) {
      param_1 = -param_1;
    }
    local_20 = (float)iVar11;
    iVar5 = GetDeviceCaps(local_a4.hDC,8);
    local_44 = iVar5;
    local_24 = (byte *)GetDeviceCaps(local_a4.hDC,10);
    local_c = iVar5 * param_1;
    local_3c = iVar5;
    lVar17 = ftol(((float10)local_c * (float10)local_18) /
                  ((float10)(int)local_20 * (float10)(float)local_10));
    local_40 = (byte *)lVar17;
    if ((int)local_24 < (int)local_40) {
      local_40 = local_24;
      local_c = (int)local_24 * iVar11;
      lVar17 = ftol(((float10)local_c * (float10)(float)local_10) /
                    ((float10)param_1 * (float10)local_18));
      iVar5 = (int)lVar17;
      local_3c = iVar5;
    }
    pbVar15 = local_40;
    lVar17 = ftol((float10)local_3c * (float10)0.5);
    local_c = local_44 / 2 - (int)lVar17;
    lVar17 = ftol((float10)(int)local_40 * (float10)0.5);
    local_44 = (int)local_24 / 2 - (int)lVar17;
    local_10 = CreateCompatibleDC(local_a4.hDC);
    if (local_48 == 1) {
      local_f8.bmiHeader.biPlanes = 1;
      local_f8.bmiHeader.biBitCount = 1;
      local_ca = 0xff;
      local_f8.bmiHeader.biHeight = -(int)pbVar15;
      local_cb = 0xff;
      local_cc = 0xff;
      local_f8.bmiHeader.biSize = 0x28;
      local_f8.bmiHeader.biCompression = 0;
      local_f8.bmiHeader.biSizeImage = 0;
      local_f8.bmiHeader.biXPelsPerMeter = 0;
      local_f8.bmiHeader.biYPelsPerMeter = 0;
      local_f8.bmiHeader.biClrUsed = 2;
      local_f8.bmiHeader.biClrImportant = 0;
      local_f8.bmiColors[0].rgbRed = '\0';
      local_f8.bmiColors[0].rgbGreen = '\0';
      local_f8.bmiColors[0].rgbBlue = '\0';
      local_f8.bmiHeader.biWidth = iVar5;
      local_b4 = CreateDIBSection((HDC)0x0,&local_f8,0,&local_ac,(HANDLE)0x0,0);
      SelectObject(local_10,local_b4);
      lVar17 = ftol((float10)local_1c);
      local_18 = (float)lVar17;
      lVar17 = ftol((float10)local_14);
      iVar5 = iVar5 * 0x100;
      iVar14 = (int)pbVar15 * 0x100;
      local_60 = (((iVar5 * param_1) / iVar11) * (int)lVar17) / (int)local_18;
      if (iVar14 < local_60) {
        iVar5 = (((iVar14 * iVar11) / param_1) * (int)local_18) / (int)lVar17;
        local_60 = iVar14;
      }
      local_4c = iVar5 / iVar11;
      local_60 = local_60 / param_1;
      if (0x1000 < local_4c) {
        local_4c = 0x1000;
      }
      if (0x1000 < local_60) {
        local_60 = 0x1000;
      }
      if ((local_1c < 250.0) || (local_14 < 250.0)) {
        local_14 = 5.60519e-45;
        local_1c = 5.60519e-45;
        iVar11 = 4;
        puVar7 = (undefined1 *)0x4;
      }
      else {
        puVar7 = (undefined1 *)0x8;
        iVar11 = 8;
        local_14 = 1.12104e-44;
        local_1c = 1.12104e-44;
      }
      local_c0 = (int)puVar7 * iVar11;
      FUN_10014850((undefined4 *)&DAT_1003bd80,iVar11,puVar7);
      puVar12 = &DAT_1003c5a0;
      puVar8 = &DAT_1003bd80;
      iVar11 = (int)puVar7 * iVar11 + 1;
      do {
        *puVar12 = puVar8;
        puVar8 = puVar8 + 8;
        puVar12 = puVar12 + 1;
        iVar11 = iVar11 + -1;
      } while (iVar11 != 0);
      local_24 = local_ac;
      local_58 = ((int)(local_3c + (local_3c >> 0x1f & 7U)) >> 3) + 3U & 0xfffffffc;
      for (uVar3 = local_58 * (int)local_40 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
        local_ac[0] = 0;
        local_ac[1] = 0;
        local_ac[2] = 0;
        local_ac[3] = 0;
        local_ac = local_ac + 4;
      }
      for (iVar11 = 0; iVar11 != 0; iVar11 = iVar11 + -1) {
        *local_ac = 0;
        local_ac = local_ac + 1;
      }
      iVar5 = 0;
      local_50 = param_3;
      iVar11 = -local_60;
      local_5c = 0;
      local_48 = 0;
      if (0 < param_1) {
        while( true ) {
          iVar11 = (iVar5 >> 8) - (iVar11 >> 8);
          local_b0 = iVar5 + local_60;
          local_bc = iVar5;
          if (iVar11 != 0) {
            iVar5 = 0;
            iVar14 = -local_4c;
            uVar3 = 0;
            local_54 = 0;
            pbVar15 = local_24;
            if (0 < (int)local_20) {
              while( true ) {
                fVar13 = (float)((iVar5 >> 8) - (iVar14 >> 8));
                local_c8 = iVar5 + local_4c;
                local_c4 = iVar5;
                local_18 = fVar13;
                if (fVar13 != 0.0) {
                  uVar9 = FUN_10014aa0((uint)*(byte *)(local_54 + local_50),local_c0);
                  iVar14 = (&DAT_1003c5a0)[uVar9];
                  iVar5 = (int)fVar13 + -1;
                  uVar9 = 0x80000000;
                  if (0 < iVar5) {
                    do {
                      uVar9 = (int)uVar9 >> 1;
                      iVar5 = iVar5 + -1;
                    } while (iVar5 != 0);
                  }
                  if (0 < iVar11) {
                    cVar1 = (char)uVar3;
                    local_b8 = uVar9 >> (cVar1 + 0x18U & 0x1f);
                    uVar10 = local_5c;
                    local_a8 = iVar11;
                    do {
                      *pbVar15 = *pbVar15 | *(byte *)(uVar10 + iVar14) & (byte)local_b8;
                      if ((8 < (int)(uVar3 + (int)local_18)) &&
                         (pbVar15[1] = pbVar15[1] |
                                       (byte)(uVar9 >> (cVar1 + 0x10U & 0x1f)) &
                                       *(byte *)(uVar10 + iVar14),
                         0x10 < (int)(uVar3 + (int)local_18))) {
                        pbVar15[2] = pbVar15[2] |
                                     (byte)(uVar9 >> (cVar1 + 8U & 0x1f)) &
                                     *(byte *)(uVar10 + iVar14);
                      }
                      uVar10 = (int)local_14 - 1U & uVar10 + 1;
                      pbVar15 = pbVar15 + local_58;
                      local_a8 = local_a8 + -1;
                      fVar13 = local_18;
                    } while (local_a8 != 0);
                  }
                  pbVar15 = pbVar15 + (((int)(uVar3 + (int)fVar13) >> 3) - local_58 * iVar11);
                  uVar3 = uVar3 + (int)fVar13 & (int)local_1c - 1U;
                }
                local_54 = local_54 + 1;
                if ((int)local_20 <= local_54) break;
                iVar5 = local_c8;
                iVar14 = local_c4;
              }
            }
            if (DAT_1003c9a0 == 0) goto LAB_100146ca;
            local_5c = local_5c + iVar11 & (int)local_14 - 1U;
            local_50 = local_50 + ((int)local_20 + 3U & 0xfffffffc);
            local_24 = local_24 + local_58 * iVar11;
          }
          local_48 = local_48 + 1;
          if (param_1 <= local_48) break;
          iVar11 = local_bc;
          iVar5 = local_b0;
        }
      }
      if (DAT_1003c9a0 != 0) {
        BitBlt(local_a4.hDC,local_c,local_44,local_3c,(int)local_40,local_10,0,0,0xcc0020);
      }
LAB_100146ca:
      DeleteObject(local_b4);
    }
    else {
      pvVar6 = SelectObject(local_10,param_2);
      if (pvVar6 == (HGDIOBJ)0x0) goto LAB_10014707;
      SetStretchBltMode(local_a4.hDC,3);
      StretchBlt(local_a4.hDC,local_c,local_44,iVar5,(int)pbVar15,local_10,0,0,iVar11,param_1,
                 0xcc0020);
    }
    pcVar18 = DeleteDC_exref;
    DeleteDC(local_10);
    iVar11 = EndPage(local_a4.hDC);
    if ((0 < iVar11) && (iVar11 = EndDoc(local_a4.hDC), 0 < iVar11)) {
      EnableWindow((HWND)**(undefined4 **)(ViewerCallbacks + 0x7bc),1);
      DestroyWindow(DAT_1003c580);
      DeleteDC(local_a4.hDC);
      return 0;
    }
  }
  EnableWindow((HWND)**(undefined4 **)(ViewerCallbacks + 0x7bc),1);
  DestroyWindow(DAT_1003c580);
  (*pcVar18)(local_a4.hDC);
  return 0xffffffff;
}

/* 10014790  FUN_10014790  (code operand) */
undefined4 FUN_10014790(void)

{
  int iVar1;
  BOOL BVar2;
  tagMSG local_1c;
  
  iVar1 = PeekMessageA(&local_1c,(HWND)0x0,0,0,1);
  while (iVar1 != 0) {
    BVar2 = IsDialogMessageA(DAT_1003c580,&local_1c);
    if (BVar2 == 0) {
      TranslateMessage(&local_1c);
      DispatchMessageA(&local_1c);
    }
    iVar1 = PeekMessageA(&local_1c,(HWND)0x0,0,0,1);
  }
  return DAT_1003c9a0;
}

/* 10014810  FUN_10014810  (code operand) */
undefined4 FUN_10014810(HWND param_1,int param_2)

{
  if (param_2 == 0x110) {
    SetFocus(param_1);
    return 1;
  }
  if (param_2 == 0x111) {
    DAT_1003c9a0 = 0;
    return 1;
  }
  return 0;
}

/* 10014850  FUN_10014850  (call target) */
void __cdecl FUN_10014850(undefined4 *param_1,int param_2,undefined1 *param_3)

{
  byte *pbVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined4 *puVar4;
  uint uVar5;
  undefined1 *puVar6;
  int iVar7;
  int iVar8;
  undefined1 local_50 [16];
  undefined1 local_40 [64];
  
  puVar2 = param_3;
  if ((param_2 == 8) && (param_3 == (undefined1 *)0x8)) {
    param_3 = local_40;
  }
  else {
    param_3 = local_50;
  }
  if (0 < (int)puVar2) {
    puVar4 = param_1;
    for (uVar5 = (uint)puVar2 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
      *puVar4 = 0;
      puVar4 = puVar4 + 1;
    }
    for (uVar5 = (uint)puVar2 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
      *(undefined1 *)puVar4 = 0;
      puVar4 = (undefined4 *)((int)puVar4 + 1);
    }
  }
  iVar8 = 1;
  iVar3 = (int)puVar2 * param_2;
  if (0 < iVar3) {
    do {
      if (0 < (int)puVar2) {
        puVar4 = param_1 + iVar8 * 2;
        puVar6 = puVar2;
        do {
          *(undefined1 *)puVar4 = *(undefined1 *)(puVar4 + -2);
          puVar4 = (undefined4 *)((int)puVar4 + 1);
          puVar6 = puVar6 + -1;
        } while (puVar6 != (undefined1 *)0x0);
      }
      iVar7 = 0;
      if (0 < iVar3) {
        do {
          if ((char)param_3[iVar7] == iVar8) {
            pbVar1 = (byte *)(iVar7 / (int)puVar2 + iVar8 * 8 + (int)param_1);
            *pbVar1 = *pbVar1 | '\x01' << ((byte)(iVar7 % param_2) & 0x1f);
            break;
          }
          iVar7 = iVar7 + 1;
        } while (iVar7 < iVar3);
      }
      iVar8 = iVar8 + 1;
    } while (iVar8 <= iVar3);
  }
  return;
}

/* 10014aa0  FUN_10014aa0  (call target) */
uint __cdecl FUN_10014aa0(uint param_1,uint param_2)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  uint local_4;
  
  iVar2 = param_1 * 3;
  iVar1 = **(int **)(ViewerCallbacks + 0x290);
  param_1 = (uint)*(byte *)(iVar2 + iVar1);
  local_4 = (uint)*(byte *)(iVar2 + 1 + iVar1);
  uVar3 = (int)(((uint)*(byte *)(iVar2 + 2 + iVar1) + (local_4 + param_1 * 2) * 3) * (param_2 + 1))
          / 0x9f6;
  if ((int)param_2 < (int)(uVar3 & 0xffff)) {
    uVar3 = param_2;
  }
  return uVar3 & 0xffff;
}

/* 10014b20  Shadow  (registered) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void Shadow(void)

{
  uint uVar1;
  int iVar2;
  
  DAT_1001bbf0 = 1;
  uVar1 = PopScl(0);
  iVar2 = PopScl(1);
  if ((short)iVar2 == 0) {
    if ((uVar1 & 4) != 0) {
      DAT_1003b998 = 0;
      DAT_1003b9b0 = 0;
    }
    _DAT_1001bbb8 = uVar1 & 3;
  }
  DAT_1001bbf0 = 0;
  return;
}

/* 10014b80  PreparePlayShadows  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void PreparePlayShadows(void)

{
  void *pvVar1;
  void *pvVar2;
  int *piVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int *piVar9;
  undefined4 *puVar10;
  undefined4 *puVar11;
  undefined1 local_1e [2];
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int *local_8;
  int local_4;
  
  DAT_1003b9b0 = 0;
  FindShadowCasters(**(int **)(ViewerCallbacks + 0x1c8) + 0x100);
  DAT_1003b998 = 0;
  local_c = 0;
  if (0 < DAT_1003b9b0) {
    local_8 = &DAT_1003ba68;
    do {
      piVar9 = local_8;
      pvVar1 = GetObjectRecord((short)local_8[-2],0);
      iVar7 = DAT_1003b998;
      if (pvVar1 == (void *)0x0) {
        *piVar9 = 0;
        piVar9[-1] = 0;
      }
      else {
        piVar9[-1] = DAT_1003b998;
        local_14 = 0;
        local_18 = 0;
        local_1c = 0;
        pvVar2 = GetObjectRecord((short)piVar9[-2],3);
        if (pvVar2 != (void *)0x0) {
          local_1c = *(int *)((int)pvVar2 + 0x12);
          local_18 = *(int *)((int)pvVar2 + 0x16);
          local_14 = *(int *)((int)pvVar2 + 0x1a);
        }
        AbsolutePosition(&local_1c,&local_18,&local_14,
                         CONCAT22((short)((uint)local_1e >> 0x10),*(undefined2 *)((int)pvVar1 + 6)),
                         0,local_1e,local_1e,local_1e);
        _DAT_1003ba40 = (float)local_1c;
        _DAT_1003ba44 = (float)local_18;
        _DAT_1003ba48 = (float)local_14;
        CollectShadowFootprints((int)pvVar1);
        iVar8 = iVar7 * 0x44;
        local_10 = iVar7;
        if (iVar7 < DAT_1003b998) {
          piVar3 = (int *)(DAT_1003b9ac + 4 + iVar8);
          do {
            iVar4 = 0;
            if (0 < *piVar3) {
              iVar6 = 0;
              do {
                *(int *)(iVar6 + 4 + piVar3[2]) = *(int *)((int)pvVar1 + 0x1e) >> 1;
                iVar4 = iVar4 + 1;
                iVar6 = iVar6 + 0xc;
              } while (iVar4 < *piVar3);
              piVar9 = local_8;
            }
            iVar4 = *(int *)((int)pvVar1 + 0x1e) >> 1;
            piVar3[0xb] = iVar4;
            piVar3[0xe] = iVar4;
            local_10 = local_10 + 1;
            piVar3 = piVar3 + 0x11;
          } while (local_10 < DAT_1003b998);
        }
        local_4 = iVar8;
        MergeShadowFootprints(iVar7);
        iVar4 = DAT_1003b998;
        if (iVar7 < DAT_1003b998) {
          piVar3 = (int *)(DAT_1003b9ac + 4 + iVar8);
          do {
            if ((*(byte *)((int)piVar3 + -2) & 2) == 0) {
              puVar10 = (undefined4 *)piVar3[2];
              puVar11 = (undefined4 *)piVar3[2] + *piVar3 * 3;
              for (uVar5 = (uint)(*piVar3 * 0xc) >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
                *puVar11 = *puVar10;
                puVar10 = puVar10 + 1;
                puVar11 = puVar11 + 1;
              }
              for (iVar8 = 0; iVar8 != 0; iVar8 = iVar8 + -1) {
                *(undefined1 *)puVar11 = *(undefined1 *)puVar10;
                puVar10 = (undefined4 *)((int)puVar10 + 1);
                puVar11 = (undefined4 *)((int)puVar11 + 1);
              }
              iVar4 = DAT_1003b998;
            }
            piVar3 = piVar3 + 0x11;
            iVar7 = iVar7 + 1;
          } while (iVar7 < iVar4);
        }
        *piVar9 = iVar4;
      }
      local_c = local_c + 1;
      local_8 = piVar9 + 9;
    } while (local_c < DAT_1003b9b0);
  }
  return;
}

/* 10014d70  ProjectShadowFaces  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void ProjectShadowFaces(void)

{
  bool bVar1;
  void *pvVar2;
  int *piVar3;
  undefined2 *puVar4;
  uint uVar5;
  int iVar6;
  int *piVar7;
  uint *puVar8;
  int iVar9;
  int *piVar10;
  longlong lVar11;
  undefined1 local_26 [2];
  void *local_24;
  int local_20;
  int local_1c;
  int *local_18;
  int local_14;
  short *local_10;
  int local_c;
  int local_8;
  int local_4;
  
  if (((((DAT_1001bce8 & 2) != 0) && ((DAT_1001bbb8 & 3) != 0)) && (0 < DAT_1003b998)) &&
     (local_10 = (short *)**(int **)(ViewerCallbacks + 0x2d4), local_10 != (short *)0x0)) {
    if (PlayMode == 1) {
      local_1c = 0;
      if (0 < DAT_1003b9b0) {
        local_18 = &DAT_1003ba64;
        do {
          piVar3 = local_18;
          DAT_1003ba34 = (short)local_18[-1];
          iVar6 = *local_18;
          iVar9 = local_18[1];
          pvVar2 = GetObjectRecord(DAT_1003ba34,3);
          local_24 = pvVar2;
          if (iVar6 < iVar9) {
            puVar8 = (uint *)(DAT_1003b9ac + iVar6 * 0x44 + 4);
            local_20 = iVar9 - iVar6;
            do {
              if ((*(byte *)((int)puVar8 + -2) & 2) == 0) {
                piVar3 = (int *)puVar8[2];
                piVar7 = piVar3 + *puVar8 * 3;
                piVar10 = piVar3;
                for (uVar5 = *puVar8 * 0xc >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
                  *piVar10 = *piVar7;
                  piVar7 = piVar7 + 1;
                  piVar10 = piVar10 + 1;
                }
                for (iVar6 = 0; iVar6 != 0; iVar6 = iVar6 + -1) {
                  *(char *)piVar10 = (char)*piVar7;
                  piVar7 = (int *)((int)piVar7 + 1);
                  piVar10 = (int *)((int)piVar10 + 1);
                }
                iVar6 = 0;
                if (0 < (int)*puVar8) {
                  piVar7 = piVar3 + 1;
                  while( true ) {
                    if (pvVar2 != (void *)0x0) {
                      iVar9 = *piVar7;
                      *piVar3 = *piVar3 + *(int *)((int)pvVar2 + 0x12);
                      *piVar7 = iVar9 + *(int *)((int)pvVar2 + 0x16);
                      piVar7[1] = piVar7[1] + *(int *)((int)pvVar2 + 0x1a);
                    }
                    AbsolutePosition(piVar3,piVar7,piVar7 + 1,
                                     CONCAT22((short)((uint)local_26 >> 0x10),DAT_1003ba34),0,
                                     local_26,local_26,local_26);
                    piVar3 = piVar3 + 3;
                    piVar7 = piVar7 + 3;
                    iVar6 = iVar6 + 1;
                    if ((int)*puVar8 <= iVar6) break;
                    pvVar2 = local_24;
                  }
                }
                uVar5 = *puVar8;
                if ((2 < (int)uVar5) &&
                   (piVar3 = (int *)puVar8[2],
                   (piVar3[6] - piVar3[3]) * (piVar3[2] - piVar3[5]) -
                   (*piVar3 - piVar3[3]) * (piVar3[8] - piVar3[5]) < 0)) {
                  iVar6 = 0;
                  piVar7 = piVar3 + uVar5 * 3 + -3;
                  if (0 < (int)(uVar5 & 0xfffffffe)) {
                    do {
                      local_c = *piVar3;
                      local_8 = piVar3[1];
                      local_4 = piVar3[2];
                      *piVar3 = *piVar7;
                      piVar3[1] = piVar7[1];
                      piVar3[2] = piVar7[2];
                      iVar6 = iVar6 + 1;
                      *piVar7 = local_c;
                      piVar7[1] = local_8;
                      piVar7[2] = local_4;
                      piVar3 = piVar3 + 3;
                      piVar7 = piVar7 + -3;
                    } while (iVar6 < (int)*puVar8 >> 1);
                  }
                }
                uVar5 = *puVar8;
                iVar6 = 0;
                if (0 < (int)uVar5) {
                  iVar9 = 0;
                  do {
                    piVar7 = (int *)puVar8[2];
                    piVar3 = piVar7;
                    if (iVar6 != uVar5 - 1) {
                      piVar3 = (int *)((int)piVar7 + iVar9 + 0xc);
                    }
                    *(float *)(iVar9 + puVar8[3]) =
                         (float)(piVar3[2] - *(int *)((int)piVar7 + iVar9 + 8));
                    *(undefined4 *)(iVar9 + 4 + puVar8[3]) = 0;
                    local_14 = *piVar3 - *(int *)((int)piVar7 + iVar9);
                    iVar6 = iVar6 + 1;
                    *(float *)(iVar9 + 8 + puVar8[3]) = -(float)local_14;
                    uVar5 = *puVar8;
                    iVar9 = iVar9 + 0xc;
                  } while (iVar6 < (int)uVar5);
                }
                ShadowBounds(*puVar8,(int *)puVar8[2],(int *)(puVar8 + 4),(int *)(puVar8 + 7));
                puVar8[8] = 0xfffffff6;
                pvVar2 = local_24;
                piVar3 = local_18;
              }
              puVar8 = puVar8 + 0x11;
              local_20 = local_20 + -1;
            } while (local_20 != 0);
          }
          local_1c = local_1c + 1;
          local_18 = piVar3 + 9;
        } while (local_1c < DAT_1003b9b0);
      }
      _DAT_1003ba48 = 0.0;
      _DAT_1003ba44 = 0.0;
      _DAT_1003ba40 = 0.0;
      puVar4 = &DAT_1003ba60;
      iVar6 = DAT_1003b9b0;
    }
    else {
      if (DAT_1003ba34 < 1) {
        return;
      }
      pvVar2 = GetObjectRecord(DAT_1003ba34,0);
      if (pvVar2 == (void *)0x0) {
        return;
      }
      _DAT_1003ba40 = (float)*(int *)((int)pvVar2 + 0x26);
      iVar6 = 0;
      _DAT_1003ba44 = (float)*(int *)((int)pvVar2 + 0x2a);
      _DAT_1003ba48 = (float)*(int *)((int)pvVar2 + 0x2e);
      if (0 < DAT_1003b998) {
        piVar3 = (int *)(DAT_1003b9ac + 0x2c);
        do {
          if ((*(byte *)((int)piVar3 + -0x2a) & 2) == 0) {
            lVar11 = ftol((float10)_DAT_1003ba40);
            piVar3[-6] = (int)lVar11 + *piVar3;
            lVar11 = ftol((float10)_DAT_1003ba40);
            piVar3[-3] = piVar3[3] + (int)lVar11;
            lVar11 = ftol((float10)_DAT_1003ba48);
            piVar3[-4] = piVar3[2] + (int)lVar11;
            lVar11 = ftol((float10)_DAT_1003ba48);
            iVar9 = piVar3[1];
            piVar3[-1] = piVar3[5] + (int)lVar11;
            lVar11 = ftol((float10)_DAT_1003ba44);
            piVar3[-5] = (int)lVar11 + iVar9;
            if (iVar9 == piVar3[4]) {
              piVar3[-2] = -10;
            }
            else {
              lVar11 = ftol((float10)_DAT_1003ba44);
              piVar3[-2] = (int)lVar11 + piVar3[4];
            }
          }
          piVar3 = piVar3 + 0x11;
          iVar6 = iVar6 + 1;
        } while (iVar6 < DAT_1003b998);
      }
      iVar6 = 1;
      DAT_1003bd44 = 0;
      puVar4 = (undefined2 *)&DAT_1003bd40;
      DAT_1003bd48 = DAT_1003b998;
    }
    if ((DAT_1001bbb8 & 1) != 0) {
      if (0 < iVar6) {
        piVar3 = (int *)(puVar4 + 0xc);
        do {
          iVar9 = piVar3[-5];
          bVar1 = true;
          if (iVar9 < piVar3[-4]) {
            piVar7 = (int *)(DAT_1003b9ac + iVar9 * 0x44 + 0x20);
            iVar9 = piVar3[-4] - iVar9;
            do {
              if ((*(byte *)((int)piVar7 + -0x1e) & 2) == 0) {
                if (bVar1) {
                  piVar3[-3] = piVar7[-3];
                  piVar3[-2] = piVar7[-2];
                  piVar3[-1] = piVar7[-1];
                  *piVar3 = *piVar7;
                  piVar3[1] = piVar7[1];
                  piVar3[2] = piVar7[2];
                  bVar1 = false;
                }
                else {
                  if (*piVar7 < *piVar3) {
                    *piVar3 = *piVar7;
                  }
                  if (piVar3[-3] < piVar7[-3]) {
                    piVar3[-3] = piVar7[-3];
                  }
                  if (piVar7[1] < piVar3[1]) {
                    piVar3[1] = piVar7[1];
                  }
                  if (piVar3[-2] < piVar7[-2]) {
                    piVar3[-2] = piVar7[-2];
                  }
                  if (piVar7[2] < piVar3[2]) {
                    piVar3[2] = piVar7[2];
                  }
                  if (piVar3[-1] < piVar7[-1]) {
                    piVar3[-1] = piVar7[-1];
                  }
                }
              }
              piVar7 = piVar7 + 0x11;
              iVar9 = iVar9 + -1;
            } while (iVar9 != 0);
          }
          piVar3 = piVar3 + 9;
          iVar6 = iVar6 + -1;
        } while (iVar6 != 0);
      }
      iVar6 = *(int *)(*(int *)(ViewerCallbacks + 0x330) + **(short **)(ViewerCallbacks + 0x5b4) * 4
                      );
      _DAT_1003ba4c = *(undefined4 *)(*(int *)(iVar6 + 0x1c) + *(short *)(iVar6 + 0x1a) * 4);
      DAT_1003c9cc = 0;
      BuildViewMatrix();
      DAT_1003bd30 = FUN_1000e490();
      VisitShadowReceivers(local_10,0);
    }
  }
  return;
}

/* 10015250  VisitShadowReceivers  (inferred) */
void __cdecl VisitShadowReceivers(short *param_1,int param_2)

{
  short sVar1;
  int iVar2;
  undefined2 *puVar3;
  int *piVar4;
  int iVar5;
  short sVar6;
  undefined1 *puVar7;
  short *psVar8;
  int iVar9;
  undefined1 local_61e [2];
  void *local_61c;
  int local_618;
  int local_614;
  int local_610;
  int local_60c;
  int local_608;
  int local_604;
  int local_600;
  undefined1 local_5fc [1532];
  
  if (param_1 != (short *)0x0) {
    iVar9 = DAT_1003b998;
    iVar5 = DAT_1003b9e8;
    do {
      if (*param_1 != 0) {
        return;
      }
      sVar1 = param_1[2];
      iVar2 = 0;
      sVar6 = sVar1;
      if (0 < iVar5) {
        psVar8 = DAT_1003b9d8;
        do {
          if (*psVar8 == sVar1) {
            sVar6 = DAT_1003b9d8[iVar2 * 2 + 1];
            break;
          }
          iVar2 = iVar2 + 1;
          psVar8 = psVar8 + 2;
        } while (iVar2 < iVar5);
      }
      iVar2 = 0;
      if (0 < iVar9) {
        psVar8 = DAT_1003b9ac;
        do {
          if (sVar6 == *psVar8) break;
          iVar2 = iVar2 + 1;
          psVar8 = psVar8 + 0x22;
        } while (iVar2 < iVar9);
      }
      if (iVar2 == iVar9) {
        local_61c = GetObjectRecord(sVar1,0);
        if (local_61c != (void *)0x0) {
          iVar9 = 0;
          puVar7 = local_5fc;
          do {
            FUN_100012d0(CONCAT22((short)((uint)local_61c >> 0x10),
                                  *(undefined2 *)((int)local_61c + 6)),iVar9,puVar7 + -4,puVar7,
                         puVar7 + 4);
            AbsolutePosition(puVar7 + -4,puVar7,puVar7 + 4,
                             CONCAT22((short)((uint)local_61e >> 0x10),
                                      *(undefined2 *)((int)local_61c + 6)),0,local_61e,local_61e,
                             local_61e);
            puVar7 = puVar7 + 0xc;
            iVar9 = iVar9 + 1;
          } while (iVar9 < 8);
          ShadowBounds(8,&local_600,&local_60c,&local_618);
          iVar9 = 1;
          if (PlayMode == 1) {
            puVar3 = &DAT_1003ba60;
            iVar9 = DAT_1003b9b0;
          }
          else {
            puVar3 = (undefined2 *)&DAT_1003bd40;
          }
          iVar5 = 0;
          if (0 < iVar9) {
            piVar4 = (int *)(puVar3 + 0xc);
            do {
              if ((((local_618 < piVar4[-3]) && (*piVar4 < local_60c)) && (local_614 < piVar4[-2]))
                 && (((piVar4[1] < local_608 && (local_610 < piVar4[-1])) && (piVar4[2] < local_604)
                     ))) break;
              piVar4 = piVar4 + 9;
              iVar5 = iVar5 + 1;
            } while (iVar5 < iVar9);
          }
          if (iVar5 < iVar9) {
            psVar8 = (short *)((uint)(ushort)param_1[1] + (int)param_1);
            sVar1 = *psVar8;
            while (sVar1 != -1) {
              if (sVar1 == 8) {
                ShadeReceiverFaces((undefined4 *)param_1,(int)psVar8,param_2);
              }
              psVar8 = (short *)((int)psVar8 + (uint)(ushort)psVar8[1]);
              sVar1 = *psVar8;
            }
            if (*(short **)(param_1 + 9) != (short *)0x0) {
              VisitShadowReceivers(*(short **)(param_1 + 9),(int)param_1);
            }
          }
        }
        iVar9 = DAT_1003b998;
        iVar5 = DAT_1003b9e8;
      }
      param_1 = *(short **)(param_1 + 5);
    } while (param_1 != (short *)0x0);
  }
  return;
}

/* 10015440  ShadeReceiverFaces  (inferred) */
void __cdecl ShadeReceiverFaces(undefined4 *param_1,int param_2,int param_3)

{
  int iVar1;
  ushort uVar2;
  short *psVar3;
  int iVar4;
  int iVar5;
  short sVar6;
  uint *puVar7;
  int iVar8;
  int extraout_EDX;
  byte *pbVar9;
  uint uVar10;
  short *psVar11;
  uint uVar12;
  int *piVar13;
  float *pfVar14;
  byte *local_c8c;
  short *local_c88;
  undefined1 local_c82 [2];
  uint local_c80;
  uint local_c7c;
  ushort *local_c78;
  short *local_c74;
  int local_c70;
  int local_c6c;
  int local_c68;
  int local_c64;
  uint local_c60;
  void *local_c5c;
  int local_c58;
  int local_c54;
  uint local_c50;
  short *local_c4c;
  int local_c48 [6];
  int local_c30;
  int local_c2c;
  int local_c28;
  float local_648 [402];
  
  pbVar9 = (byte *)0x0;
  psVar11 = (short *)0x0;
  local_c74 = (short *)0x0;
  local_c8c = (byte *)0x0;
  local_c5c = GetObjectRecord(*(short *)(param_1 + 1),0);
  if (local_c5c != (void *)0x0) {
    uVar12 = 0xffffffff;
    psVar3 = (short *)(**(int **)(ViewerCallbacks + 0x1cc) + 0x100);
    sVar6 = *psVar3;
    uVar10 = local_c7c;
    if (sVar6 != -1) {
      if (sVar6 == -1) goto LAB_100154d8;
      do {
        do {
          if (uVar12 == *(ushort *)((int)local_c5c + 0x36)) {
            if (sVar6 == 1) {
              psVar11 = psVar3 + 3;
            }
            else if (sVar6 == 2) {
              pbVar9 = (byte *)(psVar3 + 3);
              uVar10 = (uint)(ushort)psVar3[2];
            }
          }
          psVar3 = (short *)((int)psVar3 + (uint)(ushort)psVar3[1]);
          sVar6 = *psVar3;
        } while (sVar6 != -1);
LAB_100154d8:
        if (uVar12 == *(ushort *)((int)local_c5c + 0x36)) break;
        sVar6 = psVar3[1];
        psVar3 = psVar3 + 1;
        uVar12 = uVar12 + 1;
      } while (sVar6 != -1);
      local_c8c = pbVar9;
      local_c74 = psVar11;
    }
    if ((local_c8c != (byte *)0x0) && (psVar11 != (short *)0x0)) {
      local_c6c = 0;
      if (0 < (int)uVar10) {
        local_c4c = (short *)(param_2 + 6);
        local_c7c = uVar10;
        do {
          local_c88 = local_c4c;
          iVar8 = 0;
          if (*(ushort *)(param_2 + 4) != 0) {
LAB_10015550:
            if ((*local_c88 != *(short *)(local_c8c + 2)) ||
               ((*(byte *)(local_c88 + 1) & 0x10) != 0)) goto LAB_1001555b;
            uVar10 = (uint)*local_c8c;
            local_c80 = uVar10;
            if (uVar10 != 0) {
              piVar13 = local_c48 + 1;
              local_c78 = (ushort *)(local_c8c + 4);
              while( true ) {
                uVar2 = *local_c78;
                local_c78 = local_c78 + 1;
                if ((uVar2 & 0x8000) == 0) {
                  iVar8 = (int)(short)uVar2;
                  uVar12 = CONCAT22((short)((uint)local_c74 >> 0x10),local_c74[iVar8 * 2]);
                }
                else {
                  uVar12 = (uint)(ushort)local_c74[(uVar2 & 0x7fff) * 2 + 1];
                }
                FUN_100012d0(CONCAT22((short)((uint)iVar8 >> 0x10),
                                      *(undefined2 *)((int)local_c5c + 6)),uVar12,piVar13 + -1,
                             piVar13,piVar13 + 1);
                AbsolutePosition(piVar13 + -1,piVar13,piVar13 + 1,
                                 CONCAT22((short)((uint)local_c82 >> 0x10),
                                          *(undefined2 *)((int)local_c5c + 6)),0,local_c82,local_c82
                                 ,local_c82);
                piVar13 = piVar13 + 3;
                uVar10 = uVar10 - 1;
                if (uVar10 == 0) break;
                iVar8 = extraout_EDX;
              }
            }
            ShadowBounds(local_c80,local_c48,&local_c58,&local_c68);
            local_c78 = (ushort *)0x0;
            if (0 < DAT_1003b998) {
              local_c70 = 0;
              do {
                iVar8 = DAT_1003b9ac + local_c70;
                if (((((((*(byte *)(DAT_1003b9ac + 2 + local_c70) & 2) == 0) &&
                       (local_c68 <= *(int *)(iVar8 + 0x14))) &&
                      (iVar5 = *(int *)(iVar8 + 0x20), iVar5 <= local_c58)) &&
                     ((local_c64 < *(int *)(iVar8 + 0x18) && (*(int *)(iVar8 + 0x24) < local_c54))))
                    && ((local_c80 = *(uint *)(iVar8 + 0x1c), (int)local_c60 <= (int)local_c80 &&
                        (uVar10 = *(uint *)(iVar8 + 0x28), (int)uVar10 <= (int)local_c50)))) &&
                   ((uVar12 = (uint)*local_c8c, *local_c8c < 3 ||
                    (((((local_c68 == local_c58 ||
                        ((local_c68 != *(int *)(iVar8 + 0x14) && (local_c58 != iVar5)))) &&
                       ((local_c60 == local_c50 ||
                        ((local_c60 != local_c80 && (local_c50 != uVar10)))))) &&
                      (((local_c68 != local_c58 ||
                        ((local_c68 != *(int *)(iVar8 + 0x14) && (local_c68 != iVar5)))) ||
                       (((iVar4 = (local_c28 - local_c48[5]) * (local_c48[1] - local_c48[4]) -
                                  (local_c2c - local_c48[4]) * (local_c48[2] - local_c48[5]),
                         local_c68 != iVar5 || (iVar4 < 0)) &&
                        ((local_c68 != *(int *)(iVar8 + 0x14) || (0 < iVar4)))))))) &&
                     (((local_c60 != local_c50 ||
                       ((local_c60 != local_c80 && (local_c60 != uVar10)))) ||
                      (((iVar5 = (local_c2c - local_c48[4]) * (local_c48[0] - local_c48[3]) -
                                 (local_c30 - local_c48[3]) * (local_c48[1] - local_c48[4]),
                        local_c60 != uVar10 || (iVar5 < 0)) &&
                       ((local_c60 != local_c80 || (0 < iVar5)))))))))))) {
                  if (uVar12 != 0) {
                    iVar5 = 0;
                    uVar10 = uVar12;
                    do {
                      iVar4 = *(int *)((int)local_c48 + iVar5 + 4);
                      iVar1 = *(int *)((int)local_c48 + iVar5 + 8);
                      *(float *)((int)local_648 + iVar5) = (float)*(int *)((int)local_c48 + iVar5);
                      *(float *)((int)local_648 + iVar5 + 4) = (float)iVar4;
                      *(float *)((int)local_648 + iVar5 + 8) = (float)iVar1;
                      iVar5 = iVar5 + 0xc;
                      uVar10 = uVar10 - 1;
                    } while (uVar10 != 0);
                  }
                  DAT_1003b994 = 0;
                  iVar5 = 0;
                  if (0 < *(int *)(iVar8 + 4)) {
                    do {
                      uVar12 = ClipShadowLine(uVar12,local_648,iVar8,iVar5);
                      if (uVar12 == 0) goto LAB_100158b6;
                      iVar5 = iVar5 + 1;
                    } while (iVar5 < *(int *)(iVar8 + 4));
                  }
                  if (uVar12 != 0) {
                    if ((DAT_1003b994 == 0) && ((DAT_1003ba4c & 1) == 0)) {
                      iVar8 = 0;
                      if (local_c88[2] != 0) {
                        puVar7 = (uint *)(local_c88 + 0xb);
                        do {
                          *puVar7 = (*puVar7 & 0xff000000) + ((int)*puVar7 >> 1 & 0x7f7f7fU);
                          iVar8 = iVar8 + 1;
                          puVar7 = puVar7 + 5;
                        } while (iVar8 < (int)(uint)(ushort)local_c88[2]);
                      }
                      break;
                    }
                    if (0 < (int)uVar12) {
                      pfVar14 = local_648;
                      uVar10 = uVar12;
                      do {
                        TransformPointInPlace(pfVar14,DAT_1003bd30);
                        pfVar14 = pfVar14 + 3;
                        uVar10 = uVar10 - 1;
                      } while (uVar10 != 0);
                      iVar8 = 0;
                      do {
                        uVar12 = FUN_1000edf0(uVar12,local_648,iVar8);
                        iVar8 = iVar8 + 1;
                      } while (iVar8 < 6);
                      if (0 < (int)uVar12) {
                        FUN_10015cc0(uVar12,(int)local_648,param_1,local_c88,local_c6c,param_3);
                        local_c6c = 1;
                      }
                    }
                  }
                }
LAB_100158b6:
                local_c78 = (ushort *)((int)local_c78 + 1);
                local_c70 = local_c70 + 0x44;
              } while ((int)local_c78 < DAT_1003b998);
            }
          }
LAB_1001590d:
          local_c8c = local_c8c + (uint)*local_c8c * 2 + 4;
          local_c7c = local_c7c - 1;
        } while (local_c7c != 0);
      }
      if (local_c6c == 1) {
        FUN_10015cc0(0,0,param_1,local_c88,2,param_3);
      }
    }
  }
  return;
LAB_1001555b:
  iVar8 = iVar8 + 1;
  local_c88 = local_c88 + ((ushort)local_c88[2] & 0x7fff) * 10 + 3;
  if ((int)(uint)*(ushort *)(param_2 + 4) <= iVar8) goto LAB_1001590d;
  goto LAB_10015550;
}

/* 10015970  ShadowBounds  (inferred) */
void __cdecl ShadowBounds(int param_1,int *param_2,int *param_3,int *param_4)

{
  int iVar1;
  int iVar2;
  
  if (0 < param_1) {
    *param_3 = *param_2;
    param_3[1] = param_2[1];
    param_3[2] = param_2[2];
    *param_4 = *param_2;
    param_4[1] = param_2[1];
    param_4[2] = param_2[2];
    if ((param_1 != 1) && (1 < param_1)) {
      iVar2 = param_1 + -1;
      do {
        iVar1 = param_2[3];
        if (iVar1 < *param_4) {
          *param_4 = iVar1;
        }
        else if (*param_3 < iVar1) {
          *param_3 = iVar1;
        }
        iVar1 = param_2[4];
        if (iVar1 < param_4[1]) {
          param_4[1] = iVar1;
        }
        else if (param_3[1] < iVar1) {
          param_3[1] = iVar1;
        }
        iVar1 = param_2[5];
        if (iVar1 < param_4[2]) {
          param_4[2] = iVar1;
        }
        else if (param_3[2] < iVar1) {
          param_3[2] = iVar1;
        }
        iVar2 = iVar2 + -1;
        param_2 = param_2 + 3;
      } while (iVar2 != 0);
    }
  }
  return;
}

/* 10015a10  ClipShadowLine  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __cdecl ClipShadowLine(int param_1,float *param_2,int param_3,int param_4)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float *pfVar9;
  float *pfVar10;
  uint uVar11;
  int iVar12;
  float *pfVar13;
  int *piVar14;
  int iVar15;
  float *pfVar16;
  float *pfVar17;
  int local_660;
  int local_65c;
  float *local_650;
  float local_648 [402];
  
  piVar14 = (int *)(*(int *)(param_3 + 0xc) + param_4 * 0xc);
  pfVar10 = (float *)(*(int *)(param_3 + 0x10) + param_4 * 0xc);
  iVar15 = 0;
  pfVar17 = local_648;
  local_660 = 0;
  local_65c = 0;
  if (0 < param_1) {
    pfVar13 = param_2 + 1;
    local_650 = pfVar17;
    do {
      pfVar16 = param_2;
      if (local_65c != param_1 + -1) {
        pfVar16 = pfVar13 + 2;
      }
      fVar6 = (float)piVar14[1] + _DAT_1003ba44;
      fVar7 = (float)piVar14[2] + _DAT_1003ba48;
      fVar8 = (float)*piVar14 + _DAT_1003ba40;
      pfVar1 = pfVar13 + -1;
      fVar2 = (pfVar13[-1] - fVar8) * *pfVar10 +
              (pfVar13[1] - fVar7) * pfVar10[2] + (*pfVar13 - fVar6) * pfVar10[1];
      fVar3 = (*pfVar16 - fVar8) * *pfVar10 +
              (pfVar16[1] - fVar6) * pfVar10[1] + (pfVar16[2] - fVar7) * pfVar10[2];
      if ((fVar2 <= 0.0) || (fVar3 <= 0.0)) {
        pfVar9 = pfVar17;
        if (fVar2 <= 0.0) {
          *pfVar17 = *pfVar1;
          pfVar17[1] = *pfVar13;
          pfVar17[2] = pfVar13[1];
          pfVar17 = local_650 + 3;
          iVar15 = local_660 + 1;
          pfVar9 = pfVar17;
          local_660 = iVar15;
          local_650 = pfVar17;
          if (fVar3 <= 0.0) goto LAB_10015c5b;
        }
        fVar2 = pfVar16[2];
        fVar3 = pfVar13[1];
        fVar4 = pfVar16[1];
        fVar5 = *pfVar13;
        pfVar17 = pfVar9 + 3;
        iVar15 = iVar15 + 1;
        fVar8 = ((*pfVar10 * fVar8 + fVar7 * pfVar10[2] + fVar6 * pfVar10[1]) -
                (*pfVar13 * pfVar10[1] + pfVar13[1] * pfVar10[2] + *pfVar10 * *pfVar1)) /
                ((fVar4 - fVar5) * pfVar10[1] +
                (fVar2 - fVar3) * pfVar10[2] + *pfVar10 * (*pfVar16 - *pfVar1));
        fVar6 = *pfVar13;
        fVar7 = pfVar13[1];
        *pfVar9 = fVar8 * (*pfVar16 - *pfVar1) + *pfVar1;
        DAT_1003b994 = 1;
        pfVar9[1] = fVar8 * (fVar4 - fVar5) + fVar6;
        pfVar9[2] = fVar8 * (fVar2 - fVar3) + fVar7;
        local_660 = iVar15;
        local_650 = pfVar17;
      }
LAB_10015c5b:
      local_65c = local_65c + 1;
      pfVar13 = pfVar13 + 3;
    } while (local_65c < param_1);
  }
  if ((param_1 == 2) && (2 < iVar15)) {
    iVar15 = 2;
  }
  pfVar17 = local_648;
  for (uVar11 = (uint)(iVar15 * 0xc) >> 2; uVar11 != 0; uVar11 = uVar11 - 1) {
    *param_2 = *pfVar17;
    pfVar17 = pfVar17 + 1;
    param_2 = param_2 + 1;
  }
  for (iVar12 = 0; iVar12 != 0; iVar12 = iVar12 + -1) {
    *(undefined1 *)param_2 = *(undefined1 *)pfVar17;
    pfVar17 = (float *)((int)pfVar17 + 1);
    param_2 = (float *)((int)param_2 + 1);
  }
  return iVar15;
}

/* 10015cc0  FUN_10015cc0  (call target) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl
FUN_10015cc0(int param_1,int param_2,undefined4 *param_3,short *param_4,int param_5,int param_6)

{
  ushort *puVar1;
  float fVar2;
  byte bVar3;
  short sVar4;
  ushort uVar5;
  undefined2 uVar6;
  uint uVar7;
  uint uVar8;
  undefined4 *puVar9;
  undefined4 *puVar10;
  uint uVar11;
  int iVar12;
  short *psVar13;
  short *psVar14;
  float *pfVar15;
  undefined4 *puVar16;
  short *psVar17;
  float *pfVar18;
  longlong lVar19;
  
  puVar9 = (undefined4 *)**(undefined4 **)(ViewerCallbacks + 0x2dc);
  if (4999 < (**(int **)(ViewerCallbacks + 0x2e0) + **(int **)(ViewerCallbacks + 0x2d4)) -
             (int)puVar9) {
    if (param_5 == 2) {
      uVar11 = (int)DAT_1003b98c - (int)DAT_1003b988;
      if (0 < (int)uVar11) {
        psVar13 = DAT_1003b988;
        puVar10 = puVar9;
        for (uVar7 = uVar11 >> 2; uVar7 != 0; uVar7 = uVar7 - 1) {
          *puVar10 = *(undefined4 *)psVar13;
          psVar13 = psVar13 + 2;
          puVar10 = puVar10 + 1;
        }
        puVar9 = (undefined4 *)((int)puVar9 + uVar11);
        for (uVar11 = uVar11 & 3; uVar11 != 0; uVar11 = uVar11 - 1) {
          *(char *)puVar10 = (char)*psVar13;
          psVar13 = (short *)((int)psVar13 + 1);
          puVar10 = (undefined4 *)((int)puVar10 + 1);
        }
      }
      sVar4 = *DAT_1003b98c;
      while (sVar4 != -1) {
        uVar5 = DAT_1003b98c[1];
        psVar13 = DAT_1003b98c;
        puVar10 = puVar9;
        for (uVar11 = (uint)(uVar5 >> 2); uVar11 != 0; uVar11 = uVar11 - 1) {
          *puVar10 = *(undefined4 *)psVar13;
          psVar13 = psVar13 + 2;
          puVar10 = puVar10 + 1;
        }
        for (uVar11 = uVar5 & 3; uVar11 != 0; uVar11 = uVar11 - 1) {
          *(char *)puVar10 = (char)*psVar13;
          psVar13 = (short *)((int)psVar13 + 1);
          puVar10 = (undefined4 *)((int)puVar10 + 1);
        }
        puVar1 = (ushort *)(DAT_1003b98c + 1);
        DAT_1003b98c = (short *)((int)DAT_1003b98c + (uint)*puVar1);
        puVar9 = (undefined4 *)((int)puVar9 + (uint)*puVar1);
        sVar4 = *DAT_1003b98c;
      }
      if (*(int *)((int)param_3 + 0xe) == 0) {
        if (param_6 != 0) {
          *(undefined4 **)(param_6 + 0x12) = DAT_1003b984;
        }
      }
      else {
        *(undefined4 **)(*(int *)((int)param_3 + 0xe) + 10) = DAT_1003b984;
      }
      if (*(int *)((int)param_3 + 10) != 0) {
        *(undefined4 **)(*(int *)((int)param_3 + 10) + 0xe) = DAT_1003b984;
      }
      *(undefined1 *)puVar9 = 0xff;
      *(undefined1 *)((int)puVar9 + 1) = 0xff;
      **(undefined4 **)(ViewerCallbacks + 0x2dc) = (undefined1 *)((int)puVar9 + 2);
      return;
    }
    if (param_5 == 0) {
      uVar5 = *(ushort *)((int)param_3 + 2);
      puVar10 = param_3;
      puVar16 = puVar9;
      DAT_1003b984 = puVar9;
      for (uVar11 = (uint)(uVar5 >> 2); uVar11 != 0; uVar11 = uVar11 - 1) {
        *puVar16 = *puVar10;
        puVar10 = puVar10 + 1;
        puVar16 = puVar16 + 1;
      }
      for (uVar11 = uVar5 & 3; uVar11 != 0; uVar11 = uVar11 - 1) {
        *(undefined1 *)puVar16 = *(undefined1 *)puVar10;
        puVar10 = (undefined4 *)((int)puVar10 + 1);
        puVar16 = (undefined4 *)((int)puVar16 + 1);
      }
      puVar9 = (undefined4 *)((int)puVar9 + (uint)*(ushort *)((int)param_3 + 2));
      psVar13 = (short *)((int)param_3 + (uint)*(ushort *)((int)param_3 + 2));
      sVar4 = *psVar13;
      while (puVar10 = puVar9, DAT_1003b98c = psVar13, sVar4 != -1) {
        if (sVar4 == 8) {
          *puVar9 = *(undefined4 *)psVar13;
          *(short *)(puVar9 + 1) = psVar13[2];
          puVar10 = (undefined4 *)((int)puVar9 + 6);
          DAT_1003b988 = DAT_1003b98c + 3;
          DAT_1003b98c = (short *)((int)DAT_1003b98c + (uint)(ushort)DAT_1003b98c[1]);
          DAT_1003b990 = puVar9;
          break;
        }
        uVar5 = psVar13[1];
        for (uVar11 = (uint)(uVar5 >> 2); uVar11 != 0; uVar11 = uVar11 - 1) {
          *puVar10 = *(undefined4 *)psVar13;
          psVar13 = psVar13 + 2;
          puVar10 = puVar10 + 1;
        }
        for (uVar11 = uVar5 & 3; uVar11 != 0; uVar11 = uVar11 - 1) {
          *(char *)puVar10 = (char)*psVar13;
          psVar13 = (short *)((int)psVar13 + 1);
          puVar10 = (undefined4 *)((int)puVar10 + 1);
        }
        psVar13 = (short *)((int)DAT_1003b98c + (uint)(ushort)DAT_1003b98c[1]);
        puVar9 = (undefined4 *)((int)puVar9 + (uint)(ushort)DAT_1003b98c[1]);
        sVar4 = *psVar13;
      }
      **(undefined4 **)(ViewerCallbacks + 0x2dc) = puVar10;
    }
    psVar13 = (short *)**(undefined4 **)(ViewerCallbacks + 0x2dc);
    for (; DAT_1003b988 <= param_4; DAT_1003b988 = DAT_1003b988 + uVar7 * 10 + 3) {
      uVar7 = (uint)(ushort)DAT_1003b988[2];
      uVar11 = uVar7 * 0x14 + 6;
      psVar14 = DAT_1003b988;
      psVar17 = psVar13;
      for (uVar8 = uVar11 >> 2; uVar8 != 0; uVar8 = uVar8 - 1) {
        *(undefined4 *)psVar17 = *(undefined4 *)psVar14;
        psVar14 = psVar14 + 2;
        psVar17 = psVar17 + 2;
      }
      for (uVar11 = uVar11 & 3; uVar11 != 0; uVar11 = uVar11 - 1) {
        *(char *)psVar17 = (char)*psVar14;
        psVar14 = (short *)((int)psVar14 + 1);
        psVar17 = (short *)((int)psVar17 + 1);
      }
      psVar13 = psVar13 + uVar7 * 10 + 3;
    }
    *(short *)(DAT_1003b990 + 1) = *(short *)(DAT_1003b990 + 1) + 1;
    *(short *)((int)DAT_1003b990 + 2) =
         *(short *)((int)DAT_1003b990 + 2) + (short)param_1 * 0x14 + 6;
    *psVar13 = *param_4;
    bVar3 = *(byte *)(param_4 + 1);
    *(undefined1 *)((int)psVar13 + 3) = 0xe2;
    *(byte *)(psVar13 + 1) = bVar3 & 0x7f;
    psVar13[2] = (short)param_1;
    sVar4 = *(short *)(*(int *)(ViewerCallbacks + 0x194) + 0x34);
    if (0 < param_1) {
      pfVar18 = (float *)(param_2 + 8);
      iVar12 = param_1;
      pfVar15 = (float *)(psVar13 + 5);
      do {
        if (*pfVar18 <= 0.0) {
          uVar6 = *(undefined2 *)(*(int *)(ViewerCallbacks + 0x194) + 4);
        }
        else {
          lVar19 = ftol((((float10)pfVar18[-2] * (float10)_DAT_1003ba10) / (float10)*pfVar18 +
                        (float10)_DAT_1003ba28) - (float10)-0.1);
          uVar6 = (undefined2)lVar19;
        }
        *(undefined2 *)(pfVar15 + -1) = uVar6;
        if (*pfVar18 <= 0.0) {
          uVar6 = *(undefined2 *)(*(int *)(ViewerCallbacks + 0x194) + 6);
        }
        else {
          lVar19 = ftol(((float10)_DAT_1003ba30 - (float10)-0.1) -
                        ((float10)pfVar18[-1] * (float10)_DAT_1003ba14) / (float10)*pfVar18);
          uVar6 = (undefined2)lVar19;
        }
        *(undefined2 *)((int)pfVar15 + -2) = uVar6;
        fVar2 = *pfVar18;
        pfVar18 = pfVar18 + 3;
        iVar12 = iVar12 + -1;
        *pfVar15 = fVar2 / ((float)(int)sVar4 * 6.25e-05);
        pfVar15[2] = 0.0;
        pfVar15[1] = 0.0;
        pfVar15[3] = -0.0;
        pfVar15 = pfVar15 + 5;
      } while (iVar12 != 0);
    }
    **(undefined4 **)(ViewerCallbacks + 0x2dc) = psVar13 + param_1 * 10 + 3;
  }
  return;
}

/* 10016010  CollectShadowFootprints  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl CollectShadowFootprints(int param_1)

{
  int iVar1;
  void *pvVar2;
  undefined2 *puVar3;
  int *piVar4;
  int iVar5;
  int *piVar6;
  int *piVar7;
  int iVar8;
  int iVar9;
  longlong lVar10;
  undefined1 local_1a [2];
  int *local_18;
  uint local_14;
  void *local_10;
  int local_c;
  int local_8;
  int *local_4;
  
  local_18 = (int *)0x0;
  pvVar2 = GetObjectRecord(*(short *)(param_1 + 6),0);
  if (((byte)*(undefined4 *)((int)pvVar2 + 0x3a) & 7) == 2) {
    iVar9 = *(int *)(CadRecords + (uint)*(ushort *)(param_1 + 6) * 4);
    if (((iVar9 == 0) || (local_14 = *(uint *)(iVar9 + 0x7c), (int)local_14 < 1)) ||
       (*(int *)(iVar9 + 0x80) == 0)) {
      local_10 = GetObjectRecord(*(ushort *)(param_1 + 6),0x14);
      if (local_10 == (void *)0x0) {
        local_14 = 1;
      }
      else {
        local_14 = (uint)*(ushort *)((int)local_10 + 4);
      }
    }
    else {
      local_18 = (int *)(*(int *)(iVar9 + 0x80) + 4);
    }
    local_8 = 0;
    if (0 < (int)local_14) {
      local_4 = (int *)((int)local_10 + 0x12);
      while( true ) {
        piVar7 = local_4;
        puVar3 = AllocateShadowPolygon(*(undefined2 *)(param_1 + 6),4,0,0);
        if (puVar3 == (undefined2 *)0x0) break;
        piVar6 = *(int **)(puVar3 + 6);
        puVar3[1] = 0;
        if (local_18 == (int *)0x0) {
          if (local_10 != (void *)0x0) {
            iVar9 = *piVar7;
            piVar6[9] = iVar9;
            *piVar6 = iVar9;
            iVar9 = piVar7[-3];
            iVar8 = *piVar7;
            piVar6[6] = iVar8 + iVar9;
            piVar6[3] = iVar8 + iVar9;
            iVar9 = piVar7[1];
            piVar6[10] = iVar9;
            piVar6[7] = iVar9;
            piVar6[4] = iVar9;
            piVar6[1] = iVar9;
            iVar9 = piVar7[2];
            piVar6[5] = iVar9;
            piVar6[2] = iVar9;
            iVar9 = piVar7[2];
            iVar8 = piVar7[-1];
            piVar6[0xb] = iVar9 + iVar8;
            piVar6[8] = iVar9 + iVar8;
            if (((piVar7[-3] < 2) || (piVar7[-2] < 2)) || (piVar7[-1] < 2)) goto LAB_100161f8;
            goto LAB_100162a2;
          }
          piVar6[10] = 0;
          piVar6[9] = 0;
          piVar6[7] = 0;
          piVar6[5] = 0;
          piVar6[4] = 0;
          piVar6[1] = 0;
          *piVar6 = 0;
          piVar6[2] = 0;
          iVar9 = *(int *)(param_1 + 0x1a);
          piVar6[6] = iVar9;
          piVar6[3] = iVar9;
          iVar9 = *(int *)(param_1 + 0x22);
          piVar6[0xb] = iVar9;
          piVar6[8] = iVar9;
          if (((1 < *(int *)(param_1 + 0x1a)) && (1 < *(int *)(param_1 + 0x1e))) &&
             (1 < *(int *)(param_1 + 0x22))) goto LAB_100162a2;
LAB_100161f8:
          DAT_1003b998 = DAT_1003b998 + -1;
        }
        else {
          piVar6[6] = local_18[4];
          piVar6[7] = local_18[5];
          piVar6[8] = local_18[6];
          *piVar6 = local_18[4];
          piVar6[1] = local_18[5];
          iVar9 = 1;
          piVar6[2] = local_18[6];
          if (1 < local_18[1]) {
            piVar4 = local_18 + 9;
            do {
              if (piVar4[-2] < *piVar6) {
                *piVar6 = piVar4[-2];
              }
              if (piVar6[6] < piVar4[-2]) {
                piVar6[6] = piVar4[-2];
              }
              if (*piVar4 < piVar6[2]) {
                piVar6[2] = *piVar4;
              }
              if (piVar6[8] < *piVar4) {
                piVar6[8] = *piVar4;
              }
              if (piVar4[-1] < piVar6[1]) {
                piVar6[1] = piVar4[-1];
              }
              iVar9 = iVar9 + 1;
              piVar4 = piVar4 + 3;
            } while (iVar9 < local_18[1]);
          }
          iVar9 = piVar6[1];
          piVar6[10] = iVar9;
          piVar6[7] = iVar9;
          piVar6[4] = iVar9;
          piVar6[3] = piVar6[6];
          piVar6[9] = *piVar6;
          piVar6[0xb] = piVar6[8];
          piVar6[5] = piVar6[2];
          local_18 = (int *)((int)local_18 + *local_18);
LAB_100162a2:
          piVar4 = piVar6 + 2;
          local_c = 0;
          if (0 < *(int *)(puVar3 + 2)) {
            do {
              piVar7 = piVar4 + -1;
              AbsolutePosition(piVar6,piVar7,piVar4,
                               CONCAT22((short)((uint)local_1a >> 0x10),*(undefined2 *)(param_1 + 6)
                                       ),0,local_1a,local_1a,local_1a);
              lVar10 = ftol((float10)_DAT_1003ba40);
              *piVar6 = *piVar6 - (int)lVar10;
              lVar10 = ftol((float10)_DAT_1003ba44);
              *piVar7 = *piVar7 - (int)lVar10;
              lVar10 = ftol((float10)_DAT_1003ba48);
              piVar6 = piVar6 + 3;
              *piVar4 = *piVar4 - (int)lVar10;
              piVar4 = piVar4 + 3;
              local_c = local_c + 1;
            } while (local_c < *(int *)(puVar3 + 2));
            piVar7 = local_4;
          }
          iVar9 = *(int *)(puVar3 + 2);
          iVar8 = 0;
          if (0 < iVar9) {
            iVar5 = 0;
            do {
              piVar4 = *(int **)(puVar3 + 6);
              piVar6 = piVar4;
              if (iVar8 != iVar9 + -1) {
                piVar6 = (int *)(iVar5 + 0xc + (int)piVar4);
              }
              iVar9 = *piVar6;
              iVar1 = *(int *)(iVar5 + (int)piVar4);
              local_4 = (int *)(piVar6[2] - *(int *)(iVar5 + 8 + (int)piVar4));
              iVar8 = iVar8 + 1;
              *(float *)(iVar5 + *(int *)(puVar3 + 8)) = (float)(int)local_4;
              *(undefined4 *)(iVar5 + 4 + *(int *)(puVar3 + 8)) = 0;
              *(float *)(iVar5 + 8 + *(int *)(puVar3 + 8)) = -(float)(iVar9 - iVar1);
              iVar9 = *(int *)(puVar3 + 2);
              iVar5 = iVar5 + 0xc;
            } while (iVar8 < iVar9);
          }
          ShadowBounds(*(int *)(puVar3 + 2),*(int **)(puVar3 + 6),(int *)(puVar3 + 0x16),
                       (int *)(puVar3 + 0x1c));
        }
        local_8 = local_8 + 1;
        local_4 = piVar7 + 0xc;
        if ((int)local_14 <= local_8) {
          return;
        }
      }
    }
  }
  else {
    iVar9 = *(int *)(param_1 + 8);
    while (iVar9 != 0) {
      param_1 = param_1 + iVar9;
      CollectShadowFootprints(param_1);
      iVar9 = *(int *)(param_1 + 0xc);
    }
  }
  return;
}

/* 100163a0  AllocateShadowPolygon  (inferred) */
undefined2 * __cdecl
AllocateShadowPolygon(undefined2 param_1,int param_2,undefined4 param_3,uint param_4)

{
  void *pvVar1;
  int *piVar2;
  undefined2 *puVar3;
  uint uVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  
  if (DAT_1003b998 == 0) {
    DAT_1003b9a0 = 0;
  }
  if (DAT_1003b9a8 <= DAT_1003b998) {
    pvVar1 = realloc((void *)DAT_1003b9ac,(DAT_1003b9a8 + 0x32) * 0x44);
    if (pvVar1 == (void *)0x0) {
      return (undefined2 *)0x0;
    }
    if (((param_4 != 0) && (DAT_1003b9ac <= param_4)) &&
       (param_4 < DAT_1003b9ac + DAT_1003b9a8 * 0x44)) {
      param_4 = (int)pvVar1 + (param_4 - DAT_1003b9ac);
    }
    DAT_1003b9a8 = DAT_1003b9a8 + 0x32;
    DAT_1003b9ac = (uint)pvVar1;
  }
  puVar3 = (undefined2 *)(DAT_1003b9ac + DAT_1003b998 * 0x44);
  if (DAT_1003b99c - DAT_1003b9a0 < param_2 * 0x30) {
    *(undefined4 *)(puVar3 + 2) = 0;
    *(undefined4 *)(puVar3 + 4) = 0;
    *(undefined4 *)(puVar3 + 6) = 0;
    *(undefined4 *)(puVar3 + 8) = 0;
    pvVar1 = realloc((void *)DAT_1003b9a4,DAT_1003b99c + 10000);
    if (pvVar1 == (void *)0x0) {
      return (undefined2 *)0x0;
    }
    iVar5 = 0;
    if (0 < DAT_1003b998) {
      piVar2 = (int *)(DAT_1003b9ac + 0x10);
      do {
        piVar2[-1] = (int)pvVar1 + (piVar2[-1] - DAT_1003b9a4);
        iVar5 = iVar5 + 1;
        *piVar2 = (int)pvVar1 + (*piVar2 - DAT_1003b9a4);
        piVar2 = piVar2 + 0x11;
      } while (iVar5 < DAT_1003b998);
    }
    puVar3 = (undefined2 *)(DAT_1003b9ac + DAT_1003b998 * 0x44);
    DAT_1003b99c = DAT_1003b99c + 10000;
    DAT_1003b9a4 = (int)pvVar1;
  }
  *puVar3 = param_1;
  *(int *)(puVar3 + 2) = param_2;
  *(undefined4 *)(puVar3 + 4) = param_3;
  *(int *)(puVar3 + 6) = DAT_1003b9a4 + DAT_1003b9a0;
  DAT_1003b9a0 = DAT_1003b9a0 + param_2 * 0x18;
  *(int *)(puVar3 + 8) = DAT_1003b9a4 + DAT_1003b9a0;
  DAT_1003b9a0 = DAT_1003b9a0 + param_2 * 0xc;
  DAT_1003b998 = DAT_1003b998 + 1;
  if ((param_4 != 0) && (*(int *)(param_4 + 4) == param_2)) {
    puVar3[1] = *(undefined2 *)(param_4 + 2);
    *(undefined4 *)(puVar3 + 0x16) = *(undefined4 *)(param_4 + 0x2c);
    *(undefined4 *)(puVar3 + 0x18) = *(undefined4 *)(param_4 + 0x30);
    *(undefined4 *)(puVar3 + 0x1a) = *(undefined4 *)(param_4 + 0x34);
    *(undefined4 *)(puVar3 + 0x1c) = *(undefined4 *)(param_4 + 0x38);
    *(undefined4 *)(puVar3 + 0x1e) = *(undefined4 *)(param_4 + 0x3c);
    *(undefined4 *)(puVar3 + 0x20) = *(undefined4 *)(param_4 + 0x40);
    puVar6 = *(undefined4 **)(param_4 + 0xc);
    puVar7 = *(undefined4 **)(puVar3 + 6);
    for (uVar4 = (uint)(param_2 * 0x18) >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
      *puVar7 = *puVar6;
      puVar6 = puVar6 + 1;
      puVar7 = puVar7 + 1;
    }
    for (iVar5 = 0; iVar5 != 0; iVar5 = iVar5 + -1) {
      *(undefined1 *)puVar7 = *(undefined1 *)puVar6;
      puVar6 = (undefined4 *)((int)puVar6 + 1);
      puVar7 = (undefined4 *)((int)puVar7 + 1);
    }
    puVar6 = *(undefined4 **)(param_4 + 0x10);
    puVar7 = *(undefined4 **)(puVar3 + 8);
    for (uVar4 = (uint)(param_2 * 0xc) >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
      *puVar7 = *puVar6;
      puVar6 = puVar6 + 1;
      puVar7 = puVar7 + 1;
    }
    for (iVar5 = 0; iVar5 != 0; iVar5 = iVar5 + -1) {
      *(undefined1 *)puVar7 = *(undefined1 *)puVar6;
      puVar6 = (undefined4 *)((int)puVar6 + 1);
      puVar7 = (undefined4 *)((int)puVar7 + 1);
    }
  }
  return puVar3;
}

/* 100165d0  FUN_100165d0  (analyzer) */
void FUN_100165d0(void)

{
  if (DAT_1003b9a4 != 0) {
    free((void *)DAT_1003b9a4);
  }
  if (DAT_1003b9ac != 0) {
    free((void *)DAT_1003b9ac);
  }
  return;
}

/* 10016600  MergeShadowFootprints  (inferred) */
void __cdecl MergeShadowFootprints(int param_1)

{
  byte *pbVar1;
  int *piVar2;
  int iVar3;
  undefined4 uVar4;
  bool bVar5;
  bool bVar6;
  int iVar7;
  undefined2 *puVar8;
  int *piVar9;
  undefined2 *puVar10;
  int iVar11;
  undefined2 *puVar12;
  int iVar13;
  undefined2 *puVar14;
  int iVar15;
  int iVar16;
  int local_20;
  int local_18;
  int local_14;
  int local_c;
  
  bVar6 = false;
  iVar11 = DAT_1003b9ac;
  iVar16 = DAT_1003b998;
  do {
    do {
      bVar5 = false;
      if (param_1 < iVar16 + -1) {
        local_20 = param_1 * 0x44;
        local_18 = param_1;
        bVar5 = false;
        do {
          iVar13 = DAT_1003b998;
          puVar14 = (undefined2 *)(iVar11 + local_20);
          if (((*(byte *)(puVar14 + 1) & 3) == 0) &&
             (local_c = local_18 + 1, local_c < DAT_1003b998)) {
            local_14 = local_20;
            do {
              local_14 = local_14 + 0x44;
              puVar10 = (undefined2 *)(local_14 + DAT_1003b9ac);
              if ((((puVar10[1] & 3) == 0) &&
                  (((bVar6 || (*(int *)(puVar10 + 0x18) == *(int *)(puVar14 + 0x18))) &&
                   (*(int *)(puVar14 + 0x1c) <= *(int *)(puVar10 + 0x16))))) &&
                 (((*(int *)(puVar10 + 0x1c) <= *(int *)(puVar14 + 0x16) &&
                   (iVar11 = *(int *)(puVar14 + 0x20), iVar11 <= *(int *)(puVar10 + 0x1a))) &&
                  (iVar7 = *(int *)(puVar10 + 0x20), iVar7 <= *(int *)(puVar14 + 0x1a))))) {
                if (((*(int *)(puVar10 + 0x1c) < *(int *)(puVar14 + 0x1c)) ||
                    (*(int *)(puVar14 + 0x16) < *(int *)(puVar10 + 0x16))) ||
                   ((iVar7 < iVar11 || (*(int *)(puVar14 + 0x1a) < *(int *)(puVar10 + 0x1a))))) {
                  iVar15 = *(int *)(puVar14 + 0x1c);
                  iVar3 = *(int *)(puVar10 + 0x1c);
                  if ((((iVar15 < iVar3) || (*(int *)(puVar10 + 0x16) < *(int *)(puVar14 + 0x16)))
                      || (iVar11 < iVar7)) || (*(int *)(puVar10 + 0x1a) < *(int *)(puVar14 + 0x1a)))
                  {
                    if (!bVar6) {
                      if ((iVar15 < iVar3) || (*(int *)(puVar10 + 0x16) < *(int *)(puVar14 + 0x16)))
                      {
                        if ((iVar11 < iVar7) ||
                           (*(int *)(puVar10 + 0x1a) < *(int *)(puVar14 + 0x1a))) goto LAB_10016994;
                        if (iVar3 <= iVar15) {
                          iVar15 = iVar3;
                        }
                        iVar11 = *(int *)(puVar14 + 0x16);
                        if (*(int *)(puVar14 + 0x16) <= *(int *)(puVar10 + 0x16)) {
                          iVar11 = *(int *)(puVar10 + 0x16);
                        }
                        *(int *)(*(int *)(puVar14 + 6) + 0x24) = iVar15;
                        **(int **)(puVar14 + 6) = iVar15;
                        *(int *)(puVar14 + 0x1c) = iVar15;
                        *(int *)(*(int *)(puVar14 + 6) + 0x18) = iVar11;
                        *(int *)(*(int *)(puVar14 + 6) + 0xc) = iVar11;
                        *(int *)(puVar14 + 0x16) = iVar11;
                        if (*(int *)(puVar10 + 0x20) < *(int *)(puVar14 + 0x20)) {
                          puVar8 = AllocateShadowPolygon(*puVar10,4,0,(uint)puVar10);
                          if (puVar8 == (undefined2 *)0x0) {
                            return;
                          }
                          puVar14 = (undefined2 *)(local_20 + DAT_1003b9ac);
                          puVar10 = (undefined2 *)(DAT_1003b9ac + local_14);
                          *(undefined4 *)(*(int *)(puVar8 + 6) + 0x2c) =
                               *(undefined4 *)(puVar14 + 0x20);
                          *(undefined4 *)(*(int *)(puVar8 + 6) + 0x20) =
                               *(undefined4 *)(*(int *)(puVar8 + 6) + 0x2c);
                          *(undefined4 *)(puVar8 + 0x1a) =
                               *(undefined4 *)(*(int *)(puVar8 + 6) + 0x20);
                        }
                        if (*(int *)(puVar14 + 0x1a) < *(int *)(puVar10 + 0x1a)) {
                          puVar8 = AllocateShadowPolygon(*puVar10,4,0,(uint)puVar10);
                          if (puVar8 == (undefined2 *)0x0) {
                            return;
                          }
                          puVar14 = (undefined2 *)(local_20 + DAT_1003b9ac);
                          puVar10 = (undefined2 *)(DAT_1003b9ac + local_14);
                          *(undefined4 *)(*(int *)(puVar8 + 6) + 0x14) =
                               *(undefined4 *)(puVar14 + 0x1a);
                          *(undefined4 *)(*(int *)(puVar8 + 6) + 8) =
                               *(undefined4 *)(*(int *)(puVar8 + 6) + 0x14);
                          *(undefined4 *)(puVar8 + 0x20) = *(undefined4 *)(*(int *)(puVar8 + 6) + 8)
                          ;
                        }
                      }
                      else {
                        if (iVar7 <= iVar11) {
                          iVar11 = iVar7;
                        }
                        iVar7 = *(int *)(puVar14 + 0x1a);
                        if (*(int *)(puVar14 + 0x1a) <= *(int *)(puVar10 + 0x1a)) {
                          iVar7 = *(int *)(puVar10 + 0x1a);
                        }
                        *(int *)(*(int *)(puVar14 + 6) + 0x14) = iVar11;
                        *(int *)(*(int *)(puVar14 + 6) + 8) = iVar11;
                        *(int *)(puVar14 + 0x20) = iVar11;
                        *(int *)(*(int *)(puVar14 + 6) + 0x2c) = iVar7;
                        *(int *)(*(int *)(puVar14 + 6) + 0x20) = iVar7;
                        *(int *)(puVar14 + 0x1a) = iVar7;
                        if (*(int *)(puVar10 + 0x1c) < *(int *)(puVar14 + 0x1c)) {
                          puVar8 = AllocateShadowPolygon(*puVar10,4,0,(uint)puVar10);
                          if (puVar8 == (undefined2 *)0x0) {
                            return;
                          }
                          puVar14 = (undefined2 *)(local_20 + DAT_1003b9ac);
                          puVar10 = (undefined2 *)(DAT_1003b9ac + local_14);
                          *(undefined4 *)(*(int *)(puVar8 + 6) + 0x18) =
                               *(undefined4 *)(puVar14 + 0x1c);
                          *(undefined4 *)(*(int *)(puVar8 + 6) + 0xc) =
                               *(undefined4 *)(*(int *)(puVar8 + 6) + 0x18);
                          *(undefined4 *)(puVar8 + 0x16) =
                               *(undefined4 *)(*(int *)(puVar8 + 6) + 0xc);
                        }
                        if (*(int *)(puVar14 + 0x16) < *(int *)(puVar10 + 0x16)) {
                          puVar10 = AllocateShadowPolygon(*puVar10,4,0,(uint)puVar10);
                          if (puVar10 == (undefined2 *)0x0) {
                            return;
                          }
                          puVar14 = (undefined2 *)(local_20 + DAT_1003b9ac);
                          iVar11 = DAT_1003b9ac + local_14;
                          bVar5 = true;
                          *(undefined4 *)(*(int *)(puVar10 + 6) + 0x24) =
                               *(undefined4 *)(puVar14 + 0x16);
                          **(undefined4 **)(puVar10 + 6) = (*(undefined4 **)(puVar10 + 6))[9];
                          *(undefined4 *)(puVar10 + 0x1c) = **(undefined4 **)(puVar10 + 6);
                          pbVar1 = (byte *)(iVar11 + 2);
                          *pbVar1 = *pbVar1 | 2;
                          goto LAB_10016bcd;
                        }
                      }
                      *(byte *)(puVar10 + 1) = *(byte *)(puVar10 + 1) | 2;
                      goto LAB_10016987;
                    }
LAB_10016994:
                    if (((iVar15 < *(int *)(puVar10 + 0x16)) && (iVar3 < *(int *)(puVar14 + 0x16)))
                       && ((iVar11 < *(int *)(puVar10 + 0x1a) && (iVar7 < *(int *)(puVar14 + 0x1a)))
                          )) {
                      puVar12 = puVar10;
                      iVar11 = local_c;
                      puVar8 = puVar14;
                      iVar7 = local_18;
                      if ((bVar6) && (*(int *)(puVar14 + 0x18) <= *(int *)(puVar10 + 0x18))) {
                        puVar12 = puVar14;
                        iVar11 = local_18;
                        puVar8 = puVar10;
                        iVar7 = local_c;
                      }
                      if (((!bVar6) || (*(int *)(puVar8 + 0x18) == *(int *)(puVar8 + 0x1e))) ||
                         (*(int *)(puVar8 + 0x1e) < *(int *)(puVar12 + 0x18))) {
                        if (*(int *)(puVar12 + 0x1c) < *(int *)(puVar8 + 0x1c)) {
                          puVar14 = AllocateShadowPolygon(*puVar12,4,0,(uint)puVar12);
                          if (puVar14 == (undefined2 *)0x0) {
                            return;
                          }
                          puVar8 = (undefined2 *)(DAT_1003b9ac + iVar7 * 0x44);
                          puVar12 = (undefined2 *)(DAT_1003b9ac + iVar11 * 0x44);
                          *(undefined4 *)(*(int *)(puVar12 + 6) + 0x24) =
                               *(undefined4 *)(puVar8 + 0x1c);
                          **(undefined4 **)(puVar12 + 6) = (*(undefined4 **)(puVar12 + 6))[9];
                          uVar4 = **(undefined4 **)(puVar12 + 6);
                          *(undefined4 *)(puVar12 + 0x1c) = uVar4;
                          *(undefined4 *)(*(int *)(puVar14 + 6) + 0x18) = uVar4;
                          *(undefined4 *)(*(int *)(puVar14 + 6) + 0xc) =
                               *(undefined4 *)(*(int *)(puVar14 + 6) + 0x18);
                          *(undefined4 *)(puVar14 + 0x16) =
                               *(undefined4 *)(*(int *)(puVar14 + 6) + 0xc);
                        }
                        if (*(int *)(puVar8 + 0x16) < *(int *)(puVar12 + 0x16)) {
                          puVar14 = AllocateShadowPolygon(*puVar12,4,0,(uint)puVar12);
                          if (puVar14 == (undefined2 *)0x0) {
                            return;
                          }
                          puVar8 = (undefined2 *)(DAT_1003b9ac + iVar7 * 0x44);
                          puVar12 = (undefined2 *)(DAT_1003b9ac + iVar11 * 0x44);
                          *(undefined4 *)(*(int *)(puVar12 + 6) + 0x18) =
                               *(undefined4 *)(puVar8 + 0x16);
                          *(undefined4 *)(*(int *)(puVar12 + 6) + 0xc) =
                               *(undefined4 *)(*(int *)(puVar12 + 6) + 0x18);
                          uVar4 = *(undefined4 *)(*(int *)(puVar12 + 6) + 0xc);
                          *(undefined4 *)(puVar12 + 0x16) = uVar4;
                          *(undefined4 *)(*(int *)(puVar14 + 6) + 0x24) = uVar4;
                          **(undefined4 **)(puVar14 + 6) = (*(undefined4 **)(puVar14 + 6))[9];
                          *(undefined4 *)(puVar14 + 0x1c) = **(undefined4 **)(puVar14 + 6);
                        }
                        if (*(int *)(puVar12 + 0x20) < *(int *)(puVar8 + 0x20)) {
                          puVar14 = AllocateShadowPolygon(*puVar12,4,0,(uint)puVar12);
                          if (puVar14 == (undefined2 *)0x0) {
                            return;
                          }
                          puVar8 = (undefined2 *)(DAT_1003b9ac + iVar7 * 0x44);
                          puVar12 = (undefined2 *)(DAT_1003b9ac + iVar11 * 0x44);
                          *(undefined4 *)(*(int *)(puVar12 + 6) + 0x14) =
                               *(undefined4 *)(puVar8 + 0x20);
                          *(undefined4 *)(*(int *)(puVar12 + 6) + 8) =
                               *(undefined4 *)(*(int *)(puVar12 + 6) + 0x14);
                          uVar4 = *(undefined4 *)(*(int *)(puVar12 + 6) + 8);
                          *(undefined4 *)(puVar12 + 0x20) = uVar4;
                          *(undefined4 *)(*(int *)(puVar14 + 6) + 0x2c) = uVar4;
                          *(undefined4 *)(*(int *)(puVar14 + 6) + 0x20) =
                               *(undefined4 *)(*(int *)(puVar14 + 6) + 0x2c);
                          *(undefined4 *)(puVar14 + 0x1a) =
                               *(undefined4 *)(*(int *)(puVar14 + 6) + 0x20);
                        }
                        if (*(int *)(puVar8 + 0x1a) < *(int *)(puVar12 + 0x1a)) {
                          puVar14 = AllocateShadowPolygon(*puVar12,4,0,(uint)puVar12);
                          if (puVar14 == (undefined2 *)0x0) {
                            return;
                          }
                          puVar12 = (undefined2 *)(DAT_1003b9ac + iVar11 * 0x44);
                          *(undefined4 *)(*(int *)(puVar12 + 6) + 0x2c) =
                               *(undefined4 *)(DAT_1003b9ac + 0x34 + iVar7 * 0x44);
                          *(undefined4 *)(*(int *)(puVar12 + 6) + 0x20) =
                               *(undefined4 *)(*(int *)(puVar12 + 6) + 0x2c);
                          uVar4 = *(undefined4 *)(*(int *)(puVar12 + 6) + 0x20);
                          *(undefined4 *)(puVar12 + 0x1a) = uVar4;
                          *(undefined4 *)(*(int *)(puVar14 + 6) + 0x14) = uVar4;
                          *(undefined4 *)(*(int *)(puVar14 + 6) + 8) =
                               *(undefined4 *)(*(int *)(puVar14 + 6) + 0x14);
                          *(undefined4 *)(puVar14 + 0x20) =
                               *(undefined4 *)(*(int *)(puVar14 + 6) + 8);
                        }
                        *(byte *)(puVar12 + 1) = *(byte *)(puVar12 + 1) | 2;
                        bVar5 = true;
                        puVar14 = (undefined2 *)(DAT_1003b9ac + local_20);
                        if (puVar12 == puVar14) break;
                      }
                    }
                  }
                  else {
                    if ((!bVar6) || (*(int *)(puVar14 + 0x18) <= *(int *)(puVar10 + 0x18))) {
                      *(byte *)(puVar14 + 1) = *(byte *)(puVar14 + 1) | 2;
                      if (*(int *)(puVar10 + 0x1e) != *(int *)(puVar10 + 0x18)) {
                        if (*(int *)(puVar14 + 0x1e) == *(int *)(puVar14 + 0x18)) {
                          *(int *)(puVar10 + 0x1e) = *(int *)(puVar10 + 0x18);
                        }
                        else {
                          *(int *)(puVar10 + 0x1e) = *(int *)(puVar14 + 0x1e);
                        }
                      }
                      bVar5 = true;
                      break;
                    }
                    *(int *)(puVar14 + 0x1e) = *(int *)(puVar10 + 0x18);
                  }
                }
                else if ((!bVar6) || (*(int *)(puVar10 + 0x18) <= *(int *)(puVar14 + 0x18))) {
                  puVar10[1] = puVar10[1] | 2;
                  if (*(int *)(puVar14 + 0x1e) == *(int *)(puVar14 + 0x18)) {
LAB_10016987:
                    bVar5 = true;
                  }
                  else if (*(int *)(puVar10 + 0x1e) == *(int *)(puVar10 + 0x18)) {
                    bVar5 = true;
                    *(undefined4 *)(puVar14 + 0x1e) = *(undefined4 *)(puVar14 + 0x18);
                  }
                  else {
                    *(int *)(puVar14 + 0x1e) = *(int *)(puVar10 + 0x1e);
                    bVar5 = true;
                  }
                }
                else {
                  *(int *)(puVar10 + 0x1e) = *(int *)(puVar14 + 0x18);
                }
              }
LAB_10016bcd:
              local_c = local_c + 1;
            } while (local_c < iVar13);
          }
          local_18 = local_18 + 1;
          local_20 = local_20 + 0x44;
          iVar11 = DAT_1003b9ac;
        } while (local_18 < iVar16 + -1);
        iVar16 = DAT_1003b998;
      }
    } while (bVar5);
    if (!bVar6) {
      bVar5 = true;
      if (PlayMode == 1) break;
      bVar6 = true;
    }
  } while (bVar5);
  if (param_1 < iVar16) {
    iVar13 = param_1 * 0x44;
    local_18 = param_1;
    do {
      if ((*(byte *)(iVar11 + 2 + iVar13) & 3) == 0) {
        iVar7 = *(int *)(iVar11 + 0x3c + iVar13);
        piVar2 = (int *)(iVar11 + 0x30 + iVar13);
        if (iVar7 != *piVar2) {
          bVar6 = true;
          if (param_1 < iVar16) {
            piVar9 = (int *)(iVar11 + 0x2c + param_1 * 0x44);
            iVar15 = param_1;
            do {
              if ((((local_18 != iVar15) && ((*(byte *)((int)piVar9 + -0x2a) & 3) == 0)) &&
                  (*(int *)(iVar11 + 0x38 + iVar13) < *piVar9)) &&
                 (((piVar9[3] < *(int *)(iVar11 + 0x2c + iVar13) &&
                   (*(int *)(iVar11 + 0x40 + iVar13) < piVar9[2])) &&
                  ((piVar9[5] < *(int *)(iVar11 + 0x34 + iVar13) && (piVar9[1] <= iVar7)))))) {
                bVar6 = false;
                goto LAB_10016d0e;
              }
              iVar15 = iVar15 + 1;
              piVar9 = piVar9 + 0x11;
            } while (iVar15 < iVar16);
            bVar6 = true;
          }
LAB_10016d0e:
          if (bVar6) {
            *piVar2 = iVar7;
            iVar11 = DAT_1003b9ac;
            iVar16 = DAT_1003b998;
          }
        }
      }
      iVar13 = iVar13 + 0x44;
      local_18 = local_18 + 1;
    } while (local_18 < iVar16);
  }
  return;
}

/* 10016d50  FindShadowCasters  (inferred) */
void __cdecl FindShadowCasters(int param_1)

{
  int *piVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = DAT_1003b9b0;
  do {
    uVar2 = *(uint *)(param_1 + 0x3a);
    if ((uVar2 & 8) == 0) {
      if (*(int *)(param_1 + 8) != 0) {
        FindShadowCasters(*(int *)(param_1 + 8) + param_1);
        iVar5 = DAT_1003b9b0;
      }
    }
    else if (((((byte)uVar2 & 7) == 6) && (*(int *)(param_1 + 8) != 0)) && ((uVar2 & 0x20) == 0)) {
      iVar3 = *(int *)(param_1 + 8) + param_1;
      iVar4 = iVar5;
      do {
        iVar5 = iVar4;
        if (iVar4 < 0x14) {
          iVar5 = iVar4 + 1;
          (&DAT_1003ba60)[iVar4 * 0x12] = *(undefined2 *)(iVar3 + 6);
          DAT_1003b9b0 = iVar5;
        }
        piVar1 = (int *)(iVar3 + 0xc);
        iVar3 = iVar3 + *piVar1;
        iVar4 = iVar5;
      } while (*piVar1 != 0);
    }
    else if (iVar5 < 0x14) {
      DAT_1003b9b0 = iVar5 + 1;
      (&DAT_1003ba60)[iVar5 * 0x12] = *(undefined2 *)(param_1 + 6);
      iVar5 = DAT_1003b9b0;
    }
    piVar1 = (int *)(param_1 + 0xc);
    param_1 = param_1 + *piVar1;
  } while (*piVar1 != 0);
  return;
}

/* 10016df0  RemoveShadowCaster  (inferred) */
void __cdecl RemoveShadowCaster(short param_1)

{
  short sVar1;
  byte *pbVar2;
  void *pvVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  int iVar7;
  int iVar8;
  
  iVar8 = 0;
  if (0 < DAT_1003b9b0) {
    piVar6 = &DAT_1003ba64;
    do {
      if ((short)piVar6[-1] == param_1) {
        iVar5 = piVar6[1] - *piVar6;
        if (0 < iVar5) {
          pbVar2 = (byte *)(DAT_1003b9ac + *piVar6 * 0x44 + 2);
          do {
            *pbVar2 = *pbVar2 | 6;
            pbVar2 = pbVar2 + 0x44;
            iVar5 = iVar5 + -1;
          } while (iVar5 != 0);
        }
        *(undefined2 *)(piVar6 + -1) = 0xffff;
      }
      iVar8 = iVar8 + 1;
      piVar6 = piVar6 + 9;
    } while (iVar8 < DAT_1003b9b0);
  }
  pvVar3 = GetObjectRecord(param_1,0);
  if ((((byte)*(undefined4 *)((int)pvVar3 + 0x3a) & 7) == 6) && (*(int *)((int)pvVar3 + 8) != 0)) {
    iVar5 = (int)pvVar3 + *(int *)((int)pvVar3 + 8);
    iVar8 = DAT_1003b9b0;
    do {
      sVar1 = *(short *)(iVar5 + 6);
      iVar4 = 0;
      if (0 < iVar8) {
        piVar6 = &DAT_1003ba64;
        do {
          if ((short)piVar6[-1] == sVar1) {
            iVar7 = piVar6[1] - *piVar6;
            if (0 < iVar7) {
              pbVar2 = (byte *)(DAT_1003b9ac + *piVar6 * 0x44 + 2);
              do {
                *pbVar2 = *pbVar2 | 6;
                pbVar2 = pbVar2 + 0x44;
                iVar7 = iVar7 + -1;
              } while (iVar7 != 0);
              iVar8 = DAT_1003b9b0;
            }
            *(undefined2 *)(piVar6 + -1) = 0xffff;
          }
          iVar4 = iVar4 + 1;
          piVar6 = piVar6 + 9;
        } while (iVar4 < iVar8);
      }
      piVar6 = (int *)(iVar5 + 0xc);
      iVar5 = iVar5 + *piVar6;
    } while (*piVar6 != 0);
  }
  return;
}

/* 10016ee0  CueSound  (registered) */
void CueSound(void)

{
  int iVar1;
  byte bVar2;
  int iVar3;
  int iVar4;
  void *pvVar5;
  undefined4 uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int *piVar10;
  short objectId;
  undefined1 auStack_3e [2];
  undefined1 auStack_3c [2];
  undefined1 auStack_3a [2];
  int iStack_38;
  int iStack_34;
  int iStack_30;
  uint local_2c;
  int local_28;
  uint local_24;
  uint local_20;
  undefined2 local_1c;
  uint local_1a;
  undefined1 uStack_14;
  byte bStack_13;
  char cStack_12;
  byte bStack_11;
  byte bStack_10;
  undefined1 uStack_f;
  byte bStack_e;
  byte bStack_d;
  undefined1 uStack_c;
  byte bStack_b;
  undefined1 uStack_a;
  undefined1 uStack_9;
  
  piVar10 = (int *)0x0;
  iVar3 = PopScl(0);
  bVar2 = (byte)iVar3;
  iVar3 = PopScl(0);
  local_28 = (int)(short)iVar3;
  iVar3 = PopScl(0);
  iVar4 = PopScl(0);
  local_2c = CONCAT31(local_2c._1_3_,(char)iVar4);
  iVar4 = PopScl(1);
  local_24 = PopScl(0);
  local_1a = local_24 & 0xff;
  local_1c = 5;
  local_20 = local_24;
  (**(code **)(*(int *)(*(int *)(ViewerCallbacks + 0x2b8) + 0x180 +
                       **(short **)(ViewerCallbacks + 0x304) * 4) + 0x18))(&local_20);
  if (bVar2 < 0x10) {
    objectId = (short)iVar4;
    pvVar5 = GetObjectRecord(objectId,0x1d);
    if (pvVar5 == (void *)0x0) {
      cStack_12 = (char)local_2c;
    }
    else {
      cStack_12 = *(char *)((int)pvVar5 + (local_2c & 0xff) * 2 + 4) + '\x01';
      local_2c = CONCAT31(local_2c._1_3_,cStack_12);
    }
    if (local_28 < 0) {
      pvVar5 = GetObjectRecord(objectId,3);
      if (pvVar5 == (void *)0x0) {
        pvVar5 = GetObjectRecord(objectId,0);
        if (pvVar5 == (void *)0x0) {
          iStack_30 = 0;
          iStack_34 = 0;
          iStack_38 = 0;
        }
        else {
          iStack_38 = *(int *)((int)pvVar5 + 0x1a) >> 1;
          iStack_34 = *(int *)((int)pvVar5 + 0x1e) >> 1;
          iStack_30 = *(int *)((int)pvVar5 + 0x22) >> 1;
        }
      }
      else {
        iStack_38 = *(int *)((int)pvVar5 + 0x12);
        iStack_34 = *(int *)((int)pvVar5 + 0x16);
        iStack_30 = *(int *)((int)pvVar5 + 0x1a);
      }
      AbsolutePosition(&iStack_38,&iStack_34,&iStack_30,iVar4,0,auStack_3e,auStack_3a,auStack_3c);
      iVar1 = iStack_34;
      iVar4 = *(int *)(ViewerCallbacks + 0x194);
      uVar6 = FUN_100012a0(*(int *)(iVar4 + 0x36) - iStack_38,*(int *)(iVar4 + 0x3a) - iStack_34,
                           *(int *)(iVar4 + 0x3e) - iStack_30,auStack_3e);
      iVar7 = *(int *)(iVar4 + 0x36);
      if (iStack_38 < iVar7) {
        iVar7 = iVar7 - iStack_38;
      }
      else {
        iVar7 = iStack_38 - iVar7;
      }
      iVar8 = *(int *)(iVar4 + 0x3a);
      if (iStack_34 < iVar8) {
        iVar8 = iVar8 - iStack_34;
      }
      else {
        iVar8 = iStack_34 - iVar8;
      }
      iVar9 = *(int *)(iVar4 + 0x3e);
      if (iStack_30 < iVar9) {
        iVar9 = iVar9 - iStack_30;
      }
      else {
        iVar9 = iStack_30 - iVar9;
      }
      iStack_38 = (local_28 * -0x80) / (iVar7 + iVar8 + iVar9);
      iVar7 = 0x7f;
      if (iStack_38 < 0x80) {
        iVar7 = iStack_38;
      }
      bStack_11 = (byte)(-CONCAT22((short)((uint)uVar6 >> 0x10),
                                   *(short *)(iVar4 + 0x50) + *(short *)(iVar4 + 0x56)) -
                         CONCAT22((short)((uint)iVar1 >> 0x10),(short)uVar6) >> 9) & 0x7f;
      bStack_13 = bVar2 | 0xb0;
      uStack_f = (char)local_2c;
      bStack_e = bVar2 | 0x90;
      uStack_14 = 0xb;
      cStack_12 = '7';
      uStack_c = (undefined1)iVar7;
      uStack_a = 0x66;
      uStack_9 = (undefined1)local_24;
      bStack_10 = bVar2 | 0xc0;
      bStack_d = (byte)iVar3;
      bStack_b = bStack_13;
    }
    else {
      bStack_13 = bVar2 | 0xc0;
      bStack_11 = bVar2 | 0x90;
      bStack_e = bVar2 | 0xb0;
      uStack_14 = 8;
      uStack_f = (undefined1)local_28;
      bStack_d = 0x66;
      uStack_c = (undefined1)local_24;
      bStack_10 = (byte)iVar3;
    }
    piVar10 = (int *)(**(code **)(*(int *)(*(int *)(ViewerCallbacks + 0x2b8) + 0x180 +
                                          **(short **)(ViewerCallbacks + 0x304) * 4) + 0xc))
                               (&uStack_14);
  }
  if (piVar10 == (int *)0x0) {
    PushScl(0,-1);
    return;
  }
  PushScl(0,*piVar10);
  return;
}

/* 100171d0  FUN_100171d0  (call target) */
undefined2 * __cdecl FUN_100171d0(char *param_1)

{
  undefined2 *puVar1;
  FILE *_File;
  int iVar2;
  uint uVar3;
  byte *pbVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  code *pcVar8;
  int iVar9;
  int iVar10;
  int local_80;
  undefined2 *local_7c;
  byte local_78 [20];
  char local_64 [8];
  char local_5c [16];
  int local_4c;
  short local_44;
  short local_42;
  
  _File = fopen(param_1,&DAT_1001bb08);
  pcVar8 = fread_exref;
  if (_File == (FILE *)0x0) {
    return (undefined2 *)0x0;
  }
  fread(local_64,1,0x2c,_File);
  iVar2 = strncmp(local_64,&DAT_1001bbd4,4);
  if ((iVar2 == 0) && (iVar2 = strncmp(local_5c,s_WAVEfmt_1001bbc8,8), iVar2 != 0)) {
LAB_10017447:
    fclose(_File);
    return (undefined2 *)0x0;
  }
  fseek(_File,0xc,0);
  fread(&local_80,1,4,_File);
  while (local_80 != 0x61746164) {
    fread(&local_80,1,4,_File);
    fseek(_File,local_80,1);
    fread(&local_80,1,4,_File);
  }
  fread(&local_80,1,4,_File);
  if (local_42 == 8) {
    if (1 < local_44) {
      local_80 = local_80 / (int)local_44;
    }
  }
  else {
    if (local_42 != 0x10) goto LAB_10017447;
    local_80 = (local_80 * 2) / (int)local_44;
  }
  if (0x19000 < local_80) {
    local_80 = 0x19000;
  }
  local_7c = (undefined2 *)HeapAllocate(local_80 + 0xd);
  if (local_7c == (undefined2 *)0x0) {
    return (undefined2 *)0x0;
  }
  *(int *)(local_7c + 1) = local_80 + 0xc;
  if (local_4c != 0x2b11) {
    if (local_4c == 0x5622) {
      *(undefined1 *)(local_7c + 3) = 0x34;
      goto LAB_10017354;
    }
    if (local_4c == 0xac44) {
      *(undefined1 *)(local_7c + 3) = 0x28;
      goto LAB_10017354;
    }
  }
  *(undefined1 *)(local_7c + 3) = 0x40;
LAB_10017354:
  *(undefined4 *)(local_7c + 4) = 3;
  if (local_42 == 8) {
    iVar2 = 0;
    *local_7c = 0;
    if (0 < local_80) {
      do {
        fread(local_78,1,(int)local_44,_File);
        iVar9 = (int)local_44;
        uVar3 = 0;
        uVar6 = 0;
        if (0 < iVar9) {
          uVar5 = 0;
          do {
            uVar3 = uVar3 + local_78[uVar5];
            uVar6 = uVar6 + 1;
            uVar5 = uVar6 & 0xffff;
          } while ((int)uVar5 < iVar9);
        }
        *(byte *)(iVar2 + 0xc + (int)local_7c) =
             (byte)((longlong)(ulonglong)(uVar3 & 0xffff) / (longlong)iVar9) ^ 0x80;
        iVar2 = iVar2 + 1;
      } while (iVar2 < local_80);
    }
  }
  else {
    *local_7c = 1;
    iVar2 = 0;
    if (0 < local_80) {
      do {
        (*pcVar8)(local_78,1,(int)local_44,_File);
        iVar10 = 0;
        iVar9 = (int)local_44 / 2;
        if (0 < iVar9) {
          pbVar4 = local_78;
          iVar7 = iVar9;
          do {
            iVar10 = iVar10 + *(short *)pbVar4;
            pbVar4 = pbVar4 + 2;
            iVar7 = iVar7 + -1;
          } while (iVar7 != 0);
          pcVar8 = fread_exref;
        }
        iVar7 = iVar2 + 2;
        *(short *)(iVar2 + 0xc + (int)local_7c) = (short)(iVar10 / iVar9);
        iVar2 = iVar7;
      } while (iVar7 < local_80);
    }
  }
  puVar1 = local_7c;
  fclose(_File);
  return puVar1;
}

/* 10017460  LoadWav  (registered) */
void LoadWav(void)

{
  int iVar1;
  short sVar2;
  int iVar3;
  char *pcVar4;
  undefined2 *puVar5;
  int iVar6;
  short *psVar7;
  
  iVar3 = PopScl(0);
  pcVar4 = (char *)FUN_100013d0(0x40);
  psVar7 = (short *)(**(int **)(ViewerCallbacks + 0x2f4) + 0x100);
  for (; 1 < iVar3; iVar3 = iVar3 + -1) {
    if (*psVar7 == -1) goto LAB_100174ac;
    psVar7 = (short *)((int)psVar7 + *(int *)(psVar7 + 1));
  }
  if (*psVar7 != -1) {
    puVar5 = FUN_100171d0(pcVar4);
    if (puVar5 == (undefined2 *)0x0) {
      PushScl(0,-1);
      return;
    }
    iVar3 = *(int *)(puVar5 + 1) - *(int *)(psVar7 + 1);
    while( true ) {
      sVar2 = FUN_10001320(psVar7,*(undefined4 *)(puVar5 + 1),*(undefined4 *)(psVar7 + 1),
                           **(int **)(ViewerCallbacks + 0x2f8) + **(int **)(ViewerCallbacks + 0x2f4)
                           ,puVar5,(**(int **)(ViewerCallbacks + 0x2fc) - (int)psVar7) +
                                   **(int **)(ViewerCallbacks + 0x2f4));
      if (sVar2 == 0) {
        HeapRelease(puVar5);
        **(int **)(ViewerCallbacks + 0x2fc) = **(int **)(ViewerCallbacks + 0x2fc) + iVar3;
        iVar6 = **(int **)(ViewerCallbacks + 0x2f4);
        iVar1 = *(int *)(iVar6 + 0xf0);
        if ((iVar1 != 0) && (psVar7 <= (short *)(iVar1 + iVar6))) {
          *(int *)(iVar6 + 0xf0) = iVar1 + iVar3;
        }
        iVar1 = *(int *)(iVar6 + 0xec);
        if ((iVar1 != 0) && (psVar7 <= (short *)(**(int **)(ViewerCallbacks + 0x2f4) + iVar1))) {
          *(int *)(iVar6 + 0xec) = iVar3 + iVar1;
        }
        (**(code **)(*(int *)(*(int *)(ViewerCallbacks + 0x2b8) + 0x180 +
                             **(short **)(ViewerCallbacks + 0x304) * 4) + 4))
                  (**(undefined4 **)(ViewerCallbacks + 0x2f4));
        PushScl(0,0);
        return;
      }
      iVar6 = HeapResize(**(undefined4 **)(ViewerCallbacks + 0x2f4),
                         (**(int **)(ViewerCallbacks + 0x2f8) * 3) / 2);
      if (iVar6 == 0) break;
      (**(code **)(*(int *)(*(int *)(ViewerCallbacks + 0x2b8) + 0x180 +
                           **(short **)(ViewerCallbacks + 0x304) * 4) + 4))(iVar6);
      iVar1 = **(int **)(ViewerCallbacks + 0x2f4);
      **(int **)(ViewerCallbacks + 0x2f4) = iVar6;
      psVar7 = (short *)((int)psVar7 + (iVar6 - iVar1));
      **(int **)(ViewerCallbacks + 0x2f8) = (**(int **)(ViewerCallbacks + 0x2f8) * 3) / 2;
    }
    HeapRelease(puVar5);
    PushScl(0,-3);
    return;
  }
LAB_100174ac:
  PushScl(0,-2);
  return;
}

/* 10017670  ShutUp  (registered) */
void ShutUp(void)

{
  undefined1 uVar1;
  
  DAT_1001bbf0 = 1;
  uVar1 = **(undefined1 **)(ViewerCallbacks + 0x424);
  **(undefined1 **)(ViewerCallbacks + 0x424) = 0xff;
  (**(code **)(*(int *)(*(int *)(ViewerCallbacks + 0x2b8) + 0x180 +
                       **(short **)(ViewerCallbacks + 0x304) * 4) + 0x10))(0);
  **(undefined1 **)(ViewerCallbacks + 0x424) = uVar1;
  DAT_1001bbf0 = 0;
  return;
}

/* 100176d0  FUN_100176d0  (call target) */
void FUN_100176d0(void)

{
  if (DAT_1003b9d0 != 0) {
    free((void *)DAT_1003b9d0);
  }
  if (DAT_1003b9d4 != 0) {
    free((void *)DAT_1003b9d4);
  }
  return;
}

/* 10017700  StudInit  (registered) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void StudInit(void)

{
  int iVar1;
  int iVar2;
  void *pvVar3;
  int iVar4;
  short *psVar5;
  
  DAT_1001bbf0 = 1;
  FUN_100176d0();
  iVar1 = FUN_100013d0(0x43);
  iVar2 = FUN_100013d0(0x46);
  DAT_1003b9c8 = PopScl(0);
  DAT_1003b9cc = DAT_1003b9c8 * 2 + 1;
  if ((((DAT_1003b9c8 != 0) && (iVar2 != 0)) && (iVar1 != 0)) &&
     (DAT_1003b9d0 = malloc((DAT_1003b9cc + DAT_1003b9c8) * 4), DAT_1003b9d0 != (short *)0x0)) {
    DAT_1003b9d4 = (int)malloc(DAT_1001bbdc * 6);
    if ((void *)DAT_1003b9d4 != (void *)0x0) {
      iVar4 = 0;
      DAT_1003b9d8 = DAT_1003b9d4 + DAT_1001bbdc * 2;
      if (0 < DAT_1003b9cc) {
        do {
          pvVar3 = GetObjectRecord(*(short *)(iVar2 + iVar4 * 2),0);
          if (pvVar3 == (void *)0x0) {
            free(DAT_1003b9d0);
            free((void *)DAT_1003b9d4);
            DAT_1003b9d0 = (short *)0x0;
            DAT_1003b9d4 = 0;
            goto LAB_1001779b;
          }
          DAT_1003b9d0[iVar4] = *(short *)((int)pvVar3 + 0x36);
          iVar4 = iVar4 + 1;
        } while (iVar4 < DAT_1003b9cc);
      }
      DAT_1003b9c4 = DAT_1003b9d0 + DAT_1003b9cc;
      DAT_1003b9c0 = DAT_1003b9c4 + DAT_1003b9cc;
      iVar4 = 0;
      if (0 < DAT_1003b9cc) {
        do {
          DAT_1003b9c4[iVar4] = *(short *)(iVar2 + iVar4 * 2);
          iVar4 = iVar4 + 1;
        } while (iVar4 < DAT_1003b9cc);
      }
      iVar2 = 0;
      if (0 < DAT_1003b9c8) {
        do {
          iVar4 = *(int *)(iVar1 + iVar2 * 4);
          iVar2 = iVar2 + 1;
          *(float *)(DAT_1003b9c0 + iVar2 * 2 + -2) = (float)(iVar4 * iVar4);
        } while (iVar2 < DAT_1003b9c8);
      }
      _DAT_1003ba18 = (float)*(int *)(iVar1 + -4 + DAT_1003b9c8 * 4);
      DAT_1003b9dc = 0;
      iVar1 = 0;
      do {
        pvVar3 = GetObjectRecord((short)iVar1,0);
        if (pvVar3 != (void *)0x0) {
          iVar2 = 0;
          if (0 < DAT_1003b9cc) {
            psVar5 = DAT_1003b9c4;
            do {
              if ((uint)*(ushort *)((int)pvVar3 + 6) == (int)*psVar5) break;
              iVar2 = iVar2 + 1;
              psVar5 = psVar5 + 1;
            } while (iVar2 < DAT_1003b9cc);
          }
          if ((iVar2 == DAT_1003b9cc) && (iVar2 = 0, 0 < DAT_1003b9cc)) {
            psVar5 = DAT_1003b9d0;
            do {
              if (*(short *)((int)pvVar3 + 0x36) == *psVar5) {
                *(undefined2 *)(DAT_1003b9d4 + DAT_1003b9dc * 2) = *(undefined2 *)((int)pvVar3 + 6);
                DAT_1003b9dc = DAT_1003b9dc + 1;
                break;
              }
              iVar2 = iVar2 + 1;
              psVar5 = psVar5 + 1;
            } while (iVar2 < DAT_1003b9cc);
          }
        }
        if ((DAT_1001bbdc <= DAT_1003b9dc) || (iVar1 = iVar1 + 1, 0x7fbb < iVar1)) {
          DAT_1003b9e0 = 1;
          PushScl(0,DAT_1003b9dc);
          DAT_1001bbf0 = 0;
          return;
        }
      } while( true );
    }
    free(DAT_1003b9d0);
    DAT_1003b9d0 = (short *)0x0;
  }
LAB_1001779b:
  PushScl(0,-1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10017960  StudDisp  (registered) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void StudDisp(void)

{
  uint uVar1;
  
  DAT_1001bbf0 = 1;
  uVar1 = PopScl(0);
  if (((uVar1 & 6) == 0) && ((_DAT_1003b9e4 & 6) != 0)) {
    FUN_100179a0();
  }
  _DAT_1003b9e4 = uVar1;
  DAT_1001bbf0 = 0;
  return;
}

/* 100179a0  FUN_100179a0  (call target) */
void FUN_100179a0(void)

{
  void *pvVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = 0;
  if ((DAT_1003b9e0 != 0) && ((DAT_1003b9e4 & 6) != 0)) {
    pvVar1 = GetObjectRecord(*DAT_1003b9c4,0);
    if (pvVar1 != (void *)0x0) {
      iVar3 = *(int *)((int)pvVar1 + 0x10);
    }
    iVar2 = 0;
    if (0 < DAT_1003b9dc) {
      do {
        pvVar1 = GetObjectRecord(*(short *)(DAT_1003b9d4 + iVar2 * 2),0);
        if (pvVar1 != (void *)0x0) {
          FUN_10018080(pvVar1,iVar3);
          *(undefined4 *)((int)pvVar1 + 0x2e) = 0;
          *(undefined4 *)((int)pvVar1 + 0x2a) = 0;
          *(undefined4 *)((int)pvVar1 + 0x26) = 0;
          *(undefined4 *)((int)pvVar1 + 0x22) = DAT_1001b6d8;
          *(undefined4 *)((int)pvVar1 + 0x1a) = DAT_1001b6d8;
          *(undefined4 *)((int)pvVar1 + 0x1e) = DAT_1001b6dc;
          *(uint *)((int)pvVar1 + 0x3e) = *(uint *)((int)pvVar1 + 0x3e) | 0x80000000;
        }
        iVar2 = iVar2 + 1;
      } while (iVar2 < DAT_1003b9dc);
    }
  }
  return;
}

/* 10017a50  UpdateStuds  (viewer hook) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void UpdateStuds(void)

{
  void *pvVar1;
  short *psVar2;
  int iVar3;
  
  _DAT_1003ba28 =
       (float)(*(ushort *)(*(int *)(ViewerCallbacks + 0x194) + 8) + 1 +
              (uint)*(ushort *)(*(int *)(ViewerCallbacks + 0x194) + 10)) * 0.5;
  _DAT_1003ba30 =
       (float)(*(ushort *)(*(int *)(ViewerCallbacks + 0x194) + 0xc) + 1 +
              (uint)*(ushort *)(*(int *)(ViewerCallbacks + 0x194) + 0xe)) * 0.5;
  _DAT_1003ba10 =
       (float)(int)(((uint)*(ushort *)(*(int *)(ViewerCallbacks + 0x194) + 10) -
                    (uint)*(ushort *)(*(int *)(ViewerCallbacks + 0x194) + 8)) + 1) * 0.5;
  _DAT_1003ba14 =
       (float)(int)(((uint)*(ushort *)(*(int *)(ViewerCallbacks + 0x194) + 0xe) -
                    (uint)*(ushort *)(*(int *)(ViewerCallbacks + 0x194) + 0xc)) + 1) * 0.5;
  if ((DAT_1003b9e0 != 0) && ((DAT_1003b9e4 & 6) != 0)) {
    iVar3 = 0;
    psVar2 = DAT_1001bc5c;
    if (0 < DAT_1001bc6c) {
      do {
        if ((*(byte *)(psVar2 + 0x42) & 1) != 0) {
          FUN_10009170(psVar2);
        }
        iVar3 = iVar3 + 1;
        psVar2 = psVar2 + 0x4c;
      } while (iVar3 < DAT_1001bc6c);
    }
    iVar3 = 0;
    if (0 < DAT_1003b9dc) {
      do {
        pvVar1 = GetObjectRecord(*(short *)(DAT_1003b9d4 + iVar3 * 2),0);
        if (pvVar1 != (void *)0x0) {
          *(uint *)((int)pvVar1 + 0x3e) = *(uint *)((int)pvVar1 + 0x3e) | 0x80000000;
        }
        iVar3 = iVar3 + 1;
      } while (iVar3 < DAT_1003b9dc);
    }
    DAT_1003b9e8 = 0;
    DAT_1003c9cc = 0;
    FUN_1000e6b0((float *)&DAT_1003ba1c,(float *)&DAT_1003ba20,(float *)&DAT_1003ba24);
    iVar3 = **(int **)(ViewerCallbacks + 0x1c8);
    if (*(int *)(iVar3 + 0x108) != 0) {
      FUN_10017bf0((void *)(*(int *)(iVar3 + 0x108) + iVar3 + 0x100));
    }
    if (*(int *)(iVar3 + 0x10c) != 0) {
      FUN_10017bf0((void *)(*(int *)(iVar3 + 0x10c) + iVar3 + 0x100));
    }
  }
  return;
}

/* 10017bf0  FUN_10017bf0  (call target) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10017bf0(void *param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  ushort objectId;
  bool bVar7;
  char cVar8;
  void *pvVar9;
  uint uVar10;
  void *pvVar11;
  void *pvVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  
  pvVar11 = param_1;
  pvVar12 = param_1;
  do {
    if (((*(uint *)((int)pvVar12 + 0x3e) & 0x80000000) == 0) &&
       ((*(uint *)((int)pvVar12 + 0x3a) & 0x10000000) == 0)) {
      objectId = *(ushort *)((int)pvVar12 + 6);
      FUN_1000e450();
      fVar13 = (float)*(int *)((int)pvVar12 + 0x26);
      fVar14 = (float)*(int *)((int)pvVar12 + 0x2a);
      fVar15 = (float)*(int *)((int)pvVar12 + 0x2e);
      iVar2 = *(int *)((int)pvVar12 + 0x1a);
      param_1 = (void *)(float)*(int *)((int)pvVar12 + 0x1e);
      iVar3 = *(int *)((int)pvVar12 + 0x22);
      pvVar9 = GetObjectRecord(objectId,3);
      if ((pvVar9 != (void *)0x0) &&
         (((*(short *)((int)pvVar9 + 4) != 0 || (*(short *)((int)pvVar9 + 6) != 0)) ||
          (*(short *)((int)pvVar9 + 8) != 0)))) {
        iVar4 = *(int *)((int)pvVar9 + 0x1a);
        iVar5 = *(int *)((int)pvVar9 + 0x16);
        iVar6 = *(int *)((int)pvVar9 + 0x12);
        FUN_1000e2a0((float)iVar6 + fVar13,(float)iVar5 + fVar14,(float)iVar4 + fVar15);
        FUN_1000df40(-*(short *)((int)pvVar9 + 4),*(short *)((int)pvVar9 + 6),
                     -*(short *)((int)pvVar9 + 8));
        fVar15 = -(float)iVar4;
        fVar14 = -(float)iVar5;
        fVar13 = -(float)iVar6;
      }
      FUN_1000e2a0(fVar13,fVar14,fVar15);
      bVar7 = false;
      if ((CadRecords != 0) &&
         (pvVar11 = *(void **)(CadRecords + (uint)objectId * 4), pvVar11 != (void *)0x0)) {
        param_1 = (void *)((float)param_1 + _DAT_1001b6e4);
        bVar7 = true;
      }
      cVar8 = TransformStudBounds(0.0,0.0,0.0,(float)iVar2,(float)param_1,(float)iVar3);
      if (cVar8 == '\0') {
        if ((bVar7) &&
           (((uVar10 = *(uint *)((int)pvVar12 + 0x3a) & 1, uVar10 == 0 && ((DAT_1003b9e4 & 4) != 0))
            || ((uVar10 != 0 && ((DAT_1003b9e4 & 2) != 0)))))) {
          PlaceStudRows(pvVar12,(int)pvVar11);
        }
        if (*(int *)((int)pvVar12 + 8) != 0) {
          FUN_10017bf0((void *)(*(int *)((int)pvVar12 + 8) + (int)pvVar12));
        }
      }
      FUN_1000e480();
    }
    piVar1 = (int *)((int)pvVar12 + 0xc);
    pvVar12 = (void *)((int)pvVar12 + *piVar1);
  } while (*piVar1 != 0);
  return;
}

/* 10017dc0  TransformStudBounds  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl
TransformStudBounds(float param_1,float param_2,float param_3,float param_4,float param_5,
                   float param_6)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float *pfVar4;
  float *pfVar5;
  int iVar6;
  float local_60;
  float local_5c;
  float local_58;
  float local_54;
  float local_50;
  float local_4c;
  float local_48;
  float local_44;
  float local_40;
  float local_3c;
  float local_38;
  float local_34;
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
  
  local_30 = param_4 + param_1;
  local_44 = param_5 + param_2;
  local_4c = param_6 + param_3;
  local_20 = param_2;
  local_2c = param_2;
  local_50 = param_2;
  local_5c = param_2;
  local_10 = param_3;
  local_28 = param_3;
  local_40 = param_3;
  local_58 = param_3;
  local_48 = param_1;
  local_3c = param_1;
  local_54 = param_1;
  local_60 = param_1;
  local_38 = local_44;
  local_34 = local_4c;
  local_24 = local_30;
  local_1c = local_4c;
  local_18 = local_30;
  local_14 = local_44;
  local_c = local_30;
  local_8 = local_44;
  local_4 = local_4c;
  pfVar4 = (float *)FUN_1000e490();
  pfVar5 = &local_60;
  iVar6 = 8;
  do {
    TransformPointInPlace(pfVar5,pfVar4);
    pfVar5 = pfVar5 + 3;
    iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
  fVar3 = (local_60 + local_c) * 0.5;
  fVar1 = (local_5c + local_8) * 0.5;
  fVar2 = (local_58 + local_4) * 0.5;
  _DAT_1003ba2c = fVar2 * fVar2 + fVar1 * fVar1 + fVar3 * fVar3;
  ClassifyStudBounds((int)&local_60,8);
  return;
}

/* 10017f30  ClassifyStudBounds  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

short __cdecl ClassifyStudBounds(int param_1,int param_2)

{
  float fVar1;
  ushort uVar2;
  byte bVar3;
  byte bVar4;
  float *pfVar5;
  byte local_8;
  
  uVar2 = 0;
  bVar4 = 0xff;
  if (0 < param_2) {
    pfVar5 = (float *)(param_1 + 8);
    do {
      fVar1 = _DAT_1003ba24 * *pfVar5;
      local_8 = (byte)uVar2;
      bVar3 = (((((_DAT_1003ba18 < *pfVar5) * '\x02' + (fVar1 < 0.0)) * '\x02' +
                (fVar1 < -(pfVar5[-1] * _DAT_1003ba20))) * '\x02' +
               (fVar1 < pfVar5[-1] * _DAT_1003ba20)) * '\x02' +
              (fVar1 < -(pfVar5[-2] * _DAT_1003ba1c))) * '\x02' +
              (fVar1 < pfVar5[-2] * _DAT_1003ba1c);
      pfVar5 = pfVar5 + 3;
      bVar4 = bVar4 & bVar3;
      param_2 = param_2 + -1;
      uVar2 = (ushort)(local_8 | bVar3);
    } while (param_2 != 0);
  }
  return uVar2 * 0x100 + (ushort)bVar4;
}

/* 10018080  FUN_10018080  (call target) */
void __cdecl FUN_10018080(void *param_1,int param_2)

{
  int iVar1;
  void *pvVar2;
  void *pvVar3;
  
  iVar1 = *(int *)((int)param_1 + 0x10);
  if (iVar1 == param_2) {
    return;
  }
  if (iVar1 == 0) {
LAB_100180c2:
    pvVar2 = GetObjectRecord(0,0);
  }
  else {
    if ((void *)(iVar1 + *(int *)(iVar1 + 8)) == param_1) {
      if (*(int *)((int)param_1 + 0xc) == 0) {
        *(undefined4 *)(iVar1 + 8) = 0;
      }
      else {
        *(int *)(iVar1 + 8) = (int)param_1 + (*(int *)((int)param_1 + 0xc) - iVar1);
      }
      goto LAB_10018101;
    }
    if (iVar1 == 0) goto LAB_100180c2;
    pvVar2 = (void *)(iVar1 + *(int *)(iVar1 + 8));
  }
  iVar1 = *(int *)((int)pvVar2 + 0xc);
  while ((iVar1 != 0 && (pvVar3 = (void *)(iVar1 + (int)pvVar2), pvVar3 != param_1))) {
    pvVar2 = pvVar3;
    iVar1 = *(int *)((int)pvVar3 + 0xc);
  }
  if (*(int *)((int)pvVar2 + 0xc) != 0) {
    if (*(int *)((int)param_1 + 0xc) == 0) {
      *(undefined4 *)((int)pvVar2 + 0xc) = 0;
    }
    else {
      *(int *)((int)pvVar2 + 0xc) = (int)param_1 + (*(int *)((int)param_1 + 0xc) - (int)pvVar2);
    }
  }
LAB_10018101:
  *(undefined4 *)((int)param_1 + 0xc) = 0;
  *(int *)((int)param_1 + 0x10) = param_2;
  if (param_2 != 0) {
    if (*(int *)(param_2 + 8) == 0) {
      *(undefined4 *)((int)param_1 + 0xc) = 0;
      *(int *)(param_2 + 8) = (int)param_1 - param_2;
      return;
    }
    *(int *)((int)param_1 + 0xc) = (param_2 - (int)param_1) + *(int *)(param_2 + 8);
    *(int *)(param_2 + 8) = (int)param_1 - param_2;
    return;
  }
  pvVar2 = GetObjectRecord(0,0);
  if (pvVar2 != (void *)0x0) {
    if (*(int *)((int)pvVar2 + 0xc) == 0) {
      *(undefined4 *)((int)param_1 + 0xc) = 0;
      *(int *)((int)pvVar2 + 0xc) = (int)param_1 - (int)pvVar2;
      return;
    }
    *(int *)((int)param_1 + 0xc) = (int)pvVar2 + (*(int *)((int)pvVar2 + 0xc) - (int)param_1);
    *(int *)((int)pvVar2 + 0xc) = (int)param_1 - (int)pvVar2;
  }
  return;
}

/* 10018170  WrapAssembly  (inferred) */
void __cdecl WrapAssembly(int param_1,int param_2)

{
  ushort uVar1;
  void *pvVar2;
  undefined2 extraout_var;
  int iVar3;
  int iVar4;
  int iVar5;
  int local_5c;
  int local_58;
  int local_54;
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  undefined1 local_14 [20];
  
  local_34 = 0;
  if (((param_1 == 0) || (*(int *)(param_1 + 8) == 0)) || (*(short *)(param_1 + 6) == 0)) {
    return;
  }
  iVar5 = param_1 + *(int *)(param_1 + 8);
  do {
    if ((*(uint *)(iVar5 + 0x3e) & 0x80000000) == 0) {
      local_5c = *(int *)(iVar5 + 0x26);
      local_54 = *(int *)(iVar5 + 0x2a);
      local_40 = *(int *)(iVar5 + 0x2e);
      local_58 = local_5c + *(int *)(iVar5 + 0x1a);
      local_50 = local_54 + *(int *)(iVar5 + 0x1e);
      local_30 = local_40 + *(int *)(iVar5 + 0x22);
      pvVar2 = GetObjectRecord(*(short *)(iVar5 + 6),3);
      if ((pvVar2 != (void *)0x0) &&
         (((*(short *)((int)pvVar2 + 4) != 0 || (*(short *)((int)pvVar2 + 8) != 0)) ||
          (*(short *)((int)pvVar2 + 6) != 0)))) {
        ComposeWorldToLocal(CONCAT22((short)((uint)pvVar2 >> 0x10),*(short *)((int)pvVar2 + 4)),
                            CONCAT22((short)((uint)local_14 >> 0x10),
                                     *(undefined2 *)((int)pvVar2 + 6)),
                            CONCAT22(extraout_var,*(undefined2 *)((int)pvVar2 + 8)),local_14);
        iVar4 = *(int *)((int)pvVar2 + 0x12);
        iVar3 = *(int *)((int)pvVar2 + 0x16);
        uVar1 = 0;
        do {
          local_20 = 0;
          local_1c = 0;
          local_18 = 0;
          if ((uVar1 & 1) != 0) {
            local_20 = *(int *)(iVar5 + 0x1a);
          }
          if ((uVar1 & 2) != 0) {
            local_1c = *(int *)(iVar5 + 0x1e);
          }
          if ((uVar1 & 4) != 0) {
            local_18 = *(int *)(iVar5 + 0x22);
          }
          local_20 = local_20 - iVar4;
          local_1c = local_1c - iVar3;
          local_18 = local_18 - *(int *)((int)pvVar2 + 0x1a);
          TransformVector(&local_20,local_14,0xffffffff);
          iVar4 = *(int *)((int)pvVar2 + 0x12);
          iVar3 = *(int *)((int)pvVar2 + 0x16);
          local_20 = local_20 + iVar4;
          local_1c = local_1c + iVar3;
          local_18 = local_18 + *(int *)((int)pvVar2 + 0x1a);
          if (uVar1 == 0) {
            local_5c = local_20;
            local_58 = local_20;
            local_54 = local_1c;
            local_50 = local_1c;
            local_40 = local_18;
            local_30 = local_18;
          }
          else {
            if (local_20 < local_5c) {
              local_5c = local_20;
            }
            if (local_1c < local_54) {
              local_54 = local_1c;
            }
            if (local_18 < local_40) {
              local_40 = local_18;
            }
            if (local_58 < local_20) {
              local_58 = local_20;
            }
            if (local_50 < local_1c) {
              local_50 = local_1c;
            }
            if (local_30 < local_18) {
              local_30 = local_18;
            }
          }
          uVar1 = uVar1 + 1;
        } while ((short)uVar1 < 8);
        local_58 = local_58 + *(int *)(iVar5 + 0x26);
        local_50 = local_50 + *(int *)(iVar5 + 0x2a);
        local_5c = local_5c + *(int *)(iVar5 + 0x26);
        local_30 = local_30 + *(int *)(iVar5 + 0x2e);
        local_54 = local_54 + *(int *)(iVar5 + 0x2a);
        local_40 = local_40 + *(int *)(iVar5 + 0x2e);
      }
      if (local_34 == 0) {
        local_4c = local_5c;
        local_2c = local_58;
        local_48 = local_54;
        local_28 = local_50;
        local_44 = local_40;
LAB_100183f2:
        local_24 = local_30;
      }
      else {
        if (local_5c < local_4c) {
          local_4c = local_5c;
        }
        if (local_2c < local_58) {
          local_2c = local_58;
        }
        if (local_54 < local_48) {
          local_48 = local_54;
        }
        if (local_28 < local_50) {
          local_28 = local_50;
        }
        if (local_40 < local_44) {
          local_44 = local_40;
        }
        if (local_24 < local_30) goto LAB_100183f2;
      }
      local_34 = local_34 + 1;
    }
    if (*(int *)(iVar5 + 0xc) == 0) {
      if (local_34 == 0) {
        *(uint *)(param_1 + 0x3e) = *(uint *)(param_1 + 0x3e) | 0x80000000;
        return;
      }
      iVar5 = param_1 + *(int *)(param_1 + 8);
      while( true ) {
        *(int *)(iVar5 + 0x26) = *(int *)(iVar5 + 0x26) - local_4c;
        *(int *)(iVar5 + 0x2a) = *(int *)(iVar5 + 0x2a) - local_48;
        *(int *)(iVar5 + 0x2e) = *(int *)(iVar5 + 0x2e) - local_44;
        if ((param_2 != 0) &&
           (pvVar2 = GetObjectRecord(*(short *)(iVar5 + 6),0x15), pvVar2 != (void *)0x0)) {
          *(int *)((int)pvVar2 + 4) = *(int *)((int)pvVar2 + 4) - local_4c;
          *(int *)((int)pvVar2 + 8) = *(int *)((int)pvVar2 + 8) - local_48;
          *(int *)((int)pvVar2 + 0xc) = *(int *)((int)pvVar2 + 0xc) - local_44;
        }
        if (*(int *)(iVar5 + 0xc) == 0) break;
        iVar5 = iVar5 + *(int *)(iVar5 + 0xc);
      }
      *(int *)(param_1 + 0x26) = *(int *)(param_1 + 0x26) + local_4c;
      *(int *)(param_1 + 0x2a) = *(int *)(param_1 + 0x2a) + local_48;
      *(int *)(param_1 + 0x2e) = *(int *)(param_1 + 0x2e) + local_44;
      *(int *)(param_1 + 0x1a) = local_2c - local_4c;
      *(int *)(param_1 + 0x1e) = local_28 - local_48;
      *(int *)(param_1 + 0x22) = local_24 - local_44;
      if ((param_2 != 0) &&
         (pvVar2 = GetObjectRecord(*(short *)(param_1 + 6),0x15), pvVar2 != (void *)0x0)) {
        *(int *)((int)pvVar2 + 4) = *(int *)((int)pvVar2 + 4) + local_4c;
        *(int *)((int)pvVar2 + 8) = *(int *)((int)pvVar2 + 8) + local_48;
        *(int *)((int)pvVar2 + 0xc) = *(int *)((int)pvVar2 + 0xc) + local_44;
      }
      pvVar2 = GetObjectRecord(*(short *)(param_1 + 6),3);
      if (pvVar2 == (void *)0x0) {
        return;
      }
      *(int *)((int)pvVar2 + 0x12) = *(int *)((int)pvVar2 + 0x12) - local_4c;
      *(int *)((int)pvVar2 + 0x16) = *(int *)((int)pvVar2 + 0x16) - local_48;
      *(int *)((int)pvVar2 + 0x1a) = *(int *)((int)pvVar2 + 0x1a) - local_44;
      return;
    }
    iVar5 = iVar5 + *(int *)(iVar5 + 0xc);
  } while( true );
}

/* 10018560  PlaceStudRows  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl PlaceStudRows(void *param_1,int param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  float fVar6;
  float fVar7;
  bool bVar8;
  bool bVar9;
  char cVar10;
  int iVar11;
  uint uVar12;
  void *pvVar13;
  uint uVar14;
  void *pvVar15;
  void *pvVar16;
  short sVar17;
  ushort uVar18;
  int iVar19;
  uint uVar20;
  int iVar21;
  int iVar22;
  int iVar23;
  float *pfVar24;
  int iVar25;
  int iVar26;
  int iVar27;
  void *pvVar28;
  int iVar29;
  int iVar30;
  int iVar31;
  bool bVar32;
  longlong lVar33;
  uint local_78;
  uint local_74;
  int local_70;
  float local_6c;
  int local_64;
  uint local_60;
  int local_5c;
  int local_58;
  uint local_54;
  float local_4c;
  int local_48;
  void *local_40;
  int local_24;
  int local_20;
  int local_1c;
  
  local_58 = (*(byte *)(param_2 + 6) >> 3) - 2;
  iVar29 = 0;
  local_74 = 0x10;
  local_78 = 5;
  do {
    local_48 = FUN_10007510(param_2,iVar29,local_74);
    if (local_48 == 0) {
      if ((local_74 == 0x10) && (0xe < local_58)) {
        iVar29 = 0;
        local_74 = 0x40;
        local_78 = 10;
        local_48 = FUN_10007510(param_2,0,0x40);
        if ((local_48 != 0) && (*(char *)(local_48 + 8) == '\t')) {
          local_78 = 9;
        }
      }
      if ((((local_74 == 0x40) || (local_74 == 0x10)) && (local_48 == 0)) &&
         ((_DAT_1003b9e4 & 0x8000) != 0)) {
        iVar29 = 0;
        local_74 = 0x20;
        local_78 = 4;
        local_48 = FUN_10007510(param_2,0,0x20);
      }
      if ((local_74 == 0x20) && (local_78 == 4)) {
        if (local_48 != 0) goto LAB_10018672;
        if ((_DAT_1003b9e4 & 0x8000) != 0) {
          iVar29 = 0;
          local_78 = 6;
          local_48 = FUN_10007510(param_2,0,0x20);
        }
      }
      if (local_48 == 0) {
        return;
      }
    }
LAB_10018672:
    iVar30 = DAT_1001b6d0;
    local_54 = *(uint *)(local_48 + 0xc);
    local_60 = *(uint *)(local_48 + 0x10);
    iVar29 = iVar29 + 1;
    iVar1 = local_54 + *(int *)(local_48 + 0x14);
    iVar27 = *(int *)(local_48 + 0x18);
    iVar25 = local_60 + iVar27;
    if (local_78 == 9) {
LAB_100186f7:
      local_4c = (float)DAT_1001b6d0;
      local_5c = 1;
    }
    else if ((local_78 == 10) || (local_78 == 5)) {
      local_5c = 2;
      local_4c = (float)(DAT_1001b6d0 * 2);
      local_54 = local_54 + 1;
      local_60 = local_60 + 1;
    }
    else if ((_DAT_1003b9e4 & 0x8000) != 0) goto LAB_100186f7;
    iVar21 = (local_54 - 1) * DAT_1001b6d0;
    iVar22 = *(int *)(local_48 + 4) * DAT_1001b6d4;
    iVar23 = DAT_1001b6d0 * (local_60 - 1);
    iVar19 = ((*(int *)(local_48 + 0x14) - local_5c) + 1) * DAT_1001b6d0;
    if (local_74 == 0x40) {
      iVar11 = (*(int *)(local_48 + 0x1c) * DAT_1001b6d4) / 2;
    }
    else {
      lVar33 = ftol((float10)_DAT_1001b6e4);
      iVar11 = (int)lVar33;
    }
    fVar6 = (float)iVar21;
    iVar30 = ((iVar27 - local_5c) + 1) * iVar30;
    local_6c = (float)iVar22;
    uVar12 = TransformStudBounds(fVar6,local_6c,(float)iVar23,(float)iVar19,(float)iVar11,
                                 (float)iVar30);
    if ((char)uVar12 == '\0') {
      local_40 = (void *)0x0;
      lVar33 = ftol((float10)iVar22);
      if ((int)lVar33 < *(int *)((int)param_1 + 0x1e)) {
        iVar27 = *(int *)((int)param_1 + 8);
        local_1c = 0;
        local_20 = 0;
        local_24 = 0;
        local_40 = param_1;
        pvVar28 = param_1;
        while (iVar27 != 0) {
          local_70 = *(int *)((int)pvVar28 + iVar27 + 0x2e);
          iVar26 = *(int *)((int)pvVar28 + iVar27 + 0x26);
          iVar2 = *(int *)((int)pvVar28 + iVar27 + 0x1e);
          pvVar28 = (void *)((int)pvVar28 + iVar27);
          iVar27 = *(int *)((int)pvVar28 + 0x2a);
          iVar3 = *(int *)((int)pvVar28 + 0x1a);
          local_64 = *(int *)((int)pvVar28 + 0x22);
          pvVar13 = GetObjectRecord(*(short *)((int)pvVar28 + 6),3);
          iVar31 = iVar3;
          if (pvVar13 != (void *)0x0) {
            sVar17 = *(short *)((int)pvVar13 + 6);
            if (sVar17 != 0) {
              iVar4 = *(int *)((int)pvVar13 + 0x12);
              iVar5 = *(int *)((int)pvVar13 + 0x1a);
              if (sVar17 == 0x4000) {
                local_70 = local_70 + (iVar5 - iVar3) + iVar4;
                iVar26 = iVar26 + (iVar4 - iVar5);
                iVar31 = local_64;
                local_64 = iVar3;
              }
              else if (sVar17 == -0x8000) {
                local_70 = local_70 + (iVar5 * 2 - local_64);
                iVar26 = iVar26 + (iVar4 * 2 - iVar3);
              }
              else if (sVar17 == -0x4000) {
                local_70 = local_70 + (iVar5 - iVar4);
                iVar26 = iVar26 + (iVar5 - local_64) + iVar4;
                iVar31 = local_64;
                local_64 = iVar3;
              }
            }
          }
          if ((((((*(uint *)((int)pvVar28 + 0x3e) & 0x80000000) == 0) &&
                ((*(uint *)((int)pvVar28 + 0x3a) & 0x10000000) == 0)) && (iVar26 <= iVar21)) &&
              (((iVar19 + iVar21 <= iVar31 + iVar26 && (iVar27 <= iVar22)) &&
               ((iVar11 + iVar22 <= iVar2 + iVar27 &&
                ((local_70 <= iVar23 && (iVar30 + iVar23 <= local_64 + local_70)))))))) &&
             (pvVar13 = SelectStudDetail(pvVar28), pvVar13 != (void *)0x0)) {
            local_24 = *(int *)((int)pvVar28 + 0x26);
            local_1c = *(int *)((int)pvVar28 + 0x2e);
            local_20 = *(int *)((int)pvVar28 + 0x2a);
            local_40 = pvVar13;
            break;
          }
          iVar27 = *(int *)((int)pvVar28 + 0xc);
        }
      }
      pvVar28 = (void *)0x0;
      local_70 = 0;
      bVar9 = false;
      for (; (int)local_54 < iVar1; local_54 = local_54 + local_5c) {
        bVar8 = false;
        fVar7 = (float)(int)(DAT_1001b6d0 * (local_60 - 1));
        for (uVar20 = local_60; (int)uVar20 < iVar25; uVar20 = uVar20 + local_5c) {
          iVar27 = 0;
          uVar14 = FUN_10007570(local_48,local_54,uVar20,0);
          if (uVar14 == local_78) {
            if (DAT_1003b9dc + -2 <= DAT_1003b9e8) {
              return;
            }
            if ((uVar12 & 0xff00) == 0) {
              cVar10 = '\0';
            }
            else {
              cVar10 = TransformStudBounds(fVar6,local_6c,fVar7,DAT_1001b6e0,(float)iVar11,
                                           DAT_1001b6e0);
            }
            if (cVar10 == '\0') {
              bVar32 = DAT_1003b9c8 == 0;
              if (0 < DAT_1003b9c8) {
                pfVar24 = DAT_1003b9c0;
                do {
                  if (_DAT_1003ba2c < *pfVar24) break;
                  iVar27 = iVar27 + 1;
                  pfVar24 = pfVar24 + 1;
                } while (iVar27 < DAT_1003b9c8);
                bVar32 = iVar27 == DAT_1003b9c8;
              }
              if ((!bVar32) &&
                 (pvVar13 = GetObjectRecord(*(short *)(DAT_1003b9d4 + DAT_1003b9e8 * 2),0),
                 pvVar13 != (void *)0x0)) {
                bVar8 = true;
                *(uint *)((int)pvVar13 + 0x3e) = *(uint *)((int)pvVar13 + 0x3e) & 0x7fffffff;
                if (local_74 == 0x10) {
                  *(undefined4 *)((int)pvVar13 + 0x22) = DAT_1001b6e8;
                  *(undefined4 *)((int)pvVar13 + 0x1a) = DAT_1001b6e8;
                  lVar33 = ftol(((float10)1.0 -
                                (float10)_DAT_1003ba2c / (float10)DAT_1003b9c0[DAT_1003b9c8 + -1]) *
                                (float10)_DAT_1001b6e4);
                  *(int *)((int)pvVar13 + 0x1e) = (int)lVar33;
                  lVar33 = ftol((float10)fVar6);
                  *(int *)((int)pvVar13 + 0x26) = (int)lVar33 + DAT_1001b6f4;
                  lVar33 = ftol((float10)fVar7);
                  *(int *)((int)pvVar13 + 0x2e) = (int)lVar33 + DAT_1001b6f4;
                  if (local_58 < 0xf) {
                    *(undefined2 *)((int)pvVar13 + 0x36) =
                         *(undefined2 *)(DAT_1003b9d0 + iVar27 * 2);
                  }
                  else {
                    *(undefined2 *)((int)pvVar13 + 0x36) =
                         *(undefined2 *)(DAT_1003b9d0 + (iVar27 + DAT_1003b9c8) * 2);
                  }
                }
                else {
                  *(int *)((int)pvVar13 + 0x1e) = iVar11;
                  *(undefined2 *)((int)pvVar13 + 0x36) =
                       *(undefined2 *)(DAT_1003b9d0 + (iVar27 + DAT_1003b9c8) * 2);
                  if (local_78 == 9) {
                    *(undefined4 *)((int)pvVar13 + 0x22) = DAT_1001b6f0;
                    *(undefined4 *)((int)pvVar13 + 0x1a) = DAT_1001b6f0;
                    lVar33 = ftol((float10)fVar6);
                    iVar27 = (int)lVar33;
                    *(int *)((int)pvVar13 + 0x26) = DAT_1001b6fc + iVar27;
                    lVar33 = ftol((float10)fVar7);
                    iVar30 = (int)lVar33;
                    *(int *)((int)pvVar13 + 0x2e) = DAT_1001b6fc + iVar30;
                  }
                  else {
                    *(undefined4 *)((int)pvVar13 + 0x22) = DAT_1001b6ec;
                    *(undefined4 *)((int)pvVar13 + 0x1a) = DAT_1001b6ec;
                    lVar33 = ftol((float10)fVar6);
                    iVar27 = (int)lVar33;
                    *(int *)((int)pvVar13 + 0x26) = DAT_1001b6f8 + iVar27;
                    lVar33 = ftol((float10)fVar7);
                    iVar30 = (int)lVar33;
                    *(int *)((int)pvVar13 + 0x2e) = DAT_1001b6f8 + iVar30;
                  }
                  if ((_DAT_1003b9e4 & 0x8000) != 0) {
                    if (local_78 == 4) {
                      local_58 = 3;
                      *(undefined4 *)((int)pvVar13 + 0x22) = DAT_1001b6e8;
                      *(undefined4 *)((int)pvVar13 + 0x1a) = DAT_1001b6e8;
                      *(undefined4 *)((int)pvVar13 + 0x1e) = 8;
                      *(int *)((int)pvVar13 + 0x26) = DAT_1001b6f4 + iVar27;
                      *(int *)((int)pvVar13 + 0x2e) = DAT_1001b6f4 + iVar30;
                      local_6c = (float)(iVar22 + -4);
                    }
                    if (((_DAT_1003b9e4 & 0x8000) != 0) && (local_78 == 6)) {
                      local_58 = 1;
                      *(undefined4 *)((int)pvVar13 + 0x22) = DAT_1001b6f0;
                      *(undefined4 *)((int)pvVar13 + 0x1a) = DAT_1001b6f0;
                      *(undefined4 *)((int)pvVar13 + 0x1e) = 8;
                      *(int *)((int)pvVar13 + 0x26) = DAT_1001b6fc + iVar27;
                      *(int *)((int)pvVar13 + 0x2e) = DAT_1001b6fc + iVar30;
                      local_6c = (float)(iVar22 + -4);
                    }
                  }
                }
                pvVar15 = GetObjectRecord(*(short *)(DAT_1003b9d4 + DAT_1003b9e8 * 2),7);
                if (pvVar15 != (void *)0x0) {
                  *(short *)((int)pvVar15 + 8) = (*(short *)(param_2 + 0xc) + 1) * 0x100;
                }
                ReadBrickColour((int)pvVar13,param_2,8,3);
                pvVar16 = GetObjectRecord(*(short *)(DAT_1003b9d4 + DAT_1003b9e8 * 2),0x20);
                if (pvVar16 != (void *)0x0) {
                  if (local_58 < 0xf) {
                    *(short *)((int)pvVar16 + 0xc) = (short)local_58 + 0x79;
                  }
                  else {
                    *(undefined2 *)((int)pvVar16 + 0xc) = 0;
                  }
                }
                *(undefined2 *)(DAT_1003b9d8 + DAT_1003b9e8 * 4) =
                     *(undefined2 *)(DAT_1003b9d4 + DAT_1003b9e8 * 2);
                *(undefined2 *)(DAT_1003b9d8 + 2 + DAT_1003b9e8 * 4) =
                     *(undefined2 *)((int)param_1 + 6);
                DAT_1003b9e8 = DAT_1003b9e8 + 1;
                if (local_40 == (void *)0x0) {
                  if ((pvVar28 == (void *)0x0) &&
                     (pvVar28 = GetObjectRecord(*(short *)(DAT_1003b9d4 + DAT_1003b9e8 * 2),0),
                     pvVar28 != (void *)0x0)) {
                    local_70 = 0;
                    iVar27 = *(int *)((int)param_1 + 0x10);
                    *(undefined2 *)(DAT_1003b9d8 + DAT_1003b9e8 * 4) =
                         *(undefined2 *)(DAT_1003b9d4 + DAT_1003b9e8 * 2);
                    *(undefined2 *)(DAT_1003b9d8 + 2 + DAT_1003b9e8 * 4) =
                         *(undefined2 *)((int)param_1 + 6);
                    DAT_1003b9e8 = DAT_1003b9e8 + 1;
                    FUN_10018080(pvVar28,iVar27);
                    *(uint *)((int)pvVar28 + 0x3e) = *(uint *)((int)pvVar28 + 0x3e) & 0x7fffffff;
                    iVar30 = DAT_1001b6d0 * 2;
                    *(int *)((int)pvVar28 + 0x22) = iVar30;
                    *(int *)((int)pvVar28 + 0x1a) = iVar30;
                    *(undefined4 *)((int)pvVar28 + 0x26) = *(undefined4 *)((int)param_1 + 0x26);
                    lVar33 = ftol((float10)local_6c);
                    *(int *)((int)pvVar28 + 0x2a) = *(int *)((int)param_1 + 0x2a) + (int)lVar33;
                    *(undefined4 *)((int)pvVar28 + 0x2e) = *(undefined4 *)((int)param_1 + 0x2e);
                    *(int *)((int)pvVar28 + 0x1e) = iVar11;
                    *(undefined2 *)((int)pvVar28 + 0x36) =
                         *(undefined2 *)(DAT_1003b9d0 + DAT_1003b9c8 * 4);
                    if (*(int *)(iVar27 + 0x1e) < iVar11 + *(int *)((int)pvVar28 + 0x2a)) {
                      do {
                        pvVar15 = GetObjectRecord(*(short *)(iVar27 + 6),3);
                        if ((pvVar15 != (void *)0x0) &&
                           ((*(short *)((int)pvVar15 + 6) != 0 || *(short *)((int)pvVar15 + 4) != 0)
                            || *(short *)((int)pvVar15 + 8) != 0)) break;
                        *(int *)((int)pvVar28 + 0x26) =
                             *(int *)((int)pvVar28 + 0x26) + *(int *)(iVar27 + 0x26);
                        *(int *)((int)pvVar28 + 0x2a) =
                             *(int *)((int)pvVar28 + 0x2a) + *(int *)(iVar27 + 0x2a);
                        *(int *)((int)pvVar28 + 0x2e) =
                             *(int *)((int)pvVar28 + 0x2e) + *(int *)(iVar27 + 0x2e);
                        iVar27 = *(int *)(iVar27 + 0x10);
                        FUN_10018080(pvVar28,iVar27);
                      } while (*(int *)(iVar27 + 0x1e) <
                               *(int *)((int)pvVar28 + 0x1e) + *(int *)((int)pvVar28 + 0x2a));
                    }
                  }
                  *(undefined4 *)((int)pvVar13 + 0x2a) = 0;
                  local_70 = local_70 + 1;
                  FUN_10018080(pvVar13,(int)pvVar28);
                }
                else {
                  *(int *)((int)pvVar13 + 0x26) = *(int *)((int)pvVar13 + 0x26) - local_24;
                  lVar33 = ftol((float10)local_6c);
                  *(int *)((int)pvVar13 + 0x2a) = (int)lVar33 - local_20;
                  *(int *)((int)pvVar13 + 0x2e) = *(int *)((int)pvVar13 + 0x2e) - local_1c;
                  pvVar16 = GetObjectRecord(*(short *)((int)local_40 + 6),3);
                  if ((pvVar16 != (void *)0x0) &&
                     (sVar17 = *(short *)((int)pvVar16 + 6), sVar17 != 0)) {
                    iVar30 = *(int *)((int)pvVar13 + 0x1a) / 2;
                    iVar27 = *(int *)((int)pvVar16 + 0x12);
                    iVar19 = (iVar27 - iVar30) - *(int *)((int)pvVar13 + 0x26);
                    iVar21 = (*(int *)((int)pvVar16 + 0x1a) - iVar30) -
                             *(int *)((int)pvVar13 + 0x2e);
                    if (sVar17 == -0x4000) {
                      *(int *)((int)pvVar13 + 0x26) = (iVar27 - iVar21) - iVar30;
                      *(int *)((int)pvVar13 + 0x2e) =
                           (iVar19 - iVar30) + *(int *)((int)pvVar16 + 0x1a);
                      if (pvVar15 != (void *)0x0) {
                        uVar18 = *(short *)(param_2 + 0xc) * 0x100 - 0x100;
LAB_10018e93:
                        *(ushort *)((int)pvVar15 + 8) = (uVar18 & 0x300) + 0x100;
                        FUN_10018080(pvVar13,(int)local_40);
                        goto LAB_1001906e;
                      }
                    }
                    else if (sVar17 == -0x8000) {
                      *(int *)((int)pvVar13 + 0x26) = (iVar19 - iVar30) + iVar27;
                      *(int *)((int)pvVar13 + 0x2e) =
                           (iVar21 - iVar30) + *(int *)((int)pvVar16 + 0x1a);
                      if (pvVar15 != (void *)0x0) {
                        sVar17 = *(short *)(param_2 + 0xc) + -2;
                        goto LAB_10018e90;
                      }
                    }
                    else {
                      *(int *)((int)pvVar13 + 0x26) = (iVar21 - iVar30) + iVar27;
                      *(int *)((int)pvVar13 + 0x2e) =
                           (*(int *)((int)pvVar16 + 0x1a) - iVar19) - iVar30;
                      if (pvVar15 != (void *)0x0) {
                        sVar17 = *(short *)(param_2 + 0xc) + 1;
LAB_10018e90:
                        uVar18 = sVar17 << 8;
                        goto LAB_10018e93;
                      }
                    }
                  }
                  FUN_10018080(pvVar13,(int)local_40);
                }
              }
            }
            else if (bVar8) break;
          }
          else if (uVar14 == 0xff) {
            if (0 < local_70) {
              WrapAssembly((int)pvVar28,1);
              pvVar28 = (void *)0x0;
              local_70 = 0;
            }
            bVar9 = true;
          }
LAB_1001906e:
          fVar7 = local_4c + fVar7;
        }
        fVar6 = local_4c + fVar6;
        if ((8 < local_70) || ((bVar9 && (0 < local_70)))) {
          WrapAssembly((int)pvVar28,1);
          pvVar28 = (void *)0x0;
          local_70 = 0;
          bVar9 = false;
        }
      }
      WrapAssembly((int)pvVar28,1);
    }
  } while( true );
}

/* 10019110  SelectStudDetail  (inferred) */
void * __cdecl SelectStudDetail(void *param_1)

{
  ushort objectId;
  int iVar1;
  short sVar2;
  void *pvVar3;
  int iVar4;
  void *pvVar5;
  short sVar6;
  void *pvVar7;
  ushort uVar8;
  undefined1 local_14 [2];
  undefined1 local_12 [2];
  int local_10;
  int local_c;
  int local_8;
  int local_4;
  
  pvVar5 = param_1;
  pvVar3 = GetObjectRecord(*(short *)((int)param_1 + 6),4);
  if ((pvVar3 == (void *)0x0) || (*(short *)((int)pvVar5 + 6) == *(short *)((int)pvVar3 + 0xc))) {
    return pvVar5;
  }
  local_10 = *(int *)((int)pvVar5 + 0x1a) >> 1;
  local_c = *(int *)((int)pvVar5 + 0x1e) >> 1;
  local_8 = *(int *)((int)pvVar5 + 0x22) >> 1;
  AbsolutePosition(&local_10,&local_c,&local_8,
                   CONCAT22((short)((uint)pvVar3 >> 0x10),*(short *)((int)pvVar5 + 6)),0,local_12,
                   local_14,&param_1);
  local_10 = local_10 - *(int *)(*(int *)(ViewerCallbacks + 0x194) + 0x36);
  local_c = local_c - *(int *)(*(int *)(ViewerCallbacks + 0x194) + 0x3a);
  local_8 = local_8 - *(int *)(*(int *)(ViewerCallbacks + 0x194) + 0x3e);
  if (local_10 < 0) {
    local_10 = -local_10;
  }
  iVar4 = local_c;
  if (local_c < 0) {
    iVar4 = -local_c;
  }
  iVar1 = local_8;
  if (local_8 < 0) {
    iVar1 = -local_8;
  }
  local_10 = local_10 + iVar4 + iVar1;
  sVar2 = *(short *)(*(int *)(ViewerCallbacks + 0x194) + 0x34);
  if (sVar2 < 0x4000) {
    do {
      sVar2 = sVar2 * 2;
      local_10 = local_10 >> 1;
    } while (sVar2 < 0x4000);
  }
  sVar2 = **(short **)(ViewerCallbacks + 0x414);
  if (sVar2 < 0) {
    iVar4 = -(int)sVar2;
    do {
      local_10 = local_10 * 5 >> 2;
      iVar4 = iVar4 + -1;
    } while (iVar4 != 0);
  }
  else {
    sVar6 = 0;
    if (0 < sVar2) {
      do {
        local_10 = (local_10 << 2) / 5;
        sVar6 = sVar6 + 1;
      } while (sVar6 < **(short **)(ViewerCallbacks + 0x414));
    }
  }
  local_4 = *(int *)((int)pvVar5 + 0x10);
  pvVar7 = (void *)0x0;
  uVar8 = *(ushort *)((int)pvVar5 + 6);
  if (pvVar5 != (void *)0x0) {
    while (uVar8 != 0) {
      if ((pvVar7 == (void *)0x0) &&
         (((pvVar3 == (void *)0x0 || (local_10 < *(int *)((int)pvVar3 + 4))) ||
          ((local_10 < *(int *)((int)pvVar3 + 8) &&
           ((*(uint *)((int)pvVar5 + 0x3e) & 0x2000000) == 0)))))) {
        pvVar7 = pvVar5;
      }
      if (pvVar3 == (void *)0x0) {
        return pvVar7;
      }
      objectId = *(ushort *)((int)pvVar3 + 0xc);
      if ((int)(short)uVar8 == (uint)objectId) {
        return pvVar7;
      }
      if (objectId == 0) {
        return pvVar7;
      }
      pvVar5 = GetObjectRecord(objectId,0);
      if (pvVar5 == (void *)0x0) {
        return pvVar7;
      }
      if (*(int *)((int)pvVar5 + 0x10) != local_4) {
        return (void *)0x0;
      }
      pvVar3 = GetObjectRecord(objectId,4);
      uVar8 = objectId;
    }
  }
  return pvVar7;
}

/* 100192f0  LegoUndo  (registered) */
void LegoUndo(void)

{
  int iVar1;
  
  DAT_1001bbf0 = 1;
  iVar1 = PopScl(0);
  iVar1 = FUN_100193a0(iVar1);
  PushScl(0,iVar1);
  DAT_1001bbf0 = 0;
  return;
}

/* 10019330  CanUndo  (registered) */
void CanUndo(void)

{
  uint value;
  
  value = 0;
  DAT_1001bbf0 = 1;
  if ((((PlayMode == 0) || (PlayMode == 2)) && (DAT_1003b9ec != 0)) &&
     ((value = (uint)(DAT_1003b9ec < (uint)((int)DAT_1003b9f0 - DAT_1003ba00)), 0 < DAT_1003ba04 &&
      (*DAT_1003b9f0 == 1)))) {
    value = value | 2;
  }
  PushScl(0,value);
  DAT_1001bbf0 = 0;
  return;
}

/* 100193a0  FUN_100193a0  (call target) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __cdecl FUN_100193a0(undefined4 param_1)

{
  int iVar1;
  
  iVar1 = 0;
  if (DAT_1003b9ec == (short *)0x0) {
    _DAT_1003b9fc = 0;
    DAT_1003b9f4 = (short *)0x0;
    DAT_1003b9f0 = (short *)0x0;
    DAT_1003b9ec = malloc(5000);
    if (DAT_1003b9ec == (short *)0x0) {
      return 0;
    }
    DAT_1003b9f4 = DAT_1003b9ec + 0x9c4;
    _DAT_1003b9fc = 5000;
    DAT_1003b9f0 = DAT_1003b9ec;
    FUN_100193a0(2);
  }
  switch(param_1) {
  case 0:
    iVar1 = FUN_10019710();
    return iVar1;
  case 1:
    iVar1 = FUN_10019960();
    return iVar1;
  case 3:
    if (DAT_1003ba08 == 0) {
      FUN_10019510(1,0,(undefined4 *)0x0);
      DAT_1003ba08 = 1;
      return 0;
    }
    break;
  case 4:
    if (DAT_1003ba08 != 0) {
      FUN_10019510(2,0,(undefined4 *)0x0);
      DAT_1003ba08 = 0;
      return 0;
    }
    break;
  case 5:
    DAT_1003b9f0 = (short *)((int)DAT_1003b9f0 - DAT_1003ba00);
    if (DAT_1003b9ec < DAT_1003b9f0) {
      do {
        if (*DAT_1003b9f0 == 2) break;
        DAT_1003b9f0 = (short *)((int)DAT_1003b9f0 - (int)DAT_1003b9f0[2]);
      } while (DAT_1003b9ec < DAT_1003b9f0);
      if (DAT_1003b9ec < DAT_1003b9f0) {
        DAT_1003ba00 = (int)DAT_1003b9f0[1];
        DAT_1003b9f0 = (short *)((int)DAT_1003b9f0 + (int)DAT_1003b9f0[1]);
        return 0;
      }
    }
  case 2:
    FUN_10019cf0();
    DAT_1003ba08 = 0;
    DAT_1003b9f0 = DAT_1003b9ec;
    DAT_1003ba00 = 0;
    DAT_1003b9f8 = 0;
    return 0;
  case 6:
    iVar1 = DAT_1003ba08;
  }
  return iVar1;
}

/* 10019510  FUN_10019510  (call target) */
void __cdecl FUN_10019510(int param_1,uint param_2,undefined4 *param_3)

{
  short *psVar1;
  short *psVar2;
  uint uVar3;
  uint uVar4;
  void *_Src;
  
  if (DAT_1003ba08 == 0) {
    if (param_1 != 1) {
      return;
    }
  }
  else if (param_1 == 1) {
    return;
  }
  if ((param_1 == 8) && (psVar2 = (short *)((int)DAT_1003b9f0 - DAT_1003ba00), *psVar2 == 8)) {
    *(undefined4 *)(psVar2 + 9) = param_3[3];
    *(undefined4 *)(psVar2 + 0xb) = param_3[4];
    *(undefined4 *)(psVar2 + 0xd) = param_3[5];
    return;
  }
  if (param_1 < 0) {
    if (DAT_1003b9f8 == (short *)0x0) {
      return;
    }
  }
  else {
    param_2 = param_2 + 6;
  }
  FUN_10019cf0();
  if (DAT_1003b9f4 < (undefined1 *)(param_2 + (int)DAT_1003b9f0)) {
    do {
      if ((DAT_1003b9f0 < DAT_1003b9ec) || (psVar2 = DAT_1003b9ec, DAT_1003b9f0 <= DAT_1003b9ec))
      break;
      do {
        if (*psVar2 == 2) break;
        psVar2 = (short *)((int)psVar2 + (int)psVar2[1]);
      } while (psVar2 < DAT_1003b9f0);
      psVar1 = DAT_1003b9ec;
      if (DAT_1003b9f0 <= psVar2) break;
      for (; psVar1 < psVar2; psVar1 = (short *)((int)psVar1 + (int)psVar1[1])) {
        if (*psVar1 == 5) {
          FUN_10019c60(psVar1[3]);
        }
      }
      _Src = (void *)((int)psVar2 + (int)psVar2[1]);
      *(undefined2 *)((int)_Src + 4) = 0;
      memmove(DAT_1003b9ec,_Src,(int)DAT_1003b9f0 - (int)_Src);
      DAT_1003b9f0 = (short *)((int)DAT_1003b9f0 + ((int)DAT_1003b9ec - (int)_Src));
      if (DAT_1003b9f8 != (short *)0x0) {
        DAT_1003b9f8 = (short *)((int)DAT_1003b9f8 + ((int)DAT_1003b9ec - (int)_Src));
      }
    } while (DAT_1003b9f4 < (undefined1 *)(param_2 + (int)DAT_1003b9f0));
  }
  if (DAT_1003b9f4 < (undefined1 *)(param_2 + (int)DAT_1003b9f0)) {
    FUN_100193a0(2);
    return;
  }
  if (param_1 < 0) {
    DAT_1003ba00 = DAT_1003ba00 + param_2;
    DAT_1003b9f8[1] = DAT_1003b9f8[1] + (short)param_2;
    uVar4 = param_2;
  }
  else {
    *DAT_1003b9f0 = (short)param_1;
    DAT_1003b9f0[1] = (short)param_2;
    DAT_1003b9f0[2] = (short)DAT_1003ba00;
    DAT_1003b9f8 = DAT_1003b9f0;
    DAT_1003b9f0 = DAT_1003b9f0 + 3;
    uVar4 = param_2 - 6;
    DAT_1003ba00 = param_2;
  }
  if ((param_3 != (undefined4 *)0x0) && (0 < (int)uVar4)) {
    psVar2 = DAT_1003b9f0;
    for (uVar3 = uVar4 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
      *(undefined4 *)psVar2 = *param_3;
      param_3 = param_3 + 1;
      psVar2 = psVar2 + 2;
    }
    for (uVar3 = uVar4 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
      *(undefined1 *)psVar2 = *(undefined1 *)param_3;
      param_3 = (undefined4 *)((int)param_3 + 1);
      psVar2 = (short *)((int)psVar2 + 1);
    }
  }
  DAT_1003b9f0 = (short *)((int)DAT_1003b9f0 + uVar4);
  return;
}

/* 10019710  FUN_10019710  (call target) */
undefined4 FUN_10019710(void)

{
  uint uVar1;
  void *pvVar2;
  void *pvVar3;
  undefined2 extraout_var;
  int iVar4;
  int in_EDX;
  int extraout_EDX;
  int extraout_EDX_00;
  int extraout_EDX_01;
  int extraout_EDX_02;
  int extraout_EDX_03;
  int extraout_EDX_04;
  int extraout_EDX_05;
  int extraout_EDX_06;
  int extraout_EDX_07;
  short *psVar5;
  ushort uVar6;
  short objectId;
  short *psVar7;
  undefined4 *puVar8;
  bool bVar9;
  
  psVar5 = (short *)((int)DAT_1003b9f0 - DAT_1003ba00);
  if ((PlayMode != 0) && (PlayMode != 2)) {
    return 0xffffffff;
  }
  if (psVar5 <= DAT_1003b9ec) {
    return 0xffffffff;
  }
  do {
    if (*psVar5 == 2) break;
    in_EDX = (int)*(short *)((int)DAT_1003b9f0 + 4);
    psVar5 = (short *)((int)psVar5 - in_EDX);
  } while (DAT_1003b9ec < psVar5);
  if (psVar5 <= DAT_1003b9ec) {
    FUN_100193a0(2);
    return 0xffffffff;
  }
  psVar5 = (short *)((int)psVar5 - (int)psVar5[2]);
  bVar9 = psVar5 < DAT_1003b9ec;
  if (DAT_1003b9ec < psVar5) {
    do {
      switch(*psVar5) {
      case 3:
        iVar4 = *(int *)(psVar5 + 3);
        psVar7 = psVar5 + 5;
        puVar8 = SelectionList;
        SelectionCount = iVar4;
        for (; iVar4 != 0; iVar4 = iVar4 + -1) {
          *puVar8 = *(undefined4 *)psVar7;
          psVar7 = psVar7 + 2;
          puVar8 = puVar8 + 1;
        }
        break;
      case 4:
        psVar5[3] = 0;
        if (0 < SelectionCount) {
          uVar1 = FUN_10019b80();
          objectId = (short)uVar1;
          in_EDX = extraout_EDX_02;
          if (objectId != 0) {
            FUN_10004b70(uVar1);
            psVar5[3] = objectId;
            pvVar2 = GetObjectRecord(objectId,0);
            in_EDX = extraout_EDX_03;
            if (pvVar2 != (void *)0x0) {
              pvVar3 = GetObjectRecord(DAT_1001bca0,0);
              in_EDX = extraout_EDX_04;
              if (pvVar3 != (void *)0x0) {
                FUN_10018080(pvVar2,(int)pvVar3);
                *(undefined4 *)(psVar5 + 4) = *(undefined4 *)((int)pvVar2 + 0x26);
                in_EDX = *(int *)((int)pvVar2 + 0x2a);
                *(int *)(psVar5 + 6) = in_EDX;
                *(undefined4 *)(psVar5 + 8) = *(undefined4 *)((int)pvVar2 + 0x2e);
                *(undefined4 *)((int)pvVar2 + 0x2e) = 0;
                *(undefined4 *)((int)pvVar2 + 0x2a) = 0;
                *(undefined4 *)((int)pvVar2 + 0x26) = 0;
              }
            }
          }
        }
        break;
      case 5:
        if (psVar5[3] != 0) {
          pvVar2 = GetObjectRecord(psVar5[3],0);
          in_EDX = extraout_EDX_05;
          if (pvVar2 != (void *)0x0) {
            pvVar3 = GetObjectRecord(0,0);
            in_EDX = extraout_EDX_06;
            if (pvVar3 != (void *)0x0) {
              FUN_10018080(pvVar2,(int)pvVar3);
              FUN_10019bd0(psVar5[3],(undefined4 *)(psVar5 + 4));
              FUN_10004a60(CONCAT22(extraout_var,psVar5[3]),0);
              in_EDX = extraout_EDX_07;
            }
          }
        }
        break;
      case 6:
        FUN_100053b0(CONCAT22((short)((uint)in_EDX >> 0x10),psVar5[3]),(uint)*(byte *)(psVar5 + 4));
        in_EDX = extraout_EDX;
        break;
      case 7:
        uVar1 = FUN_10019b80();
        uVar6 = (ushort)uVar1;
        if (uVar6 == 0) {
          return 0;
        }
        FUN_10004ca0(uVar6,4 - *(int *)(psVar5 + 3));
        FUN_10019bd0(uVar6,(undefined4 *)(psVar5 + 5));
        in_EDX = extraout_EDX_00;
        break;
      case 8:
        uVar1 = FUN_10019b80();
        if ((short)uVar1 == 0) {
          return 0;
        }
        FUN_10019bd0((short)uVar1,(undefined4 *)(psVar5 + 3));
        in_EDX = extraout_EDX_01;
      }
      psVar5 = (short *)((int)psVar5 - (int)psVar5[2]);
      bVar9 = psVar5 < DAT_1003b9ec;
      if (psVar5 <= DAT_1003b9ec) goto LAB_100198ff;
    } while (*psVar5 != 1);
    bVar9 = psVar5 < DAT_1003b9ec;
  }
LAB_100198ff:
  if (!bVar9) {
    DAT_1003ba08 = 0;
    DAT_1003ba04 = DAT_1003ba04 + 1;
    DAT_1003ba00 = (int)psVar5[2];
    DAT_1003b9f0 = psVar5;
    return 0;
  }
  FUN_100193a0(2);
  return 0;
}

/* 10019960  FUN_10019960  (call target) */
undefined4 FUN_10019960(void)

{
  uint uVar1;
  void *pvVar2;
  void *pvVar3;
  int iVar4;
  undefined2 extraout_var;
  short *psVar5;
  ushort uVar6;
  short objectId;
  short *psVar7;
  undefined4 *puVar8;
  
  if ((PlayMode == 0) || (PlayMode == 2)) {
    if ((0 < DAT_1003ba04) && (*DAT_1003b9f0 == 1)) {
      psVar5 = (short *)((int)DAT_1003b9f0 + (int)DAT_1003b9f0[1]);
      if (psVar5 < DAT_1003b9f4) {
        do {
          switch(*psVar5 + -3) {
          case 0:
            iVar4 = *(int *)(psVar5 + *(int *)(psVar5 + 3) * 2 + 5);
            psVar7 = psVar5 + *(int *)(psVar5 + 3) * 2 + 7;
            puVar8 = SelectionList;
            SelectionCount = iVar4;
            for (; iVar4 != 0; iVar4 = iVar4 + -1) {
              *puVar8 = *(undefined4 *)psVar7;
              psVar7 = psVar7 + 2;
              puVar8 = puVar8 + 1;
            }
            break;
          case 1:
            if (((psVar5[3] != 0) && (pvVar2 = GetObjectRecord(psVar5[3],0), pvVar2 != (void *)0x0))
               && (pvVar3 = GetObjectRecord(0,0), pvVar3 != (void *)0x0)) {
              FUN_10018080(pvVar2,(int)pvVar3);
              FUN_10019bd0(psVar5[3],(undefined4 *)(psVar5 + 4));
              FUN_10004a60(CONCAT22(extraout_var,psVar5[3]),0);
            }
            break;
          case 2:
            psVar5[3] = 0;
            if (0 < SelectionCount) {
              uVar1 = FUN_10019b80();
              objectId = (short)uVar1;
              if (objectId != 0) {
                FUN_10004b70(uVar1);
                psVar5[3] = objectId;
                pvVar2 = GetObjectRecord(objectId,0);
                if ((pvVar2 != (void *)0x0) &&
                   (pvVar3 = GetObjectRecord(DAT_1001bca0,0), pvVar3 != (void *)0x0)) {
                  FUN_10018080(pvVar2,(int)pvVar3);
                  *(undefined4 *)((int)pvVar2 + 0x2e) = 0;
                  *(undefined4 *)((int)pvVar2 + 0x2a) = 0;
                  *(undefined4 *)((int)pvVar2 + 0x26) = 0;
                }
              }
            }
            break;
          case 3:
            FUN_100053b0(CONCAT22((short)((uint)(*psVar5 + -3) >> 0x10),psVar5[3]),
                         (uint)*(byte *)((int)psVar5 + 9));
            break;
          case 4:
            uVar1 = FUN_10019b80();
            uVar6 = (ushort)uVar1;
            if (uVar6 == 0) {
              return 0;
            }
            FUN_10004ca0(uVar6,*(uint *)(psVar5 + 3));
            FUN_10019bd0(uVar6,(undefined4 *)(psVar5 + 0xb));
            break;
          case 5:
            uVar1 = FUN_10019b80();
            if ((short)uVar1 == 0) {
              return 0;
            }
            FUN_10019bd0((short)uVar1,(undefined4 *)(psVar5 + 9));
          }
          psVar5 = (short *)((int)psVar5 + (int)psVar5[1]);
          if (DAT_1003b9f4 <= psVar5) goto LAB_10019b1e;
        } while (*psVar5 != 2);
        if (psVar5 < DAT_1003b9f4) {
          DAT_1003ba08 = 0;
          DAT_1003ba04 = DAT_1003ba04 + -1;
          DAT_1003ba00 = (int)psVar5[1];
          DAT_1003b9f0 = (short *)((int)psVar5 + (int)psVar5[1]);
          return 0;
        }
      }
LAB_10019b1e:
      FUN_100193a0(2);
      return 0;
    }
    FUN_10019cf0();
  }
  return 0xffffffff;
}

/* 10019b80  FUN_10019b80  (call target) */
uint FUN_10019b80(void)

{
  ushort uVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  
  if (SelectionCount < 1) {
    uVar4 = FUN_100193a0(2);
    return uVar4 & 0xffff0000;
  }
  iVar2 = *(int *)(CadRecords + (uint)*SelectionList * 4);
  uVar4 = CONCAT22((short)((uint)SelectionList >> 0x10),*SelectionList);
  while( true ) {
    if (iVar2 == 0) {
      return uVar4;
    }
    uVar1 = *(ushort *)(iVar2 + 2);
    uVar3 = (uint)iVar2 >> 0x10;
    if (uVar1 == 0) break;
    iVar2 = *(int *)(CadRecords + (uint)uVar1 * 4);
    uVar4 = CONCAT22((short)uVar3,uVar1);
  }
  return uVar4;
}

/* 10019bd0  FUN_10019bd0  (call target) */
void __cdecl FUN_10019bd0(short param_1,undefined4 *param_2)

{
  int iVar1;
  void *pvVar2;
  int *piVar3;
  int iVar4;
  
  pvVar2 = GetObjectRecord(param_1,0);
  if (pvVar2 != (void *)0x0) {
    *(undefined4 *)((int)pvVar2 + 0x26) = *param_2;
    *(undefined4 *)((int)pvVar2 + 0x2a) = param_2[1];
    *(undefined4 *)((int)pvVar2 + 0x2e) = param_2[2];
  }
  pvVar2 = GetObjectRecord(param_1,0x15);
  if (pvVar2 != (void *)0x0) {
    *(undefined4 *)((int)pvVar2 + 4) = *param_2;
    *(undefined4 *)((int)pvVar2 + 8) = param_2[1];
    *(undefined4 *)((int)pvVar2 + 0xc) = param_2[2];
  }
  iVar4 = 0;
  piVar3 = SelectionList;
  if (0 < SelectionCount) {
    do {
      iVar1 = *piVar3;
      piVar3 = piVar3 + 1;
      FUN_10009170(*(short **)(CadRecords + iVar1 * 4));
      iVar4 = iVar4 + 1;
    } while (iVar4 < SelectionCount);
  }
  FUN_100084e0(2);
  return;
}

/* 10019c60  FUN_10019c60  (call target) */
void __cdecl FUN_10019c60(short param_1)

{
  int iVar1;
  void *pvVar2;
  void *pvVar3;
  void *pvVar4;
  void *pvVar5;
  
  if (((param_1 != 0) && (pvVar2 = GetObjectRecord(param_1,0), pvVar2 != (void *)0x0)) &&
     (pvVar3 = GetObjectRecord(DAT_1001bc9c,0), pvVar3 != (void *)0x0)) {
    iVar1 = *(int *)((int)pvVar2 + 8);
    pvVar4 = pvVar2;
    while (iVar1 != 0) {
      pvVar4 = (void *)((int)pvVar4 + iVar1);
      iVar1 = *(int *)((int)pvVar4 + 8);
    }
    while (pvVar4 != pvVar2) {
      if (*(int *)((int)pvVar4 + 0xc) == 0) {
        pvVar5 = *(void **)((int)pvVar4 + 0x10);
      }
      else {
        pvVar5 = (void *)((int)pvVar4 + *(int *)((int)pvVar4 + 0xc));
        iVar1 = *(int *)((int)pvVar5 + 8);
        while (iVar1 != 0) {
          pvVar5 = (void *)((int)pvVar5 + iVar1);
          iVar1 = *(int *)((int)pvVar5 + 8);
        }
      }
      FUN_10018080(pvVar4,(int)pvVar3);
      pvVar4 = pvVar5;
    }
    FUN_10018080(pvVar2,(int)pvVar3);
  }
  return;
}

/* 10019cf0  FUN_10019cf0  (call target) */
void FUN_10019cf0(void)

{
  short *psVar1;
  
  for (psVar1 = DAT_1003b9f0; (0 < DAT_1003ba04 && (psVar1 < DAT_1003b9f4));
      psVar1 = (short *)((int)psVar1 + (int)psVar1[1])) {
    if (*psVar1 == 2) {
      DAT_1003ba04 = DAT_1003ba04 + -1;
    }
    else if (*psVar1 == 4) {
      FUN_10019c60(psVar1[3]);
    }
  }
  DAT_1003ba04 = 0;
  return;
}

/* 10019d50  PrintDlgA  (call target) */
/* Forwarding thunk. See assembly. */

/* 10019d60  FUN_10019d60  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10019d60(undefined4 param_1,int param_2)

{
  undefined4 *_Memory;
  undefined4 *puVar1;
  
  if (param_2 == 0) {
    if (DAT_1003ba0c < 1) {
      return 0;
    }
    DAT_1003ba0c = DAT_1003ba0c + -1;
  }
  _DAT_1003dacc = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 == 1) {
    DAT_1003dad4 = malloc(0x80);
    if (DAT_1003dad4 == (undefined4 *)0x0) {
      return 0;
    }
    *DAT_1003dad4 = 0;
    DAT_1003dad0 = DAT_1003dad4;
    initterm(&DAT_1001b000,&DAT_1001b004);
    DAT_1003ba0c = DAT_1003ba0c + 1;
    return 1;
  }
  if ((param_2 == 0) && (DAT_1003dad4 != (undefined4 *)0x0)) {
    puVar1 = DAT_1003dad0 + -1;
    _Memory = DAT_1003dad4;
    if (DAT_1003dad4 <= puVar1) {
      do {
        if ((code *)*puVar1 != (code *)0x0) {
          (*(code *)*puVar1)();
          _Memory = DAT_1003dad4;
        }
        puVar1 = puVar1 + -1;
      } while (_Memory <= puVar1);
    }
    free(_Memory);
    DAT_1003dad4 = (undefined4 *)0x0;
  }
  return 1;
}

/* 10019e30  ftol  (call target) */
/* Forwarding thunk. See assembly. */

/* 10019e36  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */
