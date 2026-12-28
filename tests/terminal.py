#!/usr/bin/env python3
# born-q7l
"""Line editor tests: types the same keys at bash and at born on a pseudo-terminal, then compares
the commands that ran.   tests/terminal.py [filter]    REF_BASH=path  BORN=path"""
import os, pty, select, shutil, sys, tempfile, time
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASH = os.environ.get('REF_BASH') or shutil.which('bash')
BORN = os.environ.get('BORN') or ROOT + '/build/born'
E = '\x1b'

# `p` records its arguments, one line for each call.
RC = r'''PS1='P> '
exec 9>>"$HOME/out"
p() { printf '<%s>' "$@" >&9; echo >&9; }
'''

COMPLETE = r'''for n in w wn ff fn dd cc dyn def none px xx lp nq; do eval "$n() { p $n \"\$@\"; }"; done
complete -W 'alpha beta "two words" --long=' w
complete -W 'alp= beta' -o nospace wn
_ff() { COMPREPLY=($(compgen -f -- "$2")); }; complete -F _ff ff
_fn() { local IFS=$'\n'; COMPREPLY=($(compgen -f -- "$2")); }; complete -F _fn -o filenames fn
complete -d dd
complete -C 'echo gotit; :' cc
_load() { complete -W 'loaded later' "$1"; return 124; }; complete -D -F _load
_none() { COMPREPLY=(); }; complete -F _none -o default def; complete -F _none none
complete -P 'x-' -S '/y' -W 'one' px
complete -f -X '!*.txt' xx
_lp() { COMPREPLY=(--color=red); [[ $2 == r* || ${COMP_WORDS[COMP_CWORD-1]} == = ]] && COMPREPLY=(red); compopt -o nospace; }
complete -F _lp lp
_nq() { COMPREPLY=("it's a"); }; complete -F _nq nq
complete -W none p
complete -r p
export MYVAR=v
'''
WORDS = r'''f() { { printf '%q pt=%s cw=%s 1=%q 2=%q 3=%q' "$COMP_LINE" "$COMP_POINT" "$COMP_CWORD" "$1" "$2" "$3"; printf ' <%s>' "${COMP_WORDS[@]}"; echo; } >&9; COMPREPLY=(); }
complete -F f foo
'''
FILES = ['one file.txt', 'sub dir/in side', 'dir1/f1.txt', 'dir1/f2.log', 'x.txt', 'x.log', "q'uote", 'dol$lar',
         'a(b)c', 'é1', '.hid', 'un=eq', 'co:lon', 'odd/wt\t`touch PWN`', 'odd/tick`touch PWN`', 'odd/d$\n$(touch PWN)z', 'odd/g!!z', 'odd/y\n!!z', 'l\t$(touch PWN)/etxx', "k\n' $(touch PWN) #", 'odd/f!z', 's\\x', 'z2\n;touch PWN;#', 'c;touch PWN;#', 'back`touch PWN`']

CHECK = '\t\r[ -e PWN ] && p PWNED'
SLOW = r'''_a() { while :; do :; done; }; complete -F _a a; _b() { sleep 20; }; complete -F _b b
_c() { x=$(sleep 20); }; complete -F _c c
'''

THREE = 'p one\rp two a\rp three\r'

# A case is the keys to type, or a pair of those and what born must record where bash is no model.
GROUPS = {
    # born-0kk
    # What only a shell at a prompt does with errors, jobs, `exit` and `logout`.
    'prompt': ('', '\r', [
        'set -o posix; readonly r=0\rfor r in 1 2; do p $r; done; p a $?\r(eval "if"; p b $?); p c $?\r(. ./nofile; p d $?); p e $?\rx=$(eval "if"; echo f$?); p "$? $x"\r{ . ./nofile; p g $?; } | cat',
        'set -o posix; readonly r=0\r(: </nofile; p n); p a $?\r(export r=1; p n); p b $?\r(if export r=1; then :; fi; p c); p d $?\r(set -Z; p n); p e $?\r(exec </nofile; p n); p f $?\r(exit x; p n); p g $?',
        'set -o posix; readonly r=0\rif x=$(exec 9</nofile; echo a); then p t $x; fi\rif x=$(: 9</nofile; echo a); then p u $x; fi\r(builtin eval "if"; p b $?); p c $?\r(builtin . ./nofile; p d $?); p e $?\r(builtin export r=1; p f $?); p g $?',
        # born-3tx
        '"$BASH" -i -c "p \\$-; sleep 9 & sleep .1; kill -STOP \\$!; sleep .3; exit 4; p on; exit 5"; p $?',
        '"$BASH" -i -c "sleep 9\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "sleep 9; p no\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "sleep 9 || p no\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "! sleep 9\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "for i in 1 2; do sleep 9; done\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "(sleep 9; p no)\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "sleep 9 | cat; p no\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "f() { sleep 9; p no; }; f\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "if sleep 9; then p no; fi\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "eval \\"sleep 9\\"\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "x=\\$(sleep 9); p no\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "trap \'p T\' INT; sleep 9; p on\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "trap \'p X\' EXIT; sleep 9; p no\rp next \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "sleep 9; p no"\r\0\x03p $?',
        '"$BASH" -i -c "sleep 9\rp yes \\$?"\r\0\x03\0p $?',
        '"$BASH" -i -c "trap \'p bye\' EXIT; kill -INT \\$\\$; p no"; p $?',
        '"$BASH" -i -c "sleep .1 & wait; jobs >&9; kill -TERM \\$\\$; p \\$(p \\$- >&2; jobs)"',
        'trap : TERM; trap - TERM\rkill -TERM $$; sleep .1; p a\rtrap : QUIT; trap - QUIT; kill -QUIT $$; sleep .1; p b',
        '"$BASH" --norc -i\rsleep 9 &\rsleep .1; kill -STOP $!; sleep .3\rjobs\rexit 4\rp $?',
        '"$BASH" --norc -i\rsleep 9 &\rsleep .1; kill -STOP $!; sleep .3\rcommand jobs\rexit 4\rp $?',
        'sleep .05 & { sleep .3; p x; jobs | wc -l >&9; } 2>&9',
        'sleep 9 & { kill $!; sleep .2; p x; for i in 1 2; do sleep .01; p $i; done; } 2>&9',
        'sleep .05 & { sleep .3 && p x; p y; } 2>&9',
        'sleep 9 &\rsleep .1; kill -STOP $!; sleep .3\rexit x\rp $?\rexit 1 2\rp $?\reval exit\rp $?\rkill -9 $!',
        "PROMPT_COMMAND='true zz'\recho hi there\rp \"$_\"",
        "trap 'p t' USR1\rkill -USR1 $$\rp a",
        '"$BASH" --noprofile -l\rlogout 3\rp $?', '"$BASH" --noprofile -l\rtrap "exit" EXIT; false\rexit 5\rp $?', 'logout\rp $?',
        "shopt -s extdebug; trap '[[ $BASH_COMMAND != \"p b\"* ]]' DEBUG\rp a\rp b\rp $?\rp b | cat\rp c",
    ]),
    # File names that hold commands stay file names.
    'names': ('', '\r', [
        ('p "$HOME/odd/w' + CHECK, '<HOME/odd/wt\t`touch PWN`>\nEND\n'), ('p "odd/w' + CHECK, '<odd/wt\t`touch PWN`>\nEND\n'),
        ('p "odd/t' + CHECK, '<odd/tick`touch PWN`>\nEND\n'), ('p $HOME/odd/t' + CHECK, '<HOME/odd/tick`touch PWN`>\nEND\n'),
        ('p "odd/d' + CHECK, '<odd/d$\n$(touch PWN)z>\nEND\n'), ('p "; touch PWN2; "\rp "odd/g' + CHECK, '<; touch PWN2; >\n<odd/g!!z>\nEND\n'),
        "p 'odd/t" + CHECK, 'p odd/g' + CHECK, 'p odd/y' + CHECK,
        ('p l\tet' + CHECK, '<l\t$(touch PWN)/etxx>\nEND\n'), ("p $'l\\t" + CHECK, '<l\t$(touch PWN)/>\nEND\n'), ("p $'od" + CHECK, '<odd/>\nEND\n'),
        *[(f'p {t}/us\t\x15[ -e PWN ] && p PWNED\rp ok', '<ok>\nEND\n') for t in ('$HOME";touch PWN;"', '$HOME\\;touch\\ PWN\\;', '"$HOME\\$(touch PWN)', '"${x\\`touch PWN\\`}', "$'q dir;touch PWN;'")],
        ('p "odd/f; touch PWN; # "' + '\x02' * 15 + CHECK, '<odd/f; touch PWN; # >\nEND\n'),
        # Quotes inside quotes, escapes before the cursor, lines begun earlier: names must stay inert.
        *[(t + '\t' + u + '\x15\x03\0[ -e PWN ] && p PWNED\rp ok', '<ok>\nEND\n') for t, u in (
            (': "$(: "x odd/d', '")"\r'), (': "${x:-"y odd/d', '"}"\r'), (": '\rx z2", "\r'\r"), (": '\rx odd/d", "\r'\r"), (': "\rx" "odd/d', '"\r'),
            (': "s\\$(touch PWN)"' + '\x02' * 13, '\r'), (': s\\;touch PWN' + '\x02' * 10, '\r'),
            ("COMP_WORDBREAKS=$' \\\\'\r: \\\"c", '\r'), (': `: back', '`\r'))],
        # born-3ol
        # What follows an escaped blank or operator is no comment, so its quote is open on the next line.
        *[(f': {t}#{q}\rx {q}c;\t\r\x15\x03\0[ -e PWN ] && p PWNED\rp ok', '<ok>\nEND\n') for t in ('a\\ ', 'a\\;', '\\(', 'a\\\t') for q in '"\''],
        *[(f': {t}#{q}\rx {q}c;\t\r\x15\x03\0[ -e PWN ] && p PWNED\rp ok', '<ok>\nEND\n') for t in ('$(:)', '`:`', '$((1))', '<(:)') for q in '"\''],
        ('p a \\\r#"\r\x03\0p x.t' + '\t\r', '<a>\n<x.txt>\nEND\n'),
        ("set -o vi\rp $'k" + E + '*' + E + '\r[ -e PWN ] && p PWNED', "<k\n' $(touch PWN) #>\nEND\n"), ("set -o vi\rp $'odd/g" + E + '*' + E, '<odd/g!!z>\nEND\n')]),
    'stuck': (SLOW, '\r', ['a x\t\0\x03\0p alive', ('b x\t\0\x03\0p alive', '<alive>\nEND\n'), 'c x\t\0\x03\0p alive',
        "COMP_WORDBREAKS=' '\ra >\t\0\x03\0p alive", "COMP_WORDBREAKS=' '\ra x>y\t\0\x03\0p alive"]),
    # born-9mc
    'files': ("complete -W 'alpha beta' w; w() { p w \"$@\"; }\n", '\t\r', [
        'p x.t', 'p $(echo x) x.t', 'p $((1+2)) x.t', 'p $((1<<2)) x.t', 'p `echo x` x.t', 'p a$(echo x)b dir1/f1', 'p $(echo x) "one', 'p $(echo x.t', 'p "$(echo x)" x.t',
        'p a \\\rx.t', 'p a \\\r"one', 'p a \\\rb \\\rx.t', 'p a &&\\\rp x.t', 'w $(echo x) al', 'p `echo x` "$HOME/one', 'p $(echo ")") x.t',
        'cat x.txt <(echo x) >&9; diff <(echo x) dir1/f1', ('w a \\\ral', '<w><a><alpha>\nEND\n'), ('p x.t\\\rx', '<x.tx>\nEND\n')]),
    'tab': (COMPLETE, '\t\r', [
        'w al', 'w tw', 'w --l', 'wn al', 'wn be', 'ff x.t', 'ff sub', 'fn sub', 'fn dir1/f1', 'fn one\\ ', 'dd dir',
        'dd sub', 'cc ', 'dyn lo', 'def x.t', 'none x', 'px o', 'xx x', 'lp ', 'lp --color=', 'lp --color=r', 'nq ',
        'p one\\ ', 'p "one ', "p 'one ", 'p su', 'p sub\\ dir/', 'p "sub dir/', 'p q', 'p "q', 'p dol', 'p "dol', "p 'dol",
        'p a\\(', 'p é', 'p .h', 'p un=', 'p co:', 'p $MYVA', 'p ${MYVA', 'p "$MYVA', 'p ~/x.t', 'p $HOME/x.t',
        'p dir1/f1 x.t', 'p --file=x.t', 'p "$HOME/one', 'p "$HOME/sub', 'p "$HOME/sub\t', 'p "sub', 'p "sub\t', 'p "sub dir"/', 'fn "sub\t', 'def "$HOME/one', 'p nosuch', 'p "x.t"\x02', 'p x.tzz\x02\x02']),
    'words': (WORDS, '\t', [
        'foo ', 'foo a b', 'foo --x=', 'foo --x=y', 'foo --x= ', 'foo a:b', 'foo "a b', 'foo "a b" c', "foo 'x", 'ls; foo q',
        'ls | foo q', 'x=1 foo q', '/bin/foo q', 'foo a\\ b', 'foo a  bb  cc\x1bb\x1bb', 'foo abc\x02\x02', 'foo "a:b',
        'foo $HO', 'foo x::y', 'foo a"b c', 'foo é日 x',
        # born-9mc
        'foo $(echo x) q', 'foo a$(echo x)b q', 'foo $((1<<2)) q', ('foo `echo x` q', 'foo\\ \\`echo\\ x\\`\\ q pt=14 cw=2 1=foo 2=q 3=\\`echo\\ x\\` <foo> <`echo x`> <q>\nEND\n'), 'x=$(date) foo q', 'foo $(echo ")") q', 'foo $(a $(b) c) q']),
    'vi': ('set -o vi\n', '\r', ['p ' + k for k in [
        'one two' + E + '0wdw', 'one two' + E + 'bcwX', 'a b c d' + E + '0wdw.u', 'a b c d' + E + '0wdw..uuu', 'abc def' + E + '0w3~',
        'abcdef' + E + '03lRXY' + E, 'one two' + E + '0wyw$p', 'q(ab)' + E + 'Fqf(c%Z', 'axbxcxd' + E + '0wfx;,x', 'axbxcxd' + E + 'Txx',
        'one two' + E + '0wiZ ' + E + 'w.', 'one two' + E + 'IX' + E + 'x', 'one two' + E + '0w2sX', 'one-x two' + E + '0wdE',
        'hé日本' + E + 'hrz', 'one two' + E + '7|x', 'ab' + E + '3iZ' + E, 'a b' + E + 'ctZ', 'one' + E + '[Dx', 'one\x17two',
        'one two' + E + 'raux', 'x.' + E + '*', 'x.' + E + '=ip y' + E, 'hello' + E + '0wRab\x7f\x7f' + E, 'a b c d e' + E + '0wdw2.',
        'abc' + E + 'xku', 'abc' + E + '0w9rx', 'abc' + E + '\x04', 'abc' + E + 'd\0\x03\0p next', 'abc' + E + '0wr\0\x03\0p next', 'abc' + E + 'RX\0\x03\0p next', 'zz' + E + '/o\0\x03\0p next', 'one two' + E + '0wCq' + E + 'x',
        # born-qnl
        'a b c d e f g h i j' + E + '0wd3w2.', 'a b c d e f g h i j k l m n' + E + '0w2d2w3.', 'a b c d e f g' + E + '0wc2wX' + E + 'w3.', 'a b c d e f g h i j k l m n o' + E + '0wd10w2.',
        'abc' + E + 'xkju', 'abc' + E + 'xxkkjjuu', 'abc' + E + 'xku', 'abc' + E + 'xkxjuu',
        'zz' + E + '\x12one\0\x03\0p n', 'zz\x12one\0\x03\0p n',
        'one two three' + E + '0wRab cd\x17\x7f' + E, 'one two three' + E + '0wRab cd\x17\x7f\x7fQ' + E, 'one two three' + E + '0wwR\x7f\x7fQ' + E, 'one two three' + E + '$Rab' + '\x7f' * 4 + 'Q' + E, 'one two three' + E + '0wRab\x15\x7f\x7f' + E]]),
    # born-ule
    'fc': ('HISTCONTROL=\nF=$HOME/list\n', '\r', [THREE + k if isinstance(k, str) else (THREE + k[0], k[1]) for k in [
        'fc -l >$F; p "$(<$F)"', 'fc -ln -2 -1 >$F; p "$(<$F)"', 'fc -lr 1 2 >$F; p "$(<$F)"', 'fc -l 2 1 >$F; p "$(<$F)"',
        'fc -l "p t" >$F; p "$(<$F)"', 'fc -s', 'fc -s two=2 a=b "p tw"', 'fc -s o=0 1\rfc -s', 'fc -s nosuch; p $?', 'fc -e - 1',
        "fc -e 'sed -i \"\" s/one/EDIT/' 1", 'fc -e true 1 2', 'fc -e false 1; p $?', 'fc -z; p $?', 'fc -e; p $?',
        "fc -s\rhistory >$F; p \"$(<$F)\"", 'r() { fc -s "$@"; }\rr three=3 "p th"', 'FCEDIT=true\rfc\rfc 1',
        "n=0; e() { ((n++)); }\rfc -e e\rfc -e e", 'fc -s "p o"; history >$F; p "$(<$F)"', "p a\\ \rfc -e true",
        "for i in 1 2 3; do fc -e 'sleep 3 #' $i; done\r\0\x03", "fc -e 'sleep 3 #' 1 || p RAN\r\0\x03",
        "eval 'sleep 3'; p RAN\r\0\x03", "echo 'sleep 3' >s; . ./s; p RAN\r\0\x03", ("trap 'p int' INT; sleep 3; p after $?\r\0\x03\0p next", '<one>\n<two><a>\n<three>\n<int>\n<after><130>\n<next>\nEND\n'),
        ("set -e; :\rsleep 3\r\0\x03\0p next", '<one>\n<two><a>\n<three>\n<next>\nEND\n'),
        ("trap 'p int' INT; f() { for i in 1 2; do sleep 3; p $i; done; p x; }; f; p after\r\0\x03\0p next", '<one>\n<two><a>\n<three>\n<int>\n<next>\nEND\n'),
        ("trap 'p int' INT; g() { sleep 3; }; while g; do p in; done; p after\r\0\x03\0p next", '<one>\n<two><a>\n<three>\n<int>\n<next>\nEND\n'),
        "trap '' INT; sleep 2; p after $?\r\0\x03\0\0\0p next", 'read x; p no $?\r\0\x03\0p next',
        *[c + '\r\0\x03\0p $(stty -a </dev/tty | grep -oE "[-]?(echo|icanon)\\\\b")' for c in ('read -s x', 'read -n 3 x', 'read -sn 3 x')],
        'mapfile a; p no\r\0\x03\0p next',
        # born-xne
        'mapfile a </dev/zero; p no\r\0\x03\0p next', 'mapfile -n 3 a </dev/zero; p no\r\0\x03\0p next', 'set -e; read -t 5 x\r\0\x03\0p next',
        'read -st 5 x\r\0\x03\0p $(stty -a </dev/tty | grep -oE "[-]?(echo|icanon)\\b")', ("trap 'p int' INT; read -t 9 x; p after $? $x\r\0\x03\0zz", '<one>\n<two><a>\n<three>\n<int>\n<after><0><zz>\nEND\n'), 'set -e; read x\r\0\x03\0p next', "set -e; eval 'sleep 3'\r\0\x03\0p next",
        "PROMPT_COMMAND='fc -ln -1 >>$F'\rp 4\rp \"$(<$F)\"", "trap 'fc -ln -1 >$F; p \"$(<$F)\"' DEBUG\rp 5\rtrap - DEBUG"]]),
    # born-suh
    'jobs': ('', '\r', [
        'sleep 5\r\0\x1a\0sleep 6 &\rfg %1\r\0\x1a\0jobs >&9; kill -9 %1 %2',
        'x=5; sleep $x\r\0\x1a\0a=1 sleep 6\r\0\x1a\0jobs >&9; bg %1 >&9; jobs >&9; kill -9 %1 %2',
        'sleep 5 & sleep 6 &\rkill -STOP %1\r\0jobs %+ >&9; jobs %- >&9; kill -CONT %1\r\0jobs >&9; kill -9 %1 %2',
        # born-qwy
        '(trap "" TSTP TTIN TTOU; exec "$BASH")\r\0sleep 5\r\0\x1a\0p $?; jobs >&9; kill -9 %1',
        # born-3y8
        '("$BASH")\r\0trap \'p bye $?\' EXIT; false\r\0kill -HUP $$\r\0p $?',
        # born-b79
        '("$BASH")\r\0sleep 5\r\0\x1a\0kill -9 %1\r\0exit 4\r\0p out $?',
        '("$BASH")\r\0trap "exit 9" USR1; sleep 5\r\0\x1a\0kill -USR1 $$; p no\r\0p out $?',
        '("$BASH")\r\0shopt -s checkjobs; sleep 1 &\r\0exit 4\r\0p in $?\r\0exit\r\0p out $?',
        # born-eaz
        '("$BASH")\r\0coproc "$BASH" -i </dev/tty\r\0p next $(jobs | grep -c Stopped)\r\0kill -9 %1\r\0p end',
        '("$BASH")\r\0: > >(sleep .2; "$BASH" -i -c "p hi" </dev/tty)\r\0\0p k\r\0p end',
        # born-hhm
        '("$BASH")\r\0(set -m; sleep .2; p in $?)\r\0p out $?',
        '("$BASH")\r\0{ set -m; sleep .2; p in $?; } | cat\r\0p out $?',
        '("$BASH")\r\0trap "sleep 3; :" ALRM\r\0(sleep .3; kill -ALRM $$) &\rp half\0\0\x03\0p k\r\0p end',
        '("$BASH")\r\0"$BASH" -i &\r\0kill -USR1 %1; sleep .2; p $(jobs | grep -c Stopped)\r\0kill -9 %1\r\0p end',
        # born-hhm
        ('("$BASH")\r\0"$BASH"\r\0kill -STOP $$\r\0bg\r\0p $(jobs | grep -c Stopped)\r\0kill -9 %1\r\0p end\r\0', '<1>\n<end>\nEND\n'),
        # born-b0j
        '("$BASH")\r\0"$BASH" &\r\0p out $?\r\0fg\r\0p in\rexit 4\r\0p back $?',
        '("$BASH")\r\0"$BASH" -i -c "p hi" &\r\0p out $?\rkill -9 %1\r\0p end',
        '("$BASH")\r\0"$BASH" &\r\0kill -HUP %1; sleep .3; p $(jobs | grep -c Stopped)\r\0p end',
        # born-qs2
        'echo no >~/f; trap "echo ran \\$? >~/f" WINCH\r\0(sleep .2; kill -WINCH $$; sleep .4; cat ~/f >&9) & false\r\0\0\0\0\r\0p end',
        'echo no >~/f; trap "echo ran \\$? >~/f" INT\r\0(sleep .2; kill -INT $$; sleep .4; cat ~/f >&9) & false\rp a\0\0\0\0p b\r\0p end',
        'echo no >~/f; trap "echo ran \\$? >~/f" ALRM\r\0(sleep .2; kill -ALRM $$; sleep .4; cat ~/f >&9) & false\rp a\0\0\0\0p b\r\0p end',
        'set -o vi\r\0echo no >~/f; trap "echo ran \\$? >~/f" INT\r\0(sleep .2; kill -INT $$; sleep .4; cat ~/f >&9) & false\rp a\0\0\0\0p b\r\0p end',
        'set -o vi\r\0echo no >~/f; trap "echo ran \\$? >~/f" QUIT\r\0(sleep .2; kill -QUIT $$; sleep .4; cat ~/f >&9) & false\rp a\0\0\0\0p b\r\0p end',
        ('echo no >~/f; trap "echo ran >~/f" TERM\r\0(sleep .2; kill $$; sleep .4; cat ~/f >&9) &\r\0\0\0\0p end', 'ran\n<end>\nEND\n'),
        'set -o vi\r\0(sleep .5; kill -INT $$) &\rp one two\0\x1b\x000wd\0\0\0p k\r\0p end',
        # born-oio
        '("$BASH" -l)\r\0. ~/.bashrc; shopt -s huponexit; (trap "p hup; exit" HUP; for i in {1..6}; do sleep .1; done; p spared) &\r\0exit\r\0\0\0\0p $?',
        '("$BASH" -l)\r\0. ~/.bashrc; (trap "p hup; exit" HUP; for i in {1..6}; do sleep .1; done; p spared) &\r\0exit\r\0\0\0\0p $?',
        '("$BASH")\r\0shopt -s huponexit; (trap "p hup; exit" HUP; for i in {1..6}; do sleep .1; done; p spared) &\r\0exit\r\0\0\0\0p $?',
        '("$BASH" -l)\r\0. ~/.bashrc; shopt -s huponexit; trap "p bye" EXIT; (trap "p hup; exit" HUP; for i in {1..6}; do sleep .1; done; p spared) &\r\0exit\r\0\0\0\0p $?',
        '("$BASH" -l)\r\0. ~/.bashrc; shopt -s huponexit; (trap "p hup; exit" HUP; for i in {1..6}; do sleep .1; done; p spared) & disown -h\r\0exit\r\0\0\0\0p $?',
        # born-5cg
        'x=$("$BASH" -i 2>/dev/tty)\r\0p in\rexit 3\r\0p out $? "$x"',
        'set +m; "$BASH"\r\0p in\rexit 3\r\0p out $?',
        # born-k69
        '("$BASH")\r\0x=$(trap - TSTP; sleep .8; echo a); p k$x\r\0\x1a\0\0\0p $? $x',
        '("$BASH")\r\0x=$(set -m; sleep 2; p no); p no\r\0\x03\0p $?',
        '("$BASH")\r\0trap : INT; x=$(sleep 3) || p or $?\r\0\x03\0p next',
        # born-k5b
        '("$BASH")\r\0x=$(sleep 1; echo a); p k$x\r\0\x1a\0\0\0p $? $x; jobs >&9',
        '("$BASH")\r\0for i in 1 2; do p $(sleep .6; echo $i | cat); done\r\0\x1a\0\0\0p $?',
        ('("$BASH")\r\0. <(sleep 1; echo p sourced)\r\0\x1a\0\0\0p next', '<sourced>\n<next>\nEND\n'),
        ('("$BASH")\r\0x=$(/bin/sh -c "sleep 9; echo a"); p no\r\0\x1a\0\x03\0p next', '<next>\nEND\n'),
        '("$BASH")\r\0set -o vi; trap "p bye" EXIT\r\0(sleep .4; kill -HUP $$) &\r\0\0\0p $?',
        '("$BASH")\r\0trap "p bye" EXIT\r\0(sleep .4; kill -HUP $$) & x=$(sleep 9); p no\r\0\0\0p $?',
        '("$BASH")\r\0trap "p bye" EXIT\r\0(sleep .4; kill -HUP $$) & sleep 9\r\0\0\0p $?',
        '("$BASH")\r\0trap "sleep .2; p bye" EXIT; (trap "p hup; exit" HUP; for i in {1..30}; do sleep .1; done) &\r\0kill -HUP $$\r\0\0p $?',
        '("$BASH")\r\0(trap "p hup; exit" HUP; for i in {1..5}; do sleep .1; done; p spared) & disown -h\r\0kill -HUP $$\r\0\0\0p $?']),
    'emacs': ('', '\r', ['p ' + k for k in [
        'one two\x17three', 'one two\x01\x1bf X', 'one two\x15p x', 'ab\x02\x04', 'one two\x17\x19\x19', 'ab\x7fc', 'ab' + E + '[DX',
        'a b' + E + 'bX']]),
}


def session(shell, rc, keys):
    home = tempfile.mkdtemp(prefix='born-tty.')
    try:
        for f in FILES:
            os.makedirs(os.path.dirname(home + '/' + f), exist_ok=True)
            open(home + '/' + f, 'w').close()
        for n in '.bashrc', '.bornrc':
            with open(home + '/' + n, 'w') as f:
                f.write(RC + rc)
        with open(home + '/.inputrc', 'w') as f:
            f.write('set keyseq-timeout 50\nset enable-bracketed-paste off\n')
        pid, fd = pty.fork()
        if pid == 0:
            os.chdir(home)
            os.execve(shell, [shell], {'HOME': home, 'PATH': '/usr/bin:/bin', 'TERM': 'xterm', 'LANG': 'en_US.UTF-8'})
        seen = b''

        def until(test, limit):
            nonlocal seen
            end = time.time() + limit
            while time.time() < end and not test():
                if select.select([fd], [], [], .05)[0]:
                    try:
                        seen += os.read(fd, 65536)
                    except OSError:
                        return

        def send(b):
            try:
                os.write(fd, b)
            except OSError:
                with open(home + '/out', 'a') as f:
                    f.write('SHELL EXITED\n')

        until(lambda: b'P> ' in seen, 10)
        # A NUL among the keys stands for a pause.
        for i, part in enumerate(keys.split('\0')):
            if i:
                until(lambda: False, .8)
            send(part.encode())
        until(lambda: False, .6)
        # Whatever is left on the line goes, then a marker shows that the shell still works.
        send(b'\x03')
        until(lambda: False, .1)
        send(b'builtin echo END >&9\r')

        def ended():
            with open(home + '/out') as f:
                return 'END' in f.read()
        until(ended, 5)
        with open(home + '/out') as f:
            out = f.read().replace(home, 'HOME')
        os.close(fd)
        os.waitpid(pid, 0)
        return out
    finally:
        shutil.rmtree(home, ignore_errors=True)


def main():
    want = sys.argv[1] if len(sys.argv) > 1 else ''
    jobs = []
    for g, (rc, end, cases) in GROUPS.items():
        for c in cases if want in g else []:
            keys, expected = c if isinstance(c, tuple) else (c, None)
            jobs.append((g, keys, rc, keys + end, expected))
    failed = 0
    with ThreadPoolExecutor(int(os.environ.get('JOBS', 8))) as ex:
        ref = [ex.submit(session, BASH, rc, keys) if want is None else want for _, _, rc, keys, want in jobs]
        got = [ex.submit(session, BORN, rc, keys) for _, _, rc, keys, _ in jobs]
        for (g, k, _, _, _), a, b in zip(jobs, ref, got):
            a, b = a if isinstance(a, str) else a.result(), b.result()
            if a != b or 'END' not in b:
                failed += 1
                print(f'--- {g} {k!r}\n  bash {a[-400:]!r}\n  born {b[-400:]!r}')
    print(f'{len(jobs) - failed} passed, {failed} failed (terminal)')
    return 1 if failed or not jobs else 0


if __name__ == '__main__':
    sys.exit(main())
