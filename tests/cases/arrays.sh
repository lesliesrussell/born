# born-od3
### fill-down
for ((i=3000;i>=0;i--)); do a[i]=$i; done; echo ${#a[@]} ${a[0]} ${a[1500]} ${a[-1]}; set -- "${a[@]}"; echo $# $1 ${3001}; for ((i=0;i<=3000;i++)); do ((a[i]==i)) || echo bad $i; done
### random-edits
x=7; for ((i=0;i<4000;i++)); do ((x=(x*1103515245+12345)&0x7fffffff, k=(x>>8)%2500)); if ((i%3==2)); then unset "a[k]"; else a[k]=$i; fi; done; echo ${#a[@]}; echo "${!a[@]}" | cksum; echo "${a[@]}" | cksum
### queue
q=({1..1500}); h=0; for ((i=0;i<3000;i++)); do q+=($i); unset "q[h]"; ((h++)); done; echo ${#q[@]} ${q[@]:h:3} ${q[-1]}; k=("${!q[@]}"); echo ${k[0]} ${k[-1]}
### slices
a=([2]=c [5]=f [9]=j x); echo "${a[@]:0:2}" / "${a[@]:3}" / "${a[@]: -1}" / "${a[@]: -5:2}" / "${a[@]:20}" / "${a[*]:5:1}" / "${a[@]:2:0}"; (echo "${a[@]:0:-1}"; echo no); n=(1 2 3); declare -n r=n; echo "${r[@]:1}"; e=(); echo "[${e[@]:0:1}]"; for v in "${a[@]:0:3}"; do echo "$v"; done; echo "${a[@]: -20:3}|"
### unset-middle
a=({0..2999}); for ((i=1000;i<2000;i++)); do unset "a[i]"; done; echo ${#a[@]} ${a[999]} "${a[1000]-gone}" ${a[2000]}; a[1500]=new; echo ${a[@]:1000:2}; b=("${a[@]}"); echo ${#b[@]} ${b[1000]}; unset 'a[-1]'; echo ${a[-1]}
### shift-many
set -- {1..300}; shift; shift 5; echo $# $1 ${10} "${@: -1}" "${@:2:2}"; f() { shift 2; echo $# $1 "$*"; }; f a b c d; echo $# $1; while (($# > 2)); do shift; done; echo "$@"; shift 3; echo $? $#; set -- z "$@"; echo "$*"
### odd-subscripts
# born-1iy
declare 'a['; echo "1 $?"
declare 'a[1'; echo "2 $?"
declare 'a[1]x=3'; echo "3 $?"
declare b[3]; echo "4 $?"; declare -p b
declare -A m; declare 'm[a]b]=c'; echo "5 $? ${m[@]}"
declare 'm[a[1]]=c'; echo "6 $? ${!m[@]}"
read -a 'z[]' <<< x; echo "8 $?"
read -a 'z[0]' <<< x; echo "9 $?"
mapfile 'z[0]' <<< x; echo "9b $?"
x=5; x[-1]=r; echo "10 ${x[@]}"
y=5; (y[-2]=q; echo no); echo "11 $?"
a=q; unset 'a[1]'; echo "12 $? [$a]"
a=q; unset 'a[0]'; echo "13 $? [$a] ${a+set}"
unset a; unset 'a[0]'; echo "14 $?"
unset a; echo "${a[@]:a[3]=2:5}"; declare -p a
a=(); echo "${a[@]:c=7:5}" "[$c]"
a=(1 2 3); a=x; echo "15 ${a[@]}"; declare -A n=([k]=v); n=z; echo "${n[0]}"
readonly -a r=(1 2 3); unset 'r[1]'; echo "16 $? ${r[@]}"
readonly rs=1; unset rs; echo "17 $?"
hash -d; echo "18 $?"; hash -r -t; echo "19 $?"
f() { local 'q['; echo "20 $?"; local q[2]; declare -p q; }; f
export 'e[1]=2'; echo "21 $?"; declare -i 'k[1]=2+3'; echo ${k[1]}; declare 'k[1]+=4'; echo ${k[1]}
s=(1 2 3); echo S3 "${s[@]:5:-1}"; echo end
readonly 'w[1]=2'; echo "30 $? ${w[1]}"; readonly -a 'v[1]=2'; echo "31 $? ${v[1]}"; export 'e[1]'; echo "32 $?"
### last-subscript
a=(1 2); a[9223372036854775807]=x; echo "${a[@]:0:2}|${a[@]:1}"; b=(1 2 3); echo "[${b[@]:9:-1}]"; set --; echo "[${@:5:-1}]"; unset 'b[-5]'; echo $?
### declare-expands-subscript
x=1; declare 'a[$x]=v'; echo "$? ${!a[@]}"; declare -A m; declare 'm[$x]=v'; echo "${!m[@]}"; declare 'm[`]=v'; echo $?; k=3; declare 'a[x+k]+=w'; declare -p a
### negative-slice-length
(a=(1 2 3); echo "A[${a[@]:3:-1}]")
(a=(1 2 3); echo "B[${a[@]:4:-1}]")
(set -- a b c; echo "C[${@:3:-1}]")
(set -- a b c; echo "D[${@:4:-1}]")
(set -- a b c; echo "E[${@:5:-1}]")
(declare -A m=([a]=1 [b]=2); echo "F[${m[@]:2:-1}]")
(declare -A m=([a]=1 [b]=2); echo "G[${m[@]:3:-1}]")
(declare -A m=([a]=1 [b]=2); echo "H[${m[@]:1:-1}]")
(a=(1 [7]=2); echo "I[${a[@]:7:-1}]")
(a=(1 [7]=2); echo "J[${a[@]:8:-1}]")
(a=(1 [7]=2); echo "K[${a[@]:9:-1}]")
(a=(1 [7]=2); echo "L[${a[@]:2:-1}]")
### subscript-text-runs-nothing
# bash runs these, so it only says what is expected.
if [[ -z $BORN_VERSION ]]; then echo safe; exit; fi
declare -A m; t='m[${z:=\$"("touch HIT")"}${z@P}]=1'; (declare "$t"); u='m[$(touch HIT)]'; (unset "$u"); (declare "$u=1"); f() { local "$t"; }; (f); PAY='$(touch HIT)'; (declare 'm[${PAY@P}]=1'); (declare 'n[$PAY]=1'); (unset 'n[$PAY]'); [[ -e HIT ]] && echo ran || echo safe
### unset-expands-subscript
x=1; a=(1 2 3); unset 'a[$x]'; echo "$? ${a[@]}"; set -- a b c; echo "[${@: -5:-1}]"; declare -A m=([a]=1 [b]=2); echo "[${m[@]: -9:-1}]"; k=b; unset 'm[${k}]'; echo ${!m[@]}
### unset-subscript-value
k=@; declare -A m=([@]=1 [b]=2); unset 'm[$k]'; echo "$? ${!m[@]}"; x=5; declare -A q=(['$x']=1 ['\5']=2); unset 'q[\$x]'; echo "$? ${!q[@]}"; declare 'q[\$x]=1'; echo "${q['$x']}"; unset 'm[$nope]'; echo $?
(a=(1 2 3); unset 'a[$k]'; echo "${#a[@]}"); echo $?
(set -u; a=(1 2); unset 'a[$nope]'; echo no); echo $?
### mapfile-options
printf 'a:b:c:' >f; mapfile -td : a <f; echo "$? ${#a[@]} ${a[*]}"; mapfile -tn2 -s 1 -d: a <f; echo "${a[*]}"; mapfile -t -- b <f; echo "${b[*]}"
printf 'x\0y\0' | { mapfile -d '' z; echo "${#z[@]} ${#z[0]}"; }
a=(1 2); mapfile -u 77 a 2>/dev/null; echo "$? ${a[*]}"
for o in '-n x' '-n -1' '-s -1' '-c 0' '-O -1' '-u x' '-q' '-n'; do mapfile $o <f 2>/dev/null; echo "$o $?"; done
### read-timeout-and-trap
trap 'echo usr' USR1; (sleep 0.4; kill -USR1 $$; sleep 0.4; echo hi) | { read -t 3 x; echo "$? $x"; }
p=$$; read -t 3 x < <(sleep 0.4; kill -USR1 $p; sleep 0.4; echo hi); echo "$? $x"
### mapfile-numbers
printf '1\n2\n3\n' >f; for o in "-n ' 1'" "-n '2 '" '-O 9223372036854775807' '-O 4294967296' '-n 9223372036854775807' '-s 4294967296' '-O 7'; do unset a; eval "mapfile -t $o a <f" 2>/dev/null; echo "$o $? ${!a[*]}"; done
declare -A h=([k]=v); mapfile h <f 2>/dev/null; echo "$? ${h[k]}"
### read-numbers
for o in '-t abc' '-t -1' '-t 1x' '-n -1' '-n x' '-u x' '-u -1' '-t 1.' '-t .5' '-n 0'; do x=z; echo hello | { read $o x 2>/dev/null; echo "$o $? $x"; }; done
sleep 0.3 | { read -t 0 x; echo $?; }; echo hi >g; read -t 0 x <g; echo "$? [$x]"; (sleep 0.3; echo hi) | { read -t 4294967.5 x; echo "$? $x"; }; (sleep 0.3; echo hi) | { read -t 0.0001 x; echo "$? $x"; }
### read-timeout-seconds
{ sleep 3 & } | { SECONDS=0; read -t 1 x; echo "$?"; ((SECONDS <= 2)) && echo soon; }
