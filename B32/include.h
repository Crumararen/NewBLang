/* Shared indentation and macro state across nested input files. */
static char *dirs[32],*active[33];
static int ndirs,levels[128],indent;
static char *skip(char *p)
{
    while(isspace((unsigned char)*p)) p++;
    return p;
}
static int directive(char *p,const char *word)
{
    size_t len=strlen(word);
    return !strncmp(p,word,len)&&!id0(p[len])&&!digit(p[len]);
}
static void readfile(FILE *,int,int);
#include "proto.h"
#include "bridge.h"
static void insert(char *,int,int,int);
#include "chead.h"
static void insert(char *p,int base,int level,int from_c)
{
    char *end,*q,*file=NULL,*old=source,*dir,*tail;
    int i,oldline=line,quoted=(*p=='"'),absolute;
    size_t len;
    FILE *fp=NULL;
    if(level>=32) fail("include nesting exceeds 32");
    if(!quoted&&*p!='<') fail("expected include path");
    p++;end=strchr(p,quoted?'"':'>');
    if(!end||end==p) fail("bad include path");
    tail=skip(end+1);
    if(*tail==';') tail=skip(tail+1);
    if(*tail&&*tail!='#'&&strncmp(tail,"//",2)) fail("extra include text");
    *end=0;
    if(bridge&&isheader(p)){
        if(quoted&&*p!='/'&&*p!='\\'&&p[1]!=':'){
            len=0;
            for(q=old;*q;q++) if(*q=='/'||*q=='\\'||*q==':') len=q-old+1;
            if(len){
                file=allocate(len+strlen(p)+1);
                memcpy(file,old,len);strcpy(file+len,p);
                fp=fopen(file,"r");
                if(fp){fclose(fp);p=file;}
            }
        }
        importheader(p,quoted);
        return;
    }
    if(!quoted&&standard_header(p)) return;
    if(from_c&&!isheader(p)) fail("C headers may include only .h interfaces");
    absolute=*p=='/'||*p=='\\'||p[1]==':';
    for(i=quoted?-1:0;i<=ndirs&&!fp;i++){
        dir="";len=0;
        if(!absolute&&i<0){
            dir=old;
            for(q=old;*q;q++) if(*q=='/'||*q=='\\'||*q==':') len=q-old+1;
        }else if(!absolute&&i<ndirs){
            dir=dirs[i];len=strlen(dir);
        }
        file=allocate(len+strlen(p)+2);
        memcpy(file,dir,len);
        if(len&&!strchr("/\\:",file[len-1])) file[len++]='/';
        strcpy(file+len,p);
        fp=fopen(file,"r");
        if(!fp) free(file);
        if(absolute) break;
    }
    if(!fp){perror(p);fail("cannot open include");}
    if(!isheader(file)) for(i=0;i<=level;i++) if(!strcmp(file,active[i])) fail("recursive include");
    source=file;line=0;
    if(isheader(file)) readheader(fp,level+1);
    else readfile(fp,base,level+1);
    fclose(fp);source=old;line=oldline;
}
static void readfile(FILE *f,int base,int level)
{
    char *buf=allocate(4096),*p,*q;
    Words raw,expanded;
    int k,i;
    active[level]=source;
    while(fgets(buf,4096,f)){
        line++;work=0;
        if(!strchr(buf,'\n')&&!feof(f)) fail("line too long");
        p=buf;k=base;
        while(*p==' '||*p=='\t') k+=*p++==' '?1:4;
        if(*p=='#') continue;
        if(directive(p,"include")){
            insert(skip(p+7),k,level,0);continue;
        }
        if(directive(p,"define")){
            p=skip(p+6);q=p;
            while(id0(*q)||digit(*q)) q++;
            raw=tokenize(p);
            if(raw.len&&!strcmp(raw.v[raw.len-1],";")) raw.len--;
            newmacro(raw,*q=='(');
            free(raw.v);continue;
        }
        raw=tokenize(p);
        memset(&expanded,0,sizeof expanded);
        expand(raw.v,raw.len,&expanded,0);
        free(raw.v);
        if(!expanded.len) continue;
        if(k>levels[indent]){
            if(++indent==128) fail("indentation too deep");
            levels[indent]=k;add("{",1);
        }else{
            while(k<levels[indent]){indent--;add("}",1);}
            if(k!=levels[indent]) fail("inconsistent indentation");
        }
        for(i=0;i<expanded.len;i++){
            q=expanded.v[i];add(q,(int)strlen(q));
        }
        free(expanded.v);
        if(strcmp(t[n-1].s,";")) add(";",1);
    }
    free(buf);
    if(ferror(f)) fail("input error");
}
static void lex(FILE *f)
{
    readfile(f,0,0);
    while(indent>0){indent--;add("}",1);}
    add("",0);pos=0;
}
