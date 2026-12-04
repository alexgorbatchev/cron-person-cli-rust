default:
    @just --list

build:
    cargo build --release --bin cron-person
    mkdir -p bin
    cp target/release/cron-person bin/cron-person

test:
    cargo test --all-targets

lint:
    cargo clippy --all-targets -- -D warnings

fmt:
    cargo fmt --package cron-person-cli

fmt-check:
    cargo fmt --package cron-person-cli -- --check

coverage:
    mkdir -p .tmp
    cargo llvm-cov --all-targets --fail-under-lines 90 --json --output-path .tmp/coverage-final.json

check: fmt-check lint test coverage

run *args:
    cargo run --bin cron-person -- {{args}}

run-ai *args:
    AGENT=1 cargo run --bin cron-person -- {{args}}

# Remove ignored, reinstallable outputs and expired scratch files
clean:
    #!/bin/sh
    set -eu
    git config --no-includes --file .cleanup --list >/dev/null
    targets=$(git config --no-includes --file .cleanup --get-all clean.path) || test "$?" -eq 1
    printf '%s\n' "$targets" | while IFS= read -r target; do
        case "$target" in
            '') continue ;;
            /*|../*|*/../*|*/..|..|.|./*|*/./*) exit 1 ;;
            */) [ -d "$target" ] && [ ! -L "${target%/}" ] || continue ;;
            *) [ -f "$target" ] && [ ! -L "$target" ] || continue ;;
        esac
        git --literal-pathspecs clean -fdX -- "$target"
    done
    if [ -d .tmp ] && [ ! -L .tmp ] && git check-ignore -q -- .tmp/; then
        find .tmp -xdev -mindepth 1 -maxdepth 1 -type f -mtime +0 -ctime +0 \
            -exec git --literal-pathspecs clean -fX -- {} +
    fi
