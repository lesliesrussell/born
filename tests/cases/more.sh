# born-anb
### quoted-heredoc-in-cmdsub
x=$(cat <<'A'
a "b' $c )
A
); echo "$x"; y=$(cat <<B
$(echo "in )")
B
); echo "$y"
### cmdsub-comment
x=$(echo a # comment with ' quote
echo b); echo "$x"; echo $(( $(echo 3) + 4 ))
### case-in-cmdsub
x=$(case a in a) echo one;; b) echo two;; esac); echo $x; y=$(for i in 1 2; do case $i in 1) echo "($i)";; *) echo "[$i]";; esac; done); echo $y
### nested-functions-locals
a() { local x=a; b; echo "a:$x"; }; b() { local x=b; c; echo "b:$x"; }; c() { echo "c:$x"; x=c; unset x; echo "u:$x"; }; x=top; a; echo $x
### string-loop
s=; for ((i=0;i<2000;i++)); do s+=x; done; echo ${#s}; a=(); for ((i=0;i<2000;i++)); do a+=($i); done; echo ${#a[@]} ${a[1999]}; declare -A m; for ((i=0;i<500;i++)); do m[k$i]=$i; done; echo ${#m[@]} ${m[k499]}
### args-quoting
f() { printf '<%s>' "$@"; echo; }; f "a b" 'c'"d" "" $(echo e f) "$(echo g h)"; f "$@"; f "${@:1:1}" x"$@"y; a=("x y" z); f "${a[@]}" "${a[*]}" pre"${a[@]}"post; f "${a[@]:0:1}"; f ${a[@]}; f "${a[@]/#/p-}"; f "${a[@]/%/-s}"
### printf-reuse
printf '%s=%d\n' a 1 b 2; printf '[%s]' ; echo; printf '%s\n' "${PWD##*/}" | head -1; printf -- '-%s-\n' x; printf '%-10s|\n' "héé"; printf '\e[1m' | od -c | head -1; printf '%5s%%\n' 50; printf '%s' a b c; echo; printf '%i\n' -5; printf '%.0f %.1f\n' 2.5 0.05; printf '%s %q\n' 'x' 'a$b"c'; printf '%b\n' '\0101\x42\n'; printf "\\\\n\n"
### ifs-edge
IFS=' :'; x='a : b'; set -- $x; echo $#; x='::'; set -- $x; echo $#; x=' a '; set -- $x; echo $#; IFS=x; v=axbxxc; for i in $v; do echo "[$i]"; done; IFS=$'\n'; v=$'l 1\nl 2'; for i in $v; do echo "[$i]"; done
### glob-edge
touch 'a b' 'c[d]' -x '*'; for f in *; do echo "<$f>"; done; echo "a"*; echo c\[*; echo ./-*; mkdir -p x/y; touch x/y/z; echo x/*/z x/y/[z] x//y/z x/?/*; rm -- '-x' '*'; ls; cd x; echo ../*
### glob-class
touch a1 b2 C3 _4 e.5; echo [[:alpha:]]*; echo [[:upper:]]* [[:digit:]]*; echo *[[:digit:]]; echo [!a-c]* ; echo [^[:alpha:]]*; echo [a-]*; echo *.[0-9]; echo [\]a]*
### param-pattern-vars
v='a*b'; x='a*bXaYb'; echo "${x#$v}" "${x#"$v"}" "${x##$v}"; p='[ab]'; s=abcab; echo "${s//$p/-}" "${s//"$p"/-}"; e=; echo "${s//$e/x}" "${s/b}" "${s//[!a]}"; n=$'a\nb'; echo "${n//$'\n'/,}"; d='1.2.3'; IFS=. read -r a b c <<< "$d"; echo $a-$b-$c
### default-nest
unset a b; c=C; echo ${a:-${b:-$c}} "${a:-"${b:-"q $c"}"}" ${a:=x$c} $a; echo "${a:+${c}x}" ${zz:-}; set -- ; echo "${1-none}" "${@-none}" "${*:-none}"; set -- ''; echo "${1-none}" "${1:-none}"
### subst-neg
s=hello; echo ${s:1:-1} ${s:(-3)} ${s: -3:-1} ${s:0} ${s:10} "${s:2:0}" ${s:$((1+1))} ${s:${#s}-1}; a=(1 2 3 4); echo ${a[@]:1} ${a[@]:0:2} ${a[@]: -1} ${a[*]:2:5}
### arith-more
i=5; echo $((i+++i)) $i; echo $((i=i>3?1:2)); echo $((1+(2,3))); x=y y=z z=9; echo $((x)); echo $(( "3" + 1 )); echo $((-5%3)) $((5%-3)) $((1<<3|1)) $((6&~2)); a=(1 2); echo $((a[0]+++a[1])) ${a[0]}; echo $((08)) 2>/dev/null; echo $((10#08)); echo $((x == 9 ? 1 : 0)); ((i = 4, i *= 2)); echo $i; echo $((i <<= 2)) $((i ^= 1)) $((i |= 6)) $((i &= 3)) $((i %= 2)) $((i /= 1)) $((i -= 5))
### heredoc-loop
while read -r a b; do echo "$b $a"; done <<EOF1
1 one
2 two
EOF1
cat <<"E O F"
$quoted
E O F
f() { cat <<X
in f $1
X
}; f a; f b
if true; then cat <<Y; fi
in if
Y
cat <<Z | while read l; do echo "[$l]"; done
p1
p2
Z
### heredoc-cont
cat <<A
line \
joined
"${x:-"dq"}" ${y:-'sq'} \"esc\" $'nope'
A
### redirect-order
{ echo out; echo err >&2; } 2>&1 >/dev/null | cat; f() { echo a; echo b >&2; } 2>&1; f | wc -l | tr -d ' '; exec 5>&1; echo five >&5; exec 5>&-; echo gone 2>/dev/null >&5; echo $?; cat 0<<<fd0; echo hi 1>&2 2>/dev/null; read a b < <(echo 1 2); echo $b$a; { read x; read y; } <<< $'p\nq'; echo $x$y
### loop-redirect
for i in 1 2; do echo $i; done > o; cat o; while read x; do echo "r$x"; done < o; if true; then echo iff; fi > p; cat p; case a in a) echo cs;; esac > q; cat q; (echo s1; echo s2) > r; cat r; { echo g; } >> r; wc -l < r | tr -d ' '
### pipeline-vars
x=1; echo 5 | read x; echo $x; shopt -s lastpipe; echo 5 | read x; echo $x; echo a | while read l; do y=$l; done; echo "$y"
### negation-pipe
! echo a | grep -q b; echo $?; ! echo a | grep -q a; echo $?; if ! echo x | grep -q y; then echo nomatch; fi
### func-redirect-recursion
fib() { (( $1 < 2 )) && { echo $1; return; }; echo $(( $(fib $(($1-1))) + $(fib $(($1-2))) )); }; fib 12
### trap-exit-codes
(trap 'exit 5' EXIT; exit 1); echo $?; (trap 'false' EXIT; exit 3); echo $?; (trap 'echo a; trap "echo b" EXIT' EXIT; true); (trap 'echo dbg' DEBUG; :; :) ; (set -E; trap 'echo E' ERR; f() { false; true; }; f); (trap 'echo $LINENO' ERR; false)
### err-in-cond
trap 'echo ERR $?' ERR; if false; then :; fi; false || true; ! true; (exit 4); false && true; [ 1 = 2 ]; [[ a == b ]]; ((0)); while false; do :; done; echo done
### set-e-func-cond
set -e; f() { false; echo survived; }; if f; then echo t; fi; f || echo no; ! f; x=$(f; echo z) || true; echo "$x"; f; echo never
### exit-in-pipe
echo a | { read x; exit 3; }; echo $?; (exit 2) | (exit 0); echo ${PIPESTATUS[0]}; f() { exit 7; }; (f); echo $?; $(exit 5); echo $?; x=$(exit 6) y=1; echo $?; echo $(exit 4) $?
### local-array
f() { local -a a=(1 2); local -A m=([x]=1); a+=(3); echo ${#a[@]} ${m[x]}; local b=(q r); echo ${b[1]}; }; a=(9); f; echo ${a[@]}; g() { local a; a=(5 6); echo ${a[1]}; }; g; echo ${a[0]}
### array-edge
a=([5]=e [2]=b); a+=(f); echo ${!a[@]}; a=("${a[@]}"); echo ${!a[@]}; unset a[0]; echo ${a[@]}; b=(); b[3]=x; echo ${#b[@]} "${b[0]-un}"; echo ${b[-1]}; c=(a "" c); echo ${#c[@]}; for i in "${c[@]}"; do echo "[$i]"; done; a=(1 2 3); a[0]=(4) 2>/dev/null; x=("${a[@]:1}" z); echo ${x[@]}; echo "${a[@]: -1}"; declare -a d; d[2]=t; echo ${!d[@]}; e=(*); echo ${#e[@]}; a=(1 2 3); for i in ${!a[@]}; do echo -n "$i "; done; echo; echo "${a[*]}x" "${a[@]}x"
### array-from-cmd
a=($(printf '%s\n' a b c)); echo ${#a[@]}; IFS=, b=(1,2); echo ${b[@]}; s="x,y,z"; IFS=, read -ra p <<< "$s"; echo ${#p[@]} ${p[1]}; unset IFS; a=(one two three); echo ${a[@]//o/0} ${a[@]^} ${#a[1]}
### shellopts
set -e; echo $- | tr -cd e; echo; set +e; [[ -o errexit ]] || echo off; echo $SHELLOPTS | tr : '\n' | grep brace; echo ${BASHOPTS:+has}
### quoting-escapes
echo "a\
b" 'a\
b'; echo "\a\$\`\"\\"; echo $'a\'b' $'\x41\x{42}' 2>/dev/null; echo "!x"; echo a\	b; echo "$(echo "\$x")" "`echo '\$x'`"; echo $"loc"; echo "${x:-\}}" ; echo \"a b\"
### comment-edge
echo a #b
#c
echo a# #; echo b
: # nothing
echo x;#y
### long-pipeline
seq 1 20 | grep -v 3 | sed 's/1/x/' | sort -r | head -3 | tr '\n' ' '; echo; seq 5 | while read n; do echo $((n*n)); done | paste -sd+ - ; for i in 1 2 3; do echo $i | cat; done | sort -r
### eval-quote
a="x'y"; eval "b=$(printf %q "$a")"; echo "$b"; eval "c=${a@Q}"; echo $c; k=foo; eval "$k=bar"; echo $foo; eval 'for i in 1 2; do
echo $i
done'; eval "echo 'multi
line'"
### printf-v-array
printf -v 'a[2]' %s z; echo ${!a[@]} ${a[2]}; declare -A m; printf -v 'm[k]' %s v; echo ${m[k]}
### read-loop-fd
printf 'a b\nc d\n' > f; while read -u 3 x y; do echo "$y $x"; done 3< f; while IFS= read -r line || [ -n "$line" ]; do echo "<$line>"; done < <(printf 'x\n  y')
### bash-source-funcname
f() { echo ${#FUNCNAME[@]} ${FUNCNAME[@]}; }; g() { f; }; g; f
### time-posix
{ time -p :; } 2>&1 | awk '{print $1}'
### dollar-at-in-for
f() { for i; do echo "$i"; done; }; f 1 '2 3'; set -- x y; for i in "$@" z; do echo $i; done; echo "${@: -1}" "${!#}"
### env-i
env -i A=1 "$BASH" -c 'echo $A $B; echo ${PATH:+p}' | head -1
### regex-more
[[ "key=val ue" =~ ^([^=]+)=(.*)$ ]]; echo "${BASH_REMATCH[1]}|${BASH_REMATCH[2]}"; [[ 2024-01-02 =~ ([0-9]{4})-([0-9]{2}) ]] && echo ${BASH_REMATCH[@]:1}; [[ "a|b" =~ a\|b ]] && echo y; r='[[:space:]]+'; [[ "a  b" =~ $r ]] && echo "[${BASH_REMATCH[0]}]"; [[ abc =~ b ]] && echo ${BASH_REMATCH}; [[ ax =~ (a|b)x ]] && echo alt; [[ "x)" =~ \) ]] && echo par; [[ x =~ ^(y|)x$ ]] && echo e; [[ foo.bar =~ ^[a-z.]+$ ]] && echo br
### cond-multiline
if [[ a == a &&
  b == b ]]; then echo ok; fi; [[ -n a ]] &&
echo and; [[ ! -e /nonexist && ( 1 -lt 2 || x == y ) ]] && echo grp; x=; [[ -z $x ]] && echo z; [[ $x = "" ]] && echo eq; [[ "a" < "b" && "b" > "a" ]] && echo lt; [[ 5 -ge 5 ]] && echo ge; [[ a != b ]] && echo ne; [[ -d / && -r / ]] && echo dir
### subshell-var-iso
x=1; (x=2; cd /; set -- q; f() { :; }); echo $x $# ; type -t f; echo ${PWD:+same}
### unset-array-elem-loop
declare -A s=([a]=1 [b]=2 [c]=3); for k in "${!s[@]}"; do [[ $k == b ]] && unset "s[$k]"; done; echo ${#s[@]}; echo "${s[b]-gone}"
### wait-n-loop
for i in 1 2 3; do (sleep 0.0$i; exit $i) & done; n=0; while wait -n; [ $? -ne 127 ]; do n=$((n+1)); done; echo $n
### declare-f
f() { echo hi; }; declare -f nosuch; echo $?; declare -f f >/dev/null; echo $?; declare -F nosuch; echo $?
### upvar-eval
swap() { local t; eval "t=\$$1; $1=\$$2; $2=\$t"; }; p=1 q=2; swap p q; echo $p $q
### integer-attr
declare -i a=3; a+=4; echo $a; a=a*2; echo $a; a="1 + 1"; echo $a; declare -i b; b=xyz; echo $b; declare +i a; a=1+1; echo $a
### posix-class-tr
x="Hello World 123"; echo "${x//[^[:alpha:]]/}" "${x//[[:space:]]/_}" "${x%%[[:digit:]]*}" ; [[ $x == *[[:digit:]] ]] && echo d
### dot-args
echo 'echo "$# $*"; set -- new; shift 0' > s; . ./s a b; echo "$# $1"; . ./s; echo $#
### bg-output
{ echo one; sleep 0.05; echo three; } & sleep 0.02; echo two; wait
### exec-fd-dup
exec 6>out; echo l1 >&6; { echo l2; } >&6; exec 6>&-; cat out; exec 7<out; read -u 7 a; read -u 7 b; echo $b $a; exec 7<&-; exec 8<>out; read -u 8 x; echo $x; exec 8>&-; echo moved 9>&1 1>&9-
### tilde-assign
x=~; [ "$x" = "$HOME" ] && echo y; x=a:~; [ "$x" = "a:$HOME" ] && echo y2; echo ~/x | grep -c "$HOME"; [ ~+ = "$PWD" ] && echo plus
