/* ss3dnp.dll | Viewer browser interface
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 10001000  LinkTo  (analyzer) */
undefined4 LinkTo(LPCSTR param_1,LPCSTR param_2,HWND param_3)

{
  ATOM AVar1;
  ATOM AVar2;
  uint in_EAX;
  BOOL BVar3;
  
                    /* 0x1000  2  LinkTo */
  if (param_3 == (HWND)0x0) {
    return in_EAX & 0xffff0000;
  }
  GlobalAddAtomA(param_1);
  GlobalAddAtomA(param_2);
  AVar1 = GlobalAddAtomA(param_1);
  AVar2 = GlobalAddAtomA(param_2);
  BVar3 = PostMessageA(param_3,0x401,0,CONCAT22(AVar2,AVar1));
  return CONCAT22((short)((uint)BVar3 >> 0x10),1);
}

/* 10001060  StatusBar  (analyzer) */
void StatusBar(LPARAM param_1,HWND param_2)

{
                    /* 0x1060  3  StatusBar */
  SendMessageA(param_2,0x362,0,param_1);
  return;
}

/* 10001080  URLOpen  (analyzer) */
LRESULT URLOpen(LPCSTR param_1,LPCSTR param_2,HWND param_3)

{
  ATOM nAtom;
  ATOM nAtom_00;
  LRESULT LVar1;
  
                    /* 0x1080  4  URLOpen */
  if (param_3 == (HWND)0x0) {
    return 0;
  }
  nAtom = GlobalAddAtomA(param_1);
  nAtom_00 = GlobalAddAtomA(param_2);
  LVar1 = SendMessageA(param_3,0x405,(uint)nAtom,(uint)nAtom_00);
  GlobalDeleteAtom(nAtom);
  GlobalDeleteAtom(nAtom_00);
  return LVar1;
}

/* 100010e0  URLClose  (analyzer) */
LRESULT URLClose(LPARAM param_1,HWND param_2)

{
  LRESULT LVar1;
  
                    /* 0x10e0  5  URLClose */
  if (param_2 == (HWND)0x0) {
    return 0;
  }
  LVar1 = SendMessageA(param_2,0x406,0,param_1);
  return LVar1;
}

/* 10001110  URLRead  (analyzer) */
uint URLRead(undefined4 *param_1,int param_2,HANDLE param_3,undefined4 *param_4,HWND param_5)

{
  ATOM nAtom;
  HWND hMem;
  HANDLE hFileMappingObject;
  undefined4 *puVar1;
  uint uVar2;
  uint uVar3;
  SIZE_T dwMaximumSizeLow;
  CHAR local_40 [20];
  CHAR local_2c [44];
  
                    /* 0x1110  6  URLRead */
  uVar3 = 0;
  if (DAT_10003054 == 0) {
    DAT_10003054 = BrowserCaps(1,param_5);
  }
  if (param_5 != (HWND)0x0) {
    dwMaximumSizeLow = (int)param_3 * param_2;
    if (DAT_10003054 == 1) {
      hMem = GlobalAlloc(0x2002,dwMaximumSizeLow);
      wsprintfA(local_2c,s_0x_08lx_0x_08lx_0x_08lx_0x_08lx_10003034,param_2,param_3,param_4,hMem);
    }
    else {
      wsprintfA(local_40,s_URLRead__lx_10003028,param_4);
      hFileMappingObject =
           CreateFileMappingA((HANDLE)0xffffffff,(LPSECURITY_ATTRIBUTES)0x0,4,0,dwMaximumSizeLow,
                              local_40);
      puVar1 = MapViewOfFile(hFileMappingObject,2,0,0,dwMaximumSizeLow);
      wsprintfA(local_2c,s_0x_08lx_0x_08lx_0x_08lx_10003010,param_2,param_3,param_4);
      hMem = param_5;
      param_3 = hFileMappingObject;
      param_4 = puVar1;
    }
    nAtom = GlobalAddAtomA(local_2c);
    uVar3 = SendMessageA(param_5,0x407,0,(uint)nAtom);
    GlobalDeleteAtom(nAtom);
    if (DAT_10003054 == 1) {
      puVar1 = GlobalLock(hMem);
      if (0 < (int)uVar3) {
        for (uVar2 = uVar3 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
          *param_1 = *puVar1;
          puVar1 = puVar1 + 1;
          param_1 = param_1 + 1;
        }
        for (uVar2 = uVar3 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
          *(undefined1 *)param_1 = *(undefined1 *)puVar1;
          puVar1 = (undefined4 *)((int)puVar1 + 1);
          param_1 = (undefined4 *)((int)param_1 + 1);
        }
      }
      GlobalUnlock(hMem);
      GlobalFree(hMem);
      return uVar3;
    }
    if (0 < (int)uVar3) {
      puVar1 = param_4;
      for (uVar2 = uVar3 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
        *param_1 = *puVar1;
        puVar1 = puVar1 + 1;
        param_1 = param_1 + 1;
      }
      for (uVar2 = uVar3 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
        *(undefined1 *)param_1 = *(undefined1 *)puVar1;
        puVar1 = (undefined4 *)((int)puVar1 + 1);
        param_1 = (undefined4 *)((int)param_1 + 1);
      }
    }
    UnmapViewOfFile(param_4);
    CloseHandle(param_3);
  }
  return uVar3;
}

/* 10001290  URLGetC  (analyzer) */
LRESULT URLGetC(LPARAM param_1,HWND param_2)

{
  LRESULT LVar1;
  
                    /* 0x1290  7  URLGetC */
  if (param_2 == (HWND)0x0) {
    return 0;
  }
  LVar1 = SendMessageA(param_2,0x408,0,param_1);
  return LVar1;
}

/* 100012c0  BrowserCaps  (analyzer) */
LRESULT BrowserCaps(LPARAM param_1,HWND param_2)

{
  LRESULT LVar1;
  
                    /* 0x12c0  8  BrowserCaps */
  if (param_2 == (HWND)0x0) {
    return 0;
  }
  LVar1 = SendMessageA(param_2,0x409,0,param_1);
  return LVar1;
}

/* 100012f0  BrowserOpen  (analyzer) */
LRESULT BrowserOpen(LPCSTR param_1,LPCSTR param_2,HWND param_3)

{
  ATOM nAtom;
  ATOM nAtom_00;
  LRESULT LVar1;
  
                    /* 0x12f0  9  BrowserOpen */
  if (param_3 == (HWND)0x0) {
    return 0;
  }
  nAtom = GlobalAddAtomA(param_1);
  nAtom_00 = GlobalAddAtomA(param_2);
  LVar1 = SendMessageA(param_3,0x40a,(uint)nAtom,(uint)nAtom_00);
  GlobalDeleteAtom(nAtom);
  GlobalDeleteAtom(nAtom_00);
  return LVar1;
}

/* 10001350  BrowserClose  (analyzer) */
LRESULT BrowserClose(LPARAM param_1,HWND param_2)

{
  LRESULT LVar1;
  
                    /* 0x1350  10  BrowserClose */
  if (param_2 == (HWND)0x0) {
    return 0;
  }
  LVar1 = SendMessageA(param_2,0x40b,0,param_1);
  return LVar1;
}

/* 10001380  BrowserPutC  (analyzer) */
LRESULT BrowserPutC(char param_1,LPARAM param_2,HWND param_3)

{
  LRESULT LVar1;
  
                    /* 0x1380  11  BrowserPutC */
  if (param_3 == (HWND)0x0) {
    return 0;
  }
  LVar1 = SendMessageA(param_3,0x40d,(int)param_1,param_2);
  return LVar1;
}

/* 100013b0  BrowserPutS  (analyzer) */
LRESULT BrowserPutS(LPCSTR param_1,LPARAM param_2,HWND param_3)

{
  ATOM nAtom;
  LRESULT LVar1;
  
                    /* 0x13b0  12  BrowserPutS */
  if (param_3 == (HWND)0x0) {
    return 0;
  }
  nAtom = GlobalAddAtomA(param_1);
  LVar1 = SendMessageA(param_3,0x40e,(uint)nAtom,param_2);
  GlobalDeleteAtom(nAtom);
  return LVar1;
}

/* 10001400  FUN_10001400  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10001400(undefined4 param_1,int param_2)

{
  undefined4 *_Memory;
  undefined4 *puVar1;
  
  if (param_2 == 0) {
    if (DAT_10003058 < 1) {
      return 0;
    }
    DAT_10003058 = DAT_10003058 + -1;
  }
  _DAT_1000305c = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 == 1) {
    DAT_10003064 = malloc(0x80);
    if (DAT_10003064 == (undefined4 *)0x0) {
      return 0;
    }
    *DAT_10003064 = 0;
    DAT_10003060 = DAT_10003064;
    initterm(&DAT_10003000,&DAT_10003004);
    DAT_10003058 = DAT_10003058 + 1;
    return 1;
  }
  if ((param_2 == 0) && (DAT_10003064 != (undefined4 *)0x0)) {
    puVar1 = DAT_10003060 + -1;
    _Memory = DAT_10003064;
    if (DAT_10003064 <= puVar1) {
      do {
        if ((code *)*puVar1 != (code *)0x0) {
          (*(code *)*puVar1)();
          _Memory = DAT_10003064;
        }
        puVar1 = puVar1 + -1;
      } while (_Memory <= puVar1);
    }
    free(_Memory);
    DAT_10003064 = (undefined4 *)0x0;
  }
  return 1;
}

/* 100014d0  entry  (analyzer) */
int entry(HMODULE param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  
  iVar1 = 1;
  if ((param_2 == 0) && (DAT_10003058 == 0)) {
    return 0;
  }
  if ((param_2 == 1) || (param_2 == 2)) {
    if (DAT_10003068 != (code *)0x0) {
      iVar1 = (*DAT_10003068)(param_1,param_2,param_3);
    }
    if (iVar1 != 0) {
      iVar1 = FUN_10001400(param_1,param_2);
      if (iVar1 != 0) goto LAB_1000152e;
    }
    return 0;
  }
LAB_1000152e:
  iVar1 = FUN_10001590(param_1,param_2);
  if ((param_2 == 1) && (iVar1 == 0)) {
    FUN_10001400(param_1,0);
  }
  if ((param_2 == 0) || (param_2 == 3)) {
    iVar2 = FUN_10001400(param_1,param_2);
    if (iVar2 == 0) {
      iVar1 = 0;
    }
    if ((iVar1 != 0) && (DAT_10003068 != (code *)0x0)) {
      iVar1 = (*DAT_10003068)(param_1,param_2,param_3);
    }
  }
  return iVar1;
}

/* 10001580  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10001590  FUN_10001590  (analyzer) */
undefined4 FUN_10001590(HMODULE param_1,int param_2)

{
  if ((param_2 == 1) && (DAT_10003068 == 0)) {
    DisableThreadLibraryCalls(param_1);
  }
  return 1;
}
