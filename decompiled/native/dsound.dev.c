/* dsound.dev | DirectSound driver
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 10001000  FUN_10001000  (analyzer) */
uint FUN_10001000(void)

{
  if (DAT_10007204 != 0) {
    return DAT_10007208;
  }
  DAT_100071f8 = LoadLibraryA(s_DSOUND_DLL_10007098);
  if (DAT_100071f8 != (HMODULE)0x0) {
    DAT_100071fc = GetProcAddress(DAT_100071f8,s_DirectSoundCreate_10007084);
    DAT_10007200 = GetProcAddress(DAT_100071f8,s_DirectSoundEnumerateA_1000706c);
    if ((DAT_100071fc == (FARPROC)0x0) || (DAT_10007200 == (FARPROC)0x0)) {
      FreeLibrary(DAT_100071f8);
      DAT_100071f8 = (HMODULE)0x0;
      DAT_10007200 = (FARPROC)0x0;
      DAT_100071fc = (FARPROC)0x0;
    }
  }
  DAT_10007204 = 1;
  DAT_10007208 = (uint)(DAT_100071f8 != (HMODULE)0x0);
  return (uint)(DAT_100071f8 != (HMODULE)0x0);
}

/* 100010a0  FUN_100010a0  (analyzer) */
void FUN_100010a0(void)

{
  if (DAT_100071f8 != (HMODULE)0x0) {
    FreeLibrary(DAT_100071f8);
    DAT_100071f8 = (HMODULE)0x0;
    DAT_10007200 = 0;
    DAT_100071fc = 0;
  }
  return;
}

/* 100010d0  FUN_100010d0  (code operand) */
undefined4 __cdecl FUN_100010d0(undefined4 param_1)

{
  return param_1;
}

/* 100010e0  FUN_100010e0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_100010e0(int param_1)

{
  uint uVar1;
  
  if (param_1 != 0) {
    FUN_100018c0();
  }
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    DAT_10007014 = s_Windows_Sound_100070a4[0];
    DAT_10007014_1._0_1_ = s_Windows_Sound_100070a4[1];
    DAT_10007014_1._1_1_ = s_Windows_Sound_100070a4[2];
    DAT_10007014_1._2_1_ = s_Windows_Sound_100070a4[3];
    DAT_1000701c = s_Windows_Sound_100070a4[8];
    DAT_1000701c_1._0_1_ = s_Windows_Sound_100070a4[9];
    DAT_1000701c_1._1_1_ = s_Windows_Sound_100070a4[10];
    DAT_1000701c_1._2_1_ = s_Windows_Sound_100070a4[0xb];
    DAT_10007018 = s_Windows_Sound_100070a4[4];
    DAT_10007018_1._0_1_ = s_Windows_Sound_100070a4[5];
    DAT_10007018_1._1_1_ = s_Windows_Sound_100070a4[6];
    DAT_10007018_1._2_1_ = s_Windows_Sound_100070a4[7];
    DAT_10007020 = s_Windows_Sound_100070a4[0xc];
    DAT_10007020_1 = s_Windows_Sound_100070a4[0xd];
    return &DAT_10007010;
  }
  DAT_10007014 = s_Direct_Sound_100070b4[0];
  DAT_10007014_1._0_1_ = s_Direct_Sound_100070b4[1];
  DAT_10007014_1._1_1_ = s_Direct_Sound_100070b4[2];
  DAT_10007014_1._2_1_ = s_Direct_Sound_100070b4[3];
  DAT_10007018 = s_Direct_Sound_100070b4[4];
  DAT_10007018_1._0_1_ = s_Direct_Sound_100070b4[5];
  DAT_10007018_1._1_1_ = s_Direct_Sound_100070b4[6];
  DAT_10007018_1._2_1_ = s_Direct_Sound_100070b4[7];
  _DAT_10007020 = CONCAT11(DAT_10007020_1,s_Direct_Sound_100070b4[0xc]);
  DAT_1000701c = s_Direct_Sound_100070b4[8];
  DAT_1000701c_1._0_1_ = s_Direct_Sound_100070b4[9];
  DAT_1000701c_1._1_1_ = s_Direct_Sound_100070b4[10];
  DAT_1000701c_1._2_1_ = s_Direct_Sound_100070b4[0xb];
  return &DAT_10007010;
}

/* 10001160  FUN_10001160  (analyzer) */
undefined4 __cdecl FUN_10001160(undefined4 param_1)

{
  FUN_10001a10();
  DAT_100071f4 = param_1;
  return 0;
}

/* 10001180  DispatchNote  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl DispatchNote(byte *param_1)

{
  int iVar1;
  void *local_18;
  undefined4 local_14;
  byte local_10 [4];
  byte local_c [4];
  uint local_8;
  byte local_4 [4];
  
  iVar1 = DecodeNotePacket(param_1,(undefined1 *)&local_18,local_c,local_10,(byte *)&local_14,
                           local_4,&local_8);
  if (((iVar1 != 0) && ((byte)local_14 != 0xff)) && (DAT_100071f4 != 0)) {
    FUN_10001950((short *)(DAT_100071f4 + 0x100),(char)local_18);
    iVar1 = FindMatchingVoice((uint)local_18,local_c[0],local_10[0],(uint *)&param_1);
    if ((iVar1 != 0) && ((char)local_14 == '\0')) {
      ReleaseVoice((uint)param_1);
      _DAT_10007068 = param_1;
      return &DAT_10007068;
    }
    iVar1 = PlayEffect(local_18,(uint)local_18,local_c[0],local_10[0],local_14,local_4[0],local_8,
                       (uint *)&param_1);
    if (iVar1 == 0) {
      param_1 = (byte *)0xffffffff;
    }
    _DAT_10007068 = param_1;
  }
  return &DAT_10007068;
}

/* 10001270  DecodeNotePacket  (inferred) */
undefined4 __cdecl
DecodeNotePacket(byte *param_1,undefined1 *param_2,byte *param_3,byte *param_4,byte *param_5,
                undefined1 *param_6,undefined4 *param_7)

{
  int iVar1;
  byte bVar2;
  byte *pbVar3;
  byte bVar4;
  int iVar5;
  byte bVar6;
  undefined4 uVar7;
  byte local_6;
  undefined1 local_5;
  uint local_4;
  
  pbVar3 = param_1;
  uVar7 = 0xffffffff;
  iVar5 = 1;
  local_6 = 0xff;
  bVar6 = (byte)param_1;
  if (1 < *param_1 + 1) {
    do {
      bVar2 = pbVar3[iVar5];
      bVar4 = (byte)local_4;
      if ((bVar2 & 0x80) == 0) goto switchD_100012cb_caseD_a0;
      bVar4 = bVar2 & 0xf;
      local_4 = (uint)bVar4;
      switch(bVar2 & 0xf0) {
      case 0x80:
        param_1 = (byte *)0x1;
        local_6 = 0;
        (&DAT_10007220)[local_4] = 1;
        bVar6 = pbVar3[iVar5 + 1] & 0x7f;
        break;
      case 0x90:
        param_1 = (byte *)(uint)(byte)((&DAT_10007220)[local_4] - 1);
        bVar6 = pbVar3[iVar5 + 1] & 0x7f;
        local_6 = pbVar3[iVar5 + 2] & 0x7f;
        local_5 = (&DAT_10007210)[local_4];
        break;
      default:
        goto switchD_100012cb_caseD_a0;
      case 0xb0:
        if (pbVar3[iVar5 + 1] == 0x37) {
          (&DAT_10007210)[local_4] = pbVar3[iVar5 + 2] & 0x7f;
        }
        else if ((pbVar3[iVar5 + 1] == 0x66) && (DAT_10008658 == pbVar3[iVar5 + 2])) {
          uVar7 = DAT_10008659;
        }
        break;
      case 0xc0:
        iVar1 = iVar5 + 1;
        iVar5 = iVar5 + 1;
        (&DAT_10007220)[local_4] = pbVar3[iVar1] & 0x7f;
        goto switchD_100012cb_caseD_a0;
      }
      iVar5 = iVar5 + 2;
switchD_100012cb_caseD_a0:
      local_4._0_1_ = bVar4;
      iVar5 = iVar5 + 1;
    } while (iVar5 < (int)(*pbVar3 + 1));
  }
  *param_2 = (byte)param_1;
  *param_3 = (byte)local_4;
  *param_4 = bVar6;
  *param_5 = local_6;
  *param_6 = local_5;
  *param_7 = uVar7;
  return 1;
}

/* 10001430  DispatchSoundCommand  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl DispatchSoundCommand(uint *param_1)

{
  undefined *puVar1;
  
  puVar1 = (undefined *)0x0;
  if (param_1 != (uint *)0x0) {
    _DAT_100071f0 = EditOrQueryVoice(param_1);
    if (_DAT_100071f0 != 0xffffffff) {
      puVar1 = &DAT_100071f0;
    }
  }
  return puVar1;
}

/* 10001460  FUN_10001460  (analyzer) */
undefined4 FUN_10001460(void)

{
  FUN_10001a10();
  return 0;
}

/* 10001470  FUN_10001470  (analyzer) */
undefined4 __fastcall FUN_10001470(int param_1)

{
  FUN_100029f0(param_1);
  return 0;
}

/* 10001480  FUN_10001480  (analyzer) */
void __cdecl FUN_10001480(uint param_1)

{
  FUN_10002ac0(param_1);
  return;
}

/* 10001490  FUN_10001490  (analyzer) */
void __cdecl FUN_10001490(int *param_1)

{
  FUN_10002b20((void *)param_1[1],*param_1,param_1[1]);
  return;
}

/* 100014b0  FUN_100014b0  (analyzer) */
uint __cdecl FUN_100014b0(uint param_1)

{
  int iVar1;
  
  iVar1 = FUN_10002ca0(param_1);
  return -(uint)(iVar1 != 0) & param_1;
}

/* 100014d0  FUN_100014d0  (analyzer) */
void __cdecl FUN_100014d0(uint *param_1)

{
  FUN_10002a40(*param_1,param_1[1]);
  return;
}

/* 100014f0  FUN_100014f0  (analyzer) */
void __cdecl FUN_100014f0(uint *param_1)

{
  FUN_10002ce0(*param_1,(undefined4 *)param_1[1],param_1[2]);
  return;
}

/* 10001510  FUN_10001510  (analyzer) */
uint __cdecl FUN_10001510(uint param_1)

{
  bool bVar1;
  undefined3 extraout_var;
  
  bVar1 = FUN_10002df0(param_1);
  return -(uint)(CONCAT31(extraout_var,bVar1) != 0) & param_1;
}

/* 10001530  FUN_10001530  (analyzer) */
undefined4 __cdecl FUN_10001530(uint param_1)

{
  FUN_10002e30(param_1);
  return 0;
}

/* 10001540  _DllEntryPoint@12  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 _DllEntryPoint_12(undefined4 param_1,int param_2)

{
  int iVar1;
  
                    /* 0x1540  2  _DllEntryPoint@12 */
  if ((param_2 == 1) || (param_2 == 2)) {
    iVar1 = FUN_10005cb0(param_1,param_2);
    if (iVar1 == 0) {
      return 0;
    }
  }
  _DAT_10007230 = param_1;
  if ((param_2 == 0) || (param_2 == 3)) {
    iVar1 = FUN_10005cb0(param_1,param_2);
    if (iVar1 == 0) {
      return 0;
    }
  }
  return 1;
}

/* 100015a0  APIEntryPoint  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl APIEntryPoint(undefined4 param_1,undefined4 *param_2,short param_3)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
                    /* 0x15a0  1  APIEntryPoint */
  if (param_3 == 0) {
    DAT_10008660 = param_2;
    puVar3 = &DAT_10008680;
    for (iVar2 = 0x232; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar3 = *param_2;
      param_2 = param_2 + 1;
      puVar3 = puVar3 + 1;
    }
    uVar1 = FUN_10005b80();
    _DAT_100070c8 = (short)uVar1;
    if (_DAT_100070c8 == 0) goto LAB_100015ef;
  }
  else {
    _DAT_100070c8 = FUN_10005c90();
  }
  puVar3 = &DAT_10008680;
  puVar4 = DAT_10008660;
  for (iVar2 = 0x232; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar4 = *puVar3;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
  }
LAB_100015ef:
  return &DAT_100070c8;
}

/* 10001600  FUN_10001600  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10001600(void)

{
                    /* WARNING: Could not recover jumptable at 0x10001600. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*_DAT_100087f0)();
  return;
}

/* 10001610  FUN_10001610  (code operand) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10001610(undefined4 *param_1)

{
  undefined4 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *puVar4;
  undefined4 uStack_6c;
  int *piStack_10;
  int *piStack_8;
  
  puVar1 = param_1;
  uVar3 = 1;
  if (param_1 != (undefined4 *)0x0) {
    uStack_6c = 0;
    puVar4 = param_1;
    iVar2 = (*DAT_100071fc)(param_1,&param_1);
    if (iVar2 == 0) {
      uStack_6c = 0x60;
      (**(code **)(*piStack_8 + 0x10))(piStack_8,&uStack_6c);
      (**(code **)(*piStack_10 + 8))(piStack_10);
      if (((uint)puVar4 & 0x20) == 0) {
        _DAT_10007e48 = *puVar1;
        uVar3 = 0;
        _DAT_10007e4c = puVar1[1];
        _DAT_10007e50 = puVar1[2];
        _DAT_10007e54 = puVar1[3];
        DAT_10007ff4 = &DAT_10007e48;
      }
    }
  }
  return uVar3;
}

/* 100016a0  FUN_100016a0  (code operand) */
void FUN_100016a0(undefined4 param_1,undefined4 param_2,int param_3)

{
  if ((DAT_10007ff0 != 0) && (param_3 == DAT_10007ff0)) {
    DAT_10007ff0 = 0;
    FUN_10001a10();
  }
  return;
}

/* 100016d0  FUN_100016d0  (analyzer) */
bool FUN_100016d0(void)

{
  bool bVar1;
  
  bVar1 = true;
  if (DAT_10007ff8 == 0) {
    bVar1 = FUN_10001700();
    SetAudioTimerEnabled(1);
  }
  return bVar1;
}

/* 10001700  FUN_10001700  (analyzer) */
bool FUN_10001700(void)

{
  int iVar1;
  bool bVar2;
  undefined4 *puStack_50;
  undefined4 uStack_4c;
  int *piStack_48;
  undefined4 uStack_44;
  undefined1 auStack_26 [38];
  
  bVar2 = false;
  if (**(int **)(DAT_10008660 + 0x7e0) == 0) {
    iVar1 = (*DAT_100071fc)();
    if (iVar1 == 0) {
      uStack_44 = **(undefined4 **)(DAT_10008660 + 0x7bc);
      piStack_48 = DAT_10007ff8;
      uStack_4c = 0x100017c4;
      (**(code **)(*DAT_10007ff8 + 0x18))();
      uStack_4c = 0;
      puStack_50 = &DAT_10007ffc;
      iVar1 = (**(code **)(*DAT_10007ff8 + 0xc))(DAT_10007ff8,auStack_26 + -6);
      if (iVar1 == 0) {
        puStack_50 = (undefined4 *)0x20001;
        uStack_4c = 0x5622;
        uStack_44 = 0x100004;
        piStack_48 = (int *)0x15888;
        (**(code **)(*DAT_10007ffc + 0x38))(DAT_10007ffc,&puStack_50);
      }
      (**(code **)(*DAT_10007ff8 + 0x18))(DAT_10007ff8,**(undefined4 **)(DAT_10008660 + 0x7bc),1);
      bVar2 = true;
    }
  }
  else {
    iVar1 = (*DAT_100071fc)();
    bVar2 = iVar1 == 0;
    if (bVar2) {
      if (DAT_10007f58 == 0) {
        DAT_10007f58 = 0x94;
        uStack_44 = 0x10001757;
        GetVersionExA((LPOSVERSIONINFOA)&DAT_10007f58);
      }
      if ((DAT_10007f68 == 1) && (DAT_10007f60 != 0)) {
        uStack_44 = **(undefined4 **)(DAT_10008660 + 0x7bc);
        piStack_48 = DAT_10007ff8;
        uStack_4c = 0x1000178c;
        (**(code **)(*DAT_10007ff8 + 0x18))();
        return true;
      }
    }
  }
  return bVar2;
}

/* 10001870  FUN_10001870  (analyzer) */
void FUN_10001870(void)

{
  if (DAT_10007ff8 == (int *)0x0) {
    return;
  }
  SetAudioTimerEnabled(0);
  if (DAT_10007ffc != (int *)0x0) {
    (**(code **)(*DAT_10007ffc + 8))(DAT_10007ffc);
    DAT_10007ffc = (int *)0x0;
  }
  (**(code **)(*DAT_10007ff8 + 8))(DAT_10007ff8);
  DAT_10007ff8 = (int *)0x0;
  return;
}

/* 100018c0  FUN_100018c0  (analyzer) */
void FUN_100018c0(void)

{
  int iVar1;
  undefined4 *puVar2;
  
  FUN_10001930();
  DAT_10007e40 = 0;
  DAT_1000724c = 0;
  DAT_10007248 = 0;
  puVar2 = &DAT_10007e58;
  for (iVar1 = 0x40; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  puVar2 = &DAT_10007650;
  do {
    FUN_10001910(puVar2);
    puVar2 = puVar2 + 4;
  } while ((int)puVar2 < 0x10007e40);
  return;
}

/* 10001910  FUN_10001910  (analyzer) */
void __cdecl FUN_10001910(undefined4 *param_1)

{
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  *param_1 = 0;
  return;
}

/* 10001930  FUN_10001930  (analyzer) */
void FUN_10001930(void)

{
  DAT_10007ff4 = 0;
  (*DAT_10007200)(FUN_10001610,0);
  return;
}

/* 10001950  FUN_10001950  (analyzer) */
void __cdecl FUN_10001950(short *param_1,char param_2)

{
  short sVar1;
  int iVar2;
  short sVar3;
  
  if (DAT_100070e8 != 0) {
    if (**(char **)(DAT_10008660 + 0x424) == -0x80) {
      if (0 < param_2) {
        iVar2 = (int)(short)param_2;
        do {
          param_1 = (short *)((int)param_1 + *(int *)(param_1 + 1));
          iVar2 = iVar2 + -1;
        } while (iVar2 != 0);
      }
      iVar2 = (int)param_2;
      DAT_100070e8 = 0;
      (&DAT_10007658)[iVar2 * 4] = *(int *)(param_1 + 1) + -0xc;
      (&DAT_10007654)[iVar2 * 4] = param_1;
      (&DAT_10007650)[iVar2 * 4] = 1;
      return;
    }
    sVar3 = 0;
    sVar1 = *param_1;
    while (sVar1 != -1) {
      iVar2 = (int)sVar3;
      sVar3 = sVar3 + 1;
      (&DAT_10007658)[iVar2 * 4] = *(int *)(param_1 + 1) + -0xc;
      (&DAT_10007654)[iVar2 * 4] = param_1;
      (&DAT_10007650)[iVar2 * 4] = 1;
      param_1 = (short *)((int)param_1 + *(int *)(param_1 + 1));
      sVar1 = *param_1;
    }
    DAT_100070e8 = 0;
  }
  return;
}

/* 10001a10  FUN_10001a10  (analyzer) */
void FUN_10001a10(void)

{
  int iVar1;
  int *piVar2;
  
  iVar1 = DAT_10007e40;
  if (**(char **)(DAT_10008660 + 0x424) != '\x10') {
    while (iVar1 != 0) {
      if (((*(int *)(iVar1 + 0xc) == 0) && (*(int *)(iVar1 + 0x14) != 1)) &&
         (*(int *)(iVar1 + 0x20) != 0)) {
        iVar1 = *(int *)(iVar1 + 0x32);
      }
      else {
        FUN_10001ad0(iVar1);
        DAT_10007248 = DAT_10007248 + -1;
        iVar1 = DAT_10007e40;
      }
    }
    if (DAT_10007248 == 0) {
      if (DAT_10007ff0 != 0) {
        KillTimer((HWND)0x0,DAT_10007ff0);
        DAT_10007ff0 = 0;
      }
      FUN_10001b90();
      piVar2 = &DAT_10007650;
      do {
        if (*piVar2 != 0) {
          FUN_10001bc0((int)piVar2);
        }
        piVar2 = piVar2 + 4;
      } while ((int)piVar2 < 0x10007e40);
      DAT_10007e40 = 0;
      DAT_1000724c = 0;
      DAT_10007248 = 0;
      FUN_10001870();
      DAT_100070e8 = 1;
    }
  }
  return;
}

/* 10001ad0  FUN_10001ad0  (analyzer) */
void __cdecl FUN_10001ad0(int param_1)

{
  undefined4 uVar1;
  undefined4 *puVar2;
  
  puVar2 = FUN_10001b70(param_1);
  uVar1 = *(undefined4 *)(param_1 + 0x32);
  FUN_10001b10(param_1);
  *puVar2 = uVar1;
  *(int *)(param_1 + 0x32) = DAT_1000724c;
  DAT_1000724c = param_1;
  *(int *)(*(int *)(param_1 + 0x36) + 4) = *(int *)(*(int *)(param_1 + 0x36) + 4) + -1;
  return;
}

/* 10001b10  FUN_10001b10  (analyzer) */
void __cdecl FUN_10001b10(int param_1)

{
  int *piVar1;
  
  piVar1 = *(int **)(param_1 + 0x20);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x48))(piVar1);
    (**(code **)(**(int **)(param_1 + 0x20) + 8))(*(int **)(param_1 + 0x20));
  }
  FUN_10001b40(param_1);
  return;
}

/* 10001b40  FUN_10001b40  (analyzer) */
void __cdecl FUN_10001b40(int param_1)

{
  *(undefined4 *)(param_1 + 0x10) = 0;
  *(undefined4 *)(param_1 + 0xc) = 0;
  *(undefined4 *)(param_1 + 0x14) = 0;
  *(undefined4 *)(param_1 + 0x18) = 0;
  *(undefined4 *)(param_1 + 0x1c) = 0xffffffff;
  *(undefined4 *)(param_1 + 0x20) = 0;
  *(undefined4 *)(param_1 + 0x24) = 0;
  *(undefined4 *)(param_1 + 0x28) = 0;
  *(undefined1 *)(param_1 + 0x2c) = 0;
  *(undefined1 *)(param_1 + 0x2d) = 0;
  *(undefined4 *)(param_1 + 0x2e) = 0;
  *(undefined4 *)(param_1 + 0x32) = 0;
  return;
}

/* 10001b70  FUN_10001b70  (analyzer) */
undefined4 * __cdecl FUN_10001b70(int param_1)

{
  int iVar1;
  undefined4 *puVar2;
  
  puVar2 = &DAT_10007e40;
  for (iVar1 = DAT_10007e40; param_1 != iVar1; iVar1 = *(int *)(iVar1 + 0x32)) {
    puVar2 = (undefined4 *)(iVar1 + 0x32);
  }
  return puVar2;
}

/* 10001b90  FUN_10001b90  (analyzer) */
void FUN_10001b90(void)

{
  undefined4 *puVar1;
  
  puVar1 = &DAT_10007e58;
  do {
    if ((HLOCAL)*puVar1 != (HLOCAL)0x0) {
      LocalFree((HLOCAL)*puVar1);
      *puVar1 = 0;
    }
    puVar1 = puVar1 + 1;
  } while ((int)puVar1 < 0x10007f58);
  return;
}

/* 10001bc0  FUN_10001bc0  (analyzer) */
void __cdecl FUN_10001bc0(int param_1)

{
  int *piVar1;
  
  piVar1 = *(int **)(param_1 + 0xc);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
  }
  *(undefined4 *)(param_1 + 0xc) = 0;
  return;
}

/* 10001be0  FindMatchingVoice  (inferred) */
undefined4 __cdecl FindMatchingVoice(uint param_1,char param_2,char param_3,uint *param_4)

{
  int *piVar1;
  uint *puVar2;
  undefined4 uVar3;
  
  uVar3 = 0;
  puVar2 = DAT_10007e40;
  if (DAT_10007e40 != (uint *)0x0) {
    while ((((puVar2[3] == 0 || ((param_1 & 0xff) != puVar2[7])) ||
            (param_2 != *(char *)((int)puVar2 + 0x2d))) || (param_3 != (char)puVar2[0xb]))) {
      piVar1 = (int *)((int)puVar2 + 0x32);
      puVar2 = (uint *)*piVar1;
      if ((uint *)*piVar1 == (uint *)0x0) {
        return 0;
      }
    }
    uVar3 = 1;
    *param_4 = **(uint **)((int)puVar2 + 0x36) | puVar2[1] | *puVar2;
  }
  return uVar3;
}

/* 10001c50  ReleaseVoice  (inferred) */
void __cdecl ReleaseVoice(uint param_1)

{
  uint *puVar1;
  uint *puVar2;
  int iVar3;
  
  puVar1 = LookupVoice(param_1);
  if (puVar1 != (uint *)0x0) {
    if (puVar1[2] != 0xffffffff) {
      puVar2 = LookupVoice(puVar1[2]);
      if ((puVar2 != (uint *)0x0) && (puVar2[5] == 4)) {
        iVar3 = StartQueuedVoice((uint)puVar2);
        if (iVar3 == 0) {
          puVar2[5] = 2;
        }
        else {
          FUN_10001ad0((int)puVar2);
          DAT_10007248 = DAT_10007248 + -1;
        }
      }
    }
    FUN_10001ad0((int)puVar1);
    DAT_10007248 = DAT_10007248 + -1;
    FUN_10001e90();
  }
  return;
}

/* 10001cd0  LookupVoice  (inferred) */
uint * __cdecl LookupVoice(uint param_1)

{
  uint *puVar1;
  uint *puVar2;
  uint uVar3;
  
  puVar2 = (uint *)0x0;
  uVar3 = param_1 >> 0x16 & 0xf;
  if ((((param_1 >> 0x1a < 0x40) && (uVar3 < 0x10)) && ((&DAT_10007e58)[param_1 >> 0x1a] != 0)) &&
     ((puVar1 = (uint *)((&DAT_10007e58)[param_1 >> 0x1a] + 8 + uVar3 * 0x3a),
      (param_1 & 0x1fffff) == *puVar1 && (puVar1 == *(uint **)((int)puVar1 + 0x2e))))) {
    puVar2 = puVar1;
  }
  return puVar2;
}

/* 10001d20  StartQueuedVoice  (inferred) */
void __cdecl StartQueuedVoice(uint param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)(param_1 + 0x20) + 0x30))
                    (*(int **)(param_1 + 0x20),0,0,*(int *)(param_1 + 0x10) != 0);
  if (iVar1 == -0x7787ff6a) {
    (**(code **)(**(int **)(param_1 + 0x20) + 0x50))(*(int **)(param_1 + 0x20));
    FUN_10001d80(param_1);
    (**(code **)(**(int **)(param_1 + 0x20) + 0x30))
              (*(int **)(param_1 + 0x20),0,0,*(int *)(param_1 + 0x10) != 0);
  }
  return;
}

/* 10001d80  FUN_10001d80  (analyzer) */
void __cdecl FUN_10001d80(uint param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  char *pcVar4;
  short *psVar5;
  uint uVar6;
  char *local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  uVar2 = param_1;
  iVar1 = *(int *)(param_1 + 0x1c);
  iVar3 = FUN_10001e30(*(int **)(param_1 + 0x20),0,(&DAT_10007658)[iVar1 * 4],&local_c,&param_1,
                       &local_4,&local_8,0);
  if (iVar3 == 0) {
    psVar5 = (short *)(&DAT_10007654)[iVar1 * 4];
    if (*psVar5 == 0) {
      psVar5 = psVar5 + 6;
      uVar6 = 0;
      pcVar4 = local_c;
      if (param_1 != 0) {
        do {
          *pcVar4 = (char)*psVar5 + -0x80;
          pcVar4 = pcVar4 + 1;
          psVar5 = (short *)((int)psVar5 + 1);
          uVar6 = uVar6 + 1;
        } while (uVar6 < param_1);
      }
    }
    else {
      psVar5 = psVar5 + 6;
      pcVar4 = local_c;
      for (uVar6 = param_1 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
        *(undefined4 *)pcVar4 = *(undefined4 *)psVar5;
        psVar5 = psVar5 + 2;
        pcVar4 = pcVar4 + 4;
      }
      for (uVar6 = param_1 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
        *pcVar4 = (char)*psVar5;
        psVar5 = (short *)((int)psVar5 + 1);
        pcVar4 = pcVar4 + 1;
      }
    }
    (**(code **)(**(int **)(uVar2 + 0x20) + 0x4c))
              (*(int **)(uVar2 + 0x20),local_c,param_1,local_4,local_8);
  }
  return;
}

/* 10001e30  FUN_10001e30  (analyzer) */
void __cdecl
FUN_10001e30(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  int iVar1;
  undefined4 unaff_EDI;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  uVar2 = param_6;
  uVar3 = param_7;
  uVar4 = param_8;
  iVar1 = (**(code **)(*param_1 + 0x2c))
                    (param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8);
  if (iVar1 == -0x7787ff6a) {
    (**(code **)(*param_1 + 0x50))(param_1);
    (**(code **)(*param_1 + 0x2c))(param_1,uVar2,uVar3,uVar4,unaff_EDI,param_6,param_7,param_8);
  }
  return;
}

/* 10001e90  FUN_10001e90  (analyzer) */
void FUN_10001e90(void)

{
  if ((DAT_10007248 == 0) && (DAT_10007ff0 == 0)) {
    DAT_10007ff0 = SetTimer((HWND)0x0,0,2000,FUN_100016a0);
  }
  return;
}

/* 10001ec0  PlayEffect  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __thiscall
PlayEffect(void *this,uint param_1,undefined1 param_2,byte param_3,undefined4 param_4,byte param_5,
          uint param_6,uint *param_7)

{
  float10 fVar1;
  uint uVar2;
  uint *puVar3;
  int iVar4;
  uint *puVar5;
  undefined4 *puVar6;
  int *piVar7;
  float10 fVar8;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  float10 extraout_ST0_01;
  longlong lVar9;
  undefined4 local_14;
  
  uVar2 = param_1 & 0xff;
  local_14 = 0;
  if (((&DAT_10007650)[uVar2 * 4] != 0) &&
     (puVar3 = (uint *)AllocateVoice(this), puVar3 != (uint *)0x0)) {
    EffectPitch((uint)param_3,(uint)*(byte *)((&DAT_10007654)[uVar2 * 4] + 6));
    if (DAT_10007128 != 0) {
      _DAT_10007450 = 0xffffd8f0;
      param_1 = 1;
      puVar6 = &DAT_10007454;
      fVar8 = (float10)log2((float10)127.0);
      fVar8 = (float10)2100.0 / ((float10)0.3010299956639812 * fVar8);
      do {
        fVar1 = (float10)log2((float10)(int)param_1);
        lVar9 = ftol((float10)0.3010299956639812 * fVar1 * fVar8 - (float10)2100.0);
        *puVar6 = (int)lVar9;
        puVar6 = puVar6 + 1;
        param_1 = param_1 + 1;
        fVar8 = extraout_ST0;
      } while ((int)puVar6 < 0x10007650);
      DAT_10007128 = 0;
    }
    iVar4 = DAT_10007128;
    if (DAT_1000712c != 0) {
      param_1 = 0;
      piVar7 = &DAT_10007250;
      do {
        fVar8 = (float10)fcos((float10)(int)param_1 * (float10)0.04908734375);
        lVar9 = ftol(ABS(fVar8) * (float10)127.0 - (float10)-0.5);
        *piVar7 = (int)lVar9;
        if ((int)lVar9 == 0) {
          *piVar7 = 1;
        }
        piVar7 = piVar7 + 1;
        param_1 = param_1 + 1;
      } while ((int)piVar7 < 0x10007450);
      DAT_1000712c = 0;
    }
    if (param_5 < 0x40) {
      if (iVar4 != 0) {
        _DAT_10007450 = 0xffffd8f0;
        param_1 = 1;
        puVar6 = &DAT_10007454;
        fVar8 = (float10)log2((float10)127.0);
        fVar8 = (float10)2100.0 / ((float10)0.3010299956639812 * fVar8);
        do {
          fVar1 = (float10)log2((float10)(int)param_1);
          lVar9 = ftol((float10)0.3010299956639812 * fVar1 * fVar8 - (float10)2100.0);
          *puVar6 = (int)lVar9;
          puVar6 = puVar6 + 1;
          param_1 = param_1 + 1;
          fVar8 = extraout_ST0_00;
        } while ((int)puVar6 < 0x10007650);
        DAT_10007128 = 0;
      }
    }
    else if (iVar4 != 0) {
      _DAT_10007450 = 0xffffd8f0;
      param_1 = 1;
      puVar6 = &DAT_10007454;
      fVar8 = (float10)log2((float10)127.0);
      fVar8 = (float10)2100.0 / ((float10)0.3010299956639812 * fVar8);
      do {
        fVar1 = (float10)log2((float10)(int)param_1);
        lVar9 = ftol((float10)0.3010299956639812 * fVar1 * fVar8 - (float10)2100.0);
        *puVar6 = (int)lVar9;
        puVar6 = puVar6 + 1;
        param_1 = param_1 + 1;
        fVar8 = extraout_ST0_01;
      } while ((int)puVar6 < 0x10007650);
      DAT_10007128 = 0;
    }
    puVar3[3] = 1;
    iVar4 = FUN_100023d0((int)puVar3,(uint)(&DAT_10007650 + uVar2 * 4));
    if (iVar4 == 0) {
      FUN_10001ad0((int)puVar3);
    }
    else {
      puVar3[7] = uVar2;
      *(byte *)(puVar3 + 0xb) = param_3;
      *(undefined1 *)((int)puVar3 + 0x2d) = param_2;
      puVar3[5] = 1;
      *(uint **)((int)puVar3 + 0x2e) = puVar3;
      puVar3[2] = 0xffffffff;
      DAT_10007248 = DAT_10007248 + 1;
      if (DAT_10007ff0 != 0) {
        KillTimer((HWND)0x0,DAT_10007ff0);
        DAT_10007ff0 = 0;
      }
      uVar2 = *puVar3 + 1 & 0x1fffff;
      *puVar3 = uVar2;
      *param_7 = **(uint **)((int)puVar3 + 0x36) | puVar3[1] | uVar2;
      if (param_6 == 0xffffffff) {
        puVar5 = (uint *)0x0;
      }
      else {
        puVar5 = LookupVoice(param_6);
      }
      if (puVar5 != (uint *)0x0) {
        puVar3[5] = 4;
        puVar5[2] = *param_7;
      }
      local_14 = 1;
      if ((**(char **)(DAT_10008660 + 0x424) == -0x80) &&
         (iVar4 = StartQueuedVoice((uint)puVar3), iVar4 == 0)) {
        puVar3[5] = 2;
        return 1;
      }
    }
  }
  return local_14;
}

/* 10002200  EffectPitch  (inferred) */
uint __cdecl EffectPitch(uint param_1,int param_2)

{
  uint uVar1;
  byte bVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  
  uVar4 = param_1 >> 8 & 0xff;
  uVar1 = 0x2b11;
  uVar3 = (param_1 & 0xff) - param_2;
  if ((uVar3 != 0) || (uVar4 != 0)) {
    iVar6 = (uVar3 ^ (int)uVar3 >> 0x1f) - ((int)uVar3 >> 0x1f);
    iVar5 = iVar6 % 0xc;
    bVar2 = (byte)(iVar6 / 0xc);
    if ((int)uVar3 < 0) {
      uVar1 = (*(int *)(&DAT_10007120 + iVar5 * -4) * (100 - uVar4) +
              *(int *)(&DAT_10007124 + iVar5 * -4) * uVar4) / 100 >> (bVar2 + 1 & 0x1f);
    }
    else {
      uVar1 = (*(int *)(&DAT_100070f0 + iVar5 * 4) * (100 - uVar4) +
              *(int *)(&DAT_100070f4 + iVar5 * 4) * uVar4) / 100 << (bVar2 & 0x1f);
    }
    if (uVar1 < 100) {
      return 100;
    }
    if (100000 < uVar1) {
      uVar1 = 100000;
    }
  }
  return uVar1;
}

/* 100022e0  AllocateVoice  (inferred) */
int * __fastcall AllocateVoice(int *param_1)

{
  int *piVar1;
  int *piVar2;
  
  piVar2 = DAT_1000724c;
  if (DAT_1000724c == (int *)0x0) {
    piVar2 = FUN_10002330(param_1);
    if (piVar2 != (int *)0x0) {
      DAT_1000724c = piVar2 + 2;
    }
    piVar2 = DAT_1000724c;
    if (DAT_1000724c == (int *)0x0) {
      return (int *)0x0;
    }
  }
  DAT_1000724c = *(int **)((int)piVar2 + 0x32);
  *(int **)((int)piVar2 + 0x32) = DAT_10007e40;
  piVar1 = (int *)(*(int *)((int)piVar2 + 0x36) + 4);
  DAT_10007e40 = piVar2;
  *piVar1 = *piVar1 + 1;
  return piVar2;
}

/* 10002330  FUN_10002330  (analyzer) */
int * __fastcall FUN_10002330(int *param_1)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  
  iVar4 = 0;
  iVar2 = 0;
  piVar1 = &DAT_10007e58;
  do {
    if (*piVar1 == 0) break;
    piVar1 = piVar1 + 1;
    iVar2 = iVar2 + 1;
  } while ((int)piVar1 < 0x10007f58);
  if (iVar2 < 0x40) {
    piVar1 = LocalAlloc(0,0x3a8);
    param_1 = (int *)0x0;
    if (piVar1 != (int *)0x0) {
      piVar1[1] = 0;
      *piVar1 = iVar2 << 0x1a;
      piVar3 = piVar1 + 2;
      do {
        FUN_10001b40((int)piVar3);
        *(int **)((int)piVar3 + 0x36) = piVar1;
        *piVar3 = 0;
        piVar3[1] = iVar4 << 0x16;
        iVar4 = iVar4 + 1;
        piVar3 = (int *)((int)piVar3 + 0x3a);
      } while (iVar4 < 0x10);
      iVar4 = 0xf;
      piVar3 = piVar1;
      do {
        *(int *)((int)piVar3 + 0x3a) = (int)piVar3 + 0x42;
        iVar4 = iVar4 + -1;
        piVar3 = (int *)((int)piVar3 + 0x3a);
      } while (iVar4 != 0);
      (&DAT_10007e58)[iVar2] = piVar1;
      return piVar1;
    }
  }
  return param_1;
}

/* 100023d0  FUN_100023d0  (analyzer) */
undefined4 __cdecl FUN_100023d0(int param_1,uint param_2)

{
  undefined4 *puVar1;
  bool bVar2;
  undefined3 extraout_var;
  int iVar3;
  undefined4 unaff_EBX;
  undefined4 unaff_EBP;
  undefined4 uVar4;
  undefined4 unaff_retaddr;
  
  uVar4 = 0;
  bVar2 = FUN_100016d0();
  if (CONCAT31(extraout_var,bVar2) != 0) {
    if ((*(int *)(param_2 + 0xc) == 0) && (FUN_10002530(param_2), *(int *)(param_2 + 0xc) == 0)) {
      return 0;
    }
    if (**(char **)(DAT_10008660 + 0x424) == -0x80) {
      FUN_10002480(param_2);
    }
    puVar1 = (undefined4 *)(param_1 + 0x20);
    iVar3 = (**(code **)(*DAT_10007ff8 + 0x14))(DAT_10007ff8,*(undefined4 *)(param_2 + 0xc),puVar1);
    if (iVar3 == 0) {
      (**(code **)(*(int *)*puVar1 + 0x44))((int *)*puVar1,unaff_retaddr);
      (**(code **)(*(int *)*puVar1 + 0x3c))((int *)*puVar1,unaff_EBX);
      (**(code **)(*(int *)*puVar1 + 0x40))((int *)*puVar1,unaff_EBP);
      uVar4 = *(undefined4 *)(param_2 + 8);
      *(undefined4 *)(param_1 + 0x28) = 0;
      *(undefined4 *)(param_1 + 0x24) = uVar4;
      uVar4 = 1;
    }
  }
  return uVar4;
}

/* 10002480  FUN_10002480  (analyzer) */
uint __cdecl FUN_10002480(uint param_1)

{
  int *piVar1;
  uint uVar2;
  int iVar3;
  char *pcVar4;
  short *psVar5;
  uint uVar6;
  char *local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  uVar2 = param_1;
  uVar6 = 0;
  iVar3 = FUN_10001e30(*(int **)(param_1 + 0xc),0,*(undefined4 *)(param_1 + 8),&local_c,&param_1,
                       &local_4,&local_8,0);
  if (iVar3 == 0) {
    psVar5 = *(short **)(uVar2 + 4);
    if (*psVar5 == 0) {
      psVar5 = psVar5 + 6;
      pcVar4 = local_c;
      if (param_1 != 0) {
        do {
          *pcVar4 = (char)*psVar5 + -0x80;
          pcVar4 = pcVar4 + 1;
          psVar5 = (short *)((int)psVar5 + 1);
          uVar6 = uVar6 + 1;
        } while (uVar6 < param_1);
      }
    }
    else {
      psVar5 = psVar5 + 6;
      pcVar4 = local_c;
      for (uVar6 = param_1 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
        *(undefined4 *)pcVar4 = *(undefined4 *)psVar5;
        psVar5 = psVar5 + 2;
        pcVar4 = pcVar4 + 4;
      }
      for (uVar6 = param_1 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
        *pcVar4 = (char)*psVar5;
        psVar5 = (short *)((int)psVar5 + 1);
        pcVar4 = pcVar4 + 1;
      }
    }
    piVar1 = *(int **)(uVar2 + 0xc);
    (**(code **)(*piVar1 + 0x4c))(piVar1,local_c,param_1,local_4,local_8);
    uVar6 = 1;
  }
  return uVar6;
}

/* 10002530  FUN_10002530  (analyzer) */
uint __cdecl FUN_10002530(uint param_1)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  uint uVar4;
  undefined2 local_28;
  undefined2 local_26;
  undefined4 local_24;
  int local_20;
  ushort local_1c;
  ushort uStack_1a;
  undefined2 local_18;
  undefined4 local_14;
  int local_10;
  undefined4 local_c;
  undefined4 local_8;
  undefined2 *local_4;
  
  local_24 = 0x2b11;
  local_28 = 1;
  local_26 = 1;
  uVar4 = 0;
  local_18 = 0;
  local_14 = 0x14;
  uVar1 = (-(ushort)(**(short **)(param_1 + 4) != 0) & 8) + 8;
  uVar2 = uVar1 >> 3;
  _local_1c = CONCAT22(uVar1,uVar2);
  local_20 = (uint)uVar2 * 0x2b11;
  local_c = *(undefined4 *)(param_1 + 8);
  local_4 = &local_28;
  local_10 = (-(uint)(**(int **)(DAT_10008660 + 0x7e0) != 0) & 0x8000) + 0xe2;
  local_8 = 0;
  iVar3 = (**(code **)(*DAT_10007ff8 + 0xc))(DAT_10007ff8,&local_14,param_1 + 0xc,0);
  if (iVar3 == 0) {
    uVar4 = FUN_10002480(param_1);
  }
  return uVar4;
}

/* 10002600  EditOrQueryVoice  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __cdecl EditOrQueryVoice(uint *param_1)

{
  byte bVar1;
  int iVar2;
  float10 fVar3;
  uint *puVar4;
  uint *puVar5;
  uint uVar6;
  int *piVar7;
  undefined4 *puVar8;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  float10 fVar9;
  float10 extraout_ST0_01;
  longlong lVar10;
  uint local_8;
  undefined1 local_4 [4];
  
  puVar4 = param_1;
  uVar6 = 0xffffffff;
  puVar5 = LookupVoice(*param_1);
  if (puVar5 != (uint *)0x0) {
    if ((ushort)puVar4[1] == 0x8000) {
      if (puVar5[3] != 0) {
        if (puVar5[5] == 1) {
          return puVar5[9];
        }
        if (puVar5[5] != 2) {
          return 0;
        }
        param_1 = (uint *)0x0;
        ReadBufferStatus((uint)puVar5,&local_8);
        if ((local_8 & 5) == 0) {
          return 0;
        }
        (**(code **)(*(int *)puVar5[8] + 0x10))((int *)puVar5[8],&param_1,local_4);
        uVar6 = puVar5[9] - local_8;
        if (*(short *)(&DAT_10007654)[puVar5[7] * 4] == 1) {
          return (int)uVar6 / 2;
        }
      }
    }
    else {
      switch((ushort)puVar4[1] & 0xff) {
      case 1:
        iVar2 = *(int *)puVar5[8];
        uVar6 = EffectPitch(*(uint *)((int)puVar4 + 6),
                            (uint)*(byte *)((&DAT_10007654)[puVar5[7] * 4] + 6));
        (**(code **)(iVar2 + 0x44))(puVar5[8],uVar6);
        return 1;
      case 2:
        bVar1 = *(byte *)((int)puVar4 + 6);
        local_8 = CONCAT31(local_8._1_3_,bVar1);
        if (DAT_1000712c != 0) {
          param_1 = (uint *)0x0;
          piVar7 = &DAT_10007250;
          do {
            fVar9 = (float10)fcos((float10)(int)param_1 * (float10)0.04908734375);
            lVar10 = ftol(ABS(fVar9) * (float10)127.0 - (float10)-0.5);
            *piVar7 = (int)lVar10;
            if ((int)lVar10 == 0) {
              *piVar7 = 1;
            }
            piVar7 = piVar7 + 1;
            param_1 = (uint *)((int)param_1 + 1);
          } while ((int)piVar7 < 0x10007450);
          DAT_1000712c = 0;
        }
        local_8 = CONCAT31(local_8._1_3_,*(undefined1 *)(&DAT_10007250 + (local_8 & 0xff)));
        if (bVar1 < 0x40) {
          if (DAT_10007128 != 0) {
            _DAT_10007450 = 0xffffd8f0;
            param_1 = (uint *)0x1;
            puVar8 = &DAT_10007454;
            fVar9 = (float10)log2((float10)127.0);
            fVar9 = (float10)2100.0 / ((float10)0.3010299956639812 * fVar9);
            do {
              fVar3 = (float10)log2((float10)(int)param_1);
              lVar10 = ftol((float10)0.3010299956639812 * fVar3 * fVar9 - (float10)2100.0);
              *puVar8 = (int)lVar10;
              puVar8 = puVar8 + 1;
              param_1 = (uint *)((int)param_1 + 1);
              fVar9 = extraout_ST0;
            } while ((int)puVar8 < 0x10007650);
            DAT_10007128 = 0;
          }
          (**(code **)(*(int *)puVar5[8] + 0x40))
                    ((int *)puVar5[8],-*(int *)(&DAT_10007450 + (local_8 & 0xff) * 4));
          return 1;
        }
        if (DAT_10007128 != 0) {
          _DAT_10007450 = 0xffffd8f0;
          param_1 = (uint *)0x1;
          puVar8 = &DAT_10007454;
          fVar9 = (float10)log2((float10)127.0);
          fVar9 = (float10)2100.0 / ((float10)0.3010299956639812 * fVar9);
          do {
            fVar3 = (float10)log2((float10)(int)param_1);
            lVar10 = ftol((float10)0.3010299956639812 * fVar3 * fVar9 - (float10)2100.0);
            *puVar8 = (int)lVar10;
            puVar8 = puVar8 + 1;
            param_1 = (uint *)((int)param_1 + 1);
            fVar9 = extraout_ST0_00;
          } while ((int)puVar8 < 0x10007650);
          DAT_10007128 = 0;
        }
        (**(code **)(*(int *)puVar5[8] + 0x40))
                  ((int *)puVar5[8],*(undefined4 *)(&DAT_10007450 + (local_8 & 0xff) * 4));
        return 1;
      case 3:
        local_8 = CONCAT31(local_8._1_3_,*(undefined1 *)((int)puVar4 + 6));
        if (DAT_10007128 != 0) {
          _DAT_10007450 = 0xffffd8f0;
          param_1 = (uint *)0x1;
          puVar8 = &DAT_10007454;
          fVar9 = (float10)log2((float10)127.0);
          fVar9 = (float10)2100.0 / ((float10)0.3010299956639812 * fVar9);
          do {
            fVar3 = (float10)log2((float10)(int)param_1);
            lVar10 = ftol((float10)0.3010299956639812 * fVar3 * fVar9 - (float10)2100.0);
            *puVar8 = (int)lVar10;
            puVar8 = puVar8 + 1;
            param_1 = (uint *)((int)param_1 + 1);
            fVar9 = extraout_ST0_01;
          } while ((int)puVar8 < 0x10007650);
          DAT_10007128 = 0;
        }
        (**(code **)(*(int *)puVar5[8] + 0x3c))
                  ((int *)puVar5[8],*(undefined4 *)(&DAT_10007450 + (local_8 & 0xff) * 4));
        return 1;
      case 4:
        if (puVar5[3] != 0) {
          puVar5[4] = (uint)(*(int *)((int)puVar4 + 6) != 0);
          uVar6 = 1;
          ReadBufferStatus((uint)puVar5,&param_1);
          if (((uint)param_1 & 5) != 0) {
            StartQueuedVoice((uint)puVar5);
            return 1;
          }
        }
        break;
      case 5:
        DAT_10008658 = *(undefined1 *)((int)puVar4 + 6);
        DAT_10008659 = *puVar4;
      }
    }
  }
  return uVar6;
}

/* 100026f0  MixChannels  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __thiscall MixChannels(void *this)

{
  byte bVar1;
  float10 fVar2;
  byte unaff_BL;
  int unaff_EBP;
  int *piVar3;
  undefined4 *puVar4;
  int unaff_EDI;
  bool in_ZF;
  float10 fVar5;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  longlong lVar6;
  uint in_stack_00000010;
  
  if (!in_ZF) {
    piVar3 = &DAT_10007250;
    do {
      fVar5 = (float10)fcos((float10)(int)this * (float10)0.04908734375);
      lVar6 = ftol(ABS(fVar5) * (float10)127.0 - (float10)-0.5);
      *piVar3 = (int)lVar6;
      if ((int)lVar6 == 0) {
        *piVar3 = unaff_EDI;
      }
      piVar3 = piVar3 + 1;
      this = (void *)((int)this + 1);
    } while ((int)piVar3 < 0x10007450);
    DAT_1000712c = 0;
  }
  bVar1 = *(byte *)(&DAT_10007250 + (in_stack_00000010 & 0xff));
  if (unaff_BL < 0x40) {
    if (DAT_10007128 != 0) {
      _DAT_10007450 = 0xffffd8f0;
      puVar4 = &DAT_10007454;
      fVar5 = (float10)log2((float10)127.0);
      fVar5 = (float10)2100.0 / ((float10)0.3010299956639812 * fVar5);
      do {
        fVar2 = (float10)log2((float10)unaff_EDI);
        lVar6 = ftol((float10)0.3010299956639812 * fVar2 * fVar5 - (float10)2100.0);
        *puVar4 = (int)lVar6;
        puVar4 = puVar4 + 1;
        unaff_EDI = unaff_EDI + 1;
        fVar5 = extraout_ST0;
      } while ((int)puVar4 < 0x10007650);
      DAT_10007128 = 0;
    }
    (**(code **)(**(int **)(unaff_EBP + 0x20) + 0x40))
              (*(int **)(unaff_EBP + 0x20),-*(int *)(&DAT_10007450 + (uint)bVar1 * 4));
    return;
  }
  if (DAT_10007128 != 0) {
    _DAT_10007450 = 0xffffd8f0;
    puVar4 = &DAT_10007454;
    fVar5 = (float10)log2((float10)127.0);
    fVar5 = (float10)2100.0 / ((float10)0.3010299956639812 * fVar5);
    do {
      fVar2 = (float10)log2((float10)unaff_EDI);
      lVar6 = ftol((float10)0.3010299956639812 * fVar2 * fVar5 - (float10)2100.0);
      *puVar4 = (int)lVar6;
      puVar4 = puVar4 + 1;
      unaff_EDI = unaff_EDI + 1;
      fVar5 = extraout_ST0_00;
    } while ((int)puVar4 < 0x10007650);
    DAT_10007128 = 0;
  }
  (**(code **)(**(int **)(unaff_EBP + 0x20) + 0x40))
            (*(int **)(unaff_EBP + 0x20),*(undefined4 *)(&DAT_10007450 + (uint)bVar1 * 4));
  return;
}

/* 1000286e  caseD_1  (analyzer) */
undefined4 switchD_100026d6::caseD_1(void)

{
  int iVar1;
  uint uVar2;
  int unaff_EBP;
  int unaff_EDI;
  
  iVar1 = **(int **)(unaff_EBP + 0x20);
  uVar2 = EffectPitch(*(uint *)(unaff_EDI + 6),
                      (uint)*(byte *)((&DAT_10007654)[*(int *)(unaff_EBP + 0x1c) * 4] + 6));
  (**(code **)(iVar1 + 0x44))(*(undefined4 *)(unaff_EBP + 0x20),uVar2);
  return 1;
}

/* 100029b0  ReadBufferStatus  (inferred) */
void __cdecl ReadBufferStatus(uint param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)(param_1 + 0x20) + 0x24))(*(int **)(param_1 + 0x20),param_2);
  if (iVar1 == 2) {
    (**(code **)(**(int **)(param_1 + 0x20) + 0x50))(*(int **)(param_1 + 0x20));
    FUN_10001d80(param_1);
    (**(code **)(**(int **)(param_1 + 0x20) + 0x24))(*(int **)(param_1 + 0x20),param_2);
  }
  return;
}

/* 100029f0  FUN_100029f0  (analyzer) */
void __fastcall FUN_100029f0(int param_1)

{
  uint uVar1;
  int local_4;
  
  local_4 = param_1;
  for (uVar1 = DAT_10007e40; uVar1 != 0; uVar1 = *(uint *)(uVar1 + 0x32)) {
    if ((((*(int *)(uVar1 + 0x14) != 0) && (*(int *)(uVar1 + 0xc) != 0)) &&
        (*(int *)(uVar1 + 0x14) != 4)) && (ReadBufferStatus(uVar1,&local_4), local_4 == 0)) {
      *(undefined4 *)(uVar1 + 0x14) = 3;
    }
  }
  return;
}

/* 10002a40  FUN_10002a40  (analyzer) */
undefined4 __cdecl FUN_10002a40(uint param_1,int param_2)

{
  int *piVar1;
  uint *puVar2;
  uint unaff_ESI;
  undefined1 local_4 [4];
  
  puVar2 = LookupVoice(param_1);
  if (((puVar2 != (uint *)0x0) && (puVar2[3] == 0)) &&
     (piVar1 = (int *)puVar2[8], piVar1 != (int *)0x0)) {
    if (param_2 != 0) {
      puVar2[6] = 1;
      if ((puVar2[5] == 2) || (puVar2[5] == 1)) {
        (**(code **)(*piVar1 + 0x48))(piVar1);
        puVar2[5] = 1;
      }
      (**(code **)(*(int *)puVar2[8] + 0x10))((int *)puVar2[8],local_4,&param_1);
      puVar2[10] = unaff_ESI;
      return 0xffffffff;
    }
    puVar2[6] = 0;
  }
  return 0xffffffff;
}

/* 10002ac0  FUN_10002ac0  (analyzer) */
int __cdecl FUN_10002ac0(uint param_1)

{
  int *piVar1;
  uint uVar2;
  uint *puVar3;
  uint unaff_ESI;
  int iVar4;
  undefined1 local_4 [4];
  
  iVar4 = -1;
  puVar3 = LookupVoice(param_1);
  if (((puVar3 != (uint *)0x0) && (puVar3[3] == 0)) &&
     (piVar1 = (int *)puVar3[8], piVar1 != (int *)0x0)) {
    (**(code **)(*piVar1 + 0x10))(piVar1,&param_1,local_4);
    uVar2 = puVar3[10];
    if (unaff_ESI <= uVar2) {
      return (puVar3[9] + unaff_ESI) - uVar2;
    }
    iVar4 = unaff_ESI - uVar2;
  }
  return iVar4;
}

/* 10002b20  FUN_10002b20  (analyzer) */
uint __thiscall FUN_10002b20(void *this,int param_1,int param_2)

{
  uint *puVar1;
  int iVar2;
  uint uVar3;
  
  puVar1 = (uint *)AllocateVoice(this);
  if (puVar1 != (uint *)0x0) {
    iVar2 = FUN_10002bb0((int)puVar1,param_1,param_2);
    if (iVar2 != 0) {
      puVar1[5] = 3;
      *(uint **)((int)puVar1 + 0x2e) = puVar1;
      puVar1[10] = 0;
      DAT_10007248 = DAT_10007248 + 1;
      if (DAT_10007ff0 != 0) {
        KillTimer((HWND)0x0,DAT_10007ff0);
        DAT_10007ff0 = 0;
      }
      uVar3 = *puVar1 + 1 & 0x1fffff;
      *puVar1 = uVar3;
      return **(uint **)((int)puVar1 + 0x36) | puVar1[1] | uVar3;
    }
    FUN_10001ad0((int)puVar1);
  }
  return 0xffffffff;
}

/* 10002bb0  FUN_10002bb0  (analyzer) */
undefined4 __cdecl FUN_10002bb0(int param_1,int param_2,int param_3)

{
  bool bVar1;
  undefined3 extraout_var;
  int iVar2;
  undefined4 unaff_EDI;
  undefined4 uVar3;
  undefined4 local_14;
  int local_10;
  uint local_c;
  undefined4 local_8;
  int local_4;
  
  uVar3 = 0;
  bVar1 = FUN_100016d0();
  if (CONCAT31(extraout_var,bVar1) != 0) {
    local_14 = 0x14;
    local_8 = 0;
    local_4 = param_3;
    local_10 = (-(uint)(**(int **)(DAT_10008660 + 0x7e0) != 0) & 0x8000) + 0xe0;
    local_c = (uint)(*(int *)(param_3 + 8) * param_2) / 1000;
    iVar2 = (**(code **)(*DAT_10007ff8 + 0xc))(DAT_10007ff8,&local_14,param_1 + 0x20,0);
    if (iVar2 == 0) {
      uVar3 = 1;
      *(undefined4 *)(param_1 + 0x24) = unaff_EDI;
    }
  }
  return uVar3;
}

/* 10002c40  FUN_10002c40  (analyzer) */
void __cdecl FUN_10002c40(int param_1)

{
  int iVar1;
  int iVar2;
  uint unaff_ESI;
  undefined1 local_4 [4];
  
  iVar1 = param_1;
  (**(code **)(**(int **)(param_1 + 0x20) + 0x10))(*(int **)(param_1 + 0x20),&param_1,local_4);
  if (*(uint *)(iVar1 + 0x28) < unaff_ESI) {
    iVar2 = *(int *)(iVar1 + 0x24) - unaff_ESI;
  }
  else {
    iVar2 = -unaff_ESI;
  }
  if (100 < *(uint *)(iVar1 + 0x28) + iVar2) {
    iVar2 = (**(code **)(**(int **)(iVar1 + 0x20) + 0x30))(*(int **)(iVar1 + 0x20),0,0,1);
    if (iVar2 == 0) {
      *(undefined4 *)(iVar1 + 0x14) = 2;
    }
  }
  return;
}

/* 10002ca0  FUN_10002ca0  (analyzer) */
undefined4 __cdecl FUN_10002ca0(uint param_1)

{
  uint *puVar1;
  
  puVar1 = LookupVoice(param_1);
  if (((puVar1 != (uint *)0x0) && (puVar1[3] == 0)) && (puVar1[8] != 0)) {
    puVar1[5] = 1;
    FUN_10002c40((int)puVar1);
  }
  return 0;
}

/* 10002ce0  FUN_10002ce0  (analyzer) */
int __cdecl FUN_10002ce0(uint param_1,undefined4 *param_2,int param_3)

{
  int iVar1;
  uint *puVar2;
  int iVar3;
  uint uVar4;
  int unaff_EBX;
  int iVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  uint local_c;
  undefined4 *local_8;
  undefined4 *local_4;
  
  iVar5 = -1;
  puVar2 = LookupVoice(param_1);
  iVar1 = param_3;
  if ((puVar2 == (uint *)0x0) || (puVar2[3] != 0)) {
    iVar5 = -2;
  }
  else if (((int *)puVar2[8] != (int *)0x0) &&
          (iVar3 = FUN_10001e30((int *)puVar2[8],puVar2[10],param_3,&local_4,&param_1,&local_8,
                                &local_c,0), iVar3 == 0)) {
    puVar6 = param_2;
    puVar7 = local_4;
    for (uVar4 = param_1 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
      *puVar7 = *puVar6;
      puVar6 = puVar6 + 1;
      puVar7 = puVar7 + 1;
    }
    for (uVar4 = param_1 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
      *(undefined1 *)puVar7 = *(undefined1 *)puVar6;
      puVar6 = (undefined4 *)((int)puVar6 + 1);
      puVar7 = (undefined4 *)((int)puVar7 + 1);
    }
    if (local_8 != (undefined4 *)0x0) {
      puVar6 = (undefined4 *)(param_1 + (int)param_2);
      puVar7 = local_8;
      for (uVar4 = local_c >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
        *puVar7 = *puVar6;
        puVar6 = puVar6 + 1;
        puVar7 = puVar7 + 1;
      }
      for (uVar4 = local_c & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
        *(undefined1 *)puVar7 = *(undefined1 *)puVar6;
        puVar6 = (undefined4 *)((int)puVar6 + 1);
        puVar7 = (undefined4 *)((int)puVar7 + 1);
      }
    }
    (**(code **)(*(int *)puVar2[8] + 0x4c))((int *)puVar2[8],local_4,param_1,local_8);
    puVar2[10] = (iVar1 + puVar2[10]) % puVar2[9];
    iVar5 = local_c + unaff_EBX;
    if ((puVar2[5] == 1) && (puVar2[6] == 0)) {
      FUN_10002c40((int)puVar2);
      return iVar5;
    }
  }
  return iVar5;
}

/* 10002df0  FUN_10002df0  (analyzer) */
bool __cdecl FUN_10002df0(uint param_1)

{
  int *piVar1;
  uint *puVar2;
  int iVar3;
  bool bVar4;
  
  bVar4 = false;
  puVar2 = LookupVoice(param_1);
  if (((puVar2 != (uint *)0x0) && (puVar2[3] == 0)) &&
     (piVar1 = (int *)puVar2[8], piVar1 != (int *)0x0)) {
    iVar3 = (**(code **)(*piVar1 + 0x48))(piVar1);
    bVar4 = iVar3 == 0;
    if (bVar4) {
      puVar2[5] = 3;
    }
  }
  return bVar4;
}

/* 10002e30  FUN_10002e30  (analyzer) */
void __cdecl FUN_10002e30(uint param_1)

{
  uint *puVar1;
  
  puVar1 = LookupVoice(param_1);
  if (puVar1 == (uint *)0x0) {
    return;
  }
  FUN_10001ad0((int)puVar1);
  DAT_10007248 = DAT_10007248 + -1;
  FUN_10001e90();
  return;
}

/* 10002e60  UpdateVoices  (inferred) */
void __fastcall UpdateVoices(int param_1)

{
  uint uVar1;
  int iVar2;
  uint *puVar3;
  int local_4;
  
  if ((DAT_10007fec == 0) && (DAT_10008000 == 0)) {
    DAT_10008000 = 1;
    local_4 = param_1;
    for (puVar3 = DAT_10007e40; puVar3 != (uint *)0x0; puVar3 = *(uint **)((int)puVar3 + 0x32)) {
      uVar1 = puVar3[5];
      if (((uVar1 == 1) && (puVar3[3] == 0)) && (puVar3[6] == 0)) {
        FUN_10002c40((int)puVar3);
      }
      else if ((uVar1 != 0) && (puVar3[3] != 0)) {
        if (uVar1 == 1) {
          iVar2 = StartQueuedVoice((uint)puVar3);
          if (iVar2 == 0) {
            puVar3[5] = 2;
          }
        }
        else if ((uVar1 == 2) && (ReadBufferStatus((uint)puVar3,&local_4), local_4 == 0)) {
          puVar3[5] = 3;
        }
        if ((puVar3[5] == 3) &&
           (ReleaseVoice(**(uint **)((int)puVar3 + 0x36) | puVar3[1] | *puVar3),
           puVar3 = DAT_10007e40, DAT_10007e40 == (uint *)0x0)) break;
      }
    }
    DAT_10008000 = 0;
  }
  return;
}

/* 10002f40  UpdatePlayAudio  (inferred) */
void UpdatePlayAudio(void)

{
  if (**(char **)(DAT_10008660 + 0x424) == '\x10') {
    UpdateVoices((int)*(char **)(DAT_10008660 + 0x424));
  }
  FUN_10001600();
  return;
}

/* 10002f60  ServiceAudioTimer  (inferred) */
void ServiceAudioTimer(void)

{
  if ((DAT_10007130 != -1) && (DAT_10007130 != **(char **)(DAT_10008660 + 0x424))) {
    FUN_10001a10();
  }
  DAT_10007130 = **(undefined1 **)(DAT_10008660 + 0x424);
  if (**(char **)(DAT_10008660 + 0x424) == '\x10') {
    return;
  }
  UpdateVoices((int)*(undefined1 **)(DAT_10008660 + 0x424));
  return;
}

/* 10002fb0  SetAudioTimerEnabled  (inferred) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl SetAudioTimerEnabled(int param_1)

{
  DAT_10007130 = 0xff;
  if (param_1 == 0) {
    if (DAT_10007244 != (code *)0x0) {
      (**(code **)(*(int *)(*(int *)(DAT_10008660 + 0x2b8) + 0x100 +
                           **(short **)(DAT_10008660 + 0x5b8) * 4) + 0x10))(&DAT_10007238);
      DAT_10007244 = (code *)0x0;
    }
  }
  else if (DAT_10007244 == (code *)0x0) {
    DAT_10007244 = ServiceAudioTimer;
    _DAT_10007238 = 100;
    _DAT_1000723c = 0;
    _DAT_10007240 = 0;
    (**(code **)(*(int *)(*(int *)(DAT_10008660 + 0x2b8) + 0x100 +
                         **(short **)(DAT_10008660 + 0x5b8) * 4) + 0xc))(&DAT_10007238);
    return;
  }
  return;
}

/* 10003050  FUN_10003050  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint FUN_10003050(void)

{
  MMRESULT MVar1;
  MMRESULT MVar2;
  int iVar3;
  uint uVar4;
  CHAR local_100 [256];
  
  if ((DAT_1000853c != 0) || (DAT_1000856c != 0)) {
    return 4;
  }
  MVar1 = waveOutOpen((LPHWAVEOUT)&DAT_10008564,0xffffffff,(LPCWAVEFORMATEX)&DAT_10008500,0x10004c40
                      ,0,0x30000);
  if ((short)MVar1 == 0) {
    MVar2 = waveOutGetDevCapsA(DAT_10008564,(LPWAVEOUTCAPSA)&DAT_100084a8,0x34);
    if (MVar2 == 0) {
      if ((DAT_100084d8 & 1) != 0) {
        _DAT_10008578 = 1;
      }
      if ((DAT_100084d8 & 2) != 0) {
        _DAT_1000858c = 1;
      }
      if ((DAT_100084d8 & 4) != 0) {
        DAT_1000857c = 1;
      }
      if (DAT_1000857c != 0) {
        MVar1 = waveOutGetVolume((HWAVEOUT)0xffffffff,&DAT_100084ec);
        if (MVar1 == 0) {
          uVar4 = DAT_100084ec * 2;
          if (0x7ffe < (ushort)DAT_100084ec) {
            uVar4 = 0xffff;
          }
          iVar3 = (DAT_100084ec >> 0x10) * 2;
          if (0x7ffe < (ushort)(DAT_100084ec >> 0x10)) {
            iVar3 = 0xffff;
          }
          MVar1 = waveOutGetVolume((HWAVEOUT)0xffffffff,&DAT_100084ec);
          if (MVar1 == 0) {
            waveOutSetVolume((HWAVEOUT)0xffffffff,iVar3 << 0x10 | uVar4 & 0xffff);
          }
        }
      }
      _DAT_100084e4 = 8;
      MVar1 = mciSendCommandA(0xffffffff,0x80d,0x400,0x100084e0);
      if ((short)MVar1 != 0) {
        mciGetErrorStringA(MVar1 & 0xffff,local_100,0x100);
        MessageBoxA((HWND)0x0,local_100,&DAT_100085cc,0);
      }
    }
    DAT_1000856c = 1;
    DAT_1000853c = 1;
    SetLastError(0);
  }
  return MVar1 & 0xffff;
}

/* 100031e0  FUN_100031e0  (analyzer) */
undefined4 FUN_100031e0(void)

{
  MMRESULT MVar1;
  
  if (DAT_1000853c != 1) {
    return 4;
  }
  if (DAT_1000856c != 0) {
    DAT_1000856c = 0;
    FUN_10004ce0();
    if (DAT_1000857c != 0) {
      waveOutSetVolume((HWAVEOUT)0xffffffff,DAT_100084ec);
    }
    if (DAT_10008564 != (HWAVEOUT)0x0) {
      MVar1 = waveOutClose(DAT_10008564);
      if (MVar1 == 0x21) {
        MessageBoxA((HWND)0x0,s_Please_wait_for_sounds_to_finish_100071a4,s_Superscape_VRT_100071d4,
                    0x40);
        waveOutClose(DAT_10008564);
      }
    }
    DAT_10008564 = (HWAVEOUT)0x0;
  }
  DAT_1000853c = 0;
  return 0;
}

/* 10003270  FUN_10003270  (analyzer) */
MMRESULT FUN_10003270(void)

{
  int iVar1;
  MMRESULT MVar2;
  int *piVar3;
  
  if ((DAT_1000853c == 0) && (DAT_1000856c == 0)) {
    MVar2 = waveInOpen((LPHWAVEIN)&DAT_10008568,0xffffffff,(LPCWAVEFORMATEX)&DAT_10008500,0x10004c90
                       ,0,0x30000);
    if (MVar2 == 0) {
      piVar3 = &DAT_100084f8;
      do {
        iVar1 = *piVar3;
        piVar3 = piVar3 + 1;
        *(uint *)(iVar1 + 0xc) = *(uint *)(iVar1 + 0xc) & 0xffff0000;
      } while ((int)piVar3 < 0x10008500);
      DAT_10008558 = 0;
      DAT_1000855c = 0;
      DAT_10008560 = 0;
      DAT_1000856c = 1;
      DAT_1000853c = 2;
      return 0;
    }
  }
  else {
    MVar2 = 4;
  }
  return MVar2;
}

/* 10003300  FUN_10003300  (analyzer) */
MMRESULT FUN_10003300(void)

{
  ushort uVar1;
  MMRESULT MVar2;
  int *piVar3;
  
  if ((DAT_1000853c == 2) && (DAT_1000856c != 0)) {
    DAT_1000856c = 0;
    waveInStop(DAT_10008568);
    waveInReset(DAT_10008568);
    piVar3 = &DAT_100084f8;
    do {
      uVar1 = (ushort)((LPWAVEHDR)*piVar3)->dwUser;
      if ((uVar1 != 0) && (uVar1 < 4)) {
        waveInUnprepareHeader(DAT_10008568,(LPWAVEHDR)*piVar3,0x20);
        *(uint *)(*piVar3 + 0xc) = *(uint *)(*piVar3 + 0xc) & 0xffff0000;
      }
      piVar3 = piVar3 + 1;
    } while ((int)piVar3 < 0x10008500);
    MVar2 = waveInClose(DAT_10008568);
    if (MVar2 == 0) {
      DAT_1000853c = 0;
      return 0;
    }
  }
  else {
    MVar2 = 4;
  }
  return MVar2;
}

/* 100033b0  FUN_100033b0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_100033b0(int param_1)

{
  undefined4 *puVar1;
  MMRESULT MVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  
  if (DAT_10007138 == 0) {
    s_Sound_1000717c._0_4_ = s_Windows_Sound_100070a4._0_4_;
    s_Sound_1000717c._4_4_ = s_Windows_Sound_100070a4._4_4_;
    _DAT_10007184 = s_Windows_Sound_100070a4._8_4_;
    _DAT_10007188 = s_Windows_Sound_100070a4._12_2_;
  }
  _DAT_10007178 = 0;
  if (param_1 != 0) {
    puVar1 = &DAT_1000800c;
    do {
      *puVar1 = 0;
      puVar1 = (undefined4 *)((int)puVar1 + 0x4a);
    } while ((int)puVar1 < 0x100084ac);
    if (DAT_10008570 == 0) {
      DAT_10008570 = 1;
      if (DAT_10008564 == 0) {
        _DAT_10008578 = 0;
        DAT_1000857c = 0;
        _DAT_1000858c = 0;
        DAT_10008500._0_2_ = 1;
        _DAT_10008504 = 0x2b11;
        _DAT_10008508 = 0xac44;
        _DAT_1000850c = 4;
        _DAT_1000850e = 0x10;
        DAT_10008500._2_2_ = 2;
        DAT_10008538._0_2_ = 0;
        DAT_10008584 = 1;
        DAT_10008588 = 1;
        MVar2 = waveOutOpen((LPHWAVEOUT)0x0,0xffffffff,(LPCWAVEFORMATEX)&DAT_10008500,0x10004c40,0,1
                           );
        if ((short)MVar2 != 0) {
          DAT_10008588 = 0;
          _DAT_10008508 = 0x5622;
          _DAT_1000850c = 2;
          _DAT_1000850e = 8;
          DAT_10008500._2_2_ = 2;
          MVar2 = waveOutOpen((LPHWAVEOUT)0x0,0xffffffff,(LPCWAVEFORMATEX)&DAT_10008500,0x10004c40,0
                              ,1);
          if ((short)MVar2 != 0) {
            DAT_10008584 = 0;
            _DAT_10008508 = 0x2b11;
            _DAT_1000850c = 1;
            _DAT_1000850e = 8;
            DAT_10008500._2_2_ = 1;
          }
        }
        DAT_100084f4 = GlobalAlloc(0x2002,0x8000);
        if (DAT_100084f4 == (HGLOBAL)0x0) {
          DAT_10008570 = 0;
        }
        else {
          DAT_10008530 = GlobalLock(DAT_100084f4);
          if (DAT_10008530 == (LPVOID)0x0) {
            DAT_10008570 = 0;
            GlobalFree(DAT_100084f4);
          }
          else {
            iVar5 = 0x4000;
            piVar3 = &DAT_10008534;
            do {
              iVar6 = (int)DAT_10008530 + iVar5;
              iVar5 = iVar5 + 0x4000;
              *piVar3 = iVar6;
              piVar3 = piVar3 + 1;
            } while ((int)piVar3 < 0x10008538);
          }
        }
        DAT_10008528 = GlobalAlloc(0x2002,0x40);
        if (DAT_10008528 == (HGLOBAL)0x0) {
          DAT_10008570 = 0;
        }
        else {
          DAT_100084f8 = GlobalLock(DAT_10008528);
          if (DAT_100084f8 == (LPVOID)0x0) {
            DAT_10008570 = 0;
            GlobalFree(DAT_10008528);
          }
          else {
            *(undefined4 *)((int)DAT_100084f8 + 0xc) = 0;
            iVar5 = 1;
            iVar6 = 0x20;
            piVar3 = &DAT_100084fc;
            do {
              iVar4 = (int)DAT_100084f8 + iVar6;
              *piVar3 = iVar4;
              piVar3 = piVar3 + 1;
              iVar7 = iVar5 << 0x10;
              iVar5 = iVar5 + 1;
              iVar6 = iVar6 + 0x20;
              *(int *)(iVar4 + 0xc) = iVar7;
            } while ((int)piVar3 < 0x10008500);
          }
        }
      }
      if (DAT_10008570 == 0) {
        _DAT_10007178 = 0xffff;
      }
    }
    DAT_10008558 = 0;
    DAT_1000855c = 0;
    DAT_10008560 = 0;
    DAT_10008524 = 0;
  }
  return &DAT_10007178;
}

/* 10003640  FUN_10003640  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl FUN_10003640(int param_1)

{
  DAT_10008554 = param_1;
  if ((param_1 == 0) || (DAT_10008570 == 0)) {
    if (DAT_10008524 != (code *)0x0) {
      (**(code **)(*(int *)(*(int *)(DAT_10008660 + 0x2b8) + 0x100 +
                           **(short **)(DAT_10008660 + 0x5b8) * 4) + 0x10))(&DAT_10008518);
      DAT_10008524 = (code *)0x0;
    }
  }
  else if (DAT_10008524 == (code *)0x0) {
    DAT_10008524 = FUN_10003ce0;
    _DAT_10008518 = 100;
    _DAT_1000851c = 0;
    _DAT_10008520 = 0;
    (**(code **)(*(int *)(*(int *)(DAT_10008660 + 0x2b8) + 0x100 +
                         **(short **)(DAT_10008660 + 0x5b8) * 4) + 0xc))(&DAT_10008518);
    return;
  }
  return;
}

/* 100036f0  FUN_100036f0  (analyzer) */
void FUN_100036f0(void)

{
  if (DAT_10008524 != 0) {
    (**(code **)(*(int *)(*(int *)(DAT_10008660 + 0x2b8) + 0x100 +
                         **(short **)(DAT_10008660 + 0x5b8) * 4) + 0x10))(&DAT_10008518);
    DAT_10008524 = 0;
  }
  if (DAT_10008570 != 0) {
    FUN_100031e0();
    FUN_10003300();
    DAT_10008554 = 0;
    if (DAT_10008530 != 0) {
      GlobalUnlock(DAT_100084f4);
    }
    if (DAT_100084f4 != (HGLOBAL)0x0) {
      GlobalFree(DAT_100084f4);
    }
    if (DAT_100084f8 != 0) {
      GlobalUnlock(DAT_10008528);
    }
    if (DAT_10008528 != (HGLOBAL)0x0) {
      GlobalFree(DAT_10008528);
    }
    DAT_10008530 = 0;
    DAT_100084f4 = (HGLOBAL)0x0;
    DAT_100084f8 = 0;
    DAT_10008528 = (HGLOBAL)0x0;
    DAT_10008564 = 0;
    DAT_10008570 = 0;
  }
  return;
}

/* 100037b0  FUN_100037b0  (analyzer) */
void __cdecl FUN_100037b0(short param_1,short param_2,short param_3)

{
  int *piVar1;
  short *psVar2;
  
  psVar2 = &DAT_10008026;
  do {
    if ((((*(int *)(psVar2 + -0xd) != 0) && (psVar2[3] == param_1)) && (*psVar2 == param_2)) &&
       (psVar2[2] == param_3)) {
      if (*(int *)(psVar2 + -7) != 0) {
        piVar1 = &DAT_1000801c;
        do {
          if (*piVar1 == *(int *)(psVar2 + -0xf)) {
            *piVar1 = 0;
          }
          piVar1 = (int *)((int)piVar1 + 0x4a);
        } while ((int)piVar1 < 0x100084bc);
      }
      psVar2[-0xffffffff0000000d] = 0;
      psVar2[-0xffffffff0000000c] = 0;
      psVar2[-0xffffffff0000000f] = 0;
      psVar2[-0xffffffff0000000e] = 0;
      if (*(int *)(psVar2 + -5) != 0) {
        FUN_100037b0(DAT_1000802c,DAT_10008026,DAT_1000802a);
      }
    }
    psVar2 = psVar2 + 0x25;
  } while ((int)psVar2 < 0x100084c6);
  return;
}

/* 10003840  FUN_10003840  (analyzer) */
int __cdecl FUN_10003840(char *param_1)

{
  bool bVar1;
  short sVar2;
  short sVar3;
  int iVar4;
  byte bVar5;
  short sVar6;
  short sVar7;
  uint uVar8;
  char *pcVar9;
  short sVar10;
  int iVar11;
  short sVar12;
  int iVar13;
  short local_1c;
  ushort *local_18;
  short local_10;
  ushort *local_c;
  short local_8;
  
  local_18 = (ushort *)(DAT_10008554 + 0x100);
  sVar12 = 0;
  sVar7 = -1;
  sVar10 = 1;
  sVar3 = -1;
  sVar6 = 1;
  if (DAT_10008570 == 0) {
    return 0;
  }
  if (param_1 == (char *)0x0) {
    FUN_10003ce0();
    return 0;
  }
  bVar1 = false;
  pcVar9 = param_1;
  if (1 < *param_1 + 1) {
    do {
      bVar5 = param_1[sVar10];
      if ((bVar5 & 0x80) == 0) goto switchD_100038dd_caseD_a0;
      sVar12 = (short)(char)(bVar5 & 0xf);
      switch(bVar5 & 0xf0) {
      case 0x80:
        pcVar9 = (char *)0x0;
        local_10 = (short)(char)(param_1[sVar10 + 1] & 0x7f);
        sVar7 = (short)(char)(&DAT_100085a8)[sVar12];
        break;
      case 0x90:
        sVar7 = (short)(char)(&DAT_100085a8)[sVar12];
        local_1c = (short)(char)(&DAT_10008598)[sVar12];
        local_10 = (short)(char)(param_1[sVar10 + 1] & 0x7f);
        pcVar9 = (char *)(uint)(ushort)(short)(char)(param_1[sVar10 + 2] & 0x7f);
        break;
      default:
        goto switchD_100038dd_caseD_a0;
      case 0xb0:
        if (param_1[sVar10 + 1] == '7') {
          (&DAT_10008598)[sVar12] = param_1[sVar10 + 2] & 0x7f;
        }
        else if (param_1[sVar10 + 1] == 'f') {
          sVar3 = (short)(char)(param_1[sVar10 + 2] & 0x7f);
        }
        break;
      case 0xc0:
        iVar4 = (int)sVar10;
        sVar10 = sVar10 + 1;
        (&DAT_100085a8)[sVar12] = param_1[iVar4 + 1] & 0x7f;
        goto switchD_100038dd_caseD_a0;
      }
      sVar10 = sVar10 + 2;
switchD_100038dd_caseD_a0:
      sVar10 = sVar10 + 1;
    } while ((int)sVar10 < *param_1 + 1);
  }
  local_8 = (short)pcVar9;
  if (sVar7 < 0) {
    return 0;
  }
  if (local_8 == 0) {
    FUN_100037b0(sVar7,sVar12,local_10);
    return 0;
  }
  if (0x3f < local_1c) {
    local_1c = local_1c + -0x80;
  }
  if (0x20 < local_1c) {
    local_1c = 0x40 - local_1c;
  }
  if (local_1c < -0x20) {
    local_1c = -0x40 - local_1c;
  }
  sVar10 = local_1c * 2 + 0x40;
  if (0x7f < sVar10) {
    sVar10 = 0x7f;
  }
  if (sVar10 < 0x40) {
    param_1._0_2_ = local_8;
    local_8 = (short)((int)((int)sVar10 * (int)local_8 +
                           ((int)sVar10 * (int)local_8 >> 0x1f & 0x3fU)) >> 6);
  }
  else {
    iVar4 = (0x7f - sVar10) * (int)local_8;
    param_1._0_2_ = (short)((int)(iVar4 + (iVar4 >> 0x1f & 0x3fU)) >> 6);
  }
  local_c = local_18;
  if (DAT_10008554 != 0) {
    do {
      if ((local_18 == (ushort *)0x0) || (*local_18 == 0xffff)) break;
      if (sVar6 == sVar7) {
        bVar1 = true;
      }
      else {
        local_18 = (ushort *)((int)local_c + *(int *)(local_18 + 1));
        sVar6 = sVar6 + 1;
        local_c = local_18;
      }
    } while (!bVar1);
  }
  if (DAT_1000853c == 0) {
    FUN_10003050();
  }
  if (DAT_1000856c == 0) {
    return 0;
  }
  if ((bVar1) && (DAT_10008564 != 0)) {
    sVar6 = 0;
    sVar2 = 0;
    if (DAT_1000800c != 0) {
      do {
        sVar6 = sVar2;
        if (0xf < sVar6) break;
        sVar6 = sVar6 + 1;
        sVar2 = sVar6;
      } while (*(int *)((int)&DAT_1000800c + sVar6 * 0x4a) != 0);
    }
    if (sVar6 == 0x10) {
      return 0;
    }
    DAT_10008574._0_2_ = (short)DAT_10008574 + 0x100;
    iVar4 = (int)sVar6;
    iVar11 = iVar4 * 0x4a;
    *(uint *)((int)&DAT_10008008 + iVar11) = DAT_10008574 + iVar4 & 0x7fff;
    *(int *)(&DAT_10008042 + iVar11) = (int)(short)param_1;
    *(int *)(&DAT_10008046 + iVar11) = (int)local_8;
    *(ushort *)(&DAT_10008024 + iVar11) = (ushort)(byte)local_18[3];
    (&DAT_10008026)[iVar4 * 0x25] = sVar12;
    (&DAT_1000802c)[iVar4 * 0x25] = sVar7;
    (&DAT_1000802a)[iVar4 * 0x25] = local_10;
    *(short *)(&DAT_10008028 + iVar11) = sVar10;
    *(uint *)(&DAT_10008020 + iVar11) = (uint)*local_18;
    *(ushort **)(&DAT_1000802e + iVar11) = local_18;
    *(ushort **)(&DAT_10008036 + iVar11) = local_18 + 6;
    *(ushort **)(&DAT_10008032 + iVar11) = local_18 + 6;
    *(int *)(&DAT_1000803a + iVar11) = *(int *)(local_18 + 1) + -1 + (int)local_18;
    *(undefined4 *)(&DAT_10008010 + iVar11) = 0;
    *(undefined4 *)((int)&DAT_1000801c + iVar11) = 0;
    if (((sVar3 < 0) || (0xf < sVar3)) || (*(int *)((int)&DAT_1000800c + sVar3 * 0x4a) == 0)) {
      *(undefined4 *)((int)&DAT_10008018 + iVar11) = 0;
    }
    else {
      *(undefined4 *)((int)&DAT_10008018 + iVar11) = 1;
      *(undefined4 *)((int)&DAT_1000801c + sVar3 * 0x4a) =
           *(undefined4 *)((int)&DAT_10008008 + iVar11);
    }
    uVar8 = (int)local_10 - (uint)(byte)local_18[3];
    iVar13 = (uVar8 ^ (int)uVar8 >> 0x1f) - ((int)uVar8 >> 0x1f);
    iVar4 = (int)(short)(iVar13 % 0xc);
    bVar5 = (byte)(iVar13 / 0xc);
    if ((int)uVar8 < 0) {
      *(int *)(&DAT_1000803e + iVar11) = *(int *)(&DAT_10007170 + iVar4 * -4) >> (bVar5 + 1 & 0x1f);
    }
    else {
      *(undefined4 *)(&DAT_1000803e + iVar11) = (&DAT_10007140)[iVar4] << (bVar5 & 0x1f);
    }
    *(undefined4 *)((int)&DAT_1000800c + iVar11) = 1;
  }
  return (int)&DAT_10008008 + sVar6 * 0x4a;
}

/* 10003ce0  FUN_10003ce0  (code operand) */
void FUN_10003ce0(void)

{
  int *piVar1;
  int iVar2;
  
  if ((DAT_10008570 != 0) && (DAT_100085b8 == 0)) {
    DAT_100085b8 = 1;
    if (DAT_1000853c == 1) {
      if (DAT_1000856c != 0) {
        FUN_10003db0();
        FUN_100047f0();
      }
      iVar2 = 0;
      piVar1 = &DAT_100084f8;
      do {
        if ((*(short *)(*piVar1 + 0xc) != 0) && (*(short *)(*piVar1 + 0xc) != 3)) break;
        piVar1 = piVar1 + 1;
        iVar2 = iVar2 + 1;
      } while ((int)piVar1 < 0x10008500);
      if (iVar2 < 2) {
        DAT_1000719c = 0x32;
      }
      else {
        DAT_1000719c = DAT_1000719c + -1;
      }
      if (DAT_1000719c == 0) {
        FUN_100031e0();
        DAT_100085b8 = 0;
        return;
      }
    }
    else if ((DAT_1000853c == 2) && (DAT_1000856c != 0)) {
      FUN_10004900();
      FUN_10004aa0();
    }
    DAT_100085b8 = 0;
  }
  return;
}

/* 10003db0  FUN_10003db0  (analyzer) */
void FUN_10003db0(void)

{
  short *psVar1;
  int iVar2;
  int iVar3;
  byte *pbVar4;
  char *pcVar5;
  ushort uVar6;
  short *psVar7;
  uint uVar8;
  undefined4 uVar9;
  int *piVar10;
  int iVar11;
  short *psVar12;
  uint uVar13;
  byte *pbVar14;
  char *pcVar15;
  uint uVar16;
  short *psVar17;
  byte bVar18;
  char cVar19;
  short sVar20;
  uint uVar21;
  byte *pbVar22;
  char *pcVar23;
  uint uVar24;
  uint uVar25;
  int iVar26;
  undefined4 *puVar27;
  short *psVar28;
  int local_74;
  uint local_70;
  uint local_6c;
  short *local_68;
  uint local_60;
  int local_40 [16];
  
  if (DAT_100085bc != 0) {
    return;
  }
  DAT_100085bc = 1;
  sVar20 = (short)((LPWAVEHDR)(&DAT_100084f8)[DAT_1000855c])->dwUser;
  if (sVar20 == 3) {
    waveOutUnprepareHeader(DAT_10008564,(LPWAVEHDR)(&DAT_100084f8)[DAT_1000855c],0x20);
    *(uint *)((&DAT_100084f8)[DAT_1000855c] + 0xc) =
         *(uint *)((&DAT_100084f8)[DAT_1000855c] + 0xc) & 0xffff0000;
  }
  else if (sVar20 != 0) {
    DAT_100085bc = 0;
    return;
  }
  uVar16 = 0x10;
  uVar24 = 0;
  sVar20 = 0;
  uVar8 = 0;
  piVar10 = &DAT_1000800c;
  iVar26 = 0x10;
  do {
    if (*piVar10 != 0) {
      if ((int)uVar8 <= (int)uVar16) {
        uVar16 = uVar8;
      }
      if ((int)uVar24 <= (int)uVar8) {
        uVar24 = uVar8;
      }
      sVar20 = sVar20 + 1;
    }
    uVar8 = uVar8 + 1;
    piVar10 = (int *)((int)piVar10 + 0x4a);
    iVar26 = iVar26 + -1;
  } while (iVar26 != 0);
  if (0 < sVar20) {
    iVar26 = 0x1000;
    puVar27 = (undefined4 *)(&DAT_10008530)[DAT_1000855c];
    if (DAT_10008588 == 0) {
      uVar9 = 0x80808080;
    }
    else {
      uVar9 = 0;
    }
    for (; iVar26 != 0; iVar26 = iVar26 + -1) {
      *puVar27 = uVar9;
      puVar27 = puVar27 + 1;
    }
    piVar10 = local_40;
    for (iVar26 = 0x10; iVar26 != 0; iVar26 = iVar26 + -1) {
      *piVar10 = 0;
      piVar10 = piVar10 + 1;
    }
    uVar8 = (uint)(short)uVar16;
    local_74 = 0;
    iVar26 = 0;
    if ((int)uVar8 <= (int)uVar24) {
      uVar21 = uVar8;
      uVar25 = uVar8;
      local_60 = uVar16;
      do {
        psVar17 = (short *)(&DAT_10008530)[DAT_1000855c];
        iVar26 = *(int *)((int)&DAT_1000800c + uVar21 * 0x4a);
        psVar7 = psVar17;
        local_6c = local_60;
        while (iVar26 != 0) {
          iVar11 = (int)(short)local_6c;
          iVar26 = iVar11 * 0x4a;
          if (*(int *)((int)&DAT_10008018 + iVar26) != 0) break;
          if (local_40[iVar11] != 0) break;
          local_40[iVar11] = 1;
          local_68 = psVar7;
          if (*(int *)(&DAT_10008020 + iVar26) == 1) {
            if (DAT_10008588 != 0) {
              iVar11 = *(int *)(&DAT_10008042 + iVar26);
              psVar1 = *(short **)(&DAT_1000803a + iVar26);
              iVar2 = *(int *)(&DAT_10008046 + iVar26);
              iVar3 = *(int *)(&DAT_1000803e + iVar26);
              psVar12 = *(short **)(&DAT_10008036 + iVar26);
              local_70 = (int)psVar7 - (int)psVar17;
              psVar17 = psVar7;
              psVar28 = *(short **)(&DAT_10008032 + iVar26);
              do {
                uVar25 = 0;
                local_68 = psVar17;
                do {
                  if (0x3fff < local_70) {
                    *(short **)(&DAT_10008036 + (short)local_6c * 0x4a) = psVar12;
                    if (local_74 < (int)local_68 - (&DAT_10008530)[DAT_1000855c]) {
                      local_74 = (int)local_68 - (&DAT_10008530)[DAT_1000855c];
                    }
                    goto LAB_100046e4;
                  }
                  if (psVar1 <= psVar12) {
                    iVar11 = (int)DAT_1000855c;
                    *(undefined4 *)((int)&DAT_1000800c + iVar26) = 0;
                    psVar17 = (short *)(&DAT_10008530)[iVar11];
                    *(int *)(&DAT_1000804a + iVar26) = iVar11;
                    if (local_74 < (int)local_68 - (int)psVar17) {
                      local_74 = (int)local_68 - (int)psVar17;
                    }
                    uVar21 = *(uint *)((int)&DAT_1000801c + iVar26);
                    if (uVar21 == 0) goto LAB_100045da;
                    uVar13 = uVar21 & 0xf;
                    if (*(uint *)((int)&DAT_10008008 + uVar13 * 0x4a) != uVar21) goto LAB_100045da;
                    *(undefined4 *)((int)&DAT_10008018 + uVar13 * 0x4a) = 0;
                    goto LAB_100045d6;
                  }
                  sVar20 = *psVar12;
                  uVar21 = uVar25 >> 0xc & 0xf;
                  if (uVar21 != 0) {
                    sVar20 = (short)((int)((int)psVar12[1] * uVar21 + (0x10 - uVar21) * (int)sVar20)
                                    >> 4);
                  }
                  *local_68 = *local_68 + (short)(iVar11 * sVar20 >> 9);
                  psVar17 = local_68 + 2;
                  local_68[1] = local_68[1] + (short)(iVar2 * sVar20 >> 9);
                  uVar25 = uVar25 + iVar3;
                  local_70 = local_70 + 4;
                  psVar12 = (short *)((uVar25 >> 0xf & 0xfffffffe) + (int)psVar28);
                  local_68 = psVar17;
                } while ((psVar12 < psVar1) || (*(int *)(&DAT_10008010 + iVar26) == 0));
                psVar12 = (short *)(*(int *)(&DAT_1000802e + iVar26) + 0xc);
                psVar28 = psVar12;
              } while( true );
            }
            iVar11 = *(int *)(&DAT_10008042 + iVar26);
            pbVar4 = *(byte **)(&DAT_1000803a + iVar26);
            iVar2 = *(int *)(&DAT_10008046 + iVar26);
            iVar3 = *(int *)(&DAT_1000803e + iVar26);
            local_70 = (int)psVar7 - (int)psVar17;
            uVar25 = 0;
            pbVar14 = *(byte **)(&DAT_10008036 + iVar26);
            pbVar22 = *(byte **)(&DAT_10008032 + iVar26);
            if (DAT_10008584 == 0) {
              while( true ) {
                if (0x3fff < local_70) goto LAB_1000465e;
                if (pbVar4 <= pbVar14) break;
                bVar18 = pbVar14[1];
                uVar21 = uVar25 >> 0xd & 0xf;
                if (uVar21 != 0) {
                  bVar18 = (byte)((int)((int)(char)pbVar14[3] * uVar21 +
                                       (0x10 - uVar21) * (int)(char)bVar18) >> 4);
                }
                *(char *)local_68 = (char)*local_68 + (char)(iVar11 * (char)bVar18 >> 9);
                uVar25 = uVar25 + iVar3;
                local_68 = (short *)((int)local_68 + 1);
                local_70 = local_70 + 1;
                pbVar14 = pbVar22 + (uVar25 >> 0xf & 0xfffffffe);
                if ((pbVar4 <= pbVar14) && (*(int *)(&DAT_10008010 + iVar26) != 0)) {
                  pbVar14 = (byte *)(*(int *)(&DAT_1000802e + iVar26) + 0xc);
                  uVar25 = 0;
                  pbVar22 = pbVar14;
                }
              }
            }
            else {
LAB_100040dc:
              if (0x3fff < local_70) {
                iVar26 = (int)DAT_1000855c;
                *(byte **)(&DAT_10008036 + (short)local_6c * 0x4a) = pbVar14;
                if (local_74 < (int)local_68 - (&DAT_10008530)[iVar26]) {
                  local_74 = (int)local_68 - (&DAT_10008530)[iVar26];
                }
LAB_1000465e:
                *(byte **)(&DAT_10008036 + (short)local_6c * 0x4a) = pbVar14;
                iVar26 = (int)local_68 - (&DAT_10008530)[DAT_1000855c];
                if (local_74 < iVar26) goto LAB_100046e0;
                break;
              }
              if (pbVar14 < pbVar4) goto code_r0x100040f2;
            }
LAB_1000432d:
            iVar11 = (int)DAT_1000855c;
            *(undefined4 *)((int)&DAT_1000800c + iVar26) = 0;
            psVar17 = (short *)(&DAT_10008530)[iVar11];
            *(int *)(&DAT_1000804a + iVar26) = iVar11;
            if (local_74 < (int)local_68 - (int)psVar17) {
              local_74 = (int)local_68 - (int)psVar17;
            }
            uVar21 = *(uint *)((int)&DAT_1000801c + iVar26);
            if (uVar21 != 0) {
              uVar13 = uVar21 & 0xf;
              if (*(uint *)((int)&DAT_10008008 + uVar13 * 0x4a) == uVar21) {
                *(undefined4 *)((int)&DAT_10008018 + uVar13 * 0x4a) = 0;
LAB_100045d6:
                local_6c = uVar13;
                psVar7 = local_68;
              }
            }
          }
          else {
            if (*(int *)(&DAT_10008020 + iVar26) != 0) break;
            if (DAT_10008588 != 0) {
              iVar11 = *(int *)(&DAT_10008042 + iVar26);
              pbVar4 = *(byte **)(&DAT_1000803a + iVar26);
              iVar2 = *(int *)(&DAT_10008046 + iVar26);
              iVar3 = *(int *)(&DAT_1000803e + iVar26);
              local_70 = (int)psVar7 - (int)psVar17;
              pbVar14 = *(byte **)(&DAT_10008036 + iVar26);
              pbVar22 = *(byte **)(&DAT_10008032 + iVar26);
              do {
                uVar25 = 0;
                do {
                  if (0x3fff < local_70) goto LAB_1000465e;
                  if (pbVar4 <= pbVar14) goto LAB_1000432d;
                  sVar20 = (ushort)*pbVar14 << 8;
                  uVar21 = uVar25 >> 0xd & 0xf;
                  if (uVar21 != 0) {
                    sVar20 = (short)((int)((int)(short)((ushort)pbVar14[1] << 8) * uVar21 +
                                          (0x10 - uVar21) * (int)sVar20) >> 4);
                  }
                  *local_68 = *local_68 + (short)(iVar11 * sVar20 >> 9);
                  uVar25 = uVar25 + iVar3;
                  local_70 = local_70 + 4;
                  local_68[1] = local_68[1] + (short)(iVar2 * sVar20 >> 9);
                  pbVar14 = pbVar22 + (uVar25 >> 0x10);
                  local_68 = local_68 + 2;
                } while ((pbVar14 < pbVar4) || (*(int *)(&DAT_10008010 + iVar26) == 0));
                pbVar14 = (byte *)(*(int *)(&DAT_1000802e + iVar26) + 0xc);
                pbVar22 = pbVar14;
              } while( true );
            }
            iVar11 = *(int *)(&DAT_10008042 + iVar26);
            iVar2 = *(int *)(&DAT_10008046 + iVar26);
            iVar3 = *(int *)(&DAT_1000803e + iVar26);
            pcVar5 = *(char **)(&DAT_1000803a + iVar26);
            local_70 = (int)psVar7 - (int)psVar17;
            pcVar15 = *(char **)(&DAT_10008036 + iVar26);
            pcVar23 = *(char **)(&DAT_10008032 + iVar26);
            if (DAT_10008584 == 0) {
              while( true ) {
                if (0x3fff < local_70) goto LAB_100046b8;
                if (pcVar5 <= pcVar15) break;
                cVar19 = *pcVar15;
                uVar21 = uVar25 >> 0xd & 0xf;
                if (uVar21 != 0) {
                  cVar19 = (char)((int)((int)pcVar15[1] * uVar21 + (0x10 - uVar21) * (int)cVar19) >>
                                 4);
                }
                *(char *)local_68 = (char)*local_68 + (char)(iVar11 * cVar19 >> 9);
                local_68 = (short *)((int)local_68 + 1);
                local_70 = local_70 + 1;
                uVar25 = uVar25 + iVar3;
                pcVar15 = pcVar23 + (uVar25 >> 0x10);
                if ((pcVar5 <= pcVar15) && (*(int *)(&DAT_10008010 + iVar26) != 0)) {
                  pcVar15 = (char *)(*(int *)(&DAT_1000802e + iVar26) + 0xc);
                  uVar25 = 0;
                  pcVar23 = pcVar15;
                }
              }
              iVar11 = (int)DAT_1000855c;
              psVar17 = (short *)(&DAT_10008530)[iVar11];
              *(undefined4 *)((int)&DAT_1000800c + iVar26) = 0;
              *(int *)(&DAT_1000804a + iVar26) = iVar11;
              if (local_74 < (int)local_68 - (int)psVar17) {
                local_74 = (int)local_68 - (int)psVar17;
              }
              uVar21 = *(uint *)((int)&DAT_1000801c + iVar26);
              if (uVar21 != 0) {
                uVar13 = uVar21 & 0xf;
                if (*(uint *)((int)&DAT_10008008 + uVar13 * 0x4a) == uVar21) goto LAB_100045c5;
              }
            }
            else {
LAB_100043e9:
              if (0x3fff < local_70) {
                iVar26 = (int)DAT_1000855c;
                *(char **)(&DAT_10008036 + (short)local_6c * 0x4a) = pcVar15;
                if (local_74 < (int)local_68 - (&DAT_10008530)[iVar26]) {
                  local_74 = (int)local_68 - (&DAT_10008530)[iVar26];
                }
LAB_100046b8:
                *(char **)(&DAT_10008036 + (short)local_6c * 0x4a) = pcVar15;
                iVar26 = (int)local_68 - (&DAT_10008530)[DAT_1000855c];
                if (local_74 < iVar26) {
LAB_100046e0:
                  local_74 = iVar26;
                }
                break;
              }
              if (pcVar15 < pcVar5) goto code_r0x100043ff;
              iVar11 = (int)DAT_1000855c;
              psVar17 = (short *)(&DAT_10008530)[iVar11];
              *(undefined4 *)((int)&DAT_1000800c + iVar26) = 0;
              *(int *)(&DAT_1000804a + iVar26) = iVar11;
              if (local_74 < (int)local_68 - (int)psVar17) {
                local_74 = (int)local_68 - (int)psVar17;
              }
              uVar21 = *(uint *)((int)&DAT_1000801c + iVar26);
              if (uVar21 != 0) {
                uVar13 = uVar21 & 0xf;
                if (*(uint *)((int)&DAT_10008008 + uVar13 * 0x4a) == uVar21) {
LAB_100045c5:
                  *(undefined4 *)((int)&DAT_10008018 + uVar13 * 0x4a) = 0;
                  goto LAB_100045d6;
                }
              }
            }
          }
LAB_100045da:
          local_68 = psVar7;
          psVar7 = local_68;
          iVar26 = *(int *)((int)&DAT_1000800c + (short)local_6c * 0x4a);
        }
LAB_100046e4:
        local_60 = local_60 + 1;
        uVar21 = (uint)(short)local_60;
      } while ((int)uVar21 <= (int)uVar24);
      while (iVar26 = local_74, (int)uVar8 <= (int)uVar24) {
        iVar26 = uVar8 * 0x4a;
        if (*(int *)((int)&DAT_1000800c + iVar26) == 0) {
          uVar9 = *(undefined4 *)(&DAT_1000803a + iVar26);
        }
        else {
          uVar9 = *(undefined4 *)(&DAT_10008036 + iVar26);
        }
        uVar16 = uVar16 + 1;
        *(undefined4 *)(&DAT_10008032 + iVar26) = uVar9;
        uVar8 = (uint)(short)uVar16;
      }
    }
    *(undefined4 *)(&DAT_100084f8)[DAT_1000855c] = (&DAT_10008530)[DAT_1000855c];
    if (iVar26 < 0x1000) {
      iVar26 = 0x1000;
    }
    *(uint *)((&DAT_100084f8)[DAT_1000855c] + 4) = iVar26 + 3U & 0xfffffffc;
    *(undefined4 *)((&DAT_100084f8)[DAT_1000855c] + 0x14) = 0;
    *(undefined4 *)((&DAT_100084f8)[DAT_1000855c] + 0x10) = 0;
    *(uint *)((&DAT_100084f8)[DAT_1000855c] + 0xc) =
         *(uint *)((&DAT_100084f8)[DAT_1000855c] + 0xc) & 0xffff0000 | 1;
    uVar6 = (ushort)(DAT_1000855c + 1 >> 0x1f);
    DAT_1000855c = (((ushort)(DAT_1000855c + 1) ^ uVar6) - uVar6 & 1 ^ uVar6) - uVar6;
  }
  DAT_100085bc = 0;
  return;
code_r0x100040f2:
  bVar18 = pbVar14[1];
  uVar21 = uVar25 >> 0xd & 0xf;
  if (uVar21 != 0) {
    bVar18 = (byte)((int)((int)(char)pbVar14[3] * uVar21 + (0x10 - uVar21) * (int)(char)bVar18) >> 4
                   );
  }
  *(char *)local_68 = (char)*local_68 + (char)(iVar11 * (char)bVar18 >> 9);
  local_70 = local_70 + 2;
  *(char *)((int)local_68 + 1) = *(char *)((int)local_68 + 1) + (char)(iVar2 * (char)bVar18 >> 9);
  uVar25 = uVar25 + iVar3;
  local_68 = local_68 + 1;
  pbVar14 = pbVar22 + (uVar25 >> 0xf & 0xfffffffe);
  if ((pbVar4 <= pbVar14) && (*(int *)(&DAT_10008010 + iVar26) != 0)) {
    pbVar14 = (byte *)(*(int *)(&DAT_1000802e + iVar26) + 0xc);
    uVar25 = 0;
    pbVar22 = pbVar14;
  }
  goto LAB_100040dc;
code_r0x100043ff:
  cVar19 = *pcVar15;
  uVar21 = uVar25 >> 0xd & 0xf;
  if (uVar21 != 0) {
    cVar19 = (char)((int)((int)pcVar15[1] * uVar21 + (0x10 - uVar21) * (int)cVar19) >> 4);
  }
  *(char *)local_68 = (char)*local_68 + (char)(iVar11 * cVar19 >> 9);
  local_70 = local_70 + 2;
  *(char *)((int)local_68 + 1) = *(char *)((int)local_68 + 1) + (char)(iVar2 * cVar19 >> 9);
  uVar25 = uVar25 + iVar3;
  local_68 = local_68 + 1;
  pcVar15 = pcVar23 + (uVar25 >> 0x10 & 0xfffffffe);
  if ((pcVar5 <= pcVar15) && (*(int *)(&DAT_10008010 + iVar26) != 0)) {
    pcVar15 = (char *)(*(int *)(&DAT_1000802e + iVar26) + 0xc);
    uVar25 = 0;
    pcVar23 = pcVar15;
  }
  goto LAB_100043e9;
}

/* 100047f0  FUN_100047f0  (analyzer) */
void FUN_100047f0(void)

{
  short sVar1;
  ushort uVar2;
  uint *puVar3;
  MMRESULT MVar4;
  
  if (DAT_100085c0 == 0) {
    DAT_100085c0 = 1;
    puVar3 = (uint *)((&DAT_100084f8)[DAT_10008558] + 0xc);
    sVar1 = *(short *)puVar3;
    while (sVar1 == 1) {
      *puVar3 = *puVar3 & 0xffff0000 | 2;
      MVar4 = waveOutPrepareHeader(DAT_10008564,(LPWAVEHDR)(&DAT_100084f8)[DAT_10008558],0x20);
      if ((short)MVar4 == 0) {
        MVar4 = waveOutWrite(DAT_10008564,(LPWAVEHDR)(&DAT_100084f8)[DAT_10008558],0x20);
        if ((short)MVar4 == 0) {
          uVar2 = (ushort)(DAT_10008558 + 1 >> 0x1f);
          DAT_10008558 = (((ushort)(DAT_10008558 + 1) ^ uVar2) - uVar2 & 1 ^ uVar2) - uVar2;
        }
        else {
          waveOutUnprepareHeader(DAT_10008564,(LPWAVEHDR)(&DAT_100084f8)[DAT_10008558],0x20);
          *(uint *)((&DAT_100084f8)[DAT_10008558] + 0xc) =
               *(uint *)((&DAT_100084f8)[DAT_10008558] + 0xc) & 0xffff0000 | 3;
        }
      }
      puVar3 = (uint *)((&DAT_100084f8)[DAT_10008558] + 0xc);
      sVar1 = *(short *)puVar3;
    }
    DAT_100085c0 = 0;
  }
  return;
}

/* 10004900  FUN_10004900  (analyzer) */
void FUN_10004900(void)

{
  char cVar1;
  short sVar2;
  undefined4 *puVar3;
  ushort uVar4;
  undefined2 *puVar5;
  short *psVar6;
  undefined1 *puVar7;
  char *pcVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  char *pcVar12;
  
  if (DAT_100085c4 == 0) {
    puVar3 = (undefined4 *)(&DAT_100084f8)[DAT_1000855c];
    sVar2 = *(short *)(puVar3 + 3);
    while (sVar2 == 3) {
      iVar9 = puVar3[2];
      if (DAT_1000854c - DAT_10008544 < (int)puVar3[2]) {
        iVar9 = DAT_1000854c - DAT_10008544;
      }
      iVar11 = 1;
      if (DAT_10008540 == 0) {
        if (DAT_10008584 != 0) {
          iVar11 = 2;
        }
        pcVar12 = (char *)*puVar3;
        if (DAT_10008588 == 0) {
          pcVar8 = (char *)(DAT_10008544 / iVar11 + DAT_10008550);
          iVar10 = 0;
          if (0 < iVar9) {
            do {
              cVar1 = *pcVar12;
              iVar10 = iVar10 + iVar11;
              pcVar12 = pcVar12 + iVar11;
              *pcVar8 = cVar1 + -0x80;
              pcVar8 = pcVar8 + 1;
            } while (iVar10 < iVar9);
          }
        }
        else {
          iVar11 = iVar11 * 2;
          puVar7 = (undefined1 *)(DAT_10008544 / iVar11 + DAT_10008550);
          iVar10 = 0;
          if (0 < iVar9) {
            do {
              iVar10 = iVar10 + iVar11;
              *puVar7 = (char)((ushort)*(undefined2 *)pcVar12 >> 8);
              puVar7 = puVar7 + 1;
              pcVar12 = pcVar12 + iVar11;
            } while (iVar10 < iVar9);
          }
        }
      }
      else {
        if (DAT_10008584 != 0) {
          iVar11 = 2;
        }
        pcVar12 = (char *)*puVar3;
        if (DAT_10008588 == 0) {
          psVar6 = (short *)((DAT_10008544 * 2) / iVar11 + DAT_10008550);
          iVar10 = 0;
          if (0 < iVar9) {
            do {
              iVar10 = iVar10 + iVar11;
              *psVar6 = (*pcVar12 + -0x80) * 0x100;
              psVar6 = psVar6 + 1;
              pcVar12 = pcVar12 + iVar11;
            } while (iVar10 < iVar9);
          }
        }
        else {
          puVar5 = (undefined2 *)(DAT_10008544 / iVar11 + DAT_10008550);
          iVar10 = 0;
          if (0 < iVar9) {
            do {
              iVar10 = iVar10 + iVar11 * 2;
              *puVar5 = *(undefined2 *)pcVar12;
              puVar5 = puVar5 + 1;
              pcVar12 = pcVar12 + iVar11 * 2;
            } while (iVar10 < iVar9);
          }
        }
      }
      DAT_10008544 = DAT_10008544 + iVar9;
      *(uint *)((&DAT_100084f8)[DAT_1000855c] + 0xc) =
           *(uint *)((&DAT_100084f8)[DAT_1000855c] + 0xc) & 0xffff0000;
      uVar4 = (ushort)(DAT_1000855c + 1 >> 0x1f);
      DAT_1000855c = (((ushort)(DAT_1000855c + 1) ^ uVar4) - uVar4 & 1 ^ uVar4) - uVar4;
      puVar3 = (undefined4 *)(&DAT_100084f8)[DAT_1000855c];
      sVar2 = *(short *)(puVar3 + 3);
    }
    DAT_100085c4 = 0;
  }
  return;
}

/* 10004aa0  FUN_10004aa0  (analyzer) */
void FUN_10004aa0(void)

{
  short sVar1;
  MMRESULT MVar2;
  uint uVar3;
  uint uVar4;
  
  if (DAT_100085c8 == 0) {
    DAT_100085c8 = 1;
    if (DAT_1000854c <= DAT_10008544) {
      FUN_10003300();
    }
    if (DAT_10008548 < DAT_1000854c) {
      uVar4 = (uint)DAT_10008558;
      do {
        sVar1 = *(short *)((undefined4 *)(&DAT_100084f8)[(short)uVar4] + 3);
        if ((sVar1 == 2) || (sVar1 == 3)) break;
        *(undefined4 *)(&DAT_100084f8)[(short)uVar4] = (&DAT_10008530)[(short)uVar4];
        *(undefined4 *)((&DAT_100084f8)[(short)DAT_10008558] + 4) = 0x4000;
        *(undefined4 *)((&DAT_100084f8)[(short)DAT_10008558] + 0x10) = 0;
        MVar2 = waveInPrepareHeader(DAT_10008568,(LPWAVEHDR)(&DAT_100084f8)[(short)DAT_10008558],
                                    0x20);
        if ((short)MVar2 == 0) {
          MVar2 = waveInAddBuffer(DAT_10008568,(LPWAVEHDR)(&DAT_100084f8)[(short)DAT_10008558],0x20)
          ;
          if ((short)MVar2 != 0) {
            waveInUnprepareHeader(DAT_10008568,(LPWAVEHDR)(&DAT_100084f8)[(short)DAT_10008558],0x20)
            ;
            *(uint *)((&DAT_100084f8)[(short)DAT_10008558] + 0xc) =
                 *(uint *)((&DAT_100084f8)[(short)DAT_10008558] + 0xc) & 0xffff0000;
            break;
          }
          *(uint *)((&DAT_100084f8)[(short)DAT_10008558] + 0xc) =
               *(uint *)((&DAT_100084f8)[(short)DAT_10008558] + 0xc) & 0xffff0000 | 2;
          DAT_10008548 = DAT_10008548 + *(int *)((&DAT_100084f8)[(short)DAT_10008558] + 4);
          uVar3 = (int)(short)DAT_10008558 + 1;
          uVar4 = (int)uVar3 >> 0x1f;
          uVar4 = ((uVar3 ^ uVar4) - uVar4 & 1 ^ uVar4) - uVar4;
          DAT_10008558 = (ushort)uVar4;
        }
        else {
          uVar4 = (uint)DAT_10008558;
        }
        if (DAT_1000854c <= DAT_10008548) {
          DAT_100085c8 = 0;
          return;
        }
      } while( true );
    }
    DAT_100085c8 = 0;
  }
  return;
}

/* 10004c40  FUN_10004c40  (code operand) */
void FUN_10004c40(undefined4 param_1,int param_2)

{
  ushort uVar1;
  
  if ((param_2 == 0x3bd) && (DAT_10008564 != 0)) {
    *(uint *)((&DAT_100084f8)[DAT_10008560] + 0xc) =
         *(uint *)((&DAT_100084f8)[DAT_10008560] + 0xc) & 0xffff0000 | 3;
    uVar1 = (ushort)(DAT_10008560 + 1 >> 0x1f);
    DAT_10008560 = (((ushort)(DAT_10008560 + 1) ^ uVar1) - uVar1 & 1 ^ uVar1) - uVar1;
  }
  return;
}

/* 10004c90  FUN_10004c90  (code operand) */
void FUN_10004c90(undefined4 param_1,int param_2)

{
  ushort uVar1;
  
  if ((param_2 == 0x3c0) && (DAT_10008568 != 0)) {
    *(uint *)((&DAT_100084f8)[DAT_10008560] + 0xc) =
         *(uint *)((&DAT_100084f8)[DAT_10008560] + 0xc) & 0xffff0000 | 3;
    uVar1 = (ushort)(DAT_10008560 + 1 >> 0x1f);
    DAT_10008560 = (((ushort)(DAT_10008560 + 1) ^ uVar1) - uVar1 & 1 ^ uVar1) - uVar1;
  }
  return;
}

/* 10004ce0  FUN_10004ce0  (analyzer) */
void FUN_10004ce0(void)

{
  ushort uVar1;
  bool bVar2;
  bool bVar3;
  int *piVar4;
  
  bVar2 = false;
  bVar3 = false;
  if (DAT_10008570 != 0) {
    if (DAT_1000853c == 1) {
      piVar4 = &DAT_1000800c;
      do {
        if (*piVar4 != 0) {
          bVar2 = true;
          if (piVar4[2] == 0) {
            *piVar4 = 0;
          }
          else {
            bVar3 = true;
          }
        }
        piVar4 = (int *)((int)piVar4 + 0x4a);
      } while ((int)piVar4 < 0x100084ac);
      if (((DAT_10008564 != (HWAVEOUT)0x0) && (bVar2)) && (!bVar3)) {
        waveOutReset(DAT_10008564);
        piVar4 = &DAT_100084f8;
        do {
          uVar1 = (ushort)((LPWAVEHDR)*piVar4)->dwUser;
          if ((uVar1 != 0) && (uVar1 < 4)) {
            waveOutUnprepareHeader(DAT_10008564,(LPWAVEHDR)*piVar4,0x20);
            *(uint *)(*piVar4 + 0xc) = *(uint *)(*piVar4 + 0xc) & 0xffff0000;
          }
          piVar4 = piVar4 + 1;
        } while ((int)piVar4 < 0x10008500);
        return;
      }
    }
    else if (DAT_1000853c == 2) {
      DAT_1000854c = DAT_10008544;
      FUN_10003300();
    }
  }
  return;
}

/* 10004db0  FUN_10004db0  (analyzer) */
undefined * __cdecl FUN_10004db0(short *param_1)

{
  MMRESULT MVar1;
  int *piVar2;
  
  if ((((DAT_10008570 != 0) && (param_1 != (short *)0x0)) && (*(int *)(param_1 + 3) != 0)) &&
     (*(int *)(param_1 + 1) != 0)) {
    piVar2 = &DAT_100084f8;
    do {
      if ((*(short *)(*piVar2 + 0xc) != 0) && (*(short *)(*piVar2 + 0xc) != 3)) {
        return (undefined *)0x0;
      }
      piVar2 = piVar2 + 1;
    } while ((int)piVar2 < 0x10008500);
    FUN_100031e0();
    MVar1 = FUN_10003270();
    if (MVar1 == 0) {
      DAT_10008540 = (uint)(*param_1 == 1);
      DAT_10008550 = *(undefined4 *)(param_1 + 3);
      DAT_1000854c = *(int *)(param_1 + 1);
      if (DAT_10008588 != 0) {
        DAT_1000854c = DAT_1000854c * 2;
      }
      if (DAT_10008584 != 0) {
        DAT_1000854c = DAT_1000854c * 2;
      }
      DAT_10008544 = MVar1;
      DAT_10008548 = MVar1;
      FUN_10003ce0();
      waveInStart(DAT_10008568);
      return &DAT_100071a0;
    }
  }
  return (undefined *)0x0;
}

/* 10004e80  FUN_10004e80  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * __cdecl FUN_10004e80(uint *param_1)

{
  int iVar1;
  byte bVar2;
  int iVar3;
  ushort uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  
  _DAT_10008510 = 0;
  if ((DAT_10008570 != 0) && (param_1 != (uint *)0x0)) {
    if (DAT_1000853c == 2) {
      if (*param_1 == 0x7fff) {
        _DAT_10008510 = DAT_1000854c - DAT_10008544;
        if (DAT_10008584 != 0) {
          _DAT_10008510 = _DAT_10008510 / 2;
        }
        if (DAT_10008588 != 0) {
          _DAT_10008510 = _DAT_10008510 / 2;
        }
      }
      return &DAT_10008510;
    }
    uVar6 = *param_1 & 0xff;
    if (((uVar6 < 0x10) && (iVar7 = uVar6 * 0x4a, *(uint *)((int)&DAT_10008008 + iVar7) == *param_1)
        ) && (DAT_100084f8 != 0)) {
      if (((ushort)param_1[1] & 0x8000) == 0) {
        uVar4 = (ushort)param_1[1] & 0xff;
        if (uVar4 == 2) {
          if (*(int *)((int)&DAT_1000800c + iVar7) == 0) goto LAB_100051d5;
          iVar3 = *(int *)((int)param_1 + 6);
          if (0x3f < iVar3) {
            iVar3 = iVar3 + -0x80;
          }
          if (0x20 < iVar3) {
            iVar3 = 0x40 - iVar3;
          }
          if (iVar3 < -0x20) {
            iVar3 = -0x40 - iVar3;
          }
          iVar3 = iVar3 * 2 + 0x40;
          if (0x7f < iVar3) {
            iVar3 = 0x7f;
          }
          *(short *)(&DAT_10008028 + iVar7) = (short)iVar3;
          iVar1 = *(int *)(&DAT_10008042 + iVar7);
          if (*(int *)(&DAT_10008042 + iVar7) < *(int *)(&DAT_10008046 + iVar7)) {
            iVar1 = *(int *)(&DAT_10008046 + iVar7);
          }
          if (DAT_10008584 == 0) {
            iVar3 = 0x40;
          }
          if (iVar3 < 0x40) {
            *(int *)(&DAT_10008042 + iVar7) = iVar1;
            *(int *)(&DAT_10008046 + iVar7) =
                 (int)(iVar1 * iVar3 + (iVar1 * iVar3 >> 0x1f & 0x3fU)) >> 6;
          }
          else {
            *(int *)(&DAT_10008046 + iVar7) = iVar1;
            iVar1 = (0x7f - iVar3) * iVar1;
            *(int *)(&DAT_10008042 + iVar7) = (int)(iVar1 + (iVar1 >> 0x1f & 0x3fU)) >> 6;
          }
        }
        else if (uVar4 == 3) {
          if (*(int *)((int)&DAT_1000800c + iVar7) == 0) goto LAB_100051d5;
          iVar3 = *(int *)((int)param_1 + 6);
          iVar1 = (int)*(short *)(&DAT_10008028 + iVar7);
          if (DAT_10008584 == 0) {
            iVar1 = 0x40;
          }
          if (iVar1 < 0x40) {
            *(int *)(&DAT_10008042 + iVar7) = iVar3;
            *(int *)(&DAT_10008046 + iVar7) =
                 (int)(iVar1 * iVar3 + (iVar1 * iVar3 >> 0x1f & 0x3fU)) >> 6;
          }
          else {
            *(int *)(&DAT_10008046 + iVar7) = iVar3;
            iVar3 = (0x7f - iVar1) * iVar3;
            *(int *)(&DAT_10008042 + iVar7) = (int)(iVar3 + (iVar3 >> 0x1f & 0x3fU)) >> 6;
          }
        }
        else if (uVar4 == 1) {
          if (*(int *)((int)&DAT_1000800c + iVar7) == 0) goto LAB_100051d5;
          uVar6 = *(uint *)((int)param_1 + 6) >> 8 & 0xff;
          uVar5 = (*(uint *)((int)param_1 + 6) & 0xff) - (int)*(short *)(&DAT_10008024 + iVar7);
          iVar1 = (uVar5 ^ (int)uVar5 >> 0x1f) - ((int)uVar5 >> 0x1f);
          iVar3 = iVar1 % 0xc;
          bVar2 = (byte)(iVar1 / 0xc);
          if ((int)uVar5 < 0) {
            *(uint *)(&DAT_1000803e + iVar7) =
                 (*(int *)(&DAT_10007170 + iVar3 * -4) * (100 - uVar6) +
                 *(int *)(&DAT_10007174 + iVar3 * -4) * uVar6) / 100 >> (bVar2 + 1 & 0x1f);
          }
          else {
            *(uint *)(&DAT_1000803e + iVar7) =
                 ((&DAT_10007140)[iVar3] * (100 - uVar6) +
                 *(int *)(&DAT_10007144 + iVar3 * 4) * uVar6) / 100 << (bVar2 & 0x1f);
          }
        }
        else {
          if ((uVar4 != 4) || (*(int *)((int)&DAT_1000800c + iVar7) == 0)) goto LAB_100051d5;
          *(uint *)(&DAT_10008010 + iVar7) = (uint)(*(int *)((int)param_1 + 6) != 0);
        }
        _DAT_10008510 = 1;
      }
      else {
        if (*(int *)((int)&DAT_1000800c + iVar7) == 0) {
          uVar4 = *(ushort *)((&DAT_100084f8)[*(int *)(&DAT_1000804a + iVar7)] + 0xc);
          if ((uVar4 == 0) || ((1 < uVar4 && (uVar4 < 4)))) {
            _DAT_10008510 = 0;
          }
          else {
            _DAT_10008510 = *(int *)((&DAT_100084f8)[*(int *)(&DAT_1000804a + iVar7)] + 4);
          }
        }
        else {
          _DAT_10008510 = *(int *)(&DAT_1000803a + iVar7) - *(int *)(&DAT_10008036 + iVar7);
        }
        if (*(int *)(&DAT_10008020 + iVar7) == 1) {
          _DAT_10008510 = _DAT_10008510 / 2;
          return (undefined *)(-(uint)(_DAT_10008510 != 0) & 0x10008510);
        }
      }
LAB_100051d5:
      return (undefined *)(-(uint)(_DAT_10008510 != 0) & 0x10008510);
    }
  }
  return (undefined *)0x0;
}

/* 100051f0  FUN_100051f0  (analyzer) */
undefined4 __cdecl FUN_100051f0(int *param_1)

{
  undefined4 *puVar1;
  int iVar2;
  void *pvVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  short sVar7;
  uint uVar8;
  undefined4 *puVar9;
  
  iVar2 = param_1[1];
  sVar7 = 1;
  uVar8 = ((uint)(*param_1 * *(int *)(iVar2 + 4)) / 1000) * (uint)(*(ushort *)(iVar2 + 0xe) >> 3);
  do {
    if (*(int *)((int)&DAT_1000800c + sVar7 * 0x4a) == 0) {
      pvVar3 = malloc(uVar8 + 0xd);
      puVar1 = (undefined4 *)((int)pvVar3 + 0xc);
      puVar9 = puVar1;
      for (uVar5 = uVar8 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
        *puVar9 = 0;
        puVar9 = puVar9 + 1;
      }
      for (uVar5 = uVar8 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *(undefined1 *)puVar9 = 0;
        puVar9 = (undefined4 *)((int)puVar9 + 1);
      }
      DAT_10008574._0_2_ = (short)DAT_10008574 + 0x100;
      iVar6 = (int)sVar7;
      iVar4 = iVar6 * 0x4a;
      *(uint *)((int)&DAT_10008008 + iVar4) = DAT_10008574 + iVar6 & 0x7fff;
      *(undefined4 *)(&DAT_10008010 + iVar4) = 1;
      *(undefined4 *)((int)&DAT_10008018 + iVar4) = 1;
      *(undefined4 *)((int)&DAT_10008014 + iVar4) = 1;
      *(undefined4 *)((int)&DAT_1000801c + iVar4) = 0;
      *(uint *)(&DAT_10008020 + iVar4) = (uint)(*(short *)(iVar2 + 0xe) != 8);
      (&DAT_10008026)[iVar6 * 0x25] = 0;
      *(undefined2 *)(&DAT_10008028 + iVar4) = 0x40;
      (&DAT_1000802a)[iVar6 * 0x25] = 0x40;
      *(undefined2 *)(&DAT_10008024 + iVar4) = 0x40;
      (&DAT_1000802c)[iVar6 * 0x25] = 0xffff;
      *(void **)(&DAT_1000802e + iVar4) = pvVar3;
      *(undefined4 **)(&DAT_10008032 + iVar4) = puVar1;
      *(undefined4 **)(&DAT_10008036 + iVar4) = puVar1;
      *(uint *)(&DAT_1000803a + iVar4) = (int)pvVar3 + uVar8 + 0xb;
      *(undefined4 *)(&DAT_1000803e + iVar4) = DAT_10007140;
      *(undefined4 *)(&DAT_10008042 + iVar4) = 0x7f;
      *(undefined4 *)(&DAT_10008046 + iVar4) = 0x7f;
      *(undefined4 *)(&DAT_1000804a + iVar4) = 0;
      *(undefined4 **)(&DAT_1000804e + iVar4) = puVar1;
      if (*(int *)(iVar2 + 4) == 0x5622) {
        *(int *)(&DAT_1000803e + iVar4) = *(int *)(&DAT_1000803e + iVar4) << 1;
      }
      if (*(int *)(iVar2 + 4) == 0xac44) {
        *(int *)(&DAT_1000803e + iVar4) = *(int *)(&DAT_1000803e + iVar4) << 2;
      }
      if (*(short *)(iVar2 + 2) == 2) {
        *(int *)(&DAT_1000803e + iVar4) = *(int *)(&DAT_1000803e + iVar4) << 1;
      }
      *(undefined4 *)((int)&DAT_1000800c + iVar4) = 1;
      return *(undefined4 *)((int)&DAT_10008008 + iVar4);
    }
    sVar7 = sVar7 + 1;
  } while (sVar7 < 0x10);
  return 0xffffffff;
}

/* 10005380  FUN_10005380  (analyzer) */
int __cdecl FUN_10005380(uint *param_1)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = *param_1 & 0xff;
  if (((uVar1 < 0x11) && (iVar2 = uVar1 * 0x4a, *(int *)((int)&DAT_10008014 + iVar2) != 0)) &&
     (*(uint *)((int)&DAT_10008008 + iVar2) == *param_1)) {
    if (param_1[1] != 0) {
      iVar3 = *(int *)(&DAT_1000802e + iVar2) + 0xc;
      *(int *)(&DAT_10008032 + iVar2) = iVar3;
      *(int *)(&DAT_10008036 + iVar2) = iVar3;
      *(int *)(&DAT_1000804e + iVar2) = iVar3;
      return iVar2;
    }
  }
  else {
    iVar2 = -1;
  }
  return iVar2;
}

/* 100053e0  FUN_100053e0  (analyzer) */
int __cdecl FUN_100053e0(uint param_1)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  
  if (((0x10 < (param_1 & 0xff)) ||
      (iVar3 = (param_1 & 0xff) * 0x4a, *(int *)((int)&DAT_10008014 + iVar3) == 0)) ||
     (*(uint *)((int)&DAT_10008008 + iVar3) != param_1)) {
    return -1;
  }
  uVar1 = *(uint *)(&DAT_1000804e + iVar3);
  uVar2 = *(uint *)(&DAT_10008036 + iVar3);
  if (uVar1 < uVar2) {
    return uVar2 - uVar1;
  }
  return ((*(int *)(&DAT_1000803a + iVar3) - *(int *)(&DAT_1000802e + iVar3)) - uVar1) + -0xb +
         uVar2;
}

/* 10005440  FUN_10005440  (analyzer) */
undefined4 __cdecl FUN_10005440(uint param_1)

{
  int iVar1;
  
  if (((0x10 < (param_1 & 0xff)) ||
      (iVar1 = (param_1 & 0xff) * 0x4a, *(int *)((int)&DAT_10008014 + iVar1) == 0)) ||
     (*(uint *)((int)&DAT_10008008 + iVar1) != param_1)) {
    return 0xffffffff;
  }
  if (DAT_1000853c == 0) {
    FUN_10003050();
  }
  *(undefined4 *)((int)&DAT_10008018 + iVar1) = 0;
  return 1;
}

/* 100054a0  FUN_100054a0  (analyzer) */
void __cdecl FUN_100054a0(byte *param_1,int param_2)

{
  if (param_2 != 0) {
    do {
      *param_1 = *param_1 ^ 0x80;
      param_1 = param_1 + 1;
      param_2 = param_2 + -1;
    } while (param_2 != 0);
  }
  return;
}

/* 100054c0  FUN_100054c0  (analyzer) */
byte * __cdecl FUN_100054c0(uint *param_1)

{
  byte *pbVar1;
  int iVar2;
  uint *puVar3;
  uint uVar4;
  int iVar5;
  uint *puVar6;
  byte *pbVar7;
  byte *pbVar8;
  byte *pbVar9;
  
  pbVar1 = (byte *)param_1[1];
  puVar6 = (uint *)param_1[2];
  uVar4 = *param_1 & 0xff;
  if (((0x10 < uVar4) || (iVar5 = uVar4 * 0x4a, *(int *)((int)&DAT_10008014 + iVar5) == 0)) ||
     (*(uint *)((int)&DAT_10008008 + iVar5) != *param_1)) {
    return (byte *)0xffffffff;
  }
  if (*(int *)(&DAT_10008020 + iVar5) == 0) {
    FUN_100054a0(pbVar1,(int)puVar6);
  }
  pbVar8 = *(byte **)(&DAT_1000804e + iVar5);
  pbVar9 = *(byte **)(&DAT_10008036 + iVar5);
  if (pbVar8 < pbVar9) {
    puVar3 = (uint *)(pbVar9 + -(int)pbVar8);
    if (puVar6 < pbVar9 + -(int)pbVar8) {
      puVar3 = puVar6;
    }
    pbVar9 = pbVar1;
    for (uVar4 = (uint)puVar3 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
      *(undefined4 *)pbVar8 = *(undefined4 *)pbVar9;
      pbVar9 = pbVar9 + 4;
      pbVar8 = pbVar8 + 4;
    }
    for (uVar4 = (uint)puVar3 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
      *pbVar8 = *pbVar9;
      pbVar9 = pbVar9 + 1;
      pbVar8 = pbVar8 + 1;
    }
    *(byte **)(&DAT_1000804e + iVar5) = (byte *)(*(int *)(&DAT_1000804e + iVar5) + (int)puVar3);
  }
  else {
    iVar2 = *(int *)(&DAT_1000802e + iVar5);
    puVar3 = (uint *)((*(int *)(&DAT_1000803a + iVar5) - (int)pbVar8) + 1);
    if (puVar6 < puVar3) {
      pbVar9 = pbVar1;
      for (uVar4 = (uint)puVar6 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
        *(undefined4 *)pbVar8 = *(undefined4 *)pbVar9;
        pbVar9 = pbVar9 + 4;
        pbVar8 = pbVar8 + 4;
      }
      for (uVar4 = (uint)puVar6 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
        *pbVar8 = *pbVar9;
        pbVar9 = pbVar9 + 1;
        pbVar8 = pbVar8 + 1;
      }
      *(byte **)(&DAT_1000804e + iVar5) = (byte *)(*(int *)(&DAT_1000804e + iVar5) + (int)puVar6);
      puVar3 = puVar6;
    }
    else {
      puVar6 = (uint *)((int)puVar6 - (int)puVar3);
      pbVar7 = pbVar1;
      for (uVar4 = (uint)puVar3 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
        *(undefined4 *)pbVar8 = *(undefined4 *)pbVar7;
        pbVar7 = pbVar7 + 4;
        pbVar8 = pbVar8 + 4;
      }
      for (uVar4 = (uint)puVar3 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
        *pbVar8 = *pbVar7;
        pbVar7 = pbVar7 + 1;
        pbVar8 = pbVar8 + 1;
      }
      param_1 = (uint *)(pbVar9 + (-0xc - iVar2));
      if (puVar6 < pbVar9 + (-0xc - iVar2)) {
        param_1 = puVar6;
      }
      pbVar8 = pbVar1;
      pbVar9 = (byte *)(*(int *)(&DAT_1000802e + iVar5) + 0xc);
      for (uVar4 = (uint)param_1 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
        *(undefined4 *)pbVar9 = *(undefined4 *)pbVar8;
        pbVar8 = pbVar8 + 4;
        pbVar9 = pbVar9 + 4;
      }
      for (uVar4 = (uint)param_1 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
        *pbVar9 = *pbVar8;
        pbVar8 = pbVar8 + 1;
        pbVar9 = pbVar9 + 1;
      }
      puVar3 = (uint *)((int)param_1 + (int)puVar3);
      *(int *)(&DAT_1000804e + iVar5) = (int)param_1 + *(int *)(&DAT_1000802e + iVar5) + 0xc;
    }
  }
  if (*(int *)(&DAT_10008020 + iVar5) == 0) {
    FUN_100054a0(pbVar1,(int)puVar6);
  }
  return (byte *)puVar3;
}

/* 10005620  FUN_10005620  (analyzer) */
undefined4 __cdecl FUN_10005620(uint param_1)

{
  int iVar1;
  
  if ((((param_1 & 0xff) < 0x11) &&
      (iVar1 = (param_1 & 0xff) * 0x4a, *(int *)((int)&DAT_10008014 + iVar1) != 0)) &&
     (*(uint *)((int)&DAT_10008008 + iVar1) == param_1)) {
    *(undefined4 *)((int)&DAT_10008018 + iVar1) = 1;
    return 1;
  }
  return 0;
}

/* 10005660  FUN_10005660  (analyzer) */
undefined4 __cdecl FUN_10005660(uint param_1)

{
  int iVar1;
  
  if ((((param_1 & 0xff) < 0x11) &&
      (iVar1 = (param_1 & 0xff) * 0x4a, *(int *)((int)&DAT_10008014 + iVar1) != 0)) &&
     (*(uint *)((int)&DAT_10008008 + iVar1) == param_1)) {
    *(undefined4 *)((int)&DAT_1000800c + iVar1) = 0;
    free(*(void **)(&DAT_1000802e + iVar1));
    *(undefined4 *)((int)&DAT_10008008 + iVar1) = 0xffffffff;
    *(undefined4 *)(&DAT_1000802e + iVar1) = 0;
  }
  return 0;
}

/* 100056c0  FUN_100056c0  (code operand) */
void __cdecl FUN_100056c0(int param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_100033b0(param_1);
    DAT_10007fec = 0;
    return;
  }
  FUN_100033b0(param_1);
  FUN_100010e0(param_1);
  DAT_10007fec = 0;
  return;
}

/* 10005710  FUN_10005710  (code operand) */
undefined4 __cdecl FUN_10005710(int param_1)

{
  uint uVar1;
  
  DAT_10008650 = 0;
  DAT_10007fec = 1;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_10003640(param_1);
    DAT_10007fec = 0;
    return 0;
  }
  FUN_10001160(param_1);
  DAT_10007fec = 0;
  return 0;
}

/* 10005770  FUN_10005770  (code operand) */
undefined4 FUN_10005770(void)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_100036f0();
    DAT_10007fec = 0;
    return 0;
  }
  FUN_100036f0();
  FUN_10001460();
  DAT_10007fec = 0;
  return 0;
}

/* 100057d0  FUN_100057d0  (code operand) */
void __cdecl FUN_100057d0(byte *param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  DAT_10008650 = 0;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_10003840((char *)param_1);
    DAT_10007fec = 0;
    return;
  }
  DispatchNote(param_1);
  DAT_10007fec = 0;
  return;
}

/* 10005820  FUN_10005820  (code operand) */
void __cdecl FUN_10005820(short *param_1)

{
  DAT_10007fec = 1;
  DAT_10008650 = 1;
  FUN_10004db0(param_1);
  DAT_10007fec = 0;
  return;
}

/* 10005850  FUN_10005850  (code operand) */
void __cdecl FUN_10005850(uint *param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  if (DAT_10008650 == 0) {
    uVar1 = FUN_10001000();
    if (uVar1 != 0) {
      DispatchSoundCommand(param_1);
      DAT_10007fec = 0;
      return;
    }
  }
  FUN_10004e80(param_1);
  DAT_10007fec = 0;
  return;
}

/* 100058a0  FUN_100058a0  (code operand) */
undefined4 FUN_100058a0(void)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  DAT_10008650 = 0;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_10004ce0();
    DAT_10007fec = 0;
    return 0;
  }
  FUN_10004ce0();
  FUN_10001460();
  DAT_10007fec = 0;
  return 0;
}

/* 10005900  FUN_10005900  (code operand) */
undefined4 FUN_10005900(void)

{
  uint uVar1;
  int extraout_ECX;
  
  DAT_10007fec = 1;
  if (DAT_10008650 == 0) {
    uVar1 = FUN_10001000();
    if (uVar1 != 0) {
      FUN_10001470(extraout_ECX);
      DAT_10007fec = 0;
      return 0;
    }
  }
  FUN_10003ce0();
  DAT_10007fec = 0;
  return 0;
}

/* 10005950  FUN_10005950  (code operand) */
void __cdecl FUN_10005950(uint *param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  DAT_10008650 = 0;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_10005380(param_1);
    DAT_10007fec = 0;
    return;
  }
  FUN_100014d0(param_1);
  DAT_10007fec = 0;
  return;
}

/* 100059a0  FUN_100059a0  (code operand) */
void __cdecl FUN_100059a0(uint param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  DAT_10008650 = 0;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_100053e0(param_1);
    DAT_10007fec = 0;
    return;
  }
  FUN_10001480(param_1);
  DAT_10007fec = 0;
  return;
}

/* 100059f0  FUN_100059f0  (code operand) */
void __cdecl FUN_100059f0(int *param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  DAT_10008650 = 0;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_100051f0(param_1);
    DAT_10007fec = 0;
    return;
  }
  FUN_10001490(param_1);
  DAT_10007fec = 0;
  return;
}

/* 10005a40  FUN_10005a40  (code operand) */
void __cdecl FUN_10005a40(uint param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  DAT_10008650 = 0;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_10005440(param_1);
    DAT_10007fec = 0;
    return;
  }
  FUN_100014b0(param_1);
  DAT_10007fec = 0;
  return;
}

/* 10005a90  FUN_10005a90  (code operand) */
void __cdecl FUN_10005a90(uint *param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  DAT_10008650 = 0;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_100054c0(param_1);
    DAT_10007fec = 0;
    return;
  }
  FUN_100014f0(param_1);
  DAT_10007fec = 0;
  return;
}

/* 10005ae0  FUN_10005ae0  (code operand) */
void __cdecl FUN_10005ae0(uint param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  DAT_10008650 = 0;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_10005620(param_1);
    DAT_10007fec = 0;
    return;
  }
  FUN_10001510(param_1);
  DAT_10007fec = 0;
  return;
}

/* 10005b30  FUN_10005b30  (code operand) */
void __cdecl FUN_10005b30(uint param_1)

{
  uint uVar1;
  
  DAT_10007fec = 1;
  DAT_10008650 = 0;
  uVar1 = FUN_10001000();
  if (uVar1 == 0) {
    FUN_10005660(param_1);
    DAT_10007fec = 0;
    return;
  }
  FUN_10001530(param_1);
  DAT_10007fec = 0;
  return;
}

/* 10005b80  FUN_10005b80  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint FUN_10005b80(void)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  undefined4 *puVar4;
  
  puVar4 = &DAT_100085d0;
  for (iVar3 = 0x20; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar4 = FUN_100010d0;
    puVar4 = puVar4 + 1;
  }
  DAT_100085d0 = FUN_100056c0;
  DAT_100085d4 = FUN_10005710;
  _DAT_100085d8 = FUN_10005770;
  _DAT_100085dc = FUN_100057d0;
  _DAT_100085e4 = FUN_10005820;
  _DAT_100085e8 = FUN_10005850;
  _DAT_100085e0 = FUN_100058a0;
  _DAT_100085ec = FUN_10005900;
  _DAT_10008630 = FUN_10005950;
  _DAT_10008634 = FUN_100059a0;
  _DAT_10008638 = FUN_100059f0;
  _DAT_1000863c = FUN_10005a40;
  _DAT_10008640 = FUN_10005a90;
  _DAT_10008644 = FUN_10005ae0;
  _DAT_10008648 = FUN_10005b30;
  _DAT_1000864c = FUN_10005ca0;
  uVar1 = 0;
  do {
    uVar2 = uVar1 + 4;
    *(undefined4 *)
     (*(int *)(*(int *)(DAT_10008660 + 0x2b8) + 0x180 + **(short **)(DAT_10008660 + 0x304) * 4) + -4
     + uVar2) = *(undefined4 *)((int)&DAT_100085d0 + uVar1);
    uVar1 = uVar2;
  } while ((int)uVar2 < 0x80);
  *(code **)(DAT_10008660 + 0x170) = UpdatePlayAudio;
  DAT_10007138 = 0;
  return uVar2 & 0xffff0000;
}

/* 10005c90  FUN_10005c90  (analyzer) */
undefined2 FUN_10005c90(void)

{
  FUN_100010a0();
  return 0;
}

/* 10005ca0  FUN_10005ca0  (code operand) */
bool FUN_10005ca0(void)

{
  uint uVar1;
  
  uVar1 = FUN_10001000();
  return uVar1 != 0;
}

/* 10005cb0  FUN_10005cb0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10005cb0(undefined4 param_1,int param_2)

{
  undefined4 *_Memory;
  undefined4 *puVar1;
  
  if (param_2 == 0) {
    if (DAT_10008654 < 1) {
      return 0;
    }
    DAT_10008654 = DAT_10008654 + -1;
  }
  _DAT_10008f48 = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 == 1) {
    DAT_10008f50 = malloc(0x80);
    if (DAT_10008f50 == (undefined4 *)0x0) {
      return 0;
    }
    *DAT_10008f50 = 0;
    DAT_10008f4c = DAT_10008f50;
    initterm(&DAT_10007000,&DAT_10007004);
    DAT_10008654 = DAT_10008654 + 1;
    return 1;
  }
  if ((param_2 == 0) && (DAT_10008f50 != (undefined4 *)0x0)) {
    puVar1 = DAT_10008f4c + -1;
    _Memory = DAT_10008f50;
    if (DAT_10008f50 <= puVar1) {
      do {
        if ((code *)*puVar1 != (code *)0x0) {
          (*(code *)*puVar1)();
          _Memory = DAT_10008f50;
        }
        puVar1 = puVar1 + -1;
      } while (_Memory <= puVar1);
    }
    free(_Memory);
    DAT_10008f50 = (undefined4 *)0x0;
  }
  return 1;
}

/* 10005d80  entry  (analyzer) */
int entry(HMODULE param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  
  iVar1 = 1;
  if ((param_2 == 0) && (DAT_10008654 == 0)) {
    return 0;
  }
  if ((param_2 == 1) || (param_2 == 2)) {
    if (DAT_10008f54 != (code *)0x0) {
      iVar1 = (*DAT_10008f54)(param_1,param_2,param_3);
    }
    if (iVar1 != 0) {
      iVar1 = FUN_10005cb0(param_1,param_2);
      if (iVar1 != 0) goto LAB_10005dde;
    }
    return 0;
  }
LAB_10005dde:
  iVar1 = FUN_10005e40(param_1,param_2);
  if ((param_2 == 1) && (iVar1 == 0)) {
    FUN_10005cb0(param_1,0);
  }
  if ((param_2 == 0) || (param_2 == 3)) {
    iVar2 = FUN_10005cb0(param_1,param_2);
    if (iVar2 == 0) {
      iVar1 = 0;
    }
    if ((iVar1 != 0) && (DAT_10008f54 != (code *)0x0)) {
      iVar1 = (*DAT_10008f54)(param_1,param_2,param_3);
    }
  }
  return iVar1;
}

/* 10005e30  ftol  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e36  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e40  FUN_10005e40  (analyzer) */
undefined4 FUN_10005e40(HMODULE param_1,int param_2)

{
  if ((param_2 == 1) && (DAT_10008f54 == 0)) {
    DisableThreadLibraryCalls(param_1);
  }
  return 1;
}
