#!/bin/bash
# OpenTTD to kpp: the whole pipeline, from this checkout's C++ to `kpp --check` of the converted tree (README.md).
# usage: kpp/run.sh KPP WORKDIR [--keep] [--windows | --macos] [--game]
#   KPP        a kpp binary at compiler/build/kpp of a kovarex/kpp checkout: the fix passes run that checkout's
#              programs/factorio and tools/unused scripts (KPP_ROOT=DIR names another checkout)
#   WORKDIR    OpenTTD's CMake build, the tree, the converted tree and the logs; the CMake build is kept between runs
#   --keep     the converted tree and the converter's report then replace kpp/converted/ (Linux's tree)
#   --windows  the Windows tree, on Linux: OpenTTD's CMake cross-configured with Ubuntu's MinGW-w64 (tools/mingw-w64.cmake,
#              its host tools from the Linux configuration) gives the Windows sources, -D flags and generated files;
#              the converter converts for Windows, and kpp checks the tree and builds its IR for windows-gnu with
#              MinGW-w64's headers (and libpng's and liblzma's, which Ubuntu has for Linux only, from Linux's). The json
#              port is the Linux run's to check.
#   --macos    the macOS tree, on a Mac (Apple silicon): OpenTTD's CMake configured there gives the macOS sources and -D
#              flags (src/os/macosx/, unix.cpp; macos.mm, Objective-C++, is not converted: added/src/os/macosx/ has what
#              the server needs of it, in kpp); the converter converts with Apple's clang's predefined macros, and kpp,
#              with its bundled clang and the SDK, checks the tree and builds its IR for macOS. The json port is the
#              Linux run's to check. --macos --game: the game's video and sound drivers SDL3's as on Linux (OpenTTD's
#              macOS video driver is Cocoa's, Objective-C++, which kpp does not read: tools/macos-sdl3.cmake makes
#              OpenTTD's CMake look for SDL3 there too), its fonts, text layout, sound and music macOS's own (CoreText,
#              AudioUnit, AudioToolbox: OpenTTD's WITH_COCOA, C++ over C APIs), its HTTP curl's, the SDK's.
#   --game     the game, not the dedicated server: OpenTTD's CMake without OPTION_DEDICATED. Linux's video and sound are
#              SDL3's, its fonts FreeType's and Fontconfig's, its HTTP curl's; the include folders of those libraries
#              that OpenTTD's CMake found outside the system's (SDL3 built from its source, FreeType's freetype2/) are
#              those of kpp's C imports too. Windows' (--windows --game) are Windows' own, as OpenTTD's Windows build has
#              them: GDI's video, waveOut's sound, the Windows MIDI's music, GDI's fonts with Uniscribe's text layout, WinHTTP
# Needs clang, cmake, ninja, python3 and OpenTTD's libraries for its CMake (zlib, liblzma, libpng); --windows also
# MinGW-w64's g++ (posix threads) and zlib (Ubuntu's g++-mingw-w64-x86-64-posix and libz-mingw-w64-dev); --macos GNU's
# tools first on PATH (Homebrew's coreutils, gnu-sed, findutils and grep, their gnubin directories) and Homebrew's xz
# and libpng; --game SDL3 (where CMake finds it: CMAKE_PREFIX_PATH), FreeType, Fontconfig and curl (Ubuntu's
# libfreetype-dev, libfontconfig-dev and libcurl4-openssl-dev; --macos --game SDL3 alone, curl being the SDK's).
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
O=$(dirname "$HERE")
usage() { echo "usage: kpp/run.sh KPP WORKDIR [--keep] [--windows | --macos] [--game]"; exit 2; }
[ $# -ge 2 ] || usage
K=$(realpath "$1"); W=$(realpath -m "$2"); shift 2
KEEP=; WINDOWS=; MACOS=; GAME=
for option in "$@"; do
  case $option in
    --keep) KEEP=1 ;;
    --windows) WINDOWS=1 ;;
    --macos) MACOS=1 ;;
    --game) GAME=1 ;;
    *) usage ;;
  esac
done
[ -z "$WINDOWS" ] || [ -z "$MACOS" ] || usage
[ -z "$KEEP" ] || [ -z "$WINDOWS$MACOS$GAME" ] || { echo "kpp/run.sh: --keep is for Linux's server tree, kpp/converted/"; exit 2; }
[ -z "$MACOS" ] || [ "$(uname -s)" = Darwin ] || { echo "kpp/run.sh: --macos runs on a Mac, where OpenTTD's CMake finds the SDK"; exit 2; }
KROOT=${KPP_ROOT:-$(realpath "$(dirname "$K")/../..")}
[ -x "$K" ] && [ -f "$KROOT/programs/factorio/apply-fixes.py" ] || usage
mkdir -p "$W/logs"
L=$W/logs

# 1. OpenTTD's own configuration: the dedicated server (--game: the game), Debug. Its generators write the generated
#    files; its compile_commands.json gives the file list, the -D flags and the libraries' include folders. Its
#    libraries are zlib, liblzma and libpng, wherever the build runs: not LZO, nor curl for the server, which a system
#    may have too (with curl the server's HTTP would be http_curl.cpp, and the tree another). --game's are SDL3,
#    FreeType, Fontconfig and curl besides, and none of the others OpenTTD can use, which a system may have too:
#    Allegro, Fluidsynth, HarfBuzz, ICU, OpusFile, Soxr, OpenGL (its video drivers and 40bpp blitter), nor the SSE
#    blitters (SSE_FOUND, set, is the result of FindSSE.cmake's check, which then does not run). (--windows: this
#    configuration gives the Windows one its host tools and libraries' headers, and is the server's for the game too.)
B=$W/cmake
mkdir -p "$B"
if [ -n "$GAME" ] && [ -z "$WINDOWS" ]; then
  CONFIG=(-DOPTION_DEDICATED=OFF -DSSE_FOUND=OFF -DCMAKE_DISABLE_FIND_PACKAGE_CURL=OFF)
  for package in Allegro Fluidsynth Harfbuzz ICU OpusFile Soxr OpenGL; do CONFIG+=("-DCMAKE_DISABLE_FIND_PACKAGE_$package=ON"); done
  # (macOS: and SDL3, which OpenTTD's CMake does not look for there)
  [ -z "$MACOS" ] || CONFIG+=("-DCMAKE_PROJECT_INCLUDE=$HERE/tools/macos-sdl3.cmake")
else
  CONFIG=(-DOPTION_DEDICATED=ON -DCMAKE_DISABLE_FIND_PACKAGE_CURL=ON)
fi
(cd "$B" && CC=clang CXX=clang++ cmake -G Ninja -DCMAKE_BUILD_TYPE=Debug "${CONFIG[@]}" -DCMAKE_DISABLE_FIND_PACKAGE_LZO=ON \
  -DCMAKE_EXPORT_COMPILE_COMMANDS=ON "$O" > "$L/cmake-configure.log")
# (--game: each of its libraries found, by the line OpenTTD's CMake writes of one, `-- SDL3 found -- -DWITH_SDL3 -- ...`;
# macOS's fonts are CoreText's, not FreeType's and Fontconfig's)
if [ -n "$GAME" ] && [ -z "$WINDOWS" ]; then
  if [ -n "$MACOS" ]; then defines=(WITH_SDL3 WITH_CURL); else defines=(WITH_SDL3 WITH_FREETYPE WITH_FONTCONFIG WITH_CURL); fi
  for define in "${defines[@]}"; do
    grep -q -- " found -- -D$define " "$L/cmake-configure.log" \
      || { echo "kpp/run.sh --game: OpenTTD's CMake found no library for $define (logs/cmake-configure.log)"; exit 1; }
  done
fi
(cd "$B" && ninja find_version table_strings table_settings script_window script_ai script_ai_includes script_game \
  script_game_includes script_template > "$L/cmake-generate.log")
# (--windows: then the same for Windows, its sources and -D flags those of a MinGW-w64 build, the generators the
# Linux configuration's host tools, strgen and settingsgen. The libraries' tests cannot link Linux's liblzma and libpng,
# which only make the configuration find them, as the Windows build's will: their results are given. --game: none of
# the libraries OpenTTD can use on Windows beside its own, which MinGW-w64 has too: XAudio2 and Direct3D 11, COM's C++
# classes, which kpp's C import has not, OpenGL (its video driver and 40bpp blitter), OpusFile, Soxr; nor the SSE
# blitters.)
PLATFORM=linux
[ -z "$MACOS" ] || PLATFORM=macos
if [ -n "$WINDOWS" ]; then
  PLATFORM=windows
  cached() { sed -n "s/^$1:[A-Z]*=//p" "$B/CMakeCache.txt"; }
  if [ -n "$GAME" ]; then
    CONFIG=(-DOPTION_DEDICATED=OFF -DSSE_FOUND=OFF)
    for package in Xaudio2 D3D11 OpenGL OpusFile Soxr; do CONFIG+=("-DCMAKE_DISABLE_FIND_PACKAGE_$package=ON"); done
  else
    CONFIG=(-DOPTION_DEDICATED=ON)
  fi
  BW=$W/cmake-windows
  mkdir -p "$BW"
  (cd "$BW" && cmake -G Ninja -DCMAKE_TOOLCHAIN_FILE="$HERE/tools/mingw-w64.cmake" -DHOST_BINARY_DIR="$B" \
    -DCMAKE_BUILD_TYPE=Debug "${CONFIG[@]}" -DCMAKE_DISABLE_FIND_PACKAGE_LZO=ON -DCMAKE_DISABLE_FIND_PACKAGE_CURL=ON \
    -DLIBLZMA_INCLUDE_DIR="$(cached LIBLZMA_INCLUDE_DIR)" -DLIBLZMA_LIBRARY="$(cached LIBLZMA_LIBRARY_RELEASE)" \
    -DLIBLZMA_HAS_AUTO_DECODER=1 -DLIBLZMA_HAS_EASY_ENCODER=1 -DLIBLZMA_HAS_LZMA_PRESET=1 \
    -DPNG_PNG_INCLUDE_DIR="$(cached PNG_PNG_INCLUDE_DIR)" -DPNG_LIBRARY="$(cached PNG_LIBRARY_RELEASE)" \
    -DCMAKE_EXPORT_COMPILE_COMMANDS=ON "$O" > "$L/cmake-configure-windows.log")
  (cd "$BW" && ninja find_version table_strings table_settings script_window script_ai script_ai_includes script_game \
    script_game_includes script_template > "$L/cmake-generate-windows.log")
  B=$BW
fi

# 2. The tree: every header of src but 3rdparty's and other platforms', the sources that build compiles (without
#    3rdparty and the host tools strgen and settingsgen), the generated files at the paths their includes reach, and
#    Squirrel, converted with the game: its <...> includes become paths the converter resolves from every file.
T=$W/tree
rm -rf "$T"; mkdir -p "$T"
cd "$O"
# (macOS: its own headers, but not macos_objective_c.h, AppKit's, which only macos.mm and the Cocoa drivers include)
if [ -n "$WINDOWS" ]; then other=(src/os/unix src/os/macosx); elif [ -n "$MACOS" ]; then other=(src/os/windows);
else other=(src/os/windows src/os/macosx); fi
skip=(); for d in "${other[@]}"; do skip+=(-not -path "$d/*"); done
find src -type f \( -name '*.h' -o -name '*.hpp' \) -not -path 'src/3rdparty/*' "${skip[@]}" -not -path 'src/video/cocoa/*' \
  -not -name macos_objective_c.h | while read -r f; do mkdir -p "$T/$(dirname "$f")"; cp "$f" "$T/$f"; done
python3 -I "$HERE/tools/compile-commands.py" "$B/compile_commands.json" "$O" "$W/sources.txt" "$W/predefines-own.txt" \
  "$W/includes.txt"
# (--windows --game: but not DirectMusic's music driver, dmusic.cpp, COM's C++ classes too: the game's music is the
# Windows MIDI driver's, win32_m.cpp, which OpenTTD's game falls back to where DirectMusic does not start)
if [ -n "$WINDOWS" ] && [ -n "$GAME" ]; then
  grep -q -x 'src/music/dmusic.cpp' "$W/sources.txt" || { echo "kpp/run.sh: no src/music/dmusic.cpp in sources.txt"; exit 1; }
  sed -i '\@^src/music/dmusic\.cpp$@d' "$W/sources.txt"
fi
while read -r f; do mkdir -p "$T/$(dirname "$f")"; cp "$f" "$T/$f"; done < "$W/sources.txt"
G=$B/generated
cp "$G/table/strings.h" "$G/table/settings.h" "$T/src/table/"
# (rev.cpp's build date, which C++ takes from __DATE__ and __TIME__, the compiler's macros, which kpp has none of: the
# date of OpenTTD's last commit, so that the converted tree is the same from run to run)
D=$(git -C "$O" log -1 --format=%cd --date=format:'%b %e %Y %H:%M:%S' -- src)
sed "s/__DATE__ \" \" __TIME__/\"$D\"/" "$G/rev.cpp" > "$T/src/rev.cpp"
if grep -q '__DATE__\|__TIME__' "$T/src/rev.cpp"; then echo "rev.cpp: __DATE__ or __TIME__ left"; exit 1; fi
cp "$G/script/api/script_window.hpp" "$T/src/script/api/"
for d in ai game template; do mkdir -p "$T/src/script/api/$d"; cp "$G/script/api/$d/"* "$T/src/script/api/$d/"; done
for d in md5 monocypher; do mkdir -p "$T/src/3rdparty/$d"; cp "$O/src/3rdparty/$d/"*.cpp "$O/src/3rdparty/$d/"*.h "$T/src/3rdparty/$d/"; done
# (and the social integration plugins' API, headers of structs of C function pointers that social_integration.cpp
# includes: converted with it, a struct's layout is C++'s in kpp, and no function of the API takes a struct by value)
mkdir -p "$T/src/3rdparty/openttd_social_integration_api"
cp "$O/src/3rdparty/openttd_social_integration_api/"*.h "$T/src/3rdparty/openttd_social_integration_api/"
# (nlohmann json is not converted, but survey.cpp and network_survey.cpp use its NLOHMANN_JSON_SERIALIZE_ENUM at
# namespace scope, where a call left as written is no declaration: the macro, alone, at the header's path)
mkdir -p "$T/src/3rdparty/nlohmann"
awk '/^#define NLOHMANN_JSON_SERIALIZE_ENUM/ { p = 1 } p { print; if ($0 !~ /\\$/) exit }' "$O/src/3rdparty/nlohmann/json.hpp" \
  > "$T/src/3rdparty/nlohmann/json.hpp"
Q=$O/src/3rdparty/squirrel
mkdir -p "$T/src/3rdparty/squirrel"
cp -r "$Q/include" "$Q/squirrel" "$Q/sqstdlib" "$T/src/3rdparty/squirrel/"
rm -f "$T/src/3rdparty/squirrel/"*/CMakeLists.txt
grep -rl -E '#include <(squirrel|sqstdaux|sqstdmath)\.h>|#include <\.\./squirrel/' "$T" | while read -r f; do
  sed -i -E 's@#include <(squirrel|sqstdaux|sqstdmath)\.h>@#include "3rdparty/squirrel/include/\1.h"@; s@#include <\.\./squirrel/([a-z]+\.h)>@#include "3rdparty/squirrel/squirrel/\1"@' "$f"
done
# patches/: OpenTTD's C++ changed in the tree's copy where it uses what kpp decided not to have (each patch says which
# rule), so that the converter reads the changed code; OpenTTD's sources stay as they are. A patch that no longer
# applies exactly stops the run. patches/windows/: those of Windows' own sources, which Linux's tree has not;
# patches/game/: those of Linux's game's own (its SDL3 video and sound drivers), which the server's tree has not;
# patches/game-windows/: those of Windows' game's own.
patches=("$HERE"/patches/*.patch)
[ -z "$WINDOWS" ] || patches+=("$HERE"/patches/windows/*.patch)
if [ -n "$GAME" ] && [ -z "$WINDOWS" ]; then patches+=("$HERE"/patches/game/*.patch); fi
if [ -n "$GAME" ] && [ -n "$WINDOWS" ]; then patches+=("$HERE"/patches/game-windows/*.patch); fi
for p in "${patches[@]}"; do
  patch -d "$T" -p1 --fuzz=0 --batch --forward --quiet < "$p" || { echo "kpp/${p#"$HERE/"} does not apply"; exit 1; }
done
# (--windows: and not the Direct3D driver's shaders, which no source of the dedicated server includes: raw strings in a
# macro's continuation lines, which the converter does not lex)
[ -z "$WINDOWS" ] || rm "$T/src/table/hlsl_shader.h"

# 3. The predefined macros: clang's for x86-64 (for Windows, llvm-mingw's target, kpp's windows-gnu; for macOS, Apple's
#    clang's for the Mac's arm64), the build's -D flags, and those of stdafx.h's macros that a header's #if reads
#    (every source includes stdafx.h first; the converter reads a header on its own).
if [ -n "$WINDOWS" ]; then CLANGXX=(clang++ --target=x86_64-w64-windows-gnu -march=x86-64 -msse2)
elif [ -n "$MACOS" ]; then CLANGXX=(clang++)
else CLANGXX=(clang++ -march=x86-64 -msse2); fi
"${CLANGXX[@]}" -std=c++20 -dM -E -x c++ /dev/null > "$W/predefines.txt"
cat "$W/predefines-own.txt" >> "$W/predefines.txt"
python3 -I "$HERE/tools/prefix-defines.py" "$O" "$W/predefines-own.txt" $PLATFORM >> "$W/predefines.txt"
# (and the system's INADDR_NONE, which os_abstraction.h defines where the system does not: the converter reads no
# system header, and its own INADDR_NONE would be a second one beside the C header's, which kpp imports; macOS's too)
if [ -z "$WINDOWS" ]; then
  printf '#include <netinet/in.h>\n' | clang++ -x c++ -dM -E - | grep '^#define INADDR_NONE ' >> "$W/predefines.txt"
else
  # (Windows': winsock2.h's, and the Windows headers' MAX_PATH and AI_ADDRCONFIG, which stdafx.h and os_abstraction.h
  # define where the system does not)
  printf '#include <winsock2.h>\n#include <ws2tcpip.h>\n#include <windows.h>\n' | "${CLANGXX[@]}" -x c++ -dM -E - \
    | grep -E '^#define (INADDR_NONE|MAX_PATH|AI_ADDRCONFIG) ' >> "$W/predefines.txt"
  [ "$(grep -c -E '^#define (INADDR_NONE|MAX_PATH|AI_ADDRCONFIG) ' "$W/predefines.txt")" -eq 3 ] \
    || { echo "the Windows headers' INADDR_NONE, MAX_PATH and AI_ADDRCONFIG: not 3 in predefines.txt"; exit 1; }
fi
# (and HAS_TRUETYPE_FONT, which settings_table.cpp defines where it has TrueType fonts, FreeType's, Windows' or Cocoa's
# (WITH_FREETYPE, _WIN32, WITH_COCOA), before it includes table/settings.h, whose #ifs read it, a header the converter
# converts once: Windows, macOS and the game)
if [ -n "$WINDOWS$MACOS" ] || grep -q -E '^#define (WITH_FREETYPE|WITH_COCOA) ' "$W/predefines-own.txt"; then
  echo '#define HAS_TRUETYPE_FONT' >> "$W/predefines.txt"
fi
# (and the libraries' macros that OpenTTD's sources test after including the library's header: the converter reads no
# library header and takes such a name, which no build flag and no converted file defines, for undefined (CONVERSION.md's
# TODOs), where the C++ build has the header's. libpng's PNG_TEXT_SUPPORTED (pnglibconf.h): a screenshot's text, the
# revision, graphics set, NewGRFs and companies (screenshot_png.cpp); the game on Linux: SDL3's SDL_HINT_APP_NAME and
# SDL_HINT_MOUSE_AUTO_CAPTURE (SDL_hints.h), the hints sdl3_v.cpp gives SDL. Each as the header defines it, libpng's
# headers by themselves (Ubuntu's, which cinclude/ below has for Windows too), or the run stops.)
probe=$W/probe
rm -rf "$probe"; mkdir -p "$probe"
png=$(sed -n 's/^PNG_PNG_INCLUDE_DIR:[A-Z]*=//p' "$W/cmake/CMakeCache.txt")
cp -L "$png/png.h" "$png/pngconf.h" "$png/pnglibconf.h" "$probe/"
macros=(PNG_TEXT_SUPPORTED) headers='#include <png.h>\n' folders=(-I "$probe")
if [ -n "$GAME" ] && [ -z "$WINDOWS" ]; then
  macros+=(SDL_HINT_APP_NAME SDL_HINT_MOUSE_AUTO_CAPTURE) headers+='#include <SDL3/SDL.h>\n'
  while read -r folder; do folders+=(-I "$folder"); done < "$W/includes.txt"
fi
names=$(IFS='|'; echo "${macros[*]}")
printf "$headers" | "${CLANGXX[@]}" -x c -dM -E "${folders[@]}" - | grep -E "^#define ($names)( |\$)" >> "$W/predefines.txt"
[ "$(grep -c -E "^#define ($names)( |\$)" "$W/predefines.txt")" -eq ${#macros[@]} ] \
  || { echo "the libraries' ${macros[*]}: not ${#macros[@]} in predefines.txt"; exit 1; }

set +e
cd "$W"
rm -rf "$W/out"
# (macOS: the converter's platform mac, with macOS's own C header macros, which OpenTTD's code uses: sys/select.h's
# FD_SET, sys/_endian.h's htons, sigaction's sa_handler; the rest comes of the predefined macros, Apple's)
CONVERT_PLATFORM=$PLATFORM
[ -z "$MACOS" ] || CONVERT_PLATFORM=mac
start=$(date +%s%N)
# (KPP_CONVERT_MARKS=1: each #if group marked, for kpp/convert.sh's merge of the Windows and Linux trees)
marks=(); [ "${KPP_CONVERT_MARKS:-}" != 1 ] || marks=(--convert-marks)
"$K" --no-std --convert "$W/out" --convert-base "$T" --convert-platform $CONVERT_PLATFORM --convert-predefines "$W/predefines.txt" \
  ${marks[@]+"${marks[@]}"} --ext .cpp,.hpp,.h "$T/src" > "$L/convert.log" 2>&1
status=$?
seconds=$(( ($(date +%s%N) - start) / 1000000 ))
echo "convert: exit $status, $((seconds / 1000)).$(printf %03d $((seconds % 1000))) s; $(grep -E 'parse errors|[Ff]iles written' "$L/convert.log" | tr '\n' ' ')"
[ $status -eq 0 ] || exit 1
# (and kpp/added: what the converted code needs that no C++ file of OpenTTD has, written in kpp; C libraries' macros.
# --game: and kpp/added-game, the SDL3 game's, Linux's and macOS's (--windows: kpp/added-game-windows). None replaces a file the converter
# wrote (it writes macos.h as os/macosx/macos.kpp, so kpp/added's macos.mm in kpp is macos_mm.kpp).)
added=("$HERE/added/src")
if [ -n "$GAME" ] && [ -z "$WINDOWS" ]; then added+=("$HERE/added-game/src"); fi
if [ -n "$GAME" ] && [ -n "$WINDOWS" ]; then added+=("$HERE/added-game-windows/src"); fi
for a in "${added[@]}"; do
  (cd "$a" && find . -type f) | while read -r f; do
    [ ! -e "$W/out/src/$f" ] || { echo "kpp/${a#"$HERE/"}/${f#./} would replace the converter's ${f#./}"; exit 1; }
  done || exit 1
  cp -r "$a/." "$W/out/src/"
done
# (--windows: kpp's checks and builds of the IR are windows-gnu's, through a script that adds the target and cinclude/,
# libpng's and liblzma's headers, which Ubuntu has for Linux only: the same API as Windows' ones, which the Windows
# build imports. zlib's are MinGW-w64's. --macos: the Mac's own, with cinclude/ for Homebrew's liblzma and libpng,
# which are not where the SDK's headers are; zlib's are the SDK's; --game: and the libraries' include folders,
# includes.txt, as Linux's game has them: SDL3's.)
if [ -n "$WINDOWS$MACOS" ]; then
  C=$W/cinclude
  rm -rf "$C"; mkdir -p "$C"
  lzma=$(sed -n 's/^LIBLZMA_INCLUDE_DIR:[A-Z]*=//p' "$W/cmake/CMakeCache.txt")
  png=$(sed -n 's/^PNG_PNG_INCLUDE_DIR:[A-Z]*=//p' "$W/cmake/CMakeCache.txt")
  cp -rL "$lzma/lzma.h" "$lzma/lzma" "$png/png.h" "$png/pngconf.h" "$png/pnglibconf.h" "$C/"
  if [ -n "$WINDOWS" ]; then target="--target windows-gnu "; else target=; fi
  folders=" --cinclude \"$C\"" with="with $C"
  if [ -n "$MACOS" ] && [ -n "$GAME" ]; then
    while read -r folder; do folders+=" --cinclude \"$folder\""; done < "$W/includes.txt"
    with+=" and the include folders of the libraries, includes.txt"
  fi
  KW=$W/kpp-$PLATFORM
  cat > "$KW" <<EOF
#!/bin/bash
# kpp for the $PLATFORM tree (kpp/run.sh --$PLATFORM): its checks and builds of the IR ${target:+(${target% }) }$with.
case " \$* " in
  *" --check "*|*" --emit-llvm "*) exec "$K" ${target}${folders# } "\$@" ;;
  *) exec "$K" "\$@" ;;
esac
EOF
  chmod +x "$KW"
  K=$KW
elif [ -s "$W/includes.txt" ]; then
  # (--game: and through a script that adds the include folders of the libraries, includes.txt)
  KG=$W/kpp-includes
  {
    echo '#!/bin/bash'
    echo "# kpp for the tree (kpp/run.sh): its checks and builds of the IR with the libraries' include folders."
    printf 'case " $* " in\n  *" --check "*|*" --emit-llvm "*) exec "%s"' "$K"
    while read -r folder; do printf ' --cinclude "%s"' "$folder"; done < "$W/includes.txt"
    printf ' "$@" ;;\n  *) exec "%s" "$@" ;;\nesac\n' "$K"
  } > "$KG"
  chmod +x "$KG"
  K=$KG
fi
# (the kpp that the checks and builds below run, a script above or the binary, must answer as kpp: a script written
# wrong runs nothing and says nothing, so that every check would find no error)
"$K" --version 2>&1 | grep -q '^kpp ' || { echo "kpp/run.sh: $K does not answer --version as kpp"; exit 1; }
"$K" --this-pointer --tests --check --errors 0 "$W/out/src" > "$L/check-raw.log" 2>&1
raw=$(grep -c ': error: ' "$L/check-raw.log")
echo "check before the fix passes: $raw errors"

# 4. The fix passes, then the check, then code generation: `kpp --check` generates no code once the front end has
#    found an error (no kept session to follow it), so a build of the IR, which generates code beside the front end's
#    errors (a parse error or a name declared twice still stops it), gives code generation's errors too. Its log has
#    all of them, and the count is its.
bash "$HERE/tools/fixpasses.sh" "$K" "$KROOT" "$W/out/src" "$L" "$HERE/ported/src"
"$K" --tests --errors 0 --emit-llvm "$W/openttd.ll" "$W/out/src" > "$L/codegen.log" 2>&1
rm -f "$W/openttd.ll"
python3 -I "$HERE/tools/classify.py" "$L/codegen.log" | tee "$W/summary.txt"
echo "OpenTTD $(git -C "$O" rev-parse --short=8 HEAD), $("$K" --version 2>&1 | head -1): $raw errors before the fix passes," \
  "$(grep -c ': error: ' "$L/check-final.log") after them, $(grep -c ': error: ' "$L/codegen.log") with code generation's"

# 5. The ported libraries against the originals: nlohmann json's port prints what nlohmann json does (the run's exit
#    status is this check's; --windows and --macos: the Linux run's).
json=0
[ -n "$WINDOWS$MACOS" ] || { bash "$HERE/tests/json/run.sh" "$K" "$W/json"; json=$?; }

# 6. --keep: the converted tree and the converter's report replace kpp/converted/.
if [ -n "$KEEP" ]; then
  rm -rf "$HERE/converted"; mkdir -p "$HERE/converted"
  cp -r "$W/out/src" "$HERE/converted/src"
  cp "$W/out/CONVERSION.md" "$HERE/converted/"
  echo "converted/ replaced: $(find "$HERE/converted" -name '*.kpp' | wc -l) files"
fi
exit $json
