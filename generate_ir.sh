#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
output_dir="$root_dir/generated-ir"

mkdir -p "$output_dir"

for source_file in "$root_dir"/exercises/*.cpp; do
    name="$(basename "$source_file" .cpp)"

    clang++ -std=c++17 -S -emit-llvm -O0 "$source_file" -o "$output_dir/${name}.O0.ll"
    clang++ -std=c++17 -S -emit-llvm -O2 "$source_file" -o "$output_dir/${name}.O2.ll"
done

printf 'Generated LLVM IR in %s\n' "$output_dir"
