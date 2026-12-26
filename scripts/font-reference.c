// Optional Win32 reference. Copy the disc font to C:\local\Horatiom.ttf first.
#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdint.h>
#define W 48
#define H 48

int main(void){
    int ok=AddFontResourceExA("C:\\local\\Horatiom.ttf",FR_PRIVATE,0);
    if(!ok)return 1;
    HDC dc=CreateCompatibleDC(NULL);
    BITMAPINFO bi={0};
    bi.bmiHeader.biSize=sizeof(BITMAPINFOHEADER);
    bi.bmiHeader.biWidth=W;
    bi.bmiHeader.biHeight=-H;
    bi.bmiHeader.biPlanes=1;
    bi.bmiHeader.biBitCount=32;
    uint32_t *bits=0;
    HBITMAP bm=CreateDIBSection(dc,&bi,DIB_RGB_COLORS,(void**)&bits,NULL,0);
    if(!bm||!dc||!bits)return 2;
    SelectObject(dc,bm);
    SetBkMode(dc,TRANSPARENT);
    FILE *out=fopen("C:\\local\\forms.bin","wb");
    if(!out)return 3;
    unsigned char data[H*W];
    int sizes[]={11,18,19,21,24,26,29};
    TEXTMETRICA tm;
    for(unsigned size=0;size<sizeof(sizes)/sizeof(*sizes);size++){
        for(int bold=0;bold<=1;bold++){
            HFONT face=CreateFontA(-sizes[size],0,0,0,bold?FW_BOLD:FW_NORMAL,0,0,0,ANSI_CHARSET,OUT_DEFAULT_PRECIS,CLIP_DEFAULT_PRECIS,DEFAULT_QUALITY,DEFAULT_PITCH,"HoratioDMed");
            HGDIOBJ old=SelectObject(dc,face);
            GetTextMetricsA(dc,&tm);
            int m[]={tm.tmHeight,tm.tmAscent,tm.tmDescent,tm.tmInternalLeading,tm.tmExternalLeading,tm.tmOverhang};
            fwrite(m,4,6,out);
            SetTextColor(dc,RGB(255,255,255));
            for(int c=32;c<=128;c++){
                char ch=(char)(c==128?176:c);
                SIZE sz;
                GetTextExtentPoint32A(dc,&ch,1,&sz);
                fwrite(&sz,sizeof(SIZE),1,out);
                memset(bits,0,W*H*4);
                TextOutA(dc,5,4,&ch,1);
                GdiFlush();
                for(int i=0;i<W*H;i++)data[i]=bits[i]&255;
                fwrite(data,1,W*H,out);
            }
            SelectObject(dc,old);
            DeleteObject(face);
        }
    }
    HFONT face=CreateFontA(-29,0,0,0,FW_NORMAL,0,0,0,ANSI_CHARSET,0,0,DEFAULT_QUALITY,0,"HoratioDMed");
    SelectObject(dc,face);
    SetTextColor(dc,RGB(255,255,255));
    memset(bits,0,W*H*4);
    TextOutA(dc,0,0,"Ax",2);
    GdiFlush();
    for(int i=0;i<W*H;i++)data[i]=bits[i]&255;
    fwrite(data,1,W*H,out);
    int colours[]={0,48,153,255,128,49,156,131};
    for(int c=0;c<8;c++){
        int value=colours[c];
        SetTextColor(dc,RGB(value,value,value));
        for(int p=0;p<256;p++){
            memset(bits,p,W*H*4);
            TextOutA(dc,0,0,"Ax",2);
            GdiFlush();
            for(int i=0;i<W*H;i++)data[i]=bits[i]&255;
            fwrite(data,1,W*H,out);
        }
    }
    fclose(out);
    return 0;
}
