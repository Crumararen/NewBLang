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
typedef struct CType {
    char *id;
    char kind;
    struct CType *next;
} CType;

static CType *ctypes;

static CType *ctype(char *id)
{
    CType *t;

    for(t=ctypes;t;t=t->next)
        if(!strcmp(id,t->id))
            return t;

    return NULL;
}

static void register_ctype(char *id,char kind)
{
    CType *t=ctype(id);

    if(t){
        if(t->kind!=kind)
            fail("conflicting C typedefs");
        return;
    }

    t=allocate(sizeof *t);
    t->id=id;
    t->kind=kind;
    t->next=ctypes;
    ctypes=t;
}

struct stat;
struct rtcdate;

static int ceq(Words *w,int i,const char *s)
{
    return i<w->len&&!strcmp(w->v[i],s);
}
static int cqual(char *s)
{
    return !strcmp(s,"const")||!strcmp(s,"volatile")||!strcmp(s,"restrict");
}
static char ctypebase(int base,int sign)
{
    if(base=='v'&&!sign)
        return 'v';

    if(base=='i'||base=='s'||base=='c')
        return sign==2?'u':'i';

    if(base)
        fail("C value requires a word-sized wrapper");

    return sign==2?'u':'i';
}
static char ctypeword(Words *w,int *idx,char **id)
{
    int i=*idx,sign=0,base=0,lng=0,ptr=0;
    char *s;
    CType *t;

    *id=NULL;

    /* Check for typedefs and resolve before looking for builtins */
    if(i<w->len&&(t=ctype(w->v[i]))!=NULL){
        base=t->kind;
        i++;
        while(i<w->len&&(ceq(w,i,"*")||cqual(w->v[i]))){
            if(ceq(w,i,"*")) ptr++;
            i++;
        }
        if(ceq(w,i,"__cdecl")) i++;
        if(i<w->len&&id0(*w->v[i]))
            *id=w->v[i++];
        *idx=i;
        if(ptr) return 'p';
        return base;
    }

    for(;i<w->len;i++){
        s=w->v[i];

        if(cqual(s)) continue;

        if(!strcmp(s,"signed")||!strcmp(s,"unsigned")){
            if(sign) fail("duplicate sign specifier");
            sign=*s=='u'?2:1;
        }else if(!strcmp(s,"long")){
            if(lng++) fail("64-bit values require a wrapper");
        }else if(!strcmp(s,"int")){
            if(base) fail("unsupported C type");
            base='i';
        }else if(!strcmp(s,"void")){
            if(base) fail("unsupported C type");
            base='v';
        }else if(!strcmp(s,"char")){
            if(base) fail("unsupported C type");
            base='c';
        }else if(!strcmp(s,"short")){
            if(base) fail("unsupported C type");
            base='s';
        }else if(!strcmp(s,"float")||!strcmp(s,"double")){
            if(base) fail("unsupported C type");
            base=*s;
        }else if(!strcmp(s,"struct")){
            if(base||++i>=w->len||!id0(*w->v[i]))
                fail("expected struct tag");
            base='t';
        }else break;
    }

    if(!base&&!sign&&!lng)
        fail("unsupported C type or missing prototype");

    while(i<w->len&&(ceq(w,i,"*")||cqual(w->v[i]))){
        if(ceq(w,i,"*")) ptr++;
        i++;
    }

    if(ceq(w,i,"__cdecl")) i++;

    if(i<w->len&&id0(*w->v[i]))
        *id=w->v[i++];

    *idx=i;

    if(ptr) return 'p';
    return ctypebase(base,sign);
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
static void cattribute(Words *w,int *idx)
{
    int i=*idx;

    if(!ceq(w,i,"__attribute__"))
        return;

    i++;

    if(!ceq(w,i++,"(") || !ceq(w,i++,"("))
        fail("unsupported C attribute");

    if(i>=w->len || !id0(*w->v[i]))
        fail("unsupported C attribute");

    i++;

    if(!ceq(w,i++,")") || !ceq(w,i++,")"))
        fail("unsupported C attribute");

    *idx=i;
}
#include "lib.h"
static void typedef_declaration(Words *w)
{
    char *id;
    char kind;
    int i=1;

    kind=ctypeword(w,&i,&id);

    if(!id||i!=w->len)
        fail("expected C typedef");

    register_ctype(id,kind);
}
static void declaration(Words *w)
{
    char sig[132],*id,*arg;
    int i=0,count=0,var=0;
    if(ceq(w,i,"struct") &&
        i+2==w->len &&
        id0(*w->v[i+1]))
        return;
    if(ceq(w,i,"typedef"))      {
        typedef_declaration(w)  ;
        return;                 }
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
    if(ceq(w,i,"struct")){
        i++;
        if(i>=w->len || !id0(*w->v[i])) fail("expected struct tag");
        i++; if(i==w->len) return;
    }
    if(!ceq(w,i++,")"))
    fail("unsupported C declarator");
    cattribute(w,&i);
    if(i!=w->len)
        fail("unsupported C declarator");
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
