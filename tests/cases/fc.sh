# born-ule
### list
history -s 'echo one'; history -s 'echo two'; fc -l nosuch; echo $?; fc -z; echo $?; fc -e; echo $?
### none
fc -l; echo $?; fc -s; echo $?
