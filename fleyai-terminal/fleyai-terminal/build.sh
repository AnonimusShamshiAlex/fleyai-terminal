#!/usr/bin/env bash
# Builds Linux binary and (if mingw is installed) fley.exe for Windows.
set -e; cd "$(dirname "$0")"
g++ -std=c++17 -O2 -s src/fleyai.cpp -o fleyai
command -v x86_64-w64-mingw32-g++ >/dev/null && x86_64-w64-mingw32-g++ -std=c++17 -O2 -static -s src/fleyai.cpp -o fleyai.exe -lshell32
echo built
