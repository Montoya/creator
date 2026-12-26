// Optional Win32 reference for DemoShield's MoveToEx / LineTo / Polygon.
// Generate arrows.dat with scripts/lesson-check.mjs --export.
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#define N 256

int main(void){
    FILE *in=fopen("C:\\local\\arrows.dat","rb");
    FILE *out=fopen("C:\\local\\arrows.bin","wb");
    if(!in||!out)return 1;
    HDC dc=CreateCompatibleDC(NULL);
    BITMAPINFO bi={0};
    bi.bmiHeader.biSize=sizeof(BITMAPINFOHEADER);
    bi.bmiHeader.biWidth=N;
    bi.bmiHeader.biHeight=-N;
    bi.bmiHeader.biPlanes=1;
    bi.bmiHeader.biBitCount=32;
    uint32_t *pixels=0;
    HBITMAP bm=CreateDIBSection(dc,&bi,DIB_RGB_COLORS,(void**)&pixels,NULL,0);
    if(!bm||!dc||!pixels)return 2;
    SelectObject(dc,bm);
    SelectObject(dc,CreateSolidBrush(RGB(255,255,255)));
    HPEN line=CreatePen(PS_SOLID,2,RGB(255,0,0));
    HPEN edge=CreatePen(PS_SOLID,1,RGB(255,0,0));
    POINT p[7];
    unsigned char data[N*N];
    while(fread(p,sizeof(p),1,in)){
        int w=p[0].x,h=p[0].y;
        if(w<=0||h<=0||w>N||h>N)return 3;
        memset(pixels,0,N*N*4);
        SelectObject(dc,line);
        MoveToEx(dc,p[1].x,p[1].y,NULL);
        LineTo(dc,p[2].x,p[2].y);
        SelectObject(dc,edge);
        Polygon(dc,p+3,4);
        GdiFlush();
        for(int y=0;y<h;y++)for(int x=0;x<w;x++){
            uint32_t c=pixels[y*N+x]&0xffffff;
            data[y*w+x]=c==0?0:c==0xff0000?1:2;
        }
        fwrite(data,1,w*h,out);
    }
    fclose(in);
    fclose(out);
    puts("Creator lesson arrows complete");
    return 0;
}
