/* Shared symbol table and NASM i386 emitter */
#define LIMIT 2048
enum { RESERVE=8, FULL=1, DOUBLE=2, FOURTH=4, FUNC=5, EXT=6, LOCAL=7 };
typedef struct {char *id; int kind,off; unsigned long words;} Sym;
static Sym global[LIMIT],local[128];
static int ng,nl,serial,depth;
static FILE *out;
static unsigned long softwords=4096UL;
static char *prefix="the_great_";
static void emit(const char *fmt,...)
{
    va_list ap;
    va_start(ap,fmt);
    if(vfprintf(out,fmt,ap)<0) fail("output error");
    va_end(ap);
}
static Sym *find(char *s)
{
    int i;
    for(i=nl-1;i>=0;i--) if(!strcmp(local[i].id,s)) return local+i;
    for(i=0;i<ng;i++) if(!strcmp(global[i].id,s)) return global+i;
    return NULL;
}
static Sym *define(char *s,int kind,int off)
{
    Sym *v;
    if(find(s)||(kind==LOCAL&&prototype(s))) fail("duplicate name");
    if(kind==LOCAL){
        if(nl>=128) fail("too many parameters or locals");
        v=local+nl++;
    }else{
        if(ng>=LIMIT) fail("symbol limit");
        v=global+ng++;
    }
    v->id=s; v->kind=kind; v->off=off;
    return v;
}
static int label(void){return ++serial;}
static void mark(int a){emit("__b%d:\n",a);}
static void jump(const char *op,int a){emit("    %s __b%d\n",op,a);}
static void push(void){emit("    push eax\n");depth++;}
static void pop(const char *r){emit("    pop %s\n",r);depth--;}
static void address(Sym *v)
{
    if(v->kind==LOCAL) emit("    lea eax,[ebp%+d]\n",v->off);
    else emit("    mov eax,$%s%s\n",prefix,v->id);
}
static void beginfn(char *id)
{
    depth=0;
    emit("section .text\nglobal $%s%s\n$%s%s:\n",prefix,id,prefix,id);
    emit("    push ebp\n    mov ebp,esp\n    sub esp,24\n    and esp,-16\n");
}
static void endfn(void){emit("    leave\n    ret\n");}
static void callfn(char *id,int count)
{
    int i;
    /* Values already pushed left to right. Reverse in place.
       Padding is reserved before evaluation by the parser. */
    for(i=0;i<count/2;i++)
        emit("    mov eax,[esp+%d]\n    xchg eax,[esp+%d]\n"
             "    mov [esp+%d],eax\n",4*i,4*(count-i-1),4*i);
    emit("    call $%s%s\n",prefix,id);
}
static void dataop(int drop,int remove)
{
    if(!softwords) fail("soft stack disabled in this object");
    emit("    mov ecx,[__bsp]\n");
    if(drop)
        emit("    cmp ecx,%lu\n    jae __bfault\n"
             "    mov [__bstack+ecx*4],eax\n    inc dword [__bsp]\n",softwords);
    else{
        emit("    test ecx,ecx\n    jz __bfault\n"
             "    mov eax,[__bstack+ecx*4-4]\n");
        if(remove) emit("    dec dword [__bsp]\n");
    }
}
static void header(void)
{
    if(!softwords){emit("bits 32\nsection .text\n__bfault:\n    int 3\n    jmp __bfault\n");return;}
    emit("bits 32\nsection .bss\nalignb 4\n__bsp: resd 1\n"
         "__bstack: resd %lu\nsection .text\n__bfault:\n    int 3\n    jmp __bfault\n",softwords);
}
