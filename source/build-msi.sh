#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
output="$(realpath -m -- "${1:-../helloworld_AliRida_Awad.msi}")"
stage="$(mktemp -d)"
trap 'rm -rf -- "$stage"' EXIT

clang++ --target=x86_64-pc-windows-msvc -std=c++17 -O2 -Wall -Wextra -Werror \
    -fno-stack-protector -c helloworld.cpp -o "$stage/helloworld.obj"
llvm-dlltool -m i386:x86-64 -d kernel32.def -l "$stage/kernel32.lib"
lld-link /machine:x64 /subsystem:console /entry:hello_start /nodefaultlib \
    "/out:$stage/helloworld.exe" "$stage/helloworld.obj" "$stage/kernel32.lib"
cp HelloWorld.wxs README.md user_guide.txt "$stage/"
cd -- "$stage"
set -x
wixl -a x64 -v -o "$output" HelloWorld.wxs
