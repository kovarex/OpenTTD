#!/bin/bash
# OpenTTD's game (not its dedicated server): build times of its C++ (OPENTTD, kpp/upstream.sh's, CMake and Ninja, clang
# and lld) against this tree's kpp (build.kpp), one build at a time, each result a line of WORKDIR/results.txt
# (README.md, "Build times").
# usage: kpp/build-bench.sh KPP WORKDIR PHASE...
#   KPP      the kpp to build with (its compile server too); KPP_CLANG as for any kpp build on Linux
#   WORKDIR  the C++ build folders (cpp-debug, cpp-rel, cpp-lto), the logs and results.txt
#   OPENTTD  OpenTTD's C++, the commit upstream.txt names (`kpp/upstream.sh . DIR`); SDL3 its install prefix, which
#            both builds take; CC and CXX the C++ build's compilers (clang-19 and clang++-19)
# Phases: debug (clean debug builds, the two's rounds interleaved), incremental (edits on the last clean debug builds:
# C++'s with no kpp compile server running, then kpp's with its server), release (clean release builds, interleaved),
# release-incremental (one edit on the last clean release builds); release-incremental-cpp, kpp-incremental and
# kpp-release-incremental are those phases' halves alone; kpp-server: clean kpp debug builds through the compile server
# and with none (--no-server), interleaved; kpp-record: clean kpp debug builds with no server, the record of what each
# part of the program reads, which a compile server's build keeps, off and on (KPP_DEPENDENCY_STATS=1), their time,
# resolve's and their peak memory. The edits are made in this checkout's src/ and OPENTTD's and undone.
set -u
[ $# -ge 3 ] || { echo "usage: kpp/build-bench.sh KPP WORKDIR PHASE..."; exit 2; }
R=$(cd "$(dirname "$0")/.." && pwd)
K=$(realpath "$1"); B=$(realpath -m "$2"); shift 2
O=${OPENTTD:?OPENTTD names OpenTTD\'s C++}; SDL3=${SDL3:?SDL3 names SDL3\'s install prefix}
CC=${CC:-clang-19}; CXX=${CXX:-clang++-19}
L=$B/logs; mkdir -p "$L"
RESULTS=$B/results.txt
# OpenTTD's game as kpp/ci.sh configures its C++ reference, which is what this tree was converted from: SDL3 video and
# sound, FreeType, Fontconfig, curl, no LZO, no OpenGL; lld, the linker kpp links with.
CONFIG=(-DOPTION_DEDICATED=OFF -DSSE_FOUND=OFF -DCMAKE_DISABLE_FIND_PACKAGE_CURL=OFF -DCMAKE_DISABLE_FIND_PACKAGE_LZO=ON
        "-DCMAKE_PREFIX_PATH=$SDL3" -DCMAKE_EXE_LINKER_FLAGS=-fuse-ld=lld)
for p in Allegro Fluidsynth Harfbuzz ICU OpusFile Soxr OpenGL; do CONFIG+=("-DCMAKE_DISABLE_FIND_PACKAGE_$p=ON"); done
# What `ninja openttd` runs before its compiles: the generators (strgen, settingsgen, the script API's) and the data
# files, whose output kpp's tree has committed (src/table, src/script/api, bin/lang, bin/baseset): built first, timed apart.
PRE="bin/ai/ai_compat_files bin/game/gs_compat_files find_version media/baseset/baseset_files media/desktop_file
     media/media_files src/lang/language_files src/lang/table_strings src/script/api/script_ai_includes
     src/script/api/script_game_includes src/script/api/script_template src/table/settings/table_settings"

now() { date +%s.%N; }
since() { echo "scale=1; ($(now) - $1)/1" | bc; }
log() { echo "$(date -u +%H:%M:%S) $*" | tee -a "$RESULTS"; }
servers_rss() { ps -eo rss=,args= | awk -v k="$K --serve" 'index($0, k) { s += $1; n++ } END { printf "%d server(s), %.1f GB", n, s / 1048576 }'; }

# A clean C++ build: a new build folder, CMake, the generators (timed apart), then `ninja openttd` (its compiles and
# its link), timed.
cpp_clean() { # NAME BUILD_TYPE ROUND [CMAKE ARGUMENT...]
  local name=$1 type=$2 round=$3; shift 3
  local d=$B/cpp-$name
  rm -rf "${d:?}"; mkdir -p "$d"; sync
  local t; t=$(now)
  (cd "$d" && CC=$CC CXX=$CXX cmake -G Ninja "-DCMAKE_BUILD_TYPE=$type" "${CONFIG[@]}" "$@" "$O") \
    > "$L/cpp-$name-configure-$round.log" 2>&1 < /dev/null || { log "C++ $name round $round: CMake failed"; return 1; }
  local configure; configure=$(since "$t"); t=$(now)
  # shellcheck disable=SC2086
  (cd "$d" && ninja $PRE) > "$L/cpp-$name-pre-$round.log" 2>&1 < /dev/null || { log "C++ $name round $round: generators failed"; return 1; }
  local pre; pre=$(since "$t"); t=$(now)
  (cd "$d" && ninja openttd) > "$L/cpp-$name-build-$round.log" 2>&1 < /dev/null; local c=$?
  local build; build=$(since "$t")
  log "C++ $name clean, round $round: $build s (exit $c, $(grep -c 'Building CXX' "$L/cpp-$name-build-$round.log") compiles and the link; before it CMake $configure s, generators and data $pre s)"
}

# Every compile server of the project stopped and its kpp objects deleted (kpp's --clean).
kpp_stop() { (cd "$R" && "$K" openttd debug --verbose --clean && "$K" openttd release --verbose --clean) > /dev/null 2>&1 < /dev/null; kpp_kill; }
# Every compile server of this kpp stopped, its objects kept: the next build starts one, which reads the whole program.
kpp_kill() {
  pkill -f -- "$K --serve"
  for _ in $(seq 1 50); do pgrep -f -- "$K --serve" > /dev/null || return 0; sleep 0.2; done
  pkill -9 -f -- "$K --serve"; sleep 1
}

# A clean kpp build: every compile server of the project stopped, its build folder and kpp's C import cache (TMPDIR's
# kpp-imports) deleted, then `kpp openttd CONFIGURATION`, timed: build.kpp's describe, the C imports, the front end,
# codegen, clang's back end and the link. Its server stopped after it, so that the C++ build after it has the machine's
# memory as it had before. TMPDIR is best kpp's default, /tmp: under a long one the compile server's socket path can be
# over the 107 bytes a Unix socket's path may have, and kpp builds with no server ("no compile server could be
# reached").
kpp_clean() { # CONFIGURATION ROUND [KPP ARGUMENT...]
  local conf=$1 round=$2; shift 2
  local name=kpp-$conf${1:+-${1#--}}-$round label=${1:+ ($*)}
  kpp_stop
  rm -rf "${R:?}/build" "${TMPDIR:-/tmp}/kpp-imports"; sync
  local t; t=$(now)
  (cd "$R" && "$K" openttd "$conf" --verbose "$@" --set "SDL3=$SDL3") > "$L/$name.log" 2>&1 < /dev/null; local c=$?
  local build; build=$(since "$t")
  log "kpp $conf clean$label, round $round: $build s (exit $c; kpp's report: $(grep '^kpp: built' "$L/$name.log" | sed 's/^[^(]*(//; s/)$//'); its compile server after it: $(servers_rss))"
  kpp_kill
}

# A clean kpp debug build in kpp's own process, its dependency record off or on: its time, resolve's, and the peak
# resident memory of its kpp processes (VmHWM, read every 0.2 s).
kpp_record() { # off|on ROUND
  local mode=$1 round=$2
  kpp_stop
  rm -rf "${R:?}/build" "${TMPDIR:-/tmp}/kpp-imports"; sync
  local t; t=$(now)
  (cd "$R" && if [ "$mode" = on ]; then export KPP_DEPENDENCY_STATS=1; fi
   exec "$K" openttd debug --verbose --no-server --set "SDL3=$SDL3") > "$L/kpp-record-$mode-$round.log" 2>&1 < /dev/null &
  local outer=$! peak=0 p v
  while kill -0 $outer 2>/dev/null; do
    for p in $(pgrep -f -- "$K "); do
      v=$(awk '/^VmHWM/ { print $2 }' "/proc/$p/status" 2>/dev/null)
      if [ -n "$v" ] && [ "$v" -gt "$peak" ]; then peak=$v; fi
    done
    sleep 0.2
  done
  wait $outer; local c=$?
  log "kpp debug clean (--no-server, record $mode), round $round: $(since "$t") s (exit $c; $(grep '^resolve:' "$L/kpp-record-$mode-$round.log"); peak $(echo "scale=2; $peak / 1048576" | bc) GB$(grep '^dependencies:' "$L/kpp-record-$mode-$round.log" | sed 's/^dependencies:/; recorded:/'))"
}

cpp_build() { # NAME LABEL
  local t; t=$(now)
  (cd "$B/cpp-$1" && ninja openttd) > "$L/cpp-$1-$2.log" 2>&1 < /dev/null; local c=$?
  local s; s=$(since "$t")
  log "  C++ $1 $2: $s s (exit $c, $(grep -c 'Building CXX' "$L/cpp-$1-$2.log") compiles$(grep -q 'Linking CXX' "$L/cpp-$1-$2.log" && echo ' and the link'))"
}

kpp_build() { # CONFIGURATION LABEL
  local t; t=$(now)
  (cd "$R" && "$K" openttd "$1" --verbose --set "SDL3=$SDL3") > "$L/kpp-$1-$2.log" 2>&1 < /dev/null; local c=$?
  local s; s=$(since "$t")
  log "  kpp $1 $2: $s s (exit $c; $(grep '^kpp: built' "$L/kpp-$1-$2.log" | tail -n 1 | sed 's/^[^(]*(//; s/)$//'))"
}

# FILE OLD NEW: OLD, which the file has once, replaced by NEW.
replace() {
  python3 -I - "$@" <<'EOF'
import sys
path, old, new = sys.argv[1], sys.argv[2], sys.argv[3]
text = open(path, encoding='utf-8', newline='').read()
if text.count(old) != 1:
    sys.exit(f'{path}: {text.count(old)} matches')
open(path, 'w', encoding='utf-8', newline='').write(text.replace(old, new))
EOF
}

# An edit: KEY, what it is, then the C++ file, its text and the text it becomes, then the kpp file's three.
E1=(e1 "one function's body (town_cmd: GetNormalGrowthRate's / 50 -> / 51)"
    "$O/src/town_cmd.cpp" 't->cache.num_houses / 50 + 1' 't->cache.num_houses / 51 + 1'
    "$R/src/town_cmd.kpp" 't->cache.num_houses / 50 + 1' 't->cache.num_houses / 51 + 1')
E2=(e2 "a widely used template's body (core/math_func: Clamp's two tests swapped)"
    "$O/src/core/math_func.hpp" $'\tassert(min <= max);\n\tif (a <= min) return min;\n\tif (a >= max) return max;'
                                $'\tassert(min <= max);\n\tif (a >= max) return max;\n\tif (a <= min) return min;'
    "$R/src/core/math_func.kpp" $'\tassert(min <= max);\n\tif (a <= min) return min;\n\tif (a >= max) return max;'
                                $'\tassert(min <= max);\n\tif (a >= max) return max;\n\tif (a <= min) return min;')
E3=(e3 "a member added to Vehicle (vehicle_base: u16 benchmark_counter after cargo_age_counter)"
    "$O/src/vehicle_base.h" $'\tuint16_t cargo_age_counter = 0; ///< Ticks till cargo is aged next.\n'
    $'\tuint16_t cargo_age_counter = 0; ///< Ticks till cargo is aged next.\n\tuint16_t benchmark_counter = 0; ///< A build benchmark\'s member.\n'
    "$R/src/vehicle_base.kpp" $'\tu16 cargo_age_counter = 0; ///< Ticks till cargo is aged next.\n'
    $'\tu16 cargo_age_counter = 0; ///< Ticks till cargo is aged next.\n\tu16 benchmark_counter = 0; ///< A build benchmark\'s member.\n')

# The edit made, built, undone, built, ROUNDS times, in the C++ build NAME.
cpp_edits() { # NAME ROUNDS KEY TEXT CPP_FILE CPP_OLD CPP_NEW KPP_FILE KPP_OLD KPP_NEW
  local name=$1 rounds=$2 key=$3 text=$4 file=$5 old=$6 new=$7
  log " $key, $text"
  for round in $(seq 1 "$rounds"); do
    replace "$file" "$old" "$new" || exit 1; cpp_build "$name" "$key-made-$round"
    replace "$file" "$new" "$old" || exit 1; cpp_build "$name" "$key-undone-$round"
  done
}

# The same in kpp's CONFIGURATION.
kpp_edits() { # CONFIGURATION ROUNDS KEY TEXT CPP_FILE CPP_OLD CPP_NEW KPP_FILE KPP_OLD KPP_NEW
  local conf=$1 rounds=$2 key=$3 text=$4 file=$8 old=$9 new=${10}
  log " $key, $text"
  for round in $(seq 1 "$rounds"); do
    replace "$file" "$old" "$new" || exit 1; kpp_build "$conf" "$key-made-$round"
    replace "$file" "$new" "$old" || exit 1; kpp_build "$conf" "$key-undone-$round"
  done
}

for phase in "$@"; do
  case $phase in
    debug)
      log "== clean debug builds: C++ CMake Debug (-O0 -g) against kpp's debug (-O0, DWARF)"
      for round in 1 2 3; do
        cpp_clean debug Debug "$round"
        kpp_clean debug "$round"
      done ;;
    incremental)
      log "== incremental debug builds, on the last clean debug builds"
      kpp_kill
      log "C++ (no kpp compile server running)"
      for round in 1 2 3; do cpp_build debug "nothing-$round"; done
      cpp_edits debug 2 "${E1[@]}"
      cpp_edits debug 1 "${E2[@]}"
      cpp_edits debug 1 "${E3[@]}"
      log "kpp (its compile server started by the first build, which reads the whole program and keeps the objects)"
      kpp_build debug first; log "  its compile server: $(servers_rss)"
      for round in 1 2 3; do kpp_build debug "nothing-$round"; done
      kpp_edits debug 2 "${E1[@]}"
      kpp_edits debug 1 "${E2[@]}"
      kpp_edits debug 1 "${E3[@]}"
      log "  its compile server: $(servers_rss)"
      kpp_kill ;;
    release)
      log "== clean release builds: C++ CMake RelWithDebInfo (-O2 -g) as OpenTTD's CMake configures it (its objects without LTO), the same with ThinLTO for every object (CMAKE_INTERPROCEDURAL_OPTIMIZATION=ON), kpp's release (-O2, ThinLTO, DWARF)"
      for round in 1 2; do
        cpp_clean rel RelWithDebInfo "$round"
        cpp_clean lto RelWithDebInfo "$round" -DCMAKE_INTERPROCEDURAL_OPTIMIZATION=ON
        kpp_clean release "$round"
      done ;;
    release-incremental)
      log "== incremental release builds, on the last clean release builds"
      kpp_kill
      log "C++ RelWithDebInfo, its objects without LTO"
      cpp_edits rel 1 "${E1[@]}"
      log "C++ RelWithDebInfo with ThinLTO"
      cpp_edits lto 1 "${E1[@]}"
      log "kpp release (its compile server started by the first build)"
      kpp_build release first; log "  its compile server: $(servers_rss)"
      kpp_edits release 1 "${E1[@]}"
      kpp_kill ;;
    release-incremental-cpp)
      log "== incremental release builds of C++, on the last clean release builds"
      kpp_kill
      log "C++ RelWithDebInfo, its objects without LTO"
      for round in 1 2; do cpp_build rel "nothing-$round"; done
      cpp_edits rel 2 "${E1[@]}"
      cpp_edits rel 1 "${E3[@]}"
      log "C++ RelWithDebInfo with ThinLTO"
      for round in 1 2; do cpp_build lto "nothing-$round"; done
      cpp_edits lto 2 "${E1[@]}"
      cpp_edits lto 1 "${E3[@]}" ;;
    kpp-incremental)
      log "== incremental kpp debug builds, $("$K" --version < /dev/null | head -n 1)"
      kpp_kill
      log "kpp (its compile server started by the first build, which reads the whole program and keeps the objects)"
      kpp_build debug first; log "  its compile server: $(servers_rss)"
      for round in 1 2 3; do kpp_build debug "nothing-$round"; done
      kpp_edits debug 2 "${E1[@]}"
      kpp_edits debug 1 "${E2[@]}"
      kpp_edits debug 1 "${E3[@]}"
      log "  its compile server: $(servers_rss)"
      kpp_kill ;;
    kpp-release-incremental)
      log "== incremental kpp release builds, $("$K" --version < /dev/null | head -n 1)"
      kpp_kill
      log "kpp release (its compile server started by the first build)"
      kpp_build release first; log "  its compile server: $(servers_rss)"
      for round in 1 2; do kpp_build release "nothing-$round"; done
      kpp_edits release 2 "${E1[@]}"
      kpp_edits release 1 "${E3[@]}"
      log "  its compile server: $(servers_rss)"
      kpp_kill ;;
    kpp-server)
      log "== clean kpp debug builds through its compile server and in kpp's own process (--no-server), interleaved, $("$K" --version < /dev/null | head -n 1)"
      for round in 1 2 3; do
        kpp_clean debug "$round"
        kpp_clean debug "$round" --no-server
      done ;;
    kpp-record)
      log "== clean kpp debug builds in kpp's own process, the dependency record off and on, interleaved, $("$K" --version < /dev/null | head -n 1)"
      for round in 1 2; do
        kpp_record off "$round"
        kpp_record on "$round"
      done ;;
    *) echo "unknown phase $phase"; exit 2 ;;
  esac
done
log "== done: $*"
