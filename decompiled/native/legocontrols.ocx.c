/* legocontrols.ocx | Creator interface controls
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 110012c0  __vbaChkstk  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 110012cc  __vbaFPException  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 110012d8  adj_fdiv_m32  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 110013ce  VBDllUnRegisterServer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 110013d4  VBDllGetClassObject  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 110013da  VBDllRegisterServer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 110013e0  VBDllCanUnloadNow  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 110013e6  UserDllMain  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 110013ec  entry  (analyzer) */
void entry(void)

{
  UserDllMain(&DAT_11013334);
  return;
}

/* 1100d724  DllUnregisterServer  (analyzer) */
void DllUnregisterServer(void)

{
                    /* 0xd724  4  DllUnregisterServer */
  VBDllUnRegisterServer(&DAT_11013334,&DAT_11013330);
  return;
}

/* 1100d73a  DllGetClassObject  (analyzer) */
HRESULT DllGetClassObject(IID *rclsid,IID *riid,LPVOID *ppv)

{
  HRESULT HVar1;
  
                    /* 0xd73a  2  DllGetClassObject */
  HVar1 = VBDllGetClassObject(&DAT_11013334,&DAT_11013330);
  return HVar1;
}

/* 1100d750  DllRegisterServer  (analyzer) */
void DllRegisterServer(void)

{
                    /* 0xd750  3  DllRegisterServer */
  VBDllRegisterServer(&DAT_11013334,&DAT_11013330);
  return;
}

/* 1100d766  DllCanUnloadNow  (analyzer) */
HRESULT DllCanUnloadNow(void)

{
  HRESULT HVar1;
  
                    /* 0xd766  1  DllCanUnloadNow */
  HVar1 = VBDllCanUnloadNow();
  return HVar1;
}

/* 1100d810  VB_BluePercentSlider_imgScrollleft_Click  (VB5) */
undefined4 VB_BluePercentSlider_imgScrollleft_Click(uint param_1)

{
  int *piVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_1e [6];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_1e + -0xe;
  piVar1 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001000;
  (**(code **)(*piVar1 + 4))(piVar1);
  __vbaRaiseEvent(piVar1,2,0);
  local_8 = 0;
  (**(code **)(*piVar1 + 8))(piVar1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100d890  VB_BluePercentSlider_imgScrollleft_MouseDown  (VB5) */
void __cdecl VB_BluePercentSlider_imgScrollleft_MouseDown(uint param_1)

{
  void *value;
  int iVar1;
  int *piVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar2 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001008;
  (**(code **)(*piVar2 + 4))(piVar2);
  local_1c = 0;
  *(undefined2 *)(piVar2 + 0x15) = 0;
  value = (void *)(**(code **)(*piVar2 + 0x3a8))(piVar2);
  piVar2 = __vbaObjSet(&local_1c,value);
  iVar1 = (**(code **)(*piVar2 + 0x5c))(piVar2,0xffffffff);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_1c);
  return;
}

/* 1100d950  VB_BluePercentSlider_imgScrollleft_MouseUp  (VB5) */
void __cdecl VB_BluePercentSlider_imgScrollleft_MouseUp(uint param_1)

{
  void *value;
  int iVar1;
  int *piVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar2 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001018;
  (**(code **)(*piVar2 + 4))(piVar2);
  local_1c = 0;
  value = (void *)(**(code **)(*piVar2 + 0x3a8))(piVar2);
  piVar2 = __vbaObjSet(&local_1c,value);
  iVar1 = (**(code **)(*piVar2 + 0x5c))(piVar2,0);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_1c);
  return;
}

/* 1100da10  VB_BluePercentSlider_imgScrollright_Click  (VB5) */
undefined4 VB_BluePercentSlider_imgScrollright_Click(uint param_1)

{
  int *piVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_1e [6];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_1e + -0xe;
  piVar1 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001028;
  (**(code **)(*piVar1 + 4))(piVar1);
  __vbaRaiseEvent(piVar1,2,0);
  local_8 = 0;
  (**(code **)(*piVar1 + 8))(piVar1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100da90  VB_BluePercentSlider_imgScrollright_MouseDown  (VB5) */
void __cdecl VB_BluePercentSlider_imgScrollright_MouseDown(uint param_1)

{
  void *value;
  int iVar1;
  int *piVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar2 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001030;
  (**(code **)(*piVar2 + 4))(piVar2);
  local_1c = 0;
  *(undefined2 *)(piVar2 + 0x15) = 0xffff;
  value = (void *)(**(code **)(*piVar2 + 0x3a8))(piVar2);
  piVar2 = __vbaObjSet(&local_1c,value);
  iVar1 = (**(code **)(*piVar2 + 0x5c))(piVar2,0xffffffff);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_1c);
  return;
}

/* 1100db50  VB_BluePercentSlider_imgScrollright_MouseUp  (VB5) */
void __cdecl VB_BluePercentSlider_imgScrollright_MouseUp(uint param_1)

{
  void *value;
  int iVar1;
  int *piVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar2 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001040;
  (**(code **)(*piVar2 + 4))(piVar2);
  local_1c = 0;
  value = (void *)(**(code **)(*piVar2 + 0x3a8))(piVar2);
  piVar2 = __vbaObjSet(&local_1c,value);
  iVar1 = (**(code **)(*piVar2 + 0x5c))(piVar2,0);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_1c);
  return;
}

/* 1100dc10  VB_BluePercentSlider_picSlider_Click  (VB5) */
undefined4 VB_BluePercentSlider_picSlider_Click(uint param_1)

{
  int *piVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_1e [6];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_1e + -0xe;
  piVar1 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001050;
  (**(code **)(*piVar1 + 4))(piVar1);
  __vbaRaiseEvent(piVar1,2,0);
  local_8 = 0;
  (**(code **)(*piVar1 + 8))(piVar1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100dc90  VB_BluePercentSlider_Timer1_Timer  (VB5) */
undefined4 VB_BluePercentSlider_Timer1_Timer(uint param_1)

{
  float fVar1;
  undefined4 uVar2;
  int *piVar3;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  undefined1 auStack_26 [10];
  int local_1c;
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_26 + -0xe;
  piVar3 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_110010b0;
  (**(code **)(*piVar3 + 4))(piVar3);
  local_1c = 0;
  if ((short)piVar3[0x15] == 0) {
    fVar1 = (float)piVar3[0xf] - 1.0;
  }
  else {
    fVar1 = (float)piVar3[0xf] - -1.0;
  }
  piVar3[0xf] = (int)fVar1;
  if ((in_FPUStatusWord & 0xd) != 0) {
    uVar2 = __vbaFPException();
    return uVar2;
  }
  if ((short)piVar3[0x14] == 0) {
    if ((float)piVar3[0xf] <= 102.0) {
      if ((float)piVar3[0xf] < 7.0) {
        piVar3[0xf] = 0x40e00000;
      }
    }
    else {
      piVar3[0xf] = 0x42cc0000;
    }
  }
  else if ((short)piVar3[0x14] == 1) {
    if ((float)piVar3[0xf] <= 146.0) {
      if ((float)piVar3[0xf] < 20.0) {
        piVar3[0xf] = 0x41a00000;
      }
    }
    else {
      piVar3[0xf] = 0x43120000;
    }
  }
  local_1c = piVar3[0xf];
  (**(code **)(*piVar3 + 0x7dc))(piVar3,&local_1c);
  local_8 = 0;
  (**(code **)(*piVar3 + 8))(piVar3);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100ddb0  VB_BluePercentSlider_UserControl_Initialize  (VB5) */
void VB_BluePercentSlider_UserControl_Initialize(uint param_1)

{
  void *pvVar1;
  int *piVar2;
  int iVar3;
  int *piVar4;
  int *piVar5;
  int *piVar6;
  void *pvVar7;
  int *piVar8;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  float10 fVar9;
  float fVar10;
  undefined4 uVar11;
  undefined4 uVar12;
  float fVar13;
  int **ppiVar14;
  int *piVar15;
  undefined1 auStack_fa [90];
  float local_a0;
  float local_9c [3];
  float local_90;
  undefined4 local_8c;
  undefined4 local_88;
  undefined4 local_84;
  int *local_80;
  undefined4 local_7c;
  undefined4 local_78;
  undefined4 local_74;
  int *local_70;
  int *local_6c;
  undefined4 local_68 [4];
  undefined4 local_58 [4];
  undefined4 local_48 [4];
  undefined4 local_38 [4];
  undefined4 local_28 [4];
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_fa + -0xe;
  piVar8 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_110010b8;
  (**(code **)(*piVar8 + 4))(piVar8);
  local_28[0] = 0;
  local_38[0] = 0;
  local_48[0] = 0;
  local_58[0] = 0;
  local_68[0] = 0;
  local_6c = (int *)0x0;
  local_70 = (int *)0x0;
  local_74 = 0;
  local_78 = 0;
  local_88 = 0;
  local_9c[1] = 0.0;
  local_9c[0] = 0.0;
  local_a0 = 0.0;
  *(undefined2 *)((int)piVar8 + 0x52) = 0xffff;
  pvVar1 = (void *)(**(code **)(*piVar8 + 0x3a8))(piVar8);
  piVar2 = __vbaObjSet(&local_6c,pvVar1);
  iVar3 = (**(code **)(*piVar2 + 0x5c))(piVar2,0);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_6c);
  if (DAT_1101233c == (int *)0x0) {
    __vbaNew2(&DAT_11001e5c,&DAT_1101233c);
  }
  piVar2 = DAT_1101233c;
  iVar3 = (**(code **)(*DAT_1101233c + 0x18))(DAT_1101233c,&local_70);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e4c,0x18);
  }
  piVar2 = local_70;
  iVar3 = (**(code **)(*local_70 + 0x80))(local_70,&local_a0);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e6c,0x80);
  }
  if (DAT_1101233c == (int *)0x0) {
    __vbaNew2(&DAT_11001e5c,&DAT_1101233c);
  }
  piVar2 = DAT_1101233c;
  iVar3 = (**(code **)(*DAT_1101233c + 0x18))(DAT_1101233c,&local_6c);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e4c,0x18);
  }
  piVar2 = local_6c;
  iVar3 = (**(code **)(*local_6c + 0x98))(local_6c,local_9c);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e6c,0x98);
  }
  if (DAT_11012000 == 0) {
    fVar9 = (float10)local_9c[0] / (float10)local_a0;
  }
  else {
    fVar9 = (float10)adj_fdiv_m32(local_a0);
  }
  local_9c[1] = 5.60519e-45;
  local_90 = (float)fVar9;
  if ((in_FPUStatusWord & 0xd) == 0) {
    __vbaVarMove(local_38,local_9c + 1);
    __vbaFreeObjList(2,&local_6c,&local_70);
    local_90 = 1.12104e-42;
    local_9c[1] = 4.59206e-41;
    iVar3 = __vbaVarTstGt(local_9c + 1,local_38);
    if ((short)iVar3 == 0) {
      local_90 = 1.12104e-42;
      local_9c[1] = 4.59206e-41;
      iVar3 = __vbaVarTstEq(local_9c + 1,local_38);
      if ((short)iVar3 != 0) {
        *(undefined2 *)(piVar8 + 0x14) = 0;
        local_90 = 1.54143e-43;
        local_9c[1] = 2.8026e-45;
        __vbaVarMove(local_68,local_9c + 1);
        local_90 = 3.08286e-44;
        local_9c[1] = 2.8026e-45;
        __vbaVarMove(local_48,local_9c + 1);
        local_90 = 1.54143e-43;
        local_9c[1] = 2.8026e-45;
        __vbaVarMove(local_28,local_9c + 1);
        local_90 = 0.0;
        local_9c[1] = 2.8026e-45;
        __vbaVarMove(local_58,local_9c + 1);
        piVar15 = piVar8;
        pvVar1 = (void *)(**(code **)(*piVar8 + 0x3cc))(piVar8);
        piVar5 = __vbaObjSet(&local_78,pvVar1);
        piVar4 = piVar8;
        pvVar1 = (void *)(**(code **)(*piVar8 + 0x3c0))(piVar8);
        piVar6 = __vbaObjSet(&local_6c,pvVar1);
        ppiVar14 = &local_70;
        piVar2 = piVar6;
        iVar3 = (**(code **)(*piVar6 + 0x58))(piVar6,ppiVar14);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar6,&DAT_11001e7c,0x58);
        }
        piVar6 = local_70;
        local_70 = (int *)0x0;
        iVar3 = *piVar5;
        pvVar1 = __vbaObjSet(&local_74,piVar6);
        iVar3 = (**(code **)(iVar3 + 0x5c))(piVar5,pvVar1);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar5,&DAT_11001e7c,0x5c);
        }
        __vbaFreeObjList(3,&local_6c,&local_74,&local_78);
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3c8))(piVar8);
        piVar5 = __vbaObjSet(&local_78,pvVar7);
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3c4))(piVar8);
        piVar6 = __vbaObjSet(&local_6c,pvVar7);
        iVar3 = (**(code **)(*piVar6 + 0x58))(piVar6,&local_70);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar6,&DAT_11001e7c,0x58);
        }
        piVar6 = local_70;
        local_70 = (int *)0x0;
        iVar3 = *piVar5;
        pvVar7 = __vbaObjSet(&local_74,piVar6);
        iVar3 = (**(code **)(iVar3 + 0x5c))(piVar5,pvVar7);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar5,&DAT_11001e7c,0x5c);
        }
        __vbaFreeObjList(3,&local_6c,&local_74,&local_78);
        iVar3 = __vbaI2Var(local_28);
        local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
        uVar11 = 4;
        local_9c[1] = 2.8026e-45;
        uVar12 = 2;
        piVar5 = piVar8;
        fVar10 = local_9c[2];
        fVar13 = local_90;
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,4,2,local_9c[2],local_90,local_8c);
        pvVar7 = __vbaObjSet(&local_6c,pvVar7);
        __vbaLateIdSt(pvVar7,piVar5,uVar11,uVar12,fVar10,fVar13);
        __vbaFreeObj(&local_6c);
        iVar3 = __vbaI2Var(local_58);
        local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
        uVar11 = 5;
        uVar12 = 2;
        local_9c[1] = 2.8026e-45;
        piVar5 = piVar8;
        fVar10 = local_9c[2];
        fVar13 = local_90;
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,5,2,local_9c[2],local_90,local_8c);
        pvVar7 = __vbaObjSet(&local_6c,pvVar7);
        __vbaLateIdSt(pvVar7,piVar5,uVar11,uVar12,fVar10,fVar13);
        __vbaFreeObj(&local_6c);
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3b0))(piVar8);
        piVar5 = __vbaObjSet(&local_6c,pvVar7);
        iVar3 = (**(code **)(*piVar5 + 0x58))(piVar5,&local_70);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar5,&DAT_11001e7c,0x58);
        }
        piVar5 = local_70;
        local_88 = 9;
        local_80 = local_70;
        local_70 = (int *)0x0;
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,1,9,local_84,piVar5,local_7c);
        pvVar7 = __vbaObjSet(&local_74,pvVar7);
        __vbaLateIdSt(pvVar7,pvVar1,piVar2,ppiVar14,piVar4,piVar15);
        __vbaFreeObjList(2,&local_6c,&local_74);
        __vbaFreeVar(&local_88);
      }
    }
    else {
      *(undefined2 *)(piVar8 + 0x14) = 1;
      local_90 = 2.07392e-43;
      local_9c[1] = 2.8026e-45;
      __vbaVarMove(local_68,local_9c + 1);
      local_90 = 4.06377e-44;
      local_9c[1] = 2.8026e-45;
      __vbaVarMove(local_48,local_9c + 1);
      local_90 = 2.00386e-43;
      local_9c[1] = 2.8026e-45;
      __vbaVarMove(local_28,local_9c + 1);
      local_90 = 0.0;
      local_9c[1] = 2.8026e-45;
      __vbaVarMove(local_58,local_9c + 1);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3cc))(piVar8);
      piVar2 = __vbaObjSet(&local_78,pvVar1);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3bc))(piVar8);
      piVar4 = __vbaObjSet(&local_6c,pvVar1);
      iVar3 = (**(code **)(*piVar4 + 0x58))(piVar4,&local_70);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar4,&DAT_11001e7c,0x58);
      }
      piVar4 = local_70;
      local_70 = (int *)0x0;
      iVar3 = *piVar2;
      pvVar1 = __vbaObjSet(&local_74,piVar4);
      iVar3 = (**(code **)(iVar3 + 0x5c))(piVar2,pvVar1);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e7c,0x5c);
      }
      __vbaFreeObjList(3,&local_6c,&local_74,&local_78);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3c8))(piVar8);
      piVar2 = __vbaObjSet(&local_78,pvVar1);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3b8))(piVar8);
      piVar4 = __vbaObjSet(&local_6c,pvVar1);
      iVar3 = (**(code **)(*piVar4 + 0x58))(piVar4,&local_70);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar4,&DAT_11001e7c,0x58);
      }
      piVar4 = local_70;
      local_70 = (int *)0x0;
      iVar3 = *piVar2;
      pvVar1 = __vbaObjSet(&local_74,piVar4);
      iVar3 = (**(code **)(iVar3 + 0x5c))(piVar2,pvVar1);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e7c,0x5c);
      }
      __vbaFreeObjList(3,&local_6c,&local_74,&local_78);
      iVar3 = __vbaI2Var(local_28);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 4;
      local_9c[1] = 2.8026e-45;
      uVar12 = 2;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,4,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      iVar3 = __vbaI2Var(local_58);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 5;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,5,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3b4))(piVar8);
      piVar2 = __vbaObjSet(&local_6c,pvVar1);
      iVar3 = (**(code **)(*piVar2 + 0x58))(piVar2,&local_70);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e7c,0x58);
      }
      piVar2 = local_70;
      local_88 = 9;
      local_80 = local_70;
      uVar12 = 9;
      uVar11 = 1;
      local_70 = (int *)0x0;
      piVar4 = piVar8;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,1,9,local_84,piVar2,local_7c);
      pvVar1 = __vbaObjSet(&local_74,pvVar1);
      __vbaLateIdSt(pvVar1,piVar4,uVar11,uVar12,local_84,piVar2);
      __vbaFreeObjList(2,&local_6c,&local_74);
      __vbaFreeVar(&local_88);
      piVar8[0xf] = 0;
      local_9c[0] = 0.0;
      (**(code **)(*piVar8 + 0x7dc))(piVar8,local_9c);
    }
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar2 = __vbaObjSet(&local_70,pvVar1);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3cc))(piVar8);
    piVar4 = __vbaObjSet(&local_6c,pvVar1);
    iVar3 = (**(code **)(*piVar4 + 0x70))(piVar4,local_9c);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar4,&DAT_11001e7c,0x70);
    }
    iVar3 = (**(code **)(*piVar2 + 0x74))(piVar2,local_9c[0]);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,0x74);
    }
    __vbaFreeObjList(2,&local_6c,&local_70);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar2 = __vbaObjSet(&local_6c,pvVar1);
    iVar3 = *piVar2;
    fVar10 = __vbaR4Var(local_68);
    iVar3 = (**(code **)(iVar3 + 0x84))(piVar2,fVar10);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,0x84);
    }
    __vbaFreeObj(&local_6c);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar2 = __vbaObjSet(&local_6c,pvVar1);
    iVar3 = *piVar2;
    fVar10 = __vbaR4Var(local_48);
    iVar3 = (**(code **)(iVar3 + 0x8c))(piVar2,fVar10);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,0x8c);
    }
    __vbaFreeObj(&local_6c);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar2 = __vbaObjSet(&local_70,pvVar1);
    iVar3 = (**(code **)(*piVar2 + 0x80))(piVar2,&local_a0);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,0x80);
    }
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3c8))(piVar8);
    piVar2 = __vbaObjSet(&local_74,pvVar1);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar4 = __vbaObjSet(&local_6c,pvVar1);
    iVar3 = (**(code **)(*piVar4 + 0x70))(piVar4,local_9c);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar4,&DAT_11001e8c,0x70);
    }
    if ((in_FPUStatusWord & 0xd) == 0) {
      iVar3 = (**(code **)(*piVar2 + 100))(piVar2,local_a0 + local_9c[0]);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e7c,100);
      }
      __vbaFreeObjList(3,&local_6c,&local_70,&local_74);
      iVar3 = __vbaI2Var(local_68);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 6;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,6,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      iVar3 = __vbaI2Var(local_48);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 7;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,7,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      iVar3 = __vbaI2Var(local_28);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 4;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,4,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      iVar3 = __vbaI2Var(local_58);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 5;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,5,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,local_9c[2],fVar10);
      __vbaFreeObj(&local_6c);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
      piVar2 = __vbaObjSet(&local_74,pvVar1);
      uVar12 = 0;
      iVar3 = *piVar2;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,0xe,0,&DAT_11001e9c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      uVar11 = __vbaLateIdCallLd(&local_88,pvVar1);
      pvVar1 = (void *)__vbaCastObjVar(uVar11,uVar12);
      pvVar1 = __vbaObjSet(&local_70,pvVar1);
      iVar3 = (**(code **)(iVar3 + 100))(piVar2,pvVar1);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,100);
      }
      __vbaFreeObjList(3,&local_6c,&local_70,&local_74);
      __vbaFreeVar(&local_88);
      local_8 = 0;
      __vbaFreeVar(local_28);
      __vbaFreeVar(local_38);
      __vbaFreeVar(local_48);
      __vbaFreeVar(local_58);
                    /* WARNING: Could not recover jumptable at 0x1100eaa4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      __vbaFreeVar(local_68);
      return;
    }
  }
  __vbaFPException();
  return;
}

/* 1100ead0  VB_BluePercentSlider_picSlider_MouseMove  (VB5) */
undefined4
VB_BluePercentSlider_picSlider_MouseMove
          (uint param_1,short *param_2,undefined4 param_3,float *param_4)

{
  int *piVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_22 [10];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_22 + -0xe;
  piVar1 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_110010c8;
  (**(code **)(*piVar1 + 4))(piVar1);
  if (*param_2 == 1) {
    if ((short)piVar1[0x14] == 0) {
      if (102.0 < *param_4) {
        *param_4 = 102.0;
      }
      if (*param_4 < 7.0) {
        *param_4 = 7.0;
      }
    }
    else {
      if ((short)piVar1[0x14] != 1) goto LAB_1100eb92;
      if (146.0 < *param_4) {
        *param_4 = 146.0;
      }
      if (*param_4 <= 20.0) {
        *param_4 = 20.0;
      }
    }
    piVar1[0xf] = (int)*param_4;
    (**(code **)(*piVar1 + 0x7dc))(piVar1,piVar1 + 0xf);
  }
LAB_1100eb92:
  local_8 = 0;
  (**(code **)(*piVar1 + 8))(piVar1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100ebc0  VB_BluePercentSlider_unknown_10  (VB5) */
void __cdecl VB_BluePercentSlider_unknown_10(int *param_1)

{
  void *pvVar1;
  int *piVar2;
  int iVar3;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  undefined4 in_stack_ffffffbc;
  undefined1 auStack_32 [2];
  undefined4 local_24;
  undefined1 *puStack_20;
  undefined1 *local_1c;
  undefined *local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_8;
  
  puStack_20 = &LAB_110012c6;
  local_24 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_24;
  __vbaChkstk();
  local_1c = auStack_32 + 2;
  local_18 = &DAT_110010d0;
  local_14 = 0;
  local_10 = 0;
  local_8 = 2;
  __vbaOnError();
  if (*(short *)((int)param_1 + 0x52) == -1) {
    if ((short)param_1[0x14] == 0) {
      local_8 = 6;
      if ((in_FPUStatusWord & 0xd) != 0) {
LAB_1100ee6b:
        __vbaFPException();
        return;
      }
      __vbaFpI2();
      __vbaChkstk();
      local_24 = in_stack_ffffffbc;
      pvVar1 = (void *)(**(code **)(*param_1 + 0x3d0))();
      pvVar1 = __vbaObjSet(auStack_32 + 10,pvVar1);
      __vbaLateIdSt(pvVar1,in_stack_ffffffbc);
      __vbaFreeObj(auStack_32 + 10);
    }
    else if ((short)param_1[0x14] == 1) {
      local_8 = 8;
      if ((in_FPUStatusWord & 0xd) != 0) goto LAB_1100ee6b;
      __vbaFpI2();
      __vbaChkstk();
      local_24 = in_stack_ffffffbc;
      pvVar1 = (void *)(**(code **)(*param_1 + 0x3d0))();
      pvVar1 = __vbaObjSet(auStack_32 + 10,pvVar1);
      __vbaLateIdSt(pvVar1,in_stack_ffffffbc);
      __vbaFreeObj(auStack_32 + 10);
    }
    local_8 = 10;
    pvVar1 = (void *)(**(code **)(*param_1 + 0x3ac))();
    piVar2 = __vbaObjSet(auStack_32 + 2,pvVar1);
    pvVar1 = (void *)(**(code **)(*param_1 + 0x3d0))(param_1);
    pvVar1 = __vbaObjSet(auStack_32 + 10,pvVar1);
    __vbaLateIdCallLd(auStack_32 + -0xe,pvVar1);
    pvVar1 = (void *)__vbaCastObjVar();
    __vbaObjSet(auStack_32 + 6,pvVar1);
    iVar3 = (**(code **)(*piVar2 + 100))();
    if (iVar3 < 0) {
      __vbaHresultCheckObj();
    }
    __vbaFreeObjList();
    __vbaFreeVar(auStack_32 + -0xe);
    local_8 = 0xb;
    __vbaRaiseEvent();
  }
  return;
}

/* 1100ee70  VB_BluePercentSlider_TheSliderMoves_11  (VB5) */
undefined4 VB_BluePercentSlider_TheSliderMoves_11(int *param_1,undefined2 param_2)

{
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStackY_b4 [128];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_b4 + 0x88;
  local_c = &DAT_11001128;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  *(undefined2 *)((int)param_1 + 0x52) = param_2;
  (**(code **)(*param_1 + 8))(param_1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100eed0  VB_BluePercentSlider_TheSliderMoves_12  (VB5) */
undefined4 VB_BluePercentSlider_TheSliderMoves_12(int *param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStackY_b8 [128];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_b8 + 0x88;
  local_c = &DAT_11001130;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  uVar1 = *(undefined2 *)((int)param_1 + 0x52);
  (**(code **)(*param_1 + 8))(param_1);
  *param_2 = uVar1;
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100ef40  VB_BluePercentSlider_Value_13  (VB5) */
undefined4 VB_BluePercentSlider_Value_13(int *param_1,undefined2 *param_2)

{
  undefined4 uVar1;
  undefined4 *unaff_FS_OFFSET;
  ushort uVar2;
  undefined1 auStackY_bc [128];
  undefined2 local_1c;
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_bc + 0x88;
  local_c = &DAT_11001138;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  local_1c = 0;
  if ((short)param_1[0x14] == 0) {
    uVar2 = 0;
    if ((float)param_1[0xf] <= 7.0) goto LAB_1100f017;
    if (DAT_11012000 != 0) {
      adj_fdiv_m32(0x42be0000);
    }
  }
  else {
    if (((short)param_1[0x14] != 1) || (uVar2 = 0, (float)param_1[0xf] <= 20.0)) goto LAB_1100f017;
    if (DAT_11012000 != 0) {
      adj_fdiv_m32(0x42fc0000);
    }
  }
  if ((uVar2 & 0xd) != 0) {
    uVar1 = __vbaFPException();
    return uVar1;
  }
  local_1c = __vbaFpI2();
LAB_1100f017:
  (**(code **)(*param_1 + 8))(param_1);
  *param_2 = local_1c;
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100f050  VB_BluePercentSlider_Value_14  (VB5) */
undefined4 VB_BluePercentSlider_Value_14(int *param_1,short param_2)

{
  float fVar1;
  undefined4 uVar2;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  undefined1 auStack_3e [34];
  int local_1c;
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined1 *local_c;
  undefined4 local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_3e + -0xe;
  local_c = &LAB_11001140;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  local_1c = 0;
  if ((short)param_1[0x14] == 0) {
    if ((100 < param_2) || (param_2 < 0)) goto LAB_1100f0fb;
    fVar1 = (float)(int)param_2 * 0.95 - -7.0;
  }
  else {
    if ((((short)param_1[0x14] != 1) || (100 < param_2)) || (param_2 < 0)) goto LAB_1100f0fb;
    fVar1 = (float)(int)param_2 * 1.26 - -20.0;
  }
  param_1[0xf] = (int)fVar1;
  if ((in_FPUStatusWord & 0xd) != 0) {
    uVar2 = __vbaFPException();
    return uVar2;
  }
LAB_1100f0fb:
  local_1c = param_1[0xf];
  (**(code **)(*param_1 + 0x7dc))(param_1,&local_1c);
  (**(code **)(*param_1 + 8))(param_1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100f140  VB_BluePercentSlider_UserControl_MouseMove  (VB5) */
void __cdecl VB_BluePercentSlider_UserControl_MouseMove(uint param_1)

{
  void *value;
  int iVar1;
  int *piVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined1 *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar2 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &LAB_11001148;
  (**(code **)(*piVar2 + 4))(piVar2);
  local_1c = 0;
  value = (void *)(**(code **)(*piVar2 + 0x3a8))(piVar2);
  piVar2 = __vbaObjSet(&local_1c,value);
  iVar1 = (**(code **)(*piVar2 + 0x5c))(piVar2,0);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_1c);
  return;
}

/* 1100f200  VB_BluePercentSlider_UserControl_Resize  (VB5) */
void VB_BluePercentSlider_UserControl_Resize(uint param_1)

{
  short sVar1;
  int iVar2;
  void *pvVar3;
  int *piVar4;
  int *piVar5;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  float fVar6;
  undefined4 *puVar7;
  float fVar8;
  undefined1 auStack_a2 [42];
  float local_78;
  float local_74;
  float local_70 [3];
  float local_64;
  undefined4 local_5c [4];
  undefined4 local_4c;
  undefined4 local_48;
  int *local_44;
  undefined4 local_40 [4];
  float local_30;
  undefined4 local_2c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_a2 + -0xe;
  piVar5 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001158;
  (**(code **)(*piVar5 + 4))(piVar5);
  local_40[0] = 0;
  local_44 = (int *)0x0;
  local_48 = 0;
  local_4c = 0;
  local_5c[0] = 0;
  local_70[1] = 0.0;
  local_70[0] = 0.0;
  local_74 = 0.0;
  local_78 = 0.0;
  if (DAT_1101233c == (int *)0x0) {
    __vbaNew2(&DAT_11001e5c,&DAT_1101233c);
  }
  piVar4 = DAT_1101233c;
  iVar2 = (**(code **)(*DAT_1101233c + 0x18))(DAT_1101233c,&local_44);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e4c,0x18);
  }
  piVar4 = local_44;
  iVar2 = (**(code **)(*local_44 + 0x80))(local_44,local_70);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e6c,0x80);
  }
  local_2c = __vbaFpI2();
  __vbaFreeObj(&local_44);
  if (DAT_1101233c == (int *)0x0) {
    __vbaNew2(&DAT_11001e5c,&DAT_1101233c);
  }
  piVar4 = DAT_1101233c;
  iVar2 = (**(code **)(*DAT_1101233c + 0x18))(DAT_1101233c,&local_44);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e4c,0x18);
  }
  piVar4 = local_44;
  iVar2 = (**(code **)(*local_44 + 0x88))(local_44,local_70);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e6c,0x88);
  }
  sVar1 = __vbaFpI2();
  __vbaFreeObj(&local_44);
  if (DAT_11012000 != 0) {
    adj_fdiv_m32(0x41700000,piVar5);
  }
  if ((in_FPUStatusWord & 0xd) == 0) {
    pvVar3 = (void *)(**(code **)(*piVar5 + 0x3ac))();
    piVar4 = __vbaObjSet(&local_44,pvVar3);
    iVar2 = (**(code **)(*piVar4 + 0x88))(piVar4,local_70);
    if (iVar2 < 0) {
      __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e8c,0x88);
    }
    local_30 = local_70[0];
    __vbaFreeObj(&local_44);
    pvVar3 = (void *)(**(code **)(*piVar5 + 0x3cc))(piVar5);
    piVar4 = __vbaObjSet(&local_48,pvVar3);
    iVar2 = (**(code **)(*piVar4 + 0x70))(piVar4,&local_74);
    if (iVar2 < 0) {
      __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e7c,0x70);
    }
    pvVar3 = (void *)(**(code **)(*piVar5 + 0x3ac))(piVar5);
    piVar4 = __vbaObjSet(&local_4c,pvVar3);
    iVar2 = (**(code **)(*piVar4 + 0x80))(piVar4,&local_78);
    if (iVar2 < 0) {
      __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e8c,0x80);
    }
    pvVar3 = (void *)(**(code **)(*piVar5 + 0x3c8))(piVar5);
    piVar4 = __vbaObjSet(&local_44,pvVar3);
    iVar2 = (**(code **)(*piVar4 + 0x70))(piVar4,local_70);
    if (iVar2 < 0) {
      __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e7c,0x70);
    }
    local_70[1] = 5.60519e-45;
    local_64 = local_74 + local_70[0] + local_78;
    if ((in_FPUStatusWord & 0xd) == 0) {
      __vbaVarMove(local_40,local_70 + 1);
      puVar7 = &local_4c;
      __vbaFreeObjList(3,&local_44,&local_48,puVar7);
      local_64 = (float)CONCAT22(local_64._2_2_,(undefined2)local_2c);
      fVar8 = local_30 * (float)(int)sVar1;
      local_70[1] = 2.8026e-45;
      iVar2 = *(int *)piVar5[4];
      if ((in_FPUStatusWord & 0xd) == 0) {
        pvVar3 = __vbaVarMul(local_5c,local_40,local_70 + 1);
        fVar6 = __vbaR4Var(pvVar3);
        iVar2 = (**(code **)(iVar2 + 0x398))(piVar5[4],fVar6,puVar7,fVar8);
        if (iVar2 < 0) {
          __vbaHresultCheckObj(iVar2,piVar5[4],&DAT_11001b6c,0x398);
        }
        local_8 = 0;
                    /* WARNING: Could not recover jumptable at 0x1100f54f. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        __vbaFreeVar(local_40);
        return;
      }
    }
  }
  __vbaFPException();
  return;
}

/* 1100f580  VB_YellowPercentSlider_TheSliderMoves_0  (VB5) */
undefined4 VB_YellowPercentSlider_TheSliderMoves_0(int *param_1,undefined2 param_2)

{
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStackY_b4 [128];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_b4 + 0x88;
  local_c = &DAT_11001168;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  *(undefined2 *)((int)param_1 + 0x52) = param_2;
  (**(code **)(*param_1 + 8))(param_1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100f5e0  VB_YellowPercentSlider_imgScrollleft_Click  (VB5) */
undefined4 VB_YellowPercentSlider_imgScrollleft_Click(uint param_1)

{
  int *piVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_1e [6];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_1e + -0xe;
  piVar1 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001170;
  (**(code **)(*piVar1 + 4))(piVar1);
  __vbaRaiseEvent(piVar1,2,0);
  local_8 = 0;
  (**(code **)(*piVar1 + 8))(piVar1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100f660  VB_YellowPercentSlider_imgScrollleft_MouseDown  (VB5) */
void __cdecl VB_YellowPercentSlider_imgScrollleft_MouseDown(uint param_1)

{
  void *value;
  int iVar1;
  int *piVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar2 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001178;
  (**(code **)(*piVar2 + 4))(piVar2);
  local_1c = 0;
  *(undefined2 *)(piVar2 + 0x15) = 0;
  value = (void *)(**(code **)(*piVar2 + 0x3a8))(piVar2);
  piVar2 = __vbaObjSet(&local_1c,value);
  iVar1 = (**(code **)(*piVar2 + 0x5c))(piVar2,0xffffffff);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_1c);
  return;
}

/* 1100f720  VB_YellowPercentSlider_imgScrollleft_MouseUp  (VB5) */
void __cdecl VB_YellowPercentSlider_imgScrollleft_MouseUp(uint param_1)

{
  void *value;
  int iVar1;
  int *piVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar2 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001188;
  (**(code **)(*piVar2 + 4))(piVar2);
  local_1c = 0;
  value = (void *)(**(code **)(*piVar2 + 0x3a8))(piVar2);
  piVar2 = __vbaObjSet(&local_1c,value);
  iVar1 = (**(code **)(*piVar2 + 0x5c))(piVar2,0);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_1c);
  return;
}

/* 1100f7e0  VB_YellowPercentSlider_imgScrollright_MouseDown  (VB5) */
void __cdecl VB_YellowPercentSlider_imgScrollright_MouseDown(uint param_1)

{
  void *value;
  int *piVar1;
  int iVar2;
  int *piVar3;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar3 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001198;
  (**(code **)(*piVar3 + 4))(piVar3);
  local_1c = 0;
  *(undefined2 *)(piVar3 + 0x15) = 0xffff;
  value = (void *)(**(code **)(*piVar3 + 0x3a8))(piVar3);
  piVar1 = __vbaObjSet(&local_1c,value);
  iVar2 = (**(code **)(*piVar1 + 0x5c))(piVar1,0xffffffff);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar1,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_1c);
  __vbaRaiseEvent(piVar3,2,0);
  return;
}

/* 1100f8b0  VB_YellowPercentSlider_imgScrollright_MouseUp  (VB5) */
void __cdecl VB_YellowPercentSlider_imgScrollright_MouseUp(uint param_1)

{
  void *value;
  int iVar1;
  int *piVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_2a [14];
  undefined4 local_1c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_2a + -0xe;
  piVar2 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_110011a8;
  (**(code **)(*piVar2 + 4))(piVar2);
  local_1c = 0;
  value = (void *)(**(code **)(*piVar2 + 0x3a8))(piVar2);
  piVar2 = __vbaObjSet(&local_1c,value);
  iVar1 = (**(code **)(*piVar2 + 0x5c))(piVar2,0);
  if (iVar1 < 0) {
    __vbaHresultCheckObj(iVar1,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_1c);
  return;
}

/* 1100f970  VB_YellowPercentSlider_picSlider_Click  (VB5) */
undefined4 VB_YellowPercentSlider_picSlider_Click(uint param_1)

{
  int *piVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_1e [6];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_1e + -0xe;
  piVar1 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_110011b8;
  (**(code **)(*piVar1 + 4))(piVar1);
  __vbaRaiseEvent(piVar1,2,0);
  local_8 = 0;
  (**(code **)(*piVar1 + 8))(piVar1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100f9f0  VB_YellowPercentSlider_Timer1_Timer  (VB5) */
undefined4 VB_YellowPercentSlider_Timer1_Timer(uint param_1)

{
  float fVar1;
  undefined4 uVar2;
  int *piVar3;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  undefined1 auStack_26 [10];
  int local_1c;
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_26 + -0xe;
  piVar3 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001218;
  (**(code **)(*piVar3 + 4))(piVar3);
  local_1c = 0;
  if ((short)piVar3[0x15] == 0) {
    fVar1 = (float)piVar3[0xf] - 1.0;
  }
  else {
    fVar1 = (float)piVar3[0xf] - -1.0;
  }
  piVar3[0xf] = (int)fVar1;
  if ((in_FPUStatusWord & 0xd) != 0) {
    uVar2 = __vbaFPException();
    return uVar2;
  }
  if ((short)piVar3[0x14] == 0) {
    if ((float)piVar3[0xf] <= 102.0) {
      if ((float)piVar3[0xf] < 12.0) {
        piVar3[0xf] = 0x41400000;
      }
    }
    else {
      piVar3[0xf] = 0x42cc0000;
    }
  }
  else if ((short)piVar3[0x14] == 1) {
    if ((float)piVar3[0xf] <= 146.0) {
      if ((float)piVar3[0xf] < 20.0) {
        piVar3[0xf] = 0x41a00000;
      }
    }
    else {
      piVar3[0xf] = 0x43120000;
    }
  }
  local_1c = piVar3[0xf];
  (**(code **)(*piVar3 + 0x7d4))(piVar3,&local_1c);
  local_8 = 0;
  (**(code **)(*piVar3 + 8))(piVar3);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100fb10  VB_YellowPercentSlider_TheSliderMoves_8  (VB5) */
undefined4 VB_YellowPercentSlider_TheSliderMoves_8(int *param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStackY_b8 [128];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_b8 + 0x88;
  local_c = &DAT_11001220;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  uVar1 = *(undefined2 *)((int)param_1 + 0x52);
  (**(code **)(*param_1 + 8))(param_1);
  *param_2 = uVar1;
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100fb80  VB_YellowPercentSlider_Value_9  (VB5) */
undefined4 VB_YellowPercentSlider_Value_9(int *param_1,undefined2 *param_2)

{
  undefined4 uVar1;
  undefined4 *unaff_FS_OFFSET;
  ushort uVar2;
  undefined1 auStackY_bc [128];
  undefined2 local_1c;
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStackY_bc + 0x88;
  local_c = &DAT_11001228;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  local_1c = 0;
  if ((short)param_1[0x14] == 0) {
    uVar2 = 0;
    if ((float)param_1[0xf] <= 12.0) goto LAB_1100fc57;
    if (DAT_11012000 != 0) {
      adj_fdiv_m32(0x42b40000);
    }
  }
  else {
    if (((short)param_1[0x14] != 1) || (uVar2 = 0, (float)param_1[0xf] <= 20.0)) goto LAB_1100fc57;
    if (DAT_11012000 != 0) {
      adj_fdiv_m32(0x42fc0000);
    }
  }
  if ((uVar2 & 0xd) != 0) {
    uVar1 = __vbaFPException();
    return uVar1;
  }
  local_1c = __vbaFpI2();
LAB_1100fc57:
  (**(code **)(*param_1 + 8))(param_1);
  *param_2 = local_1c;
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100fc90  VB_YellowPercentSlider_Value_10  (VB5) */
undefined4 VB_YellowPercentSlider_Value_10(int *param_1,short param_2)

{
  float fVar1;
  undefined4 uVar2;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  undefined1 auStack_3e [34];
  int local_1c;
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  undefined4 local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_3e + -0xe;
  local_c = &DAT_11001230;
  local_8 = 0;
  (**(code **)(*param_1 + 4))(param_1);
  local_1c = 0;
  if ((short)param_1[0x14] == 0) {
    if ((100 < param_2) || (param_2 < 0)) goto LAB_1100fd3b;
    fVar1 = (float)(int)param_2 * 0.9 - -12.0;
  }
  else {
    if ((((short)param_1[0x14] != 1) || (100 < param_2)) || (param_2 < 0)) goto LAB_1100fd3b;
    fVar1 = (float)(int)param_2 * 1.26 - -20.0;
  }
  param_1[0xf] = (int)fVar1;
  if ((in_FPUStatusWord & 0xd) != 0) {
    uVar2 = __vbaFPException();
    return uVar2;
  }
LAB_1100fd3b:
  local_1c = param_1[0xf];
  (**(code **)(*param_1 + 0x7d4))(param_1,&local_1c);
  (**(code **)(*param_1 + 8))(param_1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 1100fd80  VB_YellowPercentSlider_UserControl_Initialize  (VB5) */
void VB_YellowPercentSlider_UserControl_Initialize(uint param_1)

{
  void *pvVar1;
  int *piVar2;
  int iVar3;
  int *piVar4;
  int *piVar5;
  int *piVar6;
  void *pvVar7;
  int *piVar8;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  float10 fVar9;
  float fVar10;
  undefined4 uVar11;
  undefined4 uVar12;
  float fVar13;
  int **ppiVar14;
  int *piVar15;
  undefined1 auStack_fa [90];
  float local_a0;
  float local_9c [3];
  float local_90;
  undefined4 local_8c;
  undefined4 local_88;
  undefined4 local_84;
  int *local_80;
  undefined4 local_7c;
  undefined4 local_78;
  undefined4 local_74;
  int *local_70;
  int *local_6c;
  undefined4 local_68 [4];
  undefined4 local_58 [4];
  undefined4 local_48 [4];
  undefined4 local_38 [4];
  undefined4 local_28 [4];
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_fa + -0xe;
  piVar8 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_11001238;
  (**(code **)(*piVar8 + 4))(piVar8);
  local_28[0] = 0;
  local_38[0] = 0;
  local_48[0] = 0;
  local_58[0] = 0;
  local_68[0] = 0;
  local_6c = (int *)0x0;
  local_70 = (int *)0x0;
  local_74 = 0;
  local_78 = 0;
  local_88 = 0;
  local_9c[1] = 0.0;
  local_9c[0] = 0.0;
  local_a0 = 0.0;
  *(undefined2 *)((int)piVar8 + 0x52) = 0xffff;
  pvVar1 = (void *)(**(code **)(*piVar8 + 0x3a8))(piVar8);
  piVar2 = __vbaObjSet(&local_6c,pvVar1);
  iVar3 = (**(code **)(*piVar2 + 0x5c))(piVar2,0);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e2c,0x5c);
  }
  __vbaFreeObj(&local_6c);
  if (DAT_1101233c == (int *)0x0) {
    __vbaNew2(&DAT_11001e5c,&DAT_1101233c);
  }
  piVar2 = DAT_1101233c;
  iVar3 = (**(code **)(*DAT_1101233c + 0x18))(DAT_1101233c,&local_70);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e4c,0x18);
  }
  piVar2 = local_70;
  iVar3 = (**(code **)(*local_70 + 0x80))(local_70,&local_a0);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e6c,0x80);
  }
  if (DAT_1101233c == (int *)0x0) {
    __vbaNew2(&DAT_11001e5c,&DAT_1101233c);
  }
  piVar2 = DAT_1101233c;
  iVar3 = (**(code **)(*DAT_1101233c + 0x18))(DAT_1101233c,&local_6c);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e4c,0x18);
  }
  piVar2 = local_6c;
  iVar3 = (**(code **)(*local_6c + 0x98))(local_6c,local_9c);
  if (iVar3 < 0) {
    __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e6c,0x98);
  }
  if (DAT_11012000 == 0) {
    fVar9 = (float10)local_9c[0] / (float10)local_a0;
  }
  else {
    fVar9 = (float10)adj_fdiv_m32(local_a0);
  }
  local_9c[1] = 5.60519e-45;
  local_90 = (float)fVar9;
  if ((in_FPUStatusWord & 0xd) == 0) {
    __vbaVarMove(local_38,local_9c + 1);
    __vbaFreeObjList(2,&local_6c,&local_70);
    local_90 = 1.12104e-42;
    local_9c[1] = 4.59206e-41;
    iVar3 = __vbaVarTstGt(local_9c + 1,local_38);
    if ((short)iVar3 == 0) {
      local_90 = 1.12104e-42;
      local_9c[1] = 4.59206e-41;
      iVar3 = __vbaVarTstEq(local_9c + 1,local_38);
      if ((short)iVar3 != 0) {
        *(undefined2 *)(piVar8 + 0x14) = 0;
        local_90 = 1.47136e-43;
        local_9c[1] = 2.8026e-45;
        __vbaVarMove(local_68,local_9c + 1);
        local_90 = 3.08286e-44;
        local_9c[1] = 2.8026e-45;
        __vbaVarMove(local_48,local_9c + 1);
        local_90 = 1.47136e-43;
        local_9c[1] = 2.8026e-45;
        __vbaVarMove(local_28,local_9c + 1);
        local_90 = 0.0;
        local_9c[1] = 2.8026e-45;
        __vbaVarMove(local_58,local_9c + 1);
        piVar15 = piVar8;
        pvVar1 = (void *)(**(code **)(*piVar8 + 0x3b0))(piVar8);
        piVar5 = __vbaObjSet(&local_78,pvVar1);
        piVar4 = piVar8;
        pvVar1 = (void *)(**(code **)(*piVar8 + 0x3c4))(piVar8);
        piVar6 = __vbaObjSet(&local_6c,pvVar1);
        ppiVar14 = &local_70;
        piVar2 = piVar6;
        iVar3 = (**(code **)(*piVar6 + 0x58))(piVar6,ppiVar14);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar6,&DAT_11001e7c,0x58);
        }
        piVar6 = local_70;
        local_70 = (int *)0x0;
        iVar3 = *piVar5;
        pvVar1 = __vbaObjSet(&local_74,piVar6);
        iVar3 = (**(code **)(iVar3 + 0x5c))(piVar5,pvVar1);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar5,&DAT_11001e7c,0x5c);
        }
        __vbaFreeObjList(3,&local_6c,&local_74,&local_78);
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3b4))(piVar8);
        piVar5 = __vbaObjSet(&local_78,pvVar7);
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3c0))(piVar8);
        piVar6 = __vbaObjSet(&local_6c,pvVar7);
        iVar3 = (**(code **)(*piVar6 + 0x58))(piVar6,&local_70);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar6,&DAT_11001e7c,0x58);
        }
        piVar6 = local_70;
        local_70 = (int *)0x0;
        iVar3 = *piVar5;
        pvVar7 = __vbaObjSet(&local_74,piVar6);
        iVar3 = (**(code **)(iVar3 + 0x5c))(piVar5,pvVar7);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar5,&DAT_11001e7c,0x5c);
        }
        __vbaFreeObjList(3,&local_6c,&local_74,&local_78);
        iVar3 = __vbaI2Var(local_28);
        local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
        uVar11 = 4;
        local_9c[1] = 2.8026e-45;
        uVar12 = 2;
        piVar5 = piVar8;
        fVar10 = local_9c[2];
        fVar13 = local_90;
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,4,2,local_9c[2],local_90,local_8c);
        pvVar7 = __vbaObjSet(&local_6c,pvVar7);
        __vbaLateIdSt(pvVar7,piVar5,uVar11,uVar12,fVar10,fVar13);
        __vbaFreeObj(&local_6c);
        iVar3 = __vbaI2Var(local_58);
        local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
        uVar11 = 5;
        uVar12 = 2;
        local_9c[1] = 2.8026e-45;
        piVar5 = piVar8;
        fVar10 = local_9c[2];
        fVar13 = local_90;
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,5,2,local_9c[2],local_90,local_8c);
        pvVar7 = __vbaObjSet(&local_6c,pvVar7);
        __vbaLateIdSt(pvVar7,piVar5,uVar11,uVar12,fVar10,fVar13);
        __vbaFreeObj(&local_6c);
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3b8))(piVar8);
        piVar5 = __vbaObjSet(&local_6c,pvVar7);
        iVar3 = (**(code **)(*piVar5 + 0x58))(piVar5,&local_70);
        if (iVar3 < 0) {
          __vbaHresultCheckObj(iVar3,piVar5,&DAT_11001e7c,0x58);
        }
        piVar5 = local_70;
        local_88 = 9;
        local_80 = local_70;
        local_70 = (int *)0x0;
        pvVar7 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,1,9,local_84,piVar5,local_7c);
        pvVar7 = __vbaObjSet(&local_74,pvVar7);
        __vbaLateIdSt(pvVar7,pvVar1,piVar2,ppiVar14,piVar4,piVar15);
        __vbaFreeObjList(2,&local_6c,&local_74);
        __vbaFreeVar(&local_88);
      }
    }
    else {
      *(undefined2 *)(piVar8 + 0x14) = 1;
      local_90 = 2.07392e-43;
      local_9c[1] = 2.8026e-45;
      __vbaVarMove(local_68,local_9c + 1);
      local_90 = 4.06377e-44;
      local_9c[1] = 2.8026e-45;
      __vbaVarMove(local_48,local_9c + 1);
      local_90 = 1.91978e-43;
      local_9c[1] = 2.8026e-45;
      __vbaVarMove(local_28,local_9c + 1);
      local_90 = 0.0;
      local_9c[1] = 2.8026e-45;
      __vbaVarMove(local_58,local_9c + 1);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3b0))(piVar8);
      piVar2 = __vbaObjSet(&local_78,pvVar1);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3cc))(piVar8);
      piVar4 = __vbaObjSet(&local_6c,pvVar1);
      iVar3 = (**(code **)(*piVar4 + 0x58))(piVar4,&local_70);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar4,&DAT_11001e7c,0x58);
      }
      piVar4 = local_70;
      local_70 = (int *)0x0;
      iVar3 = *piVar2;
      pvVar1 = __vbaObjSet(&local_74,piVar4);
      iVar3 = (**(code **)(iVar3 + 0x5c))(piVar2,pvVar1);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e7c,0x5c);
      }
      __vbaFreeObjList(3,&local_6c,&local_74,&local_78);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3b4))(piVar8);
      piVar2 = __vbaObjSet(&local_78,pvVar1);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3c8))(piVar8);
      piVar4 = __vbaObjSet(&local_6c,pvVar1);
      iVar3 = (**(code **)(*piVar4 + 0x58))(piVar4,&local_70);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar4,&DAT_11001e7c,0x58);
      }
      piVar4 = local_70;
      local_70 = (int *)0x0;
      iVar3 = *piVar2;
      pvVar1 = __vbaObjSet(&local_74,piVar4);
      iVar3 = (**(code **)(iVar3 + 0x5c))(piVar2,pvVar1);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e7c,0x5c);
      }
      __vbaFreeObjList(3,&local_6c,&local_74,&local_78);
      iVar3 = __vbaI2Var(local_28);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 4;
      local_9c[1] = 2.8026e-45;
      uVar12 = 2;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,4,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      iVar3 = __vbaI2Var(local_58);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 5;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,5,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3bc))(piVar8);
      piVar2 = __vbaObjSet(&local_6c,pvVar1);
      iVar3 = (**(code **)(*piVar2 + 0x58))(piVar2,&local_70);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e7c,0x58);
      }
      piVar2 = local_70;
      local_88 = 9;
      local_80 = local_70;
      uVar12 = 9;
      uVar11 = 1;
      local_70 = (int *)0x0;
      piVar4 = piVar8;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,1,9,local_84,piVar2,local_7c);
      pvVar1 = __vbaObjSet(&local_74,pvVar1);
      __vbaLateIdSt(pvVar1,piVar4,uVar11,uVar12,local_84,piVar2);
      __vbaFreeObjList(2,&local_6c,&local_74);
      __vbaFreeVar(&local_88);
      piVar8[0xf] = 0;
      local_9c[0] = 0.0;
      (**(code **)(*piVar8 + 0x7d4))(piVar8,local_9c);
    }
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar2 = __vbaObjSet(&local_70,pvVar1);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3b0))(piVar8);
    piVar4 = __vbaObjSet(&local_6c,pvVar1);
    iVar3 = (**(code **)(*piVar4 + 0x70))(piVar4,local_9c);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar4,&DAT_11001e7c,0x70);
    }
    iVar3 = (**(code **)(*piVar2 + 0x74))(piVar2,local_9c[0]);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,0x74);
    }
    __vbaFreeObjList(2,&local_6c,&local_70);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar2 = __vbaObjSet(&local_6c,pvVar1);
    iVar3 = *piVar2;
    fVar10 = __vbaR4Var(local_68);
    iVar3 = (**(code **)(iVar3 + 0x84))(piVar2,fVar10);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,0x84);
    }
    __vbaFreeObj(&local_6c);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar2 = __vbaObjSet(&local_6c,pvVar1);
    iVar3 = *piVar2;
    fVar10 = __vbaR4Var(local_48);
    iVar3 = (**(code **)(iVar3 + 0x8c))(piVar2,fVar10);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,0x8c);
    }
    __vbaFreeObj(&local_6c);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar2 = __vbaObjSet(&local_70,pvVar1);
    iVar3 = (**(code **)(*piVar2 + 0x80))(piVar2,&local_a0);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,0x80);
    }
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3b4))(piVar8);
    piVar2 = __vbaObjSet(&local_74,pvVar1);
    pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
    piVar4 = __vbaObjSet(&local_6c,pvVar1);
    iVar3 = (**(code **)(*piVar4 + 0x70))(piVar4,local_9c);
    if (iVar3 < 0) {
      __vbaHresultCheckObj(iVar3,piVar4,&DAT_11001e8c,0x70);
    }
    if ((in_FPUStatusWord & 0xd) == 0) {
      iVar3 = (**(code **)(*piVar2 + 100))(piVar2,local_a0 + local_9c[0]);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e7c,100);
      }
      __vbaFreeObjList(3,&local_6c,&local_70,&local_74);
      iVar3 = __vbaI2Var(local_68);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 6;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,6,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      iVar3 = __vbaI2Var(local_48);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 7;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,7,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      iVar3 = __vbaI2Var(local_28);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 4;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_9c[2];
      fVar13 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,4,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,fVar10,fVar13);
      __vbaFreeObj(&local_6c);
      iVar3 = __vbaI2Var(local_58);
      local_90 = (float)CONCAT22(local_90._2_2_,(short)iVar3);
      uVar11 = 5;
      uVar12 = 2;
      local_9c[1] = 2.8026e-45;
      piVar2 = piVar8;
      fVar10 = local_90;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,5,2,local_9c[2],local_90,local_8c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      __vbaLateIdSt(pvVar1,piVar2,uVar11,uVar12,local_9c[2],fVar10);
      __vbaFreeObj(&local_6c);
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3ac))(piVar8);
      piVar2 = __vbaObjSet(&local_74,pvVar1);
      uVar12 = 0;
      iVar3 = *piVar2;
      pvVar1 = (void *)(**(code **)(*piVar8 + 0x3d0))(piVar8,0xe,0,&DAT_11001e9c);
      pvVar1 = __vbaObjSet(&local_6c,pvVar1);
      uVar11 = __vbaLateIdCallLd(&local_88,pvVar1);
      pvVar1 = (void *)__vbaCastObjVar(uVar11,uVar12);
      pvVar1 = __vbaObjSet(&local_70,pvVar1);
      iVar3 = (**(code **)(iVar3 + 100))(piVar2,pvVar1);
      if (iVar3 < 0) {
        __vbaHresultCheckObj(iVar3,piVar2,&DAT_11001e8c,100);
      }
      __vbaFreeObjList(3,&local_6c,&local_70,&local_74);
      __vbaFreeVar(&local_88);
      local_8 = 0;
      __vbaFreeVar(local_28);
      __vbaFreeVar(local_38);
      __vbaFreeVar(local_48);
      __vbaFreeVar(local_58);
                    /* WARNING: Could not recover jumptable at 0x11010a74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      __vbaFreeVar(local_68);
      return;
    }
  }
  __vbaFPException();
  return;
}

/* 11010aa0  VB_YellowPercentSlider_unknown_12  (VB5) */
void __cdecl VB_YellowPercentSlider_unknown_12(int *param_1)

{
  void *pvVar1;
  int *piVar2;
  int iVar3;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  undefined4 in_stack_ffffffbc;
  undefined1 auStack_32 [2];
  undefined4 local_24;
  undefined1 *puStack_20;
  undefined1 *local_1c;
  undefined *local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_8;
  
  puStack_20 = &LAB_110012c6;
  local_24 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_24;
  __vbaChkstk();
  local_1c = auStack_32 + 2;
  local_18 = &DAT_11001248;
  local_14 = 0;
  local_10 = 0;
  local_8 = 2;
  __vbaOnError();
  if (*(short *)((int)param_1 + 0x52) == -1) {
    if ((short)param_1[0x14] == 0) {
      local_8 = 6;
      if ((in_FPUStatusWord & 0xd) != 0) {
LAB_11010d4b:
        __vbaFPException();
        return;
      }
      __vbaFpI2();
      __vbaChkstk();
      local_24 = in_stack_ffffffbc;
      pvVar1 = (void *)(**(code **)(*param_1 + 0x3d0))();
      pvVar1 = __vbaObjSet(auStack_32 + 10,pvVar1);
      __vbaLateIdSt(pvVar1,in_stack_ffffffbc);
      __vbaFreeObj(auStack_32 + 10);
    }
    else if ((short)param_1[0x14] == 1) {
      local_8 = 8;
      if ((in_FPUStatusWord & 0xd) != 0) goto LAB_11010d4b;
      __vbaFpI2();
      __vbaChkstk();
      local_24 = in_stack_ffffffbc;
      pvVar1 = (void *)(**(code **)(*param_1 + 0x3d0))();
      pvVar1 = __vbaObjSet(auStack_32 + 10,pvVar1);
      __vbaLateIdSt(pvVar1,in_stack_ffffffbc);
      __vbaFreeObj(auStack_32 + 10);
    }
    local_8 = 10;
    pvVar1 = (void *)(**(code **)(*param_1 + 0x3ac))();
    piVar2 = __vbaObjSet(auStack_32 + 2,pvVar1);
    pvVar1 = (void *)(**(code **)(*param_1 + 0x3d0))(param_1);
    pvVar1 = __vbaObjSet(auStack_32 + 10,pvVar1);
    __vbaLateIdCallLd(auStack_32 + -0xe,pvVar1);
    pvVar1 = (void *)__vbaCastObjVar();
    __vbaObjSet(auStack_32 + 6,pvVar1);
    iVar3 = (**(code **)(*piVar2 + 100))();
    if (iVar3 < 0) {
      __vbaHresultCheckObj();
    }
    __vbaFreeObjList();
    __vbaFreeVar(auStack_32 + -0xe);
    local_8 = 0xb;
    __vbaRaiseEvent();
  }
  return;
}

/* 11010d50  VB_YellowPercentSlider_picSlider_MouseMove  (VB5) */
undefined4
VB_YellowPercentSlider_picSlider_MouseMove
          (uint param_1,short *param_2,undefined4 param_3,float *param_4)

{
  int *piVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined1 auStack_22 [10];
  undefined4 local_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  local_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_18;
  local_10 = auStack_22 + -0xe;
  piVar1 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_110012a0;
  (**(code **)(*piVar1 + 4))(piVar1);
  if (*param_2 == 1) {
    if ((short)piVar1[0x14] == 0) {
      if (102.0 < *param_4) {
        *param_4 = 102.0;
      }
      if (*param_4 < 12.0) {
        *param_4 = 12.0;
      }
    }
    else {
      if ((short)piVar1[0x14] != 1) goto LAB_11010e12;
      if (146.0 < *param_4) {
        *param_4 = 146.0;
      }
      if (*param_4 <= 20.0) {
        *param_4 = 20.0;
      }
    }
    piVar1[0xf] = (int)*param_4;
    (**(code **)(*piVar1 + 0x7d4))(piVar1,piVar1 + 0xf);
  }
LAB_11010e12:
  local_8 = 0;
  (**(code **)(*piVar1 + 8))(piVar1);
  *unaff_FS_OFFSET = local_18;
  return local_8;
}

/* 11010e40  VB_YellowPercentSlider_UserControl_Resize  (VB5) */
void VB_YellowPercentSlider_UserControl_Resize(uint param_1)

{
  short sVar1;
  int iVar2;
  void *pvVar3;
  int *piVar4;
  int *piVar5;
  undefined4 *unaff_FS_OFFSET;
  ushort in_FPUStatusWord;
  float fVar6;
  undefined4 *puVar7;
  float fVar8;
  undefined1 auStack_a2 [42];
  float local_78;
  float local_74;
  float local_70 [3];
  float local_64;
  undefined4 local_5c [4];
  undefined4 local_4c;
  undefined4 local_48;
  int *local_44;
  undefined4 local_40 [4];
  float local_30;
  undefined4 local_2c;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *local_10;
  undefined *local_c;
  uint local_8;
  
  puStack_14 = &LAB_110012c6;
  uStack_18 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_18;
  local_10 = auStack_a2 + -0xe;
  piVar5 = (int *)(param_1 & 0xfffffffe);
  local_8 = param_1 & 1;
  local_c = &DAT_110012a8;
  (**(code **)(*piVar5 + 4))(piVar5);
  local_40[0] = 0;
  local_44 = (int *)0x0;
  local_48 = 0;
  local_4c = 0;
  local_5c[0] = 0;
  local_70[1] = 0.0;
  local_70[0] = 0.0;
  local_74 = 0.0;
  local_78 = 0.0;
  if (DAT_1101233c == (int *)0x0) {
    __vbaNew2(&DAT_11001e5c,&DAT_1101233c);
  }
  piVar4 = DAT_1101233c;
  iVar2 = (**(code **)(*DAT_1101233c + 0x18))(DAT_1101233c,&local_44);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e4c,0x18);
  }
  piVar4 = local_44;
  iVar2 = (**(code **)(*local_44 + 0x80))(local_44,local_70);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e6c,0x80);
  }
  local_2c = __vbaFpI2();
  __vbaFreeObj(&local_44);
  if (DAT_1101233c == (int *)0x0) {
    __vbaNew2(&DAT_11001e5c,&DAT_1101233c);
  }
  piVar4 = DAT_1101233c;
  iVar2 = (**(code **)(*DAT_1101233c + 0x18))(DAT_1101233c,&local_44);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e4c,0x18);
  }
  piVar4 = local_44;
  iVar2 = (**(code **)(*local_44 + 0x88))(local_44,local_70);
  if (iVar2 < 0) {
    __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e6c,0x88);
  }
  sVar1 = __vbaFpI2();
  __vbaFreeObj(&local_44);
  if (DAT_11012000 != 0) {
    adj_fdiv_m32(0x41700000,piVar5);
  }
  if ((in_FPUStatusWord & 0xd) == 0) {
    pvVar3 = (void *)(**(code **)(*piVar5 + 0x3ac))();
    piVar4 = __vbaObjSet(&local_44,pvVar3);
    iVar2 = (**(code **)(*piVar4 + 0x88))(piVar4,local_70);
    if (iVar2 < 0) {
      __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e8c,0x88);
    }
    local_30 = local_70[0];
    __vbaFreeObj(&local_44);
    pvVar3 = (void *)(**(code **)(*piVar5 + 0x3b0))(piVar5);
    piVar4 = __vbaObjSet(&local_48,pvVar3);
    iVar2 = (**(code **)(*piVar4 + 0x70))(piVar4,&local_74);
    if (iVar2 < 0) {
      __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e7c,0x70);
    }
    pvVar3 = (void *)(**(code **)(*piVar5 + 0x3ac))(piVar5);
    piVar4 = __vbaObjSet(&local_4c,pvVar3);
    iVar2 = (**(code **)(*piVar4 + 0x80))(piVar4,&local_78);
    if (iVar2 < 0) {
      __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e8c,0x80);
    }
    pvVar3 = (void *)(**(code **)(*piVar5 + 0x3b4))(piVar5);
    piVar4 = __vbaObjSet(&local_44,pvVar3);
    iVar2 = (**(code **)(*piVar4 + 0x70))(piVar4,local_70);
    if (iVar2 < 0) {
      __vbaHresultCheckObj(iVar2,piVar4,&DAT_11001e7c,0x70);
    }
    local_70[1] = 5.60519e-45;
    local_64 = local_74 + local_70[0] + local_78;
    if ((in_FPUStatusWord & 0xd) == 0) {
      __vbaVarMove(local_40,local_70 + 1);
      puVar7 = &local_4c;
      __vbaFreeObjList(3,&local_44,&local_48,puVar7);
      local_64 = (float)CONCAT22(local_64._2_2_,(undefined2)local_2c);
      fVar8 = local_30 * (float)(int)sVar1;
      local_70[1] = 2.8026e-45;
      iVar2 = *(int *)piVar5[4];
      if ((in_FPUStatusWord & 0xd) == 0) {
        pvVar3 = __vbaVarMul(local_5c,local_40,local_70 + 1);
        fVar6 = __vbaR4Var(pvVar3);
        iVar2 = (**(code **)(iVar2 + 0x398))(piVar5[4],fVar6,puVar7,fVar8);
        if (iVar2 < 0) {
          __vbaHresultCheckObj(iVar2,piVar5[4],&DAT_11002008,0x398);
        }
        local_8 = 0;
                    /* WARNING: Could not recover jumptable at 0x1101118f. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        __vbaFreeVar(local_40);
        return;
      }
    }
  }
  __vbaFPException();
  return;
}
