#!/bin/bash
# OpenTTD in kpp, this checkout built by its build.kpp and tested on Linux, or with --macos on a Mac (Apple silicon):
# what .github/workflows/kpp.yml's linux and macos jobs run, and what runs by hand the same way.
#   1. kpp builds the game in debug (bin/openttd-debug) and in release (bin/openttd), and OpenTTD's unit tests
#      (bin/openttd_test-debug), with no error.
#   2. The unit tests must all pass, and OpenTTD's four regression tests with both builds of the game, run by its
#      cmake/scripts/Regression.cmake as its own CI runs them.
#   3. The first view of a new game, a screenshot, must be the one OpenTTD's C++ build of the same commit makes, byte
#      for byte, with both builds.
#   4. kpp/gui-test.sh with both builds: a new game on a virtual display, each of its main toolbar's 28 menus and the
#      first item of each opened, then its Exit dialog: the game must not die and must end with exit status 0
#      (Linux's: it drives an X display, Xvfb).
#   5. The release build is packaged as OpenTTD packages its Linux build: flat, the binary beside lang/, baseset/,
#      ai/, game/, scripts/ and the docs (macOS's alike: openttd-macos-arm64.tar.xz).
# usage: kpp/ci.sh KPP WORKDIR [--macos]
#   KPP: kpp's release for Linux (no older than build.kpp's project.minimumKpp), KPP_CLANG its clang (clang 19, with lld 19);
#   --macos: kpp's release for macOS, which builds with its bundled toolchain, and GNU's tools first on PATH (coreutils,
#   sed, find, grep: Homebrew's gnubin folders), Homebrew's liblzma and libpng for OpenTTD's C++ build.
#   SDL3: the install prefix of SDL3 built from its source with X11 (Ubuntu 24.04 has no SDL3; macOS: a static library
#   for macOS 11, the oldest macOS kpp's programs run on): build.kpp's SDL3, and the C++ build's (its CMake's prefix path).
#   OPENTTD: OpenTTD's C++ at the commit kpp/upstream.txt names (kpp/upstream.sh): its CMake build is the screens'
#   reference and gives the regression tests their folders, and its Regression.cmake runs them.
#   OPENGFX: a folder whose contents go into each test's baseset/: OpenGFX, as its .tar or as Ubuntu's openttd-opengfx
#   installs it (OpenGFX 7.1, /usr/share/games/openttd/baseset). The GUI test needs Xvfb, xdotool, xwd and ImageMagick.
#   SCREEN_ROUNDS (1 when not set): how many times each build makes step 3's screenshot, the C++ build's too, each
#   compared with the C++ build's first: whether a difference is the same every time.
# Writes WORKDIR/summary.md (the workflow shows it), WORKDIR/logs/ and WORKDIR/package/: the package
# (openttd-linux-x64.tar.xz) and the release's names (release.env). The exit status is 0 only when every step passed.
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
R=$(dirname "$HERE")
MACOS=
[ $# -eq 2 ] || { [ $# -eq 3 ] && [ "$3" = --macos ] && MACOS=1; } || { echo "usage: kpp/ci.sh KPP WORKDIR [--macos]"; exit 2; }
K=$(realpath "$1"); W=$(realpath -m "$2")
O=$(realpath "${OPENTTD:?OPENTTD names the C++ checkout of OpenTTD, which kpp/upstream.sh makes}")
: "${SDL3:?SDL3 names the install prefix of SDL3}" "${OPENGFX:?OPENGFX names a folder with OpenGFX}"
L=$W/logs; B=$W/cmake
REV=$(sed -n 's/^const std::String _openttd_revision = "\(.*\)";$/\1/p' "$R/src/rev.kpp")
COMMIT=$(git -C "$R" rev-parse HEAD)
# (a release's name, its tag: kpp and this branch's commit)
RELEASE=kpp-${COMMIT:0:7}
# (OpenTTD's personal folder in a home, where it reads its baseset/ and writes its config: on macOS ~/Documents/OpenTTD)
SYSTEM="Linux x86-64" PERSONAL=.local/share/openttd
[ -z "$MACOS" ] || SYSTEM="macOS arm64" PERSONAL=Documents/OpenTTD
rows=()
failures=0
row() { rows+=("| $1 | $2 |"); echo "== $1: $2"; }
failed() { failures=$((failures + 1)); row "$1" "**failed**: $2"; }
summary() {
  {
    echo "### OpenTTD in kpp, $SYSTEM: this commit's build.kpp"
    echo
    echo "OpenTTD ${REV:-?} (kovarex/OpenTTD@${COMMIT:0:10}), $("$K" --version 2>&1 | head -n 1)"
    echo
    echo "| Step | Result |"
    echo "|---|---|"
    printf '%s\n' "${rows[@]}"
  } > "$W/summary.md"
}
finish() {
  summary
  if [ "$failures" -ne 0 ]; then
    echo "ci.sh: $failures step(s) failed"
    exit 1
  fi
  echo "ci.sh: ALL PASSED"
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

# 1. The builds, by build.kpp: the targets and configurations a person builds (`kpp`, `kpp openttd release`), into bin/.
#    Each build's compile servers end after it, so that the next one has the runner's memory (a configuration of the
#    game's keeps about 10 GB).
build() {
  local name=$1 label=$2; shift 2
  local start=$(date +%s%N)
  (cd "$R" && "$K" "$@" --set "SDL3=$SDL3") > "$L/build-$name.log" 2>&1 < /dev/null
  local status=$?
  pkill -f "^$K --serve" 2> /dev/null
  if [ "$status" -ne 0 ]; then
    failed "Build: $label" "kpp exit $status, $(grep -c 'error:' "$L/build-$name.log") errors (logs/build-$name.log)"
    # (its first errors in the job's own log too: a run's artifacts are not readable everywhere; no error line, its end)
    if grep -q 'error:' "$L/build-$name.log"; then grep -m 20 -A 3 'error:' "$L/build-$name.log" | head -n 80; else tail -n 30 "$L/build-$name.log"; fi
    return 1
  fi
  row "Build: $label" "$(seconds $start)"
}
rm -f "$R"/bin/openttd "$R"/bin/openttd-debug "$R"/bin/openttd_test-debug
build game-debug "the game, debug" openttd debug || finish
build unit-tests "the unit tests" openttd_test debug || finish
build game-release "the game, release" openttd release || finish
for binary in openttd-debug openttd; do
  "$R/bin/$binary" -h > "$L/help-$binary.txt" 2>&1
  status=$?
  [ "$status" -eq 0 ] || { failed "The game, bin/$binary" "openttd -h exit $status (logs/help-$binary.txt)"; finish; }
done

# 2. The tests, each with a home of its own (OpenTTD's personal folder, its config and saves).
mkdir -p "$W/home"
rm -rf "$W/home/unit"; mkdir -p "$W/home/unit"
start=$(date +%s%N)
(cd "$R/bin" && env -u XDG_DATA_HOME -u XDG_CONFIG_HOME -u XDG_CACHE_HOME HOME="$W/home/unit" ./openttd_test-debug) \
  > "$L/unit-tests.log" 2>&1 < /dev/null
status=$?
if [ "$status" -ne 0 ]; then
  failed "Unit tests" "exit $status: $(tail -n 1 "$L/unit-tests.log") (logs/unit-tests.log)"
else
  row "Unit tests" "$(tail -n 1 "$L/unit-tests.log") ($(seconds $start))"
fi

# (OpenTTD's C++ in its CMake build, configured as kpp/run.sh configured the game's conversion: its data files and its
# regression tests' folders, which Regression.cmake runs a game in, and the screens' reference, its game in debug;
# macOS: with SDL3, which OpenTTD's CMake looks for there only so, its game's video SDL3's as the kpp build's)
start=$(date +%s%N)
CONFIG=(-DOPTION_DEDICATED=OFF -DSSE_FOUND=OFF -DCMAKE_DISABLE_FIND_PACKAGE_CURL=OFF -DCMAKE_DISABLE_FIND_PACKAGE_LZO=ON)
for package in Allegro Fluidsynth Harfbuzz ICU OpusFile Soxr OpenGL; do CONFIG+=("-DCMAKE_DISABLE_FIND_PACKAGE_$package=ON"); done
[ -z "$MACOS" ] || CONFIG+=("-DCMAKE_PROJECT_INCLUDE=$HERE/tools/macos-sdl3.cmake")
rm -rf "$B"; mkdir -p "$B"
(cd "$B" && CC=clang CXX=clang++ cmake -G Ninja -DCMAKE_BUILD_TYPE=Debug -DCMAKE_PREFIX_PATH="$SDL3" "${CONFIG[@]}" "$O") \
  > "$L/cpp-configure.log" 2>&1 \
  && ninja -C "$B" language_files baseset_files ai_compat_files gs_compat_files regression_files openttd > "$L/cpp-build.log" 2>&1
status=$?
[ "$status" -eq 0 ] || { failed "OpenTTD's C++" "its CMake build failed, exit $status (logs/cpp-configure.log, logs/cpp-build.log)"; finish; }
row "OpenTTD's C++" "its game in debug and its data files, by its CMake build ($(seconds $start)): the screens' reference"
cp "$R/bin/openttd-debug" "$B/openttd-kpp-debug"
cp "$R/bin/openttd" "$B/openttd-kpp-release"

# (OpenGFX in a personal folder)
withopengfx() { rm -rf "$1"; mkdir -p "$1/$PERSONAL/baseset"; cp -r "$OPENGFX"/. "$1/$PERSONAL/baseset/"; }
H=$W/home/regression
withopengfx "$H"
for mode in debug release; do
  passed=(); broken=()
  start=$(date +%s%N)
  # (the game in OpenTTD's CMake build, where its CI runs it: it finds lang/, baseset/, ai/ and game/ beside it, and
  # `-c regression/regression.cfg` makes regression/ its working folder)
  for t in regression:ai stationlist:ai gs:game gs_compat:game; do
    test=${t%%:*}; folder=${t#*:}
    (cd "$B" && env -u XDG_DATA_HOME -u XDG_CONFIG_HOME -u XDG_CACHE_HOME HOME="$H" timeout 1800 cmake \
      -DOPENTTD_EXECUTABLE="$B/openttd-kpp-$mode" -DEDITBIN_EXECUTABLE= -DREGRESSION_TEST=$test -DSCRIPT_FOLDER=$folder \
      -P "$O/cmake/scripts/Regression.cmake") > "$L/regression-$mode-$test.log" 2>&1 < /dev/null
    if [ $? -eq 0 ]; then
      passed+=("$test")
    else
      broken+=("$test")
      # (its first lines in the job's log too)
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

# 3. The game's first view: a new game (seed 1, OpenTTD's default settings but no rivers, 1280x720) paused as it
# starts, and the screenshot of its main view it then makes (scripts/game_start.scr: `screenshot normal`, the view's
# visible area drawn afresh), through SDL3's offscreen video driver, by each build and by OpenTTD's C++ build of the same
# commit: each kpp build's must be the C++ build's, byte for byte (the same pixels, and the same text of the graphics
# set, NewGRFs and companies in the PNG). (macOS: SDL3's dummy video driver, which draws into memory as the offscreen
# one does: SDL3 makes a window on macOS an OpenGL one wherever its driver can make an OpenGL context, and the offscreen
# driver can, through EGL, which macOS has not: "Could not initialize OpenGL / GLES library", the C++ build's as well.
# The dummy driver has no OpenGL.) The games stop when the screenshot is whole (killed: a game asks before it
# quits); one that has made none in 10 minutes fails. No rivers (openttd.cfg, amount_of_rivers = 0): a river that finds
# a small sea fills it in the order of an unordered_set (landscape.cpp's FlowRiver), which each standard library has its
# own, so one seed's world with rivers differs between libstdc++, libc++, MSVC's library and kpp's. Not the screen as it
# is (`screenshot`, the windows on it too): one of its pixels keeps what an earlier drawing of the view left there,
# which differs between OpenTTD's own C++ builds; the view drawn afresh is the same in every build and run. Before the
# screenshot, `zoomto 3` and `zoomto 2` (zoomed out and in again, as it was) put the view where the game scrolled it:
# a new game's main view starts at the map's north corner (viewport.cpp's InitializeWindowViewport) and goes where
# the game scrolls it only when the drawing thread next draws the windows, so a world made before that drawing came
# had its screenshot of the north corner (OpenTTD's own code; on macOS, the release build, the fastest, in the first of
# its 8 games of a job: kpp/tools/png-diff.py showed the north corner's void and edge).
screen() {
  local name=$1 binary=$2 H=$W/home/screen-$1 driver=offscreen
  local personal=$H/$PERSONAL
  [ -z "$MACOS" ] || driver=dummy
  local png=$personal/screenshot/kpp-screen.png
  withopengfx "$H"; mkdir -p "$personal/scripts"
  printf 'pause\nzoomto 3\nzoomto 2\nscreenshot normal kpp-screen\n' > "$personal/scripts/game_start.scr"
  printf '[game_creation]\namount_of_rivers = 0\n' > "$personal/openttd.cfg"
  (cd "$B" && exec env -u XDG_DATA_HOME -u XDG_CONFIG_HOME -u XDG_CACHE_HOME HOME="$H" SDL_VIDEO_DRIVER=$driver \
    "$binary" -x -G 1 -g -r 1280x720 -v sdl -s null -m null) > "$L/screen-$name.log" 2>&1 < /dev/null &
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
  whole && cp "$png" "$L/screen-$name.png"
}
# A screenshot that differs from the C++ build's: what differs, in the job's log (kpp/tools/png-diff.py: the pixels, the
# palette, the PNG's text), and the end of that game's log.
start=$(date +%s%N)
rm -f "$L"/screen-*.png
screen cpp "$B/openttd"
[ -f "$L/screen-cpp.png" ] || { failed "Screens" "OpenTTD's C++ build made no screenshot (logs/screen-cpp.log)"; finish; }
rounds=${SCREEN_ROUNDS:-1}
differ=()
for ((round = 1; round <= rounds; ++round)); do
  builds=(kpp-debug kpp-release)
  [ "$round" -eq 1 ] || builds+=(cpp)
  for build in "${builds[@]}"; do
    name=$build binary=$B/openttd-$build label="the ${build#kpp-} build"
    [ "$build" != cpp ] || binary=$B/openttd label="the C++ build"
    [ "$round" -eq 1 ] || name=$build-$round label="$label (round $round)"
    screen "$name" "$binary"
    if [ ! -f "$L/screen-$name.png" ]; then
      differ+=("$label made none (logs/screen-$name.log)")
    elif ! cmp -s "$L/screen-cpp.png" "$L/screen-$name.png"; then
      if command -v compare > /dev/null; then
        differ+=("$label's differs: $(compare -metric AE "$L/screen-cpp.png" "$L/screen-$name.png" null: 2>&1) pixels")
      else
        differ+=("$label's differs")
      fi
      echo "== Screens: $label's screenshot (logs/screen-$name.png), against the C++ build's (logs/screen-cpp.png):"
      python3 -I "$HERE/tools/png-diff.py" "$L/screen-cpp.png" "$L/screen-$name.png" 2>&1 | head -n 60
      echo "== Screens: the end of its log (logs/screen-$name.log):"
      tail -n 15 "$L/screen-$name.log"
    fi
  done
done
size=$(file "$L/screen-cpp.png" | sed -n 's/.*, \([0-9]* x [0-9]*\),.*/\1/p')
if [ ${#differ[@]} -ne 0 ]; then
  failed "Screens" "$(IFS=';'; echo "${differ[*]}" | sed 's/;/; /g'), from the C++ build's (logs/screen-*.png)"
else
  what="the debug and the release build's byte for byte the C++ build's"
  [ "$rounds" -eq 1 ] || what="in each of $rounds rounds, the debug, the release and the C++ build's byte for byte the C++ build's first"
  row "Screens" "a new game's first view ($size), $what (logs/screen-*.png, $(seconds $start))"
fi

# 4. The GUI, clicked through: both builds from bin/, where a person runs them, beside the committed data files.
#    (each its screens and output in logs/: gui-MODE/, gui-MODE.log; its personal folder in WORKDIR/gui/. Linux's:
#    gui-test.sh drives an X display, which a Mac has not)
[ -z "$MACOS" ] || row "GUI" "not clicked through on macOS: kpp/gui-test.sh drives an X display, Linux's"
for binary in openttd-debug:debug openttd:release; do
  [ -z "$MACOS" ] || break
  mode=${binary#*:}
  start=$(date +%s%N)
  result=$(OPENGFX=$OPENGFX bash "$HERE/gui-test.sh" "$R/bin/${binary%%:*}" "$W/gui" "$mode" 2>&1 | tail -n 6)
  echo "$result"
  rm -rf "$L/gui-$mode"; cp -r "$W/gui/gui-$mode" "$W/gui/gui-$mode.log" "$L/" 2> /dev/null
  last=$(echo "$result" | grep '^gui-test' | tail -n 1 | sed "s|$W/gui/|logs/|g")
  if echo "$last" | grep -q ', exit 0 ('; then
    row "GUI, $mode" "${last#gui-test * } ($(seconds $start))"
  else
    failed "GUI, $mode" "${last:-gui-test.sh said nothing} (logs/gui-$mode.log, logs/gui-$mode/)"
  fi
done
[ "$failures" -eq 0 ] || finish

# 5. The package: the release build where OpenTTD's flat install puts its binary, with the data files (the scripts'
#    compatibility files, not the regression tests'), its docs and kpp.txt.
version=$("$K" --version | head -n 1)
kpp_version=$(echo "$version" | sed -n 's/^kpp \([^,]*\), commit .*$/\1/p')
kpp_commit=$(echo "$version" | sed -n 's/^kpp .*, commit \([0-9a-f]*\)$/\1/p')
sdl3=$(sed -n 's/^Version: *//p' "$SDL3/lib/pkgconfig/sdl3.pc" 2>/dev/null)
units=$(tail -n 1 "$L/unit-tests.log")
P=$W/package; NAME=openttd-linux-x64
[ -z "$MACOS" ] || NAME=openttd-macos-arm64
rm -rf "$P"; mkdir -p "$P/$NAME/docs"
cp "$R/bin/openttd" "$P/$NAME/"
cp -r "$R/bin/lang" "$R/bin/baseset" "$R/bin/ai" "$R/bin/game" "$R/bin/scripts" "$P/$NAME/"
for f in COPYING.md README.md CREDITS.md CONTRIBUTING.md changelog.md known-bugs.md; do cp "$R/$f" "$P/$NAME/"; done
for f in admin_network.md debugging_desyncs.md desync.md directory_structure.md eints.md fonts.md game_coordinator.md \
  linkgraph.md logging_and_performance_metrics.md multiplayer.md savegame_format.md symbol_server.md obg_format.txt \
  obm_format.txt obs_format.txt; do [ ! -f "$R/docs/$f" ] || cp "$R/docs/$f" "$P/$NAME/docs/"; done
if [ -n "$MACOS" ]; then
  cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: the game for macOS on Apple silicon (arm64), built by $version
from https://github.com/kovarex/OpenTTD/tree/$COMMIT, OpenTTD in kpp (https://github.com/kovarex/kpp).

Run it as OpenTTD, from a terminal (it is a program, not an application bundle): ./openttd starts the
game, ./openttd -D a dedicated server (macOS 11 or later). It needs a graphics set, as OpenTTD does:
OpenGFX (https://www.openttd.org/downloads/opengfx-releases/latest), unpacked into baseset/ or
~/Documents/OpenTTD/baseset/; started without one, it asks to download it.
Its window is SDL3's (SDL3 $sdl3, linked in): OpenTTD's own macOS window is Cocoa's, in Objective-C++,
which kpp does not read. Its fonts, text layout, sound and music are macOS's own, as OpenTTD's are there
(CoreText, AudioUnit, AudioToolbox). libpng and liblzma are linked into it; zlib and curl are the system's.
Not in this build: OpenGL, the SSE blitters (x86's).
It is not signed by a developer (only ad hoc, as every arm64 program is): a copy downloaded by a browser runs
once its quarantine is removed, xattr -dr com.apple.quarantine on this folder.

Tested before it was packaged, with this build and with a debug build of the same commit: OpenTTD's
unit tests ($units), its four regression tests, and the first view of a new game, which must be the one
OpenTTD's C++ build of the same OpenTTD commit shows, byte for byte.

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
else
  cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: the game for Linux x86-64, built by $version
from https://github.com/kovarex/OpenTTD/tree/$COMMIT, OpenTTD in kpp (https://github.com/kovarex/kpp).

Run it as OpenTTD: ./openttd starts the game, ./openttd -D a dedicated server. It needs a graphics
set, as OpenTTD does: OpenGFX (https://www.openttd.org/downloads/opengfx-releases/latest), unpacked
into baseset/ or ~/.local/share/openttd/baseset/; started without one, it asks to download it.
SDL3 $sdl3 is linked in, and finds the system's X11 or Wayland, and its ALSA, PulseAudio or
PipeWire, as it starts. It uses the system's FreeType, Fontconfig, libcurl, libpng, zlib and liblzma,
and glibc 2.39 or later. Not in this build: OpenGL, HarfBuzz and ICU (OpenTTD's own text layout),
FluidSynth (music needs an external MIDI player, such as timidity), the SSE blitters.

Tested before it was packaged, with this build and with a debug build of the same commit: OpenTTD's
unit tests ($units), its four regression tests, the first view of a new game, which must be the one
OpenTTD's C++ build of the same OpenTTD commit shows, byte for byte, and a click through the GUI
(each menu of the main toolbar, and the Exit dialog).

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
fi
tar -C "$P" -cJf "$P/$NAME.tar.xz" "$NAME"
{
  echo "OPENTTD_REVISION=$REV"
  echo "RELEASE=$RELEASE"
  echo "KPP_VERSION=$kpp_version"
  echo "KPP_COMMIT=$kpp_commit"
} > "$P/release.env"
row "Package" "$NAME.tar.xz ($(du -h "$P/$NAME.tar.xz" | cut -f1))"
finish
