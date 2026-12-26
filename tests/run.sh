#!/usr/bin/env bash
# born-anb
# Differential tests: every `### name` snippet in tests/cases runs under GNU bash and under born,
# each in its own empty directory. Stdout and exit status must match.
#   tests/run.sh [-v] [filter]        JOBS=n  REF_BASH=path  BORN=path
root=$(cd "$(dirname "$0")/.." && pwd)

one() { # shell script outfile workdir
  mkdir -p "$4"
  (cd "$4" && env -i PATH="$PATH" HOME="$4" TMPDIR="$tmp" LC_ALL=en_US.UTF-8 TERM=dumb \
    perl -e 'alarm 20; exec @ARGV' "$1" "$2" a1 'b 2' c3 </dev/null >"$3" 2>"$3.err")
  echo "status=$?" >>"$3"
}

if [[ $1 == --worker ]]; then
  s=$2 n=${2##*/} d=$tmp/run/${2##*/}
  mkdir -p "$d"
  # Both shells see the same path, so output that names it still matches.
  one "$ref" "$s" "$d/want" "$d/work"
  rm -rf "$d/work"
  one "$born" "$s" "$d/got" "$d/work"
  if cmp -s "$d/want" "$d/got"; then
    echo "$n" >>"$tmp/pass"
  else
    { echo "--- $n"; diff "$d/want" "$d/got" | head -"${LINES_MAX:-12}"; head -4 "$d/got.err" | sed 's/^/  stderr: /'; } >"$tmp/report/$n"
  fi
  exit 0
fi

export ref=${REF_BASH:-$(command -v bash)} born=${BORN:-$root/build/born}
if [[ $("$ref" -c 'echo ${BASH_VERSINFO[0]}') -lt 5 ]]; then
  echo "tests/run.sh: $ref is too old; set REF_BASH to bash 5 or later" >&2
  exit 2
fi
[[ -x $born ]] || { echo "tests/run.sh: $born: build it first" >&2; exit 2; }
[[ $1 == -v ]] && { verbose=1; shift; }
filter=$1
tmp=$(mktemp -d) || exit 1
export tmp
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/snip" "$tmp/run" "$tmp/report"
: >"$tmp/pass"
awk -v d="$tmp/snip" '
  FNR == 1 { b = FILENAME; sub(/.*\//, "", b); sub(/\.sh$/, "", b); if (f) close(f); f = "" }
  /^### / { if (f) close(f); n = substr($0, 5); gsub(/[^A-Za-z0-9_-]/, "-", n); f = d "/" b "." n; printf "" > f; next }
  f { print > f }' "$root"/tests/cases/*.sh
printf '%s\0' "$tmp"/snip/*"$filter"* | xargs -0 -n 1 -P "${JOBS:-6}" "$ref" "$0" --worker
pass=$(wc -l <"$tmp/pass" | tr -d ' ')
failed=("$tmp"/report/*)
[[ -e ${failed[0]} ]] || failed=()
[[ $verbose && ${#failed[@]} -gt 0 ]] && cat "${failed[@]}"
echo "$pass passed, ${#failed[@]} failed"
[[ ${#failed[@]} -gt 0 ]] && printf '  FAIL %s\n' "${failed[@]##*/}"
((${#failed[@]} == 0 && pass > 0))
