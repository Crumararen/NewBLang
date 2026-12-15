/* Shared i386 C interfaces. Keep signatures outside B's variable model. */
typedef struct Proto {
    char *id,*sig;
    int count,variadic,first;
    struct Proto *next;
} Proto;
static Proto *interfaces;

static Proto *prototype(char *id)
{
    Proto *p;
    for(p=interfaces;p;p=p->next)
        if(!strcmp(id,p->id)) return p;
    return NULL;
}
static int ceq(Words *w,int i,const char *s)
{
    return i<w->len&&!strcmp(w->v[i],s);
}
static int cqual(char *s)
{
    return !strcmp(s,"const")||!strcmp(s,"volatile")||!strcmp(s,"restrict");
}
/* Return the ABI class of a single declarator, consuming its name. */
static char ctypeword(Words *w,int *idx,char **id)
{
    int i=*idx,sign=0,base=0,lng=0,ptr=0;
    char *s;
    *id=NULL;
    for(;i<w->len;i++){
        s=w->v[i];
        if(cqual(s)) continue;
        if(!strcmp(s,"signed")||!strcmp(s,"unsigned")){
            if(sign) fail("duplicate sign specifier");
            sign=*s=='u'?2:1;
        }else if(!strcmp(s,"long")){
            if(lng++) fail("64-bit values require a wrapper");
        }else if(!strcmp(s,"int")||!strcmp(s,"void")||!strcmp(s,"char")||
                 !strcmp(s,"short")||!strcmp(s,"float")||!strcmp(s,"double")){
            if(base) fail("unsupported C type");
            base=*s;
        }else if(!strcmp(s,"struct")){
            if(base||++i>=w->len||!id0(*w->v[i])) fail("expected struct tag");
            base='t';
        }else break;
    }
    if(!base&&!sign&&!lng) fail("unsupported C type or missing prototype");
    while(i<w->len&&(ceq(w,i,"*")||cqual(w->v[i]))){
        if(ceq(w,i,"*")) ptr++;
        i++;
    }
    if(ceq(w,i,"__cdecl")) i++;
    if(i<w->len&&id0(*w->v[i])) *id=w->v[i++];
    *idx=i;
    if(ptr) return 'p';
    if(base=='v'&&!lng&&!sign) return 'v';
    if(base&&base!='i') fail("C value requires a word-sized wrapper");
    return sign==2?'u':'i';
}
static void register_proto(char *id,char *sig,int var)
{
    Proto *p;
    int count=(int)strlen(sig)-1;
    p=prototype(id);
    if(p){
        if(strcmp(sig,p->sig)||p->variadic!=var) fail("conflicting C signatures");
        return;
    }
    p=allocate(sizeof *p);
    p->first=n;p->id=id;p->count=count;p->variadic=var;
    p->sig=allocate(count+2);strcpy(p->sig,sig);
    p->next=interfaces;interfaces=p;
}
#include "lib.h"
static void declaration(Words *w)
{
    char sig[132],*id,*arg;
    int i=0,count=0,var=0;
    if(ceq(w,i,"extern")) i++;
    if(ceq(w,i,"__cdecl")) i++;
    sig[0]=ctypeword(w,&i,&id);
    if(!id||strlen(id)>63||!strncmp(id,"__b",3)||!ceq(w,i++,"("))
        fail("expected C function prototype");
    if(ceq(w,i,"void")&&ceq(w,i+1,")")) i++;
    else for(;;){
        if(count&&ceq(w,i,".")&&ceq(w,i+1,".")&&ceq(w,i+2,".")){
            var=1;i+=3;break;
        }
        if(count>=128) fail("too many C parameters");
        sig[++count]=ctypeword(w,&i,&arg);
        if(sig[count]=='v') fail("use (void) for zero arguments");
        if(!ceq(w,i,",")) break;
        i++;
    }
    if(!ceq(w,i++,")")||i!=w->len) fail("unsupported C declarator");
    sig[count+1]=0;
    register_proto(id,sig,var);
}
static void checkcall(char *id,int count,int definition)
{
    Proto *p=prototype(id);
    if(!p){
        if(!definition) fail("undeclared external function");
        return;
    }
    if(definition&&p->variadic) fail("B32 cannot implement variadic functions");
    if(count<p->count||(!p->variadic&&count!=p->count))
        fail("argument count disagrees with C header");
}
