/* B32 front end. One statement per line. Indentation becomes braces. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <stdarg.h>
#include <errno.h>
#define MAXTOK 65536
typedef struct { char *s,*file; int line; } Token;
static Token t[MAXTOK];
static int n,pos,line;
static char *source;
#define cur (t[pos].s)
static void fail(const char *msg)
{
    fprintf(stderr,"%s:%d: %s near %.48s\n",pos<n?t[pos].file:source,
        pos<n?t[pos].line:line,msg,pos<n?cur:"end of line");
    exit(1);
}
static void add(const char *s,int len)
{
    char *v;
    pos=n;
    if(n>=MAXTOK-2) fail("too many tokens");
    v=malloc(len+1);
    if(!v) fail("out of memory");
    memcpy(v,s,len); v[len]=0;
    t[n].file=source; t[n].s=v; t[n++].line=line; pos=n;
}
static int id0(int c){return isalpha((unsigned char)c)||c=='_';}
static int digit(int c){return isdigit((unsigned char)c);}
#include "macro.h"
static Words tokenize(char *p)
{
    Words w={NULL,0,0};
    char *q;
    int first=n,i;
        while(*p){
            if(isspace((unsigned char)*p)){p++;continue;}
            if(*p=='#'||!strncmp(p,"//",2)) break;
            q=p++;
            if(id0(*q)||digit(*q)){
                while(id0(*p)||digit(*p)) p++;
            }else if(*q=='"'){
                while(*p&&*p!='"'){
                    if(*p=='\\'&&p[1]) p++;
                    p++;
                }
                if(!*p) fail("unterminated string");
                p++;
            }else if((*p=='='&&strchr("=!<>",*q))||
                     (*p==*q&&strchr("<>&|",*q))) p++;
            add(q,(int)(p-q));
        }
    for(i=first;i<n;i++) append(&w,t[i].s);
    pos=n=first;
    return w;
}
#include "include.h"
static int at(const char *s){return !strcmp(cur,s);}
static int take(const char *s){if(!at(s)) return 0; pos++;return 1;}
static void need(const char *s){if(!take(s)) fail(s);}
static char *name(void)
{
    if(at("byte")||at("reserve")) fail("reserved memory keyword");
    if(!id0(*cur)||strlen(cur)>63||!strncmp(cur,"__b",3))
        fail("expected identifier (max 63, __b reserved)");
    return t[pos++].s;
}
