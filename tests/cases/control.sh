# born-anb
### if
if true; then echo t; fi; if false; then echo a; elif true; then echo b; else echo c; fi; if ! false; then echo neg; fi; if false; then :; fi; echo $?
if [ 1 -eq 1 ] && [ 2 -gt 1 ]; then
  echo both
fi
### loops
for i in 1 2 3; do echo $i; done; for i in; do echo never; done; for x do echo "arg:$x"; done
i=0; while [ $i -lt 3 ]; do i=$((i+1)); [ $i = 2 ] && continue; echo $i; done; until [ $i -eq 0 ]; do i=$((i-1)); done; echo $i
for i in 1 2 3; do for j in a b; do [ $j = b ] && continue 2; [ $i = 3 ] && break 2; echo $i$j; done; done; echo end
while read -r l; do echo "l:$l"; done <<< $'one\ntwo'; for i in {1..3}; do echo $i; done | while read x; do echo "p$x"; done
while true; do break; done; echo $?; for f in a; do false; done; echo $?
### case
for x in apple banana cherry 42 "" "a b"; do case $x in a*) echo A;; b*|c*) echo BC;; [0-9]*) echo num;; "") echo empty;; *) echo other;; esac; done
case x in x) echo 1;& y) echo 2;; z) echo 3;; esac; case x in x) echo 1;;& [xy]) echo 2;; *) echo 3;; esac; case a in (a) echo paren;; esac; case z in a) ;; esac; echo $?
v='*'; case abc in "$v") echo lit;; $v) echo glob;; esac
### functions
f() { echo "f $# $1"; return 5; }; f a b; echo $?; function g { echo g; }; g; function h() { echo h; }; h
fact() { if [ $1 -le 1 ]; then echo 1; else echo $(( $1 * $(fact $(( $1 - 1 ))) )); fi; }; fact 10
outer() { local v=1; inner; echo "outer $v"; }; inner() { echo "inner $v"; v=2; }; v=0; outer; echo $v
rec() { [ $1 -eq 0 ] && return; echo $1; rec $(($1-1)); echo back$1; }; rec 3; sub() ( cd /; x=9; echo sub ); sub; echo "[$x]"; unset -f f; type f 2>/dev/null; echo $?
### redefine
f() { echo one; f() { echo two; }; }; f; f; f
### subshell
x=1; (x=2; echo $x); echo $x; (exit 4); echo $?; { x=3; echo $x; }; echo $x; (echo a; echo b) | cat; { echo c; echo d; } > f; cat f; echo $(x=5; echo $x) $x $BASH_SUBSHELL $(echo $BASH_SUBSHELL)
### andor
true && echo a || echo b; false && echo a || echo b; false || false || echo c; true && true && echo d; ! true; echo $?; ! false; echo $?; true || echo no; false && echo no; echo $?
### pipes
echo hello | tr a-z A-Z | rev; false | true; echo $? ${PIPESTATUS[@]}; true | false; echo $? "${PIPESTATUS[*]}"; set -o pipefail; false | true; echo $?; exit 3 | true; echo $?; set +o pipefail
printf '3\n1\n2\n' | sort | head -2; echo x |& cat; { echo out; echo err >&2; } |& sort; seq 1 1000 | tail -1; yes | head -2
### redirect
echo a > f; echo b >> f; cat f; cat < f > g; cat g; echo e >&2 2>/dev/null; ls nonexist 2>&1 | wc -l | tr -d ' '; { echo o; echo e >&2; } > h 2>&1; cat h; echo x &> i; cat i; echo y &>> i; cat i
exec 3> j; echo three >&3; exec 3>&-; cat j; exec 4< j; read l <&4; echo $l; exec 4<&-; cat <f - <<< in; echo z 2>&1 >/dev/null; : > f; wc -c < f | tr -d ' '
set -C; echo q > f 2>/dev/null; echo $?; echo q >| f; cat f; set +C; while read a; do echo "[$a]"; done < j; exec {fd}>k; echo k >&$fd; exec {fd}>&-; cat k; [ $fd -ge 10 ] && echo ok
echo hi > nodir/x; echo $?; cat < missing; echo $?
### errexit
(set -e; false; echo no); echo $?; (set -e; false || true; echo yes); (set -e; if false; then :; fi; echo yes); (set -e; ! true; echo yes); (set -e; f() { false; echo in; }; f && echo k; echo end); (set -e; x=$(false); echo no); echo $?
(set -e; (exit 3); echo no); echo $?; (set -e; false | true; echo yes); (set -eo pipefail; false | true; echo no); echo $?; (set -e; f() { false; echo no; }; f; echo no2); echo $?; (set -e; while false; do :; done; echo w); (set -e; true && false; echo no); echo $?; (set -e; local_test=1; [ 1 = 2 ] || echo or)
### nounset
(set -u; echo $undefd; echo no); echo $?; (set -u; echo ${undefd:-ok} ${undefd-ok2}; echo "$@" | wc -l | tr -d ' '; a=(); echo "${a[@]}" done)
### traps
(trap 'echo bye' EXIT; echo hi); (trap 'echo bye $?' EXIT; exit 3); echo $?; (trap 'echo err' ERR; false; echo after); trap 'echo usr' USR1; kill -USR1 $$; echo next; trap - USR1; trap 'echo x' INT; trap; trap - INT; trap
(trap 'echo term; exit 9' TERM; kill -TERM $BASHPID; echo no); echo $?; (trap '' TERM; kill -TERM $BASHPID; echo survived); trap 'echo final' 0
f() { trap 'echo ret' RETURN; echo inf; }; f
### signal-status
sh -c 'kill -9 $$'; echo $?; sh -c 'kill -TERM $$'; echo $?; (kill -KILL $BASHPID); echo $?
### background
sleep 0.05 & wait; echo $?; (exit 5) & wait $!; echo $?; { sleep 0.05; echo bg; } & echo fg; wait; f() { sleep 0.02; return 7; }; f & p=$!; wait $p; echo $?; (exit 1) & a=$!; (exit 2) & b=$!; wait $a; echo $?; wait $b; echo $?; wait 99999; echo $?
(sleep 0.1; exit 4) & (exit 3) & wait -n; echo $?; wait -n; echo $?; wait -n; echo $?
### eval
eval 'echo a; x=5'; echo $x; eval "f() { echo dyn; }"; f; cmd='echo "q  q"'; eval $cmd; eval "$cmd"; eval ''; echo $?; eval 'false'; echo $?; eval "echo \$x"
### cond
[[ a == a ]] && echo 1; [[ abc == a* ]] && echo 2; [[ abc == "a*" ]] || echo 3; [[ -z "" && -n x ]] && echo 4; [[ a < b ]] && echo 5; [[ 10 -gt 9 ]] && echo 6; [[ ! a == b ]] && echo 7; [[ ( a == b || a == a ) && 1 -eq 1 ]] && echo 8; x="a b"; [[ $x == "a b" ]] && echo 9; [[ -f nofile ]] || echo 10; [[ $nope ]] || echo 11; [[ x+1 -eq 1 ]]; echo $?
[[ foo123 =~ ^([a-z]+)([0-9]+)$ ]] && echo "${BASH_REMATCH[0]} ${BASH_REMATCH[1]} ${BASH_REMATCH[2]} ${#BASH_REMATCH[@]}"; re='^a.c$'; [[ abc =~ $re ]] && echo m; [[ abc =~ "a.c" ]] || echo lit; [[ "a b" =~ a\ b ]] && echo sp; [[ x =~ y ]]; echo $? "${#BASH_REMATCH[@]}"; [[ a.b =~ a\.b ]] && echo dot; [[ ab =~ (a)(x)?b ]] && echo "${#BASH_REMATCH[@]}[${BASH_REMATCH[2]}]"
shopt -s nocasematch; [[ ABC == abc ]] && echo nc; case FOO in foo) echo ncc;; esac
### test-builtin
[ a = a ]; echo $?; [ a = b ]; echo $?; [ -n "" ]; echo $?; [ -z ]; echo $?; [ "" ]; echo $?; [ x ]; echo $?; [ 1 -lt 2 -a 3 -gt 2 ]; echo $?; [ 1 -gt 2 -o 1 = 1 ]; echo $?; [ ! x ]; echo $?; [ \( a = a \) ]; echo $?; test -d /; echo $?; [ -e /nope ]; echo $?; [ a -eq 1 ] 2>/dev/null; echo $?; [ = = = ]; echo $?; [ -f = -f ]; echo $?; [ 1 2 ] 2>/dev/null; echo $?; [ "a b" = "a b" ]; echo $?
touch old; sleep 0.02; touch new; [ new -nt old ]; echo $?; [ old -ot new ]; echo $?; [ old -ef old ]; echo $?; ln -s old lnk; [ -L lnk ]; echo $?; [ -h old ]; echo $?; [ -s old ]; echo $?; [ -r old -a -w old ]; echo $?; [ -x old ]; echo $?; [ -v PATH ]; echo $?; [ -v nah ]; echo $?; [ -o errexit ]; echo $?
### syntax-misc
echo a;echo b;  echo c # comment
echo a#b '#'c; echo \
continued; if true
then echo multi
fi; { echo x;}; ( echo y ); true &&
echo cont; true |
cat; for i in a b
do
echo $i
done
f()
{
echo newline fn
}
f; !(true) 2>/dev/null; echo ${x:-}end; time_x=1; echo $time_x; echo if then else; echo }; echo {; a=if; echo $a
### syntax-error
echo before
if then
echo never
### eval-syntax-error
eval 'if'; echo $?; eval 'echo ok'; eval ')' ; echo $?; echo go
### readonly
readonly r=1; (r=2; echo no); echo $?; r=5
echo next $r; unset r; echo $?; readonly -p | grep -c ' r='
### exit-codes
nosuchcmd_x; echo $?; touch nx; ./nx; echo $?; /; echo $?; (exit 256); echo $?; (exit -1); echo $?; f() { return 300; }; f; echo $?
exit 42
### recursion-deep
f() { if (( $1 > 0 )); then f $(($1-1)); else echo bottom; fi; }; f 800
### select
PS3='? '; select x in one two three; do echo "got $x $REPLY"; [ "$REPLY" = 3 ] && break; done <<< $'1\n9\n3' 2>/dev/null
### coproc
coproc CP { while read l; do echo "co:$l"; done; }; echo hey >&${CP[1]}; read r <&${CP[0]}; echo $r; eval "exec ${CP[1]}>&-"; wait $CP_PID; echo $?
### procsub
cat <(echo a) <(echo b); diff <(echo x) <(echo x) && echo same; while read l; do echo "r$l"; done < <(printf '1\n2\n'); echo tee > >(cat); sleep 0.1; paste <(seq 3) <(seq 4 6)
### alias
shopt -s expand_aliases
alias ll='echo listing' hi=ll
ll a; hi b
alias e='echo '
e ll; unalias ll; alias | sort; \e x 2>/dev/null; echo $?
### script-self
printf 'echo "args $# $1 $0"; exit 6\n' > s.sh; chmod +x s.sh; ./s.sh x y; echo $?; . ./s2.sh 2>/dev/null; echo $?; echo 'v=sourced; echo "in $1"; return 4; echo no' > lib.sh; . ./lib.sh arg; echo $? $v $1; source lib.sh; echo $?
printf '#!/bin/sh\necho shebang $1\n' > t; chmod +x t; ./t ok; PATH=.:$PATH; t path
### exec
(exec echo replaced; echo no); (exec 2>/dev/null; ls nonexist; echo $?); (exec > out; echo tofile); cat out; (exec nosuch_x; echo no) ; echo $?
### time
{ time true; } 2>&1 | grep -c real; TIMEFORMAT=%R; { time sleep 0.01; } 2>&1 | grep -c '^0\.0'
# born-4ad
### nounset-elements
while IFS= read -r l; do echo "- $l"; (set -u; eval "$l") 2>&1 | sed 's/.*: line [0-9]*: //'; done <<'END'
declare -A s; ((s[a]+=1)); echo ok $?
declare -A s; echo $((s[a]+1)); echo ok
declare -A s=([b]=1); echo $((s[a]+1)); echo ok
declare -A s=([b]=1); ((s[a]+=1)); echo ok $?
declare -A s=([b]=1); ((s[a]=1)); echo ok ${s[a]}
declare -A s=([b]=1); ((s[a]++)); echo ok $?
a=(1); echo $((a[5])); echo ok
a=(); echo $((a[0])); echo ok
a=(); echo $((a)); echo ok
declare -a a; echo $((a[2])); echo ok
echo $((zz[2])); echo ok
((zz[2]+=1)); echo ok ${zz[2]}
a=(1); a[3]=2; echo $((a[2]+1)) $((a[-1])); echo ok
declare -A s; echo $((s)); echo ok
declare -A s=([0]=4); echo $((s)); echo ok
declare -A s; let s[a]+=1; echo ok $?
declare -A s; [[ s[a] -eq 0 ]]; echo ok $?
declare -A s; f(){ local -n r=s; echo $((r[k])); }; f; echo ok
x=y; echo $((x)); echo ok
x="s[q]"; declare -A s; echo $((x)); echo ok
declare -A s; a=(1 2); echo ${a[s[q]]}; echo ok
v=5; echo $((v[1])); echo ok
v=5; echo $((v[0])); echo ok
declare -i n; echo $((n)); echo ok
x=; echo $((x)); echo ok
declare -A s; ((0 && s[a])); echo ok
declare -A s=([a]=); echo $((s[a])); echo ok
declare -A s; for ((i=0;i<s[a];i++)); do :; done; echo ok
declare -A s; (( ${s[a]:-0} + 1)); echo ok $?
a=(1 2); i=7; ((a[i]++)); echo ok ${a[7]}
declare -A s; k=a; ((s[$k]++)); echo ok $?
declare -A s; echo $((s[a]=2)) $((s[a])); echo ok
a=([3]=1); echo $((a)); echo ok
declare -A s=([b]=1); echo $((s)); echo ok
a=(1); unset "a[0]"; echo $((a)) $((a[0])); echo ok
echo $((FUNCNAME[5])); echo ok
echo $((PIPESTATUS[7])) $((RANDOM[3])) $((LINENO[3])); echo ok
f(){ local -a q; echo $((q[1])); }; f; echo ok
f(){ local q; echo $((q[1])); }; f; echo ok
export q; echo $((q[0])); echo ok
declare -a a; a+=(); echo $((a[1])); echo ok
declare -A s; unset "s[x]"; echo $((s[x])); echo ok
declare -a s; unset "s[2]"; echo $((s[2])); echo ok
declare -n r=nope; echo $((r[1])); echo ok
mapfile -t m </dev/null; echo $((m[0])); echo ok
a=(1 2); unset 'a[@]'; ((a[0]++)); echo ${a[0]}
a=(1 2); unset 'a[*]'; echo $((a)) $((a[0])); [[ a[0] -eq 0 ]]; echo $?
declare -A c; c+=(); ((c[k]++)); echo ${c[k]}
echo $((BASH_ARGC[7])) $((BASH_ARGV[7])) $((HISTCMD[0])); echo ok
declare -a a; declare -a a; echo $((a[0])); echo ok
declare -a a; declare 'a[1]'; echo $((a[0])); echo ok
declare -a x; unset 'x[-1]'; echo $((x[1])); echo ok
declare -a a; unset 'a[@]'; echo $((a[1])); echo ok
a=(1); declare -a a; echo $((a[7])); echo ok
END
### unset-whole-array
a=(1 2); unset 'a[*]'; declare -p a; declare -a b; unset 'b[@]'; declare -p b; declare -ax c=(1); unset 'c[@]'; declare -p c
d=5; unset 'd[@]' 2>/dev/null; echo $? $d; readonly e=(1); unset 'e[@]' 2>/dev/null; echo $? ${e[0]}; unset 'zz[@]'; echo $?
f() { local a=(1); unset 'a[@]'; declare -p a; }; f; g=(1 2); declare -n r=g; unset 'r[@]'; declare -p g; declare -A m; m+=(); declare -p m
declare -a h; declare -a h; declare -p h; declare -A i; unset 'i[x]'; declare -p i; j=(1 2); unset 'j[@]'; j+=(9); echo ${!j[@]} ${j[@]}
# born-376
### nounset-lists
while IFS= read -r l; do echo "- $l"; "$BASH" -c "set -u; $l" x 2>&1 | sed 's/.*: line [0-9]*: //'; echo "= ${PIPESTATUS[0]}"; done <<'END'
declare -a a; echo ${#a[@]}; echo ok
declare -A a; echo ${#a[*]}; echo ok
echo ${#zz[@]}; echo ok
a=5; echo ${#a[@]}; echo ok
a=(); echo ${#a[@]}; echo ok
declare -a a; (echo ${#a[@]}); echo $?
f() { echo ${#FUNCNAME[@]}; }; f; echo ${#PIPESTATUS[@]} ${#DIRSTACK[@]} ${#BASH_ALIASES[@]} ${#BASH_SOURCE[@]}
a=(1); declare -n r='a[2]'; echo $((r)); echo ok
unset HISTCMD; echo $((HISTCMD[0])); echo ok
END
printf 'set -u; declare -a a\necho ${#a[@]}; echo same\necho next\n' >s; "$BASH" s 2>/dev/null; echo $?
### nounset-status
for s in '(echo $n); echo $?' 'x=$(echo $n); echo $?' 'echo $n' 'echo $n | cat; echo ${PIPESTATUS[0]}' '{ echo $n; } | cat; echo ${PIPESTATUS[0]}' 'true | echo $n; echo $?' '(echo $n) | cat; echo ${PIPESTATUS[0]}' 'f() { echo $n; }; f | cat; echo ${PIPESTATUS[0]}' 'echo $n & wait $!; echo $?' '{ echo $n; } & wait $!; echo $?' 'a=(1); echo $((a[])); echo ok' 'a=(1); ((a[]=3)); echo ok' 'declare -A m=([x]=1); echo $((m[])); echo ok'; do "$BASH" -c "set -u; $s" 2>/dev/null; echo "= $?"; done
### before-the-first-element
while IFS= read -r l; do echo "- $l"; "$BASH" -c "$l" x 2>&1 | sed 's/.*: line [0-9]*: //'; echo "= ${PIPESTATUS[0]}"; done <<'END'
a=(1 2); echo "[${a[-4]}] $?"; echo "${a[-2]}${a[-3]-d}"
a=(1 2); echo $((a[-4]))
a=(1 2); [[ -v a[-4] ]]; echo $?
echo "[${zz[-1]}]"; s=5; echo "[${s[-1]}]"; declare -a b; echo "[${b[-1]}]"
a=(1 2); echo ${#a[-4]}; echo no
s=5; echo ${#s[-1]}; echo no
declare -a a; echo ${#a[-1]} ${#a[2]}; a=(abc); echo ${#a[-1]} ${#a[0]}
declare -A m=([-1]=q); echo ${m[-1]} ${m[-2]} ${#m[-1]}
f() { echo "${FUNCNAME[-1]}${FUNCNAME[-9]}"; }; f; echo ${PIPESTATUS[-5]}
a=(1); f() { local -n r=a; echo "${r[-5]}"; }; f
END
# born-376
### nounset-element-length
for s in 'a=(1); echo ${#a[5]}; declare -A m=([x]=1); echo ${#m[zz]} ${#m[x]}' 'echo ${#zz[1]}' 'declare -a a; echo ${#a[5]}'; do "$BASH" -c "set -u; $s; echo ok" 2>/dev/null; echo "= $?"; done
# born-fjs
### assignment-before-command-errors
while IFS= read -r l; do echo "- $l"; "$BASH" -c "$l" x 2>/dev/null; echo "= $?"; done <<'END'
readonly r=1; r=2 /bin/echo hi; echo $?; r=2 eval 'echo e'; f() { echo f; }; r=2 f; r=2 :; echo $?
set -e; readonly r=1; r=2 /bin/echo hi; echo no
set -e; readonly r=1; r=2 eval 'echo e'; echo no
set -e; readonly r=1; r=2 /bin/echo hi || echo or; echo end
set -o posix; readonly r=1; r=2 :; echo no
set -u; a=$z /bin/echo hi; echo no
set -u; a=$z eval 'echo hi'; echo no
set -u; f() { echo f; }; a=$z f; echo no
set -u; (a=$z /bin/echo hi; echo no); echo $?; a=$z /bin/echo hi | cat; echo ${PIPESTATUS[0]}
a=$((1/0)) /bin/echo hi; echo no
f() { a=$((1/0)) /bin/echo hi; echo in; }; f; echo no
a=${z?bad} /bin/echo hi; echo no
b=1; b=2 c=$((1/0)) eval :
END
printf 'b=1\nb=2 c=$((1/0)) eval :\necho $? $b\nb=3 c=$((1/0)) /bin/echo hi\necho $? $b\n' >s; "$BASH" s 2>/dev/null
### assignment-before-command-effects
x=0; a=$((x++)) /bin/echo q; echo $x; a=${y:=5} /bin/echo q; echo $y; a=$((x++)) nosuch 2>/dev/null; echo $? $x; a=$(echo err >&2) /bin/echo hi 2>/dev/null
a=1; a=2 b=$a /usr/bin/env | grep '^b='; a=2 /bin/echo $a; PATH=/nope ls 2>/dev/null; echo $?; PATH=/bin:$PATH type ls; (a=3 exec /usr/bin/env) | grep ^a=; echo $a
PS4='+ '; { set -x; a=$((x++)) b='c d' /bin/echo q; set +x; } 2>&1; echo $x
### redirections-ignore-assignments-before
LOG=out; LOG=new /bin/echo hi >$LOG; LOG=n2 eval 'echo $LOG' >>$LOG; f() { echo f$LOG; }; LOG=n3 f >>$LOG; cat out; a=0; a=1 cat <<<$a; a=1 eval 'cat; echo $a' <<<$a; g() { cat; echo $a; }; a=1 g <<<$a; a=1 cat <<X
$a
X
a=5; a=6 exec 3>f$a; echo $a; (a=7 exec /usr/bin/env >g$a); grep ^a= g*; unset a; x=0; a=$((x++)) /bin/echo q >h$x; a=1 b=$a /bin/echo q >i$b$a; a=1 : >"j${a:=2}"; echo $a; a=1 nosuch >k$a 2>/dev/null; a=3 eval 'echo no' 2>/dev/null >/nope/x; echo $? $a; set -o posix; a=4 : >l$a; echo $a; ls
### eval-trace-depth
printf 'echo s\neval "echo t"\n' >e; exec 2>&1; f() { eval 'return 3'; }; set -x; . ./e; f; for i in 1 2; do eval break; done; a=1 eval 'eval :'; :
### traps-ignore-assignments-of-the-running-command
trap 'a=got' USR1; a=0; (sleep .1; kill -USR1 $$) & a=1 /bin/sleep .3; echo $a; wait
trap '/bin/date >/dev/null; type date >/dev/null; echo $?' USR1; (sleep .1; kill -USR1 $$) & PATH=/nope /bin/sleep .3; wait
f() { local b=5; trap 'echo $b; b=6' USR1; (sleep .1; kill -USR1 $$) & b=1 /bin/sleep .3; echo $b; wait; }; f
"$BASH" -c 'trap "echo \$a" EXIT; a=0; a=1 /bin/sh -c "kill -TERM \$PPID; sleep .1"' 2>/dev/null; echo $?; "$BASH" -c 'trap "stop=1" INT; stop=0 /bin/sh -c "kill -INT \$PPID; sleep .1"; echo $stop'
# born-suh
### tilde-and-values-in-redirections
HOME=/h; HOME=/q cat <<<~; HOME=/q cat <<<~/x; HOME=/q cat <<<"$HOME"; f() { cat; }; HOME=/q f <<<~; cat <<<~
unset q; q=1 eval 'echo $q' <<<${q:=z}; echo "[$q]"; unset q; q=1 cat <<<${q:=z}; echo "[$q]"; unset q; f() { echo $q; }; q=1 f <<<${q:=z}; echo "[$q]"; q=5; q=1 eval 'echo $q' <<<$((q=8)); echo $q; unset q; q=1 eval 'q=2; echo $q' <<<${q:=z}; echo "[$q]"; q=(1 2); q=x eval 'echo ${q[@]}' <<<$((q[1]=7)); echo ${q[@]}
### trap-trace-depth
cat >s <<'E'
f() { echo f; }; set -x; trap f USR1; kill -USR1 $$; trap 'echo d' DEBUG; :; trap - DEBUG; trap 'echo e' ERR; false; trap - ERR; trap 'echo c' CHLD; /usr/bin/true; trap - CHLD; trap 'echo x' EXIT
E
"$BASH" s 2>&1 | sed 's/[0-9][0-9]*$/P/'
### ignored-chld-in-plain-script
printf 'trap -p CHLD\n(exit 3); echo $?\n' >s; chmod +x s; trap '' CHLD; ./s; (exec ./s); "$BASH" ./s; trap - CHLD; ./s
### interrupt-meant-for-the-program
# born-k69
cat >run <<'X'
import os, signal, subprocess, sys
signal.signal(signal.SIGINT, signal.default_int_handler)
for t in open('list').read().splitlines():
    r = subprocess.run([sys.argv[1], '-c', t], stdin=subprocess.DEVNULL, capture_output=True, text=True, start_new_session=True)
    print(t, repr(r.stdout), r.returncode, flush=True)
X
cat >list <<'X'
(sleep .2; kill -INT $$) & sleep .5; echo after $?
(sleep .2; kill -INT $$) & /bin/sh -c 'sleep .5; echo child'; echo after $?
/bin/sh -c 'trap : INT; kill -INT 0; exit 3'; echo a $?
/bin/sh -c 'kill -INT 0; exit 3'; echo a $?
/bin/sh -c 'kill -INT $$'; echo a $?
(sleep .2; kill -INT $$) & for i in 1 2; do sleep .3; echo $i; done; echo after $?
(sleep .2; kill -INT $$; sleep .1; kill -TERM $$) & sleep .5; echo after
(sleep .2; kill -INT $$) & x=$(sleep .5; echo a); echo after $x
trap 'echo E $?' EXIT; (sleep .2; kill -INT $$) & x=$(sleep .5; exit 4); echo no
trap 'echo T $?' USR1; (sleep .2; kill -USR1 $$) & /bin/sh -c 'sleep .5; exit 4'; echo $?
trap 'echo T $?' USR1; false; (sleep .2; kill -USR1 $$) & wait; echo $?
trap 'echo U' USR1; trap 'echo C' CHLD; (sleep .2; kill -USR1 $$) & sleep .5; echo e
set -m; /bin/sh -c 'kill -INT $$'; echo a $?
set -m; trap 'echo E' EXIT; for i in 1 2; do /bin/sh -c 'kill -INT $$'; echo $i; done; echo a
(set -m; /bin/sh -c 'kill -INT $$'; echo a $?); echo $?
X
python3 run "$BASH"
### ignored-on-arrival-listed
# born-xld
for t in "{ trap; trap ':' HUP; trap; } & wait" "{ trap ':' HUP; trap; } & wait" "{ trap; trap 'echo t' HUP; kill -HUP \$BASHPID; echo x; } & wait" "{ trap 'echo t' HUP; trap; kill -HUP \$BASHPID; echo x; } & wait" "(trap ':' HUP; trap; trap - HUP; /bin/sh -c 'kill -HUP \$\$; echo in')" "(trap ':' HUP; trap - HUP; /bin/sh -c 'kill -HUP \$\$; echo in')" "trap '' HUP; (trap - HUP; trap; trap - HUP; /bin/sh -c 'kill -HUP \$\$; echo in')"; do echo "$t"; (trap '' HUP; "$BASH" --norc -i -c "$t" 2>/dev/null </dev/null); echo $?; done
### coproc-shown
# born-eaz
coproc cat; jobs; kill $COPROC_PID; wait
coproc M { cat; }; jobs; kill $M_PID; wait
coproc W while read l; do echo "<$l>"; done; echo q >&${W[1]}; read x <&${W[0]}; echo $x; kill $W_PID; wait
coproc I if true; then echo a; fi; read x <&${I[0]}; echo $x; wait
### small-leftovers
# born-hhm
for t in 'echo "[$PIPESTATUS]"; echo "[$PIPESTATUS]"' 'echo "[${#PIPESTATUS[@]}]" "[${PIPESTATUS-u}]"' 'f() { echo "[$PIPESTATUS]"; }; f; f' 'set -u; echo $PIPESTATUS; echo no'; do "$BASH" -c "$t" 2>/dev/null; echo $?; done
{ RANDOM=1; echo $((RANDOM[-1])) $RANDOM; } 2>&1 | sed 's/^.*line [0-9]*//'
P="/bin/sh -c 'kill -HUP \$\$; echo in'"
for t in "x=\$(trap ':' HUP; trap - HUP; $P; $P); echo \$x" "(trap ':' HUP; trap; trap - HUP; trap - HUP; $P)" "trap '' HUP; (trap - HUP; trap ':' HUP; trap; trap - HUP; $P)" "(trap ':' HUP; trap; trap - HUP; trap ':' HUP; $P)"; do (trap '' HUP; "$BASH" --norc -i -c "$t" 2>/dev/null </dev/null); echo $?; done
### coproc-names
# born-eaz
for t in 'coproc A ! true' 'coproc ! true' 'coproc 1a { :; }; echo $?' 'coproc a-b { :; }; echo $?' 'coproc /bin/echo {a,b}; cat <&${COPROC[0]}' 'coproc echo {a,b}; cat <&${COPROC[0]}' 'coproc echo !'; do "$BASH" -c "$t" 2>&1 | sed 's/^[^:]*: //'; done
