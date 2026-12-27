# born-0kk
# The jobs last a moment: bash itself now and then forgets one that ends at once.
# One-line scripts, each run by a fresh shell, as they are and in POSIX mode.
### variables-1
cat >lines <<'END'
g(){ a=1 eval 'a=9'; local a; echo -n "[$a]"; }; f(){ a=3 command eval 'g; echo -n "[$a]"; local a; echo -n "[$a]"'; echo -n "[$a]"; }; f
g(){ a=1 eval 'a=9'; local a; echo -n "[$a]"; }; f(){ a=3 eval 'g; echo -n "[$a]"; local a; echo -n "[$a]"'; echo -n "[$a]"; }; f
h(){ a=8 eval echo -n "[$a]"; }; g(){ h; local a; echo -n "[$a]"; }; a=6 command eval 'g; echo -n "[$a]"'
h(){ a=8 eval echo -n "[$a]"; }; g(){ h; local a; echo -n "[$a]"; }; f(){ a=6 command eval 'g; echo -n "[$a]"'; }; f
h(){ a=8 eval echo -n "[$a]"; h2; }; h2() { local a; echo -n "[$a]"; }; a=6 command eval 'h; echo -n "[$a]"'
h(){ a=8 eval echo -n "[$a]"; local a; echo -n "[$a]"; }; a=6 command eval 'h; echo -n "[$a]"'
h(){ a=8 eval echo -n "[$a]"; local a; echo -n "[$a]"; }; a=6 eval 'h; echo -n "[$a]"'
h(){ local a; echo -n "[$a]"; }; a=6 eval 'a=8 eval echo -n "[$a]"; h; echo -n "[$a]"'
h(){ local a; echo -n "[$a]"; }; a=6 eval 'h; echo -n "[$a]"'
h(){ local a; echo -n "[$a]"; }; f(){ a=6 eval 'h; echo -n "[$a]"'; }; f
h(){ local a; echo -n "[$a]"; }; f(){ h; echo -n "[$a]"; }; a=6 f
g(){ a=1 eval 'a=9'; :; }; a=3 command eval 'g; echo -n "[$a]"; unset a; echo -n "[$a]"'
g(){ a=1 eval 'a=9'; unset a; echo -n "[$a]"; }; a=3 command eval 'g; echo -n "[$a]"'
g(){ a=1 eval 'a=9'; a=7; echo -n "[$a]"; }; a=3 eval 'g; echo -n "[$a]"'; echo -n "[$a]"
g(){ a=1 eval 'a=9'; }; a=3 eval 'g; echo -n "[$a]"'; echo -n "[$a]"
g(){ a=1 eval 'a=9'; echo -n "[$a]"; }; a=3 eval 'g'; echo -n "[$a]"
g(){ eval 'a=9'; }; a=3 eval 'g'; echo -n "[$a]"
g(){ a=9 :; }; a=3 eval 'g'; echo -n "[$a]"
f(){ a=3 eval 'unset a; a=2 command eval "a=9 :; echo -n "[$a]""; echo -n "[$a]"'; echo -n "[$a]"; }; f
f(){ a=3 eval 'unset a; a=2 command eval "a=9 :; echo -n "[$a]""; echo -n "[$a]"'; echo -n "[$a]"; }; a=5 f
f(){ a=3 eval 'unset a;  echo -n "[$a]"'; echo -n "[$a]"; }; f
f(){ a=3 eval 'a=2 command eval "a=9 :; echo -n "[$a]""; echo -n "[$a]"'; echo -n "[$a]"; }; f
f(){ a=3 eval 'unset a; a=2 eval "a=9 :; echo -n "[$a]""; echo -n "[$a]"'; echo -n "[$a]"; }; f
f(){ a=3 eval 'unset a; a=2 ; echo -n "[$a]"'; echo -n "[$a]"; }; f
f(){ a=3 eval 'unset a; a=2 : ; echo -n "[$a]"'; echo -n "[$a]"; }; f
a=5 builtin eval 'a=1; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'echo -n "[$a]"'; echo -n "[$a]"
f(){ a=5 builtin eval 'a=1; echo -n "[$a]"'; echo -n "[$a]"; }; f
f(){ a=5 builtin eval 'a=1; echo -n "[$a]"'; echo -n "[$a]"; }; a=3 f
f(){ local a=2; a=5 builtin eval 'a=1; echo -n "[$a]"'; echo -n "[$a]"; }; f
a=5 builtin eval 'unset a; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'g(){ echo -n "[$a]"; a=2; echo -n "[$a]"; }; g; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'g(){ echo -n "[$a]"; local a; echo -n "[$a]"; a=2; echo -n "[$a]"; }; g; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'a=7 eval "echo -n "[$a]"; a=8; echo -n "[$a]""; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'a=7 eval "a=8"; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'a=7 builtin eval "a=8"; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'declare -p a; export -p | grep " a="'; echo -n "[$a]"
f(){ a=5 builtin eval 'local a; echo -n "[$a]"; a=3; echo -n "[$a]"'; echo -n "[$a]"; }; f
f(){ a=5 builtin eval 'local a=4; echo -n "[$a]"; a=3; echo -n "[$a]"'; echo -n "[$a]"; }; f
a=5 builtin eval 'a=1; unset a; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'export a; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'export a=6; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'a=6 export a; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'a=6 :; echo -n "[$a]"'; echo -n "[$a]"
g(){ a=3; }; a=5 builtin eval 'a=6 g; echo -n "[$a]"'; echo -n "[$a]"
g(){ echo -n "[$a]"; }; a=5 builtin eval 'a=6 g; echo -n "[$a]"; sh -c "echo \$a"'; echo -n "[$a]"
a=5 builtin eval 'read a <<<9; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval '((a=9)); echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'for a in 1 2; do echo -n "[$a]"; done; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'printf -v a 77; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval '((a++)); echo -n "[$a]"; : $((a+=3)); echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'a+=x; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'echo $(echo -n "[$a]")'; echo -n "[$a]"
a=5 builtin eval '(echo -n "[$a]"); a=1; (echo -n "[$a]")'; echo -n "[$a]"
a=5 builtin eval 'echo -n "[$a]"; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval ':; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval '/usr/bin/true; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'echo -n "[$a]"; /usr/bin/env | grep ^a=; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval '[[ x ]]; echo -n "[$a]"; [ x ]; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'nosuch 2>/dev/null; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval ': $(:) ; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'b=$(:) ; echo -n "[$a]"; b=1; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval '{ echo -n "[$a]"; echo -n "[$a]"; }; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'eval "echo -n "[$a]"; echo -n "[$a]""; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'builtin eval "echo -n "[$a]"; echo -n "[$a]""; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'command eval "echo -n "[$a]"; echo -n "[$a]""; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'echo -n "[$a]" | cat; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'b=1 :; echo -n "[$a]"'; echo -n "[$a]"
a=5 b=6 builtin eval 'b=7 :; echo -n "[$a]"; echo $b'; echo -n "[$a]"
a=5 b=6 builtin eval 'b=7 eval "echo \$b; echo -n "[$a]""; echo -n "[$a]"; echo $b'; echo -n "[$a]"
a=5 b=6 builtin eval 'g(){ echo -n "[$a]"; echo $b; }; b=7 g; echo -n "[$a]"; echo $b'; echo -n "[$a]"
g(){ a=5 builtin eval 'echo -n "[$a]"; h; echo -n "[$a]"'; echo -n "[$a]"; }; h(){ echo -n "[$a]"; a=2; echo -n "[$a]"; }; g
g(){ a=5 builtin eval 'echo -n "[$a]"; h; echo -n "[$a]"'; echo -n "[$a]"; }; h(){ unset a; echo -n "[$a]"; a=2; echo -n "[$a]"; }; g
a=5 builtin eval 'unset a; unset a; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'unset a; a=3; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'b=2 unset a; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'if true; then echo -n "[$a]"; fi; echo -n "[$a]"'; echo -n "[$a]"
f(){ a=5 builtin eval 'return'; echo -n "[$a]"; }; f; echo -n "[$a]"
f(){ a=5 builtin eval 'shift; echo -n "[$a]"; unset a; echo -n "[$a]"'; echo -n "[$a]"; }; f; echo -n "[$a]"
a=5 builtin eval 'declare a=3; echo -n "[$a]"; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'declare -i a; a=2+2; echo -n "[$a]"; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'readonly a; echo -n "[$a]"; echo -n "[$a]"'; echo -n "[$a]"
a=5 command builtin eval 'echo -n "[$a]"; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin command eval 'echo -n "[$a]"; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'builtin command unset a; echo -n "[$a]"; echo -n "[$a]"'; echo -n "[$a]"
f(){ a=5 builtin eval 'local a; unset a; echo -n "[$a]"; a=2; echo -n "[$a]"'; echo -n "[$a]"; }; f
f(){ local a=1; a=5 builtin eval 'local a; unset a; echo -n "[$a]"; a=2; echo -n "[$a]"'; echo -n "[$a]"; }; f
a=5 command -p eval 'a=1; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin . ./src1; echo -n "[$a]"
a=5 command . ./src1; echo -n "[$a]"
a=5 . ./src1; echo -n "[$a]"
f() { a=5 . ./src1; echo -n "[$a]"; }; f
f() { a=5 . ./src1 x; echo -n "[$a]"; }; f
f() { a=5 . ./src2 x; echo -n "[$a]"; }; a=2 f
a=5 unset a; echo -n "[$a]"
f(){ a=5 unset a; echo -n "[$a]"; }; a=2 f; echo -n "[$a]"
f(){ local a=3; a=5 unset a; echo -n "[$a]"; }; a=2 f; echo -n "[$a]"
f(){ a=5 command unset a; echo -n "[$a]"; }; a=2 f; echo -n "[$a]"
f(){ a=5 builtin unset a; echo -n "[$a]"; }; a=2 f; echo -n "[$a]"
a=5 read a <<<9; echo -n "[$a]"
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### variables-2
cat >lines <<'END'
a=5 printf -v a 7; echo -n "[$a]"
a=5 let a=3; echo -n "[$a]"
a=5 let a++; echo -n "[$a]"
a=5 mapfile a <<<9; echo -n "[$a]"
a=5 mapfile -C 'cb' -c 1 x <<<9; echo -n "[$a]"
cb(){ echo -n "[$a]"; a=6; echo -n "[$a]"; }; a=5 mapfile -C 'cb' -c 1 x <<<9; echo -n "[$a]"
cb(){ echo -n "[$a]"; local a; echo -n "[$a]"; a=6; echo -n "[$a]"; }; a=5 mapfile -C 'cb' -c 1 x <<<9; echo -n "[$a]"
cb(){ echo -n "[$a]"; unset a; echo -n "[$a]"; a=6; echo -n "[$a]"; }; a=5 mapfile -C 'cb' -c 1 x <<<9; echo -n "[$a]"
a=5 getopts x a -x; echo -n "[$a]"
a=5 builtin eval 'b=1; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval '(echo -n "[$a]"); echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval '{ :; } ; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'b=(1 2); echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval '>/dev/null; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval 'case x in x) echo -n "[$a]";; esac; echo -n "[$a]"'; echo -n "[$a]"
a=5 builtin eval '((1)); [[ 1 ]]; echo -n "[$a]"'; echo -n "[$a]"
declare -i a; a=5 builtin eval 'a=2+2; echo -n "[$a]"'; echo -n "[$a]"
f(){ local a=1; a=5 read a <<<9; echo -n "[$a]"; }; f; echo -n "[$a]"
f(){ a=5 read a <<<9; echo -n "[$a]"; }; a=2 f; echo -n "[$a]"
a=5 command read a <<<9; echo -n "[$a]"
a=5 command printf -v a 7; echo -n "[$a]"
f(){ a=5 declare -g a; echo -n "[$a]"; }; f; echo -n "[$a]"
f(){ a=5 declare -g a=8; echo -n "[$a]"; }; f; echo -n "[$a]"
f(){ a=5 declare -g a=8; echo -n "[$a]"; }; a=3 f; echo -n "[$a]"
f(){ a=5 declare -g a; echo -n "[$a]"; }; a=3 f; echo -n "[$a]"
a=5 declare a; echo -n "[$a]"
a=5 declare a=6; echo -n "[$a]"
a=5 declare -x a; echo -n "[$a]"
a=5 declare -r a; echo -n "[$a]"
a=5 declare -i a; echo -n "[$a]"
a=5 typeset -x a=9; echo -n "[$a]"
a=5 readonly a; echo -n "[$a]"
a=5 export -n a; echo -n "[$a]"
f(){ a=5 export -n a; echo -n "[$a]"; }; f
f(){ a=5 readonly a; echo -n "[$a]"; }; f; echo -n "[$a]"
f(){ a=5 readonly a; echo -n "[$a]"; }; a=2 f; echo -n "[$a]"
f(){ a=5 export a; declare -p a; }; a=2 f; declare -p a
f(){ a=5 local a; declare -p a; }; a=2 f; declare -p a
f(){ a=5 local -i a; declare -p a; }; a=2 f; declare -p a
f(){ a=5 local -a a; declare -p a; }; a=2 f; declare -p a
f(){ a=5 local -A a; declare -p a; }; f; declare -p a
f(){ a=5 eval 'local a; declare -p a'; declare -p a; }; f; declare -p a
a=5 export b=1; echo -n "[$a]"
a=5 local b=1; echo -n "[$a]"
a=5 export -z a; echo -n "[$a]"
f(){ a=5 local -z a; echo -n "[$a]"; }; f
a=5 set -- x; echo -n "[$a]"
a=5 exec 3</dev/null; echo -n "[$a]"
a=5 trap : USR1; echo -n "[$a]"
a=5 shift; echo -n "[$a]"
a=5 builtin :; echo -n "[$a]"
a=5 command :; echo -n "[$a]"
a=5 command export a; echo -n "[$a]"
a=5 command export a=6; echo -n "[$a]"
a=5 builtin export a=6; echo -n "[$a]"
f(){ a=5 command export a; echo -n "[$a]"; }; a=2 f; echo -n "[$a]"
f(){ a=5 command readonly a; echo -n "[$a]"; }; f; echo -n "[$a]"
f(){ a=5 command readonly a; echo -n "[$a]"; }; a=3 f; echo -n "[$a]"
a=5 read a </etc/hosts; echo -n "[$a]"
a=5 printf -v a 7 <<<x; echo -n "[$a]"
echo 3 >/dev/null; { a=5 read a; } <<<9; echo -n "[$a]"
{ a=5 read a b; } <<<9; echo -n "[$a]"
{ a=5 mapfile a; } <<<9; echo -n "[$a]"
{ a=5 read -a a; } <<<9; echo -n "[$a]"
{ a=5 read 'a[1]'; } <<<9; echo -n "[$a]"; echo "${a[@]}"
a=5 printf -v 'a[1]' 7; echo -n "[$a]"; echo "${a[@]}"
a=5 let 'a[1]=7'; echo -n "[$a]"; echo "${a[@]}"
a=5 let 'a+=7'; echo -n "[$a]"
f(){ a=5 let a=7; echo -n "[$a]"; }; a=3 f; echo -n "[$a]"
f(){ a=5 let a=7; echo -n "[$a]"; }; a=5 eval 'a=4 f; echo -n "[$a]"'; echo -n "[$a]"
declare -i a; a=5 printf -v a 2+2; echo -n "[$a]"
declare -r a; a=5 printf -v a 2+2; echo -n "[$a]"
declare -u a; a=5 printf -v a b; echo -n "[$a]"
declare -u a; { a=5 read a; } <<<b; echo -n "[$a]"
OPTARG=1; OPTARG=5 getopts x: y -x 3; echo $OPTARG $y $OPTIND
OPTIND=1; OPTIND=1 getopts x: y -x 3 -x 4; echo $OPTARG $y $OPTIND
REPLY=1; { REPLY=2 read; } <<<x; echo $REPLY
IFS=: read x y <<<a:b; echo "$x $y ${IFS@Q}"
{ IFS=: read IFS y; } <<<a:b; echo "$y ${IFS@Q}"
a=5 wait -p a; echo -n "[$a]"
cd /; a=5 cd /tmp; echo -n "[$a]"; echo $PWD
PWD=x cd /tmp; echo $PWD $OLDPWD; OLDPWD=y cd /; echo $PWD $OLDPWD
OLDPWD=/usr cd -; echo $PWD $OLDPWD
HOME=/usr cd; echo $PWD
a=5 set -u; echo -n "[$a]"
a=5 hash; echo -n "[$a]"
trap 'echo -n "[$a]"' USR1; a=5 kill -USR1 $$; echo -n "[$a]"
f(){ echo -n "[$a]"; }; trap 'f; a=8' USR1; a=5 kill -USR1 $$; echo -n "[$a]"
trap 'echo -n "[$a]"' ERR; a=5 false; echo -n "[$a]"
trap 'echo -n "[$a]"' DEBUG; a=5 true; echo -n "[$a]"
trap 'echo -n "[$a]"; a=9' EXIT; a=5 exit
f(){ trap 'echo -n "[$a]"' RETURN; echo -n "[$a]"; }; a=5 f; echo -n "[$a]"
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### option-errors-1
cat >lines <<'END'
hash
hash -r; hash
ls >/dev/null; hash
set -h; hash; hash -l
declare -r a; a=5 printf hi; echo x
declare -r a; a=5 true; echo x
declare -r a; a=5 /usr/bin/true; echo x
declare -r a; f(){ echo f; }; a=5 f; echo x
declare -r a; a=5 command :; echo x
declare -r a; a=5 :; echo x
declare -r a; a=5 eval 'echo y'; echo x
declare -r a; a=5; echo x
declare -r a; a=5 | cat; echo x
declare -r a; for a in 1; do echo $a; done; echo x
declare -r a; read a <<<4; echo x
export -z a; echo x $?
readonly -z a; echo x $?
unset -z a; echo x $?
set -Z; echo x $?
shift x; echo x $?
shift 9; echo x $?
trap -Z; echo x $?
return; echo x $?
break; echo x $?
break x; echo x $?
. ; echo x $?
. /nosuch; echo x $?
eval '('; echo x $?
eval -z; echo x $?
exec -Z; echo x $?
exec /nosuch; echo x $?
export 1a=2; echo x $?
readonly 1a=2; echo x $?
unset 1a; echo x $?
readonly q=1; unset q; echo x $?
readonly q=1; export q=2; echo x $?
command export -z a; echo x $?
command shift x; echo x $?
command . /nosuch; echo x $?
command eval '('; echo x $?
: </nosuch; echo x $?
command : </nosuch; echo x $?
echo </nosuch; echo x $?
continue x; echo x $?
exit x; echo x $?
set -o nosuch; echo x $?
trap : NOSIG; echo x $?
f(){ return x; }; f; echo x $?
(hash; hash ls; hash; echo "x $?"); echo "=$?"
(hash ls cat; hash; hash; echo "x $?"); echo "=$?"
(hash -p /bin/ls foo; hash; hash -l; hash -t foo; hash -lt foo; echo "x $?"); echo "=$?"
(ls >/dev/null; ls >/dev/null; hash; hash ls; hash; echo "x $?"); echo "=$?"
(hash -r; hash -l; echo "x $?"); echo "=$?"
(hash -z; echo "x $?"); echo "=$?"
(hash -d nosuch; echo "x $?"); echo "=$?"
(hash -lt foo; echo "x $?"); echo "=$?"
(hash -t; echo "x $?"); echo "=$?"
(hash -l ls; echo "x $?"); echo "=$?"
(hash cat; hash -d cat; hash; echo "x $?"); echo "=$?"
(hash ./x; hash; echo "x $?"); echo "=$?"
(hash /bin/ls; hash; echo "x $?"); echo "=$?"
(for i in 1 2; do break x; echo n; done; echo "x $?"); echo "=$?"
(for i in 1 2; do continue x; echo n; done; echo "x $?"); echo "=$?"
(for i in 1 2; do break 0; echo n; done; echo "x $?"); echo "=$?"
(for i in 1 2; do break -1; echo n; done; echo "x $?"); echo "=$?"
(for i in 1 2; do break 1 2; echo n; done; echo "x $?"); echo "=$?"
(for i in 1 2; do break -- 1; echo n; done; echo "x $?"); echo "=$?"
(break 0; echo "x $?"); echo "=$?"
(break 1 2; echo "x $?"); echo "=$?"
(continue 1 2; echo "x $?"); echo "=$?"
(shift 1 2; echo "x $?"); echo "=$?"
(shift -1; echo "x $?"); echo "=$?"
(shift -- 1; echo "x $?"); echo "=$?"
(exit 1 2; echo "x $?"); echo "=$?"
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### option-errors-2
cat >lines <<'END'
(exit x; echo "x $?"); echo "=$?"
(exit -- 3; echo "x $?"); echo "=$?"
(exit 3x; echo "x $?"); echo "=$?"
(exit ""; echo "x $?"); echo "=$?"
(f(){ return x; echo n; }; f; echo "x $?"); echo "=$?"
(f(){ return 1 2; echo n; }; f; echo "x $?"); echo "=$?"
(f(){ return -- 4; echo n; }; f; echo "x $?"); echo "=$?"
(f(){ return ""; echo n; }; f; echo "x $?"); echo "=$?"
(f(){ return -1; echo n; }; f; echo "x $?"); echo "=$?"
(return 3; echo "x $?"); echo "=$?"
(return x; echo "x $?"); echo "=$?"
(export -f nosuch; echo "x $?"); echo "=$?"
(export -p nosuch; echo "x $?"); echo "=$?"
(readonly nosuch; echo "x $?"); echo "=$?"
(readonly -f nosuch; echo "x $?"); echo "=$?"
(unset 1a; echo "x $?"); echo "=$?"
(unset -f nosuch; echo "x $?"); echo "=$?"
(unset -fv a; echo "x $?"); echo "=$?"
(unset nosuch; echo "x $?"); echo "=$?"
(readonly q=1; unset q; echo "x $?"); echo "=$?"
(readonly q=1; unset q z; echo "x $?"); echo "=$?"
(readonly q; export q=1; echo "x $?"); echo "=$?"
(unset 'a['  ; echo "x $?"); echo "=$?"
(export a=1 1b=2; echo "x $?"); echo "=$?"
(readonly 1b=2 a=1; echo $a; echo "x $?"); echo "=$?"
(set -o nosuch; echo "x $?"); echo "=$?"
(set -Z; echo "x $?"); echo "=$?"
(set +Z; echo "x $?"); echo "=$?"
(set -o; echo "x $?"); echo "=$?"
(trap : NOSIG; echo "x $?"); echo "=$?"
(trap -l >/dev/null; echo "x $?"); echo "=$?"
(trap -p NOSIG; echo "x $?"); echo "=$?"
(trap ''; echo "x $?"); echo "=$?"
(trap INT; echo "x $?"); echo "=$?"
(trap 'x'; echo "x $?"); echo "=$?"
(trap -x : INT; echo "x $?"); echo "=$?"
(times x >/dev/null; echo "x $?"); echo "=$?"
(times -- >/dev/null; echo "x $?"); echo "=$?"
(eval; echo "x $?"); echo "=$?"
(eval --; echo "x $?"); echo "=$?"
(eval -- 'echo y'; echo "x $?"); echo "=$?"
(eval 'false'; echo "x $?"); echo "=$?"
(eval '(exit 2)'; echo "x $?"); echo "=$?"
(eval 'if'; echo "x $?"); echo "=$?"
(eval ')'; echo "x $?"); echo "=$?"
(.  ; echo "x $?"); echo "=$?"
(. /nosuch; echo "x $?"); echo "=$?"
(. nosuchfile; echo "x $?"); echo "=$?"
(. -x y; echo "x $?"); echo "=$?"
(. -- /nosuch; echo "x $?"); echo "=$?"
(. /tmp; echo "x $?"); echo "=$?"
(. ./src1; echo "x $?"); echo "=$?"
(exec -Z; echo "x $?"); echo "=$?"
(exec /nosuch; echo "x $?"); echo "=$?"
(exec nosuch; echo "x $?"); echo "=$?"
(exec </nosuch; echo "x $?"); echo "=$?"
(exec -a; echo "x $?"); echo "=$?"
(: >/nosuch/x; echo "x $?"); echo "=$?"
(export a >/nosuch/x; echo "x $?"); echo "=$?"
(command export 1a=2; echo "x $?"); echo "=$?"
(command -Z; echo "x $?"); echo "=$?"
(command . /nosuch; echo "x $?"); echo "=$?"
(command exec /nosuch; echo "x $?"); echo "=$?"
(builtin . /nosuch; echo "x $?"); echo "=$?"
(builtin export 1a=2; echo "x $?"); echo "=$?"
(builtin shift x; echo "x $?"); echo "=$?"
(declare -r r=1; r=2; echo "x $?"); echo "=$?"
(declare -r r=1; export r=2; echo "x $?"); echo "=$?"
(declare -r r=1; declare r=2; echo "x $?"); echo "=$?"
(declare -r r=1; r=2 :; echo "x $?"); echo "=$?"
(declare -r r=1; r=2 command :; echo "x $?"); echo "=$?"
(declare -r r=1; r=2 eval 'echo y'; echo "x $?"); echo "=$?"
(declare -r r=1; ((r=2)); echo "x $?"); echo "=$?"
(declare -r r=1; let r=2; echo "x $?"); echo "=$?"
(declare -r r=1; read r <<<2; echo "x $?"); echo "=$?"
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### option-errors-3
cat >lines <<'END'
(declare -r r=1; printf -v r 2; echo "x $?"); echo "=$?"
(declare -r r=1; for r in 2; do echo n; done; echo "x $?"); echo "=$?"
(declare -r r=1; select r in 2; do echo n; done </dev/null; echo "x $?"); echo "=$?"
(declare -r r=1; getopts x r -x; echo "x $?"); echo "=$?"
(declare -r r=1; r+=2; echo "x $?"); echo "=$?"
(declare -r r=1; r[1]=2; echo "x $?"); echo "=$?"
(declare -r r=1; r=(1 2); echo "x $?"); echo "=$?"
(declare -r r=1; : ${r:=3}; echo "x $?"); echo "=$?"
(declare -r r=1; unset r; echo $r; echo "x $?"); echo "=$?"
(: ${nosuch?bad}; echo "x $?"); echo "=$?"
(set -u; echo $nosuch; echo "x $?"); echo "=$?"
(echo $((1/0)); echo "x $?"); echo "=$?"
(eval 'echo $((1/0))'; echo "x $?"); echo "=$?"
(cd /nosuch; echo "x $?"); echo "=$?"
(f(){ local -z a; }; f; echo "x $?"); echo "=$?"
(wait x; echo "x $?"); echo "=$?"
(umask x; echo "x $?"); echo "=$?"
(alias -z; echo "x $?"); echo "=$?"
(bogus; echo "x $?"); echo "=$?"
(getopts; echo "x $?"); echo "=$?"
(let; echo "x $?"); echo "=$?"
(umask -Z; echo "x $?"); echo "=$?"
(pushd -Z; echo "x $?"); echo "=$?"
(type -Z; echo "x $?"); echo "=$?"
(ulimit -Z; echo "x $?"); echo "=$?"
(kill -Z 1; echo "x $?"); echo "=$?"
(bg; echo "x $?"); echo "=$?"
(fg; echo "x $?"); echo "=$?"
(jobs -Z; echo "x $?"); echo "=$?"
(disown; echo "x $?"); echo "=$?"
(shopt -Z; echo "x $?"); echo "=$?"
(shopt nosuch; echo "x $?"); echo "=$?"
(read -Z; echo "x $?"); echo "=$?"
(mapfile -Z; echo "x $?"); echo "=$?"
(caller x; echo "x $?"); echo "=$?"
(enable -Z; echo "x $?"); echo "=$?"
(enable nosuch; echo "x $?"); echo "=$?"
(builtin nosuch; echo "x $?"); echo "=$?"
(builtin -Z; echo "x $?"); echo "=$?"
(declare -Z; echo "x $?"); echo "=$?"
(printf; echo "x $?"); echo "=$?"
(printf -Z; echo "x $?"); echo "=$?"
(test 1 -zz 2; echo "x $?"); echo "=$?"
([ 1; echo "x $?"); echo "=$?"
(pwd -Z; echo "x $?"); echo "=$?"
(cd -Z; echo "x $?"); echo "=$?"
(cd a b; echo "x $?"); echo "=$?"
(dirs -Z; echo "x $?"); echo "=$?"
(popd; echo "x $?"); echo "=$?"
(popd +9; echo "x $?"); echo "=$?"
(pushd; echo "x $?"); echo "=$?"
(fc -Z; echo "x $?"); echo "=$?"
(complete -Z; echo "x $?"); echo "=$?"
(compopt -Z; echo "x $?"); echo "=$?"
(bind -Z 2>/dev/null; echo "x $?"); echo "=$?"
(logout; echo "x $?"); echo "=$?"
(let 1+; echo "x $?"); echo "=$?"
(unalias; echo "x $?"); echo "=$?"
(unalias nosuch; echo "x $?"); echo "=$?"
(unalias -Z; echo "x $?"); echo "=$?"
(type nosuch; echo "x $?"); echo "=$?"
(wait 99999; echo "x $?"); echo "=$?"
(wait -n 99999; echo "x $?"); echo "=$?"
(kill; echo "x $?"); echo "=$?"
(kill x; echo "x $?"); echo "=$?"
(kill -s x 1; echo "x $?"); echo "=$?"
(exec 9<&8; echo "x $?"); echo "=$?"
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### jobs-1
cat >lines <<'END'
f(){ sleep 5 & sleep 5 & jobs -r; jobs -s; jobs -p | wc -l; jobs -n; jobs -n; jobs; kill %1 %2; }; f
sleep 5 & sleep 5 & jobs %2 %1 | cut -c1-30; kill %1 %2
sleep 5 & sleep 5 & jobs %1 %9 %2 | cut -c1-30; echo $?; kill %1 %2
sleep 5 & sleep 5 & jobs -l %2 %1 | tr -d 0-9; kill %1 %2
sleep 5 & sleep 5 & jobs -p %2 %1 | tr 0-9 9; kill %1 %2
sleep 5 & sleep 5 & jobs %1 -l; echo $?; kill %1 %2
sleep 5 & sleep 5 & jobs %2 -l; echo $?; kill %1 %2
sleep 5 & sleep 5 & jobs -r %1; jobs -s %1; echo $?; kill %1 %2
sleep 5 & sleep 5 & jobs -n %1; echo $?; kill %1 %2
sleep 5 & sleep 5 & jobs -lp %1 | tr 0-9 9; jobs -pl %1 | tr -d 0-9; kill %1 %2
sleep 5 & sleep 5 & jobs -rp | wc -l; jobs -- %1; kill %1 %2
sleep 5 & sleep 5 & jobs sleep; echo $?; jobs 1; echo $?; jobs %sleep; echo $?; jobs %?5; echo $?; kill %1 %2
sleep 5 & jobs sleep; echo $?; jobs sl; echo $?; jobs %sl; echo $?; jobs '%?ee'; echo $?; kill %1
sleep 5 & jobs 0; echo $?; jobs %0; echo $?; jobs ''; echo $?; jobs %-; echo $?; jobs -; echo $?; jobs +; echo $?; jobs %; echo $?; kill %1
sleep 5 & sleep 6 & kill sleep; echo $?; kill %sleep; echo $?; kill %?6; echo $?; kill %1; echo $?
sleep .02 & sleep .1; jobs %+; echo $?; jobs; echo $?
sleep .02 & sleep .1; jobs %1; jobs %1; echo $?
sleep .02 & sleep .02 & sleep .1; jobs %1; jobs; echo $?
sleep .02 & sleep .02 & sleep .1; jobs %1 %2; jobs; echo $?
sleep .02 & sleep .1; jobs -r; jobs; echo $?
sleep .02 & sleep .1; jobs -n; jobs; echo $?
sleep .02 & sleep .1; kill %1; echo $?; wait %1; echo $?
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### jobs-2
cat >lines <<'END'
sleep .02 & sleep .1; kill %1; echo $?; kill %1; echo $?; jobs; kill %1; echo $?
sleep .02 & sleep .1; kill -0 %1; echo $?
sleep .02 & p=$!; sleep .1; kill $p; echo $?; kill -0 $p; echo $?
(sleep .02; exit 4) & sleep .1; disown %1; echo $?; jobs; wait $!; echo $?
(sleep .02; exit 4) & sleep .1; disown; echo $?; wait $!; echo $?
(sleep .02; exit 4) & sleep .1; disown $!; echo $?; wait $!; echo $?; wait $!; echo $?
(sleep .02; exit 4) & sleep .1; disown -a; echo $?; wait $!; echo $?
(sleep .02; exit 4) & sleep .1; disown -r; echo $?; wait $!; echo $?
(sleep .1; exit 3) & p=$!; disown $p; wait $p; echo $?
(sleep .1; exit 3) & p=$!; disown $p; wait $p; echo $?; wait $p; echo $?
(sleep .1; exit 3) & p=$!; disown $p; sleep .2; wait $p; echo $?
(sleep .1; exit 3) & p=$!; disown $p; sleep .2; wait $p; echo $?;  wait $p; echo $?
(sleep .1; exit 3) & p=$!; disown; wait; echo $?; wait $p; echo $?
(sleep .1; exit 3) & p=$!; disown $p; wait -n $p; echo $?
(sleep .1; exit 3) & p=$!; disown $p; wait -n; echo $?
(sleep .1; exit 3) & p=$!; disown -a; (sleep .02; exit 5) & wait $p; echo $?; wait $!; echo $?
(sleep .1; exit 3) & p=$!; (sleep .02; exit 5) & disown $p; wait $p; echo $?
(sleep .1; exit 3) & p=$!; (sleep .02; exit 5) & disown $p; wait; wait $p; echo $?
(sleep .1; exit 3) & p=$!; disown -h; wait $p; echo $?
sleep 5 & disown %2; echo $?; disown 77; echo $?; disown x; echo $?; disown sleep; echo $?; jobs | wc -l; kill $!
sleep 5 & disown %sl; echo $?; jobs | wc -l; kill $!
sleep 5 & disown 1; echo $?; jobs | wc -l; kill $!
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### jobs-3
cat >lines <<'END'
sleep 5 & sleep 5 & disown %sl; echo $?; jobs | wc -l; kill %1 %2 $! 2>/dev/null
wait %1; echo $?; wait x; echo $?; wait 1; echo $?; wait -n x; echo $?; wait -n %1; echo $?; wait -n 1; echo $?; wait -n; echo $?
wait -z; echo $?; wait -p; echo $?; wait -p 1x; echo $?; wait -p v; echo "$? ${v-unset}"
v=1; (sleep .02; exit 3) & wait -p v $!; echo "$? $(( v == $! ))"
v=1; wait -p v 99999; echo "$? ${v-unset}"
v=1; wait -n -p v; echo "$? ${v-unset}"
v=1; (sleep .02; exit 3) & wait -np v; echo "$? $(( v == $! ))"
(sleep .02; exit 3) & (sleep .02; exit 3) & wait x $!; echo $?
(sleep .02; exit 3) & p=$!; (sleep .02; exit 4) & wait $p $!; echo $?; wait $! $p; echo $?
sleep 5 & wait %sleep & kill %1; wait; echo $?
bg %1; echo $?; fg %1; echo $?; bg; echo $?
sleep 5 & sleep 5 & bg; fg; kill %1 %2
sleep .02 & sleep .02 & sleep .02 & sleep .1; jobs %1; echo; jobs
sleep .02 & sleep .02 & sleep .02 & sleep .1; jobs %2; echo; jobs
sleep .02 & sleep .02 & sleep .02 & sleep .1; jobs %3; echo; jobs
sleep .02 & sleep .02 & sleep 3 & sleep .1; jobs %1; echo; jobs; kill %3
sleep 3 & sleep .02 & sleep .02 & sleep .1; jobs %3; echo; jobs; kill %1
sleep 3 & sleep .02 & sleep .02 & sleep .1; jobs %2; echo; jobs; kill %1
sleep 3 & sleep 3 & sleep .02 & sleep .1; jobs %3; echo; jobs; kill %1 %2
sleep 3 & sleep .02 & sleep 3 & sleep .1; jobs %2; echo; jobs; kill %1 %3
sleep .02 & sleep .02 & sleep .02 & sleep .1; wait %1; jobs
sleep .02 & sleep .02 & sleep .02 & sleep .1; wait %3; jobs
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### jobs-4
cat >lines <<'END'
sleep .02 & sleep .02 & sleep .1; wait %2; jobs; sleep .02 & sleep .1; jobs
sleep .02 & sleep .02 & sleep .1; disown %1; jobs
sleep .02 & sleep .02 & sleep .1; disown %2; jobs
sleep .02 & sleep .02 & sleep .1; jobs -r; jobs -s; jobs -n; jobs
sleep .02 & sleep .02 & sleep .1; jobs %2 %1; echo; jobs %1
sleep .02 & sleep .02 & sleep .1; jobs; sleep .02 & sleep .1; jobs
sleep .02 & sleep .1; jobs %1; sleep .02 & jobs; wait
sleep .02 & sleep .1; echo $(jobs); jobs; echo $(jobs)
sleep .02 & sleep .1; jobs %1 | cat; jobs
sleep .02 & sleep .1; jobs -n | cat; jobs
sleep .02 & sleep .1; jobs -l | tr -d 0-9 | tr -s ' '; jobs
sleep 3 & jobs -n; jobs -n; kill -STOP %1; sleep .05; jobs -n; jobs -n; jobs; kill -9 %1; sleep .05; jobs -n; jobs
sleep 3 & sleep 3 & jobs -s; kill -STOP %1; sleep .05; jobs -s; jobs -r; kill -CONT %1; sleep .05; jobs; kill %1 %2
( sleep .02; : ) & jobs; wait
sleep ".0$((2))" & jobs; wait
f() { sleep .02;}; f & jobs; wait
! sleep .02 & jobs; wait
time sleep .02 & jobs; wait
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### usage-1
cat >lines <<'END'
shopt -s execfail; exec /nosuch; echo x $?
shopt -s execfail; exec -Z; echo x $?
printf ')' >x3; . ./x3; echo x $?
echo 'false' >x3; . ./x3; echo x $?
echo 'eval ")"; echo in' >x3; . ./x3; echo x $?
eval 'eval ")"; echo in'; echo x $?
eval 'false'; echo x $?
f(){ eval ')'; echo n; }; f; echo x $?
command eval 'eval ")"; echo in'; echo x $?
command eval ')'; echo x $?
trap 'echo bye' EXIT; set -Z; echo x
trap 'echo bye' EXIT; readonly q; q=2 :; echo x
if set -Z; then echo y; fi; echo x
set -Z || echo y; echo x
shift 9 || echo y; echo x
export 1a=2 || echo y; echo x
! export 1a; echo x
. /nosuch || echo y; echo x
true | set -Z; echo x $?
echo $(set -Z; echo y); echo x $?
v=$(set -Z; echo y); echo x $?
for i in 1 2; do for j in 1 2; do break 0; echo n; done; echo m $?; done; echo x $?
for i in 1 2; do for j in 1 2; do continue 0; echo n; done; echo m $?; done; echo x $?
while :; do break 0; done; echo x $?; for i in 1; do break; done; echo x $?
for i in 1 2; do for j in 1 2; do break 9; done; echo m; done; echo x $?
f(){ return x; }; f; echo x $?; f || echo y
exit x || echo y
type ls; hash; PATH=$PATH; hash
command -v ls; hash; command ls >/dev/null; hash; /bin/ls >/dev/null; hash
ls >/dev/null | cat; hash; $(ls >/dev/null); hash; (ls >/dev/null; hash); hash
hash ls; unset PATH; hash
hash nosuch; echo $?; hash -p /x foo; foo; echo $?; hash
set +h; ls >/dev/null; hash; echo $?
BASH_CMDS[foo]=/bin/echo; foo hi; hash; hash -t foo
jobs -x echo a b; echo $?; sleep 1 & jobs -x echo %1 %9 | tr -d 0-9; kill %1
jobs -x; echo $?; jobs -x false; echo $?; jobs -lx echo 1; echo $?
umask -S; umask -p; umask -pS; umask u=rwx,g=,o=; umask; umask ,; echo $?; umask u; echo $?; umask 9; echo $?; umask u+; umask g=u; umask; umask -- 22; umask
alias a=b; alias -p; alias -p a; unalias -a; alias; unalias -- x; echo $?
enable -n echo; echo hi; enable -n; enable echo; enable -p | head -3; enable -a | tail -2
printf -- '%s\n' a; printf -vq x; echo $q; printf -v; echo $?
trap -- 'echo u' USR1; trap; trap -p USR1 TERM; trap -P USR1; echo $?; trap -P; echo $?; trap - USR1; trap
trap 'echo q' 0; trap 0; trap; trap '' INT; trap -p; trap INT; trap -p; echo $?
pwd -LP >/dev/null; pwd -P x >/dev/null; echo $?; dirs -n; echo $?; dirs +0 >/dev/null; echo $?; pushd -n /tmp >/dev/null; echo $?; popd -n >/dev/null; echo $?
unset -f -v a; echo $?; f(){ :; }; unset -f f; type f; echo $?; unset -n a; echo $?; unset -- a; echo $?
bind -p >/dev/null; echo $?
disown -h; echo $?; disown -ar; echo $?
eval ')' || echo y; echo x
. ./x3 || echo y; echo x
: </nosuch || echo y; echo x
if : </nosuch; then :; fi; echo x
export a </nosuch || echo y; echo x
declare -r r; r=2 true || echo y; echo x
declare -r r; r=2 : || echo y; echo x
declare -r r; r=2 || echo y; echo x
declare -r r; for r in 1; do :; done || echo y; echo x
declare -r r; unset r || echo y; echo x
command eval 'set -Z; echo in'; echo x
command eval 'export 1a; echo in'; echo x
command eval '. /nosuch; echo in'; echo x
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### usage-2
cat >lines <<'END'
command eval ': </nosuch; echo in'; echo x
command eval 'eval ")"; echo in'; echo x
command . ./x3; echo x $?
f(){ set -Z; echo in; }; command eval f; echo x
f(){ set -Z; echo in; }; f || echo y; echo x
f(){ eval ')'; echo in; }; f || echo y; echo x
f(){ . /nosuch; echo in; }; f || echo y; echo x
{ set -Z; echo in; } || echo y; echo x
( set -Z; echo in ) || echo y; echo x
while set -Z; do :; done; echo x
exec </nosuch || echo y; echo x
exec -Z || echo y; echo x
exec /nosuch || echo y; echo x
exec nosuch || echo y; echo x
return x || echo y; echo x
return || echo y; echo x
f(){ return x || echo y; echo in; }; f; echo x $?
shift x || echo y; echo x
trap || echo y; trap x || echo y; echo x
unset -z || echo y; echo x
eval -z || echo y; echo x
. || echo y; echo x
. -x || echo y; echo x
set -o nosuch || echo y; echo x
readonly 1x || echo y; echo x
readonly q=1; readonly q=2 || echo y; echo x
readonly q=1; export q=2 || echo y; echo x
: ${zz?bad} || echo y; echo x
echo $((1/0)) || echo y; echo x
set -u; echo $zz || echo y; echo x
break x || echo y; echo x
for i in 1 2; do break x || echo y; done; echo x
for i in 1 2; do break 0 || echo y; done; echo x
exit 1 2 || echo y; echo x
shift 1 2 || echo y; echo x
trap 'x' ERR; set -Z; echo x
trap 'echo e' ERR; set -Z || :; echo x
command set -Z; echo x
command exec -Z; echo x
command exec </nosuch; echo x
builtin set -Z; echo x
builtin eval ')'; echo x
builtin . ./x3; echo x
builtin unset -Z; echo x
set -Z | cat; echo x
set -Z & wait $!; echo $?
trap 'set -Z; echo in' USR1; kill -USR1 $$; echo x
PROMPT_COMMAND=; coproc set -Z; wait $!; echo $?
hash -p /x foo; foo; hash; hash -p /bin/ls l; l >/dev/null; hash
set +h; hash ls; echo $?; hash -r; echo $?; ls>/dev/null; echo ${#BASH_CMDS[@]}
umask 027; umask u=g,o=u; umask; umask a=rx,u+w; umask; umask u=rwX; umask; umask o=; umask; umask +x; umask; umask =r; umask; umask u+r+w-x; umask
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### specials-1
cat >lines <<'END'
declare SHELLOPTS=x; echo $?
export SHELLOPTS=x; echo $?
readonly SHELLOPTS=x; echo $?
declare -g SHELLOPTS=x; echo $?
declare -i SHELLOPTS=x; echo $?
f(){ local SHELLOPTS=x; echo $?; }; f; echo $?
f(){ local SHELLOPTS; echo $?; }; f; echo $?
f(){ local BASHOPTS=x; echo $?; }; f; echo $?
declare -p SHELLOPTS; echo $?
declare -p BASHOPTS >/dev/null; echo $?
declare +x SHELLOPTS; echo $?
declare +r SHELLOPTS; echo $?
declare +x BASHOPTS; echo $?
export SHELLOPTS; echo $?; declare -p SHELLOPTS; env | grep -c ^SHELLOPTS
export SHELLOPTS; set -f; declare +x SHELLOPTS; env | grep -c ^SHELLOPTS
printf -v SHELLOPTS x; echo $?
read SHELLOPTS <<<x; echo $?
unset SHELLOPTS; echo $?
SHELLOPTS=x; echo $?
SHELLOPTS=x :; echo $?
declare SHELLOPTS; echo $?
declare -x BASHOPTS; declare -p BASHOPTS | cut -c1-12
HOME=/q exec 3<<<$HOME; cat <&3
declare -p RANDOM | tr -d 0-9
declare -p SECONDS
declare -p UID | tr -d 0-9; declare -p EUID | tr -d 0-9
declare -p BASHPID | tr -d 0-9
declare -p LINENO | tr -d 0-9
declare -p FUNCNAME; echo $?
declare -p BASH_SUBSHELL
declare -p GROUPS | tr -d 0-9
declare -p DIRSTACK; echo $?
declare -p EPOCHSECONDS | tr -d 0-9
declare -p BASH_COMMAND
declare -p BASH_LINENO; declare -p BASH_SOURCE
declare -p PIPESTATUS
declare -p BASH_ALIASES; declare -p BASH_CMDS
declare -p IFS; declare -p OPTIND; declare -p PS4; declare -p OPTERR
declare -p BASH_VERSINFO | cut -c1-14
declare -p HOSTTYPE OSTYPE MACHTYPE HOSTNAME | cut -c1-14
declare -p SRANDOM | tr -d 0-9
declare -p BASH | cut -c1-13; declare -p BASH_ARGV0 | cut -c1-14
echo ~nobody ~daemon ~nosuchuser ~root/x
"$BASH" -c 'echo $BASH_EXECUTION_STRING; BASH_ARGV0=q; echo $0 $BASH_ARGV0' n
trap 'echo $BASH_TRAPSIG' USR1; kill -USR1 $$; echo "[$BASH_TRAPSIG]"; (trap 'echo $BASH_TRAPSIG' EXIT)
set -- a b; f(){ echo "${BASH_ARGC[@]} ${BASH_ARGV[@]}"; }; f x y; echo "${BASH_ARGC[@]} ${BASH_ARGV[@]}"
shopt -s extdebug; f(){ echo "${BASH_ARGC[@]} ${BASH_ARGV[@]}"; g 1 2 3; }; g(){ echo "${BASH_ARGC[@]} ${BASH_ARGV[@]}"; }; f x y; echo "${BASH_ARGC[@]} ${BASH_ARGV[@]}"
OPTERR=0; getopts a x -b; echo $x; OPTERR=1; getopts a x -b; echo $x $OPTERR
OPTIND=abc; echo $OPTIND; OPTIND=1+1; echo $OPTIND
f(){ declare -p FUNCNAME BASH_LINENO; declare -p BASH_SOURCE | cut -c1-20; }; f
declare -p nosuch; echo $?; unset RANDOM; declare -p RANDOM; echo $?; RANDOM=5; declare -p RANDOM
declare -i SECONDS; echo $?; declare -x RANDOM; declare -p RANDOM | tr -d 0-9; SECONDS=5; declare -p SECONDS
echo ${RANDOM@a} ${SHELLOPTS@a} ${PIPESTATUS@a} ${BASHPID@a} ${GROUPS@a}; echo "${PIPESTATUS[@]@A}"; echo "${SHELLOPTS@A}"
export a=1; export -p | grep ' a='; readonly b=2; readonly -p | grep ' b='; readonly -a c=(1); readonly -p | grep ' c='; declare -p a b c
declare -p PIPESTATUS a; false | true; declare -p PIPESTATUS
declare -n | tr '\n' ,; declare -x | grep SHELLOPTS
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### specials-2
cat >lines <<'END'
pushd / >/dev/null; declare -p DIRSTACK | cut -c1-30
GROUPS=5; declare -p GROUPS | cut -c1-12; echo $?
DIRSTACK=5; echo $?; FUNCNAME=5; echo $?; BASH_LINENO=5; echo $?; EPOCHSECONDS=5; echo $((EPOCHSECONDS>9)); BASHPID=5; echo $((BASHPID>9)) $?
declare -r PIPESTATUS; false; declare -p PIPESTATUS; echo $?
f(){ local RANDOM; declare -p RANDOM; local SECONDS=3; declare -p SECONDS; }; f; declare -p RANDOM | tr -d 0-9
: q; a=0; echo "[$_]"
: q; a=0 b=1; echo "[$_]"
: q; >/dev/null; echo "[$_]"
: q; (( 1 )); echo "[$_]"
: q; [[ a ]]; echo "[$_]"
: q; echo a | cat; echo "[$_]"
: q; (: z); echo "[$_]"
: q; { : z; }; echo "[$_]"
: q; for i in 1 2; do :; done; echo "[$_]"
: q; x=$(echo r); echo "[$_]"
: q; f(){ : w; }; f 1 2; echo "[$_]"
: q; f(){ a=1; }; f 1 2; echo "[$_]"
: q; eval 'a=1'; echo "[$_]"
: q; eval; echo "[$_]"
: q; a=1 true; echo "[$_]"
: q; a=1 /usr/bin/true k; echo "[$_]"
: q; $nosuch; echo "[$_]"
: q; ""; echo "[$_]"
: q; true & wait; echo "[$_]"
: q; case a in a) ;; esac; echo "[$_]"
: q; nosuch z; echo "[$_]"
: q r; if [ $_ = r ]; then echo "[$_]"; fi
: q; readonly a=5; a=6 2>/dev/null; echo "[$_]"
: q; b=(1 2); echo "[$_]"; b+=(3); echo "[$_]"
: q; declare c=(1 2); echo "[$_]"; declare d=4; echo "[$_]"; export d; echo "[$_]"
: q; . /dev/null; echo "[$_]"
_=5; echo "[$_]"; declare -x _; env | grep ^_=; f(){ local _=3; echo "[$_]"; }; f x; echo "[$_]"
: q; unset _; echo "[$_]"; : z; echo "[$_]"
: q; set -- 1; echo "[$_]"; shift; echo "[$_]"
: "a b" ""; echo "[$_]"; echo ${_@Q}; echo ${#_}
END
printf ')' >x3
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; done <lines; done
### traps-inside-traps
cat >lines <<'END'
trap "false; echo e" ERR; trap "echo d" DEBUG; false; echo x
trap "echo e" ERR; trap "false; echo d" DEBUG; echo x; false
trap "false; echo u" USR1; trap "echo e" ERR; trap "echo d" DEBUG; kill -USR1 $$; echo x
f(){ :; }; trap "f; echo e" ERR; trap "echo r" RETURN; set -T; false; echo x
f(){ :; }; trap "f; echo d" DEBUG; trap "echo r" RETURN; set -T; echo x
f(){ :; }; trap "f; false; echo r" RETURN; trap "echo e" ERR; trap "echo d" DEBUG; set -T; f; echo x
trap "false; echo q" EXIT; trap "echo e" ERR; trap "echo d" DEBUG; echo x
trap 'echo d; kill -USR2 $$; echo D' USR1; trap 'echo v; n=$((n+1)); ((n<3)) && kill -USR1 $$; echo V' USR2; kill -USR1 $$; echo x
trap 'echo d; kill -USR2 $$' USR1; trap 'echo v; n=$((n+1)); ((n<3)) && kill -USR1 $$' USR2; kill -USR1 $$; echo x
trap 'echo d; kill -USR2 $$' USR1; trap 'echo v' USR2; kill -USR1 $$; trap - USR1 USR2; echo x
trap 'echo "$BASH_TRAPSIG"' USR1 ERR EXIT DEBUG; BASH_TRAPSIG=7; kill -USR1 $$; false; echo "$BASH_TRAPSIG"
trap 'echo 1; echo "$BASH_COMMAND"' USR1; kill -USR1 $$; echo $BASH_COMMAND
f(){ echo 1; echo "$BASH_COMMAND"; }; trap f ERR; false; echo $BASH_COMMAND
for i in 1 2; do echo $BASH_COMMAND; done; a=$BASH_COMMAND; echo "$a"; echo $BASH_COMMAND | cat; BASH_COMMAND=5; echo $BASH_COMMAND
set -T; f(){ echo f; }; trap 'echo r $BASH_COMMAND' RETURN; trap 'echo d $BASH_COMMAND' DEBUG; f; . /dev/null; echo x
END
n=0; while IFS= read -r l; do echo "$((++n))"; "$BASH" -c "$l" </dev/null; echo "=$?"; done <lines
### listing-order
unset ${!a*} ${!A*} 2>/dev/null; ab=1 a_b=1 aB=1 AB=1 A_B= a=; set | grep '^[aAB_]*=' | grep -v ^_; alias a_b=1 ab=1 aB=2; alias; readonly ab a_b aB AB; readonly -p | grep -i ' a'; a_b(){ :; }; ab(){ :; }; aB(){ :; }; declare -F
### home-of-users
echo ~root/x ~nobody ~daemon ~nosuchuser; HOME=/r; HOME=/q command cat <<<~; HOME=/q cat <<<~
### errors-that-end-a-line
cat >lines <<'END'
a[1/0]=3; echo after $?
b[1/0]=(3); echo after $?
b=([1/0]=3); echo after $?
echo ${a[1/0]}; echo after $?
declare b[1/0]=3; echo after $?
read b[1/0] <<<4; echo after $?
unset b[1/0]; echo after $?
printf -v b[1/0] x; echo after $?
[[ -v b[1/0] ]]; echo after $?
(( b[1/0]=3 )); echo after $?
b[x y]=3; echo after $?
b[-9]=3; echo after $?
f(){ b[1/0]=3; echo n; }; f; echo after $?
(b[1/0]=3; echo n); echo after $?
eval 'b[1/0]=3; echo n'; echo after $?
b[1/0]=3 :; echo after $?
trap 'echo bye $?' EXIT; b[1/0]=3; echo n
declare -A m; m[]=3; echo after $?
echo ${a:1/0}; echo after $?
echo ${a:0:-9}; echo after $?
echo $((2**-1)); echo after $?
echo $((08)); echo after $?
echo $((1+)); echo after $?
for i in $((1/0)); do echo n; done; echo after $?
case $((1/0)) in *) echo n;; esac; echo after $?
if echo $((1/0)); then echo y; fi; echo after $?
for ((i=1/0;;)); do echo n; break; done; echo after $?
while (( 1/0 )); do echo n; done; echo after $?
[ $((1/0)) ]; echo after $?
x=$((1/0)); echo after $?
x=$((1/0)) :; echo after $?
echo hi >$((1/0)); echo after $?
cat <<<$((1/0)); echo after $?
echo $(echo $((1/0)); echo n); echo after $?
f(){ echo $((1/0)); echo n; }; f || echo y; echo after $?
FUNCNEST=2; f(){ f; }; f; echo after $?
echo ${1x}; echo after $?
echo ${a@Z}; echo after $?
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### bad-subscripts
cat >lines <<'END'
b=5; unset b[1/0]; echo after $?
b=(1 2); unset b[1/0]; echo after $?
b=(1 2); unset b[x y]; echo after $?
b=(1 2); f(){ unset 'b[1/0]'; echo n; }; f; echo after $?
b=5; unset 'b[$z z]'; echo after $?
unset 'zz[1/0]'; echo after $?
declare -a b; unset 'b[1/0]'; echo after $?
b=(1 2); (unset 'b[@ 1]'; echo n); echo after $?
declare -i n; n=1/0; echo after $?
declare -i n; n=1/0 :; echo after $?
declare -i n; read n <<<1/0; echo after $?
declare -i n=1/0; echo after $?
b=(1 2); echo ${#b[1/0]}; echo after $?
b=(1 2); echo ${b[1/0]:-x}; echo after $?
b=(1 2); [ -v 'b[1/0]' ]; echo after $?
b=(1 2); test -v 'b[1/0]'; echo after $?
b=(1 2); [[ b[1/0] -eq 1 ]]; echo after $?
b=(1 2); let b[1/0]=1; echo after $?
b=(1 2); getopts a b[1/0] -a; echo after $?
b=(1 2); export b[1/0]=1; echo after $?
b=(1 2); f(){ local b[1/0]=1; echo n; }; f; echo after $?
b=(1 2); for ((i=b[1/0];;)); do break; done; echo after $?
b=(1 2); echo ${a:b[1/0]}; echo after $?
b=(1 2); echo $((b[1/0])); echo after $?
b=(1 2); if (( b[1/0] )); then :; else echo no; fi; echo after $?
b=(1 2); (( b[1/0] )) || echo no; echo after $?
b=(1 2); set -e; (( b[1/0] )); echo after $?
trap 'echo e' ERR; b=(1 2); (( b[1/0] )); echo after $?
b=(1 2); read 'b[1/0]' <<<4 | cat; echo after $?
b=(1 2); exec {b[1/0]}>&1; echo after $?
b=(1 2); wait -p 'b[1/0]'; echo after $?
b=(1 2); mapfile 'b[1/0]' <<<4; echo after $?
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### exit-trap-sees-locals
cat >lines <<'END'
trap 'echo "[$a]"; a=9' EXIT; a=5 exit
trap 'echo "[$a]"' EXIT; a=5 eval exit
trap 'echo "[$a]"' EXIT; a=5 command exit
trap 'echo "[$a]"' EXIT; a=5 b=6 exit 3
trap 'echo "[$a]"' EXIT; f(){ a=5 exit; }; f
trap 'echo "[$a]"' EXIT; f(){ local a=5; exit; }; f
trap 'echo "[$a]"' EXIT; f(){ local a=5; g; }; g(){ a=6 eval 'local a=7; exit'; }; f
trap 'echo "[$a]$1 ${FUNCNAME[@]}"' EXIT; f(){ local a=5; exit; }; f q r
trap 'echo "[$a]$1"' EXIT; f(){ local a=5; set -e; false; }; f q
trap 'echo "[$a]"' EXIT; f(){ local a=5; : ${zz:?bad}; }; f
trap 'local b=1; echo "[$a]$?"; return 4; echo k' EXIT; f(){ local a=5; exit 3; }; f; echo no
(trap 'echo "[$a]"' EXIT; f(){ local a=5; exit; }; f)
trap 'echo "[$a]"' EXIT; echo 'a=5 exit' >q; . ./q
trap 'echo "[$a]"' EXIT; f(){ local a=5; kill -TERM $$; }; f
trap 'echo "[$a]"; exit 5' TERM; trap 'echo "e[$a]"' EXIT; f(){ local a=5; kill -TERM $$; echo n; }; f
f(){ local a=5; trap 'echo "[$a]"' EXIT; }; f; echo x
trap 'echo "[$a]"; f' EXIT; f(){ local a=5; echo $a; exit 3; }; f
trap 'echo "[$HOME]"' EXIT; HOME=5 exit
set -e; trap 'echo "[$a]" $?' EXIT; a=5 false
set -e; trap 'echo "[$a]" $?' EXIT; a=5 eval false
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### self-changing-variables
cat >lines <<'END'
readonly RANDOM; RANDOM=5; echo $?
readonly SECONDS; echo $SECONDS; unset SECONDS; echo $?
f(){ local RANDOM SECONDS BASHPID LINENO; echo "[$RANDOM$SECONDS$BASHPID$LINENO]"; declare -p RANDOM SECONDS BASHPID LINENO; }; f; [ $BASHPID ]; echo $?
f(){ local RANDOM=4 BASHPID=5 LINENO=6 EPOCHSECONDS=7; echo "[$RANDOM$BASHPID$LINENO$EPOCHSECONDS]"; }; f 2>/dev/null; [ "$EPOCHSECONDS" = 7 ]; echo $?
for BASHPID in 5; do [ $BASHPID = 5 ]; echo $?; done; read EPOCHSECONDS <<<5; [ $EPOCHSECONDS = 5 ]; echo $?
printf -v BASHPID 5; [ $BASHPID = 5 ]; echo $?; GROUPS[0]=5; echo $?; [ $GROUPS = 5 ]; echo $?; GROUPS=(1 2); echo $?; [ ${#GROUPS[@]} = 2 ]; echo $?
FUNCNAME[0]=5; echo $?; echo "[$FUNCNAME]"; f(){ FUNCNAME=x; echo $FUNCNAME; FUNCNAME[1]=k; echo ${FUNCNAME[@]}; }; f
PIPESTATUS=5; echo ${PIPESTATUS[@]}; PIPESTATUS=(4 5); echo ${PIPESTATUS[@]}; DIRSTACK=5; echo ${DIRSTACK[@]}; DIRSTACK[0]=q; echo $? ${DIRSTACK[@]}; BASH_LINENO=(9 9); echo ${BASH_LINENO[@]}
LINENO=50; echo $LINENO
HISTCMD=5; echo $HISTCMD; BASH_SUBSHELL=5; echo $BASH_SUBSHELL; (echo $BASH_SUBSHELL)
RANDOM=5 eval 'a=$RANDOM'; SECONDS=9 eval 'echo $SECONDS'; echo $SECONDS; LINENO=9 eval 'echo $LINENO'; BASHPID=5 eval '[ $BASHPID = 5 ]; echo $?'
shopt -s extdebug; set -- p q; f(){ echo "${BASH_ARGC[@]} | ${BASH_ARGV[@]}"; }; f x y; echo "${BASH_ARGC[@]} | ${BASH_ARGV[@]}"; echo 'f z; echo "${BASH_ARGC[@]} | ${BASH_ARGV[@]}"' >q; . ./q; . ./q 7 8; eval 'f 1'
f(){ shopt -s extdebug; echo "${BASH_ARGC[@]} | ${BASH_ARGV[@]}"; g 3 4; }; g(){ echo "${BASH_ARGC[@]} | ${BASH_ARGV[@]}"; shopt -u extdebug; echo "${BASH_ARGC[@]} | ${BASH_ARGV[@]}"; }; f 1 2; echo "${BASH_ARGC[@]} | ${BASH_ARGV[@]}"
shopt -s extdebug; f(){ caller 0; g 1; }; g(){ shift; echo "${BASH_ARGC[@]} | ${BASH_ARGV[@]}"; set -- 8 9; echo "${BASH_ARGC[@]} | ${BASH_ARGV[@]}"; }; f
printf 'shift 1 2\necho next\n' >q; . ./q; echo after $?
printf 'shift 1 2\necho next\n' >q; f(){ . ./q; echo infn; }; f; echo after $?
eval $'shift 1 2\necho next'; echo after $?
f(){ shift 1 2; echo n; }; f; echo after $?
x=$(shift 1 2; echo n); echo after $? $x
shift 1 2 | cat; echo after ${PIPESTATUS[@]}
shift 1 2 & wait $!; echo after $?
trap 'echo bye $?' EXIT; shift 1 2; echo after $?
trap 'shift 1 2; echo t' EXIT; echo x
readonly r=1; r=2; echo after $?
readonly r=1; r=2 :; echo after $?
readonly r=1; (r=2; echo in); echo after $?
readonly r=1; f(){ r=2; echo n; }; f; echo after $?
readonly r=1; eval 'r=2; echo n'; echo after $?
readonly r=1; x=$(r=2; echo n); echo after $? $x
readonly r=1; r=2 | cat; echo after ${PIPESTATUS[@]}
readonly r=1; r[1]=2; echo after $?
readonly r=1; r+=2; echo after $?
readonly r=1; (( r=2 )); echo after $?
readonly r=1; echo $((r=2)); echo after $?
readonly r=1; echo ${q:=5} ${q2:?bad}; echo after $?
readonly q; echo ${q:=5}; echo after $?
echo $((1/0)); echo after $?
(( 1/0 )); echo after $?
[[ 1/0 -eq 1 ]]; echo after $?
let 1/0; echo after $?
a[1/0]=3; echo after $?
set -u; echo $nope; echo after $?
echo ${a!}; echo after $?
echo ${!nope}; echo after $?
readonly r=1; for r in 2 3; do echo n; done; echo after $?
readonly r=1; read r <<<5; echo after $?
readonly r=1; trap 'echo bye $?' EXIT; r=2; echo after
readonly r=1; select r in 2; do echo n; done <<<1; echo after $?
readonly r=1; r=2 exec 3>&1; echo after $?
readonly r=1; r=2 command eval 'echo in'; echo after $?
trap 'echo "[$a]"; a=9' EXIT; a=5 exit
trap 'echo "[$a]"; a=9' EXIT; a=5 eval exit
trap 'echo "[$a]"; a=9' EXIT; f(){ exit; }; a=5 f
f(){ a=5 return; }; f; echo $a
shopt -s execfail; exec /nosuch; echo x $?; (exec /nosuch; echo y $?)
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### umask-symbols
umask 022; umask 027; umask u=g,o=u; umask; umask a=rx,u+w; umask; umask u=rwX; umask; umask o=; umask; umask +x; umask; umask =r; umask; umask u+r+w-x; umask
umask 022; umask u+; umask; umask g=u; umask; umask -- 22; umask
umask 777; umask u=rwX; umask; umask 666; umask u=rwX; umask; umask g=X; umask; umask =rwx; umask g-u; umask; umask a=u-w; umask
# born-0kk
### commands-held-back
echo ')' >x3; cat >lines <<'END'
trap 'true; exit' DEBUG; false
shopt -s extdebug; trap '[[ $BASH_COMMAND != "echo b" ]]' DEBUG; echo a; echo b; echo c
shopt -s extdebug; trap '[[ $BASH_COMMAND != "echo b"* ]]' DEBUG; echo b || echo or; echo "$?"; echo b && echo and; if echo b; then echo t; else echo e; fi
shopt -s extdebug; trap '[[ $BASH_COMMAND != x=5 ]]' DEBUG; x=1; x=5; echo $x $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != for* ]]' DEBUG; for i in 1 2; do echo $i; done; echo end $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != case* ]]' DEBUG; case a in a) echo hit;; esac; echo end $?; [[ a ]]; echo $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != "(("* ]]' DEBUG; ((x=4)); echo end $? $x; for ((i=0;i<2;i++)); do echo $i; done
shopt -s extdebug; f(){ echo 1; echo 2; echo 3; }; trap 'if [[ $BASH_COMMAND == "echo 2" ]]; then (exit 2); fi' DEBUG; f; echo end $?
shopt -s extdebug; f(){ echo 1; echo 2; echo 3; }; trap '[[ $BASH_COMMAND != "echo 2" ]]' DEBUG; f; echo end $?; set +T; f
trap 'false' DEBUG; echo a; echo b
shopt -s extdebug; trap '[[ $BASH_COMMAND != "/bin/echo b" ]]' DEBUG; /bin/echo b; echo $?; f(){ echo f; }; f b
trap 'true; exit' DEBUG; (exit 3); echo n
(exit 3); trap 'true; exit' DEBUG; echo n
f(){ (exit 6); return; }; trap 'f; echo $?' DEBUG; (exit 3); echo $?
shopt -s extdebug; trap '(($?==0)) && [[ $BASH_COMMAND != "echo b" ]]' DEBUG; echo a; false; echo b; echo c $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != "echo b" ]]' DEBUG; echo b | cat; echo $?; echo a | echo b; echo b & wait; x=$(echo b); echo "[$x]"; (echo b; echo c); { echo b; echo d; }
shopt -s extdebug; trap '[[ $BASH_COMMAND != "echo b" ]]' DEBUG; false; echo b; echo $?; set -e; echo b; echo ok; ! echo b; echo $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != "echo b" ]]' DEBUG; trap 'echo E' ERR; false; echo b; echo $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != "echo b" ]]' DEBUG; while echo b; do echo l; break; done; for i in 1 2; do echo b; echo $i; done
shopt -s extdebug; trap 'return 2' DEBUG; echo a; f(){ echo x; }; f; echo $?
echo 'echo 1; echo 2; echo 3' >q; shopt -s extdebug; trap '[[ $BASH_COMMAND != "echo 2" ]] || (exit 2)' DEBUG; . ./q; echo end $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != "select"* && $BASH_COMMAND != "[["* && $BASH_COMMAND != "i="* && $BASH_COMMAND != "((i"* ]]' DEBUG; [[ a ]] && echo t; false; [[ a ]]; echo $?; for ((i=0;i<2;i++)); do echo $i; done; echo end $?; select x in 1; do echo $x; break; done <<<1; echo $?
shopt -s extdebug; f(){ echo in; }; trap '[[ $BASH_COMMAND != "f"* ]]' DEBUG; f; echo $?; f(){ echo in; } ; f 2
shopt -s extdebug; trap '[[ $BASH_COMMAND != "return 3" && $BASH_COMMAND != "exit 3" && $BASH_COMMAND != "break" ]]' DEBUG; f(){ return 3; echo after; }; f; echo $?; for i in 1 2; do break; echo $i; done; exit 3; echo z
shopt -s extdebug; trap '[[ $BASH_COMMAND != "echo b >x" && $BASH_COMMAND != "echo b > x" ]]' DEBUG; echo b >x; ls x; echo ${PIPESTATUS[@]}
shopt -s extdebug; trap '[[ $BASH_COMMAND != for* ]]' DEBUG; false; for i in 1; do echo $i; done; echo $?; for i in 1; do echo $i; done || echo o; set -e; for i in 1; do echo $i; done; echo m
shopt -s extdebug; echo $-; shopt -u extdebug; echo $-; set -T; shopt -s extdebug; shopt -u extdebug; echo $-
shopt -s extdebug; trap '[[ $BASH_COMMAND != "((i<2))" ]]' DEBUG; for ((i=0;i<2;i++)); do echo $i; done; echo $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != "((i=0))" ]]' DEBUG; for ((i=0;i<2;i++)); do echo $i; done; echo $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != "true b" ]]' DEBUG; false | true b; echo $?; true b | false; echo $?; false | true b | true; echo $?; set -o pipefail; false | true b; echo $?; true b & echo $?; wait; echo $?
shopt -s extdebug; trap '[[ $BASH_COMMAND != "true b" ]] || (exit 2)' DEBUG; f(){ echo 1; true b & echo 2; }; f; echo $?; g(){ echo 1; true | true b; echo 2; }; g; echo $?; h(){ $(true b); echo 3; }; h; echo $?
shopt -s extdebug lastpipe; trap '[[ $BASH_COMMAND != "read x" ]]' DEBUG; x=0; echo 1 | read x; echo $x
set -T; trap 'echo "D $BASH_COMMAND"' DEBUG; true | true; f(){ true | true; }; f; x=$(true | true); echo "$x"
trap 'echo "D $BASH_COMMAND"' DEBUG; true | { true; } | (true) | true; true & wait; x=$(true); coproc true; wait
trap 'echo "D $LINENO"' DEBUG; eval $'true |\n true\nfor ((i=0;\ni<1;\ni++)); do\ntrue; done'
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; rm -rf d; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; rm -rf d; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### bare-exit-and-failures-1
echo ')' >x3; cat >lines <<'END'
trap 'echo t; exit' EXIT; exit 4
trap 'true; exit' EXIT; set -e; false
trap 'false; exit' EXIT; true
trap 'f' EXIT; f(){ true; exit; }; exit 4
trap '(exit); echo $?; (true; exit); echo $?' EXIT; exit 4
trap 'false; exit' USR1; kill -USR1 $$; echo n
trap 'true; exit' ERR; false
trap 'x=$(true; exit); echo $?' EXIT; exit 4
trap 'true; return' EXIT; f(){ exit 5; }; f
trap 'f' USR1; f(){ false; return; }; true; kill -USR1 $$; echo $?
set -e; readonly r=0; getopts a r -a; echo n $?
readonly r=0; getopts a r -a; echo $?
mkdir d; echo 'echo in $1' >d/lib; . -p d lib x; echo $?; . -p d nolib; echo $?; . -p; echo $?; . -p d; echo $?; . -p /nosuch:d lib; echo $?; . -- d/lib; echo $?; source -p "" lib; echo $?; . -pd lib; echo $?
mkdir d; echo 'echo in $1' >d/lib; . -p d d/lib; echo $?; cd d; . -p /nosuch lib; echo $?; . -p : lib; echo $?; PATH=/bin; . lib; echo $?
alias -- a=b; echo $?; alias; alias -- a; unalias -- a; echo $?; alias; unalias -a --; echo $?
pushd -- /tmp >/dev/null; echo $? $PWD; popd -- >/dev/null; echo $?; dirs -- >/dev/null; echo $?
f(){ local v=in; : ${zz?x}; }; v=out; trap 'echo "$v"' EXIT; f
set -e; f(){ local v=in; : ${zz?x}; }; v=out; trap 'echo "$v"' EXIT; f
set -e; f(){ local v=in; eval 'if'; }; v=out; trap 'echo "$v"' EXIT; f
set -e; f(){ local v=in; false; }; v=out; trap 'echo "$v"' EXIT; f
set -u; f(){ local v=in; echo $zz; }; v=out; trap 'echo "$v"' EXIT; f
set -e; trap 'echo err' ERR; . ./nofile; echo n
trap 'echo err' ERR; . ./nofile; echo n
set -e; trap 'echo err' ERR; readonly q=1; eval 'q=2'; echo n
trap 'echo err' ERR; readonly q=1; eval 'q=2'; echo n
trap 'echo err' ERR; readonly q=1; q=2; echo n
set -e; trap 'echo err' ERR; readonly q=1; q=2; echo n
set -e; echo $((1/0)); echo n
set -e; (echo $((1/0)); echo n); echo m $?
set -e; f(){ echo $((1/0)); echo n; }; f; echo m
set -e; s=abc; echo ${s:0:-9}; echo n
set -e; s=abc; (echo ${s:0:-9}; echo n); echo m
set -e; x=$(echo $((1/0)); echo n); echo m $?
set -e; if echo $((1/0)); then echo y; fi; echo n
set -e; echo $((1/0)) || echo y; echo n
set -e; eval 'echo $((1/0)); echo k'; echo n
set -e; trap 'echo err' ERR; echo $((1/0)); echo n
set -e; trap 'echo err' ERR; f(){ false; }; f; echo n
f(){ trap 'echo "r$?"' RETURN; false; return 3; }; f; echo $?
f(){ trap 'echo "r$?"' RETURN; true; return 3; }; f; echo $?
f(){ trap 'echo "r$?"' RETURN; false; }; f; echo $?
f(){ trap 'echo "r$?"' RETURN; false; return; }; f; echo $?
echo 'false; return 4' >q; trap 'echo "r$?"' RETURN; . ./q; echo $?
declare -p PIPESTATUS; echo $?; true | false; set | grep ^PIPE; declare | grep ^PIPE; declare -p | grep PIPE
f(){ trap 'true; exit' RETURN; (exit 3); }; f; echo n
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; rm -rf d; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; rm -rf d; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### bare-exit-and-failures-2
echo ')' >x3; cat >lines <<'END'
f(){ trap 'true; exit' RETURN; return 3; }; f; echo n
f(){ true; return; }; trap 'f; echo $?; (exit 7); f; echo $?' EXIT; exit 4
f(){ (exit 6); return; }; trap 'f; echo $?' USR1; (exit 3); kill -USR1 $$; echo $?
f(){ (exit 6); return; }; trap 'f; echo $?' ERR; (exit 3); echo $?
f(){ kill -USR1 $$; echo n; }; trap '(exit 6); return' USR1; (exit 3); f; echo $?
echo '(exit 6); return' >q; trap '. ./q; echo $?' EXIT; exit 4
trap '(true; exit); echo $?; eval "true; exit"' EXIT; exit 4
trap 'true | (false; exit); echo $?; { false; exit; } | cat; echo ${PIPESTATUS[0]}; { true; exit; } & wait $!; echo $?' EXIT; exit 4
trap 'x=$( (true; exit) ); echo $?; x=$(f(){ true; return; }; f; echo $?); echo $x; cat <(true; exit); wait $!; echo $?' EXIT; exit 4
trap 'trap "true; exit" EXIT; false; exit' EXIT; exit 4
trap '(trap "true; exit" EXIT; exit 9); echo $?' EXIT; exit 4
trap 'exit 1 2; echo x' EXIT; exit 4
trap 'exit x; echo x' EXIT; exit 4
trap 'kill -USR1 $$; echo m; true; exit' EXIT; trap 'true; exit' USR1; exit 4
trap 'exec true' EXIT; exit 4
trap 'return 9' EXIT; exit 4
set -e; readonly r=0; getopts a r -a || echo x $?; echo n
set -e; readonly r=0; if getopts a r -a; then echo y; fi; echo n $?
set -e; trap 'echo e $?' ERR; readonly r=0; getopts a r -a; echo n $?
set -e; readonly r=0; read r <<<1; echo n
set -e; readonly r=0; printf -v r 1; echo n
set -e; readonly r=0; declare r=1; echo n
set -e; readonly r=0; r=1; echo n
set -e; readonly r=0; r=1 true; echo n
set -e; readonly r=0; r=1 || echo z; echo n
set -e; readonly r=0; (r=1; echo n); echo m
set -e; readonly r=0; f(){ r=1; }; f; echo n
set -e; readonly r=0; eval 'r=1'; echo n
set -e; readonly r=0; for r in 1; do :; done; echo n
set -e; readonly r=0; : $((r=1)); echo n
set -e; readonly r=0; ((r=1)); echo n
set -e; readonly r=0; : ${r:=1}; unset r2; : ${r2:=$((1/0))}; echo n
set -e; : ${!nope}; echo n
set -e; : ${nope?no}; echo n
set -e; : ${a b}; echo n
set -e; a[1/0]=3; echo n
set -e; echo ${a[1/0]}; echo n
set -e; x=$((1/0)); echo n
set -e; x=$((1/0)) true; echo n
set -e; for i in $((1/0)); do echo b; done; echo n
set -e; case $((1/0)) in *) echo b;; esac; echo n
set -e; [[ $((1/0)) ]]; echo n
set -e; [[ 1/0 -eq 1 ]]; echo n
set -e; let 1/0; echo n
set -e; ((1/0)); echo n
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; rm -rf d; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; rm -rf d; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### bare-exit-and-failures-3
echo ')' >x3; cat >lines <<'END'
set -e; for ((;1/0;)); do :; done; echo n
set -e; cat <<<$((1/0)); echo n
set -e; echo >$((1/0)); echo n
set -e; echo $((1/0)) | cat; echo n
set -e; f(){ local x=$((1/0)); echo n; }; f; echo n
set -e; declare -i n; n=1/0; echo n
set -e; shift 1 2; echo n
set -e; f(){ local v=in; echo $((1/0)); }; v=out; trap 'echo "$v $?"' EXIT; f; echo n
set -e; f(){ local v=in; ((1/0)); }; v=out; trap 'echo "$v $?"' EXIT; f; echo n
set -e; f(){ local v=in; r=1; }; readonly r=0; v=out; trap 'echo "$v $?"' EXIT; f; echo n
set -e; f(){ local v=in; echo ${!nope}; }; v=out; trap 'echo "$v $?"' EXIT; f; echo n
set -eu; f(){ local v=in; echo $nope; }; v=out; trap 'echo "$v $?"' EXIT; f; echo n
f(){ local v=in; echo $nope; }; set -u; v=out; trap 'echo "$v $?"' EXIT; f; echo n
f(){ local v=in; eval 'if'; echo n; }; v=out; trap 'echo "$v $?"' EXIT; f; echo n
f(){ local v=in; . ./nofile; echo n; }; v=out; trap 'echo "$v $?"' EXIT; f; echo n
f(){ local v=in; exec /nosuch; }; v=out; trap 'echo "$v $?"' EXIT; f; echo n
set -e; f(){ local v=in; g; }; g(){ local v=g; eval 'eval if'; }; v=out; trap 'echo "$v $?"' EXIT; f
set -e; f(){ local v=in; . ./nofile; }; v=out; trap 'echo "$v $?"' EXIT; f; echo n
set -e; trap 'echo e $?' ERR; . ./x3; echo n
set -e; trap 'echo e $?' ERR; eval 'if'; echo n
set -e; trap 'echo e $?' ERR; export 1a; echo n
set -e; trap 'echo e $?' ERR; . ; echo n
set -e; trap 'echo e $?' ERR; . ./d; echo n
set -e; trap 'echo e $?' ERR; source ./nofile; echo n
set -e; trap 'echo e $?' ERR; command . ./nofile; echo n
set -e; trap 'echo e $?' ERR; echo false >q; . ./q; echo n
set -e; trap 'echo e $?' ERR; echo 'return 3' >q; . ./q; echo n
set -e; trap 'echo e $?' ERR; eval false; echo n
set -e; trap 'echo e $?' ERR; readonly q=1; eval 'q=2; echo k'; echo n
set -E; trap 'echo e $?' ERR; readonly q=1; eval 'q=2; echo k'; f(){ q=3; }; f; echo n
echo 'false; return 4' >q; trap 'echo "r$?"' RETURN; . ./q; echo $?; echo 'false' >q; . ./q; echo 'false; return' >q; . ./q; echo 'eval "return 5"' >q; . ./q; echo $?
f(){ trap 'echo "r$? $1 $FUNCNAME"' RETURN; false; return 3; }; f a; g(){ return 2; }; g b; echo $?; set -T; g c; echo $?
set -T; trap 'echo "r$?"' RETURN; f(){ (exit 5); return 2; }; f; f | cat; x=$(f); echo "$x"; f && :; f(){ return x; }; f; echo $?
set -o posix; alias a=b c='d e'; alias; alias a; alias -p; alias zz; set +o posix; alias
(set -e; trap 'echo "x$?"' EXIT; false; echo n); echo $?; (trap 'true; exit' EXIT; exit 5); echo $?
alias a=b; alias -p a; alias -p -- a; alias a; alias -p zz; echo $?; alias -p a=c; alias
set -T; trap 'echo "r$?"' RETURN; f(){ true; return x; }; f; echo $?
set -e; readonly r=0; read r <<<1 || echo o; echo n
set -e; readonly r=0; printf -v r 1 || echo o; echo n
set -e; readonly r=0; declare r=1 || echo o; echo n
set -e; readonly r=0; export r=1 || echo o; echo n
set -e; readonly r=0; mapfile r <<<1 || echo o; echo n
set -e; readonly r=0; unset r || echo o; echo n
set -e; readonly r=0; { : $((r=1)); } || echo o; echo n
set -e; readonly r=0; for r in 1; do :; done || echo o; echo n
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; rm -rf d; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; rm -rf d; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### bare-exit-and-failures-4
echo ')' >x3; cat >lines <<'END'
set -e; readonly r=0; select r in 1; do :; done <<<1 || echo o; echo n
set -e; readonly r=0; select r in 1; do :; done <<<1; echo n
set -e; readonly r=0; [[ ab =~ b ]]; wait -p r; echo n
set -e; readonly r=0; exec {r}>&1 || echo o; echo n
set -e; s=abc; : ${s:1/0}; echo n
s=abc; : ${s:1/0}; echo n
set -e; a=(1 2); : ${a[@]:1/0}; echo n
set -e; : ${s:0:1/0}; echo n
set -e; echo $((08)); echo n
set -e; echo $((1+)); echo n
set -e; x=5; echo $((x y)); echo n
set -e; echo $((nope[1/0])); echo n
set -eu; echo $((nope)); echo n
set -e; printf -v 'a[1/0]' x; echo n
set -e; test 1/0 -eq 1; echo n
set -e; let 1/0 || echo o; echo n
set -e; shopt -s failglob; echo /nosuch*; echo n
trap 'false; exit' EXIT; (exit 7)
trap 'x=1 exit' EXIT; exit 6
trap 'true; command exit' EXIT; exit 6
trap 'true; builtin exit' EXIT; exit 6
trap 'if true; then exit; fi' EXIT; exit 6
trap 'true && exit' EXIT; exit 6
trap 'false || exit $?' EXIT; exit 6
trap 'echo hi; exit' INT; (exit 3); kill -INT $$; echo n
trap 'rm -f nosuch; exit' HUP; f(){ local x=1; false; kill -HUP $$; }; f; echo n
set -e; trap 'true; exit' EXIT; f(){ false; }; f; echo n
set -e; trap 'echo e; exit' ERR; f(){ return 5; }; f; echo n
set -e; x=$(trap 'true; exit' EXIT; exit 3) || echo $?; (trap 'true; exit' EXIT; false) || echo $?
echo 'echo hi $1' >q; . -p . q 7; . -- -p; echo $?; . -x; echo $?; . -p '' q; echo $?
set -o posix; . -p . q; echo no
set -e; . -p . nofile || echo o; . -p . nofile; echo n
logout; echo $?; command logout; echo $?; logout 1 2; echo $?; logout -x; echo $?
f(){ echo "${#BASH_ARGC[@]} ${BASH_ARGC-u} ${BASH_ARGV+s} ${BASH_ARGC@a}"; }; f; [[ -v BASH_ARGC ]]; echo $?
set -e; readonly REPLY=1; read <<<1 || echo o; echo n
set -e; readonly r=1; read -a r <<<1 || echo o; echo n
s=; : ${s:1/0}; echo n; unset s; : ${s:1/0}; echo m; : ${s:0:1/0}; echo k; s=abc; : ${s:9:1/0}; echo l; : ${s:0:1/0}; echo z
s=; : ${s:0:1/0}; echo n; : ${s:1:1/0}; echo m
s=ab; : ${s:2:1/0}; echo n; : ${s:3:1/0}; echo m
s=ab; : ${s:2:-5}; echo n
s=ab; : ${s:3:-5}; echo n
a=(1 2); : ${a[@]:5:1/0}; echo n
a=(1 2); : ${a[@]:2:1/0}; echo n
unset a; : ${a[@]:0:1/0}; echo n
set --; : ${@:1:1/0}; echo n
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; rm -rf d; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; rm -rf d; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### bare-exit-and-failures-5
echo ')' >x3; cat >lines <<'END'
set -- 1; : ${@:3:1/0}; echo n
readonly r=0; wait -p r; echo $?; true & wait -p r $!; echo $?
s=ab; : ${s:3:1/0}; echo n
s=ab; : ${s: -3:1/0}; echo n
s=(); i=1; : ${s:i++:i++}; echo $i; s=; : ${s:i++:i++}; echo $i; : ${s:0:i++}; echo $i; s=abc; : ${s:9:i++}; echo $i; echo "${s:1:-1}" "[${s:3:-1}]"; echo n
s=; echo "[${s:0:-1}]"; echo n
s=; echo "[${s:0:1}]" "${s:0:5}" x${s:1}x; echo n
a=(a b c); i=0; echo ${a[@]:9:i++} ${a[@]: -9:i++} $i ${a[@]:1:1} ${@:1:i++} $i; set -- x y; echo ${@:1:1} ${@:5:i++} $i
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; rm -rf d; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; rm -rf d; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### logout
mkdir h; export HOME=$PWD/h; for l in 'logout 3; echo $?' 'f(){ logout 3; }; f; echo no' "trap 'echo t' EXIT; logout 3" 'logout x; echo $?' '(logout 3); echo $?'; do for o in -l ''; do "$BASH" $o -c "$l" 2>/dev/null; echo "=$?"; done; done; echo 'logout 3; echo no' | "$BASH" -l; echo "=$?"
### umask-readonly-and-subshells
echo ')' >x3; cat >lines <<'END'
umask ''; echo $?; umask -S ''; echo $?; umask -S 022; umask; umask -p -S u=rx; umask; umask -S u=rwx; umask -p 022; umask; umask -p u=rx; umask -- ''; echo $?
set -e; trap 'echo "X$? ${v-u}"' EXIT; f() { local v=in; a[1/0]=1; echo c; }; f
set -e; trap 'echo "X$? ${v-u}"' EXIT; f() { local v=in; a[1/0]=1; echo c; }; f || echo o; echo n
set -e; trap 'echo "X$? ${v-u}"' EXIT; f() { local v=in; a[1/0]=1; echo c; }; if f; then echo t; fi; echo n
set -e; (trap 'echo "X$? ${v-u}"' EXIT; f() { local v=in; a[1/0]=1; echo c; }; f); echo n
set -e; trap 'echo "X$? ${v-u}"' EXIT; f() { local v=in; shift 1 2; echo c; }; f; echo n
set -e; readonly r=1; readonly r=2 || echo a; echo n
set -e; readonly r=1; declare r=2 || echo b; echo n
set -e; readonly r=1; let r=2 || echo c; echo n
set -e; readonly r=1; let r=2; echo n
set -e; readonly r=1; (( r=2 )) || echo c; echo n
set -e; readonly r=1; typeset r=2 || echo c; echo n
set -e; readonly r=1; f(){ local r=2 || echo c; echo k; }; f; echo n
set -e; readonly r=1; declare -a r=(2) || echo c; echo n
set -e; readonly r=1; f(){ declare -g r=2 || echo c; echo k; }; f; echo n
set -e; readonly r=1; [[ r=2 -eq 2 ]] || echo c; echo n
set -e; x=$( ( wait 1; echo 9:$? ); echo 10:$? ); echo "$x"; wait 1 || echo o; wait 1; echo n
set -e; wait 1; echo n
set -e; (wait 1; echo a); echo n
mkdir -p e; echo echo l >e/l; . -p . e/l; echo $?; . -p e l; echo $?; . -p $PWD e/l; echo $?
echo 'false; echo k; (exit 3)' >q; trap 'echo E $?' ERR; . ./q || echo o; readonly r=0; eval "r=1" && echo y; echo n
trap 'echo E $?' ERR; readonly r=0; eval "r=1"; echo n
readonly r=0; trap 'echo E $?' ERR; eval "r=1; echo k" || echo o; echo n
trap 'echo E $?' ERR; exit x; echo n
trap 'echo E $?' ERR; f(){ return x; }; f; echo n
shopt -s extdebug; trap '[[ $BASH_COMMAND != "echo no" ]]' DEBUG; echo yes | echo no; echo $? ${PIPESTATUS[@]}; true | echo no; echo $? ${PIPESTATUS[@]}; (exit 3) | echo no; echo $? ${PIPESTATUS[@]}; true | (exit 3) | echo no; echo $? ${PIPESTATUS[@]}; (exit 3) | true | echo no; echo $? ${PIPESTATUS[@]}
export -p | grep OLDPWD; export | grep OLDPWD; declare -p OLDPWD; cd /; export -p | grep -c OLDPWD
set -e; x=$(false; echo k); echo "$x"; shopt inherit_errexit; set -o posix; shopt inherit_errexit; set +o posix; shopt inherit_errexit
shopt -u inherit_errexit; set -e; x=$(false; echo k); echo "$x"
readonly r=1; declare -a r=(2) || echo c; echo n
readonly r=1; f(){ declare -a r=(2) || echo c; echo n; }; f; echo m
readonly r=1; f(){ declare -ga r=(2) || echo c; echo n; }; f; echo m
readonly r=1; export r=(2) || echo c; echo n
readonly r=1; readonly r=(2) || echo c; echo n
readonly -a r=(1); set -e; declare r=2 || echo c; echo n
set -e; readonly r=1; readonly r=(2) || echo c; echo n
readonly r=1; eval 'declare r=(2); echo k'; echo n
export OLDPWD; echo "${OLDPWD-u}"; cd -; echo $?; env | grep -c OLDPWD; [[ -v OLDPWD ]]; echo $?; echo ~-; unset OLDPWD; export -p | grep -c OLDPWD
hash -p '/tmp/a;b' x; hash -l
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; rm -rf d; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; rm -rf d; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### inherited-errexit-and-tested-eval
echo ')' >x3; rm -f sh; cat >lines <<'END'
f() { local -; set -o posix; }; set -e; f; x=$(false; echo a); echo "$x"; echo z; shopt inherit_errexit
f() { local -; shopt -s inherit_errexit; }; f; shopt inherit_errexit
shopt -s inherit_errexit; f() { local -; set -o posix; shopt -u inherit_errexit; }; f; shopt inherit_errexit
f() { local -; set +o posix; shopt inherit_errexit; }; set -o posix; f; shopt inherit_errexit
POSIXLY_CORRECT=1; shopt inherit_errexit; unset POSIXLY_CORRECT; shopt inherit_errexit; shopt -o posix
POSIXLY_CORRECT=1 "$BASH" -c 'shopt inherit_errexit; shopt -o posix'
POSIXLY_CORRECT=1 eval 'shopt inherit_errexit'; shopt inherit_errexit
"$BASH" --posix -c 'shopt inherit_errexit'
"$BASH" -o posix -c 'shopt inherit_errexit; set +o posix; shopt inherit_errexit'
shopt -s extdebug lastpipe; skip() { [[ $BASH_COMMAND != *no* ]]; }; trap skip DEBUG; echo no | echo yes; echo $? ${PIPESTATUS[@]}; echo no | (exit 3); echo $? ${PIPESTATUS[@]}; true | echo no; echo $? ${PIPESTATUS[@]}; echo no | echo no; echo $? ${PIPESTATUS[@]}
readonly a=(1); f() { readonly a=(7); echo in; }; f; echo n
readonly a=(1); f() { export a=(7); echo in; }; f; echo n
readonly a=(1); f() { declare -g a=(7); echo in; }; f; echo n
readonly a=(1); f() { declare -ga a=(7); echo in; }; f; echo n
readonly a=(1); f() { declare a=(7); echo in; }; f; echo n
readonly a=(1); declare x=1 a=(2) y=3; echo n
set -e; readonly r=0; if eval "r=1"; then echo t; fi; echo n
set -e; readonly r=0; eval "r=1" || echo o; echo n
set -e; readonly r=0; eval "r=1; echo k" && echo o; echo n
set -e; readonly r=0; if eval "f(){ r=1; }; f"; then echo t; fi; echo n
umask 1777; umask; umask -S; umask 7777; umask; umask 01777; umask; umask 17777; echo $?; umask 10000; echo $?; umask u=rwx; umask; umask 08; echo $?
unset OLDPWD; cd /tmp; export -p | grep -c OLDPWD; cd /; declare -p OLDPWD
declare +x OLDPWD; cd /tmp; declare -p OLDPWD
unset PWD; cd /tmp; declare -p PWD
hash -p '/tmp/a;b' x; hash -lt x; hash -t x
ln -sf "$BASH" sh; ./sh -c 'shopt -o posix; echo $POSIXLY_CORRECT; shopt inherit_errexit'; echo $?
set -e; readonly r=0; f(){ r=1; }; if f; then echo t; fi; echo n
set -e; readonly r=0; f(){ r=1; }; f || echo o; echo n
set -e; readonly r=0; f(){ local v=in; eval 'r=1'; echo k; }; v=out; trap 'echo "$v $?"' EXIT; f || echo o; echo n
set -e; readonly r=0; echo 'r=1; echo k' >q; . ./q || echo o; echo n
set -e; readonly r=0; eval 'eval "r=1"; echo k' || echo o; echo n
set -e; readonly r=0; if eval ': ${!zz}; echo k'; then echo t; fi; echo n
set -e; readonly r=0; if eval 'false; echo k'; then echo t; fi; eval 'false'; echo n
set -e; readonly r=0; (eval "r=1" || echo o; echo n); echo m
umask 1022; umask g=u; umask; umask -p; umask 00000022; umask
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; rm -rf d; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; rm -rf d; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
### loops-over-bad-names-and-open-brackets
echo ')' >x3; cat >lines <<'END'
for 1x in a b; do echo in; done; echo "b $?"
for a-b in a; do echo in; done || echo or; echo b
echo a; for 1x in a; do echo in; done; echo b
f() { for 1x in a; do echo in; done; echo "b $?"; }; f
if false; then for 1x in a; do :; done; fi; echo b
select 1x in a; do echo in; done <<<1; echo "b $?"
for $x in a; do echo in; done; echo b
for "x" in a; do echo in; done; echo "b $?"
for 1x; do echo in; done; echo "b $?"
set -e; for 1x in a; do echo in; done; echo b
set -e; for 1x in a; do echo in; done || echo or; echo b
for 1x in $(echo sub >&2); do echo in; done; echo "b $?"
for ((i=0;i<1;i++)) do echo $i; done; for 1x in a
trap 'echo err' ERR; for 1x in a; do echo in; done; echo b
for x-y in a; do echo in; done; echo c; if
set -o posix; (for 1x in a; do :; done; echo c); echo b $?
set -o posix; trap 'echo bye $?' EXIT; for 1x in a; do :; done
set -o posix; f() { local v=in; for 1x in a; do :; done; }; v=out; trap 'echo $v' EXIT; f
for 1x in a; do :; done | cat; echo ${PIPESTATUS[@]}
for a[1 in x; do :; done; declare a[1; declare 'a[1 2]=3'; echo b
a[1
a[1
x=(a
eval "x=(a"; echo $?
a[1; echo b
eval 'a[1'; echo $?
eval 'a[1'$'\n'']=5'; echo ${a[1]}
echo a[1; [ 1 = 1 ]; echo $?
{ a[1; }
if a[1; then :; fi
x=$(a[1); echo b
. ./q; echo $?
if
echo $(a
eval if; echo $?
eval 'echo "a'; echo $?
x=$(x=(a); echo b
(eval "x=(a"; echo $?); echo $?
eval "x=(a" || echo $?; echo n
trap 'echo bye $?' EXIT; eval "x=(a"; echo n
echo 'x=(a' >q; . ./q; echo $?
eval 'echo $(a'; echo $?
eval 'echo ${x'; echo $?
eval 'echo `a'; echo $?
eval "echo 'a"; echo $?
eval '( a'; echo $?
eval '{ a'; echo $?
eval '((1'; echo $?
eval 'echo $((1'; echo $?
eval '[[ a'; echo $?
eval 'case a in'; echo $?
eval 'echo "$(a'; echo $?
eval 'echo "${x'; echo $?
echo 'echo "a' >q; . ./q; echo $?
echo 'if' >q; . ./q; echo $?
eval 'x=(a'; echo $?
f() { eval 'x=(a'; echo in; }; f; echo b
set -e; eval 'x=(a'; echo b
set -e; eval 'echo "a'; echo b
set -e; eval 'x=(a' || echo or; echo b
END
for m in : 'set -o posix'; do n=0; while IFS= read -r l; do echo "$((++n)) $m"; rm -rf d; "$BASH" -c "$m; a=0; $l"$'\n''echo " G[$a]"' sh </dev/null; echo "=$?"; rm -rf d; printf '%s\n' "$m; a=0; $l" 'echo " G[$a]"' >file; "$BASH" file </dev/null; echo "=$?"; done <lines; done
