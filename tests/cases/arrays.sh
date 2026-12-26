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
