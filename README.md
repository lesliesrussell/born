<!-- born-anb -->
# born

A bash-compatible shell written in Blood. No C, no parser generator, no
readline: about 9,000 lines of Blood calling libc directly.

```
just build                 # -> build/born
./build/born               # interactive
./build/born script.sh a b
./build/born -c 'echo $((6 * 7))'
just test                  # unit tests, then a comparison with GNU bash
```

Needs the Blood toolchain (0.0.23) and `just`. The comparison tests also need
bash 5 or later on `PATH` (or `REF_BASH=/path/to/bash`); they run every snippet under both shells and
require the same output and exit status.

## What works

- **Grammar**: pipelines, lists, `if`/`for`/`for ((`/`while`/`until`/`case`/`select`, functions, groups,
  subshells, coprocesses, `[[ ]]`, `(( ))`, `time`, here-documents and here-strings, aliases.
- **Expansion**: every `${..}` operator, arrays and associative arrays, namerefs, `$(..)`, `$((..))`,
  `<(..)`, braces, tildes, globs with `extglob`, `globstar`, `nullglob` and `dotglob`, `$'..'`.
- **Builtins**: `declare`, `read`, `printf` (with `-v` and `%(..)T`), `mapfile`, `getopts`, `trap`, `set`,
  `shopt`, `jobs`/`fg`/`bg`/`wait -n`, `pushd`/`popd` and the rest. `help` lists them.
- **Semantics**: `set -euo pipefail`, `ERR`/`DEBUG`/`RETURN`/`EXIT` traps, dynamic scoping, `PIPESTATUS`,
  `BASH_REMATCH`, `FUNCNAME`, exported functions.
- **Interactive**: line editing with emacs keys, history (`~/.born_history`, Ctrl-R, `!!`), completion of
  commands, files and variables, job control, prompt escapes. Startup file: `~/.bornrc`.

## What differs from bash

- **Only macOS on arm64 is supported.** Structure layouts, `open` flags and signal numbers are Darwin's.
- Values are UTF-8 text. Bytes that aren't valid UTF-8 are replaced when they pass through a variable,
  a command substitution or a file name. Data in pipes and files is never touched.
- Associative arrays keep insertion order; bash's order comes from its hash table.
- `declare -f` and `type` print a function as it was written, not reformatted.
- `fc`, `bind`, `complete` and `compopt` are accepted but do nothing. There is no vi editing mode.
- Not implemented: restricted mode, `/dev/tcp`, mail checking, and the `!!:s/a/b/` history modifiers.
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
| `src/edit.blood` | Prompt, line editor, history, completion |
| `src/main.blood` | Startup |
| `tests/cases/*.sh` | Snippets compared with bash; add one as `### name` followed by script |

`break`, `continue`, `return`, `exit` and fatal expansion errors travel as Blood failures (`fails { Ctl }`).
