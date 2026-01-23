#!/bin/bash

set -o errexit
set -o nounset
set -o pipefail

CC=clang-cl-21
LD=lld-link-21

CRT="$HOME/Downloads/xwin-0.7.0-x86_64-unknown-linux-musl/.xwin-cache/splat/crt"
SDK="$HOME/Downloads/xwin-0.7.0-x86_64-unknown-linux-musl/.xwin-cache/splat/sdk"

rm -rf hello.o hello.exe

"${CC}" \
    -nologo \
    --target=x86_64-pc-windows-msvc \
    -vctoolsdir "${CRT}" \
    -winsdkdir "${SDK}" \
    -imsvc "${CRT}"/include \
    -imsvc "${CRT}"/include/ucrt \
    -imsvc "${CRT}"/include/shared \
    -imsvc "${CRT}"/include/um \
    -imsvc "${CRT}"/include/winrt \
    -o hello.o \
    -c \
    hello.cc

"${CC}" \
    -fuse-ld="${LD}" \
    -Xlinker /libpath:"${CRT}"/lib/x86_64 \
    -Xlinker /libpath:"${SDK}"/lib/um/x86_64 \
    -Xlinker /libpath:"${SDK}"/lib/ucrt/x86_64 \
    -o hello \
    hello.o

file hello.exe
