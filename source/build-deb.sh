#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
output="${1:-../helloworld_AliRida_Awad.deb}"
if [[ "$(dpkg --print-architecture)" != amd64 || "$(gcc -dumpmachine)" != x86_64* ]]; then
    printf '%s\n' 'This lab builds an amd64 package. Use an x86-64 Linux host.' >&2
    exit 1
fi

stage="$(mktemp -d)"
trap 'rm -rf -- "$stage"' EXIT
umask 022
mkdir -p "$stage/DEBIAN" "$stage/usr/local/bin" "$stage/usr/share/doc/helloworld"
chmod 0755 "$stage"
gcc -std=c11 -O2 -Wall -Wextra -Werror helloworld.c -o "$stage/usr/local/bin/helloworld"
install -m 0644 control "$stage/DEBIAN/control"
install -m 0644 README.md user_guide.txt "$stage/usr/share/doc/helloworld/"
set -x
dpkg-deb -b --root-owner-group "$stage" "$output"
