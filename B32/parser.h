/* Control flow. Each repeat owns one temporary on the machine stack. */
static int br,cont,repeat_id,autos;
typedef struct {char *id;int target,region,defined;} Label;
static Label labels[LIMIT];
static int numlab;
static int userlabel(char *id,int def)
{
    int i;
    Label *l;
    for(i=0;i<numlab;i++) if(!strcmp(labels[i].id,id)) break;
    if(i==LIMIT) fail("label limit");
    l=labels+i;
    if(i==numlab){
        numlab++;l->id=id;l->target=label();l->defined=0;l->region=repeat_id;
    }
    if(l->region!=repeat_id) fail("goto crosses repeat boundary");
    if(def&&l->defined) fail("duplicate label");
    if(def) l->defined=1;
    return l->target;
}
static void block(void);
static void testzero(int a){emit("    test eax,eax\n");jump("jz",a);}
static void condition(void){need("(");expr(1);need(")");}
static void selectcase(void)
{
    int end=label(),miss,seen=0;
    condition();need(";");need("{");
    /* Failed comparisons leave EAX intact. Matched arms exit. */
    while(!take("}")){
        if(seen) fail("default must be last");
        miss=label();
        if(take("default")) seen=1;
        else{
            need("case");need("(");
            if(bridge&&id0(*cur)&&!find(cur)){
                push();foreign(name(),BREAD);emit("    mov ecx,eax\n");
                pop("eax");emit("    cmp eax,ecx\n");
            }else emit("    cmp eax,%lu\n",number());
            need(")");jump("jne",miss);
        }
        take(":");block();jump("jmp",end);mark(miss);
    }
    mark(end);
}
static void statement(void)
{
    int a=label(),b=label(),c=label(),e=label();
    int oldbr=br,oldcont=cont,oldrep=repeat_id,until;
    char *id;
    if(take("if")){
        condition();testzero(a);block();
        if(take("else")){jump("jmp",b);mark(a);block();mark(b);}
        else mark(a);
    }else if(take("while")){
        br=e;mark(a);condition();testzero(e);block();jump("jmp",a);mark(e);
    }else if(take("do")){
        br=e;mark(a);block();
        until=take("until");if(!until) need("while");
        condition();need(";");emit("    test eax,eax\n");jump(until?"jz":"jnz",a);mark(e);
    }else if(take("for")){
        br=e;cont=b;need("(");
        if(!at(";")) simple();
        need(";");mark(a);
        if(!at(";")){expr(1);testzero(e);}
        need(";");jump("jmp",c);mark(b);
        if(!at(")")) simple();
        need(")");jump("jmp",a);mark(c);block();jump("jmp",b);mark(e);
    }else if(take("repeat")){
        br=e;cont=b;repeat_id=a;
        need("[");expr(1);need("]");push();testzero(e);
        mark(a);block();mark(b);emit("    dec dword [esp]\n");jump("jnz",a);
        mark(e);pop("ecx");
    }else if(take("switch")||take("case")) selectcase();
    else{
        if(take("return")){expr(1);endfn();}
        else if(take("drop")){expr(1);dataop(1,0);}
        else if(take("break")){if(!br) fail("no loop");jump("jmp",br);}
        else if(take("next")){if(!cont) fail("no for or repeat");jump("jmp",cont);}
        else if(take("goto")) jump("jmp",userlabel(name(),0));
        else if(id0(*cur)&&!strcmp(t[pos+1].s,":")){
            id=name();need(":");mark(userlabel(id,1));
        }else simple();
        need(";");
    }
    br=oldbr;cont=oldcont;repeat_id=oldrep;
}
static void block(void)
{
    need(";");need("{");
    while(!take("}")) statement();
}
static int kind(void)
{
    if(take("reserve")) return RESERVE;
    if(take("full")) return FULL;
    if(take("dual")) return DOUBLE; /* I changed the naming convention after this compiler was basically done... */
    if(take("quad")) return FOURTH; /* Perhaps I will eventually change the enums but I don't care right now. */
    return 0;
}
static unsigned long blocksize(void)
{
    unsigned long count;
    need("[");count=number();need("]");
    if(!count||count>0x3fffffffUL) fail("invalid reserve size");
    return count;
}
/* Collect all function arities before generating calls. */
static void scan(void)
{
    int k,d,count,first=pos;
    char *id;
    while(*cur){
        k=kind();id=name();
        if(k){
            if(prototype(id)) fail("global conflicts with C function");
            if(k==RESERVE){
                unsigned long count=blocksize();
                define(id,k,0)->words=count;
            }else define(id,k,0);
            need(";");
        }else{
            count=0;need("(");
            if(!at(")")) do{name();count++;}while(take(","));
            need(")");checkcall(id,count,1);define(id,FUNC,count);need(";");need("{");
            d=1;
            while(d){
                if(take("{")) d++;
                else if(take("}")) d--;
                else if(!*cur) fail("missing block end");
                else pos++;
            }
        }
    }
    pos=first;
}
static void program(void)
{
    int k,i;
    char *id;
    /* Only a leading softstack[...] is a declaration. */
    if(at("softstack")&&!strcmp(t[pos+1].s,"[")){
        pos+=2;
        softwords=number();
        if(softwords>0x3ffffffeUL) fail("soft stack exceeds B32 address space");
        need("]");need(";");
    }
    scan();header();
    emit("section .bss\nalignb 4\n");
    for(k=1;k<=4;k*=2)
        for(i=0;i<ng;i++) if(global[i].kind==k)
            emit("$%s%s: resd 1\n",prefix,global[i].id);
    for(i=0;i<ng;i++) if(global[i].kind==RESERVE)
        emit("$%s%s: resd %lu\n",prefix,global[i].id,global[i].words);
    while(*cur){
        if(take("reserve")){name();blocksize();need(";");continue;}
        if(kind()){name();need(";");continue;}
        id=name();beginfn(id);numlab=autos=nl=0;
        need("(");
        if(!at(")")) do{define(name(),LOCAL,8+4*nl);}while(take(","));
        need(")");need(";");need("{");
        while(take("auto")){
            if(++autos>6) fail("six autos maximum");
            id=name();
            if(take("=")) expr(1);
            else emit("    xor eax,eax\n");
            define(id,LOCAL,-4*autos);
            emit("    mov [ebp-%d],eax\n",4*autos);need(";");
        }
        while(!take("}")) statement();
        for(i=0;i<numlab;i++) if(!labels[i].defined) fail("undefined label");
        emit("    xor eax,eax\n");endfn();nl=0;
    }
}
