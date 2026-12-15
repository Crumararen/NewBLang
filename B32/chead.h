/* Small C interface reader. No implementation bodies or source inclusion. */
static int isheader(char *path)
{
    char *p=strrchr(path,'.');
    return p&&(!strcmp(p,".h")||!strcmp(p,".H"));
}
static void cleanline(char *p,int *comment)
{
    int quote=0;
    while(*p){
        if(*comment){
            if(!strncmp(p,"*/",2)){*comment=0;*p++=' ';}
            *p++=' ';
        }else if(quote){
            if(*p=='\\'&&p[1]) p++;
            else if(*p=='"') quote=0;
            p++;
        }else if(!strncmp(p,"//",2)){*p=0;return;}
        else if(!strncmp(p,"/*",2)){*comment=1;*p++=' ';*p++=' ';}
        else{if(*p=='"') quote=1;p++;}
    }
}
static void readheader(FILE *f,int level)
{
    char *buf=allocate(4096),*p,*q;
    int depth=0,comment=0,i,neg,enabled[65],other[65];
    Words decl={NULL,0,0},raw,exp;
    active[level]=source;
    enabled[0]=1;
    while(fgets(buf,4096,f)){
        line++;work=0;
        if(!strchr(buf,'\n')&&!feof(f)) fail("C header line too long");
        cleanline(buf,&comment);
        p=skip(buf);
        if(!*p) continue;
        if(*p=='#'){
            p=skip(p+1);
            neg=directive(p,"ifndef");
            if(neg||directive(p,"ifdef")){
                if(depth==64) fail("conditional nesting too deep");
                raw=tokenize(skip(p+(neg?6:5)));
                if(raw.len!=1||!id0(*raw.v[0])) fail("expected macro name");
                enabled[depth+1]=enabled[depth]&&((lookup(raw.v[0])!=NULL)!=neg);
                other[++depth]=0;free(raw.v);
            }else if(directive(p,"else")){
                if(!depth||other[depth]) fail("unexpected #else");
                other[depth]=1;
                enabled[depth]=enabled[depth-1]&&!enabled[depth];
            }else if(directive(p,"endif")){
                if(!depth) fail("unexpected #endif");
                depth--;
            }else if(directive(p,"if")||directive(p,"elif"))
                fail("only #ifdef and #ifndef supported");
            else if(!enabled[depth]) continue;
            else if(directive(p,"include")){
                insert(skip(p+7),0,level,1);
            }else if(directive(p,"define")){
                p=skip(p+6);q=p;
                while(id0(*q)||digit(*q)) q++;
                if(strchr(p,'#')) fail("unsupported # in C macro");
                raw=tokenize(p);
                for(i=0;i<raw.len;i++){
                    char *s=raw.v[i],*end;
                    if(!strcmp(s,"\\")) fail("multiline macro unsupported");
                    if(digit(*s)){
                        strtoul(s,&end,0);
                        if(*end&&strspn(end,"uUlL")==strlen(end)&&strlen(end)<=2)
                            *end=0;
                    }
                }
                newmacro(raw,*q=='(');free(raw.v);
            }else fail("unsupported C directive");
            continue;
        }
        if(!enabled[depth]) continue;
        raw=tokenize(p);
        memset(&exp,0,sizeof exp);
        expand(raw.v,raw.len,&exp,0);
        for(i=0;i<exp.len;i++){
            q=exp.v[i];
            if(!strcmp(q,";")){
                if(decl.len) declaration(&decl);
                decl.len=0;
            }else{
                if(!strcmp(q,"{")||!strcmp(q,"}")) fail("expected prototypes only");
                if(decl.len>=4096) fail("C declaration too long");
                append(&decl,q);
            }
        }
        free(raw.v);free(exp.v);
    }
    if(ferror(f)||comment||depth||decl.len) fail("incomplete C header");
    free(decl.v);free(buf);
}
