#!/bin/bash
# OpenTTD in kpp for Windows x86-64, tested and packaged: what .github/workflows/kpp.yml's two Windows jobs run, and
# what runs by hand the same way. The tree is converted on Linux, where run.sh's tools are (OpenTTD's CMake
# cross-configured with MinGW-w64), and built and tested on Windows by kpp's Windows release.
#   kpp/ci-windows.sh tree KPP WORKDIR
#     On Linux. run.sh --windows: the check and the build of the IR of the Windows tree (windows-gnu, MinGW-w64's
#     headers) must find no error. WORKDIR/windows/ then holds what the build takes: the tree (src/, CONVERSION.md, and
#     its archive), OpenTTD's data files (data/: lang/, baseset/, ai/, game/ and regression/ from the Linux
#     configuration's targets, which are the same files on every platform) and OpenTTD's revision (revision.txt).
#     KPP, KPP_ROOT and KPP_CLANG as for run.sh.
#   kpp/ci-windows.sh build KPP WORKDIR TREE LIBRARIES
#     On Windows, in Git Bash. KPP: kpp.exe of kpp's Windows release, which builds with its bundled toolchain
#     (llvm-mingw, windows-gnu). TREE: the tree job's WORKDIR/windows. LIBRARIES: a MinGW-w64 prefix with zlib,
#     liblzma and libpng (include/ and lib/, as MSYS2's CLANG64 packages lay them out), which the programs link
#     statically. kpp builds OpenTTD's unit tests and the dedicated server in debug and in release; the unit tests must
#     all pass, and OpenTTD's four regression tests (cmake/scripts/Regression.cmake, as its CI runs them) with both
#     servers; the release server is packaged as OpenTTD packages its Windows build, a flat zip. OPENGFX as for ci.sh.
# Writes WORKDIR/summary.md, the run's results (the workflow shows it), and for build WORKDIR/package/: the zip, the
# tree's archive and the release notes' line (notes-windows.md). The exit status is 0 only when every step passed.
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
O=$(dirname "$HERE")
usage() { echo "usage: kpp/ci-windows.sh tree KPP WORKDIR | build KPP WORKDIR TREE LIBRARIES"; exit 2; }
[ $# -ge 3 ] || usage
MODE=$1
# (paths as Windows and Git Bash both read them, D:/a/..., where Git Bash's cygpath is: kpp.exe and cmake take them)
mixed() { if command -v cygpath > /dev/null; then cygpath -m "$1"; else echo "$1"; fi; }
K=$(mixed "$(realpath "$2")"); W=$(mixed "$(realpath -m "$3")")
case $MODE in
  tree) [ $# -eq 3 ] || usage ;;
  build) [ $# -eq 5 ] || usage; X=$(mixed "$(realpath "$4")"); LIBRARIES=$(mixed "$(realpath "$5")") ;;
  *) usage ;;
esac
L=$W/logs
rows=()
failures=0
row() { rows+=("| $1 | $2 |"); echo "== $1: $2"; }
failed() { failures=$((failures + 1)); row "$1" "**failed**: $2"; }
summary() {
  {
    echo "### OpenTTD in kpp, Windows x86-64: $([ "$MODE" = tree ] && echo "the tree, converted on Linux" || echo "built and tested on Windows")"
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
    echo "ci-windows.sh $MODE: $failures step(s) failed"
    exit 1
  fi
  echo "ci-windows.sh $MODE: ALL PASSED"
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

if [ "$MODE" = tree ]; then
  # 1. The pipeline, for Windows.
  start=$(date +%s%N)
  bash "$HERE/run.sh" "$K" "$W" --windows 2>&1 | tee "$L/run.log"
  status=${PIPESTATUS[0]}
  REV=$(sed -n 's/^const std::string _openttd_revision = "\(.*\)";$/\1/p' "$W/cmake-windows/generated/rev.cpp" 2>/dev/null)
  front=$(errors "$L/check-final.log"); codegen=$(errors "$L/codegen.log")
  if [ "$status" -ne 0 ] || [ "$front" != 0 ] || [ "$codegen" != 0 ] || [ -z "$REV" ]; then
    failed "Conversion" "run.sh --windows exit $status (logs/run.log); errors: the check $front, the build of the IR $codegen \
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
  tar -C "$W/out" -cJf "$D/openttd-$REV-kpp-source-windows.tar.xz" --transform "s,^,openttd-$REV-kpp-windows/," src CONVERSION.md
  row "Data files" "OpenTTD's languages, base set, script and regression files ($(seconds $start)); the tree and its archive in windows/"
  finish
fi

# The build, on Windows.
T=$X/src
REV=$(cat "$X/revision.txt")
[ -n "$REV" ] || { failed "Tree" "$X/revision.txt names no revision"; finish; }

# 1. The libraries: their headers alone in cinclude/ (beside them in the prefix are MinGW-w64's own, which the bundled
#    toolchain has), and their static libraries; and the Windows libraries OpenTTD's CMake links (ws2_32 ... bcrypt),
#    with gdi32, which MSVC links by default and the font cache's GDI calls need.
C=$W/cinclude
rm -rf "$C"; mkdir -p "$C"
if ! cp -r "$LIBRARIES/include/zlib.h" "$LIBRARIES/include/zconf.h" "$LIBRARIES/include/lzma.h" "$LIBRARIES/include/lzma" \
     "$LIBRARIES/include/png.h" "$LIBRARIES/include/pngconf.h" "$LIBRARIES/include/pnglibconf.h" "$C/"; then
  failed "Libraries" "$LIBRARIES/include lacks zlib's, liblzma's or libpng's headers"
  finish
fi
LIBS=(--cinclude "$C")
for library in libz.a liblzma.a libpng16.a; do
  [ -f "$LIBRARIES/lib/$library" ] || { failed "Libraries" "no $LIBRARIES/lib/$library"; finish; }
  LIBS+=(--lib "$LIBRARIES/lib/$library")
done
for library in ws2_32 winmm imm32 usp10 psapi winhttp bcrypt gdi32; do LIBS+=(--lib "-l$library"); done
# (MSYS2's libpng16.a calls msvcrt's _setjmp through its import, __imp__setjmp, which the UCRT's import libraries of
# kpp's bundled toolchain have not: "undefined symbol: __declspec(dllimport) _setjmp" (png.o, pngerror.o). The UCRT's
# x64 setjmp is __intrinsic_setjmpex, which MinGW-w64's setjmp.h calls _setjmp in a UCRT build, with the same two
# arguments, the buffer and the frame longjmp unwinds to; lld-link's /alternatename gives its import for the missing one.)
LIBS+=(--lib "-Wl,--Xlink=-alternatename:__imp__setjmp=__imp___intrinsic_setjmpex")
row "Libraries" "zlib, liblzma and libpng from $LIBRARIES, static; libpng's _setjmp the UCRT's __intrinsic_setjmpex"

# 2. The builds: the server is the tree without src/tests/, the unit tests the tree without os/windows/win32_main.kpp
#    (C++'s openttd_test has no OpenTTD main). The bundled toolchain and windows-gnu are kpp.exe's defaults where it has
#    one; named, a runner's Visual Studio never builds them instead.
NOTESTS=()
for f in "$T"/tests/*.kpp; do NOTESTS+=(--exclude "$f"); done
build() {
  local name=$1 label=$2; shift 2
  local start=$(date +%s%N)
  "$K" --toolchain bundled --target windows-gnu --errors 0 "$@" "${LIBS[@]}" "$T" > "$L/build-$name.log" 2>&1
  local status=$?
  if [ "$status" -ne 0 ]; then
    failed "Build: $label" "kpp exit $status, $(errors "$L/build-$name.log") errors (logs/build-$name.log)"
    echo "-- logs/build-$name.log, its last 40 lines:"
    tail -n 40 "$L/build-$name.log"
    return 1
  fi
  row "Build: $label" "$(seconds $start)"
}
rm -rf "$W/bin"; mkdir -p "$W/bin/debug" "$W/bin/release" "$W/bin/tests"
build server-debug "the server, debug" --exe "$W/bin/debug/openttd.exe" "${NOTESTS[@]}" || finish
build server-release "the server, release" --release --exe "$W/bin/release/openttd.exe" "${NOTESTS[@]}" || finish
build unit-tests "the unit tests" --tests --exe "$W/bin/tests/openttd_test.exe" --exclude "$T/os/windows/win32_main.kpp" || finish
# (each run under a timeout: a Windows program that waits on a dialog box would hold the job until its own timeout)
for mode in debug release; do
  timeout 300 "$W/bin/$mode/openttd.exe" -h > "$L/help-$mode.txt" 2>&1
  status=$?
  if [ "$status" -ne 0 ]; then
    failed "Server, $mode" "openttd -h exit $status (logs/help-$mode.txt)"
    finish
  fi
done

# 3. The tests.
start=$(date +%s%N)
(cd "$W/bin/tests" && timeout 1800 ./openttd_test.exe) > "$L/unit-tests.log" 2>&1
status=$?
units=$(tail -n 1 "$L/unit-tests.log" | tr -d '\r')
if [ "$status" -ne 0 ]; then
  failed "Unit tests" "exit $status: $units (logs/unit-tests.log)"
else
  row "Unit tests" "$units ($(seconds $start))"
fi

# (the servers run where OpenTTD's CI runs them, in a folder with its data files, the tree job's: OpenTTD finds lang/,
# baseset/, ai/ and game/ beside its binary, and Regression.cmake's -c regression/regression.cfg makes regression/ the
# working folder; OpenGFX goes into baseset/ there)
regression=0
if [ -z "${OPENGFX:-}" ]; then
  row "Regression tests" "not run: no OpenGFX (OPENGFX)"
else
  ls "$OPENGFX"/*.tar > /dev/null 2>&1 || { failed "Regression tests" "OPENGFX ($OPENGFX) has no OpenGFX .tar"; finish; }
  R=$W/run
  rm -rf "$R"; cp -r "$X/data" "$R"
  cp "$OPENGFX"/*.tar "$R/baseset/"
  for mode in debug release; do
    passed=(); broken=()
    start=$(date +%s%N)
    cp "$W/bin/$mode/openttd.exe" "$R/openttd-kpp-$mode.exe"
    for t in regression:ai stationlist:ai gs:game gs_compat:game; do
      test=${t%%:*}; folder=${t#*:}
      (cd "$R" && timeout 1800 cmake -DOPENTTD_EXECUTABLE="$R/openttd-kpp-$mode.exe" -DEDITBIN_EXECUTABLE= \
        -DREGRESSION_TEST=$test -DSCRIPT_FOLDER=$folder -P "$(mixed "$O")/cmake/scripts/Regression.cmake") \
        > "$L/regression-$mode-$test.log" 2>&1
      if [ $? -eq 0 ]; then
        passed+=("$test")
      else
        broken+=("$test")
        echo "-- logs/regression-$mode-$test.log, its first 20 lines:"
        head -n 20 "$L/regression-$mode-$test.log"
      fi
    done
    if [ ${#broken[@]} -ne 0 ]; then
      failed "Regression tests, $mode" "${broken[*]} (logs/regression-$mode-*.log); passed: ${passed[*]:-none}"
    else
      row "Regression tests, $mode" "${#passed[@]} of 4 passed: ${passed[*]} ($(seconds $start))"
    fi
  done
  regression=1
fi
[ "$failures" -eq 0 ] || finish
[ "$regression" -eq 1 ] || { row "Package" "not made: the regression tests did not run"; finish; }

# 4. The package: the release server where OpenTTD's Windows zip puts its binary, with its data files (the scripts'
#    compatibility files, not the regression tests'), its docs and kpp.txt; and the tree's archive beside it.
version=$("$K" --version | head -n 1 | tr -d '\r')
P=$W/package
NAME=openttd-$REV-windows-x86_64-dedicated
rm -rf "$P"; mkdir -p "$P/$NAME/ai" "$P/$NAME/game" "$P/$NAME/docs"
cp "$W/bin/release/openttd.exe" "$P/$NAME/"
cp -r "$X/data/lang" "$X/data/baseset" "$O/bin/scripts" "$P/$NAME/"
cp "$X/data/ai"/*.nut "$P/$NAME/ai/"
cp "$X/data/game"/*.nut "$P/$NAME/game/"
for f in COPYING.md README.md CREDITS.md CONTRIBUTING.md changelog.md known-bugs.md; do cp "$O/$f" "$P/$NAME/"; done
for f in admin_network.md debugging_desyncs.md desync.md directory_structure.md eints.md fonts.md game_coordinator.md \
  linkgraph.md logging_and_performance_metrics.md multiplayer.md savegame_format.md symbol_server.md obg_format.txt \
  obm_format.txt obs_format.txt; do cp "$O/docs/$f" "$P/$NAME/docs/"; done
cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: its dedicated server for Windows x86-64, built by $version
from OpenTTD's C++ converted to kpp (https://github.com/kovarex/kpp), by the pipeline of
https://github.com/kovarex/OpenTTD/tree/kpp/kpp at $(git -C "$O" rev-parse HEAD).

Run it as OpenTTD: openttd.exe -D starts a dedicated server, in the console it was started from. It needs a
graphics set, as OpenTTD does: OpenGFX (https://www.openttd.org/downloads/opengfx-releases/latest), unpacked
into baseset\ or Documents\OpenTTD\baseset\. zlib, liblzma and libpng are linked into it; it needs Windows 10
or later (the Universal C Runtime).

Tested before it was packaged: OpenTTD's unit tests ($units) and its four regression tests, with this
build and with a debug build of the same tree. openttd-$REV-kpp-source-windows.tar.xz, beside this package
in its release, is the kpp code it was built from.

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
(cd "$P" && 7z a -tzip -mx=9 "$NAME.zip" "$NAME") > "$L/package.log" 2>&1
status=$?
if [ "$status" -ne 0 ]; then
  failed "Package" "7z exit $status (logs/package.log)"
  finish
fi
cp "$X/openttd-$REV-kpp-source-windows.tar.xz" "$P/"
kpp_version=$(echo "$version" | sed -n 's/^kpp \([^,]*\), commit .*$/\1/p')
cat > "$P/notes-windows.md" <<EOF
- \`$NAME.zip\`: the server for Windows x86-64, built by kpp $kpp_version for windows-gnu (its bundled llvm-mingw), laid out as OpenTTD's Windows zip (\`openttd.exe -D\`), zlib, liblzma and libpng linked in; tested with OpenTTD's unit tests ($units) and its four regression tests, with this build and with a debug build. \`openttd-$REV-kpp-source-windows.tar.xz\`: the kpp code it was built from, OpenTTD's Windows sources converted.
EOF
row "Package" "$NAME.zip ($(du -h "$P/$NAME.zip" | cut -f1)), openttd-$REV-kpp-source-windows.tar.xz ($(du -h "$P/openttd-$REV-kpp-source-windows.tar.xz" | cut -f1))"
finish
