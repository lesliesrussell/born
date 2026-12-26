# born-anb
### quoting
echo 'a b'  "c  d" e\ f "g\"h" 'i\j' "k\l" "\$x" \\ "a'b" 'a"b'
echo $'tab\there\nnl \x41 \101 \u00e9 \e[0m' | od -c | head
echo a""b '' "" c
### params-basic
x=hello; echo $x ${x} "${x}" '$x' "$x world" ${x}world $xworld end
echo ${#x} ${x:1} ${x:1:3} ${x: -3} ${x: -3:2} ${x:0:-1}
echo "$1" "$2" "$3" "$4" $# "$*" "$@"
set -- one "two three" four
for a in "$@"; do echo "[$a]"; done; for a in $@; do echo "[$a]"; done; for a in "$*"; do echo "[$a]"; done
shift; echo $# $1; shift 5; echo $? $#
### defaults
unset u; e=; v=val
echo "${u-d1}" "${u:-d2}" "${e-d3}" "${e:-d4}" "${v-d5}" "${v:-d6}"
echo "${u+a1}" "${u:+a2}" "${e+a3}" "${e:+a4}" "${v+a5}" "${v:+a6}"
echo "${u=set}" $u "${e:=eset}" $e
echo ${nope:-a "b c" d} "${nope:-"x y"}" ${nope:-$(echo hi there)}
### strip
p=/usr/local/lib/foo.tar.gz
echo ${p##*/} ${p#*/} ${p%/*} ${p%%.*} ${p%.*} ${p#/usr} ${p%zz}
f="a.b.c"; echo ${f%.*} ${f%%.*} ${f#*.} ${f##*.}
q='*x*'; echo "${q#\*}" "${q%'*'}"
s="  pad  "; echo "[${s#"${s%%[! ]*}"}]" "[${s%"${s##*[! ]}"}]"
### replace
s="foo bar foo baz"
echo "${s/foo/X}" "${s//foo/X}" "${s/#foo/X}" "${s/%baz/X}" "${s//o}" "${s// /_}" "${s/nope/X}"
echo "${s//[aeiou]/*}" "${s/b*/END}" "${s//foo/<&>}" "${s//foo/<\&>}"
r='&&'; echo "${s/foo/$r}" "${s/foo/"$r"}"
a="a/b/c"; echo "${a//\//-}" "${a////:}"
### case-mod
s="hello World"; echo "${s^}" "${s^^}" "${s,,}" "${s^^[lo]}" "${s,}" ; t=ABC; echo "${t,}" "${t,,}"
### indirect
a=b; b=c; echo ${!a}; arr=(1 2 3); n=arr[1]; echo ${!n}; m='arr[@]'; echo "${!m}"
foo_a=1 foo_b=2; echo ${!foo_*} "${!foo_@}"
### transform
x="it's a \$test"; echo "${x@Q}" "${x@U}" "${x@L}" "${x@u}"; y='a\tb'; echo "${y@E}"; declare -i n=5; echo ${n@a} ${n@A}
a=(1 "b c"); echo "${a[@]@Q}"; echo "${a[@]@A}"
### splitting
x="a b  c"; echo $x; for w in $x; do echo "<$w>"; done
IFS=:; y="a::b:"; for w in $y; do echo "<$w>"; done; IFS=": "; z=" a : b  c:: d "; for w in $z; do echo "<$w>"; done
IFS=,; set -- 1 2 3; echo "$*" $*; IFS=; echo "$*"; unset IFS; echo $x
### split-empty
f() { echo $#; }; e=; f $e; f "$e"; f $e"$e"; f "$@"; set --; f "$@"; f "a$@b"; f "$*"; f $*
### brace
echo {a,b,c} x{1,2}y {1..5} {5..1} {a..e} {1..10..3} {01..03} a{b,c{d,e}}f {a,b}{1,2} {} {a} "{a,b}" \{a,b\} {a,} {-2..2}
echo pre{x,'y z',"w"}post $x{a,b} {1..3}{a..c} {z..x} ${x}{1,2}
### tilde
echo ~ ~/x "~" a~ x=~ ~nosuchuser; v=~/a:~/b; echo $v; w="~/q"; echo $w
### arith
echo $((1+2*3)) $(((1+2)*3)) $((7/2)) $((-7/2)) $((7%3)) $((-7%3)) $((2**10)) $((1<<4)) $((255>>2)) $((5&3)) $((5|3)) $((5^3)) $((~5)) $((!5)) $((!0))
x=5; echo $((x++)) $x $((++x)) $x $((x--)) $((--x)) $((x+=10)) $((x*=2)) $x $((x=3,x+1)) $((x>2?10:20)) $((x==3&&1)) $((0||0))
echo $((0x1F)) $((010)) $((2#1010)) $((16#ff)) $((36#z)) $((1<2)) $((2<=1)) $(( 1 , 2 ))
a=(4 5 6); echo $((a[1]*2)) $((a[0]+a[2])); a[1]+=3; echo ${a[1]}; ((a[2]++)); echo ${a[2]}
y=x; echo $((y)) $((9223372036854775807+1)) $(( 2 ** 3 ** 2 )) $((-2**2)) $(( 1 ? 2 : 1/0 ))
### arith-cmd
((5>3)) && echo yes; ((0)) || echo no; let "a=5" b=a+1; echo $a $b; i=0; while ((i<3)); do echo $i; ((i++)); done
for ((i=0,j=10;i<j;i+=3,j-=2)); do echo $i $j; done; for ((;;)); do break; done; echo done
### cmdsub
echo $(echo a; echo b) "$(echo a; echo b)" `echo back` "`echo "q q"`" $(echo $(echo nested))
x=$(printf 'a\n\n\n'); echo "[$x]"; y=$(false); echo $?; z=$(exit 3); echo $?; echo "$(echo ")")" $(case x in x) echo ok;; esac)
echo `echo \`echo deep\`` "$(cat <<X
here $((1+1))
X
)"
### glob
touch a.txt b.txt c.log .hid; mkdir d d/e; touch d/f.txt d/e/g.txt
echo *; echo *.txt; echo [ab].txt; echo ?.log; echo *.none; echo d/*; echo */*.txt; echo .h*; echo "*.txt" \*.txt; x='*.txt'; echo $x "$x"
echo [!a].txt [^b].txt [a-b]*; shopt -s nullglob; echo x *.none y; shopt -u nullglob; shopt -s dotglob; echo *; shopt -u dotglob
shopt -s globstar; echo **; echo **/*.txt; echo **/; set -f; echo *; set +f; echo */
### extglob
shopt -s extglob
touch foo.c foo.h foo.o bar.c; echo !(*.c); echo @(foo|bar).c; echo *.@(c|h); echo +([a-z]).o; echo ?(foo).c foo?(x).c
x=aaabbb; echo ${x##+(a)} ${x%%*(b)} ${x/+(a)/Z}; [[ abab == *(ab) ]] && echo m; [[ foo == !(bar) ]] && echo n; [[ bar == !(bar) ]] || echo o
s="  trim me  "; s="${s##+([[:space:]])}"; s="${s%%+([[:space:]])}"; echo "[$s]"
### heredoc
x=v; cat <<A
x=$x \$x $(echo sub) `echo bt` "q" 'q' \\ \a
	tab
A
cat <<'B'
x=$x $(no) \
B
cat <<-C
	stripped $x
		two
	C
cat <<A1; cat <<B1
one
A1
two
B1
cat <<< "here $x"; cat <<<$x; cat <<E | tr a-z A-Z
pipe me
E
echo after
### unicode
s="héllo wörld"; echo ${#s} ${s:1:4} ${s^^} "${s/ö/o}" ${s#h?}; for w in $s; do echo $w; done; printf '%s|%5s|%-5s|\n' é é é
### at-slices
set -- a b c d e; echo ${@:2} "${@:2:2}" ${@: -2} ${*:1:1} "${@:0:1}" >/dev/null; echo ${@:2} "${@:2:2}" ${@: -2}
echo ${#@} ${#*} ${@#a} ${@/b/X} ${@^^} "${@%e}"
### nested-quotes
a="x y"; echo "${a:-"$a"}" "$(echo "$a" "$(echo "in $a")")" "${a+"q $a"}" ${b-'single q'} "${b-'single q'}" "${b-\"esc\"}" "a${b:-}b"
### special-vars
false; echo $?; true; echo $? $#; echo ${#} ${?}; (exit 7); echo $?; echo "$-" | grep -c h; [[ $$ == $BASHPID ]] && echo same; ( [[ $$ != $BASHPID ]] && echo differ ); echo $LINENO
echo $LINENO; echo a b c >/dev/null; echo $_
