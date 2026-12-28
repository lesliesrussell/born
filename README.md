<!-- born-anb -->
# born

A bash-compatible shell written in Blood. No C, no parser generator, no
readline: about 15,600 lines of Blood calling libc directly.

<!-- born-dgs -->
Install it with Homebrew, on a Mac with Apple silicon and macOS 15 or later:

```
brew install lesliesrussell/tap/born
born                       # a prompt; leave it with exit
```

Or build it yourself:

```
just build                 # -> build/born
./build/born               # interactive
./build/born script.sh a b
./build/born -c 'echo $((6 * 7))'
./build/born -i -c 'll'     # as a prompt would: ~/.bornrc, aliases, jobs
just test                  # unit tests, then a comparison with GNU bash
just test-terminal         # the same for line editing and completion
just bench                 # time born against GNU bash
just dist                  # pack build/born for a release
just site                  # preview the site in docs/
```

<!-- born-bw5 -->
The site in `docs/` has the [guide](docs/guide.html): setup, keys, completion, scripting and speed.

Building needs the Blood toolchain (0.0.23) and `just`. The comparison tests also need
bash 5 or later on `PATH` (or `REF_BASH=/path/to/bash`); they run every snippet under both shells and
require the same output and exit status. `just test-terminal` needs `python3` as well.

## What works

- **Grammar**: pipelines, lists, `if`/`for`/`for ((`/`while`/`until`/`case`/`select`, functions, groups,
  subshells, coprocesses, `[[ ]]`, `(( ))`, `time`, here-documents and here-strings, aliases.
- **Expansion**: every `${..}` operator, arrays and associative arrays, namerefs, `$(..)`, `$((..))`,
  `<(..)`, braces, tildes, globs with `extglob`, `globstar`, `nullglob` and `dotglob`, `$'..'`.
- **Builtins**: `declare`, `read`, `printf` (with `-v` and `%(..)T`), `mapfile`, `getopts`, `trap`, `set`,
  `shopt`, `jobs`/`fg`/`bg`/`wait -n`, `pushd`/`popd` and the rest. `help` lists them.
- **Semantics**: `set -euo pipefail`, `ERR`/`DEBUG`/`RETURN`/`EXIT` traps, dynamic scoping, `PIPESTATUS`,
  `BASH_REMATCH`, `FUNCNAME`, exported functions.
- **Interactive**: line editing with emacs keys or, after `set -o vi`, vi's (counts, operators and motions,
  `.`, `u`, `f`/`t`/`;`, `/` search, `v` to use `$EDITOR`), history (`~/.born_history`, Ctrl-R, `!!`, `fc`), completion of
  commands, files and variables, programmable completion (`complete`, `compgen`, `compopt`; the completion
  scripts of git, docker, cargo and others work), job control, prompt escapes.
<!-- born-62v -->
- **Startup files**: `~/.bornrc` at a prompt, also with `-i -c`; `~/.born_profile` first in a login shell; the file in
  `$BASH_ENV` for scripts and `-c`. bash's own files are left alone.
  With `--posix` none of these is read, only `$ENV` at a prompt.
- **POSIX mode**: `--posix`, `set -o posix`, `POSIXLY_CORRECT`, or a link to born named `sh`. At a prompt it reads the
  file in `$ENV` instead of `~/.bornrc`. As `sh`, it skips `$BASH_ENV` too.

## What differs from bash

- **Only macOS on arm64 is supported.** Structure layouts, `open` flags and signal numbers are Darwin's.
- Values are UTF-8 text. Bytes that aren't valid UTF-8 are replaced when they pass through a variable,
  a command substitution or a file name. Data in pipes and files is never touched.
- Associative arrays keep insertion order; bash's order comes from its hash table.
- `declare -f` and `type` print a function as it was written, not reformatted, and `jobs` shows commands the same way.
- An `INT` trap also runs when Ctrl-C ends a command, but not when Ctrl-C only clears the line being typed.
  With `set -e`, Ctrl-C at a plain command such as `sleep 5` leaves the shell running; bash exits.
<!-- born-wz3 -->
- Assigning to `PIPESTATUS` has no effect.
- In a script, a Ctrl-C that lands just as a program ends normally can be lost. Press it again.
- In `(set -m; ..)` at a prompt, Ctrl-C ends the whole subshell; bash goes on with its next command.
- A nested shell that was stopped and is sent to the background with `bg` stops again, and the outer shell keeps the
  terminal. In bash one of the two exits.
- After `coproc`, a name in quotes or from a variable, or one on a line of its own, is a syntax error. The array of a
  coprocess keeps its values after it ends, so its last output can still be read; bash removes it.
- Without a terminal, an `INT` signal sent while `born -i -c` is in `wait` ends it; bash goes on.
- A prompt without job control that gets a `HUP` signal passes it on to its jobs only; bash sends it to its whole process
  group, which can include the program that started it.
- When the editor that vi's `v` opens fails, the line stays for editing; bash drops it.
- `bind` is accepted but does nothing; `suspend` reports an error. `read -e` is plain `read`.
- `fc` is born's own. It takes bash's options (`-l`, `-n`, `-r`, `-e`, `-s old=new`), with these differences: the
  editor is `$FCEDIT`, `$VISUAL`, `$EDITOR` or `vi`; a number beyond the end of the history is an error; what you edited
  becomes one history entry; and nothing runs if the editor fails or the file is left empty. The
  history file keeps the `fc` line as well as the command it ran.
- Completion differs in small ways: after a line ending in a backslash it knows the whole command, `<(..)` is
  one word, `@` does not split words, a redirection's target completes as a file,
  candidates are listed without a pager, `complete` prints specifications in the order they were made, and
  `-o fullquote` has no effect.
- Not implemented: restricted mode, `/dev/tcp`, mail checking, `autocd`, `%1` as a command, `TMOUT`, `PS0`, `set -t`, undo and
  transpose in the line editor, and history modifiers such as `!!:s/a/b/` (`!!`, `!$`, `!*`, `!n`, `!text`,
  `!?text?`, `!!:2` and `^a^b^` work).
- `IFS` splits only on single-byte characters.
- In the C locale (`LC_ALL=C`) `${#x}` counts bytes, as in bash, but patterns, `${x:1:2}`, `read -n` and the like
  still go by characters.
- A command substitution held in a variable is not run when arithmetic evaluates that variable
  (`a='b[$(cmd)]'; ((a))` is an error). bash runs it.
  Likewise a subscript inside an argument of `declare`, `unset` and the like (`unset "m[$k]"`, and also `read`, `printf -v`, `[ -v ]`) takes only `$name`
  and `${name}`; bash expands, and runs, everything in it. A key with an unmatched quote is taken as it is.
- An `EXIT` trap set in `{ ..; } | cmd &` runs; in bash it doesn't.
- `~` always follows `HOME`. In Homebrew's bash on macOS, `HOME=/x; echo ~` still prints the old directory.
- A full `declare -p` lists variables that change by themselves, such as `RANDOM`, without a value; bash shows their
  value once a script has used them. `set` also lists `BORN_VERSION` and `COMP_WORDBREAKS`, and there is no
  `BASH_LOADABLES_PATH`.
- A seed such as `RANDOM=1` gives the numbers bash gives, but where an expansion edits the value, such as
  `${RANDOM:0:2}` or `${RANDOM/1/x}`, and in `local RANDOM`, bash draws one more number. The sequences then part.
- A script is read whole before it runs, so one that appends to itself does not see the addition.
- Processes that a `CHLD` trap starts itself don't set the trap off again.
- Setting an `EXIT` or signal trap uses descriptors 1020 and 1021.
- The wording of some error messages differs. Exit statuses should not.

## Layout

| File | Holds |
|---|---|
| `src/sys.blood` | Every libc symbol used, and wrappers for them |
| `src/ast.blood` | The syntax tree |
| `src/parse.blood` | The parser: one complete command at a time, straight from the text |
| `src/state.blood` | Variables, arrays, scopes and options |
| `src/arith.blood` | Arithmetic |
| `src/pattern.blood` | Pattern matching and pathname expansion |
| `src/expand.blood` | Word expansion |
| `src/exec.blood` | Running commands: redirections, pipelines, jobs, traps, `[[ ]]` |
| `src/builtins.blood` | Builtin commands |
| `src/edit.blood` | Prompt, line editor, history |
| `src/complete.blood` | Completion |
| `src/fc.blood` | `fc` |
| `src/vi.blood` | Vi keys |
| `src/main.blood` | Startup |
| `tests/run.sh` | The comparison with bash |
| `tests/terminal.py` | The comparison for line editing and completion |
| `tests/cases/*.sh` | Snippets compared with bash; add one as `### name` followed by script |

`break`, `continue`, `return`, `exit` and fatal expansion errors travel as Blood failures (`fails { Ctl }`).

<!-- born-j05 -->
## License

[MIT](LICENSE). The fonts in `docs/fonts` are under the SIL Open Font License; its text is next to them.
