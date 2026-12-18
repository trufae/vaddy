#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
. "$script_dir/toolchain.env"
. "$script_dir/checkout.sh"
destination=${1:-.tools/cfabric}

checkout "$CFABRIC_REPOSITORY" "$CFABRIC_REVISION" "$destination"
checkout "$V_REPOSITORY" "$CFABRIC_VLIB_REVISION" "$destination/v"
make -C "$destination" -j4 CC="${CC:-clang}" FRONTENDS="c v" LEGACY_MICRO=0 cfabric
"$destination/cfabric" --version
