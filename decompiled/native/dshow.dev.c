/* dshow.dev | Movie playback
 * Recovered x86 pseudocode. Types, helper names and control flow are inferred.
 * Address labels refer to the original Windows image. Argument and return
 * recovery can be incomplete, particularly for indirect calls and VB5.
 * Compare critical behavior with the assembly and the native tests.
 */

/* 10001000  FUN_10001000  (code operand) */
void FUN_10001000(undefined4 param_1)

{
  (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                       **(short **)(DAT_100063ec + 0x304) * 4) + 100))(param_1);
  return;
}

/* 10001033  FUN_10001033  (analyzer) */
void FUN_10001033(void)

{
  (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                       **(short **)(DAT_100063ec + 0x304) * 4) + 0x7c))(0);
  return;
}

/* 10001060  FUN_10001060  (code operand) */
void FUN_10001060(undefined4 param_1,undefined4 param_2)

{
  undefined4 local_c;
  undefined4 local_8;
  
  local_c = param_1;
  local_8 = param_2;
  (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                       **(short **)(DAT_100063ec + 0x304) * 4) + 0x68))(&local_c);
  return;
}

/* 100010a2  FUN_100010a2  (analyzer) */
void FUN_100010a2(undefined4 param_1)

{
  (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                       **(short **)(DAT_100063ec + 0x304) * 4) + 0x6c))(param_1);
  return;
}

/* 100010d5  FUN_100010d5  (analyzer) */
void FUN_100010d5(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  local_10 = param_1;
  local_c = param_2;
  local_8 = param_3;
  (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                       **(short **)(DAT_100063ec + 0x304) * 4) + 0x70))(&local_10);
  return;
}

/* 1000111f  FUN_1000111f  (analyzer) */
void FUN_1000111f(undefined4 param_1)

{
  (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                       **(short **)(DAT_100063ec + 0x304) * 4) + 0x74))(param_1);
  return;
}

/* 10001152  FUN_10001152  (analyzer) */
void FUN_10001152(undefined4 param_1)

{
  (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                       **(short **)(DAT_100063ec + 0x304) * 4) + 0x78))(param_1);
  return;
}

/* 10001185  FUN_10001185  (analyzer) */
void FUN_10001185(int param_1,undefined4 param_2)

{
  *(undefined4 *)(&DAT_100061d8 + param_1 * 0x34) = param_2;
  return;
}

/* 1000119b  FUN_1000119b  (analyzer) */
void FUN_1000119b(undefined4 param_1,undefined4 param_2)

{
  undefined4 local_c;
  undefined4 local_8;
  
  local_c = param_1;
  local_8 = param_2;
  (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                       **(short **)(DAT_100063ec + 0x304) * 4) + 0x60))(&local_c);
  return;
}

/* 100011dd  dsopen  (SCL registration) */
void dsopen(void)

{
  int iVar1;
  int iVar2;
  LPCSTR lpMultiByteStr;
  HCURSOR pHVar3;
  int local_228;
  int local_220;
  undefined4 *local_21c;
  int local_218;
  WCHAR local_20c [260];
  
  local_220 = 0;
  iVar1 = FUN_1000349a(0);
  iVar2 = FUN_1000349a(0);
  lpMultiByteStr = (LPCSTR)FUN_1000349a(0x40);
  MultiByteToWideChar(0,0,lpMultiByteStr,-1,local_20c,0x104);
  if (iVar1 == 0) {
    if ((iVar2 < 1) || (**(short **)(DAT_100063ec + 0x1b4) <= iVar2)) {
      local_220 = -3;
    }
    else {
      local_228 = *(int *)(*(int *)(DAT_100063ec + 0x1ac) + **(short **)(DAT_100063ec + 0x5b4) * 4)
                  + iVar2 * 0x16;
      local_218 = FUN_100016a5();
      if (local_218 < 0) {
        local_220 = -1;
      }
      else {
        local_21c = (undefined4 *)(&DAT_100061a8 + local_218 * 0x34);
      }
    }
  }
  else {
    local_220 = -2;
  }
  if (-1 < local_220) {
    DAT_100061a0 = CoCreateInstance((IID *)&DAT_100050c8,(LPUNKNOWN)0x0,1,(IID *)&DAT_100050d8,
                                    (LPVOID *)(local_21c + 2));
    if (DAT_100061a0 < 0) {
      local_220 = -4;
    }
    else {
      pHVar3 = LoadCursorA((HINSTANCE)0x0,(LPCSTR)0x7f02);
      pHVar3 = SetCursor(pHVar3);
      DAT_100061a0 = (**(code **)(*(int *)local_21c[2] + 0x34))(local_21c[2],local_20c,0);
      if (DAT_100061a0 < 0) {
        local_220 = -5;
        (**(code **)(*(int *)local_21c[2] + 8))(local_21c[2]);
        local_21c[2] = 0;
      }
      else {
        local_220 = FUN_1000171b((int)local_21c);
        if (-1 < local_220) {
          DAT_100061a0 = (*(code *)**(undefined4 **)local_21c[2])
                                   (local_21c[2],&DAT_100050b8,local_21c + 3);
          if (DAT_100061a0 < 0) {
            local_220 = -6;
          }
          else {
            DAT_100061a0 = (*(code *)**(undefined4 **)local_21c[2])
                                     (local_21c[2],&DAT_100050a8,local_21c + 4);
            if (DAT_100061a0 < 0) {
              local_220 = -7;
            }
            else {
              *local_21c = 1;
              local_21c[1] = 1;
              local_21c[6] = iVar2;
              local_21c[7] = local_228;
              local_21c[5] = 0;
              FUN_100016ea((int)(local_21c + 6));
              local_220 = local_218;
            }
          }
        }
      }
      SetCursor(pHVar3);
    }
    if (local_220 < 0) {
      FUN_100014ee(local_21c);
    }
  }
  FUN_10002de4(0,local_220);
  return;
}

/* 100014ee  FUN_100014ee  (analyzer) */
void __cdecl FUN_100014ee(undefined4 *param_1)

{
  FUN_1000156e(param_1 + 6);
  FUN_100015e1(param_1 + 10);
  if (param_1[3] != 0) {
    (**(code **)(*(int *)param_1[3] + 8))(param_1[3]);
  }
  if (param_1[4] != 0) {
    (**(code **)(*(int *)param_1[4] + 8))(param_1[4]);
  }
  if (param_1[2] != 0) {
    (**(code **)(*(int *)param_1[2] + 8))(param_1[2]);
  }
  FUN_10001647(param_1);
  return;
}

/* 1000156e  FUN_1000156e  (analyzer) */
void __cdecl FUN_1000156e(undefined4 *param_1)

{
  if (param_1[3] != 0) {
    (**(code **)(*(int *)param_1[3] + 8))(param_1[3]);
  }
  if (param_1[2] != 0) {
    (**(code **)(*(int *)param_1[2] + 8))(param_1[2]);
  }
  FUN_100015b5(param_1);
  return;
}

/* 100015b5  FUN_100015b5  (analyzer) */
void __cdecl FUN_100015b5(undefined4 *param_1)

{
  *param_1 = 0xffffffff;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  return;
}

/* 100015e1  FUN_100015e1  (analyzer) */
void __cdecl FUN_100015e1(int *param_1)

{
  if (param_1[1] != 0) {
    (**(code **)(*(int *)param_1[1] + 8))(param_1[1]);
  }
  if (*param_1 != 0) {
    (**(code **)(*(int *)*param_1 + 8))(*param_1);
  }
  FUN_10001625(param_1);
  return;
}

/* 10001625  FUN_10001625  (analyzer) */
void __cdecl FUN_10001625(undefined4 *param_1)

{
  param_1[1] = 0;
  *param_1 = 0;
  param_1[2] = 0xffffffff;
  return;
}

/* 10001647  FUN_10001647  (analyzer) */
void __cdecl FUN_10001647(undefined4 *param_1)

{
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  FUN_100015b5(param_1 + 6);
  FUN_10001625(param_1 + 10);
  return;
}

/* 100016a5  FUN_100016a5  (analyzer) */
int FUN_100016a5(void)

{
  int local_c;
  
  local_c = 0;
  while( true ) {
    if (9 < local_c) {
      return -1;
    }
    if (*(int *)(&DAT_100061a8 + local_c * 0x34) == 0) break;
    local_c = local_c + 1;
  }
  return local_c;
}

/* 100016ea  FUN_100016ea  (analyzer) */
void __cdecl FUN_100016ea(int param_1)

{
  memset(*(void **)(*(int *)(param_1 + 4) + 0x12),1,
         (int)*(short *)(*(int *)(param_1 + 4) + 6) * (int)*(short *)(*(int *)(param_1 + 4) + 4));
  return;
}

/* 1000171b  FUN_1000171b  (analyzer) */
int __cdecl FUN_1000171b(int param_1)

{
  code *local_34;
  code *local_30;
  code *local_2c;
  code *local_28;
  code *local_24;
  code *local_20;
  code *local_1c;
  code *local_18;
  int local_14;
  int *local_10;
  int local_c;
  int *local_8;
  
  local_c = 0;
  local_10 = FUN_1000192f(*(int **)(param_1 + 8),&DAT_10005108);
  local_8 = FUN_1000192f(*(int **)(param_1 + 8),&DAT_100050f8);
  if (local_10 != (int *)0x0) {
    DAT_100061a0 = CoCreateInstance((IID *)&DAT_10005078,(LPUNKNOWN)0x0,1,(IID *)&DAT_100050e8,
                                    (LPVOID *)(param_1 + 0x20));
    if (DAT_100061a0 < 0) {
      local_c = -0x11;
    }
    else {
      DAT_100061a0 = (**(code **)**(undefined4 **)(param_1 + 0x20))
                               (*(undefined4 *)(param_1 + 0x20),&DAT_10005068,param_1 + 0x24);
      if (DAT_100061a0 < 0) {
        local_c = -0xf;
      }
      else {
        (**(code **)(**(int **)(param_1 + 0x24) + 0xc))
                  (*(undefined4 *)(param_1 + 0x24),**(undefined4 **)(DAT_100063ec + 0x290));
        local_c = FUN_100019f3(*(int **)(param_1 + 8),local_10,*(int **)(param_1 + 0x20));
      }
    }
  }
  if ((-1 < local_c) && (local_8 != (int *)0x0)) {
    DAT_100061a0 = CoCreateInstance((IID *)&DAT_10005088,(LPUNKNOWN)0x0,1,(IID *)&DAT_100050e8,
                                    (LPVOID *)(param_1 + 0x28));
    if (DAT_100061a0 < 0) {
      local_c = -0x12;
    }
    else {
      DAT_100061a0 = (**(code **)**(undefined4 **)(param_1 + 0x28))
                               (*(undefined4 *)(param_1 + 0x28),&DAT_10005058,param_1 + 0x2c);
      if (DAT_100061a0 < 0) {
        local_c = -0x10;
      }
      else {
        local_34 = FUN_10001060;
        local_30 = FUN_100010a2;
        local_2c = FUN_100010d5;
        local_28 = FUN_1000111f;
        local_24 = FUN_10001152;
        local_20 = FUN_10001000;
        local_1c = FUN_10001185;
        local_18 = FUN_1000119b;
        local_14 = (param_1 + -0x100061a8) / 0x34;
        (**(code **)(**(int **)(param_1 + 0x2c) + 0xc))(*(undefined4 *)(param_1 + 0x2c),&local_34);
        local_c = FUN_100019f3(*(int **)(param_1 + 8),local_8,*(int **)(param_1 + 0x28));
      }
    }
  }
  if (local_8 != (int *)0x0) {
    (**(code **)(*local_8 + 8))(local_8);
  }
  if (local_10 != (int *)0x0) {
    (**(code **)(*local_10 + 8))(local_10);
  }
  return local_c;
}

/* 1000192f  FUN_1000192f  (analyzer) */
int * __cdecl FUN_1000192f(int *param_1,undefined4 param_2)

{
  int iVar1;
  int *local_18;
  int *local_14;
  int *local_10;
  int *local_c;
  int local_8;
  
  local_18 = (int *)0x0;
  local_14 = (int *)0x0;
  DAT_100061a0 = (**(code **)(*param_1 + 0x14))(param_1,&local_14);
  if (-1 < DAT_100061a0) {
    while( true ) {
      iVar1 = (**(code **)(*local_14 + 0xc))(local_14,1,&local_10,&local_8);
      if ((iVar1 < 0) || (local_8 != 1)) goto LAB_100019e0;
      DAT_100061a0 = (**(code **)*local_10)(local_10,param_2,&local_c);
      if (-1 < DAT_100061a0) break;
      (**(code **)(*local_10 + 8))(local_10);
    }
    (**(code **)(*local_c + 8))(local_c);
    local_18 = local_10;
    (**(code **)(*local_10 + 4))(local_10);
    (**(code **)(*local_10 + 8))(local_10);
LAB_100019e0:
    (**(code **)(*local_14 + 8))(local_14);
  }
  return local_18;
}

/* 100019f3  FUN_100019f3  (analyzer) */
undefined4 __cdecl FUN_100019f3(int *param_1,int *param_2,int *param_3)

{
  int *piVar1;
  int *piVar2;
  undefined4 local_10;
  int *local_8;
  
  local_10 = 0xffffffed;
  piVar1 = FUN_10001b35(param_2);
  piVar2 = FUN_10001b35(param_3);
  if ((piVar1 != (int *)0x0) && (piVar2 != (int *)0x0)) {
    DAT_100061a0 = (**(code **)(*piVar1 + 0x18))(piVar1,&local_8);
    if (-1 < DAT_100061a0) {
      DAT_100061a0 = (**(code **)(*param_1 + 0x24))(param_1,piVar1);
      if (-1 < DAT_100061a0) {
        DAT_100061a0 = (**(code **)(*param_1 + 0x24))(param_1,local_8);
        if (-1 < DAT_100061a0) {
          DAT_100061a0 = (**(code **)(*param_1 + 0x10))(param_1,param_2);
          if (-1 < DAT_100061a0) {
            DAT_100061a0 = (**(code **)(*param_1 + 0xc))(param_1,param_3,&DAT_100063bc);
            if (-1 < DAT_100061a0) {
              DAT_100061a0 = (**(code **)(*param_1 + 0x2c))(param_1,local_8,piVar2);
              if (-1 < DAT_100061a0) {
                local_10 = 0;
              }
            }
          }
        }
      }
      (**(code **)(*local_8 + 8))(local_8);
    }
  }
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
  }
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 8))(piVar2);
  }
  return local_10;
}

/* 10001b35  FUN_10001b35  (analyzer) */
int * __cdecl FUN_10001b35(int *param_1)

{
  int iVar1;
  int local_18;
  int *local_14;
  int *local_10;
  int *local_c;
  int local_8;
  
  local_c = (int *)0x0;
  local_10 = (int *)0x0;
  DAT_100061a0 = (**(code **)(*param_1 + 0x28))(param_1,&local_10);
  if (-1 < DAT_100061a0) {
    iVar1 = (**(code **)(*local_10 + 0xc))(local_10,1,&local_14,&local_8);
    if ((-1 < iVar1) && (local_8 == 1)) {
      DAT_100061a0 = (**(code **)(*local_14 + 0x24))(local_14,&local_18);
      if ((-1 < DAT_100061a0) && (local_18 == 0)) {
        local_c = local_14;
        (**(code **)(*local_14 + 4))(local_14);
      }
      (**(code **)(*local_14 + 8))(local_14);
    }
    (**(code **)(*local_10 + 8))(local_10);
  }
  return local_c;
}

/* 10001bdc  dsclose  (SCL registration) */
void dsclose(void)

{
  int iVar1;
  int local_c;
  
  iVar1 = FUN_1000349a(0);
  if ((iVar1 < 0) || (9 < iVar1)) {
    local_c = -1;
  }
  else if (*(int *)(&DAT_100061a8 + iVar1 * 0x34) == 0) {
    local_c = -1;
  }
  else {
    local_c = FUN_10001c4b((undefined4 *)(&DAT_100061a8 + iVar1 * 0x34));
  }
  FUN_10002de4(0,local_c);
  return;
}

/* 10001c4b  FUN_10001c4b  (analyzer) */
int __cdecl FUN_10001c4b(undefined4 *param_1)

{
  int iVar1;
  
  iVar1 = FUN_10001c99((int)param_1);
  if (-1 < iVar1) {
    FUN_10001152(param_1[0xc]);
    FUN_100016ea((int)(param_1 + 6));
    FUN_100014ee(param_1);
  }
  return iVar1;
}

/* 10001c99  FUN_10001c99  (analyzer) */
undefined4 __cdecl FUN_10001c99(int param_1)

{
  int iVar1;
  undefined4 uVar2;
  int *local_c;
  undefined4 local_8;
  
  local_8 = 0;
  iVar1 = FUN_10001d5b(param_1);
  if (iVar1 == 0) {
    local_8 = 1;
  }
  else {
    uVar2 = (**(code **)(**(int **)(param_1 + 0x10) + 0x20))(*(undefined4 *)(param_1 + 0x10));
    *(undefined4 *)(param_1 + 0x14) = uVar2;
    uVar2 = (**(code **)**(undefined4 **)(param_1 + 8))
                      (*(undefined4 *)(param_1 + 8),&DAT_10005118,&local_c);
    *(undefined4 *)(param_1 + 0x14) = uVar2;
    if (-1 < *(int *)(param_1 + 0x14)) {
      (**(code **)(*local_c + 0x20))(local_c,0,0);
      (**(code **)(*local_c + 8))(local_c);
    }
    uVar2 = (**(code **)(**(int **)(param_1 + 0x10) + 0x3c))(*(undefined4 *)(param_1 + 0x10));
    *(undefined4 *)(param_1 + 0x14) = uVar2;
    if (*(int *)(param_1 + 0x14) < 0) {
      local_8 = 0xfffffff6;
    }
    else {
      *(undefined4 *)(param_1 + 4) = 1;
    }
  }
  return local_8;
}

/* 10001d5b  FUN_10001d5b  (analyzer) */
undefined4 __cdecl FUN_10001d5b(int param_1)

{
  undefined4 local_8;
  
  if ((*(int *)(param_1 + 4) == 3) || (*(int *)(param_1 + 4) == 2)) {
    local_8 = 1;
  }
  else {
    local_8 = 0;
  }
  return local_8;
}

/* 10001d88  dsplay  (SCL registration) */
void dsplay(void)

{
  int iVar1;
  undefined4 local_c;
  
  iVar1 = FUN_1000349a(0);
  if ((iVar1 < 0) || (9 < iVar1)) {
    local_c = 0xffffffff;
  }
  else if (*(int *)(&DAT_100061a8 + iVar1 * 0x34) == 0) {
    local_c = 0xffffffff;
  }
  else {
    local_c = FUN_10001df7((int)(&DAT_100061a8 + iVar1 * 0x34));
  }
  FUN_10002de4(0,local_c);
  return;
}

/* 10001df7  FUN_10001df7  (analyzer) */
undefined4 __cdecl FUN_10001df7(int param_1)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 local_8;
  
  local_8 = 0;
  iVar1 = FUN_10001e56(param_1);
  if (iVar1 == 0) {
    local_8 = 1;
  }
  else {
    uVar2 = (**(code **)(**(int **)(param_1 + 0x10) + 0x1c))(*(undefined4 *)(param_1 + 0x10));
    *(undefined4 *)(param_1 + 0x14) = uVar2;
    if (*(int *)(param_1 + 0x14) < 0) {
      local_8 = 0xfffffff8;
    }
    else {
      *(undefined4 *)(param_1 + 4) = 3;
    }
  }
  return local_8;
}

/* 10001e56  FUN_10001e56  (analyzer) */
undefined4 __cdecl FUN_10001e56(int param_1)

{
  undefined4 local_8;
  
  if ((*(int *)(param_1 + 4) == 1) || (*(int *)(param_1 + 4) == 2)) {
    local_8 = 1;
  }
  else {
    local_8 = 0;
  }
  return local_8;
}

/* 10001e83  dspause  (SCL registration) */
void dspause(void)

{
  int iVar1;
  undefined4 local_c;
  
  iVar1 = FUN_1000349a(0);
  if ((iVar1 < 0) || (9 < iVar1)) {
    local_c = 0xffffffff;
  }
  else if (*(int *)(&DAT_100061a8 + iVar1 * 0x34) == 0) {
    local_c = 0xffffffff;
  }
  else {
    local_c = FUN_10001ef2((int)(&DAT_100061a8 + iVar1 * 0x34));
  }
  FUN_10002de4(0,local_c);
  return;
}

/* 10001ef2  FUN_10001ef2  (analyzer) */
undefined4 __cdecl FUN_10001ef2(int param_1)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 local_8;
  
  local_8 = 0;
  iVar1 = FUN_10001f51(param_1);
  if (iVar1 == 0) {
    local_8 = 1;
  }
  else {
    uVar2 = (**(code **)(**(int **)(param_1 + 0x10) + 0x20))(*(undefined4 *)(param_1 + 0x10));
    *(undefined4 *)(param_1 + 0x14) = uVar2;
    if (*(int *)(param_1 + 0x14) < 0) {
      local_8 = 0xfffffff7;
    }
    else {
      *(undefined4 *)(param_1 + 4) = 2;
    }
  }
  return local_8;
}

/* 10001f51  FUN_10001f51  (analyzer) */
undefined4 __cdecl FUN_10001f51(int param_1)

{
  undefined4 local_8;
  
  if ((*(int *)(param_1 + 4) == 3) || (*(int *)(param_1 + 4) == 1)) {
    local_8 = 1;
  }
  else {
    local_8 = 0;
  }
  return local_8;
}

/* 10001f7e  dsstop  (SCL registration) */
void dsstop(void)

{
  int iVar1;
  undefined4 local_c;
  
  iVar1 = FUN_1000349a(0);
  if ((iVar1 < 0) || (9 < iVar1)) {
    local_c = 0xffffffff;
  }
  else if (*(int *)(&DAT_100061a8 + iVar1 * 0x34) == 0) {
    local_c = 0xffffffff;
  }
  else {
    local_c = FUN_10001c99((int)(&DAT_100061a8 + iVar1 * 0x34));
  }
  FUN_10002de4(0,local_c);
  return;
}

/* 10001fed  dserror  (SCL registration) */
void dserror(void)

{
  int iVar1;
  undefined4 local_8;
  
  iVar1 = FUN_1000349a(0);
  if ((iVar1 < -1) || (9 < iVar1)) {
    local_8 = 0xffffffff;
  }
  else if (iVar1 == -1) {
    local_8 = DAT_100061a0;
  }
  else if (*(int *)(&DAT_100061a8 + iVar1 * 0x34) == 0) {
    local_8 = 0xffffffff;
  }
  else {
    local_8 = *(undefined4 *)(&DAT_100061bc + iVar1 * 0x34);
  }
  FUN_10002de4(0,local_8);
  return;
}

/* 10002065  dsmodvol  (SCL registration) */
void dsmodvol(void)

{
  int local_54;
  int local_50;
  int local_4c;
  int local_48;
  undefined1 local_44 [4];
  int local_40;
  undefined1 local_3c [4];
  undefined1 local_38 [4];
  int local_34;
  short local_30;
  int local_2c;
  undefined2 local_28;
  int local_24;
  int local_20;
  undefined2 local_1c;
  uint local_1a;
  int local_14;
  int *local_10;
  int local_c;
  int *local_8;
  
  local_14 = 0;
  local_28 = FUN_1000349a(1);
  local_c = FUN_1000349a(0);
  local_24 = FUN_1000349a(0);
  if ((local_24 < 0) || (9 < local_24)) {
    local_14 = -1;
  }
  else {
    local_10 = (int *)(&DAT_100061a8 + local_24 * 0x34);
    if (*local_10 == 0) {
      local_14 = -1;
    }
  }
  if (-1 < local_14) {
    if (local_c < 0) {
      local_2c = FUN_10003447(local_28,3);
      if (local_2c == 0) {
        local_2c = FUN_10003447(local_28,0);
        if (local_2c == 0) {
          local_40 = 0;
          local_48 = 0;
          local_34 = 0;
        }
        else {
          local_40 = *(int *)(local_2c + 0x1a) >> 1;
          local_48 = *(int *)(local_2c + 0x1e) >> 1;
          local_34 = *(int *)(local_2c + 0x22) >> 1;
        }
      }
      else {
        local_40 = *(int *)(local_2c + 0x12);
        local_48 = *(int *)(local_2c + 0x16);
        local_34 = *(int *)(local_2c + 0x1a);
      }
      FUN_1000313e(&local_40,&local_48,&local_34,local_28,0,local_38,local_3c,local_44);
      local_30 = FUN_10003173(*(int *)(*(int *)(DAT_100063ec + 0x194) + 0x36) - local_40,
                              *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x3a) - local_48,
                              *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x3e) - local_34,local_38);
      local_30 = -(*(short *)(*(int *)(DAT_100063ec + 0x194) + 0x50) +
                  *(short *)(*(int *)(DAT_100063ec + 0x194) + 0x56)) - local_30;
      if (local_40 < *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x36)) {
        local_4c = *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x36) - local_40;
      }
      else {
        local_4c = local_40 - *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x36);
      }
      if (local_48 < *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x3a)) {
        local_50 = *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x3a) - local_48;
      }
      else {
        local_50 = local_48 - *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x3a);
      }
      if (local_34 < *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x3e)) {
        local_54 = *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x3e) - local_34;
      }
      else {
        local_54 = local_34 - *(int *)(*(int *)(DAT_100063ec + 0x194) + 0x3e);
      }
      local_54 = local_4c + local_50 + local_54;
      if (local_54 == 0) {
        local_40 = 0x7f;
      }
      else {
        local_40 = (local_c * -0x80) / local_54;
      }
      if (local_40 < 0x80) {
        local_c = local_40;
      }
      else {
        local_c = 0x7f;
      }
      local_20 = local_10[0xc];
      local_1c = 2;
      local_1a = (int)local_30 >> 9 & 0x7f;
      (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                           **(short **)(DAT_100063ec + 0x304) * 4) + 0x18))(&local_20);
    }
    local_20 = local_10[0xc];
    local_1c = 3;
    local_1a = local_c;
    local_8 = (int *)(**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                                          **(short **)(DAT_100063ec + 0x304) * 4) + 0x18))
                               (&local_20);
    if (local_8 == (int *)0x0) {
      local_14 = -0xe;
    }
    else {
      local_14 = *local_8;
    }
  }
  FUN_10002de4(0,local_14);
  return;
}

/* 100023bf  dsmodpan  (SCL registration) */
void dsmodpan(void)

{
  undefined2 uVar1;
  int iVar2;
  int local_20;
  undefined2 local_1c;
  uint local_1a;
  int local_14;
  uint local_10;
  int *local_c;
  int *local_8;
  
  local_14 = 0;
  uVar1 = FUN_1000349a(1);
  local_10 = FUN_1000349a(0);
  iVar2 = FUN_1000349a(0);
  if ((iVar2 < 0) || (9 < iVar2)) {
    local_14 = -1;
  }
  else {
    local_c = (int *)(&DAT_100061a8 + iVar2 * 0x34);
    if (*local_c == 0) {
      local_14 = -1;
    }
  }
  if (-1 < local_14) {
    local_10 = (int)(local_10 * 0x80 + 0xb4) / 0x168;
    local_20 = local_c[0xc];
    local_1c = 2;
    local_1a = local_10 & 0x7f;
    local_8 = (int *)(**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                                          **(short **)(DAT_100063ec + 0x304) * 4) + 0x18))
                               (&local_20,uVar1);
    if (local_8 == (int *)0x0) {
      local_14 = -0xe;
    }
    else {
      local_14 = *local_8;
    }
  }
  FUN_10002de4(0,local_14);
  return;
}

/* 100024b0  FUN_100024b0  (analyzer) */
void FUN_100024b0(void)

{
  int iVar1;
  double local_28;
  undefined8 local_20;
  int *local_18;
  int local_14;
  int local_10;
  undefined4 local_c;
  int *local_8;
  
  local_c = 0;
  local_14 = PopSclInteger(0);
  local_10 = PopSclInteger(0);
  if ((local_10 < 0) || (9 < local_10)) {
    local_c = 0xffffffff;
  }
  else {
    iVar1 = local_10 * 0x34;
    local_8 = (int *)(&DAT_100061a8 + iVar1);
    if (*local_8 == 0) {
      local_c = 0xffffffff;
    }
    else {
      iVar1 = (**(code **)**(undefined4 **)(&DAT_100061b0 + iVar1))
                        (*(undefined4 *)(&DAT_100061b0 + iVar1),&DAT_10005118,&local_18);
      if (-1 < iVar1) {
        local_20 = (double)local_14 / 1000.0;
        (**(code **)(*local_18 + 0x1c))(local_18,&local_28);
        if ((local_28 < local_20) || (local_20 < 0.0)) {
          local_c = 0xfffffff3;
        }
        else {
          (**(code **)(*local_18 + 0x20))(local_18,(undefined4)local_20,local_20._4_4_);
          (**(code **)(*local_18 + 8))(local_18);
        }
      }
    }
  }
  FUN_10002de4(0,local_c);
  return;
}

/* 100025a3  dsquery  (SCL registration) */
void dsquery(void)

{
  int iVar1;
  longlong lVar2;
  int local_28;
  double local_24;
  short local_1c;
  int *local_18;
  int local_14;
  undefined4 local_10;
  int *local_c;
  int *local_8;
  
  local_10 = 0;
  local_8 = (int *)FUN_1000349a(99);
  local_14 = FUN_1000349a(0);
  if ((local_14 < 0) || (9 < local_14)) {
    local_10 = 0xffffffff;
  }
  else {
    iVar1 = local_14 * 0x34;
    local_c = (int *)(&DAT_100061a8 + iVar1);
    if (*local_c == 0) {
      local_10 = 0xffffffff;
    }
    else {
      for (local_1c = 0; local_1c < 3; local_1c = local_1c + 1) {
        local_8[local_1c] = 0;
      }
      if (*(int *)(&DAT_100061ac + iVar1) == 1) {
        local_28 = 0;
      }
      else {
        local_28 = (*(int *)(&DAT_100061ac + iVar1) == 2) + 1;
      }
      *local_8 = local_28;
      iVar1 = (**(code **)**(undefined4 **)(&DAT_100061b0 + iVar1))
                        (*(undefined4 *)(&DAT_100061b0 + iVar1),&DAT_10005118,&local_18);
      if (-1 < iVar1) {
        (**(code **)(*local_18 + 0x1c))(local_18,&local_24);
        lVar2 = ftol((float10)local_24 * (float10)1000.0);
        local_8[1] = (int)lVar2;
        (**(code **)(*local_18 + 0x24))(local_18,&local_24);
        lVar2 = ftol((float10)local_24 * (float10)1000.0);
        local_8[2] = (int)lVar2;
        (**(code **)(*local_18 + 8))(local_18);
      }
    }
  }
  FUN_10002de4(0,local_10);
  return;
}

/* 100026df  FUN_100026df  (analyzer) */
void FUN_100026df(void)

{
  int iVar1;
  int local_18;
  int local_14;
  int *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  for (local_14 = 0; local_14 < 10; local_14 = local_14 + 1) {
    iVar1 = local_14 * 0x34;
    local_10 = (int *)(&DAT_100061a8 + iVar1);
    if ((*local_10 != 0) &&
       (iVar1 = (**(code **)(**(int **)(&DAT_100061b4 + iVar1) + 0x20))
                          (*(undefined4 *)(&DAT_100061b4 + iVar1),&local_18,&local_8,&local_c,0),
       -1 < iVar1)) {
      if (local_18 == 1) {
        FUN_10001c99((int)local_10);
      }
      else if ((1 < local_18) && (local_18 < 4)) {
        FUN_1000279c((int)local_10);
      }
      (**(code **)(*(int *)local_10[3] + 0x30))(local_10[3],local_18,local_8,local_c);
    }
  }
  FUN_10003e9f();
  return;
}

/* 1000279c  FUN_1000279c  (analyzer) */
void __cdecl FUN_1000279c(int param_1)

{
  int iVar1;
  undefined4 uVar2;
  int *local_8;
  
  iVar1 = FUN_10001d5b(param_1);
  if (iVar1 != 0) {
    uVar2 = (**(code **)(**(int **)(param_1 + 0x10) + 0x24))(*(undefined4 *)(param_1 + 0x10));
    *(undefined4 *)(param_1 + 0x14) = uVar2;
    iVar1 = (**(code **)**(undefined4 **)(param_1 + 8))
                      (*(undefined4 *)(param_1 + 8),&DAT_10005118,&local_8);
    if (-1 < iVar1) {
      (**(code **)(*local_8 + 0x20))(local_8,0,0);
      (**(code **)(*local_8 + 8))(local_8);
    }
    if (-1 < *(int *)(param_1 + 0x14)) {
      *(undefined4 *)(param_1 + 4) = 1;
    }
  }
  return;
}

/* 10002819  FUN_10002819  (analyzer) */
void FUN_10002819(void)

{
  int local_8;
  
  for (local_8 = 0; local_8 < 10; local_8 = local_8 + 1) {
    if (*(int *)(&DAT_100061a8 + local_8 * 0x34) != 0) {
      FUN_10001c99((int)(&DAT_100061a8 + local_8 * 0x34));
      FUN_10001c4b((undefined4 *)(&DAT_100061a8 + local_8 * 0x34));
    }
  }
  FUN_10002878();
  return;
}

/* 10002878  FUN_10002878  (analyzer) */
void FUN_10002878(void)

{
  int local_8;
  
  for (local_8 = 0; local_8 < 10; local_8 = local_8 + 1) {
    FUN_10001647((undefined4 *)(&DAT_100061a8 + local_8 * 0x34));
  }
  DAT_100061a0 = 0;
  return;
}

/* 100028b9  FUN_100028b9  (analyzer) */
void FUN_100028b9(void)

{
  FUN_10002819();
  FUN_10003e52();
  return;
}

/* 100028c8  FUN_100028c8  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100028c8(void)

{
  FUN_10002819();
  FUN_10003e5d();
  _DAT_100063b0 = **(undefined2 **)(DAT_100063ec + 0x1b4);
  _DAT_100063b2 = **(int **)(DAT_100063ec + 0x1e8) + 0x102;
  _DAT_100063b6 = 1;
  return;
}

/* 1000290e  FUN_1000290e  (analyzer) */
void FUN_1000290e(void)

{
  FUN_10002819();
  FUN_10003f02();
  return;
}

/* 1000291d  FUN_1000291d  (analyzer) */
void FUN_1000291d(void)

{
  bool bVar1;
  int iVar2;
  int local_10;
  
  bVar1 = false;
  for (local_10 = 0; local_10 < 10; local_10 = local_10 + 1) {
    iVar2 = local_10 * 0x34;
    if (*(int *)(&DAT_100061a8 + iVar2) != 0) {
      if (*(int *)(&DAT_100061ac + iVar2) == 4) {
        *(undefined4 *)(&DAT_100061ac + iVar2) = 2;
        FUN_10001df7((int)(&DAT_100061a8 + iVar2));
      }
      if (((*(int *)(&DAT_100061ac + iVar2) == 3) || (*(int *)(&DAT_100061ac + iVar2) == 2)) &&
         (*(int *)(&DAT_100061cc + iVar2) != 0)) {
        if (**(byte **)(DAT_100063ec + 0x4dc) <= **(byte **)(DAT_100063ec + 0x4e0)) {
          (**(code **)(**(int **)(&DAT_100061cc + iVar2) + 0xc))
                    (*(undefined4 *)(&DAT_100061cc + iVar2),**(undefined4 **)(DAT_100063ec + 0x290))
          ;
        }
        (**(code **)(**(int **)(&DAT_100061cc + iVar2) + 0x10))
                  (*(undefined4 *)(&DAT_100061cc + iVar2),*(undefined4 *)(&DAT_100061c4 + iVar2));
        bVar1 = true;
      }
    }
  }
  if (bVar1) {
    (**(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0xc0 +
                         **(short **)(DAT_100063ec + 0x5b4) * 4) + 0x40))(&DAT_100063b0);
  }
  FUN_10003eaa();
  return;
}

/* 10002a3f  FUN_10002a3f  (analyzer) */
void __cdecl FUN_10002a3f(undefined4 param_1)

{
  int iVar1;
  int *piVar2;
  int local_c;
  
  for (local_c = 0; local_c < 10; local_c = local_c + 1) {
    iVar1 = local_c * 0x34;
    piVar2 = (int *)(&DAT_100061a8 + iVar1);
    if (*piVar2 != 0) {
      if (**(char **)(DAT_100063ec + 0x424) == '\x10') {
        if (*(int *)(&DAT_100061ac + iVar1) == 3) {
          FUN_10001ef2((int)piVar2);
          *(undefined4 *)(&DAT_100061ac + iVar1) = 4;
        }
      }
      else {
        FUN_10001c99((int)piVar2);
        FUN_10001c4b(piVar2);
      }
    }
  }
  (*DAT_100063b8)(param_1);
  return;
}

/* 10002ae0  _DllEntryPoint@12  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 _DllEntryPoint_12(undefined4 param_1,int param_2)

{
  int iVar1;
  
                    /* 0x2ae0  2  _DllEntryPoint@12 */
  if (((param_2 == 1) || (param_2 == 2)) && (iVar1 = FUN_10004470(param_1,param_2), iVar1 == 0)) {
    return 0;
  }
  _DAT_100063c0 = param_1;
  if (((param_2 == 0) || (param_2 == 3)) && (iVar1 = FUN_10004470(param_1,param_2), iVar1 == 0)) {
    return 0;
  }
  return 1;
}

/* 10002b55  APIEntryPoint  (analyzer) */
undefined2 * __cdecl APIEntryPoint(undefined4 param_1,undefined4 *param_2,short param_3)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
                    /* 0x2b55  1  APIEntryPoint */
  if (param_3 == 0) {
    DAT_100063ec = param_2;
    puVar2 = &DAT_10006400;
    for (iVar1 = 0x232; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar2 = *param_2;
      param_2 = param_2 + 1;
      puVar2 = puVar2 + 1;
    }
    DAT_10006010 = FUN_10003f20();
    if (DAT_10006010 != 0) {
      puVar2 = &DAT_10006400;
      puVar3 = DAT_100063ec;
      for (iVar1 = 0x232; iVar1 != 0; iVar1 = iVar1 + -1) {
        *puVar3 = *puVar2;
        puVar2 = puVar2 + 1;
        puVar3 = puVar3 + 1;
      }
    }
  }
  else {
    iVar1 = FUN_100043a9();
    DAT_10006010 = (short)iVar1;
    puVar2 = &DAT_10006400;
    puVar3 = DAT_100063ec;
    for (iVar1 = 0x232; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar3 = *puVar2;
      puVar2 = puVar2 + 1;
      puVar3 = puVar3 + 1;
    }
  }
  return &DAT_10006010;
}

/* 10002bcd  FUN_10002bcd  (analyzer) */
void __cdecl FUN_10002bcd(undefined4 param_1,undefined4 param_2)

{
  (*(code *)*DAT_100063ec)(param_1,param_2);
  return;
}

/* 10002be5  FUN_10002be5  (analyzer) */
void __cdecl FUN_10002be5(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 4))(param_1);
  return;
}

/* 10002bfa  FUN_10002bfa  (analyzer) */
void __cdecl FUN_10002bfa(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 8))(param_1);
  return;
}

/* 10002c0f  FUN_10002c0f  (analyzer) */
void __cdecl FUN_10002c0f(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0xc))(param_1);
  return;
}

/* 10002c24  FUN_10002c24  (analyzer) */
void __cdecl FUN_10002c24(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_100063ec + 0x10))(param_1,param_2,param_3);
  return;
}

/* 10002c40  FUN_10002c40  (analyzer) */
void __cdecl
FUN_10002c40(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 0x14))(param_1,param_2,param_3,param_4);
  return;
}

/* 10002c64  FUN_10002c64  (analyzer) */
void __cdecl
FUN_10002c64(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 0x18))(param_1,param_2,param_3,param_4);
  return;
}

/* 10002c88  FUN_10002c88  (analyzer) */
void __cdecl FUN_10002c88(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x1c))(param_1,param_2,param_3);
  return;
}

/* 10002ca5  FUN_10002ca5  (analyzer) */
void __cdecl FUN_10002ca5(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x20))(param_1,param_2,param_3);
  return;
}

/* 10002cc2  FUN_10002cc2  (analyzer) */
void FUN_10002cc2(void)

{
  (**(code **)(DAT_100063ec + 0x24))();
  return;
}

/* 10002ccf  FUN_10002ccf  (analyzer) */
void __cdecl FUN_10002ccf(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x28))(param_1);
  return;
}

/* 10002ce4  FUN_10002ce4  (analyzer) */
void FUN_10002ce4(void)

{
  (**(code **)(DAT_100063ec + 0x2c))();
  return;
}

/* 10002cf1  FUN_10002cf1  (analyzer) */
void FUN_10002cf1(void)

{
  (**(code **)(DAT_100063ec + 0x30))();
  return;
}

/* 10002cfe  FUN_10002cfe  (analyzer) */
void FUN_10002cfe(void)

{
  (**(code **)(DAT_100063ec + 0x34))();
  return;
}

/* 10002d0b  FUN_10002d0b  (analyzer) */
void __cdecl FUN_10002d0b(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x38))(param_1);
  return;
}

/* 10002d20  FUN_10002d20  (analyzer) */
void __cdecl
FUN_10002d20(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_100063ec + 0x3c))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10002d49  FUN_10002d49  (analyzer) */
void __cdecl FUN_10002d49(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x40))(param_1);
  return;
}

/* 10002d5f  FUN_10002d5f  (analyzer) */
void __fastcall
FUN_10002d5f(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5,undefined1 param_6,undefined2 param_7,undefined2 param_8,
            undefined2 param_9,undefined1 param_10,undefined4 param_11)

{
  undefined4 uVar1;
  undefined2 uVar3;
  undefined4 uVar2;
  
  uVar3 = (undefined2)((uint)param_2 >> 0x10);
  uVar2 = CONCAT22(uVar3,param_9);
  uVar1 = CONCAT22((short)((uint)param_11 >> 0x10),param_8);
  (**(code **)(DAT_100063ec + 0x44))
            (CONCAT22(uVar3,param_3),param_4,CONCAT31((int3)((uint)uVar1 >> 8),param_5),
             CONCAT31((int3)((uint)uVar2 >> 8),param_6),param_7,uVar1,uVar2,param_10,param_11);
  return;
}

/* 10002d98  FUN_10002d98  (analyzer) */
void __cdecl FUN_10002d98(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x48))(param_1);
  return;
}

/* 10002dad  FUN_10002dad  (analyzer) */
void FUN_10002dad(void)

{
  (**(code **)(DAT_100063ec + 0x4c))();
  return;
}

/* 10002dba  FUN_10002dba  (analyzer) */
void __cdecl FUN_10002dba(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x50))(param_1);
  return;
}

/* 10002dcf  FUN_10002dcf  (analyzer) */
void __cdecl FUN_10002dcf(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x54))(param_1);
  return;
}

/* 10002de4  FUN_10002de4  (analyzer) */
void __cdecl FUN_10002de4(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0x58))(param_1,param_2);
  return;
}

/* 10002dfe  FUN_10002dfe  (analyzer) */
void __cdecl FUN_10002dfe(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0x5c))(param_1,param_2);
  return;
}

/* 10002e18  FUN_10002e18  (analyzer) */
void __cdecl FUN_10002e18(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0x60))(param_1,param_2);
  return;
}

/* 10002e32  PopSclInteger  (inferred) */
int __cdecl PopSclInteger(ushort kind)

{
  int iVar1;
  
  iVar1 = (**(code **)(DAT_100063ec + 100))(kind);
  return iVar1;
}

/* 10002e48  FUN_10002e48  (analyzer) */
void __cdecl FUN_10002e48(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x68))(param_1);
  return;
}

/* 10002e5e  FUN_10002e5e  (analyzer) */
void __cdecl FUN_10002e5e(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_100063ec + 0x6c))(param_1,param_2,param_3);
  return;
}

/* 10002e7a  FUN_10002e7a  (analyzer) */
void __cdecl FUN_10002e7a(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_100063ec + 0x70))(param_1,param_2,param_3);
  return;
}

/* 10002e96  FUN_10002e96  (analyzer) */
void __cdecl FUN_10002e96(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x74))(param_1);
  return;
}

/* 10002eab  FUN_10002eab  (analyzer) */
void __cdecl FUN_10002eab(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x78))(param_1,param_2,param_3);
  return;
}

/* 10002ec8  FUN_10002ec8  (analyzer) */
void __cdecl
FUN_10002ec8(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 0x7c))(param_1,param_2,param_3,param_4);
  return;
}

/* 10002ee9  FUN_10002ee9  (analyzer) */
void __cdecl FUN_10002ee9(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  (**(code **)(DAT_100063ec + 0x80))(param_1,param_2,param_3);
  return;
}

/* 10002f08  FUN_10002f08  (analyzer) */
void __cdecl
FUN_10002f08(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_100063ec + 0x84))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10002f30  FUN_10002f30  (analyzer) */
void __cdecl
FUN_10002f30(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined1 param_5)

{
  (**(code **)(DAT_100063ec + 0x88))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10002f58  FUN_10002f58  (analyzer) */
void __cdecl FUN_10002f58(undefined4 param_1,undefined2 param_2,undefined1 param_3)

{
  (**(code **)(DAT_100063ec + 0x8c))(param_1,param_2,param_3);
  return;
}

/* 10002f78  FUN_10002f78  (analyzer) */
void __cdecl FUN_10002f78(undefined4 param_1,undefined4 param_2,undefined1 param_3)

{
  (**(code **)(DAT_100063ec + 0x90))(param_1,param_2,param_3);
  return;
}

/* 10002f97  FUN_10002f97  (analyzer) */
void __cdecl FUN_10002f97(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0x94))(param_1,param_2);
  return;
}

/* 10002fb3  FUN_10002fb3  (analyzer) */
void __cdecl FUN_10002fb3(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x98))(param_1,param_2,param_3);
  return;
}

/* 10002fd3  FUN_10002fd3  (analyzer) */
void __cdecl FUN_10002fd3(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x9c))(param_1,param_2,param_3);
  return;
}

/* 10002ff3  FUN_10002ff3  (analyzer) */
void __cdecl FUN_10002ff3(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0xa0))(param_1,param_2,param_3);
  return;
}

/* 10003013  FUN_10003013  (analyzer) */
void __cdecl
FUN_10003013(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined1 param_4)

{
  (**(code **)(DAT_100063ec + 0xa4))(param_1,param_2,param_3,param_4);
  return;
}

/* 10003038  FUN_10003038  (analyzer) */
void __cdecl FUN_10003038(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0xa8))(param_1,param_2);
  return;
}

/* 10003054  FUN_10003054  (analyzer) */
void __cdecl FUN_10003054(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0xac))(param_1,param_2);
  return;
}

/* 10003070  FUN_10003070  (analyzer) */
void __cdecl FUN_10003070(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0xb0))(param_1,param_2);
  return;
}

/* 1000308c  FUN_1000308c  (analyzer) */
void __cdecl
FUN_1000308c(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 0x69c))(param_1,param_2,param_3,param_4);
  return;
}

/* 100030b1  FUN_100030b1  (analyzer) */
void __cdecl FUN_100030b1(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0xb4))(param_1);
  return;
}

/* 100030c9  FUN_100030c9  (analyzer) */
void __cdecl FUN_100030c9(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0xb8))(param_1);
  return;
}

/* 100030e2  FUN_100030e2  (analyzer) */
void __cdecl FUN_100030e2(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0xbc))(param_1);
  return;
}

/* 100030fb  FUN_100030fb  (analyzer) */
void __cdecl FUN_100030fb(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0xc0))(param_1,param_2);
  return;
}

/* 10003117  FUN_10003117  (analyzer) */
void __cdecl
FUN_10003117(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_100063ec + 0xc4))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000313e  FUN_1000313e  (analyzer) */
void __cdecl
FUN_1000313e(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4,
            undefined1 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  (**(code **)(DAT_100063ec + 200))(param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8)
  ;
  return;
}

/* 10003173  FUN_10003173  (analyzer) */
void __cdecl
FUN_10003173(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 0xcc))(param_1,param_2,param_3,param_4);
  return;
}

/* 10003197  FUN_10003197  (analyzer) */
void __cdecl
FUN_10003197(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  (**(code **)(DAT_100063ec + 0xd0))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 100031c1  FUN_100031c1  (analyzer) */
void __cdecl FUN_100031c1(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0xd4))(param_1);
  return;
}

/* 100031da  FUN_100031da  (analyzer) */
void __cdecl
FUN_100031da(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 0xd8))(param_1,param_2,param_3,param_4);
  return;
}

/* 100031ff  FUN_100031ff  (analyzer) */
void __cdecl FUN_100031ff(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0xdc))(param_1);
  return;
}

/* 10003218  FUN_10003218  (analyzer) */
undefined4 FUN_10003218(void)

{
  undefined4 in_stack_00000004;
  
  return CONCAT22((short)((uint)in_stack_00000004 >> 0x10),0xffff);
}

/* 1000323d  FUN_1000323d  (analyzer) */
undefined4 FUN_1000323d(void)

{
  undefined4 in_stack_00000004;
  
  return CONCAT22((short)((uint)in_stack_00000004 >> 0x10),0xffff);
}

/* 10003268  FUN_10003268  (analyzer) */
void __cdecl FUN_10003268(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0xe8))(param_1);
  return;
}

/* 10003280  FUN_10003280  (analyzer) */
void __cdecl FUN_10003280(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0xec))(param_1);
  return;
}

/* 10003298  FUN_10003298  (analyzer) */
void __cdecl FUN_10003298(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0xf0))(param_1);
  return;
}

/* 100032b0  FUN_100032b0  (analyzer) */
void __cdecl FUN_100032b0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x698))(param_1,param_2,param_3);
  return;
}

/* 100032d1  FUN_100032d1  (analyzer) */
void __cdecl FUN_100032d1(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0xf4))(param_1);
  return;
}

/* 100032e9  FUN_100032e9  (analyzer) */
void __cdecl FUN_100032e9(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0xf8))(param_1);
  return;
}

/* 10003301  FUN_10003301  (analyzer) */
void __cdecl FUN_10003301(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0xfc))(param_1);
  return;
}

/* 10003319  FUN_10003319  (analyzer) */
void __cdecl FUN_10003319(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x100))(param_1,param_2,param_3);
  return;
}

/* 1000333a  FUN_1000333a  (analyzer) */
void __cdecl
FUN_1000333a(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 0x104))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000335e  FUN_1000335e  (analyzer) */
void __cdecl
FUN_1000335e(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5)

{
  (**(code **)(DAT_100063ec + 0x108))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 10003386  FUN_10003386  (analyzer) */
void __cdecl
FUN_10003386(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
            undefined4 param_5,undefined4 param_6)

{
  (**(code **)(DAT_100063ec + 0x10c))(param_1,param_2,param_3,param_4,param_5,param_6);
  return;
}

/* 100033b1  FUN_100033b1  (analyzer) */
void FUN_100033b1(void)

{
  (**(code **)(DAT_100063ec + 0x110))();
  return;
}

/* 100033c1  FUN_100033c1  (analyzer) */
void __cdecl FUN_100033c1(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 0x114))(param_1,param_2);
  return;
}

/* 100033de  FUN_100033de  (analyzer) */
void __cdecl FUN_100033de(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x118))(param_1);
  return;
}

/* 100033f6  FUN_100033f6  (analyzer) */
void __cdecl FUN_100033f6(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x11c))(param_1);
  return;
}

/* 1000340e  FUN_1000340e  (analyzer) */
void FUN_1000340e(void)

{
  (**(code **)(DAT_100063ec + 0x120))();
  return;
}

/* 1000341e  FUN_1000341e  (analyzer) */
void FUN_1000341e(void)

{
  (**(code **)(DAT_100063ec + 0x124))();
  return;
}

/* 1000342e  FUN_1000342e  (analyzer) */
void __cdecl FUN_1000342e(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x128))(param_1);
  return;
}

/* 10003447  FUN_10003447  (analyzer) */
void __cdecl FUN_10003447(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 300))(param_1,param_2);
  return;
}

/* 10003465  RegisterSclExtension  (inferred) */
short __cdecl RegisterSclExtension(byte *descriptor,void *handler)

{
  short sVar1;
  
  sVar1 = (**(code **)(DAT_100063ec + 0x130))(descriptor,handler);
  return sVar1;
}

/* 10003481  FUN_10003481  (analyzer) */
void __cdecl FUN_10003481(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x134))(param_1);
  return;
}

/* 1000349a  FUN_1000349a  (analyzer) */
void __cdecl FUN_1000349a(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x2c4))(param_1);
  return;
}

/* 100034b3  FUN_100034b3  (analyzer) */
void __cdecl FUN_100034b3(undefined1 param_1)

{
  (**(code **)(DAT_100063ec + 0x50c))(param_1);
  return;
}

/* 100034cb  FUN_100034cb  (analyzer) */
void __cdecl FUN_100034cb(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x510))(param_1);
  return;
}

/* 100034e3  FUN_100034e3  (analyzer) */
void __cdecl
FUN_100034e3(undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined1 param_4,
            undefined2 param_5)

{
  (**(code **)(DAT_100063ec + 0x514))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 1000350e  FUN_1000350e  (analyzer) */
void __cdecl
FUN_1000350e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5,undefined1 param_6)

{
  (**(code **)(DAT_100063ec + 0x518))(param_1,param_2,param_3,param_4,param_5,param_6);
  return;
}

/* 1000353d  FUN_1000353d  (analyzer) */
void __fastcall
FUN_1000353d(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
            undefined1 param_5,undefined1 param_6,undefined2 param_7,undefined2 param_8,
            undefined2 param_9,undefined1 param_10,undefined4 param_11)

{
  undefined4 uVar1;
  undefined2 uVar3;
  undefined4 uVar2;
  
  uVar3 = (undefined2)((uint)param_2 >> 0x10);
  uVar2 = CONCAT22(uVar3,param_9);
  uVar1 = CONCAT22((short)((uint)param_11 >> 0x10),param_8);
  (**(code **)(DAT_100063ec + 0x51c))
            (CONCAT22(uVar3,param_3),param_4,CONCAT31((int3)((uint)uVar1 >> 8),param_5),
             CONCAT31((int3)((uint)uVar2 >> 8),param_6),param_7,uVar1,uVar2,param_10,param_11);
  return;
}

/* 10003579  FUN_10003579  (analyzer) */
void __cdecl
FUN_10003579(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4,
            undefined2 param_5)

{
  (**(code **)(DAT_100063ec + 0x520))(param_1,param_2,param_3,param_4,param_5);
  return;
}

/* 100035a3  FUN_100035a3  (analyzer) */
void __cdecl FUN_100035a3(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x524))(param_1);
  return;
}

/* 100035bb  FUN_100035bb  (analyzer) */
void FUN_100035bb(void)

{
  (**(code **)(DAT_100063ec + 0x528))();
  return;
}

/* 100035cb  FUN_100035cb  (analyzer) */
void FUN_100035cb(void)

{
  (**(code **)(DAT_100063ec + 0x52c))();
  return;
}

/* 100035db  FUN_100035db  (analyzer) */
void FUN_100035db(void)

{
  (**(code **)(DAT_100063ec + 0x530))();
  return;
}

/* 100035eb  FUN_100035eb  (analyzer) */
void FUN_100035eb(void)

{
  (**(code **)(DAT_100063ec + 0x534))();
  return;
}

/* 100035fb  FUN_100035fb  (analyzer) */
void FUN_100035fb(void)

{
  (**(code **)(DAT_100063ec + 0x538))();
  return;
}

/* 1000360b  FUN_1000360b  (analyzer) */
void FUN_1000360b(void)

{
  (**(code **)(DAT_100063ec + 0x53c))();
  return;
}

/* 1000361b  FUN_1000361b  (analyzer) */
void FUN_1000361b(void)

{
  (**(code **)(DAT_100063ec + 0x540))();
  return;
}

/* 1000362b  FUN_1000362b  (analyzer) */
void FUN_1000362b(void)

{
  (**(code **)(DAT_100063ec + 0x544))();
  return;
}

/* 1000363b  FUN_1000363b  (analyzer) */
void FUN_1000363b(void)

{
  (**(code **)(DAT_100063ec + 0x548))();
  return;
}

/* 1000364b  FUN_1000364b  (analyzer) */
void FUN_1000364b(void)

{
  (**(code **)(DAT_100063ec + 0x54c))();
  return;
}

/* 1000365b  FUN_1000365b  (analyzer) */
void FUN_1000365b(void)

{
  (**(code **)(DAT_100063ec + 0x550))();
  return;
}

/* 1000366b  FUN_1000366b  (analyzer) */
void FUN_1000366b(void)

{
  (**(code **)(DAT_100063ec + 0x554))();
  return;
}

/* 1000367b  FUN_1000367b  (analyzer) */
void FUN_1000367b(void)

{
  (**(code **)(DAT_100063ec + 0x558))();
  return;
}

/* 1000368b  FUN_1000368b  (analyzer) */
void FUN_1000368b(void)

{
  (**(code **)(DAT_100063ec + 0x55c))();
  return;
}

/* 1000369b  FUN_1000369b  (analyzer) */
void FUN_1000369b(void)

{
  (**(code **)(DAT_100063ec + 0x560))();
  return;
}

/* 100036ab  FUN_100036ab  (analyzer) */
void FUN_100036ab(void)

{
  (**(code **)(DAT_100063ec + 0x564))();
  return;
}

/* 100036bb  FUN_100036bb  (analyzer) */
void FUN_100036bb(void)

{
  (**(code **)(DAT_100063ec + 0x568))();
  return;
}

/* 100036cb  FUN_100036cb  (analyzer) */
void FUN_100036cb(void)

{
  (**(code **)(DAT_100063ec + 0x56c))();
  return;
}

/* 100036db  FUN_100036db  (analyzer) */
void FUN_100036db(void)

{
  (**(code **)(DAT_100063ec + 0x570))();
  return;
}

/* 100036eb  FUN_100036eb  (analyzer) */
void FUN_100036eb(void)

{
  (**(code **)(DAT_100063ec + 0x574))();
  return;
}

/* 100036fb  FUN_100036fb  (analyzer) */
void FUN_100036fb(void)

{
  (**(code **)(DAT_100063ec + 0x578))();
  return;
}

/* 1000370b  FUN_1000370b  (analyzer) */
void __cdecl FUN_1000370b(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x57c))(param_1);
  return;
}

/* 10003724  FUN_10003724  (analyzer) */
void FUN_10003724(void)

{
  (**(code **)(DAT_100063ec + 0x580))();
  return;
}

/* 10003734  FUN_10003734  (analyzer) */
void FUN_10003734(void)

{
  (**(code **)(DAT_100063ec + 0x584))();
  return;
}

/* 10003744  FUN_10003744  (analyzer) */
void FUN_10003744(void)

{
  (**(code **)(DAT_100063ec + 0x588))();
  return;
}

/* 10003754  FUN_10003754  (analyzer) */
void FUN_10003754(void)

{
  (**(code **)(DAT_100063ec + 0x58c))();
  return;
}

/* 10003764  FUN_10003764  (analyzer) */
void __cdecl FUN_10003764(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 0x590))(param_1,param_2);
  return;
}

/* 10003782  FUN_10003782  (analyzer) */
void __cdecl FUN_10003782(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 0x594))(param_1,param_2);
  return;
}

/* 100037a0  FUN_100037a0  (analyzer) */
void __cdecl FUN_100037a0(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  (**(code **)(DAT_100063ec + 0x598))(param_1,param_2,param_3);
  return;
}

/* 100037c1  FUN_100037c1  (analyzer) */
void __cdecl FUN_100037c1(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x59c))(param_1);
  return;
}

/* 100037d9  FUN_100037d9  (analyzer) */
void FUN_100037d9(void)

{
  (**(code **)(DAT_100063ec + 0x5a0))();
  return;
}

/* 100037e9  FUN_100037e9  (analyzer) */
void __cdecl FUN_100037e9(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 0x5a4))(param_1,param_2);
  return;
}

/* 10003806  FUN_10003806  (analyzer) */
void __cdecl FUN_10003806(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 0x5fc))(param_1,param_2);
  return;
}

/* 10003823  FUN_10003823  (analyzer) */
void __cdecl FUN_10003823(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x600))(param_1,param_2,param_3);
  return;
}

/* 10003844  FUN_10003844  (analyzer) */
void __cdecl
FUN_10003844(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  (**(code **)(DAT_100063ec + 0x604))(param_1,param_2,param_3,param_4);
  return;
}

/* 1000386b  FUN_1000386b  (analyzer) */
void __cdecl FUN_1000386b(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 0x614))(param_1,param_2);
  return;
}

/* 10003888  FUN_10003888  (analyzer) */
void __cdecl FUN_10003888(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x618))(param_1);
  return;
}

/* 100038a1  FUN_100038a1  (analyzer) */
void __cdecl FUN_100038a1(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x61c))(param_1,param_2,param_3);
  return;
}

/* 100038c1  FUN_100038c1  (analyzer) */
void __cdecl FUN_100038c1(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x620))(param_1);
  return;
}

/* 100038da  FUN_100038da  (analyzer) */
void __cdecl FUN_100038da(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x624))(param_1,param_2,param_3);
  return;
}

/* 100038fa  FUN_100038fa  (analyzer) */
void __cdecl FUN_100038fa(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x628))(param_1);
  return;
}

/* 10003913  FUN_10003913  (analyzer) */
void __cdecl FUN_10003913(undefined4 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 0x62c))(param_1,param_2);
  return;
}

/* 10003930  FUN_10003930  (analyzer) */
void __cdecl FUN_10003930(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x630))(param_1);
  return;
}

/* 10003949  FUN_10003949  (analyzer) */
void __cdecl FUN_10003949(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x634))(param_1,param_2,param_3);
  return;
}

/* 1000396a  FUN_1000396a  (analyzer) */
void __cdecl FUN_1000396a(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 0x638))(param_1,param_2);
  return;
}

/* 10003988  FUN_10003988  (analyzer) */
void __cdecl FUN_10003988(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x63c))(param_1,param_2,param_3);
  return;
}

/* 100039a9  FUN_100039a9  (analyzer) */
void __cdecl FUN_100039a9(undefined2 param_1,undefined2 param_2)

{
  (**(code **)(DAT_100063ec + 0x640))(param_1,param_2);
  return;
}

/* 100039c7  FUN_100039c7  (analyzer) */
void __cdecl FUN_100039c7(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x644))(param_1,param_2,param_3);
  return;
}

/* 100039e7  FUN_100039e7  (analyzer) */
void __cdecl FUN_100039e7(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x648))(param_1);
  return;
}

/* 10003a00  FUN_10003a00  (analyzer) */
void __cdecl FUN_10003a00(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0x64c))(param_1,param_2);
  return;
}

/* 10003a1c  FUN_10003a1c  (analyzer) */
void __cdecl FUN_10003a1c(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x650))(param_1);
  return;
}

/* 10003a34  FUN_10003a34  (analyzer) */
void __cdecl FUN_10003a34(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  (**(code **)(DAT_100063ec + 0x654))(param_1,param_2,param_3);
  return;
}

/* 10003a54  FUN_10003a54  (analyzer) */
void __cdecl FUN_10003a54(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x658))(param_1);
  return;
}

/* 10003a6d  FUN_10003a6d  (analyzer) */
void __cdecl FUN_10003a6d(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x65c))(param_1);
  return;
}

/* 10003a86  FUN_10003a86  (analyzer) */
void __cdecl FUN_10003a86(undefined2 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0x660))(param_1,param_2);
  return;
}

/* 10003aa3  FUN_10003aa3  (analyzer) */
void __cdecl FUN_10003aa3(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x668))(**(undefined2 **)(DAT_100063ec + 0x664),param_1);
  return;
}

/* 10003acb  FUN_10003acb  (analyzer) */
void __cdecl FUN_10003acb(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x66c))(param_1);
  return;
}

/* 10003ae3  FUN_10003ae3  (analyzer) */
undefined4 FUN_10003ae3(void)

{
  undefined4 uVar1;
  
  uVar1 = (**(code **)(DAT_100063ec + 0x68c))();
  return uVar1;
}

/* 10003b06  FUN_10003b06  (analyzer) */
void __cdecl
FUN_10003b06(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_100063ec + 0x690))(param_1,param_2,param_3,param_4);
  return;
}

/* 10003b2b  FUN_10003b2b  (analyzer) */
void __cdecl FUN_10003b2b(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x6ac))(param_1);
  return;
}

/* 10003b43  FUN_10003b43  (analyzer) */
void FUN_10003b43(void)

{
  (**(code **)(DAT_100063ec + 0x6b0))();
  return;
}

/* 10003b53  FUN_10003b53  (analyzer) */
void __cdecl FUN_10003b53(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x6b4))(param_1);
  return;
}

/* 10003b6b  FUN_10003b6b  (analyzer) */
void FUN_10003b6b(void)

{
  (**(code **)(DAT_100063ec + 0x6b8))();
  return;
}

/* 10003b7b  FUN_10003b7b  (analyzer) */
void FUN_10003b7b(void)

{
  (**(code **)(DAT_100063ec + 0x6bc))();
  return;
}

/* 10003b8b  FUN_10003b8b  (analyzer) */
void FUN_10003b8b(void)

{
  (**(code **)(DAT_100063ec + 0x6c0))();
  return;
}

/* 10003b9b  FUN_10003b9b  (analyzer) */
void FUN_10003b9b(void)

{
  (**(code **)(DAT_100063ec + 0x6c4))();
  return;
}

/* 10003bab  FUN_10003bab  (analyzer) */
void FUN_10003bab(void)

{
  (**(code **)(DAT_100063ec + 0x6c8))();
  return;
}

/* 10003bbb  FUN_10003bbb  (analyzer) */
void __cdecl FUN_10003bbb(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0x6cc))(param_1,param_2);
  return;
}

/* 10003bd7  FUN_10003bd7  (analyzer) */
void __cdecl FUN_10003bd7(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0x6d0))(param_1,param_2);
  return;
}

/* 10003bf3  FUN_10003bf3  (analyzer) */
void __cdecl FUN_10003bf3(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x6d4))(param_1);
  return;
}

/* 10003c0b  FUN_10003c0b  (analyzer) */
void __cdecl
FUN_10003c0b(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 0x6d8))(param_1,param_2,param_3,param_4);
  return;
}

/* 10003c2f  FUN_10003c2f  (analyzer) */
void __cdecl FUN_10003c2f(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x6dc))(param_1);
  return;
}

/* 10003c47  FUN_10003c47  (analyzer) */
void __cdecl FUN_10003c47(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x6e0))(param_1);
  return;
}

/* 10003c5f  FUN_10003c5f  (analyzer) */
void __cdecl
FUN_10003c5f(undefined1 param_1,undefined1 param_2,undefined1 param_3,undefined1 param_4)

{
  (**(code **)(DAT_100063ec + 0x6e4))(param_1,param_2,param_3,param_4);
  return;
}

/* 10003c83  FUN_10003c83  (analyzer) */
void __cdecl FUN_10003c83(undefined2 param_1)

{
  (**(code **)(DAT_100063ec + 0x6e8))(param_1);
  return;
}

/* 10003c9c  FUN_10003c9c  (analyzer) */
void __cdecl FUN_10003c9c(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x6ec))(param_1);
  return;
}

/* 10003cb4  FUN_10003cb4  (analyzer) */
void FUN_10003cb4(void)

{
  (**(code **)(DAT_100063ec + 0x6f0))();
  return;
}

/* 10003cc4  FUN_10003cc4  (analyzer) */
void __cdecl FUN_10003cc4(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x6f4))(param_1);
  return;
}

/* 10003cdc  FUN_10003cdc  (analyzer) */
void FUN_10003cdc(void)

{
  (**(code **)(DAT_100063ec + 0x6f8))();
  return;
}

/* 10003cec  FUN_10003cec  (analyzer) */
void __cdecl FUN_10003cec(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x6fc))(param_1);
  return;
}

/* 10003d04  FUN_10003d04  (analyzer) */
void __cdecl FUN_10003d04(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x700))(param_1);
  return;
}

/* 10003d1c  FUN_10003d1c  (analyzer) */
void __cdecl FUN_10003d1c(undefined4 param_1,undefined4 param_2)

{
  (**(code **)(DAT_100063ec + 0x704))(param_1,param_2);
  return;
}

/* 10003d38  FUN_10003d38  (analyzer) */
void __cdecl
FUN_10003d38(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4)

{
  (**(code **)(DAT_100063ec + 0x7c8))(param_1,param_2,param_3,param_4);
  return;
}

/* 10003d5d  FUN_10003d5d  (analyzer) */
void __cdecl FUN_10003d5d(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x7cc))(param_1);
  return;
}

/* 10003d75  FUN_10003d75  (analyzer) */
void __cdecl
FUN_10003d75(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 2000))(param_1,param_2,param_3,param_4);
  return;
}

/* 10003d99  FUN_10003d99  (analyzer) */
void __cdecl
FUN_10003d99(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  (**(code **)(DAT_100063ec + 0x7d4))(param_1,param_2,param_3,param_4);
  return;
}

/* 10003dbd  FUN_10003dbd  (analyzer) */
void __cdecl FUN_10003dbd(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x7d8))(param_1);
  return;
}

/* 10003dd5  FUN_10003dd5  (analyzer) */
void __cdecl FUN_10003dd5(undefined4 param_1)

{
  (**(code **)(DAT_100063ec + 0x7dc))(param_1);
  return;
}

/* 10003ded  FUN_10003ded  (analyzer) */
void __cdecl FUN_10003ded(undefined4 param_1)

{
  (*DAT_10006538)(param_1);
  return;
}

/* 10003dff  FUN_10003dff  (analyzer) */
void __cdecl FUN_10003dff(undefined4 param_1)

{
  (*DAT_1000653c)(param_1);
  return;
}

/* 10003e11  FUN_10003e11  (analyzer) */
void __cdecl FUN_10003e11(undefined4 param_1)

{
  (*DAT_10006540)(param_1);
  return;
}

/* 10003e23  FUN_10003e23  (analyzer) */
void __cdecl FUN_10003e23(undefined4 param_1)

{
  (*DAT_10006544)(param_1);
  return;
}

/* 10003e35  FUN_10003e35  (analyzer) */
void __cdecl FUN_10003e35(undefined4 param_1)

{
  (*DAT_10006548)(param_1);
  return;
}

/* 10003e47  FUN_10003e47  (analyzer) */
void FUN_10003e47(void)

{
  (*DAT_1000654c)();
  return;
}

/* 10003e52  FUN_10003e52  (analyzer) */
void FUN_10003e52(void)

{
  (*DAT_10006550)();
  return;
}

/* 10003e5d  FUN_10003e5d  (analyzer) */
void FUN_10003e5d(void)

{
  (*DAT_10006554)();
  return;
}

/* 10003e68  FUN_10003e68  (analyzer) */
void FUN_10003e68(void)

{
  (*DAT_10006558)();
  return;
}

/* 10003e73  FUN_10003e73  (analyzer) */
void FUN_10003e73(void)

{
  (*DAT_1000655c)();
  return;
}

/* 10003e7e  FUN_10003e7e  (analyzer) */
void FUN_10003e7e(void)

{
  (*DAT_10006560)();
  return;
}

/* 10003e89  FUN_10003e89  (analyzer) */
void FUN_10003e89(void)

{
  (*DAT_10006564)();
  return;
}

/* 10003e94  FUN_10003e94  (analyzer) */
void FUN_10003e94(void)

{
  (*DAT_10006568)();
  return;
}

/* 10003e9f  FUN_10003e9f  (analyzer) */
void FUN_10003e9f(void)

{
  (*DAT_1000656c)();
  return;
}

/* 10003eaa  FUN_10003eaa  (analyzer) */
void FUN_10003eaa(void)

{
  (*DAT_10006570)();
  return;
}

/* 10003eb5  FUN_10003eb5  (analyzer) */
void FUN_10003eb5(void)

{
  (*DAT_10006574)();
  return;
}

/* 10003ec0  FUN_10003ec0  (analyzer) */
void FUN_10003ec0(void)

{
  (*DAT_10006578)();
  return;
}

/* 10003ecb  FUN_10003ecb  (analyzer) */
void FUN_10003ecb(void)

{
  (*DAT_1000657c)();
  return;
}

/* 10003ed6  FUN_10003ed6  (analyzer) */
void FUN_10003ed6(void)

{
  (*DAT_10006580)();
  return;
}

/* 10003ee1  FUN_10003ee1  (analyzer) */
void FUN_10003ee1(void)

{
  (*DAT_10006584)();
  return;
}

/* 10003eec  FUN_10003eec  (analyzer) */
void FUN_10003eec(void)

{
  (*DAT_10006588)();
  return;
}

/* 10003ef7  FUN_10003ef7  (analyzer) */
void FUN_10003ef7(void)

{
  (*DAT_1000658c)();
  return;
}

/* 10003f02  FUN_10003f02  (analyzer) */
void FUN_10003f02(void)

{
  (*DAT_10006590)();
  return;
}

/* 10003f0d  FUN_10003f0d  (analyzer) */
void __cdecl FUN_10003f0d(undefined2 param_1)

{
  (*DAT_10006cc4)(param_1);
  return;
}

/* 10003f20  FUN_10003f20  (analyzer) */
undefined2 FUN_10003f20(void)

{
  int iVar1;
  HRESULT HVar2;
  char local_6c [100];
  undefined2 local_8;
  
  local_8 = 0xffff;
  iVar1 = FUN_100042d0(**(int **)(DAT_100063ec + 0x1fc));
  if (iVar1 == 0) {
    sprintf(local_6c,s__s_must_be_loaded_in_your_Prefer_1000616c,s_dshow_dev_10006040);
    iVar1 = toupper((int)local_6c[0]);
    local_6c[0] = (char)iVar1;
    MessageBoxA((HWND)**(undefined4 **)(DAT_100063ec + 0x7bc),local_6c,s_Direct_Show_10006030,1);
    local_8 = 0;
  }
  else {
    iVar1 = FUN_100042d0(**(int **)(DAT_100063ec + 0x1d0));
    if (iVar1 == 0) {
      HVar2 = CoInitialize((LPVOID)0x0);
      if (-1 < HVar2) {
        DAT_100063cc = RegisterSclExtension((byte *)s_dsopen_10006050,dsopen);
        DAT_100063d8 = RegisterSclExtension((byte *)s_dsclose_10006070,dsclose);
        DAT_100063d0 = RegisterSclExtension((byte *)s_dsplay_10006090,dsplay);
        DAT_100063c8 = RegisterSclExtension((byte *)s_dspause_100060b0,dspause);
        DAT_100063dc = RegisterSclExtension((byte *)s_dsstop_100060d0,dsstop);
        DAT_100063c4 = RegisterSclExtension((byte *)s_dserror_100060f0,dserror);
        DAT_100063e4 = RegisterSclExtension((byte *)s_dsmodvol_10006110,dsmodvol);
        DAT_100063e0 = RegisterSclExtension((byte *)s_dsmodpan_10006130,dsmodpan);
        DAT_100063d4 = RegisterSclExtension((byte *)s_dsquery_10006150,dsquery);
        if ((((((DAT_100063cc < 0) || (DAT_100063d8 < 0)) || (DAT_100063d0 < 0)) ||
             ((DAT_100063c8 < 0 || (DAT_100063dc < 0)))) ||
            ((DAT_100063c4 < 0 || ((DAT_100063e4 < 0 || (DAT_100063e0 < 0)))))) ||
           (DAT_100063d4 < 0)) {
          CoUninitialize();
          if (DAT_100063cc < 0) {
            FUN_10003481(DAT_100063cc);
          }
          if (DAT_100063d8 < 0) {
            FUN_10003481(DAT_100063d8);
          }
          if (DAT_100063d0 < 0) {
            FUN_10003481(DAT_100063d0);
          }
          if (DAT_100063c8 < 0) {
            FUN_10003481(DAT_100063c8);
          }
          if (DAT_100063dc < 0) {
            FUN_10003481(DAT_100063dc);
          }
          if (DAT_100063c4 < 0) {
            FUN_10003481(DAT_100063c4);
          }
          if (DAT_100063e4 < 0) {
            FUN_10003481(DAT_100063e4);
          }
          if (DAT_100063e0 < 0) {
            FUN_10003481(DAT_100063e0);
          }
          if (DAT_100063d4 < 0) {
            FUN_10003481(DAT_100063d4);
          }
        }
        else {
          *(code **)(DAT_100063ec + 0x16c) = FUN_100026df;
          *(code **)(DAT_100063ec + 0x154) = FUN_100028c8;
          *(code **)(DAT_100063ec + 400) = FUN_1000290e;
          *(code **)(DAT_100063ec + 0x170) = FUN_1000291d;
          *(code **)(DAT_100063ec + 0x150) = FUN_100028b9;
          DAT_100063b8 = *(undefined4 *)
                          (*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                                   **(short **)(DAT_100063ec + 0x304) * 4) + 0x10);
          *(code **)(*(int *)(*(int *)(DAT_100063ec + 0x2b8) + 0x180 +
                             **(short **)(DAT_100063ec + 0x304) * 4) + 0x10) = FUN_10002a3f;
          local_8 = 0;
        }
      }
    }
    else {
      local_8 = 0xffff;
    }
  }
  return local_8;
}

/* 100042d0  FUN_100042d0  (analyzer) */
undefined4 __cdecl FUN_100042d0(int param_1)

{
  size_t sVar1;
  int iVar2;
  short *local_10;
  short *local_8;
  
  if (param_1 != 0) {
    for (local_8 = (short *)(param_1 + 0x100); *local_8 != -1;
        local_8 = (short *)((int)local_8 + (int)local_8[1])) {
      if (*local_8 == 0x20) {
        sVar1 = strlen((char *)(local_8 + 2));
        for (local_10 = (short *)((int)local_8 + sVar1 + 3); local_8 + 2 < local_10;
            local_10 = (short *)((int)local_10 + -1)) {
          if (((char)*local_10 == '\\') || ((char)*local_10 == ':')) {
            local_10 = (short *)((int)local_10 + 1);
            break;
          }
        }
        iVar2 = _stricmp((char *)local_10,s_dshow_dev_10006040);
        if (iVar2 == 0) {
          return 1;
        }
      }
    }
  }
  return 0;
}

/* 100043a9  FUN_100043a9  (analyzer) */
int FUN_100043a9(void)

{
  ushort extraout_var;
  
  FUN_10002819();
  CoUninitialize();
  FUN_10003481(DAT_100063cc);
  FUN_10003481(DAT_100063d8);
  FUN_10003481(DAT_100063d0);
  FUN_10003481(DAT_100063c8);
  FUN_10003481(DAT_100063dc);
  FUN_10003481(DAT_100063c4);
  FUN_10003481(DAT_100063e4);
  FUN_10003481(DAT_100063e0);
  FUN_10003481(DAT_100063d4);
  return (uint)extraout_var << 0x10;
}

/* 10004454  memset  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004460  ftol  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004470  FUN_10004470  (analyzer) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_10004470(undefined4 param_1,int param_2)

{
  undefined4 *_Memory;
  undefined4 *puVar1;
  
  if (param_2 == 0) {
    if (DAT_100063e8 < 1) {
      return 0;
    }
    DAT_100063e8 = DAT_100063e8 + -1;
  }
  _DAT_10006cc8 = *(undefined4 *)_adjust_fdiv_exref;
  if (param_2 == 1) {
    DAT_10006cd0 = malloc(0x80);
    if (DAT_10006cd0 == (undefined4 *)0x0) {
      return 0;
    }
    *DAT_10006cd0 = 0;
    DAT_10006ccc = DAT_10006cd0;
    initterm(&DAT_10006000,&DAT_10006004);
    DAT_100063e8 = DAT_100063e8 + 1;
    return 1;
  }
  if ((param_2 == 0) && (DAT_10006cd0 != (undefined4 *)0x0)) {
    puVar1 = DAT_10006ccc + -1;
    _Memory = DAT_10006cd0;
    if (DAT_10006cd0 <= puVar1) {
      do {
        if ((code *)*puVar1 != (code *)0x0) {
          (*(code *)*puVar1)();
          _Memory = DAT_10006cd0;
        }
        puVar1 = puVar1 + -1;
      } while (_Memory <= puVar1);
    }
    free(_Memory);
    DAT_10006cd0 = (undefined4 *)0x0;
  }
  return 1;
}

/* 10004540  strlen  (analyzer) */
/* Forwarding thunk. See assembly. */

/* 10004546  initterm  (analyzer) */
/* Forwarding thunk. See assembly. */
