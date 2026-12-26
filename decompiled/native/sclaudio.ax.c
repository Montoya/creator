/* sclaudio.ax | Media audio filter
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 1c401000  DllRegisterServer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1c401010  DllUnregisterServer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1c401020  FUN_1c401020  (function table) */
undefined4 * FUN_1c401020(int param_1)

{
  void *this;
  undefined4 *puVar1;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c405b5b;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  this = operator_new(0x100);
  local_4 = 0;
  if (this == (void *)0x0) {
    ExceptionList = local_c;
    return (undefined4 *)0x0;
  }
  puVar1 = FUN_1c4010a0(this,0,param_1);
  ExceptionList = local_c;
  return puVar1;
}

/* 1c401090  FUN_1c401090  (function table) */
undefined ** FUN_1c401090(void)

{
  return &PTR_DAT_1c407030;
}

/* 1c4010a0  FUN_1c4010a0  (analyzer) */
undefined4 * __thiscall FUN_1c4010a0(void *this,undefined4 param_1,int param_2)

{
  FUN_1c40364e(this,&DAT_1c406100,param_1,param_2);
  *(undefined ***)((int)this + 200) = &PTR_purecall_1c406230;
  *(undefined4 *)((int)this + 0xf0) = 2500000;
  *(undefined4 *)((int)this + 0xf4) = 0;
  *(undefined4 *)((int)this + 0xfc) = 0;
  *(undefined ***)this = &PTR_FUN_1c406178;
  *(undefined ***)((int)this + 0xc) = &PTR_FUN_1c406138;
  *(undefined ***)((int)this + 0x10) = &PTR_FUN_1c406120;
  *(undefined ***)((int)this + 200) = &PTR_FUN_1c406110;
  *(undefined4 *)((int)this + 0xf8) = 0xffffffff;
  return this;
}

/* 1c401110  FUN_1c401110  (function table) */
undefined4 FUN_1c401110(void)

{
  return 0;
}

/* 1c401120  FUN_1c401120  (function table) */
void FUN_1c401120(void)

{
  return;
}

/* 1c401130  FUN_1c401130  (function table) */
void FUN_1c401130(int param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)**(undefined4 **)(param_1 + -8))(*(undefined4 **)(param_1 + -8),param_2,param_3);
  return;
}

/* 1c401150  FUN_1c401150  (function table) */
void FUN_1c401150(int param_1)

{
  (**(code **)(**(int **)(param_1 + -8) + 4))(*(int **)(param_1 + -8));
  return;
}

/* 1c401160  FUN_1c401160  (function table) */
void FUN_1c401160(int param_1)

{
  (**(code **)(**(int **)(param_1 + -8) + 8))(*(int **)(param_1 + -8));
  return;
}

/* 1c401170  FUN_1c401170  (function table) */
int * __thiscall FUN_1c401170(void *this,byte param_1)

{
  FUN_1c401190(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c401190  FUN_1c401190  (analyzer) */
void __fastcall FUN_1c401190(int *param_1)

{
  void *pvStack_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  puStack_8 = &LAB_1c405b78;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  *param_1 = (int)&PTR_FUN_1c406178;
  param_1[3] = (int)&PTR_FUN_1c406138;
  param_1[4] = (int)&PTR_FUN_1c406120;
  param_1[0x32] = (int)&PTR_FUN_1c406110;
  local_4 = 0;
  if (param_1[0x3e] != -1) {
    (*(code *)param_1[0x37])(param_1[0x3e]);
  }
  local_4 = 0xffffffff;
  FUN_1c40371a(param_1);
  ExceptionList = pvStack_c;
  return;
}

/* 1c401210  FUN_1c401210  (function table) */
void FUN_1c401210(int *param_1,char *param_2,undefined4 *param_3)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = &DAT_1c4060f0;
  pcVar3 = param_2;
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (bVar4);
  if (!bVar4) {
    FUN_1c40385f(param_1,param_2,param_3);
    return;
  }
  if (param_1 == (int *)0x0) {
    FUN_1c4047de((int *)0x0,param_3);
    return;
  }
  FUN_1c4047de(param_1 + 0x32,param_3);
  return;
}

/* 1c401270  FUN_1c401270  (function table) */
undefined4 FUN_1c401270(char *param_1)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  bool bVar5;
  
  iVar2 = 0x10;
  bVar5 = true;
  pcVar3 = "auds";
  pcVar4 = param_1;
  do {
    if (iVar2 == 0) break;
    iVar2 = iVar2 + -1;
    bVar5 = *pcVar3 == *pcVar4;
    pcVar3 = pcVar3 + 1;
    pcVar4 = pcVar4 + 1;
  } while (bVar5);
  uVar1 = 0x80070057;
  if ((bVar5) && (**(short **)(param_1 + 0x44) == 1)) {
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c4012a0  FUN_1c4012a0  (function table) */
int __thiscall FUN_1c4012a0(void *this,int param_1)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = FUN_1c402d42();
  if (-1 < iVar1) {
    if (*(int *)((int)this + 0xf8) != -1) {
      (**(code **)((int)this + 0xdc))(*(int *)((int)this + 0xf8));
    }
    uVar2 = (**(code **)((int)this + 0xcc))(2000,*(undefined4 *)(param_1 + 0x44));
    *(undefined4 *)((int)this + 0xf8) = uVar2;
    (**(code **)((int)this + 0xe4))(*(undefined4 *)((int)this + 0xec),uVar2);
  }
  return iVar1;
}

/* 1c401300  FUN_1c401300  (analyzer) */
undefined4 __thiscall FUN_1c401300(void *this,int *param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  undefined4 uVar1;
  undefined4 unaff_EDI;
  undefined1 local_14 [4];
  LPCRITICAL_SECTION local_10;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_1c405b98;
  local_c = ExceptionList;
  lpCriticalSection = (LPCRITICAL_SECTION)((int)this + 0x94);
  ExceptionList = &local_c;
  local_10 = lpCriticalSection;
  EnterCriticalSection(lpCriticalSection);
  local_4 = 0;
  if (*(int *)((int)this + 0xfc) == 0) {
    (**(code **)(*param_1 + 0xc))(param_1);
    uVar1 = (**(code **)(*param_1 + 0x2c))(param_1);
    (**(code **)((int)this + 0xd4))(*(undefined4 *)((int)this + 0xf8),unaff_EDI,uVar1);
    LeaveCriticalSection(lpCriticalSection);
    ExceptionList = local_14;
    return 0;
  }
  local_4 = 0xffffffff;
  LeaveCriticalSection(lpCriticalSection);
  ExceptionList = local_c;
  return 0;
}

/* 1c4013c0  FUN_1c4013c0  (analyzer) */
void __fastcall FUN_1c4013c0(undefined4 *param_1)

{
  LeaveCriticalSection((LPCRITICAL_SECTION)*param_1);
  return;
}

/* 1c4013d0  FUN_1c4013d0  (function table) */
void __thiscall FUN_1c4013d0(void *this,int *param_1)

{
  FUN_1c401300(this,param_1);
  return;
}

/* 1c4013e0  FUN_1c4013e0  (analyzer) */
bool __fastcall FUN_1c4013e0(int param_1)

{
  uint uVar1;
  uint uVar2;
  int *unaff_retaddr;
  
  uVar1 = (**(code **)(param_1 + 0xe0))(*(undefined4 *)(param_1 + 0xf8));
  uVar2 = (**(code **)(*unaff_retaddr + 0x2c))(unaff_retaddr);
  return (bool)('\x01' - (uVar1 < uVar2));
}

/* 1c401410  FUN_1c401410  (function table) */
undefined4 __thiscall FUN_1c401410(void *this,int param_1)

{
  bool bVar1;
  undefined4 uVar2;
  undefined3 extraout_var;
  undefined4 unaff_ESI;
  undefined1 *puVar3;
  undefined1 local_8 [8];
  
  uVar2 = 0;
  if (param_1 != 0) {
    bVar1 = FUN_1c4013e0((int)this);
    if (CONCAT31(extraout_var,bVar1) != 0) {
      SetEvent(*(HANDLE *)((int)this + 0x54));
      return 1;
    }
    puVar3 = local_8;
    (**(code **)(**(int **)((int)this + 0x18) + 0xc))(*(int **)((int)this + 0x18),puVar3);
    (**(code **)(**(int **)((int)this + 0x18) + 0x10))
              (*(int **)((int)this + 0x18),puVar3,unaff_ESI,*(undefined4 *)((int)this + 0xf0),
               *(undefined4 *)((int)this + 0xf4),*(undefined4 *)((int)this + 0x54),(int)this + 0x68)
    ;
    uVar2 = 1;
  }
  return uVar2;
}

/* 1c401490  FUN_1c401490  (function table) */
undefined4 __fastcall FUN_1c401490(int *param_1)

{
  bool bVar1;
  bool bVar2;
  DWORD DVar3;
  undefined3 extraout_var;
  undefined4 uVar4;
  HANDLE local_10;
  int local_c;
  undefined1 auStack_8 [8];
  
  uVar4 = 0;
  local_c = param_1[0x15];
  local_10 = (HANDLE)param_1[0x16];
  bVar1 = true;
  (**(code **)(*param_1 + 0x48))();
  do {
    DVar3 = WaitForMultipleObjects(2,&local_10,0,0xffffffff);
    if (DVar3 == 0) {
      uVar4 = 0x80040223;
      bVar1 = false;
    }
    else {
      bVar2 = FUN_1c4013e0((int)param_1);
      if (CONCAT31(extraout_var,bVar2) == 0) {
        (**(code **)(*(int *)param_1[6] + 0xc))((int *)param_1[6],auStack_8);
        (**(code **)(*(int *)param_1[6] + 0x10))
                  ((int *)param_1[6],local_10,local_c,param_1[0x3c],param_1[0x3d],param_1[0x15],
                   param_1 + 0x1a);
      }
      else {
        bVar1 = false;
      }
    }
  } while (bVar1);
  (**(code **)(*param_1 + 0x4c))();
  FUN_1c403e1f((int)param_1);
  return uVar4;
}

/* 1c401540  FUN_1c401540  (function table) */
undefined4 FUN_1c401540(undefined4 *param_1,undefined4 *param_2)

{
  int iVar1;
  
  for (iVar1 = 9; param_1 = param_1 + 1, iVar1 != 0; iVar1 = iVar1 + -1) {
    *param_1 = *param_2;
    param_2 = param_2 + 1;
  }
  return 0;
}

/* 1c401560  FUN_1c401560  (function table) */
int FUN_1c401560(int *param_1,int param_2,int param_3)

{
  int iVar1;
  
  iVar1 = FUN_1c403b3f(param_1,param_2,param_3);
  (*(code *)param_1[0x31])(param_1[0x3b]);
  return iVar1;
}

/* 1c401590  FUN_1c401590  (function table) */
int FUN_1c401590(int param_1)

{
  int iVar1;
  
  iVar1 = FUN_1c403a79(param_1);
  (**(code **)(param_1 + 0xcc))(*(undefined4 *)(param_1 + 0xec));
  return iVar1;
}

/* 1c4015c0  FUN_1c4015c0  (function table) */
undefined4 FUN_1c4015c0(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = FUN_1c4039eb(param_1);
  (**(code **)(param_1 + 0xcc))(*(undefined4 *)(param_1 + 0xec));
  return uVar1;
}

/* 1c4015f0  FUN_1c4015f0  (function table) */
long __fastcall FUN_1c4015f0(CBaseRenderer *param_1)

{
  long lVar1;
  
  lVar1 = CBaseRenderer::BeginFlush(param_1);
  *(undefined4 *)(param_1 + 0xfc) = 1;
  (**(code **)(param_1 + 0xe8))(*(undefined4 *)(param_1 + 0xf8),1);
  return lVar1;
}

/* 1c401620  FUN_1c401620  (function table) */
undefined4 __fastcall FUN_1c401620(int *param_1)

{
  undefined4 uVar1;
  
  uVar1 = FUN_1c403d24(param_1);
  (*(code *)param_1[0x3a])(param_1[0x3e],0);
  param_1[0x3f] = 0;
  return uVar1;
}

/* 1c401650  FUN_1c401650  (function table) */
void FUN_1c401650(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c401130(param_1 + -4,param_2,param_3);
  return;
}

/* 1c401660  FUN_1c401660  (function table) */
void FUN_1c401660(int param_1)

{
  FUN_1c401150(param_1 + -4);
  return;
}

/* 1c401670  FUN_1c401670  (function table) */
void FUN_1c401670(int param_1)

{
  FUN_1c401160(param_1 + -4);
  return;
}

/* 1c401680  FUN_1c401680  (function table) */
void FUN_1c401680(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c401130(param_1 + -0xbc,param_2,param_3);
  return;
}

/* 1c401690  FUN_1c401690  (function table) */
void FUN_1c401690(int param_1)

{
  FUN_1c401150(param_1 + -0xbc);
  return;
}

/* 1c4016a0  FUN_1c4016a0  (function table) */
void FUN_1c4016a0(int param_1)

{
  FUN_1c401160(param_1 + -0xbc);
  return;
}

/* 1c4016ad  FUN_1c4016ad  (analyzer) */
undefined4 * __thiscall FUN_1c4016ad(void *this,undefined4 param_1)

{
  FUN_1c4046c7((undefined4 *)((int)this + 4));
  *(undefined4 *)((int)this + 8) = 0;
  *(undefined4 *)((int)this + 4) = param_1;
  *(undefined ***)this = &PTR_FUN_1c406250;
  return this;
}

/* 1c4016d4  FUN_1c4016d4  (function table) */
undefined4 FUN_1c4016d4(int *param_1,char *param_2,undefined4 *param_3)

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

/* 1c401726  FUN_1c401726  (function table) */
undefined4 FUN_1c401726(int param_1)

{
  *(int *)(param_1 + 8) = *(int *)(param_1 + 8) + 1;
  return *(undefined4 *)(param_1 + 8);
}

/* 1c401733  FUN_1c401733  (function table) */
undefined4 FUN_1c401733(void *param_1)

{
  int *piVar1;
  undefined4 uVar2;
  
  piVar1 = (int *)((int)param_1 + 8);
  *piVar1 = *piVar1 + -1;
  uVar2 = *(undefined4 *)((int)param_1 + 8);
  if (*piVar1 == 0) {
    if (param_1 != (void *)0x0) {
      FUN_1c4046db();
      operator_delete(param_1);
    }
    uVar2 = 0;
  }
  return uVar2;
}

/* 1c401759  FUN_1c401759  (function table) */
int FUN_1c401759(int param_1,int param_2,char *param_3,int param_4)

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

/* 1c4017ef  FUN_1c4017ef  (function table) */
undefined4 FUN_1c4017ef(undefined4 param_1,int param_2)

{
  if (param_2 == 0) {
    DAT_1c40714c = DAT_1c40714c + -1;
  }
  else {
    DAT_1c40714c = DAT_1c40714c + 1;
  }
  return 0;
}

/* 1c401809  DllGetClassObject  (analyzer) */
HRESULT DllGetClassObject(IID *rclsid,IID *riid,LPVOID *ppv)

{
  void *this;
  int *piVar1;
  int iVar2;
  undefined **ppuVar3;
  IID *pIVar4;
  char *pcVar5;
  bool bVar6;
  
                    /* 0x1809  2  DllGetClassObject */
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
  if (0 < DAT_1c40705c) {
    ppuVar3 = &PTR_u_SCL_Audio_Renderer_1c407048;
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
          piVar1 = FUN_1c4016ad(this,ppuVar3);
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
    } while ((int)riid < DAT_1c40705c);
  }
  return -0x7ffbfeef;
}

/* 1c4018a2  FUN_1c4018a2  (analyzer) */
void FUN_1c4018a2(undefined4 param_1)

{
  undefined4 *puVar1;
  int iVar2;
  
  iVar2 = 0;
  if (0 < DAT_1c40705c) {
    puVar1 = &DAT_1c407054;
    do {
      if ((code *)*puVar1 != (code *)0x0) {
        (*(code *)*puVar1)(param_1,puVar1[-2]);
      }
      iVar2 = iVar2 + 1;
      puVar1 = puVar1 + 5;
    } while (iVar2 < DAT_1c40705c);
  }
  return;
}

/* 1c4018d3  DllCanUnloadNow  (analyzer) */
HRESULT DllCanUnloadNow(void)

{
                    /* 0x18d3  1  DllCanUnloadNow */
  if ((DAT_1c40714c < 1) && (DAT_1c407154 == 0)) {
    return 0;
  }
  return 1;
}

/* 1c4018ec  entry  (analyzer) */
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
    _DAT_1c4070b4 = 1;
    _DAT_1c4070b8 = 0x94;
    BVar1 = GetVersionExA((LPOSVERSIONINFOA)&DAT_1c4070b8);
    if (BVar1 != 0) {
      _DAT_1c4070b4 = DAT_1c4070c8;
    }
    DAT_1c4070b0 = param_1;
    uVar2 = 1;
  }
  FUN_1c4018a2(uVar2);
  return 1;
}

/* 1c401949  FUN_1c401949  (analyzer) */
undefined4 FUN_1c401949(HKEY param_1,LPCSTR param_2)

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
        FUN_1c401949(local_8,local_118);
      }
      RegCloseKey(local_8);
      RegDeleteKeyA(param_1,param_2);
    }
    uVar2 = 0;
  }
  return uVar2;
}

/* 1c4019fb  FUN_1c4019fb  (analyzer) */
uint FUN_1c4019fb(GUID param_1,uint param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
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
        goto LAB_1c401b1a;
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
LAB_1c401b1a:
  return uVar1 & 0xffff | 0x80070000;
}

/* 1c401b87  FUN_1c401b87  (analyzer) */
undefined4 FUN_1c401b87(GUID param_1)

{
  CHAR local_158 [260];
  OLECHAR local_54 [40];
  
  StringFromGUID2(&param_1,local_54,0x27);
  wsprintfA(local_158,"CLSID\\%ls",local_54);
  FUN_1c401949((HKEY)0x80000000,local_158);
  return 0;
}

/* 1c401bd0  FUN_1c401bd0  (analyzer) */
uint FUN_1c401bd0(void)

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
  DVar1 = GetModuleFileNameA(DAT_1c4070b0,local_110,0x104);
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
    if (0 < DAT_1c40705c) {
      ppuVar3 = &PTR_DAT_1c40704c;
      do {
        uVar4 = FUN_1c4019fb(*(GUID *)*ppuVar3,(uint)ppuVar3[-1],local_318,L"Both",L"InprocServer32"
                            );
        if ((int)uVar4 < 0) break;
        if (ppuVar3[1] != (undefined *)0x0) {
          uVar4 = CoCreateInstance((IID *)*ppuVar3,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c406538,&local_c);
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
      } while (local_8 < DAT_1c40705c);
    }
  }
  return uVar4;
}

/* 1c401cf9  FUN_1c401cf9  (analyzer) */
int __fastcall FUN_1c401cf9(int *param_1)

{
  undefined **ppuVar1;
  int iVar2;
  bool bVar3;
  int local_c;
  int *local_8;
  
  iVar2 = 0;
  if (DAT_1c40705c != 0) {
    ppuVar1 = &PTR_DAT_1c40704c + (DAT_1c40705c + -1) * 5;
    local_c = DAT_1c40705c + -1;
    local_8 = param_1;
    do {
      if (ppuVar1[1] != (undefined *)0x0) {
        iVar2 = CoCreateInstance((IID *)*ppuVar1,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c406538,&local_8);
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
      iVar2 = FUN_1c401b87(*(GUID *)*ppuVar1);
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

/* 1c401d97  FUN_1c401d97  (analyzer) */
void FUN_1c401d97(LPVOID *param_1)

{
  CoCreateInstance((IID *)&DAT_1c406548,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c406558,param_1);
  return;
}

/* 1c401db2  FUN_1c401db2  (analyzer) */
void FUN_1c401db2(int *param_1,char *param_2,undefined4 *param_3)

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
  pcVar5 = &DAT_1c406598;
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
    pcVar5 = &DAT_1c406588;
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
        pcVar5 = &DAT_1c406538;
        do {
          if (iVar3 == 0) break;
          iVar3 = iVar3 + -1;
          bVar6 = *pcVar4 == *pcVar5;
          pcVar4 = pcVar4 + 1;
          pcVar5 = pcVar5 + 1;
        } while (bVar6);
        if (!bVar6) {
          FUN_1c404748(param_1,param_2,param_3);
          return;
        }
        piVar1 = param_1 + 4;
        goto LAB_1c401e12;
      }
    }
  }
  piVar1 = param_1 + 3;
LAB_1c401e12:
  FUN_1c4047de((int *)(-(uint)(param_1 != (int *)0x0) & (uint)piVar1),param_3);
  return;
}

/* 1c401e30  FUN_1c401e30  (analyzer) */
void * __thiscall
FUN_1c401e30(void *this,undefined4 param_1,int param_2,undefined4 param_3,undefined4 *param_4)

{
  FUN_1c40471c(this,param_1,param_2);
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

/* 1c401e7a  FUN_1c401e7a  (analyzer) */
void __fastcall FUN_1c401e7a(int param_1)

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
  FUN_1c4046db();
  return;
}

/* 1c401eae  FUN_1c401eae  (function table) */
undefined4 FUN_1c401eae(int param_1,undefined4 *param_2)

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

/* 1c401ed1  FUN_1c401ed1  (function table) */
undefined4 FUN_1c401ed1(int param_1,int *param_2)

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

/* 1c401f0f  FUN_1c401f0f  (function table) */
undefined4 FUN_1c401f0f(int param_1,undefined4 *param_2)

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

/* 1c401f50  FUN_1c401f50  (analyzer) */
int FUN_1c401f50(int param_1)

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

/* 1c401fcb  FUN_1c401fcb  (analyzer) */
int FUN_1c401fcb(int param_1)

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

/* 1c402047  FUN_1c402047  (analyzer) */
int FUN_1c402047(int *param_1,int param_2,int param_3)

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

/* 1c4020f8  FUN_1c4020f8  (function table) */
int __thiscall FUN_1c4020f8(void *this,uint *param_1)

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

/* 1c40212b  FUN_1c40212b  (function table) */
int FUN_1c40212b(int param_1,undefined4 *param_2)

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
      puVar2 = FUN_1c40235b(this,param_1 + -0xc);
    }
    *param_2 = puVar2;
    iVar1 = (-(uint)(puVar2 != (undefined4 *)0x0) & 0x7ff8fff2) + 0x8007000e;
  }
  return iVar1;
}

/* 1c402170  FUN_1c402170  (function table) */
undefined4 FUN_1c402170(int param_1,short *param_2)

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
      FUN_1c404844(param_2,*(short **)(param_1 + 0x30),0x80);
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

/* 1c4021bb  FUN_1c4021bb  (function table) */
undefined4 FUN_1c4021bb(int param_1,undefined4 *param_2,short *param_3)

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
    iVar2 = (**(code **)*param_2)(param_2,&DAT_1c4065b8,(undefined4 *)(param_1 + 0x38));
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
    iVar2 = FUN_1c4048b0(param_3);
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

/* 1c40224f  FUN_1c40224f  (function table) */
undefined4 FUN_1c40224f(void)

{
  return 0x80004001;
}

/* 1c402257  FUN_1c402257  (analyzer) */
undefined4 __thiscall
FUN_1c402257(void *this,undefined4 param_1,undefined4 param_2,undefined4 param_3)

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

/* 1c40227a  FUN_1c40227a  (function table) */
undefined4 __fastcall FUN_1c40227a(int param_1)

{
  return *(undefined4 *)(param_1 + 0x48);
}

/* 1c40227e  FUN_1c40227e  (function table) */
undefined4 FUN_1c40227e(int *param_1)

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
    HVar2 = CoCreateInstance((IID *)&DAT_1c4064f8,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c406508,&param_1);
    if (-1 < HVar2) {
      FUN_1c403515(puVar1,param_1,1);
      (**(code **)(*param_1 + 8))(param_1);
    }
    CoFreeUnusedLibraries();
    CoUninitialize();
    uVar3 = 0;
  }
  return uVar3;
}

/* 1c4022e4  FUN_1c4022e4  (function table) */
uint FUN_1c4022e4(int *param_1)

{
  undefined4 *puVar1;
  uint uVar2;
  
  puVar1 = (undefined4 *)(**(code **)(param_1[-4] + 0x20))();
  if (puVar1 == (undefined4 *)0x0) {
    uVar2 = 1;
  }
  else {
    CoInitialize((LPVOID)0x0);
    uVar2 = CoCreateInstance((IID *)&DAT_1c4064f8,(LPUNKNOWN)0x0,1,(IID *)&DAT_1c406508,&param_1);
    if (-1 < (int)uVar2) {
      uVar2 = FUN_1c403515(puVar1,param_1,0);
      (**(code **)(*param_1 + 8))(param_1);
    }
    CoFreeUnusedLibraries();
    CoUninitialize();
    uVar2 = -(uint)(uVar2 != 0x80070002) & uVar2;
  }
  return uVar2;
}

/* 1c40235b  FUN_1c40235b  (analyzer) */
undefined4 * __thiscall FUN_1c40235b(void *this,int param_1)

{
  int *piVar1;
  undefined4 uVar2;
  
  *(undefined4 *)((int)this + 4) = 0;
  *(undefined4 *)((int)this + 8) = 0;
  *(int *)((int)this + 0xc) = param_1;
  *(undefined4 *)((int)this + 0x14) = 1;
  FUN_1c404a1b((undefined4 *)((int)this + 0x18));
  *(undefined ***)this = &PTR_FUN_1c4062c8;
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
    FUN_1c404b0d((undefined4 *)((int)this + 0x18),(undefined4 *)(param_1 + 0x18));
  }
  return this;
}

/* 1c4023d7  FUN_1c4023d7  (function table) */
undefined4 * __thiscall FUN_1c4023d7(void *this,byte param_1)

{
  FUN_1c4023f3(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c4023f3  FUN_1c4023f3  (analyzer) */
void __fastcall FUN_1c4023f3(undefined4 *param_1)

{
  *param_1 = &PTR_FUN_1c4062c8;
  (**(code **)(*(int *)(param_1[3] + 0xc) + 8))((int *)(param_1[3] + 0xc));
  FUN_1c404a37(param_1 + 6);
  return;
}

/* 1c402412  FUN_1c402412  (function table) */
undefined4 FUN_1c402412(int *param_1,char *param_2,undefined4 *param_3)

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
    pcVar4 = &DAT_1c4065d8;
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
    uVar1 = FUN_1c4047de(param_1,param_3);
  }
  return uVar1;
}

/* 1c40245e  FUN_1c40245e  (function table) */
void FUN_1c40245e(int param_1)

{
  InterlockedIncrement((LONG *)(param_1 + 0x14));
  return;
}

/* 1c40246f  FUN_1c40246f  (function table) */
LONG FUN_1c40246f(int *param_1)

{
  LONG LVar1;
  
  LVar1 = InterlockedDecrement(param_1 + 5);
  if ((LVar1 == 0) && (param_1 != (int *)0x0)) {
    (**(code **)(*param_1 + 0x1c))(1);
  }
  return LVar1;
}

/* 1c402499  FUN_1c402499  (function table) */
undefined4 FUN_1c402499(int param_1,undefined4 *param_2)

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
    bVar1 = FUN_1c402d14(param_1);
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
        puVar3 = FUN_1c40235b(this,*(int *)(param_1 + 0xc));
      }
      *param_2 = puVar3;
      if (puVar3 == (undefined4 *)0x0) {
        uVar2 = 0x8007000e;
      }
    }
  }
  return uVar2;
}

/* 1c4024f4  FUN_1c4024f4  (function table) */
uint FUN_1c4024f4(uint param_1,uint param_2,int *param_3,uint *param_4)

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
    bVar2 = FUN_1c402d14(param_1);
    if (CONCAT31(extraout_var,bVar2) == 1) {
      FUN_1c40263f(param_1);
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
        iVar5 = FUN_1c404a95((void *)(uVar3 + 0x18),iVar4);
        if (iVar5 == 0) {
          piVar1 = (int *)(iVar4 + 0xc);
          *param_3 = (int)piVar1;
          (**(code **)(*piVar1 + 4))(piVar1);
          local_8 = local_8 + 1;
          param_3 = param_3 + 1;
          FUN_1c404aca((void *)(uVar3 + 0x18),iVar4);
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

/* 1c4025da  FUN_1c4025da  (function table) */
undefined4 FUN_1c4025da(int param_1,uint param_2)

{
  bool bVar1;
  undefined3 extraout_var;
  undefined4 uVar2;
  
  bVar1 = FUN_1c402d14(param_1);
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

/* 1c402612  FUN_1c402612  (function table) */
undefined4 FUN_1c402612(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x14))();
  *(undefined4 *)(param_1 + 0x10) = uVar1;
  uVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x18))();
  *(undefined4 *)(param_1 + 4) = 0;
  *(undefined4 *)(param_1 + 8) = uVar1;
  FUN_1c404a49((undefined4 *)(param_1 + 0x18));
  return 0;
}

/* 1c40263f  FUN_1c40263f  (analyzer) */
undefined4 FUN_1c40263f(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x14))();
  *(undefined4 *)(param_1 + 0x10) = uVar1;
  uVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x18))();
  *(undefined4 *)(param_1 + 4) = 0;
  *(undefined4 *)(param_1 + 8) = uVar1;
  return 0;
}

/* 1c402664  FUN_1c402664  (analyzer) */
undefined4 * __thiscall FUN_1c402664(void *this,int param_1)

{
  undefined4 uVar1;
  
  *(undefined4 *)((int)this + 4) = 0;
  *(int *)((int)this + 8) = param_1;
  *(undefined4 *)((int)this + 0x10) = 1;
  *(undefined ***)this = &PTR_FUN_1c4062e8;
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

/* 1c4026ac  FUN_1c4026ac  (function table) */
undefined4 * __thiscall FUN_1c4026ac(void *this,byte param_1)

{
  FUN_1c4026c8(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c4026c8  FUN_1c4026c8  (analyzer) */
void __fastcall FUN_1c4026c8(undefined4 *param_1)

{
  *param_1 = &PTR_FUN_1c4062e8;
  (**(code **)(*(int *)(param_1[2] + 0xc) + 8))((int *)(param_1[2] + 0xc));
  return;
}

/* 1c4026db  FUN_1c4026db  (function table) */
undefined4 FUN_1c4026db(int *param_1,char *param_2,undefined4 *param_3)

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
    pcVar4 = &DAT_1c4065e8;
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
    uVar1 = FUN_1c4047de(param_1,param_3);
  }
  return uVar1;
}

/* 1c402727  FUN_1c402727  (function table) */
void FUN_1c402727(int param_1)

{
  InterlockedIncrement((LONG *)(param_1 + 0x10));
  return;
}

/* 1c402738  FUN_1c402738  (function table) */
LONG FUN_1c402738(int *param_1)

{
  LONG LVar1;
  
  LVar1 = InterlockedDecrement(param_1 + 4);
  if ((LVar1 == 0) && (param_1 != (int *)0x0)) {
    (**(code **)(*param_1 + 0x1c))(1);
  }
  return LVar1;
}

/* 1c402762  FUN_1c402762  (function table) */
undefined4 FUN_1c402762(int param_1,undefined4 *param_2)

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
    bVar1 = FUN_1c402d2b(param_1);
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
        puVar3 = FUN_1c402664(this,*(int *)(param_1 + 8));
      }
      *param_2 = puVar3;
      if (puVar3 == (undefined4 *)0x0) {
        uVar2 = 0x8007000e;
      }
    }
  }
  return uVar2;
}

/* 1c4027bd  FUN_1c4027bd  (function table) */
uint FUN_1c4027bd(int param_1,uint param_2,undefined4 *param_3,int *param_4)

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
    bVar2 = FUN_1c402d2b(param_1);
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
        FUN_1c404b7d(local_4c);
        iVar4 = *(int *)(iVar1 + 4);
        *(int *)(iVar1 + 4) = iVar4 + 1;
        iVar4 = (**(code **)(**(int **)(iVar1 + 8) + 0x34))(iVar4,local_4c);
        if (iVar4 != 0) {
LAB_1c402861:
          FUN_1c404b76((int)local_4c);
          break;
        }
        puVar5 = CoTaskMemAlloc(0x48);
        *param_3 = puVar5;
        if (puVar5 == (undefined4 *)0x0) goto LAB_1c402861;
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
        FUN_1c404b76((int)local_4c);
      }
      if (param_4 != (int *)0x0) {
        *param_4 = param_1;
      }
      uVar3 = (uint)(param_2 != 0);
    }
  }
  return uVar3;
}

/* 1c402895  FUN_1c402895  (function table) */
uint FUN_1c402895(int param_1,int param_2)

{
  bool bVar1;
  undefined3 extraout_var;
  uint uVar2;
  int iVar3;
  undefined4 local_4c [18];
  
  bVar1 = FUN_1c402d2b(param_1);
  if (CONCAT31(extraout_var,bVar1) == 1) {
    uVar2 = 0x80040203;
  }
  else {
    *(int *)(param_1 + 4) = *(int *)(param_1 + 4) + param_2;
    FUN_1c404b7d(local_4c);
    iVar3 = (**(code **)(**(int **)(param_1 + 8) + 0x34))(*(int *)(param_1 + 4) + -1,local_4c);
    uVar2 = (uint)(iVar3 != 0);
    FUN_1c404b76((int)local_4c);
  }
  return uVar2;
}

/* 1c4028e8  FUN_1c4028e8  (function table) */
undefined4 FUN_1c4028e8(int param_1)

{
  undefined4 uVar1;
  
  *(undefined4 *)(param_1 + 4) = 0;
  uVar1 = (**(code **)(**(int **)(param_1 + 8) + 0x10))();
  *(undefined4 *)(param_1 + 0xc) = uVar1;
  return 0;
}

/* 1c402902  FUN_1c402902  (analyzer) */
void * __thiscall
FUN_1c402902(void *this,undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            short *param_5,undefined4 param_6)

{
  int iVar1;
  undefined4 *puVar2;
  uint uVar3;
  uint uVar4;
  
  FUN_1c40471c(this,param_1,0);
  *(undefined4 *)((int)this + 0x14) = 0;
  *(undefined4 *)((int)this + 0x18) = 0;
  FUN_1c404b7d((undefined4 *)((int)this + 0x1c));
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
    iVar1 = FUN_1c4048b0(param_5);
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

/* 1c4029a4  FUN_1c4029a4  (analyzer) */
void __fastcall FUN_1c4029a4(int param_1)

{
  if (*(void **)(param_1 + 0x14) != (void *)0x0) {
    operator_delete(*(void **)(param_1 + 0x14));
  }
  FUN_1c404b76(param_1 + 0x1c);
  FUN_1c4046db();
  return;
}

/* 1c4029cf  FUN_1c4029cf  (analyzer) */
void FUN_1c4029cf(int *param_1,char *param_2,undefined4 *param_3)

{
  int *piVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  bool bVar5;
  
  iVar2 = 0x10;
  bVar5 = true;
  pcVar3 = param_2;
  pcVar4 = &DAT_1c406608;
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
    pcVar4 = &DAT_1c4065f8;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (!bVar5) {
      FUN_1c404748(param_1,param_2,param_3);
      return;
    }
    piVar1 = param_1 + 4;
  }
  FUN_1c4047de((int *)(-(uint)(param_1 != (int *)0x0) & (uint)piVar1),param_3);
  return;
}

/* 1c402a2d  FUN_1c402a2d  (function table) */
void FUN_1c402a2d(int param_1)

{
  int *piVar1;
  
  piVar1 = (int *)(*(int *)(param_1 + 0x70) + 0xc);
  (**(code **)(*piVar1 + 4))(piVar1);
  return;
}

/* 1c402a40  FUN_1c402a40  (function table) */
void FUN_1c402a40(int param_1)

{
  int *piVar1;
  
  piVar1 = (int *)(*(int *)(param_1 + 0x70) + 0xc);
  (**(code **)(*piVar1 + 8))(piVar1);
  return;
}

/* 1c402a53  FUN_1c402a53  (function table) */
int FUN_1c402a53(int param_1,int *param_2,char *param_3)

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
        iVar1 = FUN_1c402c3e((int *)(param_1 + -0xc),param_2,param_3);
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

/* 1c402ad5  FUN_1c402ad5  (analyzer) */
int __thiscall FUN_1c402ad5(void *this,int *param_1)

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

/* 1c402b82  FUN_1c402b82  (analyzer) */
int __thiscall FUN_1c402b82(void *this,int *param_1,char *param_2,int *param_3)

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
      if ((param_2 == (char *)0x0) || (iVar3 = FUN_1c404bf7(param_3,param_2), iVar3 != 0)) {
        iVar3 = FUN_1c402ad5(this,param_1);
        if (((iVar3 < 0) && (((-1 < iVar2 && (iVar3 != -0x7fffbffb)) && (iVar3 != -0x7ff8ffa9)))) &&
           (iVar3 != -0x7ffbfdd6)) {
          iVar2 = iVar3;
        }
      }
      else {
        iVar3 = -0x7ffbfdf9;
      }
      FUN_1c404c81(param_3);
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

/* 1c402c3e  FUN_1c402c3e  (analyzer) */
int __thiscall FUN_1c402c3e(void *this,int *param_1,char *param_2)

{
  int iVar1;
  int local_c;
  int *local_8;
  
  local_8 = (int *)0x0;
  if ((param_2 != (char *)0x0) && (iVar1 = FUN_1c404bcb(param_2), iVar1 == 0)) {
    iVar1 = FUN_1c402ad5(this,param_1);
    return iVar1;
  }
  local_c = -0x7ffbfdf9;
  iVar1 = (**(code **)(*param_1 + 0x30))(param_1,&local_8);
  if (iVar1 < 0) {
LAB_1c402cbc:
    iVar1 = (**(code **)(*(int *)((int)this + 0xc) + 0x30))((int)this + 0xc,&local_8);
    if (iVar1 < 0) goto LAB_1c402d0d;
    iVar1 = FUN_1c402b82(this,param_1,param_2,local_8);
    (**(code **)(*local_8 + 8))(local_8);
    if (iVar1 < 0) {
      if (((iVar1 != -0x7fffbffb) && (iVar1 != -0x7ff8ffa9)) && (iVar1 != -0x7ffbfdd6)) {
        local_c = iVar1;
      }
      goto LAB_1c402d0d;
    }
  }
  else {
    iVar1 = FUN_1c402b82(this,param_1,param_2,local_8);
    (**(code **)(*local_8 + 8))(local_8);
    if (iVar1 < 0) {
      if (((iVar1 != -0x7fffbffb) && (iVar1 != -0x7ff8ffa9)) && (iVar1 != -0x7ffbfdd6)) {
        local_c = iVar1;
      }
      goto LAB_1c402cbc;
    }
  }
  local_c = 0;
LAB_1c402d0d:
  return local_c;
}

/* 1c402d14  FUN_1c402d14  (analyzer) */
bool __fastcall FUN_1c402d14(int param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)(param_1 + 0xc) + 0x14))();
  return iVar1 != *(int *)(param_1 + 0x10);
}

/* 1c402d2b  FUN_1c402d2b  (analyzer) */
bool __fastcall FUN_1c402d2b(int param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)(param_1 + 8) + 0x10))();
  return iVar1 != *(int *)(param_1 + 0xc);
}

/* 1c402d42  FUN_1c402d42  (function table) */
undefined4 FUN_1c402d42(void)

{
  return 0;
}

/* 1c402d47  FUN_1c402d47  (analyzer) */
undefined4 __thiscall FUN_1c402d47(void *this,undefined4 *param_1)

{
  FUN_1c404ba2((void *)((int)this + 0x1c),param_1);
  return 0;
}

/* 1c402d58  FUN_1c402d58  (function table) */
undefined4 __thiscall FUN_1c402d58(void *this,int *param_1)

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

/* 1c402d81  FUN_1c402d81  (function table) */
int * FUN_1c402d81(int param_1,int *param_2,int param_3)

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

/* 1c402e92  FUN_1c402e92  (analyzer) */
undefined4 FUN_1c402e92(int param_1)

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

/* 1c402eef  FUN_1c402eef  (function table) */
undefined4 FUN_1c402eef(int param_1,int *param_2)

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

/* 1c402f1d  FUN_1c402f1d  (function table) */
undefined4 FUN_1c402f1d(int param_1,undefined4 *param_2)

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
      FUN_1c404bb4(param_2);
      LeaveCriticalSection(lpCriticalSection);
      uVar1 = 0x80040209;
    }
    else {
      FUN_1c404c9b(param_2,(undefined4 *)(param_1 + 0x10));
      LeaveCriticalSection(lpCriticalSection);
      uVar1 = 0;
    }
  }
  return uVar1;
}

/* 1c402f73  FUN_1c402f73  (function table) */
undefined4 FUN_1c402f73(int param_1,int *param_2)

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
      FUN_1c404826((short *)(param_2 + 2),*(short **)(param_1 + 8));
    }
    param_2[1] = *(int *)(param_1 + 0x58);
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c402fce  FUN_1c402fce  (function table) */
undefined4 FUN_1c402fce(int param_1,undefined4 *param_2)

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

/* 1c402feb  FUN_1c402feb  (function table) */
int FUN_1c402feb(int param_1,int param_2)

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

/* 1c403014  FUN_1c403014  (function table) */
int FUN_1c403014(int param_1,undefined4 *param_2)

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
      puVar2 = FUN_1c402664(this,param_1 + -0xc);
    }
    *param_2 = puVar2;
    iVar1 = (-(uint)(puVar2 != (undefined4 *)0x0) & 0x7ff8fff2) + 0x8007000e;
  }
  return iVar1;
}

/* 1c403059  FUN_1c403059  (function table) */
undefined4 FUN_1c403059(void)

{
  return 0x8000ffff;
}

/* 1c403061  FUN_1c403061  (function table) */
undefined4 __fastcall FUN_1c403061(int param_1)

{
  return *(undefined4 *)(param_1 + 0x78);
}

/* 1c403065  FUN_1c403065  (function table) */
undefined4 FUN_1c403065(void)

{
  return 0;
}

/* 1c40306a  FUN_1c40306a  (analyzer) */
undefined4 FUN_1c40306a(void)

{
  return 1;
}

/* 1c403070  FUN_1c403070  (function table) */
undefined4 FUN_1c403070(int param_1,undefined4 param_2)

{
  LPCRITICAL_SECTION lpCriticalSection;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x58);
  EnterCriticalSection(lpCriticalSection);
  *(undefined4 *)(param_1 + 100) = param_2;
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c403095  FUN_1c403095  (function table) */
undefined4
FUN_1c403095(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
            ,undefined8 param_6)

{
  *(undefined4 *)(param_1 + 0x74) = param_2;
  *(undefined4 *)(param_1 + 0x78) = param_3;
  *(undefined4 *)(param_1 + 0x7c) = param_4;
  *(undefined4 *)(param_1 + 0x80) = param_5;
  *(undefined8 *)(param_1 + 0x84) = param_6;
  return 0;
}

/* 1c4030c5  FUN_1c4030c5  (analyzer) */
void * __thiscall
FUN_1c4030c5(void *this,undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            short *param_5)

{
  int iVar1;
  undefined4 *puVar2;
  
  FUN_1c402902(this,param_1,param_2,param_3,param_4,param_5,0);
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

/* 1c40310c  FUN_1c40310c  (analyzer) */
void __fastcall FUN_1c40310c(int param_1)

{
  int *piVar1;
  
  piVar1 = *(int **)(param_1 + 0x9c);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
    *(undefined4 *)(param_1 + 0x9c) = 0;
  }
  FUN_1c4029a4(param_1);
  return;
}

/* 1c403133  FUN_1c403133  (function table) */
void FUN_1c403133(int *param_1,char *param_2,undefined4 *param_3)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = param_2;
  pcVar3 = &DAT_1c406618;
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (bVar4);
  if (bVar4) {
    FUN_1c4047de((int *)(-(uint)(param_1 != (int *)0x0) & (uint)(param_1 + 0x26)),param_3);
  }
  else {
    FUN_1c4029cf(param_1,param_2,param_3);
  }
  return;
}

/* 1c403175  FUN_1c403175  (function table) */
int FUN_1c403175(int param_1,undefined4 *param_2)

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
    if ((*ppvVar2 == (LPVOID)0x0) && (iVar1 = FUN_1c401d97(ppvVar2), iVar1 < 0)) {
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

/* 1c4031d2  FUN_1c4031d2  (function table) */
undefined4 FUN_1c4031d2(int param_1,int *param_2,undefined1 param_3)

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

/* 1c403224  FUN_1c403224  (function table) */
int FUN_1c403224(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  int *piVar1;
  int iVar2;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
  EnterCriticalSection(lpCriticalSection);
  iVar2 = FUN_1c402e92(param_1);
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

/* 1c403268  FUN_1c403268  (analyzer) */
int FUN_1c403268(int param_1,int *param_2)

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
      iVar2 = (**(code **)*piVar1)(piVar1,&DAT_1c406628,&param_2);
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
        FUN_1c402257(*(void **)(param_1 + -0x28),3,0x8004022a,0);
        return -0x7ffbfe00;
      }
      iVar2 = 0;
    }
  }
  return iVar2;
}

/* 1c4033a0  FUN_1c4033a0  (function table) */
int FUN_1c4033a0(int *param_1,int param_2,int param_3,int *param_4)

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

/* 1c4033ea  FUN_1c4033ea  (function table) */
uint FUN_1c4033ea(int param_1)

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
        iVar4 = (**(code **)*local_8)(local_8,&DAT_1c406618,&local_c);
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

/* 1c40348d  FUN_1c40348d  (analyzer) */
undefined4 FUN_1c40348d(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
  EnterCriticalSection(lpCriticalSection);
  *(undefined1 *)(param_1 + 0x95) = 1;
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c4034b2  FUN_1c4034b2  (analyzer) */
undefined4 FUN_1c4034b2(int param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  
  lpCriticalSection = *(LPCRITICAL_SECTION *)(param_1 + 0x5c);
  EnterCriticalSection(lpCriticalSection);
  *(undefined1 *)(param_1 + 0x95) = 0;
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c4034d7  FUN_1c4034d7  (function table) */
int FUN_1c4034d7(undefined4 param_1,int param_2)

{
  return (-(uint)(param_2 != 0) & 0x7fffbffd) + 0x80004003;
}

/* 1c4034ec  FUN_1c4034ec  (function table) */
uint __fastcall FUN_1c4034ec(int param_1)

{
  if (*(int *)(*(int *)(param_1 + 0x70) + 0x14) == 0) {
    return 0x80040227;
  }
  if (*(char *)(param_1 + 0xa1) == '\0') {
    return -(uint)(*(int *)(param_1 + 0x6c) != 0) & 0x8004020b;
  }
  return 1;
}

/* 1c403515  FUN_1c403515  (analyzer) */
uint FUN_1c403515(undefined4 *param_1,int *param_2,uint param_3)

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
              if ((int)uVar4 < 0) goto LAB_1c40363a;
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
LAB_1c40363a:
    uVar4 = -(uint)(uVar4 != 0x80070002) & uVar4;
  }
  return uVar4;
}

/* 1c40364e  FUN_1c40364e  (analyzer) */
undefined4 * __thiscall FUN_1c40364e(void *this,undefined4 *param_1,undefined4 param_2,int param_3)

{
  FUN_1c401e30(this,param_2,param_3,(LPCRITICAL_SECTION)((int)this + 0x7c),param_1);
  *(undefined4 *)((int)this + 0x50) = 0;
  FUN_1c4047fe((void *)((int)this + 0x54),0);
  FUN_1c4047fe((void *)((int)this + 0x58),1);
  FUN_1c4047fe((void *)((int)this + 0x5c),1);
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
  *(undefined ***)this = &PTR_FUN_1c406360;
  *(undefined ***)((int)this + 0xc) = &PTR_FUN_1c406320;
  *(undefined ***)((int)this + 0x10) = &PTR_FUN_1c406308;
  SetEvent(*(HANDLE *)((int)this + 0x5c));
  return this;
}

/* 1c4036fe  FUN_1c4036fe  (function table) */
int * __thiscall FUN_1c4036fe(void *this,byte param_1)

{
  FUN_1c40371a(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c40371a  FUN_1c40371a  (analyzer) */
void __fastcall FUN_1c40371a(int *param_1)

{
  *param_1 = (int)&PTR_FUN_1c406360;
  param_1[3] = (int)&PTR_FUN_1c406320;
  param_1[4] = (int)&PTR_FUN_1c406308;
  FUN_1c404374(param_1);
  FUN_1c404180((int)param_1);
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
  FUN_1c404818(param_1 + 0x17);
  FUN_1c404818(param_1 + 0x16);
  FUN_1c404818(param_1 + 0x15);
  FUN_1c401e7a((int)param_1);
  return;
}

/* 1c40379c  FUN_1c40379c  (function table) */
undefined4 __thiscall FUN_1c40379c(void *this,undefined4 param_1,undefined4 param_2)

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
      puVar3 = FUN_1c4056b9(this_00,0,*(int *)((int)this + 4),&local_8,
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

/* 1c40385f  FUN_1c40385f  (function table) */
void FUN_1c40385f(int *param_1,char *param_2,undefined4 *param_3)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = param_2;
  pcVar3 = &DAT_1c406800;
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
    pcVar3 = &DAT_1c4067f0;
    do {
      if (iVar1 == 0) break;
      iVar1 = iVar1 + -1;
      bVar4 = *pcVar2 == *pcVar3;
      pcVar2 = pcVar2 + 1;
      pcVar3 = pcVar3 + 1;
    } while (bVar4);
    if (!bVar4) {
      FUN_1c401db2(param_1,param_2,param_3);
      return;
    }
  }
  (**(code **)(*param_1 + 0x24))(param_2,param_3);
  return;
}

/* 1c4038a7  FUN_1c4038a7  (function table) */
undefined4 __thiscall FUN_1c4038a7(void *this,int param_1)

{
  if (param_1 == 1) {
    ResetEvent(*(HANDLE *)((int)this + 0x58));
  }
  else {
    SetEvent(*(HANDLE *)((int)this + 0x58));
  }
  return 0;
}

/* 1c4038c4  FUN_1c4038c4  (function table) */
undefined4 __fastcall FUN_1c4038c4(int *param_1)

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
    FUN_1c403e1f((int)param_1);
    uVar2 = 0;
  }
  return uVar2;
}

/* 1c40391a  FUN_1c40391a  (analyzer) */
void __fastcall FUN_1c40391a(int param_1)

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

/* 1c403969  FUN_1c403969  (function table) */
undefined4 FUN_1c403969(int param_1,DWORD param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  DWORD DVar2;
  
  if (param_3 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    DVar2 = FUN_1c4048c4(*(HANDLE *)(param_1 + 0x50),param_2,(HWND)0x0,0);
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

/* 1c4039a8  FUN_1c4039a8  (function table) */
undefined4 __thiscall FUN_1c4039a8(void *this,int param_1)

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

/* 1c4039eb  FUN_1c4039eb  (function table) */
undefined4 FUN_1c4039eb(int param_1)

{
  int *piVar1;
  
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x70));
  if (*(int *)(param_1 + 8) != 0) {
    if (*(int *)(*(int *)(param_1 + 0x6c) + 0x18) == 0) {
      *(undefined4 *)(param_1 + 8) = 0;
    }
    else {
      FUN_1c401f50(param_1);
      piVar1 = *(int **)(*(int *)(param_1 + 0x6c) + 0x9c);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 0x18))(piVar1);
      }
      piVar1 = (int *)(param_1 + -0xc);
      FUN_1c4043ae(piVar1,1);
      (**(code **)(*piVar1 + 0x80))();
      (**(code **)(*piVar1 + 0x28))(0);
      (**(code **)(*piVar1 + 100))();
      (**(code **)(*piVar1 + 0x6c))();
      SetEvent(*(HANDLE *)(param_1 + 0x50));
      FUN_1c40391a((int)piVar1);
      *(undefined4 *)(param_1 + 0x54) = 0;
    }
  }
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x70));
  return 0;
}

/* 1c403a79  FUN_1c403a79  (function table) */
int FUN_1c403a79(int param_1)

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
      iVar3 = FUN_1c401fcb(param_1);
      if (iVar3 < 0) {
        LeaveCriticalSection(lpCriticalSection);
        return iVar3;
      }
      this = (int *)(param_1 + -0xc);
      FUN_1c4043ae(this,1);
      (**(code **)(*this + 0x80))();
      (**(code **)(*this + 0x28))(1);
      (**(code **)(*this + 0x6c))();
      FUN_1c4042fe((int)this);
      piVar1 = *(int **)(*(int *)(param_1 + 0x6c) + 0x9c);
      if (piVar1 != (int *)0x0) {
        (**(code **)(*piVar1 + 0x14))(piVar1);
      }
      if (iVar2 == 0) {
        *(undefined4 *)(param_1 + 0x54) = 0;
        (**(code **)(*this + 0x70))();
      }
      iVar2 = (**(code **)(*this + 0x30))(iVar2);
      goto LAB_1c403b30;
    }
    *(undefined4 *)(param_1 + 8) = 1;
  }
  iVar2 = (**(code **)(*(int *)(param_1 + -0xc) + 0x30))(1);
LAB_1c403b30:
  LeaveCriticalSection(lpCriticalSection);
  return iVar2;
}

/* 1c403b3f  FUN_1c403b3f  (function table) */
int FUN_1c403b3f(int *param_1,int param_2,int param_3)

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
      iVar2 = FUN_1c402047(param_1,param_2,param_3);
      if (iVar2 < 0) {
        LeaveCriticalSection(lpCriticalSection);
        return iVar2;
      }
      this = param_1 + -3;
      (**(code **)(param_1[-3] + 0x28))(1);
      FUN_1c4043ae(this,0);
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
    FUN_1c402257(param_1 + -3,1,0,0);
    param_1[2] = 2;
  }
  LeaveCriticalSection(lpCriticalSection);
  return 0;
}

/* 1c403c04  FUN_1c403c04  (function table) */
undefined4 FUN_1c403c04(void)

{
  return 1;
}

/* 1c403c08  FUN_1c403c08  (function table) */
undefined4 __thiscall FUN_1c403c08(void *this,int param_1)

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
        puVar2 = FUN_1c4043d8(this_00,(int)this,&local_8,(short *)&DAT_1c406414);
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

/* 1c403c6e  FUN_1c403c6e  (function table) */
undefined4 FUN_1c403c6e(int param_1,ushort *param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  int iVar2;
  int *piVar3;
  
  if (param_3 == (undefined4 *)0x0) {
    uVar1 = 0x80004003;
  }
  else {
    iVar2 = FUN_1c404879(param_2,(ushort *)&DAT_1c406414);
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

/* 1c403cc0  EndOfStream  (function table) */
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

/* 1c403cf0  BeginFlush  (function table) */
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
  FUN_1c40391a((int)this);
  return 0;
}

/* 1c403d24  FUN_1c403d24  (function table) */
undefined4 __fastcall FUN_1c403d24(int *param_1)

{
  if (param_1[0x14] != 0) {
    FUN_1c405862(param_1[0x14]);
  }
  (**(code **)(*param_1 + 0x28))(1);
  return 0;
}

/* 1c403d40  FUN_1c403d40  (function table) */
undefined4 __fastcall FUN_1c403d40(void *param_1)

{
  FUN_1c4043ae(param_1,1);
  *(undefined4 *)((int)param_1 + 0x60) = 0;
  return 0;
}

/* 1c403d54  FUN_1c403d54  (function table) */
undefined4 FUN_1c403d54(void)

{
  return 0;
}

/* 1c403d57  FUN_1c403d57  (function table) */
undefined4 __fastcall FUN_1c403d57(int *param_1)

{
  if (param_1[0x14] != 0) {
    FUN_1c405862(param_1[0x14]);
  }
  (**(code **)(*param_1 + 0x70))();
  return 0;
}

/* 1c403d71  FUN_1c403d71  (function table) */
undefined4 __fastcall FUN_1c403d71(int *param_1)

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
    FUN_1c4043ae(param_1,0);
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

/* 1c403dc8  FUN_1c403dc8  (function table) */
undefined4 __thiscall FUN_1c403dc8(void *this,int *param_1,uint *param_2,uint *param_3)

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

/* 1c403e19  FUN_1c403e19  (function table) */
undefined4 FUN_1c403e19(void)

{
  return 1;
}

/* 1c403e1f  FUN_1c403e1f  (analyzer) */
void __fastcall FUN_1c403e1f(int param_1)

{
  *(undefined4 *)(param_1 + 0x68) = 0;
  return;
}

/* 1c403e24  FUN_1c403e24  (function table) */
bool __fastcall FUN_1c403e24(int param_1)

{
  int iVar1;
  
  iVar1 = *(int *)(param_1 + 0x68);
  if (iVar1 != 0) {
    (**(code **)(**(int **)(param_1 + 0x18) + 0x18))(*(int **)(param_1 + 0x18),iVar1);
    FUN_1c403e1f(param_1);
  }
  ResetEvent(*(HANDLE *)(param_1 + 0x54));
  return iVar1 == 0;
}

/* 1c403e53  FUN_1c403e53  (function table) */
bool __thiscall FUN_1c403e53(void *this,int param_1)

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

/* 1c403eb6  FUN_1c403eb6  (function table) */
undefined4 __thiscall FUN_1c403eb6(void *this,int param_1)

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

/* 1c403eef  FUN_1c403eef  (function table) */
bool __fastcall FUN_1c403eef(int param_1)

{
  int iVar1;
  
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  iVar1 = *(int *)(param_1 + 0x6c);
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  return iVar1 != 0;
}

/* 1c403f16  FUN_1c403f16  (function table) */
undefined4 __fastcall FUN_1c403f16(int param_1)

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

/* 1c403f43  FUN_1c403f43  (function table) */
undefined4 __thiscall FUN_1c403f43(void *this,int *param_1)

{
  LPCRITICAL_SECTION lpCriticalSection;
  LPCRITICAL_SECTION lpCriticalSection_00;
  int iVar1;
  undefined4 uVar2;
  
  lpCriticalSection = (LPCRITICAL_SECTION)((int)this + 0x7c);
  EnterCriticalSection(lpCriticalSection);
  *(undefined4 *)((int)this + 0xb4) = 1;
  iVar1 = FUN_1c403268(*(int *)((int)this + 0x78) + 0x98,param_1);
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
        FUN_1c40574d(*(void **)((int)this + 0x50),param_1);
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
        FUN_1c4043ae(this,1);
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

/* 1c404079  FUN_1c404079  (function table) */
uint __thiscall FUN_1c404079(void *this,undefined4 param_1)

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

/* 1c404180  FUN_1c404180  (function table) */
undefined4 __fastcall FUN_1c404180(int param_1)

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

/* 1c4041ba  FUN_1c4041ba  (analyzer) */
void __fastcall FUN_1c4041ba(int *param_1)

{
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x25));
  if (param_1[0x30] != 0) {
    param_1[0x30] = 0;
    (**(code **)(*param_1 + 0x60))();
  }
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x25));
  return;
}

/* 1c4041ee  FUN_1c4041ee  (function table) */
undefined4 __fastcall FUN_1c4041ee(void *param_1)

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
LAB_1c40426c:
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
        MVar6 = timeSetEvent((UINT)uVar9,10,&LAB_1c4041ae,(DWORD_PTR)param_1,0);
        *(MMRESULT *)((int)param_1 + 0xc0) = MVar6;
        if (MVar6 != 0) goto LAB_1c40426c;
      }
    }
    uVar7 = FUN_1c404273(param_1);
  }
  return uVar7;
}

/* 1c404273  FUN_1c404273  (analyzer) */
undefined4 __fastcall FUN_1c404273(void *param_1)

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
      FUN_1c405891(*(int **)((int)param_1 + 0x50));
    }
    *(undefined4 *)((int)param_1 + 0x74) = 1;
    uVar1 = FUN_1c402257(param_1,1,0,0);
    LeaveCriticalSection(lpCriticalSection);
  }
  return uVar1;
}

/* 1c4042c8  FUN_1c4042c8  (function table) */
undefined4 __fastcall FUN_1c4042c8(int param_1)

{
  FUN_1c4042fe(param_1);
  EnterCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  *(undefined4 *)(param_1 + 0xb8) = 0;
  *(undefined4 *)(param_1 + 0x70) = 0;
  *(undefined4 *)(param_1 + 0x74) = 0;
  *(undefined4 *)(param_1 + 0xbc) = 0;
  LeaveCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x94));
  return 0;
}

/* 1c4042fe  FUN_1c4042fe  (analyzer) */
void __fastcall FUN_1c4042fe(int param_1)

{
  if (*(UINT *)(param_1 + 0xc0) != 0) {
    timeKillEvent(*(UINT *)(param_1 + 0xc0));
    *(undefined4 *)(param_1 + 0xc0) = 0;
  }
  return;
}

/* 1c40431b  FUN_1c40431b  (function table) */
undefined4 __fastcall FUN_1c40431b(int *param_1)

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

/* 1c404374  FUN_1c404374  (function table) */
undefined4 __fastcall FUN_1c404374(int *param_1)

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

/* 1c4043ae  FUN_1c4043ae  (analyzer) */
void __thiscall FUN_1c4043ae(void *this,undefined4 param_1)

{
  EnterCriticalSection((LPCRITICAL_SECTION)((int)this + 0x94));
  *(undefined4 *)((int)this + 0xb0) = param_1;
  LeaveCriticalSection((LPCRITICAL_SECTION)((int)this + 0x94));
  return;
}

/* 1c4043d5  FUN_1c4043d5  (function table) */
void FUN_1c4043d5(void)

{
  return;
}

/* 1c4043d8  FUN_1c4043d8  (analyzer) */
undefined4 * __thiscall FUN_1c4043d8(void *this,int param_1,undefined4 param_2,short *param_3)

{
  FUN_1c4030c5(this,0,param_1,param_1 + 0x7c,param_2,param_3);
  *(int *)((int)this + 0xd8) = param_1;
  *(undefined ***)this = &PTR_FUN_1c4064a8;
  *(undefined ***)((int)this + 0xc) = &PTR_FUN_1c406460;
  *(undefined ***)((int)this + 0x10) = &PTR_FUN_1c406448;
  *(undefined ***)((int)this + 0x98) = &PTR_FUN_1c406420;
  return this;
}

/* 1c40441f  FUN_1c40441f  (function table) */
void * __thiscall FUN_1c40441f(void *this,byte param_1)

{
  FUN_1c40310c((int)this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 1c40443b  FUN_1c40443b  (function table) */
int FUN_1c40443b(int param_1)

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
      iVar1 = FUN_1c40306a();
    }
  }
  LeaveCriticalSection(lpCriticalSection_00);
  LeaveCriticalSection(lpCriticalSection);
  return iVar1;
}

/* 1c4044a1  FUN_1c4044a1  (function table) */
undefined4 FUN_1c4044a1(int param_1)

{
  undefined4 uVar1;
  LPCRITICAL_SECTION lpCriticalSection;
  LPCRITICAL_SECTION lpCriticalSection_00;
  
  lpCriticalSection_00 = (LPCRITICAL_SECTION)(*(int *)(param_1 + 0xcc) + 0x7c);
  EnterCriticalSection(lpCriticalSection_00);
  lpCriticalSection = (LPCRITICAL_SECTION)(*(int *)(param_1 + 0xcc) + 0x94);
  EnterCriticalSection(lpCriticalSection);
  FUN_1c40348d(param_1);
  (**(code **)(**(int **)(param_1 + 0xcc) + 0x84))();
  LeaveCriticalSection(lpCriticalSection);
  uVar1 = (**(code **)(**(int **)(param_1 + 0xcc) + 100))();
  LeaveCriticalSection(lpCriticalSection_00);
  return uVar1;
}

/* 1c404500  FUN_1c404500  (function table) */
int FUN_1c404500(int param_1)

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
    iVar1 = FUN_1c4034b2(param_1);
  }
  LeaveCriticalSection(lpCriticalSection_00);
  LeaveCriticalSection(lpCriticalSection);
  return iVar1;
}

/* 1c40455a  FUN_1c40455a  (function table) */
void FUN_1c40455a(int param_1,undefined4 param_2)

{
  (**(code **)(**(int **)(param_1 + 0x40) + 0x9c))(param_2);
  return;
}

/* 1c404570  FUN_1c404570  (function table) */
void __fastcall FUN_1c404570(int param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)(param_1 + 0xd8) + 0x8c))();
  if (-1 < iVar1) {
    FUN_1c403d54();
  }
  return;
}

/* 1c40458e  FUN_1c40458e  (function table) */
void __thiscall FUN_1c40458e(void *this,undefined4 param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(**(int **)((int)this + 0xd8) + 0x94))(param_1);
  if (-1 < iVar1) {
    FUN_1c402d42();
  }
  return;
}

/* 1c4045b6  FUN_1c4045b6  (function table) */
undefined4 FUN_1c4045b6(undefined4 param_1,undefined4 *param_2)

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
      FUN_1c404826(psVar2,(short *)&DAT_1c406414);
      uVar1 = 0;
    }
  }
  return uVar1;
}

/* 1c4045ec  FUN_1c4045ec  (function table) */
void __thiscall FUN_1c4045ec(void *this,undefined4 param_1)

{
  (**(code **)(**(int **)((int)this + 0xd8) + 0xb0))(param_1);
  return;
}

/* 1c404601  FUN_1c404601  (function table) */
void __fastcall FUN_1c404601(int param_1)

{
                    /* WARNING: Could not recover jumptable at 0x1c404609. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(**(int **)(param_1 + 0xd8) + 0x74))();
  return;
}

/* 1c40460c  FUN_1c40460c  (function table) */
void __fastcall FUN_1c40460c(int param_1)

{
                    /* WARNING: Could not recover jumptable at 0x1c404614. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(**(int **)(param_1 + 0xd8) + 0x78))();
  return;
}

/* 1c404617  FUN_1c404617  (function table) */
void __thiscall FUN_1c404617(void *this,undefined4 *param_1)

{
  int iVar1;
  
  iVar1 = FUN_1c402d47(this,param_1);
  if (-1 < iVar1) {
    (**(code **)(**(int **)((int)this + 0xd8) + 0x90))(param_1);
  }
  return;
}

/* 1c40463d  FUN_1c40463d  (function table) */
void FUN_1c40463d(int param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)**(undefined4 **)(param_1 + -8))(*(undefined4 **)(param_1 + -8),param_2,param_3);
  return;
}

/* 1c404654  FUN_1c404654  (function table) */
void FUN_1c404654(int param_1)

{
  (**(code **)(**(int **)(param_1 + -8) + 8))(*(int **)(param_1 + -8));
  return;
}

/* 1c404664  FUN_1c404664  (function table) */
undefined4 FUN_1c404664(void)

{
  return 0;
}

/* 1c404667  FUN_1c404667  (function table) */
undefined4 FUN_1c404667(void)

{
  return 0x80004001;
}

/* 1c40466f  FUN_1c40466f  (function table) */
void FUN_1c40466f(int param_1)

{
  (**(code **)(**(int **)(param_1 + -8) + 4))(*(int **)(param_1 + -8));
  return;
}

/* 1c40467f  FUN_1c40467f  (function table) */
void FUN_1c40467f(void)

{
  return;
}

/* 1c404682  FUN_1c404682  (function table) */
void FUN_1c404682(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c40463d(param_1 + -4,param_2,param_3);
  return;
}

/* 1c40468c  FUN_1c40468c  (function table) */
void FUN_1c40468c(int param_1)

{
  FUN_1c40466f(param_1 + -4);
  return;
}

/* 1c404696  FUN_1c404696  (function table) */
void FUN_1c404696(int param_1)

{
  FUN_1c404654(param_1 + -4);
  return;
}

/* 1c4046a0  FUN_1c4046a0  (function table) */
void FUN_1c4046a0(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c40463d(param_1 + -0x8c,param_2,param_3);
  return;
}

/* 1c4046ad  FUN_1c4046ad  (function table) */
void FUN_1c4046ad(int param_1)

{
  FUN_1c40466f(param_1 + -0x8c);
  return;
}

/* 1c4046ba  FUN_1c4046ba  (function table) */
void FUN_1c4046ba(int param_1)

{
  FUN_1c404654(param_1 + -0x8c);
  return;
}

/* 1c4046c7  FUN_1c4046c7  (analyzer) */
undefined4 __fastcall FUN_1c4046c7(undefined4 param_1)

{
  InterlockedIncrement(&DAT_1c407154);
  return param_1;
}

/* 1c4046db  FUN_1c4046db  (analyzer) */
void FUN_1c4046db(void)

{
  LONG LVar1;
  
  LVar1 = InterlockedDecrement(&DAT_1c407154);
  if ((LVar1 == 0) && (DAT_1c407150 != (HMODULE)0x0)) {
    FreeLibrary(DAT_1c407150);
    DAT_1c407150 = (HMODULE)0x0;
  }
  return;
}

/* 1c404702  FUN_1c404702  (analyzer) */
void FUN_1c404702(void)

{
  if (DAT_1c407150 == (HMODULE)0x0) {
    DAT_1c407150 = LoadLibraryA("OleAut32.dll");
  }
  return;
}

/* 1c40471c  FUN_1c40471c  (analyzer) */
int __thiscall FUN_1c40471c(void *this,undefined4 param_1,int param_2)

{
  FUN_1c4046c7((undefined4 *)((int)this + 4));
  if (param_2 == 0) {
    param_2 = (int)this;
  }
  *(undefined4 *)((int)this + 4) = param_2;
  *(undefined4 *)((int)this + 8) = 0;
  return (int)this;
}

/* 1c404748  FUN_1c404748  (analyzer) */
undefined4 FUN_1c404748(int *param_1,char *param_2,undefined4 *param_3)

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
      FUN_1c4047de(param_1,param_3);
      uVar1 = 0;
    }
    else {
      *param_3 = 0;
      uVar1 = 0x80004002;
    }
  }
  return uVar1;
}

/* 1c404786  FUN_1c404786  (function table) */
uint FUN_1c404786(int param_1)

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

/* 1c4047a4  FUN_1c4047a4  (function table) */
uint FUN_1c4047a4(int *param_1)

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

/* 1c4047de  FUN_1c4047de  (analyzer) */
undefined4 FUN_1c4047de(int *param_1,undefined4 *param_2)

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

/* 1c4047fe  FUN_1c4047fe  (analyzer) */
undefined4 * __thiscall FUN_1c4047fe(void *this,BOOL param_1)

{
  HANDLE pvVar1;
  
  pvVar1 = CreateEventA((LPSECURITY_ATTRIBUTES)0x0,param_1,0,(LPCSTR)0x0);
  *(HANDLE *)this = pvVar1;
  return this;
}

/* 1c404818  FUN_1c404818  (analyzer) */
void __fastcall FUN_1c404818(undefined4 *param_1)

{
  if ((HANDLE)*param_1 != (HANDLE)0x0) {
    CloseHandle((HANDLE)*param_1);
  }
  return;
}

/* 1c404826  FUN_1c404826  (analyzer) */
short * FUN_1c404826(short *param_1,short *param_2)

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

/* 1c404844  FUN_1c404844  (analyzer) */
short * FUN_1c404844(short *param_1,short *param_2,int param_3)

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

/* 1c404879  FUN_1c404879  (analyzer) */
int FUN_1c404879(ushort *param_1,ushort *param_2)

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

/* 1c4048b0  FUN_1c4048b0  (analyzer) */
int FUN_1c4048b0(short *param_1)

{
  int iVar1;
  
  iVar1 = 0;
  for (; *param_1 != 0; param_1 = param_1 + 1) {
    iVar1 = iVar1 + 1;
  }
  return iVar1;
}

/* 1c4048c4  FUN_1c4048c4  (analyzer) */
DWORD FUN_1c4048c4(HANDLE param_1,DWORD param_2,HWND param_3,UINT param_4)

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

/* 1c404a1b  FUN_1c404a1b  (analyzer) */
void __fastcall FUN_1c404a1b(undefined4 *param_1)

{
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 10;
  param_1[4] = 0;
  param_1[5] = 0;
  return;
}

/* 1c404a37  FUN_1c404a37  (analyzer) */
void __fastcall FUN_1c404a37(undefined4 *param_1)

{
  FUN_1c404a49(param_1);
  FUN_1c404b4d((int)(param_1 + 3));
  return;
}

/* 1c404a49  FUN_1c404a49  (analyzer) */
void __fastcall FUN_1c404a49(undefined4 *param_1)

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

/* 1c404a6f  FUN_1c404a6f  (analyzer) */
undefined4 __fastcall FUN_1c404a6f(undefined4 *param_1)

{
  return *param_1;
}

/* 1c404a72  FUN_1c404a72  (analyzer) */
undefined4 FUN_1c404a72(int *param_1)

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

/* 1c404a87  FUN_1c404a87  (analyzer) */
undefined4 FUN_1c404a87(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = 0;
  if (param_1 != 0) {
    uVar1 = *(undefined4 *)(param_1 + 8);
  }
  return uVar1;
}

/* 1c404a95  FUN_1c404a95  (analyzer) */
int __thiscall FUN_1c404a95(void *this,int param_1)

{
  int iVar1;
  int iVar2;
  
  iVar1 = FUN_1c404a6f(this);
  while( true ) {
    if (iVar1 == 0) {
      return 0;
    }
    iVar2 = FUN_1c404a87(iVar1);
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

/* 1c404aca  FUN_1c404aca  (analyzer) */
void __thiscall FUN_1c404aca(void *this,undefined4 param_1)

{
  undefined4 *puVar1;
  
  puVar1 = (undefined4 *)FUN_1c404b65((int)this + 0xc);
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

/* 1c404b0d  FUN_1c404b0d  (analyzer) */
undefined4 __thiscall FUN_1c404b0d(void *this,undefined4 *param_1)

{
  undefined4 uVar1;
  int iVar2;
  void *local_8;
  
  local_8 = this;
  local_8 = (void *)FUN_1c404a6f(param_1);
  do {
    if (local_8 == (void *)0x0) {
      return 1;
    }
    uVar1 = FUN_1c404a72((int *)&local_8);
    iVar2 = FUN_1c404aca(this,uVar1);
  } while (iVar2 != 0);
  return 0;
}

/* 1c404b4d  FUN_1c404b4d  (analyzer) */
void __fastcall FUN_1c404b4d(int param_1)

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

/* 1c404b65  FUN_1c404b65  (analyzer) */
void __fastcall FUN_1c404b65(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 8) != 0) {
    uVar1 = *(undefined4 *)(*(int *)(param_1 + 8) + 4);
    *(int *)(param_1 + 4) = *(int *)(param_1 + 4) + -1;
    *(undefined4 *)(param_1 + 8) = uVar1;
  }
  return;
}

/* 1c404b76  FUN_1c404b76  (analyzer) */
void __fastcall FUN_1c404b76(int param_1)

{
  FUN_1c404cf6(param_1);
  return;
}

/* 1c404b7d  FUN_1c404b7d  (analyzer) */
undefined4 * __fastcall FUN_1c404b7d(undefined4 *param_1)

{
  FUN_1c404bb4(param_1);
  return param_1;
}

/* 1c404b89  FUN_1c404b89  (analyzer) */
undefined4 * __thiscall FUN_1c404b89(void *this,undefined4 *param_1)

{
  FUN_1c404cf6((int)this);
  FUN_1c404c9b(this,param_1);
  return this;
}

/* 1c404ba2  FUN_1c404ba2  (analyzer) */
void * __thiscall FUN_1c404ba2(void *this,undefined4 *param_1)

{
  FUN_1c404b89(this,param_1);
  return this;
}

/* 1c404bb4  FUN_1c404bb4  (analyzer) */
void __fastcall FUN_1c404bb4(undefined4 *param_1)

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

/* 1c404bcb  FUN_1c404bcb  (analyzer) */
undefined4 __fastcall FUN_1c404bcb(char *param_1)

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

/* 1c404bf7  FUN_1c404bf7  (analyzer) */
undefined4 __thiscall FUN_1c404bf7(void *this,char *param_1)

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
LAB_1c404c20:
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
      if (!bVar5) goto LAB_1c404c73;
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
      goto LAB_1c404c73;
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
        if (!bVar5) goto LAB_1c404c73;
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
    if (bVar5) goto LAB_1c404c20;
LAB_1c404c73:
    uVar1 = 0;
  }
  return uVar1;
}

/* 1c404c81  FUN_1c404c81  (analyzer) */
void FUN_1c404c81(LPVOID param_1)

{
  if (param_1 != (LPVOID)0x0) {
    FUN_1c404cf6((int)param_1);
    CoTaskMemFree(param_1);
  }
  return;
}

/* 1c404c9b  FUN_1c404c9b  (analyzer) */
void FUN_1c404c9b(undefined4 *param_1,undefined4 *param_2)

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

/* 1c404cf6  FUN_1c404cf6  (analyzer) */
void FUN_1c404cf6(int param_1)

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

/* 1c404d27  FUN_1c404d27  (analyzer) */
void __fastcall FUN_1c404d27(int *param_1)

{
  int *piVar1;
  
  piVar1 = (int *)*param_1;
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
  }
  return;
}

/* 1c404d34  FUN_1c404d34  (analyzer) */
undefined4 FUN_1c404d34(undefined4 param_1,undefined4 *param_2)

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

/* 1c404d4e  FUN_1c404d4e  (analyzer) */
uint FUN_1c404d4e(int *param_1,undefined4 param_2,int *param_3,undefined4 param_4,int *param_5)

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
    hModule = (HMODULE)FUN_1c404702();
    if ((hModule == (HMODULE)0x0) ||
       (pFVar1 = GetProcAddress(hModule,"LoadRegTypeLib"), pFVar1 == (FARPROC)0x0)) {
LAB_1c404dc2:
      DVar3 = GetLastError();
      return -(uint)(DVar3 != 0) & (DVar3 & 0xffff | 0x80070000);
    }
    iVar2 = (*pFVar1)(&DAT_1c406830,1,0,param_4,&param_3);
    if (iVar2 < 0) {
      pFVar1 = GetProcAddress(hModule,"LoadTypeLib");
      if (pFVar1 == (FARPROC)0x0) goto LAB_1c404dc2;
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

/* 1c404e25  FUN_1c404e25  (analyzer) */
uint FUN_1c404e25(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,int *param_5
                 ,undefined4 param_6)

{
  uint uVar1;
  
  uVar1 = FUN_1c404d4e(param_1,param_2,(int *)0x0,param_5,(int *)&param_5);
  if (-1 < (int)uVar1) {
    uVar1 = (**(code **)(*param_5 + 0x28))(param_5,param_3,param_4,param_6);
    (**(code **)(*param_5 + 8))(param_5);
  }
  return uVar1;
}

/* 1c404e67  FUN_1c404e67  (analyzer) */
int __thiscall FUN_1c404e67(void *this,undefined4 param_1,int param_2)

{
  FUN_1c40471c((void *)((int)this + 4),param_1,param_2);
  *(undefined4 *)((int)this + 0x10) = 0;
  return (int)this;
}

/* 1c404e84  FUN_1c404e84  (analyzer) */
void FUN_1c404e84(int *param_1,char *param_2,undefined4 *param_3)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  bool bVar4;
  
  iVar1 = 0x10;
  bVar4 = true;
  pcVar2 = param_2;
  pcVar3 = &DAT_1c406800;
  do {
    if (iVar1 == 0) break;
    iVar1 = iVar1 + -1;
    bVar4 = *pcVar2 == *pcVar3;
    pcVar2 = pcVar2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (bVar4);
  if (bVar4) {
    FUN_1c4047de(param_1 + -1,param_3);
  }
  else {
    FUN_1c404748(param_1,param_2,param_3);
  }
  return;
}

/* 1c404ebc  FUN_1c404ebc  (function table) */
void FUN_1c404ebc(int param_1,undefined4 *param_2)

{
  FUN_1c404d34(param_1 + 0x10,param_2);
  return;
}

/* 1c404ed0  FUN_1c404ed0  (function table) */
void FUN_1c404ed0(int param_1,int *param_2,undefined4 param_3,int *param_4)

{
  FUN_1c404d4e((int *)(param_1 + 0x10),&DAT_1c406800,param_2,param_3,param_4);
  return;
}

/* 1c404ef1  FUN_1c404ef1  (function table) */
void FUN_1c404ef1(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,int *param_5,
                 undefined4 param_6)

{
  FUN_1c404e25((int *)(param_1 + 0x10),&DAT_1c406800,param_3,param_4,param_5,param_6);
  return;
}

/* 1c404f15  FUN_1c404f15  (function table) */
int FUN_1c404f15(int *param_1,undefined4 param_2,int *param_3,undefined4 param_4,undefined4 param_5,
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

/* 1c404f77  FUN_1c404f77  (analyzer) */
undefined4 * __thiscall
FUN_1c404f77(void *this,undefined4 param_1,int param_2,undefined4 *param_3,int param_4)

{
  FUN_1c404e67((undefined4 *)((int)this + 4),param_1,param_2);
  *(undefined ***)this = &PTR_FUN_1c4066e8;
  *(int *)((int)this + 0x18) = param_4;
  *(undefined4 *)((int)this + 4) = &PTR_FUN_1c4066a0;
  *(undefined ***)((int)this + 8) = &PTR_FUN_1c406690;
  if (param_4 == 0) {
    *param_3 = 0x80004003;
  }
  return this;
}

/* 1c404fbc  FUN_1c404fbc  (function table) */
void * __thiscall FUN_1c404fbc(void *this,byte param_1)

{
  void *pvVar1;
  
  pvVar1 = (void *)((int)this + -8);
  FUN_1c404fe9((-(uint)(pvVar1 != (void *)0x0) & (int)this - 4U) + 4);
  if ((param_1 & 1) != 0) {
    operator_delete(pvVar1);
  }
  return pvVar1;
}

/* 1c404fe9  FUN_1c404fe9  (analyzer) */
void __fastcall FUN_1c404fe9(int param_1)

{
  FUN_1c404d27((int *)(param_1 + 0xc));
  FUN_1c4046db();
  return;
}

/* 1c40500d  FUN_1c40500d  (function table) */
undefined4 FUN_1c40500d(int *param_1,char *param_2,undefined4 *param_3)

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
    pcVar4 = &DAT_1c4067f0;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar5 = *pcVar3 == *pcVar4;
      pcVar3 = pcVar3 + 1;
      pcVar4 = pcVar4 + 1;
    } while (bVar5);
    if (bVar5) {
      uVar1 = FUN_1c4047de(param_1 + -2,param_3);
    }
    else {
      uVar1 = FUN_1c404e84(param_1,param_2,param_3);
    }
  }
  return uVar1;
}

/* 1c405054  FUN_1c405054  (analyzer) */
undefined4 __thiscall FUN_1c405054(void *this,int *param_1)

{
  int *piVar1;
  int iVar2;
  void *local_8;
  
  piVar1 = param_1;
  *param_1 = 0;
  local_8 = this;
  iVar2 = (**(code **)(**(int **)((int)this + 0x18) + 0x18))(*(int **)((int)this + 0x18),&param_1);
  if (-1 < iVar2) {
    iVar2 = (**(code **)*param_1)(param_1,&DAT_1c406800,&local_8);
    (**(code **)(*param_1 + 8))(param_1);
    if (-1 < iVar2) {
      *piVar1 = (int)local_8;
      return 0;
    }
  }
  return 0x80004001;
}

/* 1c4050a5  FUN_1c4050a5  (analyzer) */
undefined4 __thiscall FUN_1c4050a5(void *this,int *param_1)

{
  int *piVar1;
  int iVar2;
  void *local_8;
  
  piVar1 = param_1;
  *param_1 = 0;
  local_8 = this;
  iVar2 = (**(code **)(**(int **)((int)this + 0x18) + 0x18))(*(int **)((int)this + 0x18),&param_1);
  if (-1 < iVar2) {
    iVar2 = (**(code **)*param_1)(param_1,&DAT_1c4067f0,&local_8);
    (**(code **)(*param_1 + 8))(param_1);
    if (-1 < iVar2) {
      *piVar1 = (int)local_8;
      return 0;
    }
  }
  return 0x80004001;
}

/* 1c4050f6  FUN_1c4050f6  (function table) */
int FUN_1c4050f6(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0xc))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405128  FUN_1c405128  (function table) */
int FUN_1c405128(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x10))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c40515a  FUN_1c40515a  (function table) */
int FUN_1c40515a(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x14))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c40518c  FUN_1c40518c  (function table) */
int FUN_1c40518c(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x18))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4051be  FUN_1c4051be  (function table) */
int FUN_1c4051be(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x24))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4051f0  FUN_1c4051f0  (function table) */
int FUN_1c4051f0(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x1c))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405222  FUN_1c405222  (function table) */
int FUN_1c405222(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x20))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405254  FUN_1c405254  (function table) */
int FUN_1c405254(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                undefined4 param_5,undefined4 param_6)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x34))(param_1,param_2,param_3,param_4,param_5,param_6);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405292  FUN_1c405292  (function table) */
int FUN_1c405292(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                undefined4 param_5)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x38))(param_1,param_2,param_3,param_4,param_5);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4052cd  FUN_1c4052cd  (function table) */
int FUN_1c4052cd(int *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x3c))(param_1,param_2,param_3);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405302  FUN_1c405302  (analyzer) */
int __thiscall FUN_1c405302(void *this,undefined *param_1,undefined4 param_2)

{
  int iVar1;
  int *local_8;
  
  local_8 = this;
  iVar1 = FUN_1c4050a5(this,(int *)&local_8);
  if (-1 < iVar1) {
    iVar1 = (*(code *)param_1)(local_8,param_2);
    (**(code **)(*local_8 + 8))(local_8);
  }
  return iVar1;
}

/* 1c405331  FUN_1c405331  (function table) */
int FUN_1c405331(int *param_1,undefined4 param_2)

{
  int iVar1;
  undefined4 unaff_retaddr;
  
  iVar1 = (**(code **)(*param_1 + 0x50))(param_2,0);
  if (iVar1 < 0) {
    iVar1 = FUN_1c405302(param_1,&LAB_1c4058fd,unaff_retaddr);
  }
  else {
    iVar1 = 0;
  }
  return iVar1;
}

/* 1c40535f  FUN_1c40535f  (function table) */
void FUN_1c40535f(void *param_1,undefined4 param_2)

{
  FUN_1c405302(param_1,&LAB_1c4058f4,param_2);
  return;
}

/* 1c405374  FUN_1c405374  (function table) */
void FUN_1c405374(void *param_1,undefined4 param_2)

{
  FUN_1c405302(param_1,&LAB_1c4058e2,param_2);
  return;
}

/* 1c405389  FUN_1c405389  (function table) */
void FUN_1c405389(void *param_1,undefined4 param_2)

{
  FUN_1c405302(param_1,&LAB_1c4058eb,param_2);
  return;
}

/* 1c40539e  FUN_1c40539e  (function table) */
int FUN_1c40539e(int *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x40))(param_1,param_2,param_3);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4053d3  FUN_1c4053d3  (function table) */
int FUN_1c4053d3(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x48))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405405  FUN_1c405405  (function table) */
int FUN_1c405405(int *param_1,double param_2)

{
  int iVar1;
  
  if (param_2 == 0.0) {
    iVar1 = -0x7ff8ffa9;
  }
  else {
    iVar1 = FUN_1c4050a5(param_1,(int *)&param_1);
    if (-1 < iVar1) {
      iVar1 = (**(code **)(*param_1 + 0x44))(param_1,param_2);
      (**(code **)(*param_1 + 8))(param_1);
    }
  }
  return iVar1;
}

/* 1c40544d  FUN_1c40544d  (function table) */
int FUN_1c40544d(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x1c))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405482  FUN_1c405482  (function table) */
int FUN_1c405482(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x24))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4054b7  FUN_1c4054b7  (function table) */
int FUN_1c4054b7(int *param_1,undefined8 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x20))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4054f1  FUN_1c4054f1  (function table) */
int FUN_1c4054f1(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x28))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405526  FUN_1c405526  (function table) */
int FUN_1c405526(int *param_1,undefined8 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x2c))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405560  FUN_1c405560  (function table) */
int FUN_1c405560(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x30))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405595  FUN_1c405595  (function table) */
int FUN_1c405595(int *param_1,undefined8 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x34))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4055cf  FUN_1c4055cf  (function table) */
int FUN_1c4055cf(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x3c))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405604  FUN_1c405604  (function table) */
int FUN_1c405604(int *param_1,double param_2)

{
  int iVar1;
  
  if (param_2 == 0.0) {
    iVar1 = -0x7ff8ffa9;
  }
  else {
    iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
    if (-1 < iVar1) {
      iVar1 = (**(code **)(*param_1 + 0x38))(param_1,param_2);
      (**(code **)(*param_1 + 8))(param_1);
    }
  }
  return iVar1;
}

/* 1c40564f  FUN_1c40564f  (function table) */
int FUN_1c40564f(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x40))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c405684  FUN_1c405684  (function table) */
int FUN_1c405684(int *param_1,undefined4 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1c405054(param_1 + -1,(int *)&param_1);
  if (-1 < iVar1) {
    iVar1 = (**(code **)(*param_1 + 0x44))(param_1,param_2);
    (**(code **)(*param_1 + 8))(param_1);
  }
  return iVar1;
}

/* 1c4056b9  FUN_1c4056b9  (analyzer) */
undefined4 * __thiscall
FUN_1c4056b9(void *this,undefined4 param_1,int param_2,undefined4 *param_3,int param_4)

{
  FUN_1c404f77(this,param_1,param_2,param_3,param_4);
  InitializeCriticalSection((LPCRITICAL_SECTION)((int)this + 0x1c));
  *(undefined4 *)((int)this + 0x48) = 1;
  *(undefined4 *)((int)this + 0x38) = 0;
  *(undefined4 *)((int)this + 0x40) = 0;
  *(undefined4 *)((int)this + 0x3c) = 0;
  *(undefined4 *)((int)this + 0x44) = 0;
  *(undefined ***)this = &PTR_FUN_1c406798;
  *(undefined ***)((int)this + 4) = &PTR_FUN_1c406750;
  *(undefined ***)((int)this + 8) = &PTR_FUN_1c406740;
  return this;
}

/* 1c40570a  FUN_1c40570a  (function table) */
int __thiscall FUN_1c40570a(void *this,byte param_1)

{
  FUN_1c40572a((int)this);
  if ((param_1 & 1) != 0) {
    operator_delete((void *)((int)this + -8));
  }
  return (int)this + -8;
}

/* 1c40572a  FUN_1c40572a  (analyzer) */
void __fastcall FUN_1c40572a(int param_1)

{
  DeleteCriticalSection((LPCRITICAL_SECTION)(param_1 + 0x14));
  FUN_1c404fe9((-(uint)(param_1 != 8) & param_1 - 4U) + 4);
  return;
}

/* 1c40574d  FUN_1c40574d  (analyzer) */
int __thiscall FUN_1c40574d(void *this,int *param_1)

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

/* 1c4057b0  FUN_1c4057b0  (function table) */
void FUN_1c4057b0(int param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)**(undefined4 **)(param_1 + 0xc))(*(undefined4 **)(param_1 + 0xc),param_2,param_3);
  return;
}

/* 1c4057c7  FUN_1c4057c7  (function table) */
void FUN_1c4057c7(int param_1)

{
  (**(code **)(**(int **)(param_1 + 0xc) + 4))(*(int **)(param_1 + 0xc));
  return;
}

/* 1c4057d7  FUN_1c4057d7  (function table) */
int __thiscall FUN_1c4057d7(void *this,undefined4 param_1,int param_2)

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
                       *(undefined4 *)((int)this + 0x3c),&DAT_1c406870);
    if ((param_2 != 0) && (-1 < iVar1)) {
      iVar1 = (**(code **)(*(int *)this + 0x34))
                        (this,param_2,0,*(undefined4 *)((int)this + 0x40),
                         *(undefined4 *)((int)this + 0x44),&DAT_1c406870);
    }
    LeaveCriticalSection(lpCriticalSection);
  }
  return iVar1;
}

/* 1c40584a  FUN_1c40584a  (function table) */
void FUN_1c40584a(int param_1)

{
  (**(code **)(**(int **)(param_1 + 0xc) + 8))(*(int **)(param_1 + 0xc));
  return;
}

/* 1c40585a  FUN_1c40585a  (function table) */
undefined4 FUN_1c40585a(void)

{
  return 0x80004005;
}

/* 1c405862  FUN_1c405862  (analyzer) */
undefined4 __fastcall FUN_1c405862(int param_1)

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

/* 1c405891  FUN_1c405891  (analyzer) */
int __fastcall FUN_1c405891(int *param_1)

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

/* 1c405906  FUN_1c405906  (function table) */
void FUN_1c405906(int param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1c4057b0(param_1 + -4,param_2,param_3);
  return;
}

/* 1c405910  FUN_1c405910  (function table) */
void FUN_1c405910(int param_1)

{
  FUN_1c4057c7(param_1 + -4);
  return;
}

/* 1c40591a  FUN_1c40591a  (function table) */
void FUN_1c40591a(int param_1)

{
  FUN_1c40584a(param_1 + -4);
  return;
}

/* 1c405924  operator_delete  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1c40592a  operator_new  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1c405940  purecall  (function table) */
/* Forwarding thunk. See assembly. */

/* 1c405950  __alldiv  (analyzer) */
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

/* 1c405b50  Unwind@1c405b50  (analyzer) */
void Unwind_1c405b50(void)

{
  int unaff_EBP;
  
  operator_delete(*(void **)(unaff_EBP + -0x10));
  return;
}

/* 1c405b70  Unwind@1c405b70  (analyzer) */
void Unwind_1c405b70(void)

{
  int unaff_EBP;
  
  FUN_1c40371a(*(int **)(unaff_EBP + -0x10));
  return;
}

/* 1c405b90  Unwind@1c405b90  (analyzer) */
void Unwind_1c405b90(void)

{
  int unaff_EBP;
  
  FUN_1c4013c0((undefined4 *)(unaff_EBP + -0x10));
  return;
}
