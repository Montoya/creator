/* mciwndx.ocx | Opening film control and MCI window
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 10001000  FUN_10001000  (function table) */
undefined4 * FUN_10001000(void)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000105b;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = (undefined4 *)Ordinal_729(0x100);
  local_8 = 0;
  puVar2 = (undefined4 *)0x0;
  if (puVar1 != (undefined4 *)0x0) {
    puVar2 = FUN_10001290(puVar1);
  }
  *unaff_FS_OFFSET = local_10;
  return puVar2;
}

/* 10001070  FUN_10001070  (function table) */
undefined * FUN_10001070(void)

{
  return Ordinal_1647_exref;
}

/* 10001080  thunk_FUN_10001090  (function table) */
/* Forwarding thunk. See assembly. */

/* 10001090  FUN_10001090  (analyzer) */
void FUN_10001090(void)

{
  Ordinal_265(&PTR_s_CMCIWndXPPGRuntime_10008058);
  return;
}

/* 100010a0  FUN_100010a0  (function table) */
undefined ** FUN_100010a0(void)

{
  return &PTR_s_CMCIWndXPPGRuntime_10008058;
}

/* 100010b0  FUN_100010b0  (function table) */
undefined * FUN_100010b0(void)

{
  return Ordinal_5748_exref;
}

/* 100010c0  FUN_100010c0  (function table) */
undefined ** FUN_100010c0(void)

{
  return &PTR_FUN_10006000;
}

/* 100010d0  FUN_100010d0  (function table) */
void FUN_100010d0(void)

{
  FUN_100010e0();
  FUN_100011c0();
  return;
}

/* 100010e0  FUN_100010e0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100010e0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001138;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_403(&DAT_10006040,&PTR_s_CMCIWndXPPGRuntime_10008058,0,"MCIWndX.MCIWndXPropPage.2");
  _DAT_10008400 = &PTR_Ordinal_3202_10006050;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001150  FUN_10001150  (function table) */
void * __thiscall FUN_10001150(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_1000119f;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_100011a9();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 100011a9  FUN_100011a9  (analyzer) */
void FUN_100011a9(void)

{
  Ordinal_651();
  return;
}

/* 100011c0  FUN_100011c0  (analyzer) */
void FUN_100011c0(void)

{
  _atexit(FUN_100011d0);
  return;
}

/* 100011d0  FUN_100011d0  (code operand) */
void FUN_100011d0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001211;
  *unaff_FS_OFFSET = &local_10;
  if ((DAT_100083f8 & 1) == 0) {
    local_8 = 0xffffffff;
    DAT_100083f8 = DAT_100083f8 | 1;
    FUN_1000121b();
  }
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 1000121b  FUN_1000121b  (analyzer) */
void FUN_1000121b(void)

{
  Ordinal_651();
  return;
}

/* 10001230  FUN_10001230  (function table) */
undefined4 FUN_10001230(undefined4 *param_1)

{
  *param_1 = 0xbee1e401;
  param_1[1] = 0x11cf0404;
  param_1[2] = 0xaa0076b1;
  param_1[3] = 0x3dd96000;
  return 0;
}

/* 10001260  FUN_10001260  (function table) */
void __thiscall FUN_10001260(void *this,int param_1)

{
  int iVar1;
  
  if (param_1 == 0) {
    Ordinal_1084((int)this + 0x28,0);
    return;
  }
  iVar1 = Ordinal_1035((int)this + 0x28,0x65);
  Ordinal_1073(*(undefined4 *)(iVar1 + 8));
  return;
}

/* 10001290  FUN_10001290  (analyzer) */
undefined4 * __fastcall FUN_10001290(undefined4 *param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_100012ec;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_406(0xc9,0x65);
  *param_1 = &PTR_FUN_100060b8;
  param_1[0x3e] = 0;
  param_1[0x3f] = 0;
  *unaff_FS_OFFSET = local_10;
  return param_1;
}

/* 10001300  FUN_10001300  (function table) */
void * __thiscall FUN_10001300(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_1000134f;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10001359();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10001359  FUN_10001359  (analyzer) */
void FUN_10001359(void)

{
  Ordinal_654();
  return;
}

/* 10001370  FUN_10001370  (function table) */
void __thiscall FUN_10001370(void *this,undefined4 param_1)

{
  undefined4 *puVar1;
  
  Ordinal_1975(param_1,0xc9,(int)this + 0xd8,s_ErrorDlg_100080f0);
  Ordinal_2007(param_1,0xc9,(int)this + 0xd8);
  Ordinal_1975(param_1,0xca,(int)this + 0xdc,s_WantExtendedMode_100080dc);
  Ordinal_2007(param_1,0xca,(int)this + 0xdc);
  Ordinal_1975(param_1,0xd3,(int)this + 0xe0,s_Repeat_100080d4);
  Ordinal_2007(param_1,0xd3,(int)this + 0xe0);
  Ordinal_1989(param_1,0xd5,(int)this + 0xe4,s_Speed_100080cc);
  puVar1 = (undefined4 *)((int)this + 0xe8);
  Ordinal_2064(param_1,0xd5,(int)this + 0xe4);
  Ordinal_1991(param_1,0xd7,puVar1,s_Volume_100080c4);
  Ordinal_2066(param_1,0xd7,puVar1);
  Ordinal_2002(param_1,*puVar1,0,1000);
  Ordinal_1989(param_1,0xd6,(int)this + 0xec,s_TimerFreq_100080b8);
  Ordinal_2064(param_1,0xd6,(int)this + 0xec);
  Ordinal_1975(param_1,0xcb,(int)this + 0xf0,s_WantPosEvent_100080a8);
  Ordinal_2007(param_1,0xcb,(int)this + 0xf0);
  Ordinal_1989(param_1,0xd8,(int)this + 0xf4,&DAT_100080a0);
  Ordinal_2064(param_1,0xd8,(int)this + 0xf4);
  Ordinal_1975(param_1,0xcc,(int)this + 0xf8,s_WantExtendedError_1000808c);
  Ordinal_2007(param_1,0xcc,(int)this + 0xf8);
  Ordinal_1975(param_1,0xd9,(int)this + 0xfc,s_DefaultContextMenuEnabled_10008070);
  Ordinal_2007(param_1,0xd9,(int)this + 0xfc);
  Ordinal_1986(param_1);
  return;
}

/* 10001500  FUN_10001500  (function table) */
void FUN_10001500(void)

{
  return;
}

/* 10001520  FUN_10001520  (function table) */
void FUN_10001520(void)

{
  return;
}

/* 10001530  FUN_10001530  (function table) */
void FUN_10001530(void)

{
  return;
}

/* 10001540  FUN_10001540  (function table) */
void __fastcall FUN_10001540(int param_1)

{
  EnableWindow(*(HWND *)(param_1 + 0x20),0);
  return;
}

/* 10001550  FUN_10001550  (function table) */
void __fastcall FUN_10001550(int param_1)

{
  EnableWindow(*(HWND *)(param_1 + 0x20),1);
  return;
}

/* 10001560  FUN_10001560  (function table) */
void FUN_10001560(void)

{
  FUN_10001570();
  FUN_100015f0();
  return;
}

/* 10001570  FUN_10001570  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10001570(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_100015d5;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_504(0);
  _DAT_10008450 = &PTR_Ordinal_3192_100061b8;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100015f0  FUN_100015f0  (analyzer) */
void FUN_100015f0(void)

{
  _atexit(FUN_10001600);
  return;
}

/* 10001600  FUN_10001600  (code operand) */
void FUN_10001600(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001631;
  local_8 = 0xffffffff;
  *unaff_FS_OFFSET = &local_10;
  FUN_1000163b();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 1000163b  FUN_1000163b  (analyzer) */
void FUN_1000163b(void)

{
  FUN_10001650();
  return;
}

/* 10001650  FUN_10001650  (analyzer) */
void FUN_10001650(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001687;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10001691();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001691  FUN_10001691  (analyzer) */
void FUN_10001691(void)

{
  Ordinal_721();
  return;
}

/* 100016a0  FUN_100016a0  (function table) */
void * __thiscall FUN_100016a0(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_100016ef;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_100016f9();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 100016f9  FUN_100016f9  (analyzer) */
void FUN_100016f9(void)

{
  FUN_10001650();
  return;
}

/* 10001710  FUN_10001710  (function table) */
void * __thiscall FUN_10001710(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_1000175f;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10001769();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10001769  FUN_10001769  (analyzer) */
void FUN_10001769(void)

{
  Ordinal_721();
  return;
}

/* 10001780  Ordinal_3458  (function table) */
/* Forwarding thunk. See assembly. */

/* 10001790  Ordinal_2389  (function table) */
/* Forwarding thunk. See assembly. */

/* 100017a0  DllRegisterServer  (analyzer) */
undefined4 DllRegisterServer(void)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
                    /* 0x17a0  3  DllRegisterServer */
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001831;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100047aa();
  uVar2 = Ordinal_1097(puVar1);
  local_8 = 0;
  iVar3 = Ordinal_1035(&DAT_100061a0,0,0,puVar1,uVar2);
  iVar3 = Ordinal_1075(*(undefined4 *)(iVar3 + 8));
  if (iVar3 == 0) {
    local_8 = 0xffffffff;
    FUN_1000183b();
    uVar2 = 0x80040200;
  }
  else {
    iVar3 = Ordinal_5630(1);
    local_8 = 0xffffffff;
    if (iVar3 == 0) {
      FUN_1000183b();
      uVar2 = 0x80040201;
    }
    else {
      FUN_1000183b();
      uVar2 = 0;
    }
  }
  *unaff_FS_OFFSET = local_10;
  return uVar2;
}

/* 1000183b  FUN_1000183b  (analyzer) */
void FUN_1000183b(void)

{
  Ordinal_532();
  return;
}

/* 10001850  DllUnregisterServer  (analyzer) */
undefined4 DllUnregisterServer(void)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
                    /* 0x1850  4  DllUnregisterServer */
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_100018d4;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100047aa();
  uVar2 = Ordinal_1097(puVar1);
  local_8 = 0;
  iVar3 = Ordinal_1085(&DAT_100061a0,puVar1,uVar2);
  if (iVar3 == 0) {
    local_8 = 0xffffffff;
    FUN_100018de();
    uVar2 = 0x80040200;
  }
  else {
    iVar3 = Ordinal_5630(0);
    local_8 = 0xffffffff;
    if (iVar3 == 0) {
      FUN_100018de();
      uVar2 = 0x80040201;
    }
    else {
      FUN_100018de();
      uVar2 = 0;
    }
  }
  *unaff_FS_OFFSET = local_10;
  return uVar2;
}

/* 100018de  FUN_100018de  (analyzer) */
void FUN_100018de(void)

{
  Ordinal_532();
  return;
}

/* 100018f0  FUN_100018f0  (function table) */
undefined4 * FUN_100018f0(void)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000194b;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = (undefined4 *)Ordinal_729(0xf8);
  local_8 = 0;
  puVar2 = (undefined4 *)0x0;
  if (puVar1 != (undefined4 *)0x0) {
    puVar2 = FUN_10001b80(puVar1);
  }
  *unaff_FS_OFFSET = local_10;
  return puVar2;
}

/* 10001960  FUN_10001960  (function table) */
undefined * FUN_10001960(void)

{
  return Ordinal_1647_exref;
}

/* 10001970  thunk_FUN_10001980  (function table) */
/* Forwarding thunk. See assembly. */

/* 10001980  FUN_10001980  (analyzer) */
void FUN_10001980(void)

{
  Ordinal_265(&PTR_s_CMCIWndXPPGDesign_10008110);
  return;
}

/* 10001990  FUN_10001990  (function table) */
undefined ** FUN_10001990(void)

{
  return &PTR_s_CMCIWndXPPGDesign_10008110;
}

/* 100019a0  FUN_100019a0  (function table) */
undefined * FUN_100019a0(void)

{
  return Ordinal_5748_exref;
}

/* 100019b0  FUN_100019b0  (function table) */
undefined ** FUN_100019b0(void)

{
  return &PTR_FUN_100062f8;
}

/* 100019c0  FUN_100019c0  (function table) */
void FUN_100019c0(void)

{
  FUN_100019d0();
  FUN_10001ab0();
  return;
}

/* 100019d0  FUN_100019d0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100019d0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001a28;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_403(&DAT_10006350,&PTR_s_CMCIWndXPPGDesign_10008110,0,"MCIWNDX.MCIWndXPropPage.1");
  _DAT_10008520 = &PTR_Ordinal_3202_10006360;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001a40  FUN_10001a40  (function table) */
void * __thiscall FUN_10001a40(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001a8f;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10001a99();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10001a99  FUN_10001a99  (analyzer) */
void FUN_10001a99(void)

{
  Ordinal_651();
  return;
}

/* 10001ab0  FUN_10001ab0  (analyzer) */
void FUN_10001ab0(void)

{
  _atexit(FUN_10001ac0);
  return;
}

/* 10001ac0  FUN_10001ac0  (code operand) */
void FUN_10001ac0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001b01;
  *unaff_FS_OFFSET = &local_10;
  if ((DAT_10008518 & 1) == 0) {
    local_8 = 0xffffffff;
    DAT_10008518 = DAT_10008518 | 1;
    FUN_10001b0b();
  }
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001b0b  FUN_10001b0b  (analyzer) */
void FUN_10001b0b(void)

{
  Ordinal_651();
  return;
}

/* 10001b20  FUN_10001b20  (function table) */
undefined4 FUN_10001b20(undefined4 *param_1)

{
  *param_1 = 0x288f1524;
  param_1[1] = 0x11cefac4;
  param_1[2] = 0xaa006fb1;
  param_1[3] = 0x3dd96000;
  return 0;
}

/* 10001b50  FUN_10001b50  (function table) */
void __thiscall FUN_10001b50(void *this,int param_1)

{
  int iVar1;
  
  if (param_1 == 0) {
    Ordinal_1084((int)this + 0x28,0);
    return;
  }
  iVar1 = Ordinal_1035((int)this + 0x28,2);
  Ordinal_1073(*(undefined4 *)(iVar1 + 8));
  return;
}

/* 10001b80  FUN_10001b80  (analyzer) */
undefined4 * __fastcall FUN_10001b80(undefined4 *param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001bfd;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_406(100,100);
  local_8 = 0;
  Ordinal_486();
  *param_1 = &PTR_FUN_100063c8;
  param_1[0x3d] = 0xffffffff;
  param_1[0x3c] = 0;
  *unaff_FS_OFFSET = local_10;
  return param_1;
}

/* 10001c10  FUN_10001c10  (function table) */
void * __thiscall FUN_10001c10(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001c7a;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0;
  FUN_10001c6c();
  local_8 = 0xffffffff;
  FUN_10001c84();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10001c6c  FUN_10001c6c  (analyzer) */
void FUN_10001c6c(void)

{
  Ordinal_706();
  return;
}

/* 10001c84  FUN_10001c84  (analyzer) */
void FUN_10001c84(void)

{
  Ordinal_654();
  return;
}

/* 10001c90  FUN_10001c90  (function table) */
void __thiscall FUN_10001c90(void *this,undefined4 param_1)

{
  Ordinal_1975(param_1,0xce,(int)this + 0xd8,s_AutosizeMovie_10008170);
  Ordinal_2007(param_1,0xce,(int)this + 0xd8);
  Ordinal_1975(param_1,0xcc,(int)this + 0xdc,s_AutosizeWindow_10008160);
  Ordinal_2007(param_1,0xcc,(int)this + 0xdc);
  Ordinal_1995(param_1,0xcd,(int)this + 0xe0,s_Filename_10008154);
  Ordinal_2072(param_1,0xcd,(int)this + 0xe0);
  Ordinal_1975(param_1,0xd0,(int)this + 0xe4,&DAT_1000814c);
  Ordinal_2007(param_1,0xd0,(int)this + 0xe4);
  Ordinal_1975(param_1,0xcf,(int)this + 0xe8,s_Playbar_10008144);
  Ordinal_2007(param_1,0xcf,(int)this + 0xe8);
  Ordinal_1975(param_1,0xd1,(int)this + 0xec,s_Record_1000813c);
  Ordinal_2007(param_1,0xd1,(int)this + 0xec);
  Ordinal_1975(param_1,0xd7,(int)this + 0xf0,s_Enabled_10008134);
  Ordinal_2007(param_1,0xd7,(int)this + 0xf0);
  Ordinal_1989(param_1,0xd8,(int)this + 0xf4,s_BorderStyle_10008128);
  Ordinal_2004(param_1,0xd8,(int)this + 0xf4);
  Ordinal_1986(param_1);
  return;
}

/* 10001dc0  FUN_10001dc0  (function table) */
void FUN_10001dc0(void)

{
  char cVar1;
  bool bVar2;
  LPSTR lpString2;
  BOOL BVar3;
  DWORD DVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  code *pcVar9;
  undefined4 uVar10;
  LPSTR pCVar11;
  CHAR *pCVar12;
  char *pcVar13;
  HINSTANCE *ppHVar14;
  char *pcVar15;
  LPSTR *ppCVar16;
  CHAR *pCVar17;
  char *pcVar18;
  UINT UVar19;
  HINSTANCE *ppHVar20;
  int iVar21;
  undefined4 uStack_3f0;
  LPCSTR local_3ec [4];
  undefined4 uStack_3dc;
  undefined4 uStack_3d8;
  undefined4 uStack_3d4;
  CHAR *pCStack_3d0;
  CHAR *pCStack_3cc;
  undefined4 uStack_3c8;
  undefined2 uStack_3c4;
  undefined2 uStack_3c2;
  undefined4 uStack_3c0;
  undefined4 uStack_3bc;
  undefined4 uStack_3b8;
  CHAR aCStack_3b0 [12];
  tagOFNA tStack_3a4;
  CHAR CStack_331;
  undefined4 uStack_330;
  LPSTR apCStack_324 [62];
  CHAR aCStack_22c [20];
  CHAR local_218;
  CHAR aCStack_217 [119];
  _OSVERSIONINFOA a_Stack_1a0 [2];
  
  uStack_3f0 = (CHAR *)CONCAT22((undefined2)DAT_100081d0,(undefined2)uStack_3f0);
  ppHVar20 = &tStack_3a4.hInstance;
  iVar21 = 0x80;
  pCVar12 = &local_218;
  for (iVar5 = 0x20; iVar5 != 0; iVar5 = iVar5 + -1) {
    pCVar12[0] = '\0';
    pCVar12[1] = '\0';
    pCVar12[2] = '\0';
    pCVar12[3] = '\0';
    pCVar12 = pCVar12 + 4;
  }
  ppHVar14 = &tStack_3a4.hInstance;
  UVar19 = 200;
  iVar5 = Ordinal_1035();
  iVar5 = LoadStringA(*(HINSTANCE *)(iVar5 + 8),UVar19,(LPSTR)ppHVar14,iVar21);
  if (iVar5 == 0) {
    Ordinal_3714(s_Unable_to_load_resource_string_100081a8,s_Error_100081c8,0x30);
    return;
  }
  lstrcpyA(&local_218,(LPCSTR)&tStack_3a4.hInstance);
  ppHVar14 = &tStack_3a4.hInstance;
  for (iVar5 = 0x20; iVar5 != 0; iVar5 = iVar5 + -1) {
    *ppHVar14 = (HINSTANCE)0x0;
    ppHVar14 = ppHVar14 + 1;
  }
  GetProfileStringA(s_MCI_Extensions_10008198,(LPCSTR)0x0,(LPCSTR)((int)&uStack_3f0 + 2),
                    (LPSTR)&tStack_3a4.hInstance,0x80);
  if ((char)tStack_3a4.hInstance == '\0') {
    pcVar9 = lstrcatA_exref;
    pCVar11 = apCStack_324[2];
  }
  else {
    iVar5 = lstrlenA(&local_218);
    pcVar9 = lstrcatA_exref;
    pCVar11 = aCStack_217 + iVar5;
    while ((char)tStack_3a4.hInstance != '\0') {
      lstrcatA(pCVar11,&DAT_10008194);
      lpString2 = CharLowerA((LPSTR)ppHVar20);
      lstrcatA(pCVar11,lpString2);
      iVar5 = lstrlenA((LPCSTR)ppHVar20);
      ppHVar20 = (HINSTANCE *)((int)ppHVar20 + iVar5 + 1);
      if (*(char *)ppHVar20 == '\0') break;
      lstrcatA(pCVar11,&DAT_10008190);
      tStack_3a4.hInstance._0_1_ = *(char *)ppHVar20;
    }
    iVar5 = lstrlenA(pCVar11);
    pCVar11 = pCVar11 + iVar5 + 1;
  }
  ppHVar20 = &tStack_3a4.hInstance;
  iVar21 = 0x80;
  UVar19 = 0xc9;
  iVar5 = Ordinal_1035();
  iVar5 = LoadStringA(*(HINSTANCE *)(iVar5 + 8),UVar19,(LPSTR)ppHVar20,iVar21);
  if (iVar5 == 0) {
    Ordinal_3714(s_Unable_to_load_resource_string_100081a8,s_Error_100081c8,0x30);
    return;
  }
  lstrcpyA(pCVar11,(LPCSTR)&tStack_3a4.hInstance);
  iVar5 = lstrlenA(pCVar11);
  uVar6 = 0xffffffff;
  pcVar13 = (char *)&DAT_100081d0;
  do {
    pcVar18 = pcVar13;
    if (uVar6 == 0) break;
    uVar6 = uVar6 - 1;
    pcVar18 = pcVar13 + 1;
    cVar1 = *pcVar13;
    pcVar13 = pcVar18;
  } while (cVar1 != '\0');
  uVar6 = ~uVar6;
  iVar21 = -1;
  pcVar13 = pCVar11 + iVar5;
  do {
    pcVar15 = pcVar13;
    if (iVar21 == 0) break;
    iVar21 = iVar21 + -1;
    pcVar15 = pcVar13 + 1;
    cVar1 = *pcVar13;
    pcVar13 = pcVar15;
  } while (cVar1 != '\0');
  pcVar13 = pcVar18 + -uVar6;
  pcVar18 = pcVar15 + -1;
  for (uVar7 = uVar6 >> 2; uVar7 != 0; uVar7 = uVar7 - 1) {
    *(undefined4 *)pcVar18 = *(undefined4 *)pcVar13;
    pcVar13 = pcVar13 + 4;
    pcVar18 = pcVar18 + 4;
  }
  for (uVar6 = uVar6 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
    *pcVar18 = *pcVar13;
    pcVar13 = pcVar13 + 1;
    pcVar18 = pcVar18 + 1;
  }
  (*pcVar9)(pCVar11 + iVar5 + 1,&DAT_1000818c);
  uVar10 = 0x201804;
  a_Stack_1a0[0].dwOSVersionInfoSize = 0x94;
  BVar3 = GetVersionExA(a_Stack_1a0);
  if ((BVar3 != 0) && (3 < a_Stack_1a0[0].dwMajorVersion)) {
    uVar10 = 0x281804;
  }
  ppCVar16 = apCStack_324;
  for (iVar5 = 0x41; iVar5 != 0; iVar5 = iVar5 + -1) {
    *ppCVar16 = (LPSTR)0x0;
    ppCVar16 = ppCVar16 + 1;
  }
  Ordinal_2713(0xcd,apCStack_324,0x104);
  DVar4 = GetFileAttributesA((LPCSTR)&uStack_330);
  if ((DVar4 & 0x10) == 0) {
    uVar6 = lstrlenA((LPCSTR)&uStack_330);
    pCVar12 = a_Stack_1a0[0].szCSDVersion + 0x74;
    for (iVar5 = 0x40; iVar5 != 0; iVar5 = iVar5 + -1) {
      pCVar12[0] = '\0';
      pCVar12[1] = '\0';
      pCVar12[2] = '\0';
      pCVar12[3] = '\0';
      pCVar12 = pCVar12 + 4;
    }
    pCVar12[0] = '\0';
    pCVar12[1] = '\0';
    pCVar12[2] = '\0';
    for (uVar7 = uVar6; (uVar7 != 0 && (*(char *)((int)apCStack_324 + (uVar7 - 0xc)) != '\\'));
        uVar7 = uVar7 - 1) {
    }
    if (uVar7 != 0) {
      pCVar12 = (CHAR *)&uStack_330;
      pCVar17 = a_Stack_1a0[0].szCSDVersion + 0x74;
      for (uVar8 = uVar7 >> 2; uVar8 != 0; uVar8 = uVar8 - 1) {
        *(undefined4 *)pCVar17 = *(undefined4 *)pCVar12;
        pCVar12 = pCVar12 + 4;
        pCVar17 = pCVar17 + 4;
      }
      for (uVar8 = uVar7 & 3; uVar8 != 0; uVar8 = uVar8 - 1) {
        *pCVar17 = *pCVar12;
        pCVar12 = pCVar12 + 1;
        pCVar17 = pCVar17 + 1;
      }
      memmove(&uStack_330,(void *)((int)apCStack_324 + (uVar7 - 0xb)),(uVar6 - uVar7) - 1);
      *(undefined1 *)((int)apCStack_324 + (uVar6 - uVar7) + -0xd) = 0;
    }
  }
  else if (DVar4 == 0xffffffff) {
    a_Stack_1a0[0].szCSDVersion[0x74] = '\0';
    uStack_330._0_1_ = '\0';
  }
  else {
    lstrcpyA(a_Stack_1a0[0].szCSDVersion + 0x74,(LPCSTR)&uStack_330);
    uStack_330._0_1_ = '\0';
  }
  pCVar12 = aCStack_3b0;
  iVar21 = 0x80;
  UVar19 = 0xca;
  iVar5 = Ordinal_1035();
  iVar5 = LoadStringA(*(HINSTANCE *)(iVar5 + 8),UVar19,pCVar12,iVar21);
  if (iVar5 == 0) {
    uVar6 = 0xffffffff;
    pcVar13 = s_Select_file_10008180;
    do {
      pcVar18 = pcVar13;
      if (uVar6 == 0) break;
      uVar6 = uVar6 - 1;
      pcVar18 = pcVar13 + 1;
      cVar1 = *pcVar13;
      pcVar13 = pcVar18;
    } while (cVar1 != '\0');
    uVar6 = ~uVar6;
    pcVar13 = pcVar18 + -uVar6;
    pcVar18 = aCStack_3b0;
    for (uVar7 = uVar6 >> 2; uVar7 != 0; uVar7 = uVar7 - 1) {
      *(undefined4 *)pcVar18 = *(undefined4 *)pcVar13;
      pcVar13 = pcVar13 + 4;
      pcVar18 = pcVar18 + 4;
    }
    for (uVar6 = uVar6 & 3; uVar6 != 0; uVar6 = uVar6 - 1) {
      *pcVar18 = *pcVar13;
      pcVar13 = pcVar13 + 1;
      pcVar18 = pcVar18 + 1;
    }
  }
  bVar2 = false;
  do {
    pCVar12 = aCStack_3b0 + -0x4c;
    for (iVar5 = 0x13; iVar5 != 0; iVar5 = iVar5 + -1) {
      pCVar12[0] = '\0';
      pCVar12[1] = '\0';
      pCVar12[2] = '\0';
      pCVar12[3] = '\0';
      pCVar12 = pCVar12 + 4;
    }
    uStack_3f0 = aCStack_22c;
    local_3ec[3] = (LPCSTR)&uStack_330;
    local_3ec[0] = (LPCSTR)0x0;
    uStack_3c4 = 0;
    pCStack_3cc = aCStack_3b0;
    uStack_3c2 = 0;
    local_3ec[1] = (LPCSTR)0x0;
    uStack_3d8 = 0;
    uStack_3d4 = 0;
    uStack_3c0 = 0;
    uStack_3bc = 0;
    uStack_3b8 = 0;
    local_3ec[2] = (LPCSTR)0x1;
    uStack_3dc = 0x104;
    pCStack_3d0 = a_Stack_1a0[0].szCSDVersion + 0x74;
    uStack_3c8 = uVar10;
    BVar3 = GetOpenFileNameA((LPOPENFILENAMEA)(aCStack_3b0 + -0x4c));
    if (BVar3 == 0) {
LAB_10002168:
      bVar2 = true;
    }
    else {
      DVar4 = GetFileAttributesA(local_3ec[3]);
      if (((DVar4 & 0x10) == 0) && (DVar4 != 0xffffffff)) {
        Ordinal_5275(0xcd,local_3ec[3]);
        goto LAB_10002168;
      }
    }
    if (bVar2) {
      return;
    }
  } while( true );
}

/* 100021c0  FUN_100021c0  (code operand) */
LRESULT FUN_100021c0(HWND param_1,uint param_2,WPARAM param_3,LPARAM param_4)

{
  LRESULT LVar1;
  HWND pHVar2;
  LONG LVar3;
  BOOL BVar4;
  uint Msg;
  WPARAM wParam;
  LPARAM lParam;
  
  if (param_2 < 0x204) {
    if (param_2 < 0x201) {
      if (param_2 == 0x10) {
        SetWindowLongA(param_1,-4,(LONG)DAT_10008514);
        LVar1 = CallWindowProcA(DAT_10008514,param_1,0x10,param_3,param_4);
        return LVar1;
      }
      goto LAB_100021ed;
    }
  }
  else {
    if (0x209 < param_2) {
      if (param_2 == 0x3cb) {
        pHVar2 = GetParent(param_1);
        PostMessageA(pHVar2,param_2,param_3,param_4);
        return 0;
      }
      goto LAB_100021ed;
    }
    if (param_2 < 0x207) {
      if ((0x203 < param_2) && (param_2 < 0x207)) {
        LVar3 = GetWindowLongA(param_1,-0x15);
        if (LVar3 == 0) {
          pHVar2 = GetParent(param_1);
          BVar4 = PostMessageA(pHVar2,param_2,param_3,param_4);
          return BVar4;
        }
        LVar1 = CallWindowProcA(DAT_10008514,param_1,param_2,param_3,param_4);
        return LVar1;
      }
      goto LAB_100021ed;
    }
  }
  Msg = param_2;
  wParam = param_3;
  lParam = param_4;
  pHVar2 = GetParent(param_1);
  PostMessageA(pHVar2,Msg,wParam,lParam);
LAB_100021ed:
  LVar1 = CallWindowProcA(DAT_10008514,param_1,param_2,param_3,param_4);
  return LVar1;
}

/* 10002300  FUN_10002300  (function table) */
undefined4 * FUN_10002300(void)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000235b;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = (undefined4 *)Ordinal_729(0x260);
  local_8 = 0;
  puVar2 = (undefined4 *)0x0;
  if (puVar1 != (undefined4 *)0x0) {
    puVar2 = FUN_100026f0(puVar1);
  }
  *unaff_FS_OFFSET = local_10;
  return puVar2;
}

/* 10002370  FUN_10002370  (function table) */
undefined * FUN_10002370(void)

{
  return Ordinal_1633_exref;
}

/* 10002380  thunk_FUN_10002390  (function table) */
/* Forwarding thunk. See assembly. */

/* 10002390  FUN_10002390  (analyzer) */
void FUN_10002390(void)

{
  Ordinal_265(&PTR_s_CMCIWndXCtrl_10008328);
  return;
}

/* 100023a0  FUN_100023a0  (function table) */
undefined ** FUN_100023a0(void)

{
  return &PTR_s_CMCIWndXCtrl_10008328;
}

/* 100023b0  FUN_100023b0  (function table) */
undefined * FUN_100023b0(void)

{
  return Ordinal_3738_exref;
}

/* 100023c0  FUN_100023c0  (function table) */
undefined ** FUN_100023c0(void)

{
  return &PTR_FUN_100064b0;
}

/* 100023d0  FUN_100023d0  (function table) */
undefined * FUN_100023d0(void)

{
  return Ordinal_2176_exref;
}

/* 100023e0  FUN_100023e0  (function table) */
undefined ** FUN_100023e0(void)

{
  return &PTR_FUN_100066e0;
}

/* 100023f0  FUN_100023f0  (function table) */
undefined * FUN_100023f0(void)

{
  return &DAT_10008348;
}

/* 10002400  thunk_FUN_10002410  (function table) */
/* Forwarding thunk. See assembly. */

/* 10002410  FUN_10002410  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10002410(void)

{
  _DAT_1000834c = &DAT_10006b90;
  _DAT_10008348 = Ordinal_2358_exref;
  return;
}

/* 10002430  FUN_10002430  (function table) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * FUN_10002430(int *param_1)

{
  if (DAT_10008350 == -1) {
    DAT_10008350 = 2;
    _DAT_100085c8 = 0x288f1524;
    DAT_100085cc = 0x11cefac4;
    DAT_100085d0 = 0xaa006fb1;
    DAT_100085d4 = 0x3dd96000;
    DAT_100085d8 = 0xbee1e401;
    DAT_100085dc = 0x11cf0404;
    DAT_100085e0 = 0xaa0076b1;
    DAT_100085e4 = 0x3dd96000;
  }
  *param_1 = DAT_10008350;
  return &DAT_100085c8;
}

/* 100024a0  FUN_100024a0  (function table) */
void FUN_100024a0(void)

{
  FUN_100024b0();
  FUN_10002590();
  return;
}

/* 100024b0  FUN_100024b0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100024b0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10002508;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_403(&DAT_10006c78,&PTR_s_CMCIWndXCtrl_10008328,0,"MCIWNDX.MCIWndXCtrl.1");
  _DAT_10008578 = &PTR_Ordinal_3202_10006ca8;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10002520  FUN_10002520  (function table) */
void * __thiscall FUN_10002520(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_1000256f;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10002579();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10002579  FUN_10002579  (analyzer) */
void FUN_10002579(void)

{
  Ordinal_651();
  return;
}

/* 10002590  FUN_10002590  (analyzer) */
void FUN_10002590(void)

{
  _atexit(FUN_100025a0);
  return;
}

/* 100025a0  FUN_100025a0  (code operand) */
void FUN_100025a0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_100025e1;
  *unaff_FS_OFFSET = &local_10;
  if ((DAT_10008570 & 1) == 0) {
    local_8 = 0xffffffff;
    DAT_10008570 = DAT_10008570 | 1;
    FUN_100025eb();
  }
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100025eb  FUN_100025eb  (analyzer) */
void FUN_100025eb(void)

{
  Ordinal_651();
  return;
}

/* 10002600  FUN_10002600  (function table) */
undefined4 FUN_10002600(undefined4 *param_1)

{
  *param_1 = 0x288f1523;
  param_1[1] = 0x11cefac4;
  param_1[2] = 0xaa006fb1;
  param_1[3] = 0x3dd96000;
  return 0;
}

/* 10002630  FUN_10002630  (function table) */
undefined4 FUN_10002630(void)

{
  return 1;
}

/* 10002640  FUN_10002640  (function table) */
void FUN_10002640(LCID param_1,ITypeLib **param_2)

{
  LoadRegTypeLib((GUID *)&DAT_100061a0,1,0,param_1,param_2);
  return;
}

/* 10002670  FUN_10002670  (function table) */
void FUN_10002670(void)

{
  Ordinal_1043(&DAT_100061a0);
  return;
}

/* 10002680  FUN_10002680  (function table) */
undefined4 FUN_10002680(void)

{
  return 1;
}

/* 10002690  FUN_10002690  (function table) */
undefined4 FUN_10002690(void)

{
  return 0x20191;
}

/* 100026a0  FUN_100026a0  (function table) */
void __thiscall FUN_100026a0(void *this,int param_1)

{
  uint in_EAX;
  int iVar1;
  
  if (param_1 == 0) {
    Ordinal_1084((int)this + 0x28,*(undefined4 *)((int)this + 0x40));
    return;
  }
  iVar1 = Ordinal_1035((int)this + 0x28,*(undefined4 *)((int)this + 0x40),1,1,0,0x20191,
                       &DAT_100061a0,1,in_EAX & 0xffff0000);
  Ordinal_1071(*(undefined4 *)(iVar1 + 8));
  return;
}

/* 100026f0  FUN_100026f0  (analyzer) */
undefined4 * __fastcall FUN_100026f0(undefined4 *param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_100027c9;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_381();
  local_8 = 0;
  Ordinal_486();
  local_8._0_1_ = 1;
  Ordinal_486();
  local_8._0_1_ = 2;
  Ordinal_486();
  local_8 = CONCAT31(local_8._1_3_,3);
  param_1[0x85] = 0;
  param_1[0x90] = 0;
  param_1[0x91] = 0;
  param_1[0x93] = 1;
  param_1[0x94] = 1;
  *param_1 = &PTR_FUN_10006d10;
  Ordinal_3452(&DAT_10006c88,&DAT_10006c98);
  *unaff_FS_OFFSET = local_10;
  return param_1;
}

/* 100027e0  FUN_100027e0  (function table) */
undefined4 * __thiscall FUN_100027e0(void *this,byte param_1)

{
  FUN_10002800(this);
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  return this;
}

/* 10002800  FUN_10002800  (analyzer) */
void __fastcall FUN_10002800(undefined4 *param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  int local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_1000288d;
  *param_1 = &PTR_FUN_10006d10;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 2;
  FUN_10002863();
  local_8._0_1_ = 1;
  FUN_10002871();
  local_8 = (uint)local_8._1_3_ << 8;
  FUN_1000287f();
  local_8 = 0xffffffff;
  FUN_10002897();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10002863  FUN_10002863  (analyzer) */
void FUN_10002863(void)

{
  Ordinal_706();
  return;
}

/* 10002871  FUN_10002871  (analyzer) */
void FUN_10002871(void)

{
  Ordinal_706();
  return;
}

/* 1000287f  FUN_1000287f  (analyzer) */
void FUN_1000287f(void)

{
  Ordinal_706();
  return;
}

/* 10002897  FUN_10002897  (analyzer) */
void FUN_10002897(void)

{
  Ordinal_632();
  return;
}

/* 100028a0  FUN_100028a0  (function table) */
void __thiscall FUN_100028a0(void *this,int *param_1,RECT *param_2,RECT *param_3)

{
  int iVar1;
  undefined4 uVar2;
  COLORREF color;
  HBRUSH pHVar3;
  int *piVar4;
  int iVar5;
  undefined4 *unaff_FS_OFFSET;
  LONG local_30;
  LONG local_2c;
  LONG local_28;
  LONG local_24;
  undefined **local_20;
  HBRUSH local_1c;
  uint local_18;
  void *local_14;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10002a49;
  *unaff_FS_OFFSET = &local_10;
  local_14 = this;
  if (*(int *)((int)this + 0x248) == 0) {
    local_1c = (HBRUSH)0x0;
    local_20 = &PTR_Ordinal_3112_10006ec0;
    local_8 = 2;
    uVar2 = Ordinal_1390(0);
    color = Ordinal_5568(uVar2);
    pHVar3 = CreateSolidBrush(color);
    Ordinal_1426(pHVar3);
    FillRect((HDC)param_1[1],param_2,local_1c);
    piVar4 = (int *)Ordinal_1391(&local_24);
    local_8._1_3_ = (undefined3)((uint)local_8 >> 8);
    local_8._0_1_ = 2;
    local_18 = (uint)(*(int *)(*piVar4 + -8) != 0);
    FUN_10002a31();
    if (local_18 != 0) {
      iVar1 = *param_1;
      iVar5 = (**(code **)(iVar1 + 0x2c))(0xd);
      if (iVar5 == 0) {
        uVar2 = 0;
      }
      else {
        uVar2 = *(undefined4 *)(iVar5 + 4);
      }
      uVar2 = Ordinal_5121(param_1[1],uVar2);
      Ordinal_1391(&local_18);
      local_8._0_1_ = 4;
      local_30 = param_2->left;
      local_2c = param_2->top;
      local_28 = param_2->right;
      local_24 = param_2->bottom;
      (**(code **)(iVar1 + 0x70))(local_18,*(undefined4 *)(local_18 - 8),&local_30,0);
      (**(code **)(iVar1 + 0x30))(uVar2);
      local_8 = CONCAT31(local_8._1_3_,2);
      FUN_10002a29();
    }
    local_8 = 0xffffffff;
    FUN_10002a53();
  }
  if (*(HWND *)((int)local_14 + 0x244) != (HWND)0x0) {
    InvalidateRect(*(HWND *)((int)local_14 + 0x244),param_3,0);
    UpdateWindow(*(HWND *)((int)local_14 + 0x244));
  }
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10002a29  FUN_10002a29  (analyzer) */
void FUN_10002a29(void)

{
  Ordinal_706();
  return;
}

/* 10002a31  FUN_10002a31  (analyzer) */
void FUN_10002a31(void)

{
  Ordinal_706();
  return;
}

/* 10002a53  FUN_10002a53  (analyzer) */
void FUN_10002a53(void)

{
  int unaff_EBP;
  
  FUN_100043a0((undefined4 *)(unaff_EBP + -0x1c));
  return;
}

/* 10002a60  FUN_10002a60  (function table) */
void __thiscall FUN_10002a60(void *this,undefined4 param_1)

{
  undefined4 uVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10002cec;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_2378((int)this + 0x48,0x10000,1);
  Ordinal_2223(param_1);
  Ordinal_4724(param_1,s_AutosizeMovie_10008170,(int)this + 0x224,1);
  Ordinal_4724(param_1,s_AutosizeWindow_10008160,(int)this + 0x220,1);
  Ordinal_4724(param_1,s_DefaultContextMenuEnabled_10008070,(int)this + 0x228,1);
  Ordinal_4724(param_1,s_ErrorDlg_100080f0,(int)this + 0x238,0);
  uVar1 = Ordinal_483(&DAT_1000835c);
  local_8 = 0;
  Ordinal_4742(param_1,s_Filename_10008154,(int)this + 0x208,uVar1);
  local_8 = 0xffffffff;
  FUN_10002cf6();
  Ordinal_4724(param_1,&DAT_1000814c,(int)this + 0x230,1);
  Ordinal_4724(param_1,s_Playbar_10008144,(int)this + 0x22c,1);
  Ordinal_4724(param_1,s_Record_1000813c,(int)this + 0x234,1);
  Ordinal_4724(param_1,s_Repeat_100080d4,(int)this + 0x23c,1);
  Ordinal_4736(param_1,s_Speed_100080cc,(int)this + 0x214,1000);
  uVar1 = Ordinal_483(&DAT_1000835c);
  local_8 = 1;
  Ordinal_4742(param_1,s_TimeFormat_10008284,(int)this + 0x20c,uVar1);
  local_8 = 0xffffffff;
  FUN_10002ce4();
  Ordinal_4740(param_1,s_TimerFreq_100080b8,(int)this + 0x21e,500);
  Ordinal_4736(param_1,s_Volume_100080c4,(int)this + 0x218,1000);
  Ordinal_4724(param_1,s_WantExtendedError_1000808c,(int)this + 600,0);
  Ordinal_4724(param_1,s_WantExtendedMode_100080dc,(int)this + 0x254,0);
  Ordinal_4724(param_1,s_WantPosEvent_100080a8,(int)this + 0x25c,1);
  Ordinal_4740(param_1,&DAT_100080a0,(int)this + 0x21c,100);
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10002ce4  FUN_10002ce4  (analyzer) */
void FUN_10002ce4(void)

{
  Ordinal_706();
  return;
}

/* 10002cf6  FUN_10002cf6  (analyzer) */
void FUN_10002cf6(void)

{
  Ordinal_706();
  return;
}

/* 10002d00  FUN_10002d00  (function table) */
void FUN_10002d00(void)

{
  Ordinal_4403();
  Ordinal_762(&DAT_1000835c);
  return;
}

/* 10002d20  AboutBox  (ActiveX dispatch) */
void __thiscall AboutBox(void *this)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10002d77;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_315(1,0);
  local_8 = 0;
  Ordinal_2199();
  local_8 = 0xffffffff;
  FUN_10002d6f();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10002d6f  FUN_10002d6f  (analyzer) */
void FUN_10002d6f(void)

{
  Ordinal_570();
  return;
}

/* 10002d90  FUN_10002d90  (function table) */
void FUN_10002d90(int param_1)

{
  *(uint *)(param_1 + 0x20) = *(uint *)(param_1 + 0x20) | 0x800000;
  Ordinal_4677(param_1);
  return;
}

/* 10002db0  FUN_10002db0  (function table) */
void __fastcall FUN_10002db0(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = Ordinal_1400();
  *(undefined4 *)(param_1 + 0x248) = uVar1;
  return;
}

/* 10002dc0  GetAutosizeMovie  (ActiveX dispatch) */
int __thiscall GetAutosizeMovie(void *this)

{
  uint uVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(int *)((int)this + 0x224);
  }
  uVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x488,0,0);
  return (uint)((uVar1 & 4) == 0);
}

/* 10002e00  SetAutosizeMovie  (ActiveX dispatch) */
void __thiscall SetAutosizeMovie(void *this,int value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(int *)((int)this + 0x224) = value;
    Ordinal_1456(4);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x487,4,-(uint)(value == 0) & 4);
  return;
}

/* 10002e50  GetAutosizeWindow  (ActiveX dispatch) */
int __thiscall GetAutosizeWindow(void *this)

{
  uint uVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(int *)((int)this + 0x220);
  }
  uVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x488,0,0);
  return ~uVar1 & 1;
}

/* 10002e80  SetAutosizeWindow  (ActiveX dispatch) */
void __thiscall SetAutosizeWindow(void *this,int value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(int *)((int)this + 0x220) = value;
    Ordinal_1456(5);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x487,1,(uint)(value == 0));
  return;
}

/* 10002ed0  SetCommand  (ActiveX dispatch) */
void __thiscall SetCommand(void *this,byte *value)

{
  if (((*(int *)((int)this + 0x248) != 0) && (value != (byte *)0x0)) && (*value != 0)) {
    SendMessageA(*(HWND *)((int)this + 0x244),0x465,0,(LPARAM)value);
  }
  return;
}

/* 10002f00  GetCommandReturn  (ActiveX dispatch) */
ushort * __thiscall GetCommandReturn(void *this)

{
  BSTR pOVar1;
  CHAR local_168 [120];
  WCHAR local_f0 [120];
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return (ushort *)0x0;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x48a,0x78,(LPARAM)local_168);
  MultiByteToWideChar(0,1,local_168,-1,local_f0,0x78);
  pOVar1 = SysAllocString(local_f0);
  return (ushort *)pOVar1;
}

/* 10002f60  GetDefaultContextMenuEnabled  (ActiveX dispatch) */
int __thiscall GetDefaultContextMenuEnabled(void *this)

{
  return *(int *)((int)this + 0x228);
}

/* 10002f70  SetDefaultContextMenuEnabled  (ActiveX dispatch) */
void __thiscall SetDefaultContextMenuEnabled(void *this,int value)

{
  *(int *)((int)this + 0x228) = value;
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_1456(0x1f);
    Ordinal_5341(1);
    return;
  }
  SetWindowLongA(*(HWND *)((int)this + 0x244),-0x15,value);
  return;
}

/* 10002fb0  GetDevice  (ActiveX dispatch) */
ushort * __thiscall GetDevice(void *this)

{
  LRESULT LVar1;
  BSTR pOVar2;
  CHAR local_3c [20];
  WCHAR local_28 [20];
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return (ushort *)0x0;
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x47d,0x14,(LPARAM)local_3c);
  if (LVar1 == 0) {
    MultiByteToWideChar(0,1,local_3c,-1,local_28,0x14);
    pOVar2 = SysAllocString(local_28);
    return (ushort *)pOVar2;
  }
  return (ushort *)0x0;
}

/* 10003020  GetDeviceID  (ActiveX dispatch) */
int __thiscall GetDeviceID(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
  }
  if (*(HWND *)((int)this + 0x244) == (HWND)0x0) {
    return 0;
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x464,0,0);
  return LVar1;
}

/* 10003060  EditCopy  (ActiveX dispatch) */
void __thiscall EditCopy(void *this)

{
  SendMessageA(*(HWND *)((int)this + 0x244),0x111,0x70,0);
  return;
}

/* 10003080  GetEnd  (ActiveX dispatch) */
int __thiscall GetEnd(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return 0;
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x469,0,0);
  return LVar1;
}

/* 100030b0  GetError  (ActiveX dispatch) */
int __thiscall GetError(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return 0;
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x480,0,0);
  return LVar1;
}

/* 100030e0  GetErrorDlg  (ActiveX dispatch) */
int __thiscall GetErrorDlg(void *this)

{
  uint uVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(int *)((int)this + 0x238);
  }
  uVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x488,0,0);
  return (uint)((uVar1 & 0x4000) == 0);
}

/* 10003120  SetErrorDlg  (ActiveX dispatch) */
void __thiscall SetErrorDlg(void *this,int value)

{
  undefined4 unaff_retaddr;
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_1456(0xc);
    *(undefined4 *)((int)this + 0x238) = unaff_retaddr;
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x487,0x4000,-(uint)(value == 0) & 0x2000);
  return;
}

/* 10003180  GetErrorString  (ActiveX dispatch) */
ushort * __thiscall GetErrorString(void *this)

{
  BSTR pOVar1;
  CHAR local_168 [120];
  WCHAR aWStack_f0 [120];
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
  }
  if (*(HWND *)((int)this + 0x244) == (HWND)0x0) {
    return (ushort *)0x0;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x480,0x78,(LPARAM)local_168);
  MultiByteToWideChar(0,1,local_168,-1,aWStack_f0,0x78);
  pOVar1 = SysAllocString(aWStack_f0);
  return (ushort *)pOVar1;
}

/* 100031f0  GetFilename  (ActiveX dispatch) */
ushort * __thiscall GetFilename(void *this)

{
  BSTR pOVar1;
  ushort *puVar2;
  CHAR local_30c [260];
  WCHAR local_208 [260];
  
  if (*(int *)((int)this + 0x248) == 0) {
    puVar2 = (ushort *)Ordinal_1387();
    return puVar2;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x47c,0x104,(LPARAM)local_30c);
  MultiByteToWideChar(0,1,local_30c,-1,local_208,0x104);
  pOVar1 = SysAllocString(local_208);
  return (ushort *)pOVar1;
}

/* 10003260  SetFilename  (ActiveX dispatch) */
void __thiscall SetFilename(void *this,byte *value)

{
  int iVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_762();
    Ordinal_5341(1);
    Ordinal_1456(0xe);
  }
  else {
    iVar1 = lstrlenA((LPCSTR)value);
    if (0 < iVar1) {
      iVar1 = lstrcmpA((LPCSTR)value,&DAT_10008360);
      if (iVar1 == 0) {
        SendMessageA(*(HWND *)((int)this + 0x244),0x499,0,-1);
        return;
      }
      SendMessageA(*(HWND *)((int)this + 0x244),0x499,0,(LPARAM)value);
      return;
    }
  }
  return;
}

/* 100032f0  GetLength  (ActiveX dispatch) */
int __thiscall GetLength(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return 0;
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x468,0,0);
  return LVar1;
}

/* 10003320  GetMenu  (ActiveX dispatch) */
int __thiscall GetMenu(void *this)

{
  uint uVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(int *)((int)this + 0x230);
  }
  uVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x488,0,0);
  return (uint)((uVar1 & 8) == 0);
}

/* 10003360  SetMenu  (ActiveX dispatch) */
void __thiscall SetMenu(void *this,int value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(int *)((int)this + 0x230) = value;
    Ordinal_1456(0x10);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x487,8,-(uint)(value == 0) & 8);
  return;
}

/* 100033b0  GetMode  (ActiveX dispatch) */
ushort * __thiscall GetMode(void *this)

{
  BSTR pOVar1;
  CHAR local_98 [52];
  WCHAR local_64 [50];
  
  if (*(int *)((int)this + 0x248) == 0) {
    return (ushort *)0x0;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x46a,0x32,(LPARAM)local_98);
  MultiByteToWideChar(0,1,local_98,-1,local_64,0x32);
  pOVar1 = SysAllocString(local_64);
  return (ushort *)pOVar1;
}

/* 10003410  SetNewDevice  (ActiveX dispatch) */
void __thiscall SetNewDevice(void *this,byte *value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_5352();
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x486,0,(LPARAM)value);
  return;
}

/* 10003440  GetPlaybar  (ActiveX dispatch) */
int __thiscall GetPlaybar(void *this)

{
  uint uVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(int *)((int)this + 0x22c);
  }
  uVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x488,0,0);
  return (uint)((uVar1 & 2) == 0);
}

/* 10003480  SetPlaybar  (ActiveX dispatch) */
void __thiscall SetPlaybar(void *this,int value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(int *)((int)this + 0x22c) = value;
    Ordinal_1456(0x13);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x487,2,-(uint)(value == 0) & 2);
  return;
}

/* 100034d0  GetPosition  (ActiveX dispatch) */
int __thiscall GetPosition(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return 0;
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x466,0,0);
  return LVar1;
}

/* 10003500  SetPosition  (ActiveX dispatch) */
void __thiscall SetPosition(void *this,int value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_5352();
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x807,0,value);
  return;
}

/* 10003530  GetPositionString  (ActiveX dispatch) */
ushort * __thiscall GetPositionString(void *this)

{
  BSTR pOVar1;
  CHAR local_78 [40];
  WCHAR local_50 [40];
  
  if (*(int *)((int)this + 0x248) == 0) {
    return (ushort *)0x0;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x466,0x28,(LPARAM)local_78);
  MultiByteToWideChar(0,1,local_78,-1,local_50,0x28);
  pOVar1 = SysAllocString(local_50);
  return (ushort *)pOVar1;
}

/* 10003590  GetRecord  (ActiveX dispatch) */
int __thiscall GetRecord(void *this)

{
  uint uVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(int *)((int)this + 0x234);
  }
  uVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x488,0,0);
  return uVar1 & 0x2000;
}

/* 100035c0  SetRecord  (ActiveX dispatch) */
void __thiscall SetRecord(void *this,int value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(int *)((int)this + 0x234) = value;
    Ordinal_1456(0x16);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x487,0x2000,(value == 0) - 1 & 0x2000);
  return;
}

/* 10003620  GetRepeat  (ActiveX dispatch) */
int __thiscall GetRepeat(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(int *)((int)this + 0x23c);
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x473,0,0);
  return LVar1;
}

/* 10003650  SetRepeat  (ActiveX dispatch) */
void __thiscall SetRepeat(void *this,int value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(int *)((int)this + 0x23c) = value;
    Ordinal_1456(0x17);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x472,0,value);
  return;
}

/* 100036a0  GetSpeed  (ActiveX dispatch) */
int __thiscall GetSpeed(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(int *)((int)this + 0x214);
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x471,0,0);
  return LVar1;
}

/* 100036d0  SetSpeed  (ActiveX dispatch) */
void __thiscall SetSpeed(void *this,int value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(int *)((int)this + 0x214) = value;
    Ordinal_1456(0x18);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x470,0,value);
  return;
}

/* 10003720  GetStart  (ActiveX dispatch) */
int __thiscall GetStart(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return 0;
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x467,0,0);
  return LVar1;
}

/* 10003750  GetTimeFormat  (ActiveX dispatch) */
ushort * __thiscall GetTimeFormat(void *this)

{
  BSTR pOVar1;
  CHAR local_78 [40];
  WCHAR local_50 [40];
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return (ushort *)0x0;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x478,0x28,(LPARAM)local_78);
  MultiByteToWideChar(0,1,local_78,-1,local_50,0x28);
  pOVar1 = SysAllocString(local_50);
  return (ushort *)pOVar1;
}

/* 100037b0  SetTimeFormat  (ActiveX dispatch) */
void __thiscall SetTimeFormat(void *this,byte *value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_762();
    Ordinal_1456(0x1a);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x477,0,(LPARAM)value);
  return;
}

/* 10003800  GetTimerFreq  (ActiveX dispatch) */
short __thiscall GetTimerFreq(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(short *)((int)this + 0x21e);
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x485,0,0);
  return (short)LVar1;
}

/* 10003830  SetTimerFreq  (ActiveX dispatch) */
void __thiscall SetTimerFreq(void *this,short value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(short *)((int)this + 0x21e) = value;
    Ordinal_1456(0x1b);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x483,(int)value,0);
  return;
}

/* 10003880  GetVolume  (ActiveX dispatch) */
int __thiscall GetVolume(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(int *)((int)this + 0x218);
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x46f,0,0);
  return LVar1;
}

/* 100038b0  SetVolume  (ActiveX dispatch) */
void __thiscall SetVolume(void *this,int value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(int *)((int)this + 0x218) = value;
    Ordinal_1456(0x1c);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x46e,0,value);
  return;
}

/* 10003900  ChangedWantExtendedError  (ActiveX dispatch) */
void __thiscall ChangedWantExtendedError(void *this)

{
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_5341(1);
  }
  return;
}

/* 10003920  ChangedWantExtendedMode  (ActiveX dispatch) */
void __thiscall ChangedWantExtendedMode(void *this)

{
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_5341(1);
  }
  return;
}

/* 10003940  ChangedWantPosEvent  (ActiveX dispatch) */
void __thiscall ChangedWantPosEvent(void *this)

{
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_5341(1);
  }
  return;
}

/* 10003960  GetZoom  (ActiveX dispatch) */
short __thiscall GetZoom(void *this)

{
  LRESULT LVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    return *(short *)((int)this + 0x21c);
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x46d,0,0);
  return (short)LVar1;
}

/* 10003990  SetZoom  (ActiveX dispatch) */
void __thiscall SetZoom(void *this,short value)

{
  if (*(int *)((int)this + 0x248) == 0) {
    *(short *)((int)this + 0x21c) = value;
    Ordinal_1456(0x1d);
    Ordinal_5341(1);
    return;
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x46c,0,(int)value);
  return;
}

/* 100039e0  GethMCIWnd  (ActiveX dispatch) */
int __thiscall GethMCIWnd(void *this)

{
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return 0;
  }
  return *(int *)((int)this + 0x244);
}

/* 10003a00  GethWnd  (ActiveX dispatch) */
int __thiscall GethWnd(void *this)

{
  int iVar1;
  
  if (*(int *)((int)this + 0x248) == 0) {
    Ordinal_3010();
    return 0;
  }
  iVar1 = Ordinal_2815();
  return iVar1;
}

/* 10003a20  FUN_10003a20  (function table) */
undefined4 __thiscall FUN_10003a20(void *this,undefined4 param_1)

{
  Ordinal_2451(this,4,&DAT_10008324,param_1);
  return 0;
}

/* 10003a40  FUN_10003a40  (function table) */
undefined4 __thiscall FUN_10003a40(void *this,undefined4 param_1,undefined4 param_2)

{
  Ordinal_2451(this,9,&DAT_1000831c,param_1,param_2);
  return 0;
}

/* 10003a60  FUN_10003a60  (function table) */
undefined4 __thiscall FUN_10003a60(void *this,undefined4 param_1,undefined4 param_2)

{
  BSTR local_16c;
  CHAR local_168 [120];
  WCHAR local_f0 [120];
  
  if (*(int *)((int)this + 600) == 0) {
    SendMessageA(*(HWND *)((int)this + 0x244),0x480,0x78,(LPARAM)local_168);
    MultiByteToWideChar(0,1,local_168,-1,local_f0,0x78);
    local_16c = SysAllocString(local_f0);
    Ordinal_2451(this,8,&DAT_10008320,&local_16c);
    SysFreeString(local_16c);
  }
  else {
    Ordinal_2451(this,7,&DAT_10008324,param_2);
  }
  return 0;
}

/* 10003b00  FUN_10003b00  (function table) */
undefined4 __thiscall FUN_10003b00(void *this,undefined4 param_1,LPCSTR param_2)

{
  LRESULT LVar1;
  BSTR local_f4;
  WCHAR local_f0 [120];
  
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x244),0x47e,0,0);
  if (LVar1 != 0) {
    SendMessageA(*(HWND *)((int)this + 0x244),0x476,1,0);
  }
  MultiByteToWideChar(0,1,param_2,-1,local_f0,0x78);
  local_f4 = SysAllocString(local_f0);
  Ordinal_2451(this,2,&DAT_10008320,&local_f4);
  SysFreeString(local_f4);
  return 0;
}

/* 10003b90  FUN_10003b90  (function table) */
undefined4 __thiscall FUN_10003b90(void *this,undefined4 param_1,undefined4 param_2)

{
  BSTR local_7c;
  CHAR local_78 [40];
  WCHAR local_50 [40];
  
  if (*(int *)((int)this + 0x254) == 0) {
    SendMessageA(*(HWND *)((int)this + 0x244),0x46a,0x28,(LPARAM)local_78);
    MultiByteToWideChar(0,1,local_78,-1,local_50,0x28);
    local_7c = SysAllocString(local_50);
    Ordinal_2451(this,3,&DAT_10008320,&local_7c);
    SysFreeString(local_7c);
    return 0;
  }
  Ordinal_2451(this,1,&DAT_10008324,param_2);
  return 0;
}

/* 10003c30  FUN_10003c30  (function table) */
undefined4 __thiscall FUN_10003c30(void *this,undefined4 param_1,undefined4 param_2)

{
  if (*(int *)((int)this + 0x25c) != 0) {
    Ordinal_2451(this,5,&DAT_10008324,param_2);
  }
  return 0;
}

/* 10003c60  FUN_10003c60  (function table) */
undefined4 __fastcall FUN_10003c60(int param_1)

{
  DWORD dwStyle;
  BOOL bMenu;
  tagRECT local_10;
  
  if (*(int *)(param_1 + 0x250) == 0) {
    *(undefined4 *)(param_1 + 0x250) = 1;
  }
  else {
    GetWindowRect(*(HWND *)(param_1 + 0x244),&local_10);
    bMenu = 0;
    dwStyle = GetWindowLongA(*(HWND *)(param_1 + 0x20),-0x10);
    AdjustWindowRect(&local_10,dwStyle,bMenu);
    *(undefined4 *)(param_1 + 0x24c) = 0;
    Ordinal_5241(local_10.right - local_10.left,local_10.bottom - local_10.top);
  }
  Ordinal_2451(param_1,6,0);
  return 0;
}

/* 10003ce0  FUN_10003ce0  (function table) */
undefined4 __thiscall FUN_10003ce0(void *this,int param_1)

{
  int iVar1;
  uint uVar2;
  HWND hWnd;
  
  iVar1 = Ordinal_2081();
  if (iVar1 == -1) {
    return 0xffffffff;
  }
  if (*(int *)((int)this + 0x248) == 0) {
    return 0;
  }
  uVar2 = 0x50004000;
  if (*(int *)((int)this + 0x25c) != 0) {
    uVar2 = 0x50004200;
  }
  if (*(int *)((int)this + 0x224) == 0) {
    uVar2 = uVar2 | 4;
  }
  if (*(int *)((int)this + 0x220) == 0) {
    uVar2 = uVar2 | 1;
  }
  if (*(int *)((int)this + 0x230) == 0) {
    uVar2 = uVar2 | 8;
  }
  if (*(int *)((int)this + 0x22c) == 0) {
    uVar2 = uVar2 | 2;
  }
  if (*(int *)((int)this + 0x234) != 0) {
    uVar2 = uVar2 | 0x2000;
  }
  hWnd = (HWND)MCIWndCreateA(*(undefined4 *)((int)this + 0x20),*(undefined4 *)(param_1 + 4),uVar2,0)
  ;
  *(HWND *)((int)this + 0x244) = hWnd;
  if (hWnd == (HWND)0x0) {
    return 0xffffffff;
  }
  SetWindowLongA(hWnd,-0x15,*(LONG *)((int)this + 0x228));
  DAT_10008514 = GetWindowLongA(*(HWND *)((int)this + 0x244),-4);
  SetWindowLongA(*(HWND *)((int)this + 0x244),-4,0x100021c0);
  SendMessageA(*(HWND *)((int)this + 0x244),0x498,*(WPARAM *)((int)this + 0x20),0);
  *(undefined4 *)((int)this + 0x250) = 0;
  SendMessageA(*(HWND *)((int)this + 0x244),0x487,0x1d80,0x1d80);
  *(undefined4 *)((int)this + 0x250) = 1;
  iVar1 = _mbscmp(*(uchar **)((int)this + 0x208),&DAT_1000835c);
  if (iVar1 != 0) {
    SendMessageA(*(HWND *)((int)this + 0x244),0x499,0,*(LPARAM *)((int)this + 0x208));
  }
  if (*(int *)(*(int *)((int)this + 0x20c) + -8) != 0) {
    SendMessageA(*(HWND *)((int)this + 0x244),0x477,0,*(int *)((int)this + 0x20c));
  }
  SendMessageA(*(HWND *)((int)this + 0x244),0x470,0,*(LPARAM *)((int)this + 0x214));
  SendMessageA(*(HWND *)((int)this + 0x244),0x46e,0,*(LPARAM *)((int)this + 0x218));
  SendMessageA(*(HWND *)((int)this + 0x244),0x46c,0,(int)*(short *)((int)this + 0x21c));
  SendMessageA(*(HWND *)((int)this + 0x244),0x483,(int)*(short *)((int)this + 0x21e),0);
  SendMessageA(*(HWND *)((int)this + 0x244),0x472,0,*(LPARAM *)((int)this + 0x23c));
  if (*(int *)((int)this + 0x238) != 0) {
    SendMessageA(*(HWND *)((int)this + 0x244),0x487,0x4000,0);
  }
  return 0;
}

/* 10003ef0  FUN_10003ef0  (function table) */
void __fastcall FUN_10003ef0(int param_1)

{
  tagRECT tStack_10;
  
  Ordinal_2081();
  if (*(int *)(param_1 + 0x244) != 0) {
    if (*(int *)(param_1 + 0x24c) != 0) {
      *(undefined4 *)(param_1 + 0x250) = 0;
      GetClientRect(*(HWND *)(param_1 + 0x20),&tStack_10);
      SetWindowPos(*(HWND *)(param_1 + 0x244),(HWND)0x0,0,0,tStack_10.right - tStack_10.left,
                   tStack_10.bottom - tStack_10.top,0x14);
      return;
    }
    *(undefined4 *)(param_1 + 0x24c) = 1;
  }
  return;
}

/* 10003f70  FUN_10003f70  (function table) */
void __thiscall FUN_10003f70(void *this,int param_1)

{
  Ordinal_2081();
  if (*(int *)((int)this + 0x248) != 0) {
    if (param_1 != 0) {
      SendMessageA(*(HWND *)((int)this + 0x244),0x311,*(WPARAM *)(param_1 + 0x20),0);
      return;
    }
    SendMessageA(*(HWND *)((int)this + 0x244),0x311,0,0);
  }
  return;
}

/* 10003fc0  FUN_10003fc0  (function table) */
uint __fastcall FUN_10003fc0(int param_1)

{
  uint uVar1;
  uint uVar2;
  
  uVar1 = SendMessageA(*(HWND *)(param_1 + 0x244),0x30f,0,0);
  uVar2 = Ordinal_2081();
  return uVar2 | uVar1;
}

/* 10003ff0  FUN_10003ff0  (function table) */
void __thiscall FUN_10003ff0(void *this,short param_1,undefined4 param_2,undefined4 param_3)

{
  GetAsyncKeyState(0x12);
  Ordinal_2451(this,0xfffffda3,&DAT_10008354,1,(int)param_1,param_2,param_3);
  return;
}

/* 10004030  FUN_10004030  (function table) */
undefined4 * __thiscall FUN_10004030(void *this,byte param_1)

{
  *(undefined ***)this = &PTR_Ordinal_3185_10006ef0;
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  return this;
}

/* 10004050  FUN_10004050  (function table) */
void __thiscall FUN_10004050(void *this,short param_1,undefined4 param_2,undefined4 param_3)

{
  GetAsyncKeyState(0x12);
  Ordinal_2451(this,0xfffffda1,&DAT_10008354,1,(int)param_1,param_2,param_3);
  return;
}

/* 10004090  FUN_10004090  (analyzer) */
void __fastcall FUN_10004090(undefined4 *param_1)

{
  *param_1 = &PTR_Ordinal_3185_10006ef0;
  return;
}

/* 100040a0  FUN_100040a0  (function table) */
void __fastcall FUN_100040a0(undefined4 param_1)

{
  Ordinal_2451(param_1,0xfffffda7,0);
  return;
}

/* 100040c0  FUN_100040c0  (function table) */
void __fastcall FUN_100040c0(undefined4 param_1)

{
  Ordinal_2451(param_1,0xfffffda7,0);
  return;
}

/* 100040e0  FUN_100040e0  (function table) */
void __thiscall FUN_100040e0(void *this,short param_1,undefined4 param_2,undefined4 param_3)

{
  GetAsyncKeyState(0x12);
  Ordinal_2451(this,0xfffffda3,&DAT_10008354,4,(int)param_1,param_2,param_3);
  return;
}

/* 10004120  FUN_10004120  (function table) */
void __thiscall FUN_10004120(void *this,short param_1,undefined4 param_2,undefined4 param_3)

{
  GetAsyncKeyState(0x12);
  Ordinal_2451(this,0xfffffda1,&DAT_10008354,4,(int)param_1,param_2,param_3);
  return;
}

/* 10004160  FUN_10004160  (function table) */
void __fastcall FUN_10004160(undefined4 param_1)

{
  Ordinal_2451(param_1,0xfffffda7,0);
  return;
}

/* 10004180  FUN_10004180  (function table) */
void __thiscall FUN_10004180(void *this,short param_1,undefined4 param_2,undefined4 param_3)

{
  GetAsyncKeyState(0x12);
  Ordinal_2451(this,0xfffffda3,&DAT_10008354,2,(int)param_1,param_2,param_3);
  return;
}

/* 100041c0  FUN_100041c0  (function table) */
void __thiscall FUN_100041c0(void *this,short param_1,undefined4 param_2,undefined4 param_3)

{
  GetAsyncKeyState(0x12);
  Ordinal_2451(this,0xfffffda1,&DAT_10008354,2,(int)param_1,param_2,param_3);
  return;
}

/* 10004200  FUN_10004200  (function table) */
void __fastcall FUN_10004200(int param_1)

{
  if (*(HWND *)(param_1 + 0x244) != (HWND)0x0) {
    SendMessageA(*(HWND *)(param_1 + 0x244),0x808,0,0);
    SendMessageA(*(HWND *)(param_1 + 0x244),0x10,0,0);
  }
  Ordinal_3979();
  return;
}

/* 10004240  FUN_10004240  (function table) */
void __fastcall FUN_10004240(int *param_1)

{
                    /* WARNING: Could not recover jumptable at 0x10004242. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(*param_1 + 0x154))();
  return;
}

/* 10004250  FUN_10004250  (function table) */
undefined4 * __thiscall FUN_10004250(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_100042b1;
  *(undefined ***)this = &PTR_Ordinal_3158_10006ed8;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0;
  Ordinal_2115();
  local_8 = 0xffffffff;
  FUN_100042bb();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 100042bb  FUN_100042bb  (analyzer) */
void FUN_100042bb(void)

{
  int unaff_EBP;
  
  FUN_10004090(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 100042d0  FUN_100042d0  (analyzer) */
void __fastcall FUN_100042d0(undefined4 *param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10004319;
  *param_1 = &PTR_Ordinal_3158_10006ed8;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0;
  Ordinal_2115(param_1);
  local_8 = 0xffffffff;
  FUN_10004323();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10004323  FUN_10004323  (analyzer) */
void FUN_10004323(void)

{
  int unaff_EBP;
  
  FUN_10004090(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10004330  FUN_10004330  (function table) */
undefined4 * __thiscall FUN_10004330(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10004385;
  *(undefined ***)this = &PTR_Ordinal_3112_10006ec0;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_1000438f();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 1000438f  FUN_1000438f  (analyzer) */
void FUN_1000438f(void)

{
  int unaff_EBP;
  
  FUN_100042d0(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 100043a0  FUN_100043a0  (analyzer) */
void __fastcall FUN_100043a0(undefined4 *param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_100043dd;
  *param_1 = &PTR_Ordinal_3112_10006ec0;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_100043e7();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100043e7  FUN_100043e7  (analyzer) */
void FUN_100043e7(void)

{
  int unaff_EBP;
  
  FUN_100042d0(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 100043f0  FUN_100043f0  (function table) */
void FUN_100043f0(void)

{
  return;
}

/* 100043f3  FUN_100043f3  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

undefined4 FUN_100043f3(undefined4 param_1,int param_2)

{
  int iVar1;
  int iVar2;
  undefined *puVar3;
  undefined4 uVar4;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &LAB_100044a4;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  if (param_2 != 1) {
    if (param_2 == 0) {
      iVar1 = Ordinal_1042();
      puVar3 = FUN_100047aa();
      uVar4 = Ordinal_1097(puVar3);
      *(undefined4 *)(iVar1 + 8) = uVar4;
      iVar1 = Ordinal_1035();
      if (*(int **)(iVar1 + 4) != (int *)0x0) {
        (**(code **)(**(int **)(iVar1 + 4) + 0x6c))();
      }
      Ordinal_1369();
      Ordinal_1105(&DAT_100085f0,1);
    }
    uVar4 = 1;
    goto LAB_100044f7;
  }
  uVar4 = 0;
  Ordinal_988();
  iVar1 = Ordinal_1367(param_1,0,&DAT_10004d1a,0);
  if (iVar1 == 0) {
    Ordinal_1369();
  }
  else {
    iVar1 = Ordinal_1035();
    if (*(int **)(iVar1 + 4) != (int *)0x0) {
      iVar1 = **(int **)(iVar1 + 4);
      iVar2 = (**(code **)(iVar1 + 0x54))();
      if (iVar2 == 0) {
        (**(code **)(iVar1 + 0x6c))();
        Ordinal_1369();
        goto LAB_1000448e;
      }
    }
    Ordinal_1046(&DAT_100085f0,param_1);
    iVar1 = Ordinal_729(0x40);
    local_8 = 0;
    if (iVar1 != 0) {
      Ordinal_328(&DAT_100085f0,0);
    }
    local_8 = 0xffffffff;
    uVar4 = 1;
  }
LAB_1000448e:
  iVar1 = Ordinal_1042();
  Ordinal_1097(*(undefined4 *)(iVar1 + 8));
  FUN_100047aa();
LAB_100044f7:
  *unaff_FS_OFFSET = local_10;
  return uVar4;
}

/* 1000450a  FUN_1000450a  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

undefined4 FUN_1000450a(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined *puVar1;
  undefined4 uVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000455f;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100047aa();
  Ordinal_1097(puVar1);
  local_8 = 0;
  uVar2 = Ordinal_1370(param_1,param_2,param_3,param_4);
  local_8 = 0xffffffff;
  FUN_10004569();
  *unaff_FS_OFFSET = local_10;
  return uVar2;
}

/* 10004569  FUN_10004569  (analyzer) */
void FUN_10004569(void)

{
  Ordinal_532();
  return;
}

/* 10004571  FUN_10004571  (analyzer) */
undefined4 FUN_10004571(undefined4 param_1,int param_2)

{
  HLOCAL hMem;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  if (param_2 == 1) {
    hMem = LocalAlloc(0,0x2000);
    if (hMem == (HLOCAL)0x0) {
      return 0;
    }
    LocalFree(hMem);
    puVar1 = FUN_100047aa();
    iVar2 = Ordinal_1042();
    uVar3 = Ordinal_1097(puVar1);
    *(undefined4 *)(iVar2 + 8) = uVar3;
  }
  else if (param_2 == 0) {
    FUN_100047aa();
    iVar2 = Ordinal_1042();
    Ordinal_1097(*(undefined4 *)(iVar2 + 8));
  }
  return 1;
}

/* 100045d1  FUN_100045d1  (function table) */
void FUN_100045d1(void)

{
  FUN_100045db();
  FUN_10004765();
  return;
}

/* 100045db  FUN_100045db  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100045db(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  code *pcStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  pcStack_c = FUN_10004620;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_269(1,FUN_1000450a,0x410);
  _DAT_10008608 = &PTR_FUN_10006f0c;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10004620  FUN_10004620  (code operand) */
void FUN_10004620(void)

{
  __CxxFrameHandler();
  return;
}

/* 10004634  FUN_10004634  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

void * __thiscall FUN_10004634(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &LAB_10004671;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_1000467b();
  if ((param_1 & 1) != 0) {
    Ordinal_733(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 1000467b  FUN_1000467b  (analyzer) */
void FUN_1000467b(void)

{
  FUN_10004683();
  return;
}

/* 10004683  FUN_10004683  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

void FUN_10004683(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  uint local_8;
  
  puStack_c = &LAB_100046dd;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 1;
  FUN_100046c1();
  local_8 = local_8 & 0xffffff00;
  FUN_100046cf();
  local_8 = 0xffffffff;
  FUN_100046e7();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100046c1  FUN_100046c1  (analyzer) */
void FUN_100046c1(void)

{
  FUN_1000472a();
  return;
}

/* 100046cf  FUN_100046cf  (analyzer) */
void FUN_100046cf(void)

{
  FUN_100046ef();
  return;
}

/* 100046e7  FUN_100046e7  (analyzer) */
void FUN_100046e7(void)

{
  int unaff_EBP;
  
  FUN_100047b0(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 100046ef  FUN_100046ef  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

void FUN_100046ef(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &LAB_10004718;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10004722();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10004722  FUN_10004722  (analyzer) */
void FUN_10004722(void)

{
  Ordinal_671();
  return;
}

/* 1000472a  FUN_1000472a  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

void FUN_1000472a(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &LAB_10004753;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_1000475d();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 1000475d  FUN_1000475d  (analyzer) */
void FUN_1000475d(void)

{
  Ordinal_711();
  return;
}

/* 10004765  FUN_10004765  (analyzer) */
void FUN_10004765(void)

{
  _atexit((_func_4879 *)&LAB_10004773);
  return;
}

/* 100047a0  FUN_100047a0  (analyzer) */
void FUN_100047a0(void)

{
  FUN_10004683();
  return;
}

/* 100047aa  FUN_100047aa  (analyzer) */
undefined * FUN_100047aa(void)

{
  return &DAT_10008608;
}

/* 100047b0  FUN_100047b0  (analyzer) */
void __fastcall FUN_100047b0(undefined4 *param_1)

{
  *param_1 = &PTR_LAB_10006f14;
  return;
}

/* 100047d4  MCIWndCreateA  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100047da  Ordinal_729  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100047e0  Ordinal_265  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100047e6  Ordinal_5637  (function table) */
/* Forwarding thunk. See assembly. */

/* 100047ec  Ordinal_2894  (function table) */
/* Forwarding thunk. See assembly. */

/* 100047f2  Ordinal_5638  (function table) */
/* Forwarding thunk. See assembly. */

/* 100047f8  Ordinal_3952  (function table) */
/* Forwarding thunk. See assembly. */

/* 100047fe  Ordinal_2617  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004804  Ordinal_2754  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000480a  Ordinal_2843  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004810  Ordinal_3945  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004816  Ordinal_2744  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000481c  Ordinal_2860  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004822  Ordinal_2620  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004828  Ordinal_2696  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000482e  Ordinal_2916  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004834  Ordinal_3345  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000483a  Ordinal_3346  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004840  Ordinal_3340  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004846  Ordinal_2694  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000484c  Ordinal_3580  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004852  Ordinal_4096  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004858  Ordinal_3906  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000485e  Ordinal_3202  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004864  Ordinal_651  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000486a  Ordinal_403  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004870  Ordinal_731  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004876  Ordinal_1073  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000487c  Ordinal_1035  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004882  Ordinal_1084  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004888  Ordinal_4046  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000488e  Ordinal_4141  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004894  Ordinal_4302  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000489a  Ordinal_4462  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048a0  Ordinal_4681  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048a6  Ordinal_3859  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048ac  Ordinal_4312  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048b2  Ordinal_4450  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048b8  Ordinal_4176  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048be  Ordinal_2199  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048c4  Ordinal_5360  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048ca  Ordinal_3578  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048d0  Ordinal_1539  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048d6  Ordinal_3890  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048dc  Ordinal_4657  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048e2  Ordinal_2086  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048e8  Ordinal_4608  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048ee  Ordinal_5644  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048f4  Ordinal_3837  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048fa  Ordinal_4700  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004900  Ordinal_3314  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004906  Ordinal_4296  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000490c  Ordinal_3919  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004912  Ordinal_2323  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004918  Ordinal_1785  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000491e  Ordinal_5649  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004924  Ordinal_3268  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000492a  Ordinal_4510  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004930  Ordinal_1494  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004936  Ordinal_4677  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000493c  Ordinal_2140  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004942  Ordinal_1850  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004948  Ordinal_4691  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000494e  Ordinal_2861  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004954  Ordinal_4099  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000495a  Ordinal_3907  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004960  Ordinal_654  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004966  Ordinal_406  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000496c  Ordinal_1986  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004972  Ordinal_2007  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004978  Ordinal_1975  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000497e  Ordinal_2064  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004984  Ordinal_1989  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000498a  Ordinal_2002  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004990  Ordinal_2066  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004996  Ordinal_1991  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000499c  Ordinal_5648  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049a2  Ordinal_3963  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049a8  Ordinal_2234  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049ae  Ordinal_2197  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049b4  Ordinal_5070  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049ba  Ordinal_3431  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049c0  Ordinal_965  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049c6  Ordinal_4627  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049cc  Ordinal_2097  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049d2  Ordinal_2909  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049d8  Ordinal_4713  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049de  Ordinal_4715  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049e4  Ordinal_2389  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049ea  Ordinal_3579  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049f0  Ordinal_4165  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049f6  Ordinal_4719  (function table) */
/* Forwarding thunk. See assembly. */

/* 100049fc  Ordinal_4703  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a02  Ordinal_5053  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a08  Ordinal_3458  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a0e  Ordinal_2845  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a14  Ordinal_2960  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a1a  Ordinal_3192  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a20  Ordinal_721  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a26  Ordinal_504  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a2c  Ordinal_532  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a32  Ordinal_5630  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a38  Ordinal_1075  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a3e  Ordinal_1097  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a44  Ordinal_1085  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a4a  Ordinal_706  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a50  Ordinal_486  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a56  Ordinal_2004  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a5c  Ordinal_2072  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a62  Ordinal_1995  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a68  Ordinal_3714  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a6e  Ordinal_5275  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a74  Ordinal_2713  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004a7a  Ordinal_5279  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a80  Ordinal_2728  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a86  Ordinal_5211  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a8c  Ordinal_2556  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a92  Ordinal_5352  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a98  Ordinal_3010  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004a9e  Ordinal_1043  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004aa4  Ordinal_1071  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004aaa  Ordinal_2135  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ab0  Ordinal_1464  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ab6  Ordinal_4973  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004abc  Ordinal_881  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ac2  Ordinal_3827  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ac8  Ordinal_4154  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ace  Ordinal_4113  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ad4  Ordinal_5023  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ada  Ordinal_1873  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ae0  Ordinal_4314  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ae6  Ordinal_4375  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004aec  Ordinal_5001  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004af2  Ordinal_3611  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004af8  Ordinal_4133  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004afe  Ordinal_4132  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b04  Ordinal_4230  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b0a  Ordinal_4124  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b10  Ordinal_4360  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b16  Ordinal_4024  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b1c  Ordinal_3997  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b22  Ordinal_4070  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b28  Ordinal_4441  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b2e  Ordinal_4380  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b34  Ordinal_4385  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b3a  Ordinal_4390  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b40  Ordinal_4122  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b46  Ordinal_4156  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b4c  Ordinal_4473  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b52  Ordinal_4127  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b58  Ordinal_4117  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b5e  Ordinal_3838  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b64  Ordinal_4241  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b6a  Ordinal_4123  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b70  Ordinal_4111  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b76  Ordinal_4110  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b7c  Ordinal_4505  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b82  Ordinal_4060  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b88  Ordinal_3854  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b8e  Ordinal_3844  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b94  Ordinal_3840  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004b9a  Ordinal_4202  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ba0  Ordinal_4204  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ba6  Ordinal_4201  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bac  Ordinal_3892  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bb2  Ordinal_4079  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bb8  Ordinal_4459  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bbe  Ordinal_3898  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bc4  Ordinal_4444  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bca  Ordinal_2177  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bd0  Ordinal_2963  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bd6  Ordinal_4015  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bdc  Ordinal_5363  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004be2  Ordinal_1540  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004be8  Ordinal_5643  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bee  Ordinal_4704  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bf4  Ordinal_3922  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004bfa  Ordinal_2618  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c00  Ordinal_2755  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c06  Ordinal_2844  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c0c  Ordinal_3946  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c12  Ordinal_2851  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c18  Ordinal_2621  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c1e  Ordinal_2695  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c24  Ordinal_3581  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c2a  Ordinal_4098  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c30  Ordinal_5160  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c36  Ordinal_632  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c3c  Ordinal_3452  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c42  Ordinal_381  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c48  Ordinal_3112  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c4e  Ordinal_3158  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c54  Ordinal_3185  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004c5a  Ordinal_1391  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c60  Ordinal_5121  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c66  Ordinal_1426  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c6c  Ordinal_5568  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c72  Ordinal_1390  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c78  Ordinal_4740  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c7e  Ordinal_4724  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c84  Ordinal_4736  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c8a  Ordinal_4742  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c90  Ordinal_483  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c96  Ordinal_2223  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004c9c  Ordinal_2378  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004ca2  Ordinal_762  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004ca8  Ordinal_4403  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cae  Ordinal_570  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cb4  Ordinal_315  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cba  Ordinal_1400  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cc0  Ordinal_5341  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cc6  Ordinal_1456  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004ccc  Ordinal_1387  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cd2  Ordinal_2815  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cd8  Ordinal_2451  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cde  Ordinal_5241  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004ce4  Ordinal_2081  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cea  Ordinal_3979  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cf0  Ordinal_2115  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cf6  Ordinal_1105  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004cfc  Ordinal_1369  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d02  Ordinal_1042  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d08  Ordinal_328  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d0e  Ordinal_1046  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d14  Ordinal_1367  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d20  Ordinal_988  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d26  Ordinal_1370  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d2c  Ordinal_269  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d32  Ordinal_733  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d38  Ordinal_671  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d3e  Ordinal_711  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d44  __CxxFrameHandler  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d50  __onexit  (analyzer) */
/* Library Function - Single Match
    __onexit
   
   Library: Visual Studio 1998 Release */

void __cdecl __onexit(_onexit_t param_1)

{
  DWORD DVar1;
  
  if (DAT_100083d0 == 0) {
    DVar1 = GetVersion();
    if (((DVar1 & 0xff) == 3) && ((DVar1 & 0x80000000) != 0)) {
      DAT_100083d0 = DAT_100083d0 + 1;
    }
    else {
      DAT_100083d0 = DAT_100083d0 + -1;
    }
  }
  if (0 < DAT_100083d0) {
    while (0 < DAT_100083d4) {
      Sleep(0);
    }
    DAT_100083d4 = DAT_100083d4 + 1;
  }
  if (DAT_10009660 == -1) {
    _onexit(param_1);
  }
  else {
    __dllonexit(param_1,&DAT_10009660,&DAT_1000965c);
  }
  if (0 < DAT_100083d0) {
    DAT_100083d4 = DAT_100083d4 + -1;
  }
  return;
}

/* 10004df0  _atexit  (analyzer) */
/* Library Function - Single Match
    _atexit
   
   Library: Visual Studio 1998 Release */

int __cdecl _atexit(_func_4879 *param_1)

{
  int iVar1;
  
  iVar1 = __onexit((_onexit_t)param_1);
  return -(uint)(iVar1 == 0);
}

/* 10004e10  FUN_10004e10  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10004e10(undefined4 param_1,int param_2)

{
  DWORD DVar1;
  undefined4 *puVar2;
  
  if (param_2 == 1) {
    DAT_100083d8 = DAT_100083d8 + 1;
  }
  else if (param_2 == 0) {
    if (DAT_100083d8 < 1) {
      return 0;
    }
    DAT_100083d8 = DAT_100083d8 + -1;
  }
  if (DAT_100083d0 == 0) {
    DVar1 = GetVersion();
    if (((char)DVar1 == '\x03') && ((DVar1 & 0x80000000) != 0)) {
      DAT_100083d0 = DAT_100083d0 + 1;
    }
    else {
      DAT_100083d0 = DAT_100083d0 + -1;
    }
  }
  _DAT_10009658 = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 != 1) {
    if ((param_2 == 0) &&
       (((DAT_100083d0 < 0 || (DAT_100083d8 == 0)) && (DAT_10009660 != (undefined4 *)0x0)))) {
      puVar2 = DAT_1000965c + -1;
      if (DAT_10009660 <= puVar2) {
        do {
          if ((code *)*puVar2 != (code *)0x0) {
            (*(code *)*puVar2)();
          }
          puVar2 = puVar2 + -1;
        } while (DAT_10009660 <= puVar2);
      }
      if (DAT_100083d0 < 0) {
        free(DAT_10009660);
      }
      else {
        GlobalFree(DAT_10009660);
      }
      DAT_10009660 = (undefined4 *)0x0;
    }
    return 1;
  }
  if (-1 < DAT_100083d0) {
    if (DAT_100083d8 != 1) {
      return 1;
    }
    if (-1 < DAT_100083d0) {
      DAT_10009660 = GlobalAlloc(0x2000,0x80);
      if (DAT_10009660 == (undefined4 *)0x0) {
        return 0;
      }
      goto LAB_10004edd;
    }
  }
  DAT_10009660 = malloc(0x80);
  if (DAT_10009660 == (undefined4 *)0x0) {
    return 0;
  }
LAB_10004edd:
  *DAT_10009660 = 0;
  DAT_1000965c = DAT_10009660;
  initterm(&DAT_10008000,&DAT_10008028);
  return 1;
}

/* 10004f90  entry  (analyzer) */
int entry(undefined4 param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  
  iVar2 = 1;
  if ((param_2 == 0) && (DAT_100083d8 == 0)) {
    return 0;
  }
  if ((param_2 == 1) || (param_2 == 2)) {
    if (PTR_FUN_10008364 != (undefined *)0x0) {
      iVar2 = (*(code *)PTR_FUN_10008364)(param_1,param_2,param_3);
    }
    iVar1 = 0;
    if (iVar2 == 0) goto LAB_10005005;
    iVar2 = FUN_10004e10(param_1,param_2);
  }
  iVar1 = 0;
  if (iVar2 != 0) {
    iVar1 = FUN_100043f3(param_1,param_2);
  }
LAB_10005005:
  if ((param_2 == 0) || (param_2 == 3)) {
    iVar2 = FUN_10004e10(param_1,param_2);
    if (iVar2 == 0) {
      iVar1 = 0;
    }
    if ((iVar1 != 0) && (PTR_FUN_10008364 != (undefined *)0x0)) {
      iVar1 = (*(code *)PTR_FUN_10008364)(param_1,param_2,param_3);
    }
  }
  return iVar1;
}

/* 1000503a  _EH_prolog  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000505e  __dllonexit  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005064  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000506a  ~type_info  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005070  GetOpenFileNameA  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005076  DllGetClassObject  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

HRESULT DllGetClassObject(IID *rclsid,IID *riid,LPVOID *ppv)

{
  undefined *puVar1;
  HRESULT HVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
                    /* 0x5076  2  DllGetClassObject */
  local_8 = 0xffffffff;
  puStack_c = &LAB_100050c8;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100047aa();
  Ordinal_1097(puVar1);
  local_8 = 0;
  HVar2 = Ordinal_1000(rclsid,riid,ppv);
  local_8 = 0xffffffff;
  FUN_100050d2();
  *unaff_FS_OFFSET = local_10;
  return HVar2;
}

/* 100050d2  FUN_100050d2  (analyzer) */
void FUN_100050d2(void)

{
  Ordinal_532();
  return;
}

/* 100050da  DllCanUnloadNow  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

HRESULT DllCanUnloadNow(void)

{
  undefined *puVar1;
  HRESULT HVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
                    /* 0x50da  1  DllCanUnloadNow */
  local_8 = 0xffffffff;
  puStack_c = &LAB_10005121;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100047aa();
  Ordinal_1097(puVar1);
  local_8 = 0;
  HVar2 = Ordinal_999();
  local_8 = 0xffffffff;
  FUN_1000512b();
  *unaff_FS_OFFSET = local_10;
  return HVar2;
}

/* 1000512b  FUN_1000512b  (analyzer) */
void FUN_1000512b(void)

{
  Ordinal_532();
  return;
}

/* 10005134  Ordinal_1000  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000513a  Ordinal_999  (analyzer) */
/* Forwarding thunk. See assembly. */
