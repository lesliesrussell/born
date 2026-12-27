# born-anb
# Project task runner. Bare `just` lists recipes.

set shell := ["bash", "-euo", "pipefail", "-c"]

# List available recipes
[default]
[private]
default:
    @just --list --unsorted

# Build and start the shell (pass args through, e.g. `just run -c 'echo hi'`)
run *args: build
    ./build/born {{ args }}

# Build an optimised binary at build/born
build:
    mkdir -p build
    blood build -o build/born

# Run the unit tests, then compare born with GNU bash (e.g. `just test -v heredoc`)
test *args: build
    blood test
    tests/run.sh {{ args }}

# born-q7l
# Compare line editing and completion with GNU bash on a terminal (e.g. `just test-terminal vi`)
test-terminal *args: build
    python3 tests/terminal.py {{ args }}

# born-bw5
# Time born against GNU bash (pass names to choose, e.g. `just bench regex`)
bench *args: build
    python3 tests/bench.py {{ args }}

# Preview the site in docs/ at http://localhost:8000
site:
    python3 -m http.server --bind 127.0.0.1 --directory docs 8000

# Typecheck and lint
lint:
    blood check
    blood lint

# Everything that must pass before a merge
check: lint test test-terminal

# Remove the build output
clean:
    rm -rf build
