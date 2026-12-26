/* juggler.exe | Opening animation
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 0040109c  __vbaFPException  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 004010a8  adj_fdiv_m32  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 00401120  DllFunctionCall  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 004011aa  ThunRTMain  (VB5) */
/* Forwarding thunk. See assembly. */

/* 004011b0  JugglerEntry  (VB5) */
void __cdecl JugglerEntry(void)

{
                    /* WARNING: Subroutine does not return */
  ThunRTMain(&VB5Project);
}

/* 004022b4  FUN_004022b4  (analyzer) */
void FUN_004022b4(void)

{
  code *UNRECOVERED_JUMPTABLE;
  
  if (DAT_004b93ac == (code *)0x0) {
    UNRECOVERED_JUMPTABLE = (code *)DllFunctionCall(&PTR_s_user32_004022a4);
                    /* WARNING: Could not recover jumptable at 0x004022cb. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE)();
    return;
  }
                    /* WARNING: Could not recover jumptable at 0x004022bd. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*DAT_004b93ac)();
  return;
}

/* 004b7210  VB_frmstartFOEXE_Form_Load  (VB5) */
void VB_frmstartFOEXE_Form_Load(uint param_1)

{
  int iVar1;
  void *pvVar2;
  int *piVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar4;
  undefined4 extraout_EDX;
  int *piVar5;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  float10 fVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  float *pfVar9;
  undefined1 auStack_16a [62];
  undefined4 local_12c;
  undefined4 local_128;
  float local_124;
  float local_120;
  float local_11c;
  float local_118 [2];
  undefined4 local_110;
  undefined4 local_108;
  undefined4 local_100;
  undefined4 local_f8;
  undefined4 local_f0;
  float local_ec;
  undefined4 local_e8;
  undefined4 local_e4;
  undefined4 local_e0;
  float local_dc;
  undefined4 local_d8;
  undefined4 local_d0;
  undefined4 local_c8;
  undefined4 local_c4;
  undefined4 local_c0;
  undefined4 local_b8;
  undefined4 local_b0;
  undefined4 local_a8;
  undefined4 local_a0;
  undefined4 local_98;
  undefined4 local_90;
  undefined4 local_88;
  undefined4 local_80;
  undefined4 local_78;
  undefined4 local_70;
  undefined4 local_68;
  undefined4 local_64;
  undefined4 local_60;
  wchar_t *local_5c;
  undefined4 local_58;
  undefined4 local_54 [2];
  ushort *local_4c;
  undefined4 local_44;
  int *local_40;
  int *local_3c;
  undefined4 local_38 [4];
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &DAT_00401096;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_16a + -0xe;
  piVar5 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_00401008;
  (**(code **)(*piVar5 + 4))(piVar5);
  local_64 = 8;
  local_5c = L"notFound";
  local_28 = 0;
  local_38[0] = 0;
  local_3c = (int *)0x0;
  local_40 = (int *)0x0;
  local_44 = 0;
  local_54[0] = 0;
  local_118[0] = 0.0;
  local_11c = 0.0;
  local_120 = 0.0;
  local_124 = 0.0;
  local_128 = 0;
  local_12c = 0;
  local_4c = rtcGetSetting((ushort *)L"LEGOCreator",(ushort *)L"Configuration",(ushort *)L"Path",
                           (void *)0x8);
  local_54[0] = 8;
  __vbaVarMove(local_38,local_54);
  if (DAT_004b93b0 == (int *)0x0) {
    __vbaNew2(&DAT_00402248,&DAT_004b93b0);
  }
  piVar3 = DAT_004b93b0;
  iVar1 = (**(code **)(*DAT_004b93b0 + 0x18))(DAT_004b93b0,&local_3c);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402238,0x18);
  }
  piVar3 = local_3c;
  iVar1 = (**(code **)(*local_3c + 0x98))(local_3c,local_118);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402258,0x98);
  }
  iVar1 = (**(code **)(*piVar5 + 0x84))(piVar5,local_118[0]);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x84);
  }
  __vbaFreeObj(&local_3c);
  if (DAT_004b93b0 == (int *)0x0) {
    __vbaNew2(&DAT_00402248,&DAT_004b93b0);
  }
  piVar3 = DAT_004b93b0;
  iVar1 = (**(code **)(*DAT_004b93b0 + 0x18))(DAT_004b93b0,&local_3c);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402238,0x18);
  }
  piVar3 = local_3c;
  iVar1 = (**(code **)(*local_3c + 0x50))(local_3c,local_118);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402258,0x50);
  }
  iVar1 = (**(code **)(*piVar5 + 0x8c))(piVar5,local_118[0]);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x8c);
  }
  __vbaFreeObj(&local_3c);
  local_5c = L"\\ident.avi";
  local_64 = 8;
  pvVar2 = __vbaVarAdd(local_54,&local_64,local_38);
  __vbaVarMove(&local_28,pvVar2);
  uVar7 = 0xe;
  piVar3 = piVar5;
  uVar8 = local_28;
  pvVar2 = (void *)(**(code **)(*piVar5 + 0x310))(piVar5,0xe,local_28,local_24,local_20,local_1c);
  pvVar2 = __vbaObjSet(&local_3c,pvVar2);
  __vbaLateIdSt(pvVar2,piVar3,uVar7,uVar8,local_24,local_20);
  __vbaFreeObj(&local_3c);
  pvVar2 = (void *)(**(code **)(*piVar5 + 0x310))(piVar5,0x1e,0);
  pvVar2 = __vbaObjSet(&local_3c,pvVar2);
  __vbaLateIdCallLd(local_54,pvVar2);
  pfVar9 = local_118;
  uVar7 = 0;
  uVar8 = 0x806;
  local_118[0] = 0.0;
  iVar1 = __vbaI4Var(local_54);
  FUN_004022b4();
  __vbaSetSystemError(iVar1,uVar8,uVar7,pfVar9);
  __vbaFreeObj(&local_3c);
  __vbaFreeVar(local_54);
  local_5c = (wchar_t *)0x3;
  local_64 = 3;
  iVar1 = (**(code **)(*piVar5 + 0x2dc))
                    (piVar5,0x43a00000,3,local_60,3,local_58,3,local_70,1,local_68,&local_11c);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x2dc);
  }
  iVar1 = (**(code **)(*piVar5 + 0x2dc))
                    (piVar5,0x43700000,3,local_80,3,local_78,3,local_90,1,local_88,&local_124);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x2dc);
  }
  if (DAT_004b93b0 == (int *)0x0) {
    __vbaNew2(&DAT_00402248,&DAT_004b93b0);
  }
  piVar3 = DAT_004b93b0;
  iVar1 = (**(code **)(*DAT_004b93b0 + 0x18))(DAT_004b93b0,&local_3c);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402238,0x18);
  }
  piVar3 = local_3c;
  iVar1 = (**(code **)(*local_3c + 0x98))(local_3c,local_118);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402258,0x98);
  }
  if (DAT_004b9000 == 0) {
    fVar6 = (float10)local_118[0] / (float10)2.0;
  }
  else {
    fVar6 = (float10)adj_fdiv_m32(0x40000000);
  }
  local_dc = (float)(fVar6 - (float10)local_11c);
  if ((in_FPUStatusWord & 0xd) == 0) {
    if (DAT_004b93b0 == (int *)0x0) {
      __vbaNew2(&DAT_00402248,&DAT_004b93b0);
    }
    piVar3 = DAT_004b93b0;
    iVar1 = (**(code **)(*DAT_004b93b0 + 0x18))(DAT_004b93b0,&local_40);
    if (iVar1 < 0) {
      __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402238,0x18);
    }
    piVar3 = local_40;
    iVar1 = (**(code **)(*local_40 + 0x50))(local_40,&local_120);
    if (iVar1 < 0) {
      __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402258,0x50);
    }
    iVar1 = *piVar5;
    if (DAT_004b9000 == 0) {
      fVar6 = (float10)local_120 / (float10)2.0;
    }
    else {
      fVar6 = (float10)adj_fdiv_m32(0x40000000);
    }
    local_ec = (float)(fVar6 - (float10)local_124);
    if ((in_FPUStatusWord & 0xd) == 0) {
      iVar1 = (**(code **)(iVar1 + 0x2dc))
                        (piVar5,0x44200000,3,local_a0,3,local_98,3,local_b0,1,local_a8,&local_128);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x2dc);
      }
      uVar8 = local_128;
      local_c4 = 3;
      uVar7 = 1;
      iVar1 = (**(code **)(*piVar5 + 0x2dc))
                        (piVar5,0x43f00000,3,local_c0,3,local_b8,3,local_d0,1,local_c8,&local_12c);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x2dc);
      }
      pvVar2 = (void *)(**(code **)(*piVar5 + 0x310))
                                 (piVar5,0x80011002,4,4,local_110,local_12c,local_108,4,local_100,
                                  uVar8,local_f8,4,local_f0,local_ec,local_e8,4,local_e0,local_dc,
                                  local_d8);
      pvVar2 = __vbaObjSet(&local_44,pvVar2);
      __vbaLateIdCall(pvVar2);
      __vbaFreeObjList(3,&local_3c,&local_40,&local_44);
      if (DAT_004b93b0 == (int *)0x0) {
        __vbaNew2(&DAT_00402248,&DAT_004b93b0);
      }
      piVar3 = DAT_004b93b0;
      iVar1 = (**(code **)(*DAT_004b93b0 + 0x18))(DAT_004b93b0,&local_3c);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402238,0x18);
      }
      piVar3 = local_3c;
      iVar1 = (**(code **)(*local_3c + 0x98))(local_3c,local_118);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402258,0x98);
      }
      local_64 = 3;
      local_5c = (wchar_t *)0x3;
      iVar1 = (**(code **)(*piVar5 + 0x2dc))
                        (piVar5,0x43c80000,3,local_60,3,local_58,3,local_70,1,local_68,&local_11c);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x2dc);
      }
      if (DAT_004b93b0 == (int *)0x0) {
        __vbaNew2(&DAT_00402248,&DAT_004b93b0);
      }
      piVar3 = DAT_004b93b0;
      iVar1 = (**(code **)(*DAT_004b93b0 + 0x18))(DAT_004b93b0,&local_40);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402238,0x18);
      }
      piVar3 = local_40;
      iVar1 = (**(code **)(*local_40 + 0x50))(local_40,&local_120);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar3,&DAT_00402258,0x50);
      }
      iVar1 = (**(code **)(*piVar5 + 0x2e0))
                        (piVar5,0x43960000,3,local_80,3,local_78,3,local_90,1,local_88,&local_124);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x2e0);
      }
      iVar1 = (**(code **)(*piVar5 + 0x2dc))
                        (piVar5,0x44480000,3,local_a0,3,local_98,3,local_b0,1,local_a8,&local_128);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x2dc);
      }
      pvVar2 = (void *)(**(code **)(*piVar5 + 0x2fc))(piVar5);
      piVar3 = __vbaObjSet(&local_44,pvVar2);
      local_c4 = 3;
      iVar1 = (**(code **)(*piVar5 + 0x2e0))
                        (piVar5,0x44160000,3,local_c0,3,local_b8,3,local_d0,1,local_c8,&local_12c);
      if (iVar1 < 0) {
        __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x2e0);
      }
      if (DAT_004b9000 == 0) {
        fVar6 = (float10)local_120 / (float10)2.0;
        uVar8 = local_12c;
      }
      else {
        fVar6 = (float10)adj_fdiv_m32(0x40000000);
        uVar8 = extraout_ECX;
      }
      uVar4 = 4;
      local_e4 = 4;
      iVar1 = *piVar3;
      local_dc = (float)(fVar6 - (float10)local_124);
      if ((in_FPUStatusWord & 0xd) == 0) {
        if (DAT_004b9000 == 0) {
          fVar6 = (float10)local_118[0] / (float10)2.0;
        }
        else {
          fVar6 = (float10)adj_fdiv_m32(0x40000000);
          uVar8 = extraout_ECX_00;
          uVar4 = extraout_EDX;
        }
        if ((in_FPUStatusWord & 0xd) == 0) {
          iVar1 = (**(code **)(iVar1 + 0x268))
                            (piVar3,uVar7,local_e4,local_e0,local_dc,local_d8,4,local_f0,local_128,
                             local_e8,uVar4,local_100,uVar8,local_f8,
                             (float)(fVar6 - (float10)local_11c));
          if (iVar1 < 0) {
            __vbaHresultCheckObj(iVar1,piVar3,&DAT_004022dc,0x268);
          }
          __vbaFreeObjList(3,&local_3c,&local_40,&local_44);
          pvVar2 = (void *)(**(code **)(*piVar5 + 0x300))(piVar5);
          piVar3 = __vbaObjSet(&local_3c,pvVar2);
          local_64 = 2;
          local_5c = (wchar_t *)0x0;
          iVar1 = (**(code **)(*piVar3 + 0x268))
                            (piVar3,0x442ac000,2,local_60,0,local_58,2,local_70,0x75,local_68,2,
                             local_80,0xa2,local_78);
          if (iVar1 < 0) {
            __vbaHresultCheckObj(iVar1,piVar3,&DAT_004022dc,0x268);
          }
          __vbaFreeObj(&local_3c);
          iVar1 = (**(code **)(*piVar5 + 0xa4))(piVar5,0xb);
          if (iVar1 < 0) {
            __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0xa4);
          }
          iVar1 = (**(code **)(*piVar5 + 0x1bc))(piVar5,0xffffffff);
          if (iVar1 < 0) {
            __vbaHresultCheckObj(iVar1,piVar5,&DAT_00401fa8,0x1bc);
          }
          uVar7 = 0xb;
          local_64 = 0xb;
          uVar4 = 0xffffffff;
          local_5c = (wchar_t *)0xffffffff;
          uVar8 = 0x80010007;
          pvVar2 = (void *)(**(code **)(*piVar5 + 0x310))
                                     (piVar5,0x80010007,0xb,local_60,0xffffffff,local_58);
          pvVar2 = __vbaObjSet(&local_3c,pvVar2);
          __vbaLateIdSt(pvVar2,piVar5,uVar8,uVar7,local_60,uVar4);
          __vbaFreeObj(&local_3c);
          local_8 = 0;
          __vbaFreeVar(&local_28);
                    /* WARNING: Could not recover jumptable at 0x004b7ddc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          __vbaFreeVar(local_38);
          return;
        }
      }
    }
  }
  __vbaFPException();
  return;
}

/* 004b7e10  VB_frmstartFOEXE_Form_Terminate  (VB5) */
void __cdecl VB_frmstartFOEXE_Form_Terminate(uint param_1)

{
  void *pvVar1;
  int *piVar2;
  int iVar3;
  int *piVar4;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &DAT_00401096;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar4 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_00401018;
  (**(code **)(*piVar4 + 4))(piVar4);
  local_1c = 0;
  pvVar1 = (void *)(**(code **)(*piVar4 + 0x300))(piVar4);
  piVar2 = __vbaObjSet(&local_1c,pvVar1);
  iVar3 = (**(code **)(*piVar2 + 0x9c))(piVar2,0);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_004022dc,0x9c);
  }
  __vbaFreeObj(&local_1c);
  pvVar1 = (void *)(**(code **)(*piVar4 + 0x2fc))(piVar4);
  piVar2 = __vbaObjSet(&local_1c,pvVar1);
  iVar3 = (**(code **)(*piVar2 + 0x9c))(piVar2,0);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_004022dc,0x9c);
  }
  __vbaFreeObj(&local_1c);
  return;
}

/* 004b7f10  VB_frmstartFOEXE_Movie_ExtendedModeChange  (VB5) */
void __cdecl VB_frmstartFOEXE_Movie_ExtendedModeChange(uint param_1,int param_2)

{
  void *pvVar1;
  int *piVar2;
  int iVar3;
  int *piVar4;
  undefined4 *unaff_FS_OFFSET;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined *puVar8;
  undefined1 auStack_3a [18];
  undefined4 local_28;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &DAT_00401096;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_3a + -0xe;
  piVar4 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_00401028;
  (**(code **)(*piVar4 + 4))(piVar4);
  local_1c = 0;
  if ((param_2 == 0x20d) && ((short)piVar4[0xf] == 0)) {
    uVar7 = 8;
    puVar8 = &DAT_004022f0;
    uVar6 = 0xe;
    *(undefined2 *)(piVar4 + 0xf) = 1;
    piVar2 = piVar4;
    uVar5 = local_28;
    pvVar1 = (void *)(**(code **)(*piVar4 + 0x310))(piVar4,0xe,8,local_28,&DAT_004022f0,local_20);
    pvVar1 = __vbaObjSet(&local_1c,pvVar1);
    __vbaLateIdSt(pvVar1,piVar2,uVar6,uVar7,uVar5,puVar8);
    __vbaFreeObj(&local_1c);
    uVar6 = 0xb;
    uVar7 = 0;
    uVar5 = 0x80010007;
    piVar2 = piVar4;
    pvVar1 = (void *)(**(code **)(*piVar4 + 0x310))(piVar4,0x80010007,0xb,local_28,0,local_20);
    pvVar1 = __vbaObjSet(&local_1c,pvVar1);
    __vbaLateIdSt(pvVar1,piVar2,uVar5,uVar6,local_28,uVar7);
    __vbaFreeObj(&local_1c);
    pvVar1 = (void *)(**(code **)(*piVar4 + 0x2fc))(piVar4);
    piVar2 = __vbaObjSet(&local_1c,pvVar1);
    iVar3 = (**(code **)(*piVar2 + 0x9c))(piVar2,0xffffffff);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar2,&DAT_004022dc,0x9c);
    }
    __vbaFreeObj(&local_1c);
    pvVar1 = (void *)(**(code **)(*piVar4 + 0x300))(piVar4);
    piVar4 = __vbaObjSet(&local_1c,pvVar1);
    iVar3 = (**(code **)(*piVar4 + 0x9c))(piVar4,0xffffffff);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar4,&DAT_004022dc,0x9c);
    }
    __vbaFreeObj(&local_1c);
    VB_Module_sub_4B8370();
  }
  return;
}

/* 004b80b0  VB_frmstartFOEXE_tmrJuggler_Timer  (VB5) */
void __cdecl VB_frmstartFOEXE_tmrJuggler_Timer(uint param_1)

{
  short sVar1;
  void *pvVar2;
  int *piVar3;
  int *piVar4;
  int iVar5;
  int *piVar6;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_c4 [8];
  undefined4 local_30;
  undefined4 local_2c;
  void *local_28;
  int *local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &DAT_00401096;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_c4 + 0x30;
  piVar6 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_00401038;
  (**(code **)(*piVar6 + 4))();
  local_1c = 0;
  local_20 = 0;
  local_24 = (int *)0x0;
  local_28 = (void *)0x0;
  local_2c = 0;
  local_30 = 0;
  pvVar2 = (void *)(**(code **)(*piVar6 + 0x300))();
  piVar3 = __vbaObjSet(&local_30,pvVar2);
  pvVar2 = (void *)(**(code **)(*piVar6 + 0x314))();
  __vbaObjSet(&local_1c,pvVar2);
  __vbaLateIdCallLd();
  pvVar2 = (void *)__vbaCastObjVar();
  piVar4 = __vbaObjSet(&local_20,pvVar2);
  if (!SCARRY2(*(short *)((int)piVar6 + 0x3e),1)) {
    iVar5 = (**(code **)(*piVar4 + 0x24))();
    if (iVar5 < 0) {
      __vbaHresultCheckObj();
    }
    iVar5 = (**(code **)(*local_24 + 0x34))();
    if (iVar5 < 0) {
      __vbaHresultCheckObj();
    }
    pvVar2 = local_28;
    local_28 = (void *)0x0;
    iVar5 = *piVar3;
    __vbaObjSet(&local_2c,pvVar2);
    iVar5 = (**(code **)(iVar5 + 100))();
    if (iVar5 < 0) {
      __vbaHresultCheckObj();
    }
    __vbaFreeObjList();
    __vbaFreeVarList();
    sVar1 = *(short *)((int)piVar6 + 0x3e) + 1;
    if (!SCARRY2(*(short *)((int)piVar6 + 0x3e),1)) {
      *(short *)((int)piVar6 + 0x3e) = sVar1;
      if (sVar1 == 0xc) {
        *(undefined2 *)((int)piVar6 + 0x3e) = 0;
        pvVar2 = (void *)(**(code **)(*piVar6 + 0x304))();
        piVar3 = __vbaObjSet(&local_1c,pvVar2);
        iVar5 = (**(code **)(*piVar3 + 0x74))();
        if (iVar5 < 0) {
          __vbaHresultCheckObj();
        }
        __vbaFreeObj(&local_1c);
      }
      return;
    }
  }
  __vbaErrorOverflow();
  *unaff_FS_OFFSET = auStack_c4 + 0x14;
  pvVar2 = (void *)__vbaCastObj(0,&DAT_00401fd8);
  __vbaObjSet(auStack_c4 + 0x10,pvVar2);
                    /* WARNING: Could not recover jumptable at 0x004b8340. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  __vbaFreeObj(auStack_c4 + 0x10);
  return;
}

/* 004b82f0  VB_Module_sub_4B82F0  (VB5) */
void VB_Module_sub_4B82F0(void)

{
  void *value;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStackY_b0 [128];
  undefined4 local_18;
  undefined4 uStack_14;
  undefined *puStack_10;
  undefined1 *local_c;
  undefined *local_8;
  
  puStack_10 = &DAT_00401096;
  uStack_14 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_14;
  local_c = auStackY_b0 + 0x88;
  local_8 = &DAT_00401048;
  local_18 = 0;
  value = (void *)__vbaCastObj(0,&DAT_00401fd8);
  __vbaObjSet(&local_18,value);
                    /* WARNING: Could not recover jumptable at 0x004b8340. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  __vbaFreeObj(&local_18);
  return;
}

/* 004b8370  VB_Module_sub_4B8370  (VB5) */
void VB_Module_sub_4B8370(void)

{
  DAT_004b9024 = 0xffff;
  return;
}

/* 004b8380  VB_JUGGLER_ShowForm  (VB5) */
void VB_JUGGLER_ShowForm(int *param_1)

{
  int *piVar1;
  int iVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_4a [18];
  undefined4 local_38;
  undefined4 local_30;
  undefined4 local_28;
  undefined4 local_20;
  int *local_1c;
  undefined4 uStack_18;
  undefined *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &DAT_00401096;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_4a + -0xe;
  local_c = &DAT_00401058;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  local_1c = (int *)0x0;
  __vbaNew2(&DAT_004019bc,&local_1c);
  piVar1 = local_1c;
  iVar2 = (**(code **)(*local_1c + 0x2b0))
                    (local_1c,10,local_28,0x80020004,local_20,10,local_38,0x80020004,local_30);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar1,&DAT_00401fa8,0x2b0);
  }
                    /* WARNING: Could not recover jumptable at 0x004b8437. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  __vbaFreeObj(&local_1c);
  return;
}

/* 004b8460  VB_JUGGLER_EndDisplay  (VB5) */
undefined4 VB_JUGGLER_EndDisplay(int *param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStackY_b4 [128];
  undefined4 local_18;
  undefined *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &DAT_00401096;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_b4 + 0x88;
  local_c = &DAT_00401068;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  VB_Module_sub_4B82F0();
  (**(code **)(*param_1 + 8))(param_1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 004b84c0  VB_JUGGLER_Class_Terminate  (VB5) */
undefined4 VB_JUGGLER_Class_Terminate(uint param_1)

{
  int *piVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStackY_b0 [128];
  int *piVar2;
  undefined4 local_18;
  undefined *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &DAT_00401096;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_b0 + 0x84;
  piVar1 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_00401070;
  piVar2 = piVar1;
  (**(code **)(*piVar1 + 4))(piVar1);
  __vbaEnd(piVar2);
  local_8 = 0;
  (**(code **)(*piVar1 + 8))();
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 004b8530  VB_JUGGLER_Iscompleted_Get  (VB5) */
undefined4 VB_JUGGLER_Iscompleted_Get(int *param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStackY_b8 [128];
  undefined4 local_18;
  undefined *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &DAT_00401096;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_b8 + 0x88;
  local_c = &DAT_00401078;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  uVar1 = DAT_004b9024;
  (**(code **)(*param_1 + 8))(param_1);
  *param_2 = uVar1;
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 004b85b0  VB_JUGGLER_Iscompleted_Let  (VB5) */
undefined4 VB_JUGGLER_Iscompleted_Let(int *param_1,undefined2 *param_2)

{
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStackY_b4 [128];
  undefined4 local_18;
  undefined *puStack_14;
  undefined1 *local_10;
  undefined1 *local_c;
  undefined4 local_8;
  
  puStack_14 = &DAT_00401096;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_b4 + 0x88;
  local_c = &LAB_00401080;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  DAT_004b9024 = *param_2;
  (**(code **)(*param_1 + 8))(param_1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}
