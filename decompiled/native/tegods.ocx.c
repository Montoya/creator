/* tegods.ocx | Sound control
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 10001000  FUN_10001000  (analyzer) */
undefined2 * __fastcall FUN_10001000(undefined2 *param_1)

{
  *param_1 = 0;
  *(undefined4 *)(param_1 + 2) = 0;
  param_1[1] = 0;
  *(undefined4 *)(param_1 + 4) = 0;
  param_1[6] = 0;
  *(undefined4 *)(param_1 + 8) = 0;
  *(undefined4 *)(param_1 + 10) = 0;
  *(undefined4 *)(param_1 + 0xc) = 0;
  *(undefined4 *)(param_1 + 0xe) = 0xffffffff;
  return param_1;
}

/* 10001030  FUN_10001030  (analyzer) */
void FUN_10001030(void)

{
  return;
}

/* 10001040  FUN_10001040  (function table) */
undefined4 * FUN_10001040(void)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000109b;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = (undefined4 *)Ordinal_729(0xd8);
  local_8 = 0;
  puVar2 = (undefined4 *)0x0;
  if (puVar1 != (undefined4 *)0x0) {
    puVar2 = FUN_100012d0(puVar1);
  }
  *unaff_FS_OFFSET = local_10;
  return puVar2;
}

/* 100010b0  FUN_100010b0  (function table) */
undefined * FUN_100010b0(void)

{
  return Ordinal_1647_exref;
}

/* 100010c0  thunk_FUN_100010d0  (function table) */
/* Forwarding thunk. See assembly. */

/* 100010d0  FUN_100010d0  (analyzer) */
void FUN_100010d0(void)

{
  Ordinal_265(&PTR_s_CTegoDSPropPage_10008050);
  return;
}

/* 100010e0  FUN_100010e0  (function table) */
undefined ** FUN_100010e0(void)

{
  return &PTR_s_CTegoDSPropPage_10008050;
}

/* 100010f0  FUN_100010f0  (function table) */
undefined * FUN_100010f0(void)

{
  return Ordinal_5748_exref;
}

/* 10001100  FUN_10001100  (function table) */
undefined ** FUN_10001100(void)

{
  return &PTR_FUN_10006000;
}

/* 10001110  FUN_10001110  (function table) */
void FUN_10001110(void)

{
  FUN_10001120();
  FUN_10001200();
  return;
}

/* 10001120  FUN_10001120  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10001120(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001178;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_403(&DAT_10006038,&PTR_s_CTegoDSPropPage_10008050,0,"TEGODS.TegoDSPropPage.1");
  _DAT_10008680 = &PTR_Ordinal_3202_10006048;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001190  FUN_10001190  (function table) */
void * __thiscall FUN_10001190(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_100011df;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_100011e9();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 100011e9  FUN_100011e9  (analyzer) */
void FUN_100011e9(void)

{
  Ordinal_651();
  return;
}

/* 10001200  FUN_10001200  (analyzer) */
void FUN_10001200(void)

{
  _atexit(FUN_10001210);
  return;
}

/* 10001210  FUN_10001210  (code operand) */
void FUN_10001210(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001251;
  *unaff_FS_OFFSET = &local_10;
  if ((DAT_1000867c & 1) == 0) {
    local_8 = 0xffffffff;
    DAT_1000867c = DAT_1000867c | 1;
    FUN_1000125b();
  }
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 1000125b  FUN_1000125b  (analyzer) */
void FUN_1000125b(void)

{
  Ordinal_651();
  return;
}

/* 10001270  FUN_10001270  (function table) */
undefined4 FUN_10001270(undefined4 *param_1)

{
  *param_1 = 0x1bbd0724;
  param_1[1] = 0x11cfb957;
  param_1[2] = 0x20005e95;
  param_1[3] = 0xbbf438af;
  return 0;
}

/* 100012a0  FUN_100012a0  (function table) */
void __thiscall FUN_100012a0(void *this,int param_1)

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

/* 100012d0  FUN_100012d0  (analyzer) */
undefined4 * __fastcall FUN_100012d0(undefined4 *param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000131f;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_406(100,100);
  *param_1 = &PTR_FUN_100060b0;
  *unaff_FS_OFFSET = local_10;
  return param_1;
}

/* 10001340  FUN_10001340  (function table) */
void * __thiscall FUN_10001340(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_1000138f;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10001399();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10001399  FUN_10001399  (analyzer) */
void FUN_10001399(void)

{
  Ordinal_654();
  return;
}

/* 100013b0  FUN_100013b0  (function table) */
void FUN_100013b0(undefined4 param_1)

{
  Ordinal_1986(param_1);
  return;
}

/* 100013c0  FUN_100013c0  (function table) */
void FUN_100013c0(void)

{
  return;
}

/* 100013e0  FUN_100013e0  (function table) */
void FUN_100013e0(void)

{
  return;
}

/* 100013f0  FUN_100013f0  (function table) */
void FUN_100013f0(void)

{
  return;
}

/* 10001400  FUN_10001400  (function table) */
void __fastcall FUN_10001400(int param_1)

{
  EnableWindow(*(HWND *)(param_1 + 0x20),0);
  return;
}

/* 10001410  FUN_10001410  (function table) */
void __fastcall FUN_10001410(int param_1)

{
  EnableWindow(*(HWND *)(param_1 + 0x20),1);
  return;
}

/* 10001420  FUN_10001420  (function table) */
undefined4 * FUN_10001420(void)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000147b;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = (undefined4 *)Ordinal_729(0xd8);
  local_8 = 0;
  puVar2 = (undefined4 *)0x0;
  if (puVar1 != (undefined4 *)0x0) {
    puVar2 = FUN_100016b0(puVar1);
  }
  *unaff_FS_OFFSET = local_10;
  return puVar2;
}

/* 10001490  FUN_10001490  (function table) */
undefined * FUN_10001490(void)

{
  return Ordinal_1647_exref;
}

/* 100014a0  thunk_FUN_100014b0  (function table) */
/* Forwarding thunk. See assembly. */

/* 100014b0  FUN_100014b0  (analyzer) */
void FUN_100014b0(void)

{
  Ordinal_265(&PTR_s_CAboutPropPage_10008078);
  return;
}

/* 100014c0  FUN_100014c0  (function table) */
undefined ** FUN_100014c0(void)

{
  return &PTR_s_CAboutPropPage_10008078;
}

/* 100014d0  FUN_100014d0  (function table) */
undefined * FUN_100014d0(void)

{
  return Ordinal_5748_exref;
}

/* 100014e0  FUN_100014e0  (function table) */
undefined ** FUN_100014e0(void)

{
  return &PTR_FUN_10006198;
}

/* 100014f0  FUN_100014f0  (function table) */
void FUN_100014f0(void)

{
  FUN_10001500();
  FUN_100015e0();
  return;
}

/* 10001500  FUN_10001500  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10001500(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001558;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_403(&DAT_100061d0,&PTR_s_CAboutPropPage_10008078,0,"TegoDS.CAboutPropPage");
  _DAT_100086d8 = &PTR_Ordinal_3202_100061e0;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001570  FUN_10001570  (function table) */
void * __thiscall FUN_10001570(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_100015bf;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_100015c9();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 100015c9  FUN_100015c9  (analyzer) */
void FUN_100015c9(void)

{
  Ordinal_651();
  return;
}

/* 100015e0  FUN_100015e0  (analyzer) */
void FUN_100015e0(void)

{
  _atexit(FUN_100015f0);
  return;
}

/* 100015f0  FUN_100015f0  (code operand) */
void FUN_100015f0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001631;
  *unaff_FS_OFFSET = &local_10;
  if ((DAT_100086d0 & 1) == 0) {
    local_8 = 0xffffffff;
    DAT_100086d0 = DAT_100086d0 | 1;
    FUN_1000163b();
  }
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 1000163b  FUN_1000163b  (analyzer) */
void FUN_1000163b(void)

{
  Ordinal_651();
  return;
}

/* 10001650  FUN_10001650  (function table) */
undefined4 FUN_10001650(undefined4 *param_1)

{
  *param_1 = 0x8552c7c1;
  param_1[1] = 0x11cfbadc;
  param_1[2] = 0x20005e95;
  param_1[3] = 0xbbf438af;
  return 0;
}

/* 10001680  FUN_10001680  (function table) */
void __thiscall FUN_10001680(void *this,int param_1)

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

/* 100016b0  FUN_100016b0  (analyzer) */
undefined4 * __fastcall FUN_100016b0(undefined4 *param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001702;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_406(0xca,0x66);
  *param_1 = &PTR_FUN_10006248;
  *unaff_FS_OFFSET = local_10;
  return param_1;
}

/* 10001720  FUN_10001720  (function table) */
void * __thiscall FUN_10001720(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_1000176f;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10001779();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10001779  FUN_10001779  (analyzer) */
void FUN_10001779(void)

{
  Ordinal_654();
  return;
}

/* 10001790  FUN_10001790  (function table) */
void FUN_10001790(undefined4 param_1)

{
  Ordinal_1986(param_1);
  return;
}

/* 100017a0  FUN_100017a0  (function table) */
undefined4 * FUN_100017a0(void)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_100017fb;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = (undefined4 *)Ordinal_729(0x240);
  local_8 = 0;
  puVar2 = (undefined4 *)0x0;
  if (puVar1 != (undefined4 *)0x0) {
    puVar2 = FUN_10001bb0(puVar1);
  }
  *unaff_FS_OFFSET = local_10;
  return puVar2;
}

/* 10001810  FUN_10001810  (function table) */
undefined * FUN_10001810(void)

{
  return Ordinal_1633_exref;
}

/* 10001820  thunk_FUN_10001830  (function table) */
/* Forwarding thunk. See assembly. */

/* 10001830  FUN_10001830  (analyzer) */
void FUN_10001830(void)

{
  Ordinal_265(&PTR_s_CTegoDSCtrl_10008308);
  return;
}

/* 10001840  FUN_10001840  (function table) */
undefined ** FUN_10001840(void)

{
  return &PTR_s_CTegoDSCtrl_10008308;
}

/* 10001850  FUN_10001850  (function table) */
undefined * FUN_10001850(void)

{
  return Ordinal_3738_exref;
}

/* 10001860  FUN_10001860  (function table) */
undefined ** FUN_10001860(void)

{
  return &PTR_FUN_10006330;
}

/* 10001870  FUN_10001870  (function table) */
undefined * FUN_10001870(void)

{
  return Ordinal_2176_exref;
}

/* 10001880  FUN_10001880  (function table) */
undefined ** FUN_10001880(void)

{
  return &PTR_FUN_10006368;
}

/* 10001890  FUN_10001890  (function table) */
undefined * FUN_10001890(void)

{
  return &DAT_10008328;
}

/* 100018a0  thunk_FUN_100018b0  (function table) */
/* Forwarding thunk. See assembly. */

/* 100018b0  FUN_100018b0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100018b0(void)

{
  _DAT_1000832c = &DAT_10006878;
  _DAT_10008328 = Ordinal_2358_exref;
  return;
}

/* 100018d0  FUN_100018d0  (function table) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * FUN_100018d0(int *param_1)

{
  if (DAT_10008330 == -1) {
    DAT_10008330 = 2;
    _DAT_10008730 = 0x1bbd0724;
    DAT_10008734 = 0x11cfb957;
    DAT_10008738 = 0x20005e95;
    DAT_1000873c = 0xbbf438af;
    DAT_10008740 = 0x8552c7c1;
    DAT_10008744 = 0x11cfbadc;
    DAT_10008748 = 0x20005e95;
    DAT_1000874c = 0xbbf438af;
  }
  *param_1 = DAT_10008330;
  return &DAT_10008730;
}

/* 10001940  FUN_10001940  (function table) */
void FUN_10001940(void)

{
  FUN_10001950();
  FUN_10001a30();
  return;
}

/* 10001950  FUN_10001950  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10001950(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_100019a8;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_403(&DAT_100068a0,&PTR_s_CTegoDSCtrl_10008308,0,"TEGODS.TegoDSCtrl.1");
  _DAT_10008750 = &PTR_Ordinal_3202_100068d0;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100019c0  FUN_100019c0  (function table) */
void * __thiscall FUN_100019c0(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001a0f;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10001a19();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10001a19  FUN_10001a19  (analyzer) */
void FUN_10001a19(void)

{
  Ordinal_651();
  return;
}

/* 10001a30  FUN_10001a30  (analyzer) */
void FUN_10001a30(void)

{
  _atexit(FUN_10001a40);
  return;
}

/* 10001a40  FUN_10001a40  (code operand) */
void FUN_10001a40(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001a81;
  *unaff_FS_OFFSET = &local_10;
  if ((DAT_10008728 & 1) == 0) {
    local_8 = 0xffffffff;
    DAT_10008728 = DAT_10008728 | 1;
    FUN_10001a8b();
  }
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001a8b  FUN_10001a8b  (analyzer) */
void FUN_10001a8b(void)

{
  Ordinal_651();
  return;
}

/* 10001aa0  FUN_10001aa0  (function table) */
undefined4 FUN_10001aa0(undefined4 *param_1)

{
  *param_1 = 0x1bbd0723;
  param_1[1] = 0x11cfb957;
  param_1[2] = 0x20005e95;
  param_1[3] = 0xbbf438af;
  return 0;
}

/* 10001ad0  FUN_10001ad0  (function table) */
undefined4 FUN_10001ad0(void)

{
  return 1;
}

/* 10001ae0  FUN_10001ae0  (function table) */
void FUN_10001ae0(LCID param_1,ITypeLib **param_2)

{
  LoadRegTypeLib((GUID *)&DAT_10006b30,1,0,param_1,param_2);
  return;
}

/* 10001b10  FUN_10001b10  (function table) */
void FUN_10001b10(void)

{
  Ordinal_1043(&DAT_10006b30);
  return;
}

/* 10001b20  FUN_10001b20  (function table) */
undefined4 FUN_10001b20(void)

{
  return 1;
}

/* 10001b30  FUN_10001b30  (function table) */
undefined4 FUN_10001b30(void)

{
  return 0x20191;
}

/* 10001b40  FUN_10001b40  (function table) */
void __thiscall FUN_10001b40(void *this,int param_1)

{
  undefined4 *puVar1;
  int iVar2;
  
  puVar1 = (undefined4 *)((int)this + 0x28);
  DAT_10008520 = *puVar1;
  DAT_10008524 = *(undefined4 *)((int)this + 0x2c);
  DAT_10008528 = *(undefined4 *)((int)this + 0x30);
  DAT_1000852c = *(uint *)((int)this + 0x34);
  if (param_1 == 0) {
    Ordinal_1084(puVar1,*(undefined4 *)((int)this + 0x40));
    return;
  }
  iVar2 = Ordinal_1035(puVar1,*(undefined4 *)((int)this + 0x40),1,1,2,0x20191,&DAT_10006b30,
                       0x10000001,DAT_1000852c & 0xffff0000);
  Ordinal_1071(*(undefined4 *)(iVar2 + 8));
  return;
}

/* 10001bb0  FUN_10001bb0  (analyzer) */
undefined4 * __fastcall FUN_10001bb0(undefined4 *param_1)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001d68;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_381();
  param_1[0x85] = &PTR_Ordinal_3185_10006b18;
  param_1[0x86] = 0;
  param_1[0x89] = 0;
  param_1[0x88] = 0;
  param_1[0x87] = 0;
  param_1[0x85] = &PTR_Ordinal_3185_10006950;
  param_1[0x8a] = &PTR_Ordinal_3185_10006b18;
  param_1[0x8b] = 0;
  param_1[0x8e] = 0;
  param_1[0x8d] = 0;
  param_1[0x8a] = &PTR_Ordinal_3185_10006938;
  local_8 = 4;
  param_1[0x8c] = 0;
  *param_1 = &PTR_FUN_10006968;
  Ordinal_3452(&DAT_100068b0,&DAT_100068c0);
  Ordinal_5317(0x29,0x26);
  param_1[0x82] = 0;
  param_1[0x84] = 0xffffffff;
  param_1[0x83] = 0;
  uVar3 = Ordinal_729(4);
  iVar1 = param_1[0x87];
  if (!SBORROW4(iVar1,iVar1)) {
    FUN_10004350(param_1 + 0x85,iVar1 + 1,-1);
  }
  *(undefined4 *)(param_1[0x86] + iVar1 * 4) = uVar3;
  puVar4 = (undefined2 *)Ordinal_729(0x20);
  puVar5 = (undefined2 *)0x0;
  local_8._0_1_ = 5;
  if (puVar4 != (undefined2 *)0x0) {
    puVar5 = FUN_10001000(puVar4);
  }
  local_8 = CONCAT31(local_8._1_3_,4);
  iVar1 = param_1[0x8c];
  if (!SBORROW4(iVar1,iVar1)) {
    FUN_10004500(param_1 + 0x8a,iVar1 + 1,-1);
  }
  iVar2 = param_1[0x8b];
  *unaff_FS_OFFSET = local_10;
  *(undefined2 **)(iVar2 + iVar1 * 4) = puVar5;
  param_1[0x8f] = 1;
  return param_1;
}

/* 10001d80  FUN_10001d80  (function table) */
undefined4 * __thiscall FUN_10001d80(void *this,byte param_1)

{
  FUN_10001da0(this);
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  return this;
}

/* 10001da0  FUN_10001da0  (analyzer) */
void __fastcall FUN_10001da0(undefined4 *param_1)

{
  int *piVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  int local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10001e2a;
  *param_1 = &PTR_FUN_10006968;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 2;
  FUN_10002dd0((int)param_1);
  piVar1 = (int *)param_1[0x83];
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
  }
  local_8._0_1_ = 1;
  FUN_10001e0e();
  local_8 = (uint)local_8._1_3_ << 8;
  FUN_10001e1c();
  local_8 = 0xffffffff;
  FUN_10001e34();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001e0e  FUN_10001e0e  (analyzer) */
void FUN_10001e0e(void)

{
  int unaff_EBP;
  
  FUN_10003fd0((undefined4 *)(*(int *)(unaff_EBP + -0x10) + 0x228));
  return;
}

/* 10001e1c  FUN_10001e1c  (analyzer) */
void FUN_10001e1c(void)

{
  int unaff_EBP;
  
  FUN_10003d70((undefined4 *)(*(int *)(unaff_EBP + -0x10) + 0x214));
  return;
}

/* 10001e34  FUN_10001e34  (analyzer) */
void FUN_10001e34(void)

{
  Ordinal_632();
  return;
}

/* 10001e40  FUN_10001e40  (function table) */
void __thiscall FUN_10001e40(void *this,undefined4 param_1,int *param_2)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001eea;
  *unaff_FS_OFFSET = &local_10;
  if ((*(int *)((int)this + 0x208) == 0) &&
     ((param_2[2] - *param_2 != 0x29 || (param_2[3] - param_2[1] != 0x26)))) {
    *(undefined4 *)((int)this + 0x208) = 1;
    Ordinal_5241(0x29,0x26);
  }
  else {
    *(undefined4 *)((int)this + 0x208) = 0;
    Ordinal_426();
    local_8 = 0;
    Ordinal_1874(0xc9);
    Ordinal_4999(param_1,param_2,param_2);
    local_8 = 0xffffffff;
    FUN_10001ee2();
  }
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001ee2  FUN_10001ee2  (analyzer) */
void FUN_10001ee2(void)

{
  Ordinal_665();
  return;
}

/* 10001f00  FUN_10001f00  (function table) */
void __thiscall FUN_10001f00(void *this,undefined4 param_1)

{
  Ordinal_2378((int)this + 0x48,0x10000,1);
  Ordinal_2223(param_1);
  return;
}

/* 10001f40  Ordinal_4403  (function table) */
/* Forwarding thunk. See assembly. */

/* 10001f50  AboutBox  (ActiveX dispatch) */
void __thiscall AboutBox(void *this)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10001fa7;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_315(1,0);
  local_8 = 0;
  Ordinal_2199();
  local_8 = 0xffffffff;
  FUN_10001f9f();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10001f9f  FUN_10001f9f  (analyzer) */
void FUN_10001f9f(void)

{
  Ordinal_570();
  return;
}

/* 10001fc0  FUN_10001fc0  (function table) */
void FUN_10001fc0(void)

{
  int iVar1;
  UINT UVar2;
  undefined4 uVar3;
  HFILE hFile;
  undefined4 *unaff_FS_OFFSET;
  CHAR local_150 [2];
  char acStack_14e [298];
  undefined1 local_24 [4];
  LPCSTR local_20;
  LPCSTR local_1c;
  undefined1 local_18 [4];
  LPCSTR local_14;
  undefined4 local_10;
  undefined1 *puStack_c;
  int local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10002495;
  *unaff_FS_OFFSET = &local_10;
  if ((DAT_10008864 == 1) && (iVar1 = Ordinal_1400(), iVar1 == 0)) {
    DAT_10008864 = 0;
    UVar2 = GetSystemDirectoryA(local_150,300);
    iVar1 = (int)(short)UVar2;
    if (local_150[iVar1 + -1] != '\\') {
      local_150[iVar1] = '\\';
      local_150[iVar1 + 1] = '\0';
    }
    Ordinal_486();
    local_8 = 0;
    uVar3 = Ordinal_483(local_150,s_TEGODS_LIC_100084cc);
    local_8._0_1_ = 1;
    uVar3 = Ordinal_819(&local_14,uVar3);
    local_8._0_1_ = 2;
    Ordinal_760(uVar3);
    local_8._0_1_ = 1;
    FUN_1000248d();
    local_8 = (uint)local_8._1_3_ << 8;
    FUN_10002485();
    hFile = _lopen(local_20,0);
    if (hFile == -1) {
      Ordinal_486();
      local_8._0_1_ = 3;
      Ordinal_486();
      local_8._0_1_ = 4;
      Ordinal_762(s_Missing_License_100084bc);
      Ordinal_762(s_Missing_License_for_the_100084a0);
      uVar3 = Ordinal_819(local_24,&local_14,s_TegoSoft_DirectSound_Based_Activ_10008470,
                          &DAT_1000849c);
      local_8._0_1_ = 5;
      uVar3 = Ordinal_819(local_18,uVar3);
      local_8._0_1_ = 6;
      Ordinal_760(uVar3);
      local_8._0_1_ = 5;
      FUN_1000246d();
      local_8._0_1_ = 4;
      FUN_10002465();
      uVar3 = Ordinal_819(local_18,&local_14,&DAT_1000846c);
      local_8._0_1_ = 7;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_1000245d();
      uVar3 = Ordinal_819(local_18,&local_14,s_Reasons_for_the_missing_license_c_10008440);
      local_8._0_1_ = 8;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_10002455();
      uVar3 = Ordinal_819(local_18,&local_14,&DAT_1000846c);
      local_8._0_1_ = 9;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_1000244d();
      uVar3 = Ordinal_819(local_18,&local_14,s_You_did_not_install_the_control_p_10008414);
      local_8._0_1_ = 10;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_10002445();
      uVar3 = Ordinal_819(local_18,&local_14,&DAT_10008410);
      local_8._0_1_ = 0xb;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_1000243d();
      uVar3 = Ordinal_819(local_18,&local_14,&DAT_1000840c);
      local_8._0_1_ = 0xc;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_10002435();
      uVar3 = Ordinal_819(local_18,&local_14,&DAT_10008410);
      local_8._0_1_ = 0xd;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_1000242d();
      uVar3 = Ordinal_819(local_18,&local_14,s_You_do_not_own_the_licensed_vers_100083d4);
      local_8._0_1_ = 0xe;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_10002425();
      uVar3 = Ordinal_819(local_18,&local_14,&DAT_1000846c);
      local_8._0_1_ = 0xf;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_1000241d();
      uVar3 = Ordinal_819(local_18,&local_14,s_For_more_information_contact_Teg_100083a8);
      local_8._0_1_ = 0x10;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_10002415();
      uVar3 = Ordinal_819(local_18,&local_14,&DAT_1000846c);
      local_8._0_1_ = 0x11;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_1000240d();
      uVar3 = Ordinal_819(local_18,&local_14,s_TegoSoft_Inc__10008398);
      local_8._0_1_ = 0x12;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_10002405();
      uVar3 = Ordinal_819(local_18,&local_14,s_P_O__Box_389_10008388);
      local_8._0_1_ = 0x13;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_100023fd();
      uVar3 = Ordinal_819(local_18,&local_14,s_Bellmore__NY_11710_10008370);
      local_8._0_1_ = 0x14;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_100023f5();
      uVar3 = Ordinal_819(local_18,&local_14,s_Web_Site__http___www_tegosoft_co_1000834c);
      local_8._0_1_ = 0x15;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_100023ed();
      uVar3 = Ordinal_819(local_18,&local_14,s_e_mail__ts_tegosoft_com_10008334);
      local_8._0_1_ = 0x16;
      Ordinal_760(uVar3);
      local_8._0_1_ = 4;
      FUN_100023e5();
      MessageBoxA((HWND)0x0,local_14,local_1c,0x2010);
      local_8._0_1_ = 3;
      FUN_10002475();
      local_8 = (uint)local_8._1_3_ << 8;
      FUN_1000247d();
    }
    else {
      _lclose(hFile);
    }
    local_8 = 0xffffffff;
    FUN_1000249f();
  }
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100023e5  FUN_100023e5  (analyzer) */
void FUN_100023e5(void)

{
  Ordinal_706();
  return;
}

/* 100023ed  FUN_100023ed  (analyzer) */
void FUN_100023ed(void)

{
  Ordinal_706();
  return;
}

/* 100023f5  FUN_100023f5  (analyzer) */
void FUN_100023f5(void)

{
  Ordinal_706();
  return;
}

/* 100023fd  FUN_100023fd  (analyzer) */
void FUN_100023fd(void)

{
  Ordinal_706();
  return;
}

/* 10002405  FUN_10002405  (analyzer) */
void FUN_10002405(void)

{
  Ordinal_706();
  return;
}

/* 1000240d  FUN_1000240d  (analyzer) */
void FUN_1000240d(void)

{
  Ordinal_706();
  return;
}

/* 10002415  FUN_10002415  (analyzer) */
void FUN_10002415(void)

{
  Ordinal_706();
  return;
}

/* 1000241d  FUN_1000241d  (analyzer) */
void FUN_1000241d(void)

{
  Ordinal_706();
  return;
}

/* 10002425  FUN_10002425  (analyzer) */
void FUN_10002425(void)

{
  Ordinal_706();
  return;
}

/* 1000242d  FUN_1000242d  (analyzer) */
void FUN_1000242d(void)

{
  Ordinal_706();
  return;
}

/* 10002435  FUN_10002435  (analyzer) */
void FUN_10002435(void)

{
  Ordinal_706();
  return;
}

/* 1000243d  FUN_1000243d  (analyzer) */
void FUN_1000243d(void)

{
  Ordinal_706();
  return;
}

/* 10002445  FUN_10002445  (analyzer) */
void FUN_10002445(void)

{
  Ordinal_706();
  return;
}

/* 1000244d  FUN_1000244d  (analyzer) */
void FUN_1000244d(void)

{
  Ordinal_706();
  return;
}

/* 10002455  FUN_10002455  (analyzer) */
void FUN_10002455(void)

{
  Ordinal_706();
  return;
}

/* 1000245d  FUN_1000245d  (analyzer) */
void FUN_1000245d(void)

{
  Ordinal_706();
  return;
}

/* 10002465  FUN_10002465  (analyzer) */
void FUN_10002465(void)

{
  Ordinal_706();
  return;
}

/* 1000246d  FUN_1000246d  (analyzer) */
void FUN_1000246d(void)

{
  Ordinal_706();
  return;
}

/* 10002475  FUN_10002475  (analyzer) */
void FUN_10002475(void)

{
  Ordinal_706();
  return;
}

/* 1000247d  FUN_1000247d  (analyzer) */
void FUN_1000247d(void)

{
  Ordinal_706();
  return;
}

/* 10002485  FUN_10002485  (analyzer) */
void FUN_10002485(void)

{
  Ordinal_706();
  return;
}

/* 1000248d  FUN_1000248d  (analyzer) */
void FUN_1000248d(void)

{
  Ordinal_706();
  return;
}

/* 1000249f  FUN_1000249f  (analyzer) */
void FUN_1000249f(void)

{
  Ordinal_706();
  return;
}

/* 100024b0  CreateSound  (ActiveX dispatch) */
int __thiscall CreateSound(void *this,byte *WavFilename)

{
  bool bVar1;
  undefined3 extraout_var;
  undefined4 uVar2;
  int iVar3;
  uint uVar4;
  undefined4 *puVar5;
  undefined2 *puVar6;
  undefined4 *puVar7;
  undefined4 *unaff_FS_OFFSET;
  byte *pbVar8;
  short *psVar9;
  undefined4 local_54;
  undefined4 local_50;
  undefined4 local_4c;
  undefined4 local_48;
  undefined4 *local_44;
  void *local_40;
  undefined4 local_3c;
  undefined4 local_38;
  undefined4 local_34;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  undefined2 local_24;
  undefined2 uStack_22;
  void *local_20;
  int *local_1c;
  FILE *local_18;
  undefined2 *local_14;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10002964;
  *unaff_FS_OFFSET = &local_10;
  if ((*(int *)((int)this + 0x20c) != 0) ||
     (bVar1 = FUN_10002e80((int)this), CONCAT31(extraout_var,bVar1) != 0)) {
    uVar2 = Ordinal_729();
    iVar3 = *(int *)((int)this + 0x21c);
    FUN_10004350((void *)((int)this + 0x214),iVar3 + 1,-1);
    *(undefined4 *)(*(int *)((int)this + 0x218) + iVar3 * 4) = uVar2;
    psVar9 = (short *)0x10002531;
    local_14 = (undefined2 *)Ordinal_729();
    puVar6 = (undefined2 *)0x0;
    local_8 = 0;
    if (local_14 != (undefined2 *)0x0) {
      puVar6 = FUN_10001000(local_14);
    }
    local_8 = 0xffffffff;
    iVar3 = *(int *)((int)this + 0x230);
    if (!SBORROW4(iVar3,iVar3)) {
      psVar9 = (short *)(iVar3 + 1);
      FUN_10004500((void *)((int)this + 0x228),(uint)psVar9,-1);
    }
    *(undefined2 **)(*(int *)((int)this + 0x22c) + iVar3 * 4) = puVar6;
    local_14 = (undefined2 *)(*(int *)((int)this + 0x21c) + -1);
    puVar5 = *(undefined4 **)(*(int *)((int)this + 0x218) + (int)local_14 * 4);
    local_1c = (int *)*puVar5;
    puVar7 = *(undefined4 **)(*(int *)((int)this + 0x22c) + (int)local_14 * 4);
    local_18 = (FILE *)((int)register0x00000010 + -0x68);
    pbVar8 = WavFilename;
    Ordinal_483();
    local_8 = 0xffffffff;
    uVar2 = FUN_10002980((char *)pbVar8,psVar9);
    if ((char)uVar2 == '\0') {
      Ordinal_731();
      if (puVar7 != (undefined4 *)0x0) {
        FUN_10001030();
        Ordinal_731();
      }
      uVar4 = (*(int *)((int)this + 0x21c) - (int)local_14) - 1;
      puVar5 = (undefined4 *)(*(int *)((int)this + 0x218) + (int)local_14 * 4);
      iVar3 = 0;
      do {
        bVar1 = iVar3 != 0;
        iVar3 = iVar3 + -1;
      } while (bVar1);
      if (uVar4 != 0) {
        puVar7 = puVar5;
        for (uVar4 = uVar4 & 0x3fffffff; puVar5 = puVar5 + 1, uVar4 != 0; uVar4 = uVar4 - 1) {
          *puVar7 = *puVar5;
          puVar7 = puVar7 + 1;
        }
      }
      uVar4 = (*(int *)((int)this + 0x230) - (int)local_14) - 1;
      *(int *)((int)this + 0x21c) = *(int *)((int)this + 0x21c) + -1;
      puVar5 = (undefined4 *)(*(int *)((int)this + 0x22c) + (int)local_14 * 4);
      iVar3 = 0;
      do {
        bVar1 = iVar3 != 0;
        iVar3 = iVar3 + -1;
      } while (bVar1);
      if (uVar4 != 0) {
        puVar7 = puVar5;
        for (uVar4 = uVar4 & 0x3fffffff; puVar5 = puVar5 + 1, uVar4 != 0; uVar4 = uVar4 - 1) {
          *puVar7 = *puVar5;
          puVar7 = puVar7 + 1;
        }
      }
      *(int *)((int)this + 0x230) = *(int *)((int)this + 0x230) + -1;
    }
    else {
      local_30 = *puVar7;
      local_2c = puVar7[1];
      local_28 = puVar7[2];
      _local_24 = CONCAT22((short)puVar7[4],*(undefined2 *)(puVar7 + 3));
      local_48 = 0;
      local_54 = 0x14;
      local_50 = 0xe2;
      if (*(int *)((int)this + 0x23c) != 0) {
        local_50 = 0x40e2;
      }
      local_4c = puVar7[6];
      local_44 = &local_30;
      iVar3 = (**(code **)(**(int **)((int)this + 0x20c) + 0xc))
                        (*(int **)((int)this + 0x20c),&local_54,&local_1c);
      *puVar5 = local_1c;
      if (iVar3 == 0) {
        (**(code **)(*local_1c + 0x2c))
                  (local_1c,0,puVar7[6] + -1,&local_20,&local_34,&local_38,&local_3c,0);
        local_40 = local_20;
        local_18 = fopen((char *)WavFilename,&DAT_100084d8);
        if (local_18 == (FILE *)0x0) {
          Ordinal_731(puVar5);
          if (puVar7 != (undefined4 *)0x0) {
            FUN_10001030();
            Ordinal_731(puVar7);
          }
          uVar4 = (*(int *)((int)this + 0x21c) - (int)local_14) - 1;
          puVar5 = (undefined4 *)(*(int *)((int)this + 0x218) + (int)local_14 * 4);
          iVar3 = 0;
          do {
            bVar1 = iVar3 != 0;
            iVar3 = iVar3 + -1;
          } while (bVar1);
          if (uVar4 != 0) {
            puVar7 = puVar5;
            for (uVar4 = uVar4 & 0x3fffffff; puVar5 = puVar5 + 1, uVar4 != 0; uVar4 = uVar4 - 1) {
              *puVar7 = *puVar5;
              puVar7 = puVar7 + 1;
            }
          }
          uVar4 = (*(int *)((int)this + 0x230) - (int)local_14) - 1;
          *(int *)((int)this + 0x21c) = *(int *)((int)this + 0x21c) + -1;
          puVar5 = (undefined4 *)(*(int *)((int)this + 0x22c) + (int)local_14 * 4);
          iVar3 = 0;
          do {
            bVar1 = iVar3 != 0;
            iVar3 = iVar3 + -1;
          } while (bVar1);
          if (uVar4 != 0) {
            puVar7 = puVar5;
            for (uVar4 = uVar4 & 0x3fffffff; puVar5 = puVar5 + 1, uVar4 != 0; uVar4 = uVar4 - 1) {
              *puVar7 = *puVar5;
              puVar7 = puVar7 + 1;
            }
          }
          *(int *)((int)this + 0x230) = *(int *)((int)this + 0x230) + -1;
        }
        else {
          iVar3 = fseek(local_18,puVar7[5],0);
          if (iVar3 == 0) {
            fread(local_40,1,puVar7[6],local_18);
            fclose(local_18);
            (**(code **)(*local_1c + 0x4c))(local_1c,local_20,local_34,local_38,local_3c);
            goto LAB_100024e7;
          }
          fclose(local_18);
          Ordinal_731(puVar5);
          if (puVar7 != (undefined4 *)0x0) {
            FUN_10001030();
            Ordinal_731(puVar7);
          }
          uVar4 = (*(int *)((int)this + 0x21c) - (int)local_14) - 1;
          puVar5 = (undefined4 *)(*(int *)((int)this + 0x218) + (int)local_14 * 4);
          iVar3 = 0;
          do {
            bVar1 = iVar3 != 0;
            iVar3 = iVar3 + -1;
          } while (bVar1);
          if (uVar4 != 0) {
            puVar7 = puVar5;
            for (uVar4 = uVar4 & 0x3fffffff; puVar5 = puVar5 + 1, uVar4 != 0; uVar4 = uVar4 - 1) {
              *puVar7 = *puVar5;
              puVar7 = puVar7 + 1;
            }
          }
          uVar4 = (*(int *)((int)this + 0x230) - (int)local_14) - 1;
          *(int *)((int)this + 0x21c) = *(int *)((int)this + 0x21c) + -1;
          puVar5 = (undefined4 *)(*(int *)((int)this + 0x22c) + (int)local_14 * 4);
          iVar3 = 0;
          do {
            bVar1 = iVar3 != 0;
            iVar3 = iVar3 + -1;
          } while (bVar1);
          if (uVar4 != 0) {
            puVar7 = puVar5;
            for (uVar4 = uVar4 & 0x3fffffff; puVar5 = puVar5 + 1, uVar4 != 0; uVar4 = uVar4 - 1) {
              *puVar7 = *puVar5;
              puVar7 = puVar7 + 1;
            }
          }
          *(int *)((int)this + 0x230) = *(int *)((int)this + 0x230) + -1;
        }
      }
      else {
        Ordinal_731(puVar5);
        if (puVar7 != (undefined4 *)0x0) {
          FUN_10001030();
          Ordinal_731(puVar7);
        }
        uVar4 = (*(int *)((int)this + 0x21c) - (int)local_14) - 1;
        puVar5 = (undefined4 *)(*(int *)((int)this + 0x218) + (int)local_14 * 4);
        iVar3 = 0;
        do {
          bVar1 = iVar3 != 0;
          iVar3 = iVar3 + -1;
        } while (bVar1);
        if (uVar4 != 0) {
          puVar7 = puVar5;
          for (uVar4 = uVar4 & 0x3fffffff; puVar5 = puVar5 + 1, uVar4 != 0; uVar4 = uVar4 - 1) {
            *puVar7 = *puVar5;
            puVar7 = puVar7 + 1;
          }
        }
        uVar4 = (*(int *)((int)this + 0x230) - (int)local_14) - 1;
        *(int *)((int)this + 0x21c) = *(int *)((int)this + 0x21c) + -1;
        puVar5 = (undefined4 *)(*(int *)((int)this + 0x22c) + (int)local_14 * 4);
        iVar3 = 0;
        do {
          bVar1 = iVar3 != 0;
          iVar3 = iVar3 + -1;
        } while (bVar1);
        if (uVar4 != 0) {
          puVar7 = puVar5;
          for (uVar4 = uVar4 & 0x3fffffff; puVar5 = puVar5 + 1, uVar4 != 0; uVar4 = uVar4 - 1) {
            *puVar7 = *puVar5;
            puVar7 = puVar7 + 1;
          }
        }
        *(int *)((int)this + 0x230) = *(int *)((int)this + 0x230) + -1;
      }
    }
  }
  local_14 = (undefined2 *)0xffffffff;
LAB_100024e7:
  *unaff_FS_OFFSET = local_10;
  return (int)local_14;
}

/* 10002980  FUN_10002980  (analyzer) */
undefined4 FUN_10002980(char *param_1,short *param_2)

{
  short *psVar1;
  int iVar2;
  undefined4 uVar3;
  FILE *_File;
  size_t sVar4;
  undefined4 *unaff_FS_OFFSET;
  char **ppcVar5;
  undefined1 auStack_3c [4];
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined1 *local_1c;
  short local_16;
  short local_14;
  short local_12;
  undefined4 local_10;
  undefined1 *puStack_c;
  uint local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10002c7e;
  *unaff_FS_OFFSET = &local_10;
  local_1c = auStack_3c;
  ppcVar5 = &param_1;
  local_8 = 0;
  Ordinal_481();
  local_8 = local_8 & 0xffffff00;
  iVar2 = FUN_10002c90((char *)ppcVar5);
  psVar1 = param_2;
  *(int *)(param_2 + 10) = iVar2;
  if (iVar2 != 0) {
    _File = fopen(param_1,&DAT_100084d8);
    if (_File != (FILE *)0x0) {
      iVar2 = fseek(_File,iVar2 + -4,0);
      if (iVar2 == 0) {
        local_2c = 0;
        sVar4 = fread(&local_2c,1,4,_File);
        if (sVar4 == 4) {
          *(undefined4 *)(psVar1 + 0xc) = local_2c;
          iVar2 = fseek(_File,0x14,0);
          if (iVar2 == 0) {
            local_12 = 0;
            sVar4 = fread(&local_12,1,2,_File);
            if (sVar4 == 2) {
              *psVar1 = local_12;
              if (local_12 == 1) {
                iVar2 = fseek(_File,0x16,0);
                if (iVar2 == 0) {
                  local_16 = 0;
                  sVar4 = fread(&local_16,1,2,_File);
                  if (sVar4 == 2) {
                    psVar1[1] = local_16;
                    iVar2 = fseek(_File,0x18,0);
                    if (iVar2 == 0) {
                      local_28 = 0;
                      sVar4 = fread(&local_28,1,4,_File);
                      if (sVar4 == 4) {
                        *(undefined4 *)(psVar1 + 2) = local_28;
                        iVar2 = fseek(_File,0x1c,0);
                        if (iVar2 == 0) {
                          local_24 = 0;
                          sVar4 = fread(&local_24,1,4,_File);
                          if (sVar4 == 4) {
                            *(undefined4 *)(psVar1 + 4) = local_24;
                            iVar2 = fseek(_File,0x20,0);
                            if (iVar2 == 0) {
                              local_14 = 0;
                              sVar4 = fread(&local_14,1,2,_File);
                              if (sVar4 == 2) {
                                psVar1[6] = local_14;
                                iVar2 = fseek(_File,0x22,0);
                                if (iVar2 == 0) {
                                  local_20 = 0;
                                  sVar4 = fread(&local_20,1,2,_File);
                                  if (sVar4 == 2) {
                                    *(undefined4 *)(psVar1 + 8) = local_20;
                                    fclose(_File);
                                    local_8 = 0xffffffff;
                                    FUN_10002c88();
                                    uVar3 = 1;
                                    goto LAB_100029df;
                                  }
                                  fclose(_File);
                                }
                                else {
                                  fclose(_File);
                                }
                              }
                              else {
                                fclose(_File);
                              }
                            }
                            else {
                              fclose(_File);
                            }
                          }
                          else {
                            fclose(_File);
                          }
                        }
                        else {
                          fclose(_File);
                        }
                      }
                      else {
                        fclose(_File);
                      }
                    }
                    else {
                      fclose(_File);
                    }
                  }
                  else {
                    fclose(_File);
                  }
                }
                else {
                  fclose(_File);
                }
              }
              else {
                fclose(_File);
              }
            }
            else {
              fclose(_File);
            }
          }
          else {
            fclose(_File);
          }
        }
        else {
          fclose(_File);
        }
      }
      else {
        fclose(_File);
      }
    }
  }
  local_8 = 0xffffffff;
  FUN_10002c88();
  uVar3 = 0;
LAB_100029df:
  *unaff_FS_OFFSET = local_10;
  return uVar3;
}

/* 10002c88  FUN_10002c88  (analyzer) */
void FUN_10002c88(void)

{
  Ordinal_706();
  return;
}

/* 10002c90  FUN_10002c90  (analyzer) */
int FUN_10002c90(char *param_1)

{
  FILE *_File;
  size_t sVar1;
  undefined4 *unaff_FS_OFFSET;
  long local_18;
  char local_14;
  char local_13;
  char local_12;
  char local_11;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10002db0;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0;
  _File = fopen(param_1,&DAT_100084d8);
  if (_File != (FILE *)0x0) {
    local_18 = 0;
    do {
      fseek(_File,local_18,0);
      sVar1 = fread(&local_14,1,1,_File);
      if ((((sVar1 != 1) || (sVar1 = fread(&local_13,1,1,_File), sVar1 != 1)) ||
          (sVar1 = fread(&local_12,1,1,_File), sVar1 != 1)) ||
         (sVar1 = fread(&local_11,1,1,_File), sVar1 != 1)) break;
      if (((local_14 == 'd') && (local_13 == 'a')) && ((local_12 == 't' && (local_11 == 'a'))))
      goto LAB_10002d85;
      local_18 = local_18 + 1;
    } while (local_18 < 0x2711);
    local_18 = 0;
LAB_10002d85:
    fclose(_File);
    local_8 = 0xffffffff;
    if (local_18 != 0) {
      FUN_10002dba();
      local_18 = local_18 + 8;
      goto LAB_10002cdb;
    }
  }
  local_8 = 0xffffffff;
  FUN_10002dba();
  local_18 = 0;
LAB_10002cdb:
  *unaff_FS_OFFSET = local_10;
  return local_18;
}

/* 10002dba  FUN_10002dba  (analyzer) */
void FUN_10002dba(void)

{
  Ordinal_706();
  return;
}

/* 10002dd0  FUN_10002dd0  (analyzer) */
void __fastcall FUN_10002dd0(int param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  iVar2 = *(int *)(param_1 + 0x21c);
  iVar3 = 0;
  for (iVar4 = 0; iVar4 < iVar2; iVar4 = iVar4 + 1) {
    Ordinal_731(*(undefined4 *)(*(int *)(param_1 + 0x218) + iVar3));
    iVar1 = *(int *)(*(int *)(param_1 + 0x22c) + iVar3);
    if (iVar1 != 0) {
      FUN_10001030();
      Ordinal_731(iVar1);
    }
    iVar3 = iVar3 + 4;
  }
  FUN_10004350((void *)(param_1 + 0x214),0,-1);
  if (*(int *)(param_1 + 0x22c) != 0) {
    for (iVar2 = *(int *)(param_1 + 0x230); iVar2 != 0; iVar2 = iVar2 + -1) {
    }
    Ordinal_731(*(int *)(param_1 + 0x22c));
    *(undefined4 *)(param_1 + 0x22c) = 0;
  }
  *(undefined4 *)(param_1 + 0x234) = 0;
  *(undefined4 *)(param_1 + 0x230) = 0;
  return;
}

/* 10002e80  FUN_10002e80  (analyzer) */
bool __fastcall FUN_10002e80(int param_1)

{
  int *piVar1;
  int iVar2;
  HWND pHVar3;
  
  iVar2 = DirectSoundCreate(0,(undefined4 *)(param_1 + 0x20c),0);
  if (iVar2 != 0) {
    return false;
  }
  pHVar3 = *(HWND *)(param_1 + 0x210);
  if (pHVar3 == (HWND)0xffffffff) {
    pHVar3 = GetActiveWindow();
  }
  piVar1 = *(int **)(param_1 + 0x20c);
  iVar2 = (**(code **)(*piVar1 + 0x18))(piVar1,pHVar3,1);
  return iVar2 == 0;
}

/* 10002ed0  PlayBytes  (ActiveX dispatch) */
int __thiscall PlayBytes(void *this,int SoundHandle,int FromByte,int ToByte)

{
  int *piVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  iVar2 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar2 + 0x18) == 0) {
    return 0;
  }
  if (-1 < FromByte) {
    (**(code **)(*piVar1 + 0x34))(piVar1,FromByte);
  }
  *(int *)(iVar2 + 0x1c) = ToByte;
  iVar2 = (**(code **)(*piVar1 + 0x30))(piVar1,0,0,0);
  return (uint)(iVar2 == 0);
}

/* 10002f40  DeleteSound  (ActiveX dispatch) */
void __thiscall DeleteSound(void *this,int SoundHandle)

{
  int iVar1;
  int *piVar2;
  
  if ((0 < SoundHandle) && (SoundHandle <= *(int *)((int)this + 0x21c) + -1)) {
    iVar1 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
    piVar2 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
    (**(code **)(*piVar2 + 0x48))(piVar2);
    *(undefined4 *)(iVar1 + 0x18) = 0;
  }
  return;
}

/* 10002f80  PlayLoop  (ActiveX dispatch) */
int __thiscall PlayLoop(void *this,int SoundHandle)

{
  int *piVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  iVar2 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar2 + 0x18) == 0) {
    return 0;
  }
  *(undefined4 *)(iVar2 + 0x1c) = 0xffffffff;
  iVar2 = (**(code **)(*piVar1 + 0x30))(piVar1,0,0,1);
  return (uint)(iVar2 == 0);
}

/* 10002fe0  Stop  (ActiveX dispatch) */
int __thiscall Stop(void *this,int SoundHandle)

{
  int *piVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  iVar2 = (**(code **)(*piVar1 + 0x48))(piVar1);
  return (uint)(iVar2 == 0);
}

/* 10003020  SetSoundHWnd  (ActiveX dispatch) */
void __thiscall SetSoundHWnd(void *this,int SoundHWnd)

{
  *(int *)((int)this + 0x210) = SoundHWnd;
  return;
}

/* 10003030  ScanPlayback  (ActiveX dispatch) */
void __thiscall ScanPlayback(void *this)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  uint local_c;
  int local_8;
  undefined1 local_4 [4];
  
  local_8 = *(int *)((int)this + 0x21c) + -1;
  if (0 < local_8) {
    iVar3 = 4;
    do {
      piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + iVar3);
      iVar2 = *(int *)(*(int *)((int)this + 0x22c) + iVar3);
      if ((*(int *)(iVar2 + 0x18) != 0) && (-1 < *(int *)(iVar2 + 0x1c))) {
        local_c = 0;
        (**(code **)(*piVar1 + 0x10))(piVar1,&local_c,local_4);
        if (*(uint *)(iVar2 + 0x1c) <= local_c) {
          (**(code **)(*piVar1 + 0x48))(piVar1);
        }
      }
      iVar3 = iVar3 + 4;
      local_8 = local_8 + -1;
    } while (local_8 != 0);
  }
  return;
}

/* 100030b0  StopAllSounds  (ActiveX dispatch) */
void __thiscall StopAllSounds(void *this)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  
  iVar2 = *(int *)((int)this + 0x21c) + -1;
  if (0 < iVar2) {
    iVar3 = 4;
    do {
      iVar3 = iVar3 + 4;
      piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + -4 + iVar3);
      (**(code **)(*piVar1 + 0x48))(piVar1);
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  return;
}

/* 100030f0  PlaySamples  (ActiveX dispatch) */
int __thiscall PlaySamples(void *this,int SoundHandle,int FromSample,int ToSample)

{
  int iVar1;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  iVar1 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar1 + 0x18) == 0) {
    return 0;
  }
  iVar1 = (uint)*(ushort *)(iVar1 + 2) * (*(uint *)(iVar1 + 0x10) >> 3);
  iVar1 = PlayBytes(this,SoundHandle,iVar1 * FromSample,iVar1 * ToSample);
  return iVar1;
}

/* 10003150  PlayMs  (ActiveX dispatch) */
int __thiscall PlayMs(void *this,int SoundHandle,int FromMs,int ToMs)

{
  uint uVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  iVar2 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar2 + 0x18) == 0) {
    return 0;
  }
  uVar1 = *(uint *)(iVar2 + 4) / 1000;
  iVar2 = PlaySamples(this,SoundHandle,uVar1 * FromMs,uVar1 * ToMs);
  return iVar2;
}

/* 100031b0  GetBytePos  (ActiveX dispatch) */
int __thiscall GetBytePos(void *this,int SoundHandle)

{
  int *piVar1;
  undefined4 *puVar2;
  undefined4 local_8;
  undefined1 local_4 [4];
  
  puVar2 = &local_8;
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  if (*(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18) == 0) {
    return 0;
  }
  local_8 = 0;
  (**(code **)(*piVar1 + 0x10))(piVar1,&local_8,local_4);
  return (int)(undefined1 *)puVar2;
}

/* 10003220  GetSamplePos  (ActiveX dispatch) */
int __thiscall GetSamplePos(void *this,int SoundHandle)

{
  int iVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  iVar1 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar1 + 0x18) == 0) {
    return 0;
  }
  iVar2 = GetBytePos(this,SoundHandle);
  return iVar2 / (int)((*(uint *)(iVar1 + 0x10) >> 3) * (uint)*(ushort *)(iVar1 + 2));
}

/* 10003270  GetMsPos  (ActiveX dispatch) */
int __thiscall GetMsPos(void *this,int SoundHandle)

{
  int iVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  iVar1 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar1 + 0x18) == 0) {
    return 0;
  }
  iVar2 = GetSamplePos(this,SoundHandle);
  return iVar2 / (int)(*(uint *)(iVar1 + 4) / 1000);
}

/* 100032d0  SetBytePos  (ActiveX dispatch) */
int __thiscall SetBytePos(void *this,int SoundHandle,int BytePos)

{
  int *piVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  if (*(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18) == 0) {
    return 0;
  }
  iVar2 = (**(code **)(*piVar1 + 0x34))(piVar1,BytePos);
  return (uint)(iVar2 == 0);
}

/* 10003330  SetSamplePos  (ActiveX dispatch) */
int __thiscall SetSamplePos(void *this,int SoundHandle,int SamplePos)

{
  int *piVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  iVar2 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar2 + 0x18) == 0) {
    return 0;
  }
  iVar2 = (**(code **)(*piVar1 + 0x34))
                    (piVar1,(*(uint *)(iVar2 + 0x10) >> 3) * (uint)*(ushort *)(iVar2 + 2) *
                            SamplePos);
  return (uint)(iVar2 == 0);
}

/* 100033a0  SetMsPos  (ActiveX dispatch) */
int __thiscall SetMsPos(void *this,int SoundHandle,int MsPos)

{
  int *piVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  iVar2 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar2 + 0x18) == 0) {
    return 0;
  }
  iVar2 = (**(code **)(*piVar1 + 0x34))
                    (piVar1,(*(uint *)(iVar2 + 0x10) >> 3) * (uint)*(ushort *)(iVar2 + 2) *
                            (*(uint *)(iVar2 + 4) / 1000) * MsPos);
  return (uint)(iVar2 == 0);
}

/* 10003420  GetLengthInBytes  (ActiveX dispatch) */
int __thiscall GetLengthInBytes(void *this,int SoundHandle)

{
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  return *(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18);
}

/* 10003450  GetLengthInSamples  (ActiveX dispatch) */
int __thiscall GetLengthInSamples(void *this,int SoundHandle)

{
  int iVar1;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  iVar1 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  return *(int *)(iVar1 + 0x18) /
         (int)((*(uint *)(iVar1 + 0x10) >> 3) * (uint)*(ushort *)(iVar1 + 2));
}

/* 10003490  GetLengthInMs  (ActiveX dispatch) */
int __thiscall GetLengthInMs(void *this,int SoundHandle)

{
  int iVar1;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  iVar1 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  return (*(int *)(iVar1 + 0x18) /
         (int)((*(uint *)(iVar1 + 0x10) >> 3) * (uint)*(ushort *)(iVar1 + 2))) /
         (int)(*(uint *)(iVar1 + 4) / 1000);
}

/* 100034f0  IsPlaying  (ActiveX dispatch) */
int __thiscall IsPlaying(void *this,int SoundHandle)

{
  int *piVar1;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  if (*(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18) == 0) {
    return 0;
  }
  (**(code **)(*piVar1 + 0x24))(piVar1);
  return 0;
}

/* 10003560  SetVolume  (ActiveX dispatch) */
int __thiscall SetVolume(void *this,int SoundHandle,int lVolume)

{
  int *piVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  if (*(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18) == 0) {
    return 0;
  }
  iVar2 = (**(code **)(*piVar1 + 0x3c))(piVar1,lVolume);
  return (uint)(iVar2 == 0);
}

/* 100035c0  GetVolume  (ActiveX dispatch) */
int __thiscall GetVolume(void *this,int SoundHandle)

{
  int *piVar1;
  undefined4 local_4;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  if (*(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18) == 0) {
    return 0;
  }
  local_4 = 0;
  (**(code **)(*piVar1 + 0x18))(piVar1);
  return (int)(undefined1 *)&local_4;
}

/* 10003630  GetSamplingRate  (ActiveX dispatch) */
int __thiscall GetSamplingRate(void *this,int SoundHandle)

{
  int iVar1;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  iVar1 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar1 + 0x18) == 0) {
    return 0;
  }
  return *(int *)(iVar1 + 4);
}

/* 10003670  SetFrequency  (ActiveX dispatch) */
int __thiscall SetFrequency(void *this,int SoundHandle,int lFrequency)

{
  int *piVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  if (*(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18) == 0) {
    return 0;
  }
  iVar2 = (**(code **)(*piVar1 + 0x44))(piVar1,lFrequency);
  return (uint)(iVar2 == 0);
}

/* 100036d0  GetFrequency  (ActiveX dispatch) */
int __thiscall GetFrequency(void *this,int SoundHandle)

{
  int *piVar1;
  undefined4 local_4;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  if (*(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18) == 0) {
    return 0;
  }
  local_4 = 0;
  (**(code **)(*piVar1 + 0x20))(piVar1);
  return (int)(undefined1 *)&local_4;
}

/* 10003740  SetPan  (ActiveX dispatch) */
int __thiscall SetPan(void *this,int SoundHandle,int lPan)

{
  int *piVar1;
  int iVar2;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  if (*(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18) == 0) {
    return 0;
  }
  iVar2 = (**(code **)(*piVar1 + 0x40))(piVar1,lPan);
  return (uint)(iVar2 == 0);
}

/* 100037a0  FUN_100037a0  (function table) */
undefined4 * __thiscall FUN_100037a0(void *this,byte param_1)

{
  *(undefined ***)this = &PTR_Ordinal_3185_10006b18;
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  return this;
}

/* 100037c0  FUN_100037c0  (analyzer) */
void __fastcall FUN_100037c0(undefined4 *param_1)

{
  *param_1 = &PTR_Ordinal_3185_10006b18;
  return;
}

/* 100037d0  GetPan  (ActiveX dispatch) */
int __thiscall GetPan(void *this,int SoundHandle)

{
  int *piVar1;
  undefined4 local_4;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  piVar1 = (int *)**(undefined4 **)(*(int *)((int)this + 0x218) + SoundHandle * 4);
  if (*(int *)(*(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4) + 0x18) == 0) {
    return 0;
  }
  local_4 = 0;
  (**(code **)(*piVar1 + 0x1c))(piVar1);
  return (int)(undefined1 *)&local_4;
}

/* 10003840  GetOcxVersion  (ActiveX dispatch) */
ushort * __thiscall GetOcxVersion(void *this)

{
  ushort *puVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_100038a7;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_486();
  local_8 = 0;
  Ordinal_762(s_3_0_0_5_100084dc);
  puVar1 = (ushort *)Ordinal_1387();
  local_8 = 0xffffffff;
  FUN_1000389f();
  *unaff_FS_OFFSET = local_10;
  return puVar1;
}

/* 1000389f  FUN_1000389f  (analyzer) */
void FUN_1000389f(void)

{
  Ordinal_706();
  return;
}

/* 100038c0  GetNumChannels  (ActiveX dispatch) */
int __thiscall GetNumChannels(void *this,int SoundHandle)

{
  int iVar1;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  iVar1 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar1 + 0x18) == 0) {
    return 0;
  }
  return (uint)*(ushort *)(iVar1 + 2);
}

/* 10003900  GetNumBitsPerSample  (ActiveX dispatch) */
int __thiscall GetNumBitsPerSample(void *this,int SoundHandle)

{
  int iVar1;
  
  if ((SoundHandle < 1) || (*(int *)((int)this + 0x21c) + -1 < SoundHandle)) {
    return 0;
  }
  iVar1 = *(int *)(*(int *)((int)this + 0x22c) + SoundHandle * 4);
  if (*(int *)(iVar1 + 0x18) == 0) {
    return 0;
  }
  return *(int *)(iVar1 + 0x10);
}

/* 10003940  EnableBackgroundSound  (ActiveX dispatch) */
void __thiscall EnableBackgroundSound(void *this)

{
  *(undefined4 *)((int)this + 0x23c) = 1;
  return;
}

/* 10003950  DisableBackgroundSound  (ActiveX dispatch) */
void __thiscall DisableBackgroundSound(void *this)

{
  *(undefined4 *)((int)this + 0x23c) = 0;
  return;
}

/* 10003960  IsOcxVersionOlderThan  (ActiveX dispatch) */
int __thiscall IsOcxVersionOlderThan(void *this,int v1,int v2,int v3,int v4)

{
  if (3 < v1) {
    return 1;
  }
  if (v1 < 3) {
    return 0;
  }
  if (0 < v2) {
    return 1;
  }
  if (v2 < 0) {
    return 0;
  }
  if (0 < v3) {
    return 1;
  }
  if (v3 < 0) {
    return 0;
  }
  if (v4 < 6) {
    return 0;
  }
  return 1;
}

/* 100039c0  IsOcxVersionNewerThan  (ActiveX dispatch) */
int __thiscall IsOcxVersionNewerThan(void *this,int v1,int v2,int v3,int v4)

{
  if (v1 < 3) {
    return 1;
  }
  if (3 < v1) {
    return 0;
  }
  if (v2 < 0) {
    return 1;
  }
  if (0 < v2) {
    return 0;
  }
  if (v3 < 0) {
    return 1;
  }
  if (0 < v3) {
    return 0;
  }
  if (v4 < 5) {
    return 1;
  }
  return 0;
}

/* 10003a20  IsOcxVersionEqualTo  (ActiveX dispatch) */
int __thiscall IsOcxVersionEqualTo(void *this,int v1,int v2,int v3,int v4)

{
  if ((((v1 == 3) && (v2 == 0)) && (v3 == 0)) && (v4 == 5)) {
    return 1;
  }
  return 0;
}

/* 10003a50  CalcDistance  (ActiveX dispatch) */
int __thiscall CalcDistance(void *this,int x1,int y1,int x2,int y2)

{
  longlong lVar1;
  
  lVar1 = ftol(SQRT((float10)((y2 - y1) * (y2 - y1) + (x2 - x1) * (x2 - x1))));
  return (int)lVar1;
}

/* 10003a80  SelectWavFile  (ActiveX dispatch) */
ushort * __thiscall SelectWavFile(void *this)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 *unaff_FS_OFFSET;
  ushort *local_18 [2];
  undefined4 local_10;
  undefined1 *puStack_c;
  int local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10003b56;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_486();
  local_8 = 0;
  Ordinal_341(1,&DAT_100084e8,0,6,s_wav_sound_files____wav____wav_Al_100084ec,0);
  local_8._0_1_ = 1;
  iVar1 = Ordinal_2200();
  if (iVar1 == 2) {
    Ordinal_762(&DAT_100084e4);
  }
  else {
    uVar2 = Ordinal_3046(local_18);
    local_8._0_1_ = 2;
    Ordinal_760(uVar2);
    local_8._0_1_ = 1;
    FUN_10003b43();
  }
  local_18[0] = (ushort *)Ordinal_1387();
  local_8 = (uint)local_8._1_3_ << 8;
  FUN_10003b4b();
  local_8 = 0xffffffff;
  FUN_10003b60();
  *unaff_FS_OFFSET = local_10;
  return local_18[0];
}

/* 10003b43  FUN_10003b43  (analyzer) */
void FUN_10003b43(void)

{
  Ordinal_706();
  return;
}

/* 10003b4b  FUN_10003b4b  (analyzer) */
void FUN_10003b4b(void)

{
  FUN_10003b70();
  return;
}

/* 10003b60  FUN_10003b60  (analyzer) */
void FUN_10003b60(void)

{
  Ordinal_706();
  return;
}

/* 10003b70  FUN_10003b70  (analyzer) */
void FUN_10003b70(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10003bc2;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0;
  FUN_10003bb4();
  local_8 = 0xffffffff;
  FUN_10003bcc();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10003bb4  FUN_10003bb4  (analyzer) */
void FUN_10003bb4(void)

{
  Ordinal_706();
  return;
}

/* 10003bcc  FUN_10003bcc  (analyzer) */
void FUN_10003bcc(void)

{
  FUN_100046d0();
  return;
}

/* 10003be0  FUN_10003be0  (analyzer) */
undefined4 FUN_10003be0(undefined4 param_1,uchar *param_2)

{
  int iVar1;
  int iVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  uint local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10003c91;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 1;
  iVar1 = _mbscmp(param_2,&DAT_100084e4);
  if (iVar1 == 0) {
    Ordinal_483(&DAT_100084e4);
  }
  else {
    iVar1 = Ordinal_5031(0x5c);
    iVar2 = Ordinal_5031(0x2f);
    if (iVar1 <= iVar2) {
      iVar1 = iVar2;
    }
    Ordinal_5049(param_1,(*(int *)(param_2 + -8) - iVar1) + -1);
  }
  local_8 = local_8 & 0xffffff00;
  FUN_10003c9b();
  *unaff_FS_OFFSET = local_10;
  return param_1;
}

/* 10003c9b  FUN_10003c9b  (analyzer) */
void FUN_10003c9b(void)

{
  Ordinal_706();
  return;
}

/* 10003cb0  PathnameToFilename  (ActiveX dispatch) */
ushort * __thiscall PathnameToFilename(void *this,byte *Pathname)

{
  undefined4 uVar1;
  undefined4 *unaff_FS_OFFSET;
  ushort *local_18 [2];
  undefined4 local_10;
  undefined1 *puStack_c;
  uint local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10003d53;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_486();
  local_8 = 0;
  Ordinal_483();
  local_8 = local_8 & 0xffffff00;
  uVar1 = FUN_10003be0(local_18,Pathname);
  local_8._0_1_ = 2;
  Ordinal_760(uVar1);
  local_8 = (uint)local_8._1_3_ << 8;
  FUN_10003d43();
  local_18[0] = (ushort *)Ordinal_1387();
  local_8 = 0xffffffff;
  FUN_10003d5d();
  *unaff_FS_OFFSET = local_10;
  return local_18[0];
}

/* 10003d43  FUN_10003d43  (analyzer) */
void FUN_10003d43(void)

{
  Ordinal_706();
  return;
}

/* 10003d5d  FUN_10003d5d  (analyzer) */
void FUN_10003d5d(void)

{
  Ordinal_706();
  return;
}

/* 10003d70  FUN_10003d70  (analyzer) */
void __fastcall FUN_10003d70(undefined4 *param_1)

{
  int iVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10003dd5;
  *param_1 = &PTR_Ordinal_3185_10006950;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0;
  if (param_1[1] != 0) {
    for (iVar1 = param_1[2]; iVar1 != 0; iVar1 = iVar1 + -1) {
    }
    Ordinal_731(param_1[1],param_1);
  }
  local_8 = 0xffffffff;
  FUN_10003ddf();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10003ddf  FUN_10003ddf  (analyzer) */
void FUN_10003ddf(void)

{
  int unaff_EBP;
  
  FUN_100037c0(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10003df0  FUN_10003df0  (function table) */
void __thiscall FUN_10003df0(void *this,int param_1)

{
  uint uVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  undefined4 *puVar8;
  int unaff_retaddr;
  
  if ((*(byte *)(param_1 + 0x14) & 1) == 0) {
    Ordinal_5665(*(undefined4 *)((int)this + 8));
  }
  else {
    uVar1 = Ordinal_4826();
    if (uVar1 == 0) {
      if (*(int *)((int)this + 4) != 0) {
        for (iVar4 = *(int *)((int)this + 8); iVar4 != 0; iVar4 = iVar4 + -1) {
        }
        Ordinal_731(*(int *)((int)this + 4));
        *(undefined4 *)((int)this + 4) = 0;
      }
      *(undefined4 *)((int)this + 0xc) = 0;
      *(undefined4 *)((int)this + 8) = 0;
    }
    else if (*(int *)((int)this + 4) == 0) {
      puVar2 = (undefined4 *)Ordinal_729(uVar1 * 4);
      *(undefined4 **)((int)this + 4) = puVar2;
      for (uVar5 = uVar1 & 0x3fffffff; uVar7 = uVar1, uVar5 != 0; uVar5 = uVar5 - 1) {
        *puVar2 = 0;
        puVar2 = puVar2 + 1;
      }
      for (; uVar7 != 0; uVar7 = uVar7 - 1) {
      }
      *(uint *)((int)this + 0xc) = uVar1;
      *(uint *)((int)this + 8) = uVar1;
    }
    else if (*(int *)((int)this + 0xc) < (int)uVar1) {
      iVar4 = *(int *)((int)this + 0x10);
      if (iVar4 == 0) {
        iVar4 = (int)(*(int *)((int)this + 8) + (*(int *)((int)this + 8) >> 0x1f & 7U)) >> 3;
        if (iVar4 < 4) {
          iVar4 = 4;
        }
        else if (0x3ff < iVar4) {
          iVar4 = 0x400;
        }
      }
      uVar5 = iVar4 + *(int *)((int)this + 0xc);
      if ((int)uVar5 <= (int)uVar1) {
        uVar5 = uVar1;
      }
      puVar3 = (undefined4 *)Ordinal_729(uVar5 << 2);
      puVar2 = *(undefined4 **)((int)this + 4);
      puVar8 = puVar3;
      for (uVar7 = *(uint *)((int)this + 8) & 0x3fffffff; uVar7 != 0; uVar7 = uVar7 - 1) {
        *puVar8 = *puVar2;
        puVar2 = puVar2 + 1;
        puVar8 = puVar8 + 1;
      }
      uVar7 = uVar1 - *(int *)((int)this + 8);
      puVar2 = puVar3 + *(int *)((int)this + 8);
      for (uVar6 = uVar7 & 0x3fffffff; uVar6 != 0; uVar6 = uVar6 - 1) {
        *puVar2 = 0;
        puVar2 = puVar2 + 1;
      }
      for (; uVar7 != 0; uVar7 = uVar7 - 1) {
      }
      Ordinal_731(*(undefined4 *)((int)this + 4));
      *(undefined4 **)((int)this + 4) = puVar3;
      *(uint *)((int)this + 8) = uVar1;
      *(uint *)((int)this + 0xc) = uVar5;
    }
    else {
      iVar4 = *(int *)((int)this + 8);
      if (iVar4 < (int)uVar1) {
        uVar7 = uVar1 - iVar4;
        puVar2 = (undefined4 *)(*(int *)((int)this + 4) + iVar4 * 4);
        for (uVar5 = uVar7 & 0x3fffffff; uVar5 != 0; uVar5 = uVar5 - 1) {
          *puVar2 = 0;
          puVar2 = puVar2 + 1;
        }
        if (uVar7 != 0) {
          do {
            uVar7 = uVar7 - 1;
          } while (uVar7 != 0);
          *(uint *)((int)this + 8) = uVar1;
          goto LAB_10003f8d;
        }
      }
      else if ((int)uVar1 < iVar4) {
        for (iVar4 = iVar4 - uVar1; iVar4 != 0; iVar4 = iVar4 + -1) {
        }
      }
      *(uint *)((int)this + 8) = uVar1;
    }
  }
LAB_10003f8d:
  if ((*(byte *)(unaff_retaddr + 0x14) & 1) == 0) {
    Ordinal_5656(*(undefined4 *)((int)this + 4),*(int *)((int)this + 8) << 2);
    return;
  }
  Ordinal_4817(*(undefined4 *)((int)this + 4),*(int *)((int)this + 8) << 2);
  return;
}

/* 10003fd0  FUN_10003fd0  (analyzer) */
void __fastcall FUN_10003fd0(undefined4 *param_1)

{
  int iVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10004035;
  *param_1 = &PTR_Ordinal_3185_10006938;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0;
  if (param_1[1] != 0) {
    for (iVar1 = param_1[2]; iVar1 != 0; iVar1 = iVar1 + -1) {
    }
    Ordinal_731(param_1[1],param_1);
  }
  local_8 = 0xffffffff;
  FUN_1000403f();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 1000403f  FUN_1000403f  (analyzer) */
void FUN_1000403f(void)

{
  int unaff_EBP;
  
  FUN_100037c0(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10004050  FUN_10004050  (function table) */
void __thiscall FUN_10004050(void *this,int param_1)

{
  uint uVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  undefined4 *puVar8;
  int unaff_retaddr;
  
  if ((*(byte *)(param_1 + 0x14) & 1) == 0) {
    Ordinal_5665(*(undefined4 *)((int)this + 8));
  }
  else {
    uVar1 = Ordinal_4826();
    if (uVar1 == 0) {
      if (*(int *)((int)this + 4) != 0) {
        for (iVar6 = *(int *)((int)this + 8); iVar6 != 0; iVar6 = iVar6 + -1) {
        }
        Ordinal_731(*(int *)((int)this + 4));
        *(undefined4 *)((int)this + 4) = 0;
      }
      *(undefined4 *)((int)this + 0xc) = 0;
      *(undefined4 *)((int)this + 8) = 0;
    }
    else if (*(int *)((int)this + 4) == 0) {
      puVar2 = (undefined4 *)Ordinal_729(uVar1 * 4);
      *(undefined4 **)((int)this + 4) = puVar2;
      for (uVar4 = uVar1 & 0x3fffffff; uVar7 = uVar1, uVar4 != 0; uVar4 = uVar4 - 1) {
        *puVar2 = 0;
        puVar2 = puVar2 + 1;
      }
      for (; uVar7 != 0; uVar7 = uVar7 - 1) {
      }
      *(uint *)((int)this + 0xc) = uVar1;
      *(uint *)((int)this + 8) = uVar1;
    }
    else if (*(int *)((int)this + 0xc) < (int)uVar1) {
      iVar6 = *(int *)((int)this + 0x10);
      if (iVar6 == 0) {
        iVar6 = (int)(*(int *)((int)this + 8) + (*(int *)((int)this + 8) >> 0x1f & 7U)) >> 3;
        if (iVar6 < 4) {
          iVar6 = 4;
        }
        else if (0x3ff < iVar6) {
          iVar6 = 0x400;
        }
      }
      uVar4 = iVar6 + *(int *)((int)this + 0xc);
      if ((int)uVar4 <= (int)uVar1) {
        uVar4 = uVar1;
      }
      puVar3 = (undefined4 *)Ordinal_729(uVar4 << 2);
      puVar2 = *(undefined4 **)((int)this + 4);
      puVar8 = puVar3;
      for (uVar7 = *(uint *)((int)this + 8) & 0x3fffffff; uVar7 != 0; uVar7 = uVar7 - 1) {
        *puVar8 = *puVar2;
        puVar2 = puVar2 + 1;
        puVar8 = puVar8 + 1;
      }
      uVar7 = uVar1 - *(int *)((int)this + 8);
      puVar2 = puVar3 + *(int *)((int)this + 8);
      for (uVar5 = uVar7 & 0x3fffffff; uVar5 != 0; uVar5 = uVar5 - 1) {
        *puVar2 = 0;
        puVar2 = puVar2 + 1;
      }
      for (; uVar7 != 0; uVar7 = uVar7 - 1) {
      }
      Ordinal_731(*(undefined4 *)((int)this + 4));
      *(undefined4 **)((int)this + 4) = puVar3;
      *(uint *)((int)this + 8) = uVar1;
      *(uint *)((int)this + 0xc) = uVar4;
    }
    else {
      iVar6 = *(int *)((int)this + 8);
      if (iVar6 < (int)uVar1) {
        uVar7 = uVar1 - iVar6;
        puVar2 = (undefined4 *)(*(int *)((int)this + 4) + iVar6 * 4);
        for (uVar4 = uVar7 & 0x3fffffff; uVar4 != 0; uVar4 = uVar4 - 1) {
          *puVar2 = 0;
          puVar2 = puVar2 + 1;
        }
        if (uVar7 != 0) {
          do {
            uVar7 = uVar7 - 1;
          } while (uVar7 != 0);
          *(uint *)((int)this + 8) = uVar1;
          goto LAB_100041ed;
        }
      }
      else if ((int)uVar1 < iVar6) {
        for (iVar6 = iVar6 - uVar1; iVar6 != 0; iVar6 = iVar6 + -1) {
        }
      }
      *(uint *)((int)this + 8) = uVar1;
    }
  }
LAB_100041ed:
  if ((*(byte *)(unaff_retaddr + 0x14) & 1) == 0) {
    Ordinal_5656(*(undefined4 *)((int)this + 4),*(int *)((int)this + 8) << 2);
    return;
  }
  Ordinal_4817(*(undefined4 *)((int)this + 4),*(int *)((int)this + 8) << 2);
  return;
}

/* 10004230  FUN_10004230  (function table) */
undefined4 * __thiscall FUN_10004230(void *this,byte param_1)

{
  int iVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_100042ad;
  *(undefined ***)this = &PTR_Ordinal_3185_10006950;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0;
  if (*(int *)((int)this + 4) != 0) {
    for (iVar1 = *(int *)((int)this + 8); iVar1 != 0; iVar1 = iVar1 + -1) {
    }
    Ordinal_731(*(int *)((int)this + 4));
  }
  local_8 = 0xffffffff;
  FUN_100042b7();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 100042b7  FUN_100042b7  (analyzer) */
void FUN_100042b7(void)

{
  int unaff_EBP;
  
  FUN_100037c0(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 100042c0  FUN_100042c0  (function table) */
undefined4 * __thiscall FUN_100042c0(void *this,byte param_1)

{
  int iVar1;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_1000433d;
  *(undefined ***)this = &PTR_Ordinal_3185_10006938;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0;
  if (*(int *)((int)this + 4) != 0) {
    for (iVar1 = *(int *)((int)this + 8); iVar1 != 0; iVar1 = iVar1 + -1) {
    }
    Ordinal_731(*(int *)((int)this + 4));
  }
  local_8 = 0xffffffff;
  FUN_10004347();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10004347  FUN_10004347  (analyzer) */
void FUN_10004347(void)

{
  int unaff_EBP;
  
  FUN_100037c0(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10004350  FUN_10004350  (analyzer) */
void __thiscall FUN_10004350(void *this,uint param_1,int param_2)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  undefined4 *puVar7;
  
  if (param_2 != -1) {
    *(int *)((int)this + 0x10) = param_2;
  }
  if (param_1 == 0) {
    if (*(int *)((int)this + 4) != 0) {
      for (iVar5 = *(int *)((int)this + 8); iVar5 != 0; iVar5 = iVar5 + -1) {
      }
      Ordinal_731(*(int *)((int)this + 4));
      *(undefined4 *)((int)this + 4) = 0;
    }
    *(undefined4 *)((int)this + 0xc) = 0;
    *(undefined4 *)((int)this + 8) = 0;
    return;
  }
  if (*(int *)((int)this + 4) == 0) {
    puVar1 = (undefined4 *)Ordinal_729(param_1 * 4);
    uVar3 = param_1 & 0x3fffffff;
    *(undefined4 **)((int)this + 4) = puVar1;
    for (; uVar6 = param_1, uVar3 != 0; uVar3 = uVar3 - 1) {
      *puVar1 = 0;
      puVar1 = puVar1 + 1;
    }
    for (; uVar6 != 0; uVar6 = uVar6 - 1) {
    }
    *(uint *)((int)this + 0xc) = param_1;
    *(uint *)((int)this + 8) = param_1;
    return;
  }
  if ((int)param_1 <= *(int *)((int)this + 0xc)) {
    iVar5 = *(int *)((int)this + 8);
    if (iVar5 < (int)param_1) {
      uVar6 = param_1 - iVar5;
      puVar1 = (undefined4 *)(*(int *)((int)this + 4) + iVar5 * 4);
      for (uVar3 = uVar6 & 0x3fffffff; uVar3 != 0; uVar3 = uVar3 - 1) {
        *puVar1 = 0;
        puVar1 = puVar1 + 1;
      }
      if (uVar6 != 0) {
        do {
          uVar6 = uVar6 - 1;
        } while (uVar6 != 0);
        *(uint *)((int)this + 8) = param_1;
        return;
      }
    }
    else if ((int)param_1 < iVar5) {
      for (iVar5 = iVar5 - param_1; iVar5 != 0; iVar5 = iVar5 + -1) {
      }
    }
    *(uint *)((int)this + 8) = param_1;
    return;
  }
  iVar5 = *(int *)((int)this + 0x10);
  if (iVar5 == 0) {
    iVar5 = (int)(*(int *)((int)this + 8) + (*(int *)((int)this + 8) >> 0x1f & 7U)) >> 3;
    if (iVar5 < 4) {
      iVar5 = 4;
    }
    else if (0x3ff < iVar5) {
      iVar5 = 0x400;
    }
  }
  uVar3 = iVar5 + *(int *)((int)this + 0xc);
  if ((int)uVar3 <= (int)param_1) {
    uVar3 = param_1;
  }
  puVar2 = (undefined4 *)Ordinal_729(uVar3 << 2);
  puVar1 = *(undefined4 **)((int)this + 4);
  puVar7 = puVar2;
  for (uVar6 = *(uint *)((int)this + 8) & 0x3fffffff; uVar6 != 0; uVar6 = uVar6 - 1) {
    *puVar7 = *puVar1;
    puVar1 = puVar1 + 1;
    puVar7 = puVar7 + 1;
  }
  uVar6 = param_1 - *(int *)((int)this + 8);
  puVar1 = puVar2 + *(int *)((int)this + 8);
  for (uVar4 = uVar6 & 0x3fffffff; uVar4 != 0; uVar4 = uVar4 - 1) {
    *puVar1 = 0;
    puVar1 = puVar1 + 1;
  }
  for (; uVar6 != 0; uVar6 = uVar6 - 1) {
  }
  Ordinal_731(*(undefined4 *)((int)this + 4));
  *(undefined4 **)((int)this + 4) = puVar2;
  *(uint *)((int)this + 8) = param_1;
  *(uint *)((int)this + 0xc) = uVar3;
  return;
}

/* 10004500  FUN_10004500  (analyzer) */
void __thiscall FUN_10004500(void *this,uint param_1,int param_2)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  undefined4 *puVar7;
  
  if (param_2 != -1) {
    *(int *)((int)this + 0x10) = param_2;
  }
  if (param_1 == 0) {
    if (*(int *)((int)this + 4) != 0) {
      for (iVar3 = *(int *)((int)this + 8); iVar3 != 0; iVar3 = iVar3 + -1) {
      }
      Ordinal_731(*(int *)((int)this + 4));
      *(undefined4 *)((int)this + 4) = 0;
    }
    *(undefined4 *)((int)this + 0xc) = 0;
    *(undefined4 *)((int)this + 8) = 0;
    return;
  }
  if (*(int *)((int)this + 4) == 0) {
    puVar1 = (undefined4 *)Ordinal_729(param_1 * 4);
    uVar4 = param_1 & 0x3fffffff;
    *(undefined4 **)((int)this + 4) = puVar1;
    for (; uVar6 = param_1, uVar4 != 0; uVar4 = uVar4 - 1) {
      *puVar1 = 0;
      puVar1 = puVar1 + 1;
    }
    for (; uVar6 != 0; uVar6 = uVar6 - 1) {
    }
    *(uint *)((int)this + 0xc) = param_1;
    *(uint *)((int)this + 8) = param_1;
    return;
  }
  if ((int)param_1 <= *(int *)((int)this + 0xc)) {
    iVar3 = *(int *)((int)this + 8);
    if (iVar3 < (int)param_1) {
      uVar6 = param_1 - iVar3;
      puVar1 = (undefined4 *)(*(int *)((int)this + 4) + iVar3 * 4);
      for (uVar4 = uVar6 & 0x3fffffff; uVar4 != 0; uVar4 = uVar4 - 1) {
        *puVar1 = 0;
        puVar1 = puVar1 + 1;
      }
      if (uVar6 != 0) {
        do {
          uVar6 = uVar6 - 1;
        } while (uVar6 != 0);
        *(uint *)((int)this + 8) = param_1;
        return;
      }
    }
    else if ((int)param_1 < iVar3) {
      for (iVar3 = iVar3 - param_1; iVar3 != 0; iVar3 = iVar3 + -1) {
      }
    }
    *(uint *)((int)this + 8) = param_1;
    return;
  }
  iVar3 = *(int *)((int)this + 0x10);
  if (iVar3 == 0) {
    iVar3 = (int)(*(int *)((int)this + 8) + (*(int *)((int)this + 8) >> 0x1f & 7U)) >> 3;
    if (iVar3 < 4) {
      iVar3 = 4;
    }
    else if (0x3ff < iVar3) {
      iVar3 = 0x400;
    }
  }
  uVar4 = iVar3 + *(int *)((int)this + 0xc);
  if ((int)uVar4 <= (int)param_1) {
    uVar4 = param_1;
  }
  puVar2 = (undefined4 *)Ordinal_729(uVar4 << 2);
  puVar1 = *(undefined4 **)((int)this + 4);
  puVar7 = puVar2;
  for (uVar6 = *(uint *)((int)this + 8) & 0x3fffffff; uVar6 != 0; uVar6 = uVar6 - 1) {
    *puVar7 = *puVar1;
    puVar1 = puVar1 + 1;
    puVar7 = puVar7 + 1;
  }
  uVar6 = param_1 - *(int *)((int)this + 8);
  puVar1 = puVar2 + *(int *)((int)this + 8);
  for (uVar5 = uVar6 & 0x3fffffff; uVar5 != 0; uVar5 = uVar5 - 1) {
    *puVar1 = 0;
    puVar1 = puVar1 + 1;
  }
  for (; uVar6 != 0; uVar6 = uVar6 - 1) {
  }
  Ordinal_731(*(undefined4 *)((int)this + 4));
  *(undefined4 **)((int)this + 4) = puVar2;
  *(uint *)((int)this + 8) = param_1;
  *(uint *)((int)this + 0xc) = uVar4;
  return;
}

/* 100046b0  FUN_100046b0  (function table) */
void __fastcall FUN_100046b0(int *param_1)

{
                    /* WARNING: Could not recover jumptable at 0x100046b2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(*param_1 + 0x154))();
  return;
}

/* 100046c0  FUN_100046c0  (function table) */
void FUN_100046c0(void)

{
  return;
}

/* 100046d0  FUN_100046d0  (analyzer) */
void FUN_100046d0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10004707;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10004711();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10004711  FUN_10004711  (analyzer) */
void FUN_10004711(void)

{
  Ordinal_570();
  return;
}

/* 10004720  FUN_10004720  (function table) */
void FUN_10004720(void)

{
  FUN_10004730();
  FUN_100047b0();
  return;
}

/* 10004730  FUN_10004730  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10004730(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10004795;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_504(0);
  _DAT_100087a0 = &PTR_Ordinal_3192_10006b48;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100047b0  FUN_100047b0  (analyzer) */
void FUN_100047b0(void)

{
  _atexit(FUN_100047c0);
  return;
}

/* 100047c0  FUN_100047c0  (code operand) */
void FUN_100047c0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_100047f1;
  local_8 = 0xffffffff;
  *unaff_FS_OFFSET = &local_10;
  FUN_100047fb();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100047fb  FUN_100047fb  (analyzer) */
void FUN_100047fb(void)

{
  FUN_10004810();
  return;
}

/* 10004810  FUN_10004810  (analyzer) */
void FUN_10004810(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_10004847;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10004851();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10004851  FUN_10004851  (analyzer) */
void FUN_10004851(void)

{
  Ordinal_721();
  return;
}

/* 10004860  FUN_10004860  (function table) */
void * __thiscall FUN_10004860(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_100048af;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_100048b9();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 100048b9  FUN_100048b9  (analyzer) */
void FUN_100048b9(void)

{
  FUN_10004810();
  return;
}

/* 100048d0  FUN_100048d0  (function table) */
void * __thiscall FUN_100048d0(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_10 = *unaff_FS_OFFSET;
  puStack_c = &LAB_1000491f;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10004929();
  if ((param_1 & 1) != 0) {
    Ordinal_731(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10004929  FUN_10004929  (analyzer) */
void FUN_10004929(void)

{
  Ordinal_721();
  return;
}

/* 10004940  FUN_10004940  (function table) */
void FUN_10004940(void)

{
  int iVar1;
  
  iVar1 = Ordinal_3458();
  if (iVar1 != 0) {
    DAT_10008864 = 1;
  }
  return;
}

/* 10004960  Ordinal_2389  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004970  DllRegisterServer  (analyzer) */
undefined4 DllRegisterServer(void)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
                    /* 0x4970  3  DllRegisterServer */
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10004aaa;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100055c7();
  uVar2 = Ordinal_1097(puVar1);
  local_8 = 0;
  iVar3 = Ordinal_1035(&DAT_10006b30,0,0,puVar1,uVar2);
  iVar3 = Ordinal_1075(*(undefined4 *)(iVar3 + 8));
  if (iVar3 == 0) {
    local_8 = 0xffffffff;
    FUN_10004ab4();
    uVar2 = 0x80040200;
  }
  else {
    iVar3 = Ordinal_5630(1);
    if (iVar3 == 0) {
      local_8 = 0xffffffff;
      FUN_10004ab4();
      uVar2 = 0x80040201;
    }
    else {
      FUN_10004bb0(0x7dd95801,0x11cf9882,0xaa00a99f,0xc4426c00,
                   u_Controls_that_are_safely_scripta_10008598);
      FUN_10004c70(&DAT_10008520,0x7dd95801,0x11cf9882,0xaa00a99f,0xc4426c00);
      FUN_10004bb0(0x7dd95802,0x11cf9882,0xaa00a99f,0xc4426c00,
                   u_Controls_safely_initializable_fr_10008530);
      FUN_10004c70(&DAT_10008520,0x7dd95802,0x11cf9882,0xaa00a99f,0xc4426c00);
      local_8 = 0xffffffff;
      FUN_10004ab4();
      uVar2 = 0;
    }
  }
  *unaff_FS_OFFSET = local_10;
  return uVar2;
}

/* 10004ab4  FUN_10004ab4  (analyzer) */
void FUN_10004ab4(void)

{
  Ordinal_532();
  return;
}

/* 10004ac0  DllUnregisterServer  (analyzer) */
undefined4 DllUnregisterServer(void)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
                    /* 0x4ac0  4  DllUnregisterServer */
  local_10 = *unaff_FS_OFFSET;
  local_8 = 0xffffffff;
  puStack_c = &LAB_10004b9d;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100055c7();
  uVar2 = Ordinal_1097(puVar1);
  local_8 = 0;
  iVar3 = Ordinal_1085(&DAT_10006b30,puVar1,uVar2);
  if (iVar3 == 0) {
    local_8 = 0xffffffff;
    FUN_10004ba7();
    uVar2 = 0x80040200;
  }
  else {
    iVar3 = Ordinal_5630(0);
    if (iVar3 == 0) {
      local_8 = 0xffffffff;
      FUN_10004ba7();
      uVar2 = 0x80040201;
    }
    else {
      FUN_10004cf0(&DAT_10008520,0x7dd95801,0x11cf9882,0xaa00a99f,0xc4426c00);
      FUN_10004cf0(&DAT_10008520,0x7dd95802,0x11cf9882,0xaa00a99f,0xc4426c00);
      local_8 = 0xffffffff;
      FUN_10004ba7();
      uVar2 = 0;
    }
  }
  *unaff_FS_OFFSET = local_10;
  return uVar2;
}

/* 10004ba7  FUN_10004ba7  (analyzer) */
void FUN_10004ba7(void)

{
  Ordinal_532();
  return;
}

/* 10004bb0  FUN_10004bb0  (analyzer) */
HRESULT __cdecl
FUN_10004bb0(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,wchar_t *param_5)

{
  HRESULT HVar1;
  size_t _Count;
  int *piVar2;
  int *local_118;
  int local_114;
  undefined4 local_110;
  undefined4 local_10c;
  undefined4 local_108;
  undefined4 local_104;
  wchar_t local_100 [128];
  
  local_118 = (int *)0x0;
  HVar1 = CoCreateInstance((IID *)&DAT_10006ca8,(LPUNKNOWN)0x0,1,(IID *)&DAT_10006cb8,&local_118);
  if (-1 < HVar1) {
    local_104 = 0x409;
    local_114 = param_1;
    local_110 = param_2;
    local_10c = param_3;
    local_108 = param_4;
    _Count = wcslen(param_5);
    if (0x7f < (int)_Count) {
      _Count = 0x7f;
    }
    wcsncpy(local_100,param_5,_Count);
    local_100[_Count] = L'\0';
    piVar2 = &local_114;
    HVar1 = (**(code **)(*local_118 + 0xc))(local_118,1);
    (**(code **)(*piVar2 + 8))(piVar2);
  }
  return HVar1;
}

/* 10004c70  FUN_10004c70  (analyzer) */
HRESULT __cdecl
FUN_10004c70(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  HRESULT HVar1;
  int *local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  local_14 = (int *)0x0;
  HVar1 = CoCreateInstance((IID *)&DAT_10006ca8,(LPUNKNOWN)0x0,1,(IID *)&DAT_10006cb8,&local_14);
  if (-1 < HVar1) {
    local_10 = param_2;
    local_c = param_3;
    local_8 = param_4;
    local_4 = param_5;
    HVar1 = (**(code **)(*local_14 + 0x14))(local_14,param_1,1,&local_10);
  }
  if (local_14 != (int *)0x0) {
    (**(code **)(*local_14 + 8))(local_14);
  }
  return HVar1;
}

/* 10004cf0  FUN_10004cf0  (analyzer) */
HRESULT __cdecl
FUN_10004cf0(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  HRESULT HVar1;
  int *local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  local_14 = (int *)0x0;
  HVar1 = CoCreateInstance((IID *)&DAT_10006ca8,(LPUNKNOWN)0x0,1,(IID *)&DAT_10006cb8,&local_14);
  if (-1 < HVar1) {
    local_10 = param_2;
    local_c = param_3;
    local_8 = param_4;
    local_4 = param_5;
    HVar1 = (**(code **)(*local_14 + 0x18))(local_14,param_1,1,&local_10);
  }
  if (local_14 != (int *)0x0) {
    (**(code **)(*local_14 + 8))(local_14);
  }
  return HVar1;
}

/* 10004d66  DirectSoundCreate  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d6c  Ordinal_729  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d72  Ordinal_265  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004d78  Ordinal_5637  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004d7e  Ordinal_2894  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004d84  Ordinal_5638  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004d8a  Ordinal_3952  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004d90  Ordinal_2617  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004d96  Ordinal_2754  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004d9c  Ordinal_2843  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004da2  Ordinal_3945  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004da8  Ordinal_2744  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004dae  Ordinal_2860  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004db4  Ordinal_2620  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004dba  Ordinal_2696  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004dc0  Ordinal_2916  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004dc6  Ordinal_3345  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004dcc  Ordinal_3346  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004dd2  Ordinal_3340  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004dd8  Ordinal_2694  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004dde  Ordinal_3580  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004de4  Ordinal_4096  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004dea  Ordinal_3906  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004df0  Ordinal_3202  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004df6  Ordinal_651  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004dfc  Ordinal_403  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004e02  Ordinal_731  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004e08  Ordinal_1073  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004e0e  Ordinal_1035  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004e14  Ordinal_1084  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004e1a  Ordinal_4046  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e20  Ordinal_4141  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e26  Ordinal_4302  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e2c  Ordinal_4462  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e32  Ordinal_4681  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e38  Ordinal_3859  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e3e  Ordinal_4312  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e44  Ordinal_4450  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e4a  Ordinal_4176  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e50  Ordinal_2199  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e56  Ordinal_5360  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e5c  Ordinal_3578  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e62  Ordinal_1539  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e68  Ordinal_3890  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e6e  Ordinal_4657  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e74  Ordinal_2086  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e7a  Ordinal_4608  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e80  Ordinal_5644  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e86  Ordinal_3837  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e8c  Ordinal_4700  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e92  Ordinal_3314  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e98  Ordinal_4296  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004e9e  Ordinal_3919  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ea4  Ordinal_2323  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004eaa  Ordinal_1785  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004eb0  Ordinal_5649  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004eb6  Ordinal_3268  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ebc  Ordinal_4510  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ec2  Ordinal_1494  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ec8  Ordinal_4677  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ece  Ordinal_2140  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ed4  Ordinal_1850  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004eda  Ordinal_4691  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ee0  Ordinal_2861  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ee6  Ordinal_4099  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004eec  Ordinal_3907  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ef2  Ordinal_654  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004ef8  Ordinal_406  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004efe  Ordinal_1986  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004f04  Ordinal_1043  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004f0a  Ordinal_1071  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004f10  Ordinal_2135  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f16  Ordinal_1464  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f1c  Ordinal_4973  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f22  Ordinal_881  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f28  Ordinal_3827  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f2e  Ordinal_4154  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f34  Ordinal_4113  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f3a  Ordinal_5023  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f40  Ordinal_1873  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f46  Ordinal_4314  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f4c  Ordinal_4375  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f52  Ordinal_5001  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f58  Ordinal_3611  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f5e  Ordinal_4133  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f64  Ordinal_4132  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f6a  Ordinal_4230  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f70  Ordinal_4124  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f76  Ordinal_4360  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f7c  Ordinal_4024  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f82  Ordinal_3997  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f88  Ordinal_4070  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f8e  Ordinal_4441  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f94  Ordinal_4380  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004f9a  Ordinal_4385  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fa0  Ordinal_4390  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fa6  Ordinal_4122  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fac  Ordinal_4156  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fb2  Ordinal_4473  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fb8  Ordinal_4127  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fbe  Ordinal_4117  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fc4  Ordinal_3838  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fca  Ordinal_4241  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fd0  Ordinal_4123  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fd6  Ordinal_4111  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fdc  Ordinal_4110  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fe2  Ordinal_4505  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fe8  Ordinal_4060  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004fee  Ordinal_3854  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ff4  Ordinal_3844  (function table) */
/* Forwarding thunk. See assembly. */

/* 10004ffa  Ordinal_3840  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005000  Ordinal_4202  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005006  Ordinal_4204  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000500c  Ordinal_4201  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005012  Ordinal_3892  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005018  Ordinal_4079  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000501e  Ordinal_4459  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005024  Ordinal_3898  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000502a  Ordinal_4444  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005030  Ordinal_2177  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005036  Ordinal_2963  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000503c  Ordinal_4015  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005042  Ordinal_5363  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005048  Ordinal_1540  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000504e  Ordinal_5643  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005054  Ordinal_4704  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000505a  Ordinal_3922  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005060  Ordinal_2618  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005066  Ordinal_2755  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000506c  Ordinal_2844  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005072  Ordinal_3946  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005078  Ordinal_2851  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000507e  Ordinal_2621  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005084  Ordinal_2695  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000508a  Ordinal_3581  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005090  Ordinal_4098  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005096  Ordinal_5160  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000509c  Ordinal_3185  (function table) */
/* Forwarding thunk. See assembly. */

/* 100050a2  Ordinal_632  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050a8  Ordinal_5317  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050ae  Ordinal_3452  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050b4  Ordinal_381  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050ba  Ordinal_665  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050c0  Ordinal_4999  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050c6  Ordinal_1874  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050cc  Ordinal_426  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050d2  Ordinal_5241  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050d8  Ordinal_2223  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050de  Ordinal_2378  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050e4  Ordinal_4403  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050ea  Ordinal_570  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050f0  Ordinal_315  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050f6  Ordinal_706  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050fc  Ordinal_760  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005102  Ordinal_819  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005108  Ordinal_762  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000510e  Ordinal_486  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005114  Ordinal_483  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000511a  Ordinal_1400  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005120  Ordinal_481  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005126  Ordinal_1387  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000512c  Ordinal_3046  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005132  Ordinal_2200  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005138  Ordinal_341  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000513e  Ordinal_5049  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005144  Ordinal_5031  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000514a  Ordinal_4817  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005150  Ordinal_5656  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005156  Ordinal_4826  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000515c  Ordinal_5665  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005162  Ordinal_5648  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005168  Ordinal_3963  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000516e  Ordinal_2234  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005174  Ordinal_2197  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000517a  Ordinal_5070  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005180  Ordinal_3431  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005186  Ordinal_965  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000518c  Ordinal_4627  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005192  Ordinal_2097  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005198  Ordinal_2909  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000519e  Ordinal_4713  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051a4  Ordinal_4715  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051aa  Ordinal_2389  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051b0  Ordinal_3579  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051b6  Ordinal_4165  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051bc  Ordinal_4719  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051c2  Ordinal_4703  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051c8  Ordinal_5053  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051ce  Ordinal_3458  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051d4  Ordinal_2845  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051da  Ordinal_2960  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051e0  Ordinal_3192  (function table) */
/* Forwarding thunk. See assembly. */

/* 100051e6  Ordinal_721  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100051ec  Ordinal_504  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100051f2  Ordinal_532  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100051f8  Ordinal_5630  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100051fe  Ordinal_1075  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005204  Ordinal_1097  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000520a  Ordinal_1085  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005210  FUN_10005210  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

undefined4 FUN_10005210(undefined4 param_1,int param_2)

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
  puStack_c = &LAB_100052c1;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  if (param_2 != 1) {
    if (param_2 == 0) {
      iVar1 = Ordinal_1042();
      puVar3 = FUN_100055c7();
      uVar4 = Ordinal_1097(puVar3);
      *(undefined4 *)(iVar1 + 8) = uVar4;
      iVar1 = Ordinal_1035();
      if (*(int **)(iVar1 + 4) != (int *)0x0) {
        (**(code **)(**(int **)(iVar1 + 4) + 0x6c))();
      }
      Ordinal_1369();
      Ordinal_1105(&DAT_10008870,1);
    }
    uVar4 = 1;
    goto LAB_10005314;
  }
  uVar4 = 0;
  Ordinal_988();
  iVar1 = Ordinal_1367(param_1,0,&DAT_10005944,0);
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
        goto LAB_100052ab;
      }
    }
    Ordinal_1046(&DAT_10008870,param_1);
    iVar1 = Ordinal_729(0x40);
    local_8 = 0;
    if (iVar1 != 0) {
      Ordinal_328(&DAT_10008870,0);
    }
    local_8 = 0xffffffff;
    uVar4 = 1;
  }
LAB_100052ab:
  iVar1 = Ordinal_1042();
  Ordinal_1097(*(undefined4 *)(iVar1 + 8));
  FUN_100055c7();
LAB_10005314:
  *unaff_FS_OFFSET = local_10;
  return uVar4;
}

/* 10005327  FUN_10005327  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

undefined4 FUN_10005327(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined *puVar1;
  undefined4 uVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000537c;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100055c7();
  Ordinal_1097(puVar1);
  local_8 = 0;
  uVar2 = Ordinal_1370(param_1,param_2,param_3,param_4);
  local_8 = 0xffffffff;
  FUN_10005386();
  *unaff_FS_OFFSET = local_10;
  return uVar2;
}

/* 10005386  FUN_10005386  (analyzer) */
void FUN_10005386(void)

{
  Ordinal_532();
  return;
}

/* 1000538e  FUN_1000538e  (analyzer) */
undefined4 FUN_1000538e(undefined4 param_1,int param_2)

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
    puVar1 = FUN_100055c7();
    iVar2 = Ordinal_1042();
    uVar3 = Ordinal_1097(puVar1);
    *(undefined4 *)(iVar2 + 8) = uVar3;
  }
  else if (param_2 == 0) {
    FUN_100055c7();
    iVar2 = Ordinal_1042();
    Ordinal_1097(*(undefined4 *)(iVar2 + 8));
  }
  return 1;
}

/* 100053ee  FUN_100053ee  (function table) */
void FUN_100053ee(void)

{
  FUN_100053f8();
  FUN_10005582();
  return;
}

/* 100053f8  FUN_100053f8  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100053f8(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000543d;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  Ordinal_269(1,FUN_10005327,0x410);
  _DAT_10008888 = &PTR_FUN_10006ccc;
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10005451  FUN_10005451  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

void * __thiscall FUN_10005451(void *this,byte param_1)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &LAB_1000548e;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_10005498();
  if ((param_1 & 1) != 0) {
    Ordinal_733(this);
  }
  *unaff_FS_OFFSET = local_10;
  return this;
}

/* 10005498  FUN_10005498  (analyzer) */
void FUN_10005498(void)

{
  FUN_100054a0();
  return;
}

/* 100054a0  FUN_100054a0  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

void FUN_100054a0(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  uint local_8;
  
  puStack_c = &LAB_100054fa;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 1;
  FUN_100054de();
  local_8 = local_8 & 0xffffff00;
  FUN_100054ec();
  local_8 = 0xffffffff;
  FUN_10005504();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100054de  FUN_100054de  (analyzer) */
void FUN_100054de(void)

{
  FUN_10005547();
  return;
}

/* 100054ec  FUN_100054ec  (analyzer) */
void FUN_100054ec(void)

{
  FUN_1000550c();
  return;
}

/* 10005504  FUN_10005504  (analyzer) */
void FUN_10005504(void)

{
  int unaff_EBP;
  
  FUN_100055cd(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 1000550c  FUN_1000550c  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

void FUN_1000550c(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &LAB_10005535;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_1000553f();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 1000553f  FUN_1000553f  (analyzer) */
void FUN_1000553f(void)

{
  Ordinal_671();
  return;
}

/* 10005547  FUN_10005547  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

void FUN_10005547(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  code *pcStack_c;
  undefined4 local_8;
  
  pcStack_c = FUN_10005570;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_1000557a();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 10005570  FUN_10005570  (code operand) */
void FUN_10005570(void)

{
  __CxxFrameHandler();
  return;
}

/* 1000557a  FUN_1000557a  (analyzer) */
void FUN_1000557a(void)

{
  Ordinal_711();
  return;
}

/* 10005582  FUN_10005582  (analyzer) */
void FUN_10005582(void)

{
  _atexit(FUN_10005590);
  return;
}

/* 10005590  FUN_10005590  (code operand) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

void FUN_10005590(void)

{
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &LAB_100055b3;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  local_8 = 0xffffffff;
  FUN_100055bd();
  *unaff_FS_OFFSET = local_10;
  return;
}

/* 100055bd  FUN_100055bd  (analyzer) */
void FUN_100055bd(void)

{
  FUN_100054a0();
  return;
}

/* 100055c7  FUN_100055c7  (analyzer) */
undefined * FUN_100055c7(void)

{
  return &DAT_10008888;
}

/* 100055cd  FUN_100055cd  (analyzer) */
void __fastcall FUN_100055cd(undefined4 *param_1)

{
  *param_1 = &PTR_LAB_10006cd4;
  return;
}

/* 100055f0  __CxxFrameHandler  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005600  __onexit  (analyzer) */
/* Library Function - Single Match
    __onexit
   
   Library: Visual Studio 1998 Release */

void __cdecl __onexit(_onexit_t param_1)

{
  DWORD DVar1;
  
  if (DAT_10008650 == 0) {
    DVar1 = GetVersion();
    if (((DVar1 & 0xff) == 3) && ((DVar1 & 0x80000000) != 0)) {
      DAT_10008650 = DAT_10008650 + 1;
    }
    else {
      DAT_10008650 = DAT_10008650 + -1;
    }
  }
  if (0 < DAT_10008650) {
    while (0 < DAT_10008654) {
      Sleep(0);
    }
    DAT_10008654 = DAT_10008654 + 1;
  }
  if (DAT_100098e0 == -1) {
    _onexit(param_1);
  }
  else {
    __dllonexit(param_1,&DAT_100098e0,&DAT_100098dc);
  }
  if (0 < DAT_10008650) {
    DAT_10008654 = DAT_10008654 + -1;
  }
  return;
}

/* 100056a0  _atexit  (analyzer) */
/* Library Function - Single Match
    _atexit
   
   Library: Visual Studio 1998 Release */

int __cdecl _atexit(_func_4879 *param_1)

{
  int iVar1;
  
  iVar1 = __onexit((_onexit_t)param_1);
  return -(uint)(iVar1 == 0);
}

/* 100056b4  ftol  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100056c0  FUN_100056c0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_100056c0(undefined4 param_1,int param_2)

{
  DWORD DVar1;
  undefined4 *puVar2;
  
  if (param_2 == 1) {
    DAT_10008658 = DAT_10008658 + 1;
  }
  else if (param_2 == 0) {
    if (DAT_10008658 < 1) {
      return 0;
    }
    DAT_10008658 = DAT_10008658 + -1;
  }
  if (DAT_10008650 == 0) {
    DVar1 = GetVersion();
    if (((char)DVar1 == '\x03') && ((DVar1 & 0x80000000) != 0)) {
      DAT_10008650 = DAT_10008650 + 1;
    }
    else {
      DAT_10008650 = DAT_10008650 + -1;
    }
  }
  _DAT_100098d8 = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 != 1) {
    if ((param_2 == 0) &&
       (((DAT_10008650 < 0 || (DAT_10008658 == 0)) && (DAT_100098e0 != (undefined4 *)0x0)))) {
      puVar2 = DAT_100098dc + -1;
      if (DAT_100098e0 <= puVar2) {
        do {
          if ((code *)*puVar2 != (code *)0x0) {
            (*(code *)*puVar2)();
          }
          puVar2 = puVar2 + -1;
        } while (DAT_100098e0 <= puVar2);
      }
      if (DAT_10008650 < 0) {
        free(DAT_100098e0);
      }
      else {
        GlobalFree(DAT_100098e0);
      }
      DAT_100098e0 = (undefined4 *)0x0;
    }
    return 1;
  }
  if (-1 < DAT_10008650) {
    if (DAT_10008658 != 1) {
      return 1;
    }
    if (-1 < DAT_10008650) {
      DAT_100098e0 = GlobalAlloc(0x2000,0x80);
      if (DAT_100098e0 == (undefined4 *)0x0) {
        return 0;
      }
      goto LAB_1000578d;
    }
  }
  DAT_100098e0 = malloc(0x80);
  if (DAT_100098e0 == (undefined4 *)0x0) {
    return 0;
  }
LAB_1000578d:
  *DAT_100098e0 = 0;
  DAT_100098dc = DAT_100098e0;
  initterm(&DAT_10008000,&DAT_10008028);
  return 1;
}

/* 10005840  entry  (analyzer) */
int entry(undefined4 param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  
  iVar2 = 1;
  if ((param_2 == 0) && (DAT_10008658 == 0)) {
    return 0;
  }
  if ((param_2 == 1) || (param_2 == 2)) {
    if (PTR_FUN_100085e0 != (undefined *)0x0) {
      iVar2 = (*(code *)PTR_FUN_100085e0)(param_1,param_2,param_3);
    }
    iVar1 = 0;
    if (iVar2 == 0) goto LAB_100058b5;
    iVar2 = FUN_100056c0(param_1,param_2);
  }
  iVar1 = 0;
  if (iVar2 != 0) {
    iVar1 = FUN_10005210(param_1,param_2);
  }
LAB_100058b5:
  if ((param_2 == 0) || (param_2 == 3)) {
    iVar2 = FUN_100056c0(param_1,param_2);
    if (iVar2 == 0) {
      iVar1 = 0;
    }
    if ((iVar1 != 0) && (PTR_FUN_100085e0 != (undefined *)0x0)) {
      iVar1 = (*(code *)PTR_FUN_100085e0)(param_1,param_2,param_3);
    }
  }
  return iVar1;
}

/* 100058ea  _EH_prolog  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000590e  __dllonexit  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005914  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000591a  ~type_info  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005920  Ordinal_1105  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005926  Ordinal_1369  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000592c  Ordinal_1042  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005932  Ordinal_328  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005938  Ordinal_1046  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000593e  Ordinal_1367  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000594a  Ordinal_988  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005950  Ordinal_1370  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005956  Ordinal_269  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000595c  Ordinal_733  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005962  Ordinal_671  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005968  Ordinal_711  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000596e  DllGetClassObject  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

HRESULT DllGetClassObject(IID *rclsid,IID *riid,LPVOID *ppv)

{
  undefined *puVar1;
  HRESULT HVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  code *pcStack_c;
  undefined4 local_8;
  
                    /* 0x596e  2  DllGetClassObject */
  local_8 = 0xffffffff;
  pcStack_c = FUN_100059c0;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100055c7();
  Ordinal_1097(puVar1);
  local_8 = 0;
  HVar2 = Ordinal_1000(rclsid,riid,ppv);
  local_8 = 0xffffffff;
  FUN_100059ca();
  *unaff_FS_OFFSET = local_10;
  return HVar2;
}

/* 100059c0  FUN_100059c0  (code operand) */
void FUN_100059c0(void)

{
  __CxxFrameHandler();
  return;
}

/* 100059ca  FUN_100059ca  (analyzer) */
void FUN_100059ca(void)

{
  Ordinal_532();
  return;
}

/* 100059d2  DllCanUnloadNow  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

HRESULT DllCanUnloadNow(void)

{
  undefined *puVar1;
  HRESULT HVar2;
  undefined4 *unaff_FS_OFFSET;
  undefined4 local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
                    /* 0x59d2  1  DllCanUnloadNow */
  local_8 = 0xffffffff;
  puStack_c = &LAB_10005a19;
  local_10 = *unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &local_10;
  puVar1 = FUN_100055c7();
  Ordinal_1097(puVar1);
  local_8 = 0;
  HVar2 = Ordinal_999();
  local_8 = 0xffffffff;
  FUN_10005a23();
  *unaff_FS_OFFSET = local_10;
  return HVar2;
}

/* 10005a23  FUN_10005a23  (analyzer) */
void FUN_10005a23(void)

{
  Ordinal_532();
  return;
}

/* 10005a2c  Ordinal_1000  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005a32  Ordinal_999  (analyzer) */
/* Forwarding thunk. See assembly. */
