#!/bin/bash
# The kpp branch's code from OpenTTD's C++ (kovarex, 2026-12-06: "Just convert it to kpp in the kpp branch, replace the
# cpp/hpp files by kpp and have build.kpp there. I want to do checkout, and build it"): src/ (OpenTTD's game in kpp,
# Windows', Linux's and macOS's conversions in one tree), tests/ (its unit tests), bin/lang/ and bin/baseset/ (its
# data files) and os/windows/ottdres.rc (its Windows resources), written over this checkout's.
# usage: kpp/convert.sh KPP WORKDIR MACOS
#   KPP      a kpp binary at compiler/build/kpp of a kovarex/kpp checkout, as run.sh takes it (KPP_ROOT, KPP_CLANG too)
#   WORKDIR  OpenTTD's C++ at the commit kpp/upstream.txt names (WORKDIR/openttd, kpp/upstream.sh's: that commit alone,
#            so that OpenTTD's version is its date and hash), each platform's conversion (WORKDIR/windows,
#            WORKDIR/linux) and their merge
#   MACOS    macOS's conversion, which needs a Mac (Apple's headers): the out/ folder (src/, CONVERSION.md) of
#            `KPP_CONVERT_MARKS=1 kpp/run.sh KPP DIR --macos --game` on a Mac with Apple silicon, by the same kpp's
#            release for macOS (.github/workflows/kpp-convert-macos.yml runs it on GitHub's Mac, started by hand, and
#            pushes that folder to a branch, whose checkout is this)
# 1. Each platform's conversion of the game, its #if groups marked (KPP_CONVERT_MARKS=1): Windows' by
#    convert-windows.sh (run.sh --windows --game, and the data files and the resources from OpenTTD's Windows
#    configuration), Linux's by run.sh --game, macOS's given.
# 2. macOS's conversion as the others have the code the three share (kpp/tools/macos-shared-code.py: OpenTTD's
#    macOS-only names of its own types and functions, the SDK's byte order macros, declarations of macos.mm's
#    functions), with this checkout's kpp/added and kpp/added-game, as run.sh copies them into Linux's.
# 3. kpp --convert-merge-platform makes the three one: Linux's and macOS's first (OpenTTD's POSIX code, which they
#    share), then those two with Windows': each #if group whose platforms differ chosen by config::platform
#    (`if constexpr`, `when`), a file of one platform alone `requires config::platform == Platform::X;` (of two,
#    `... == Platform::Linux || config::platform == Platform::Mac;`), each platform's C imports in a file of its own;
#    the tree merged with itself (kpp --convert-merge) then drops the marks.
# 4. The tree replaces src/, its unit tests (src/tests/) tests/, which the game's build leaves out; the third-party
#    code keeps its licence files. The data files replace bin/lang/ and bin/baseset/; the resources,
#    generated/ottdres.rc, are written out (windows.h's names as their values: llvm-rc, which kpp compiles them with,
#    reads no MinGW-w64 header) as os/windows/ottdres.rc, beside the icon and the manifest it names.
# Needs what run.sh --game and run.sh --windows --game need (README.md), on Linux.
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
R=$(dirname "$HERE")
[ $# -eq 3 ] || { echo "usage: kpp/convert.sh KPP WORKDIR MACOS"; exit 2; }
K=$(realpath "$1"); W=$(realpath -m "$2"); M=$(realpath "$3")
[ -d "$M/src" ] && [ -f "$M/CONVERSION.md" ] || { echo "kpp/convert.sh: $M is no macOS conversion (src/, CONVERSION.md)"; exit 2; }
grep -rlq 'kpp:if ' "$M/src" || { echo "kpp/convert.sh: $M/src has no #if marks (KPP_CONVERT_MARKS=1)"; exit 2; }
mkdir -p "$W"
U=$(cat "$HERE/upstream.txt")
O=$W/openttd
bash "$HERE/upstream.sh" "$R" "$O"
REV=$(TZ=UTC0 git -C "$O" show -s --date=format-local:%Y%m%d --format=%cd HEAD)-kpp-g${U:0:10}

export OPENTTD=$O KPP_CONVERT_MARKS=1
bash "$HERE/convert-windows.sh" "$K" "$W/windows"
bash "$HERE/run.sh" "$K" "$W/linux" --game

rm -rf "$W/macos" "$W/posix" "$W/merged" "$W/one"
mkdir -p "$W/macos"
cp -r "$M/src" "$W/macos/src"
python3 -I "$HERE/tools/macos-shared-code.py" "$W/macos/src"
for a in added added-game; do cp -r "$HERE/$a/src/." "$W/macos/src/"; done
"$K" --convert-merge-platform "$W/linux/out/src" "$W/macos/src" "$W/posix/src" Linux Mac
"$K" --convert-merge-platform "$W/windows/out/src" "$W/posix/src" "$W/merged/src" Windows Linux,Mac
"$K" --convert-merge "$W/merged/src" "$W/merged/src" "$W/one/src" > "$W/one.log"
rm -f "$W/one/src/CONVERSION.md"
if grep -rlq 'kpp:if \|kpp:endif ' "$W/one/src"; then echo "kpp/convert.sh: #if marks left in $W/one/src"; exit 1; fi
if ! grep -q "_openttd_revision = \"$REV\";" "$W/one/src/rev.kpp" || ! grep -q '_openttd_revision_tagged = 0;' "$W/one/src/rev.kpp"; then
  echo "kpp/convert.sh: rev.kpp's version is not $REV, untagged"; exit 1
fi

rm -rf "$R/src" "$R/tests"
mv "$W/one/src/tests" "$R/tests"
mv "$W/one/src" "$R/src"
(cd "$O/src/3rdparty" && find . -type f ! -name '*.cpp' ! -name '*.h' ! -name '*.hpp' ! -name '*.c' ! -name 'CMakeLists.txt') |
  while read -r f; do
    [ ! -d "$R/src/3rdparty/$(dirname "$f")" ] || cp "$O/src/3rdparty/$f" "$R/src/3rdparty/$f"
  done
cp "$W/windows/out/CONVERSION.md" "$HERE/CONVERSION-windows.md"
cp "$W/linux/out/CONVERSION.md" "$HERE/CONVERSION-linux.md"
cp "$M/CONVERSION.md" "$HERE/CONVERSION-macos.md"

for d in lang baseset; do rm -rf "${R:?}/bin/$d"; cp -r "$W/windows/windows/data/$d" "$R/bin/$d"; done

rc=$W/windows/cmake-windows/generated/ottdres.rc
sed -e 's|"[^"]*/os/windows/openttd\.ico"|"openttd.ico"|; s|"[^"]*/os/windows/openttd\.manifest"|"openttd.manifest"|' \
  -e 's/VALUE "LegalCopyright", "/VALUE "LegalCopyright", L"/' "$rc" > "$W/ottdres.rc"
{
  echo "// OpenTTD's resources: src/os/windows/ottdres.rc.in as its Windows build configures it, windows.h's names written"
  echo "// out (kpp/convert.sh; llvm-rc reads no MinGW-w64 header)."
  clang -E -P -x c -DRC_INVOKED --target=x86_64-w64-mingw32 -I/usr/share/mingw-w64/include "$W/ottdres.rc" | awk 'f || /^LANGUAGE /{f=1; print}'
} > "$R/os/windows/ottdres.rc"
echo "kpp/convert.sh: src/ $(find "$R/src" -name '*.kpp' | wc -l) files, tests/ $(find "$R/tests" -name '*.kpp' | wc -l)," \
  "bin/lang/ $(ls "$R/bin/lang" | wc -l), bin/baseset/ $(ls "$R/bin/baseset" | wc -l), os/windows/ottdres.rc"
