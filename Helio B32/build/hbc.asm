bits 32
section .text
__bfault:
    int 3
    jmp __bfault
section .bss
alignb 4
$_prevline: resd 1
$_linemap: resd 1
$_scratch: resd 1
$_cursor: resd 1
$_buffer: resd 1
$_buckets: resd 1
$_indents: resd 1
$_indent: resd 1
$_states: resd 1
$_macros: resd 1
$_protos: resd 1
$_decl: resd 1
$_cname: resd 1
$_parsing: resd 1
$_heap: resd 1
$_used: resd 1
$_frame: resd 1
$_extra: resd 1
$_capacity: resd 1
$_first: resd 1
$_tokens: resd 1
$_total: resd 1
$_pos: resd 1
$_lineno: resd 1
$_symbols: resd 1
$_globals: resd 1
$_names: resd 1
$_serial: resd 1
$_depth: resd 1
$_stoplabel: resd 1
$_again: resd 1
$_marks: resd 1
$_marked: resd 1
$_region: resd 1
$_arena: resd 27000
section .text
global $_die
$_die:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_lineno
    mov eax,[eax]
    mov [ebp-4],eax
    mov eax,$_parsing
    mov eax,[eax]
    test eax,eax
    jz __b5
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,$_total
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
__b5:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1
    lea eax,[ebp-4]
    push eax
    sub esp,8
    mov eax,$_pos
    mov eax,[eax]
    push eax
    call $_tokenline
    add esp,12
    pop ecx
    mov [ecx],eax
__b1:
extern $_diagnostic
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_diagnostic
    add esp,16
extern $_stop
    call $_stop
    xor eax,eax
    leave
    ret
section .text
global $_mem
$_mem:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_arena
    push eax
    mov eax,$_heap
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    mov [ebp-4],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,27000
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    mov eax,$_total
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,$_heap
    mov eax,[eax]
    mov ecx,eax
    pop eax
    sub eax,ecx
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
    test eax,eax
    jz __b18
    sub esp,12
section .data
__b26: db 111,117,116,32,111,102,32,109,101,109,111,114,121,0
section .text
    mov eax,__b26
    push eax
    call $_die
    add esp,16
__b18:
    mov eax,$_heap
    push eax
    mov eax,$_heap
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,3
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,4294967292
    mov ecx,eax
    pop eax
    and eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_eq
$_eq:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
__b35:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    movzx eax,byte [eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b38
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b39
    mov eax,1
    leave
    ret
__b39:
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+12]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b35
__b38:
    mov eax,0
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_starts
$_starts:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
__b59:
    lea eax,[ebp+12]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    jz __b62
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    movzx eax,byte [eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b63
    mov eax,0
    leave
    ret
__b63:
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+12]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b59
__b62:
    mov eax,1
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_length
$_length:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,0
    mov [ebp-4],eax
__b83:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    test eax,eax
    jz __b86
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b83
__b86:
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_has
$_has:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
__b95:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    jz __b98
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b99
    mov eax,1
    leave
    ret
__b99:
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b95
__b98:
    mov eax,0
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_readline
$_readline:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,0
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
__b115:
    mov eax,1
    test eax,eax
    jz __b118
    lea eax,[ebp-8]
    push eax
extern $_input
    sub esp,12
    call $_input
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b123
    sub esp,12
section .data
__b131: db 78,85,76,76,32,116,101,114,109,105,110,97,116,111,114,32,105,110,32,115,111,117,114,99,101,0
section .text
    mov eax,__b131
    push eax
    call $_die
    add esp,16
__b123:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,4294967295
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jnz __b136
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,10
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b136:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b132
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    pop ecx
    mov [ecx],al
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jnz __b145
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,10
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b145:
    test eax,eax
    setne al
    movzx eax,al
    leave
    ret
__b132:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4095
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b146
    sub esp,12
section .data
__b154: db 108,105,110,101,32,116,111,111,32,108,111,110,103,0
section .text
    mov eax,__b154
    push eax
    call $_die
    add esp,16
__b146:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    pop ecx
    mov [ecx],al
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b115
__b118:
    xor eax,eax
    leave
    ret
section .text
global $_alpha
$_alpha:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,95
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jnz __b167
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,65
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b168
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,90
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setbe al
    movzx eax,al
__b168:
    test eax,eax
    setne al
    movzx eax,al
__b167:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b169
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,97
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b170
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,122
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setbe al
    movzx eax,al
__b170:
    test eax,eax
    setne al
    movzx eax,al
__b169:
    test eax,eax
    setne al
    movzx eax,al
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_digit
$_digit:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,48
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b175
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,57
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setbe al
    movzx eax,al
__b175:
    test eax,eax
    setne al
    movzx eax,al
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_intern
$_intern:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,0
    mov [ebp-4],eax
    mov eax,0
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
__b176:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    test eax,eax
    jz __b179
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,33
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,511
    mov ecx,eax
    pop eax
    and eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b176
__b179:
    lea eax,[ebp-4]
    push eax
    mov eax,$_buckets
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b196:
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    jz __b199
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b200
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    leave
    ret
__b200:
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b196
__b199:
    lea eax,[ebp-12]
    push eax
    sub esp,8
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,5
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b224:
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    jz __b227
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    pop ecx
    mov [ecx],al
    jmp __b224
__b227:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_tokenline
$_tokenline:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_linemap
    mov eax,[eax]
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
__b240:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b244
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,65535
    mov ecx,eax
    pop eax
    and eax,ecx
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
__b244:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b243
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b240
__b243:
__b249:
    jmp __b251
__b250:
    jmp __b249
__b251:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b257
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,65535
    mov ecx,eax
    pop eax
    and eax,ecx
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b257:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b253
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    shr eax,cl
    mov ecx,eax
    pop eax
    add eax,ecx
    leave
    ret
__b253:
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,$_tokens
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    sub eax,ecx
    mov eax,[eax]
    push eax
    mov eax,15
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    and eax,ecx
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    shl eax,cl
    mov ecx,eax
    pop eax
    add eax,ecx
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    and eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b266
    lea eax,[ebp-8]
    mov eax,[eax]
    leave
    ret
__b266:
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b250
__b252:
    xor eax,eax
    leave
    ret
section .text
global $_add
$_add:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,$_arena
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    shr eax,cl
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    mov eax,$_lineno
    mov eax,[eax]
    push eax
    mov eax,$_prevline
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b278
    mov eax,$_lineno
    mov eax,[eax]
    push eax
    mov eax,$_prevline
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b282
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,32768
    mov ecx,eax
    pop eax
    or eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b283
__b282:
    lea eax,[ebp-8]
    push eax
    sub esp,8
    mov eax,8
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,$_total
    mov eax,[eax]
    push eax
    mov eax,$_lineno
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    shl eax,cl
    mov ecx,eax
    pop eax
    or eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,$_linemap
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,$_linemap
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b283:
    mov eax,$_prevline
    push eax
    mov eax,$_lineno
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b278:
    mov eax,$_heap
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,27000
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    mov eax,$_total
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    sub eax,ecx
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
    test eax,eax
    jz __b310
    sub esp,12
section .data
__b318: db 116,111,107,101,110,32,115,116,111,114,97,103,101,32,101,120,104,97,117,115,116,101,100,0
section .text
    mov eax,__b318
    push eax
    call $_die
    add esp,16
__b310:
    mov eax,$_total
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    and eax,ecx
    test eax,eax
    jz __b319
    mov eax,$_tokens
    mov eax,[eax]
    push eax
    mov eax,$_total
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,$_tokens
    mov eax,[eax]
    push eax
    mov eax,$_total
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    sub eax,ecx
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    shl eax,cl
    mov ecx,eax
    pop eax
    or eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b320
__b319:
    mov eax,$_tokens
    mov eax,[eax]
    push eax
    mov eax,$_total
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b320:
    mov eax,$_total
    push eax
    mov eax,$_total
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_temp
$_temp:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_scratch
    mov eax,[eax]
    push eax
    mov eax,$_cursor
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    mov [ebp-4],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,8192
    push eax
    mov eax,$_cursor
    mov eax,[eax]
    mov ecx,eax
    pop eax
    sub eax,ecx
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
    test eax,eax
    jz __b335
    sub esp,12
section .data
__b343: db 109,97,99,114,111,32,119,111,114,107,115,112,97,99,101,32,101,120,104,97,117,115,116,101,100,0
section .text
    mov eax,__b343
    push eax
    call $_die
    add esp,16
__b335:
    mov eax,$_cursor
    push eax
    mov eax,$_cursor
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_listnew
$_listnew:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    mov eax,8
    push eax
    call $_temp
    add esp,16
    mov [ebp-4],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_append
$_append:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    mov eax,8
    push eax
    call $_temp
    add esp,16
    mov [ebp-4],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_skip
$_skip:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
__b380:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    jz __b384
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,32
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setbe al
    movzx eax,al
__b384:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b383
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b380
__b383:
    lea eax,[ebp+8]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_directive
$_directive:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b393
    mov eax,0
    leave
    ret
__b393:
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    sub esp,4
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    call $_length
    add esp,8
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_alpha
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b409
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_digit
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
__b409:
    test eax,eax
    setne al
    movzx eax,al
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_wordend
$_wordend:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    mov [ebp-4],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    mov [ebp-8],eax
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_alpha
    add esp,16
    test eax,eax
    jnz __b414
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_digit
    add esp,16
__b414:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b410
__b415:
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_alpha
    add esp,16
    test eax,eax
    jnz __b419
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_digit
    add esp,16
__b419:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b418
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b415
__b418:
    jmp __b411
__b410:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,34
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b424
__b428:
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,34
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b431
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,92
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b432
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b432:
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b440
    sub esp,12
section .data
__b448: db 117,110,99,108,111,115,101,100,32,115,116,114,105,110,103,0
section .text
    mov eax,__b448
    push eax
    call $_die
    add esp,16
__b440:
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b428
__b431:
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b425
__b424:
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,61
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b461
    sub esp,8
section .data
__b462: db 61,33,60,62,0
section .text
    mov eax,__b462
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_has
    add esp,16
__b461:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b463
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b464
    sub esp,8
section .data
__b465: db 60,62,38,124,0
section .text
    mov eax,__b465
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_has
    add esp,16
__b464:
    test eax,eax
    setne al
    movzx eax,al
__b463:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b457
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b457:
__b425:
__b411:
    lea eax,[ebp-8]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_tokenize
$_tokenize:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    call $_listnew
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    xor eax,eax
    mov [ebp-16],eax
__b474:
    mov eax,1
    test eax,eax
    jz __b477
    lea eax,[ebp+8]
    push eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_skip
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b486
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,35
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b486:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b487
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b488: db 47,47,0
section .text
    mov eax,__b488
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
__b487:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b482
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    leave
    ret
__b482:
    lea eax,[ebp-8]
    push eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_wordend
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+12]
    mov eax,[eax]
    test eax,eax
    jz __b501
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,92
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b505
    sub esp,12
section .data
__b513: db 109,117,108,116,105,108,105,110,101,32,67,32,109,97,99,114,111,32,117,110,115,117,112,112,111,114,116,101,100,0
section .text
    mov eax,__b513
    push eax
    call $_die
    add esp,16
__b505:
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_digit
    add esp,16
    test eax,eax
    jz __b514
__b518:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
    test eax,eax
    jz __b522
    sub esp,8
section .data
__b523: db 117,85,108,76,0
section .text
    mov eax,__b523
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_has
    add esp,16
__b522:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b521
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b518
__b521:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
    test eax,eax
    jz __b528
    sub esp,12
section .data
__b536: db 105,110,118,97,108,105,100,32,105,110,116,101,103,101,114,32,115,117,102,102,105,120,0
section .text
    mov eax,__b536
    push eax
    call $_die
    add esp,16
__b528:
__b514:
__b501:
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    movzx eax,byte [eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],al
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_intern
    add esp,4
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_append
    add esp,16
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    pop ecx
    mov [ecx],al
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b474
__b477:
    xor eax,eax
    leave
    ret
section .text
global $_macrofind
$_macrofind:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_macros
    mov eax,[eax]
    mov [ebp-4],eax
__b557:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b560
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b561
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
__b561:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b557
__b560:
    mov eax,0
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_copylist
$_copylist:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,0
    mov [ebp-4],eax
    lea eax,[ebp-4]
    mov [ebp-8],eax
__b577:
    lea eax,[ebp+8]
    mov eax,[eax]
    test eax,eax
    jz __b580
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    sub esp,8
    mov eax,8
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b577
__b580:
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_paramindex
$_paramindex:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,1
    mov [ebp-4],eax
__b601:
    lea eax,[ebp+8]
    mov eax,[eax]
    test eax,eax
    jz __b604
    lea eax,[ebp+8]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b605
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
__b605:
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b601
__b604:
    mov eax,0
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_isword
$_isword:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+8]
    mov eax,[eax]
    test eax,eax
    jz __b629
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b629:
    test eax,eax
    setne al
    movzx eax,al
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_newmacro
$_newmacro:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    mov eax,24
    push eax
    call $_mem
    add esp,16
    mov [ebp-4],eax
    call $_listnew
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    xor eax,eax
    mov [ebp-16],eax
    lea eax,[ebp+12]
    mov eax,[eax]
    test eax,eax
    jz __b634
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,35
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_has
    add esp,16
__b634:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b630
    sub esp,12
section .data
__b639: db 117,110,115,117,112,112,111,114,116,101,100,32,35,32,105,110,32,67,32,109,97,99,114,111,0
section .text
    mov eax,__b639
    push eax
    call $_die
    add esp,16
__b630:
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_alpha
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b640
    sub esp,12
section .data
__b648: db 109,97,99,114,111,32,110,97,109,101,32,101,120,112,101,99,116,101,100,0
section .text
    mov eax,__b648
    push eax
    call $_die
    add esp,16
__b640:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_wordend
    add esp,12
    movzx eax,byte [eax]
    push eax
    mov eax,40
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    push eax
    sub esp,4
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_tokenize
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    call $_macrofind
    add esp,16
    test eax,eax
    jnz __b665
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
section .data
__b666: db 87,79,82,68,83,73,90,69,0
section .text
    mov eax,__b666
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b665:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b667
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
section .data
__b668: db 98,121,116,101,0
section .text
    mov eax,__b668
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b667:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b669
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
section .data
__b670: db 114,101,115,101,114,118,101,0
section .text
    mov eax,__b670
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b669:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b661
    sub esp,12
section .data
__b675: db 100,117,112,108,105,99,97,116,101,32,111,114,32,114,101,115,101,114,118,101,100,32,109,97,99,114,111,0
section .text
    mov eax,__b675
    push eax
    call $_die
    add esp,16
__b661:
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    test eax,eax
    jz __b680
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    sub esp,8
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
section .data
__b692: db 41,0
section .text
    mov eax,__b692
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b688
__b693:
    mov eax,1
    test eax,eax
    jz __b696
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b701
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_alpha
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
__b701:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b702
    sub esp,8
    lea eax,[ebp-8]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_paramindex
    add esp,16
__b702:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b697
    sub esp,12
section .data
__b707: db 105,110,118,97,108,105,100,32,109,97,99,114,111,32,112,97,114,97,109,101,116,101,114,0
section .text
    mov eax,__b707
    push eax
    call $_die
    add esp,16
__b697:
    sub esp,8
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_append
    add esp,16
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    sub esp,8
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
section .data
__b720: db 44,0
section .text
    mov eax,__b720
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b716
    jmp __b696
__b716:
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b693
__b696:
__b688:
    sub esp,8
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
section .data
__b733: db 41,0
section .text
    mov eax,__b733
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b729
    sub esp,12
section .data
__b738: db 101,120,112,101,99,116,101,100,32,41,32,105,110,32,100,101,102,105,110,101,0
section .text
    mov eax,__b738
    push eax
    call $_die
    add esp,16
__b729:
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    sub esp,8
    lea eax,[ebp-8]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    call $_copylist
    add esp,12
    pop ecx
    mov [ecx],eax
__b680:
    lea eax,[ebp+12]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b747
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-12]
    pop ecx
    mov [ecx],eax
__b755:
    lea eax,[ebp-16]
    mov eax,[eax]
    mov eax,[eax]
    test eax,eax
    jz __b759
    lea eax,[ebp-16]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
__b759:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b758
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b755
__b758:
    sub esp,8
    lea eax,[ebp-16]
    mov eax,[eax]
    mov eax,[eax]
    push eax
section .data
__b768: db 59,0
section .text
    mov eax,__b768
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    jz __b764
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b764:
__b747:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    sub esp,8
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    call $_copylist
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,$_macros
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,$_macros
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_arguments
$_arguments:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+12]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov [ebp-4],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov [ebp-8],eax
    mov eax,0
    mov [ebp-12],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov [ebp-16],eax
    xor eax,eax
    mov [ebp-20],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b789
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b790: db 41,0
section .text
    mov eax,__b790
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
__b789:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b785
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,0
    leave
    ret
__b785:
__b799:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b802
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b807
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b808: db 44,0
section .text
    mov eax,__b808
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    jnz __b809
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b810: db 41,0
section .text
    mov eax,__b810
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
__b809:
    test eax,eax
    setne al
    movzx eax,al
__b807:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b803
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b811
    sub esp,12
section .data
__b819: db 116,111,111,32,109,97,110,121,32,109,97,99,114,111,32,97,114,103,117,109,101,110,116,115,0
section .text
    mov eax,__b819
    push eax
    call $_die
    add esp,16
__b811:
    lea eax,[ebp-20]
    push eax
    sub esp,12
    call $_listnew
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-20]
    mov eax,[eax]
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+12]
    mov [esp+0],eax
    mov eax,[esp+4]
    xchg eax,[esp+8]
    mov [esp+4],eax
    call $_expand
    add esp,16
    lea eax,[ebp+20]
    mov eax,[eax]
    push eax
    lea eax,[ebp-20]
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+20]
    push eax
    lea eax,[ebp+20]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b844: db 41,0
section .text
    mov eax,__b844
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    jz __b840
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    jz __b845
    sub esp,12
section .data
__b853: db 109,105,115,115,105,110,103,32,109,97,99,114,111,32,97,114,103,117,109,101,110,116,0
section .text
    mov eax,__b853
    push eax
    call $_die
    add esp,16
__b845:
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,0
    leave
    ret
__b840:
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b804
__b803:
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b870: db 40,0
section .text
    mov eax,__b870
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,8
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b871: db 41,0
section .text
    mov eax,__b871
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,8
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
__b804:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b799
__b802:
    sub esp,12
section .data
__b880: db 117,110,116,101,114,109,105,110,97,116,101,100,32,109,97,99,114,111,32,99,97,108,108,0
section .text
    mov eax,__b880
    push eax
    call $_die
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_replacebody
$_replacebody:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    call $_listnew
    mov [ebp-12],eax
    xor eax,eax
    mov [ebp-16],eax
    xor eax,eax
    mov [ebp-20],eax
    lea eax,[ebp-8]
    push eax
    sub esp,8
    mov eax,0
    push eax
    call $_temp
    add esp,12
    pop ecx
    mov [ecx],eax
__b885:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b888
    sub esp,12
    mov eax,4
    push eax
    call $_temp
    add esp,16
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b885
__b888:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    test eax,eax
    jz __b897
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+12]
    mov [esp+0],eax
    mov eax,[esp+4]
    xchg eax,[esp+8]
    mov [esp+4],eax
    call $_arguments
    add esp,16
__b897:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b909:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b912
    lea eax,[ebp-16]
    push eax
    sub esp,4
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_paramindex
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-16]
    mov eax,[eax]
    test eax,eax
    jz __b917
    lea eax,[ebp-20]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b925:
    lea eax,[ebp-20]
    mov eax,[eax]
    test eax,eax
    jz __b928
    sub esp,8
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-20]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_append
    add esp,16
    lea eax,[ebp-20]
    push eax
    lea eax,[ebp-20]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b925
__b928:
    jmp __b918
__b917:
    sub esp,8
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_append
    add esp,16
__b918:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b909
__b912:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,20
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    lea eax,[ebp+20]
    mov eax,[eax]
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+12]
    mov [esp+0],eax
    mov eax,[esp+4]
    xchg eax,[esp+8]
    mov [esp+4],eax
    call $_expand
    add esp,16
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,20
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_expand
$_expand:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    xor eax,eax
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    lea eax,[ebp+16]
    mov eax,[eax]
    push eax
    mov eax,64
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
    test eax,eax
    jz __b957
    sub esp,12
section .data
__b965: db 109,97,99,114,111,32,101,120,112,97,110,115,105,111,110,32,116,111,111,32,100,101,101,112,0
section .text
    mov eax,__b965
    push eax
    call $_die
    add esp,16
__b957:
__b966:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp+20]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b969
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    push eax
    sub esp,8
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    call $_macrofind
    add esp,12
    pop ecx
    mov [ecx],eax
    sub esp,8
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
section .data
__b986: db 87,79,82,68,83,73,90,69,0
section .text
    mov eax,__b986
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b982
    sub esp,8
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
section .data
__b991: db 52,0
section .text
    mov eax,__b991
    push eax
    call $_intern
    add esp,4
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_append
    add esp,16
    jmp __b983
__b982:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b996
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,20
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
__b996:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b997
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    test eax,eax
    jz __b998
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b999: db 40,0
section .text
    mov eax,__b999
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
__b998:
    test eax,eax
    setne al
    movzx eax,al
__b997:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b992
    sub esp,8
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_append
    add esp,16
    jmp __b993
__b992:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+12]
    mov [esp+0],eax
    mov eax,[esp+4]
    xchg eax,[esp+8]
    mov [esp+4],eax
    call $_replacebody
    add esp,16
__b993:
__b983:
    jmp __b966
__b969:
    xor eax,eax
    leave
    ret
section .text
global $_expanded
$_expanded:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    call $_listnew
    mov [ebp-4],eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_tokenize
    add esp,16
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,0
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+12]
    mov [esp+0],eax
    mov eax,[esp+4]
    xchg eax,[esp+8]
    mov [esp+4],eax
    call $_expand
    add esp,16
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_prototype
$_prototype:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_protos
    mov eax,[eax]
    mov [ebp-4],eax
__b1016:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b1019
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b1020
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
__b1020:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b1016
__b1019:
    mov eax,0
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_registerproto
$_registerproto:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_prototype
    add esp,16
    mov [ebp-4],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b1036
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b1044
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
__b1044:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1040
    sub esp,12
section .data
__b1049: db 99,111,110,102,108,105,99,116,105,110,103,32,67,32,115,105,103,110,97,116,117,114,101,115,0
section .text
    mov eax,__b1049
    push eax
    call $_die
    add esp,16
__b1040:
    mov eax,0
    leave
    ret
__b1036:
    lea eax,[ebp-4]
    push eax
    sub esp,8
    mov eax,20
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,$_protos
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,$_total
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,$_protos
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_checkproto
$_checkproto:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_prototype
    add esp,16
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b1086
    lea eax,[ebp+16]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1087
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    lea eax,[ebp+20]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
__b1087:
    test eax,eax
    setne al
    movzx eax,al
__b1086:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1082
    lea eax,[ebp+16]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1088
    sub esp,12
section .data
__b1096: db 109,105,115,115,105,110,103,32,112,114,105,111,114,32,104,101,97,100,101,114,32,105,109,112,111,114,116,0
section .text
    mov eax,__b1096
    push eax
    call $_die
    add esp,16
__b1088:
    mov eax,0
    leave
    ret
__b1082:
    lea eax,[ebp-8]
    push eax
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    call $_length
    add esp,12
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+16]
    mov eax,[eax]
    test eax,eax
    jz __b1109
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
__b1109:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1110
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
__b1110:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1111
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1112
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
__b1112:
    test eax,eax
    setne al
    movzx eax,al
__b1111:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1105
    sub esp,12
section .data
__b1117: db 97,114,105,116,121,32,100,105,115,97,103,114,101,101,115,32,119,105,116,104,32,104,101,97,100,101,114,0
section .text
    mov eax,__b1117
    push eax
    call $_die
    add esp,16
__b1105:
    xor eax,eax
    leave
    ret
section .text
global $_ctake
$_ctake:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,8
    mov eax,$_decl
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1118
    mov eax,0
    leave
    ret
__b1118:
    mov eax,$_decl
    push eax
    mov eax,$_decl
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,1
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_cneed
$_cneed:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_ctake
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1134
    sub esp,12
section .data
__b1142: db 117,110,115,117,112,112,111,114,116,101,100,32,67,32,100,101,99,108,97,114,97,116,111,114,0
section .text
    mov eax,__b1142
    push eax
    call $_die
    add esp,16
__b1134:
    xor eax,eax
    leave
    ret
section .text
global $_qualifier
$_qualifier:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
section .data
__b1147: db 99,111,110,115,116,0
section .text
    mov eax,__b1147
    push eax
    call $_ctake
    add esp,16
    test eax,eax
    jnz __b1148
    sub esp,12
section .data
__b1149: db 118,111,108,97,116,105,108,101,0
section .text
    mov eax,__b1149
    push eax
    call $_ctake
    add esp,16
__b1148:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1150
    sub esp,12
section .data
__b1151: db 114,101,115,116,114,105,99,116,0
section .text
    mov eax,__b1151
    push eax
    call $_ctake
    add esp,16
__b1150:
    test eax,eax
    setne al
    movzx eax,al
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_ctypeword
$_ctypeword:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,0
    mov [ebp-4],eax
    mov eax,0
    mov [ebp-8],eax
    mov eax,0
    mov [ebp-12],eax
    mov eax,0
    mov [ebp-16],eax
    xor eax,eax
    mov [ebp-20],eax
    mov eax,$_cname
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b1156:
    mov eax,$_decl
    mov eax,[eax]
    test eax,eax
    jz __b1159
    lea eax,[ebp-20]
    push eax
    mov eax,$_decl
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    call $_qualifier
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1164
    sub esp,12
section .data
__b1172: db 115,105,103,110,101,100,0
section .text
    mov eax,__b1172
    push eax
    call $_ctake
    add esp,16
    test eax,eax
    jnz __b1173
    sub esp,12
section .data
__b1174: db 117,110,115,105,103,110,101,100,0
section .text
    mov eax,__b1174
    push eax
    call $_ctake
    add esp,16
__b1173:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1168
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b1175
    sub esp,12
section .data
__b1183: db 100,117,112,108,105,99,97,116,101,32,115,105,103,110,32,115,112,101,99,105,102,105,101,114,0
section .text
    mov eax,__b1183
    push eax
    call $_die
    add esp,16
__b1175:
    lea eax,[ebp-4]
    push eax
    mov eax,1
    push eax
    lea eax,[ebp-20]
    mov eax,[eax]
    push eax
section .data
__b1188: db 117,110,115,105,103,110,101,100,0
section .text
    mov eax,__b1188
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,8
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b1169
__b1168:
    sub esp,12
section .data
__b1193: db 108,111,110,103,0
section .text
    mov eax,__b1193
    push eax
    call $_ctake
    add esp,16
    test eax,eax
    jz __b1189
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    jz __b1194
    sub esp,12
section .data
__b1202: db 54,52,45,98,105,116,32,118,97,108,117,101,115,32,114,101,113,117,105,114,101,32,97,32,119,114,97,112,112,101,114,0
section .text
    mov eax,__b1202
    push eax
    call $_die
    add esp,16
__b1194:
    lea eax,[ebp-12]
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
    jmp __b1190
__b1189:
    sub esp,12
section .data
__b1211: db 105,110,116,0
section .text
    mov eax,__b1211
    push eax
    call $_ctake
    add esp,16
    test eax,eax
    jnz __b1212
    sub esp,12
section .data
__b1213: db 118,111,105,100,0
section .text
    mov eax,__b1213
    push eax
    call $_ctake
    add esp,16
__b1212:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1214
    sub esp,12
section .data
__b1215: db 99,104,97,114,0
section .text
    mov eax,__b1215
    push eax
    call $_ctake
    add esp,16
__b1214:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1216
    sub esp,12
section .data
__b1217: db 115,104,111,114,116,0
section .text
    mov eax,__b1217
    push eax
    call $_ctake
    add esp,16
__b1216:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1218
    sub esp,12
section .data
__b1219: db 102,108,111,97,116,0
section .text
    mov eax,__b1219
    push eax
    call $_ctake
    add esp,16
__b1218:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1220
    sub esp,12
section .data
__b1221: db 100,111,117,98,108,101,0
section .text
    mov eax,__b1221
    push eax
    call $_ctake
    add esp,16
__b1220:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1222
    sub esp,12
section .data
__b1223: db 115,116,114,117,99,116,0
section .text
    mov eax,__b1223
    push eax
    call $_ctake
    add esp,16
__b1222:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1207
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    jz __b1224
    sub esp,12
section .data
__b1232: db 117,110,115,117,112,112,111,114,116,101,100,32,67,32,116,121,112,101,0
section .text
    mov eax,__b1232
    push eax
    call $_die
    add esp,16
__b1224:
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-20]
    mov eax,[eax]
    movzx eax,byte [eax]
    pop ecx
    mov [ecx],eax
    sub esp,8
    lea eax,[ebp-20]
    mov eax,[eax]
    push eax
section .data
__b1241: db 115,116,114,117,99,116,0
section .text
    mov eax,__b1241
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b1237
    mov eax,$_decl
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b1246
    sub esp,12
    mov eax,$_decl
    mov eax,[eax]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_alpha
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
__b1246:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1242
    sub esp,12
section .data
__b1251: db 101,120,112,101,99,116,101,100,32,115,116,114,117,99,116,32,116,97,103,0
section .text
    mov eax,__b1251
    push eax
    call $_die
    add esp,16
__b1242:
    mov eax,$_decl
    push eax
    mov eax,$_decl
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b1237:
    jmp __b1208
__b1207:
    jmp __b1159
__b1208:
__b1190:
__b1169:
__b1164:
    jmp __b1156
__b1159:
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1264
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
__b1264:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1265
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
__b1265:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1260
    sub esp,12
section .data
__b1270: db 117,110,115,117,112,112,111,114,116,101,100,32,67,32,116,121,112,101,32,111,114,32,109,105,115,115,105,110,103,32,112,114,111,116,111,116,121,112,101,0
section .text
    mov eax,__b1270
    push eax
    call $_die
    add esp,16
__b1260:
__b1271:
    sub esp,12
section .data
__b1275: db 42,0
section .text
    mov eax,__b1275
    push eax
    call $_ctake
    add esp,16
    test eax,eax
    jnz __b1276
    call $_qualifier
__b1276:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1274
    lea eax,[ebp-16]
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
    jmp __b1271
__b1274:
    sub esp,12
section .data
__b1285: db 95,95,99,100,101,99,108,0
section .text
    mov eax,__b1285
    push eax
    call $_ctake
    add esp,16
    mov eax,$_decl
    mov eax,[eax]
    test eax,eax
    jz __b1290
    sub esp,12
    mov eax,$_decl
    mov eax,[eax]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_alpha
    add esp,16
__b1290:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1286
    mov eax,$_cname
    push eax
    mov eax,$_decl
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,$_decl
    push eax
    mov eax,$_decl
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b1286:
    lea eax,[ebp-16]
    mov eax,[eax]
    test eax,eax
    jz __b1299
    mov eax,112
    leave
    ret
__b1299:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,118
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b1311
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
__b1311:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1312
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
__b1312:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1307
    mov eax,118
    leave
    ret
__b1307:
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    jz __b1321
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,105
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
__b1321:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1317
    sub esp,12
section .data
__b1326: db 67,32,118,97,108,117,101,32,114,101,113,117,105,114,101,115,32,97,32,119,111,114,100,45,115,105,122,101,100,32,119,114,97,112,112,101,114,0
section .text
    mov eax,__b1326
    push eax
    call $_die
    add esp,16
__b1317:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b1327
    mov eax,117
    leave
    ret
__b1327:
    mov eax,105
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_declaration
$_declaration:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    xor eax,eax
    mov [ebp-4],eax
    mov eax,0
    mov [ebp-8],eax
    mov eax,0
    mov [ebp-12],eax
    sub esp,12
    mov eax,132
    push eax
    call $_temp
    add esp,16
    mov [ebp-16],eax
    mov eax,$_decl
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    sub esp,12
section .data
__b1347: db 101,120,116,101,114,110,0
section .text
    mov eax,__b1347
    push eax
    call $_ctake
    add esp,16
    sub esp,12
section .data
__b1352: db 95,95,99,100,101,99,108,0
section .text
    mov eax,__b1352
    push eax
    call $_ctake
    add esp,16
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    sub esp,12
    call $_ctypeword
    add esp,12
    pop ecx
    mov [ecx],al
    lea eax,[ebp-4]
    push eax
    mov eax,$_cname
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b1365
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_length
    add esp,16
    push eax
    mov eax,63
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
__b1365:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1366
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b1367: db 95,95,98,0
section .text
    mov eax,__b1367
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
__b1366:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1361
    sub esp,12
section .data
__b1372: db 101,120,112,101,99,116,101,100,32,67,32,102,117,110,99,116,105,111,110,32,112,114,111,116,111,116,121,112,101,0
section .text
    mov eax,__b1372
    push eax
    call $_die
    add esp,16
__b1361:
    sub esp,12
section .data
__b1377: db 40,0
section .text
    mov eax,__b1377
    push eax
    call $_cneed
    add esp,16
    sub esp,8
    mov eax,$_decl
    mov eax,[eax]
    push eax
section .data
__b1382: db 118,111,105,100,0
section .text
    mov eax,__b1382
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    jz __b1383
    sub esp,8
    mov eax,$_decl
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
section .data
__b1384: db 41,0
section .text
    mov eax,__b1384
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
__b1383:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1378
    sub esp,12
section .data
__b1389: db 118,111,105,100,0
section .text
    mov eax,__b1389
    push eax
    call $_ctake
    add esp,16
    jmp __b1379
__b1378:
__b1390:
    mov eax,1
    test eax,eax
    jz __b1393
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    jz __b1398
    sub esp,12
section .data
__b1399: db 46,0
section .text
    mov eax,__b1399
    push eax
    call $_ctake
    add esp,16
__b1398:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1394
    sub esp,12
section .data
__b1404: db 46,0
section .text
    mov eax,__b1404
    push eax
    call $_cneed
    add esp,16
    sub esp,12
section .data
__b1409: db 46,0
section .text
    mov eax,__b1409
    push eax
    call $_cneed
    add esp,16
    lea eax,[ebp-12]
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
    jmp __b1393
__b1394:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,128
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b1418
    sub esp,12
section .data
__b1426: db 116,111,111,32,109,97,110,121,32,67,32,112,97,114,97,109,101,116,101,114,115,0
section .text
    mov eax,__b1426
    push eax
    call $_die
    add esp,16
__b1418:
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    sub esp,12
    call $_ctypeword
    add esp,12
    pop ecx
    mov [ecx],al
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,118
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b1435
    sub esp,12
section .data
__b1443: db 117,115,101,32,40,118,111,105,100,41,32,102,111,114,32,122,101,114,111,32,97,114,103,117,109,101,110,116,115,0
section .text
    mov eax,__b1443
    push eax
    call $_die
    add esp,16
__b1435:
    sub esp,12
section .data
__b1448: db 44,0
section .text
    mov eax,__b1448
    push eax
    call $_ctake
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1444
    jmp __b1393
__b1444:
    jmp __b1390
__b1393:
__b1379:
    sub esp,12
section .data
__b1457: db 41,0
section .text
    mov eax,__b1457
    push eax
    call $_cneed
    add esp,16
    mov eax,$_decl
    mov eax,[eax]
    test eax,eax
    jz __b1458
    sub esp,12
section .data
__b1466: db 101,120,112,101,99,116,101,100,32,101,110,100,32,111,102,32,100,101,99,108,97,114,97,116,105,111,110,0
section .text
    mov eax,__b1466
    push eax
    call $_die
    add esp,16
__b1458:
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    pop ecx
    mov [ecx],al
    sub esp,4
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    sub esp,4
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    call $_intern
    add esp,8
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_registerproto
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_catalog
$_catalog:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    xor eax,eax
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
__b1475:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    jz __b1478
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b1483:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,58
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b1486
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b1483
__b1486:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],al
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,43
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b1507:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,32
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b1510
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b1507
__b1510:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    pop ecx
    mov [ecx],al
    sub esp,4
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_intern
    add esp,12
    push eax
    sub esp,4
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    call $_intern
    add esp,8
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_registerproto
    add esp,16
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,58
    pop ecx
    mov [ecx],al
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,32
    pop ecx
    mov [ecx],al
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b1475
__b1478:
    xor eax,eax
    leave
    ret
section .text
global $_builtin
$_builtin:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1539: db 115,116,100,105,111,46,104,0
section .text
    mov eax,__b1539
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b1535
    sub esp,12
section .data
__b1544: db 103,101,116,99,104,97,114,58,105,32,112,117,116,99,104,97,114,58,105,105,32,112,117,116,115,58,105,112,32,112,114,105,110,116,102,58,43,105,112,32,102,112,114,105,110,116,102,58,43,105,112,112,32,115,112,114,105,110,116,102,58,43,105,112,112,32,115,99,97,110,102,58,43,105,112,32,102,115,99,97,110,102,58,43,105,112,112,32,115,115,99,97,110,102,58,43,105,112,112,32,102,111,112,101,110,58,112,112,112,32,102,99,108,111,115,101,58,105,112,32,102,103,101,116,115,58,112,112,105,112,32,102,103,101,116,99,58,105,112,32,102,112,117,116,99,58,105,105,112,32,102,112,117,116,115,58,105,112,112,32,102,101,114,114,111,114,58,105,112,32,102,101,111,102,58,105,112,32,102,102,108,117,115,104,58,105,112,32,102,114,101,97,100,58,117,112,117,117,112,32,102,119,114,105,116,101,58,117,112,117,117,112,32,102,115,101,101,107,58,105,112,105,105,32,102,116,101,108,108,58,105,112,32,114,101,119,105,110,100,58,118,112,32,99,108,101,97,114,101,114,114,58,118,112,32,112,101,114,114,111,114,58,118,112,32,114,101,109,111,118,101,58,105,112,32,114,101,110,97,109,101,58,105,112,112,32,117,110,103,101,116,99,58,105,105,112,32,116,109,112,102,105,108,101,58,112,32,0
section .text
    mov eax,__b1544
    push eax
    call $_catalog
    add esp,16
    mov eax,1
    leave
    ret
__b1535:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1553: db 115,116,100,108,105,98,46,104,0
section .text
    mov eax,__b1553
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b1549
    sub esp,12
section .data
__b1558: db 101,120,105,116,58,118,105,32,97,98,111,114,116,58,118,32,109,97,108,108,111,99,58,112,117,32,99,97,108,108,111,99,58,112,117,117,32,114,101,97,108,108,111,99,58,112,112,117,32,102,114,101,101,58,118,112,32,97,116,111,105,58,105,112,32,97,116,111,108,58,105,112,32,115,116,114,116,111,108,58,105,112,112,105,32,115,116,114,116,111,117,108,58,117,112,112,105,32,97,98,115,58,105,105,32,108,97,98,115,58,105,105,32,114,97,110,100,58,105,32,115,114,97,110,100,58,118,117,32,103,101,116,101,110,118,58,112,112,32,115,121,115,116,101,109,58,105,112,32,0
section .text
    mov eax,__b1558
    push eax
    call $_catalog
    add esp,16
    mov eax,1
    leave
    ret
__b1549:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1567: db 115,116,114,105,110,103,46,104,0
section .text
    mov eax,__b1567
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b1563
    sub esp,12
section .data
__b1572: db 115,116,114,108,101,110,58,117,112,32,115,116,114,99,109,112,58,105,112,112,32,115,116,114,110,99,109,112,58,105,112,112,117,32,115,116,114,99,104,114,58,112,112,105,32,115,116,114,114,99,104,114,58,112,112,105,32,115,116,114,115,116,114,58,112,112,112,32,115,116,114,99,112,121,58,112,112,112,32,115,116,114,110,99,112,121,58,112,112,112,117,32,115,116,114,99,97,116,58,112,112,112,32,115,116,114,110,99,97,116,58,112,112,112,117,32,109,101,109,99,112,121,58,112,112,112,117,32,109,101,109,109,111,118,101,58,112,112,112,117,32,109,101,109,115,101,116,58,112,112,105,117,32,109,101,109,99,109,112,58,105,112,112,117,32,109,101,109,99,104,114,58,112,112,105,117,32,115,116,114,116,111,107,58,112,112,112,32,115,116,114,101,114,114,111,114,58,112,105,32,115,116,114,115,112,110,58,117,112,112,32,115,116,114,99,115,112,110,58,117,112,112,32,115,116,114,112,98,114,107,58,112,112,112,32,0
section .text
    mov eax,__b1572
    push eax
    call $_catalog
    add esp,16
    mov eax,1
    leave
    ret
__b1563:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1581: db 99,116,121,112,101,46,104,0
section .text
    mov eax,__b1581
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b1577
    sub esp,12
section .data
__b1586: db 105,115,97,108,110,117,109,58,105,105,32,105,115,97,108,112,104,97,58,105,105,32,105,115,99,110,116,114,108,58,105,105,32,105,115,100,105,103,105,116,58,105,105,32,105,115,103,114,97,112,104,58,105,105,32,105,115,108,111,119,101,114,58,105,105,32,105,115,112,114,105,110,116,58,105,105,32,105,115,112,117,110,99,116,58,105,105,32,105,115,115,112,97,99,101,58,105,105,32,105,115,117,112,112,101,114,58,105,105,32,105,115,120,100,105,103,105,116,58,105,105,32,116,111,108,111,119,101,114,58,105,105,32,116,111,117,112,112,101,114,58,105,105,32,0
section .text
    mov eax,__b1586
    push eax
    call $_catalog
    add esp,16
    mov eax,1
    leave
    ret
__b1577:
    mov eax,0
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_cleanline
$_cleanline:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,0
    mov [ebp-4],eax
__b1595:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    jz __b1598
    lea eax,[ebp+12]
    mov eax,[eax]
    mov eax,[eax]
    test eax,eax
    jz __b1599
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1607: db 42,47,0
section .text
    mov eax,__b1607
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
    test eax,eax
    jz __b1603
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,32
    pop ecx
    mov [ecx],al
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b1603:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,32
    pop ecx
    mov [ecx],al
    jmp __b1600
__b1599:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b1624
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,92
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b1632
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
__b1632:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1628
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b1629
__b1628:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,34
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b1637
    lea eax,[ebp-4]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b1637:
__b1629:
    jmp __b1625
__b1624:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1649: db 47,47,0
section .text
    mov eax,__b1649
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
    test eax,eax
    jz __b1645
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],al
    mov eax,0
    leave
    ret
__b1645:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1662: db 47,42,0
section .text
    mov eax,__b1662
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
    test eax,eax
    jz __b1658
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,32
    pop ecx
    mov [ecx],al
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,32
    pop ecx
    mov [ecx],al
__b1658:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,34
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b1679
    lea eax,[ebp-4]
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
__b1679:
__b1625:
__b1600:
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b1595
__b1598:
    xor eax,eax
    leave
    ret
section .text
global $_guard
$_guard:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov [ebp-4],eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    mov [ebp-8],eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1691: db 105,102,110,100,101,102,0
section .text
    mov eax,__b1691
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
    mov [ebp-12],eax
    xor eax,eax
    mov [ebp-16],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    jnz __b1696
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1697: db 105,102,100,101,102,0
section .text
    mov eax,__b1697
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
__b1696:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1692
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,64
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b1698
    sub esp,12
section .data
__b1706: db 99,111,110,100,105,116,105,111,110,97,108,32,110,101,115,116,105,110,103,32,116,111,111,32,100,101,101,112,0
section .text
    mov eax,__b1706
    push eax
    call $_die
    add esp,16
__b1698:
    lea eax,[ebp-16]
    push eax
    sub esp,4
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,5
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_tokenize
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-16]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b1715
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
__b1715:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b1716
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_alpha
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
__b1716:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1711
    sub esp,12
section .data
__b1721: db 101,120,112,101,99,116,101,100,32,109,97,99,114,111,32,110,97,109,101,0
section .text
    mov eax,__b1721
    push eax
    call $_die
    add esp,16
__b1711:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    and eax,ecx
    test eax,eax
    jz __b1726
    sub esp,8
    lea eax,[ebp-16]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    call $_macrofind
    add esp,12
    push eax
    mov eax,0
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
__b1726:
    test eax,eax
    setne al
    movzx eax,al
    pop ecx
    mov [ecx],al
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b1693
__b1692:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1735: db 101,108,115,101,0
section .text
    mov eax,__b1735
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
    test eax,eax
    jz __b1731
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b1740
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    and eax,ecx
__b1740:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1736
    sub esp,12
section .data
__b1745: db 117,110,101,120,112,101,99,116,101,100,32,35,101,108,115,101,0
section .text
    mov eax,__b1745
    push eax
    call $_die
    add esp,16
__b1736:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,2
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    and eax,ecx
    test eax,eax
    jz __b1750
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    test eax,eax
    sete al
    movzx eax,al
__b1750:
    test eax,eax
    setne al
    movzx eax,al
    mov ecx,eax
    pop eax
    or eax,ecx
    pop ecx
    mov [ecx],al
    jmp __b1732
__b1731:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1755: db 101,110,100,105,102,0
section .text
    mov eax,__b1755
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
    test eax,eax
    jz __b1751
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1756
    sub esp,12
section .data
__b1764: db 117,110,101,120,112,101,99,116,101,100,32,35,101,110,100,105,102,0
section .text
    mov eax,__b1764
    push eax
    call $_die
    add esp,16
__b1756:
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b1752
__b1751:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1773: db 105,102,0
section .text
    mov eax,__b1773
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
    test eax,eax
    jnz __b1774
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1775: db 101,108,105,102,0
section .text
    mov eax,__b1775
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
__b1774:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1769
    sub esp,12
section .data
__b1780: db 111,110,108,121,32,35,105,102,100,101,102,32,97,110,100,32,35,105,102,110,100,101,102,32,115,117,112,112,111,114,116,101,100,0
section .text
    mov eax,__b1780
    push eax
    call $_die
    add esp,16
__b1769:
    mov eax,0
    leave
    ret
__b1752:
__b1732:
__b1693:
    mov eax,1
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_headerline
$_headerline:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    xor eax,eax
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_cleanline
    add esp,16
    lea eax,[ebp+8]
    push eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_skip
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,35
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b1797
    lea eax,[ebp+8]
    push eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_skip
    add esp,12
    pop ecx
    mov [ecx],eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_guard
    add esp,16
    test eax,eax
    jnz __b1809
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    and eax,ecx
    test eax,eax
    sete al
    movzx eax,al
__b1809:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1805
    mov eax,0
    leave
    ret
__b1805:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1818: db 105,110,99,108,117,100,101,0
section .text
    mov eax,__b1818
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
    test eax,eax
    jz __b1814
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,7
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_skip
    add esp,16
    push eax
    mov eax,0
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    push eax
    mov eax,1
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+12]
    mov [esp+0],eax
    mov eax,[esp+4]
    xchg eax,[esp+8]
    mov [esp+4],eax
    call $_insert
    add esp,16
    mov eax,0
    leave
    ret
__b1814:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b1831: db 100,101,102,105,110,101,0
section .text
    mov eax,__b1831
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
    test eax,eax
    jz __b1827
    sub esp,8
    sub esp,4
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,6
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_skip
    add esp,8
    push eax
    mov eax,1
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_newmacro
    add esp,16
    mov eax,0
    leave
    ret
__b1827:
    sub esp,12
section .data
__b1844: db 117,110,115,117,112,112,111,114,116,101,100,32,67,32,100,105,114,101,99,116,105,118,101,0
section .text
    mov eax,__b1844
    push eax
    call $_die
    add esp,16
__b1797:
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    and eax,ecx
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1845
    mov eax,0
    leave
    ret
__b1845:
    lea eax,[ebp-4]
    push eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_expanded
    add esp,12
    pop ecx
    mov [ecx],eax
__b1857:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b1860
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b1865: db 59,0
section .text
    mov eax,__b1865
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    jz __b1861
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    test eax,eax
    jz __b1866
    sub esp,12
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    call $_declaration
    add esp,16
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b1866:
    jmp __b1862
__b1861:
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b1886: db 123,0
section .text
    mov eax,__b1886
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
    test eax,eax
    jnz __b1887
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b1888: db 125,0
section .text
    mov eax,__b1888
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_isword
    add esp,16
__b1887:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1882
    sub esp,12
section .data
__b1893: db 101,120,112,101,99,116,101,100,32,112,114,111,116,111,116,121,112,101,115,32,111,110,108,121,0
section .text
    mov eax,__b1893
    push eax
    call $_die
    add esp,16
__b1882:
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    push eax
    sub esp,8
    mov eax,8
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b1862:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b1857
__b1860:
    xor eax,eax
    leave
    ret
section .text
global $_insert
$_insert:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,34
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    mov [ebp-4],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    mov [ebp-8],eax
    mov eax,62
    mov [ebp-12],eax
    xor eax,eax
    mov [ebp-16],eax
    xor eax,eax
    mov [ebp-20],eax
    mov eax,$_lineno
    mov eax,[eax]
    mov [ebp-24],eax
    lea eax,[ebp+16]
    mov eax,[eax]
    push eax
    mov eax,32
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b1918
    sub esp,12
section .data
__b1926: db 105,110,99,108,117,100,101,32,110,101,115,116,105,110,103,32,101,120,99,101,101,100,115,32,51,50,0
section .text
    mov eax,__b1926
    push eax
    call $_die
    add esp,16
__b1918:
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b1931
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,60
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
__b1931:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1927
    sub esp,12
section .data
__b1936: db 101,120,112,101,99,116,101,100,32,105,110,99,108,117,100,101,32,112,97,116,104,0
section .text
    mov eax,__b1936
    push eax
    call $_die
    add esp,16
__b1927:
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b1941
    lea eax,[ebp-12]
    push eax
    mov eax,34
    pop ecx
    mov [ecx],eax
__b1941:
__b1949:
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    jz __b1953
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
__b1953:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1952
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b1949
__b1952:
    lea eax,[ebp-8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b1962
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b1962:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1958
    sub esp,12
section .data
__b1967: db 98,97,100,32,105,110,99,108,117,100,101,32,112,97,116,104,0
section .text
    mov eax,__b1967
    push eax
    call $_die
    add esp,16
__b1958:
    lea eax,[ebp-16]
    push eax
    sub esp,8
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_skip
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-16]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,59
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b1972
    lea eax,[ebp-16]
    push eax
    sub esp,8
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_skip
    add esp,12
    pop ecx
    mov [ecx],eax
__b1972:
    lea eax,[ebp-16]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    jz __b1984
    lea eax,[ebp-16]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,35
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
__b1984:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1985
    sub esp,8
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
section .data
__b1986: db 47,47,0
section .text
    mov eax,__b1986
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
__b1985:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1980
    sub esp,12
section .data
__b1991: db 101,120,116,114,97,32,105,110,99,108,117,100,101,32,116,101,120,116,0
section .text
    mov eax,__b1991
    push eax
    call $_die
    add esp,16
__b1980:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],al
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2000
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_builtin
    add esp,16
__b2000:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b1996
    mov eax,0
    leave
    ret
__b1996:
    lea eax,[ebp-20]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b2009
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    sub eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,46
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b2009:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2010
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,32
    mov ecx,eax
    pop eax
    or eax,ecx
    push eax
    mov eax,104
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b2010:
    test eax,eax
    setne al
    movzx eax,al
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+20]
    mov eax,[eax]
    test eax,eax
    jz __b2015
    lea eax,[ebp-20]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
__b2015:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2011
    sub esp,12
section .data
__b2020: db 67,32,104,101,97,100,101,114,115,32,109,97,121,32,105,110,99,108,117,100,101,32,111,110,108,121,32,46,104,32,105,110,116,101,114,102,97,99,101,115,0
section .text
    mov eax,__b2020
    push eax
    call $_die
    add esp,16
__b2011:
extern $_pp_open
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_pp_open
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2021
    sub esp,12
section .data
__b2029: db 99,97,110,110,111,116,32,111,112,101,110,32,105,110,99,108,117,100,101,32,111,114,32,114,101,99,117,114,115,105,118,101,32,115,111,117,114,99,101,0
section .text
    mov eax,__b2029
    push eax
    call $_die
    add esp,16
__b2021:
    mov eax,$_lineno
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    sub esp,4
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-20]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_readfile
    add esp,16
extern $_pp_close
    call $_pp_close
    mov eax,$_lineno
    push eax
    lea eax,[ebp-24]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_sourceline
$_sourceline:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+12]
    mov eax,[eax]
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
__b2046:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,32
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jnz __b2050
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,9
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b2050:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2049
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,3
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,9
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b2046
__b2049:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b2063: db 105,110,99,108,117,100,101,0
section .text
    mov eax,__b2063
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
    test eax,eax
    jz __b2059
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,7
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_skip
    add esp,16
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+12]
    mov [esp+0],eax
    mov eax,[esp+4]
    xchg eax,[esp+8]
    mov [esp+4],eax
    call $_insert
    add esp,16
    mov eax,0
    leave
    ret
__b2059:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b2076: db 100,101,102,105,110,101,0
section .text
    mov eax,__b2076
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_directive
    add esp,16
    test eax,eax
    jz __b2072
    sub esp,8
    sub esp,4
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,6
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_skip
    add esp,8
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_newmacro
    add esp,16
    mov eax,0
    leave
    ret
__b2072:
    lea eax,[ebp-8]
    push eax
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_expanded
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2089
    mov eax,0
    leave
    ret
__b2089:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,$_indents
    mov eax,[eax]
    push eax
    mov eax,$_indent
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
    test eax,eax
    jz __b2097
    mov eax,$_indent
    push eax
    mov eax,$_indent
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,$_indent
    mov eax,[eax]
    push eax
    mov eax,512
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b2105
    sub esp,12
section .data
__b2113: db 105,110,100,101,110,116,97,116,105,111,110,32,108,105,109,105,116,0
section .text
    mov eax,__b2113
    push eax
    call $_die
    add esp,16
__b2105:
    mov eax,$_indents
    mov eax,[eax]
    push eax
    mov eax,$_indent
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    sub esp,12
section .data
__b2122: db 123,0
section .text
    mov eax,__b2122
    push eax
    call $_intern
    add esp,4
    push eax
    call $_add
    add esp,16
    jmp __b2098
__b2097:
__b2123:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,$_indents
    mov eax,[eax]
    push eax
    mov eax,$_indent
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b2126
    mov eax,$_indent
    push eax
    mov eax,$_indent
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    sub esp,12
section .data
__b2135: db 125,0
section .text
    mov eax,__b2135
    push eax
    call $_intern
    add esp,4
    push eax
    call $_add
    add esp,16
    jmp __b2123
__b2126:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,$_indents
    mov eax,[eax]
    push eax
    mov eax,$_indent
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b2136
    sub esp,12
section .data
__b2144: db 98,97,100,32,105,110,100,101,110,116,97,116,105,111,110,0
section .text
    mov eax,__b2144
    push eax
    call $_die
    add esp,16
__b2136:
__b2098:
__b2145:
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    jz __b2148
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    call $_add
    add esp,16
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    jmp __b2145
__b2148:
    sub esp,8
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
section .data
__b2165: db 59,0
section .text
    mov eax,__b2165
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2161
    sub esp,12
section .data
__b2170: db 59,0
section .text
    mov eax,__b2170
    push eax
    call $_intern
    add esp,4
    push eax
    call $_add
    add esp,16
__b2161:
    xor eax,eax
    leave
    ret
section .text
global $_readfile
$_readfile:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_states
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,84
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    mov [ebp-4],eax
    lea eax,[ebp+16]
    mov eax,[eax]
    test eax,eax
    jz __b2171
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,1
    pop ecx
    mov [ecx],al
__b2171:
__b2195:
    sub esp,12
    mov eax,$_buffer
    mov eax,[eax]
    push eax
    call $_readline
    add esp,16
    test eax,eax
    jz __b2198
    mov eax,$_lineno
    push eax
    mov eax,$_lineno
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,$_cursor
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+16]
    mov eax,[eax]
    test eax,eax
    jz __b2207
    sub esp,4
    mov eax,$_buffer
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_headerline
    add esp,16
    jmp __b2208
__b2207:
    sub esp,4
    mov eax,$_buffer
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_sourceline
    add esp,16
__b2208:
    jmp __b2195
__b2198:
    lea eax,[ebp+16]
    mov eax,[eax]
    test eax,eax
    jz __b2223
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    test eax,eax
    jnz __b2224
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
__b2224:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b2225
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
__b2225:
    test eax,eax
    setne al
    movzx eax,al
__b2223:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2219
    sub esp,12
section .data
__b2230: db 105,110,99,111,109,112,108,101,116,101,32,67,32,104,101,97,100,101,114,0
section .text
    mov eax,__b2230
    push eax
    call $_die
    add esp,16
__b2219:
    xor eax,eax
    leave
    ret
section .text
global $_lex
$_lex:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,4
    mov eax,0
    push eax
    mov eax,0
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_readfile
    add esp,16
__b2235:
    mov eax,$_indent
    mov eax,[eax]
    test eax,eax
    jz __b2238
    sub esp,12
section .data
__b2243: db 125,0
section .text
    mov eax,__b2243
    push eax
    call $_intern
    add esp,4
    push eax
    call $_add
    add esp,16
    mov eax,$_indent
    push eax
    mov eax,$_indent
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b2235
__b2238:
    xor eax,eax
    leave
    ret
section .text
global $_peek
$_peek:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_pos
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,$_total
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b2248
section .data
__b2256: db 0
section .text
    mov eax,__b2256
    leave
    ret
__b2248:
    lea eax,[ebp+8]
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,$_arena
    push eax
    mov eax,$_tokens
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    sub eax,ecx
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    and eax,ecx
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    shl eax,cl
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,32767
    mov ecx,eax
    pop eax
    and eax,ecx
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_take
$_take:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,8
    sub esp,4
    mov eax,0
    push eax
    call $_peek
    add esp,8
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2265
    mov eax,0
    leave
    ret
__b2265:
    mov eax,$_pos
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,1
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_need
$_need:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2281
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_die
    add esp,16
__b2281:
    xor eax,eax
    leave
    ret
section .text
global $_getid
$_getid:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    mov eax,0
    push eax
    call $_peek
    add esp,16
    mov [ebp-4],eax
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b2293: db 98,121,116,101,0
section .text
    mov eax,__b2293
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jnz __b2294
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b2295: db 114,101,115,101,114,118,101,0
section .text
    mov eax,__b2295
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b2294:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b2296
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b2297: db 87,79,82,68,83,73,90,69,0
section .text
    mov eax,__b2297
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b2296:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2289
    sub esp,12
section .data
__b2302: db 114,101,115,101,114,118,101,100,32,119,111,114,100,0
section .text
    mov eax,__b2302
    push eax
    call $_die
    add esp,16
__b2289:
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_alpha
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b2307
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_length
    add esp,16
    push eax
    mov eax,63
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
__b2307:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b2308
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b2309: db 95,95,98,0
section .text
    mov eax,__b2309
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
__b2308:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2303
    sub esp,12
section .data
__b2314: db 105,100,101,110,116,105,102,105,101,114,32,101,120,112,101,99,116,101,100,0
section .text
    mov eax,__b2314
    push eax
    call $_die
    add esp,16
__b2303:
    mov eax,$_pos
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_lookup
$_lookup:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_symbols
    mov eax,[eax]
    mov [ebp-4],eax
__b2323:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,$_symbols
    mov eax,[eax]
    push eax
    mov eax,$_names
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b2326
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b2327
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
__b2327:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b2323
__b2326:
    mov eax,0
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_bindsym
$_bindsym:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_symbols
    mov eax,[eax]
    push eax
    mov eax,$_names
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    mov [ebp-4],eax
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_lookup
    add esp,16
    test eax,eax
    jnz __b2347
    mov eax,$_names
    mov eax,[eax]
    push eax
    mov eax,256
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
__b2347:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b2348
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,5
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b2349
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_prototype
    add esp,16
__b2349:
    test eax,eax
    setne al
    movzx eax,al
__b2348:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2343
    sub esp,12
section .data
__b2354: db 100,117,112,108,105,99,97,116,101,32,115,121,109,98,111,108,32,111,114,32,115,121,109,98,111,108,32,108,105,109,105,116,0
section .text
    mov eax,__b2354
    push eax
    call $_die
    add esp,16
__b2343:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    lea eax,[ebp+16]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,$_names
    push eax
    mov eax,$_names
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_category
$_category:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
section .data
__b2379: db 114,101,115,101,114,118,101,0
section .text
    mov eax,__b2379
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b2375
    mov eax,8
    leave
    ret
__b2375:
    sub esp,12
section .data
__b2388: db 102,117,108,108,0
section .text
    mov eax,__b2388
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b2384
    mov eax,1
    leave
    ret
__b2384:
    sub esp,12
section .data
__b2397: db 100,111,117,98,108,101,0
section .text
    mov eax,__b2397
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b2393
    mov eax,2
    leave
    ret
__b2393:
    sub esp,12
section .data
__b2406: db 102,111,117,114,116,104,0
section .text
    mov eax,__b2406
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b2402
    mov eax,4
    leave
    ret
__b2402:
    mov eax,0
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_scan
$_scan:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    xor eax,eax
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    xor eax,eax
    mov [ebp-16],eax
__b2415:
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,$_total
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b2418
    lea eax,[ebp-4]
    push eax
    sub esp,12
    call $_category
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    push eax
    sub esp,12
    call $_getid
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b2427
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b2431
    sub esp,12
section .data
__b2439: db 91,0
section .text
    mov eax,__b2439
    push eax
    call $_need
    add esp,16
    lea eax,[ebp-12]
    push eax
    sub esp,12
    call $_number
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jnz __b2448
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4194304
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
__b2448:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2444
    sub esp,12
section .data
__b2453: db 114,101,115,101,114,118,101,32,115,105,122,101,0
section .text
    mov eax,__b2453
    push eax
    call $_die
    add esp,16
__b2444:
    sub esp,12
section .data
__b2458: db 93,0
section .text
    mov eax,__b2458
    push eax
    call $_need
    add esp,16
    sub esp,4
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_bindsym
    add esp,16
    jmp __b2432
__b2431:
    sub esp,4
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_bindsym
    add esp,16
__b2432:
    sub esp,12
section .data
__b2471: db 59,0
section .text
    mov eax,__b2471
    push eax
    call $_need
    add esp,16
    jmp __b2428
__b2427:
    sub esp,12
section .data
__b2476: db 40,0
section .text
    mov eax,__b2476
    push eax
    call $_need
    add esp,16
    lea eax,[ebp-12]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    sub esp,12
section .data
__b2485: db 41,0
section .text
    mov eax,__b2485
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2481
__b2486:
    mov eax,1
    test eax,eax
    jz __b2489
    call $_getid
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    sub esp,12
section .data
__b2502: db 41,0
section .text
    mov eax,__b2502
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b2498
    jmp __b2489
__b2498:
    sub esp,12
section .data
__b2511: db 44,0
section .text
    mov eax,__b2511
    push eax
    call $_need
    add esp,16
    jmp __b2486
__b2489:
__b2481:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,128
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
    test eax,eax
    jz __b2512
    sub esp,12
section .data
__b2520: db 116,111,111,32,109,97,110,121,32,112,97,114,97,109,101,116,101,114,115,0
section .text
    mov eax,__b2520
    push eax
    call $_die
    add esp,16
__b2512:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+12]
    mov [esp+0],eax
    mov eax,[esp+4]
    xchg eax,[esp+8]
    mov [esp+4],eax
    call $_checkproto
    add esp,16
    sub esp,4
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,5
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_bindsym
    add esp,16
    sub esp,12
section .data
__b2533: db 59,0
section .text
    mov eax,__b2533
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b2538: db 123,0
section .text
    mov eax,__b2538
    push eax
    call $_need
    add esp,16
    lea eax,[ebp-16]
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
__b2543:
    lea eax,[ebp-16]
    mov eax,[eax]
    test eax,eax
    jz __b2546
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,$_total
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b2547
    sub esp,12
section .data
__b2555: db 117,110,102,105,110,105,115,104,101,100,32,102,117,110,99,116,105,111,110,0
section .text
    mov eax,__b2555
    push eax
    call $_die
    add esp,16
__b2547:
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    sub esp,4
    mov eax,0
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b2560: db 123,0
section .text
    mov eax,__b2560
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,8
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    sub esp,4
    mov eax,0
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b2561: db 125,0
section .text
    mov eax,__b2561
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,8
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,$_pos
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b2543
__b2546:
__b2428:
    jmp __b2415
__b2418:
    mov eax,$_globals
    push eax
    mov eax,$_names
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,$_pos
    push eax
    mov eax,$_first
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_out
$_out:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
__b2574:
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    jz __b2577
extern $_output
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    call $_output
    add esp,16
    lea eax,[ebp+8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b2574
__b2577:
    xor eax,eax
    leave
    ret
section .text
global $_num
$_num:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,10
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b2586
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,10
    mov ecx,eax
    pop eax
    xor edx,edx
    div ecx
    push eax
    call $_num
    add esp,16
__b2586:
    sub esp,12
    mov eax,48
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,10
    mov ecx,eax
    pop eax
    xor edx,edx
    div ecx
    mov eax,edx
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_output
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_line
$_line:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_out
    add esp,16
    sub esp,12
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    call $_num
    add esp,16
    sub esp,12
    mov eax,10
    push eax
    call $_output
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_label
$_label:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_serial
    push eax
    mov eax,$_serial
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,$_serial
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_mark
$_mark:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
section .data
__b2622: db 72,67,67,95,76,0
section .text
    mov eax,__b2622
    push eax
    call $_out
    add esp,16
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_num
    add esp,16
    sub esp,12
section .data
__b2631: db 58,10,0
section .text
    mov eax,__b2631
    push eax
    call $_out
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_jump
$_jump:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+12]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2632
    sub esp,12
section .data
__b2640: db 105,110,118,97,108,105,100,32,108,111,111,112,32,99,111,110,116,114,111,108,0
section .text
    mov eax,__b2640
    push eax
    call $_die
    add esp,16
__b2632:
    sub esp,12
section .data
__b2645: db 32,32,32,32,0
section .text
    mov eax,__b2645
    push eax
    call $_out
    add esp,16
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_out
    add esp,16
    sub esp,8
section .data
__b2654: db 32,72,67,67,95,76,0
section .text
    mov eax,__b2654
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_pushval
$_pushval:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
section .data
__b2659: db 32,32,32,32,80,85,83,72,32,82,48,10,0
section .text
    mov eax,__b2659
    push eax
    call $_out
    add esp,16
    mov eax,$_depth
    push eax
    mov eax,$_depth
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_popval
$_popval:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,8
section .data
__b2668: db 32,32,32,32,80,79,80,32,82,0
section .text
    mov eax,__b2668
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    mov eax,$_depth
    push eax
    mov eax,$_depth
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_loadword
$_loadword:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
section .data
__b2677: db 32,32,32,32,76,79,65,68,73,32,82,55,32,50,10,32,32,32,32,65,68,68,32,82,55,32,82,48,10,32,32,32,32,76,79,65,68,32,82,48,32,82,48,32,49,10,32,32,32,32,76,79,65,68,73,32,82,56,32,49,54,10,32,32,32,32,83,72,76,32,82,48,32,82,56,10,32,32,32,32,76,79,65,68,32,82,57,32,82,55,32,49,10,32,32,32,32,79,82,32,82,48,32,82,57,10,0
section .text
    mov eax,__b2677
    push eax
    call $_out
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_storeword
$_storeword:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
section .data
__b2682: db 32,32,32,32,77,79,86,32,82,57,32,82,48,10,32,32,32,32,76,79,65,68,73,32,82,56,32,49,54,10,32,32,32,32,83,72,82,32,82,57,32,82,56,10,32,32,32,32,83,84,79,82,69,32,82,53,32,82,57,32,49,10,32,32,32,32,76,79,65,68,73,32,82,55,32,50,10,32,32,32,32,65,68,68,32,82,55,32,82,53,10,32,32,32,32,83,84,79,82,69,32,82,55,32,82,48,32,49,10,0
section .text
    mov eax,__b2682
    push eax
    call $_out
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_localaddr
$_localaddr:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,8
section .data
__b2687: db 32,32,32,32,76,79,65,68,73,32,82,53,32,0
section .text
    mov eax,__b2687
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b2692: db 32,32,32,32,65,68,68,32,82,53,32,82,49,53,10,0
section .text
    mov eax,__b2692
    push eax
    call $_out
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_staticaddr
$_staticaddr:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,8
section .data
__b2697: db 32,32,32,32,76,79,65,68,73,32,82,48,32,64,100,97,116,97,58,0
section .text
    mov eax,__b2697
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b2702: db 32,32,32,32,65,68,68,32,82,48,32,82,49,52,10,0
section .text
    mov eax,__b2702
    push eax
    call $_out
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_constant
$_constant:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,16777215
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setbe al
    movzx eax,al
    test eax,eax
    jz __b2703
    sub esp,8
section .data
__b2711: db 32,32,32,32,76,79,65,68,73,32,82,48,32,0
section .text
    mov eax,__b2711
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    jmp __b2704
__b2703:
    sub esp,8
section .data
__b2716: db 32,32,32,32,76,79,65,68,73,32,82,48,32,0
section .text
    mov eax,__b2716
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    shr eax,cl
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b2721: db 32,32,32,32,76,79,65,68,73,32,82,49,48,32,49,54,10,32,32,32,32,83,72,76,32,82,48,32,82,49,48,10,0
section .text
    mov eax,__b2721
    push eax
    call $_out
    add esp,16
    sub esp,8
section .data
__b2726: db 32,32,32,32,76,79,65,68,73,32,82,49,48,32,0
section .text
    mov eax,__b2726
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,65535
    mov ecx,eax
    pop eax
    and eax,ecx
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b2731: db 32,32,32,32,79,82,32,82,48,32,82,49,48,10,0
section .text
    mov eax,__b2731
    push eax
    call $_out
    add esp,16
__b2704:
    xor eax,eax
    leave
    ret
section .text
global $_truth
$_truth:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    call $_label
    mov [ebp-4],eax
    call $_label
    mov [ebp-8],eax
    lea eax,[ebp+8]
    mov eax,[eax]
    test eax,eax
    jz __b2732
    sub esp,8
section .data
__b2740: db 74,78,90,32,82,48,0
section .text
    mov eax,__b2740
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    jmp __b2733
__b2732:
    sub esp,8
section .data
__b2745: db 74,90,32,82,48,0
section .text
    mov eax,__b2745
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
__b2733:
    sub esp,12
    mov eax,1
    push eax
    call $_constant
    add esp,16
    sub esp,8
section .data
__b2754: db 74,77,80,0
section .text
    mov eax,__b2754
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,12
    mov eax,0
    push eax
    call $_constant
    add esp,16
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_literal
$_literal:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    mov eax,0
    push eax
    call $_peek
    add esp,16
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    mov [ebp-4],eax
    mov eax,$_used
    mov eax,[eax]
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    mov eax,$_pos
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b2771:
    lea eax,[ebp-4]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,34
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b2774
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    movzx eax,byte [eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,92
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b2783
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    movzx eax,byte [eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    sub esp,8
section .data
__b2799: db 110,114,116,48,92,34,0
section .text
    mov eax,__b2799
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_has
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2795
    sub esp,12
section .data
__b2804: db 98,97,100,32,101,115,99,97,112,101,0
section .text
    mov eax,__b2804
    push eax
    call $_die
    add esp,16
__b2795:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,110
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b2805
    lea eax,[ebp-12]
    push eax
    mov eax,10
    pop ecx
    mov [ecx],eax
__b2805:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,114
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b2813
    lea eax,[ebp-12]
    push eax
    mov eax,13
    pop ecx
    mov [ecx],eax
__b2813:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,116
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b2821
    lea eax,[ebp-12]
    push eax
    mov eax,9
    pop ecx
    mov [ecx],eax
__b2821:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,48
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b2829
    lea eax,[ebp-12]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b2829:
__b2783:
    mov eax,$_used
    mov eax,[eax]
    push eax
    mov eax,16777214
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b2837
    sub esp,12
section .data
__b2845: db 100,97,116,97,32,108,105,109,105,116,0
section .text
    mov eax,__b2845
    push eax
    call $_die
    add esp,16
__b2837:
extern $_data_at
    sub esp,8
    mov eax,$_used
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_data_at
    add esp,16
    mov eax,$_used
    push eax
    mov eax,$_used
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b2771
__b2774:
    sub esp,8
    mov eax,$_used
    mov eax,[eax]
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_data_at
    add esp,16
    mov eax,$_used
    push eax
    mov eax,$_used
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    call $_staticaddr
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_number
$_number:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    mov eax,0
    push eax
    call $_peek
    add esp,16
    mov [ebp-4],eax
    mov eax,0
    mov [ebp-8],eax
    mov eax,10
    mov [ebp-12],eax
    xor eax,eax
    mov [ebp-16],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,48
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b2866
    lea eax,[ebp-12]
    push eax
    mov eax,8
    pop ecx
    mov [ecx],eax
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b2878: db 48,120,0
section .text
    mov eax,__b2878
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
    test eax,eax
    jnz __b2879
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
section .data
__b2880: db 48,88,0
section .text
    mov eax,__b2880
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_starts
    add esp,16
__b2879:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2874
    lea eax,[ebp-12]
    push eax
    mov eax,16
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b2874:
__b2866:
    lea eax,[ebp-4]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2889
    sub esp,12
section .data
__b2897: db 98,97,100,32,110,117,109,98,101,114,0
section .text
    mov eax,__b2897
    push eax
    call $_die
    add esp,16
__b2889:
__b2898:
    lea eax,[ebp-4]
    mov eax,[eax]
    movzx eax,byte [eax]
    test eax,eax
    jz __b2901
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    movzx eax,byte [eax]
    pop ecx
    mov [ecx],eax
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    call $_digit
    add esp,16
    test eax,eax
    jz __b2906
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,48
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b2907
__b2906:
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,32
    mov ecx,eax
    pop eax
    or eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,97
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jnz __b2922
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,102
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
__b2922:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2918
    sub esp,12
section .data
__b2927: db 98,97,100,32,100,105,103,105,116,0
section .text
    mov eax,__b2927
    push eax
    call $_die
    add esp,16
__b2918:
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,87
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
__b2907:
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jnz __b2936
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,4294967295
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    xor edx,edx
    div ecx
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
__b2936:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2932
    sub esp,12
section .data
__b2941: db 98,97,100,32,110,117,109,98,101,114,0
section .text
    mov eax,__b2941
    push eax
    call $_die
    add esp,16
__b2932:
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b2898
__b2901:
    mov eax,$_pos
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_loc
$_loc:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    call $_getid
    mov [ebp-4],eax
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_lookup
    add esp,16
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    xor eax,eax
    mov [ebp-16],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2958
    sub esp,12
section .data
__b2966: db 117,110,107,110,111,119,110,32,118,97,114,105,97,98,108,101,0
section .text
    mov eax,__b2966
    push eax
    call $_die
    add esp,16
__b2958:
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,6
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b2971
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    mov eax,$_extra
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_localaddr
    add esp,16
    sub esp,12
section .data
__b2983: db 32,32,32,32,77,79,86,32,82,48,32,82,53,10,0
section .text
    mov eax,__b2983
    push eax
    call $_out
    add esp,16
    mov eax,4
    leave
    ret
__b2971:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,5
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jnz __b2992
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b2992:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b2988
    sub esp,12
section .data
__b2997: db 101,120,112,101,99,116,101,100,32,118,97,114,105,97,98,108,101,0
section .text
    mov eax,__b2997
    push eax
    call $_die
    add esp,16
__b2988:
    sub esp,12
section .data
__b3002: db 91,0
section .text
    mov eax,__b3002
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b2998
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    call $_staticaddr
    add esp,16
    mov eax,4
    leave
    ret
__b2998:
    sub esp,12
    mov eax,0
    push eax
    call $_peek
    add esp,4
    movzx eax,byte [eax]
    push eax
    call $_digit
    add esp,16
    test eax,eax
    jz __b3015
    sub esp,8
    sub esp,4
    mov eax,1
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b3016: db 93,0
section .text
    mov eax,__b3016
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3015:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3011
    lea eax,[ebp-16]
    push eax
    sub esp,12
    call $_number
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-16]
    mov eax,[eax]
    test eax,eax
    jz __b3025
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jnz __b3026
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
__b3026:
    test eax,eax
    setne al
    movzx eax,al
__b3025:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3021
    sub esp,12
section .data
__b3031: db 105,110,118,97,108,105,100,32,119,111,114,100,32,112,97,114,116,0
section .text
    mov eax,__b3031
    push eax
    call $_die
    add esp,16
__b3021:
    mov eax,$_pos
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3036
    mov eax,$_pos
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    call $_staticaddr
    add esp,16
    mov eax,4
    leave
    ret
__b3036:
__b3011:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3052
    sub esp,12
section .data
__b3060: db 102,117,108,108,32,104,97,115,32,110,111,32,112,97,114,116,115,0
section .text
    mov eax,__b3060
    push eax
    call $_die
    add esp,16
__b3052:
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
section .data
__b3069: db 93,0
section .text
    mov eax,__b3069
    push eax
    call $_need
    add esp,16
    sub esp,8
section .data
__b3074: db 32,32,32,32,76,79,65,68,73,32,82,53,32,0
section .text
    mov eax,__b3074
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b3079: db 32,32,32,32,76,79,65,68,73,32,82,55,32,72,67,67,95,76,48,10,32,32,32,32,74,71,84,32,82,48,32,82,53,32,82,55,10,32,32,32,32,77,79,86,32,82,54,32,82,48,10,0
section .text
    mov eax,__b3079
    push eax
    call $_out
    add esp,16
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    call $_staticaddr
    add esp,16
    lea eax,[ebp-16]
    push eax
    sub esp,12
    call $_label
    add esp,12
    pop ecx
    mov [ecx],eax
    sub esp,8
section .data
__b3092: db 74,90,32,82,54,0
section .text
    mov eax,__b3092
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
section .data
__b3097: db 32,32,32,32,77,79,86,32,82,53,32,82,54,10,32,32,32,32,76,79,65,68,73,32,82,55,32,49,10,32,32,32,32,83,85,66,32,82,53,32,82,55,10,0
section .text
    mov eax,__b3097
    push eax
    call $_out
    add esp,16
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3098
    sub esp,12
section .data
__b3106: db 32,32,32,32,83,72,76,32,82,53,32,82,55,10,0
section .text
    mov eax,__b3106
    push eax
    call $_out
    add esp,16
__b3098:
    sub esp,12
section .data
__b3111: db 32,32,32,32,65,68,68,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3111
    push eax
    call $_out
    add esp,16
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    mov eax,4
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    xor edx,edx
    div ecx
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_arity
$_arity:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,0
    mov [ebp-4],eax
    mov eax,0
    mov [ebp-8],eax
    mov eax,1
    mov [ebp-12],eax
    sub esp,8
    sub esp,4
    mov eax,0
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b3124: db 41,0
section .text
    mov eax,__b3124
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3120
    mov eax,0
    leave
    ret
__b3120:
__b3129:
    mov eax,$_pos
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,$_total
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b3132
    sub esp,8
    sub esp,4
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b3137: db 41,0
section .text
    mov eax,__b3137
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3133
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b3138
    lea eax,[ebp-12]
    mov eax,[eax]
    leave
    ret
__b3138:
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
__b3133:
    sub esp,8
    sub esp,4
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b3154: db 40,0
section .text
    mov eax,__b3154
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3150
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b3150:
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b3163
    sub esp,8
    sub esp,4
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b3164: db 44,0
section .text
    mov eax,__b3164
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3163:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3159
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b3159:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b3129
__b3132:
    sub esp,12
section .data
__b3177: db 109,105,115,115,105,110,103,32,41,0
section .text
    mov eax,__b3177
    push eax
    call $_die
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_invoke
$_invoke:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    call $_getid
    mov [ebp-4],eax
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_lookup
    add esp,16
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    xor eax,eax
    mov [ebp-16],eax
    sub esp,12
section .data
__b3182: db 40,0
section .text
    mov eax,__b3182
    push eax
    call $_need
    add esp,16
    lea eax,[ebp-12]
    push eax
    sub esp,12
    call $_arity
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b3187
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,0
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+12]
    mov [esp+0],eax
    mov eax,[esp+4]
    xchg eax,[esp+8]
    mov [esp+4],eax
    call $_checkproto
    add esp,16
    jmp __b3188
__b3187:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    mov eax,5
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jnz __b3199
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
__b3199:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3195
    sub esp,12
section .data
__b3204: db 98,97,100,32,102,117,110,99,116,105,111,110,32,99,97,108,108,0
section .text
    mov eax,__b3204
    push eax
    call $_die
    add esp,16
__b3195:
__b3188:
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    jz __b3205
    sub esp,8
section .data
__b3213: db 32,32,32,32,76,79,65,68,73,32,82,49,48,32,0
section .text
    mov eax,__b3213
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b3218: db 32,32,32,32,83,85,66,32,82,49,53,32,82,49,48,10,0
section .text
    mov eax,__b3218
    push eax
    call $_out
    add esp,16
    mov eax,$_extra
    push eax
    mov eax,$_extra
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b3205:
    lea eax,[ebp-16]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b3223:
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b3226
    jmp __b3225
__b3224:
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b3223
__b3225:
    lea eax,[ebp-16]
    mov eax,[eax]
    test eax,eax
    jz __b3227
    sub esp,12
section .data
__b3235: db 44,0
section .text
    mov eax,__b3235
    push eax
    call $_need
    add esp,16
__b3227:
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    call $_localaddr
    add esp,16
    call $_storeword
    jmp __b3224
__b3226:
    sub esp,12
section .data
__b3252: db 41,0
section .text
    mov eax,__b3252
    push eax
    call $_need
    add esp,16
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    jz __b3253
    sub esp,12
section .data
__b3261: db 32,32,32,32,77,79,86,32,82,49,50,32,82,49,53,10,0
section .text
    mov eax,__b3261
    push eax
    call $_out
    add esp,16
__b3253:
    lea eax,[ebp-16]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b3262:
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b3266
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
__b3266:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3265
    jmp __b3264
__b3263:
    lea eax,[ebp-16]
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b3262
__b3264:
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    call $_localaddr
    add esp,16
    sub esp,12
section .data
__b3275: db 32,32,32,32,77,79,86,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3275
    push eax
    call $_out
    add esp,16
    call $_loadword
    sub esp,12
section .data
__b3284: db 32,32,32,32,77,79,86,32,82,0
section .text
    mov eax,__b3284
    push eax
    call $_out
    add esp,16
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_num
    add esp,16
    sub esp,12
section .data
__b3293: db 32,82,48,10,0
section .text
    mov eax,__b3293
    push eax
    call $_out
    add esp,16
    jmp __b3263
__b3265:
    sub esp,12
section .data
__b3298: db 32,32,32,32,67,65,76,76,32,0
section .text
    mov eax,__b3298
    push eax
    call $_out
    add esp,16
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_out
    add esp,16
    sub esp,12
    mov eax,10
    push eax
    call $_output
    add esp,16
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    jz __b3307
    sub esp,8
section .data
__b3315: db 32,32,32,32,76,79,65,68,73,32,82,49,48,32,0
section .text
    mov eax,__b3315
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b3320: db 32,32,32,32,65,68,68,32,82,49,53,32,82,49,48,10,0
section .text
    mov eax,__b3320
    push eax
    call $_out
    add esp,16
    mov eax,$_extra
    push eax
    mov eax,$_extra
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
__b3307:
    xor eax,eax
    leave
    ret
section .text
global $_dataop
$_dataop:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_capacity
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b3325
    sub esp,12
section .data
__b3333: db 115,111,102,116,32,115,116,97,99,107,32,100,105,115,97,98,108,101,100,0
section .text
    mov eax,__b3333
    push eax
    call $_die
    add esp,16
__b3325:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3334
    call $_pushval
__b3334:
    sub esp,12
    mov eax,0
    push eax
    call $_staticaddr
    add esp,16
    sub esp,12
section .data
__b3350: db 32,32,32,32,77,79,86,32,82,52,32,82,48,10,0
section .text
    mov eax,__b3350
    push eax
    call $_out
    add esp,16
    call $_loadword
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3355
    sub esp,8
section .data
__b3363: db 32,32,32,32,76,79,65,68,73,32,82,53,32,0
section .text
    mov eax,__b3363
    push eax
    mov eax,$_capacity
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b3368: db 32,32,32,32,83,85,66,32,82,53,32,82,48,10,32,32,32,32,74,90,32,82,53,32,72,67,67,95,76,48,10,32,32,32,32,76,79,65,68,73,32,82,53,32,49,10,32,32,32,32,65,68,68,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3368
    push eax
    call $_out
    add esp,16
    jmp __b3356
__b3355:
    sub esp,12
section .data
__b3373: db 32,32,32,32,74,90,32,82,48,32,72,67,67,95,76,48,10,0
section .text
    mov eax,__b3373
    push eax
    call $_out
    add esp,16
__b3356:
    sub esp,12
section .data
__b3378: db 32,32,32,32,77,79,86,32,82,54,32,82,48,10,32,32,32,32,76,79,65,68,73,32,82,53,32,50,10,32,32,32,32,83,72,76,32,82,54,32,82,53,10,32,32,32,32,65,68,68,32,82,54,32,82,52,10,0
section .text
    mov eax,__b3378
    push eax
    call $_out
    add esp,16
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3379
    sub esp,12
section .data
__b3387: db 32,32,32,32,76,79,65,68,73,32,82,53,32,49,10,32,32,32,32,83,85,66,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3387
    push eax
    call $_out
    add esp,16
__b3379:
    lea eax,[ebp+8]
    mov eax,[eax]
    test eax,eax
    jz __b3388
    sub esp,12
section .data
__b3396: db 32,32,32,32,77,79,86,32,82,53,32,82,52,10,0
section .text
    mov eax,__b3396
    push eax
    call $_out
    add esp,16
    call $_storeword
__b3388:
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3401
    sub esp,12
    mov eax,0
    push eax
    call $_popval
    add esp,16
    sub esp,12
section .data
__b3413: db 32,32,32,32,77,79,86,32,82,53,32,82,54,10,0
section .text
    mov eax,__b3413
    push eax
    call $_out
    add esp,16
    call $_storeword
    jmp __b3402
__b3401:
    sub esp,12
section .data
__b3422: db 32,32,32,32,77,79,86,32,82,48,32,82,54,10,0
section .text
    mov eax,__b3422
    push eax
    call $_out
    add esp,16
    call $_loadword
__b3402:
    xor eax,eax
    leave
    ret
section .text
global $_atom
$_atom:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
    mov eax,0
    push eax
    call $_peek
    add esp,16
    movzx eax,byte [eax]
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    sub esp,12
section .data
__b3431: db 40,0
section .text
    mov eax,__b3431
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b3427
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
section .data
__b3440: db 41,0
section .text
    mov eax,__b3440
    push eax
    call $_need
    add esp,16
    mov eax,0
    leave
    ret
__b3427:
    sub esp,12
section .data
__b3449: db 45,0
section .text
    mov eax,__b3449
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b3445
    call $_atom
    sub esp,12
section .data
__b3458: db 32,32,32,32,76,79,65,68,73,32,82,53,32,48,10,32,32,32,32,83,85,66,32,82,53,32,82,48,10,32,32,32,32,77,79,86,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3458
    push eax
    call $_out
    add esp,16
    mov eax,0
    leave
    ret
__b3445:
    sub esp,12
section .data
__b3467: db 33,0
section .text
    mov eax,__b3467
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b3463
    call $_atom
    sub esp,12
    mov eax,1
    push eax
    call $_truth
    add esp,16
    mov eax,0
    leave
    ret
__b3463:
    sub esp,12
section .data
__b3484: db 126,0
section .text
    mov eax,__b3484
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b3480
    call $_atom
    sub esp,12
section .data
__b3493: db 32,32,32,32,78,79,84,32,82,48,10,0
section .text
    mov eax,__b3493
    push eax
    call $_out
    add esp,16
    mov eax,0
    leave
    ret
__b3480:
    sub esp,12
section .data
__b3502: db 38,0
section .text
    mov eax,__b3502
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b3498
    lea eax,[ebp-12]
    push eax
    sub esp,8
    mov eax,0
    push eax
    call $_peek
    add esp,4
    push eax
    call $_lookup
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    push eax
    sub esp,8
    mov eax,0
    push eax
    call $_peek
    add esp,4
    push eax
    call $_prototype
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    jz __b3515
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    mov eax,5
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b3515:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b3516
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b3517
    lea eax,[ebp-8]
    mov eax,[eax]
__b3517:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3518
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    mov eax,$_pos
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setbe al
    movzx eax,al
__b3518:
    test eax,eax
    setne al
    movzx eax,al
__b3516:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3511
    sub esp,12
section .data
__b3523: db 32,32,32,32,76,79,65,68,73,32,82,48,32,0
section .text
    mov eax,__b3523
    push eax
    call $_out
    add esp,16
    sub esp,12
    sub esp,4
    call $_getid
    add esp,4
    push eax
    call $_out
    add esp,16
    sub esp,12
    mov eax,10
    push eax
    call $_output
    add esp,16
    mov eax,0
    leave
    ret
__b3511:
    call $_loc
    mov eax,0
    leave
    ret
__b3498:
    sub esp,12
section .data
__b3548: db 42,0
section .text
    mov eax,__b3548
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b3544
    call $_atom
    call $_loadword
    mov eax,0
    leave
    ret
__b3544:
    sub esp,12
section .data
__b3565: db 98,121,116,101,0
section .text
    mov eax,__b3565
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b3561
    sub esp,12
section .data
__b3570: db 91,0
section .text
    mov eax,__b3570
    push eax
    call $_need
    add esp,16
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
section .data
__b3579: db 93,0
section .text
    mov eax,__b3579
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b3584: db 32,32,32,32,76,79,65,68,32,82,48,32,82,48,32,48,10,0
section .text
    mov eax,__b3584
    push eax
    call $_out
    add esp,16
    mov eax,0
    leave
    ret
__b3561:
    sub esp,12
section .data
__b3593: db 116,111,112,0
section .text
    mov eax,__b3593
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b3589
    sub esp,12
    mov eax,0
    push eax
    call $_dataop
    add esp,16
    mov eax,0
    leave
    ret
__b3589:
    sub esp,12
section .data
__b3606: db 112,111,112,0
section .text
    mov eax,__b3606
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b3602
    sub esp,12
    mov eax,2
    push eax
    call $_dataop
    add esp,16
    mov eax,0
    leave
    ret
__b3602:
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_digit
    add esp,16
    test eax,eax
    jz __b3615
    sub esp,12
    sub esp,4
    call $_number
    add esp,4
    push eax
    call $_constant
    add esp,16
    mov eax,0
    leave
    ret
__b3615:
    lea eax,[ebp-12]
    push eax
    sub esp,8
    mov eax,0
    push eax
    call $_peek
    add esp,4
    push eax
    call $_lookup
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    jz __b3635
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
__b3635:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3631
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    call $_staticaddr
    add esp,16
    mov eax,$_pos
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,0
    leave
    ret
__b3631:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,34
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3648
    call $_literal
    mov eax,0
    leave
    ret
__b3648:
    sub esp,8
    sub esp,4
    mov eax,1
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b3664: db 40,0
section .text
    mov eax,__b3664
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3660
    call $_invoke
    mov eax,0
    leave
    ret
__b3660:
    lea eax,[ebp-8]
    push eax
    sub esp,12
    call $_loc
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    push eax
    sub esp,12
    call $_label
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b3681
    sub esp,8
section .data
__b3689: db 74,90,32,82,54,0
section .text
    mov eax,__b3689
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3690
    sub esp,12
section .data
__b3698: db 32,32,32,32,76,79,65,68,32,82,48,32,82,48,32,48,10,0
section .text
    mov eax,__b3698
    push eax
    call $_out
    add esp,16
    jmp __b3691
__b3690:
    sub esp,12
section .data
__b3703: db 32,32,32,32,76,79,65,68,32,82,48,32,82,48,32,49,10,0
section .text
    mov eax,__b3703
    push eax
    call $_out
    add esp,16
__b3691:
    sub esp,8
section .data
__b3708: db 74,77,80,0
section .text
    mov eax,__b3708
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    lea eax,[ebp-12]
    push eax
    sub esp,12
    call $_label
    add esp,12
    pop ecx
    mov [ecx],eax
__b3681:
    call $_loadword
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_prec
$_prec:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3729: db 124,124,0
section .text
    mov eax,__b3729
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3725
    mov eax,1
    leave
    ret
__b3725:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3738: db 38,38,0
section .text
    mov eax,__b3738
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3734
    mov eax,2
    leave
    ret
__b3734:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3747: db 124,0
section .text
    mov eax,__b3747
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3743
    mov eax,3
    leave
    ret
__b3743:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3756: db 94,0
section .text
    mov eax,__b3756
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3752
    mov eax,4
    leave
    ret
__b3752:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3765: db 38,0
section .text
    mov eax,__b3765
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3761
    mov eax,5
    leave
    ret
__b3761:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3774: db 61,61,0
section .text
    mov eax,__b3774
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jnz __b3775
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3776: db 33,61,0
section .text
    mov eax,__b3776
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3775:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3770
    mov eax,6
    leave
    ret
__b3770:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3785: db 60,0
section .text
    mov eax,__b3785
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jnz __b3786
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3787: db 62,0
section .text
    mov eax,__b3787
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3786:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b3788
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3789: db 60,61,0
section .text
    mov eax,__b3789
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3788:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b3790
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3791: db 62,61,0
section .text
    mov eax,__b3791
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3790:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3781
    mov eax,7
    leave
    ret
__b3781:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3800: db 60,60,0
section .text
    mov eax,__b3800
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jnz __b3801
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3802: db 62,62,0
section .text
    mov eax,__b3802
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3801:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3796
    mov eax,8
    leave
    ret
__b3796:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3811: db 43,0
section .text
    mov eax,__b3811
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jnz __b3812
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3813: db 45,0
section .text
    mov eax,__b3813
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3812:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3807
    mov eax,9
    leave
    ret
__b3807:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3822: db 42,0
section .text
    mov eax,__b3822
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jnz __b3823
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3824: db 47,0
section .text
    mov eax,__b3824
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3823:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jnz __b3825
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3826: db 37,0
section .text
    mov eax,__b3826
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3825:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3818
    mov eax,10
    leave
    ret
__b3818:
    xor eax,eax
    leave
    ret
section .text
global $_binary
$_binary:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    xor eax,eax
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_prec
    add esp,16
    push eax
    mov eax,6
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3831
    sub esp,12
section .data
__b3839: db 32,32,32,32,88,79,82,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3839
    push eax
    call $_out
    add esp,16
    sub esp,12
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3844: db 61,61,0
section .text
    mov eax,__b3844
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,20
    push eax
    call $_truth
    add esp,16
    mov eax,0
    leave
    ret
__b3831:
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_prec
    add esp,16
    push eax
    mov eax,7
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3849
    lea eax,[ebp-4]
    push eax
    sub esp,12
    call $_label
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    movzx eax,byte [eax]
    push eax
    mov eax,61
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    pop ecx
    mov [ecx],eax
    sub esp,8
section .data
__b3865: db 32,32,32,32,76,79,65,68,73,32,82,49,32,0
section .text
    mov eax,__b3865
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,8
section .data
__b3870: db 32,32,32,32,76,79,65,68,73,32,82,50,32,72,67,67,95,76,0
section .text
    mov eax,__b3870
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    lea eax,[ebp+8]
    mov eax,[eax]
    movzx eax,byte [eax]
    push eax
    mov eax,60
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b3871
    sub esp,12
section .data
__b3879: db 32,32,32,32,74,76,84,32,82,48,32,82,53,32,82,50,10,0
section .text
    mov eax,__b3879
    push eax
    call $_out
    add esp,16
    jmp __b3872
__b3871:
    sub esp,12
section .data
__b3884: db 32,32,32,32,74,71,84,32,82,48,32,82,53,32,82,50,10,0
section .text
    mov eax,__b3884
    push eax
    call $_out
    add esp,16
__b3872:
    sub esp,8
section .data
__b3889: db 32,32,32,32,76,79,65,68,73,32,82,49,32,0
section .text
    mov eax,__b3889
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,12
section .data
__b3898: db 32,32,32,32,77,79,86,32,82,48,32,82,49,10,0
section .text
    mov eax,__b3898
    push eax
    call $_out
    add esp,16
    mov eax,0
    leave
    ret
__b3849:
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_prec
    add esp,16
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b3903
    sub esp,12
section .data
__b3911: db 32,32,32,32,76,79,65,68,73,32,82,49,32,51,49,10,32,32,32,32,65,78,68,32,82,53,32,82,49,10,0
section .text
    mov eax,__b3911
    push eax
    call $_out
    add esp,16
__b3903:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3916: db 47,0
section .text
    mov eax,__b3916
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jnz __b3917
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3918: db 37,0
section .text
    mov eax,__b3918
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b3917:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b3912
    sub esp,12
section .data
__b3923: db 32,32,32,32,74,90,32,82,53,32,72,67,67,95,76,48,10,0
section .text
    mov eax,__b3923
    push eax
    call $_out
    add esp,16
__b3912:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3928: db 124,0
section .text
    mov eax,__b3928
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3924
    sub esp,12
section .data
__b3933: db 32,32,32,32,79,82,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3933
    push eax
    call $_out
    add esp,16
__b3924:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3938: db 94,0
section .text
    mov eax,__b3938
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3934
    sub esp,12
section .data
__b3943: db 32,32,32,32,88,79,82,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3943
    push eax
    call $_out
    add esp,16
__b3934:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3948: db 38,0
section .text
    mov eax,__b3948
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3944
    sub esp,12
section .data
__b3953: db 32,32,32,32,65,78,68,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3953
    push eax
    call $_out
    add esp,16
__b3944:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3958: db 60,60,0
section .text
    mov eax,__b3958
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3954
    sub esp,12
section .data
__b3963: db 32,32,32,32,83,72,76,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3963
    push eax
    call $_out
    add esp,16
__b3954:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3968: db 62,62,0
section .text
    mov eax,__b3968
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3964
    sub esp,12
section .data
__b3973: db 32,32,32,32,83,72,82,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3973
    push eax
    call $_out
    add esp,16
__b3964:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3978: db 43,0
section .text
    mov eax,__b3978
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3974
    sub esp,12
section .data
__b3983: db 32,32,32,32,65,68,68,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3983
    push eax
    call $_out
    add esp,16
__b3974:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3988: db 45,0
section .text
    mov eax,__b3988
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3984
    sub esp,12
section .data
__b3993: db 32,32,32,32,83,85,66,32,82,48,32,82,53,10,0
section .text
    mov eax,__b3993
    push eax
    call $_out
    add esp,16
__b3984:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b3998: db 42,0
section .text
    mov eax,__b3998
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b3994
    sub esp,12
section .data
__b4003: db 32,32,32,32,77,85,76,32,82,48,32,82,53,10,0
section .text
    mov eax,__b4003
    push eax
    call $_out
    add esp,16
__b3994:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b4008: db 47,0
section .text
    mov eax,__b4008
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b4004
    sub esp,12
section .data
__b4013: db 32,32,32,32,68,73,86,32,82,48,32,82,53,10,0
section .text
    mov eax,__b4013
    push eax
    call $_out
    add esp,16
__b4004:
    sub esp,8
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
section .data
__b4018: db 37,0
section .text
    mov eax,__b4018
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b4014
    sub esp,12
section .data
__b4023: db 32,32,32,32,77,79,68,32,82,48,32,82,53,10,0
section .text
    mov eax,__b4023
    push eax
    call $_out
    add esp,16
__b4014:
    xor eax,eax
    leave
    ret
section .text
global $_expression
$_expression:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    xor eax,eax
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    call $_atom
__b4028:
    mov eax,1
    test eax,eax
    jz __b4031
    lea eax,[ebp-4]
    push eax
    sub esp,8
    mov eax,0
    push eax
    call $_peek
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    push eax
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_prec
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b4040
    mov eax,0
    leave
    ret
__b4040:
    mov eax,$_pos
    push eax
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,3
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b4052
    lea eax,[ebp-12]
    push eax
    sub esp,12
    call $_label
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b4060
    sub esp,8
section .data
__b4068: db 74,78,90,32,82,48,0
section .text
    mov eax,__b4068
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    jmp __b4061
__b4060:
    sub esp,8
section .data
__b4073: db 74,90,32,82,48,0
section .text
    mov eax,__b4073
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
__b4061:
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_expression
    add esp,16
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,12
    mov eax,0
    push eax
    call $_truth
    add esp,16
    jmp __b4053
__b4052:
    call $_pushval
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_expression
    add esp,16
    sub esp,12
section .data
__b4098: db 32,32,32,32,77,79,86,32,82,53,32,82,48,10,0
section .text
    mov eax,__b4098
    push eax
    call $_out
    add esp,16
    sub esp,12
    mov eax,0
    push eax
    call $_popval
    add esp,16
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_binary
    add esp,16
__b4053:
    jmp __b4028
__b4031:
    xor eax,eax
    leave
    ret
section .text
global $_simple
$_simple:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,4
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    sub esp,12
section .data
__b4111: db 98,121,116,101,0
section .text
    mov eax,__b4111
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4107
    sub esp,12
section .data
__b4116: db 91,0
section .text
    mov eax,__b4116
    push eax
    call $_need
    add esp,16
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
section .data
__b4125: db 93,0
section .text
    mov eax,__b4125
    push eax
    call $_need
    add esp,16
    call $_pushval
    sub esp,12
section .data
__b4134: db 61,0
section .text
    mov eax,__b4134
    push eax
    call $_need
    add esp,16
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
    mov eax,5
    push eax
    call $_popval
    add esp,16
    sub esp,12
section .data
__b4147: db 32,32,32,32,83,84,79,82,69,32,82,53,32,82,48,32,48,10,0
section .text
    mov eax,__b4147
    push eax
    call $_out
    add esp,16
    mov eax,0
    leave
    ret
__b4107:
    sub esp,12
section .data
__b4156: db 42,0
section .text
    mov eax,__b4156
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4152
    call $_atom
    jmp __b4153
__b4152:
    sub esp,8
    sub esp,4
    mov eax,1
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b4165: db 61,0
section .text
    mov eax,__b4165
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jnz __b4166
    sub esp,8
    sub esp,4
    mov eax,1
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b4167: db 91,0
section .text
    mov eax,__b4167
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
__b4166:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b4161
    lea eax,[ebp-4]
    push eax
    sub esp,12
    call $_loc
    add esp,12
    pop ecx
    mov [ecx],eax
    jmp __b4162
__b4161:
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    mov eax,0
    leave
    ret
__b4162:
__b4153:
    sub esp,12
section .data
__b4184: db 61,0
section .text
    mov eax,__b4184
    push eax
    call $_need
    add esp,16
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jz __b4185
    sub esp,12
section .data
__b4193: db 32,32,32,32,80,85,83,72,32,82,54,10,0
section .text
    mov eax,__b4193
    push eax
    call $_out
    add esp,16
    mov eax,$_depth
    push eax
    mov eax,$_depth
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
__b4185:
    call $_pushval
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
    mov eax,5
    push eax
    call $_popval
    add esp,16
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b4210
    call $_storeword
    mov eax,0
    leave
    ret
__b4210:
    sub esp,12
    mov eax,6
    push eax
    call $_popval
    add esp,16
    lea eax,[ebp-8]
    push eax
    sub esp,12
    call $_label
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-12]
    push eax
    sub esp,12
    call $_label
    add esp,12
    pop ecx
    mov [ecx],eax
    sub esp,8
section .data
__b4238: db 74,90,32,82,54,0
section .text
    mov eax,__b4238
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b4239
    sub esp,12
section .data
__b4247: db 32,32,32,32,83,84,79,82,69,32,82,53,32,82,48,32,48,10,0
section .text
    mov eax,__b4247
    push eax
    call $_out
    add esp,16
    jmp __b4240
__b4239:
    sub esp,12
section .data
__b4252: db 32,32,32,32,83,84,79,82,69,32,82,53,32,82,48,32,49,10,0
section .text
    mov eax,__b4252
    push eax
    call $_out
    add esp,16
__b4240:
    sub esp,8
section .data
__b4257: db 74,77,80,0
section .text
    mov eax,__b4257
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    call $_storeword
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_block
$_block:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
section .data
__b4274: db 59,0
section .text
    mov eax,__b4274
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b4279: db 123,0
section .text
    mov eax,__b4279
    push eax
    call $_need
    add esp,16
__b4280:
    sub esp,12
section .data
__b4284: db 125,0
section .text
    mov eax,__b4284
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b4283
    call $_statement
    jmp __b4280
__b4283:
    xor eax,eax
    leave
    ret
section .text
global $_condition
$_condition:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,12
section .data
__b4293: db 40,0
section .text
    mov eax,__b4293
    push eax
    call $_need
    add esp,16
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
section .data
__b4302: db 41,0
section .text
    mov eax,__b4302
    push eax
    call $_need
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_loop
$_loop:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_stoplabel
    mov eax,[eax]
    mov [ebp-4],eax
    mov eax,$_again
    mov eax,[eax]
    mov [ebp-8],eax
    mov eax,$_stoplabel
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp+12]
    mov eax,[eax]
    test eax,eax
    jz __b4307
    mov eax,$_again
    push eax
    lea eax,[ebp+12]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b4307:
    call $_block
    mov eax,$_stoplabel
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,$_again
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    xor eax,eax
    leave
    ret
section .text
global $_branch
$_branch:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    call $_label
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    call $_condition
    sub esp,12
section .data
__b4335: db 59,0
section .text
    mov eax,__b4335
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b4340: db 123,0
section .text
    mov eax,__b4340
    push eax
    call $_need
    add esp,16
__b4341:
    sub esp,12
section .data
__b4345: db 125,0
section .text
    mov eax,__b4345
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b4344
    lea eax,[ebp-12]
    mov eax,[eax]
    test eax,eax
    jz __b4346
    sub esp,12
section .data
__b4354: db 100,101,102,97,117,108,116,32,109,117,115,116,32,98,101,32,108,97,115,116,0
section .text
    mov eax,__b4354
    push eax
    call $_die
    add esp,16
__b4346:
    lea eax,[ebp-8]
    push eax
    sub esp,12
    call $_label
    add esp,12
    pop ecx
    mov [ecx],eax
    sub esp,12
section .data
__b4363: db 100,101,102,97,117,108,116,0
section .text
    mov eax,__b4363
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4359
    lea eax,[ebp-12]
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
    jmp __b4360
__b4359:
    sub esp,12
section .data
__b4372: db 99,97,115,101,0
section .text
    mov eax,__b4372
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b4377: db 40,0
section .text
    mov eax,__b4377
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b4382: db 32,32,32,32,77,79,86,32,82,54,32,82,48,10,0
section .text
    mov eax,__b4382
    push eax
    call $_out
    add esp,16
    sub esp,12
    sub esp,4
    call $_number
    add esp,4
    push eax
    call $_constant
    add esp,16
    sub esp,12
section .data
__b4391: db 32,32,32,32,77,79,86,32,82,53,32,82,48,10,32,32,32,32,77,79,86,32,82,48,32,82,54,10,32,32,32,32,88,79,82,32,82,53,32,82,48,10,0
section .text
    mov eax,__b4391
    push eax
    call $_out
    add esp,16
    sub esp,12
section .data
__b4396: db 41,0
section .text
    mov eax,__b4396
    push eax
    call $_need
    add esp,16
    sub esp,8
section .data
__b4401: db 74,78,90,32,82,53,0
section .text
    mov eax,__b4401
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
__b4360:
    sub esp,12
section .data
__b4406: db 58,0
section .text
    mov eax,__b4406
    push eax
    call $_take
    add esp,16
    call $_block
    sub esp,8
section .data
__b4415: db 74,77,80,0
section .text
    mov eax,__b4415
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    jmp __b4341
__b4344:
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_userlabel
$_userlabel:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_marks
    mov eax,[eax]
    mov [ebp-4],eax
__b4424:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,$_marks
    mov eax,[eax]
    push eax
    mov eax,$_marked
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b4427
    sub esp,8
    lea eax,[ebp-4]
    mov eax,[eax]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b4428
    jmp __b4427
__b4428:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b4424
__b4427:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,$_marks
    mov eax,[eax]
    push eax
    mov eax,$_marked
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b4440
    mov eax,$_marked
    mov eax,[eax]
    push eax
    mov eax,128
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b4444
    sub esp,12
section .data
__b4452: db 108,97,98,101,108,32,108,105,109,105,116,0
section .text
    mov eax,__b4452
    push eax
    call $_die
    add esp,16
__b4444:
    mov eax,$_marked
    push eax
    mov eax,$_marked
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    sub esp,12
    call $_label
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,$_region
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b4440:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    mov eax,$_region
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setne al
    movzx eax,al
    test eax,eax
    jnz __b4477
    lea eax,[ebp+12]
    mov eax,[eax]
    test eax,eax
    jz __b4478
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
__b4478:
    test eax,eax
    setne al
    movzx eax,al
__b4477:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b4473
    sub esp,12
section .data
__b4483: db 105,110,118,97,108,105,100,32,108,97,98,101,108,32,111,114,32,114,101,112,101,97,116,32,99,114,111,115,115,105,110,103,0
section .text
    mov eax,__b4483
    push eax
    call $_die
    add esp,16
__b4473:
    lea eax,[ebp+12]
    mov eax,[eax]
    test eax,eax
    jz __b4484
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
__b4484:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    leave
    ret
    xor eax,eax
    leave
    ret
section .text
global $_statement
$_statement:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    call $_label
    mov [ebp-4],eax
    call $_label
    mov [ebp-8],eax
    call $_label
    mov [ebp-12],eax
    call $_label
    mov [ebp-16],eax
    mov eax,$_region
    mov eax,[eax]
    mov [ebp-20],eax
    sub esp,12
section .data
__b4500: db 105,102,0
section .text
    mov eax,__b4500
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4496
    call $_condition
    sub esp,8
section .data
__b4509: db 74,90,32,82,48,0
section .text
    mov eax,__b4509
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    call $_block
    sub esp,12
section .data
__b4518: db 101,108,115,101,0
section .text
    mov eax,__b4518
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4514
    sub esp,8
section .data
__b4523: db 74,77,80,0
section .text
    mov eax,__b4523
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    call $_block
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    jmp __b4515
__b4514:
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
__b4515:
    mov eax,0
    leave
    ret
__b4496:
    sub esp,12
section .data
__b4548: db 119,104,105,108,101,0
section .text
    mov eax,__b4548
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4544
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    call $_condition
    sub esp,8
section .data
__b4561: db 74,90,32,82,48,0
section .text
    mov eax,__b4561
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,8
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_loop
    add esp,16
    sub esp,8
section .data
__b4570: db 74,77,80,0
section .text
    mov eax,__b4570
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    mov eax,0
    leave
    ret
__b4544:
    sub esp,12
section .data
__b4583: db 100,111,0
section .text
    mov eax,__b4583
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4579
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,8
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_loop
    add esp,16
    sub esp,12
section .data
__b4596: db 117,110,116,105,108,0
section .text
    mov eax,__b4596
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4592
    call $_condition
    sub esp,8
section .data
__b4605: db 74,90,32,82,48,0
section .text
    mov eax,__b4605
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    jmp __b4593
__b4592:
    sub esp,12
section .data
__b4610: db 119,104,105,108,101,0
section .text
    mov eax,__b4610
    push eax
    call $_need
    add esp,16
    call $_condition
    sub esp,8
section .data
__b4619: db 74,78,90,32,82,48,0
section .text
    mov eax,__b4619
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
__b4593:
    sub esp,12
section .data
__b4624: db 59,0
section .text
    mov eax,__b4624
    push eax
    call $_need
    add esp,16
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    mov eax,0
    leave
    ret
__b4579:
    sub esp,12
section .data
__b4637: db 102,111,114,0
section .text
    mov eax,__b4637
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4633
    sub esp,12
section .data
__b4642: db 40,0
section .text
    mov eax,__b4642
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b4647: db 59,0
section .text
    mov eax,__b4647
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b4643
    call $_simple
    sub esp,12
section .data
__b4656: db 59,0
section .text
    mov eax,__b4656
    push eax
    call $_need
    add esp,16
__b4643:
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,12
section .data
__b4665: db 59,0
section .text
    mov eax,__b4665
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b4661
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,8
section .data
__b4674: db 74,90,32,82,48,0
section .text
    mov eax,__b4674
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
section .data
__b4679: db 59,0
section .text
    mov eax,__b4679
    push eax
    call $_need
    add esp,16
__b4661:
    sub esp,8
section .data
__b4684: db 74,77,80,0
section .text
    mov eax,__b4684
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,12
section .data
__b4693: db 41,0
section .text
    mov eax,__b4693
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b4689
    call $_simple
    sub esp,12
section .data
__b4702: db 41,0
section .text
    mov eax,__b4702
    push eax
    call $_need
    add esp,16
__b4689:
    sub esp,8
section .data
__b4707: db 74,77,80,0
section .text
    mov eax,__b4707
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,8
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_loop
    add esp,16
    sub esp,8
section .data
__b4720: db 74,77,80,0
section .text
    mov eax,__b4720
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    mov eax,0
    leave
    ret
__b4633:
    sub esp,12
section .data
__b4733: db 114,101,112,101,97,116,0
section .text
    mov eax,__b4733
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4729
    mov eax,$_region
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    sub esp,12
section .data
__b4742: db 91,0
section .text
    mov eax,__b4742
    push eax
    call $_need
    add esp,16
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
section .data
__b4751: db 93,0
section .text
    mov eax,__b4751
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b4756: db 32,32,32,32,76,79,65,68,73,32,82,49,48,32,52,10,32,32,32,32,83,85,66,32,82,49,53,32,82,49,48,10,32,32,32,32,77,79,86,32,82,53,32,82,49,53,10,0
section .text
    mov eax,__b4756
    push eax
    call $_out
    add esp,16
    mov eax,$_extra
    push eax
    mov eax,$_extra
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    call $_storeword
    sub esp,8
section .data
__b4769: db 74,90,32,82,48,0
section .text
    mov eax,__b4769
    push eax
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,8
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_loop
    add esp,16
    sub esp,12
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,12
section .data
__b4786: db 32,32,32,32,77,79,86,32,82,48,32,82,49,53,10,0
section .text
    mov eax,__b4786
    push eax
    call $_out
    add esp,16
    call $_loadword
    sub esp,12
section .data
__b4795: db 32,32,32,32,76,79,65,68,73,32,82,53,32,49,10,32,32,32,32,83,85,66,32,82,48,32,82,53,10,32,32,32,32,77,79,86,32,82,53,32,82,49,53,10,0
section .text
    mov eax,__b4795
    push eax
    call $_out
    add esp,16
    call $_storeword
    sub esp,8
section .data
__b4804: db 74,78,90,32,82,48,0
section .text
    mov eax,__b4804
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    sub esp,12
    lea eax,[ebp-16]
    mov eax,[eax]
    push eax
    call $_mark
    add esp,16
    sub esp,12
section .data
__b4813: db 32,32,32,32,76,79,65,68,73,32,82,49,48,32,52,10,32,32,32,32,65,68,68,32,82,49,53,32,82,49,48,10,0
section .text
    mov eax,__b4813
    push eax
    call $_out
    add esp,16
    mov eax,$_extra
    push eax
    mov eax,$_extra
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    sub eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,$_region
    push eax
    lea eax,[ebp-20]
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,0
    leave
    ret
__b4729:
    sub esp,12
section .data
__b4830: db 115,119,105,116,99,104,0
section .text
    mov eax,__b4830
    push eax
    call $_take
    add esp,16
    test eax,eax
    jnz __b4831
    sub esp,12
section .data
__b4832: db 99,97,115,101,0
section .text
    mov eax,__b4832
    push eax
    call $_take
    add esp,16
__b4831:
    test eax,eax
    setne al
    movzx eax,al
    test eax,eax
    jz __b4826
    call $_branch
    mov eax,0
    leave
    ret
__b4826:
    sub esp,12
section .data
__b4845: db 114,101,116,117,114,110,0
section .text
    mov eax,__b4845
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4841
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    call $_finish
    jmp __b4842
__b4841:
    sub esp,12
section .data
__b4858: db 100,114,111,112,0
section .text
    mov eax,__b4858
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4854
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    sub esp,12
    mov eax,1
    push eax
    call $_dataop
    add esp,16
    jmp __b4855
__b4854:
    sub esp,12
section .data
__b4871: db 98,114,101,97,107,0
section .text
    mov eax,__b4871
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4867
    sub esp,8
section .data
__b4876: db 74,77,80,0
section .text
    mov eax,__b4876
    push eax
    mov eax,$_stoplabel
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    jmp __b4868
__b4867:
    sub esp,12
section .data
__b4881: db 110,101,120,116,0
section .text
    mov eax,__b4881
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4877
    sub esp,8
section .data
__b4886: db 74,77,80,0
section .text
    mov eax,__b4886
    push eax
    mov eax,$_again
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    jmp __b4878
__b4877:
    sub esp,12
section .data
__b4891: db 103,111,116,111,0
section .text
    mov eax,__b4891
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b4887
    sub esp,8
section .data
__b4896: db 74,77,80,0
section .text
    mov eax,__b4896
    push eax
    sub esp,12
    sub esp,8
    call $_getid
    add esp,8
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_userlabel
    add esp,20
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_jump
    add esp,16
    jmp __b4888
__b4887:
    sub esp,8
    sub esp,4
    mov eax,1
    push eax
    call $_peek
    add esp,8
    push eax
section .data
__b4901: db 58,0
section .text
    mov eax,__b4901
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_eq
    add esp,16
    test eax,eax
    jz __b4897
    sub esp,12
    sub esp,12
    sub esp,8
    call $_getid
    add esp,8
    push eax
    mov eax,1
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_userlabel
    add esp,20
    push eax
    call $_mark
    add esp,16
    sub esp,12
section .data
__b4910: db 58,0
section .text
    mov eax,__b4910
    push eax
    call $_need
    add esp,16
    jmp __b4898
__b4897:
    call $_simple
__b4898:
__b4888:
__b4878:
__b4868:
__b4855:
__b4842:
    sub esp,12
section .data
__b4919: db 59,0
section .text
    mov eax,__b4919
    push eax
    call $_need
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_finish
$_finish:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    sub esp,8
section .data
__b4924: db 32,32,32,32,76,79,65,68,73,32,82,49,48,32,0
section .text
    mov eax,__b4924
    push eax
    mov eax,$_frame
    mov eax,[eax]
    push eax
    mov eax,$_extra
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b4929: db 32,32,32,32,65,68,68,32,82,49,53,32,82,49,48,10,32,32,32,32,82,69,84,10,0
section .text
    mov eax,__b4929
    push eax
    call $_out
    add esp,16
    xor eax,eax
    leave
    ret
section .text
global $_function
$_function:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,24
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    mov eax,$_marked
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
    mov eax,$_frame
    push eax
    mov eax,24
    push eax
    mov eax,4
    push eax
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_lookup
    add esp,4
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    sub esp,12
    lea eax,[ebp+8]
    mov eax,[eax]
    push eax
    call $_out
    add esp,16
    sub esp,12
section .data
__b4946: db 58,10,0
section .text
    mov eax,__b4946
    push eax
    call $_out
    add esp,16
    sub esp,8
section .data
__b4951: db 32,32,32,32,76,79,65,68,73,32,82,49,48,32,0
section .text
    mov eax,__b4951
    push eax
    mov eax,$_frame
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    sub esp,12
section .data
__b4956: db 32,32,32,32,83,85,66,32,82,49,53,32,82,49,48,10,0
section .text
    mov eax,__b4956
    push eax
    call $_out
    add esp,16
    lea eax,[ebp-12]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b4957:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    mov eax,24
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,$_frame
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b4960
    jmp __b4959
__b4958:
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b4957
__b4959:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b4961
    sub esp,8
section .data
__b4969: db 32,32,32,32,77,79,86,32,82,48,32,82,0
section .text
    mov eax,__b4969
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_line
    add esp,16
    jmp __b4962
__b4961:
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    call $_constant
    add esp,16
    sub esp,12
section .data
__b4978: db 32,32,32,32,65,68,68,32,82,48,32,82,49,50,10,0
section .text
    mov eax,__b4978
    push eax
    call $_out
    add esp,16
    call $_loadword
__b4962:
    sub esp,12
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    push eax
    mov eax,24
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    call $_localaddr
    add esp,16
    call $_storeword
    jmp __b4958
__b4960:
    sub esp,12
section .data
__b4995: db 40,0
section .text
    mov eax,__b4995
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b5000: db 41,0
section .text
    mov eax,__b5000
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b4996
__b5001:
    mov eax,1
    test eax,eax
    jz __b5004
    sub esp,4
    sub esp,12
    call $_getid
    add esp,12
    push eax
    mov eax,6
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_bindsym
    add esp,16
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    sub esp,12
section .data
__b5017: db 41,0
section .text
    mov eax,__b5017
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b5013
    jmp __b5004
__b5013:
    sub esp,12
section .data
__b5026: db 44,0
section .text
    mov eax,__b5026
    push eax
    call $_need
    add esp,16
    jmp __b5001
__b5004:
__b4996:
    sub esp,12
section .data
__b5031: db 59,0
section .text
    mov eax,__b5031
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b5036: db 123,0
section .text
    mov eax,__b5036
    push eax
    call $_need
    add esp,16
    lea eax,[ebp-4]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b5041:
    sub esp,12
section .data
__b5045: db 97,117,116,111,0
section .text
    mov eax,__b5045
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b5044
    lea eax,[ebp-8]
    push eax
    sub esp,12
    call $_getid
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,24
    mov ecx,eax
    pop eax
    cmp eax,ecx
    seta al
    movzx eax,al
    test eax,eax
    jz __b5054
    sub esp,12
section .data
__b5062: db 115,105,120,32,97,117,116,111,115,32,109,97,120,105,109,117,109,0
section .text
    mov eax,__b5062
    push eax
    call $_die
    add esp,16
__b5054:
    sub esp,12
section .data
__b5067: db 61,0
section .text
    mov eax,__b5067
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b5063
    sub esp,12
    mov eax,1
    push eax
    call $_expression
    add esp,16
    jmp __b5064
__b5063:
    sub esp,12
    mov eax,0
    push eax
    call $_constant
    add esp,16
__b5064:
    sub esp,12
section .data
__b5080: db 59,0
section .text
    mov eax,__b5080
    push eax
    call $_need
    add esp,16
    sub esp,4
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,6
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+8]
    mov [esp+0],eax
    call $_bindsym
    add esp,16
    sub esp,12
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    call $_localaddr
    add esp,16
    call $_storeword
    jmp __b5041
__b5044:
__b5093:
    sub esp,12
section .data
__b5097: db 125,0
section .text
    mov eax,__b5097
    push eax
    call $_take
    add esp,16
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b5096
    call $_statement
    jmp __b5093
__b5096:
    sub esp,12
    mov eax,0
    push eax
    call $_constant
    add esp,16
    call $_finish
    lea eax,[ebp-12]
    push eax
    mov eax,0
    pop ecx
    mov [ecx],eax
__b5110:
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,$_marked
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b5113
    jmp __b5112
__b5111:
    lea eax,[ebp-12]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b5110
__b5112:
    mov eax,$_marks
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    push eax
    mov eax,16
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    test eax,eax
    sete al
    movzx eax,al
    test eax,eax
    jz __b5114
    sub esp,12
section .data
__b5122: db 117,110,100,101,102,105,110,101,100,32,108,97,98,101,108,0
section .text
    mov eax,__b5122
    push eax
    call $_die
    add esp,16
__b5114:
    jmp __b5111
__b5113:
    mov eax,$_names
    push eax
    mov eax,$_globals
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,$_depth
    mov eax,[eax]
    test eax,eax
    jz __b5127
    sub esp,12
section .data
__b5135: db 117,110,98,97,108,97,110,99,101,100,32,99,111,109,112,105,108,101,114,32,115,116,97,99,107,0
section .text
    mov eax,__b5135
    push eax
    call $_die
    add esp,16
__b5127:
    xor eax,eax
    leave
    ret
section .text
global $_program
$_program:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    xor eax,eax
    mov [ebp-4],eax
    xor eax,eax
    mov [ebp-8],eax
    xor eax,eax
    mov [ebp-12],eax
    mov eax,$_capacity
    push eax
    mov eax,4096
    pop ecx
    mov [ecx],eax
    sub esp,12
section .data
__b5144: db 115,111,102,116,115,116,97,99,107,0
section .text
    mov eax,__b5144
    push eax
    call $_take
    add esp,16
    test eax,eax
    jz __b5140
    sub esp,12
section .data
__b5149: db 91,0
section .text
    mov eax,__b5149
    push eax
    call $_need
    add esp,16
    mov eax,$_capacity
    push eax
    sub esp,12
    call $_number
    add esp,12
    pop ecx
    mov [ecx],eax
    mov eax,$_capacity
    mov eax,[eax]
    push eax
    mov eax,4194303
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b5154
    sub esp,12
section .data
__b5162: db 115,111,102,116,32,115,116,97,99,107,32,116,111,111,32,108,97,114,103,101,0
section .text
    mov eax,__b5162
    push eax
    call $_die
    add esp,16
__b5154:
    sub esp,12
section .data
__b5167: db 93,0
section .text
    mov eax,__b5167
    push eax
    call $_need
    add esp,16
    sub esp,12
section .data
__b5172: db 59,0
section .text
    mov eax,__b5172
    push eax
    call $_need
    add esp,16
__b5140:
    mov eax,$_first
    push eax
    mov eax,$_pos
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    call $_scan
    mov eax,$_capacity
    mov eax,[eax]
    test eax,eax
    jz __b5181
    mov eax,$_used
    push eax
    mov eax,4
    push eax
    mov eax,$_capacity
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    add eax,ecx
    mov ecx,eax
    pop eax
    imul eax,ecx
    pop ecx
    mov [ecx],eax
__b5181:
    lea eax,[ebp-4]
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
__b5189:
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setbe al
    movzx eax,al
    test eax,eax
    jz __b5192
    jmp __b5191
__b5190:
    lea eax,[ebp-4]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,2
    mov ecx,eax
    pop eax
    imul eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b5189
__b5191:
    lea eax,[ebp-8]
    push eax
    mov eax,$_symbols
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
__b5193:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,$_symbols
    mov eax,[eax]
    push eax
    mov eax,$_globals
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b5196
    jmp __b5195
__b5194:
    lea eax,[ebp-8]
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,12
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    jmp __b5193
__b5195:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    push eax
    lea eax,[ebp-4]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b5197
    lea eax,[ebp-12]
    push eax
    mov eax,4
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b5205
    lea eax,[ebp-12]
    push eax
    mov eax,4
    push eax
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    mov eax,[eax]
    mov ecx,eax
    pop eax
    imul eax,ecx
    pop ecx
    mov [ecx],eax
__b5205:
    lea eax,[ebp-8]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    add eax,ecx
    push eax
    mov eax,$_used
    mov eax,[eax]
    pop ecx
    mov [ecx],eax
    mov eax,$_used
    push eax
    mov eax,$_used
    mov eax,[eax]
    push eax
    lea eax,[ebp-12]
    mov eax,[eax]
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,$_used
    mov eax,[eax]
    push eax
    mov eax,16777216
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setae al
    movzx eax,al
    test eax,eax
    jz __b5221
    sub esp,12
section .data
__b5229: db 100,97,116,97,32,108,105,109,105,116,0
section .text
    mov eax,__b5229
    push eax
    call $_die
    add esp,16
__b5221:
__b5197:
    jmp __b5194
__b5196:
    jmp __b5190
__b5192:
    mov eax,$_used
    mov eax,[eax]
    test eax,eax
    jz __b5230
    sub esp,8
    mov eax,$_used
    mov eax,[eax]
    push eax
    mov eax,1
    mov ecx,eax
    pop eax
    sub eax,ecx
    push eax
    mov eax,0
    push eax
    mov eax,[esp+0]
    xchg eax,[esp+4]
    mov [esp+0],eax
    call $_data_at
    add esp,16
__b5230:
    sub esp,12
section .data
__b5242: db 72,67,67,95,105,110,105,116,105,97,108,105,122,101,58,10,32,32,32,32,82,69,84,10,72,67,67,95,76,48,58,10,32,32,32,32,72,65,76,84,10,32,32,32,32,74,77,80,32,72,67,67,95,76,48,10,0
section .text
    mov eax,__b5242
    push eax
    call $_out
    add esp,16
__b5243:
    mov eax,$_pos
    mov eax,[eax]
    push eax
    mov eax,$_total
    mov eax,[eax]
    mov ecx,eax
    pop eax
    cmp eax,ecx
    setb al
    movzx eax,al
    test eax,eax
    jz __b5246
    lea eax,[ebp-4]
    push eax
    sub esp,12
    call $_category
    add esp,12
    pop ecx
    mov [ecx],eax
    lea eax,[ebp-4]
    mov eax,[eax]
    test eax,eax
    jz __b5251
    call $_getid
    lea eax,[ebp-4]
    mov eax,[eax]
    push eax
    mov eax,8
    mov ecx,eax
    pop eax
    cmp eax,ecx
    sete al
    movzx eax,al
    test eax,eax
    jz __b5259
    sub esp,12
section .data
__b5267: db 91,0
section .text
    mov eax,__b5267
    push eax
    call $_need
    add esp,16
    call $_number
    sub esp,12
section .data
__b5276: db 93,0
section .text
    mov eax,__b5276
    push eax
    call $_need
    add esp,16
__b5259:
    sub esp,12
section .data
__b5281: db 59,0
section .text
    mov eax,__b5281
    push eax
    call $_need
    add esp,16
    jmp __b5252
__b5251:
    sub esp,12
    sub esp,4
    call $_getid
    add esp,4
    push eax
    call $_function
    add esp,16
__b5252:
    jmp __b5243
__b5246:
    xor eax,eax
    leave
    ret
section .text
global $_main
$_main:
    push ebp
    mov ebp,esp
    sub esp,24
    and esp,-16
    mov eax,$_tokens
    push eax
    mov eax,$_arena
    push eax
    mov eax,27000
    push eax
    mov eax,4
    mov ecx,eax
    pop eax
    imul eax,ecx
    mov ecx,eax
    pop eax
    add eax,ecx
    pop ecx
    mov [ecx],eax
    mov eax,$_buckets
    push eax
    sub esp,8
    mov eax,2048
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    mov eax,$_buffer
    push eax
    sub esp,8
    mov eax,4096
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    mov eax,$_indents
    push eax
    sub esp,8
    mov eax,512
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    mov eax,$_states
    push eax
    sub esp,8
    mov eax,2772
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    mov eax,$_scratch
    push eax
    sub esp,8
    mov eax,8192
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    mov eax,$_symbols
    push eax
    sub esp,8
    mov eax,3072
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    mov eax,$_marks
    push eax
    sub esp,8
    mov eax,2048
    push eax
    call $_mem
    add esp,12
    pop ecx
    mov [ecx],eax
    call $_lex
    mov eax,$_parsing
    push eax
    mov eax,1
    pop ecx
    mov [ecx],eax
    call $_program
    mov eax,0
    leave
    ret
    xor eax,eax
    leave
    ret
