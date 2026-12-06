# OpenTTD in kpp

This directory converts OpenTTD's C++ to [kpp](https://github.com/kovarex/kpp), a C++-like language whose compiler is
designed for much faster builds ([what kpp changes from
C++](https://github.com/kovarex/kpp/blob/master/docs/primer.md)). This branch is its output: `src/`, the game, and
`tests/`, its unit tests, are the kpp code that `convert.sh` writes from OpenTTD's C++ of the commit `upstream.txt`
names, and `build.kpp` at the root builds them (the root's README.md says how). The dedicated server came first, on
Linux and Windows, checked against OpenTTD's regression tests; the game for Linux and Windows followed it (`--game`),
then macOS (`--macos`), and since 2026-12-06 the Windows and Linux conversions of the game are one tree, each
difference between them chosen by `config::platform` (kovarex: "Just convert it to kpp in the kpp branch, replace the
cpp/hpp files by kpp and have build.kpp there. I want to do checkout, and build it"), macOS's the third platform of it
since the same evening (kovarex: "commit into openttd the fixed variant, so all platforms build from the same kpp
code"). OpenTTD's CMake build and its workflows, which build OpenTTD's C++ and publish to OpenTTD's services, are not
on this branch. Everything here is GPL-2.0, as OpenTTD is (the port of nlohmann json,
`ported/src/3rdparty/nlohmann/json.kpp`, keeps nlohmann json's MIT notice too).

## The tree: convert.sh

`kpp/convert.sh KPP WORKDIR MACOS` writes this branch's kpp code again, in about ten minutes on 4 cores, from three
conversions of the game: Windows' and Linux's, which it makes, and macOS's, MACOS, which needs a Mac (Apple's headers):
`.github/workflows/kpp-convert-macos.yml`, started by hand, makes it on GitHub's Mac and pushes it to a branch of its
own, and MACOS is a checkout of that branch (2026-12-06's: claude/project-thread-sz34tb-75, kpp 0.2.2199). Its merge
needs kpp's three-platform merge of kovarex/kpp#211 (2026-12-06: two tables written whole per platform in one file,
OpenTTD's settings tables; the first merge's `when`s and blocks with their own conditions; an asm statement no
declaration).

1. `upstream.sh` fetches the commit `upstream.txt` names, OpenTTD's C++, from this repository into WORKDIR/openttd,
   a repository of that one commit on a branch named kpp, which the scripts below read as OPENTTD. OpenTTD's version
   is then the commit's date and hash, 20261130-kpp-g5bf68af440: in a clone of this repository, a release tag that
   contains the commit would be it instead (OpenTTD's CMake names a build by `git name-rev --tags`).
2. Windows' conversion of the game (`convert-windows.sh`: `run.sh --windows --game`, below) and Linux's
   (`run.sh --game`), each with KPP_CONVERT_MARKS=1: the converter marks the code of each `#if` group it keeps.
   macOS's, MACOS, is `run.sh --macos --game` with the marks too; `tools/macos-shared-code.py` makes it say what the
   other two say where macOS's headers and OpenTTD's macOS defines write it otherwise (OpenTTD's OTTD_Point, OTTD_Rect,
   OTTD_GetString, OTTD_DrawString and OTTD_CloseConnection are its Point, Rect, GetString, DrawString and
   CloseConnection again: `added/src/os/macosx/macos_headers.kpp` renames Apple's in the C import instead; the SDK's
   byte order macros written out are ntohs, htons and htonl again, `added/src/os/macosx/macos_byte_order.kpp`'s; the
   declarations of macos.mm's functions go), and this checkout's `added/` and `added-game/` replace the ones it has.
3. `kpp --convert-merge-platform` makes the three one, Linux's and macOS's first (OpenTTD's POSIX code, which they
   share), then the two against Windows': a group whose code differs between them becomes `if constexpr` or `when` of
   `config::platform`, a file that one platform alone has `requires config::platform == Platform::X;` (two:
   `... == Platform::Linux || config::platform == Platform::Mac;`), and each platform's C imports go in a file of
   their own; it stops where they differ outside a group.
   `patches/platform-neutral-sockets.patch` and `patches/path-to-ottd.patch` give the names that the two would write
   out differently (select's set macros, the socket type, closesocket, a path's native string) a form of their own.
   `kpp --convert-merge` of the tree with itself then takes the marks away.
4. The tree replaces `src/` (the third-party code keeping its licence files) and its unit tests `tests/`; the
   Windows build's data files replace `bin/lang/` and `bin/baseset/`, and its resource script, OpenTTD's
   `ottdres.rc.in` as its Windows build configures it, is written out as `os/windows/ottdres.rc` (llvm-rc, which kpp
   compiles it with, reads no MinGW-w64 header). The converter's reports are `CONVERSION-windows.md`,
   `CONVERSION-linux.md` and `CONVERSION-macos.md`.

## A platform's conversion: run.sh

`kpp/run.sh KPP WORKDIR` converts the dedicated server for Linux, in about three minutes on 4 cores (`--game`: the
game; `--windows` and `--macos`: for those platforms, below). It, `convert-windows.sh` and `ci-convert.sh` read
OpenTTD's C++ from OPENTTD, a checkout of it (`kpp/upstream.sh . DIR` makes one, as convert.sh does):

1. OpenTTD's own CMake, configured as the dedicated server in Debug with zlib, liblzma and libpng (not LZO or curl,
   which a system may have too: with curl the server's HTTP would be http_curl.cpp, not converted yet), writes the
   generated files (strings, settings tables, the script API, rev.cpp) and compile_commands.json, from which `tools/compile-commands.py` takes the
   game's sources and its -D flags (not the host tools strgen and settingsgen, whose targets it knows by their -D
   STRGEN and SETTINGSGEN: the game itself builds strgen/strgen_base.cpp, for game_text.cpp's script strings).
2. The tree: every header of src/ but 3rdparty's and other platforms', those sources, the generated files at the
   paths their includes reach, and Squirrel (src/3rdparty/squirrel), converted with the game as Lua is for
   Factorio, its `<...>` includes rewritten to the tree's paths, md5 and Monocypher, and the social integration
   plugins' API (headers of structs of C function pointers, converted with social_integration.cpp, which includes
   them: a kpp struct's layout is C++'s, and no function of the API takes a struct by value). fmt, nlohmann json and
   Catch2 are not converted (the converter writes fmt's calls as kpp's text pieces, and nlohmann json is ported, step
   4); of nlohmann json, NLOHMANN_JSON_SERIALIZE_ENUM alone, which survey.cpp and network_survey.cpp use at namespace
   scope, is written into the tree at its header's path, for the converter to write out its uses. rev.cpp's build date
   (C++'s `__DATE__ " " __TIME__`) is the date of OpenTTD's last commit, so that the tree is the same from run to run.
   Then `patches/` change the tree's copy of OpenTTD's C++ where it uses what kpp decided not to have, or has no form
   of yet, each patch saying which rule: character traits, a std::variant over a pack, a std::unique_ptr whose deleter
   has state, a find through a transparent hasher, a typed union set from a value of another type, std::cin,
   `__VERSION__`, the local time (kpp's library has UTC time only), a format chosen at run time (fmt::runtime), a
   file's static function named as a global function the file passes as a callback (group_gui.cpp's CcCreateGroup),
   and {fmt} fields kpp's text pieces have no form of yet (a width given by an argument, around fmt::join; a whole
   range's `{}`). Each patched file still compiles as C++, and a patch that no longer applies exactly stops the run.
3. `kpp --convert` of the tree, with clang's predefined macros, the build's -D flags, the macros of stdafx.h that a
   header's #if reads, the system headers' macros that a condition of OpenTTD's reads (glibc's `__GLIBC__`, which picks
   getrandom; PATH_MAX, which sizes MAX_PATH; POSIX's `_POSIX_SYNCHRONIZED_IO`, ...: the converter reads no system
   header), and <netinet/in.h>'s INADDR_NONE (os_abstraction.h defines it where the system does not).
   Then `added/` is copied into the converted tree: kpp code that no C++ file of OpenTTD has (EndianBuffer's operators
   of a typed union, written with `alternatives(U)` as the game in kpp writes its save and load of them, since the
   converter removes code written for any `std::variant<T...>`), zlib's, liblzma's and
   libpng's macros that OpenTTD calls (`deflateInit`, `inflateInit2`, `LZMA_STREAM_INIT`, `png_jmpbuf`), each what
   its macro expands to, since kpp's C import takes no function-like macro (the game in kpp does the same for
   glibc's). png_jmpbuf's caller passes it to setjmp, which kpp declares as returning twice from its commit a1e042d9.
4. The fix passes of the Factorio and Unreal conversions (`tools/fixpasses.sh`: explicit by default, nullptr,
   `this` as a reference, unused names, static members, overrides, then explicit by default once more from a build of
   the IR), then `kpp --check`, then a build of the IR (`--emit-llvm`), whose errors `tools/classify.py` groups by
   their message. `kpp --check` generates no code once the front end has found an error, so only a build gives code
   generation's errors, and those of the instances that only code generation asks for. Once `this` is a reference in
   the tree, `ported/` is copied into it: OpenTTD's third-party code ported to kpp by hand, nlohmann json's
   `nlohmann::json` (`src/3rdparty/nlohmann/json.kpp`, over the converted header), with nlohmann's names, so that its
   users compile as they were converted. It is written in kpp, and the passes before would read its `this` as C++'s
   pointer and rewrite it as one.
5. `tests/json/run.sh` checks the port against nlohmann json itself (the run's exit status is this check's): `check.cpp`, built with OpenTTD's
   src/3rdparty/nlohmann/json.hpp (3.11.3), and `check.kpp`, the same calls in kpp built with the port, must print the
   same, byte for byte (29,295 lines): what OpenTTD calls (dump()'s layouts, numbers and escapes, parse errors, get,
   at, value, items, iteration, the enum macro's to_json and from_json), then 20,000 doubles from random bits, 5,000
   decimals, 5,000 floats, 4,000 integers, 3,000 strings of random bytes, UTF-8 or not, 6,000 documents with random
   edits (4,789 parse errors, their messages and positions) and 400 random documents. What the port does not have of
   nlohmann json (binary values, JSON pointer and patch, a parser callback, other formats) is a compile error.

KPP is a kpp binary at compiler/build/kpp of a kovarex/kpp checkout, whose scripts the fix passes run (or any kpp,
such as a release's, with KPP_ROOT naming a checkout). The pipeline needs clang, cmake, ninja, python3 and the
libraries OpenTTD's CMake looks for (zlib, liblzma, libpng).

`kpp/run.sh KPP WORKDIR --windows` converts the Windows tree, on Linux, in about five minutes:

- OpenTTD's CMake is configured for Linux first, whose host tools (strgen, settingsgen) the Windows configuration runs,
  and then cross-configured for Windows with Ubuntu's MinGW-w64 (`tools/mingw-w64.cmake`, its g++ with posix threads,
  and its zlib). That gives the Windows sources (src/os/windows/, win32.cpp's console and fonts, http_winhttp.cpp)
  and their -D flags (UNICODE, WITH_UNISCRIBE, PSAPI_VERSION). Ubuntu has no MinGW-w64 build of liblzma and libpng:
  Linux's are given to that configuration, which only has to find them.
- The tree leaves out src/os/unix/ instead of src/os/windows/, and the Direct3D driver's shaders (hlsl_shader.h, which
  no source of the dedicated server includes: raw strings in a macro's continuation lines, which the converter does
  not lex). `patches/windows/` patches Windows' own sources.
- The predefined macros are clang's for x86_64-w64-windows-gnu, kpp's windows-gnu target, with the Windows headers'
  INADDR_NONE, MAX_PATH and AI_ADDRCONFIG, and settings_table.cpp's HAS_TRUETYPE_FONT.
- `kpp --convert-platform windows`, then kpp's check, fix passes and build of the IR for windows-gnu, with MinGW-w64's
  headers and liblzma's and libpng's (Linux's: the same API). `added/src/os/windows/windows_headers.kpp` gives the
  Windows headers what OpenTTD's Windows build gives them (UNICODE, the UCRT) and winsock2.h's FD_SET as a function.
- The json port is checked by the Linux run.

Besides the Linux run's tools it needs Ubuntu's g++-mingw-w64-x86-64-posix and libz-mingw-w64-dev.

`kpp/run.sh KPP WORKDIR --game` converts the game for Linux instead of the dedicated server:

- OpenTTD's CMake without OPTION_DEDICATED: its video and sound drivers SDL3's (OpenTTD requires SDL3 or Allegro on
  Linux, and Ubuntu 24.04 has no SDL3: it is built from its source, which CMake finds through CMAKE_PREFIX_PATH), its
  fonts FreeType's and Fontconfig's, its HTTP curl's (http_curl.cpp); not Allegro, FluidSynth, HarfBuzz, ICU,
  OpusFile, Soxr or OpenGL, nor the SSE blitters. The run stops unless CMake found SDL3, FreeType, Fontconfig and curl.
- 507 sources (the server's 481). The libraries' include folders outside the system's (SDL3's, freetype2) are kpp's
  `--cinclude` folders for the check and the build of the IR (`includes.txt`, from compile_commands.json).
- `added-game/src/c_library_macros_game.kpp` imports Fontconfig's and FreeType's headers, whose includes the converter
  drops (FreeType's are computed, `#include FT_FREETYPE_H`), and has SDL3's SDL_VERSIONNUM_* macros as functions;
  `patches/game/` writes sdl3_s.cpp's SDL_stack_alloc out as alloca. settings_table.cpp's HAS_TRUETYPE_FONT is
  predefined, as its WITH_FREETYPE gives it.

Besides the Linux run's tools it needs SDL3 (a static build, which `kpp/ci-convert.sh --game` links in) and the
headers of FreeType, Fontconfig and curl.

`kpp/run.sh KPP WORKDIR --windows --game` converts the game for Windows:

- The Windows configuration without OPTION_DEDICATED: the game's drivers and fonts are Windows' own, as OpenTTD's
  Windows build has them (win32_v.cpp's GDI video, win32_s.cpp's waveOut sound, win32_m.cpp's Windows MIDI music,
  font_win32.cpp's GDI fonts with string_uniscribe.cpp's Uniscribe text layout, http_winhttp.cpp), and none of the
  libraries OpenTTD can use besides them, which MinGW-w64 has too: XAudio2 and Direct3D 11 (COM's C++ classes, which
  kpp's C import has not), OpenGL, OpusFile and Soxr; nor the SSE blitters. The Linux configuration, which only gives
  the Windows one its host tools, stays the dedicated server's.
- The tree leaves out dmusic.cpp, the DirectMusic driver (COM's C++ classes too): the game's music is the Windows MIDI
  driver's, which OpenTTD's game falls back to where DirectMusic does not start.
- `added-game-windows/src/os/windows/windows_macros_game.kpp` has winuser.h's CreateWindow as a function;
  `patches/game-windows/` writes out a C cast of a postfix expression with a Windows type (`(LONG_PTR)(...)->m`) and
  the cast to MONITORINFO that C's MONITORINFOEX needs (C++'s derives from it), and opens no console window beside the
  game in WinMain, as OpenTTD's release build opens none (the tree is converted from the Debug configuration, whose
  _DEBUG opens one).

`kpp/run.sh KPP WORKDIR --macos [--game]` converts the macOS tree, on a Mac (Apple silicon), in about six minutes on
GitHub's runner:

- OpenTTD's CMake configured there gives the macOS sources (src/os/macosx/: CoreText's fonts and text layout,
  font_osx.cpp and string_osx.cpp, the crash log, the survey) and their -D flags; WITH_COCOA is one, in OpenTTD's every
  macOS build. macos.mm and the Cocoa video driver (src/video/cocoa/) are Objective-C++, which kpp does not read:
  `added/src/os/macosx/macos_mm.kpp` is what the converted code calls of macos.mm, in kpp, through the Objective-C
  runtime's C functions (objc_msgSend cast to each method's C type), and the Cocoa video driver's setting
  `_allow_hidpi_window`, which the settings table names; `macos_headers.kpp` gives Apple's headers osx_stdafx.h's
  renames (Rect, Point, WindowClass, ...). Both are macOS's alone (`requires config::platform == Platform::Mac;`).
- The predefined macros are Apple's clang's for arm64, and `kpp --convert-platform mac` converts with macOS's own C
  header macros (sys/select.h's FD_SET, sys/_endian.h's htons, ...); Apple's headers that OpenTTD includes are C
  imports. kpp, with its bundled clang and the SDK, checks the tree and builds its IR for macOS, with `cinclude/`:
  Homebrew's liblzma and libpng headers (the SDK has none). The json port is the Linux run's to check.
- `--game`: the game's video and sound drivers are SDL3's, as on Linux: OpenTTD's own macOS video driver is Cocoa's,
  in Objective-C++, and its CMake looks for SDL3 on every system but macOS, so `tools/macos-sdl3.cmake`, included at
  the end of OpenTTD's `project()` (CMAKE_PROJECT_INCLUDE), looks for it there too (OpenTTD's sources stay as they
  are). Its fonts, text layout, sound and music stay macOS's own, as OpenTTD's are there (CoreText, AudioUnit's
  cocoa_s.cpp, AudioToolbox's cocoa_m.cpp: their driver priority is above SDL3's), and its HTTP is the SDK's curl.
  `added-game/`'s FreeType and Fontconfig imports are Linux's alone.

Besides the Linux run's tools it needs Xcode's command line tools, Homebrew's xz and libpng, and GNU's coreutils, sed,
findutils, grep and tar first on PATH; `--game` SDL3 (a static build, CMAKE_PREFIX_PATH).

## CI and releases

`.github/workflows/kpp.yml` builds and tests this branch's kpp code as `build.kpp` builds it, for every push and pull
request to this branch, every night, and when started by hand (Actions, kpp, Run workflow: a kpp version to build with,
and whether to publish). Its games run with OpenGFX 7.1, the graphics set, from Ubuntu's `openttd-opengfx` package,
which a job of its own makes a .tar (OpenGFX's own form) for the others. On Linux, GitHub's Ubuntu 24.04 runner runs
`kpp/ci.sh`:

1. kpp's latest release for Linux (or the version asked for); clang 19 and lld, Ubuntu's clang, CMake, Ninja, zlib,
   liblzma, libpng, FreeType, Fontconfig and curl from Ubuntu; SDL3 3.4.22 built from its source (kept in the cache),
   with X11, Wayland, ALSA, PulseAudio and PipeWire, which it loads as the game starts.
2. kpp builds the game in debug and in release and OpenTTD's unit tests, by the commands a person runs (the root's
   README.md): `kpp openttd debug`, `kpp openttd_test debug`, `kpp openttd release`, into `bin/`.
3. The unit tests must all pass, and OpenTTD's four regression tests (regression, stationlist, gs and gs_compat: AI
   and game scripts that play a saved game for 30,000 ticks, their output compared with the expected one by OpenTTD's
   `cmake/scripts/Regression.cmake`, as its CI runs them) must pass with both builds.
4. The game's first view: a new game (seed 1, no rivers) paused as it starts and a screenshot of its main view
   (`screenshot normal`: the view drawn afresh, not the windows), through SDL3's offscreen video driver, made by each
   build and by OpenTTD's C++ build of the commit `upstream.txt` names (its CMake build): each kpp build's PNG must be
   the C++ build's, byte for byte. The three PNGs are in the logs; when one differs, `kpp/tools/png-diff.py` says
   what differs in the job's log (the pixels and where they are, the palette, the PNG's text), and `SCREEN_ROUNDS=N`
   makes each build's screenshot N times, the C++ build's too, to tell a difference that is always there from one
   that comes and goes. (The screen as it is keeps one pixel that depends on the timing of the game's threads, in
   OpenTTD's own C++ builds too.) Before the screenshot, `zoomto 3` and `zoomto 2` put the view where the game
   scrolled it: a new game's view is at the map's north corner until the drawing thread next draws, and a fast build
   can make its world before that (the release build on macOS did, in its first game of a job).
5. The GUI, clicked through by `kpp/gui-test.sh` with both builds: on a virtual display (Xvfb, 1000x700) a new game
   opens each of the 28 menus of its main toolbar and the first item of each (the window or the tool it opens), then
   quits through its Exit dialog, and must not die on the way and end with exit status 0. The points are
   `kpp/gui-clicks.txt`'s, measured in that window, where OpenTTD scales its interface to 125%; each step's screen is
   in the logs. kovarex/kpp#206 was this: the Stations, Finances, Company and vehicle list menus closed the game, and
   no test clicked them.
6. The release game is packaged as OpenTTD packages its Linux build, the binary beside lang/, baseset/, ai/, game/,
   scripts/ and the docs (`openttd-linux-x64.tar.xz`: `./openttd`, and `./openttd -D` for a dedicated
   server).

On Windows, GitHub's Windows Server 2022 runner runs `kpp/ci-windows.sh` in Git Bash, on a checkout that keeps the
committed line endings (the regression tests' expected results among them). kpp's release for Windows (kpp.exe with its
bundled llvm-mingw toolchain, windows-gnu) builds the game in debug and in release, a windowed program as OpenTTD's is,
and the unit tests, as `build.kpp` builds them on any Windows machine (zlib, liblzma and libpng from `libraries/`,
OpenTTD's resources from `os/windows/ottdres.rc`). The unit tests and the four regression tests must pass, as on Linux.
The game's first view is checked as on Linux, through OpenTTD's Windows video driver (GDI), against OpenTTD's C++ build
of the same commit, built as OpenTTD's MinGW CI builds it, by MSYS2's UCRT64 gcc, lld, CMake and Ninja with UCRT64's
zlib, liblzma and libpng. The GUI is clicked through as on Linux, with the same `kpp/gui-clicks.txt`, by
`kpp/gui-windows/`: a kpp program (its own `build.kpp`, `kpp gui_test release`) that starts the game in a window of
1000x700 (the runner's screen is 1024x768), posts it the mouse and key messages of each click, keeps the window's
picture at each step, and fails when the game dies or shows a dialog box (kpp's error dialog, kovarex/kpp#205, among
them). The release game is packaged as OpenTTD packages its Windows build, a flat zip
(`openttd-windows-x64.zip`: `openttd.exe`, and `openttd.exe -D` for a dedicated server).

On macOS, GitHub's macos-15 runner (Apple silicon) runs `kpp/ci.sh --macos`: kpp's release for macOS (kpp with its
bundled LLVM clang and lld) builds the game in debug and in release and the unit tests, as `build.kpp` builds them on
any Mac: libpng and liblzma from `libraries/` (zlib, curl and iconv are the system's), SDL3 3.4.22 built from its
source for macOS 11 (kpp's target minimum; build.kpp's SDL3 setting, Homebrew's /opt/homebrew by default) and the
frameworks OpenTTD's CMake links and those SDL3's sdl3.pc names. The unit tests, the four regression tests and the
game's first view are checked as on Linux; the view against OpenTTD's C++ build of the same configuration (Apple's
clang, with the Cocoa driver and SDL3's: `tools/macos-sdl3.cmake`), through SDL3's dummy driver (`-v sdl`: its
offscreen one makes OpenGL windows on macOS, which have no context there). The GUI is not clicked through there
(`gui-test.sh` drives an X display). The package is laid out as the Linux one (`openttd-macos-arm64.tar.xz`:
`./openttd`, from a terminal, and `./openttd -D`), not signed by a developer. `kpp/ci-convert.sh KPP WORKDIR [--game]
[--macos]`, which converted macOS in CI until the tree had it, still converts a platform's game from OpenTTD's C++,
builds it and tests it.

After a push, the three packages become a release of this repository, its tag `kpp-` and this branch's commit
(`kpp-0123456`), its notes a few lines, marked latest. The nightly run publishes nothing: it says whether kpp's newest
release still builds OpenTTD and passes its tests. A run's page shows each step's result and time, and its logs, the
screens among them, are an artifact. The same by hand: `kpp/ci.sh KPP WORKDIR` on Linux (SDL3: SDL3's install prefix;
OPENTTD: OpenTTD's C++, `kpp/upstream.sh . DIR`; OPENGFX: a folder with OpenGFX's .tar; Xvfb, xdotool, xwd and
ImageMagick for the GUI), `kpp/ci.sh KPP WORKDIR --macos` on a Mac (the same, with Homebrew's GNU tools first on PATH,
and its liblzma and libpng for the C++ build) and `kpp/ci-windows.sh KPP WORKDIR` on Windows, in Git Bash (OPENTTD,
OPENGFX, and REFERENCE: an MSYS2 UCRT64 prefix with gcc, lld, CMake, Ninja, zlib, liblzma and libpng).

## Build times

OpenTTD's game (not the dedicated server), its C++ against this tree, on a cloud machine of 4 cores and 15 GB, one
build at a time, 2026-12-06 (`kpp/build-bench.sh`; its log in the commit that added this section):

- C++: OpenTTD 5bf68af440, the commit `upstream.txt` names, configured as `ci.sh` configures its C++ reference (SDL3,
  FreeType, Fontconfig, curl), clang 19 and lld, CMake 3.28 and Ninja 1.11, `ninja openttd`: 508 compiles and the
  link. CMake and the generators (strgen, settingsgen, the script API's), whose output this tree has committed, run
  before it and are not counted (CMake 2.0 to 2.3 s, the generators and the data files 8.9 to 11.5 s).
- kpp: this tree at c9f2860, `kpp openttd debug` and `kpp openttd release` with clang 19 and lld too, through the
  compile server, as a person's build runs; the clean builds with no C import cache and no objects. kpp 0.2.2199 for
  the clean builds, 0.2.2200 for the edits (0.2.2199's compile server missed edits on Linux and macOS,
  kovarex/kpp#208).

Clean builds, seconds, the rounds of the two interleaved:

| | C++ | kpp |
|---|---:|---:|
| debug (C++ `-g`; kpp `-O0`, DWARF) | 210.5, 211.3, 212.4 | 53.9, 53.1, 53.8 |
| release (C++ RelWithDebInfo, `-O2 -g`; kpp `-O2`, ThinLTO, DWARF) | 267.2, 261.7 | 128.1, 122.1 |
| C++ RelWithDebInfo with ThinLTO (`CMAKE_INTERPROCEDURAL_OPTIMIZATION`) | 302.1, 282.4 | |

Edits, each made and built, then undone and built, seconds per build:

| | C++ debug | kpp debug | C++ release | C++ release, ThinLTO | kpp release |
|---|---:|---:|---:|---:|---:|
| nothing changed | 0 | 0 | 0 | 0 | 0 |
| one function's body (town_cmd, GetNormalGrowthRate's `/ 50` to `/ 51`) | 4.9 to 5.6 | 1.0 to 1.4 | 6.6 to 8.0 | 65.5 to 69.5 | 67.5, then 7.1 to 8.0 |
| a template's body that 424 C++ files compile (core/math_func, Clamp's two tests swapped) | 201.3, 207.3 | 3.0, 3.1 | | | |
| a member added to Vehicle (vehicle_base) | 58.3, 57.4 | 52.0 | 75.2, 75.9 | 130.0, 127.5 | |

- kpp's release link is lld's ThinLTO with a cache: an edit whose modules it has linked before (the undo, the edit
  made again) links in 1.1 to 1.9 s, a new one in 61.7 s, every module's back end again, as C++ with ThinLTO does at
  each link (its CMake gives lld no cache). Without LTO, C++ release links in about a second.
- A member added to a class is no incremental build in kpp: the compile server builds the program again. The 52.0 s
  is that build. On 15 GB the server ran out of memory doing it (it keeps the build before it, 10.6 GB), and the
  build went on without it: kpp 0.2.2200 then exited 0 without linking (kovarex/kpp#210 links).
- That 10.6 GB, and 11 s of each clean build, are the compile server's record of what each part of the program reads,
  for the next build's incremental work: OpenTTD records 977 million names (Factorio, a larger program, about 12
  million). A clean debug build in kpp's own process, `--no-server`, takes 39.5 to 41.1 s (resolve 10.1 to 11.0 s)
  and 2.3 GB; the same with the record (`KPP_DEPENDENCY_STATS=1`, the `kpp-record` phase) 51.4 to 52.4 s (resolve
  20.8 to 22.0 s) and 10.6 GB, as through the server (51.4 to 53.4 s, the `kpp-server` phase).
- kpp 0.2.2205 (kovarex/kpp#212) records each name once for each part of the program: an answer of kpp's caches,
  given again (6 million times in OpenTTD, its network command table's 1,600 instances among them), had recorded every
  name its first computation read each time. OpenTTD's record is now 3.6 million names: a clean debug build with it
  takes 40.2 to 40.9 s (resolve 10.2 s) and its compile server 2.4 GB, against 48.6 to 50.9 s (resolve 19.4 s) and
  10.5 GB with kpp 0.2.2204 (this tree at e9d71a8, the two kpps' rounds interleaved); without the record, as before.

## State

Run 10 (2026-12-06): OpenTTD 5bf68af4, the game for Windows, Linux and macOS made one tree: `convert.sh`'s output is
this branch's `src/` and `tests/` (8 min 17 s on 4 cores), Windows' and Linux's conversions by kovarex/kpp#211's
branch (master 52448ceb with the three-platform merge), macOS's by kpp 0.2.2199 on GitHub's Mac
(`kpp-convert-macos.yml`, branch claude/project-thread-sz34tb-75).

- Windows' and Linux's conversions are run 9's: 1,169 and 1,171 files, 534 and 517 errors before the fix passes, none
  after them. macOS's: 1,175 files; `tools/macos-shared-code.py` gave 2,604 names in 155 files OpenTTD's spelling
  again, wrote 5 byte order calls as the others do and removed 3 declarations.
- `kpp --convert-merge-platform`, Linux's and macOS's: 1,188 files, 50 `#if` groups whose code differs, 14 files of
  one platform; then Windows' against the two: 1,202 files, 126 groups, 38 files of one platform; no problem in
  either. The tree: 1,183 files in `src/` (384,066 lines) and 21 in `tests/` (3,142 lines); Windows' and Linux's
  code is run 9's (the converter's reports are unchanged): 37 files changed for macOS, and 12 are new (its own and its C imports).
- build.kpp on Linux (kpp 0.2.2200): `kpp openttd debug` builds the game in 51.5 s (4 cores; the link 0.3 s), and
  `kpp openttd_test debug` the unit tests, which pass, 105 of 105; `kpp openttd debug --target windows-gnu --check`
  finds no error in Windows' (32 s). macOS's needs Apple's SDK: the CI's Mac builds and tests it.

Run 9 (2026-12-06): OpenTTD 5bf68af4, kpp 0.2.2196 (c1ccf9ca), the game for Windows and Linux made one tree:
`convert.sh`'s output is this branch's `src/` and `tests/` (8 min 49 s on 4 cores).

- Windows' conversion: 1,169 kpp files, 534 errors before the fix passes, none after them, none in the build of the IR
  for windows-gnu. Linux's: 1,171 files, 517 errors before the fix passes, none after them or in the build of the IR;
  the json port's output is nlohmann's (29,295 lines).
- `kpp --convert-merge-platform`: 1,190 files, 110 `#if` groups whose code differs between the two chosen by
  `config::platform`, 27 files of one platform, no problem. The tree: 1,171 files in `src/` (381,838 lines) and 21 in
  `tests/` (3,142 lines). The game's version is OpenTTD's commit's, 20261130-kpp-g5bf68af440 (`upstream.sh`).
- build.kpp on Linux: `kpp openttd debug` builds the game in 37 s (4 cores; the link 0.3 s), and `bin/openttd-debug -h`
  prints its help; `kpp openttd_test debug` builds the unit tests, and they pass, 105 of 105. For Windows, on Linux:
  `kpp openttd debug --target windows-gnu` builds zlib, libpng and liblzma and links `bin/openttd-debug.exe` with its
  icon, manifest, version and dialogs, and its PDB (clang 19 and Ubuntu's MinGW-w64, whose C library had to be made the
  UCRT by hand for that, as llvm-mingw's, kpp's bundled toolchain, is).

Run 8 (2026-12-05): OpenTTD 5bf68af4 with this branch at dc44eb15 (the CI, and `patches/static-operators.patch`), kpp
813a3a6a (kovarex/kpp master, with #188 and #189; release 0.2.2176), Linux dedicated server; `converted/` is its
output. The three questions to kovarex are answered, and the answers are in kpp's master: a file's private function is
a candidate of the file's calls beside the global functions of its name (kovarex/kpp#188), {fmt} fields that printf
has no specifier for are the library's pieces of them (#188), and a file's static operators stay its own, so the two
calls that compare by them in another file's template instance, std::sort's in newgrf_badge_gui.cpp and std::find's in
script_priorityqueue.cpp, pass lambdas (#189, and the patch).

- The converter read 1,533 files (406,460 lines) in 10.1 s; 11 of them have parse errors (199 in all), and it wrote
  1,154 kpp files (369,191 lines with added/ and ported/, after the fix passes).
- `kpp --check`: 865 errors before the fix passes, none after them; the build of the IR: none.
- The dedicated server links, in debug (33 s on 4 cores) and in release (`kpp --release`, -O2 and ThinLTO), and the
  unit tests pass (105 tests). The CI (above) checks all of it from kpp's release, with OpenTTD's regression tests.

Run 7 (2026-12-05): OpenTTD 5bf68af4 with this branch at f7224357 (the system headers' macros), kpp afb27d1b
(kovarex/kpp master, with #185, #186 and #187), Linux dedicated server; `converted/` is its output.

- The converter read 1,533 files (406,454 lines) in 11.7 s; 11 of them have parse errors (199 in all), and it wrote
  1,154 kpp files (369,185 lines with added/ and ported/, after the fix passes).
- `kpp --check`: 919 errors before the fix passes, 54 after them; the build of the IR: 59 errors, run 6's 59, each
  waiting on one of the three questions to kovarex (the table below).
- The system headers' macros changed 7 files and added no error: random_func.cpp calls getrandom (run 6's tree used
  its fallback, and said "Cryptographically-strong random generator unavailable; using fallback"), MAX_PATH is
  PATH_MAX (4096, where run 6's was the fallback 260), ini.cpp calls fdatasync, crashlog_unix.cpp backtrace, and
  unix.cpp statvfs for the free space and pthread_setname_np for the threads' names, as the C++ build does on Linux.
  The converter imports their headers since kovarex/kpp#187.

With the answers proposed to the three questions (kovarex/kpp branches claude/project-thread-sz34tb-35, -36 and -37,
on master afb27d1b) and the third one's patch, the tree has no error, and:

- The dedicated server links: `kpp --exe openttd` of the tree without src/tests/, with the system's libpng, zlib and
  liblzma (`--lib`). `openttd -h` prints its help, and `openttd -D` stops where the C++ build's stops in this
  container: "Failed to find a graphics set" (a game needs one, OpenGFX, which OpenTTD's CI downloads). Linking needed
  two fixes of kpp: kovarex/kpp#185 (an explicit specialization's members, CommandTraits<Commands::...>'s proc and
  flags, were named by their arguments as parsed, one name for every command: clang refused the duplicates, and a
  member template's instance of one specialization served all of them, silently) and #186 (a declaration beside a
  definition written `extern const T x = {...};` was taken for a C library's variable: 14 globals).
- The unit tests pass: built with `--tests` and without os/unix/unix_main.cpp (as C++'s openttd_test), 105 tests, 0
  failed. The C++ build's openttd_test passes its 95 test cases (2,167 assertions) with the same 40 debug lines; kpp's
  tests are 10 more because each of Catch2's SECTIONs is a test of its own.
- A clean build of the dedicated server on 4 cores (a cloud container's Xeon at 2.3 GHz), three interleaved rounds each:
  C++ (clang 19, Debug, ninja, after the generators ran) 204.4 to 206.3 s, 186.9 to 189.9 s without -g; kpp (a
  release build of the three branches with #185 to #187, -O0) 32.8 to 34.4 s, 36.0 to 36.6 s with --debug-info (front
  end 9 s, code generation 18 s, clang 5 to 7 s): about 5.6 times faster.

Run 6 (2026-12-05): OpenTTD 5bf68af4 with this branch at a29b97ca and its four new patches (the local time, a format
chosen at run time, group_gui.cpp's CcCreateGroup and {fmt} fields), kpp 4c328f25 (kovarex/kpp master, as run 5),
Linux dedicated server; `converted/` is its output.

- The converter read 1,533 files (406,454 lines) in 12.3 s; 11 of them have parse errors (199 in all), and it wrote
  1,154 kpp files (369,150 lines with added/ and ported/, after the fix passes).
- `kpp --check`: 919 errors before the fix passes, 54 after them, none of them a parse error.
- The build of the IR: 59 errors, the front end's 54 among them. Each waits on one of three questions to kovarex:

| Waiting on | Errors |
|---|---|
| A file's private function beside the global functions of its name (widget.cpp's ScaleGUITrad 20, GetSettingFromName 4, GetTownName 3, and 8 more) | 35 |
| {fmt} fields that kpp's text pieces have no form of yet (fmt::join, binary, a string's precision, pointers, UTC time) | 16 |
| A template instance and the private operators of the file that makes it (window.cpp's 6 `WindowNumber == WindowNumber`, and 2 errors they lead to) | 8 |

From run 5's 70, the four patches take 11, and add none: the local time 3 (console_cmds.cpp, debug.cpp,
newgrf_profiling.cpp), a format chosen at run time 1 (address.cpp), {fmt} fields 6 (water_regions.cpp's widths
given by an argument 5, base_media_func.h's `{}` of a vector 1) and CcCreateGroup 1. With the answers proposed to
the three questions, each built on a branch of kovarex/kpp (claude/project-thread-sz34tb-35, -36 and -37), the same
tree has 4 errors: the two instances whose comparison is a file's private operator (std::sort's in
newgrf_badge_gui.cpp, std::find's in script_priorityqueue.cpp), each reported by the front end and by code
generation. The third question's second answer, a patch of those two calls, leaves none: the dedicated server's
build of the IR has no error.

Run 5 (2026-12-04): OpenTTD 5bf68af4 with this branch at 3836736a, kpp 4c328f25 (kovarex/kpp master, with #183 and
#184), Linux dedicated server; `converted/` is its output.

- The converter read 1,533 files (406,415 lines) in 12.1 s; 11 of them have parse errors (199 in all), and it wrote
  1,154 kpp files (369,123 lines with added/ and ported/, after the fix passes).
- `kpp --check`: 928 errors before the fix passes, 63 after them, none of them a parse error.
- The build of the IR: 70 errors, the front end's 63 among them. Each waits on one of three questions to kovarex:

| Waiting on | Errors |
|---|---|
| A file's private function beside the global functions of its name (widget.cpp's ScaleGUITrad 20, GetSettingFromName 4, GetTownName 3, and 9 more) | 36 |
| {fmt} fields that kpp's text pieces have no form of yet (fmt::join, binary, a string's precision, pointers, UTC time) and formats chosen at run time | 26 |
| A template instance and the private operators of the file that makes it (window.cpp's 6 `WindowNumber == WindowNumber`, and 2 errors they lead to) | 8 |

From run 4's 108: kpp's master took it to 95 (std::Regex, inline assembly for cpu.cpp's CPUID, {fmt} fields of a
class's base value), then `patches/` and `added/` 19 (with the converter's fix for an alternative named as a template
parameter, in kovarex/kpp#183), and #183's other fixes 6: std::bind, SSE4.1's ptest and x86's intrinsic headers, an
iterator class's member types of its parameter, and a lambda in a constant table. kovarex/kpp#184 keeps 9 more away:
the fix passes wrote the braces given a std::span as `std::Span<i32, -1>{}`, whose -1 a usize template parameter
refuses as narrowing since kovarex/kpp#182; now they write `std::Span<i32>{}`.

Run 4 (2026-12-02): OpenTTD 5bf68af4 with this branch at 062c0f48, kpp 9274d8d2 (kovarex/kpp master, with #145), Linux
dedicated server; `converted/` is its output.

- The converter read 1,533 files (406,366 lines) in 10.8 s; 11 of them have parse errors (199 in all), and it
  wrote 1,154 kpp files (367,075 lines after the fix passes).
- `kpp --check`: 949 errors before the fix passes, 84 after them, none of them a parse error.
- The build of the IR: 108 errors, the front end's 84 among them. The same kpp without the port of nlohmann json
  gives 171: the port takes the 63 errors of its users (survey, crash log, the admin port's script JSON, town data,
  signature files and their test) and adds none.

| Cause, by the error's message | Errors |
|---|---|
| fmt calls (chrono, fmt::join, fmt::ptr, a precision of a string, ...) | 20 |
| Explicit conversions (WindowNumber, Hotkey, ScaleGUITrad) | 20 |
| Other undeclared names (regex 9, FMT_STRING 2, cin, char_traits, `__VERSION__`) | 14 |
| Other code generation gaps (EndianBuffer 3, std::toString of 9 arguments 3, an `asm` statement) | 7 |
| Uses of globals whose definition failed | 5 |
| Standard library gaps (std::Variant 2, std::bind 1) | 3 |
| Layouts with an unknown type (std::ranges::view_interface: kovarex/kpp#146) | 2 |
| Calls that did not resolve, in code generation | 1 |
| Other | 36 |

Code generation reports a cause once for each function or instance it fails in, so a row can be a few causes.

Run 3 (2026-12-02, kpp a060b725, kovarex/kpp#110): 598 errors, the front end's 280 among them: standard library gaps
(146, ranges 132), other code generation gaps (92), nlohmann json (49), uses of globals whose definition failed (49),
calls that did not resolve (47), other undeclared names (43) and fmt calls (29) the most. kovarex/kpp's pull requests
since (std::ranges and views, {fmt}'s calls as text pieces, ...) took it to 171, and the port of nlohmann json to 108.

Run 2 (2026-12-01, kpp f0089c00, a commit of the branch #110 was rebased from) was the first whose build reached
code generation: 3,430 errors, the front end's 288 among them, the most calls that did not resolve (755),
CommandHelper's template arguments (610), the commands' tuples converted to tuples of references (483), ranges
(357) and MakeParameters' braces (289). `kpp --check`, which the pipeline ran alone before, does not reach code
generation after a front-end error, and a build did not either while a parse error or a name declared twice stopped
it (eleven parse errors, the program's own `namespace std` and INADDR_NONE), so every earlier count, down to 315, was
the front end's alone.

Run 1 (2026-11-30, kpp 6207f397) had 5,634 errors before the fix passes and 4,874 after them, the front end's alone:
macros left unexpanded (1,239), `__VA_OPT__` (941), standard library gaps (782) and fmt calls (464) the most.
