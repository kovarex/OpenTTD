# OpenTTD in kpp

Work on converting OpenTTD to [kpp](https://github.com/kovarex/kpp), a C++-like language whose compiler is
designed for much faster builds ([what kpp changes from C++](https://github.com/kovarex/kpp/blob/master/docs/primer.md)).
The first target is the dedicated server on Linux, headless, checked against OpenTTD's regression tests; the
Windows game comes after it. This branch adds only this `kpp/` directory: OpenTTD's sources are untouched, and
everything here is GPL-2.0, as OpenTTD is.

## Pipeline

`kpp/run.sh KPP WORKDIR [--keep]` runs all of it, in about a minute on 4 cores:

1. OpenTTD's own CMake, configured as the dedicated server in Debug, writes the generated files (strings, settings
   tables, the script API, rev.cpp) and compile_commands.json, from which `tools/compile-commands.py` takes the
   game's sources and its -D flags.
2. The tree: every header of src/ but 3rdparty's and other platforms', those sources, the generated files at the
   paths their includes reach, and Squirrel (src/3rdparty/squirrel), converted with the game as Lua is for
   Factorio, its `<...>` includes rewritten to the tree's paths. fmt, nlohmann json and Catch2 are not converted.
3. `kpp --convert` of the tree, with clang's predefined macros and the build's -D flags.
4. The fix passes of the Factorio and Unreal conversions (`tools/fixpasses.sh`: explicit by default, nullptr,
   `this` as a reference, unused names, static members, overrides), then `kpp --check`, whose errors
   `tools/classify.py` groups by their message.
5. With `--keep`, the converted tree and the converter's report (CONVERSION.md) replace `converted/`.

KPP is a kpp binary at compiler/build/kpp of a kovarex/kpp checkout, whose scripts the fix passes run. The
pipeline needs clang, cmake, ninja, python3 and the libraries OpenTTD's CMake looks for (zlib, liblzma, libpng).

## State

Run 1 (2026-11-30): OpenTTD 5bf68af4, kpp 6207f397, Linux dedicated server; `converted/` is its output.

- The converter read 1,523 files (401,023 lines) in 9.4 s; 16 of them have parse errors (204 in all), and it
  wrote 1,147 kpp files (361,763 lines).
- `kpp --check`: 5,634 errors before the fix passes, 4,874 after them.

| Cause, by the error's message | Errors |
|---|---|
| Macros left unexpanded (saveload descriptions, data tables, Squirrel's) | 1,239 |
| `__VA_OPT__` in variadic macros (Debug, GrfMsg) | 941 |
| Standard library gaps (in_place_type 427, ranges 87, monostate 58, back_insert_iterator 41) | 782 |
| fmt calls | 464 |
| Other undeclared names (PoolID, MD5Hash, SOCKET, ...) | 335 |
| Explicit conversions (WindowNumber, Hotkey) | 143 |
| Scoped enumerators in case labels | 129 |
| File-private names and clashes | 105 |
| Static assertions not evaluated | 91 |
| nlohmann json | 49 |
| Other | 596 |

The first four make 70% of the errors, and each is a converter rule or a library addition in kovarex/kpp,
starting from a spec snippet there: `__VA_OPT__`, the nested table and saveload macros, fmt calls written as
kpp's text pieces, and the missing parts of the standard library.
