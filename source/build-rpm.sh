#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
output="$(realpath -m -- "${1:-../}")"
mkdir -p "$output"
work="$(mktemp -d)"
trap 'rm -rf -- "$work"' EXIT

mkdir -p "$work/SOURCES" "$work/helloworld-1.0"
gcc -std=c11 -O2 -Wall -Wextra -Werror helloworld.c -o "$work/helloworld-1.0/helloworld"
cp README.md user_guide.txt "$work/helloworld-1.0/"
tar -czf "$work/SOURCES/helloworld-1.0.tar.gz" -C "$work" helloworld-1.0
rpmbuild -bb --define "_tmppath $work" --define "_topdir $work" helloworld.spec
install -m 0644 "$work"/RPMS/x86_64/*.rpm "$output/helloworld_AliRida_Awad.x86_64.rpm"
