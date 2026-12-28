# born-anb
### exit-trap-on-signal
for s in TERM HUP INT USR1; do "$BASH" -c "trap 'echo bye' EXIT; kill -$s \$\$; echo not here"; echo $?; done
### exit-trap-while-waiting
"$BASH" -c 'trap "echo bye" EXIT; (sleep .2; kill $$) & sleep 3; echo not here'; echo $?; (trap 'echo sub' EXIT; sleep 3) & sleep .3; kill $!; wait $!; echo $?
### trap-in-arith-loop
trap 'echo caught; exit 3' TERM; (sleep .2; kill $$) & while ((1)); do ((x++)); done
### trap-in-for-loop
trap 'echo caught; exit 4' TERM; (sleep .2; kill $$) & for ((;;)); do [[ a ]]; done
### no-zombies
i=0; while ((i++ < 300)); do read x < <(echo $i); done; echo $x; ps -o stat= -o ppid= | grep -c "Z.* $$\$"; cat <(exit 3); wait $!; echo $?
### redirect-error-undone
echo hi >f <<< $((1/0))
echo visible
{ echo a; } >f <<< $((1/0))
echo visible2
f() { echo b; }; f >f <<< $((1/0))
echo visible3
### exec-exports
(FOO=bar exec sh -c 'echo $FOO'); FOO=bar exec 3>&1; echo "<$FOO>" >&3
### low-fd-limit
ulimit -n 100; echo hi >/dev/null; echo still; trap 'echo got' USR1; kill -USR1 $$; echo end
### nested-redirections
ulimit -n 256; g(){ (($1==0)) && return; g $(($1-1)) >f$1; echo z; }; g 70; cat f1 f69 | wc -l | tr -d ' '
### fd-200
main(){ exec 200>lock; }; main >log; echo again >&200; { exec 201>lock2; echo a; } >log2; echo after; cat lock log2; exec 10>ten; { echo in >&10; } >x; f() { exec 11>e; echo out; }; f >y; cat ten y
### trap-set-in-function
main(){ trap 'echo "failed $LINENO"' ERR; false; }; main; false; g() { false; true; }; g; h() { trap 'echo dbg' DEBUG; :; }; h; trap - DEBUG
### bg-stdin
f(){ cat & wait; }; f <<< hi; echo d | (cat & wait); for i in 1; do cat & done <<< loop; wait; cat & wait; echo end
### wait-forgotten
(exit 3) & p=$!; sleep .1; jobs >/dev/null; wait $p; echo $?; (exit 4) & p=$!; wait -p v $p; echo $? $((v==p))
### wait-n-signal
trap 'echo usr' USR1; sleep 1 & (sleep .1; kill -USR1 $$) & disown; wait -n; echo $?
### odd-environment
env my-var=2 "$BASH" -c env | grep my-var
### script-without-interpreter
x=private; set -f; export y=public; printf 'echo "$x $y $# $1" *\n' >s; chmod +x s; ./s 1 2; printf '\0\0\1' >d; chmod +x d; ./d; echo $?; printf '#!/no/such\n' >e; chmod +x e; ./e; echo $?
### stdin-syntax-error
printf 'echo a\n)\necho b\n' | "$BASH"; echo $?; printf 'eval ")"\necho c\n' | "$BASH"; echo $?
### trap-p-subshell
trap 'echo e' EXIT; x=$(trap -p EXIT); echo "$x"; (trap); (trap - EXIT; trap; echo none); trap - EXIT
### closed-stdout
pwd >&-; echo $?; echo x >&-; echo $?
### command-p-hash
PATH= command -p ls -d /; hash -p /bin/echo foo; foo hi; hash -t foo; hash -d foo; foo; echo $?
### heredoc-no-tmpdir
TMPDIR=/nonexistent; export TMPDIR; "$BASH" -c 'cat <<< "$(printf "%05000d" 7)" | wc -c' | tr -d ' '
### ignored-stays-ignored
(trap '' USR1; "$BASH" -c 'trap "echo no" USR1; kill -USR1 $$; echo alive; trap')
### coproc-close
coproc cat; echo hi >&${COPROC[1]}; exec {COPROC[1]}>&-; cat <&${COPROC[0]}; wait; echo done
### cond-process-substitution
[[ -e <(echo) ]]; echo $?; [[ -n <(:) && ! -d <(:) ]]; echo $?
### break-in-subshell
for i in 1 2; do (break; echo sub $i) 2>/dev/null; echo $i; done
### exec-fails
(trap 'echo trap' EXIT; exec /no/such/file) ; echo $?; (shopt -s execfail; exec nonesuch; echo $?)
### array-index-limit
a[9223372036854775807]=1; echo ${a[-1]}; a[-1]=2; echo ${!a[@]} ${a[@]}
(a+=(x); echo no); echo $?
### fifo-interrupted
# bash itself often hangs here, so it only says what is expected.
if [[ -z $BORN_VERSION ]]; then echo t; echo line 0; exit; fi
trap 'echo t' USR1; mkfifo p; (sleep .4; echo line >p) & (sleep .1; kill -USR1 $$) & read x <p; echo $x $?
### wait-for-output-substitution
exec 3>&1 > >(sed 's/^/P:/'); echo a; echo b; exec >&-; wait; echo done >&3
### xtrace-nesting
exec 2>&1; set -x; echo $(echo $(echo c)); set +x; set -v
echo v
### allexport-function
set -a; f() { echo from f; }; "$BASH" -c f
### break-in-substitution
for i in 1 2; do x=$(echo a; break; echo b); echo "$x"; read y < <(continue; echo c); echo "[$y]"; done
### script-on-path
mkdir p; echo 'echo $0 $# ${BASH_SOURCE##*/}' >p/zs; PATH=$PWD/p:$PATH "$BASH" zs a b
# born-9tq
### env-file-not-from-path
echo 'echo "local [$BASH_SOURCE]"' >env; echo 'echo script' >s; BASH_ENV=env "$BASH" s; BASH_ENV=env "$BASH" -c 'echo c'; BASH_ENV=./env "$BASH" s; BASH_ENV='$PWD/env' "$BASH" -c 'echo c' | sed "s:$PWD:.:"; BASH_ENV=nope "$BASH" s
### rcfile-not-from-path
echo 'echo "local [$BASH_SOURCE]"' >env; echo 'echo hi' | "$BASH" --rcfile env -i 2>/dev/null | grep -v '^exit'
### dot-still-searches-path
mkdir d; echo 'echo from d "$@"' >d/f; echo 'echo here' >f; PATH=$PWD/d:$PATH; . f 1 2; . ./f
# born-oln
### startup-file-ends
t() { printf '%s\n' "$1" >env; BASH_ENV=env "$BASH" -c 'echo "last $?"' x a 2>/dev/null; echo "= $?"; echo 'echo "s last $?"' >s; BASH_ENV=env "$BASH" s 2>/dev/null; echo "= $?"; echo 'echo "p last $?"' | BASH_ENV=env "$BASH" 2>/dev/null; echo "= $?"; }
t 'exit 4'; t 'return 3'; t 'false; return'; t 'echo ${x?bad}; echo no'; t 'trap "echo bye" EXIT; exit 5'; t 'set -e; false; echo no'; t 'f() { exit 6; }; f'; t '(exit 7)'
t 'set -u; echo $nope; echo no'; t 'readonly q=1; q=2; echo on'; t 'if'; t $'echo ${x?bad}; echo no\necho next line'; t 'f() { return 3; }; f'
mkdir d; BASH_ENV=d "$BASH" -c 'echo $?' 2>/dev/null; echo >u; chmod 0 u; BASH_ENV=u "$BASH" -c 'echo $?' 2>/dev/null
# born-oln
### startup-file-line-errors
t() { printf '%b' "$1" >env; BASH_ENV=env "$BASH" -c 'echo "last $? $q"' 2>/dev/null; echo "= $?"; }
t 'readonly q=1\nq=2\necho L2 $?\n'; t 'echo $((1/0))\necho L2 $?\n'; t 'declare -A m; m[]=1\necho L2 $?\n'; t 'a=(1); a[-9]=1\necho L2 $?\n'; t 'f() { echo $((1/0)); }\nf; echo no\necho L3 $?\n'
t 'f() { echo ${x?}; }\nf\necho no\n'; t '(echo ${x?})\necho $?\n'; t 'y=$(echo ${x?})\necho $?\n'; t 'set -e\nreadonly q=1\nq=2\necho no\n'; t 'set -e\necho ${x?}\necho no\n'; t 'eval "echo \${x?}"\necho no\n'
printf 'echo ${x?}\necho no\n' >in; t '. ./in\necho after $?\n'; printf 'readonly q=1\nq=2\necho in\n' >in; t '. ./in\necho after $?\n'
### stdin-call-stack
echo 'f() { echo "${#BASH_SOURCE[@]}|${BASH_LINENO[*]}|${FUNCNAME[*]}"; caller; caller 0; }; f; echo "[$BASH_SOURCE|$BASH_LINENO]"; caller' | "$BASH"
### startup-file-login
echo 'echo pr; exit 3' >.born_profile; cp .born_profile .bash_profile; for a in '' s; do echo 'echo no' >s; HOME=$PWD "$BASH" -l $a <s; echo $?; done; HOME=$PWD "$BASH" -l -c 'echo no'; echo $?
echo 'echo rc; exit 4' >rc; echo 'echo no' | HOME=$PWD "$BASH" --rcfile rc -i 2>/dev/null; echo $?
### startup-call-stack
cat >env <<'END'
f() { echo "${BASH_SOURCE[*]}|${BASH_LINENO[*]}|${FUNCNAME[*]}"; caller; caller 0; caller 1; }
f
echo "${BASH_SOURCE[*]}|${BASH_LINENO[*]}|${FUNCNAME[*]}|$0"; caller; caller 0; nosuch
END
echo 'f' >s; BASH_ENV=env "$BASH" s 2>&1; BASH_ENV=env "$BASH" -c 'f; echo "[$BASH_SOURCE]"' x 2>&1
### message-names-the-file
echo nosuch >g; echo 'h() { nosuch; }' >h; echo 'echo )' >i; printf '. ./g\n. ./h\nh\neval nosuch\n. ./i\nk() { nosuch; }; k; nosuch\n' >s; "$BASH" s 2>&1; "$BASH" -c '. ./g; . ./h; h; k() { nosuch; }; k' x 2>&1
# born-oln
### rcfile-goes-on-after-errors
printf 'echo ${x?bad}\necho next\nreadonly q=1; q=2\necho next2\n' >rc; echo 'echo in' | "$BASH" --rcfile rc -i 2>/dev/null | grep -v '^exit'
# born-b7o
### trap-p-ignored-at-start
for s in INT 'INT QUIT TERM'; do "$BASH" -c "trap '' $s; exec \"$BASH\" -c 'trap \"\" HUP; (trap -p); trap \"echo a\" USR1; (trap -p); x=\$(trap -p); echo \"\$x\"; trap -p | cat; (trap \"echo b\" USR2; trap -p; (trap -p)); trap -p'"; done
# born-vih
### eval-in-pipeline-status
for s in "eval 'echo \${x?m}' | cat" 'f() { echo ${x?m}; }; eval f | cat' 'f() { echo ${x?m}; }; f | cat' 'echo ${x?m} | cat' "echo 'echo \${x?m}' >q; . ./q | cat" "eval 'echo \${x?m}' & wait \$!"; do "$BASH" -c "$s; echo \$? \${PIPESTATUS[@]}" x 2>/dev/null; done
echo 'echo ${x?m}' >env; BASH_ENV=env "$BASH" -c 'echo ${PIPESTATUS[@]} $?' 2>/dev/null
### signal-in-exit-trap
for s in 'trap "echo u" USR1; trap "kill -USR1 \$BASHPID; echo x" EXIT; echo a' 'trap "echo u" USR1; trap "kill -USR1 \$BASHPID" EXIT; echo a' 'trap "exit 5" USR1; trap "kill -USR1 \$BASHPID" EXIT'; do "$BASH" -c "$s"; echo "= $?"; done
### noprofile
echo 'echo pr' >.born_profile; cp .born_profile .bash_profile; r() { echo 'echo in; shopt -q login_shell; echo $?' | HOME=$PWD "$BASH" "$@"; }; r -l; r --norc -l; r --noprofile -l; r --noprofile
### startup-files-of-a-posix-shell
# born-0kk
ln -sf "$BASH" sh
printf '%s\n' 'echo pr; shopt -o posix' 'readonly q=1; export q=2; set -Q; : >/no/x; eval "if"' '. ./nofile || echo or' 'echo after' >.profile
cp .profile .born_profile; cp .profile .bash_profile; echo 'echo benv' >benv; echo 'echo env; shopt -o posix' >env
r() { HOME=$PWD BASH_ENV=$PWD/benv ENV=$PWD/env "$@" 2>/dev/null </dev/null; echo "= $?"; }
for s in "$BASH" ./sh; do for a in "" "-l" "--posix" "--posix -l" "-o posix -l" "+o posix -l"; do
echo "- $a"; r "$s" $a -c 'echo main; shopt -o posix; shopt inherit_errexit'
done; POSIXLY_CORRECT=1 r "$s" -l -c 'echo main'; done
for a in "-i" "--norc -i" "-l -i" "--posix -i"; do echo "- $a"; echo 'echo main; shopt -o posix' | HOME=$PWD BASH_ENV=$PWD/benv ENV=$PWD/env ./sh $a 2>/dev/null; done
echo 'echo main; shopt -o posix' | HOME=$PWD ENV=$PWD/env "$BASH" --posix -l -i 2>/dev/null
echo 'set +o posix' >env; for s in "$BASH" ./sh; do echo 'shopt -o posix' | HOME=$PWD ENV=$PWD/env "$s" --posix -i 2>/dev/null; echo 'shopt -o posix' | HOME=$PWD ENV=$PWD/env "$s" -o posix -l -i 2>/dev/null; done
### prompt-with-a-command
# born-3tx
echo 'echo "rc [$PS1] $-"; alias hi="echo alias-ok"; (exit 3)' >.bashrc; cp .bashrc .bornrc; cp .bashrc env; ln -sf "$BASH" sh
while IFS= read -r l; do for s in "$BASH" ./sh; do
echo "- $l"; HOME=$PWD ENV=$PWD/env "$s" -i -c "${l//@N/$'\n'}" a b 2>/dev/null </dev/null; echo "= $?"
done; done <<'END'
echo $-; echo $?
hi
. ./nofile; echo end
: ${zz?bad}; echo end
set -u; echo $zz; echo end
echo $((1/0)); echo end
echo a; echo $((1/0)); echo b
readonly r=1; r=2; echo end
readonly r=1; r=2
echo a; if; echo b
shopt expand_aliases huponexit; set -o | grep -E "monitor|hist|emacs|posix"
echo "$PS1|$PS2" | wc -c; echo $PROMPT_COMMAND; echo ${HISTFILE+set}; echo $HISTCMD
history; history | wc -l
sleep .05 & wait; echo w
sleep .05 & jobs | sed 's/  */ /g'; wait %1; echo $?
trap 'echo bye $?' EXIT; exit 3
trap 'echo bye $?' EXIT; false
trap 'echo bye $?' EXIT; echo $((1/0))
kill -TERM $$; echo survived
kill -INT $$; echo survived
kill -QUIT $$; echo survived
set -e; false; echo end
exec /nofile; echo end
exec 9</nofile; echo end
echo "$0 $1 $BASH_EXECUTION_STRING $LINENO"
return; echo end
logout; echo end
echo !!; echo end
echo "a!b"; echo end
fc -l; echo $?
(echo $-; . ./nofile; echo sub)
shopt -s extglob; echo @(x|y)
shift 1 2; echo end
break; echo end
export 1x=2; echo end
eval "if"; echo end
nocmd; echo $?
f() { : ${zz?bad}; echo in; }; f; echo end
x=$(. ./nofile; echo $-); echo $x
cd /nofile; echo $?
select x in a b; do echo $x; done <<<1
read x <<<q; echo $x
echo a
echo $((1/0))@Necho b
. ./nofile@Necho b
: ${zz?bad}@Necho b
echo a@Nif;@Necho b
alias q="echo Q"@Nq
alias q="echo Q"; q
readonly r=1@Nr=2@Necho b
sleep .05 &@Nsleep .1@Necho b
sleep .05 & sleep .1; echo b
sleep .05 & sleep .1; jobs | sed 's/  */ /g'; echo b
exit 4@Necho b
echo a;
if true
echo 'a
eval 'echo $((1/0))'; echo b
eval 'kill -INT $$'; echo b
trap 'echo int' INT; kill -INT $$; echo b
trap 'echo t' TERM; kill -TERM $$; echo b
f() { return 3; }; f
(sleep .1; exit 3); echo $?
echo x | cat | tr x y
PROMPT_COMMAND='echo pc'; echo a@Necho b
PS1='p> '; echo a
echo $LINENO@Necho $LINENO@N. ./nofile
cd /@Npwd
history -s foo; history | sed 's/  */ /g'; fc -l 2>&1 | head -2
shift 1 2@Necho $?
kill -INT $$@Necho b $?
for i in 1 2; do kill -INT $$; done; echo b
f() { kill -INT $$; echo in; }; f; echo b
trap 'echo bye $?' EXIT; kill -INT $$; echo b
sleep .3 & kill -INT $$; echo b
eval "echo 'a"; echo b $?
eval "echo 'a"@Necho b $?
echo 'a
trap 'echo bye $?' EXIT; eval "echo 'a"
echo "a
echo $(echo a
echo a@Necho ${x
{ echo a
for i in 1; do
case x in
f() {
cat <<X@Na
trap 'echo bye $?' EXIT@Nif;
(echo $PS1; set -o | grep -E "emacs|hist|monitor|vi "; shopt expand_aliases)
echo x | { echo $-; cat; }
(sleep .05 & wait; jobs)
(sleep .05 & echo q; wait)
sleep .05 &
sleep .05 | cat & sleep .1; jobs | sed 's/  */ /g'
sleep .05 & sleep .1; wait %1; echo $?; jobs
sleep .05 & sleep .1@Nsleep .05@Njobs | sed 's/  */ /g'
set -b; sleep .05 & sleep .1; echo b
nocmd | cat
nocmd &@Nwait
/nofile/x; ./nofile; echo $?
echo $((1/0)) | cat; echo b
(echo $((1/0)); echo s); echo b
(: ${zz?bad}; echo s); echo b $?
set -o posix; . ./nofile; echo end
set -e; . ./nofile; echo end
disown; fg; bg; echo $?
sleep .05 & fg
sleep .05 & fg %1; echo $?
set +m; sleep .05 & wait; echo $-
set -m; echo $-; sleep .05 & wait
history -s 'echo a' 'b'; fc -l; history
exit@Necho b
logout
declare -p PS1 PS2; unset PS1; echo ${PS1-u}
PS2=x; if@N
ulimit -n >/dev/null; umask >/dev/null; type hi
trap 'echo hup' HUP; kill -HUP $$; echo b
trap '' INT; kill -INT $$; echo b
trap - INT; kill -INT $$; echo b
trap : TERM; trap - TERM; kill -TERM $$; echo b
trap; trap -p INT; echo b
END
HOME=$PWD "$BASH" --norc -i -c 'hi; echo "$1"' a b 2>/dev/null; echo $?
PS1=mine "$BASH" --norc -i -c 'echo "$PS1"' 2>/dev/null; (set -m; echo $-; set +m; echo $-); set -m; (echo $-)
### signals-ignored-on-arrival
for sig in INT TERM QUIT HUP USR1 PIPE CHLD; do for m in "-c" "-i -c" "--posix -c"; do while IFS= read -r l; do
echo "- $sig $m ${l//@/$sig}"; (trap '' $sig; HOME=$PWD "$BASH" $m "${l//@/$sig}" 2>/dev/null </dev/null); echo "= $?"
done <<'END'
trap; trap -p @; kill -@ $$; echo b
trap 'echo t' @; kill -@ $$; echo b $?
trap 'echo t' @; trap - @; kill -@ $$; echo b
trap - @; trap '' @; kill -@ $$; echo b
(trap - @; kill -@ $BASHPID; echo in); echo $?
(kill -@ $BASHPID; echo in); echo $?
trap - @; /bin/sh -c 'kill -@ $$; echo in'; echo $?
(trap - @; exec /bin/sh -c 'kill -@ $$; echo in'); echo $?
exec /bin/sh -c 'kill -@ $$; echo in'
END
done; done
trap '' INT; "$BASH" -c 'trap "echo e" EXIT; trap - INT; kill -INT $$; echo b'; echo $?; "$BASH" -c 'trap - INT; trap "echo e" EXIT; kill -INT $$; echo b'; echo $?
### soft-signals-at-a-prompt
printf '/bin/sh -c "kill -HUP \\$\\$; echo in"\n' >sc; chmod +x sc; trap '' HUP; while IFS= read -r l; do echo "- $l"; HOME=$PWD "$BASH" -i -c "$l" 2>/dev/null </dev/null; echo "= $?"; done <<'END'
{ trap; } & wait
trap : HUP; trap - HUP; /bin/sh -c 'kill -HUP $$; echo in'; echo $?
trap : HUP; trap - HUP; (kill -HUP $BASHPID; echo in); echo $?
(trap : HUP; trap - HUP; kill -HUP $BASHPID; echo in); echo $?
trap '' HUP; trap - HUP; /bin/sh -c 'kill -HUP $$; echo in'; echo $?
trap : HUP; { trap; kill -HUP $BASHPID; echo in; } & wait $!; echo $?
exec ./sc
trap : HUP; exec ./sc
./sc
END
### pipe-ignored-on-arrival
trap '' PIPE; "$BASH" -c 'yes 2>/dev/null | head -1; echo ${PIPESTATUS[@]}; for i in {1..40000}; do echo $i || exit 7; done 2>/dev/null | :; echo ${PIPESTATUS[@]}; trap'
### exit-trap-when-a-signal-ends-a-prompt
# born-3y8
for s in HUP USR1 PIPE ALRM XCPU TERM; do for c in "kill -$s \$\$" "false; kill -$s \$\$" "trap - EXIT; kill -$s \$\$" "trap : $s; trap - $s; kill -$s \$\$" "trap 'echo own' $s; kill -$s \$\$" "(kill -$s \$BASHPID; echo no)"; do
echo "- $c"; HOME=$PWD "$BASH" -i -c "trap 'echo e \$?' EXIT; $c; echo b" 2>/dev/null </dev/null; echo "= $?"; done; done
### exit-trap-status-after-a-signal
for s in TERM HUP USR1 INT; do for c in "false; kill -$s \$\$" "(sleep .2; kill -$s \$\$) & false; while :; do :; done" "(sleep .2; kill -$s \$\$) & x=\$(sleep 1; echo ok); echo \$x" "f() { (exit 4); kill -$s \$\$; }; f" "(trap 'echo s \$?' EXIT; (exit 3); kill -$s \$BASHPID); echo \$?"; do
echo "- $c"; "$BASH" -c "trap 'echo e \$?' EXIT; $c; echo b" 2>/dev/null; echo "= $?"; done; done
