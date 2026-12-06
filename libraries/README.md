# C libraries of the Windows build

build.kpp builds these three from their sources for Windows, where the game links them statically, as OpenTTD's
Windows build links vcpkg's; Linux links the system's. They are the versions the Windows CI's reference build had
(MSYS2's, 2026-12-05), each with its licence:

- `zlib/`: zlib 1.3.1, its library's sources, with zconf.h as zlib's CMake build writes it (zlib licence,
  `zlib/LICENSE`).
- `libpng/`: libpng 1.6.47, its library's sources, with its prebuilt pnglibconf.h (libpng licence, `libpng/LICENSE`).
- `xz/`: xz 5.8.1's liblzma, its sources and the two tuklib files it calls; its configuration is build.kpp's -D flags,
  as xz's CMake build sets them for MinGW-w64 (0BSD, `xz/COPYING`).
