/* ss3dlego.ocx | Viewer host and Visual Basic communication
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 10001000  FUN_10001000  (function table) */
void FUN_10001000(int param_1)

{
  CCmdTarget::ExternalAddRef((CCmdTarget *)(param_1 + -0x2a8));
  return;
}

/* 10001020  FUN_10001020  (function table) */
void FUN_10001020(int param_1)

{
  CCmdTarget::ExternalRelease((CCmdTarget *)(param_1 + -0x2a8));
  return;
}

/* 10001040  FUN_10001040  (function table) */
void FUN_10001040(int param_1,void *param_2,void **param_3)

{
  CCmdTarget::ExternalQueryInterface((CCmdTarget *)(param_1 + -0x2a8),param_2,param_3);
  return;
}

/* 10001060  FUN_10001060  (function table) */
bool FUN_10001060(int param_1)

{
  return *(int *)(param_1 + -0x9c) != 0;
}

/* 10001080  FUN_10001080  (function table) */
CString * FUN_10001080(int param_1,CString *param_2)

{
  CString::CString(param_2,(CString *)(param_1 + -0x68));
  return param_2;
}

/* 100010b0  FUN_100010b0  (function table) */
void FUN_100010b0(int param_1,CString *param_2)

{
  CString::operator=((CString *)(param_1 + -0x68),param_2);
  RestartViewer((COleControl *)(param_1 + -0x2a8));
  return;
}

/* 100010e0  FUN_100010e0  (function table) */
void FUN_100010e0(int param_1,char *param_2)

{
  CWnd *this;
  int iVar1;
  int iVar2;
  ulong uVar3;
  HGLOBAL hMem;
  ulong *puVar4;
  CString *this_00;
  CFile local_1c [16];
  void *pvStack_c;
  undefined1 *local_8;
  undefined4 local_4;
  
  iVar1 = param_1;
  local_4 = 0xffffffff;
  local_8 = &LAB_10006a10;
  pvStack_c = ExceptionList;
  this = (CWnd *)(param_1 + -0x2a8);
  ExceptionList = &pvStack_c;
  CFile::CFile(local_1c);
  local_4 = 0;
  iVar2 = CFile::Open(local_1c,*(char **)(iVar1 + -0x68),0,(CFileException *)0x0);
  if (iVar2 == 0) {
    CString::CString((CString *)&param_1);
    local_4 = CONCAT31(local_4._1_3_,1);
    CString::Format(this_00,(char *)&param_1);
    CWnd::MessageBoxA(this,param_2,(char *)0x0,0);
    CString::~CString((CString *)&param_2);
  }
  else {
    uVar3 = CFile::GetLength(local_1c);
    hMem = GlobalAlloc(0x42,uVar3 + 4);
    *(HGLOBAL *)(iVar1 + -0x9c) = hMem;
    if (hMem == (HGLOBAL)0x0) {
      CWnd::MessageBoxA(this,s_Out_of_memory_during_embed_1000b030,(char *)0x0,0);
    }
    else {
      puVar4 = GlobalLock(hMem);
      *puVar4 = uVar3;
      CFile::Read(local_1c,puVar4 + 1,uVar3);
      GlobalUnlock(*(HGLOBAL *)(iVar1 + -0x9c));
    }
    CFile::Close(local_1c);
  }
  local_4 = 0xffffffff;
  CFile::~CFile(local_1c);
  ExceptionList = pvStack_c;
  return;
}

/* 10001200  FUN_10001200  (function table) */
void FUN_10001200(int param_1)

{
  COleControl::BoundPropertyChanged((COleControl *)(param_1 + -0x2a8),-1);
  return;
}

/* 10001220  FUN_10001220  (analyzer) */
void __fastcall FUN_10001220(undefined4 *param_1)

{
  param_1[1] = 0;
  *param_1 = &PTR_FUN_10008670;
  return;
}

/* 10001230  FUN_10001230  (analyzer) */
void __fastcall FUN_10001230(undefined4 *param_1)

{
  *param_1 = &PTR_FUN_10008670;
  if ((int *)param_1[1] != (int *)0x0) {
    (**(code **)(*(int *)param_1[1] + 0x4c))();
    if ((int *)param_1[1] != (int *)0x0) {
      (**(code **)(*(int *)param_1[1] + 4))(1);
    }
  }
  return;
}

/* 10001260  FUN_10001260  (function table) */
void __thiscall FUN_10001260(void *this,undefined4 param_1)

{
  *(undefined4 *)((int)this + 4) = param_1;
  return;
}

/* 10001270  FUN_10001270  (function table) */
void FUN_10001270(void)

{
  return;
}

/* 10001280  FUN_10001280  (function table) */
void __fastcall FUN_10001280(int *param_1)

{
  if ((int *)param_1[1] != (int *)0x0) {
    (**(code **)(*(int *)param_1[1] + 0x4c))();
    if ((int *)param_1[1] != (int *)0x0) {
      (**(code **)(*(int *)param_1[1] + 4))(1);
    }
    param_1[1] = 0;
  }
  (**(code **)(*param_1 + 0x14))();
  return;
}

/* 100012b0  FUN_100012b0  (function table) */
void FUN_100012b0(void)

{
  return;
}

/* 100012c0  FUN_100012c0  (analyzer) */
undefined4 * __fastcall FUN_100012c0(undefined4 *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006a28;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  FUN_10001220(param_1);
  local_4 = 0;
  CString::CString((CString *)(param_1 + 2));
  param_1[3] = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  param_1[6] = 0;
  *param_1 = &PTR_FUN_10008690;
  ExceptionList = local_c;
  return param_1;
}

/* 10001320  FUN_10001320  (analyzer) */
void __fastcall FUN_10001320(undefined4 *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  puStack_8 = &LAB_10006a48;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  *param_1 = &PTR_FUN_10008690;
  local_4 = 0;
  CString::~CString((CString *)(param_1 + 2));
  local_4 = 0xffffffff;
  FUN_10001230(param_1);
  ExceptionList = local_c;
  return;
}

/* 10001370  FUN_10001370  (function table) */
undefined4 __thiscall FUN_10001370(void *this,CString *param_1)

{
  CString::operator=((CString *)((int)this + 8),param_1);
  return 1;
}

/* 10001390  FUN_10001390  (function table) */
undefined4 __thiscall FUN_10001390(void *this,undefined4 param_1)

{
  *(undefined4 *)((int)this + 0xc) = param_1;
  return 0;
}

/* 100013a0  FUN_100013a0  (function table) */
void __fastcall FUN_100013a0(int param_1)

{
  *(undefined4 *)(param_1 + 0x14) = 1;
  return;
}

/* 100013b0  FUN_100013b0  (function table) */
void __fastcall FUN_100013b0(int *param_1)

{
  param_1[6] = -2;
  FUN_10001280(param_1);
  return;
}

/* 100013c0  FUN_100013c0  (function table) */
void __fastcall FUN_100013c0(int param_1)

{
  *(undefined4 *)(param_1 + 0xc) = 0;
  *(undefined4 *)(param_1 + 0x10) = 0;
  return;
}

/* 100013d0  FUN_100013d0  (analyzer) */
uint __thiscall FUN_100013d0(void *this,uint param_1)

{
  uint uVar1;
  uint uVar2;
  LPCVOID pvVar3;
  HANDLE unaff_EBX;
  uint uVar4;
  
  uVar1 = param_1;
  uVar2 = *(int *)((int)this + 0xc) - *(int *)((int)this + 0x10);
  uVar4 = param_1;
  if (uVar2 <= param_1) {
    uVar4 = uVar2;
  }
  if (uVar4 != 0) {
    pvVar3 = (LPCVOID)FUN_100014b0(this,param_1,&param_1);
    (**(code **)(**(int **)((int)this + 4) + 0x3c))(pvVar3,uVar1);
    *(uint *)((int)this + 0x10) = *(int *)((int)this + 0x10) + uVar4;
    FUN_10001500(unaff_EBX,pvVar3);
    return uVar4;
  }
  if (*(int *)((int)this + 0x18) == -2) {
    return 0xfffffffe;
  }
  if ((*(int *)((int)this + 0x14) == 0) && (uVar2 == 0)) {
    return 0xffffffff;
  }
  return 0;
}

/* 10001460  FUN_10001460  (analyzer) */
int __fastcall FUN_10001460(int param_1)

{
  int iVar1;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  if (*(int *)(param_1 + 0xc) != *(int *)(param_1 + 0x10)) {
    (**(code **)(**(int **)(param_1 + 4) + 0x3c))(&local_4);
    *(int *)(param_1 + 0x10) = *(int *)(param_1 + 0x10) + 1;
    return 1;
  }
  iVar1 = -2;
  if (*(int *)(param_1 + 0x18) != -2) {
    iVar1 = (*(int *)(param_1 + 0x14) != 0) - 1;
  }
  return iVar1;
}

/* 100014b0  FUN_100014b0  (analyzer) */
void __thiscall FUN_100014b0(void *this,DWORD param_1,undefined4 *param_2)

{
  HANDLE hFileMappingObject;
  CHAR local_14 [20];
  
  wsprintfA(local_14,s_URLRead__lx_1000b074,this);
  hFileMappingObject =
       CreateFileMappingA((HANDLE)0xffffffff,(LPSECURITY_ATTRIBUTES)0x0,4,0,param_1,local_14);
  *param_2 = hFileMappingObject;
  MapViewOfFile(hFileMappingObject,0xf001f,0,0,param_1);
  return;
}

/* 10001500  FUN_10001500  (analyzer) */
void FUN_10001500(HANDLE param_1,LPCVOID param_2)

{
  UnmapViewOfFile(param_2);
  CloseHandle(param_1);
  return;
}

/* 10001520  FUN_10001520  (analyzer) */
CAsyncMonikerFile * __thiscall FUN_10001520(void *this,undefined4 *param_1)

{
  void *pvStack_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006a68;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  CAsyncMonikerFile::CAsyncMonikerFile(this);
  local_4 = 0;
  *(undefined4 *)((int)this + 0x2c) = 0;
  *(undefined4 **)((int)this + 0x30) = param_1;
  *(undefined ***)this = &PTR_GetRuntimeClass_100086b0;
  (**(code **)*param_1)(this);
  ExceptionList = this;
  return this;
}

/* 10001580  FUN_10001580  (function table) */
CAsyncMonikerFile * __thiscall FUN_10001580(void *this,byte param_1)

{
  FUN_100015a0(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 100015a0  FUN_100015a0  (analyzer) */
void __fastcall FUN_100015a0(CAsyncMonikerFile *param_1)

{
  *(undefined ***)param_1 = &PTR_GetRuntimeClass_100086b0;
  CAsyncMonikerFile::~CAsyncMonikerFile(param_1);
  return;
}

/* 100015b0  FUN_100015b0  (function table) */
void __thiscall FUN_100015b0(void *this,undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(**(int **)((int)this + 0x30) + 0x1c))(param_3,param_1,param_2);
  return;
}

/* 100015d0  OnWorldDataAvailable  (inferred) */
void __thiscall OnWorldDataAvailable(void *this,uint param_1)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  
  iVar1 = (**(code **)(**(int **)((int)this + 0x30) + 0xc))(param_1);
  if (iVar1 != 0) {
    uVar3 = *(uint *)((int)this + 0x2c);
    while (uVar3 < param_1) {
      uVar3 = param_1 - uVar3;
      if (0x3fff < uVar3) {
        uVar3 = 0x4000;
      }
      uVar2 = (**(code **)(**(int **)((int)this + 0x30) + 0xc))(param_1);
      if (uVar2 <= uVar3) {
        uVar3 = (**(code **)(**(int **)((int)this + 0x30) + 0xc))(param_1);
      }
      iVar1 = (**(code **)(*(int *)this + 0x3c))(&DAT_1000b7e8,uVar3);
      *(int *)((int)this + 0x2c) = *(int *)((int)this + 0x2c) + iVar1;
      (**(code **)(**(int **)((int)this + 0x30) + 8))(&DAT_1000b7e8,iVar1);
      uVar3 = *(uint *)((int)this + 0x2c);
    }
  }
  if ((param_1 & 4) != 0) {
    (**(code **)(**(int **)((int)this + 0x30) + 0x10))();
  }
  return;
}

/* 10001660  OnWorldBindingStopped  (inferred) */
void __thiscall OnWorldBindingStopped(void *this,int param_1)

{
  if (param_1 < 0) {
    (**(code **)(**(int **)((int)this + 0x30) + 0x18))();
  }
  return;
}

/* 10001680  FUN_10001680  (analyzer) */
void FUN_10001680(undefined1 param_1)

{
  int iVar1;
  uint uVar2;
  int extraout_ECX;
  void *in_stack_00010004;
  char *in_stack_00010014;
  undefined1 uVar3;
  CFile aCStack_9 [9];
  
  uVar3 = SUB41(ExceptionList,0);
  ExceptionList = aCStack_9 + -3;
  FUN_100066d0(uVar3);
  CFile::CFile(aCStack_9 + -3);
  iVar1 = CFile::Open(aCStack_9 + -3,in_stack_00010014,0,(CFileException *)0x0);
  if (iVar1 == 0) {
    (**(code **)(**(int **)(extraout_ECX + 0x30) + 0x18))();
    CFile::~CFile(aCStack_9 + -3);
  }
  else {
    do {
      uVar2 = CFile::Read(aCStack_9 + -3,&param_1,0x10000);
      (**(code **)(**(int **)(extraout_ECX + 0x30) + 8))(&param_1,uVar2);
    } while (uVar2 == 0x10000);
    (**(code **)(**(int **)(extraout_ECX + 0x30) + 0x10))();
    CFile::~CFile(aCStack_9 + -3);
  }
  ExceptionList = in_stack_00010004;
  return;
}

/* 10001750  FUN_10001750  (function table) */
void FUN_10001750(void)

{
  return;
}

/* 10001760  FUN_10001760  (function table) */
void FUN_10001760(void)

{
  return;
}

/* 10001770  FUN_10001770  (function table) */
void __thiscall FUN_10001770(void *this,char *param_1)

{
  CString::operator=((CString *)((int)this + 0xc),param_1);
  return;
}

/* 10001780  FUN_10001780  (analyzer) */
void FUN_10001780(void *param_1)

{
  operator_delete(param_1);
  return;
}

/* 10001790  FUN_10001790  (analyzer) */
void __cdecl FUN_10001790(uint param_1,double *param_2,double *param_3,double *param_4)

{
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  FUN_10001980(param_1,(double *)&local_8,(double *)&local_10,(double *)&local_18);
  FUN_10001820((double)CONCAT44(local_4,local_8),(double)CONCAT44(local_c,local_10),
               (double)CONCAT44(local_14,local_18),param_2,param_3,param_4);
  return;
}

/* 100017f0  FUN_100017f0  (analyzer) */
void __cdecl FUN_100017f0(double *param_1,double *param_2,double *param_3)

{
  DWORD DVar1;
  
  DVar1 = GetSysColor(0xf);
  FUN_10001790(DVar1,param_1,param_2,param_3);
  return;
}

/* 10001820  FUN_10001820  (analyzer) */
void __cdecl
FUN_10001820(double param_1,double param_2,double param_3,double *param_4,double *param_5,
            double *param_6)

{
  double dVar1;
  double dVar2;
  
  if (param_2 <= param_3) {
    dVar1 = param_3;
  }
  else {
    dVar1 = param_2;
  }
  if (param_1 <= dVar1) {
    dVar1 = param_2;
    if (param_2 <= param_3) {
      dVar1 = param_3;
    }
  }
  else {
    dVar1 = param_1;
  }
  if (param_3 <= param_2) {
    dVar2 = param_3;
  }
  else {
    dVar2 = param_2;
  }
  if (dVar2 <= param_1) {
    if (param_3 <= param_2) {
      dVar2 = param_3;
    }
    else {
      dVar2 = param_2;
    }
  }
  else {
    dVar2 = param_1;
  }
  *param_6 = dVar1;
  if (dVar1 == 0.0) {
    *(undefined4 *)param_5 = 0;
    *(undefined4 *)((int)param_5 + 4) = 0;
  }
  else {
    *param_5 = (dVar1 - dVar2) / dVar1;
  }
  if (*param_5 == 0.0) {
    *(undefined4 *)param_4 = 0;
    *(undefined4 *)((int)param_4 + 4) = 0;
    return;
  }
  dVar2 = dVar1 - dVar2;
  if (param_1 == dVar1) {
    *param_4 = (param_2 - param_3) / dVar2;
  }
  else {
    if (param_2 == dVar1) {
      dVar1 = (param_3 - param_1) / dVar2 - -2.0;
    }
    else {
      if (param_3 != dVar1) goto LAB_1000194e;
      dVar1 = (param_1 - param_2) / dVar2 - -4.0;
    }
    *param_4 = dVar1;
  }
LAB_1000194e:
  dVar1 = *param_4 * 60.0;
  *param_4 = dVar1;
  if (dVar1 < 0.0) {
    *param_4 = dVar1 - -360.0;
    return;
  }
  return;
}

/* 10001980  FUN_10001980  (analyzer) */
void __cdecl FUN_10001980(uint param_1,double *param_2,double *param_3,double *param_4)

{
  *param_2 = (double)(param_1 & 0xff) * 0.00392156862745098;
  *param_3 = (double)(param_1 >> 8 & 0xff) * 0.00392156862745098;
  *param_4 = (double)(param_1 >> 0x10 & 0xff) * 0.00392156862745098;
  return;
}

/* 100019f0  FUN_100019f0  (analyzer) */
HWND __cdecl FUN_100019f0(HWND param_1)

{
  HWND hWnd;
  HWND pHVar1;
  
  pHVar1 = param_1;
  while (hWnd = param_1, hWnd != (HWND)0x0) {
    param_1 = GetParent(hWnd);
    pHVar1 = hWnd;
  }
  return pHVar1;
}

/* 10001a10  FUN_10001a10  (analyzer) */
CString * __cdecl FUN_10001a10(CString *param_1,CString *param_2)

{
  int iVar1;
  CString *pCVar2;
  void *local_10;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006abf;
  local_c = ExceptionList;
  local_10 = (void *)0x0;
  ExceptionList = &local_c;
  CString::CString((CString *)&param_2,param_2);
  local_4 = 1;
  iVar1 = CString::ReverseFind((CString *)&param_2,'/');
  if (iVar1 == 0) {
    iVar1 = CString::ReverseFind((CString *)&param_2,'\\');
    pCVar2 = param_1;
    if (iVar1 == 0) {
      CString::CString(param_1,&DAT_1000f86c);
      local_10 = (void *)0x1;
      goto LAB_10001a94;
    }
  }
  pCVar2 = param_1;
  CString::Left((CString *)&param_2,(int)param_1);
LAB_10001a94:
  puStack_8 = (undefined1 *)((uint)puStack_8 & 0xffffff00);
  CString::~CString((CString *)&param_1);
  ExceptionList = local_10;
  return pCVar2;
}

/* 10001ac0  FUN_10001ac0  (function table) */
COleControl * FUN_10001ac0(void)

{
  COleControl *pCVar1;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006ada;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  pCVar1 = operator_new(0x2b0);
  local_4 = 0;
  if (pCVar1 == (COleControl *)0x0) {
    ExceptionList = local_c;
    return (COleControl *)0x0;
  }
  pCVar1 = FUN_10001e40(pCVar1);
  ExceptionList = local_c;
  return pCVar1;
}

/* 10001b20  FUN_10001b20  (function table) */
undefined * FUN_10001b20(void)

{
  return classCOleControl_exref;
}

/* 10001b30  FUN_10001b30  (function table) */
undefined ** FUN_10001b30(void)

{
  return &PTR_s_CVRTCtrl_100087a0;
}

/* 10001b40  FUN_10001b40  (function table) */
undefined * FUN_10001b40(void)

{
  return messageMap_exref;
}

/* 10001b50  FUN_10001b50  (function table) */
undefined ** FUN_10001b50(void)

{
  return &PTR_FUN_100087b8;
}

/* 10001b60  FUN_10001b60  (function table) */
undefined * FUN_10001b60(void)

{
  return dispatchMap_exref;
}

/* 10001b70  FUN_10001b70  (function table) */
undefined ** FUN_10001b70(void)

{
  return &PTR_FUN_10008a00;
}

/* 10001b80  FUN_10001b80  (function table) */
undefined * FUN_10001b80(void)

{
  return &DAT_1000f860;
}

/* 10001b90  thunk_FUN_10001ba0  (function table) */
/* Forwarding thunk. See assembly. */

/* 10001ba0  FUN_10001ba0  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_10001ba0(void)

{
  _DAT_1000f864 = &DAT_10008d90;
  _DAT_1000f860 = eventMap_exref;
  _DAT_1000f868 = &DAT_1000b090;
  return;
}

/* 10001bc0  FUN_10001bc0  (function table) */
undefined * FUN_10001bc0(void)

{
  return interfaceMap_exref;
}

/* 10001bd0  FUN_10001bd0  (function table) */
undefined ** FUN_10001bd0(void)

{
  return &PTR_FUN_10008e10;
}

/* 10001be0  FUN_10001be0  (function table) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined * FUN_10001be0(int *param_1)

{
  if (DAT_1000b094 == -1) {
    _DAT_1000f7f0 = 0xcc0772d4;
    _DAT_1000f7f4 = 0x11d1cafc;
    _DAT_1000f7f8 = 0xa000d5a9;
    _DAT_1000f7fc = 0x3c44a24;
    _DAT_1000f800 = 0xcc0772d6;
    _DAT_1000f804 = 0x11d1cafc;
    _DAT_1000f808 = 0xa000d5a9;
    DAT_1000b094 = 2;
    _DAT_1000f80c = 0x3c44a24;
  }
  *param_1 = DAT_1000b094;
  return &DAT_1000f7f0;
}

/* 10001c70  FUN_10001c70  (function table) */
void FUN_10001c70(void)

{
  FUN_10001c80();
  FUN_10001cd0();
  return;
}

/* 10001c80  FUN_10001c80  (analyzer) */
void FUN_10001c80(void)

{
  FUN_10001ca0(&DAT_1000f810,(_GUID *)&DAT_10008e48,(CRuntimeClass *)&PTR_s_CVRTCtrl_100087a0,0,
               "Superscape Lego 3D Control");
  return;
}

/* 10001ca0  FUN_10001ca0  (analyzer) */
COleObjectFactory * __thiscall
FUN_10001ca0(void *this,_GUID *param_1,CRuntimeClass *param_2,int param_3,char *param_4)

{
  COleObjectFactory::COleObjectFactory(this,param_1,param_2,param_3,param_4);
  *(undefined ***)this = &PTR_GetRuntimeClass_10008e98;
  return this;
}

/* 10001cd0  FUN_10001cd0  (analyzer) */
void FUN_10001cd0(void)

{
  FUN_10006730(FUN_10001ce0);
  return;
}

/* 10001ce0  FUN_10001ce0  (code operand) */
void FUN_10001ce0(void)

{
  if ((DAT_1000f7e8 & 1) == 0) {
    DAT_1000f7e8 = DAT_1000f7e8 | 1;
    FUN_100053d0((COleObjectFactory *)&DAT_1000f810);
    return;
  }
  return;
}

/* 10001d00  FUN_10001d00  (function table) */
undefined4 FUN_10001d00(undefined4 *param_1)

{
  *param_1 = 0xcc0772d3;
  param_1[1] = 0x11d1cafc;
  param_1[2] = 0xa000d5a9;
  param_1[3] = 0x3c44a24;
  return 0;
}

/* 10001d30  FUN_10001d30  (function table) */
undefined4 FUN_10001d30(void)

{
  return 1;
}

/* 10001d40  FUN_10001d40  (function table) */
void FUN_10001d40(LCID param_1,ITypeLib **param_2)

{
  LoadRegTypeLib((GUID *)&DAT_10009198,1,0,param_1,param_2);
  return;
}

/* 10001d70  FUN_10001d70  (function table) */
CTypeLibCache * __fastcall FUN_10001d70(int param_1)

{
  CTypeLibCache *pCVar1;
  AFX_MODULE_STATE *local_10;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006af8;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  local_10 = (AFX_MODULE_STATE *)param_1;
  local_10 = AfxSetModuleState(*(AFX_MODULE_STATE **)(param_1 + 0x1c));
  local_4 = 0;
  pCVar1 = AfxGetTypeLibCache((_GUID *)&DAT_10009198);
  local_4 = 0xffffffff;
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&local_10);
  ExceptionList = local_c;
  return pCVar1;
}

/* 10001dd0  FUN_10001dd0  (function table) */
undefined4 FUN_10001dd0(void)

{
  return 0x20191;
}

/* 10001de0  FUN_10001de0  (function table) */
void __thiscall FUN_10001de0(void *this,int param_1)

{
  AFX_MODULE_STATE *pAVar1;
  
  if (param_1 == 0) {
    AfxOleUnregisterClass((_GUID *)((int)this + 0x28),*(char **)((int)this + 0x40));
    return;
  }
  pAVar1 = AfxGetModuleState();
  AfxOleRegisterControlClass
            (*(HINSTANCE__ **)(pAVar1 + 8),(_GUID *)((int)this + 0x28),*(char **)((int)this + 0x40),
             1,0xc9,2,0x20191,(_GUID *)&DAT_10009198,1,0);
  return;
}

/* 10001e40  FUN_10001e40  (analyzer) */
COleControl * __fastcall FUN_10001e40(COleControl *param_1)

{
  COleControl *pCVar1;
  COleControl *pCVar2;
  float10 fVar3;
  float10 fVar4;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006b42;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  COleControl::COleControl(param_1);
  local_4 = 0;
  FUN_10004330((undefined4 *)(param_1 + 0x1c0));
  local_4._0_1_ = 1;
  *(undefined4 *)(param_1 + 0x1e0) = 0;
  *(undefined4 *)(param_1 + 0x1e4) = 0;
  CObList::CObList((CObList *)(param_1 + 0x1ec),10);
  local_4._0_1_ = 2;
  *(undefined4 *)(param_1 + 0x208) = 0;
  *(undefined4 *)(param_1 + 0x20c) = 0;
  *(undefined4 *)(param_1 + 0x210) = 0;
  *(undefined4 *)(param_1 + 0x214) = 0;
  *(undefined2 *)(param_1 + 0x230) = 0;
  *(undefined2 *)(param_1 + 0x232) = 0;
  *(undefined4 *)(param_1 + 0x234) = 0;
  *(undefined4 *)(param_1 + 0x238) = 0;
  *(undefined4 *)(param_1 + 0x23c) = 0;
  CString::CString((CString *)(param_1 + 0x240));
  *(undefined2 *)(param_1 + 0x244) = 0;
  *(undefined ***)(param_1 + 0x2a8) = &PTR_FUN_10009108;
  local_4 = CONCAT31(local_4._1_3_,3);
  *(undefined ***)param_1 = &PTR_FUN_10008f10;
  *(undefined4 *)(param_1 + 0xc0) = 1;
  COleControl::InitializeIIDs(param_1,(_GUID *)&DAT_10008e58,(_GUID *)&DAT_10008e68);
  COleControl::SetInitialSize(param_1,400,400);
  FUN_10004400(param_1 + 0x1c0,param_1);
  pCVar1 = param_1 + 600;
  pCVar2 = param_1 + 0x250;
  FUN_100017f0((double *)(param_1 + 0x248),(double *)pCVar2,(double *)pCVar1);
  if ((float10)*(double *)pCVar2 != (float10)0.0) {
    fVar3 = (float10)log2((float10)0.2);
    fVar4 = (float10)log2((float10)*(double *)pCVar2);
    *(double *)pCVar2 =
         (double)(((float10)0.6931471805599453 * fVar3) / ((float10)0.6931471805599453 * fVar4));
  }
  if ((float10)*(double *)pCVar1 != (float10)0.0) {
    fVar3 = (float10)log2((float10)0.8);
    fVar4 = (float10)log2((float10)*(double *)pCVar1);
    *(double *)pCVar1 =
         (double)(((float10)0.6931471805599453 * fVar3) / ((float10)0.6931471805599453 * fVar4));
  }
  *(undefined4 *)(param_1 + 0x260) = 0;
  *(undefined4 *)(param_1 + 0x268) = 0;
  *(undefined4 *)(param_1 + 0x270) = 0;
  *(undefined4 *)(param_1 + 0x264) = 0x406e0000;
  *(undefined4 *)(param_1 + 0x26c) = 0x3ff00000;
  *(undefined4 *)(param_1 + 0x274) = 0x40200000;
  ExceptionList = local_c;
  return param_1;
}

/* 10001ff0  FUN_10001ff0  (function table) */
COleControl * __thiscall FUN_10001ff0(void *this,byte param_1)

{
  FUN_10002010(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 10002010  FUN_10002010  (analyzer) */
void __fastcall FUN_10002010(COleControl *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  int local_4;
  
  puStack_8 = &LAB_10006b82;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  *(undefined ***)param_1 = &PTR_FUN_10008f10;
  local_4 = 3;
  StopViewerProcess(param_1);
  local_4._0_1_ = 2;
  CString::~CString((CString *)(param_1 + 0x240));
  local_4._0_1_ = 1;
  CObList::~CObList((CObList *)(param_1 + 0x1ec));
  local_4 = (uint)local_4._1_3_ << 8;
  FUN_10004390((undefined4 *)(param_1 + 0x1c0));
  local_4 = 0xffffffff;
  COleControl::~COleControl(param_1);
  ExceptionList = local_c;
  return;
}

/* 10002090  FUN_10002090  (function table) */
void __thiscall FUN_10002090(void *this,CDC *param_1)

{
  long lVar1;
  ulong uVar2;
  HINSTANCE__ *hInstance;
  HBITMAP pHVar3;
  int iVar4;
  HDC pHVar5;
  CGdiObject *pCVar6;
  void *pvVar7;
  CString *this_00;
  LPCSTR unaff_EBX;
  int iVar8;
  LPCSTR unaff_EBP;
  int iVar9;
  undefined1 uStack00000000;
  LPCSTR lpBitmapName;
  HPALETTE__ *pHVar10;
  undefined1 auStack_30 [8];
  uint uStack_28;
  CDC aCStack_24 [4];
  HDC__ *pHStack_20;
  void *local_c;
  undefined1 *puStack_8;
  int iStack_4;
  
  iStack_4 = 0xffffffff;
  puStack_8 = &LAB_10006bb0;
  local_c = ExceptionList;
  if (*(HWND *)((int)this + 0x1e0) == (HWND)0x0) {
    ExceptionList = &local_c;
    auStack_30._4_4_ = COleControl::AmbientUserMode(this);
    if ((((LPCSTR)auStack_30._4_4_ != (LPCSTR)0x0) &&
        (lVar1 = COleControl::GetReadyState(this), lVar1 == 4)) &&
       (*(int *)((int)this + 0x208) == 0)) {
      ExceptionList = local_c;
      return;
    }
    pHVar10 = (HPALETTE__ *)0x0;
    iVar9 = *(int *)param_1;
    uVar2 = COleControl::AmbientBackColor(this);
    uVar2 = COleControl::TranslateColor(this,uVar2,pHVar10);
    (**(code **)(iVar9 + 0x34))(uVar2);
    iVar9 = *(int *)param_1;
    pHVar10 = (HPALETTE__ *)0x0;
    uVar2 = COleControl::AmbientForeColor(this);
    uVar2 = COleControl::TranslateColor(this,uVar2,pHVar10);
    (**(code **)(iVar9 + 0x38))(uVar2);
    iVar9 = _uStack00000000[3];
    iVar8 = _uStack00000000[1];
    iStack_4 = _uStack00000000[2] - *_uStack00000000;
    pHVar10 = (HPALETTE__ *)0x0;
    uVar2 = COleControl::AmbientBackColor(this);
    uVar2 = COleControl::TranslateColor(this,uVar2,pHVar10);
    CDC::FillSolidRect(param_1,*_uStack00000000,_uStack00000000[1],iStack_4,iVar9 - iVar8,uVar2);
    CString::CString((CString *)(auStack_30 + -8));
    local_c = (void *)0x0;
    uStack_28 = 0;
    if (unaff_EBX == (LPCSTR)0x0) {
      iVar9 = iStack_4;
    }
    else {
      if (*(int *)((int)this + 0x1e4) == 0) {
        if (*(uint *)((int)this + 0x1d4) < 100) {
          iStack_4 = (int)this + 0x1c0;
          FUN_100046f0(iStack_4);
          CString::Format((CString *)(auStack_30 + -8),(char *)(auStack_30 + -8));
          GetTextExtentPointA(*(HDC *)(param_1 + 8),unaff_EBX,*(int *)(unaff_EBX + -8),
                              (LPSIZE)auStack_30);
          iVar9 = iStack_4;
          if ((_uStack00000000[2] - *_uStack00000000 < (int)unaff_EBX) ||
             (*(int *)(*(int *)((int)this + 0x240) + -8) == 0)) {
            FUN_100046f0(iStack_4);
            pHVar5 = (HDC)(auStack_30 + -8);
            CString::Format(this_00,(char *)pHVar5);
            GetTextExtentPointA(pHVar5,*(LPCSTR *)(param_1 + 8),(int)unaff_EBX,
                                *(LPSIZE *)(unaff_EBX + -8));
            if (_uStack00000000[2] - *_uStack00000000 < (int)unaff_EBX) {
              FUN_100046f0(iVar9);
              CString::Format((CString *)(auStack_30 + -8),(char *)(auStack_30 + -8));
            }
          }
        }
        else {
          CString::Format((CString *)0x0,auStack_30 + -8);
          pHVar5 = (HDC)0x10002211;
          GetTextExtentPointA(*(HDC *)(param_1 + 8),unaff_EBX,*(int *)(unaff_EBX + -8),
                              (LPSIZE)auStack_30);
          if ((_uStack00000000[2] - *_uStack00000000 < (int)unaff_EBX) ||
             (*(int *)(*(int *)((int)this + 0x240) + -8) == 0)) {
            CString::Format((CString *)(_uStack00000000[2] - *_uStack00000000),auStack_30 + -8);
            GetTextExtentPointA(pHVar5,*(LPCSTR *)(param_1 + 8),(int)unaff_EBX,
                                *(LPSIZE *)(unaff_EBX + -8));
            if (_uStack00000000[2] - *_uStack00000000 < (int)unaff_EBX) {
              CString::Format((CString *)(_uStack00000000[2] - *_uStack00000000),auStack_30 + -8);
            }
          }
        }
      }
      else if (*(int *)((int)this + 0x208) == 0) {
        CString::Format((CString *)0x0,auStack_30 + -8);
      }
      else {
        CString::Format((CString *)(auStack_30 + -8),(char *)(auStack_30 + -8));
      }
      GetTextExtentPointA(*(HDC *)(param_1 + 8),unaff_EBP,*(int *)(unaff_EBP + -8),
                          (LPSIZE)(auStack_30 + -4));
      uStack_28 = auStack_30._0_4_;
      iStack_4 = ((_uStack00000000[2] - (int)unaff_EBX) - *_uStack00000000) / 2;
      iVar9 = ((_uStack00000000[3] - auStack_30._0_4_) - _uStack00000000[1]) / 2;
      auStack_30._4_4_ = unaff_EBX;
    }
    iVar8 = iStack_4;
    if ((0x9d < _uStack00000000[2] - *_uStack00000000) &&
       ((int)(uStack_28 + 0x32) <= _uStack00000000[3] - _uStack00000000[1])) {
      auStack_30._0_4_ = 0;
      lpBitmapName = (LPCSTR)0xc8;
      local_c._0_1_ = 1;
      hInstance = AfxFindResourceHandle((char *)0xc8,(char *)0x2);
      pHVar3 = LoadBitmapA(hInstance,lpBitmapName);
      iVar4 = CGdiObject::Attach((CGdiObject *)(auStack_30 + -4),pHVar3);
      if (iVar4 != 0) {
        CDC::CDC(aCStack_24);
        local_c._0_1_ = 2;
        iVar9 = uStack_28 * 2 + 0x32;
        if (_uStack00000000[3] - _uStack00000000[1] < iVar9) {
          iVar9 = _uStack00000000[3] - _uStack00000000[1];
        }
        pHVar5 = CreateCompatibleDC((HDC)0x0);
        CDC::Attach(aCStack_24,pHVar5);
        pCVar6 = CDC::SelectGdiObject
                           (pHStack_20,
                            (void *)(-(uint)(&uStack00000000 != (undefined1 *)0x34) &
                                    auStack_30._0_4_));
        BitBlt(*(HDC *)(param_1 + 4),
               ((_uStack00000000[2] - *_uStack00000000) + -0x9e) / 2 + *_uStack00000000,
               ((_uStack00000000[3] - iVar9) - _uStack00000000[1]) / 2 + _uStack00000000[1],0x9e,
               0x32,(HDC)(-(uint)(&uStack00000000 != (undefined1 *)0x24) & (uint)pHStack_20),0,0,
               0xcc0020);
        pvVar7 = (void *)0x0;
        if (pCVar6 != (CGdiObject *)0x0) {
          pvVar7 = *(void **)(pCVar6 + 4);
        }
        CDC::SelectGdiObject(pHStack_20,pvVar7);
        local_c._0_1_ = 1;
        iVar9 = (((_uStack00000000[3] - iVar9) - _uStack00000000[1]) / 2 + iVar9) - uStack_28;
        CDC::~CDC(aCStack_24);
        iVar8 = iStack_4;
      }
      local_c._0_1_ = 3;
      CGdiObject::DeleteObject((CGdiObject *)(auStack_30 + -4));
      local_c = (void *)((uint)local_c._1_3_ << 8);
    }
    (**(code **)(*(int *)param_1 + 100))
              (*_uStack00000000 + iVar8,iVar9 + _uStack00000000[1],unaff_EBP,
               *(undefined4 *)(unaff_EBP + -8));
    iStack_4 = 0xffffffff;
    CString::~CString((CString *)auStack_30);
  }
  else {
    ExceptionList = &local_c;
    PostMessageA(*(HWND *)((int)this + 0x1e0),0x400,0,0);
  }
  ExceptionList = local_c;
  return;
}

/* 10002550  FUN_10002550  (function table) */
void __thiscall FUN_10002550(void *this,CPropExchange *param_1)

{
  HGLOBAL hMem;
  int iVar1;
  int *piVar2;
  void **ppvVar3;
  
  (*(code *)**(undefined4 **)param_1)((int)this + 0x48,0x10000,1);
  COleControl::DoPropExchange(this,param_1);
  PX_String(param_1,&DAT_1000b2b0,(CString *)((int)this + 0x240),&DAT_1000f86c);
  PX_Bool(param_1,s_HideFrame_1000b2b4,(int *)((int)this + 0x23c),0);
  PX_Bool(param_1,s_HideMovementBar_1000b2c0,(int *)((int)this + 0x238),0);
  PX_Short(param_1,s_PaletteMode_1000b144,(short *)((int)this + 0x230),0);
  PX_Short(param_1,s_PriorityClass_1000b134,(short *)((int)this + 0x232),0);
  PX_Bool(param_1,s_DisableHWDetect_1000b124,(int *)((int)this + 0x234),0);
  hMem = *(HGLOBAL *)((int)this + 0x20c);
  ppvVar3 = (void **)((int)this + 0x20c);
  PX_Blob(param_1,&DAT_1000b3c8,ppvVar3,(void *)0x0);
  if ((hMem != (HGLOBAL)0x0) && (hMem != *ppvVar3)) {
    GlobalFree(hMem);
  }
  if (*ppvVar3 != (HGLOBAL)0x0) {
    piVar2 = GlobalLock(*ppvVar3);
    iVar1 = *piVar2;
    GlobalUnlock(*ppvVar3);
    if (iVar1 == 0) {
      GlobalFree(*ppvVar3);
      *ppvVar3 = (void *)0x0;
    }
  }
  return;
}

/* 10002670  OnResetState  (function table) */
/* Forwarding thunk. See assembly. */

/* 10002680  FUN_10002680  (analyzer) */
void __thiscall FUN_10002680(void *this,undefined4 *param_1)

{
  void *this_00;
  CAsyncMonikerFile *pCVar1;
  int iVar2;
  void *pvStack_c;
  undefined1 *puStack_8;
  undefined4 uStack_4;
  
  uStack_4 = 0xffffffff;
  puStack_8 = &LAB_10006bca;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  (**(code **)(*(int *)((int)this + 0x1c0) + 4))();
  this_00 = operator_new(0x34);
  puStack_8 = (undefined1 *)0x0;
  if (this_00 == (void *)0x0) {
    pCVar1 = (CAsyncMonikerFile *)0x0;
  }
  else {
    pCVar1 = FUN_10001520(this_00,(undefined4 *)((int)this + 0x1c0));
  }
  puStack_8 = (undefined1 *)0xffffffff;
  iVar2 = (**(code **)(*(int *)pCVar1 + 0x74))(*param_1,*(undefined4 *)((int)this + 0xdc),0);
  if (iVar2 == 0) {
    FUN_10001680((char)*param_1);
  }
  ExceptionList = param_1;
  return;
}

/* 10002720  StartViewerProcess  (inferred) */
void __thiscall StartViewerProcess(void *this,undefined4 param_1)

{
  char cVar1;
  HWND pHVar2;
  HWND lParam;
  char *pcVar3;
  BOOL BVar4;
  char *pcVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  char *pcVar9;
  LPSTR *ppCVar10;
  undefined4 local_6c8;
  undefined4 local_6c4;
  CString local_6c0 [4];
  _PROCESS_INFORMATION local_6bc;
  _PROCESS_INFORMATION local_6ac;
  _STARTUPINFOA local_69c;
  _STARTUPINFOA local_658;
  CHAR local_614 [260];
  CString local_510 [260];
  CHAR local_40c [1024];
  void *pvStack_c;
  undefined1 *local_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  local_8 = &LAB_10006c01;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  FUN_10004750(s_Preferences_1000b4a0,&DAT_1000b4ac,s_c__windows_1000b4b4,(LPBYTE)local_510,0x104);
  pHVar2 = FindWindowA(s_SSWatch_1000b080,s_SSWatch_1000b080);
  if (pHVar2 == (HWND)0x0) {
    wsprintfA(local_614,s__s__s_exe_1000b494,local_510,s_SSWatch_1000b080);
    pHVar2 = FUN_100019f0(*(HWND *)((int)this + 0x20));
    wsprintfA(local_40c,&DAT_1000b490,pHVar2);
    ppCVar10 = &local_69c.lpReserved;
    for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
      *ppCVar10 = (LPSTR)0x0;
      ppCVar10 = ppCVar10 + 1;
    }
    uVar7 = 0xffffffff;
    pcVar9 = (char *)&DAT_1000b48c;
    do {
      pcVar5 = pcVar9;
      if (uVar7 == 0) break;
      uVar7 = uVar7 - 1;
      pcVar5 = pcVar9 + 1;
      cVar1 = *pcVar9;
      pcVar9 = pcVar5;
    } while (cVar1 != '\0');
    uVar7 = ~uVar7;
    iVar6 = -1;
    pcVar9 = local_614;
    do {
      pcVar3 = pcVar9;
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pcVar3 = pcVar9 + 1;
      cVar1 = *pcVar9;
      pcVar9 = pcVar3;
    } while (cVar1 != '\0');
    pcVar9 = pcVar5 + -uVar7;
    pcVar5 = pcVar3 + -1;
    for (uVar8 = uVar7 >> 2; uVar8 != 0; uVar8 = uVar8 - 1) {
      *(undefined4 *)pcVar5 = *(undefined4 *)pcVar9;
      pcVar9 = pcVar9 + 4;
      pcVar5 = pcVar5 + 4;
    }
    local_69c.cb = 0x44;
    for (uVar7 = uVar7 & 3; uVar7 != 0; uVar7 = uVar7 - 1) {
      *pcVar5 = *pcVar9;
      pcVar9 = pcVar9 + 1;
      pcVar5 = pcVar5 + 1;
    }
    uVar7 = 0xffffffff;
    pcVar9 = local_40c;
    do {
      pcVar5 = pcVar9;
      if (uVar7 == 0) break;
      uVar7 = uVar7 - 1;
      pcVar5 = pcVar9 + 1;
      cVar1 = *pcVar9;
      pcVar9 = pcVar5;
    } while (cVar1 != '\0');
    uVar7 = ~uVar7;
    iVar6 = -1;
    pcVar9 = local_614;
    do {
      pcVar3 = pcVar9;
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pcVar3 = pcVar9 + 1;
      cVar1 = *pcVar9;
      pcVar9 = pcVar3;
    } while (cVar1 != '\0');
    pcVar9 = pcVar5 + -uVar7;
    pcVar5 = pcVar3 + -1;
    for (uVar8 = uVar7 >> 2; uVar8 != 0; uVar8 = uVar8 - 1) {
      *(undefined4 *)pcVar5 = *(undefined4 *)pcVar9;
      pcVar9 = pcVar9 + 4;
      pcVar5 = pcVar5 + 4;
    }
    for (uVar7 = uVar7 & 3; uVar7 != 0; uVar7 = uVar7 - 1) {
      *pcVar5 = *pcVar9;
      pcVar9 = pcVar9 + 1;
      pcVar5 = pcVar5 + 1;
    }
    CreateProcessA((LPCSTR)0x0,local_614,(LPSECURITY_ATTRIBUTES)0x0,(LPSECURITY_ATTRIBUTES)0x0,0,0,
                   (LPVOID)0x0,(LPCSTR)local_510,&local_69c,&local_6ac);
  }
  else {
    lParam = FUN_100019f0(*(HWND *)((int)this + 0x20));
    PostMessageA(pHVar2,0x400,0,(LPARAM)lParam);
  }
  CString::CString((CString *)&local_6c4);
  local_4 = 0;
  CString::CString((CString *)&local_6c8);
  local_4 = CONCAT31(local_4._1_3_,1);
  if (*(short *)((int)this + 0x230) == 0) {
    CString::operator=((CString *)&local_6c4,s__BackgroundPalette_1000b478);
  }
  if (*(short *)((int)this + 0x232) == 0) {
    CString::operator=((CString *)&local_6c8,s__idle_1000b470);
  }
  wsprintfA(local_614,s___s__s__1000b458,local_510,s_SS3DLEGO_EXE_1000b460);
  pcVar9 = s__NoDetect_1000b44c;
  if (*(int *)((int)this + 0x234) == 0) {
    pcVar9 = &DAT_1000f86c;
  }
  pcVar5 = s__HideMovementBar_1000b438;
  if (*(int *)((int)this + 0x238) == 0) {
    pcVar5 = &DAT_1000f86c;
  }
  pcVar3 = s__HideFrame_1000b42c;
  if (*(int *)((int)this + 0x23c) == 0) {
    pcVar3 = &DAT_1000f86c;
  }
  sprintf(local_40c,s__plugin__d__s__s__s__s__s__s_1000b40c,*(undefined4 *)((int)this + 0x20),
          local_6c4,pcVar3,pcVar5,pcVar9,local_6c8,param_1);
  ppCVar10 = &local_658.lpReserved;
  for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
    *ppCVar10 = (LPSTR)0x0;
    ppCVar10 = ppCVar10 + 1;
  }
  uVar7 = 0xffffffff;
  pcVar9 = (char *)&DAT_1000b48c;
  do {
    pcVar5 = pcVar9;
    if (uVar7 == 0) break;
    uVar7 = uVar7 - 1;
    pcVar5 = pcVar9 + 1;
    cVar1 = *pcVar9;
    pcVar9 = pcVar5;
  } while (cVar1 != '\0');
  uVar7 = ~uVar7;
  iVar6 = -1;
  pcVar9 = local_614;
  do {
    pcVar3 = pcVar9;
    if (iVar6 == 0) break;
    iVar6 = iVar6 + -1;
    pcVar3 = pcVar9 + 1;
    cVar1 = *pcVar9;
    pcVar9 = pcVar3;
  } while (cVar1 != '\0');
  pcVar9 = pcVar5 + -uVar7;
  pcVar5 = pcVar3 + -1;
  for (uVar8 = uVar7 >> 2; uVar8 != 0; uVar8 = uVar8 - 1) {
    *(undefined4 *)pcVar5 = *(undefined4 *)pcVar9;
    pcVar9 = pcVar9 + 4;
    pcVar5 = pcVar5 + 4;
  }
  local_658.cb = 0x44;
  for (uVar7 = uVar7 & 3; uVar7 != 0; uVar7 = uVar7 - 1) {
    *pcVar5 = *pcVar9;
    pcVar9 = pcVar9 + 1;
    pcVar5 = pcVar5 + 1;
  }
  uVar7 = 0xffffffff;
  pcVar9 = local_40c;
  do {
    pcVar5 = pcVar9;
    if (uVar7 == 0) break;
    uVar7 = uVar7 - 1;
    pcVar5 = pcVar9 + 1;
    cVar1 = *pcVar9;
    pcVar9 = pcVar5;
  } while (cVar1 != '\0');
  uVar7 = ~uVar7;
  iVar6 = -1;
  pcVar9 = local_614;
  do {
    pcVar3 = pcVar9;
    if (iVar6 == 0) break;
    iVar6 = iVar6 + -1;
    pcVar3 = pcVar9 + 1;
    cVar1 = *pcVar9;
    pcVar9 = pcVar3;
  } while (cVar1 != '\0');
  pcVar9 = pcVar5 + -uVar7;
  pcVar5 = pcVar3 + -1;
  for (uVar8 = uVar7 >> 2; uVar8 != 0; uVar8 = uVar8 - 1) {
    *(undefined4 *)pcVar5 = *(undefined4 *)pcVar9;
    pcVar9 = pcVar9 + 4;
    pcVar5 = pcVar5 + 4;
  }
  for (uVar7 = uVar7 & 3; uVar7 != 0; uVar7 = uVar7 - 1) {
    *pcVar5 = *pcVar9;
    pcVar9 = pcVar9 + 1;
    pcVar5 = pcVar5 + 1;
  }
  BVar4 = CreateProcessA((LPCSTR)0x0,local_614,(LPSECURITY_ATTRIBUTES)0x0,(LPSECURITY_ATTRIBUTES)0x0
                         ,0,0,(LPVOID)0x0,(LPCSTR)local_510,&local_658,&local_6bc);
  if (BVar4 == 0) {
    GetLastError();
    CString::CString(local_6c0);
    local_4 = CONCAT31(local_4._1_3_,2);
    CString::Format(local_510,(char *)local_6c0);
    CWnd::MessageBoxA(this,local_6bc.hProcess,(char *)0x0,0);
    CString::~CString((CString *)&local_6bc);
  }
  *(HANDLE *)((int)this + 0x1e4) = local_6bc.hThread;
  CloseHandle((HANDLE)local_6bc.dwProcessId);
  CString::~CString((CString *)&local_6c4);
  CString::~CString(local_6c0);
  ExceptionList = local_8;
  return;
}

/* 10002ad0  StopViewerProcess  (inferred) */
void __fastcall StopViewerProcess(COleControl *param_1)

{
  int *piVar1;
  DWORD DVar2;
  COleControl *extraout_ECX;
  COleControl *extraout_ECX_00;
  COleControl *extraout_ECX_01;
  COleControl *this;
  int iVar3;
  
  if (*(int *)(param_1 + 0xc0) != 1) {
    *(undefined4 *)(param_1 + 0xc0) = 1;
    COleControl::FireEvent(param_1,(long)param_1,(uchar *)0xfffffd9f);
  }
  if (*(int *)(param_1 + 0x1e4) == 0) {
    (**(code **)(*(int *)(param_1 + 0x1c0) + 0x18))();
    return;
  }
  DVar2 = 0x102;
  if (*(int *)(param_1 + 0x1e0) != 0) {
    iVar3 = 0;
    do {
      PostMessageA(*(HWND *)(param_1 + 0x1e0),0x10,0,0);
      iVar3 = iVar3 + 1;
      DVar2 = WaitForSingleObject(*(HANDLE *)(param_1 + 0x1e4),1000);
      if (DVar2 == 0) break;
    } while (iVar3 < 6);
  }
  if (DVar2 == 0x102) {
    TerminateProcess(*(HANDLE *)(param_1 + 0x1e4),0);
  }
  CloseHandle(*(HANDLE *)(param_1 + 0x1e4));
  *(undefined4 *)(param_1 + 0x1e4) = 0;
  *(undefined4 *)(param_1 + 0x1e0) = 0;
  *(undefined4 *)(param_1 + 0x210) = 0;
  (**(code **)(*(int *)(param_1 + 0x1c0) + 0x18))();
  this = extraout_ECX;
  if (*(int *)(param_1 + 0x1f8) != 0) {
    do {
      piVar1 = *(int **)(*(__POSITION **)(param_1 + 0x1f0) + 8);
      CObList::RemoveAt((CObList *)(param_1 + 0x1ec),*(__POSITION **)(param_1 + 0x1f0));
      (**(code **)(*piVar1 + 0x14))();
      this = extraout_ECX_00;
      if (piVar1 != (int *)0x0) {
        FUN_10001320(piVar1);
        operator_delete(piVar1);
        this = extraout_ECX_01;
      }
    } while (*(int *)(param_1 + 0x1f8) != 0);
  }
  COleControl::FireEvent(this,(long)param_1,(uchar *)0x4);
  return;
}

/* 10002c00  FUN_10002c00  (analyzer) */
void FUN_10002c00(LPCSTR param_1,LPWSTR param_2,int param_3)

{
  MultiByteToWideChar(0,0,param_1,-1,param_2,param_3);
  return;
}

/* 10002c20  RestartViewer  (inferred) */
void __fastcall RestartViewer(COleControl *param_1)

{
  StopViewerProcess(param_1);
  ActivateViewer(param_1);
  GlobalFree(*(HGLOBAL *)(param_1 + 0x20c));
  *(undefined4 *)(param_1 + 0x20c) = 0;
  COleControl::BoundPropertyChanged(param_1,0x15);
  return;
}

/* 10002c60  FUN_10002c60  (function table) */
void __thiscall FUN_10002c60(void *this,uint param_1,int param_2,int param_3)

{
  COleControl::OnSize(this,param_1,param_2,param_3);
  if (*(HWND *)((int)this + 0x1e0) != (HWND)0x0) {
    PostMessageA(*(HWND *)((int)this + 0x1e0),0x401,0,0);
  }
  return;
}

/* 10002ca0  FUN_10002ca0  (function table) */
void __fastcall FUN_10002ca0(COleControl *param_1)

{
  StopViewerProcess(param_1);
  COleControl::OnDestroy(param_1);
  return;
}

/* 10002cc0  OnMessage_402  (MFC message map) */
int __thiscall OnMessage_402(void *this,uint wParam,int lParam)

{
  ATOM AVar1;
  CString *pCVar2;
  COleControl *extraout_ECX;
  COleControl *extraout_ECX_00;
  COleControl *pCVar3;
  HWND in_stack_0000000c;
  void *pvStack_c;
  undefined1 *local_8;
  undefined4 uStack_4;
  
  uStack_4 = 0xffffffff;
  local_8 = &LAB_10006c18;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  *(uint *)((int)this + 0x1e0) = wParam;
  COleControl::SendAdvise(this,8);
  pCVar3 = *(COleControl **)((int)this + 0xc0);
  if (pCVar3 != (COleControl *)0x4) {
    *(undefined4 *)((int)this + 0xc0) = 4;
    COleControl::FireEvent(pCVar3,(long)this,(uchar *)0xfffffd9f);
  }
  pCVar3 = (COleControl *)0x0;
  if (*(int *)(*(LPCSTR *)((int)this + 0x240) + -8) != 0) {
    AVar1 = GlobalAddAtomA(*(LPCSTR *)((int)this + 0x240));
    if (AVar1 != 0) {
      PostMessageA(in_stack_0000000c,0x41f,0,(uint)AVar1);
    }
    pCVar2 = FUN_10001a10((CString *)&local_8,(CString *)((int)this + 0x240));
    AVar1 = GlobalAddAtomA(*(LPCSTR *)pCVar2);
    wParam = 0xffffffff;
    CString::~CString((CString *)&local_8);
    pCVar3 = extraout_ECX;
    if (AVar1 != 0) {
      PostMessageA(in_stack_0000000c,0x411,0,(uint)AVar1);
      pCVar3 = extraout_ECX_00;
    }
  }
  COleControl::FireEvent(pCVar3,(long)this,(uchar *)0x3);
  PostMessageA(*(HWND *)((int)this + 0x1e0),0x401,0,0);
  ExceptionList = (void *)wParam;
  return 0;
}

/* 10002dd0  OnMessage_412  (MFC message map) */
int __thiscall OnMessage_412(void *this,uint wParam,int lParam)

{
  COleControl::SendAdvise(this,8);
  return 0;
}

/* 10002de0  OnMessage_401  (MFC message map) */
int __thiscall OnMessage_401(void *this,uint wParam,int lParam)

{
  char cVar1;
  UINT UVar2;
  IUnknown *pUnk;
  int iVar3;
  uint uVar4;
  uint uVar5;
  char *pcVar6;
  undefined4 *puVar7;
  char *pcVar8;
  IBindCtx *pbc;
  ATOM nAtom;
  IBindStatusCallback *pIVar9;
  DWORD grfHLNF;
  DWORD dwReserved;
  char local_a28 [260];
  char local_924;
  undefined4 local_923;
  CHAR local_820 [260];
  char local_71c [260];
  WCHAR local_618 [260];
  WCHAR local_410 [260];
  WCHAR local_208 [260];
  
  local_924 = DAT_1000f86c;
  puVar7 = &local_923;
  for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar7 = 0;
    puVar7 = puVar7 + 1;
  }
  *(undefined2 *)puVar7 = 0;
  *(undefined1 *)((int)puVar7 + 2) = 0;
  UVar2 = GlobalGetAtomNameA((ATOM)lParam,local_a28,0x104);
  if (UVar2 == 0) {
    return 0;
  }
  nAtom = (ATOM)((uint)lParam >> 0x10);
  UVar2 = GlobalGetAtomNameA(nAtom,local_820,0x104);
  if (UVar2 == 0) {
    return 0;
  }
  GlobalDeleteAtom((ATOM)lParam);
  GlobalDeleteAtom(nAtom);
  uVar4 = 0xffffffff;
  pcVar6 = local_a28;
  do {
    if (uVar4 == 0) break;
    uVar4 = uVar4 - 1;
    cVar1 = *pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (cVar1 != '\0');
  for (iVar3 = ~uVar4 - 2; -1 < iVar3; iVar3 = iVar3 + -1) {
    if (local_a28[iVar3] == '#') {
      uVar4 = 0xffffffff;
      pcVar6 = local_a28 + iVar3;
      goto code_r0x10002e7f;
    }
  }
  goto LAB_10002ea1;
  while( true ) {
    uVar4 = uVar4 - 1;
    pcVar8 = pcVar6 + 1;
    cVar1 = *pcVar6;
    pcVar6 = pcVar8;
    if (cVar1 == '\0') break;
code_r0x10002e7f:
    pcVar8 = pcVar6;
    if (uVar4 == 0) break;
  }
  uVar4 = ~uVar4;
  pcVar6 = pcVar8 + -uVar4;
  pcVar8 = &local_924;
  for (uVar5 = uVar4 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
    *(undefined4 *)pcVar8 = *(undefined4 *)pcVar6;
    pcVar6 = pcVar6 + 4;
    pcVar8 = pcVar8 + 4;
  }
  for (uVar4 = uVar4 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
    *pcVar8 = *pcVar6;
    pcVar6 = pcVar6 + 1;
    pcVar8 = pcVar8 + 1;
  }
  local_a28[iVar3] = '\0';
LAB_10002ea1:
  if (local_a28[0] == '/') {
    uVar4 = 0xffffffff;
    pcVar6 = local_a28;
    do {
      pcVar8 = pcVar6;
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar8 = pcVar6 + 1;
      cVar1 = *pcVar6;
      pcVar6 = pcVar8;
    } while (cVar1 != '\0');
    uVar4 = ~uVar4;
    pcVar6 = pcVar8 + -uVar4;
    pcVar8 = local_71c;
    for (uVar5 = uVar4 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
      *(undefined4 *)pcVar8 = *(undefined4 *)pcVar6;
      pcVar6 = pcVar6 + 4;
      pcVar8 = pcVar8 + 4;
    }
    for (uVar4 = uVar4 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
      *pcVar8 = *pcVar6;
      pcVar6 = pcVar6 + 1;
      pcVar8 = pcVar8 + 1;
    }
    wsprintfA(local_a28,&DAT_1000b4d0,local_71c);
  }
  FUN_10002c00(local_a28,local_208,0x104);
  FUN_10002c00(local_820,local_618,0x104);
  FUN_10002c00(&local_924,local_410,0x104);
  dwReserved = 0;
  grfHLNF = 0;
  pIVar9 = (IBindStatusCallback *)0x0;
  pbc = (IBindCtx *)0x0;
  pUnk = CCmdTarget::GetControllingUnknown(this);
  HlinkSimpleNavigateToString(local_208,local_410,local_618,pUnk,pbc,pIVar9,grfHLNF,dwReserved);
  return 0;
}

/* 10002f80  OnMessage_405  (MFC message map) */
int __thiscall OnMessage_405(void *this,uint wParam,int lParam)

{
  char *lpBuffer;
  CObject *pCVar1;
  void *this_00;
  CAsyncMonikerFile *pCVar2;
  void *unaff_EDI;
  int iVar3;
  undefined4 local_10;
  void *pvStack_c;
  undefined1 *puStack_8;
  int local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006c42;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  local_10 = this;
  CString::CString((CString *)&local_10);
  iVar3 = 0x100;
  local_4 = 0;
  lpBuffer = CString::GetBuffer((CString *)&local_10,0x100);
  GlobalGetAtomNameA((ATOM)wParam,lpBuffer,iVar3);
  CString::ReleaseBuffer((CString *)&local_10,-1);
  pCVar1 = FUN_10003480(this,&local_10);
  this_00 = operator_new(0x34);
  local_4._0_1_ = 1;
  if (this_00 == (void *)0x0) {
    pCVar2 = (CAsyncMonikerFile *)0x0;
  }
  else {
    pCVar2 = FUN_10001520(this_00,(undefined4 *)pCVar1);
  }
  local_4 = (uint)local_4._1_3_ << 8;
  iVar3 = (**(code **)(*(int *)pCVar2 + 0x74))(local_10,*(undefined4 *)((int)this + 0xdc));
  if (iVar3 == 0) {
    FUN_100034f0(this,pCVar1);
    local_10 = (void *)0xffffffff;
    CString::~CString((CString *)((int)register0x00000010 + -0x1c));
    ExceptionList = unaff_EDI;
    return 0;
  }
  local_10 = (void *)0xffffffff;
  CString::~CString((CString *)((int)register0x00000010 + -0x1c));
  ExceptionList = unaff_EDI;
  return (int)pCVar1;
}

/* 10003080  OnMessage_406  (MFC message map) */
int __thiscall OnMessage_406(void *this,uint wParam,int lParam)

{
  int iVar1;
  
  iVar1 = *(int *)(lParam + 0x18);
  FUN_100034f0(this,(CObject *)lParam);
  return iVar1;
}

/* 100030a0  FUN_100030a0  (function table) */
undefined4 * __thiscall FUN_100030a0(void *this,byte param_1)

{
  *(undefined ***)this = &PTR_GetRuntimeClass_10009128;
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 100030c0  OnMessage_407  (MFC message map) */
int __thiscall OnMessage_407(void *this,uint wParam,int lParam)

{
  char *pcVar1;
  void *pvVar2;
  void *pvVar3;
  uint uVar4;
  void *local_104;
  CHAR local_100 [256];
  
  GlobalGetAtomNameA((ATOM)lParam,local_100,0x100);
  pcVar1 = strtok(local_100,(char *)&DAT_1000b48c);
  if (pcVar1 == (char *)0x0) {
    pvVar2 = local_104;
  }
  else {
    pvVar2 = (void *)strtoul(pcVar1,(char **)0x0,0);
  }
  pcVar1 = strtok((char *)0x0,(char *)&DAT_1000b48c);
  if (pcVar1 == (char *)0x0) {
    pvVar3 = local_104;
  }
  else {
    pvVar3 = (void *)strtoul(pcVar1,(char **)0x0,0);
  }
  pcVar1 = strtok((char *)0x0,(char *)&DAT_1000b48c);
  if (pcVar1 != (char *)0x0) {
    local_104 = (void *)strtoul(pcVar1,(char **)0x0,0);
  }
  uVar4 = FUN_100013d0(local_104,(int)pvVar3 * (int)pvVar2);
  return uVar4;
}

/* 10003170  FUN_10003170  (analyzer) */
void __fastcall FUN_10003170(undefined4 *param_1)

{
  *param_1 = &PTR_GetRuntimeClass_10009128;
  return;
}

/* 10003180  OnMessage_408  (MFC message map) */
int __thiscall OnMessage_408(void *this,uint wParam,int lParam)

{
  int iVar1;
  
  iVar1 = FUN_10001460(lParam);
  return iVar1;
}

/* 10003190  OnMessage_409  (MFC message map) */
int __thiscall OnMessage_409(void *this,uint wParam,int lParam)

{
  switch(lParam) {
  case 0:
  case 1:
    return 2;
  case 2:
    return 1;
  case 3:
    return 0;
  case 4:
    return 3;
  default:
    return 0;
  }
}

/* 100031f0  OnMessage_40A  (MFC message map) */
int __thiscall OnMessage_40A(void *this,uint wParam,int lParam)

{
  return 0;
}

/* 10003200  FUN_10003200  (function table) */
undefined4 __thiscall
FUN_10003200(void *this,undefined4 param_1,undefined4 param_2,undefined4 *param_3)

{
  HANDLE hFileMappingObject;
  undefined4 *lpBaseAddress;
  uint uVar1;
  uint uVar2;
  uint uVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  CHAR local_18 [24];
  
  if (*(int *)((int)this + 0x1e0) == 0) {
    return 0;
  }
  wsprintfA(local_18,s_VRTGetColSet__lx_1000b4d4,*(int *)((int)this + 0x1e0));
  hFileMappingObject =
       CreateFileMappingA((HANDLE)0xffffffff,(LPSECURITY_ATTRIBUTES)0x0,4,0,0x404,local_18);
  lpBaseAddress = MapViewOfFile(hFileMappingObject,2,0,0,0x404);
  uVar1 = SendMessageA(*(HWND *)((int)this + 0x1e0),0x40b,0,(LPARAM)*(HWND *)((int)this + 0x1e0));
  puVar4 = (undefined4 *)0x0;
  if (uVar1 != 0) {
    puVar4 = CoTaskMemAlloc(0x404);
    if (puVar4 != (undefined4 *)0x0) {
      uVar2 = uVar1;
      if (0x403 < uVar1) {
        uVar2 = 0x404;
      }
      puVar5 = lpBaseAddress;
      puVar6 = puVar4;
      for (uVar3 = uVar2 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
        *puVar6 = *puVar5;
        puVar5 = puVar5 + 1;
        puVar6 = puVar6 + 1;
      }
      for (uVar2 = uVar2 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
        *(undefined1 *)puVar6 = *(undefined1 *)puVar5;
        puVar5 = (undefined4 *)((int)puVar5 + 1);
        puVar6 = (undefined4 *)((int)puVar6 + 1);
      }
      *param_3 = puVar4;
    }
  }
  UnmapViewOfFile(lpBaseAddress);
  CloseHandle(hFileMappingObject);
  if ((uVar1 == 0) || (puVar4 == (undefined4 *)0x0)) {
    return 0;
  }
  return 1;
}

/* 100032f0  FUN_100032f0  (function table) */
long __thiscall FUN_100032f0(void *this,int param_1,tagMSG *param_2)

{
  uint uVar1;
  long lVar2;
  
  if (*(int *)((int)this + 0x210) != 0) {
    ShowWindow(*(HWND *)((int)this + 0x1e0),5);
    *(undefined4 *)((int)this + 0x210) = 0;
  }
  uVar1 = *(uint *)((int)this + 0x98);
  lVar2 = COleControl::OnActivateInPlace(this,param_1,param_2);
  if ((-1 < lVar2) && ((~uVar1 >> 10 & 1) != 0)) {
    ActivateViewer(this);
  }
  return lVar2;
}

/* 10003350  ActivateViewer  (inferred) */
void __fastcall ActivateViewer(COleControl *param_1)

{
  COleControl *this;
  int iVar1;
  
  iVar1 = COleControl::AmbientUserMode(param_1);
  if (iVar1 == 0) {
    this = *(COleControl **)(param_1 + 0xc0);
    if (this != (COleControl *)0x4) {
      *(undefined4 *)(param_1 + 0xc0) = 4;
      COleControl::FireEvent(this,(long)param_1,(uchar *)0xfffffd9f);
    }
  }
  else if ((*(uint *)(param_1 + 0x98) >> 10 & 1) != 0) {
    if (*(int *)(param_1 + 0xc0) != 1) {
      *(undefined4 *)(param_1 + 0xc0) = 1;
      COleControl::FireEvent
                ((COleControl *)(*(uint *)(param_1 + 0x98) >> 10),(long)param_1,(uchar *)0xfffffd9f)
      ;
    }
    if (*(int *)(param_1 + 0x20c) != 0) {
      LoadEmbeddedWorld(param_1 + 0x1c0,param_1 + 0x240);
      return;
    }
    if (*(int *)(*(int *)(param_1 + 0x240) + -8) == 0) {
      StartViewerProcess(param_1,&DAT_1000f86c);
      return;
    }
    FUN_10002680(param_1,(undefined4 *)(param_1 + 0x240));
    return;
  }
  return;
}

/* 10003410  FUN_10003410  (function table) */
void __thiscall FUN_10003410(void *this,int param_1)

{
  int iVar1;
  
  if (param_1 == -0x2c5) {
    iVar1 = COleControl::AmbientUserMode(this);
    if (iVar1 != 0) {
      ActivateViewer(this);
      return;
    }
    StopViewerProcess(this);
  }
  return;
}

/* 10003440  FUN_10003440  (function table) */
void __fastcall FUN_10003440(COleControl *param_1)

{
  if ((*(int *)(param_1 + 0x210) == 0) && (*(HWND *)(param_1 + 0x1e0) != (HWND)0x0)) {
    ShowWindow(*(HWND *)(param_1 + 0x1e0),0);
    *(undefined4 *)(param_1 + 0x210) = 1;
  }
  COleControl::OnHide(param_1);
  return;
}

/* 10003480  FUN_10003480  (analyzer) */
CObject * __thiscall FUN_10003480(void *this,undefined4 param_1)

{
  undefined4 *puVar1;
  CObject *pCVar2;
  void *pvStack_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006c5b;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  puVar1 = operator_new(0x1c);
  pCVar2 = (CObject *)0x0;
  local_4 = 0;
  if (puVar1 != (undefined4 *)0x0) {
    pCVar2 = (CObject *)FUN_100012c0(puVar1);
  }
  local_4 = 0xffffffff;
  (**(code **)(*(int *)pCVar2 + 4))(param_1);
  CObList::AddHead((CObList *)((int)this + 0x1ec),pCVar2);
  ExceptionList = puVar1;
  return pCVar2;
}

/* 100034f0  FUN_100034f0  (analyzer) */
void __thiscall FUN_100034f0(void *this,CObject *param_1)

{
  __POSITION *p_Var1;
  
  p_Var1 = CObList::Find((CObList *)((int)this + 0x1ec),param_1,(__POSITION *)0x0);
  if (p_Var1 != (__POSITION *)0x0) {
    CObList::RemoveAt((CObList *)((int)this + 0x1ec),p_Var1);
  }
  (**(code **)(*(int *)param_1 + 0x14))();
  if (param_1 != (CObject *)0x0) {
    FUN_10001320((undefined4 *)param_1);
    operator_delete(param_1);
  }
  return;
}

/* 10003540  FUN_10003540  (function table) */
undefined4 __thiscall FUN_10003540(void *this,undefined4 param_1,CString *param_2)

{
  short sVar1;
  char *pcVar2;
  
  switch(param_1) {
  case 0x15:
    if (*(int *)((int)this + 0x20c) == 0) {
      CString::operator=(param_2,(CString *)((int)this + 0x240));
      return 1;
    }
    CString::operator=(param_2,s_Embedded_world_1000b544);
    return 1;
  default:
    return 0;
  case 0x1a:
    pcVar2 = s_0___Background_1000b534;
    if (*(short *)((int)this + 0x230) != 0) {
      CString::operator=(param_2,s_1___Foreground_1000b524);
      return 1;
    }
    break;
  case 0x1b:
    pcVar2 = s_0___Idle_1000b518;
    if (*(short *)((int)this + 0x232) != 0) {
      pcVar2 = s_1___Normal_1000b50c;
    }
    break;
  case 0x27:
    sVar1 = *(short *)((int)this + 0x244);
    if (sVar1 == 0) {
      CString::operator=(param_2,s_0___Default_1000b4e8);
    }
    else {
      if (sVar1 == 1) {
        CString::operator=(param_2,s_1___Small_1000b4f4);
        return 1;
      }
      if (sVar1 == 2) {
        CString::operator=(param_2,s_2___Large_1000b500);
        return 1;
      }
    }
    return 1;
  }
  CString::operator=(param_2,pcVar2);
  return 1;
}

/* 10003670  FUN_10003670  (function table) */
undefined4 FUN_10003670(int param_1,undefined4 *param_2)

{
  if ((((param_1 == 0x15) || (param_1 == 0x1a)) || (param_1 == 0x1b)) ||
     ((param_1 == 0x14 || (param_1 == 0x26)))) {
    *param_2 = 0xcc0772d4;
    param_2[1] = 0x11d1cafc;
    param_2[2] = 0xa000d5a9;
    param_2[3] = 0x3c44a24;
    return 1;
  }
  if (((param_1 == 0x13) || (param_1 == 0x27)) ||
     ((param_1 == 0x28 ||
      ((((param_1 == 0x29 || (param_1 == 0x2a)) || (param_1 == 0x2b)) ||
       ((param_1 == 0x2c || (param_1 == 0x2d)))))))) {
    *param_2 = 0xcc0772d6;
    param_2[1] = 0x11d1cafc;
    param_2[2] = 0xa000d5a9;
    param_2[3] = 0x3c44a24;
    return 1;
  }
  return 0;
}

/* 10003720  FUN_10003720  (function table) */
undefined4 FUN_10003720(int param_1,CStringArray *param_2,CDWordArray *param_3)

{
  if (param_1 == 0x1a) {
    CStringArray::SetAtGrow(param_2,*(int *)(param_2 + 8),s_0___Background_1000b534);
    CDWordArray::SetAtGrow(param_3,*(int *)(param_3 + 8),0);
    CStringArray::SetAtGrow(param_2,*(int *)(param_2 + 8),s_1___Foreground_1000b524);
    CDWordArray::SetAtGrow(param_3,*(int *)(param_3 + 8),1);
    return 1;
  }
  if (param_1 == 0x1b) {
    CStringArray::SetAtGrow(param_2,*(int *)(param_2 + 8),s_0___Idle_1000b518);
    CDWordArray::SetAtGrow(param_3,*(int *)(param_3 + 8),0);
    CStringArray::SetAtGrow(param_2,*(int *)(param_2 + 8),s_1___Normal_1000b50c);
    CDWordArray::SetAtGrow(param_3,*(int *)(param_3 + 8),1);
    return 1;
  }
  if (param_1 == 0x27) {
    CStringArray::SetAtGrow(param_2,*(int *)(param_2 + 8),s_0___Default_1000b4e8);
    CDWordArray::SetAtGrow(param_3,*(int *)(param_3 + 8),0);
    CStringArray::SetAtGrow(param_2,*(int *)(param_2 + 8),s_1___Small_1000b4f4);
    CDWordArray::SetAtGrow(param_3,*(int *)(param_3 + 8),1);
    CStringArray::SetAtGrow(param_2,*(int *)(param_2 + 8),s_2___Large_1000b500);
    CDWordArray::SetAtGrow(param_3,*(int *)(param_3 + 8),2);
    return 1;
  }
  return 0;
}

/* 10003840  FUN_10003840  (function table) */
undefined4 FUN_10003840(int param_1,short param_2,undefined4 *param_3)

{
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  if ((param_1 < 0x1a) || ((0x1b < param_1 && (param_1 != 0x27)))) {
    return 0;
  }
  COleVariant::COleVariant((COleVariant *)&local_10,param_2,2);
  *param_3 = local_10;
  param_3[1] = local_c;
  param_3[2] = local_8;
  param_3[3] = local_4;
  COleVariant::Clear((COleVariant *)&local_10);
  return 1;
}

/* 100038b0  SetTrigger  (ActiveX dispatch) */
void __thiscall SetTrigger(void *this,byte *strObjectName,short nTrigType)

{
  ATOM nAtom;
  
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x404,(int)nTrigType,(uint)nAtom);
    GlobalDeleteAtom(nAtom);
  }
  return;
}

/* 10003900  GetTrigger  (ActiveX dispatch) */
short __thiscall GetTrigger(void *this,byte *strObjectName)

{
  ATOM nAtom;
  LRESULT LVar1;
  short sVar2;
  
  sVar2 = 0;
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    LVar1 = SendMessageA(*(HWND *)((int)this + 0x1e0),0x40c,0,(uint)nAtom);
    sVar2 = (short)LVar1;
    GlobalDeleteAtom(nAtom);
  }
  return sVar2;
}

/* 10003950  SetCounter  (ActiveX dispatch) */
void __thiscall SetCounter(void *this,short nCounterNumber,int nNewValue)

{
  if (*(HWND *)((int)this + 0x1e0) != (HWND)0x0) {
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x405,(int)nCounterNumber,nNewValue);
  }
  return;
}

/* 10003980  ModCounter  (ActiveX dispatch) */
void __thiscall ModCounter(void *this,short nCounterNumber,int nIncrement)

{
  if (*(HWND *)((int)this + 0x1e0) != (HWND)0x0) {
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x406,(int)nCounterNumber,nIncrement);
  }
  return;
}

/* 100039b0  GetCounter  (ActiveX dispatch) */
int __thiscall GetCounter(void *this,short nCounterNumber)

{
  LRESULT LVar1;
  
  if (*(HWND *)((int)this + 0x1e0) == (HWND)0x0) {
    return 0;
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x1e0),0x40e,(int)nCounterNumber,0);
  return LVar1;
}

/* 100039e0  SetMarker  (ActiveX dispatch) */
void __thiscall SetMarker(void *this,short nMarkerNumber,short nNewValue)

{
  if (*(HWND *)((int)this + 0x1e0) != (HWND)0x0) {
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x407,(int)nMarkerNumber,(int)nNewValue);
  }
  return;
}

/* 10003a10  ModMarker  (ActiveX dispatch) */
void __thiscall ModMarker(void *this,short nMarkerNumber,short nIncrement)

{
  if (*(HWND *)((int)this + 0x1e0) != (HWND)0x0) {
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x408,(int)nMarkerNumber,(int)nIncrement);
  }
  return;
}

/* 10003a40  GetMarker  (ActiveX dispatch) */
int __thiscall GetMarker(void *this,short nMarkerNumber)

{
  LRESULT LVar1;
  
  if (*(HWND *)((int)this + 0x1e0) == (HWND)0x0) {
    return 0;
  }
  LVar1 = SendMessageA(*(HWND *)((int)this + 0x1e0),0x40d,(int)nMarkerNumber,0);
  return LVar1;
}

/* 10003a70  SetViewpoint  (ActiveX dispatch) */
void __thiscall SetViewpoint(void *this,short nViewpoint)

{
  if (*(HWND *)((int)this + 0x1e0) != (HWND)0x0) {
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x40a,(int)nViewpoint,0);
  }
  return;
}

/* 10003aa0  FUN_10003aa0  (analyzer) */
void __fastcall FUN_10003aa0(COleControl *param_1)

{
  COleControl::InvalidateControl(param_1,(tagRECT *)0x0,1);
  return;
}

/* 10003ab0  OnMessage_400  (MFC message map) */
int __thiscall OnMessage_400(void *this,uint wParam,int lParam)

{
  char *lpBuffer;
  int iVar1;
  BSTR bstrString;
  int *unaff_ESI;
  undefined *puStack_30;
  int *piStack_2c;
  undefined1 **ppuStack_28;
  int *piVar2;
  int *piVar3;
  CString local_14 [4];
  int local_10;
  void *pvStack_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006c78;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  CString::CString(local_14);
  local_4 = 0;
  lpBuffer = CString::GetBufferSetLength(local_14,0x100);
  ppuStack_28 = (undefined1 **)0x10003afb;
  GlobalGetAtomNameA((ATOM)wParam,lpBuffer,0x100);
  CString::ReleaseBuffer(local_14,-1);
  piVar3 = &local_10;
  piVar2 = (int *)&DAT_100099a8;
  ppuStack_28 = (undefined1 **)0x10003b1b;
  iVar1 = (**(code **)**(undefined4 **)((int)this + 0xdc))();
  if (-1 < iVar1) {
    ppuStack_28 = &puStack_8;
    puStack_8 = (undefined1 *)0x0;
    piStack_2c = (int *)&DAT_10009998;
    puStack_30 = &DAT_10009998;
    iVar1 = (**(code **)(*piVar3 + 0xc))(piVar3);
    if (-1 < iVar1) {
      bstrString = (BSTR)CString::AllocSysString((CString *)&puStack_30);
      (**(code **)(*unaff_ESI + 0xb4))(unaff_ESI,bstrString);
      SysFreeString(bstrString);
      (**(code **)(*piVar2 + 8))(piVar2);
    }
    (**(code **)(*piStack_2c + 8))(piStack_2c);
  }
  local_10 = -1;
  ppuStack_28 = (undefined1 **)0x10003b89;
  CString::~CString(local_14 + -0xc);
  ExceptionList = unaff_ESI;
  return 0;
}

/* 10003ba0  OnMessage_411  (MFC message map) */
int __thiscall OnMessage_411(void *this,uint wParam,int lParam)

{
  *(undefined4 *)((int)this + 0x208) = 1;
  COleControl::InvalidateControl(this,(tagRECT *)0x0,1);
  CWnd::MessageBoxA(this,s_Direct3D_has_run_out_of_video_me_1000b554,
                    s_Superscape_Lego_3D_Control_1000b5b8,0x10);
  return 0;
}

/* 10003bd0  GetVersion  (ActiveX dispatch) */
void __thiscall GetVersion(void *this,int *vermajor,int *verminor,int *verbuild)

{
  *vermajor = 5;
  *verminor = 0x33;
  *verbuild = 0xffe;
  return;
}

/* 10003c00  GetSRC  (ActiveX dispatch) */
ushort * __thiscall GetSRC(void *this)

{
  ushort *puVar1;
  void *local_10;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006c98;
  local_c = ExceptionList;
  local_10 = this;
  if (*(int *)((int)this + 0x20c) == 0) {
    ExceptionList = &local_c;
    puVar1 = CString::AllocSysString((CString *)((int)this + 0x240));
    ExceptionList = local_c;
    return puVar1;
  }
  ExceptionList = &local_c;
  CString::CString((CString *)&local_10);
  local_4 = 0;
  puVar1 = CString::AllocSysString((CString *)&local_10);
  local_4 = 0xffffffff;
  CString::~CString((CString *)&local_10);
  ExceptionList = local_c;
  return puVar1;
}

/* 10003c80  SetSRC  (ActiveX dispatch) */
void __thiscall SetSRC(void *this,byte *value)

{
  CString::operator=((CString *)((int)this + 0x240),(char *)value);
  RestartViewer(this);
  return;
}

/* 10003ca0  GetLongProperty  (ActiveX dispatch) */
int __thiscall GetLongProperty(void *this,byte *strObjectName,byte *strPropertyName)

{
  ATOM nAtom;
  ATOM nAtom_00;
  LRESULT LVar1;
  
  LVar1 = 0;
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    nAtom_00 = GlobalAddAtomA((LPCSTR)strPropertyName);
    LVar1 = SendMessageA(*(HWND *)((int)this + 0x1e0),0x421,CONCAT22(nAtom_00,nAtom),0);
    GlobalDeleteAtom(nAtom);
    GlobalDeleteAtom(nAtom_00);
  }
  return LVar1;
}

/* 10003d10  SetLongProperty  (ActiveX dispatch) */
void __thiscall SetLongProperty(void *this,byte *strObjectName,byte *strPropertyName,int nNewValue)

{
  ATOM nAtom;
  ATOM nAtom_00;
  
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    nAtom_00 = GlobalAddAtomA((LPCSTR)strPropertyName);
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x422,CONCAT22(nAtom_00,nAtom),nNewValue);
    GlobalDeleteAtom(nAtom);
    GlobalDeleteAtom(nAtom_00);
  }
  return;
}

/* 10003d80  GetFloatProperty  (ActiveX dispatch) */
float __thiscall GetFloatProperty(void *this,byte *strObjectName,byte *strPropertyName)

{
  ATOM nAtom;
  ATOM nAtom_00;
  float fVar1;
  
  fVar1 = 0.0;
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    nAtom_00 = GlobalAddAtomA((LPCSTR)strPropertyName);
    fVar1 = (float)SendMessageA(*(HWND *)((int)this + 0x1e0),0x423,CONCAT22(nAtom_00,nAtom),0);
    GlobalDeleteAtom(nAtom);
    GlobalDeleteAtom(nAtom_00);
  }
  return fVar1;
}

/* 10003e00  SetFloatProperty  (ActiveX dispatch) */
void __thiscall
SetFloatProperty(void *this,byte *strObjectName,byte *strPropertyName,float flNewValue)

{
  ATOM nAtom;
  ATOM nAtom_00;
  
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    nAtom_00 = GlobalAddAtomA((LPCSTR)strPropertyName);
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x424,CONCAT22(nAtom_00,nAtom),(LPARAM)flNewValue);
    GlobalDeleteAtom(nAtom);
    GlobalDeleteAtom(nAtom_00);
  }
  return;
}

/* 10003e70  GetStringProperty  (ActiveX dispatch) */
ushort * __thiscall GetStringProperty(void *this,byte *strObjectName,byte *strPropertyName)

{
  ATOM nAtom;
  ATOM nAtom_00;
  LRESULT LVar1;
  char *lpBuffer;
  ushort *puVar2;
  void *local_10;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006cb8;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  local_10 = this;
  CString::CString((CString *)&local_10);
  local_4 = 0;
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    nAtom_00 = GlobalAddAtomA((LPCSTR)strPropertyName);
    LVar1 = SendMessageA(*(HWND *)((int)this + 0x1e0),0x425,CONCAT22(nAtom_00,nAtom),0);
    lpBuffer = CString::GetBufferSetLength((CString *)&local_10,0x100);
    GlobalGetAtomNameA((ATOM)LVar1,lpBuffer,0x100);
    CString::ReleaseBuffer((CString *)&local_10,-1);
    GlobalDeleteAtom((ATOM)LVar1);
    GlobalDeleteAtom(nAtom);
    GlobalDeleteAtom(nAtom_00);
  }
  puVar2 = CString::AllocSysString((CString *)&local_10);
  local_4 = 0xffffffff;
  CString::~CString((CString *)&local_10);
  ExceptionList = local_c;
  return puVar2;
}

/* 10003f50  SetStringProperty  (ActiveX dispatch) */
void __thiscall
SetStringProperty(void *this,byte *strObjectName,byte *strPropertyName,byte *strNewValue)

{
  ATOM nAtom;
  ATOM nAtom_00;
  ATOM nAtom_01;
  
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    nAtom_00 = GlobalAddAtomA((LPCSTR)strPropertyName);
    nAtom_01 = GlobalAddAtomA((LPCSTR)strNewValue);
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x426,CONCAT22(nAtom_00,nAtom),(uint)nAtom_01);
    GlobalDeleteAtom(nAtom);
    GlobalDeleteAtom(nAtom_00);
    GlobalDeleteAtom(nAtom_01);
  }
  return;
}

/* 10003fd0  GetBoolProperty  (ActiveX dispatch) */
int __thiscall GetBoolProperty(void *this,byte *strObjectName,byte *strPropertyName)

{
  ATOM nAtom;
  ATOM nAtom_00;
  LRESULT LVar1;
  
  LVar1 = 0;
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    nAtom_00 = GlobalAddAtomA((LPCSTR)strPropertyName);
    LVar1 = SendMessageA(*(HWND *)((int)this + 0x1e0),0x427,CONCAT22(nAtom_00,nAtom),0);
    GlobalDeleteAtom(nAtom);
    GlobalDeleteAtom(nAtom_00);
  }
  return LVar1;
}

/* 10004040  SetBoolProperty  (ActiveX dispatch) */
void __thiscall SetBoolProperty(void *this,byte *strObjectName,byte *strPropertyName,int fNewValue)

{
  ATOM nAtom;
  ATOM nAtom_00;
  
  if (*(int *)((int)this + 0x1e0) != 0) {
    nAtom = GlobalAddAtomA((LPCSTR)strObjectName);
    nAtom_00 = GlobalAddAtomA((LPCSTR)strPropertyName);
    SendMessageA(*(HWND *)((int)this + 0x1e0),0x428,CONCAT22(nAtom_00,nAtom),fNewValue);
    GlobalDeleteAtom(nAtom);
    GlobalDeleteAtom(nAtom_00);
  }
  return;
}

/* 100040b0  RaiseSclEvent  (inferred) */
int __thiscall RaiseSclEvent(void *this,uint wParam,int lParam)

{
  COleControl::FireEvent(this,(long)this,(uchar *)0x6);
  return 0;
}

/* 100040d0  ChangedPriorityClass  (ActiveX dispatch) */
void __thiscall ChangedPriorityClass(void *this)

{
  SendMessageA(*(HWND *)((int)this + 0x1e0),0x429,(int)*(short *)((int)this + 0x232),0);
  return;
}

/* 100040f0  MovementEvent  (inferred) */
int __thiscall MovementEvent(void *this,uint wParam,int lParam)

{
  undefined2 uStack_14;
  undefined4 local_12;
  undefined2 local_e;
  undefined4 local_4;
  
  uStack_14 = 0;
  local_12 = 0;
  local_e = 0;
  COleControl::FireEvent((COleControl *)&uStack_14,(long)this,(uchar *)0x7);
  local_4 = 6;
  SendMessageA(*(HWND *)((int)this + 0x1e0),0x4a,*(WPARAM *)((int)this + 0x20),(LPARAM)&local_4);
  return 0;
}

/* 10004180  EnableGetMovementValues  (ActiveX dispatch) */
void __thiscall EnableGetMovementValues(void *this,int enable)

{
  SendMessageA(*(HWND *)((int)this + 0x1e0),0x42a,enable,0);
  return;
}

/* 100041a0  OnMessage_419  (MFC message map) */
int __thiscall OnMessage_419(void *this,uint wParam,int lParam)

{
  COleControl::FireEvent(this,(long)this,(uchar *)0x8);
  return 0;
}

/* 100041c0  OnMessage_41A  (MFC message map) */
int __thiscall OnMessage_41A(void *this,uint wParam,int lParam)

{
  COleControl::FireEvent(this,(long)this,(uchar *)0x9);
  return 0;
}

/* 100041e0  EnableMouse  (ActiveX dispatch) */
void __thiscall EnableMouse(void *this,int enable)

{
  SendMessageA(*(HWND *)((int)this + 0x1e0),0x42b,enable,0);
  return;
}

/* 10004200  FUN_10004200  (function table) */
void __fastcall FUN_10004200(int *param_1)

{
                    /* WARNING: Could not recover jumptable at 0x10004202. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(*param_1 + 0x170))();
  return;
}

/* 10004210  FUN_10004210  (function table) */
void __fastcall FUN_10004210(int *param_1)

{
                    /* WARNING: Could not recover jumptable at 0x10004212. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(*param_1 + 0x174))();
  return;
}

/* 10004220  FUN_10004220  (function table) */
CGdiObject * __thiscall FUN_10004220(void *this,byte param_1)

{
  FUN_10004240(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 10004240  FUN_10004240  (analyzer) */
void __fastcall FUN_10004240(CGdiObject *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  puStack_8 = &LAB_10006cd8;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  *(undefined ***)param_1 = &PTR_GetRuntimeClass_10009140;
  local_4 = 0;
  CGdiObject::DeleteObject(param_1);
  *(undefined ***)param_1 = &PTR_GetRuntimeClass_10009128;
  ExceptionList = local_c;
  return;
}

/* 10004290  FUN_10004290  (function table) */
CGdiObject * __thiscall FUN_10004290(void *this,byte param_1)

{
  FUN_100042b0(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 100042b0  FUN_100042b0  (analyzer) */
void __fastcall FUN_100042b0(CGdiObject *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  puStack_8 = &LAB_10006cf8;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  *(undefined ***)param_1 = &PTR_GetRuntimeClass_10009140;
  local_4 = 0;
  CGdiObject::DeleteObject(param_1);
  *(undefined ***)param_1 = &PTR_GetRuntimeClass_10009128;
  ExceptionList = local_c;
  return;
}

/* 10004300  FUN_10004300  (function table) */
void __fastcall FUN_10004300(int param_1)

{
  EnableWindow(*(HWND *)(param_1 + 0x20),0);
  return;
}

/* 10004310  FUN_10004310  (function table) */
void __fastcall FUN_10004310(int param_1)

{
  EnableWindow(*(HWND *)(param_1 + 0x20),1);
  return;
}

/* 10004320  FUN_10004320  (function table) */
bool __fastcall FUN_10004320(int param_1)

{
  return *(int *)(param_1 + 0x24) != 0;
}

/* 10004330  FUN_10004330  (analyzer) */
undefined4 * __fastcall FUN_10004330(undefined4 *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006d18;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  FUN_10001220(param_1);
  local_4 = 0;
  param_1[2] = 0;
  CString::CString((CString *)(param_1 + 3));
  param_1[4] = 0;
  param_1[5] = 0;
  param_1[6] = 0;
  param_1[7] = 0;
  *param_1 = &PTR_FUN_10009170;
  ExceptionList = local_c;
  return param_1;
}

/* 10004390  FUN_10004390  (analyzer) */
void __fastcall FUN_10004390(undefined4 *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  uint local_4;
  
  puStack_8 = &LAB_10006d43;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  *param_1 = &PTR_FUN_10009170;
  local_4 = 1;
  if (param_1[2] != 0) {
    RemoveTemporaryWorld((int)param_1);
  }
  local_4 = local_4 & 0xffffff00;
  CString::~CString((CString *)(param_1 + 3));
  local_4 = 0xffffffff;
  FUN_10001230(param_1);
  ExceptionList = local_c;
  return;
}

/* 10004400  FUN_10004400  (analyzer) */
void __thiscall FUN_10004400(void *this,undefined4 param_1)

{
  *(undefined4 *)((int)this + 0x10) = param_1;
  return;
}

/* 10004410  ChooseTemporaryFilename  (inferred) */
CString * __cdecl ChooseTemporaryFilename(CString *param_1,undefined4 param_2)

{
  char cVar1;
  DWORD DVar2;
  uint uVar3;
  char *pcVar4;
  undefined4 local_20c;
  CHAR local_208 [260];
  CHAR local_104 [260];
  
  local_20c = 0;
  GetTempPathA(0x104,local_208);
  uVar3 = 0xffffffff;
  pcVar4 = local_208;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    cVar1 = *pcVar4;
    pcVar4 = pcVar4 + 1;
  } while (cVar1 != '\0');
  if (local_208[~uVar3 - 2] == '\\') {
    uVar3 = 0xffffffff;
    pcVar4 = local_208;
    do {
      if (uVar3 == 0) break;
      uVar3 = uVar3 - 1;
      cVar1 = *pcVar4;
      pcVar4 = pcVar4 + 1;
    } while (cVar1 != '\0');
    local_208[~uVar3 - 2] = '\0';
  }
  uVar3 = 0;
  do {
    wsprintfA(local_104,s__s_vis_x_s_1000b5d4,local_208,uVar3,param_2);
    DVar2 = GetFileAttributesA(local_104);
    if (DVar2 == 0xffffffff) break;
    uVar3 = uVar3 + 1;
  } while (uVar3 < 0xffff);
  CString::CString(param_1,local_104);
  return param_1;
}

/* 100044c0  OpenTemporaryWorld  (inferred) */
bool __thiscall OpenTemporaryWorld(void *this,CFile *param_1)

{
  CFile *this_00;
  int iVar1;
  undefined *puVar2;
  CString *pCVar3;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  this_00 = param_1;
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006d62;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  CString::LockBuffer((CString *)param_1);
  iVar1 = CString::ReverseFind((CString *)this_00,'.');
  if (iVar1 < 0) {
    puVar2 = &DAT_1000b5e0;
  }
  else {
    puVar2 = (undefined *)(iVar1 + *(int *)this_00);
  }
  pCVar3 = ChooseTemporaryFilename((CString *)&param_1,puVar2);
  local_4 = 0;
  CString::operator=((CString *)((int)this + 0xc),pCVar3);
  local_4 = 0xffffffff;
  CString::~CString((CString *)&param_1);
  CString::UnlockBuffer((CString *)this_00);
  param_1 = operator_new(0x10);
  local_4 = 1;
  if (param_1 == (CFile *)0x0) {
    iVar1 = 0;
  }
  else {
    iVar1 = CFile::CFile(param_1,*(char **)((int)this + 0xc),0x1001);
  }
  *(int *)((int)this + 8) = iVar1;
  ExceptionList = local_c;
  return iVar1 != 0;
}

/* 10004590  LoadEmbeddedWorld  (inferred) */
int __thiscall LoadEmbeddedWorld(void *this,HGLOBAL param_1)

{
  int iVar1;
  undefined4 *puVar2;
  
  iVar1 = (**(code **)(*(int *)this + 4))(param_1);
  if (iVar1 != 0) {
    puVar2 = GlobalLock(param_1);
    (**(code **)(**(int **)((int)this + 8) + 0x40))(puVar2 + 1,*puVar2);
    (**(code **)(**(int **)((int)this + 8) + 0x54))();
    StartViewerProcess(*(void **)((int)this + 0x10),*(undefined4 *)((int)this + 0xc));
  }
  return iVar1;
}

/* 100045e0  AppendWorldBytes  (inferred) */
void __thiscall AppendWorldBytes(void *this,undefined4 param_1,undefined4 param_2)

{
  (**(code **)(**(int **)((int)this + 8) + 0x40))(param_1,param_2);
  return;
}

/* 10004600  FUN_10004600  (function table) */
undefined4 FUN_10004600(void)

{
  return 0xffffffff;
}

/* 10004610  FinishWorldAndStartViewer  (inferred) */
void __fastcall FinishWorldAndStartViewer(int param_1)

{
  (**(code **)(**(int **)(param_1 + 8) + 0x54))();
  StartViewerProcess(*(void **)(param_1 + 0x10),*(undefined4 *)(param_1 + 0xc));
  return;
}

/* 10004630  RemoveTemporaryWorld  (inferred) */
void __fastcall RemoveTemporaryWorld(int param_1)

{
  DWORD DVar1;
  
  if (*(int **)(param_1 + 8) != (int *)0x0) {
    (**(code **)(**(int **)(param_1 + 8) + 0x4c))();
    if (*(int **)(param_1 + 8) != (int *)0x0) {
      (**(code **)(**(int **)(param_1 + 8) + 4))(1);
    }
    *(undefined4 *)(param_1 + 8) = 0;
  }
  DVar1 = GetFileAttributesA(*(LPCSTR *)(param_1 + 0xc));
  if (DVar1 != 0xffffffff) {
    CFile::Remove(*(char **)(param_1 + 0xc));
  }
  return;
}

/* 10004670  FUN_10004670  (function table) */
void __thiscall FUN_10004670(void *this,int param_1,int param_2,undefined4 param_3)

{
  *(int *)((int)this + 0x14) = param_1;
  if (((param_1 == 4) || (param_1 == 5)) || (param_1 == 6)) {
    *(int *)((int)this + 0x18) = param_2;
    *(undefined4 *)((int)this + 0x1c) = param_3;
    if (param_2 != 0) {
      FUN_10003aa0(*(COleControl **)((int)this + 0x10));
    }
  }
  else if (param_1 == 100) {
    FUN_10003aa0(*(COleControl **)((int)this + 0x10));
    return;
  }
  return;
}

/* 100046f0  FUN_100046f0  (analyzer) */
float10 __fastcall FUN_100046f0(int param_1)

{
  if (*(int *)(param_1 + 0x18) == 0) {
    return (float10)0.0;
  }
  return (float10)((uint)(*(int *)(param_1 + 0x18) * 100) / *(uint *)(param_1 + 0x1c));
}

/* 10004730  FUN_10004730  (function table) */
void __fastcall FUN_10004730(int *param_1)

{
  (**(code **)(*param_1 + 0x1c))(100,0,0);
  FUN_10001280(param_1);
  return;
}

/* 10004750  FUN_10004750  (analyzer) */
void __cdecl
FUN_10004750(undefined4 param_1,LPCSTR param_2,char *param_3,LPBYTE param_4,DWORD param_5)

{
  char cVar1;
  LSTATUS LVar2;
  uint uVar3;
  uint uVar4;
  BYTE *pBVar5;
  char *pcVar6;
  HKEY local_10c;
  DWORD local_108;
  DWORD local_104;
  char local_100 [256];
  
  sprintf(local_100,s__s__s_1000b5e8,s_Software_Superscape_Superscape_L_1000b5f0,param_1);
  LVar2 = RegOpenKeyExA((HKEY)0x80000001,local_100,0,1,&local_10c);
  if (LVar2 == 0) {
    local_108 = param_5;
    LVar2 = RegQueryValueExA(local_10c,param_2,(LPDWORD)0x0,&local_104,param_4,&local_108);
    if (LVar2 == 0) {
      return;
    }
  }
  LVar2 = RegOpenKeyExA((HKEY)0x80000002,local_100,0,1,&local_10c);
  if (LVar2 == 0) {
    local_108 = param_5;
    LVar2 = RegQueryValueExA(local_10c,param_2,(LPDWORD)0x0,&local_104,param_4,&local_108);
    if (LVar2 == 0) {
      return;
    }
  }
  uVar3 = 0xffffffff;
  do {
    pcVar6 = param_3;
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar6 = param_3 + 1;
    cVar1 = *param_3;
    param_3 = pcVar6;
  } while (cVar1 != '\0');
  uVar3 = ~uVar3;
  pBVar5 = (BYTE *)(pcVar6 + -uVar3);
  for (uVar4 = uVar3 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
    *(undefined4 *)param_4 = *(undefined4 *)pBVar5;
    pBVar5 = pBVar5 + 4;
    param_4 = param_4 + 4;
  }
  for (uVar3 = uVar3 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
    *param_4 = *pBVar5;
    pBVar5 = pBVar5 + 1;
    param_4 = param_4 + 1;
  }
  return;
}

/* 10004840  FUN_10004840  (function table) */
void FUN_10004840(void)

{
  FUN_10004850();
  FUN_10004860();
  return;
}

/* 10004850  FUN_10004850  (analyzer) */
void FUN_10004850(void)

{
  FUN_10004890((CWinApp *)&DAT_1000f870);
  return;
}

/* 10004860  FUN_10004860  (analyzer) */
void FUN_10004860(void)

{
  FUN_10006730(FUN_10004870);
  return;
}

/* 10004870  FUN_10004870  (code operand) */
void FUN_10004870(void)

{
  CWinApp::~CWinApp((CWinApp *)&DAT_1000f870);
  return;
}

/* 10004880  ~CWinApp  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004890  FUN_10004890  (analyzer) */
CWinApp * __fastcall FUN_10004890(CWinApp *param_1)

{
  CWinApp::CWinApp(param_1,(char *)0x0);
  *(undefined ***)param_1 = &PTR_GetRuntimeClass_100091b0;
  return param_1;
}

/* 100048b0  FUN_100048b0  (function table) */
CWinApp * __thiscall FUN_100048b0(void *this,byte param_1)

{
  CWinApp::~CWinApp(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 100048d0  InitInstance  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048e0  ExitInstance  (function table) */
/* Forwarding thunk. See assembly. */

/* 100048f0  DllRegisterServer  (analyzer) */
undefined4 DllRegisterServer(void)

{
  AFX_MODULE_STATE *pAVar1;
  int iVar2;
  AFX_MODULE_STATE *local_10;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
                    /* 0x48f0  3  DllRegisterServer */
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006d78;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  pAVar1 = (AFX_MODULE_STATE *)FUN_1000650f();
  local_10 = AfxSetModuleState(pAVar1);
  local_4 = 0;
  pAVar1 = AfxGetModuleState();
  iVar2 = AfxOleRegisterTypeLib
                    (*(HINSTANCE__ **)(pAVar1 + 8),(_GUID *)&DAT_10009198,(char *)0x0,(char *)0x0);
  if (iVar2 == 0) {
    local_4 = 0xffffffff;
    AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&local_10);
    ExceptionList = local_c;
    return 0x80040200;
  }
  iVar2 = COleObjectFactory::UpdateRegistryAll(1);
  local_4 = 0xffffffff;
  if (iVar2 == 0) {
    AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&local_10);
    ExceptionList = local_c;
    return 0x80040201;
  }
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&local_10);
  ExceptionList = local_c;
  return 0;
}

/* 100049b0  DllUnregisterServer  (analyzer) */
undefined4 DllUnregisterServer(void)

{
  AFX_MODULE_STATE *pAVar1;
  int iVar2;
  AFX_MODULE_STATE *local_10;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
                    /* 0x49b0  4  DllUnregisterServer */
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006d98;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  pAVar1 = (AFX_MODULE_STATE *)FUN_1000650f();
  local_10 = AfxSetModuleState(pAVar1);
  local_4 = 0;
  iVar2 = AfxOleUnregisterTypeLib((_GUID *)&DAT_10009198,0,0,0);
  if (iVar2 == 0) {
    local_4 = 0xffffffff;
    AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&local_10);
    ExceptionList = local_c;
    return 0x80040200;
  }
  iVar2 = COleObjectFactory::UpdateRegistryAll(0);
  local_4 = 0xffffffff;
  if (iVar2 == 0) {
    AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&local_10);
    ExceptionList = local_c;
    return 0x80040201;
  }
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&local_10);
  ExceptionList = local_c;
  return 0;
}

/* 10004a60  FUN_10004a60  (function table) */
COlePropertyPage * FUN_10004a60(void)

{
  COlePropertyPage *pCVar1;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006dba;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  pCVar1 = operator_new(0x1ac);
  local_4 = 0;
  if (pCVar1 == (COlePropertyPage *)0x0) {
    ExceptionList = local_c;
    return (COlePropertyPage *)0x0;
  }
  pCVar1 = FUN_10004bd0(pCVar1);
  ExceptionList = local_c;
  return pCVar1;
}

/* 10004ac0  FUN_10004ac0  (function table) */
undefined ** FUN_10004ac0(void)

{
  return &PTR_s_CGeneralPropPage_10009258;
}

/* 10004ad0  FUN_10004ad0  (function table) */
void FUN_10004ad0(void)

{
  FUN_10004ae0();
  FUN_10004b30();
  return;
}

/* 10004ae0  FUN_10004ae0  (analyzer) */
void FUN_10004ae0(void)

{
  FUN_10004b00(&DAT_1000f990,(_GUID *)&DAT_10009290,
               (CRuntimeClass *)&PTR_s_CGeneralPropPage_10009258,0,"SS3D.SS3DLegoControlPropPage.1")
  ;
  return;
}

/* 10004b00  FUN_10004b00  (analyzer) */
COleObjectFactory * __thiscall
FUN_10004b00(void *this,_GUID *param_1,CRuntimeClass *param_2,int param_3,char *param_4)

{
  COleObjectFactory::COleObjectFactory(this,param_1,param_2,param_3,param_4);
  *(undefined ***)this = &PTR_GetRuntimeClass_10009388;
  return this;
}

/* 10004b30  FUN_10004b30  (analyzer) */
void FUN_10004b30(void)

{
  FUN_10006730(FUN_10004b40);
  return;
}

/* 10004b40  FUN_10004b40  (code operand) */
void FUN_10004b40(void)

{
  if ((DAT_1000f938 & 1) == 0) {
    DAT_1000f938 = DAT_1000f938 | 1;
    FUN_100053d0((COleObjectFactory *)&DAT_1000f990);
    return;
  }
  return;
}

/* 10004b60  FUN_10004b60  (function table) */
undefined4 FUN_10004b60(undefined4 *param_1)

{
  *param_1 = 0xcc0772d4;
  param_1[1] = 0x11d1cafc;
  param_1[2] = 0xa000d5a9;
  param_1[3] = 0x3c44a24;
  return 0;
}

/* 10004b90  FUN_10004b90  (function table) */
void __thiscall FUN_10004b90(void *this,int param_1)

{
  AFX_MODULE_STATE *pAVar1;
  
  if (param_1 == 0) {
    AfxOleUnregisterClass((_GUID *)((int)this + 0x28),(char *)0x0);
    return;
  }
  pAVar1 = AfxGetModuleState();
  AfxOleRegisterPropertyPageClass(*(HINSTANCE__ **)(pAVar1 + 8),(_GUID *)((int)this + 0x28),2);
  return;
}

/* 10004bd0  FUN_10004bd0  (analyzer) */
COlePropertyPage * __fastcall FUN_10004bd0(COlePropertyPage *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006e10;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  COlePropertyPage::COlePropertyPage(param_1,100,3);
  local_4 = 0;
  CWnd::CWnd((CWnd *)(param_1 + 0xd8));
  *(undefined ***)(param_1 + 0xd8) = &PTR_GetRuntimeClass_100095b0;
  local_4._0_1_ = 1;
  CWnd::CWnd((CWnd *)(param_1 + 0x118));
  *(undefined ***)(param_1 + 0x118) = &PTR_GetRuntimeClass_100094f0;
  local_4._0_1_ = 2;
  CWnd::CWnd((CWnd *)(param_1 + 0x158));
  *(undefined ***)(param_1 + 0x158) = &PTR_GetRuntimeClass_100095b0;
  local_4._0_1_ = 3;
  CString::CString((CString *)(param_1 + 0x1a8));
  local_4 = CONCAT31(local_4._1_3_,4);
  *(undefined ***)param_1 = &PTR_FUN_10009400;
  *(undefined4 *)(param_1 + 0x198) = 0xffffffff;
  *(undefined4 *)(param_1 + 0x19c) = 0xffffffff;
  *(undefined4 *)(param_1 + 0x1a0) = 0;
  *(undefined4 *)(param_1 + 0x1a4) = 0;
  COlePropertyPage::SetHelpInfo
            (param_1,s_3D_Control_properties_1000b644,s_ss3d_hlp_1000b65c,0xf425f);
  ExceptionList = local_c;
  return param_1;
}

/* 10004cb0  FUN_10004cb0  (function table) */
COlePropertyPage * __thiscall FUN_10004cb0(void *this,byte param_1)

{
  FUN_10004cd0(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 10004cd0  FUN_10004cd0  (analyzer) */
void __fastcall FUN_10004cd0(COlePropertyPage *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  int local_4;
  
  puStack_8 = &LAB_10006e52;
  local_c = ExceptionList;
  local_4 = 3;
  ExceptionList = &local_c;
  CString::~CString((CString *)(param_1 + 0x1a8));
  local_4._0_1_ = 2;
  CButton::~CButton((CButton *)(param_1 + 0x158));
  local_4._0_1_ = 1;
  CEdit::~CEdit((CEdit *)(param_1 + 0x118));
  local_4 = (uint)local_4._1_3_ << 8;
  CButton::~CButton((CButton *)(param_1 + 0xd8));
  local_4 = 0xffffffff;
  COlePropertyPage::~COlePropertyPage(param_1);
  ExceptionList = local_c;
  return;
}

/* 10004d50  FUN_10004d50  (function table) */
void __thiscall FUN_10004d50(void *this,CDataExchange *param_1)

{
  CString *this_00;
  CDataExchange *pCVar1;
  CWnd *this_01;
  IDispatch **ppIVar2;
  HRESULT HVar3;
  LRESULT LVar4;
  CString *pCVar5;
  undefined4 *puVar6;
  int iVar7;
  int iVar8;
  uint wParam;
  CWnd *local_2c;
  CWnd *local_28;
  undefined4 *puStack_24;
  undefined **local_20;
  undefined4 *local_1c;
  void *pvStack_c;
  undefined1 *puStack_8;
  int local_4;
  
  pCVar1 = param_1;
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006e78;
  pvStack_c = ExceptionList;
  local_28 = (CWnd *)((int)this + 0xd8);
  ExceptionList = &pvStack_c;
  DDX_Control(param_1,0x130,local_28);
  local_2c = (CWnd *)((int)this + 0x118);
  DDX_Control(pCVar1,0x12f,local_2c);
  DDX_Control(pCVar1,0x131,(CWnd *)((int)this + 0x158));
  DDP_Text(pCVar1,0x132,(int *)((int)this + 0x198),s_PaletteMode_1000b144);
  DDX_CBIndex(pCVar1,0x132,(int *)((int)this + 0x198));
  DDP_Text(pCVar1,0x133,(int *)((int)this + 0x19c),s_PriorityClass_1000b134);
  DDX_CBIndex(pCVar1,0x133,(int *)((int)this + 0x19c));
  DDP_Check(pCVar1,0x135,(int *)((int)this + 0x1a0),s_DisableHWDetect_1000b124);
  DDX_Check(pCVar1,0x135,(int *)((int)this + 0x1a0));
  DDP_Check(pCVar1,0x134,(int *)((int)this + 0x1a4),s_HideFrame_1000b2b4);
  DDX_Check(pCVar1,0x134,(int *)((int)this + 0x1a4));
  ppIVar2 = COlePropertyPage::GetObjectArray(this,(ulong *)&param_1);
  CPtrArray::CPtrArray((CPtrArray *)&local_20);
  local_20 = &PTR_GetRuntimeClass_10009678;
  iVar8 = 0;
  local_4 = 0;
  CPtrArray::SetSize((CPtrArray *)&local_20,(int)param_1,-1);
  if (0 < (int)param_1) {
    do {
      HVar3 = (*ppIVar2[iVar8]->lpVtbl->QueryInterface)
                        (ppIVar2[iVar8],(IID *)&DAT_10008790,(void **)(local_1c + iVar8));
      if (HVar3 < 0) goto LAB_1000507e;
      iVar8 = iVar8 + 1;
    } while (iVar8 < (int)param_1);
  }
  if (*(int *)pCVar1 != 0) {
    LVar4 = SendMessageA(*(HWND *)((int)this + 0x178),0xf0,0,0);
    iVar8 = 0;
    if (0 < (int)param_1) {
      do {
        (**(code **)(*(int *)local_1c[iVar8] + 0x14))((int *)local_1c[iVar8],(int)this + 0x1a8);
        if (LVar4 != 0) {
          (**(code **)(*(int *)puStack_24[iVar8] + 0x18))((int *)puStack_24[iVar8]);
        }
        (**(code **)(*(int *)puStack_24[iVar8] + 0x1c))((int *)puStack_24[iVar8]);
        iVar8 = iVar8 + 1;
      } while (iVar8 < (int)param_1);
    }
    goto LAB_10005058;
  }
  pCVar5 = (CString *)(**(code **)(*(int *)*local_1c + 0x10))((int *)*local_1c,&puStack_24);
  this_00 = (CString *)((int)this + 0x1a8);
  pvStack_c._0_1_ = 1;
  CString::operator=(this_00,pCVar5);
  pvStack_c = (void *)((uint)pvStack_c._1_3_ << 8);
  CString::~CString((CString *)&local_2c);
  iVar8 = 1;
  if (1 < local_4) {
    do {
      puVar6 = (undefined4 *)
               (**(code **)(*(int *)puStack_24[iVar8] + 0x10))((int *)puStack_24[iVar8],&local_2c);
      pvStack_c._0_1_ = 2;
      iVar7 = _mbscmp(*(uchar **)this_00,(uchar *)*puVar6);
      pvStack_c = (void *)((uint)pvStack_c._1_3_ << 8);
      CString::~CString((CString *)&local_2c);
      if (iVar7 != 0) {
        CString::Empty(this_00);
        break;
      }
      iVar8 = iVar8 + 1;
    } while (iVar8 < local_4);
  }
  iVar8 = (**(code **)(*(int *)*puStack_24 + 0xc))((int *)*puStack_24);
  wParam = (uint)(iVar8 != 0);
  iVar8 = 1;
  if (1 < (int)param_1) {
    do {
      iVar7 = (**(code **)(*(int *)local_1c[iVar8] + 0xc))((int *)local_1c[iVar8]);
      if (-(uint)(iVar7 != 0) != -wParam) {
        wParam = 2;
        break;
      }
      iVar8 = iVar8 + 1;
    } while (iVar8 < (int)param_1);
  }
  SendMessageA(*(HWND *)((int)this + 0x178),0xf1,wParam,0);
  this_01 = local_2c;
  if (wParam == 0) {
    CWnd::SetWindowTextA(local_2c,(char *)*ppIVar2);
LAB_1000504d:
    iVar8 = 1;
  }
  else {
    if (wParam == 1) {
      CWnd::SetWindowTextA(local_2c,&DAT_1000f86c);
      CWnd::EnableWindow(this_01,0);
      goto LAB_1000504d;
    }
    CWnd::SetWindowTextA(local_2c,&DAT_1000f86c);
    CWnd::EnableWindow(this_01,0);
    iVar8 = 0;
  }
  CWnd::EnableWindow(local_28,iVar8);
LAB_10005058:
  iVar8 = 0;
  if (0 < (int)param_1) {
    do {
      (**(code **)(*(int *)local_1c[iVar8] + 8))((int *)local_1c[iVar8]);
      iVar8 = iVar8 + 1;
    } while (iVar8 < (int)param_1);
  }
  DDP_PostProcessing(pCVar1);
LAB_1000507e:
  local_4 = 0xffffffff;
  CPtrArray::~CPtrArray((CPtrArray *)&local_20);
  ExceptionList = pvStack_c;
  return;
}

/* 100050b0  ~CPtrArray  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100050c0  FUN_100050c0  (function table) */
CPtrArray * __thiscall FUN_100050c0(void *this,byte param_1)

{
  CPtrArray::~CPtrArray(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 100050e0  FUN_100050e0  (function table) */
undefined ** FUN_100050e0(void)

{
  return &PTR_FUN_100092a0;
}

/* 100050f0  FUN_100050f0  (function table) */
void __fastcall FUN_100050f0(CWnd *param_1)

{
  int iVar1;
  CString *pCVar2;
  LRESULT LVar3;
  CDialog local_20c [2];
  CString aCStack_20a [2];
  CFileDialog local_208 [172];
  CString local_15c [332];
  void *local_10;
  void *pvStack_c;
  undefined1 *local_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  local_8 = &LAB_10006eb1;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  CFileDialog::CFileDialog
            (local_208,1,&DAT_1000b5e0,*(char **)(param_1 + 0x1a8),4,
             s_XVR_Files____xvr____xvr_All_File_1000b668,param_1);
  local_4 = 0;
  iVar1 = CFileDialog::DoModal(local_208);
  if (iVar1 == 1) {
    iVar1 = CWnd::IsWindowEnabled(param_1 + 0x118);
    if (iVar1 != 0) {
      pCVar2 = (CString *)CFileDialog::GetPathName(local_208);
      local_8._0_1_ = 1;
      CString::operator=((CString *)(param_1 + 0x1a8),pCVar2);
      local_8 = (undefined1 *)((uint)local_8._1_3_ << 8);
      CString::~CString((CString *)(local_20c + -4));
      LVar3 = SendMessageA(*(HWND *)(param_1 + 0x178),0xf0,0,0);
      if (LVar3 == 0) {
        CWnd::SetWindowTextA(param_1 + 0x118,*(char **)(param_1 + 0x1a8));
      }
    }
  }
  local_8 = (undefined1 *)0x2;
  CString::~CString(local_15c);
  local_8 = (undefined1 *)0xffffffff;
  CDialog::~CDialog(local_20c);
  ExceptionList = local_10;
  return;
}

/* 10005200  FUN_10005200  (analyzer) */
void __fastcall FUN_10005200(CDialog *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  puStack_8 = &LAB_10006ec8;
  local_c = ExceptionList;
  local_4 = 0;
  ExceptionList = &local_c;
  CString::~CString((CString *)(param_1 + 0xb0));
  local_4 = 0xffffffff;
  CDialog::~CDialog(param_1);
  ExceptionList = local_c;
  return;
}

/* 10005250  FUN_10005250  (function table) */
void __fastcall FUN_10005250(int param_1)

{
  LRESULT LVar1;
  int iVar2;
  
  LVar1 = SendMessageA(*(HWND *)(param_1 + 0x178),0xf0,0,0);
  if (LVar1 == 0) {
    iVar2 = 1;
  }
  else {
    if (LVar1 != 1) goto LAB_10005297;
    CWnd::SetWindowTextA((CWnd *)(param_1 + 0x118),&DAT_1000f86c);
    iVar2 = 0;
  }
  CWnd::EnableWindow((CWnd *)(param_1 + 0x118),iVar2);
LAB_10005297:
  CWnd::EnableWindow((CWnd *)(param_1 + 0xd8),1);
  return;
}

/* 100052b0  FUN_100052b0  (function table) */
void __fastcall FUN_100052b0(int param_1)

{
  CWnd::GetWindowTextA((CWnd *)(param_1 + 0x118),(CString *)(param_1 + 0x1a8));
  return;
}

/* 100052d0  FUN_100052d0  (function table) */
COlePropertyPage * FUN_100052d0(void)

{
  COlePropertyPage *pCVar1;
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006eea;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  pCVar1 = operator_new(0x4d8);
  local_4 = 0;
  if (pCVar1 == (COlePropertyPage *)0x0) {
    ExceptionList = local_c;
    return (COlePropertyPage *)0x0;
  }
  pCVar1 = FUN_10005480(pCVar1);
  ExceptionList = local_c;
  return pCVar1;
}

/* 10005330  FUN_10005330  (function table) */
undefined * FUN_10005330(void)

{
  return classCOlePropertyPage_exref;
}

/* 10005340  FUN_10005340  (function table) */
undefined ** FUN_10005340(void)

{
  return &PTR_s_CBarPropPage_10009308;
}

/* 10005350  FUN_10005350  (function table) */
void FUN_10005350(void)

{
  FUN_10005360();
  FUN_100053e0();
  return;
}

/* 10005360  FUN_10005360  (analyzer) */
void FUN_10005360(void)

{
  FUN_10005380(&DAT_1000f940,(_GUID *)&DAT_10009340,(CRuntimeClass *)&PTR_s_CBarPropPage_10009308,0,
               "SS3D.SS3DLegoControlPropPage.2");
  return;
}

/* 10005380  FUN_10005380  (analyzer) */
COleObjectFactory * __thiscall
FUN_10005380(void *this,_GUID *param_1,CRuntimeClass *param_2,int param_3,char *param_4)

{
  COleObjectFactory::COleObjectFactory(this,param_1,param_2,param_3,param_4);
  *(undefined ***)this = &PTR_GetRuntimeClass_10009690;
  return this;
}

/* 100053b0  FUN_100053b0  (function table) */
COleObjectFactory * __thiscall FUN_100053b0(void *this,byte param_1)

{
  FUN_100053d0(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 100053d0  FUN_100053d0  (analyzer) */
void __fastcall FUN_100053d0(COleObjectFactory *param_1)

{
                    /* WARNING: Could not recover jumptable at 0x10005ec6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  COleObjectFactory::~COleObjectFactory(param_1);
  return;
}

/* 100053e0  FUN_100053e0  (analyzer) */
void FUN_100053e0(void)

{
  FUN_10006730(FUN_100053f0);
  return;
}

/* 100053f0  FUN_100053f0  (code operand) */
void FUN_100053f0(void)

{
  if ((DAT_1000f93c & 1) == 0) {
    DAT_1000f93c = DAT_1000f93c | 1;
    FUN_100053d0((COleObjectFactory *)&DAT_1000f940);
    return;
  }
  return;
}

/* 10005410  FUN_10005410  (function table) */
undefined4 FUN_10005410(undefined4 *param_1)

{
  *param_1 = 0xcc0772d6;
  param_1[1] = 0x11d1cafc;
  param_1[2] = 0xa000d5a9;
  param_1[3] = 0x3c44a24;
  return 0;
}

/* 10005440  FUN_10005440  (function table) */
void __thiscall FUN_10005440(void *this,int param_1)

{
  AFX_MODULE_STATE *pAVar1;
  
  if (param_1 == 0) {
    AfxOleUnregisterClass((_GUID *)((int)this + 0x28),(char *)0x0);
    return;
  }
  pAVar1 = AfxGetModuleState();
  AfxOleRegisterPropertyPageClass(*(HINSTANCE__ **)(pAVar1 + 8),(_GUID *)((int)this + 0x28),5);
  return;
}

/* 10005480  FUN_10005480  (analyzer) */
COlePropertyPage * __fastcall FUN_10005480(COlePropertyPage *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  local_4 = 0xffffffff;
  puStack_8 = &LAB_10006fda;
  local_c = ExceptionList;
  ExceptionList = &local_c;
  COlePropertyPage::COlePropertyPage(param_1,0x65,6);
  local_4 = 0;
  CWnd::CWnd((CWnd *)(param_1 + 0xd8));
  *(undefined ***)(param_1 + 0xd8) = &PTR_GetRuntimeClass_100095b0;
  local_4._0_1_ = 1;
  CWnd::CWnd((CWnd *)(param_1 + 0x118));
  *(undefined ***)(param_1 + 0x118) = &PTR_GetRuntimeClass_100094f0;
  local_4._0_1_ = 2;
  CWnd::CWnd((CWnd *)(param_1 + 0x158));
  *(undefined ***)(param_1 + 0x158) = &PTR_GetRuntimeClass_100094f0;
  local_4._0_1_ = 3;
  CWnd::CWnd((CWnd *)(param_1 + 0x198));
  *(undefined ***)(param_1 + 0x198) = &PTR_GetRuntimeClass_100094f0;
  local_4._0_1_ = 4;
  CWnd::CWnd((CWnd *)(param_1 + 0x1d8));
  *(undefined ***)(param_1 + 0x1d8) = &PTR_GetRuntimeClass_100094f0;
  local_4._0_1_ = 5;
  CWnd::CWnd((CWnd *)(param_1 + 0x218));
  *(undefined ***)(param_1 + 0x218) = &PTR_GetRuntimeClass_100094f0;
  local_4._0_1_ = 6;
  CWnd::CWnd((CWnd *)(param_1 + 600));
  *(undefined ***)(param_1 + 600) = &PTR_GetRuntimeClass_100094f0;
  local_4._0_1_ = 7;
  CWnd::CWnd((CWnd *)(param_1 + 0x298));
  *(undefined ***)(param_1 + 0x298) = &PTR_GetRuntimeClass_100098b8;
  local_4._0_1_ = 8;
  CWnd::CWnd((CWnd *)(param_1 + 0x2d8));
  *(undefined ***)(param_1 + 0x2d8) = &PTR_GetRuntimeClass_100097f8;
  local_4._0_1_ = 9;
  CWnd::CWnd((CWnd *)(param_1 + 0x318));
  *(undefined ***)(param_1 + 0x318) = &PTR_GetRuntimeClass_100097f8;
  local_4._0_1_ = 10;
  CWnd::CWnd((CWnd *)(param_1 + 0x358));
  *(undefined ***)(param_1 + 0x358) = &PTR_GetRuntimeClass_100097f8;
  local_4._0_1_ = 0xb;
  CWnd::CWnd((CWnd *)(param_1 + 0x398));
  *(undefined ***)(param_1 + 0x398) = &PTR_GetRuntimeClass_100097f8;
  local_4._0_1_ = 0xc;
  CWnd::CWnd((CWnd *)(param_1 + 0x3d8));
  *(undefined ***)(param_1 + 0x3d8) = &PTR_GetRuntimeClass_100097f8;
  local_4._0_1_ = 0xd;
  CWnd::CWnd((CWnd *)(param_1 + 0x418));
  *(undefined ***)(param_1 + 0x418) = &PTR_GetRuntimeClass_100097f8;
  local_4._0_1_ = 0xe;
  CWnd::CWnd((CWnd *)(param_1 + 0x458));
  *(undefined ***)(param_1 + 0x458) = &PTR_GetRuntimeClass_100097f8;
  *(undefined4 *)(param_1 + 0x4a0) = 0;
  *(undefined4 *)(param_1 + 0x4a8) = 0;
  *(undefined4 *)(param_1 + 0x4b0) = 0;
  *(undefined4 *)(param_1 + 0x4b8) = 0;
  *(undefined4 *)(param_1 + 0x4c0) = 0;
  *(undefined4 *)(param_1 + 0x4c8) = 0;
  local_4 = CONCAT31(local_4._1_3_,0xf);
  *(undefined ***)param_1 = &PTR_FUN_10009708;
  *(undefined4 *)(param_1 + 0x498) = 0xffffffff;
  *(undefined4 *)(param_1 + 0x4a4) = 0;
  *(undefined4 *)(param_1 + 0x4ac) = 0;
  *(undefined4 *)(param_1 + 0x4b4) = 0;
  *(undefined4 *)(param_1 + 0x4bc) = 0;
  *(undefined4 *)(param_1 + 0x4c4) = 0;
  *(undefined4 *)(param_1 + 0x4cc) = 0;
  *(undefined4 *)(param_1 + 0x4d0) = 0;
  COlePropertyPage::SetHelpInfo
            (param_1,s_3D_Control_Bar_properties_1000b6c4,s_ss3d_hlp_1000b65c,0xf426d);
  ExceptionList = local_c;
  return param_1;
}

/* 100056a0  FUN_100056a0  (function table) */
COlePropertyPage * __thiscall FUN_100056a0(void *this,byte param_1)

{
  FUN_100056c0(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 100056c0  FUN_100056c0  (analyzer) */
void __fastcall FUN_100056c0(COlePropertyPage *param_1)

{
  void *local_c;
  undefined1 *puStack_8;
  int local_4;
  
  puStack_8 = &LAB_100070bc;
  local_c = ExceptionList;
  local_4 = 0xe;
  ExceptionList = &local_c;
  CStatic::~CStatic((CStatic *)(param_1 + 0x458));
  local_4._0_1_ = 0xd;
  CStatic::~CStatic((CStatic *)(param_1 + 0x418));
  local_4._0_1_ = 0xc;
  CStatic::~CStatic((CStatic *)(param_1 + 0x3d8));
  local_4._0_1_ = 0xb;
  CStatic::~CStatic((CStatic *)(param_1 + 0x398));
  local_4._0_1_ = 10;
  CStatic::~CStatic((CStatic *)(param_1 + 0x358));
  local_4._0_1_ = 9;
  CStatic::~CStatic((CStatic *)(param_1 + 0x318));
  local_4._0_1_ = 8;
  CStatic::~CStatic((CStatic *)(param_1 + 0x2d8));
  local_4._0_1_ = 7;
  CComboBox::~CComboBox((CComboBox *)(param_1 + 0x298));
  local_4._0_1_ = 6;
  CEdit::~CEdit((CEdit *)(param_1 + 600));
  local_4._0_1_ = 5;
  CEdit::~CEdit((CEdit *)(param_1 + 0x218));
  local_4._0_1_ = 4;
  CEdit::~CEdit((CEdit *)(param_1 + 0x1d8));
  local_4._0_1_ = 3;
  CEdit::~CEdit((CEdit *)(param_1 + 0x198));
  local_4._0_1_ = 2;
  CEdit::~CEdit((CEdit *)(param_1 + 0x158));
  local_4._0_1_ = 1;
  CEdit::~CEdit((CEdit *)(param_1 + 0x118));
  local_4 = (uint)local_4._1_3_ << 8;
  CButton::~CButton((CButton *)(param_1 + 0xd8));
  local_4 = 0xffffffff;
  COlePropertyPage::~COlePropertyPage(param_1);
  ExceptionList = local_c;
  return;
}

/* 100057f0  FUN_100057f0  (function table) */
void __thiscall FUN_100057f0(void *this,CDataExchange *param_1)

{
  int *piVar1;
  CDataExchange *pCVar2;
  IDispatch **ppIVar3;
  HRESULT HVar4;
  int iVar5;
  undefined **local_20;
  int local_1c;
  void *pvStack_c;
  undefined1 *puStack_8;
  undefined4 local_4;
  
  pCVar2 = param_1;
  local_4 = 0xffffffff;
  puStack_8 = &LAB_100070d8;
  pvStack_c = ExceptionList;
  ExceptionList = &pvStack_c;
  DDX_Control(param_1,0x13d,(CWnd *)((int)this + 0xd8));
  DDX_Control(pCVar2,0x13a,(CWnd *)((int)this + 0x118));
  DDX_Control(pCVar2,0x13b,(CWnd *)((int)this + 0x158));
  DDX_Control(pCVar2,0x13c,(CWnd *)((int)this + 0x198));
  DDX_Control(pCVar2,0x139,(CWnd *)((int)this + 0x1d8));
  DDX_Control(pCVar2,0x138,(CWnd *)((int)this + 0x218));
  DDX_Control(pCVar2,0x137,(CWnd *)((int)this + 600));
  DDX_Control(pCVar2,0x136,(CWnd *)((int)this + 0x298));
  DDX_Control(pCVar2,0x13e,(CWnd *)((int)this + 0x2d8));
  DDX_Control(pCVar2,0x144,(CWnd *)((int)this + 0x318));
  DDX_Control(pCVar2,0x143,(CWnd *)((int)this + 0x358));
  DDX_Control(pCVar2,0x142,(CWnd *)((int)this + 0x398));
  DDX_Control(pCVar2,0x141,(CWnd *)((int)this + 0x3d8));
  DDX_Control(pCVar2,0x13f,(CWnd *)((int)this + 0x418));
  DDX_Control(pCVar2,0x140,(CWnd *)((int)this + 0x458));
  DDP_Text(pCVar2,0x136,(int *)((int)this + 0x498),s_BarSize_1000b758);
  DDX_CBIndex(pCVar2,0x136,(int *)((int)this + 0x498));
  DDP_Text(pCVar2,0x137,(double *)((int)this + 0x4a0),s_BarBackgroundHue_1000b744);
  DDX_Text(pCVar2,0x137,(double *)((int)this + 0x4a0));
  DDP_Text(pCVar2,0x138,(double *)((int)this + 0x4a8),s_BarBackgroundSat_1000b730);
  DDX_Text(pCVar2,0x138,(double *)((int)this + 0x4a8));
  DDP_Text(pCVar2,0x139,(double *)((int)this + 0x4b0),s_BarBackgroundVal_1000b71c);
  DDX_Text(pCVar2,0x139,(double *)((int)this + 0x4b0));
  DDP_Text(pCVar2,0x13c,(double *)((int)this + 0x4b8),s_BarForegroundHue_1000b708);
  DDX_Text(pCVar2,0x13c,(double *)((int)this + 0x4b8));
  DDP_Text(pCVar2,0x13b,(double *)((int)this + 0x4c0),s_BarForegroundSat_1000b6f4);
  DDX_Text(pCVar2,0x13b,(double *)((int)this + 0x4c0));
  DDP_Text(pCVar2,0x13a,(double *)((int)this + 0x4c8),s_BarForegroundVal_1000b6e0);
  DDX_Text(pCVar2,0x13a,(double *)((int)this + 0x4c8));
  DDP_Check(pCVar2,0x13d,(int *)((int)this + 0x4d0),s_HideMovementBar_1000b2c0);
  DDX_Check(pCVar2,0x13d,(int *)((int)this + 0x4d0));
  ppIVar3 = COlePropertyPage::GetObjectArray(this,(ulong *)&param_1);
  CPtrArray::CPtrArray((CPtrArray *)&local_20);
  local_20 = &PTR_GetRuntimeClass_10009678;
  local_4 = 0;
  CPtrArray::SetSize((CPtrArray *)&local_20,(int)param_1,-1);
  iVar5 = 0;
  if (0 < (int)param_1) {
    do {
      HVar4 = (*ppIVar3[iVar5]->lpVtbl->QueryInterface)
                        (ppIVar3[iVar5],(IID *)&DAT_10008790,(void **)(local_1c + iVar5 * 4));
      if (HVar4 < 0) goto LAB_10005af0;
      iVar5 = iVar5 + 1;
    } while (iVar5 < (int)param_1);
  }
  if (*(int *)pCVar2 == 0) {
    FUN_10005b40((int)this);
  }
  else {
    iVar5 = 0;
    if (0 < (int)param_1) {
      do {
        piVar1 = *(int **)(local_1c + iVar5 * 4);
        (**(code **)(*piVar1 + 0x1c))(piVar1);
        iVar5 = iVar5 + 1;
      } while (iVar5 < (int)param_1);
    }
  }
  iVar5 = 0;
  if (0 < (int)param_1) {
    do {
      piVar1 = *(int **)(local_1c + iVar5 * 4);
      (**(code **)(*piVar1 + 8))(piVar1);
      iVar5 = iVar5 + 1;
    } while (iVar5 < (int)param_1);
  }
  DDP_PostProcessing(pCVar2);
LAB_10005af0:
  local_4 = 0xffffffff;
  CPtrArray::~CPtrArray((CPtrArray *)&local_20);
  ExceptionList = pvStack_c;
  return;
}

/* 10005b20  FUN_10005b20  (function table) */
undefined * FUN_10005b20(void)

{
  return messageMap_exref;
}

/* 10005b30  FUN_10005b30  (function table) */
undefined ** FUN_10005b30(void)

{
  return &PTR_FUN_10009350;
}

/* 10005b40  FUN_10005b40  (function table) */
void __fastcall FUN_10005b40(int param_1)

{
  uint uVar1;
  LRESULT LVar2;
  
  LVar2 = SendMessageA(*(HWND *)(param_1 + 0xf8),0xf0,0,0);
  uVar1 = (uint)(LVar2 == 0);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x418),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x458),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x3d8),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 600),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x218),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x1d8),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x398),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x358),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x318),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x198),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x158),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x118),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x2d8),uVar1);
  CWnd::EnableWindow((CWnd *)(param_1 + 0x298),uVar1);
  return;
}

/* 10005c20  FUN_10005c20  (function table) */
CStatic * __thiscall FUN_10005c20(void *this,byte param_1)

{
  CStatic::~CStatic(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 10005c40  FUN_10005c40  (function table) */
CButton * __thiscall FUN_10005c40(void *this,byte param_1)

{
  CButton::~CButton(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 10005c60  FUN_10005c60  (function table) */
CComboBox * __thiscall FUN_10005c60(void *this,byte param_1)

{
  CComboBox::~CComboBox(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 10005c80  FUN_10005c80  (function table) */
CEdit * __thiscall FUN_10005c80(void *this,byte param_1)

{
  CEdit::~CEdit(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 10005ca0  ~CDialog  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cb0  HlinkSimpleNavigateToString  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cb6  ExternalAddRef  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cbc  ExternalRelease  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cc2  ExternalQueryInterface  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cc8  CString  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cce  operator=  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cd4  ~CFile  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cda  Close  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005ce0  Read  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005ce6  GetLength  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cec  ~CString  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cf2  MessageBoxA  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cf8  Format  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005cfe  CString  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005d04  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d0a  CFile  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005d10  BoundPropertyChanged  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005d16  OnStartBinding  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d1c  OnLowResource  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d22  GetPriority  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d28  GetBindInfo  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d2e  CreateBindStatusCallback  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d34  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d3a  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d40  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d46  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d4c  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d52  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d58  PostBindToStream  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d5e  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d64  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d6a  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d70  Open  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d76  GetStorageName  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d7c  GetBufferPtr  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d82  Close  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d88  Flush  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d8e  Abort  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d94  UnlockRange  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005d9a  LockRange  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005da0  Write  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005da6  Read  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005dac  GetLength  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005db2  SetLength  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005db8  Seek  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005dbe  Duplicate  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005dc4  GetFilePath  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005dca  GetFileTitle  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005dd0  GetFileName  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005dd6  GetPosition  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005ddc  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005de2  ~CAsyncMonikerFile  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005de8  CAsyncMonikerFile  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005dee  operator_delete  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005df4  operator=  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005dfa  CFile  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e00  operator_new  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e06  UnlockBuffer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e0c  ReverseFind  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e12  LockBuffer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e18  Remove  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e1e  SetNotSupported  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e24  GetReadyState  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e2a  Left  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e30  CString  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005e36  VerifyLicenseKey  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e3c  GetLicenseKey  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e42  VerifyUserLicense  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e48  OnCreateObject  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e4e  Register  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e54  GetConnectionHook  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e5a  GetExtraConnectionPoints  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e60  GetInterfaceHook  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e66  OnCreateAggregates  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e6c  GetEventSinkMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e72  GetInterfaceMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e78  GetConnectionMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e7e  GetDispatchMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e84  GetCommandMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e8a  GetMessageMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e90  GetTypeLib  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e96  GetTypeLibCache  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005e9c  GetTypeInfoCount  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005ea2  GetDispatchIID  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005ea8  IsInvokeAllowed  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005eae  OnFinalRelease  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005eb4  OnCmdMsg  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005eba  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005ec0  COleObjectFactory  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005ec6  ~COleObjectFactory  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005ecc  ~AFX_MAINTAIN_STATE  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005ed2  AfxGetTypeLibCache  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005ed8  AfxSetModuleState  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005ede  AfxOleUnregisterClass  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005ee4  AfxOleRegisterControlClass  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005eea  AfxGetModuleState  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10005ef0  DestroySharedMenu  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005ef6  BuildSharedMenu  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005efc  RemoveFrameLevelUI  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f02  AddFrameLevelUI  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f08  OnFrameClose  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f0e  ResizeFrameWindow  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f14  CreateFrameWindow  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f1a  OnOpen  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f20  OnReflectorDestroyed  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f26  SetInitialDataFormats  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f2c  CreateControlWindow  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f32  ClientToParent  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f38  ParentToClient  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f3e  GetClientOffset  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f44  GetWindowlessDropTarget  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f4a  OnWindowlessMessage  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f50  OnInactiveMouseMove  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f56  OnInactiveSetCursor  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f5c  GetActivationPolicy  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f62  GetControlFlags  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f68  ReparentControlWindow  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f6e  IsSubclassedControl  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f74  OnProperties  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f7a  OnEdit  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f80  OnDoVerb  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f86  OnEnumVerbs  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f8c  OnSetData  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f92  OnRenderData  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f98  OnRenderFileData  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005f9e  OnRenderGlobalData  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fa4  OnGetNaturalExtent  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005faa  OnQueryHitRect  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fb0  OnQueryHitPoint  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fb6  OnGetViewStatus  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fbc  OnGetViewRect  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fc2  OnGetViewExtent  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fc8  OnHideToolBars  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fce  OnShowToolBars  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fd4  OnGetInPlaceMenu  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fda  OnFreezeEvents  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fe0  OnMnemonic  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fe6  OnGetControlInfo  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005fec  OnForeColorChanged  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005ff2  OnFontChanged  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005ff8  OnTextChanged  (function table) */
/* Forwarding thunk. See assembly. */

/* 10005ffe  OnEnabledChanged  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006004  OnBorderStyleChanged  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000600a  OnBackColorChanged  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006010  OnAppearanceChanged  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006016  OnKeyPressEvent  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000601c  OnKeyUpEvent  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006022  OnKeyDownEvent  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006028  OnClick  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000602e  OnEventAdvise  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006034  OnSetObjectRects  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000603a  OnClose  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006040  OnSetExtent  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006046  OnSetClientSite  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000604c  DisplayError  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006052  GetMessageString  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006058  OnDrawMetafile  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000605e  GetClientRect  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006064  SetOccDialogInfo  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000606a  IsFrameWnd  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006070  CheckAutoCenter  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006076  OnChildNotify  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000607c  PostNcDestroy  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006082  DefWindowProcA  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006088  OnWndMsg  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000608e  WindowProc  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006094  OnAmbientProperty  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000609a  PreTranslateMessage  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060a0  GetSuperWndProcAddr  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060a6  OnNotify  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060ac  OnCommand  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060b2  EndModalLoop  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060b8  ContinueModal  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060be  WinHelpA  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060c4  GetScrollBarCtrl  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060ca  OnToolHitTest  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060d0  CalcWindowRect  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060d6  PreCreateWindow  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060dc  DestroyWindow  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060e2  Create  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060e8  PreSubclassWindow  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060ee  GetConnectionHook  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060f4  GetExtraConnectionPoints  (function table) */
/* Forwarding thunk. See assembly. */

/* 100060fa  GetInterfaceHook  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006100  OnCreateAggregates  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006106  GetConnectionMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000610c  GetDispatchIID  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006112  IsInvokeAllowed  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006118  OnFinalRelease  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000611e  Serialize  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006124  ~CObList  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000612a  ~COleControl  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006130  SetInitialSize  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006136  InitializeIIDs  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000613c  CObList  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006142  COleControl  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006148  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000614e  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006154  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000615a  DeleteObject  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006160  ~CDC  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006166  SelectGdiObject  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000616c  Attach  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006172  CDC  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006178  Attach  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000617e  AfxFindResourceHandle  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006184  FillSolidRect  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000618a  AmbientForeColor  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006190  TranslateColor  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006196  AmbientBackColor  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000619c  AmbientUserMode  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061a2  PX_Blob  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061a8  PX_Short  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061ae  PX_Bool  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061b4  PX_String  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061ba  DoPropExchange  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061c0  OnResetState  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061c6  RemoveAt  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061cc  FireEvent  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061d2  OnSize  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061d8  OnDestroy  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061de  SendAdvise  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061e4  GetControllingUnknown  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061ea  ReleaseBuffer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061f0  GetBuffer  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061f6  OnActivateInPlace  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100061fc  OnHide  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006202  AddHead  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006208  Find  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000620e  SetAtGrow  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006214  SetAtGrow  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000621a  Clear  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006220  COleVariant  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006226  InvalidateControl  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000622c  AllocSysString  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006232  GetBufferSetLength  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006238  ~CWinApp  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000623e  WinHelpA  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006244  OnDDECommand  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000624a  DoWaitCursor  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006250  DoMessageBox  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006256  SaveAllModified  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000625c  InitApplication  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006262  AddToRecentFileList  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006268  OpenDocumentFile  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000626e  Delete  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006274  GetMainWnd  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000627a  ProcessMessageFilter  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006280  ProcessWndProcException  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006286  IsIdleMessage  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000628c  OnIdle  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006292  PumpMessage  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006298  PreTranslateMessage  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000629e  Run  (function table) */
/* Forwarding thunk. See assembly. */

/* 100062a4  GetInterfaceMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 100062aa  GetMessageMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 100062b0  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 100062b6  CWinApp  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100062bc  InitInstance  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100062c2  ExitInstance  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100062c8  UpdateRegistryAll  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100062ce  AfxOleRegisterTypeLib  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100062d4  AfxOleUnregisterTypeLib  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100062da  AfxOleRegisterPropertyPageClass  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100062e0  OnEditProperty  (function table) */
/* Forwarding thunk. See assembly. */

/* 100062e6  OnHelp  (function table) */
/* Forwarding thunk. See assembly. */

/* 100062ec  OnObjectsChanged  (function table) */
/* Forwarding thunk. See assembly. */

/* 100062f2  OnSetPageSite  (function table) */
/* Forwarding thunk. See assembly. */

/* 100062f8  PreInitDialog  (function table) */
/* Forwarding thunk. See assembly. */

/* 100062fe  OnCancel  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006304  OnOK  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000630a  OnSetFont  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006310  OnInitDialog  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006316  DoModal  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000631c  SetOccDialogInfo  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006322  CheckAutoCenter  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006328  WindowProc  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000632e  PreTranslateMessage  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006334  OnCommand  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000633a  GetInterfaceMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006340  OnFinalRelease  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006346  OnCmdMsg  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000634c  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006352  DrawItem  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006358  OnChildNotify  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000635e  DefWindowProcA  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006364  WindowProc  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000636a  GetMessageMap  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006370  OnFinalRelease  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006376  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000637c  ~CEdit  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006382  ~CButton  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006388  ~COlePropertyPage  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000638e  SetHelpInfo  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006394  CWnd  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000639a  COlePropertyPage  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063a0  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 100063a6  ~CPtrArray  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063ac  DDP_PostProcessing  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063b2  EnableWindow  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063b8  SetWindowTextA  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063be  Empty  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063c4  SetSize  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063ca  CPtrArray  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063d0  GetObjectArray  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063d6  DDX_Check  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063dc  DDP_Check  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063e2  DDX_CBIndex  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063e8  DDP_Text  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063ee  DDX_Control  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063f4  ~CDialog  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100063fa  GetPathName  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006400  IsWindowEnabled  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006406  DoModal  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000640c  CFileDialog  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006412  GetWindowTextA  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006418  DeleteItem  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000641e  CompareItem  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006424  MeasureItem  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000642a  DrawItem  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006430  OnChildNotify  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006436  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 1000643c  GetRuntimeClass  (function table) */
/* Forwarding thunk. See assembly. */

/* 10006442  ~CStatic  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006448  ~CComboBox  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000644e  DDX_Text  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006454  DDP_Text  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000645a  FUN_1000645a  (function table) */
void FUN_1000645a(void)

{
  FUN_10006464();
  FUN_100064ac();
  return;
}

/* 10006464  FUN_10006464  (analyzer) */
undefined4 * FUN_10006464(void)

{
  AFX_MODULE_STATE::AFX_MODULE_STATE
            ((AFX_MODULE_STATE *)&DAT_1000f9f8,1,
             (_func_long_HWND___ptr_uint_uint_long *)&LAB_100064c2,0x421);
  DAT_1000f9f8 = &PTR_FUN_1000998c;
  return &DAT_1000f9f8;
}

/* 1000648c  FUN_1000648c  (analyzer) */
AFX_MODULE_STATE * __thiscall FUN_1000648c(void *this,byte param_1)

{
  AFX_MODULE_STATE::~AFX_MODULE_STATE(this);
  if ((param_1 & 1) != 0) {
    CNoTrackObject::operator_delete(this);
  }
  return this;
}

/* 100064a7  ~AFX_MODULE_STATE  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100064ac  FUN_100064ac  (analyzer) */
void FUN_100064ac(void)

{
  FUN_10006730((_onexit_t)&LAB_100064b8);
  return;
}

/* 1000650f  FUN_1000650f  (analyzer) */
undefined4 * FUN_1000650f(void)

{
  return &DAT_1000f9f8;
}

/* 10006515  FUN_10006515  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

CDynLinkLibrary * FUN_10006515(HINSTANCE__ *param_1,CDynLinkLibrary *param_2)

{
  undefined4 uVar1;
  int *piVar2;
  _AFX_THREAD_STATE *p_Var3;
  int iVar4;
  AFX_MODULE_STATE *pAVar5;
  void *local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &LAB_10007109;
  local_10 = ExceptionList;
  if (param_2 != (CDynLinkLibrary *)0x1) {
    if (param_2 == (CDynLinkLibrary *)0x0) {
      ExceptionList = &local_10;
      pAVar5 = AfxSetModuleState((AFX_MODULE_STATE *)&DAT_1000f9f8);
      p_Var3 = AfxGetThreadState();
      *(AFX_MODULE_STATE **)(p_Var3 + 8) = pAVar5;
      pAVar5 = AfxGetModuleState();
      if (*(int **)(pAVar5 + 4) != (int *)0x0) {
        (**(code **)(**(int **)(pAVar5 + 4) + 0x70))();
      }
      AfxLockTempMaps();
      AfxUnlockTempMaps(-1);
      AfxWinTerm();
      AfxTermExtensionModule((AFX_EXTENSION_MODULE *)&DAT_1000f9e0,1);
    }
    else if (param_2 == (CDynLinkLibrary *)0x3) {
      ExceptionList = &local_10;
      param_2 = (CDynLinkLibrary *)AfxSetModuleState((AFX_MODULE_STATE *)&DAT_1000f9f8);
      local_8 = 1;
      AfxLockTempMaps();
      AfxUnlockTempMaps(-1);
      AfxTermThread(param_1);
      local_8 = 0xffffffff;
      AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&param_2);
    }
    ExceptionList = local_10;
    return (CDynLinkLibrary *)1;
  }
  param_2 = (CDynLinkLibrary *)0x0;
  ExceptionList = &local_10;
  AfxCoreInitModule();
  p_Var3 = AfxGetThreadState();
  uVar1 = *(undefined4 *)(p_Var3 + 8);
  iVar4 = AfxWinInit(param_1,(HINSTANCE__ *)0x0,&DAT_10006950,0);
  if (iVar4 != 0) {
    pAVar5 = AfxGetModuleState();
    piVar2 = *(int **)(pAVar5 + 4);
    if ((piVar2 == (int *)0x0) || (iVar4 = (**(code **)(*piVar2 + 0x58))(), iVar4 != 0)) {
      *(undefined4 *)(p_Var3 + 8) = uVar1;
      AfxInitExtensionModule((AFX_EXTENSION_MODULE *)&DAT_1000f9e0,param_1);
      param_2 = operator_new(0x40);
      local_8 = 0;
      if (param_2 != (CDynLinkLibrary *)0x0) {
        CDynLinkLibrary::CDynLinkLibrary(param_2,(AFX_EXTENSION_MODULE *)&DAT_1000f9e0,0);
      }
      local_8 = 0xffffffff;
      param_2 = (CDynLinkLibrary *)0x1;
      goto LAB_100065b3;
    }
    (**(code **)(*piVar2 + 0x70))();
  }
  AfxWinTerm();
LAB_100065b3:
  *(undefined4 *)(p_Var3 + 8) = uVar1;
  p_Var3 = AfxGetThreadState();
  AfxSetModuleState(*(AFX_MODULE_STATE **)(p_Var3 + 8));
  ExceptionList = local_10;
  return param_2;
}

/* 1000665f  FUN_1000665f  (analyzer) */
undefined4 FUN_1000665f(undefined4 param_1,int param_2)

{
  HLOCAL hMem;
  _AFX_THREAD_STATE *p_Var1;
  AFX_MODULE_STATE *pAVar2;
  
  if (param_2 == 1) {
    hMem = LocalAlloc(0,0x2000);
    if (hMem == (HLOCAL)0x0) {
      return 0;
    }
    LocalFree(hMem);
    p_Var1 = AfxGetThreadState();
    pAVar2 = AfxSetModuleState((AFX_MODULE_STATE *)&DAT_1000f9f8);
    *(AFX_MODULE_STATE **)(p_Var1 + 8) = pAVar2;
  }
  else if (param_2 == 0) {
    p_Var1 = AfxGetThreadState();
    AfxSetModuleState(*(AFX_MODULE_STATE **)(p_Var1 + 8));
  }
  return 1;
}

/* 100066c0  purecall  (function table) */
/* Forwarding thunk. See assembly. */

/* 100066d0  FUN_100066d0  (analyzer) */
/* WARNING: Unable to track spacebase fully for stack */

void __cdecl FUN_100066d0(undefined1 param_1)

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

/* 10006700  FUN_10006700  (analyzer) */
void __cdecl FUN_10006700(_onexit_t param_1)

{
  if (DAT_10010a98 == -1) {
    _onexit(param_1);
    return;
  }
  __dllonexit(param_1,&DAT_10010a98,&DAT_10010a94);
  return;
}

/* 10006730  FUN_10006730  (analyzer) */
int __cdecl FUN_10006730(_onexit_t param_1)

{
  int iVar1;
  
  iVar1 = FUN_10006700(param_1);
  return (iVar1 != 0) - 1;
}

/* 10006750  FUN_10006750  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10006750(undefined4 param_1,int param_2)

{
  undefined4 *_Memory;
  undefined4 *puVar1;
  
  if (param_2 == 0) {
    if (DAT_10010a8c < 1) {
      return 0;
    }
    DAT_10010a8c = DAT_10010a8c + -1;
  }
  _DAT_10010a90 = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 == 1) {
    DAT_10010a98 = malloc(0x80);
    if (DAT_10010a98 == (undefined4 *)0x0) {
      return 0;
    }
    *DAT_10010a98 = 0;
    DAT_10010a94 = DAT_10010a98;
    initterm(&DAT_1000b000,&DAT_1000b01c);
    DAT_10010a8c = DAT_10010a8c + 1;
    return 1;
  }
  if ((param_2 == 0) && (DAT_10010a98 != (undefined4 *)0x0)) {
    puVar1 = DAT_10010a94 + -1;
    _Memory = DAT_10010a98;
    if (DAT_10010a98 <= puVar1) {
      do {
        if ((code *)*puVar1 != (code *)0x0) {
          (*(code *)*puVar1)();
          _Memory = DAT_10010a98;
        }
        puVar1 = puVar1 + -1;
      } while (_Memory <= puVar1);
    }
    free(_Memory);
    DAT_10010a98 = (undefined4 *)0x0;
  }
  return 1;
}

/* 10006820  entry  (analyzer) */
int entry(HINSTANCE__ *param_1,CDynLinkLibrary *param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  
  iVar1 = 1;
  if ((param_2 == (CDynLinkLibrary *)0x0) && (DAT_10010a8c == 0)) {
    return 0;
  }
  if ((param_2 == (CDynLinkLibrary *)0x1) || (param_2 == (CDynLinkLibrary *)0x2)) {
    if (PTR_FUN_1000b760 != (undefined *)0x0) {
      iVar1 = (*(code *)PTR_FUN_1000b760)(param_1,param_2,param_3);
    }
    if (iVar1 != 0) {
      iVar1 = FUN_10006750(param_1,(int)param_2);
      if (iVar1 != 0) goto LAB_1000687e;
    }
    return 0;
  }
LAB_1000687e:
  iVar1 = FUN_10006515(param_1,param_2);
  if ((param_2 == (CDynLinkLibrary *)0x1) && (iVar1 == 0)) {
    FUN_10006750(param_1,0);
  }
  if ((param_2 == (CDynLinkLibrary *)0x0) || (param_2 == (CDynLinkLibrary *)0x3)) {
    iVar2 = FUN_10006750(param_1,(int)param_2);
    if (iVar2 == 0) {
      iVar1 = 0;
    }
    if ((iVar1 != 0) && (PTR_FUN_1000b760 != (undefined *)0x0)) {
      iVar1 = (*(code *)PTR_FUN_1000b760)(param_1,param_2,param_3);
    }
  }
  return iVar1;
}

/* 100068d0  FUN_100068d0  (function table) */
type_info * __thiscall FUN_100068d0(void *this,byte param_1)

{
  type_info::~type_info(this);
  if ((param_1 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}

/* 100068f0  _EH_prolog  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100068f6  __dllonexit  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100068fc  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006902  ~type_info  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006908  AFX_MODULE_STATE  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000690e  operator_delete  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006914  ~AFX_MODULE_STATE  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000691a  AfxWndProc  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006920  AfxTermThread  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006926  AfxTermExtensionModule  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000692c  AfxUnlockTempMaps  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006932  AfxLockTempMaps  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006938  CDynLinkLibrary  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000693e  AfxInitExtensionModule  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006944  AfxWinTerm  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000694a  AfxWinInit  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006956  AfxGetThreadState  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 1000695c  AfxCoreInitModule  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006962  DllGetClassObject  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

HRESULT DllGetClassObject(IID *rclsid,IID *riid,LPVOID *ppv)

{
  AFX_MODULE_STATE *pAVar1;
  long lVar2;
  AFX_MODULE_STATE *local_14;
  void *local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
                    /* 0x6962  2  DllGetClassObject */
  local_8 = 0xffffffff;
  puStack_c = &LAB_1000711c;
  local_10 = ExceptionList;
  ExceptionList = &local_10;
  pAVar1 = (AFX_MODULE_STATE *)FUN_1000650f();
  local_14 = AfxSetModuleState(pAVar1);
  local_8 = 0;
  lVar2 = AfxDllGetClassObject(rclsid,riid,ppv);
  local_8 = 0xffffffff;
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&local_14);
  ExceptionList = local_10;
  return lVar2;
}

/* 100069ad  DllCanUnloadNow  (analyzer) */
/* WARNING: Function: _EH_prolog replaced with injection: EH_prolog */

HRESULT DllCanUnloadNow(void)

{
  AFX_MODULE_STATE *pAVar1;
  long lVar2;
  AFX_MODULE_STATE *local_14;
  void *local_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
                    /* 0x69ad  1  DllCanUnloadNow */
  local_8 = 0xffffffff;
  puStack_c = &LAB_10007130;
  local_10 = ExceptionList;
  ExceptionList = &local_10;
  pAVar1 = (AFX_MODULE_STATE *)FUN_1000650f();
  local_14 = AfxSetModuleState(pAVar1);
  local_8 = 0;
  lVar2 = AfxDllCanUnloadNow();
  local_8 = 0xffffffff;
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)&local_14);
  ExceptionList = local_10;
  return lVar2;
}

/* 100069ee  AfxDllGetClassObject  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 100069f4  AfxDllCanUnloadNow  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10006a00  Unwind@10006a00  (analyzer) */
void Unwind_10006a00(void)

{
  int unaff_EBP;
  
  CFile::~CFile((CFile *)(unaff_EBP + -0x1c));
  return;
}

/* 10006a08  Unwind@10006a08  (analyzer) */
void Unwind_10006a08(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + 4));
  return;
}

/* 10006a20  Unwind@10006a20  (analyzer) */
void Unwind_10006a20(void)

{
  int unaff_EBP;
  
  FUN_10001230(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10006a40  Unwind@10006a40  (analyzer) */
void Unwind_10006a40(void)

{
  int unaff_EBP;
  
  FUN_10001230(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10006a60  Unwind@10006a60  (analyzer) */
void Unwind_10006a60(void)

{
  int unaff_EBP;
  
  CAsyncMonikerFile::~CAsyncMonikerFile(*(CAsyncMonikerFile **)(unaff_EBP + -0x10));
  return;
}

/* 10006a80  Unwind@10006a80  (analyzer) */
void Unwind_10006a80(void)

{
  int unaff_EBP;
  
  CFile::~CFile((CFile *)(unaff_EBP + -0x1001c));
  return;
}

/* 10006aa0  Unwind@10006aa0  (analyzer) */
void Unwind_10006aa0(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + 8));
  return;
}

/* 10006aa8  Unwind@10006aa8  (analyzer) */
void Unwind_10006aa8(void)

{
  int unaff_EBP;
  
  if ((*(uint *)(unaff_EBP + -0x10) & 1) == 0) {
    return;
  }
  CString::~CString(*(CString **)(unaff_EBP + 4));
  return;
}

/* 10006ad0  Unwind@10006ad0  (analyzer) */
void Unwind_10006ad0(void)

{
  int unaff_EBP;
  
  FUN_10001780(*(void **)(unaff_EBP + -0x10));
  return;
}

/* 10006af0  Unwind@10006af0  (analyzer) */
void Unwind_10006af0(void)

{
  int unaff_EBP;
  
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)(unaff_EBP + -0x10));
  return;
}

/* 10006b10  Unwind@10006b10  (analyzer) */
void Unwind_10006b10(void)

{
  int unaff_EBP;
  
  COleControl::~COleControl(*(COleControl **)(unaff_EBP + -0x10));
  return;
}

/* 10006b18  Unwind@10006b18  (analyzer) */
void Unwind_10006b18(void)

{
  int unaff_EBP;
  
  FUN_10004390((undefined4 *)(*(int *)(unaff_EBP + -0x10) + 0x1c0));
  return;
}

/* 10006b26  Unwind@10006b26  (analyzer) */
void Unwind_10006b26(void)

{
  int unaff_EBP;
  
  CObList::~CObList((CObList *)(*(int *)(unaff_EBP + -0x10) + 0x1ec));
  return;
}

/* 10006b34  Unwind@10006b34  (analyzer) */
void Unwind_10006b34(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(*(int *)(unaff_EBP + -0x10) + 0x240));
  return;
}

/* 10006b50  Unwind@10006b50  (analyzer) */
void Unwind_10006b50(void)

{
  int unaff_EBP;
  
  COleControl::~COleControl(*(COleControl **)(unaff_EBP + -0x10));
  return;
}

/* 10006b58  Unwind@10006b58  (analyzer) */
void Unwind_10006b58(void)

{
  int unaff_EBP;
  
  FUN_10004390((undefined4 *)(*(int *)(unaff_EBP + -0x10) + 0x1c0));
  return;
}

/* 10006b66  Unwind@10006b66  (analyzer) */
void Unwind_10006b66(void)

{
  int unaff_EBP;
  
  CObList::~CObList((CObList *)(*(int *)(unaff_EBP + -0x10) + 0x1ec));
  return;
}

/* 10006b74  Unwind@10006b74  (analyzer) */
void Unwind_10006b74(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(*(int *)(unaff_EBP + -0x10) + 0x240));
  return;
}

/* 10006b90  Unwind@10006b90  (analyzer) */
void Unwind_10006b90(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x30));
  return;
}

/* 10006b98  Unwind@10006b98  (analyzer) */
void Unwind_10006b98(void)

{
  int unaff_EBP;
  
  FUN_100042b0((CGdiObject *)(unaff_EBP + -0x2c));
  return;
}

/* 10006ba0  Unwind@10006ba0  (analyzer) */
void Unwind_10006ba0(void)

{
  int unaff_EBP;
  
  CDC::~CDC((CDC *)(unaff_EBP + -0x1c));
  return;
}

/* 10006ba8  Unwind@10006ba8  (analyzer) */
void Unwind_10006ba8(void)

{
  int unaff_EBP;
  
  FUN_10003170((undefined4 *)(unaff_EBP + -0x2c));
  return;
}

/* 10006bc0  Unwind@10006bc0  (analyzer) */
void Unwind_10006bc0(void)

{
  int unaff_EBP;
  
  FUN_10001780(*(void **)(unaff_EBP + 4));
  return;
}

/* 10006be0  Unwind@10006be0  (analyzer) */
void Unwind_10006be0(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x6c4));
  return;
}

/* 10006beb  Unwind@10006beb  (analyzer) */
void Unwind_10006beb(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x6c8));
  return;
}

/* 10006bf6  Unwind@10006bf6  (analyzer) */
void Unwind_10006bf6(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x6c0));
  return;
}

/* 10006c10  Unwind@10006c10  (analyzer) */
void Unwind_10006c10(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x10));
  return;
}

/* 10006c30  Unwind@10006c30  (analyzer) */
void Unwind_10006c30(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x10));
  return;
}

/* 10006c38  Unwind@10006c38  (analyzer) */
void Unwind_10006c38(void)

{
  int unaff_EBP;
  
  FUN_10001780(*(void **)(unaff_EBP + 4));
  return;
}

/* 10006c50  Unwind@10006c50  (analyzer) */
void Unwind_10006c50(void)

{
  int unaff_EBP;
  
  operator_delete(*(void **)(unaff_EBP + -0x10));
  return;
}

/* 10006c70  Unwind@10006c70  (analyzer) */
void Unwind_10006c70(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x14));
  return;
}

/* 10006c90  Unwind@10006c90  (analyzer) */
void Unwind_10006c90(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x10));
  return;
}

/* 10006cb0  Unwind@10006cb0  (analyzer) */
void Unwind_10006cb0(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x10));
  return;
}

/* 10006cd0  Unwind@10006cd0  (analyzer) */
void Unwind_10006cd0(void)

{
  int unaff_EBP;
  
  FUN_10003170(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10006cf0  Unwind@10006cf0  (analyzer) */
void Unwind_10006cf0(void)

{
  int unaff_EBP;
  
  FUN_10003170(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10006d10  Unwind@10006d10  (analyzer) */
void Unwind_10006d10(void)

{
  int unaff_EBP;
  
  FUN_10001230(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10006d30  Unwind@10006d30  (analyzer) */
void Unwind_10006d30(void)

{
  int unaff_EBP;
  
  FUN_10001230(*(undefined4 **)(unaff_EBP + -0x10));
  return;
}

/* 10006d38  Unwind@10006d38  (analyzer) */
void Unwind_10006d38(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(*(int *)(unaff_EBP + -0x10) + 0xc));
  return;
}

/* 10006d50  Unwind@10006d50  (analyzer) */
void Unwind_10006d50(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + 4));
  return;
}

/* 10006d58  Unwind@10006d58  (analyzer) */
void Unwind_10006d58(void)

{
  int unaff_EBP;
  
  FUN_10001780(*(void **)(unaff_EBP + 4));
  return;
}

/* 10006d70  Unwind@10006d70  (analyzer) */
void Unwind_10006d70(void)

{
  int unaff_EBP;
  
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)(unaff_EBP + -0x10));
  return;
}

/* 10006d90  Unwind@10006d90  (analyzer) */
void Unwind_10006d90(void)

{
  int unaff_EBP;
  
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)(unaff_EBP + -0x10));
  return;
}

/* 10006db0  Unwind@10006db0  (analyzer) */
void Unwind_10006db0(void)

{
  int unaff_EBP;
  
  FUN_10001780(*(void **)(unaff_EBP + -0x10));
  return;
}

/* 10006dd0  Unwind@10006dd0  (analyzer) */
void Unwind_10006dd0(void)

{
  int unaff_EBP;
  
  COlePropertyPage::~COlePropertyPage(*(COlePropertyPage **)(unaff_EBP + -0x10));
  return;
}

/* 10006dd8  Unwind@10006dd8  (analyzer) */
void Unwind_10006dd8(void)

{
  int unaff_EBP;
  
  CButton::~CButton((CButton *)(*(int *)(unaff_EBP + -0x10) + 0xd8));
  return;
}

/* 10006de6  Unwind@10006de6  (analyzer) */
void Unwind_10006de6(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x118));
  return;
}

/* 10006df4  Unwind@10006df4  (analyzer) */
void Unwind_10006df4(void)

{
  int unaff_EBP;
  
  CButton::~CButton((CButton *)(*(int *)(unaff_EBP + -0x10) + 0x158));
  return;
}

/* 10006e02  Unwind@10006e02  (analyzer) */
void Unwind_10006e02(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(*(int *)(unaff_EBP + -0x10) + 0x1a8));
  return;
}

/* 10006e20  Unwind@10006e20  (analyzer) */
void Unwind_10006e20(void)

{
  int unaff_EBP;
  
  COlePropertyPage::~COlePropertyPage(*(COlePropertyPage **)(unaff_EBP + -0x10));
  return;
}

/* 10006e28  Unwind@10006e28  (analyzer) */
void Unwind_10006e28(void)

{
  int unaff_EBP;
  
  CButton::~CButton((CButton *)(*(int *)(unaff_EBP + -0x10) + 0xd8));
  return;
}

/* 10006e36  Unwind@10006e36  (analyzer) */
void Unwind_10006e36(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x118));
  return;
}

/* 10006e44  Unwind@10006e44  (analyzer) */
void Unwind_10006e44(void)

{
  int unaff_EBP;
  
  CButton::~CButton((CButton *)(*(int *)(unaff_EBP + -0x10) + 0x158));
  return;
}

/* 10006e60  Unwind@10006e60  (analyzer) */
void Unwind_10006e60(void)

{
  int unaff_EBP;
  
  CPtrArray::~CPtrArray((CPtrArray *)(unaff_EBP + -0x20));
  return;
}

/* 10006e68  Unwind@10006e68  (analyzer) */
void Unwind_10006e68(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x24));
  return;
}

/* 10006e70  Unwind@10006e70  (analyzer) */
void Unwind_10006e70(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x24));
  return;
}

/* 10006e90  Unwind@10006e90  (analyzer) */
void Unwind_10006e90(void)

{
  int unaff_EBP;
  
  FUN_10005200((CDialog *)(unaff_EBP + -0x208));
  return;
}

/* 10006e9b  Unwind@10006e9b  (analyzer) */
void Unwind_10006e9b(void)

{
  int unaff_EBP;
  
  CString::~CString((CString *)(unaff_EBP + -0x20c));
  return;
}

/* 10006ea6  Unwind@10006ea6  (analyzer) */
void Unwind_10006ea6(void)

{
  int unaff_EBP;
  
  CDialog::~CDialog((CDialog *)(unaff_EBP + -0x208));
  return;
}

/* 10006ec0  Unwind@10006ec0  (analyzer) */
void Unwind_10006ec0(void)

{
  int unaff_EBP;
  
  CDialog::~CDialog(*(CDialog **)(unaff_EBP + -0x10));
  return;
}

/* 10006ee0  Unwind@10006ee0  (analyzer) */
void Unwind_10006ee0(void)

{
  int unaff_EBP;
  
  FUN_10001780(*(void **)(unaff_EBP + -0x10));
  return;
}

/* 10006f00  Unwind@10006f00  (analyzer) */
void Unwind_10006f00(void)

{
  int unaff_EBP;
  
  COlePropertyPage::~COlePropertyPage(*(COlePropertyPage **)(unaff_EBP + -0x10));
  return;
}

/* 10006f08  Unwind@10006f08  (analyzer) */
void Unwind_10006f08(void)

{
  int unaff_EBP;
  
  CButton::~CButton((CButton *)(*(int *)(unaff_EBP + -0x10) + 0xd8));
  return;
}

/* 10006f16  Unwind@10006f16  (analyzer) */
void Unwind_10006f16(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x118));
  return;
}

/* 10006f24  Unwind@10006f24  (analyzer) */
void Unwind_10006f24(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x158));
  return;
}

/* 10006f32  Unwind@10006f32  (analyzer) */
void Unwind_10006f32(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x198));
  return;
}

/* 10006f40  Unwind@10006f40  (analyzer) */
void Unwind_10006f40(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x1d8));
  return;
}

/* 10006f4e  Unwind@10006f4e  (analyzer) */
void Unwind_10006f4e(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x218));
  return;
}

/* 10006f5c  Unwind@10006f5c  (analyzer) */
void Unwind_10006f5c(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 600));
  return;
}

/* 10006f6a  Unwind@10006f6a  (analyzer) */
void Unwind_10006f6a(void)

{
  int unaff_EBP;
  
  CComboBox::~CComboBox((CComboBox *)(*(int *)(unaff_EBP + -0x10) + 0x298));
  return;
}

/* 10006f78  Unwind@10006f78  (analyzer) */
void Unwind_10006f78(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x2d8));
  return;
}

/* 10006f86  Unwind@10006f86  (analyzer) */
void Unwind_10006f86(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x318));
  return;
}

/* 10006f94  Unwind@10006f94  (analyzer) */
void Unwind_10006f94(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x358));
  return;
}

/* 10006fa2  Unwind@10006fa2  (analyzer) */
void Unwind_10006fa2(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x398));
  return;
}

/* 10006fb0  Unwind@10006fb0  (analyzer) */
void Unwind_10006fb0(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x3d8));
  return;
}

/* 10006fbe  Unwind@10006fbe  (analyzer) */
void Unwind_10006fbe(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x418));
  return;
}

/* 10006fcc  Unwind@10006fcc  (analyzer) */
void Unwind_10006fcc(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x458));
  return;
}

/* 10006ff0  Unwind@10006ff0  (analyzer) */
void Unwind_10006ff0(void)

{
  int unaff_EBP;
  
  COlePropertyPage::~COlePropertyPage(*(COlePropertyPage **)(unaff_EBP + -0x10));
  return;
}

/* 10006ff8  Unwind@10006ff8  (analyzer) */
void Unwind_10006ff8(void)

{
  int unaff_EBP;
  
  CButton::~CButton((CButton *)(*(int *)(unaff_EBP + -0x10) + 0xd8));
  return;
}

/* 10007006  Unwind@10007006  (analyzer) */
void Unwind_10007006(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x118));
  return;
}

/* 10007014  Unwind@10007014  (analyzer) */
void Unwind_10007014(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x158));
  return;
}

/* 10007022  Unwind@10007022  (analyzer) */
void Unwind_10007022(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x198));
  return;
}

/* 10007030  Unwind@10007030  (analyzer) */
void Unwind_10007030(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x1d8));
  return;
}

/* 1000703e  Unwind@1000703e  (analyzer) */
void Unwind_1000703e(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 0x218));
  return;
}

/* 1000704c  Unwind@1000704c  (analyzer) */
void Unwind_1000704c(void)

{
  int unaff_EBP;
  
  CEdit::~CEdit((CEdit *)(*(int *)(unaff_EBP + -0x10) + 600));
  return;
}

/* 1000705a  Unwind@1000705a  (analyzer) */
void Unwind_1000705a(void)

{
  int unaff_EBP;
  
  CComboBox::~CComboBox((CComboBox *)(*(int *)(unaff_EBP + -0x10) + 0x298));
  return;
}

/* 10007068  Unwind@10007068  (analyzer) */
void Unwind_10007068(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x2d8));
  return;
}

/* 10007076  Unwind@10007076  (analyzer) */
void Unwind_10007076(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x318));
  return;
}

/* 10007084  Unwind@10007084  (analyzer) */
void Unwind_10007084(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x358));
  return;
}

/* 10007092  Unwind@10007092  (analyzer) */
void Unwind_10007092(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x398));
  return;
}

/* 100070a0  Unwind@100070a0  (analyzer) */
void Unwind_100070a0(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x3d8));
  return;
}

/* 100070ae  Unwind@100070ae  (analyzer) */
void Unwind_100070ae(void)

{
  int unaff_EBP;
  
  CStatic::~CStatic((CStatic *)(*(int *)(unaff_EBP + -0x10) + 0x418));
  return;
}

/* 100070d0  Unwind@100070d0  (analyzer) */
void Unwind_100070d0(void)

{
  int unaff_EBP;
  
  CPtrArray::~CPtrArray((CPtrArray *)(unaff_EBP + -0x20));
  return;
}

/* 100070e4  Unwind@100070e4  (analyzer) */
void Unwind_100070e4(void)

{
  int unaff_EBP;
  
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)(unaff_EBP + -0x10));
  return;
}

/* 100070f8  Unwind@100070f8  (analyzer) */
void Unwind_100070f8(void)

{
  int unaff_EBP;
  
  FUN_10001780(*(void **)(unaff_EBP + 0xc));
  return;
}

/* 10007101  Unwind@10007101  (analyzer) */
void Unwind_10007101(void)

{
  int unaff_EBP;
  
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)(unaff_EBP + 0xc));
  return;
}

/* 10007114  Unwind@10007114  (analyzer) */
void Unwind_10007114(void)

{
  int unaff_EBP;
  
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)(unaff_EBP + -0x10));
  return;
}

/* 10007128  Unwind@10007128  (analyzer) */
void Unwind_10007128(void)

{
  int unaff_EBP;
  
  AFX_MAINTAIN_STATE::~AFX_MAINTAIN_STATE((AFX_MAINTAIN_STATE *)(unaff_EBP + -0x10));
  return;
}
