/* Debian host services for HBC. The B32 compiler reads services.h only. */
#define _POSIX_C_SOURCE 200809L
#include "services.h"
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

extern unsigned hbc_compile(void);
struct source { FILE *fp; char *path; struct stat info; };
static struct source files[33];
static unsigned level, ndirs;
static const char *dirs[32];
static FILE *assembly, *image;

void stop(void) { exit(EXIT_FAILURE); }

static void failure(const char *what) {
    perror(what);
    stop();
}
unsigned input(void) {
    int c = fgetc(files[level].fp);
    if (c == EOF && ferror(files[level].fp)) failure(files[level].path);
    return c == EOF ? 0xffffffffU : (unsigned)c;
}
void output(unsigned c) {
    if (fputc(c & 255,assembly)==EOF) failure("assembly");
}
void data_at(unsigned offset,unsigned value) {
    if (offset >= 0x1000000U) {
        fprintf(stderr,"data offset exceeds Helio address space\n");
        stop();
    }
    if (fseek(image,(long)offset,SEEK_SET) || fputc(value & 255,image)==EOF)
        failure("data image");
}
void diagnostic(unsigned line,char *message) {
    fprintf(stderr,"%s:%u: %s\n",files[level].path,line,message);
}

static int same(const struct stat *a,const struct stat *b) {
    return a->st_dev==b->st_dev && a->st_ino==b->st_ino;
}
unsigned pp_open(char *path,unsigned quoted) {
    if (!*path || level==32) return 0;
    size_t n=strlen(path);
    int header=n>=2 && path[n-2]=='.' && (path[n-1]=='h'||path[n-1]=='H');
    for (int i=quoted ? -1 : 0; i<=(int)ndirs; i++) {
        const char *dir="";
        size_t len=0;
        if (*path!='/') {
            if (i<0) {
                dir=files[level].path;
                const char *slash=strrchr(dir,'/');
                if (slash) len=(size_t)(slash-dir)+1;
            } else if (i<(int)ndirs) {
                dir=dirs[i];
                len=strlen(dir);
            }
        }
        char *name=malloc(len+n+2);
        if (!name) failure("include path");
        memcpy(name,dir,len);
        if (len && name[len-1]!='/') name[len++]='/';
        strcpy(name+len,path);
        FILE *fp=fopen(name,"rb");
        if (!fp) {
            free(name);
            if (*path=='/') break;
            continue;
        }
        struct stat st;
        if (fstat(fileno(fp),&st)) failure(name);
        if (!header) for (unsigned j=0;j<=level;j++) {
            if (same(&st,&files[j].info)) {
                fprintf(stderr,"recursive source include: %s\n",name);
                free(name);
                fclose(fp);
                return 0;
            }
        }
        files[++level]=(struct source){fp,name,st};
        return 1;
    }
    fprintf(stderr,"include unavailable: %s\n",path);
    return 0;
}
void pp_close(void) {
    if (!level) { fprintf(stderr,"include stack underflow\n"); stop(); }
    if (fclose(files[level].fp)) failure(files[level].path);
    free(files[level--].path);
}

/* Stage both streams so a compiler error leaves existing output intact. */
static void save(FILE *src,const char *name) {
    unsigned char buf[8192];
    if (fseek(src,0,SEEK_SET)) failure(name);
    FILE *dst=fopen(name,"wb");
    if (!dst) failure(name);
    size_t n;
    while ((n=fread(buf,1,sizeof buf,src)))
        if (fwrite(buf,1,n,dst)!=n) failure(name);
    if (ferror(src)||fclose(dst)) failure(name);
}
static int aliases(const char *a,const char *b) {
    struct stat x,y;
    return !strcmp(a,b)||(!stat(a,&x)&&!stat(b,&y)&&same(&x,&y));
}
int main(int argc,char **argv) {
    const char *args[3];
    int count=0;
    for (int i=1;i<argc;i++) {
        if (!strncmp(argv[i],"-I",2)) {
            const char *dir=argv[i]+2;
            if (!*dir && ++i<argc) dir=argv[i];
            if (!*dir || ndirs==32) goto usage;
            dirs[ndirs++]=dir;
        } else if (count<3 && argv[i][0]!='-') args[count++]=argv[i];
        else goto usage;
    }
    if (count!=3) goto usage;
    if (aliases(args[0],args[1])||aliases(args[0],args[2])||aliases(args[1],args[2])) {
        fprintf(stderr,"use distinct source, assembly and data paths\n");
        return 2;
    }
    files[0].path=strdup(args[0]);
    files[0].fp=fopen(args[0],"rb");
    if (!files[0].path || !files[0].fp || fstat(fileno(files[0].fp),&files[0].info))
        failure(args[0]);
    assembly=tmpfile();
    image=tmpfile();
    if (!assembly||!image) failure("temporary output");
    if (hbc_compile() || level) return 1;
    save(assembly,args[1]);
    save(image,args[2]);
    return 0;
usage:
    fprintf(stderr,"usage: %s input.b output.asm data.bin [-I dir ...]\n",argv[0]);
    return 2;
}

