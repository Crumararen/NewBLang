"""Run after make with python3 test.py and inspect the output."""
from pathlib import Path
import subprocess, tempfile
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp)/'TEST.B'
    def compile_b(source, valid=True):
        path.write_text(source)
        p = subprocess.run(['./b32v07',str(path),'-tlinux'],capture_output=True,text=True)
        assert (p.returncode == 0) == valid, (source,p.stderr)
        return p.stdout
    body = 'push(x)\n    drop x\nreadback()\n    return pop\n'
    for size in (1,2,256,4096):
        code = compile_b(f'define N {size}\nsoftstack[N]\n'+body)
        assert code.count(f'__bstack: resd {size}\n')==1
        assert f'cmp ecx,{size}\n    jae __bfault' in code
        assert 'global __b' not in code and 'jz __bfault' in code
    assert code == compile_b(body)
    empty = 'softstack[0]\n'
    code = compile_b(empty+'fourth lane\nget(i)\n    return lane[i]\n')
    assert '__bstack' not in code and '__bsp' not in code
    assert '__bfault:' in code and 'ja __bfault' in code
    for op in ('drop 1','return top','return pop'):
        compile_b(empty+'test()\n    '+op+'\n',False)
    for bad in ('softstack[-1]', 'softstack[0x40000000]', 'softstack[x]',
                'softstack[1]\nsoftstack[2]', 'full x\nsoftstack[3]'):
        compile_b(bad+'\n'+body,False)
    (path.parent/'PART.B').write_text('softstack[7]\n'+body)
    code=compile_b('include "PART.B"\nmain()\n    return top\n')
    assert code.count('__bstack: resd 7')==1
    print('Stack declarations, inclusion, bounds, defaults and diagnostics passed.')
