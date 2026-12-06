#!/bin/bash
# OpenTTD in kpp for Windows x86-64, tested and packaged: what .github/workflows/kpp.yml's two Windows jobs run, and
# what runs by hand the same way. The tree is converted on Linux, where run.sh's tools are (OpenTTD's CMake
# cross-configured with MinGW-w64), and built and tested on Windows by kpp's Windows release.
#   kpp/ci-windows.sh tree KPP WORKDIR [--game]
#     On Linux. run.sh --windows [--game]: the check and the build of the IR of the Windows tree (windows-gnu,
#     MinGW-w64's headers) must find no error. WORKDIR/windows/ then holds what the build takes: the tree (src/,
#     CONVERSION.md, and its archive), OpenTTD's data files (data/: lang/, baseset/, ai/, game/ and regression/ from the
#     Linux configuration's targets, which are the same files on every platform), OpenTTD's revision (revision.txt) and
#     what the tree is (what.txt: game, or server). KPP, KPP_ROOT and KPP_CLANG as for run.sh.
#   kpp/ci-windows.sh build KPP WORKDIR TREE LIBRARIES
#     On Windows, in Git Bash. KPP: kpp.exe of kpp's Windows release, which builds with its bundled toolchain
#     (llvm-mingw, windows-gnu). TREE: the tree job's WORKDIR/windows. LIBRARIES: an MSYS2 CLANG64 prefix with zlib,
#     liblzma and libpng (include/ and lib/), which the programs link statically. kpp builds OpenTTD's unit tests and
#     the tree's program (the game, a Windows program as OpenTTD's is: no console; or the dedicated server) in debug and
#     in release; the unit tests must all pass, and OpenTTD's four regression tests (cmake/scripts/Regression.cmake, as
#     its CI runs them) with both builds. The game's builds must then show the first view of a new game as OpenTTD's
#     C++ build of the same commit does, byte for byte: built as OpenTTD's MinGW CI builds it, by REFERENCE's gcc, lld,
#     CMake and Ninja with REFERENCE's zlib, liblzma and libpng (REFERENCE: an MSYS2 UCRT64 prefix; CLANG64's clang 23
#     with libc++ does not build OpenTTD's fmt, whose format.h calls free unseen). The release build is packaged as
#     OpenTTD packages its Windows build, a flat zip. OPENGFX as for ci.sh.
# Writes WORKDIR/summary.md, the run's results (the workflow shows it), and for build WORKDIR/package/: the zip, the
# tree's archive and the release notes' line (notes-windows.md). The exit status is 0 only when every step passed.
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
# (OpenTTD's C++: OPENTTD, a checkout of the commit kpp/upstream.txt names, which kpp/convert.sh makes; this checkout
# has its kpp)
O=$(realpath "${OPENTTD:?OPENTTD names the C++ checkout of OpenTTD, which kpp/convert.sh makes}")
usage() { echo "usage: kpp/ci-windows.sh tree KPP WORKDIR [--game] | build KPP WORKDIR TREE LIBRARIES"; exit 2; }
[ $# -ge 3 ] || usage
MODE=$1
WHAT=server
# (paths as Windows and Git Bash both read them, D:/a/..., where Git Bash's cygpath is: kpp.exe and cmake take them)
mixed() { if command -v cygpath > /dev/null; then cygpath -m "$1"; else echo "$1"; fi; }
# (and as Git Bash's PATH takes them, /d/a/...: D:/a/... there is two folders, D and /a/...)
unix() { if command -v cygpath > /dev/null; then cygpath -u "$1"; else echo "$1"; fi; }
K=$(mixed "$(realpath "$2")"); W=$(mixed "$(realpath -m "$3")")
case $MODE in
  tree) [ $# -eq 3 ] || { [ $# -eq 4 ] && [ "$4" = --game ]; } || usage; [ $# -eq 3 ] || WHAT=game ;;
  build) [ $# -eq 5 ] || usage; X=$(mixed "$(realpath "$4")"); LIBRARIES=$(mixed "$(realpath "$5")")
    WHAT=$(cat "$X/what.txt" 2>/dev/null) ;;
  *) usage ;;
esac
L=$W/logs
rows=()
failures=0
row() { rows+=("| $1 | $2 |"); echo "== $1: $2"; }
failed() { failures=$((failures + 1)); row "$1" "**failed**: $2"; }
summary() {
  {
    echo "### OpenTTD in kpp, Windows x86-64, the $([ "$WHAT" = game ] && echo game || echo "dedicated server"): $([ "$MODE" = tree ] && echo "the tree, converted on Linux" || echo "built and tested on Windows")"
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
  if [ "$WHAT" = game ]; then GAME=(--game); else GAME=(); fi
  bash "$HERE/run.sh" "$K" "$W" --windows "${GAME[@]}" 2>&1 | tee "$L/run.log"
  status=${PIPESTATUS[0]}
  REV=$(sed -n 's/^const std::string _openttd_revision = "\(.*\)";$/\1/p' "$W/cmake-windows/generated/rev.cpp" 2>/dev/null)
  front=$(errors "$L/check-final.log"); codegen=$(errors "$L/codegen.log")
  if [ "$status" -ne 0 ] || [ "$front" != 0 ] || [ "$codegen" != 0 ] || [ -z "$REV" ]; then
    failed "Conversion" "run.sh --windows ${GAME[*]} exit $status (logs/run.log); errors: the check $front, the build of the IR $codegen \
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
  echo "$WHAT" > "$D/what.txt"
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
fi

# The build, on Windows.
T=$X/src
REV=$(cat "$X/revision.txt")
[ -n "$REV" ] || { failed "Tree" "$X/revision.txt names no revision"; finish; }
[ "$WHAT" = game ] || [ "$WHAT" = server ] || { failed "Tree" "$X/what.txt names neither the game nor the server"; finish; }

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

# 2. The builds: the program is the tree without src/tests/, the unit tests the tree without os/windows/win32_main.kpp
#    (C++'s openttd_test has no OpenTTD main). The bundled toolchain and windows-gnu are kpp.exe's defaults where it has
#    one; named, a runner's Visual Studio never builds them instead. The game is a Windows program, as OpenTTD's is (the
#    GUI subsystem: no console window opens with it; -D, a dedicated server, opens its own), the server a console one.
#    Both have OpenTTD's resources, as its builds have them (ottdres.o, the tree job's: its icon, manifest, version and
#    dialog boxes).
RESOURCES=(--lib "$X/ottdres.o")
[ -f "$X/ottdres.o" ] || { failed "Tree" "no $X/ottdres.o"; finish; }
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
if [ "$WHAT" = game ]; then
  build game-debug "the game, debug" --exe "$W/bin/debug/openttd.exe" "${NOTESTS[@]}" "${RESOURCES[@]}" --subsystem windows \
    || finish
  build game-release "the game, release" --release --exe "$W/bin/release/openttd.exe" "${NOTESTS[@]}" "${RESOURCES[@]}" \
    --subsystem windows || finish
else
  build server-debug "the server, debug" --exe "$W/bin/debug/openttd.exe" "${NOTESTS[@]}" "${RESOURCES[@]}" || finish
  build server-release "the server, release" --release --exe "$W/bin/release/openttd.exe" "${NOTESTS[@]}" "${RESOURCES[@]}" || finish
fi
build unit-tests "the unit tests" --tests --exe "$W/bin/tests/openttd_test.exe" --exclude "$T/os/windows/win32_main.kpp" || finish
# (each run under a timeout: a Windows program that waits on a dialog box would hold the job until its own timeout. The
# server's -h prints its help; the game's shows it in a dialog box, as OpenTTD's does: its first run is the tests')
for mode in debug release; do
  [ "$WHAT" = server ] || break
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

# (the builds run where OpenTTD's CI runs them, in a folder with its data files, the tree job's: OpenTTD finds lang/,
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

# 4. (the game) Its first view, as ci.sh's: a new game (seed 1, OpenTTD's default settings but no rivers, 1280x720)
#    paused as it starts, and the screenshot of its main view it then makes (scripts/game_start.scr: `screenshot
#    normal`, the view's visible area drawn afresh, as ci.sh says why), through OpenTTD's Windows video driver (GDI, -v
#    win32), by each build and by OpenTTD's C++ build of the same commit: its CMake build, Debug, configured as run.sh
#    --windows --game configures the tree's (OpenTTD's Windows drivers; not XAudio2, Direct3D 11, OpenGL, OpusFile, Soxr
#    nor LZO; no SSE blitters), as OpenTTD's MinGW CI builds it (UCRT64's gcc, linking with lld), by REFERENCE's tools
#    with REFERENCE's zlib, liblzma and libpng (the versions of LIBRARIES', MSYS2's). Each kpp build's PNG must be the
#    C++ build's, byte for byte (the same pixels, and the same text of the graphics set, NewGRFs and companies in the
#    PNG). Each game runs in a folder of its own with OpenTTD's data files and OpenGFX, its configuration file there
#    (-c, which makes it its personal folder, where screenshot/ is then); it stops when its screenshot is whole (killed:
#    a game asks before it quits), and one that has made none in 10 minutes fails.
screen() {
  local name=$1 binary=$2 R=$W/screen-$1
  local png=$R/screenshot/kpp-screen.png
  rm -rf "$R"; cp -r "$X/data" "$R"; rm -rf "$R/regression"
  cp "$OPENGFX"/*.tar "$R/baseset/"
  mkdir -p "$R/scripts"
  printf 'pause\nscreenshot normal kpp-screen\n' > "$R/scripts/game_start.scr"
  printf '[game_creation]\namount_of_rivers = 0\n' > "$R/openttd.cfg"
  cp "$binary" "$R/openttd.exe"
  (cd "$R" && exec ./openttd.exe -c "$R/openttd.cfg" -x -G 1 -g -r 1280x720 -v win32 -s null -m null) \
    > "$L/screen-$name.log" 2>&1 < /dev/null &
  local pid=$! i
  # (whole: a PNG ends with its IEND chunk and that chunk's CRC)
  whole() { [ -f "$png" ] && [ "$(tail -c 8 "$png" | head -c 4)" = IEND ]; }
  for ((i = 0; i < 600; ++i)); do
    whole && break
    kill -0 "$pid" 2> /dev/null || break
    sleep 1
  done
  kill -9 "$pid" 2> /dev/null
  wait "$pid" 2> /dev/null
  # (and by its image's name, where Git Bash's kill did not reach the Windows process: each game is openttd.exe, and they
  # run one after another)
  ! command -v taskkill > /dev/null || taskkill //F //IM openttd.exe > /dev/null 2>&1
  whole && cp "$png" "$L/screen-$name.png"
}
if [ "$WHAT" = game ]; then
  start=$(date +%s%N)
  C=$W/cpp
  rm -rf "$C"; mkdir -p "$C"
  # (REFERENCE's tools named by their paths: a runner's own CMake, Ninja and LLVM (whose clang builds for MSVC) are in
  # PATH; and REFERENCE's bin/ first in PATH, for what the tools run in turn: gcc's assembler and lld)
  REF=$(mixed "$(realpath -m "${REFERENCE:-}")")
  B=$REF/bin
  if [ -z "${REFERENCE:-}" ] || [ ! -f "$B/g++.exe" ]; then
    failed "Screens" "REFERENCE ('${REFERENCE:-}') is no MSYS2 UCRT64 prefix with gcc"
    finish
  fi
  (export PATH="$(unix "$B"):$PATH"
   "$B/cmake.exe" -G Ninja -S "$(mixed "$O")" -B "$C" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_MAKE_PROGRAM="$B/ninja.exe" \
     -DCMAKE_C_COMPILER="$B/gcc.exe" -DCMAKE_CXX_COMPILER="$B/g++.exe" -DCMAKE_RC_COMPILER="$B/windres.exe" \
     -DCMAKE_CXX_FLAGS=-fuse-ld=lld -DCMAKE_PREFIX_PATH="$REF" -DOPTION_DEDICATED=OFF -DSSE_FOUND=OFF -DCMAKE_DISABLE_FIND_PACKAGE_LZO=ON -DCMAKE_DISABLE_FIND_PACKAGE_Xaudio2=ON \
     -DCMAKE_DISABLE_FIND_PACKAGE_D3D11=ON -DCMAKE_DISABLE_FIND_PACKAGE_OpenGL=ON -DCMAKE_DISABLE_FIND_PACKAGE_OpusFile=ON \
     -DCMAKE_DISABLE_FIND_PACKAGE_Soxr=ON > "$L/cpp-configure.log" 2>&1 &&
   "$B/ninja.exe" -C "$C" openttd > "$L/cpp-game.log" 2>&1)
  status=$?
  if [ "$status" -ne 0 ]; then
    failed "Screens" "OpenTTD's C++ build of the game: exit $status (logs/cpp-configure.log, logs/cpp-game.log)"
    tail -n 30 "$L/cpp-configure.log" "$L/cpp-game.log"
    echo "-- $B's compilers and resource compilers:"
    ls "$B" | grep -i -E '^(gcc|g\+\+|windres|ld\.lld|cmake|ninja)' | tr '\n' ' '; echo
    finish
  fi
  built=$(seconds $start)
  start=$(date +%s%N)
  rm -f "$L"/screen-*.png
  screen cpp "$C/openttd.exe"
  [ -f "$L/screen-cpp.png" ] || { failed "Screens" "OpenTTD's C++ build made no screenshot (logs/screen-cpp.log)"; finish; }
  differ=()
  for mode in debug release; do
    screen kpp-$mode "$W/bin/$mode/openttd.exe"
    if [ ! -f "$L/screen-kpp-$mode.png" ]; then
      differ+=("the $mode build made none (logs/screen-kpp-$mode.log)")
    elif ! cmp -s "$L/screen-cpp.png" "$L/screen-kpp-$mode.png"; then
      differ+=("the $mode build's differs")
    fi
  done
  if [ ${#differ[@]} -ne 0 ]; then
    failed "Screens" "$(IFS=';'; echo "${differ[*]}" | sed 's/;/; /g'), from the C++ build's (logs/screen-*.png)"
    finish
  fi
  size=$(od -A n -t u1 -j 16 -N 8 "$L/screen-cpp.png" | awk '{ print $1 * 16777216 + $2 * 65536 + $3 * 256 + $4 " x " $5 * 16777216 + $6 * 65536 + $7 * 256 + $8 }')
  row "Screens" "a new game's first view ($size), the debug and the release build's byte for byte the C++ build's \
(logs/screen-*.png; OpenTTD's C++ build $built, the screens $(seconds $start))"
fi

# 5. The package: the release build (the game, or the server) where OpenTTD's Windows zip puts its binary, with its data
#    files (the scripts' compatibility files, not the regression tests'), its docs and kpp.txt; and the tree's archive
#    beside it.
version=$("$K" --version | head -n 1 | tr -d '\r')
P=$W/package
if [ "$WHAT" = game ]; then NAME=openttd-$REV-windows-x86_64; else NAME=openttd-$REV-windows-x86_64-dedicated; fi
rm -rf "$P"; mkdir -p "$P/$NAME/ai" "$P/$NAME/game" "$P/$NAME/docs"
cp "$W/bin/release/openttd.exe" "$P/$NAME/"
cp -r "$X/data/lang" "$X/data/baseset" "$O/bin/scripts" "$P/$NAME/"
cp "$X/data/ai"/*.nut "$P/$NAME/ai/"
cp "$X/data/game"/*.nut "$P/$NAME/game/"
for f in COPYING.md README.md CREDITS.md CONTRIBUTING.md changelog.md known-bugs.md; do cp "$O/$f" "$P/$NAME/"; done
for f in admin_network.md debugging_desyncs.md desync.md directory_structure.md eints.md fonts.md game_coordinator.md \
  linkgraph.md logging_and_performance_metrics.md multiplayer.md savegame_format.md symbol_server.md obg_format.txt \
  obm_format.txt obs_format.txt; do cp "$O/docs/$f" "$P/$NAME/docs/"; done
if [ "$WHAT" = game ]; then
  cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: the game for Windows x86-64, built by $version
from OpenTTD's C++ converted to kpp (https://github.com/kovarex/kpp), by the pipeline of
https://github.com/kovarex/OpenTTD/tree/kpp/kpp at $(git -C "$HERE" rev-parse HEAD).

Run it as OpenTTD: openttd.exe starts the game, openttd.exe -D a dedicated server, in a console window
of its own. It needs a graphics set, as OpenTTD does: OpenGFX
(https://www.openttd.org/downloads/opengfx-releases/latest), unpacked into baseset\ or
Documents\OpenTTD\baseset\; started without one, it asks to download it. Its video, sound, music,
fonts and HTTP are Windows' own, as OpenTTD's are (GDI, waveOut, the Windows MIDI synthesizer, GDI's
fonts with Uniscribe's text layout, WinHTTP); zlib, liblzma and libpng are linked into it; it needs
Windows 10 or later (the Universal C Runtime). Not in this build: Direct3D 11 and OpenGL (OpenTTD's
accelerated video drivers), XAudio2, DirectMusic (music plays through the Windows MIDI synthesizer),
the SSE blitters.

Tested before it was packaged: OpenTTD's unit tests ($units), its four regression tests, and the
first view of a new game, which must be the one OpenTTD's C++ build of the same commit shows, byte
for byte; with this build and with a debug build of the same tree. openttd-$REV-kpp-source-windows.tar.xz,
beside this package in its release, is the kpp code it was built from.

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
else
  cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: its dedicated server for Windows x86-64, built by $version
from OpenTTD's C++ converted to kpp (https://github.com/kovarex/kpp), by the pipeline of
https://github.com/kovarex/OpenTTD/tree/kpp/kpp at $(git -C "$HERE" rev-parse HEAD).

Run it as OpenTTD: openttd.exe -D starts a dedicated server, in the console it was started from. It needs a
graphics set, as OpenTTD does: OpenGFX (https://www.openttd.org/downloads/opengfx-releases/latest), unpacked
into baseset\ or Documents\OpenTTD\baseset\. zlib, liblzma and libpng are linked into it; it needs Windows 10
or later (the Universal C Runtime).

Tested before it was packaged: OpenTTD's unit tests ($units) and its four regression tests, with this
build and with a debug build of the same tree. openttd-$REV-kpp-source-windows.tar.xz, beside this package
in its release, is the kpp code it was built from.

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
fi
(cd "$P" && 7z a -tzip -mx=9 "$NAME.zip" "$NAME") > "$L/package.log" 2>&1
status=$?
if [ "$status" -ne 0 ]; then
  failed "Package" "7z exit $status (logs/package.log)"
  finish
fi
cp "$X/openttd-$REV-kpp-source-windows.tar.xz" "$P/"
kpp_version=$(echo "$version" | sed -n 's/^kpp \([^,]*\), commit .*$/\1/p')
if [ "$WHAT" = game ]; then
  cat > "$P/notes-windows.md" <<EOF
- \`$NAME.zip\`: the game for Windows x86-64 (\`openttd.exe\`; \`openttd.exe -D\`, a dedicated server), built by kpp $kpp_version for windows-gnu (its bundled llvm-mingw), laid out as OpenTTD's Windows zip, its video, sound, music, fonts and HTTP Windows' own as OpenTTD's are (DirectMusic, XAudio2, Direct3D 11 and OpenGL left out), zlib, liblzma and libpng linked in; tested with OpenTTD's unit tests ($units), its four regression tests, and the first view of a new game, byte for byte the one OpenTTD's C++ build of this commit makes (MSYS2's gcc, as OpenTTD's MinGW CI builds it), with this build and with a debug build. \`openttd-$REV-kpp-source-windows.tar.xz\`: the kpp code it was built from, OpenTTD's Windows sources converted.
EOF
else
  cat > "$P/notes-windows.md" <<EOF
- \`$NAME.zip\`: the server for Windows x86-64, built by kpp $kpp_version for windows-gnu (its bundled llvm-mingw), laid out as OpenTTD's Windows zip (\`openttd.exe -D\`), zlib, liblzma and libpng linked in; tested with OpenTTD's unit tests ($units) and its four regression tests, with this build and with a debug build. \`openttd-$REV-kpp-source-windows.tar.xz\`: the kpp code it was built from, OpenTTD's Windows sources converted.
EOF
fi
row "Package" "$NAME.zip ($(du -h "$P/$NAME.zip" | cut -f1)), openttd-$REV-kpp-source-windows.tar.xz ($(du -h "$P/openttd-$REV-kpp-source-windows.tar.xz" | cut -f1))"
finish
