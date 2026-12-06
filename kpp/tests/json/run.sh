#!/bin/bash
# The kpp port of nlohmann json (kpp/ported/src/3rdparty/nlohmann/json.kpp) against nlohmann json itself: check.cpp,
# built with OpenTTD's src/3rdparty/nlohmann/json.hpp, and check.kpp, the same calls in kpp built with the port, must
# print the same, byte for byte: OpenTTD's calls, then 20,000 doubles from random bits, 5,000 decimals, 5,000 floats,
# 4,000 integers, 3,000 strings of random bytes (UTF-8 or not), 6,000 documents with random edits (parse errors and
# their positions) and 400 random documents, from one xorshift sequence.
# usage: kpp/tests/json/run.sh KPP WORKDIR   (needs clang++; OPENTTD, OpenTTD's C++, as run.sh)
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
P=$(dirname "$(dirname "$HERE")")
O=$(realpath "${OPENTTD:?OPENTTD names the C++ checkout of OpenTTD, which kpp/upstream.sh makes}")
K=$(realpath "$1"); W=$(realpath -m "$2")
mkdir -p "$W"
clang++ -std=c++20 -O1 -I "$O/src/3rdparty" "$HERE/check.cpp" -o "$W/check-cpp"
"$K" --quiet --exe "$W/check-kpp" "$P/ported/src/3rdparty/nlohmann/json.kpp" "$HERE/check.kpp"
"$W/check-cpp" > "$W/check-cpp.txt"
"$W/check-kpp" > "$W/check-kpp.txt"
if ! cmp -s "$W/check-cpp.txt" "$W/check-kpp.txt"; then
  echo "json: the port's output differs from nlohmann's ($W/check-cpp.txt, $W/check-kpp.txt):"
  diff "$W/check-cpp.txt" "$W/check-kpp.txt" | head -20
  exit 1
fi
echo "json: the port's output is nlohmann's, $(wc -l < "$W/check-cpp.txt") lines"
