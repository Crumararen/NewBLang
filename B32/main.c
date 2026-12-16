/* B32 0.1.0 - finally. the proper public release. */
#include "lexer.h"
#include "x86.h"
#include "expr.h"
#include "parser.h"

int main(int argc,char **argv)
{
    FILE *in,*dest;
    char *path=NULL;
    int i,c;
    if(argc<2){
        fprintf(stderr,"usage: b32 file.b [-bridge api.c] [-Idir] [-o file.asm] [-tdos|-twin|-tlinux]\n");
        return 1;
    }
    source=argv[1];
    for(i=2;i<argc;i++){
        if(!strcmp(argv[i],"-bridge")&&i+1<argc) bridgepath=argv[++i];
        else if(!strcmp(argv[i],"-strict")) continue; /* legacy spelling */
        else if(!strncmp(argv[i],"-I",2)){
            if(ndirs==32){fprintf(stderr,"too many include paths\n");return 1;}
            if(argv[i][2]) dirs[ndirs++]=argv[i]+2;
            else if(++i<argc) dirs[ndirs++]=argv[i];
            else return 1;
        }
        else if(!strcmp(argv[i],"-tlinux")) prefix="";
        else if(!strcmp(argv[i],"-tdos")||!strcmp(argv[i],"-twin")) prefix="_";
        else if(!strcmp(argv[i],"-o")&&i+1<argc) path=argv[++i];
        else{fprintf(stderr,"bad option: %s\n",argv[i]);return 1;}
    }
    if(path&&!strcmp(path,source)){fprintf(stderr,"same input and output\n");return 1;}
    if(bridgepath&&(!strcmp(bridgepath,source)||(path&&!strcmp(bridgepath,path)))){
        fprintf(stderr,"use distinct source, bridge and assembly files\n");return 1;
    }
    startbridge();
    in=fopen(source,"r");
    if(!in){perror(source);return 1;}
    lex(in);fclose(in);
    out=tmpfile();
    if(!out){perror("temporary assembly");return 1;}
    bridge_prelude();
    program();
    savebridge();
    if(fflush(out)||fseek(out,0,SEEK_SET)) fail("temporary file error");
    dest=path?fopen(path,"w"):stdout;
    if(!dest){perror(path);return 1;}
    while((c=getc(out))!=EOF) if(putc(c,dest)==EOF) fail("write error");
    if(ferror(out)||fclose(dest)) fail("file error");
    fclose(out);
    return 0;
}
