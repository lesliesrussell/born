# born-anb
### echo
echo -n a; echo b; echo -e 'a\tb\nc\\d\x41\0101'; echo -E 'a\tb'; echo -ne 'x\n'; echo -- a; echo -x; echo -e 'stop\chere'; echo; echo -n; echo -en 'q\n'; echo - ; echo "-n" x
### printf
printf '%s\n' a b c; printf '%s-%s\n' 1 2 3; printf '%d %i %u %x %X %o %c\n' 42 -7 5 255 255 8 xyz; printf '%5d|%-5d|%05d|%+d|% d\n' 42 42 42 42 42; printf '%.3f %e %g %G\n' 3.14159 12345.678 0.0001 1e20
printf '%10s|%-10s|%.2s|%5.1s|\n' abc abc abc abc; printf '%*d|%-*d|%.*f\n' 5 42 5 42 2 3.14159; printf '%b' 'a\tb\n'; printf '%q %q %q %q\n' 'a b' "it's" '' $'a\nb'; printf '%%|%s\n'; printf 'no newline'; echo; printf '\x41\102\n'; printf '%d\n' 0x1f 010 "'A" '"B'
printf -v v '%03d' 7; echo $v; printf '%s %s\n' a; printf '%d\n' abc 2>/dev/null; echo $?; printf '%#x %#o\n' 255 8; printf '%.5d|%8.3d|\n' 42 7; printf "%s" ""; printf '%(%Y)T\n' 0; printf '%x\n' -1; printf '%5c|%-5c|\n' a b; printf '%s\n' "$(printf 'a\0b' | od -An -c | tr -s ' ')"
printf '\xff\xfe' | od -An -tx1 | tr -s ' '; echo -e '\xff' | od -An -tx1 | tr -s ' '
### read
echo "a b c" | { read x y; echo "[$x][$y]"; }; echo "  lead trail  " | { read x; echo "[$x]"; }; echo "  lead trail  " | { IFS= read x; echo "[$x]"; }; echo 'a\tb' | { read x; echo "$x"; }; echo 'a\tb' | { read -r x; echo "$x"; }
echo "a:b:c" | { IFS=: read a b c; echo "$a $b $c"; }; echo "1 2 3" | { read -a arr; echo ${#arr[@]} ${arr[2]}; }; echo "hello" | { read -n 2 x; echo $x; }; printf 'a,b' | { read -d , x; echo $x; }; printf 'noeol' | { read x; echo $? $x; }; read x < /dev/null; echo $?; echo "x y" | { read; echo "$REPLY"; }
echo 'a\ b c' | { read x y; echo "[$x][$y]"; }; echo "a::b" | { IFS=: read x y z; echo "[$x][$y][$z]"; }; echo "a b c:" | { IFS=": " read x y; echo "[$x][$y]"; }; printf 'a\\\nb\n' | { read x; echo $x; }; echo abcdef | { read -N 4 x; echo $x; }; printf '1\n2\n3\n' > f; { read a; read b; cat; } < f; echo $a$b; read -t 0.01 x < <(sleep 0.1); [ $? -gt 128 ] && echo timeout; echo "héé" | { read -n 2 x; echo $x; }
echo "a:b:" | { IFS=: read x y; echo "[$x][$y]"; }; echo "a:b:c:" | { IFS=: read x y; echo "[$x][$y]"; }
### declare
declare x=1; declare -i n=5+5; echo $n; n=n*2; echo $n; n+=3; echo $n; declare -r ro=1; declare -p x n ro; declare -a a=(1 2); declare -p a; declare -A m=([k]=v); declare -p m; declare -l low=ABC; echo $low; declare -u up=abc; echo $up; declare -x ex=1; env | grep '^ex='; declare -p nope 2>/dev/null; echo $?; declare -a e; declare -p e; declare q='a"b$c`d\e'; declare -p q; declare nl=$'a\nb'; declare -p nl
f() { declare l=1; declare -g g=2; local -i i=3+4; echo $i; }; f; echo "[$l][$g]"; typeset t=5; echo $t; declare +x ex; env | grep -c '^ex='; export e1=a e2; e2=b; env | grep '^e[12]=' | sort; export -n e1; env | grep -c '^e1='
### local
x=g; f() { local x; echo "[$x]"; x=l; g; echo $x; }; g() { echo "g:$x"; x=changed; }; f; echo $x; h() { local a=1 b=2 c; echo "$a$b$c"; unset a; echo "[$a]"; }; h; k() { local IFS=,; set -- 1 2; echo "$*"; }; k; echo "a b" | { read p q; echo $q; }
### nameref
f() { local -n r=$1; r=new; r+=X; }; v=old; f v; echo $v; declare -n al=arr; arr=(1 2 3); echo ${al[1]} ${#al[@]}; al[1]=z; echo ${arr[@]}; al+=(q); echo ${arr[@]}; echo ${!al}; unset -n al; echo ${arr[0]}; g() { local -n out=$1; out=(x y); }; g res; echo ${res[@]}
### arrays
a=(one two "three four"); echo ${a[0]} ${a[2]} ${#a[@]} ${#a[2]} "${a[@]}" ${a[-1]} $a; a+=(five); a[10]=ten; echo ${#a[@]} ${!a[@]}; unset 'a[1]'; echo ${!a[@]} "${a[@]:0:2}"; for x in "${a[@]}"; do echo "<$x>"; done; b=("${a[@]}"); echo ${!b[@]}; c=([3]=x [1]=y z); echo ${!c[@]} ${c[@]}; a=(); echo ${#a[@]}; echo "[${a[@]}]" "[${a[*]}]"
d=(1 2 3 4 5); echo ${d[@]:1:2} ${d[@]: -2} "${d[*]}" "${d[@]/3/X}" "${d[@]#1}"; IFS=-; echo "${d[*]}"; unset IFS; i=2; echo ${d[i]} ${d[i+1]} ${d[$i]}; e=($(echo x y z)); echo ${e[1]}; e[1]=; echo ${#e[@]}; [[ -v d[1] ]] && echo set; [[ -v d[9] ]] || echo unset; s=str; s[1]=el; echo ${s[@]}; echo "${#d}" ; x=(${d[@]}); echo ${#x[@]}; d[0]+=9; echo ${d[0]}; unset d; echo ${#d[@]}
### assoc
declare -A m; m[a]=1; m["b c"]=2; m[$'x']=3; echo ${m[a]} ${m["b c"]} ${#m[@]}; for k in "${!m[@]}"; do echo "$k=${m[$k]}"; done | sort; unset 'm[a]'; echo ${#m[@]}; [[ -v m[x] ]] && echo has; [[ -v m[zz] ]] || echo hasnt; m[x]+=9; echo ${m[x]}; declare -A n=([one]=1 [two]=2); k=one; echo ${n[$k]} ${n[two]}; ((n[one]++)); echo ${n[one]}; declare -A z=(a 1 b 2); echo ${z[a]} ${z[b]}; w=("${!n[@]}"); echo ${#w[@]}; m[a.b/c]=p; echo ${m[a.b/c]}; key='x y'; m[$key]=q; echo "${m[$key]}" ${m[nokey]:-dflt}
### mapfile
printf 'a\nb\nc\n' > f; mapfile -t l < f; echo ${#l[@]} "${l[@]}"; mapfile l < f; printf '%s' "${l[@]}"; readarray -t -n 2 l < f; echo "${l[@]}"; mapfile -t -s 1 l < f; echo "${l[@]}"; mapfile -d , -t l <<< "x,y"; echo ${#l[@]} ${l[0]}; mapfile -t -O 2 l < f; echo ${!l[@]}
### getopts
t() { local OPTIND o; while getopts ":ab:c" o "$@"; do case $o in a) echo a;; b) echo "b=$OPTARG";; c) echo c;; :) echo "need $OPTARG";; \?) echo "bad $OPTARG";; esac; done; shift $((OPTIND-1)); echo "rest $*"; }; t -a -b val x y; t -abval -c z; t -b; t -z; t -ac -- -a; t; while getopts xy o -xy; do echo $o $OPTIND; done; echo $OPTIND $o
### set
set -- a b; echo $1 $2; set -- ; echo $#; set a b c; echo $#; set -x 2>/dev/null; set +x 2>/dev/null; set -o | grep -E '^(errexit|noglob|pipefail)'; set -f; set -o | grep noglob; case $- in *f*) echo hasf;; esac; set +f; x='a b'; set | grep '^x='; set +o | grep pipefail
### shopt
shopt nullglob; shopt -s nullglob; shopt nullglob; echo $?; shopt -q nullglob; echo $?; shopt -u nullglob; shopt -q nullglob; echo $?; shopt -p extglob; shopt nosuch 2>/dev/null; echo $?; shopt -o errexit
### cd
mkdir -p a/b; cd a/b; echo ${PWD##*/}; cd ..; echo ${PWD##*/}; cd - >/dev/null; echo ${PWD##*/}; cd ../..; ln -s a/b l; cd l; echo ${PWD##*/}; pwd | sed 's,.*/,,'; pwd -P | sed 's,.*/,,'; cd ..; ls; cd nodir 2>/dev/null; echo $?; cd; [ "$PWD" = "$HOME" ] && echo home; CDPATH=a; cd b | sed 's,.*/,,'; (cd /; pwd); cd /usr/./bin/../lib; pwd
### dirs
mkdir x y; b=$PWD; pushd x >/dev/null; pushd ../y >/dev/null; dirs | tr ' ' '\n' | sed 's,.*/,,'; popd >/dev/null; echo ${PWD##*/}; popd > /dev/null; [ $PWD = $b ] && echo back; popd 2>/dev/null; echo $?; pushd x > /dev/null; pushd > /dev/null; [ $PWD = $b ] && echo swapped; dirs -c; dirs | wc -w | tr -d ' '
### type
f() { :; }; type -t f cd ls if nosuch; type cd; type -p ls >/dev/null && echo p; command -v cd f; command -v nosuch; echo $?; command echo hi; f() { echo shadow; }; echo() { builtin echo "[$@]"; }; echo x; command echo y; unset -f echo; echo z; builtin nosuch 2>/dev/null; echo $?; type if; hash -r; echo $?
### env-prefix
X=1 env | grep '^X='; echo "[$X]"; f() { echo "f:$X"; }; X=2 f; echo "[$X]"; Y=a; Y=b eval 'echo $Y'; echo $Y; IFS=: read a b <<< "p:q"; echo $a $b; A=1 B=$A; echo "$A$B"; Z=1 Q=2 sh -c 'echo $Z$Q'; PATH=/nonexist ls 2>/dev/null; echo $?; x=5 y=$((x+1)); echo $y; FOO=bar true; echo "[$FOO]"
### umask
umask 022; umask; umask -S; umask 077; touch p; ls -l p | cut -c1-10; umask u=rwx,g=rx,o=; umask; umask g-w; umask
### kill-l
kill -l 9; kill -l TERM; kill -l 137; kill -0 $$; echo $?; kill -0 99999999 2>/dev/null; echo $?
### jobs
sleep 0.2 & jobs | sed 's/ *$//'; jobs -p | wc -l | tr -d ' '; kill %1; wait %1 2>/dev/null; echo $?; sleep 5 & disown; jobs; kill $!; wait 2>/dev/null; echo ok
### misc-vars
echo ${BASH_VERSINFO[0]}; [[ $RANDOM -ne $RANDOM || $RANDOM -ne $RANDOM ]] && echo rnd; RANDOM=1; [ $RANDOM -lt 32768 ] && echo ok; [ $SECONDS -lt 5 ] && echo s; SECONDS=100; [ $SECONDS -ge 100 ] && echo s2; [ -n "$PPID" ] && echo pp; [ $UID = $(id -u) ] && echo uid; [ ${#EPOCHREALTIME} -ge 17 ] && echo ert; f() { echo "${FUNCNAME[0]} ${FUNCNAME[1]} ${BASH_LINENO[0]}"; }; f; g() { f; }; g; echo ${BASH_SOURCE[0]##*.}
### caller
f() { caller 0 | cut -d' ' -f1,2; }; g() { f; }
g
f
### compgen
compgen -W "apple banana avocado" a; compgen -A function; zz1() { :; }; compgen -A function zz; compgen -W "a b" z; echo $?
### unset
x=1; unset x; echo "[$x]"; f() { :; }; unset f; type -t f; echo $?; unset nosuch; echo $?; a=1; a() { :; }; unset a; echo "[$a]"; type -t a; unset -v PATHX; echo $?
### let
let x=1+2 y=x*2; echo $x $y; let 'z = 5 > 3'; echo $z $?; let 0; echo $?; let "x += 5"; echo $x; let x++; echo $x
### break-status
for i in 1; do break; done; echo $?; while :; do (exit 3); break; done; echo $?; f() { for i in 1 2; do return $i; done; }; f; echo $?; break 2>/dev/null; echo $?
### xtrace
{ set -x; echo a "b c"; x=1; y="q r"; [ $x = 1 ]; for i in 1; do :; done; set +x; } 2>&1
PS4='>> '; { set -x; echo $x; f() { echo f; }; f; [[ $x == 1 ]]; (( x + 1 )); set +x; } 2>&1
### func-print
f() { echo hi; }; declare -F f; declare -F | tail -1; export -f f; bash -c f 2>/dev/null || sh -c true
### trap-in-func
f() { trap 'echo cleanup' EXIT; echo work; }; f; echo main; exit 2
### ifs-restore
old=$IFS; IFS=,; x="1,2,3"; set -- $x; IFS=$old; echo $# $2; p="a b"; echo $p
### pwd-env
echo ${PWD:+set} ${HOME:+set} ${OLDPWD-unset}; (unset HOME; cd 2>/dev/null; echo $?)
### shift-n
set -- 1 2 3 4; shift 2; echo $1; shift 3; echo $? $1; shift 0; echo $1
# born-c08
### read-bad-descriptor
x=old; read -t 0 -u 7; echo $?; read -u 7 x; echo $? $x; read -t 1 -u 7 x; echo $? $x; read -a x -u 7; echo $? $x; read x <&-; echo $? $x; read x </; echo $? $x; read -t 0 x <&-; echo $? $x; read -t .5 x <&-; echo $? $x; exec 7</dev/null; read -t 0 -u 7; echo $?; read -u 7 x; echo $? "[$x]"
(read -u 7 x; read x <&-; read x </) 2>&1 7<&- | sed 's/.*read: //'
### read-huge-count
x=o; read -n 2147483648 x <<<ab; echo $? $x; read -N 99999999999 x <<<ab; echo $? $x; read -n 2147483647 x <<<ab; echo $? $x
# born-7z4
### subscript-text-quotes
while IFS= read -r k; do (declare -A m; x=k; declare "m[$k]=1"; declare -p m; unset "m[$k]"; declare -p m) 2>&1 | sed 's/.*: line [0-9]*: //'; done <<'END'
\\
\\$x
\$x
a\\b
\`
\"
\a
a\ b
\]
"q"
'q'
"$x"
'$x'
"a b"c
"a\b\"\$"
a\$x"$x"
$'a\tb'
$x$x
END
### unset-empty-subscript
a=(1 2 3); unset 'a[$nope]'; echo $?; declare -p a; a=(1 2 3); unset 'a["1"]'; declare -p a; unset 'a[]' 2>/dev/null; declare -p a; declare -A m=([@]=1 [b]=2); unset 'm["@"]'; declare -p m
# born-376
### unset-special
for v in FUNCNAME DIRSTACK GROUPS PIPESTATUS BASH_COMMAND BASHPID BASH_SUBSHELL EPOCHREALTIME SRANDOM HISTCMD RANDOM SECONDS LINENO BASH_SOURCE BASH_LINENO BASHOPTS SHELLOPTS; do "$BASH" -c "unset $v; echo $v \$? \"\${$v+set}\"" 2>/dev/null; done
f() { unset 'FUNCNAME[@]'; echo "[$FUNCNAME]"; g; }; g() { echo "[$FUNCNAME]"; }; f; g; h() { unset FUNCNAME; echo "[$FUNCNAME]"; }; h; g
unset RANDOM SECONDS; RANDOM=5 SECONDS=6; echo $RANDOM $RANDOM $SECONDS
### local-special
f() { local RANDOM=5 SECONDS=7; echo $RANDOM $RANDOM $SECONDS; unset RANDOM; echo "[$RANDOM]"; }; f; f; [[ -n $RANDOM ]]; echo $?; ((SECONDS < 5)); echo $?
### unset-odd-elements
for s in "declare s; unset 's[@]'" "unset 'RANDOM[@]'" "unset 'LINENO[*]'" "declare s; unset 's[0]'; declare -p s" "declare s; unset 's[1]'" "declare -rA a=([x]=1); unset 'a[@]'" "a=(1); unset -n 'a[@]'; declare -p a" "a=(1); unset -n 'a[0]'; declare -p a" "unset 'zz[0]' 'zz[3]'; declare -p zz" "a=(1 2 3); declare -n r='a[1]'; unset r; declare -p a r" "declare -A m=([k]=1 [j]=2); declare -n r='m[k]'; unset r; declare -p m" "a=(1 2); declare -n r='a[7]'; unset r; declare -p a"; do (eval "$s" 2>/dev/null; echo $?); done
### convert-arrays
for s in 'declare -A a; declare -a a' 'declare -A a=([x]=1); declare -a a=(1)' 'declare -a a=(1); declare -A a=([x]=1)' 'declare -A a; f() { declare -ga a; echo $?; }; f' 'declare -A a; f() { declare -a a; echo $?; }; f' 'declare -A a; declare -ai a b; echo $?; declare -p a b' 'declare -A a; readonly -a a=(1)' 'declare -A a; declare -a a[1]=3; echo $?'; do "$BASH" -c "$s; echo \$?" 2>/dev/null; echo "= $?"; done
### alias-and-command-maps
alias a=1 b='x y'; echo "${BASH_ALIASES[b]}" ${#BASH_ALIASES[@]}; printf "%s\n" "${!BASH_ALIASES[@]}" | sort; [[ -v BASH_ALIASES[a] ]]; echo $?; [[ -v BASH_ALIASES[z] ]]; echo $?; BASH_ALIASES[q]="7 8"; BASH_ALIASES[q]+=9; declare BASH_ALIASES[r]=2; alias; echo ${BASH_ALIASES[z]-none}; unset 'BASH_ALIASES[a]'; alias a; alias n=5; x=n; echo $((BASH_ALIASES[$x] + BASH_ALIASES[n])); unalias -a; BASH_ALIASES=([k]=v); alias; declare -p BASH_ALIASES
BASH_CMDS[foo]=/bin/echo; foo hi; echo ${!BASH_CMDS[@]} ${BASH_CMDS[foo]}; (set -u; echo $((BASH_ALIASES[none])) ${#BASH_ALIASES[@]})
### show-empty-arrays
a=(); echo "[${a[@]@A}] [${a@A}] [${a[@]@Q}]"; declare -A m=(); echo "[${m[@]@A}] [${m@A}]"; declare -a b; echo "[${b[@]@A}]"; export y; declare -i n; declare z; echo "[${y@A}] [${n@A}] [${z@A}] [${zz@A}] [${zz[@]@A}]"
# born-376
### trap-in-last-command
for s in 'trap "echo q" USR1; kill -USR1 $$' '(trap "echo q" USR1; kill -USR1 $BASHPID); echo $?' 'x=$(trap "echo q" USR1; kill -USR1 $BASHPID); echo $x' '{ trap "echo q; exit 3" QUIT; kill -QUIT $BASHPID; } & wait $!; echo $?' 'trap "echo q \$?" USR1; trap "echo bye \$?" EXIT; (exit 4); kill -USR1 $$' '{ trap "echo hi" INT; kill -INT $BASHPID; echo after; } & wait'; do "$BASH" -c "$s"; echo "= $?"; done
### wait-with-child-trap
trap ': $((n++))' CHLD; sleep .2 & sleep .1 & wait; echo $? $n; sleep .1 & wait $!; echo $?
# born-376
# born-x8f
### wait-trap-changes-jobs
for t in wait 'jobs >/dev/null' 'wait -n' 'wait $p' '(exit 2)'; do "$BASH" -c "trap '$t' CHLD; (sleep .1; exit 4) & p=\$!; wait \$p; echo \$?; sleep .1 & wait; echo \$?"; echo "= $?"; done 2>/dev/null
trap 'jobs >/dev/null' CHLD; sleep .1 & sleep .2 & (sleep .3; exit 6) & wait $!; echo $?; trap - CHLD; (sleep .1; exit 3) & wait; wait $! 2>/dev/null; echo $?; (exit 3) & sleep .1; wait; wait $!; echo $?; (sleep .1; exit 3) & wait -n; wait $!; echo $?
### child-trap-forks
for s in "trap '(exit 2)' CHLD; (exit 5)" "trap /usr/bin/true CHLD; x=\$(echo a)" "trap '(:)' CHLD; (trap - CHLD; :) | (:)" "trap '(:)' CHLD; (exit 5); echo \$?"; do "$BASH" -c "$s"; echo "= $?"; done
### background-trap-reset
for s in 'trap - QUIT; kill -QUIT $BASHPID; echo a' "trap 'echo i' INT; trap - INT; /bin/sh -c 'kill -INT \$\$; echo c'" "/bin/sh -c 'kill -INT \$\$; echo c'"; do "$BASH" -c "{ $s; } & wait \$!; echo \$?"; done
### declare-plus-arrays
for s in 'declare -A m=([a]=1); declare +a m' 'declare -A m=([a]=1); declare +A m' 'm=(1); declare +a m' 'm=(1); declare +A m' 'declare -A m; declare +ax m' 'declare -A m; typeset +a m[a]=2' 'm=(1); declare +A m=(2)' 'm=1; declare +a m' 'm=1; declare -A m' 'm=1; declare -A m=([k]=v)'; do "$BASH" -c "$s; echo \$?; declare -p m" 2>/dev/null; done
### unset-assigned-special
for v in HISTCMD EPOCHSECONDS EPOCHREALTIME BASHPID BASH_SUBSHELL BASH_COMMAND GROUPS DIRSTACK SRANDOM LINENO; do eval "$v=5"; unset $v; echo "$v[${!v}]"; done
### declare-empty-key
f() { declare -A m; k='""'; declare "m[$k]=1"; echo in; declare 'm[$zz]=1'; echo $?; declare -p m; }; f 2>/dev/null; a=(1); declare 'a[$zz]=5'; declare -p a
### alias-names
alias a/b=1 ok=2 'g?=3' é=5 'x y=6' '$q=7' 2>/dev/null; echo $?; alias ok 'g?' é; BASH_ALIASES['a b']=1 2>/dev/null; echo $? ${#BASH_ALIASES[@]}
### read-nothing-bad-descriptor
read -n0 x <&-; echo $?; read -n0 x </; echo $?; read -n0 x </dev/null; echo $?; read -n0 x <<<a; echo $?
### child-trap-counts
n=0; trap '((n++))' CHLD; (:); (:); x=$(:); /usr/bin/true; echo $n; n=0; sleep .1 & sleep .2 & sleep .3 & wait; echo $n
run=3; for i in 1 2 3; do (sleep .$i) & done; trap '((run--))' CHLD; wait; echo $run
### background-trap-reset-parent
for s in INT QUIT; do "$BASH" -c "trap 'echo x' $s; { trap - $s; /bin/sh -c 'kill -$s \$\$; echo child'; } & wait \$!; echo \$?" 2>/dev/null; done; "$BASH" -c "trap '' INT; { trap - INT; /bin/sh -c 'kill -INT \$\$; echo child'; } & wait \$!; echo \$?"
### local-scalar-to-array
f() { local s=5; local -A s; declare -p s; }; f; f() { local s=5; declare -a s; declare -p s; }; f; f() { declare -g s=5; declare -gA s; declare -p s; }; f
declare -a a=(1); declare +a a=(2) 2>/dev/null; echo $?; declare -p a; declare +a a=3 2>/dev/null; echo $?; declare -p a
# born-vih
### declare-global-under-local
while IFS= read -r l; do echo "- $l"; "$BASH" -c "$l" x 2>/dev/null; echo "= $?"; done <<'END'
f() { local g=1; declare -gA g=([a]=1); declare -p g; }; f; declare -p g
f() { local g=1; declare -g g=2; declare -gx g; declare -gi g+=3; declare -p g; }; f; declare -p g
g=7; f() { local g=1; declare -ga g; declare -p g; }; f; declare -p g
f() { local -A g=([q]=1); declare -ga g=(5); declare -p g; }; f; declare -p g
g=7; f() { local g=1; h; echo $g; }; h() { local g=2; declare -g g=3; echo $g; }; f; echo $g
f() { local -n g=x; declare -g g=3; }; f; declare -p g
f() { local g=1; declare -gr g=2; g=5; echo $g; declare -g g=3; echo $?; }; f; g=9; echo $g
f() { local g=1; declare -g g=2; unset g; echo "[$g]"; }; f; echo $g
f() { local g=1; declare -g g=2 h=3 g=4; echo $g$h; }; f; echo $g
f() { g=2 k; echo "[$g]"; }; k() { declare -g g=5; echo "$g"; }; f; echo "[$g]"
f() { local RANDOM=5; declare -g RANDOM=6; echo $RANDOM; }; f; ((RANDOM != 6)); echo $?
f() { local PATH=/nope; declare -g PATH=/bin:/usr/bin; type ls; }; f; type ls
END
### assignment-before-function
k() { local g; echo "[$g]"; declare -g g=7; }; g=2 k; echo "[$g]"; k() { unset g; echo "[$g]"; }; g=1; g=2 k; echo "[$g]"; k() { g=5; }; g=2 k; echo "[$g]"
### readonly-attributes
for s in 'r=1; readonly r' 'r=(1); readonly r'; do for o in -a -A -i -x -l -t -r -ra +x +i +a +A; do "$BASH" -c "$s; declare $o r; echo \"$o \$?\"; declare -p r" 2>/dev/null; done; done
readonly r=1; f() { local r; echo $?; local -a r; echo $?; declare -i r; echo $?; declare -g r; echo $?; }; f 2>/dev/null; declare -p r
f() { local -r q=1; local q; echo $?; g; }; g() { local q; echo $?; local q=3; echo $?; }; f 2>/dev/null; a=(1); declare -n a 2>/dev/null; echo $?
### key-text-in-place-names
declare -A m; read 'm["a b"]' <<<5; read "m['c']" <<<6; read 'm[d\ e]' <<<7; k='x y'; printf -v 'm[$k]' 8; printf -v 'm["z"]' 9; for x in 'a b' c 'd e' 'x y' z; do echo "${m[$x]}"; done; echo ${#m[@]}
[ -v 'm["a b"]' ]; echo $?; test -v "m['c']"; echo $?; [ -v 'm[$k]' ]; echo $?; [[ -v m[$k] ]]; echo $?; [ -v 'm[no]' ]; echo $?; k='$x'; m[$k]=1; [[ -v m[$k] ]]; echo $?
declare -A w; (exit 3) & wait -n -p 'w["q r"]'; echo $? "${!w[@]}"; a=(1); read 'a["1"]' <<<5; declare -p a; getopts a 'x y' -a 2>/dev/null; echo $?
### key-text-runs-nothing
declare -A m; k='$(touch RAN)`touch RAN`'; if [[ -n $BORN_VERSION ]]; then read "m[$k]" <<<1; read 'm[$k]' <<<1; printf -v "m[$k]" 1; [ -v "m[$k]" ]; a=(1); fi 2>/dev/null
# born-0kk
a=(1); [[ -z $BORN_VERSION ]] || { read "a[$k]" <<<1; } 2>/dev/null
[[ -z $BORN_VERSION ]] || { [ -v "a[$k]" ]; } 2>/dev/null
ls
### wait-after-end
(exit 3) & p=$!; sleep .1; wait; wait $p; echo $?; (exit 3) & a=$!; (exit 4) & b=$!; sleep .1; wait; wait $a 2>/dev/null; echo $?; wait $b; echo $?
### child-trap-exact
# bash now and then counts one too few or too many here, so it only says what is expected.
if [[ -z $BORN_VERSION ]]; then printf '%s\n' 6 6 6 6 6 3; exit; fi
for i in 1 2 3 4 5; do n=0; trap '((n++))' CHLD; for j in 1 2 3 4 5 6; do (:) & done; wait; trap - CHLD; echo $n; done
n=0; trap '((n++))' CHLD; /usr/bin/true | /usr/bin/true | /usr/bin/true; trap - CHLD; echo $n
### background-reset-signals
K='K() { /bin/sh -c "kill -$1 \$\$; echo c"; echo $?; }'
for s in 'trap - INT; K INT' 'trap - QUIT; K QUIT; K INT' 'trap "echo q" INT; trap - INT; K INT; trap - INT; K INT' 'trap "" INT; trap - INT; K INT' 'trap - QUIT; kill -QUIT $BASHPID; echo a' '(trap - INT; K INT)' 'K INT; K QUIT'; do for p in : 'trap "echo x" INT' 'trap "echo x" QUIT'; do "$BASH" -c "$K; $p; { $s; } & wait \$!; echo \$?" 2>/dev/null; done; done
### declare-plus-a-list
declare +a z=(1 2) 2>/dev/null; echo $?; declare -p z; y=1; declare +a y=(3) 2>/dev/null; echo $?; declare -p y
### key-set-as-given
declare -A m=([q]=1 [ab]=1 [real]=1); x=real; for k in "'q'" '"q"' 'a\b' '$x' '${x}' q real; do [[ -v m[$k] ]]; echo $?; done
declare -A seen; for w in a '"a"' a "'a'" '\a' '"a"'; do if [[ -v seen[$w] ]]; then echo "again $w"; else seen[$w]=1; fi; done; echo ${#seen[@]}
### child-trap-disown-and-stop
trap 'echo c' CHLD; (exit 3) & disown; sleep .1; echo k; (sleep .1) & disown -a; sleep .2; echo k; trap - CHLD; sleep 5 & disown; p=$!; wait; echo w; kill $p
n=0; trap '((n++))' CHLD; set -m; sleep .3 & kill -STOP $!; sleep .1; echo $n; kill -CONT $!; sleep .5; echo $n
### child-trap-ignored
trap '' CHLD; (exit 3); echo $?; (exit 4) & wait $!; echo $?; true | (exit 5); echo ${PIPESTATUS[@]}; echo $(exit 6)$?; trap -p
# born-0vo
### ignored-child-signal-inherited
trap '' CHLD; "$BASH" -c 'trap -p; (exit 3); echo $?; (exit 4) & wait $!; echo $?; trap "echo c" CHLD; (exit 3); trap - CHLD; "$BASH" -c "trap -p; (exit 5); echo \$?"'; ("$BASH" -c 'trap -p'); "$BASH" -c 'trap -p' & wait; "$BASH" -c 'trap -p' | cat; (exec "$BASH" -c 'trap -p'); trap - CHLD; "$BASH" -c 'trap -p; echo -'; trap : CHLD; "$BASH" -c 'trap -p; echo -'
### map-keys-at-and-star
declare -A seen; seen[a]=1; for w in @ '*'; do [[ -v seen[$w] ]]; echo $?; [ -v "seen[$w]" ]; echo $?; done; seen[@]=2; w=@; [[ -v seen[$w] ]]; echo $?; [ -v 'seen[*]' ]; echo $?
a=(1 2); [[ -v a[$w] ]]; echo $?; [ -v 'a[*]' ]; echo $?; b=(); [[ -v b[@] ]]; echo $?; s=5; [[ -v s[@] ]]; echo $?
### disown-forms
disown 2>/dev/null; echo $?; disown -a; echo $?; disown -r; echo $?; disown -h 2>/dev/null; echo $?; disown %1 2>/dev/null; echo $?
sleep .3 & disown -r; sleep .3 & sleep .3 & disown -h %1; jobs | wc -l | tr -d ' '; disown %1; jobs | wc -l | tr -d ' '; disown -a; jobs; (exit 3) & p=$!; sleep .1; disown; wait $p; echo $?; (exit 3) & p=$!; sleep .1; disown -a; wait $p 2>/dev/null; echo $?
### background-pipeline-job
true | (exit 4) & wait $!; echo $?; (exit 5) | true & wait $!; echo $?; exit 3 | exit 4 & wait; echo $?; sleep .1 | sleep .2 & a=$!; sleep .2 | true & wait $a $!; echo $?; [[ $a == $! ]]; echo $?
SECONDS=0; sleep 1.2 | true & wait $!; echo $((SECONDS>0)); sleep 5 | sleep 5 & kill %1; wait %1 2>/dev/null; echo $?; sleep 5 | sleep .1 & p=$(jobs -p); sleep .2; jobs | wc -l | tr -d ' '; kill $p; wait 2>/dev/null; jobs
echo r | cat | tr r s & wait; (echo q | cat & wait); echo $(echo z | cat & wait); f() { echo f; }; f | cat & wait; for i in 1 2 3; do echo $i | cat & done | sort; { read x; echo "[$x]"; } | cat & wait
sleep .2 | sleep .1 & wait -n -p v; [[ $v == $! ]]; echo $?; sleep .1 | true & wait -p v $!; [[ $v == $! ]]; echo $?; K() { /bin/sh -c 'kill -INT $$; echo c'; }; K | cat & wait; true | { trap - INT; K; } & wait $!; echo $?
### background-pipeline-pipefail
set -o pipefail; (exit 5) | (exit 6) | true & wait $!; echo $?; (exit 5) | true & wait -n; echo $?; (exit 7) | true & set +o pipefail; wait $!; echo $?; (exit 7) | true & set -o pipefail; wait $!; echo $?
### background-pipeline-child-traps
if [[ -z $BORN_VERSION ]]; then printf '%s\n' 2 3; exit; fi
n=0; trap '((n++))' CHLD; sleep .2 | sleep .1 & wait; echo $n; n=0; set -m; sleep .1 | sleep .2 | sleep .3 & wait; echo $n
### export-readonly-array-flag
readonly r=1; readonly -a r; export -a r; export -A r; echo $?; declare -p r; readonly -a q; declare -p q; x=1; readonly -a x; declare -p x; export -a y=2; declare -p y; readonly -a v=(1 2); declare -p v
### local-takes-prefix-value
g() { local a; echo "[$a]"; }; f() { g; }; a=1 f; f() { local a; echo "[$a]"; a=3; g; }; a=1 f; f() { local a=9; g; }; a=1 f; f; f() { h; }; h() { local a=5; g; }; a=1 f; f() { unset a; g; }; a=1 f; g() { local a+=x; echo "$a"; }; a=1 g; echo "[$a]"
### local-in-sourced-file
echo 'local a b=2; echo "[$a$b]"; a=8; local -; set -f' >s; f() { local a=9; . ./s; echo "$a$b $-"; }; f; echo "[$a$b] $-"; f() { . ./s; echo "$a$b"; }; a=1 f; a=4; f; echo "$a"
### assignment-before-command-is-plain
a=(1 2); f() { echo "${a[@]}"; declare -p a; }; a=5 f; a+=5 f; a=5 eval 'declare -p a'; a=5 /usr/bin/env | grep ^a=; declare -p a; declare -A m=([x]=1); m=5 /usr/bin/env | grep ^m=; declare -p m
{ a[1]=7 /bin/echo hi; } 2>/dev/null; a[1]=7 eval 'echo ${a[@]}' 2>/dev/null; declare -i i=3; i=2+2 eval 'declare -p i'; declare -u u=x; u=b /usr/bin/env | grep ^u=; declare -p i u
x=1; declare -n r=x; r=5 eval 'echo $x $r'; r=5 /usr/bin/env | grep '^[xr]='; echo $x; SECONDS=50 eval 'echo $SECONDS'; echo $((SECONDS<5)); RANDOM=5 eval 'echo $((RANDOM==RANDOM))'; ((RANDOM==RANDOM && RANDOM==RANDOM)); echo $?; PATH=/nope eval 'type ls' 2>/dev/null; type ls; readonly q=1; q=2 /bin/echo hi 2>/dev/null; echo $? $q
### assignment-through-element-reference
z=(a b); declare -n e='z[1]'; e=5 /usr/bin/env | grep '^[ez]'; echo "${z[@]}"; f() { echo "$e ${z[@]}"; declare -p | grep -c 'z\['; }; e=5 f; echo "${z[@]} $e"; e=6; echo "${z[@]}"
### kill-finished-job
set -m; true & sleep .1; kill %1 2>/dev/null; echo $?; sleep 5 | sleep 5 & kill %%; wait $! 2>/dev/null; echo $?
# born-fjs
### declared-with-assignment-before
a=1 export a; echo "[$a]"; b=1 readonly b; echo "[$b]"; f() { c=1 local c; echo "[$c]"; d=8 local d=9; echo "[$d]"; e=1 declare e; echo "[$e]"; }; c=0; f; echo "[$c$d$e]"; g=1 declare g; echo "[$g]"; h=1 declare -x h; declare -p h; i=1 typeset i=2; echo "[$i]"
j=1 export k=2; echo "[$j$k]"; l=1; l=2 export l; echo $l; m=1 export n=$m; echo "[$m$n]"; o=1 export o=2; echo $o; p=1 export -n p; echo "[$p]"; q=1; q=2 unset q; echo "[$q]"; i=1; i=2 eval 'unset i; echo $i'; echo $i; f() { a=5 export a; }; f; echo $a; f() { local v=1; v=2 eval 'unset v; echo $v'; echo $v; }; f
a=0; f() { unset a; echo "[$a]"; }; a=1 a=2 f; echo $a; f() { a=3 eval 'declare -g a=9; echo $a'; echo $a; }; f; echo $a
### posix-special-assignments
set -o posix; a=1 :; echo "[$a]"; b=1 eval 'echo $b; b=3'; echo "[$b]"; c=1 true; echo "[$c]"; f() { :; }; d=1 f; echo "[$d]"; e=1 export g=2; echo "[$e]"; declare -p a; h=1 /usr/bin/true; echo "[$h]"; i=1 set -- x; echo "[$i]"; j=1 command :; echo "[$j]"; k=1 . /dev/null; echo "[$k]"; l=1 unset zz; echo "[$l]"
POSIXLY_CORRECT=1 "$BASH" -c 'shopt -qo posix; echo $?; a=1 :; echo $a'; set +o posix; POSIXLY_CORRECT=1; shopt -qo posix; echo $?; unset POSIXLY_CORRECT; shopt -qo posix; echo $?
### lists-and-appends-before-commands
a=(7 8) /usr/bin/env | grep ^a=; a=(7 "8 9" [5]=x $((1+1))) eval 'declare -p a'; f() { declare -p a; }; a=(1 2) f; a=() f; a+=(3) f; declare -A m; m=([k]=v) f 2>/dev/null; m=([k]=v) eval 'declare -p m'
declare -i n=1; n+=4 eval 'echo $n'; n+=4 /usr/bin/env | grep ^n=; echo $n; n+=x eval 'echo $n'; n=2+2 eval 'echo $n'; s=a; s+=b eval 'echo $s'; declare -u u=a; u+=b eval 'echo $u'
### length-in-c-locale
unset LC_ALL LC_CTYPE; LANG=en_US.UTF-8; x=é日; echo ${#x}; LC_ALL=C eval 'echo ${#x}'; echo ${#x}; LC_ALL=C; echo ${#x}; unset LC_ALL; echo ${#x}; f() { local LC_ALL=C; echo ${#x}; }; f; echo ${#x}; LANG=C; echo ${#x}; LC_CTYPE=en_US.UTF-8; echo ${#x}; a=(é); LC_ALL=POSIX; echo ${#a[0]} ${#a[@]}; set -- 日; echo ${#1}
### globignore-restored
touch .h v s; GLOBIGNORE=v eval 'echo *'; echo *; GLOBIGNORE=v; echo *; GLOBIGNORE=; echo *; GLOBIGNORE=v; unset GLOBIGNORE; echo *; f() { local GLOBIGNORE=s; echo *; }; f; echo *
### background-negated
! true & wait $!; echo $?; ! false & wait $!; echo $?; ! (exit 3) & wait $!; echo $?; { ! true; } & wait $!; echo $?; true && ! true & wait $!; echo $?
### jobs-long
p() { jobs -l | sed 's/ *[0-9]\{3,\}/ P/'; }; sleep .2 | sleep .3 & p; wait; sleep .2 | tr '|' "|" | sleep .2 & p; wait; sleep .1 & p; wait
### locals-under-assignment-before
a=0; f() { a=1 eval 'declare -g a=6; local a'; }; f; echo $a; a=0; f() { a=1 eval 'local a'; echo "[$a]"; }; f; echo $a; echo 'local a' >e; f() { a=1 . ./e; echo "[$a]"; }; f; echo $a; f() { a=1 command local a; echo "[$a]"; }; f; echo $a; f() { local a=5; a=1 local a; echo $a; a=2 eval 'local a=3'; echo $a; }; f; echo $a; f() { a=1 eval 'unset a; local a=4'; echo $a; }; f; echo $a
a=0; a=1 eval 'declare -g a=5'; echo $a; a=0; a=1 declare -g a=5; echo $a; a=0; a=1 declare -g a; echo $a; f() { a=1 declare -g a=5; echo $a; }; f; echo $a; b=1 command export b; echo $b
### posix-variable
set -o posix; echo "[$POSIXLY_CORRECT]"; POSIXLY_CORRECT=1 /usr/bin/true; shopt -qo posix; echo $?; f() { local POSIXLY_CORRECT; }; f; shopt -qo posix; echo $?; set +o posix; echo "[$POSIXLY_CORRECT]"; POSIXLY_CORRECT=2; set -o posix; echo $POSIXLY_CORRECT; unset POSIXLY_CORRECT; shopt -qo posix; echo $?; "$BASH" --posix -c 'echo $POSIXLY_CORRECT'
### length-without-locale
unset LANG LC_ALL LC_CTYPE; x=é; echo ${#x}; LANG=; echo ${#x}; LC_ALL=C; echo ${#x}; unset LC_ALL; echo ${#x}; env -i "$BASH" --norc -c 'x=é; echo ${#x}'
### posix-variable-and-local-options
f() { local -; set -o posix; }; f; echo ${POSIXLY_CORRECT-u}; set -o posix; f() { local -; set +o posix; }; f; echo ${POSIXLY_CORRECT-u}; POSIXLY_CORRECT=1 /usr/bin/true; shopt -qo posix; echo $?
f() { a=1 builtin local a=3; echo $a; }; a=0; f; echo $a
### jobs-negated
! sleep .2 & jobs | sed 's/  *$//'; wait; ! sleep .2 | sleep .2 & jobs; wait
# born-suh
### local-in-eval-under-assignment
a=0; f() { a=1 eval 'local a; unset a; echo "[$a]"'; echo "[$a]"; }; f; echo $a; f() { a=1 eval 'local a=3; unset a; a=4; echo "[$a]"'; echo "[$a]"; }; f; echo $a; f() { a=1 eval 'g; local a; unset a'; echo $a; }; g() { local a; a=4; }; f; echo $a; f() { local a=5; a=1 eval 'local a; unset a; echo "[$a]"'; echo "[$a]"; }; f; echo $a
f() { a=1 eval 'a=2 local a; echo $a'; echo $a; }; f; echo $a; f() { a=1 eval 'a=2 local a=3; echo $a'; echo $a; }; f; echo $a; f() { local a=5; a=1 eval 'a=2 local a; echo $a'; echo $a; }; f; echo $a; f() { a=1 eval 'local a; echo $a; a=2 local a; echo $a'; echo $a; }; f; echo $a; f() { a=1 eval 'a=2 eval "local a; echo \$a"; echo $a'; echo $a; }; f; echo $a
f() { a=1 eval 'local a=7; g; h() { unset a; echo $a; }; h; echo $a'; echo $a; }; g() { echo $a; }; f; echo $a; f() { a=1 eval 'local a=3; local a; echo $a; declare a=9; echo $a; unset a; unset a; echo "[$a]"'; echo $a; }; f; echo $a; f() { a=1 eval 'unset a; echo $a; local a=4; unset a; echo "[$a]"'; echo "[$a]"; }; f; echo $a
echo 'local a=3; echo $a; unset a; echo "[$a]"' >e; f() { a=1 . ./e; echo $a; }; f; echo $a; f() { a=1 eval 'local -a a=(1 2); echo ${#a[@]}'; echo $a; a=1 eval 'local -n a=b; b=7; echo $a'; echo $a; }; f; echo $a; f() { a=1 eval 'local a=3 b=4; declare -p a; readonly a; export b'; echo $a $b; a=6; }; f; echo $a
### declared-through-command-and-builtin
a=1 command -- export a; echo "[$a]"; b=2 command -p export b; echo "[$b]"; c=3 command -p -- export c; echo "[$c]"; d=4 builtin -- export d; echo "[$d]"; e=5 command -v export e; echo "[$e]"; builtin --; echo $?; builtin -x 2>/dev/null; echo $?; builtin -- echo a
### posix-variable-more
p() { shopt -qo posix; echo $?; }; f() { local POSIXLY_CORRECT; p; POSIXLY_CORRECT=2; p; }; set -o posix; f; p; set +o posix; f; p; POSIXLY_CORRECT=1 eval p; p; true; echo $POSIXLY_CORRECT; set +o posix; POSIXLY_CORRECT=1 true; p; POSIXLY_CORRECT=1 command :; p; POSIXLY_CORRECT=1 :; p
### options-in-the-environment
unset BASHOPTS SHELLOPTS 2>/dev/null; for v in posix errexit:nounset noglob '' ignoreeof:privileged monitor; do echo "- $v"; env SHELLOPTS=$v "$BASH" --norc -c 'echo "$SHELLOPTS ${POSIXLY_CORRECT-u} $-"; env | grep SHELLOPTS'; done; env SHELLOPTS=braceexpand:bogus:posix "$BASH" +o posix -c 'echo "$SHELLOPTS"' 2>/dev/null; env SHELLOPTS=xtrace "$BASH" -c '/usr/bin/env' 2>/dev/null | grep SHELLOPTS
env BASHOPTS=nullglob:bogus "$BASH" -c 'shopt nullglob; echo no*such; env | grep -c "BASHOPTS=.*nullglob"'; export SHELLOPTS; set -f; env | grep SHELLOPTS; "$BASH" -c 'echo $-'; read SHELLOPTS <<<a; echo $?; (SHELLOPTS=x; echo no); echo $?
### background-timed-and-negated-twice
{ time ! true & wait $!; echo $?; time ! false & wait $!; echo $?; ! time true & wait $!; echo $?; } 2>/dev/null; ! ! ! true & wait $!; echo $?; ! ! sleep .1 & jobs; wait; !  sleep .1 & jobs; wait; ! ! sleep .1 | sleep .1 & jobs; wait
### jobs-long-states
p() { jobs -l | sed 's/ *[0-9]\{3,\}/ P/'; }; true | false & sleep .1; p; true | cat | true & sleep .1; p; false | sleep .3 & sleep .1; p; wait; set -m; true | sleep 1 | sleep 1 & sleep .1; kill -STOP %1; sleep .1; p; kill -CONT %1; sleep .1; p; kill %1; sleep .1; p; sleep 1 & sleep .1; kill -TTIN %1; sleep .1; p; kill -9 %1; sleep .1; jobs; sleep 1 & sleep 1 & sleep .1; kill -TSTP %1; sleep .1; p; jobs; kill -CONT %1; sleep .1; jobs; jobs %-; kill -9 %+; kill -9 %2
### jobs-in-subshells
sleep .5 & f() { jobs; }; f | cat; jobs | cat; command jobs | cat; eval jobs | cat; if jobs; then :; fi | cat; true | jobs; true | { jobs; }; echo -; (f); (jobs) & wait $!; f & wait $!; { jobs; } & wait $!; jobs & wait $!
x=$(jobs); echo "1$x"; x=$( (jobs) ); echo "2$x"; x=$(f); echo "3$x"; x=$({ jobs; }); echo "4$x"; x=$(jobs | cat); echo "5$x"; cat <(jobs); (kill %1; echo $?) 2>/dev/null; (wait %1; echo $?) 2>/dev/null; (wait; echo $?); (disown %1; echo $?) 2>/dev/null; (sleep .1 & jobs); jobs
### local-under-two-assignments
a=0; f() { a=1 eval 'a=2 eval "a=3 local a; echo \$a"; echo $a'; echo $a; }; f; echo $a; f() { a=1 eval 'local a; a=2 eval "a=3 local a; echo \$a"; echo $a'; echo $a; }; f; echo $a; f() { a=1 eval 'a=2 eval "a=3 declare a=4; echo \$a"; echo $a'; echo $a; }; f; echo $a; f() { local a=9; a=1 eval 'a=2 eval "a=3 local a"; echo $a'; echo $a; }; f; echo $a
echo 'a=3 local a; echo $a' >e; f() { a=1 eval 'a=2 . ./e; echo $a'; echo $a; }; f; echo $a; f() { IFS=: eval 'IFS=, eval "IFS=. local IFS"'; }; f; printf %q "$IFS"; echo
h() { unset a; echo "[$a]"; unset a; echo "[$a]"; unset a; echo "[$a]"; }; f() { a=1 eval 'a=2 eval "a=3 h"; echo $a'; echo $a; }; f; echo $a; a=0; f() { a=1 eval 'local a=2; a=3 h; echo $a'; echo $a; }; f; echo $a
### posix-special-locals-and-unset
set -o posix; a=0; f() { a=1 eval 'local a; unset a; echo "[$a]"'; echo "[$a]"; }; f; echo "[$a]"; f() { a=1 eval 'local a=3'; echo "[$a]"; }; f; echo "[$a]"; f() { a=1 eval 'a=4'; }; f; echo $a; a=0; f() { local a=7; a=1 eval 'echo $a'; echo "[$a]"; }; f; echo $a; a=1 unset a; echo "[$a]"; b=5; b=1 eval 'unset b; echo "[$b]"'; echo "[$b]"; set +o posix; POSIXLY_CORRECT=1 unset POSIXLY_CORRECT; shopt -qo posix; echo $?
### jobs-shown-through-a-pipe
sleep .5 & \jobs | cat; "jobs" | cat; j=jobs; $j | cat; command -p jobs | cat; a=1 jobs | cat; builtin jobs | cat; $j -p | wc -l; echo $(jobs) | cat; jobs() { command jobs; }; jobs | cat; echo -; kill %1
### current-job
set -m; sleep 1 & sleep .1; kill -STOP %1; sleep .1; jobs; kill -9 %1; sleep .1; jobs; sleep 2 & sleep 2 & sleep 2 & sleep .1; kill -STOP %1; kill -STOP %2; sleep .1; jobs; kill -CONT %2; sleep .1; jobs; sleep 2 & jobs; kill -CONT %1; sleep .1; jobs; sleep 2 & jobs; bg %1; echo $?; jobs; kill %1 %2 %3 %4 %5
### trap-chld-in-plain-script
printf 'trap "echo c" CHLD; /usr/bin/true; trap -p CHLD; trap - CHLD; trap -p CHLD; echo "$@"\n' >s; chmod +x s; trap '' CHLD; ./s 1 '2 3'; env BASHOPTS=login_shell:nullglob "$BASH" --norc -c 'shopt login_shell nullglob'
### random-seeded-sequence
for s in 0 1 42 -5 -1 123456789 2147483646 2147483647 2147483648 4294967295 4294967296 99999999999 9223372036854775807; do RANDOM=$s; echo $s $RANDOM $RANDOM $RANDOM $((RANDOM % 6)); done; RANDOM=3; for i in {1..500}; do echo $RANDOM; done
RANDOM=5; a=({a..z}); for ((i = 25; i > 0; i--)); do j=$((RANDOM % (i + 1))); t=${a[i]}; a[i]=${a[j]}; a[j]=$t; done; echo ${a[@]}; x=$(RANDOM=1; echo $RANDOM); echo $x $RANDOM; (RANDOM=2; echo $RANDOM); echo $RANDOM
### random-seed-is-an-expression
foo=7 a=(3 4); for s in foo 1+1 0x10 010 ' 5 ' '' 'a[1]' nosuch; do RANDOM=$s; echo $RANDOM; done; RANDOM=5; RANDOM=5x; echo $? $RANDOM; RANDOM=1/0; echo $? $RANDOM; (set -u; RANDOM=nosuch; echo no) 2>/dev/null; echo $?
RANDOM=5; RANDOM+=1; echo $RANDOM; RANDOM=5; : $RANDOM; RANDOM+=1; echo $RANDOM; RANDOM+=; echo $RANDOM; RANDOM+=2+2; echo $RANDOM; unset RANDOM; RANDOM+=1; RANDOM+=1; echo $RANDOM
### random-in-subshells-and-namerefs
x=$(echo $RANDOM $RANDOM $RANDOM); y=$(echo $RANDOM $RANDOM $RANDOM); [ "$x" != "$y" ]; echo $?; declare -n r=RANDOM s=SRANDOM; RANDOM=5; echo $r $((r)) ${r} ${#r}; r=9; echo $r; [ $s != $s ]; echo $?; [ $SRANDOM != $SRANDOM ]; echo $?
### seconds-as-a-number
t() { for s in 0x10 010 08 ' 7' '7 ' -3 7x 0xg 1+1 1/0 ''; do SECONDS=$s; "$BASH" -c "$1; SECONDS='$s'; echo \$? \$SECONDS"; done; }; for p in : ': $SECONDS' '((SECONDS))' 'declare -i SECONDS' ': ${SECONDS:-}' 'SECONDS=4'; do t "$p" 2>/dev/null; done
### seconds-added-to
for p in : ': $SECONDS' '((x = SECONDS))'; do "$BASH" -c "$p; SECONDS=5; SECONDS+=1; echo \$SECONDS; SECONDS+=2+2; echo \$SECONDS; declare -n s=SECONDS; s+=2; echo \$SECONDS"; done; : $SECONDS; (set -u; SECONDS=nosuch; echo no) 2>/dev/null; echo $?
### bad-number-added
for t in 'declare -i i=5; i+=5x' ': $SECONDS; SECONDS+=5x' 'RANDOM=5; RANDOM+=5x'; do "$BASH" -c "$t; echo no
echo hi" 2>/dev/null; echo $?; echo "$t; echo no
echo hi \$?" >s; "$BASH" ./s 2>/dev/null; echo $?; done
### random-looks
# born-bla
for w in '${RANDOM:0:2}' '${RANDOM#1}' '${RANDOM/1/x}' '${RANDOM^^}' '${RANDOM@Q}' '${RANDOM@a}' '${RANDOM[0]}' '${RANDOM[@]}' '${RANDOM[@]:0:3}' '${RANDOM[@]#1}' '${RANDOM[*]/1/x}' '${RANDOM[1]}' '${RANDOM[0]:0:2}' '${RANDOM[0]#1}' '${RANDOM[0]:-3}' '${RANDOM[0]:+3}' '${#RANDOM[@]}' '${#RANDOM[0]}' '${#RANDOM}' '${!RANDOM[@]}' '$((RANDOM[0]))' '$((RANDOM[1]))' '${n:0:2}' '${!r}' '${!r:0:2}' '${RANDOM:-3}' '${RANDOM:+3}'; do declare -n n=RANDOM; r=RANDOM; RANDOM=1; eval "echo \"$w\" \$RANDOM"; done; [ -n "${SRANDOM[0]}" ]; echo $?
for c in 50 5.0 5.1 44 42 '' 53; do BASH_COMPAT=$c; RANDOM=1; echo "$c" $RANDOM $RANDOM $RANDOM; RANDOM=0; echo $RANDOM; done; BASH_COMPAT=50 "$BASH" -c 'RANDOM=1; echo $RANDOM $RANDOM'; "$BASH" -O compat44 -c 'RANDOM=1; echo $RANDOM $RANDOM'
f() { local BASH_COMPAT=44; RANDOM=1; echo $RANDOM $RANDOM; }; f; RANDOM=1; echo $RANDOM $RANDOM; shopt -s compat44; echo $BASH_COMPAT; shopt -u compat44; echo $BASH_COMPAT; BASH_COMPAT=43; shopt compat43 compat44; BASH_COMPAT=99; echo $? $BASH_COMPAT; unset BASH_COMPAT; shopt compat43
### special-from-environment
export RANDOM=5 SECONDS=7 SRANDOM=5 EPOCHSECONDS=3 BASH_SUBSHELL=6; "$BASH" -c 'a=$RANDOM$RANDOM$RANDOM; [ $a = 555 ]; echo $?; echo $SECONDS $BASH_SUBSHELL; [ $SRANDOM = 5 ]; echo $?; [ $EPOCHSECONDS = 3 ]; echo $?; declare -p SECONDS; SECONDS=40; echo $((SECONDS >= 40)); RANDOM=1; echo $RANDOM $RANDOM; unset SECONDS; echo "[$SECONDS]"'
### seconds-declared
for t in 'declare SECONDS; SECONDS=1+2' 'typeset SECONDS; SECONDS+=4' 'SECONDS=1+2' 'declare -n s=SECONDS; SECONDS=5; s+=3' 'declare -n s=SECONDS; s=1+2' 'declare +i SECONDS; SECONDS=1+3' 'export SECONDS; SECONDS=1+3' 'SECONDS=5; SECONDS+=3 eval "echo \$SECONDS"' 'SECONDS=5; SECONDS+=3 /usr/bin/env | grep ^SECONDS' 'RANDOM=5; RANDOM+=3 eval "echo \$RANDOM"; echo $RANDOM' 'RANDOM=5; RANDOM+= eval "echo \$RANDOM"'; do "$BASH" -c "$t; echo \$SECONDS"; done
### slice-of-a-plain-variable
x=abcd; echo ${x[@]:0:2} ${x[@]:1} ${x[*]:1:1} "${x[@]: -2}"; y=(abcd ef); echo ${y[@]:0:1} ${y[@]:1}; declare -A z=([a]=abcd); echo ${z[@]:0:2}
### bad-number-message
for t in '1 + 3x + 2' '0x1g+2' '2#12+2' '5#4a + 1' 09 '3_4' '3@' '1+08*2'; do "$BASH" -c "echo \$(($t)); echo no" 2>&1 | sed 's/^.*line 1/line 1/'; done; i=09; ((i++)) 2>&1 | sed 's/^.*line [0-9]*//'
declare -ia a=(1 2); eval 'a+=(3x)' 2>/dev/null; echo no
### output-refused
# born-c85
f() { :; }; alias q=1; ls /dev/null >/dev/null; trap : USR1; cd /; cd /usr
for c in 'type ls' 'type -t ls' 'type nosuch ls' pwd 'declare -p HOME' 'declare -i' 'declare -f f' declare export readonly set 'set -o' shopt 'shopt extglob' trap 'trap -l' 'kill -l' alias 'alias q' hash 'command -v ls' 'command pwd' umask 'umask -S' ulimit dirs 'pushd /' popd 'cd -' 'help cd' help times enable jobs 'compgen -W a' 'echo a' 'printf a' 'eval pwd' 'printf ""' 'fc -l'; do { eval "$c"; } 2>&1 >&- | sed 's/^.*line [0-9]*: //' ; eval "$c" 2>/dev/null >&-; echo "$c $?"; done
(trap '' PIPE; { sleep .3; type ls; pwd; echo a; printf b; echo "d$?" >&2; } 2>&1 >&3 3>&- | sed 's/^.*line [0-9]*: //') 3> >(exec true)
