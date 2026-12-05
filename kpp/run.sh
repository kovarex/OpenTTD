#!/bin/bash
# OpenTTD to kpp: the whole pipeline, from this checkout's C++ to `kpp --check` of the converted tree (README.md).
# usage: kpp/run.sh KPP WORKDIR [--keep]
#   KPP      a kpp binary at compiler/build/kpp of a kovarex/kpp checkout: the fix passes run that checkout's
#            programs/factorio and tools/unused scripts (KPP_ROOT=DIR names another checkout)
#   WORKDIR  OpenTTD's CMake build, the tree, the converted tree and the logs; the CMake build is kept between runs
#   --keep   the converted tree and the converter's report then replace kpp/converted/
# Needs clang, cmake, ninja, python3 and OpenTTD's libraries for its CMake (zlib, liblzma, libpng).
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
O=$(dirname "$HERE")
K=$(realpath "$1"); W=$(realpath -m "$2"); KEEP=$3
KROOT=${KPP_ROOT:-$(realpath "$(dirname "$K")/../..")}
[ -x "$K" ] && [ -f "$KROOT/programs/factorio/apply-fixes.py" ] || { echo "usage: kpp/run.sh KPP WORKDIR [--keep]"; exit 2; }
mkdir -p "$W/logs"
L=$W/logs

# 1. OpenTTD's own configuration: the dedicated server, Debug. Its generators write the generated files; its
#    compile_commands.json gives the file list and the -D flags. Its libraries are zlib, liblzma and libpng, wherever
#    the build runs: not LZO or curl, which a system may have too (with curl the server's HTTP would be
#    http_curl.cpp, not converted yet, and the tree another).
B=$W/cmake
mkdir -p "$B"
(cd "$B" && CC=clang CXX=clang++ cmake -G Ninja -DCMAKE_BUILD_TYPE=Debug -DOPTION_DEDICATED=ON \
  -DCMAKE_DISABLE_FIND_PACKAGE_LZO=ON -DCMAKE_DISABLE_FIND_PACKAGE_CURL=ON \
  -DCMAKE_EXPORT_COMPILE_COMMANDS=ON "$O" > "$L/cmake-configure.log")
(cd "$B" && ninja find_version table_strings table_settings script_window script_ai script_ai_includes script_game \
  script_game_includes script_template > "$L/cmake-generate.log")

# 2. The tree: every header of src but 3rdparty's and other platforms', the sources that build compiles (without
#    3rdparty and the host tools strgen and settingsgen), the generated files at the paths their includes reach, and
#    Squirrel, converted with the game: its <...> includes become paths the converter resolves from every file.
T=$W/tree
rm -rf "$T"; mkdir -p "$T"
cd "$O"
find src -type f \( -name '*.h' -o -name '*.hpp' \) -not -path 'src/3rdparty/*' -not -path 'src/os/windows/*' \
  -not -path 'src/os/macosx/*' -not -path 'src/video/cocoa/*' | while read -r f; do mkdir -p "$T/$(dirname "$f")"; cp "$f" "$T/$f"; done
python3 -I "$HERE/tools/compile-commands.py" "$B/compile_commands.json" "$O" "$W/sources.txt" "$W/predefines-own.txt"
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
# applies exactly stops the run.
for p in "$HERE"/patches/*.patch; do
  patch -d "$T" -p1 --fuzz=0 --batch --forward --quiet < "$p" || { echo "kpp/patches/$(basename "$p") does not apply"; exit 1; }
done

# 3. The predefined macros: clang's for x86-64, the build's -D flags, and those of stdafx.h's macros that a header's
#    #if reads (every source includes stdafx.h first; the converter reads a header on its own).
clang++ -std=c++20 -march=x86-64 -msse2 -dM -E -x c++ /dev/null > "$W/predefines.txt"
cat "$W/predefines-own.txt" >> "$W/predefines.txt"
python3 -I "$HERE/tools/prefix-defines.py" "$O" "$W/predefines-own.txt" >> "$W/predefines.txt"
# (and <netinet/in.h>'s INADDR_NONE, which os_abstraction.h defines where the system does not: the converter reads no
# system header, and its own INADDR_NONE would be a second one beside the C header's, which kpp imports)
printf '#include <netinet/in.h>\n' | clang++ -x c++ -dM -E - | grep '^#define INADDR_NONE ' >> "$W/predefines.txt"

set +e
cd "$W"
rm -rf "$W/out"
start=$(date +%s%N)
"$K" --no-std --convert "$W/out" --convert-base "$T" --convert-platform linux --convert-predefines "$W/predefines.txt" \
  --ext .cpp,.hpp,.h "$T/src" > "$L/convert.log" 2>&1
status=$?
seconds=$(( ($(date +%s%N) - start) / 1000000 ))
echo "convert: exit $status, $((seconds / 1000)).$(printf %03d $((seconds % 1000))) s; $(grep -E 'parse errors|[Ff]iles written' "$L/convert.log" | tr '\n' ' ')"
[ $status -eq 0 ] || exit 1
# (and kpp/added: what the converted code needs that no C++ file of OpenTTD has, written in kpp; C libraries' macros)
cp -r "$HERE/added/src/." "$W/out/src/"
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
#    status is this check's).
bash "$HERE/tests/json/run.sh" "$K" "$W/json"
json=$?

# 6. --keep: the converted tree and the converter's report replace kpp/converted/.
if [ "$KEEP" = "--keep" ]; then
  rm -rf "$HERE/converted"; mkdir -p "$HERE/converted"
  cp -r "$W/out/src" "$HERE/converted/src"
  cp "$W/out/CONVERSION.md" "$HERE/converted/"
  echo "converted/ replaced: $(find "$HERE/converted" -name '*.kpp' | wc -l) files"
fi
exit $json
