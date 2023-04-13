#!/bin/sh
# build-rust.sh — cargo ndk + copy the .so where
# gradle expects it.
#
# cargo ndk cross-compiles for the Android ABI;
# the output lands in target/, this script moves
# it into app/src/main/jniLibs/<abi>/. The
# jniLibs dir is gitignored; CI runs this script
# before assembleDebug.
set -eu

ABI=arm64-v8a
OUT=app/src/main/jniLibs/$ABI

cargo ndk -t $ABI -o target/ndk build --release

mkdir -p "$OUT"
cp target/ndk/$ABI/release/libkrusty.so "$OUT/"
echo "copied to $OUT/libkrusty.so"
