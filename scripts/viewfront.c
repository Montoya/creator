// BoxedWine keeps the disabled full-screen background above frmViz,
// even after the game calls SetFocus (Creator.exe 00599a3b, 005d161d).
// Use this small companion only in the isolated comparison guest.
// Move the focused viewer above that form without changing its bounds.
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <string.h>

static HWND background, viewer;
static BOOL CALLBACK locate(HWND window, LPARAM unused) {
    if (!IsWindowVisible(window)) return TRUE;
    char kind[48] = {0}, title[48] = {0};
    GetClassNameA(window, kind, sizeof(kind));
    if (strcmp(kind, "ThunderRT5Form")) return TRUE;
    RECT rect;
    GetWindowRect(window, &rect);
    int width = GetSystemMetrics(SM_CXSCREEN);
    if (rect.top || rect.right != width) return TRUE;
    GetWindowTextA(window, title, sizeof(title));
    // EnumWindows visits the topmost window first.
    if (!strcmp(title, "Creator") && rect.left == (width == 800 ? 273 : 350)) {
        viewer = window;
        return FALSE;
    }
    if (!background && !IsWindowEnabled(window) && !strcmp(title, "LEGO Creator") &&
        !rect.left && rect.bottom == width * 3 / 4) background = window;
    return TRUE;
}

int main(void) {
    for (int i=0; i<2200; i++) {
        Sleep(300);
        viewer = background = NULL;
        EnumWindows(locate, 0);
        if (!viewer || !background || GetForegroundWindow() != viewer) continue;
        DWORD a=0, b=0;
        GetWindowThreadProcessId(viewer, &a);
        GetWindowThreadProcessId(background, &b);
        if (a && a == b) {
            BOOL ok = SetWindowPos(viewer, HWND_TOP, 0, 0, 0, 0,
                                   SWP_NOACTIVATE | SWP_NOMOVE | SWP_NOSIZE);
            printf("Focused Creator viewer brought to front: %d\n", ok);
            fflush(stdout);
        }
    }
    return 0;
}
