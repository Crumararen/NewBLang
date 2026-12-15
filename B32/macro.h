/* B32 token macros. Spelling storage lives until compiler exit. */
typedef struct {char **v; int len,cap;} Words;
typedef struct Macro {
    char *id;
    int function,busy;
    Words params,body;
    struct Macro *next;
} Macro;
static Macro *macros;
static int work;
static void *allocate(size_t bytes)
{
    void *p=calloc(1,bytes);
    if(!p) fail("out of memory");
    return p;
}
static void append(Words *w,char *s)
{
    if(++work>262144) fail("macro expansion too large");
    if(w->cap==w->len){
        w->cap=w->cap?2*w->cap:8;
        w->v=realloc(w->v,sizeof(char *)*w->cap);
        if(!w->v) fail("out of memory");
    }
    w->v[w->len++]=s;
}
static Macro *lookup(char *s)
{
    Macro *m;
    for(m=macros;m;m=m->next) if(!strcmp(m->id,s)) return m;
    return NULL;
}
static int param(Macro *m,char *s)
{
    int j;
    for(j=0;j<m->params.len;j++) if(!strcmp(m->params.v[j],s)) return j;
    return -1;
}
static void newmacro(Words w,int function)
{
    int i=1;
    Macro *m=allocate(sizeof *m);
    if(!w.len||!id0(*w.v[0])) fail("macro name expected");
    m->id=w.v[0];
    if(!strcmp(m->id,"WORDSIZE")||!strcmp(m->id,"byte")||!strcmp(m->id,"reserve"))
        fail("reserved macro name");
    if(lookup(m->id)) fail("macro redefined");
    m->function=function;
    if(function){
        i++;
        if(i<w.len&&strcmp(w.v[i],")")){
            for(;;){
                if(i>=w.len||!id0(*w.v[i])||param(m,w.v[i])>=0)
                    fail("invalid macro parameter");
                append(&m->params,w.v[i++]);
                if(i>=w.len||strcmp(w.v[i],",")) break;
                i++;
            }
        }
        if(i>=w.len||strcmp(w.v[i++],")")) fail("expected ) in define");
    }
    for(;i<w.len;i++) append(&m->body,w.v[i]);
    m->next=macros;macros=m;
}
static void expand(char **v,int len,Words *result,int level)
{
    int i,j,k,arg,start,nest,p;
    Macro *m;
    Words *args,body;
    if(level>64) fail("macro expansion too deep");
    for(i=0;i<len;i++){
        if(!strcmp(v[i],"WORDSIZE")){append(result,"4");continue;}
        m=lookup(v[i]);
        if(!m||m->busy||(m->function&&(i+1>=len||strcmp(v[i+1],"(")))){
            append(result,v[i]);continue;
        }
        args=NULL;
        if(m->function){
            args=allocate((1+m->params.len)*sizeof *args);
            i+=2;start=i;nest=arg=0;
            for(;i<len;i++){
                if(!strcmp(v[i],"(")) nest++;
                else if(!nest&&(!strcmp(v[i],",")||!strcmp(v[i],")"))){
                    if(i!=start||arg||m->params.len||!strcmp(v[i],",")){
                        if(arg>=m->params.len) fail("too many macro arguments");
                        expand(v+start,i-start,args+arg++,level+1);
                    }
                    if(!strcmp(v[i],")")) break;
                    start=i+1;
                }else if(!strcmp(v[i],")")) nest--;
            }
            if(i==len||arg!=m->params.len) fail("bad macro argument list");
        }
        memset(&body,0,sizeof body);
        for(j=0;j<m->body.len;j++){
            p=param(m,m->body.v[j]);
            if(p<0) append(&body,m->body.v[j]);
            else for(k=0;k<args[p].len;k++) append(&body,args[p].v[k]);
        }
        m->busy=1;
        expand(body.v,body.len,result,level+1);
        m->busy=0;
        for(j=0;j<m->params.len;j++) free(args[j].v);
        free(args);free(body.v);
    }
}
