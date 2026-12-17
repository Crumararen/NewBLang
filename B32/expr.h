/* Word expressions, calls and part selection */
static void expr(int min);
static unsigned long number(void)
{
    unsigned long x;
    char *end;
    errno=0;
    x=strtoul(cur,&end,0);
    if(!digit(*cur)||*end||errno||x>0xffffffffUL) fail("bad word literal");
    pos++;return x;
}
/* EAX holds the address. A negative width means EDX holds the
   selector: zero accesses a word, otherwise use the narrow width. */
static int location(void)
{
    Sym *v;
    unsigned long i;
    int bytes;
    v=find(name());
    if(!v||v->kind==RESERVE||v->kind==FUNC||v->kind==EXT) fail("expected variable");
    if(!take("[")){address(v);return 4;}
    if(digit(*cur)&&!strcmp(t[pos+1].s,"]")){
        i=number();need("]");
        address(v);
        if(!i) return 4;
        if((v->kind!=DOUBLE&&v->kind!=FOURTH)||i>(unsigned long)v->kind)
            fail("invalid word part");
        bytes=4/v->kind;
        if(i<(unsigned long)v->kind) emit("    add eax,%lu\n",((unsigned long)v->kind - 1) * bytes);
        return bytes;
    }
    if(v->kind!=DOUBLE&&v->kind!=FOURTH)
        fail("expression index requires double or fourth");
    bytes=4/v->kind;
    expr(1);need("]");
    emit("    cmp eax,%d\n    ja __bfault\n    mov edx,eax\n",v->kind);
    address(v);\
    {
        int end = label();

        emit(" test edx,edx\n");
        jump("jz",end);

        emit(" mov ecx,%d\n",v->kind);
        emit(" sub ecx,edx\n");
        emit(" lea eax,[eax+ecx*%d]\n",bytes);

        mark(end);
    }
    return -bytes;
}
static void stringlit(void)
{
    char *p=t[pos++].s+1;
    int a=label(),c;
    emit("section .data\n__b%d: db ",a);
    while(*p!='"'){
        c=(unsigned char)*p++;
        if(c=='\\'){
            c=*p++;
            if(c=='n') c=10;
            else if(c=='t') c=9;
            else if(c=='r') c=13;
            else if(c=='0') c=0;
            else if(c!='"'&&c!='\\') fail("bad escape");
        }
        emit("%d,",c);
    }
    emit("0\nsection .text\n    mov eax,__b%d\n",a);
}
static void invoke(void)
{
    char *id=name();
    Sym *v=find(id);
    int i,count=0,d=0,pad;
    Proto *p=prototype(id);
    if(v&&v->kind!=FUNC&&v->kind!=EXT) fail("variable called");
    if(!bridge&&(!v||v->kind==EXT)&&(!p||p->first>pos-1)){
        pos--;fail("external function needs a prior header import");
    }
    need("(");
    if(!at(")")){
        count=1;
        for(i=pos;i<n;i++){
            if(!strcmp(t[i].s,"(")) d++;
            if(!strcmp(t[i].s,")")&&d--==0) break;
            if(!d&&!strcmp(t[i].s,",")) count++;
        }
        if(i==n) fail("missing )");
    }
    if(!bridge&&(!v||v->kind==EXT)) checkcall(id,count,0);
    if(!v&&!bridge){define(id,EXT,0);emit("extern $%s%s\n",prefix,id);}
    if(!v&&bridge){
        id=adapter(id,count,BCALL);
        emit("extern $%s%s\n",prefix,id);
    }
    if(v&&v->kind==FUNC&&count!=v->off) fail("wrong argument count");
    pad=(4-(depth+count)%4)%4;
    if(pad) emit("    sub esp,%d\n",4*pad);
    depth+=pad;
    for(i=0;i<count;i++){
        if(i) need(",");
        expr(1);push();
    }
    need(")");
    callfn(id,count);
    depth-=count+pad;
    if(count+pad) emit("    add esp,%d\n",4*(count+pad));
}
/* A foreign scalar or address is evaluated by C with its declared width. */
static void foreign(char *id,int mode)
{
    int count=mode==BWRITE;
    int pad=(4-(depth+count)%4)%4;
    char *fn=adapter(id,count,mode);
    emit("extern $%s%s\n",prefix,fn);
    if(pad) emit("    sub esp,%d\n",4*pad);
    if(count) push();
    callfn(fn,count);
    if(count+pad) emit("    add esp,%d\n",4*(count+pad));
    depth-=count;
}
static void byteaddr(void)
{
    need("[");expr(1);need("]");
}
static void unary(void)
{
    int w;
    if(take("(")){expr(1);need(")");}
    else if(take("-")){unary();emit("    neg eax\n");}
    else if(take("~")){unary();emit("    not eax\n");}
    else if(take("!")){unary();emit("    test eax,eax\n    sete al\n    movzx eax,al\n");}
    else if(take("&")){
        Sym *v=find(cur);
        if(!bridge&&!v&&prototype(cur)&&prototype(cur)->first<=pos){
            v=define(cur,EXT,0);
            emit("extern $%s%s\n",prefix,cur);
        }
        if(bridge&&!v) foreign(name(),BADDR);
        else if(v&&(v->kind==FUNC||v->kind==EXT)){
            address(v);pos++;
        }else location();
    }
    else if(take("*")){unary();emit("    mov eax,[eax]\n");}
    else if(take("byte")){byteaddr();emit("    movzx eax,byte [eax]\n");}
    else if(id0(*cur)&&find(cur)&&find(cur)->kind==RESERVE)
        address(find(name()));
    else if(take("pop")) dataop(0,1);
    else if(take("top")) dataop(0,0);
    else if(digit(*cur)) emit("    mov eax,%lu\n",number());
    else if(*cur=='"') stringlit();
    else if(id0(*cur)&&!strcmp(t[pos+1].s,"(")) invoke();
    else if(bridge&&id0(*cur)&&!find(cur)) foreign(name(),BREAD);
    else{
        w=location();
        if(w<0){
            int narrow=label(),end=label();
            emit("    test edx,edx\n");
            /* Branch before loading: never read past the selected part. */
            jump("jnz",narrow);
            emit("    mov eax,[eax]\n");
            jump("jmp",end);mark(narrow);
            emit("    movzx eax,%s [eax]\n",w==-2?"word":"byte");
            mark(end);
        }else if(w==4) emit("    mov eax,[eax]\n");
        else emit("    movzx eax,%s [eax]\n",w==2?"word":"byte");
    }
}
typedef struct {char *op;int prec;char *ins;} Op;
static Op ops[]={
    {"||",1,"jnz"},{"&&",2,"jz"},{"|",3,"or"},{"^",4,"xor"},{"&",5,"and"},
    {"==",6,"sete"},{"!=",6,"setne"},{"<",7,"setb"},{">",7,"seta"},
    {"<=",7,"setbe"},{">=",7,"setae"},{"<<",8,"shl"},{">>",8,"shr"},
    {"+",9,"add"},{"-",9,"sub"},{"*",10,"imul"},{"/",10,"div"},{"%",10,"div"},
    {NULL,0,NULL}
};
static void expr(int min)
{
    Op *o;
    int a;
    unary();
    for(;;){
        for(o=ops;o->op&&!at(o->op);o++) ;
        if(o->prec<min) return;
        pos++;
        if(o->prec<=2){
            a=label();emit("    test eax,eax\n");jump(o->ins,a);
            expr(o->prec+1);mark(a);
            emit("    test eax,eax\n    setne al\n    movzx eax,al\n");
            continue;
        }
        push();expr(o->prec+1);emit("    mov ecx,eax\n");pop("eax");
        if(o->prec==6||o->prec==7)
            emit("    cmp eax,ecx\n    %s al\n    movzx eax,al\n",o->ins);
        else if(o->prec==8) emit("    %s eax,cl\n",o->ins);
        else if(!strcmp(o->ins,"div")){
            emit("    xor edx,edx\n    div ecx\n");
            if(*o->op=='%') emit("    mov eax,edx\n");
        }else emit("    %s eax,ecx\n",o->ins);
    }
}
static void simple(void)
{
    int w;
    if(bridge&&id0(*cur)&&!find(cur)&&!strcmp(t[pos+1].s,"=")){
        char *id=name();
        need("=");expr(1);foreign(id,BWRITE);return;
    }
    if(take("byte")){byteaddr();w=1;}
    else if(take("*")){unary();w=4;}
    else if(id0(*cur)&&(!strcmp(t[pos+1].s,"=")||!strcmp(t[pos+1].s,"[")))
        w=location();
    else{expr(1);return;}
    need("=");
    if(w<0){
        int narrow=label(),end=label();
        /* Preserve selector and address across arbitrary RHS calls. */
        emit("    push edx\n");depth++;
        push();expr(1);pop("ecx");pop("edx");
        emit("    test edx,edx\n");jump("jnz",narrow);
        emit("    mov [ecx],eax\n");jump("jmp",end);
        mark(narrow);emit("    mov [ecx],%s\n",w==-2?"ax":"al");
        mark(end);return;
    }
    push();expr(1);pop("ecx");
    emit("    mov [ecx],%s\n",w==4?"eax":w==2?"ax":"al");
}
