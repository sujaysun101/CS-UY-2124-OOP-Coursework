#!/usr/bin/env bash
set -u
CXX="${CXX:-g++}"
CXXFLAGS="${CXXFLAGS:--std=c++17 -Wall -Wextra}"
pass=0; fail=0
for dir in $(find . -maxdepth 2 -name '*.cpp' -exec dirname {} \; | sort -u); do
  out="$(mktemp -u)"
  if $CXX $CXXFLAGS "$dir"/*.cpp -o "$out" 2>/tmp/build-all-error.log; then echo "PASS $dir"; pass=$((pass+1)); rm -f "$out"; else echo "FAIL $dir"; fail=$((fail+1)); fi
done
echo "$pass passed, $fail failed"
test "$fail" -eq 0
