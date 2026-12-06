#!/bin/bash
# OpenTTD in kpp, this checkout built by its build.kpp and tested on Windows x86-64, in Git Bash: what
# .github/workflows/kpp.yml's windows job runs, and what runs by hand the same way.
#   1. kpp's release for Windows builds the game in debug (bin/openttd-debug.exe) and in release (bin/openttd.exe), and
#      OpenTTD's unit tests (bin/openttd_test-debug.exe), with no error: build.kpp's builds, by kpp's bundled toolchain
#      for windows-gnu, zlib, libpng and liblzma built from libraries/, OpenTTD's resources from os/windows/ottdres.rc.
#   2. The unit tests must all pass, and OpenTTD's four regression tests with both builds of the game, run by its
#      cmake/scripts/Regression.cmake as its own CI runs them.
#   3. The first view of a new game, a screenshot, must be the one OpenTTD's C++ build of the same commit makes, byte
#      for byte, with both builds: the C++ built as OpenTTD's MinGW CI builds it, by REFERENCE's gcc, lld, CMake and
#      Ninja with REFERENCE's zlib, liblzma and libpng.
#   4. kpp/gui-windows/, the twin of kpp/gui-test.sh, with both builds: a new game in a window of 1000x700, each of its
#      main toolbar's menus and the first item of each opened (kpp/gui-clicks.txt), then its Exit dialog: the game must
#      not die nor show a dialog box, and must end with exit status 0.
#   5. The release build is packaged as OpenTTD packages its Windows build: a flat zip.
# usage: kpp/ci-windows.sh KPP WORKDIR
#   KPP: kpp.exe of kpp's release for Windows (no older than build.kpp's minimumKpp), which builds with its bundled
#   toolchain (llvm-mingw).
#   OPENTTD: OpenTTD's C++ at the commit kpp/upstream.txt names (kpp/upstream.sh): the screens' reference, and its
#   Regression.cmake runs the regression tests.
#   REFERENCE: an MSYS2 UCRT64 prefix with gcc, lld, CMake, Ninja, zlib, liblzma and libpng (CLANG64's clang with libc++
#   does not build OpenTTD's fmt, whose format.h calls free unseen).
#   OPENGFX: a folder whose contents go into each game's baseset/: OpenGFX (its .tar).
# Writes WORKDIR/summary.md (the workflow shows it), WORKDIR/logs/ and WORKDIR/package/: the zip and the release notes'
# line (notes-windows.md). The exit status is 0 only when every step passed.
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
R=$(dirname "$HERE")
[ $# -eq 2 ] || { echo "usage: kpp/ci-windows.sh KPP WORKDIR"; exit 2; }
# (paths as Windows and Git Bash both read them, D:/a/..., where Git Bash's cygpath is: kpp.exe and cmake take them)
mixed() { if command -v cygpath > /dev/null; then cygpath -m "$1"; else echo "$1"; fi; }
# (and as Git Bash's PATH takes them, /d/a/...: D:/a/... there is two folders, D and /a/...)
unix() { if command -v cygpath > /dev/null; then cygpath -u "$1"; else echo "$1"; fi; }
K=$(mixed "$(realpath "$1")"); W=$(mixed "$(realpath -m "$2")")
O=$(mixed "$(realpath "${OPENTTD:?OPENTTD names the C++ checkout of OpenTTD, which kpp/upstream.sh makes}")")
: "${REFERENCE:?REFERENCE names an MSYS2 UCRT64 prefix}" "${OPENGFX:?OPENGFX names a folder with OpenGFX}"
L=$W/logs
REV=$(sed -n 's/^const std::String _openttd_revision = "\(.*\)";$/\1/p' "$R/src/rev.kpp" | tr -d '\r')
COMMIT=$(git -C "$R" rev-parse HEAD)
# (a release's name: OpenTTD's revision, which is its C++ commit's, and this branch's commit)
RELEASE=$REV-${COMMIT:0:7}
rows=()
failures=0
row() { rows+=("| $1 | $2 |"); echo "== $1: $2"; }
failed() { failures=$((failures + 1)); row "$1" "**failed**: $2"; }
summary() {
  {
    echo "### OpenTTD in kpp, Windows x86-64: this commit's build.kpp"
    echo
    echo "OpenTTD ${REV:-?} (kovarex/OpenTTD@${COMMIT:0:10}), $("$K" --version 2>&1 | head -n 1 | tr -d '\r')"
    echo
    echo "| Step | Result |"
    echo "|---|---|"
    printf '%s\n' "${rows[@]}"
  } > "$W/summary.md"
}
finish() {
  summary
  if [ "$failures" -ne 0 ]; then
    echo "ci-windows.sh: $failures step(s) failed"
    exit 1
  fi
  echo "ci-windows.sh: ALL PASSED"
  exit 0
}
seconds() { local ms=$(( ($(date +%s%N) - $1) / 1000000 )); echo "$((ms / 1000)).$(( (ms % 1000) / 100 )) s"; }
mkdir -p "$L"
[ -n "$REV" ] || { failed "Revision" "src/rev.kpp names no _openttd_revision"; finish; }

# 0. kpp: no older than the minimum this branch builds with, build.kpp's project.minimumKpp (where kpp itself stops: here
#    the summary says it).
minimum=$(sed -n 's/^[[:space:]]*project\.minimumKpp = "\([0-9][0-9.]*\)";.*$/\1/p' "$R/build.kpp" | tr -d '\r')
have=$("$K" --version 2>/dev/null | head -n 1 | sed -n 's/^kpp \([0-9][0-9.]*\).*$/\1/p')
if [ -z "$have" ] || [ "$(printf '%s\n%s\n' "$minimum" "$have" | sort -V | head -n 1)" != "$minimum" ]; then
  failed "kpp" "kpp ${have:-without a version} is older than the $minimum build.kpp asks for (project.minimumKpp)"
  finish
fi

# 1. The builds, by build.kpp: the targets and configurations a person builds (`kpp`, `kpp openttd release`), into bin/,
#    and the GUI test's program (kpp/gui-windows/). Each build's compile servers end after it, so that the next one has
#    the runner's memory (a configuration of the game's keeps several GB).
build() {
  local name=$1 label=$2 folder=$3; shift 3
  local start=$(date +%s%N)
  (cd "$folder" && "$K" "$@") > "$L/build-$name.log" 2>&1 < /dev/null
  local status=$?
  "$K" --stop-all-servers > /dev/null 2>&1 < /dev/null
  if [ "$status" -ne 0 ]; then
    failed "Build: $label" "kpp exit $status, $(grep -c 'error:' "$L/build-$name.log") errors (logs/build-$name.log)"
    echo "-- logs/build-$name.log, its last 40 lines:"
    tail -n 40 "$L/build-$name.log"
    return 1
  fi
  row "Build: $label" "$(seconds $start)"
}
rm -f "$R"/bin/openttd*.exe "$R"/bin/openttd*.pdb
build game-debug "the game, debug" "$R" openttd debug || finish
build unit-tests "the unit tests" "$R" openttd_test debug || finish
build game-release "the game, release" "$R" openttd release || finish
build gui-test "the GUI test's program" "$HERE/gui-windows" gui_test release || finish
GUITEST=$HERE/gui-windows/build/release/gui_test.exe
[ -f "$GUITEST" ] || { failed "Build: the GUI test's program" "no $GUITEST"; finish; }

# 2. The tests. The unit tests in bin/, where they are built.
start=$(date +%s%N)
(cd "$R/bin" && timeout 1800 ./openttd_test-debug.exe) > "$L/unit-tests.log" 2>&1 < /dev/null
status=$?
units=$(tail -n 1 "$L/unit-tests.log" | tr -d '\r')
if [ "$status" -ne 0 ]; then
  failed "Unit tests" "exit $status: $units (logs/unit-tests.log)"
else
  row "Unit tests" "$units ($(seconds $start))"
fi

# (a folder a game runs in, as OpenTTD's installation lays it out: the committed data files, lang/, baseset/ (with
# OpenGFX), ai/ and game/; each game there is openttd.exe, and runs with `-c FOLDER/openttd.cfg`, which makes the folder
# its personal one)
folder() {
  rm -rf "$1"; mkdir -p "$1"
  cp -r "$R/bin/lang" "$R/bin/baseset" "$R/bin/ai" "$R/bin/game" "$1/"
  cp -r "$OPENGFX"/. "$1/baseset/"
}
# (Git Bash's kill does not reach every Windows process: each game is openttd.exe or openttd-kpp-*.exe, and they run one
# after another)
stopgames() {
  command -v taskkill > /dev/null || return 0
  taskkill //F //IM openttd.exe > /dev/null 2>&1
  taskkill //F //IM openttd-kpp-debug.exe > /dev/null 2>&1
  taskkill //F //IM openttd-kpp-release.exe > /dev/null 2>&1
  return 0
}

# The regression tests, in a folder laid out as OpenTTD's CMake build lays it out (its regression_files target): the
# tests' scripts in ai/ and game/ beside the compatibility files, regression/regression.cfg, which Regression.cmake's
# `-c regression/regression.cfg` makes the working folder. The game is a windowed program, as OpenTTD's is: no EDITBIN
# (Regression.cmake would make a copy of it a console program), its output still reaches cmake's pipes.
RUN=$W/regression
folder "$RUN"
cp -r "$R/regression/regression" "$R/regression/stationlist" "$RUN/ai/"
cp -r "$R/regression/gs" "$R/regression/gs_compat" "$RUN/game/"
mkdir -p "$RUN/regression"
cp "$R/regression/regression.cfg" "$RUN/regression/"
for mode in debug release; do
  passed=(); broken=()
  start=$(date +%s%N)
  if [ "$mode" = debug ]; then binary=openttd-debug.exe; else binary=openttd.exe; fi
  cp "$R/bin/$binary" "$RUN/openttd-kpp-$mode.exe"
  for t in regression:ai stationlist:ai gs:game gs_compat:game; do
    test=${t%%:*}; script=${t#*:}
    (cd "$RUN" && timeout 1800 cmake -DOPENTTD_EXECUTABLE="$RUN/openttd-kpp-$mode.exe" -DEDITBIN_EXECUTABLE= \
      -DREGRESSION_TEST=$test -DSCRIPT_FOLDER=$script -P "$O/cmake/scripts/Regression.cmake") \
      > "$L/regression-$mode-$test.log" 2>&1 < /dev/null
    if [ $? -eq 0 ]; then
      passed+=("$test")
    else
      broken+=("$test")
      echo "-- logs/regression-$mode-$test.log, its first 20 lines:"
      head -n 20 "$L/regression-$mode-$test.log"
    fi
    stopgames
  done
  if [ ${#broken[@]} -ne 0 ]; then
    failed "Regression tests, $mode" "${broken[*]} (logs/regression-$mode-*.log); passed: ${passed[*]:-none}"
  else
    row "Regression tests, $mode" "${#passed[@]} of 4 passed: ${passed[*]} ($(seconds $start))"
  fi
done

# 3. The game's first view, as ci.sh's: a new game (seed 1, OpenTTD's default settings but no rivers, 1280x720) paused
#    as it starts, and the screenshot of its main view it then makes (scripts/game_start.scr: `screenshot normal`, the
#    view's visible area drawn afresh, as ci.sh says why), through OpenTTD's Windows video driver (GDI, -v win32), by
#    each build and by OpenTTD's C++ build of the same commit: its CMake build, Debug, configured as this branch's code
#    was converted (OpenTTD's Windows drivers; not XAudio2, Direct3D 11, OpenGL, OpusFile, Soxr nor LZO; no SSE
#    blitters), as OpenTTD's MinGW CI builds it (UCRT64's gcc, linking with lld), by REFERENCE's tools with REFERENCE's
#    zlib, liblzma and libpng. Each kpp build's PNG must be the C++ build's, byte for byte (the same pixels, and the same
#    text of the graphics set, NewGRFs and companies in the PNG). Each game stops when its screenshot is whole (killed: a
#    game asks before it quits), and one that has made none in 10 minutes fails.
screen() {
  local name=$1 binary=$2 F=$W/screen-$1
  local png=$F/screenshot/kpp-screen.png
  folder "$F"
  mkdir -p "$F/scripts"
  printf 'pause\nscreenshot normal kpp-screen\n' > "$F/scripts/game_start.scr"
  printf '[network]\nparticipate_survey = no\n[game_creation]\namount_of_rivers = 0\n' > "$F/openttd.cfg"
  cp "$binary" "$F/openttd.exe"
  (cd "$F" && exec ./openttd.exe -c "$F/openttd.cfg" -x -G 1 -g -r 1280x720 -v win32 -s null -m null) \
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
  stopgames
  whole && cp "$png" "$L/screen-$name.png"
}
start=$(date +%s%N)
C=$W/cpp
rm -rf "$C"; mkdir -p "$C"
# (REFERENCE's tools named by their paths: a runner's own CMake, Ninja and LLVM (whose clang builds for MSVC) are in
# PATH; and REFERENCE's bin/ first in PATH, for what the tools run in turn: gcc's assembler and lld)
REF=$(mixed "$(realpath -m "$REFERENCE")")
B=$REF/bin
if [ ! -f "$B/g++.exe" ]; then
  failed "Screens" "REFERENCE ('$REFERENCE') is no MSYS2 UCRT64 prefix with gcc"
  finish
fi
(export PATH="$(unix "$B"):$PATH"
 "$B/cmake.exe" -G Ninja -S "$O" -B "$C" -DCMAKE_BUILD_TYPE=Debug -DCMAKE_MAKE_PROGRAM="$B/ninja.exe" \
   -DCMAKE_C_COMPILER="$B/gcc.exe" -DCMAKE_CXX_COMPILER="$B/g++.exe" -DCMAKE_RC_COMPILER="$B/windres.exe" \
   -DCMAKE_CXX_FLAGS=-fuse-ld=lld -DCMAKE_PREFIX_PATH="$REF" -DOPTION_DEDICATED=OFF -DSSE_FOUND=OFF \
   -DCMAKE_DISABLE_FIND_PACKAGE_LZO=ON -DCMAKE_DISABLE_FIND_PACKAGE_Xaudio2=ON -DCMAKE_DISABLE_FIND_PACKAGE_D3D11=ON \
   -DCMAKE_DISABLE_FIND_PACKAGE_OpenGL=ON -DCMAKE_DISABLE_FIND_PACKAGE_OpusFile=ON -DCMAKE_DISABLE_FIND_PACKAGE_Soxr=ON \
   > "$L/cpp-configure.log" 2>&1 &&
 "$B/ninja.exe" -C "$C" openttd > "$L/cpp-game.log" 2>&1)
status=$?
if [ "$status" -ne 0 ]; then
  failed "Screens" "OpenTTD's C++ build of the game: exit $status (logs/cpp-configure.log, logs/cpp-game.log)"
  tail -n 30 "$L/cpp-configure.log" "$L/cpp-game.log"
  finish
fi
built=$(seconds $start)
start=$(date +%s%N)
rm -f "$L"/screen-*.png
screen cpp "$C/openttd.exe"
[ -f "$L/screen-cpp.png" ] || { failed "Screens" "OpenTTD's C++ build made no screenshot (logs/screen-cpp.log)"; finish; }
differ=()
for build in kpp-debug:openttd-debug.exe kpp-release:openttd.exe; do
  name=${build%%:*}
  screen "$name" "$R/bin/${build#*:}"
  if [ ! -f "$L/screen-$name.png" ]; then
    differ+=("the ${name#kpp-} build made none (logs/screen-$name.log)")
  elif ! cmp -s "$L/screen-cpp.png" "$L/screen-$name.png"; then
    differ+=("the ${name#kpp-} build's differs")
  fi
done
if [ ${#differ[@]} -ne 0 ]; then
  failed "Screens" "$(IFS=';'; echo "${differ[*]}" | sed 's/;/; /g'), from the C++ build's (logs/screen-*.png)"
else
  size=$(od -A n -t u1 -j 16 -N 8 "$L/screen-cpp.png" | awk '{ print $1 * 16777216 + $2 * 65536 + $3 * 256 + $4 " x " $5 * 16777216 + $6 * 65536 + $7 * 256 + $8 }')
  row "Screens" "a new game's first view ($size), the debug and the release build's byte for byte the C++ build's \
(logs/screen-*.png; OpenTTD's C++ build $built, the screens $(seconds $start))"
fi

# 4. The GUI, clicked through by kpp/gui-windows/'s program (posted mouse and key messages, the window kept at each
#    step: logs/gui-MODE/NN-what.bmp), each build in a folder of its own (WORKDIR/gui-MODE).
for build in debug:openttd-debug.exe release:openttd.exe; do
  mode=${build%%:*}
  start=$(date +%s%N)
  F=$W/gui-$mode
  folder "$F"
  printf '[network]\nparticipate_survey = no\n[game_creation]\namount_of_rivers = 0\n' > "$F/openttd.cfg"
  cp "$R/bin/${build#*:}" "$F/openttd.exe"
  rm -rf "$L/gui-$mode"
  timeout 900 "$GUITEST" "$F/openttd.exe" "$HERE/gui-clicks.txt" "$L/gui-$mode" "$mode" > "$L/gui-$mode.log" 2>&1 < /dev/null
  status=$?
  stopgames
  cat "$L/gui-$mode.log"
  last=$(grep '^gui-test' "$L/gui-$mode.log" | tail -n 1 | tr -d '\r' | sed "s|$L/|logs/|g")
  if [ "$status" -eq 0 ] && echo "$last" | grep -q ', exit 0 ('; then
    row "GUI, $mode" "${last#gui-test * } ($(seconds $start))"
  else
    failed "GUI, $mode" "${last:-the GUI test said nothing, exit $status} (logs/gui-$mode.log, logs/gui-$mode/)"
  fi
done
[ "$failures" -eq 0 ] || finish

# 5. The package: the release build where OpenTTD's Windows zip puts its binary, with the data files (the scripts'
#    compatibility files, not the regression tests'), its docs and kpp.txt.
version=$("$K" --version | head -n 1 | tr -d '\r')
kpp_version=$(echo "$version" | sed -n 's/^kpp \([^,]*\), commit .*$/\1/p')
P=$W/package; NAME=openttd-$RELEASE-windows-x86_64
rm -rf "$P"; mkdir -p "$P/$NAME/ai" "$P/$NAME/game" "$P/$NAME/docs"
cp "$R/bin/openttd.exe" "$P/$NAME/"
cp -r "$R/bin/lang" "$R/bin/baseset" "$R/bin/scripts" "$P/$NAME/"
cp "$R/bin/ai"/*.nut "$P/$NAME/ai/"
cp "$R/bin/game"/*.nut "$P/$NAME/game/"
for f in COPYING.md README.md CREDITS.md CONTRIBUTING.md changelog.md known-bugs.md; do cp "$R/$f" "$P/$NAME/"; done
for f in admin_network.md debugging_desyncs.md desync.md directory_structure.md eints.md fonts.md game_coordinator.md \
  linkgraph.md logging_and_performance_metrics.md multiplayer.md savegame_format.md symbol_server.md obg_format.txt \
  obm_format.txt obs_format.txt; do [ ! -f "$R/docs/$f" ] || cp "$R/docs/$f" "$P/$NAME/docs/"; done
cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: the game for Windows x86-64, built by $version
from https://github.com/kovarex/OpenTTD/tree/$COMMIT, OpenTTD in kpp (https://github.com/kovarex/kpp).

Run it as OpenTTD: openttd.exe starts the game, openttd.exe -D a dedicated server, in a console window
of its own. It needs a graphics set, as OpenTTD does: OpenGFX
(https://www.openttd.org/downloads/opengfx-releases/latest), unpacked into baseset\ or
Documents\OpenTTD\baseset\; started without one, it asks to download it. Its video, sound, music,
fonts and HTTP are Windows' own, as OpenTTD's are (GDI, waveOut, the Windows MIDI synthesizer, GDI's
fonts with Uniscribe's text layout, WinHTTP); zlib, liblzma and libpng are linked into it; it needs
Windows 10 or later (the Universal C Runtime). Not in this build: Direct3D 11 and OpenGL (OpenTTD's
accelerated video drivers), XAudio2, DirectMusic (music plays through the Windows MIDI synthesizer),
the SSE blitters.

Tested before it was packaged, with this build and with a debug build of the same commit: OpenTTD's
unit tests ($units), its four regression tests, the first view of a new game, which must be the one
OpenTTD's C++ build of the same OpenTTD commit shows, byte for byte, and a click through the GUI
(each menu of the main toolbar, and the Exit dialog).

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
(cd "$P" && 7z a -tzip -mx=9 "$NAME.zip" "$NAME") > "$L/package.log" 2>&1
status=$?
if [ "$status" -ne 0 ]; then
  failed "Package" "7z exit $status (logs/package.log)"
  finish
fi
cat > "$P/notes-windows.md" <<EOF
- \`$NAME.zip\`: the game for Windows x86-64 (\`openttd.exe\`; \`openttd.exe -D\`, a dedicated server), built by kpp $kpp_version for windows-gnu (its bundled llvm-mingw), laid out as OpenTTD's Windows zip, its video, sound, music, fonts and HTTP Windows' own as OpenTTD's are (DirectMusic, XAudio2, Direct3D 11 and OpenGL left out), zlib, liblzma and libpng linked in; tested with OpenTTD's unit tests ($units), its four regression tests, the first view of a new game (byte for byte the one OpenTTD's C++ build makes, MSYS2's gcc, as OpenTTD's MinGW CI builds it) and a click through the GUI, with this build and with a debug build.
EOF
row "Package" "$NAME.zip ($(du -h "$P/$NAME.zip" | cut -f1))"
finish
