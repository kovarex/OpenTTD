#!/bin/bash
# OpenTTD in kpp, tested and packaged on Linux, or on a Mac with --macos: what .github/workflows/kpp.yml's linux and
# macos jobs run, and what runs by hand the same way.
#   1. run.sh's pipeline: the check and the build of the IR of the converted tree must find no error, and the port of
#      nlohmann json must print what nlohmann json does.
#   2. kpp builds OpenTTD's unit tests, and the dedicated server in debug and in release (kpp --release).
#   3. The unit tests must all pass, and OpenTTD's four regression tests, run by its cmake/scripts/Regression.cmake as
#      its own CI runs them, must pass with both servers.
#   4. The release server is packaged as OpenTTD packages its Linux build (flat: the binary beside lang/, baseset/,
#      ai/, game/, scripts/ and the docs), with the converted kpp tree it was built from beside it.
# usage: kpp/ci.sh KPP WORKDIR [--macos]
#   --macos: the macOS tree (run.sh --macos), on a Mac (Apple silicon) with kpp's release for macOS, which builds with its
#   bundled toolchain; liblzma and libpng are Homebrew's, linked statically (zlib is the system's), with the frameworks
#   OpenTTD's CMake links and iconv; the package is laid out as Linux's.
#   KPP, KPP_ROOT and KPP_CLANG as for run.sh; KPP no older than kpp-version.txt's minimum. OPENGFX: a directory with
#   OpenGFX (its opengfx-*.tar, as OpenGFX's zip holds it), the graphics set the regression tests need; without it they
#   do not run, the run says so, and it makes no package.
# Writes WORKDIR/summary.md, the run's results (the workflow shows it), and WORKDIR/package/: the release's files, its
# notes (notes.md) and its names (release.env). The exit status is 0 only when every step passed.
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
O=$(dirname "$HERE")
usage() { echo "usage: kpp/ci.sh KPP WORKDIR [--macos]"; exit 2; }
[ $# -eq 2 ] || [ $# -eq 3 ] || usage
MACOS=
if [ $# -eq 3 ]; then [ "$3" = --macos ] || usage; MACOS=1; fi
K=$(realpath "$1"); W=$(realpath -m "$2")
if [ -n "$MACOS" ]; then SYSTEM="macOS arm64"; else SYSTEM="Linux x86-64"; fi
L=$W/logs; B=$W/cmake; T=$W/out/src
rows=()
failures=0
row() { rows+=("| $1 | $2 |"); echo "== $1: $2"; }
failed() { failures=$((failures + 1)); row "$1" "**failed**: $2"; }
summary() {
  {
    echo "### OpenTTD in kpp, $SYSTEM"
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
    echo "ci.sh: $failures step(s) failed"
    exit 1
  fi
  echo "ci.sh: ALL PASSED"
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
bash "$HERE/run.sh" "$K" "$W" ${MACOS:+--macos} 2>&1 | tee "$L/run.log"
status=${PIPESTATUS[0]}
REV=$(sed -n 's/^const std::string _openttd_revision = "\(.*\)";$/\1/p' "$B/generated/rev.cpp" 2>/dev/null)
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

# 2. The builds. The libraries are those OpenTTD's CMake found (zlib, liblzma, libpng); the server is the tree without
#    src/tests/, and the unit tests the tree without OpenTTD's main (os/unix/unix_main.kpp, macOS's os/macosx/osx_main.kpp:
#    C++'s openttd_test has none).
#    (macOS: Homebrew's liblzma and libpng are the archives beside the libraries CMake found, so that the package runs
#    on a Mac without Homebrew; zlib is the SDK's, the system's library. The frameworks are those OpenTTD's CMake links
#    and those of the headers the tree imports, and iconv is the system's, which OpenTTD's CMake links too. The headers
#    of liblzma and libpng are run.sh's cinclude/.)
LIBS=()
for name in ZLIB_LIBRARY_RELEASE LIBLZMA_LIBRARY_RELEASE PNG_LIBRARY_RELEASE; do
  library=$(sed -n "s/^$name:FILEPATH=//p" "$B/CMakeCache.txt")
  [ -f "$library" ] || { failed "Builds" "OpenTTD's CMake found no $name"; finish; }
  if [ -n "$MACOS" ] && [ "$name" != ZLIB_LIBRARY_RELEASE ]; then
    archive=${library%.dylib}.a
    [ -f "$archive" ] || { failed "Builds" "no static library beside $library ($archive)"; finish; }
    library=$archive
  fi
  LIBS+=(--lib "$library")
done
MAIN=$T/os/unix/unix_main.kpp
if [ -n "$MACOS" ]; then
  MAIN=$T/os/macosx/osx_main.kpp
  for framework in AudioToolbox AudioUnit Cocoa QuartzCore CoreFoundation CoreServices ApplicationServices CoreText; do
    LIBS+=(--lib "-Wl,-framework,$framework")
  done
  LIBS+=(--lib -liconv --cinclude "$W/cinclude")
  row "Libraries" "zlib the system's, liblzma and libpng Homebrew's, static: ${LIBS[*]}"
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
build server-debug "the server, debug" --exe "$W/bin/debug/openttd" "${NOTESTS[@]}" || finish
build server-release "the server, release" --release --exe "$W/bin/release/openttd" "${NOTESTS[@]}" || finish
build unit-tests "the unit tests" --tests --exe "$W/bin/tests/openttd_test" --exclude "$MAIN" || finish
for mode in debug release; do
  "$W/bin/$mode/openttd" -h > "$L/help-$mode.txt" 2>&1
  status=$?
  if [ "$status" -ne 0 ]; then
    failed "Server, $mode" "openttd -h exit $status (logs/help-$mode.txt)"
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

# 4. The package: the release server where OpenTTD's flat install puts its binary, with its data files (the scripts'
#    compatibility files, not the regression tests'), its docs and kpp.txt; and the converted tree it was built from.
version=$("$K" --version | head -n 1)
P=$W/package
if [ -n "$MACOS" ]; then NAME=openttd-$REV-macos-arm64-dedicated; SOURCE=openttd-$REV-kpp-source-macos
else NAME=openttd-$REV-linux-x86_64-dedicated; SOURCE=openttd-$REV-kpp-source; fi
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
if [ -n "$MACOS" ]; then
  cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: its dedicated server for macOS on Apple silicon (arm64), built by $version
from OpenTTD's C++ converted to kpp (https://github.com/kovarex/kpp), by the pipeline of
https://github.com/kovarex/OpenTTD/tree/kpp/kpp at $(git -C "$O" rev-parse HEAD).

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
else
cat > "$P/$NAME/kpp.txt" <<EOF
OpenTTD $REV: its dedicated server for Linux x86-64, built by $version
from OpenTTD's C++ converted to kpp (https://github.com/kovarex/kpp), by the pipeline of
https://github.com/kovarex/OpenTTD/tree/kpp/kpp at $(git -C "$O" rev-parse HEAD).

Run it as OpenTTD: ./openttd -D starts a dedicated server. It needs a graphics set, as OpenTTD does:
OpenGFX (https://www.openttd.org/downloads/opengfx-releases/latest), unpacked into baseset/ or
~/.local/share/openttd/baseset/. It uses the system's libpng, zlib and liblzma, and glibc 2.39 or later.

Tested before it was packaged: OpenTTD's unit tests ($units) and its four regression tests, with this
build and with a debug build of the same tree. openttd-$REV-kpp-source.tar.xz, beside this package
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
if [ -n "$MACOS" ]; then
  cat > "$P/notes-macos.md" <<EOF
- \`$NAME.tar.xz\`: the server for macOS on Apple silicon, built by kpp $kpp_version with its bundled toolchain, laid out as the Linux one (\`./openttd -D\`), liblzma and libpng linked in, not signed (remove its quarantine: \`xattr -dr com.apple.quarantine\`); tested with OpenTTD's unit tests ($units) and its four regression tests, with this build and with a debug build. \`$SOURCE.tar.xz\`: the kpp code it was built from, OpenTTD's macOS sources converted.
EOF
  row "Package" "$NAME.tar.xz ($(du -h "$P/$NAME.tar.xz" | cut -f1)), $SOURCE.tar.xz ($(du -h "$P/$SOURCE.tar.xz" | cut -f1))"
  finish
fi
{
  echo "OPENTTD_REVISION=$REV"
  echo "KPP_VERSION=$kpp_version"
  echo "KPP_COMMIT=$kpp_commit"
} > "$P/release.env"
# (the release's notes: this line and the Linux package's; the Windows job's notes-windows.md adds its package's)
cat > "$P/notes.md" <<EOF
OpenTTD's dedicated server for Linux and Windows x86-64 and macOS on Apple silicon, built by kpp $kpp_version (kovarex/kpp@$kpp_commit) from this commit: OpenTTD's C++ converted to kpp by [kpp/run.sh](https://github.com/kovarex/OpenTTD/blob/kpp/kpp/README.md), with no error. Each needs a graphics set, as OpenTTD does: [OpenGFX](https://www.openttd.org/downloads/opengfx-releases/latest) in \`baseset/\`.

- \`$NAME.tar.xz\`: the server for Linux x86-64, laid out as OpenTTD's Linux build (\`./openttd -D\`), with the system's libpng, zlib and liblzma (glibc 2.39 or later); tested with OpenTTD's unit tests ($units) and its four regression tests, with this build and with a debug build. \`openttd-$REV-kpp-source.tar.xz\`: the kpp code it was built from, OpenTTD's Linux sources converted.
EOF
row "Package" "$NAME.tar.xz ($(du -h "$P/$NAME.tar.xz" | cut -f1)), openttd-$REV-kpp-source.tar.xz ($(du -h "$P/openttd-$REV-kpp-source.tar.xz" | cut -f1))"
finish
