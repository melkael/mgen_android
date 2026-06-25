#!/data/data/com.termux/files/usr/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$SCRIPT_DIR"

if [ ! -d ../protolib/include ]; then
    git -C .. submodule update --init --recursive
fi

jobs=1
if command -v nproc >/dev/null 2>&1; then
    jobs=$(nproc)
fi

make -f Makefile.termux -j"$jobs" "$@"
make -f Makefile.termux "$@" install
