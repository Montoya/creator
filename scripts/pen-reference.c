// Optional Win32 test. Run in the isolated comparison guest with C:\local present.
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>

int main(void){
    HDC dc=CreateCompatibleDC(NULL);
    BITMAPINFO bi={0};
    bi.bmiHeader.biSize=sizeof(BITMAPINFOHEADER);
    bi.bmiHeader.biWidth=96;
    bi.bmiHeader.biHeight=-96;
    bi.bmiHeader.biPlanes=1;
    bi.bmiHeader.biBitCount=32;
    uint32_t *bits=0;
    HBITMAP bm=CreateDIBSection(dc,&bi,DIB_RGB_COLORS,(void**)&bits,NULL,0);
    if(!bm||!dc||!bits)return 1;
    SelectObject(dc,bm);
    SelectObject(dc,CreatePen(PS_SOLID,2,RGB(64,64,64)));
    FILE *f=fopen("C:\\local\\lines.bin","wb");
    if(!f)return 2;
    unsigned char data[96*96/8]={0};
    for(int dx=-39;dx<=39;dx++)for(int dy=-39;dy<=39;dy++){
        memset(bits,0,96*96*4);
        MoveToEx(dc,48,48,NULL);
        LineTo(dc,48+dx,48+dy);
        GdiFlush();
        for(int i=0;i<96*96;i+=8){
            int r=0;
            for(int j=7;j>=0;j--)r=(r<<1)|(bits[i+j]!=0);
            data[i/8]=r;
        }
        fwrite(data,sizeof(data),1,f);
    }
    fclose(f);
    puts("Creator line test complete");
    return 0;
}
