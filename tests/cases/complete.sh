# born-q7l
### specs
complete -W 'a b' -F f -C 'cmd x' -G '*.c' -P pre -S suf -X '!*.o' -A signal -A function -abc -o nospace -o default t1; complete -p t1
complete -d -f -u -v -o filenames -o nosort -o bashdefault -o dirnames -o plusdirs -o noquote t2; complete -p t2
complete -F _x -D; complete -p -D; complete -E -W 'q'; complete -I -c; complete -p -E; complete -p -I
complete -p nosuch; echo $?; complete -r t1; complete -p t1; echo $?; complete -r nosuch; echo $?; complete -r; complete
### bad-specs
complete -A bogus x; echo $?; complete -o bogus x; echo $?; complete -Z x; echo $?; complete -W a; echo $?; compgen -A bogus; echo $?; complete -W; echo $?
### compopt
complete -d t; compopt -o nospace; echo $?; compopt -o nospace t; complete -p t; compopt +o nospace t; complete -p t; compopt t; compopt nosuch; echo $?
### words
HOME=/h; compgen -W 'apple apricot "ban ana" $HOME $(echo sub)' a; compgen -W 'apple "ban ana" $HOME $(echo sub two)'; compgen -W x y; echo $?; compgen -W 'a:b a:c' a:; IFS=:; compgen -W 'x y:z'
### words-open-quote
compgen -W "it's a b"; compgen -W 'a "b c'; echo $?
### filter
compgen -X 'a*' -W 'abc bcd'; compgen -X '!a*' -W 'abc bcd'; compgen -X '&*' -W 'abc bcd' b; compgen -P '<' -S '>' -W 'abc bcd' a
### function
f() { COMPREPLY=(one two "$1" "$2" "$3" "$COMP_CWORD"); }; compgen -F f o; compgen -F f; compgen -C 'echo hi; echo' w; compgen -F nosuch; echo $?
### actions
compgen -A shopt ext; compgen -A setopt no; compgen -A signal SIGT; compgen -k f; compgen -b ec; compgen -A enabled ec; enable -n echo; compgen -A disabled e; compgen -v BASH_VERS; export FOOBAR=1; compgen -e FOOB; alias zork=1; compgen -a zo; arr=(1); compgen -A arrayvar ar; g() { :; }; compgen -A function g; compgen -j; echo $?
### files
touch aa ab 'a c' .hid; mkdir ad; for o in '-f a' '-d a' '-G a*' '-o dirnames -W zz a' '-o plusdirs -W ac a' '-o filenames -f a' '-f' '-f ./a'; do compgen $o | sort; echo; done
### into-array
compgen -V out -W 'p q'; echo "${out[@]}" ${#out[@]}
### words-not-globbed
touch f1 f2; x='*'; compgen -W '$x'; compgen -W '*'; compgen -V 1x -W a; echo $?; compgen; echo $?; complete -W a t; compopt -onospace t; complete -p t; shopt -s nocasematch; compgen -X 'A*' -W 'ab cd'
### words-with-globs-in-commands
touch a1.txt a2.txt; f() { echo a*; }; compgen -W '$(echo a*.txt)'; compgen -W '$(ls *.txt) "q r" a*'; compgen -W '$(f)'; x='a*'; compgen -W '$x'; set -f; compgen -W '$(echo a*)'
### words-ifs-newline
IFS=$'\n'; x=$'a b\nc d'; compgen -W '$x'; compgen -W '$(printf "a b\nc d")'; compgen -W '"$x"'; compgen -W $'q "r s" t\nu  v'; IFS=:; compgen -W 'a b:$x:c'; unset IFS; compgen -W '"$(echo "a  b")" c'; compgen -W '$x "p  q"'
