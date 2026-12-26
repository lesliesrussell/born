# born-anb
### subscript-once
i=0; a=(5 6 7 8); ((a[i++]+=2)); echo $i ${a[@]}; ((a[i++]++)); echo $i ${a[@]}; ((++a[i++])); echo $i ${a[@]}; i=0; ((a[i+=1]*=2)); echo $i ${a[@]}
### default-quoted-at
f(){ echo $#; }; f "${@:-}"; e=(); f "${e[@]:-}"; set --; f "${@:-}"; f "${@-}"; f "${@:+x}"; f "$@$@"; f "${e[@]-}"; f "$@"
### regex-multibyte
[[ é =~ ^(.)$ ]]; echo $? "${BASH_REMATCH[1]}"; [[ café =~ ^[[:alpha:]]+$ ]]; echo $?; touch é.txt c-d f.txt; echo *
### printf-tz
TZ=UTC printf '%(%H)T\n' 0; export TZ=UTC; printf '%(%F %T %U %V %G)T\n' 86400; TZ=Asia/Tokyo; printf '%(%H %Z)T\n' 0; printf '%(%-d|%_d)T\n' 0
### compound-string
n=foo; declare -A "$n=([a]=1 [b]=2)"; echo ${#foo[@]}; declare -a "arr=(1 2)"; echo ${#arr[@]}; v="(1 2 3)"; declare -a w=$v; echo ${#w[@]}; f() { local -a "l=(x y)"; echo ${l[1]}; }; f
### assoc-arith-quoted
declare -A m=([a b]=1); (( m['a b']++ )); echo ${m[a b]}; (( m["a b"]+=5 )); echo ${m[a b]}
### declare-scalar-to-array
declare -a t=abc; declare -p t; declare -A v; v=x; declare -p v; readonly -a ra=z; declare -p ra
### ifs-empty-elements
IFS=,; set -- a '' b; for x in $@; do echo "<$x>"; done; for x in $*; do echo "<$x>"; done; a=('' x ''); for x in ${a[@]}; do echo "[$x]"; done; IFS=$' \t\n'; for x in $@; do echo "<$x>"; done
### escaped-quote-subscript
declare -A m; m["q\"r"]=3; echo "${m["q\"r"]}"; n=(["0"]=a); echo ${n[0]}
### overflow
echo {9223372036854775806..9223372036854775807}; echo {1..3..-9223372036854775808}; read -t 99999999999999999999 x <<< abc; echo $x; echo $((9223372036854775807+1)) $((-9223372036854775807-2))
### pattern-replace-large
s=$(printf 'ab c%.0s' {1..200}); t=${s//[^a-z]/}; echo ${#t}; t=${s//[[:space:]]/_}; echo ${#t}; shopt -s extglob; t=${s//+([ab])/X}; echo ${#t}; t=${s##*c}; echo ${#t}; t=${s//b*c/}; echo ${#t}; t=${s#*c}; echo ${#t}
### extglob-off-var
p='+(a)'; case aa in $p) echo ext;; *) echo lit;; esac; x=aab; echo "${x/$p/Z}" "${x%$p}"; [[ aa == $p ]] && echo cond
### printf-b-octal
printf '%b\n' '\101' '\0101' 'a\"b'; printf "%'d %'d\n" 1234567 12 ; printf '%g %.1f\n' 0x1p3 0x10
### globignore
touch a b c .h; GLOBIGNORE='*b*'; echo *; GLOBIGNORE=; echo *; unset GLOBIGNORE; echo *
### patsub-off
x=abc; echo ${x/b/[&]}; shopt -u patsub_replacement; echo ${x/b/[&]} "${x/b/\\&}"
### unset-assoc-expanded
declare -A m=([x]=1 [y]=2); k=x; unset 'm[$k]'; echo ${!m[@]}; unset "m[$k]"; echo ${#m[@]}
### refused-declares
a[]=1; echo $?
declare -a x=(1); declare -A x; echo $?
declare -n bad=1x; echo $?
### offset-ternary
s=abcdef; i=2; echo ${s:i>1?1:0:2} ${s:0:i>1?3:1} ${GROUPS:+g}
### count
a=([5]=x [9]=y); declare -A m=([k]=v); s=str; echo ${#a[@]} ${#m[@]} ${#s[@]} ${#none[@]} ${#@} ${#*}
### heredoc-bad-delim
eval "cat <<'x"; echo $?; eval 'cat <<"E'; echo $?; echo alive
### bang-groups
shopt -s extglob; for x in foo.c foo.h a; do case $x in !(*.c|*.h)) echo "no $x";; *) echo "yes $x";; esac; done; x=aabbcc; echo ${x//!(b)/-} ${x/*(a)/} ${x//?(a)b/_} ${x##@(a|b)*(b)}
### toggle-case
x=hELLo; echo "${x~}" "${x~~}" "${x~~[l]}"; printf '\c|\n'
### array-text-is-data
v='(1); echo pwned >&2; echo pwned; (:)'; (declare -a w="$v"; echo "n=${#w[@]}"); (a=(x); declare a="$v"); v='(1) && touch pwn && (:)'; (declare -a w="$v"); v=$'(1)\ntouch pwn\n(:)'; (declare -a w="$v"); (declare -A m="$v"); f() { local -a l="$v"; }; (f); ls
### array-text-literal
declare -a w='(1 "b c" $(echo q) [7]=z)'; declare -p w; declare w+='(more)'; echo ${#w[@]}; trap 'echo E' ERR; declare -a c='($(false))'; echo ${#c[@]}
### export-array-text
arr=(a b c); export arr="(literal)"; echo "${arr[@]}"; r=(a b); readonly r="(x)"; echo "${r[@]}"; declare -A m=([k]=v); export m='(t)'; echo ${#m[@]} ${m[k]}
### empty-subscript
a=(4 5); i=; a[$i]=9; echo $? ${a[0]}; a[ ]=7; echo ${a[0]}; echo $((a[$i])) $((a[ ])); ((a[$i]=3)); echo $? ${a[@]}; echo "${a[$i]}"
### tz-not-exported
unset TZ; TZ=Asia/Tokyo; printf '%(%H)T\n' 0; export TZ; printf '%(%H)T\n' 0; hash -z; echo $?; declare -n c=; echo $?
### readonly-array-text
readonly -a r="(1 2)"; echo ${#r[@]}; export -a e="(1 2)"; echo ${#e[@]}; readonly -A m="([a]=1)"; echo "${m[a]}"
### array-text-extglob
shopt -s extglob
touch aa ab; declare -a w='(+(a|b))'; echo ${w[@]}
### empty-subscript-builtins
i=; a=(4 5); unset "a[$i]"; echo $? ${a[@]}; declare "a[$i]=5"; echo $? ${a[@]}; printf -v "a[$i]" x; echo $? ${a[@]}; read "a[$i]" <<< q; echo $? ${a[@]}; hash -t; echo $?
