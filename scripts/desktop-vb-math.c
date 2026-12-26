// Independent VB5 test for Set_detonators, using the CD's slider control
// to load its runtime. The game and its save data are never opened.
#define WIN32_LEAN_AND_MEAN
#define COBJMACROS
#include <windows.h>
#include <objbase.h>
#include <oleauto.h>
#include <stdio.h>
typedef VARIANT *(WINAPI *binary_fn)(VARIANT *,VARIANT *,VARIANT *);
typedef short (WINAPI *bool_fn)(VARIANT *);
typedef double (WINAPI *val_fn)(BSTR);
static unsigned int status(void){
    unsigned short s;
    __asm__ volatile("fnstsw %0":"=a"(s)::"memory");
    return s & 13;
}
static void reset(void){__asm__ volatile("fnclex":::"memory");}

// In VB5, the status check is made after the expression. Verify
// whether a previous, masked exception is still visible there.
static void control(void){
    // Create a masked divide-by-zero in this process only. Discard
    // its value. The exception flags stay set until the next reset.
    reset();
    __asm__ volatile("fld1; fldz; fdivrp; fstp %%st(0)":::"st","memory");
}

static int checks(val_fn val){
    BSTR tag=SysAllocString(L"100");
    int ok=1;
    for(int previous=0; previous<2; previous++){
        reset();
        if(previous)control();
        unsigned int before=status();
        volatile double next=val(tag)-1.;
        unsigned int after=status();
        reset();
        volatile float width=800,scale=1024,twips=15;
        if(previous)control();
        volatile float edge=width/scale*1000*twips/15;
        unsigned int click=status();
        reset();
        printf("prior %u, decrement %u, Build switch %u, values %d %d\n",
            before,after,click,(int)next,(int)(edge*4));
        if(before!=4*previous || after!=before || click!=before || next!=99 || edge!=781.25f)ok=0;
    }
    SysFreeString(tag);
    return ok;
}

int main(void){
    CLSID id;
    IUnknown *slider=NULL;
    HRESULT hr=OleInitialize(NULL);
    if(FAILED(hr))return 10;
    hr=CLSIDFromProgID(L"LegoSlider.YellowPercentSlider",&id);
    if(FAILED(hr))return 11;
    hr=CoCreateInstance(&id,NULL,CLSCTX_INPROC_SERVER,&IID_IUnknown,(void**)&slider);
    printf("Slider %08lx flags %u\n",hr,status());fflush(stdout);
    if(FAILED(hr))return 12;
    HMODULE vb=GetModuleHandleA("MSVBVM50.DLL");
    if(!vb)return 13;
    binary_fn power=(binary_fn)GetProcAddress(vb,"__vbaVarPow");
    binary_fn subtract=(binary_fn)GetProcAddress(vb,"__vbaVarSub");
    binary_fn band=(binary_fn)GetProcAddress(vb,"__vbaVarAnd");
    bool_fn test=(bool_fn)GetProcAddress(vb,"__vbaBoolVarNull");
    val_fn val=(val_fn)GetProcAddress(vb,"rtcR8ValFromBstr");
    if(!power||!subtract||!band||!test||!val)return 14;
    VARIANT row={0},one={0},two={0},mask={0},exp={0},bit={0},result={0};
    row.vt=one.vt=two.vt=mask.vt=VT_I2;
    one.iVal=1;two.iVal=2;
    int count=0;
    // 005DB6FC..005DB719 supply right before left to the VB helpers.
    // Preserve the exact VT_I2 inputs and returned variant types.
    for(int i=0;i<256;i++){
        WCHAR buf[16];wsprintfW(buf,L"%d",i);
        BSTR tag=SysAllocString(buf);
        reset();
        volatile double v=val(tag);
        unsigned int text=status();
        mask.iVal=(short)v;
        if(text||mask.iVal!=i){printf("Val %d flags %u\n",i,text);return 20;}
        SysFreeString(tag);
        for(int j=1;j<=8;j++){
            row.iVal=j;
            reset();
            subtract(&exp,&one,&row);
            unsigned int sub=status();
            power(&bit,&exp,&two);
            unsigned int pow=status();
            band(&result,&bit,&mask);
            unsigned int both=status();
            int yes=!!test(&result);
            unsigned int end=status();
            if((sub|pow|both|end)||yes!=!!(i&(1<<(j-1)))){
                printf("mask %d row %d result %d flags %u %u %u %u\n",i,j,yes,sub,pow,both,end);
                fflush(stdout);return 21;
            }
            count++;
        }
    }
    printf("Passed %d VB5 row tests\n",count);fflush(stdout);
    for(int i=100;i>0;i--){
        WCHAR buf[16];wsprintfW(buf,L"%d",i);
        BSTR tag=SysAllocString(buf);
        reset();
        volatile double next=val(tag)-1.;
        unsigned int flags=status();
        if(flags||(int)next!=i-1){printf("Countdown %d flags %u\n",i,flags);return 22;}
        SysFreeString(tag);
    }
    printf("Passed 100 VB5 timer decrements\n");
    int ok=checks(val);
    IUnknown_Release(slider);
    OleUninitialize();
    return ok?0:23;
}
