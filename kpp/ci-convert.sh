#!/bin/bash
# OpenTTD in kpp converted from OpenTTD's C++ (kpp/upstream.txt's commit) by run.sh's pipeline, then tested and packaged,
# on Linux, or on a Mac with --macos: what .github/workflows/kpp.yml's macos job runs (the committed tree has no macOS
# branches yet), and what runs by hand the same way. The committed tree is built and tested by kpp/ci.sh (Linux) and
# kpp/ci-windows.sh (Windows).
#   1. run.sh's pipeline: the check and the build of the IR of the converted tree must find no error, and the port of
#      nlohmann json must print what nlohmann json does.
#   2. kpp builds OpenTTD's unit tests, and the dedicated server (--game: the game) in debug and in release (kpp
#      --release).
#   3. The unit tests must all pass, and OpenTTD's four regression tests, run by its cmake/scripts/Regression.cmake as
#      its own CI runs them, must pass with both builds. --game: the first view of a new game, a screenshot, must be
#      the one OpenTTD's C++ build of the same commit makes, byte for byte, with both builds.
#   4. The release build is packaged as OpenTTD packages its Linux build (flat: the binary beside lang/, baseset/,
#      ai/, game/, scripts/ and the docs), with the converted kpp tree it was built from beside it.
# usage: kpp/ci-convert.sh KPP WORKDIR [--game] [--macos]
#   --macos: the macOS tree (run.sh --macos), on a Mac (Apple silicon) with kpp's release for macOS, which builds with its
#   bundled toolchain; liblzma and libpng are Homebrew's, linked statically (zlib is the system's), with the frameworks
#   OpenTTD's CMake links and iconv; the package is laid out as Linux's. --macos --game: the game, SDL3 linked in as on
#   Linux, with the frameworks its sdl3.pc names; curl is the SDK's, the system's library; OpenTTD's personal folder,
#   where the tests put OpenGFX and the screen's settings, is ~/Documents/OpenTTD.
#   KPP, KPP_ROOT and KPP_CLANG as for run.sh; KPP no older than kpp-version.txt's minimum. OPENGFX: a directory with
#   OpenGFX (its opengfx-*.tar, as OpenGFX's zip holds it), the graphics set the regression tests need; without it they
#   do not run, the run says so, and it makes no package. --game: the game (run.sh --game), SDL3 linked in from the
#   static library CMake found (SDL3 built from its source: CMAKE_PREFIX_PATH), FreeType, Fontconfig and curl the
#   system's; ImageMagick's compare, where it is, counts the pixels of a screen that differs.
# Writes WORKDIR/summary.md, the run's results (the workflow shows it), and WORKDIR/package/: the release's files, its
# notes (notes.md) and its names (release.env). The exit status is 0 only when every step passed.
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
# (OpenTTD's C++: OPENTTD, a checkout of the commit kpp/upstream.txt names, which kpp/convert.sh makes; this checkout
# has its kpp)
O=$(realpath "${OPENTTD:?OPENTTD names the C++ checkout of OpenTTD, which kpp/convert.sh makes}")
usage() { echo "usage: kpp/ci-convert.sh KPP WORKDIR [--game] [--macos]"; exit 2; }
[ $# -ge 2 ] || usage
K=$(realpath "$1"); W=$(realpath -m "$2"); shift 2
GAME=; MACOS=
for option in "$@"; do
  case $option in
    --game) GAME=1 ;;
    --macos) MACOS=1 ;;
    *) usage ;;
  esac
done
# (what is built: the dedicated server, or the game, which is a dedicated server too, `openttd -D`)
if [ -n "$GAME" ]; then WHAT=game; else WHAT=server; fi
if [ -n "$MACOS" ]; then SYSTEM="macOS arm64"; else SYSTEM="Linux x86-64"; fi
L=$W/logs; B=$W/cmake; T=$W/out/src
rows=()
failures=0
row() { rows+=("| $1 | $2 |"); echo "== $1: $2"; }
failed() { failures=$((failures + 1)); row "$1" "**failed**: $2"; }
summary() {
  {
    echo "### OpenTTD in kpp, $SYSTEM${GAME:+, the game}"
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
    echo "ci-convert.sh: $failures step(s) failed"
    exit 1
  fi
  echo "ci-convert.sh: ALL PASSED"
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

# 1. The pipeline.
start=$(date +%s%N)
bash "$HERE/run.sh" "$K" "$W" ${GAME:+--game} ${MACOS:+--macos} 2>&1 | tee "$L/run.log"
status=${PIPESTATUS[0]}
REV=$(sed -n 's/^const std::string _openttd_revision = "\(.*\)";$/\1/p' "$B/generated/rev.cpp" 2>/dev/null)
# (a release's name, as kpp/ci.sh's: OpenTTD's revision, which is its C++ commit's, and this branch's commit)
COMMIT=$(git -C "$(dirname "$HERE")" rev-parse HEAD)
RELEASE=$REV-${COMMIT:0:7}
front=$(errors "$L/check-final.log"); codegen=$(errors "$L/codegen.log")
if [ "$status" -ne 0 ] || [ "$front" != 0 ] || [ "$codegen" != 0 ]; then
  failed "Conversion" "run.sh exit $status (logs/run.log); errors: the check $front, the build of the IR $codegen (logs/check-final.log, logs/codegen.log)"
  finish
fi
converted=$(grep -m 1 '^convert: ' "$L/run.log")
if [ -n "$MACOS" ]; then json="the json port is the Linux run's to check"
else json="the json port prints nlohmann json's $(wc -l < "$W/json/check-cpp.txt") lines"; fi
row "Conversion" "the converter wrote $(echo "$converted" | sed -n 's/.*Files written: \([0-9]*\).*/\1/p') kpp files in \
$(echo "$converted" | sed -n 's/^convert: exit 0, \([0-9.]*\) s.*/\1/p') s ($(echo "$converted" | sed -n 's/.*parse errors: \([0-9]*\) in \([0-9]*\) files.*/\1 parse errors in \2/p') \
of the files it read); the check and the build of the IR find no error ($(errors "$L/check-raw.log") before the fix \
passes); $json; $(seconds $start) in all"

# 2. The builds. The libraries are those OpenTTD's CMake found (zlib, liblzma, libpng; --game FreeType, Fontconfig and
#    curl too, and SDL3's static library, with the system libraries it needs, libm, and the include folders of the
#    libraries, includes.txt, which run.sh's checks had); the server or the game is the tree without src/tests/, and the
#    unit tests the tree without OpenTTD's main (os/unix/unix_main.kpp, macOS's os/macosx/osx_main.kpp: C++'s
#    openttd_test has none).
#    (macOS: Homebrew's liblzma and libpng are the archives beside the libraries CMake found, so that the package runs
#    on a Mac without Homebrew, or in Homebrew's lib/ where CMake found the SDK's library (macOS 15's SDK has a liblzma,
#    liblzma.tbd): the headers of liblzma and libpng are Homebrew's, run.sh's cinclude/. zlib is the SDK's, the
#    system's library, and so is the game's curl. The frameworks are those OpenTTD's CMake links and those of the
#    headers the tree imports (the game: and SDL3's), and iconv is the system's, which OpenTTD's CMake links too.)
LIBS=()
names=(ZLIB_LIBRARY_RELEASE LIBLZMA_LIBRARY_RELEASE PNG_LIBRARY_RELEASE)
if [ -n "$GAME" ] && [ -n "$MACOS" ]; then names+=(CURL_LIBRARY_RELEASE)
elif [ -n "$GAME" ]; then names+=(FREETYPE_LIBRARY_RELEASE Fontconfig_LIBRARY CURL_LIBRARY_RELEASE); fi
for name in "${names[@]}"; do
  library=$(sed -n "s/^$name:FILEPATH=//p" "$B/CMakeCache.txt")
  [ -f "$library" ] || { failed "Builds" "OpenTTD's CMake found no $name"; finish; }
  if [ -n "$MACOS" ] && { [ "$name" = LIBLZMA_LIBRARY_RELEASE ] || [ "$name" = PNG_LIBRARY_RELEASE ]; }; then
    archive=${library%.*}.a
    [ -f "$archive" ] || archive=$(brew --prefix)/lib/$(basename "${library%.*}").a
    [ -f "$archive" ] || { failed "Builds" "no static library beside $library or in Homebrew's lib/ ($archive)"; finish; }
    library=$archive
  fi
  LIBS+=(--lib "$library")
done
if [ -n "$GAME" ]; then
  # (SDL3's static library beside the SDL3 CMake found, and the libraries its sdl3.pc says it links: a build of it
  # loads its video and sound backends, X11, Wayland, ALSA, PulseAudio, PipeWire, when it starts, by dlopen; on macOS,
  # the frameworks it links, Cocoa's, Metal's, CoreAudio's, ..., as `-Wl,-framework,X` or `-framework X`)
  sdl3dir=$(sed -n 's/^SDL3_DIR:PATH=//p' "$B/CMakeCache.txt")
  sdl3=$(realpath -m "$sdl3dir/../../libSDL3.a"); pc=$(realpath -m "$sdl3dir/../../pkgconfig/sdl3.pc")
  [ -f "$sdl3" ] && [ -f "$pc" ] || { failed "Builds" "no SDL3 static library and sdl3.pc beside the SDL3 OpenTTD's CMake found ($sdl3dir)"; finish; }
  LIBS+=(--lib "$sdl3")
  read -r -a flags <<< "$(sed -n 's/^Libs\(\.private\)\{0,1\}: *//p' "$pc" | tr '\n' ' ')"
  for ((i = 0; i < ${#flags[@]}; ++i)); do
    case ${flags[i]} in
      -lSDL3 | -L*) ;;
      -l* | -pthread | -Wl,-framework,* | -Wl,-weak_framework,*) LIBS+=(--lib "${flags[i]}") ;;
      -framework | -weak_framework) LIBS+=(--lib "-Wl,${flags[i]},${flags[i + 1]}"); i=$((i + 1)) ;;
    esac
  done
  while read -r folder; do LIBS+=(--cinclude "$folder"); done < "$W/includes.txt"
fi
MAIN=$T/os/unix/unix_main.kpp
if [ -n "$MACOS" ]; then
  MAIN=$T/os/macosx/osx_main.kpp
  for framework in AudioToolbox AudioUnit Cocoa QuartzCore CoreFoundation CoreServices ApplicationServices CoreText; do
    LIBS+=(--lib "-Wl,-framework,$framework")
  done
  LIBS+=(--lib -liconv --cinclude "$W/cinclude")
  if [ -n "$GAME" ]; then system="zlib and curl the system's"; sdl=", and SDL3's static library"
  else system="zlib the system's"; sdl=; fi
  row "Libraries" "$system, liblzma and libpng Homebrew's, static$sdl: ${LIBS[*]}"
fi
NOTESTS=()
for f in "$T"/tests/*.kpp; do NOTESTS+=(--exclude "$f"); done
build() {
  local name=$1 label=$2; shift 2
  local start=$(date +%s%N)
  "$K" --errors 0 "$@" "${LIBS[@]}" "$T" > "$L/build-$name.log" 2>&1
  local status=$?
  if [ "$status" -ne 0 ]; then
    failed "Build: $label" "kpp exit $status, $(errors "$L/build-$name.log") errors (logs/build-$name.log)"
    return 1
  fi
  row "Build: $label" "$(seconds $start)"
}
rm -rf "$W/bin"; mkdir -p "$W/bin/debug" "$W/bin/release" "$W/bin/tests"
build $WHAT-debug "the $WHAT, debug" --exe "$W/bin/debug/openttd" "${NOTESTS[@]}" || finish
build $WHAT-release "the $WHAT, release" --release --exe "$W/bin/release/openttd" "${NOTESTS[@]}" || finish
build unit-tests "the unit tests" --tests --exe "$W/bin/tests/openttd_test" --exclude "$MAIN" || finish
for mode in debug release; do
  "$W/bin/$mode/openttd" -h > "$L/help-$mode.txt" 2>&1
  status=$?
  if [ "$status" -ne 0 ]; then
    failed "The $WHAT, $mode" "openttd -h exit $status (logs/help-$mode.txt)"
    finish
  fi
done

# 3. The tests, each with a home of its own (OpenTTD's personal directory, its config and saves).
mkdir -p "$W/home"
rm -rf "$W/home/unit"; mkdir -p "$W/home/unit"
start=$(date +%s%N)
(cd "$W/bin/tests" && env -u XDG_DATA_HOME -u XDG_CONFIG_HOME -u XDG_CACHE_HOME HOME="$W/home/unit" ./openttd_test) \
  > "$L/unit-tests.log" 2>&1
status=$?
if [ "$status" -ne 0 ]; then
  failed "Unit tests" "exit $status: $(tail -n 1 "$L/unit-tests.log") (logs/unit-tests.log)"
else
  row "Unit tests" "$(tail -n 1 "$L/unit-tests.log") ($(seconds $start))"
fi

# (OpenTTD's data files for the servers: the languages, its base set files, the scripts' compatibility files and the
# regression tests' scripts and saves, from its C++ build's targets, which build its host tool strgen)
start=$(date +%s%N)
ninja -C "$B" language_files baseset_files ai_compat_files gs_compat_files regression_files > "$L/data-files.log" 2>&1
status=$?
if [ "$status" -ne 0 ]; then
  failed "Data files" "ninja exit $status (logs/data-files.log)"
  finish
fi
row "Data files" "OpenTTD's languages, base set and script files, from its CMake build ($(seconds $start))"

regression=0
if [ -z "${OPENGFX:-}" ]; then
  row "Regression tests" "not run: no OpenGFX (OPENGFX)"
else
  ls "$OPENGFX"/*.tar > /dev/null 2>&1 || { failed "Regression tests" "OPENGFX ($OPENGFX) has no OpenGFX .tar"; finish; }
  # (OpenGFX in the personal folder, which on macOS is ~/Documents/OpenTTD, OpenTTD's PERSONAL_DIR there)
  H=$W/home/regression
  if [ -n "$MACOS" ]; then personal=$H/Documents/OpenTTD; else personal=$H/.local/share/openttd; fi
  rm -rf "$H"; mkdir -p "$personal/baseset"
  cp -r "$OPENGFX"/. "$personal/baseset/"
  for mode in debug release; do
    passed=(); broken=()
    start=$(date +%s%N)
    # (the server in OpenTTD's CMake build, where its CI runs it: OpenTTD finds lang/, baseset/, ai/ and game/ beside
    # its binary, and its working folder is the config's, regression/. From bin/, the first run's servers stopped at
    # "No available language packs", 2026-12-05)
    cp "$W/bin/$mode/openttd" "$B/openttd-kpp-$mode"
    for t in regression:ai stationlist:ai gs:game gs_compat:game; do
      test=${t%%:*}; folder=${t#*:}
      (cd "$B" && env -u XDG_DATA_HOME -u XDG_CONFIG_HOME -u XDG_CACHE_HOME HOME="$H" timeout 1800 cmake \
        -DOPENTTD_EXECUTABLE="$B/openttd-kpp-$mode" -DEDITBIN_EXECUTABLE= -DREGRESSION_TEST=$test -DSCRIPT_FOLDER=$folder \
        -P "$O/cmake/scripts/Regression.cmake") > "$L/regression-$mode-$test.log" 2>&1
      if [ $? -eq 0 ]; then
        passed+=("$test")
      else
        broken+=("$test")
        # (its first lines in the job's log too: the logs artifact is not always at hand)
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

# (--game) The game's first view: a new game (seed 1, OpenTTD's default settings but no rivers, 1280x720) paused as it
# starts, and the screenshot of its main view it then makes (scripts/game_start.scr: `screenshot normal`, the view's
# visible area drawn afresh), through SDL3's offscreen video driver (macOS: its dummy one, below), by each build and by
# OpenTTD's C++ build of the same commit (its CMake build, Debug): each kpp build's must be the C++ build's, byte for
# byte (the same pixels, and the same text of the graphics set, NewGRFs and companies in the PNG). The games stop when
# the screenshot is whole (killed: a game asks before it quits); one that has made none in 10 minutes fails. No rivers
# (openttd.cfg, amount_of_rivers = 0):
# a river that finds a small sea fills it in the order of an unordered_set (landscape.cpp's FlowRiver), which each
# standard library has its own, so one seed's world with rivers differs between libstdc++, libc++, MSVC's library and
# kpp's (seed 1's world does). Not the screen as it is (`screenshot`, the windows on it too): one of its pixels keeps
# what an earlier drawing of the view left there, which depends on how the game's thread and the drawing ran, so it
# differs between OpenTTD's own C++ builds (its release build's is another colour than its debug build's, and one
# binary has shown three colours there, run after run), where the view drawn afresh is the same in every build and run.
# (macOS: SDL3's dummy video driver, which draws into memory as the offscreen one does: SDL3 makes a window on macOS an
# OpenGL one wherever its driver can make an OpenGL context (SDL_video.c's SDL_DefaultGraphicsBackends), and the offscreen
# driver can, through EGL, which macOS has not: "SDL3: Couldn't allocate a window to draw on: Could not initialize
# OpenGL / GLES library", OpenTTD's C++ build's as well. The dummy driver has no OpenGL.)
screen() {
  local name=$1 binary=$2 H=$W/home/screen-$1 personal driver=offscreen
  if [ -n "$MACOS" ]; then personal=$H/Documents/OpenTTD driver=dummy; else personal=$H/.local/share/openttd; fi
  local png=$personal/screenshot/kpp-screen.png
  rm -rf "$H"; mkdir -p "$personal/baseset" "$personal/scripts"
  cp -r "$OPENGFX"/. "$personal/baseset/"
  printf 'pause\nscreenshot normal kpp-screen\n' > "$personal/scripts/game_start.scr"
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
if [ -n "$GAME" ]; then
  start=$(date +%s%N)
  ninja -C "$B" openttd > "$L/cpp-game.log" 2>&1
  status=$?
  [ "$status" -eq 0 ] || { failed "Screens" "OpenTTD's C++ build of the game: ninja exit $status (logs/cpp-game.log)"; finish; }
  built=$(seconds $start)
  start=$(date +%s%N)
  rm -f "$L"/screen-*.png
  cp "$W/bin/debug/openttd" "$B/openttd-kpp-debug"
  cp "$W/bin/release/openttd" "$B/openttd-kpp-release"
  screen cpp "$B/openttd"
  [ -f "$L/screen-cpp.png" ] || { failed "Screens" "OpenTTD's C++ build made no screenshot (logs/screen-cpp.log)"; finish; }
  differ=()
  for build in kpp-debug kpp-release; do
    screen $build "$B/openttd-$build"
    if [ ! -f "$L/screen-$build.png" ]; then
      differ+=("the ${build#kpp-} build made none (logs/screen-$build.log)")
    elif cmp -s "$L/screen-cpp.png" "$L/screen-$build.png"; then
      continue
    elif command -v compare > /dev/null; then
      differ+=("the ${build#kpp-} build's differs: $(compare -metric AE "$L/screen-cpp.png" "$L/screen-$build.png" null: 2>&1) pixels")
    else
      differ+=("the ${build#kpp-} build's differs")
    fi
  done
  size=$(file "$L/screen-cpp.png" | sed -n 's/.*, \([0-9]* x [0-9]*\),.*/\1/p')
  if [ ${#differ[@]} -ne 0 ]; then
    failed "Screens" "$(IFS=';'; echo "${differ[*]}" | sed 's/;/; /g'), from the C++ build's (logs/screen-*.png)"
    finish
  fi
  row "Screens" "a new game's first view ($size), the debug and the release build's byte for byte the C++ build's \
(logs/screen-*.png; OpenTTD's C++ build $built, the screens $(seconds $start))"
fi

# 4. The package: the release build (the game, or the server) where OpenTTD's flat install puts its binary, with its
#    data files (the scripts' compatibility files, not the regression tests'), its docs and kpp.txt; and the converted
#    tree it was built from.
version=$("$K" --version | head -n 1)
P=$W/package
if [ -n "$MACOS" ] && [ -n "$GAME" ]; then NAME=openttd-$RELEASE-macos-arm64; SOURCE=openttd-$RELEASE-kpp-source-macos
elif [ -n "$MACOS" ]; then NAME=openttd-$RELEASE-macos-arm64-dedicated; SOURCE=openttd-$RELEASE-kpp-source-macos
elif [ -n "$GAME" ]; then NAME=openttd-$RELEASE-linux-x86_64; SOURCE=openttd-$RELEASE-kpp-source
else NAME=openttd-$RELEASE-linux-x86_64-dedicated; SOURCE=openttd-$RELEASE-kpp-source; fi
rm -rf "$P"; mkdir -p "$P/$NAME/ai" "$P/$NAME/game" "$P/$NAME/docs"
cp "$W/bin/release/openttd" "$P/$NAME/"
cp -r "$B/lang" "$B/baseset" "$O/bin/scripts" "$P/$NAME/"
cp "$B"/ai/*.nut "$P/$NAME/ai/"
cp "$B"/game/*.nut "$P/$NAME/game/"
for f in COPYING.md README.md CREDITS.md CONTRIBUTING.md changelog.md known-bugs.md; do cp "$O/$f" "$P/$NAME/"; done
for f in admin_network.md debugging_desyncs.md desync.md directory_structure.md eints.md fonts.md game_coordinator.md \
  linkgraph.md logging_and_performance_metrics.md multiplayer.md savegame_format.md symbol_server.md obg_format.txt \
  obm_format.txt obs_format.txt; do cp "$O/docs/$f" "$P/$NAME/docs/"; done
units=$(tail -n 1 "$L/unit-tests.log")
if [ -n "$MACOS" ] && [ -n "$GAME" ]; then
  cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: the game for macOS on Apple silicon (arm64), built by $version
from OpenTTD's C++ converted to kpp (https://github.com/kovarex/kpp), by the pipeline of
https://github.com/kovarex/OpenTTD/tree/kpp/kpp at $(git -C "$HERE" rev-parse HEAD).

Run it as OpenTTD, from a terminal (it is a program, not an application bundle): ./openttd starts the
game, ./openttd -D a dedicated server. It needs a graphics set, as OpenTTD does: OpenGFX
(https://www.openttd.org/downloads/opengfx-releases/latest), unpacked into baseset/ or
~/Documents/OpenTTD/baseset/; started without one, it asks to download it.
Its window is SDL3's (SDL3 $(sed -n 's/^Version: *//p' "$pc"), linked in): OpenTTD's own macOS window is Cocoa's, in
Objective-C++, which kpp does not read. Its fonts, text layout, sound and music are macOS's own, as
OpenTTD's are there (CoreText, AudioUnit, AudioToolbox). liblzma and libpng are linked into it; it was
built on macOS $(sw_vers -productVersion). Not in this build: OpenGL, the SSE blitters (x86's).
It is not signed by a developer (only ad hoc, as every arm64 program is): a copy downloaded by a browser runs
once its quarantine is removed, xattr -dr com.apple.quarantine on this folder.

Tested before it was packaged: OpenTTD's unit tests ($units), its four regression tests, and the
first view of a new game, which must be the one OpenTTD's C++ build of the same commit shows through
SDL3, byte for byte; with this build and with a debug build of the same tree. $SOURCE.tar.xz, beside
this package in its release, is the kpp code it was built from.

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
elif [ -n "$MACOS" ]; then
  cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: its dedicated server for macOS on Apple silicon (arm64), built by $version
from OpenTTD's C++ converted to kpp (https://github.com/kovarex/kpp), by the pipeline of
https://github.com/kovarex/OpenTTD/tree/kpp/kpp at $(git -C "$HERE" rev-parse HEAD).

Run it as OpenTTD: ./openttd -D starts a dedicated server. It needs a graphics set, as OpenTTD does:
OpenGFX (https://www.openttd.org/downloads/opengfx-releases/latest), unpacked into baseset/ or
~/Documents/OpenTTD/baseset/. liblzma and libpng are linked into it; it was built on macOS $(sw_vers -productVersion).
It is not signed by a developer (only ad hoc, as every arm64 program is): a copy downloaded by a browser runs
once its quarantine is removed, xattr -dr com.apple.quarantine on this folder.

Tested before it was packaged: OpenTTD's unit tests ($units) and its four regression tests, with this
build and with a debug build of the same tree. $SOURCE.tar.xz, beside this package
in its release, is the kpp code it was built from.

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
elif [ -n "$GAME" ]; then
  cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: the game for Linux x86-64, built by $version
from OpenTTD's C++ converted to kpp (https://github.com/kovarex/kpp), by the pipeline of
https://github.com/kovarex/OpenTTD/tree/kpp/kpp at $(git -C "$HERE" rev-parse HEAD).

Run it as OpenTTD: ./openttd starts the game, ./openttd -D a dedicated server. It needs a graphics
set, as OpenTTD does: OpenGFX (https://www.openttd.org/downloads/opengfx-releases/latest), unpacked
into baseset/ or ~/.local/share/openttd/baseset/; started without one, it asks to download it.
SDL3 $(sed -n 's/^Version: *//p' "$pc") is linked in, and finds the system's X11 or Wayland, and its ALSA, PulseAudio or
PipeWire, as it starts. It uses the system's FreeType, Fontconfig, libcurl, libpng, zlib and liblzma,
and glibc 2.39 or later. Not in this build: OpenGL, HarfBuzz and ICU (OpenTTD's own text layout),
FluidSynth (music needs an external MIDI player, such as timidity), the SSE blitters.

Tested before it was packaged: OpenTTD's unit tests ($units), its four regression tests, and the
first view of a new game, which must be the one OpenTTD's C++ build of the same commit shows, byte
for byte; with this build and with a debug build of the same tree. $SOURCE.tar.xz,
beside this package in its release, is the kpp code it was built from.

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
else
  cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: its dedicated server for Linux x86-64, built by $version
from OpenTTD's C++ converted to kpp (https://github.com/kovarex/kpp), by the pipeline of
https://github.com/kovarex/OpenTTD/tree/kpp/kpp at $(git -C "$HERE" rev-parse HEAD).

Run it as OpenTTD: ./openttd -D starts a dedicated server. It needs a graphics set, as OpenTTD does:
OpenGFX (https://www.openttd.org/downloads/opengfx-releases/latest), unpacked into baseset/ or
~/.local/share/openttd/baseset/. It uses the system's libpng, zlib and liblzma, and glibc 2.39 or later.

Tested before it was packaged: OpenTTD's unit tests ($units) and its four regression tests, with this
build and with a debug build of the same tree. $SOURCE.tar.xz, beside this package
in its release, is the kpp code it was built from.

OpenTTD is licensed under the GNU General Public License version 2.0 (COPYING.md).
EOF
fi
tar -C "$P" -cJf "$P/$NAME.tar.xz" "$NAME"
tar -C "$W/out" -cJf "$P/$SOURCE.tar.xz" --transform "s,^,openttd-$REV-kpp/," src CONVERSION.md
(cd "$P" && sha256sum "$NAME.tar.xz" "$SOURCE.tar.xz" > SHA256SUMS)
kpp_version=$(echo "$version" | sed -n 's/^kpp \([^,]*\), commit .*$/\1/p')
kpp_commit=$(echo "$version" | sed -n 's/^kpp .*, commit \([0-9a-f]*\)$/\1/p')
# (macOS: the release notes' line, notes-macos.md, which the publish job adds to the Linux job's notes)
if [ -n "$MACOS" ] && [ -n "$GAME" ]; then
  cat > "$P/notes-macos.md" <<EOF
- \`$NAME.tar.xz\`: the game for macOS on Apple silicon (\`./openttd\`, from a terminal; \`./openttd -D\`, a dedicated server), built by kpp $kpp_version with its bundled toolchain, laid out as the Linux one: its window SDL3's (SDL3 $(sed -n 's/^Version: *//p' "$pc") linked in; OpenTTD's own Cocoa window is Objective-C++), its fonts, text layout, sound and music macOS's own, liblzma and libpng linked in; not signed (remove its quarantine: \`xattr -dr com.apple.quarantine\`); tested with OpenTTD's unit tests ($units), its four regression tests, and the first view of a new game, byte for byte the one OpenTTD's C++ build of this commit makes through SDL3, with this build and with a debug build. \`$SOURCE.tar.xz\`: the kpp code it was built from, OpenTTD's macOS sources converted.
EOF
  row "Package" "$NAME.tar.xz ($(du -h "$P/$NAME.tar.xz" | cut -f1)), $SOURCE.tar.xz ($(du -h "$P/$SOURCE.tar.xz" | cut -f1))"
  finish
fi
if [ -n "$MACOS" ]; then
  cat > "$P/notes-macos.md" <<EOF
- \`$NAME.tar.xz\`: the server for macOS on Apple silicon, built by kpp $kpp_version with its bundled toolchain, laid out as the Linux one (\`./openttd -D\`), liblzma and libpng linked in, not signed (remove its quarantine: \`xattr -dr com.apple.quarantine\`); tested with OpenTTD's unit tests ($units) and its four regression tests, with this build and with a debug build. \`$SOURCE.tar.xz\`: the kpp code it was built from, OpenTTD's macOS sources converted.
EOF
  row "Package" "$NAME.tar.xz ($(du -h "$P/$NAME.tar.xz" | cut -f1)), $SOURCE.tar.xz ($(du -h "$P/$SOURCE.tar.xz" | cut -f1))"
  finish
fi
{
  echo "OPENTTD_REVISION=$REV"
  echo "RELEASE=$RELEASE"
  echo "KPP_VERSION=$kpp_version"
  echo "KPP_COMMIT=$kpp_commit"
} > "$P/release.env"
# (the release's notes: this line and the Linux package's; the Windows job's notes-windows.md and the macOS job's
# notes-macos.md add their packages')
if [ -n "$GAME" ]; then
  cat > "$P/notes.md" <<EOF
OpenTTD, the game, for Linux and Windows x86-64 and for macOS on Apple silicon (each a dedicated server too, \`-D\`), built by kpp $kpp_version (kovarex/kpp@$kpp_commit) from this commit: OpenTTD's C++ converted to kpp by [kpp/run.sh](https://github.com/kovarex/OpenTTD/blob/kpp/kpp/README.md), with no error. Each needs a graphics set, as OpenTTD does: [OpenGFX](https://www.openttd.org/downloads/opengfx-releases/latest) in \`baseset/\`.

- \`$NAME.tar.xz\`: the game for Linux x86-64 (\`./openttd\`; \`./openttd -D\`, a dedicated server), laid out as OpenTTD's Linux build, SDL3 $(sed -n 's/^Version: *//p' "$pc") linked in (X11 or Wayland, ALSA, PulseAudio or PipeWire, found as it starts), with the system's FreeType, Fontconfig, libcurl, libpng, zlib and liblzma (glibc 2.39 or later); tested with OpenTTD's unit tests ($units), its four regression tests, and the first view of a new game, byte for byte the one OpenTTD's C++ build of this commit makes, with this build and with a debug build. \`$SOURCE.tar.xz\`: the kpp code it was built from, OpenTTD's Linux sources converted.
EOF
else
  cat > "$P/notes.md" <<EOF
OpenTTD's dedicated server for Linux and Windows x86-64, built by kpp $kpp_version (kovarex/kpp@$kpp_commit) from this commit: OpenTTD's C++ converted to kpp by [kpp/run.sh](https://github.com/kovarex/OpenTTD/blob/kpp/kpp/README.md), with no error. Each needs a graphics set, as OpenTTD does: [OpenGFX](https://www.openttd.org/downloads/opengfx-releases/latest) in \`baseset/\`.

- \`$NAME.tar.xz\`: the server for Linux x86-64, laid out as OpenTTD's Linux build (\`./openttd -D\`), with the system's libpng, zlib and liblzma (glibc 2.39 or later); tested with OpenTTD's unit tests ($units) and its four regression tests, with this build and with a debug build. \`$SOURCE.tar.xz\`: the kpp code it was built from, OpenTTD's Linux sources converted.
EOF
fi
row "Package" "$NAME.tar.xz ($(du -h "$P/$NAME.tar.xz" | cut -f1)), $SOURCE.tar.xz ($(du -h "$P/$SOURCE.tar.xz" | cut -f1))"
finish
