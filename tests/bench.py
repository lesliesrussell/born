#!/usr/bin/env python3
# born-bw5
"""Times born against GNU bash. The figures on the site come from here.

Each task runs in a new process, the two shells taking turns. Prints the median and fails if the
shells don't print the same. Arguments choose tasks by name; REF_BASH names the bash to use.
"""
import os, shutil, subprocess, sys, tempfile, time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASH = os.environ.get('REF_BASH') or shutil.which('bash')
BORN = os.path.join(ROOT, 'build/born')
TASKS = {
    'start and exit': ':',
    'count to 300,000': 'for ((i=0;i<300000;i++)); do :; done',
    'fib 21, recursive': 'fib() { if (($1<2)); then r=$1; else fib $(($1-1)); local a=$r; fib $(($1-2)); ((r+=a)); fi; }; fib 21; echo $r',
    'append 100,000': 'a=(); for ((i=0;i<100000;i++)); do a+=($i); done; echo ${#a[@]}',
    'random updates': 'for ((i=0;i<20000;i++)); do ((a[(i*7919)%20000]+=1)); done; echo ${#a[@]}',
    'walk backwards': 'for ((i=0;i<20000;i++)); do a[i]=$i; done; for ((i=19999;i>=0;i--)); do ((s+=a[i])); done; echo $s',
    'fill from the top': 'for ((i=20000;i>0;i--)); do b[i]=$i; done; echo ${#b[@]}',
    'read 100,000 lines': 'n=0; while IFS= read -r l; do ((n++)); done < lines.txt; echo $n',
    'mapfile 100,000 lines': 'mapfile -t a < lines.txt; echo ${#a[@]}',
    'map of 20,000 keys': 'declare -A m; for ((i=0;i<20000;i++)); do m[key$i]=$i; done; for k in "${!m[@]}"; do ((s+=m[$k])); done; echo $s',
    'string edits': 'for ((i=0;i<50000;i++)); do s=path/to/file$i.txt; b=${s##*/}; b=${b%.txt}; u=${b/file/item}; done; echo $u',
    'case and glob match': 'n=0; for ((i=0;i<100000;i++)); do case x$i in *7) ((n++));; *99*) ((n+=2));; esac; done; echo $n',
    'regex match': 'n=0; for ((i=0;i<30000;i++)); do [[ item-$i =~ ^item-([0-9]+)5$ ]] && ((n++)); done; echo $n',
    '1,000 $(..)': 'for ((i=0;i<1000;i++)); do x=$(echo $i); done; echo $x',
    '300 programs': 'for ((i=0;i<300;i++)); do /usr/bin/true; done',
}


def once(shell, script, where):
    env = {'PATH': os.environ['PATH'], 'HOME': where, 'LANG': 'en_US.UTF-8'}
    start = time.perf_counter()
    r = subprocess.run([shell, '--norc', '-c', script], cwd=where, env=env, capture_output=True)
    return time.perf_counter() - start, (r.stdout, r.returncode)


def main():
    chosen = {n: s for n, s in TASKS.items() if not sys.argv[1:] or any(a in n for a in sys.argv[1:])}
    if not chosen:
        return 'no task has that name. There are: ' + ', '.join(TASKS)
    for shell in (BASH, BORN):
        if not shell or not os.access(shell, os.X_OK):
            return f'cannot run {shell or "bash"}: build born with `just build`, and name bash with REF_BASH'
    bad = 0
    with tempfile.TemporaryDirectory() as where:
        with open(where + '/lines.txt', 'w') as f:
            f.writelines(f'line number {i} with some words\n' for i in range(100000))
        for name, script in chosen.items():
            times, said = {BASH: [], BORN: []}, {}
            for n in range(26 if name == 'start and exit' else 8):
                for shell in (BASH, BORN):
                    t, said[shell] = once(shell, script, where)
                    if n:  # the first run only warms up
                        times[shell].append(t)
            bash, born = (sorted(times[s])[len(times[s]) // 2] * 1000 for s in (BASH, BORN))
            same = said[BASH] == said[BORN]
            bad += not same
            print(f'{name:24} born {born:7.1f} ms   bash {bash:7.1f} ms   {bash / born:5.2f}x{"" if same else "   OUTPUT DIFFERS"}', flush=True)
    return bad > 0


if __name__ == '__main__':
    sys.exit(main())
