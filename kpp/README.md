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
   Factorio, its `<...>` includes rewritten to the tree's paths, and md5 and Monocypher. fmt, nlohmann json and
   Catch2 are not converted; of nlohmann json, NLOHMANN_JSON_SERIALIZE_ENUM alone, which survey.cpp and
   network_survey.cpp use at namespace scope, is written into the tree at its header's path. rev.cpp's build date
   (C++'s `__DATE__ " " __TIME__`) is the date of OpenTTD's last commit, so that the tree is the same from run to run.
3. `kpp --convert` of the tree, with clang's predefined macros, the build's -D flags, the macros of stdafx.h that a
   header's #if reads, and <netinet/in.h>'s INADDR_NONE (os_abstraction.h defines it where the system does not).
4. The fix passes of the Factorio and Unreal conversions (`tools/fixpasses.sh`: explicit by default, nullptr,
   `this` as a reference, unused names, static members, overrides), then `kpp --check`, then a build of the IR
   (`--emit-llvm`), whose errors `tools/classify.py` groups by their message. `kpp --check` generates no code once
   the front end has found an error, so only the build gives code generation's errors.
5. With `--keep`, the converted tree and the converter's report (CONVERSION.md) replace `converted/`.

KPP is a kpp binary at compiler/build/kpp of a kovarex/kpp checkout, whose scripts the fix passes run. The
pipeline needs clang, cmake, ninja, python3 and the libraries OpenTTD's CMake looks for (zlib, liblzma, libpng).

## State

Run of 2026-12-01: OpenTTD 5bf68af4, kpp f0089c00, Linux dedicated server; `converted/` is its output.

- The converter read 1,530 files (405,377 lines) in 10.6 s; 11 of them have parse errors (199 in all), and it
  wrote 1,151 kpp files (366,098 lines).
- `kpp --check`: 1,103 errors before the fix passes, 288 after them, none of them a parse error.
- The build of the IR: 3,430 errors, the front end's 288 among them. Code generation ran on OpenTTD for the first
  time in this run: `kpp --check`, which the pipeline ran alone before, does not reach it after a front-end error,
  and a build did not either while a parse error or a name declared twice stopped it (eleven parse errors, the
  program's own `namespace std` and INADDR_NONE, until kpp f0089c00 and this pipeline), so every earlier count, down
  to 315, was the front end's alone.

| Cause, by the error's message | Errors |
|---|---|
| Calls that did not resolve, in code generation | 755 |
| Calls whose template arguments are not deduced (CommandHelper::PostFromNet) | 610 |
| Tuples converted to tuples of references (the commands' arguments) | 483 |
| Ranges code generation does not support | 357 |
| Braces of a pack expansion naming their type (MakeParameters' `std::Array<StringParameter, N>{...}`) | 289 |
| Other code generation gaps | 181 |
| Standard library gaps (ranges 131, std::apply 13, views 8) | 158 |
| Uses of globals whose definition failed | 140 |
| Layouts with an unknown type | 137 |
| nlohmann json | 49 |
| Other undeclared names (to_chars, FMT_STRING, make_signed, png_jmpbuf, regex) | 47 |
| fmt calls | 29 |
| Explicit conversions (WindowNumber, Hotkey, ScaleGUITrad) | 20 |
| Static assertions not evaluated | 15 |
| Other | 160 |

Code generation reports a cause once for each function or instance it fails in, so its first rows are a few causes
each: CommandHelper's template arguments and the commands' tuples are OpenTTD's command system, the braces are one
function template, MakeParameters, in every instance.

Run 1 (2026-11-30, kpp 6207f397) had 5,634 errors before the fix passes and 4,874 after them, the front end's alone:
macros left unexpanded (1,239), `__VA_OPT__` (941), standard library gaps (782) and fmt calls (464) the most.
