/* ds32.dll | Trainer support
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 10001000  entry  (analyzer) */
undefined4 entry(undefined4 param_1)

{
  DAT_1000744c = param_1;
  return 1;
}

/* 10001020  WEP  (analyzer) */
undefined4 WEP(void)

{
                    /* 0x1020  1  WEP */
  return 1;
}

/* 10001030  SetSpecialReset  (analyzer) */
void SetSpecialReset(int param_1)

{
                    /* 0x1030  24  SetSpecialReset */
  if (param_1 == 0) {
    DAT_100073f0 = 0;
    DAT_100073f4 = 1;
    return;
  }
  DAT_100073f0 = 1;
  return;
}

/* 10001060  SendKeys  (analyzer) */
undefined4 SendKeys(BYTE *param_1)

{
  undefined4 *puVar1;
  int iVar2;
  uint local_4;
  
                    /* 0x1060  18  SendKeys */
  local_4 = 0x286;
  puVar1 = FUN_10002820(0x7ffe,0x286);
  iVar2 = FUN_10001b70(param_1,(int)puVar1,(int *)&local_4);
  if (iVar2 == 0) {
    FreeMacroData((int)puVar1);
    return 0;
  }
  PlayMacro(puVar1,local_4);
  FreeMacroData((int)puVar1);
  return 1;
}

/* 100010c0  RecordMacro  (analyzer) */
undefined4 * RecordMacro(int *param_1,undefined4 param_2)

{
  HOOKPROC lpfn;
  BOOL BVar1;
  tagMSG local_94;
  CHAR local_78 [40];
  CHAR local_50 [80];
  
                    /* 0x10c0  19  RecordMacro */
  if (DAT_100073dc != (HHOOK)0x0) {
    LoadStringA(DAT_1000744c,100,local_78,0x28);
    LoadStringA(DAT_1000744c,0x65,local_50,0x50);
    MessageBoxA((HWND)0x0,local_50,local_78,0x2040);
    *param_1 = 0;
    return (undefined4 *)0x0;
  }
  DAT_100073f0 = 1;
  DAT_1000743c = 5000;
  DAT_10007438 = FUN_10002820(0x7ffe,0x9c);
  DAT_10007430 = 0;
  DAT_10007440 = 0;
  DAT_10007444 = param_2;
  DAT_10007454 = GetTickCount();
  lpfn = (HOOKPROC)GetProcAddress(DAT_1000744c,s_JournalRecordHookProc_10005004);
  DAT_100073dc = SetWindowsHookExA(0,lpfn,DAT_1000744c,0);
  if (DAT_100073dc == (HHOOK)0x0) {
    DAT_100073f0 = 0;
    *param_1 = 0;
    return (undefined4 *)0x0;
  }
  do {
    BVar1 = PeekMessageA(&local_94,(HWND)0x0,0,0,1);
    if (BVar1 != 0) {
      TranslateMessage(&local_94);
      DispatchMessageA(&local_94);
    }
  } while (DAT_100073dc != (HHOOK)0x0);
  *param_1 = DAT_10007430 * 0x14;
  DAT_100073f0 = 0;
  return DAT_10007438;
}

/* 10001230  PlayMacro  (analyzer) */
void PlayMacro(undefined4 param_1,uint param_2)

{
  HOOKPROC lpfn;
  BOOL BVar1;
  tagMSG local_1c;
  
                    /* 0x1230  20  PlayMacro */
  DAT_1000743c = 0;
  DAT_10007430 = param_2 / 0x14;
  DAT_10007438 = param_1;
  DAT_10007454 = GetTickCount();
  DAT_100073f0 = (HHOOK)0x1;
  lpfn = (HOOKPROC)GetProcAddress(DAT_1000744c,s_JournalPlayHookProc_1000501c);
  DAT_100073d8 = SetWindowsHookExA(1,lpfn,DAT_1000744c,0);
  if (DAT_100073d8 == (HHOOK)0x0) {
    DAT_100073f0 = DAT_100073d8;
    return;
  }
  do {
    BVar1 = PeekMessageA(&local_1c,(HWND)0x0,0,0,1);
    if (BVar1 != 0) {
      TranslateMessage(&local_1c);
      DispatchMessageA(&local_1c);
    }
  } while (DAT_100073d8 != (HHOOK)0x0);
  DAT_100073f0 = (HHOOK)0x0;
  DAT_100073f4 = 1;
  return;
}

/* 10001310  FreeMacroData  (analyzer) */
undefined4 FreeMacroData(int param_1)

{
                    /* 0x1310  21  FreeMacroData */
  FUN_10002870(0x7ffe,param_1);
  return 1;
}

/* 10001330  SetCaptureHook  (analyzer) */
undefined4 SetCaptureHook(int param_1)

{
                    /* 0x1330  28  SetCaptureHook */
  if (param_1 == 0) {
    if (DAT_100073dc == (HHOOK)0x0) {
      return 0;
    }
    UnhookWindowsHookEx(DAT_100073dc);
    DAT_100073dc = (HHOOK)0x0;
    DAT_100073f0 = 0;
  }
  else {
    if (DAT_100073dc != (HHOOK)0x0) {
      return 0;
    }
    DAT_10007448 = (HOOKPROC)GetProcAddress(DAT_1000744c,s_CaptureHookProc_10005030);
    DAT_100073dc = SetWindowsHookExA(0,DAT_10007448,DAT_1000744c,0);
    DAT_100073f0 = 1;
    if (DAT_100073dc == (HHOOK)0x0) {
      return 0;
    }
  }
  return 1;
}

/* 100013b0  SetKeyboardHook  (analyzer) */
undefined4 SetKeyboardHook(int param_1)

{
  DWORD dwThreadId;
  
                    /* 0x13b0  27  SetKeyboardHook */
  if (param_1 == 0) {
    if (DAT_100073e0 == (HHOOK)0x0) {
      return 0;
    }
    UnhookWindowsHookEx(DAT_100073e0);
    DAT_100073e0 = (HHOOK)0x0;
  }
  else {
    if (DAT_100073e0 != (HHOOK)0x0) {
      return 0;
    }
    DAT_10007448 = (HOOKPROC)GetProcAddress(DAT_1000744c,s_KeyboardHookProc_10005040);
    dwThreadId = GetCurrentThreadId();
    DAT_100073e0 = SetWindowsHookExA(2,DAT_10007448,DAT_1000744c,dwThreadId);
    if (DAT_100073e0 == (HHOOK)0x0) {
      return 0;
    }
  }
  return 1;
}

/* 10001430  SetMouseHook  (analyzer) */
undefined4 SetMouseHook(int param_1,undefined4 param_2)

{
  DWORD dwThreadId;
  
                    /* 0x1430  26  SetMouseHook */
  if (param_1 == 0) {
    if (DAT_100073e4 == (HHOOK)0x0) {
      return 0;
    }
    DAT_100073f8 = 0;
    UnhookWindowsHookEx(DAT_100073e4);
    DAT_100073e4 = (HHOOK)0x0;
  }
  else {
    if (DAT_100073e4 != (HHOOK)0x0) {
      return 0;
    }
    DAT_100073f8 = param_2;
    DAT_10007434 = (HOOKPROC)GetProcAddress(DAT_1000744c,s_MouseHookProc_10005054);
    dwThreadId = GetCurrentThreadId();
    DAT_100073e4 = SetWindowsHookExA(7,DAT_10007434,DAT_1000744c,dwThreadId);
    if (DAT_100073e4 == (HHOOK)0x0) {
      return 0;
    }
  }
  return 1;
}

/* 100014c0  AllowUserInput  (analyzer) */
undefined4 AllowUserInput(int param_1)

{
                    /* 0x14c0  25  AllowUserInput */
  DAT_10005000 = (uint)(param_1 != 0);
  return 1;
}

/* 100014e0  FreeEventHooks  (analyzer) */
undefined4 FreeEventHooks(void)

{
                    /* 0x14e0  22  FreeEventHooks */
  if (DAT_100073dc != (HHOOK)0x0) {
    UnhookWindowsHookEx(DAT_100073dc);
    DAT_100073dc = (HHOOK)0x0;
  }
  if (DAT_100073d8 != (HHOOK)0x0) {
    UnhookWindowsHookEx(DAT_100073d8);
    DAT_100073d8 = (HHOOK)0x0;
  }
  if (DAT_100073e0 != (HHOOK)0x0) {
    UnhookWindowsHookEx(DAT_100073e0);
    DAT_100073e0 = (HHOOK)0x0;
  }
  if (DAT_100073e4 != (HHOOK)0x0) {
    UnhookWindowsHookEx(DAT_100073e4);
    DAT_100073e4 = (HHOOK)0x0;
  }
  DAT_100073ec = 0;
  return 1;
}

/* 10001540  SetEventHandler  (analyzer) */
undefined4 SetEventHandler(undefined4 param_1,undefined4 param_2)

{
                    /* 0x1540  23  SetEventHandler */
  DAT_100073e8 = param_1;
  DAT_100073ec = param_2;
  return 1;
}

/* 10001560  KeyboardHookProc  (analyzer) */
LRESULT KeyboardHookProc(int param_1,WPARAM param_2,uint param_3)

{
  ushort uVar1;
  LRESULT LVar2;
  uint uVar3;
  undefined4 local_30 [3];
  WPARAM local_24;
  uint local_20;
  uint local_1c;
  
                    /* 0x1560  15  KeyboardHookProc */
  uVar3 = 0;
  if (((DAT_100073f0 != 0) || (param_1 < 0)) || (param_1 == 3)) {
LAB_10001686:
    LVar2 = CallNextHookEx(DAT_100073e0,param_1,param_2,param_3);
    return LVar2;
  }
  if (((DAT_100073e8 != 0) && (param_2 != 0x10)) &&
     ((param_2 != 0x11 && ((param_2 != 0x12 && ((param_3 & 0x80000000) == 0)))))) {
    if ((DAT_100073f4 != 0) && (DAT_10007450 == param_2)) goto LAB_10001686;
    DAT_100073f4 = 0;
    DAT_10007450 = param_2;
    local_30[0] = 9;
    local_24 = param_2;
    local_20 = param_3;
    uVar1 = GetKeyState(0x10);
    if ((uVar1 & 0x8000) != 0) {
      uVar3 = 2;
    }
    uVar1 = GetKeyState(0x11);
    if ((uVar1 & 0x8000) != 0) {
      uVar3 = uVar3 | 1;
    }
    uVar1 = GetKeyState(0x12);
    if ((uVar1 & 0x8000) != 0) {
      uVar3 = uVar3 | 4;
    }
    local_1c = uVar3;
    if (DAT_100073ec != (code *)0x0) {
      (*DAT_100073ec)(DAT_100073e8,9,local_30);
    }
  }
  if ((DAT_10005000 == 0) || (DAT_100073e0 == (HHOOK)0x0)) {
    return 1;
  }
  LVar2 = CallNextHookEx(DAT_100073e0,param_1,param_2,param_3);
  return LVar2;
}

/* 100016a0  MouseHookProc  (analyzer) */
LRESULT MouseHookProc(int param_1,uint param_2,LONG *param_3)

{
  LRESULT LVar1;
  undefined4 uVar2;
  undefined4 local_30;
  tagPOINT local_2c;
  uint local_24;
  
                    /* 0x16a0  14  MouseHookProc */
  if (((DAT_100073f0 != 0) || (param_1 < 0)) || (param_1 == 3)) {
    LVar1 = CallNextHookEx(DAT_100073e4,param_1,param_2,(LPARAM)param_3);
    return LVar1;
  }
  if (DAT_100073e8 != 0) {
    if ((DAT_100073f4 != 0) && (DAT_10007450 == param_2)) {
      LVar1 = CallNextHookEx(DAT_100073e4,param_1,param_2,(LPARAM)param_3);
      return LVar1;
    }
    DAT_100073f4 = 0;
    switch(param_2) {
    case 0x200:
      uVar2 = 2;
      break;
    case 0x201:
      uVar2 = 3;
      break;
    case 0x202:
      uVar2 = 4;
      break;
    case 0x203:
      uVar2 = 5;
      break;
    case 0x204:
      uVar2 = 6;
      break;
    case 0x205:
      uVar2 = 7;
      break;
    case 0x206:
      uVar2 = 8;
      break;
    default:
      goto switchD_10001725_default;
    }
    DAT_10007450 = param_2;
    local_2c.y = param_3[1];
    local_2c.x = *param_3;
    local_24 = param_2;
    local_30 = uVar2;
    if (DAT_100073f8 != (HWND)0x0) {
      if (DAT_100073f8 != (HWND)param_3[2]) goto switchD_10001725_default;
      ScreenToClient(DAT_100073f8,&local_2c);
    }
    if (DAT_100073ec != (code *)0x0) {
      (*DAT_100073ec)(DAT_100073e8,uVar2,&local_30);
    }
  }
switchD_10001725_default:
  if (DAT_100073e4 == (HHOOK)0x0) {
    return 1;
  }
  if (((DAT_10005000 == 0) && (param_2 < 0x207)) &&
     ((0x200 < param_2 || ((0xa0 < param_2 && (param_2 < 0xa7)))))) {
    return 1;
  }
  LVar1 = CallNextHookEx(DAT_100073e4,param_1,param_2,(LPARAM)param_3);
  return LVar1;
}

/* 10001860  JournalRecordHookProc  (analyzer) */
undefined4 JournalRecordHookProc(int param_1,WPARAM param_2,int *param_3)

{
  int *piVar1;
  int iVar2;
  DWORD DVar3;
  undefined4 *puVar4;
  uint uVar5;
  uint uVar6;
  
                    /* 0x1860  16  JournalRecordHookProc */
  if (param_1 < 0) {
    CallNextHookEx(DAT_100073dc,param_1,param_2,(LPARAM)param_3);
    return 0;
  }
  iVar2 = *param_3;
  if ((iVar2 == 0x100) || (iVar2 == 0x104)) {
    if (DAT_10007440 != 0) goto LAB_100018e5;
    if ((param_3[1] & 0xffU) == DAT_10007444) {
      DAT_10007454 = GetTickCount();
      DAT_10007440 = 1;
      MessageBeep(0);
      return 0;
    }
  }
  if (DAT_10007440 == 0) {
    return 0;
  }
LAB_100018e5:
  if (((iVar2 == 0x100) || (iVar2 == 0x104)) && ((param_3[1] & 0xffU) == DAT_10007444)) {
    UnhookWindowsHookEx(DAT_100073dc);
    DAT_100073dc = (HHOOK)0x0;
    MessageBeep(0);
    return 0;
  }
  piVar1 = DAT_10007438 + DAT_10007430 * 5;
  DAT_10007430 = DAT_10007430 + 1;
  DVar3 = GetTickCount();
  piVar1[3] = DVar3 - DAT_10007454;
  *piVar1 = *param_3;
  piVar1[1] = param_3[1];
  piVar1[2] = param_3[2];
  if (DAT_1000743c <= (uint)((DAT_10007430 + 5) * 0x14)) {
    if (64999 < DAT_1000743c) {
      DAT_10007430 = DAT_10007430 + -0x32;
      return 0;
    }
    DAT_1000743c = DAT_1000743c + 1000;
    puVar4 = FUN_10002820(0x7ffe,DAT_1000743c);
    uVar5 = 0;
    if (DAT_1000743c != 1000) {
      do {
        uVar6 = uVar5 + 1;
        *(undefined1 *)(uVar5 + (int)puVar4) = *(undefined1 *)(uVar5 + (int)DAT_10007438);
        uVar5 = uVar6;
      } while (uVar6 < DAT_1000743c - 1000);
    }
    FUN_10002870(0x7ffe,(int)DAT_10007438);
    DAT_10007438 = puVar4;
  }
  return 0;
}

/* 10001a00  CaptureHookProc  (analyzer) */
void CaptureHookProc(int param_1,WPARAM param_2,int *param_3)

{
  undefined4 local_30 [3];
  uint local_24;
  
                    /* 0x1a00  29  CaptureHookProc */
  if (param_1 < 0) {
    CallNextHookEx(DAT_100073dc,param_1,param_2,(LPARAM)param_3);
    return;
  }
  if (*param_3 == 0x101) {
    local_30[0] = 9;
    local_24 = param_3[1] & 0xff;
    if (DAT_100073ec != (code *)0x0) {
      (*DAT_100073ec)(DAT_100073e8,9,local_30);
    }
  }
  CallNextHookEx(DAT_100073dc,param_1,param_2,(LPARAM)param_3);
  return;
}

/* 10001a90  JournalPlayHookProc  (analyzer) */
uint JournalPlayHookProc(int param_1,WPARAM param_2,undefined4 *param_3)

{
  undefined4 *puVar1;
  DWORD DVar2;
  int iVar3;
  uint uVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  
                    /* 0x1a90  17  JournalPlayHookProc */
  if (param_1 < 0) {
    CallNextHookEx(DAT_100073d8,param_1,param_2,(LPARAM)param_3);
    return 0;
  }
  if (param_1 == 1) {
    puVar1 = (undefined4 *)(DAT_10007438 + DAT_1000743c * 0x14);
    puVar5 = puVar1;
    puVar6 = param_3;
    for (iVar3 = 5; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar6 = *puVar5;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
    }
    param_3[3] = DAT_10007454 + puVar1[3];
    DVar2 = GetTickCount();
    uVar4 = (DAT_10007454 + puVar1[3]) - DVar2;
    return ((int)uVar4 < 0) - 1 & uVar4;
  }
  if (param_1 != 2) {
    CallNextHookEx(DAT_100073d8,param_1,param_2,(LPARAM)param_3);
    return 0;
  }
  DAT_1000743c = DAT_1000743c + 1;
  if (DAT_1000743c < DAT_10007430) {
    return 0;
  }
  UnhookWindowsHookEx(DAT_100073d8);
  DAT_100073d8 = (HHOOK)0x0;
  return 0;
}

/* 10001b70  FUN_10001b70  (analyzer) */
undefined4 __cdecl FUN_10001b70(BYTE *param_1,int param_2,int *param_3)

{
  undefined4 *puVar1;
  uint uVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  uint uVar5;
  
  puVar1 = FUN_10002820(0x7ffe,0x8c);
  uVar2 = FUN_10001c00(param_1,(int)puVar1);
  if (0x3ff < uVar2) {
    uVar2 = 0x400;
  }
  if (uVar2 != 0) {
    puVar3 = (undefined4 *)(param_2 + 8);
    puVar4 = puVar1;
    uVar5 = uVar2;
    do {
      puVar3[1] = 5;
      *puVar3 = 1;
      puVar3[-2] = *puVar4;
      puVar3[-1] = *(undefined4 *)((int)puVar4 + 2);
      puVar3 = puVar3 + 5;
      uVar5 = uVar5 - 1;
      puVar4 = puVar4 + 1;
    } while (uVar5 != 0);
  }
  *param_3 = uVar2 * 0x14;
  FUN_10002870(0x7ffe,(int)puVar1);
  return 1;
}

/* 10001c00  FUN_10001c00  (analyzer) */
uint __cdecl FUN_10001c00(BYTE *param_1,int param_2)

{
  BYTE BVar1;
  char cVar2;
  undefined3 extraout_var;
  undefined3 extraout_var_00;
  int iVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  CHAR local_8 [8];
  
  BVar1 = *param_1;
  iVar5 = 0;
  iVar6 = 0;
  iVar3 = 0;
  uVar4 = 0;
  do {
    if (BVar1 == '\0') {
      return uVar4;
    }
    FUN_100028b0(param_1,local_8,0,1);
    switch(local_8[0]) {
    case '%':
      iVar5 = 1;
      goto LAB_10001cf1;
    default:
      cVar2 = FUN_10002070(&param_1,&param_2,iVar5,iVar6,iVar3);
      iVar5 = CONCAT31(extraout_var_00,cVar2);
      break;
    case '(':
      iVar5 = FUN_10001ee0((int *)&param_1,&param_2,iVar5,iVar6,iVar3);
      break;
    case '+':
      iVar3 = 1;
      goto LAB_10001cf1;
    case '^':
      iVar6 = 1;
      goto LAB_10001cf1;
    case '{':
      iVar5 = FUN_10001da0((int *)&param_1,&param_2,iVar5,iVar6,iVar3);
      break;
    case '~':
      cVar2 = FUN_100022a0(&param_2,iVar5,iVar6,iVar3,0xd);
      iVar5 = CONCAT31(extraout_var,cVar2);
    }
    uVar4 = uVar4 + iVar5;
    iVar5 = 0;
    iVar6 = 0;
    iVar3 = 0;
LAB_10001cf1:
    if (0x400 < uVar4) {
      return uVar4;
    }
    if (*param_1 == '\0') {
      return uVar4;
    }
    param_1 = (BYTE *)FUN_10002940((LPCSTR)param_1);
    BVar1 = *param_1;
  } while( true );
}

/* 10001da0  FUN_10001da0  (analyzer) */
int __cdecl FUN_10001da0(int *param_1,int *param_2,int param_3,int param_4,int param_5)

{
  bool bVar1;
  char cVar2;
  uint uVar3;
  int iVar4;
  undefined3 extraout_var;
  char *pcVar5;
  CHAR *pCVar6;
  int iVar7;
  uint uVar8;
  int local_34;
  int local_30;
  CHAR *local_2c;
  CHAR local_28;
  char local_27 [39];
  
  iVar4 = *param_1;
  iVar7 = 0;
  bVar1 = false;
  pCVar6 = (CHAR *)(iVar4 + 1);
  local_34 = 0;
  *param_1 = (int)pCVar6;
  uVar8 = 1;
  local_30 = 0;
  pcVar5 = (char *)(iVar4 + 2);
  local_28 = *pCVar6;
  *param_1 = (int)pcVar5;
  cVar2 = *pcVar5;
  while (cVar2 != '}') {
    cVar2 = *(char *)*param_1;
    if ((cVar2 == '\0') || (0x27 < uVar8)) break;
    pcVar5 = (char *)*param_1 + 1;
    local_27[uVar8 - 1] = cVar2;
    *param_1 = (int)pcVar5;
    uVar8 = uVar8 + 1;
    cVar2 = *pcVar5;
  }
  uVar3 = 0;
  local_27[uVar8 - 1] = '\0';
  if (uVar8 != 0) {
    do {
      if (bVar1) {
        (&DAT_100073b0)[iVar7] = local_27[uVar3 - 1];
        iVar7 = iVar7 + 1;
      }
      if (local_27[uVar3 - 1] == ' ') {
        bVar1 = true;
        local_27[uVar3 - 1] = '\0';
      }
      uVar3 = uVar3 + 1;
    } while (uVar3 < uVar8);
    local_34 = iVar7;
  }
  (&DAT_100073b0)[local_34] = 0;
  if (bVar1) {
    param_1 = (int *)FUN_100029f0(&DAT_100073b0);
    if ((int *)0x64 < param_1) {
      param_1 = (int *)0x64;
    }
  }
  else {
    param_1 = (int *)0x1;
  }
  if (param_1 != (int *)0x0) {
    do {
      local_2c = &local_28;
      local_34 = 0;
      iVar4 = FUN_10002490(&local_28,param_2,param_3,param_4,param_5,&local_34);
      if (iVar4 == 0) {
        cVar2 = FUN_10002070(&local_2c,param_2,param_3,param_4,param_5);
        local_34 = CONCAT31(extraout_var,cVar2);
      }
      local_30 = local_30 + local_34;
      param_1 = (int *)((int)param_1 + -1);
    } while (param_1 != (int *)0x0);
  }
  return local_30;
}

/* 10001ee0  FUN_10001ee0  (analyzer) */
int __cdecl FUN_10001ee0(int *param_1,int *param_2,int param_3,int param_4,int param_5)

{
  char cVar1;
  char *pcVar2;
  undefined3 extraout_var;
  int iVar3;
  undefined3 extraout_var_00;
  int local_c;
  CHAR local_8 [8];
  
  local_c = 0;
  pcVar2 = (char *)FUN_10002940((LPCSTR)*param_1);
  *param_1 = (int)pcVar2;
  if (*pcVar2 != '\0') {
    do {
      if (*(BYTE *)*param_1 == ')') {
        return local_c;
      }
      FUN_100028b0((BYTE *)*param_1,local_8,0,1);
      switch(local_8[0]) {
      case '%':
        param_3 = 1;
        goto LAB_10001fd5;
      default:
        cVar1 = FUN_10002070(param_1,param_2,param_3,param_4,param_5);
        iVar3 = CONCAT31(extraout_var_00,cVar1);
        break;
      case '(':
        iVar3 = FUN_10001ee0(param_1,param_2,param_3,param_4,param_5);
        break;
      case '+':
        param_5 = 1;
        goto LAB_10001fd5;
      case '^':
        param_4 = 1;
        goto LAB_10001fd5;
      case '{':
        iVar3 = FUN_10001da0(param_1,param_2,param_3,param_4,param_5);
        break;
      case '~':
        cVar1 = FUN_100022a0(param_2,param_3,param_4,param_5,0xd);
        iVar3 = CONCAT31(extraout_var,cVar1);
      }
      local_c = local_c + iVar3;
LAB_10001fd5:
      pcVar2 = (char *)FUN_10002940((LPCSTR)*param_1);
      *param_1 = (int)pcVar2;
    } while (*pcVar2 != '\0');
  }
  return local_c;
}

/* 10002070  FUN_10002070  (analyzer) */
char __cdecl FUN_10002070(undefined4 *param_1,int *param_2,int param_3,int param_4,int param_5)

{
  ushort uVar1;
  UINT UVar2;
  undefined1 *puVar3;
  char cVar4;
  char cVar5;
  CHAR local_8 [8];
  
  FUN_100028b0((BYTE *)*param_1,local_8,0,1);
  uVar1 = VkKeyScanA(local_8[0]);
  cVar5 = param_4 != 0;
  if ((bool)cVar5) {
    *(undefined1 *)*param_2 = 0;
    *(undefined1 *)(*param_2 + 1) = 1;
    *(undefined1 *)(*param_2 + 2) = 0x11;
    UVar2 = MapVirtualKeyA(0x11,0);
    *(char *)(*param_2 + 3) = (char)UVar2;
    *param_2 = *param_2 + 4;
  }
  if (param_3 != 0) {
    if (param_4 == 0) {
      *(undefined1 *)*param_2 = 4;
      *(undefined1 *)(*param_2 + 1) = 1;
    }
    else {
      *(undefined1 *)*param_2 = 0;
      *(undefined1 *)(*param_2 + 1) = 1;
    }
    *(undefined1 *)(*param_2 + 2) = 0x12;
    UVar2 = MapVirtualKeyA(0x12,0);
    *(char *)(*param_2 + 3) = (char)UVar2;
    cVar5 = cVar5 + '\x01';
    *param_2 = *param_2 + 4;
  }
  if ((param_5 != 0) || ((uVar1 & 0x100) != 0)) {
    if ((param_4 == 0) && (param_3 != 0)) {
      *(undefined1 *)*param_2 = 4;
      *(undefined1 *)(*param_2 + 1) = 1;
    }
    else {
      *(undefined1 *)*param_2 = 0;
      *(undefined1 *)(*param_2 + 1) = 1;
    }
    *(undefined1 *)(*param_2 + 2) = 0x10;
    UVar2 = MapVirtualKeyA(0x10,0);
    *(char *)(*param_2 + 3) = (char)UVar2;
    cVar5 = cVar5 + '\x01';
    *param_2 = *param_2 + 4;
  }
  if ((param_4 == 0) && (param_3 != 0)) {
    *(undefined1 *)*param_2 = 4;
    *(undefined1 *)(*param_2 + 1) = 1;
  }
  else {
    *(undefined1 *)*param_2 = 0;
    *(undefined1 *)(*param_2 + 1) = 1;
  }
  *(char *)(*param_2 + 2) = (char)uVar1;
  UVar2 = MapVirtualKeyA((int)(short)uVar1 & 0xffU,0);
  *(char *)(*param_2 + 3) = (char)UVar2;
  puVar3 = (undefined1 *)(*param_2 + 4);
  *param_2 = (int)puVar3;
  if ((param_4 == 0) && (param_3 != 0)) {
    *puVar3 = 5;
    *(undefined1 *)(*param_2 + 1) = 1;
  }
  else {
    *puVar3 = 1;
    *(undefined1 *)(*param_2 + 1) = 1;
  }
  *(char *)(*param_2 + 2) = (char)uVar1;
  UVar2 = MapVirtualKeyA((int)(short)uVar1 & 0xffU,0);
  *(char *)(*param_2 + 3) = (char)UVar2;
  puVar3 = (undefined1 *)(*param_2 + 4);
  cVar4 = cVar5 + '\x02';
  *param_2 = (int)puVar3;
  if ((param_5 != 0) || ((uVar1 & 0x100) != 0)) {
    if ((param_4 == 0) && (param_3 != 0)) {
      *puVar3 = 5;
      *(undefined1 *)(*param_2 + 1) = 1;
    }
    else {
      *puVar3 = 1;
      *(undefined1 *)(*param_2 + 1) = 1;
    }
    *(undefined1 *)(*param_2 + 2) = 0x10;
    UVar2 = MapVirtualKeyA(0x10,0);
    *(char *)(*param_2 + 3) = (char)UVar2;
    puVar3 = (undefined1 *)(*param_2 + 4);
    cVar4 = cVar5 + '\x03';
    *param_2 = (int)puVar3;
  }
  if (param_3 != 0) {
    *puVar3 = 1;
    *(undefined1 *)(*param_2 + 1) = 1;
    *(undefined1 *)(*param_2 + 2) = 0x12;
    UVar2 = MapVirtualKeyA(0x12,0);
    *(char *)(*param_2 + 3) = (char)UVar2;
    puVar3 = (undefined1 *)(*param_2 + 4);
    cVar4 = cVar4 + '\x01';
    *param_2 = (int)puVar3;
  }
  if (param_4 != 0) {
    *puVar3 = 1;
    *(undefined1 *)(*param_2 + 1) = 1;
    *(undefined1 *)(*param_2 + 2) = 0x11;
    UVar2 = MapVirtualKeyA(0x11,0);
    *(char *)(*param_2 + 3) = (char)UVar2;
    cVar4 = cVar4 + '\x01';
    *param_2 = *param_2 + 4;
  }
  return cVar4;
}

/* 100022a0  FUN_100022a0  (analyzer) */
char __cdecl FUN_100022a0(int *param_1,int param_2,int param_3,int param_4,UINT param_5)

{
  UINT UVar1;
  undefined1 *puVar2;
  char cVar3;
  char cVar4;
  
  cVar4 = param_3 != 0;
  if ((bool)cVar4) {
    *(undefined1 *)*param_1 = 0;
    *(undefined1 *)(*param_1 + 1) = 1;
    *(undefined1 *)(*param_1 + 2) = 0x11;
    UVar1 = MapVirtualKeyA(0x11,0);
    *(char *)(*param_1 + 3) = (char)UVar1;
    *param_1 = *param_1 + 4;
  }
  if (param_2 != 0) {
    if (param_3 == 0) {
      *(undefined1 *)*param_1 = 4;
      *(undefined1 *)(*param_1 + 1) = 1;
    }
    else {
      *(undefined1 *)*param_1 = 0;
      *(undefined1 *)(*param_1 + 1) = 1;
    }
    *(undefined1 *)(*param_1 + 2) = 0x12;
    UVar1 = MapVirtualKeyA(0x12,0);
    *(char *)(*param_1 + 3) = (char)UVar1;
    cVar4 = cVar4 + '\x01';
    *param_1 = *param_1 + 4;
  }
  if (param_4 != 0) {
    if ((param_3 == 0) && (param_2 != 0)) {
      *(undefined1 *)*param_1 = 4;
      *(undefined1 *)(*param_1 + 1) = 1;
    }
    else {
      *(undefined1 *)*param_1 = 0;
      *(undefined1 *)(*param_1 + 1) = 1;
    }
    *(undefined1 *)*param_1 = 0;
    *(undefined1 *)(*param_1 + 1) = 1;
    *(undefined1 *)(*param_1 + 2) = 0x10;
    UVar1 = MapVirtualKeyA(0x10,0);
    *(char *)(*param_1 + 3) = (char)UVar1;
    cVar4 = cVar4 + '\x01';
    *param_1 = *param_1 + 4;
  }
  if ((param_3 == 0) && (param_2 != 0)) {
    *(undefined1 *)*param_1 = 4;
    *(undefined1 *)(*param_1 + 1) = 1;
  }
  else {
    *(undefined1 *)*param_1 = 0;
    *(undefined1 *)(*param_1 + 1) = 1;
  }
  *(char *)(*param_1 + 2) = (char)param_5;
  UVar1 = MapVirtualKeyA(param_5,0);
  *(char *)(*param_1 + 3) = (char)UVar1;
  puVar2 = (undefined1 *)(*param_1 + 4);
  *param_1 = (int)puVar2;
  if ((param_3 == 0) && (param_2 != 0)) {
    *puVar2 = 5;
    *(undefined1 *)(*param_1 + 1) = 1;
  }
  else {
    *puVar2 = 1;
    *(undefined1 *)(*param_1 + 1) = 1;
  }
  *(char *)(*param_1 + 2) = (char)param_5;
  UVar1 = MapVirtualKeyA(param_5,0);
  *(char *)(*param_1 + 3) = (char)UVar1;
  puVar2 = (undefined1 *)(*param_1 + 4);
  cVar3 = cVar4 + '\x02';
  *param_1 = (int)puVar2;
  if (param_4 != 0) {
    if ((param_3 == 0) && (param_2 != 0)) {
      *puVar2 = 5;
      *(undefined1 *)(*param_1 + 1) = 1;
    }
    else {
      *puVar2 = 1;
      *(undefined1 *)(*param_1 + 1) = 1;
    }
    *(undefined1 *)(*param_1 + 2) = 0x10;
    UVar1 = MapVirtualKeyA(0x10,0);
    *(char *)(*param_1 + 3) = (char)UVar1;
    puVar2 = (undefined1 *)(*param_1 + 4);
    cVar3 = cVar4 + '\x03';
    *param_1 = (int)puVar2;
  }
  if (param_2 != 0) {
    *puVar2 = 1;
    *(undefined1 *)(*param_1 + 1) = 1;
    *(undefined1 *)(*param_1 + 2) = 0x12;
    UVar1 = MapVirtualKeyA(0x12,0);
    *(char *)(*param_1 + 3) = (char)UVar1;
    puVar2 = (undefined1 *)(*param_1 + 4);
    cVar3 = cVar3 + '\x01';
    *param_1 = (int)puVar2;
  }
  if (param_3 != 0) {
    *puVar2 = 1;
    *(undefined1 *)(*param_1 + 1) = 1;
    *(undefined1 *)(*param_1 + 2) = 0x11;
    UVar1 = MapVirtualKeyA(0x11,0);
    *(char *)(*param_1 + 3) = (char)UVar1;
    cVar3 = cVar3 + '\x01';
    *param_1 = *param_1 + 4;
  }
  return cVar3;
}

/* 10002490  FUN_10002490  (analyzer) */
undefined4 __cdecl
FUN_10002490(LPCSTR param_1,int *param_2,int param_3,int param_4,int param_5,undefined4 *param_6)

{
  char cVar1;
  UINT UVar2;
  undefined3 extraout_var;
  
  UVar2 = FUN_100024e0(param_1);
  if (UVar2 == 0) {
    *param_6 = 0;
    return 0;
  }
  cVar1 = FUN_100022a0(param_2,param_3,param_4,param_5,UVar2);
  *param_6 = CONCAT31(extraout_var,cVar1);
  return 1;
}

/* 100024e0  FUN_100024e0  (analyzer) */
int __cdecl FUN_100024e0(LPCSTR param_1)

{
  int iVar1;
  
  iVar1 = lstrcmpiA(param_1,s_BACKSPACE_10005064);
  if (iVar1 == 0) {
    return 8;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005070);
  if (iVar1 == 0) {
    return 8;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005074);
  if (iVar1 == 0) {
    return 8;
  }
  iVar1 = lstrcmpiA(param_1,s_BREAK_1000507c);
  if (iVar1 == 0) {
    return 0x11;
  }
  iVar1 = lstrcmpiA(param_1,s_CAPSLOCK_10005084);
  if (iVar1 == 0) {
    return 0x11;
  }
  iVar1 = lstrcmpiA(param_1,s_CLEAR_10005090);
  if (iVar1 == 0) {
    return 0xc;
  }
  iVar1 = lstrcmpiA(param_1,s_DELETE_10005098);
  if (iVar1 == 0) {
    return 0x2e;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_100050a0);
  if (iVar1 == 0) {
    return 0x2e;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_100050a4);
  if (iVar1 == 0) {
    return 0x28;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_100050ac);
  if (iVar1 == 0) {
    return 0x23;
  }
  iVar1 = lstrcmpiA(param_1,s_ENTER_100050b0);
  if (iVar1 == 0) {
    return 0xd;
  }
  iVar1 = lstrcmpiA(param_1,s_ESCAPE_100050b8);
  if (iVar1 == 0) {
    return 0x1b;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_100050c0);
  if (iVar1 == 0) {
    return 0x1b;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_100050c4);
  if (iVar1 == 0) {
    return 0x2f;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_100050cc);
  if (iVar1 == 0) {
    return 0x24;
  }
  iVar1 = lstrcmpiA(param_1,s_INSERT_100050d4);
  if (iVar1 == 0) {
    return 0x2d;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_100050dc);
  if (iVar1 == 0) {
    return 0x25;
  }
  iVar1 = lstrcmpiA(param_1,s_NUMLOCK_100050e4);
  if (iVar1 == 0) {
    return 0x90;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_100050ec);
  if (iVar1 == 0) {
    return 0x22;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_100050f4);
  if (iVar1 == 0) {
    return 0x21;
  }
  iVar1 = lstrcmpiA(param_1,s_PRTSC_100050fc);
  if (iVar1 == 0) {
    return 0x2c;
  }
  iVar1 = lstrcmpiA(param_1,s_RIGHT_10005104);
  if (iVar1 == 0) {
    return 0x27;
  }
  iVar1 = lstrcmpiA(param_1,s_SCROLLOCK_1000510c);
  if (iVar1 == 0) {
    return 0x91;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005118);
  if (iVar1 == 0) {
    return 9;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_1000511c);
  if (iVar1 == 0) {
    return 0x26;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005120);
  if (iVar1 == 0) {
    return 0x70;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005124);
  if (iVar1 == 0) {
    return 0x71;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005128);
  if (iVar1 == 0) {
    return 0x72;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_1000512c);
  if (iVar1 == 0) {
    return 0x73;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005130);
  if (iVar1 == 0) {
    return 0x74;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005134);
  if (iVar1 == 0) {
    return 0x75;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005138);
  if (iVar1 == 0) {
    return 0x76;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_1000513c);
  if (iVar1 == 0) {
    return 0x77;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005140);
  if (iVar1 == 0) {
    return 0x78;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005144);
  if (iVar1 == 0) {
    return 0x79;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005148);
  if (iVar1 == 0) {
    return 0x7a;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_1000514c);
  if (iVar1 == 0) {
    return 0x7b;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005150);
  if (iVar1 == 0) {
    return 0x7c;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005154);
  if (iVar1 == 0) {
    return 0x7d;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_10005158);
  if (iVar1 == 0) {
    return 0x7e;
  }
  iVar1 = lstrcmpiA(param_1,&DAT_1000515c);
  return (-(uint)(iVar1 != 0) & 0xffffff81) + 0x7f;
}

/* 10002820  FUN_10002820  (analyzer) */
undefined4 * FUN_10002820(int param_1,int param_2)

{
  HGLOBAL hMem;
  undefined4 *puVar1;
  
  if ((param_1 == 0x7ffe) || (param_1 == 0x7ffd)) {
    param_2 = param_2 << 5;
  }
  hMem = GlobalAlloc(0x42,param_2 + 4);
  if (hMem == (HGLOBAL)0x0) {
    return (undefined4 *)0x0;
  }
  puVar1 = GlobalLock(hMem);
  if (puVar1 == (undefined4 *)0x0) {
    return (undefined4 *)0x0;
  }
  *puVar1 = hMem;
  return puVar1 + 1;
}

/* 10002870  FUN_10002870  (analyzer) */
undefined4 FUN_10002870(undefined4 param_1,int param_2)

{
  HGLOBAL hMem;
  
  hMem = *(HGLOBAL *)(param_2 + -4);
  GlobalUnlock(hMem);
  GlobalFree(hMem);
  return 1;
}

/* 100028b0  FUN_100028b0  (analyzer) */
undefined4 FUN_100028b0(BYTE *param_1,LPSTR param_2,uint param_3,uint param_4)

{
  BOOL BVar1;
  uint uVar2;
  int iVar3;
  
  uVar2 = 0;
  if (param_3 != 0) {
    do {
      if (*param_1 == '\0') break;
      param_1 = (BYTE *)FUN_10002940((LPCSTR)param_1);
      uVar2 = uVar2 + 1;
    } while (uVar2 < param_3);
  }
  if (param_4 == 0xffff) {
    lstrcpyA(param_2,(LPCSTR)param_1);
    return 1;
  }
  iVar3 = 0;
  uVar2 = 0;
  if (param_4 != 0) {
    do {
      if (*param_1 == '\0') break;
      BVar1 = IsDBCSLeadByte(*param_1);
      if (BVar1 != 0) {
        param_2[iVar3] = *param_1;
        iVar3 = iVar3 + 1;
        param_1 = param_1 + 1;
      }
      param_2[iVar3] = *param_1;
      iVar3 = iVar3 + 1;
      param_1 = param_1 + 1;
      uVar2 = uVar2 + 1;
    } while (uVar2 < param_4);
  }
  param_2[iVar3] = '\0';
  return 1;
}

/* 10002940  FUN_10002940  (analyzer) */
void FUN_10002940(LPCSTR param_1)

{
  CharNextA(param_1);
  return;
}

/* 10002950  FUN_10002950  (analyzer) */
int __cdecl FUN_10002950(byte *param_1)

{
  byte bVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  byte *pbVar6;
  
  while( true ) {
    if (DAT_1000536c < 2) {
      uVar2 = (byte)PTR_DAT_10005160[(uint)*param_1 * 2] & 8;
    }
    else {
      uVar2 = FUN_10002a00((uint)*param_1,8);
    }
    if (uVar2 == 0) break;
    param_1 = param_1 + 1;
  }
  uVar2 = (uint)*param_1;
  pbVar6 = param_1 + 1;
  if ((uVar2 == 0x2d) || (uVar4 = uVar2, uVar2 == 0x2b)) {
    uVar4 = (uint)*pbVar6;
    pbVar6 = param_1 + 2;
  }
  iVar5 = 0;
  while( true ) {
    if (DAT_1000536c < 2) {
      uVar3 = (byte)PTR_DAT_10005160[uVar4 * 2] & 4;
    }
    else {
      uVar3 = FUN_10002a00(uVar4,4);
    }
    if (uVar3 == 0) break;
    bVar1 = *pbVar6;
    pbVar6 = pbVar6 + 1;
    iVar5 = (uVar4 - 0x30) + iVar5 * 10;
    uVar4 = (uint)bVar1;
  }
  if (uVar2 == 0x2d) {
    iVar5 = -iVar5;
  }
  return iVar5;
}

/* 100029f0  FUN_100029f0  (analyzer) */
void __cdecl FUN_100029f0(byte *param_1)

{
  FUN_10002950(param_1);
  return;
}

/* 10002a00  FUN_10002a00  (analyzer) */
uint __cdecl FUN_10002a00(int param_1,uint param_2)

{
  int iVar1;
  BOOL BVar2;
  uint local_4;
  
  iVar1 = param_1;
  if (param_1 + 1U < 0x101) {
    return *(ushort *)(PTR_DAT_10005160 + param_1 * 2) & param_2;
  }
  if ((PTR_DAT_10005160[(param_1 >> 8 & 0xffU) * 2 + 1] & 0x80) == 0) {
    param_1._0_2_ = (ushort)(byte)param_1;
    iVar1 = 1;
  }
  else {
    param_1._0_2_ = CONCAT11((byte)param_1,(char)((uint)param_1 >> 8));
    param_1._3_1_ = SUB41(iVar1,3);
    param_1._0_3_ = (uint3)(ushort)param_1;
    iVar1 = 2;
  }
  BVar2 = FUN_10002ae0(1,(LPCSTR)&param_1,iVar1,(LPWORD)&local_4,0,0,1);
  if (BVar2 == 0) {
    return 0;
  }
  return local_4 & 0xffff & param_2;
}

/* 10002ae0  FUN_10002ae0  (analyzer) */
BOOL __cdecl
FUN_10002ae0(DWORD param_1,LPCSTR param_2,int param_3,LPWORD param_4,UINT param_5,LCID param_6,
            int param_7)

{
  BOOL BVar1;
  int iVar2;
  LPWSTR lpWideCharStr;
  WORD local_2;
  
  lpWideCharStr = (LPWSTR)0x0;
  if (DAT_10007400 == 0) {
    BVar1 = GetStringTypeW(1,L"",1,&local_2);
    if (BVar1 == 0) {
      BVar1 = GetStringTypeA(0,1,"",1,&local_2);
      if (BVar1 == 0) {
        return 0;
      }
      DAT_10007400 = 2;
    }
    else {
      DAT_10007400 = 1;
    }
  }
  if (DAT_10007400 == 2) {
    if (param_6 == 0) {
      param_6 = DAT_10007410;
    }
    BVar1 = GetStringTypeA(param_6,param_1,param_2,param_3,param_4);
    return BVar1;
  }
  param_6 = DAT_10007400;
  if (DAT_10007400 == 1) {
    param_6 = 0;
    if (param_5 == 0) {
      param_5 = DAT_10007420;
    }
    iVar2 = MultiByteToWideChar(param_5,(-(uint)(param_7 != 0) & 8) + 1,param_2,param_3,(LPWSTR)0x0,
                                0);
    if (iVar2 != 0) {
      lpWideCharStr = (LPWSTR)FUN_10002fb0(2,iVar2);
      if (lpWideCharStr != (LPWSTR)0x0) {
        iVar2 = MultiByteToWideChar(param_5,1,param_2,param_3,lpWideCharStr,iVar2);
        if (iVar2 != 0) {
          BVar1 = GetStringTypeW(param_1,lpWideCharStr,iVar2,param_4);
          FUN_10002c20((undefined *)lpWideCharStr);
          return BVar1;
        }
      }
    }
    FUN_10002c20((undefined *)lpWideCharStr);
  }
  return param_6;
}

/* 10002c20  FUN_10002c20  (analyzer) */
void __cdecl FUN_10002c20(undefined *param_1)

{
  undefined *lpMem;
  byte *pbVar1;
  int local_4;
  
  lpMem = param_1;
  if (param_1 != (undefined *)0x0) {
    pbVar1 = (byte *)FUN_100032f0(param_1,&local_4,(uint *)&param_1);
    if (pbVar1 != (byte *)0x0) {
      FUN_10003350(local_4,(int)param_1,pbVar1);
      return;
    }
    HeapFree(DAT_10007458,0,lpMem);
  }
  return;
}

/* 10002c70  FUN_10002c70  (analyzer) */
undefined4 * __cdecl FUN_10002c70(undefined4 *param_1,undefined4 *param_2,uint param_3)

{
  uint uVar1;
  uint uVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
  if ((param_2 < param_1) && (param_1 < (undefined4 *)(param_3 + (int)param_2))) {
    puVar3 = (undefined4 *)((param_3 - 4) + (int)param_2);
    puVar4 = (undefined4 *)((param_3 - 4) + (int)param_1);
    if (((uint)puVar4 & 3) == 0) {
      uVar1 = param_3 >> 2;
      uVar2 = param_3 & 3;
      if (7 < uVar1) {
        for (; uVar1 != 0; uVar1 = uVar1 - 1) {
          *puVar4 = *puVar3;
          puVar3 = puVar3 + -1;
          puVar4 = puVar4 + -1;
        }
        switch(uVar2) {
        case 0:
          return param_1;
        case 2:
          goto switchD_10002e27_caseD_2;
        case 3:
          goto switchD_10002e27_caseD_3;
        }
        goto switchD_10002e27_caseD_1;
      }
    }
    else {
      switch(param_3) {
      case 0:
        goto switchD_10002e27_caseD_0;
      case 1:
        goto switchD_10002e27_caseD_1;
      case 2:
        goto switchD_10002e27_caseD_2;
      case 3:
        goto switchD_10002e27_caseD_3;
      default:
        uVar1 = param_3 - ((uint)puVar4 & 3);
        switch((uint)puVar4 & 3) {
        case 1:
          uVar2 = uVar1 & 3;
          *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
          puVar3 = (undefined4 *)((int)puVar3 + -1);
          uVar1 = uVar1 >> 2;
          puVar4 = (undefined4 *)((int)puVar4 - 1);
          if (7 < uVar1) {
            for (; uVar1 != 0; uVar1 = uVar1 - 1) {
              *puVar4 = *puVar3;
              puVar3 = puVar3 + -1;
              puVar4 = puVar4 + -1;
            }
            switch(uVar2) {
            case 0:
              return param_1;
            case 2:
              goto switchD_10002e27_caseD_2;
            case 3:
              goto switchD_10002e27_caseD_3;
            }
            goto switchD_10002e27_caseD_1;
          }
          break;
        case 2:
          uVar2 = uVar1 & 3;
          *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
          uVar1 = uVar1 >> 2;
          *(undefined1 *)((int)puVar4 + 2) = *(undefined1 *)((int)puVar3 + 2);
          puVar3 = (undefined4 *)((int)puVar3 + -2);
          puVar4 = (undefined4 *)((int)puVar4 - 2);
          if (7 < uVar1) {
            for (; uVar1 != 0; uVar1 = uVar1 - 1) {
              *puVar4 = *puVar3;
              puVar3 = puVar3 + -1;
              puVar4 = puVar4 + -1;
            }
            switch(uVar2) {
            case 0:
              return param_1;
            case 2:
              goto switchD_10002e27_caseD_2;
            case 3:
              goto switchD_10002e27_caseD_3;
            }
            goto switchD_10002e27_caseD_1;
          }
          break;
        case 3:
          uVar2 = uVar1 & 3;
          *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
          *(undefined1 *)((int)puVar4 + 2) = *(undefined1 *)((int)puVar3 + 2);
          uVar1 = uVar1 >> 2;
          *(undefined1 *)((int)puVar4 + 1) = *(undefined1 *)((int)puVar3 + 1);
          puVar3 = (undefined4 *)((int)puVar3 + -3);
          puVar4 = (undefined4 *)((int)puVar4 - 3);
          if (7 < uVar1) {
            for (; uVar1 != 0; uVar1 = uVar1 - 1) {
              *puVar4 = *puVar3;
              puVar3 = puVar3 + -1;
              puVar4 = puVar4 + -1;
            }
            switch(uVar2) {
            case 0:
              return param_1;
            case 2:
              goto switchD_10002e27_caseD_2;
            case 3:
              goto switchD_10002e27_caseD_3;
            }
            goto switchD_10002e27_caseD_1;
          }
        }
      }
    }
    switch(uVar1) {
    case 7:
      puVar4[7 - uVar1] = puVar3[7 - uVar1];
    case 6:
      puVar4[6 - uVar1] = puVar3[6 - uVar1];
    case 5:
      puVar4[5 - uVar1] = puVar3[5 - uVar1];
    case 4:
      puVar4[4 - uVar1] = puVar3[4 - uVar1];
    case 3:
      puVar4[3 - uVar1] = puVar3[3 - uVar1];
    case 2:
      puVar4[2 - uVar1] = puVar3[2 - uVar1];
    case 1:
      puVar4[1 - uVar1] = puVar3[1 - uVar1];
      puVar3 = puVar3 + -uVar1;
      puVar4 = puVar4 + -uVar1;
    }
    switch(uVar2) {
    case 1:
switchD_10002e27_caseD_1:
      *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
      return param_1;
    case 2:
switchD_10002e27_caseD_2:
      *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
      *(undefined1 *)((int)puVar4 + 2) = *(undefined1 *)((int)puVar3 + 2);
      return param_1;
    case 3:
switchD_10002e27_caseD_3:
      *(undefined1 *)((int)puVar4 + 3) = *(undefined1 *)((int)puVar3 + 3);
      *(undefined1 *)((int)puVar4 + 2) = *(undefined1 *)((int)puVar3 + 2);
      *(undefined1 *)((int)puVar4 + 1) = *(undefined1 *)((int)puVar3 + 1);
      return param_1;
    }
switchD_10002e27_caseD_0:
    return param_1;
  }
  puVar3 = param_1;
  if (((uint)param_1 & 3) == 0) {
    uVar1 = param_3 >> 2;
    uVar2 = param_3 & 3;
    if (7 < uVar1) {
      for (; uVar1 != 0; uVar1 = uVar1 - 1) {
        *puVar3 = *param_2;
        param_2 = param_2 + 1;
        puVar3 = puVar3 + 1;
      }
      switch(uVar2) {
      case 0:
        return param_1;
      case 2:
        goto switchD_10002ca5_caseD_2;
      case 3:
        goto switchD_10002ca5_caseD_3;
      }
      goto switchD_10002ca5_caseD_1;
    }
  }
  else {
    switch(param_3) {
    case 0:
      goto switchD_10002ca5_caseD_0;
    case 1:
      goto switchD_10002ca5_caseD_1;
    case 2:
      goto switchD_10002ca5_caseD_2;
    case 3:
      goto switchD_10002ca5_caseD_3;
    default:
      uVar1 = (param_3 - 4) + ((uint)param_1 & 3);
      switch((uint)param_1 & 3) {
      case 1:
        uVar2 = uVar1 & 3;
        *(undefined1 *)param_1 = *(undefined1 *)param_2;
        *(undefined1 *)((int)param_1 + 1) = *(undefined1 *)((int)param_2 + 1);
        uVar1 = uVar1 >> 2;
        *(undefined1 *)((int)param_1 + 2) = *(undefined1 *)((int)param_2 + 2);
        param_2 = (undefined4 *)((int)param_2 + 3);
        puVar3 = (undefined4 *)((int)param_1 + 3);
        if (7 < uVar1) {
          for (; uVar1 != 0; uVar1 = uVar1 - 1) {
            *puVar3 = *param_2;
            param_2 = param_2 + 1;
            puVar3 = puVar3 + 1;
          }
          switch(uVar2) {
          case 0:
            return param_1;
          case 2:
            goto switchD_10002ca5_caseD_2;
          case 3:
            goto switchD_10002ca5_caseD_3;
          }
          goto switchD_10002ca5_caseD_1;
        }
        break;
      case 2:
        uVar2 = uVar1 & 3;
        *(undefined1 *)param_1 = *(undefined1 *)param_2;
        uVar1 = uVar1 >> 2;
        *(undefined1 *)((int)param_1 + 1) = *(undefined1 *)((int)param_2 + 1);
        param_2 = (undefined4 *)((int)param_2 + 2);
        puVar3 = (undefined4 *)((int)param_1 + 2);
        if (7 < uVar1) {
          for (; uVar1 != 0; uVar1 = uVar1 - 1) {
            *puVar3 = *param_2;
            param_2 = param_2 + 1;
            puVar3 = puVar3 + 1;
          }
          switch(uVar2) {
          case 0:
            return param_1;
          case 2:
            goto switchD_10002ca5_caseD_2;
          case 3:
            goto switchD_10002ca5_caseD_3;
          }
          goto switchD_10002ca5_caseD_1;
        }
        break;
      case 3:
        uVar2 = uVar1 & 3;
        *(undefined1 *)param_1 = *(undefined1 *)param_2;
        param_2 = (undefined4 *)((int)param_2 + 1);
        uVar1 = uVar1 >> 2;
        puVar3 = (undefined4 *)((int)param_1 + 1);
        if (7 < uVar1) {
          for (; uVar1 != 0; uVar1 = uVar1 - 1) {
            *puVar3 = *param_2;
            param_2 = param_2 + 1;
            puVar3 = puVar3 + 1;
          }
          switch(uVar2) {
          case 0:
            return param_1;
          case 2:
            goto switchD_10002ca5_caseD_2;
          case 3:
            goto switchD_10002ca5_caseD_3;
          }
          goto switchD_10002ca5_caseD_1;
        }
      }
    }
  }
  switch(uVar1) {
  case 7:
    puVar3[uVar1 - 7] = param_2[uVar1 - 7];
  case 6:
    puVar3[uVar1 - 6] = param_2[uVar1 - 6];
  case 5:
    puVar3[uVar1 - 5] = param_2[uVar1 - 5];
  case 4:
    puVar3[uVar1 - 4] = param_2[uVar1 - 4];
  case 3:
    puVar3[uVar1 - 3] = param_2[uVar1 - 3];
  case 2:
    puVar3[uVar1 - 2] = param_2[uVar1 - 2];
  case 1:
    puVar3[uVar1 - 1] = param_2[uVar1 - 1];
    param_2 = param_2 + uVar1;
    puVar3 = puVar3 + uVar1;
  }
  switch(uVar2) {
  case 1:
switchD_10002ca5_caseD_1:
    *(undefined1 *)puVar3 = *(undefined1 *)param_2;
    return param_1;
  case 2:
switchD_10002ca5_caseD_2:
    *(undefined1 *)puVar3 = *(undefined1 *)param_2;
    *(undefined1 *)((int)puVar3 + 1) = *(undefined1 *)((int)param_2 + 1);
    return param_1;
  case 3:
switchD_10002ca5_caseD_3:
    *(undefined1 *)puVar3 = *(undefined1 *)param_2;
    *(undefined1 *)((int)puVar3 + 1) = *(undefined1 *)((int)param_2 + 1);
    *(undefined1 *)((int)puVar3 + 2) = *(undefined1 *)((int)param_2 + 2);
    return param_1;
  }
switchD_10002ca5_caseD_0:
  return param_1;
}

/* 10002fb0  FUN_10002fb0  (analyzer) */
int * __cdecl FUN_10002fb0(int param_1,int param_2)

{
  int iVar1;
  uint uVar2;
  int *piVar3;
  uint dwBytes;
  int *piVar4;
  
  dwBytes = param_2 * param_1;
  if (dwBytes < 0xffffffe1) {
    if (dwBytes == 0) {
      dwBytes = 0x10;
    }
    else {
      dwBytes = dwBytes + 0xf & 0xfffffff0;
    }
  }
  do {
    piVar3 = (int *)0x0;
    if (dwBytes < 0xffffffe1) {
      if (DAT_100073ac < dwBytes) {
LAB_10003010:
        if (piVar3 != (int *)0x0) {
          return piVar3;
        }
      }
      else {
        piVar3 = FUN_100033b0(dwBytes >> 4);
        if (piVar3 != (int *)0x0) {
          piVar4 = piVar3;
          for (uVar2 = dwBytes >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
            *piVar4 = 0;
            piVar4 = piVar4 + 1;
          }
          for (uVar2 = dwBytes & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
            *(undefined1 *)piVar4 = 0;
            piVar4 = (int *)((int)piVar4 + 1);
          }
          goto LAB_10003010;
        }
      }
      piVar3 = HeapAlloc(DAT_10007458,8,dwBytes);
    }
    if ((piVar3 != (int *)0x0) || (DAT_10007428 == 0)) {
      return piVar3;
    }
    iVar1 = FUN_10003770(dwBytes);
    if (iVar1 == 0) {
      return (int *)0x0;
    }
  } while( true );
}

/* 10003050  FUN_10003050  (analyzer) */
undefined ** FUN_10003050(void)

{
  bool bVar1;
  undefined4 *lpAddress;
  LPVOID pvVar2;
  int iVar3;
  undefined **ppuVar4;
  undefined **lpMem;
  undefined4 *puVar5;
  
  if (DAT_10005398 == -1) {
    lpMem = &PTR_LOOP_10005388;
  }
  else {
    lpMem = HeapAlloc(DAT_10007458,0,0x2020);
    if (lpMem == (undefined **)0x0) {
      return (undefined **)0x0;
    }
  }
  lpAddress = VirtualAlloc((LPVOID)0x0,0x400000,0x2000,4);
  if (lpAddress != (undefined4 *)0x0) {
    pvVar2 = VirtualAlloc(lpAddress,0x10000,0x1000,4);
    if (pvVar2 != (LPVOID)0x0) {
      if (lpMem == &PTR_LOOP_10005388) {
        if (PTR_LOOP_10005388 == (undefined *)0x0) {
          PTR_LOOP_10005388 = (undefined *)&PTR_LOOP_10005388;
        }
        if (PTR_LOOP_1000538c == (undefined *)0x0) {
          PTR_LOOP_1000538c = (undefined *)&PTR_LOOP_10005388;
        }
      }
      else {
        *lpMem = (undefined *)&PTR_LOOP_10005388;
        lpMem[1] = PTR_LOOP_1000538c;
        PTR_LOOP_1000538c = (undefined *)lpMem;
        *(undefined ***)lpMem[1] = lpMem;
      }
      lpMem[5] = (undefined *)(lpAddress + 0x100000);
      lpMem[4] = (undefined *)lpAddress;
      lpMem[2] = (undefined *)(lpMem + 6);
      lpMem[3] = (undefined *)(lpMem + 0x26);
      iVar3 = 0;
      ppuVar4 = lpMem + 6;
      do {
        bVar1 = 0xf < iVar3;
        iVar3 = iVar3 + 1;
        *ppuVar4 = (undefined *)((bVar1 - 1 & 0xf1) - 1);
        ppuVar4[1] = (undefined *)0xf1;
        ppuVar4 = ppuVar4 + 2;
      } while (iVar3 < 0x400);
      puVar5 = lpAddress;
      for (iVar3 = 0x4000; iVar3 != 0; iVar3 = iVar3 + -1) {
        *puVar5 = 0;
        puVar5 = puVar5 + 1;
      }
      if (lpAddress < lpMem[4] + 0x10000) {
        do {
          lpAddress[1] = 0xf0;
          *lpAddress = lpAddress + 2;
          *(undefined1 *)(lpAddress + 0x3e) = 0xff;
          lpAddress = lpAddress + 0x400;
        } while (lpAddress < lpMem[4] + 0x10000);
      }
      return lpMem;
    }
    VirtualFree(lpAddress,0,0x8000);
  }
  if (lpMem != &PTR_LOOP_10005388) {
    HeapFree(DAT_10007458,0,lpMem);
  }
  return (undefined **)0x0;
}

/* 100031c0  FUN_100031c0  (analyzer) */
void __cdecl FUN_100031c0(undefined **param_1)

{
  VirtualFree(param_1[4],0,0x8000);
  if ((undefined **)PTR_LOOP_100073a8 == param_1) {
    PTR_LOOP_100073a8 = param_1[1];
  }
  if (param_1 == &PTR_LOOP_10005388) {
    DAT_10005398 = 0xffffffff;
    return;
  }
  *(undefined **)param_1[1] = *param_1;
  *(undefined **)(*param_1 + 4) = param_1[1];
  HeapFree(DAT_10007458,0,param_1);
  return;
}

/* 10003220  FUN_10003220  (analyzer) */
void __cdecl FUN_10003220(int param_1)

{
  BOOL BVar1;
  undefined **ppuVar2;
  int iVar3;
  int iVar4;
  undefined **ppuVar5;
  undefined **ppuVar6;
  
  ppuVar6 = (undefined **)PTR_LOOP_1000538c;
  do {
    ppuVar5 = ppuVar6;
    if (ppuVar6[4] != (undefined *)0xffffffff) {
      iVar4 = 0;
      ppuVar5 = ppuVar6 + 0x804;
      iVar3 = 0x3ff000;
      do {
        if (*ppuVar5 == (undefined *)0xf0) {
          BVar1 = VirtualFree(ppuVar6[4] + iVar3,0x1000,0x4000);
          if (BVar1 != 0) {
            *ppuVar5 = (undefined *)0xffffffff;
            DAT_10007424 = DAT_10007424 + -1;
            if (((undefined **)ppuVar6[3] == (undefined **)0x0) || (ppuVar5 < ppuVar6[3])) {
              ppuVar6[3] = (undefined *)ppuVar5;
            }
            iVar4 = iVar4 + 1;
            param_1 = param_1 + -1;
            if (param_1 == 0) break;
          }
        }
        iVar3 = iVar3 + -0x1000;
        ppuVar5 = ppuVar5 + -2;
      } while (-1 < iVar3);
      ppuVar5 = (undefined **)ppuVar6[1];
      if ((iVar4 != 0) && (ppuVar6[6] == (undefined *)0xffffffff)) {
        iVar3 = 1;
        ppuVar2 = ppuVar6 + 8;
        do {
          if (*ppuVar2 != (undefined *)0xffffffff) break;
          iVar3 = iVar3 + 1;
          ppuVar2 = ppuVar2 + 2;
        } while (iVar3 < 0x400);
        if (iVar3 == 0x400) {
          FUN_100031c0(ppuVar6);
        }
      }
    }
    if ((ppuVar5 == (undefined **)PTR_LOOP_1000538c) || (ppuVar6 = ppuVar5, param_1 < 1)) {
      return;
    }
  } while( true );
}

/* 100032f0  FUN_100032f0  (analyzer) */
int __cdecl FUN_100032f0(undefined *param_1,undefined4 *param_2,uint *param_3)

{
  undefined **ppuVar1;
  uint uVar2;
  
  ppuVar1 = &PTR_LOOP_10005388;
  while ((param_1 <= ppuVar1[4] || (ppuVar1[5] <= param_1))) {
    ppuVar1 = (undefined **)*ppuVar1;
    if (ppuVar1 == &PTR_LOOP_10005388) {
      return 0;
    }
  }
  if (((uint)param_1 & 0xf) != 0) {
    return 0;
  }
  if (((uint)param_1 & 0xfff) < 0x100) {
    return 0;
  }
  *param_2 = ppuVar1;
  uVar2 = (uint)param_1 & 0xfffff000;
  *param_3 = uVar2;
  return ((int)(param_1 + (-0x100 - uVar2)) >> 4) + 8 + uVar2;
}

/* 10003350  FUN_10003350  (analyzer) */
void __cdecl FUN_10003350(int param_1,int param_2,byte *param_3)

{
  int *piVar1;
  int iVar2;
  
  iVar2 = param_2 - *(int *)(param_1 + 0x10) >> 0xc;
  piVar1 = (int *)(param_1 + 0x18 + iVar2 * 8);
  *piVar1 = *(int *)(param_1 + 0x18 + iVar2 * 8) + (uint)*param_3;
  *param_3 = 0;
  piVar1[1] = 0xf1;
  if ((*piVar1 == 0xf0) && (DAT_10007424 = DAT_10007424 + 1, DAT_10007424 == 0x20)) {
    FUN_10003220(0x10);
  }
  return;
}

/* 100033b0  FUN_100033b0  (analyzer) */
int * __cdecl FUN_100033b0(uint param_1)

{
  undefined **ppuVar1;
  uint *puVar2;
  undefined **ppuVar3;
  undefined *puVar4;
  int *piVar5;
  undefined **ppuVar6;
  undefined **ppuVar7;
  int *piVar8;
  int iVar9;
  uint *puVar10;
  int *piVar11;
  bool bVar12;
  
  piVar11 = (int *)PTR_LOOP_100073a8;
  do {
    if (piVar11[4] != -1) {
      puVar10 = (uint *)piVar11[2];
      piVar8 = (int *)(((int)puVar10 + (-0x18 - (int)piVar11) >> 3) * 0x1000 + piVar11[4]);
      for (; puVar10 < piVar11 + 0x806; puVar10 = puVar10 + 2) {
        if (((int)param_1 <= (int)*puVar10) && (param_1 < puVar10[1])) {
          piVar5 = (int *)FUN_100035f0(piVar8,*puVar10,param_1);
          if (piVar5 != (int *)0x0) {
            PTR_LOOP_100073a8 = (undefined *)piVar11;
            *puVar10 = *puVar10 - param_1;
            piVar11[2] = (int)puVar10;
            return piVar5;
          }
          puVar10[1] = param_1;
        }
        piVar8 = piVar8 + 0x400;
      }
      puVar2 = (uint *)piVar11[2];
      piVar8 = (int *)piVar11[4];
      for (puVar10 = (uint *)(piVar11 + 6); puVar10 < puVar2; puVar10 = puVar10 + 2) {
        if (((int)param_1 <= (int)*puVar10) && (param_1 < puVar10[1])) {
          piVar5 = (int *)FUN_100035f0(piVar8,*puVar10,param_1);
          if (piVar5 != (int *)0x0) {
            PTR_LOOP_100073a8 = (undefined *)piVar11;
            *puVar10 = *puVar10 - param_1;
            piVar11[2] = (int)puVar10;
            return piVar5;
          }
          puVar10[1] = param_1;
        }
        piVar8 = piVar8 + 0x400;
      }
    }
    piVar11 = (int *)*piVar11;
  } while (piVar11 != (int *)PTR_LOOP_100073a8);
  ppuVar7 = &PTR_LOOP_10005388;
  while ((ppuVar7[4] == (undefined *)0xffffffff || (ppuVar7[3] == (undefined *)0x0))) {
    ppuVar7 = (undefined **)*ppuVar7;
    if (ppuVar7 == &PTR_LOOP_10005388) {
      ppuVar7 = FUN_10003050();
      if (ppuVar7 == (undefined **)0x0) {
        return (int *)0x0;
      }
      piVar11 = (int *)ppuVar7[4];
      *(char *)(piVar11 + 2) = (char)param_1;
      PTR_LOOP_100073a8 = (undefined *)ppuVar7;
      *piVar11 = (int)piVar11 + param_1 + 8;
      piVar11[1] = 0xf0 - param_1;
      ppuVar7[6] = ppuVar7[6] + -(param_1 & 0xff);
      return piVar11 + 0x40;
    }
  }
  ppuVar3 = (undefined **)ppuVar7[3];
  puVar4 = *ppuVar3;
  piVar11 = (int *)(ppuVar7[4] + ((int)ppuVar3 + (-0x18 - (int)ppuVar7) >> 3) * 0x1000);
  ppuVar6 = ppuVar3;
  for (iVar9 = 0; (puVar4 == (undefined *)0xffffffff && (iVar9 < 0x10)); iVar9 = iVar9 + 1) {
    puVar4 = ppuVar6[2];
    ppuVar6 = ppuVar6 + 2;
  }
  piVar8 = VirtualAlloc(piVar11,iVar9 << 0xc,0x1000,4);
  if (piVar8 != piVar11) {
    return (int *)0x0;
  }
  ppuVar6 = ppuVar3;
  if (0 < iVar9) {
    piVar8 = piVar11 + 1;
    do {
      *piVar8 = 0xf0;
      piVar8[-1] = (int)(piVar8 + 1);
      *(undefined1 *)(piVar8 + 0x3d) = 0xff;
      *ppuVar6 = (undefined *)0xf0;
      ppuVar6[1] = (undefined *)0xf1;
      piVar8 = piVar8 + 0x400;
      ppuVar6 = ppuVar6 + 2;
      iVar9 = iVar9 + -1;
    } while (iVar9 != 0);
  }
  ppuVar1 = ppuVar7 + 0x806;
  bVar12 = false;
  if (ppuVar6 < ppuVar1) {
    do {
      if (*ppuVar6 == (undefined *)0xffffffff) break;
      ppuVar6 = ppuVar6 + 2;
    } while (ppuVar6 < ppuVar1);
    bVar12 = ppuVar6 < ppuVar1;
  }
  PTR_LOOP_100073a8 = (undefined *)ppuVar7;
  ppuVar7[3] = (undefined *)(-(uint)bVar12 & (uint)ppuVar6);
  *(char *)(piVar11 + 2) = (char)param_1;
  ppuVar7[2] = (undefined *)ppuVar3;
  *ppuVar3 = *ppuVar3 + -param_1;
  piVar11[1] = piVar11[1] - param_1;
  *piVar11 = (int)piVar11 + param_1 + 8;
  return piVar11 + 0x40;
}

/* 100035f0  FUN_100035f0  (analyzer) */
int __cdecl FUN_100035f0(int *param_1,uint param_2,uint param_3)

{
  byte bVar1;
  byte *pbVar2;
  byte *pbVar3;
  byte *pbVar4;
  uint uVar5;
  byte *pbVar6;
  
  pbVar2 = (byte *)*param_1;
  if (param_3 <= (uint)param_1[1]) {
    *pbVar2 = (byte)param_3;
    if (pbVar2 + param_3 < param_1 + 0x3e) {
      *param_1 = *param_1 + param_3;
      param_1[1] = param_1[1] - param_3;
    }
    else {
      param_1[1] = 0;
      *param_1 = (int)(param_1 + 2);
    }
    return (int)(pbVar2 + 8) * 0x10 + (int)param_1 * -0xf;
  }
  pbVar6 = pbVar2;
  if (pbVar2[param_1[1]] != 0) {
    pbVar6 = pbVar2 + param_1[1];
  }
  if (pbVar6 + param_3 < param_1 + 0x3e) {
    do {
      if (*pbVar6 == 0) {
        pbVar3 = pbVar6 + 1;
        uVar5 = 1;
        bVar1 = pbVar6[1];
        while (bVar1 == 0) {
          pbVar3 = pbVar3 + 1;
          uVar5 = uVar5 + 1;
          bVar1 = *pbVar3;
        }
        if (param_3 <= uVar5) {
          if (pbVar6 + param_3 < param_1 + 0x3e) {
            *param_1 = (int)(pbVar6 + param_3);
            param_1[1] = uVar5 - param_3;
            goto LAB_10003746;
          }
          *param_1 = (int)(param_1 + 2);
          goto LAB_1000373f;
        }
        if (pbVar6 == pbVar2) {
          param_1[1] = uVar5;
        }
        else {
          param_2 = param_2 - uVar5;
          if (param_2 < param_3) {
            return 0;
          }
        }
      }
      else {
        pbVar3 = pbVar6 + *pbVar6;
      }
      pbVar6 = pbVar3;
    } while (pbVar3 + param_3 < param_1 + 0x3e);
  }
  pbVar3 = (byte *)(param_1 + 2);
  pbVar6 = pbVar3;
  if (pbVar3 < pbVar2) {
    while (pbVar6 + param_3 < param_1 + 0x3e) {
      if (*pbVar6 == 0) {
        pbVar4 = pbVar6 + 1;
        uVar5 = 1;
        bVar1 = pbVar6[1];
        while (bVar1 == 0) {
          pbVar4 = pbVar4 + 1;
          uVar5 = uVar5 + 1;
          bVar1 = *pbVar4;
        }
        if (param_3 <= uVar5) {
          if (pbVar6 + param_3 < param_1 + 0x3e) {
            *param_1 = (int)(pbVar6 + param_3);
            param_1[1] = uVar5 - param_3;
          }
          else {
            *param_1 = (int)pbVar3;
LAB_1000373f:
            param_1[1] = 0;
          }
LAB_10003746:
          *pbVar6 = (byte)param_3;
          return (int)(pbVar6 + 8) * 0x10 + (int)param_1 * -0xf;
        }
        param_2 = param_2 - uVar5;
        if (param_2 < param_3) {
          return 0;
        }
      }
      else {
        pbVar4 = pbVar6 + *pbVar6;
      }
      pbVar6 = pbVar4;
      if (pbVar2 <= pbVar4) {
        return 0;
      }
    }
  }
  return 0;
}

/* 10003770  FUN_10003770  (analyzer) */
undefined4 __cdecl FUN_10003770(undefined4 param_1)

{
  int iVar1;
  
  if (DAT_1000742c != (code *)0x0) {
    iVar1 = (*DAT_1000742c)(param_1);
    if (iVar1 != 0) {
      return 1;
    }
  }
  return 0;
}
