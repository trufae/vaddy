#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
. "$script_dir/checkout.sh"
root="$PWD/.tools/regex"
prefix="$root/prefix"

# Build only the missing libraries on Intel macOS with the runner's CMake.
checkout https://github.com/abseil/abseil-cpp 2065f4ded0558c6f89fee67c8e5228feb4eb960e "$root/abseil"
checkout https://github.com/google/re2 bacc11854a14cb9dc628f95a489c611a15268431 "$root/re2"

for source in abseil re2; do
    cmake -S "$root/$source" -B "$root/$source-build" \
        -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_STANDARD=17 -DBUILD_SHARED_LIBS=ON \
        -DCMAKE_PREFIX_PATH="$prefix" -DCMAKE_INSTALL_PREFIX="$prefix" \
        -DCMAKE_INSTALL_NAME_DIR="$prefix/lib"
    cmake --build "$root/$source-build" --parallel 4
    cmake --install "$root/$source-build"
done
