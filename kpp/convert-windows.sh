#!/bin/bash
# The game's Windows conversion, on Linux, where run.sh's tools are (OpenTTD's CMake cross-configured with MinGW-w64):
# kpp/convert.sh's Windows half (with KPP_CONVERT_MARKS=1, the converter marking each #if group it keeps), which it then
# merges with Linux's into this branch's src/ and tests/. run.sh --windows --game: the check and the build of the IR
# of the Windows tree (windows-gnu, MinGW-w64's headers) must find no error. WORKDIR/windows/ then holds the tree (src/,
# CONVERSION.md, and its archive), OpenTTD's data files (data/: lang/, baseset/, ai/, game/ and regression/ from the
# Linux configuration's targets, which are the same files on every platform), OpenTTD's resources (ottdres.o, and
# WORKDIR/cmake-windows/generated/ottdres.rc, which convert.sh writes out) and its revision (revision.txt).
# usage: kpp/convert-windows.sh KPP WORKDIR
#   KPP, KPP_ROOT and KPP_CLANG as for run.sh; OPENTTD: OpenTTD's C++ at the commit kpp/upstream.txt names
#   (kpp/upstream.sh).
# Writes WORKDIR/summary.md, the run's results. The exit status is 0 only when every step passed.
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
# (OpenTTD's C++: OPENTTD, a checkout of the commit kpp/upstream.txt names, which kpp/convert.sh makes; this checkout
# has its kpp)
O=$(realpath "${OPENTTD:?OPENTTD names the C++ checkout of OpenTTD, which kpp/convert.sh makes}")
[ $# -eq 2 ] || { echo "usage: kpp/convert-windows.sh KPP WORKDIR"; exit 2; }
K=$(realpath "$1"); W=$(realpath -m "$2")
L=$W/logs
rows=()
failures=0
row() { rows+=("| $1 | $2 |"); echo "== $1: $2"; }
failed() { failures=$((failures + 1)); row "$1" "**failed**: $2"; }
summary() {
  {
    echo "### OpenTTD in kpp, Windows x86-64, the game: its conversion, on Linux"
    echo
    echo "OpenTTD ${REV:-?} ($(git -C "$O" rev-parse --short=10 HEAD)), $("$K" --version 2>&1 | head -n 1)"
    echo
    echo "| Step | Result |"
    echo "|---|---|"
    printf '%s\n' "${rows[@]}"
  } > "$W/summary.md"
}
finish() {
  summary
  if [ "$failures" -ne 0 ]; then
    echo "convert-windows.sh: $failures step(s) failed"
    exit 1
  fi
  echo "convert-windows.sh: ALL PASSED"
  exit 0
}
seconds() { local ms=$(( ($(date +%s%N) - $1) / 1000000 )); echo "$((ms / 1000)).$(( (ms % 1000) / 100 )) s"; }
errors() { if [ -f "$1" ]; then grep -c ': error: ' "$1"; else echo "no log"; fi; }

# 0. kpp: no older than the minimum this branch converts with no error.
mkdir -p "$L"
minimum=$(sed -n 's/^minimum[[:space:]]\{1,\}\([0-9][0-9.]*\)[[:space:]]*$/\1/p' "$HERE/kpp-version.txt")
have=$("$K" --version 2>/dev/null | head -n 1 | sed -n 's/^kpp \([0-9][0-9.]*\).*$/\1/p')
if [ -z "$have" ] || [ "$(printf '%s\n%s\n' "$minimum" "$have" | sort -V | head -n 1)" != "$minimum" ]; then
  failed "kpp" "kpp ${have:-without a version} is older than the $minimum kpp/kpp-version.txt asks for"
  finish
fi

# 1. The pipeline, for Windows.
start=$(date +%s%N)
bash "$HERE/run.sh" "$K" "$W" --windows --game 2>&1 | tee "$L/run.log"
status=${PIPESTATUS[0]}
REV=$(sed -n 's/^const std::string _openttd_revision = "\(.*\)";$/\1/p' "$W/cmake-windows/generated/rev.cpp" 2>/dev/null)
front=$(errors "$L/check-final.log"); codegen=$(errors "$L/codegen.log")
if [ "$status" -ne 0 ] || [ "$front" != 0 ] || [ "$codegen" != 0 ] || [ -z "$REV" ]; then
  failed "Conversion" "run.sh --windows --game exit $status (logs/run.log); errors: the check $front, the build of the IR $codegen \
(logs/check-final.log, logs/codegen.log); revision '${REV}'"
  finish
fi
converted=$(grep -m 1 '^convert: ' "$L/run.log")
row "Conversion" "the converter wrote $(echo "$converted" | sed -n 's/.*Files written: \([0-9]*\).*/\1/p') kpp files in \
$(echo "$converted" | sed -n 's/^convert: exit 0, \([0-9.]*\) s.*/\1/p') s; the check and the build of the IR for windows-gnu find \
no error ($(errors "$L/check-raw.log") before the fix passes); $(seconds $start) in all"

# 2. OpenTTD's data files, from the Linux configuration's targets (which build its host tool strgen): the same files
#    on every platform.
start=$(date +%s%N)
ninja -C "$W/cmake" language_files baseset_files ai_compat_files gs_compat_files regression_files > "$L/data-files.log" 2>&1
status=$?
if [ "$status" -ne 0 ]; then
  failed "Data files" "ninja exit $status (logs/data-files.log)"
  finish
fi
D=$W/windows
rm -rf "$D"; mkdir -p "$D/data"
cp -r "$W/out/src" "$D/src"
cp "$W/out/CONVERSION.md" "$D/"
for d in lang baseset ai game regression; do cp -r "$W/cmake/$d" "$D/data/"; done
echo "$REV" > "$D/revision.txt"
echo game > "$D/what.txt"
# (and OpenTTD's resources, which its Windows builds link in: generated/ottdres.rc as its Windows configuration
# compiles it, MinGW-w64's windres, a COFF object; the program's icon, manifest (DPI awareness), version and dialog
# boxes, OpenTTD's crash and command line help dialogs)
res=$W/cmake-windows/CMakeFiles/openttd_lib.dir/generated/ottdres.rc.res
ninja -C "$W/cmake-windows" "${res#"$W/cmake-windows/"}" > "$L/resources.log" 2>&1 && cp "$res" "$D/ottdres.o" || {
  failed "Data files" "OpenTTD's resources, generated/ottdres.rc: ninja exit $? (logs/resources.log)"
  finish
}
tar -C "$W/out" -cJf "$D/openttd-$REV-kpp-source-windows.tar.xz" --transform "s,^,openttd-$REV-kpp-windows/," src CONVERSION.md
row "Data files" "OpenTTD's languages, base set, script and regression files, and its resources ($(seconds $start)); the tree and its archive in windows/"
finish
