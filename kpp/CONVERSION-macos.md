# Conversion report

Files written: 1175

- #if: 1275
- #undef removed: 89
- C imports written (c-imports.kpp): 53
- C member macros expanded: 6
- C type names kept: long: 10
- C type names kept: unsigned long: 2
- C type names written as kpp's: double as f64: 88
- C type names written as kpp's: float as f32: 57
- C type names written as kpp's: int as i32: 6722
- C type names written as kpp's: int16_t as i16: 147
- C type names written as kpp's: int32_t as i32: 603
- C type names written as kpp's: int64_t as i64: 278
- C type names written as kpp's: int8_t as i8: 168
- C type names written as kpp's: ptrdiff_t as i64: 50
- C type names written as kpp's: size_t as usize: 2866
- C type names written as kpp's: uint16_t as u16: 1273
- C type names written as kpp's: uint32_t as u32: 1773
- C type names written as kpp's: uint64_t as u64: 275
- C type names written as kpp's: uint8_t as u8: 3038
- C type names written as kpp's: uintptr_t as u64: 3
- C type names written as kpp's: unsigned as u32: 4
- C type names written as kpp's: unsigned char as u8: 22
- C type names written as kpp's: unsigned int as u32: 3
- C type names written as kpp's: unsigned short as u16: 7
- C++ anonymous namespaces unwrapped, their declarations private: 1
- C++ functions overloading a private one of their file written private: 2
- C++ names kept to their file written private: 3310
- C++ names of a source file that a header only it includes names kept global: 44
- Catch2 CAPTUREs written as their checks' messages: 3
- Catch2 GENERATEs written as a loop over the values: 3
- Catch2 INFOs written as their checks' messages: 3
- Catch2 sections written as tests of their own: 14
- Catch2 tests written as kpp tests: 95
- [[fallthrough]] written as fallthrough: 118
- [[noreturn]] carried from a declaration to the definition: 3
- __FILE__, __LINE__, __FUNCTION__ replaced: 11
- __VA_OPT__ of a variadic macro's arguments written out: 774
- __VA_OPT__ of no variadic arguments dropped: 251
- a path's native() given to a narrow string parameter written string() (kpp's path is wide on every target): 1
- a std::list's remove_if written removeIf: 2
- aliases of a kpp number type by its own name removed (`typedef uint8_t u8;`): 9
- allocator arguments dropped: 5
- anonymous std::variant types to union enum: 4
- anonymous std::variant types written as their union: 15
- appendTo written from the program's {fmt} formatter of its class (`out << this->base()`): 5
- argument macro expanded: 11
- bare <cmath> calls written std::: 12
- blank lines removed (runs, at the start and end, inside braces): 4038
- calls of the program's {fmt} format functions written with pieces: 167
- comment between labels joined into one moved above the label: 116
- comparisons before a conditional that shifts written in parentheses: 1
- comparisons with a shift in a macro's expansion written in parentheses (`i < (n >> 7)`): 2
- const keys of map entries dropped: 3
- continuation lines moved to keep their alignment: 174
- declarations in a source file of functions defined nowhere with their parameters, never named in the file, removed: 2
- declarations of classes defined nowhere kept: 8
- default arguments carried from declarations: 303
- do/while statement macros written without the wrapper: 928
- empty namespaces kept: the program's only declaration of their namespace: 0
- empty namespaces removed: 0
- explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here: 13
- explicit instantiations of classes removed: no effect in kpp: 4
- explicit removed: 54
- fallthrough added: 145
- fallthrough added after a label sharing the next one's statements: 27
- fallthrough after a macro's use withdrawn: its expansion ends the case: 12
- fallthrough moved out of the block ending its case: 17
- file-local aliases renamed: 58
- fixture test bodies: 1
- fmt calls whose fields read their arguments out of order, or one of them twice, written with each argument where a field reads it: 4
- fmt fields of a pointer (fmt::ptr(p), a void pointer) written std::pointer(p): 0x and its digits, as fmt writes them: 1
- fmt fields of a text's precision written std::codePoints(text, n): that many code points, as fmt counts them: 5
- fmt fields of a time's fields of fmt::gmtime(t) written std::utcTime(t, pattern): 3
- fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it): 295
- fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)): 201
- fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())): 24
- fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff): 18
- fmt {} of a floating value written as it is (the library's shortest text, positional to 1e16, where fmt chose the shorter form): 2
- fmt::format calls in macro expansions written toString(pieces): 1028
- fmt::format calls written toString(pieces): 234
- fmt::format_to calls written formatTo(iterator, pieces): 64
- fmt::join(range, separator) written std::join(range, separator): 8
- fmt::print statements written print(pieces): 46
- forward declarations removed: 2267
- friend declarations kept: 101
- function templates only specialized kept: 4
- functions declared extern in a body removed: 3
- generic std::variant code removed: 2
- headers no file includes left out: 55
- hidden friends kept: 25
- implicit added: 439
- includes removed: 9154
- includes to imports: 94
- iterator member types through IteratorTraits: 3
- labels joined into one label listing their values: 1197
- labels joined into one label listing their values, C++'s [[fallthrough]] between them gone: 4
- labels not joined: a default: 27
- library C import files written (c-imports.kpp): 1
- lines dropped by #if: 1989
- local function-like macro: 253
- local macro expanded: 12721
- locals and parameters named as a kpp number type renamed (`i16` is i16_): 3
- macro constants of a source file written private: 75
- macro known: 2
- macro naming a type to alias: 1
- macro to constant: 229
- macro todo: 22
- macro use rewritten: 19
- macros calling a function-like macro written out: 31
- macros reading a member or an element written out: 375
- member function bodies kept outside their classes: a template's: 61
- member function bodies kept outside their classes: defined in another file: 835
- member function bodies kept outside their classes: parameter types written otherwise: 19
- member function bodies moved into their classes: 75
- member function bodies written in their classes: 2320
- name macros written out: 3648
- namespace std blocks of stand-ins for the library's functions removed (the library's stand): 1
- namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor): 63
- namespace- and class-scope objects initialized by parentheses written with braces: a class of the program: 202
- operator!= dropped: the negation of ==: 1
- parameters left unnamed as the definition leaves them, its body moved into the class: 3
- parameters named as the definition names them, its body moved into the class: 5
- parenthesized declarator names unwrapped: 5
- source_location::current() to caller: 10
- spliced macros: 842
- spliced macros written out: 112
- static dropped from a header declaration: 7397
- statics at namespace scope the conversion left, dropped (their names global, as kpp took them): 191
- std renamed: 16628
- std static member renamed: 1
- std::array<T, N>({...}) written as the array's braces, std::Array<T, N>{{...}}: 1
- std::bind written as a lambda: 1
- std::chrono names after using namespace std::chrono renamed: 9
- std::chrono renamed: 196
- std::get of a template's type on a union enum: 4
- std::get on a union enum: 31
- std::get_if on a union enum: 8
- std::holds_alternative of a template's type on a union enum: 2
- std::holds_alternative on a union enum: 20
- std::isgraph (no mapping): 1
- std::literals (no mapping): 1
- std::ranges algorithms renamed: 251
- std::string += of C text written << StringView(x): 2
- std::string += written <<: 96
- std::variant constructions in an alternative written U(U::Tag, ...) in a macro's expansion: 439
- std::variant to union enum: 16
- std::views renamed: 17
- std::visit on a union enum: 20
- string macros written out: 103
- struct bases written public (structs written as classes): 229
- structs written as classes (design.md "struct and class"): a polymorphic base: 26
- structs written as classes (design.md "struct and class"): a private or protected member: 54
- structs written as classes (design.md "struct and class"): a virtual function: 317
- template keyword dropped: 3
- test functions and classes marked: 6
- this-> added: 3020
- todo: 339
- trailing break removed: 4789
- trait class to its type: 20
- trait class to its value: 8
- typename dropped: 164
- unique_ptr<T[]> to UniqueArray: 50
- using namespace for chrono removed: 3
- {fmt} format functions of the program taking a Text: 3
- {fmt} formatters of the program's types removed (each type's appendTo writes its text; an enumeration's field, its number): 1
- {fmt}'s formatter of every enumeration written fmtText, which a field of a value of unknown type calls: 1

## src/3rdparty/md5/md5.kpp
- md5.h: #if 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 4; spliced macros 1; static dropped from a header declaration 1; std renamed 2; structs written as classes (design.md "struct and class"): a private or protected member 1;
- md5.cpp: C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint32_t as u32 39; C type names written as kpp's: uint8_t as u8 15; C++ names kept to their file written private 4; includes removed 4; macro constants of a source file written private 65; macro to constant 65; std renamed 10; this-> added 6;
## src/3rdparty/monocypher/monocypher-ed25519.kpp
- monocypher-ed25519.h: #if 3; includes removed 1; lines dropped by #if 1; spliced macros 1; todo 1;
  - TODO 59: #ifdef MONOCYPHER_CPP_NAMESPACE: MONOCYPHER_CPP_NAMESPACE defined by no build flag and no converted file it includes, so undefined
- monocypher-ed25519.cpp: #if 2; C type names written as kpp's: int as i32 4; C type names written as kpp's: size_t as usize 53; C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 18; aliases of a kpp number type by its own name removed (`typedef uint8_t u8;`) 2; comparisons with a shift in a macro's expansion written in parentheses (`i < (n >> 7)`) 2; continuation lines moved to keep their alignment 6; includes removed 1; lines dropped by #if 2; local function-like macro 6; local macro expanded 29; locals and parameters named as a kpp number type renamed (`i16` is i16_) 3; todo 2;
  - TODO 56: #ifdef MONOCYPHER_CPP_NAMESPACE: MONOCYPHER_CPP_NAMESPACE defined by no build flag and no converted file it includes, so undefined
  - TODO 498: #ifdef MONOCYPHER_CPP_NAMESPACE: MONOCYPHER_CPP_NAMESPACE defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/monocypher/monocypher.kpp
- monocypher.h: #if 3; includes to imports 2; lines dropped by #if 1; macro to constant 3; spliced macros 1; todo 1;
  - TODO 60: #ifdef MONOCYPHER_CPP_NAMESPACE: MONOCYPHER_CPP_NAMESPACE defined by no build flag and no converted file it includes, so undefined
- monocypher.cpp: #if 3; C type names written as kpp's: int as i32 52; C type names written as kpp's: size_t as usize 141; C type names written as kpp's: unsigned as u32 2; C++ names kept to their file written private 83; aliases of a kpp number type by its own name removed (`typedef uint8_t u8;`) 7; continuation lines moved to keep their alignment 10; includes removed 1; lines dropped by #if 5; local function-like macro 14; local macro expanded 201; macro constants of a source file written private 3; macro to constant 3; spliced macros 1; spliced macros written out 4; todo 3;
  - TODO 56: #ifdef MONOCYPHER_CPP_NAMESPACE: MONOCYPHER_CPP_NAMESPACE defined by no build flag and no converted file it includes, so undefined
  - TODO 513: #ifdef BLAKE2_NO_UNROLLING: BLAKE2_NO_UNROLLING defined by no build flag and no converted file it includes, so undefined
  - TODO 2954: #ifdef MONOCYPHER_CPP_NAMESPACE: MONOCYPHER_CPP_NAMESPACE defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/nlohmann/json.kpp
- json.hpp: local function-like macro 1;
## src/3rdparty/openttd_social_integration_api/openttd_social_integration_api.kpp
- openttd_social_integration_api.h: #if 1; includes removed 1; spliced macros 1;
## src/3rdparty/openttd_social_integration_api/openttd_social_integration_api_v1.kpp
- openttd_social_integration_api_v1.h: #if 3; spliced macros 1;
## src/3rdparty/squirrel/include/sqstdaux.kpp
- sqstdaux.h: #if 1; forward declarations removed 2; spliced macros 1;
## src/3rdparty/squirrel/include/sqstdmath.kpp
- sqstdmath.h: #if 1; forward declarations removed 1; spliced macros 1;
## src/3rdparty/squirrel/include/squirrel.kpp
- squirrel.h: #if 2; C type names written as kpp's: float as f32 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: uint64_t as u64 2; forward declarations removed 134; includes removed 1; lines dropped by #if 1; local function-like macro 25; macro to constant 37; spliced macros 1; std renamed 27; structs written as classes (design.md "struct and class"): a private or protected member 1; todo 1;
  - TODO 41: #ifdef SQUSEDOUBLE: SQUSEDOUBLE defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/sqstdlib/sqstdaux.kpp
- sqstdaux.cpp: C++ names kept to their file written private 1; fmt::format calls written toString(pieces) 19; includes removed 5; local macro expanded 2; std renamed 11; trailing break removed 17;
## src/3rdparty/squirrel/sqstdlib/sqstdmath.kpp
- sqstdmath.cpp: #if 4; C type names written as kpp's: int as i32 1; C++ names kept to their file written private 2; includes removed 4; includes to imports 1; lines dropped by #if 19; local function-like macro 3; local macro expanded 33; macro use rewritten 1; std renamed 1; todo 3;
  - TODO 28: #ifdef EXPORT_DEFAULT_SQUIRREL_FUNCTIONS: EXPORT_DEFAULT_SQUIRREL_FUNCTIONS defined by no build flag and no converted file it includes, so undefined
  - TODO 85: #ifdef EXPORT_DEFAULT_SQUIRREL_FUNCTIONS: EXPORT_DEFAULT_SQUIRREL_FUNCTIONS defined by no build flag and no converted file it includes, so undefined
  - TODO 106: #ifdef EXPORT_DEFAULT_SQUIRREL_FUNCTIONS: EXPORT_DEFAULT_SQUIRREL_FUNCTIONS defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqapi.kpp
- sqapi.cpp: #if 3; C type names written as kpp's: int as i32 4; C type names written as kpp's: unsigned short as u16 2; default arguments carried from declarations 2; fmt fields of a text's precision written std::codePoints(text, n): that many code points, as fmt counts them 1; fmt::format calls written toString(pieces) 3; includes removed 17; labels joined into one label listing their values 3; lines dropped by #if 4; local function-like macro 2; local macro expanded 227; std renamed 25; todo 3; trailing break removed 37;
  - TODO 158: #ifdef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 168: #ifdef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 1088: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqarray.kpp
- sqarray.h: #if 2; local macro expanded 10; spliced macros 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 26; todo 1;
  - TODO 19: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqbaselib.kpp
- sqbaselib.cpp: #if 7; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: size_t as usize 4; C++ names kept to their file written private 45; fmt::format calls written toString(pieces) 1; includes removed 12; includes to imports 1; labels joined into one label listing their values 2; lines dropped by #if 140; local function-like macro 1; local macro expanded 110; std renamed 50; string macros written out 1; todo 5; trailing break removed 16;
  - TODO 39: #ifdef EXPORT_DEFAULT_SQUIRREL_FUNCTIONS: EXPORT_DEFAULT_SQUIRREL_FUNCTIONS defined by no build flag and no converted file it includes, so undefined
  - TODO 181: #ifdef EXPORT_DEFAULT_SQUIRREL_FUNCTIONS: EXPORT_DEFAULT_SQUIRREL_FUNCTIONS defined by no build flag and no converted file it includes, so undefined
  - TODO 243: #ifdef EXPORT_DEFAULT_SQUIRREL_FUNCTIONS: EXPORT_DEFAULT_SQUIRREL_FUNCTIONS defined by no build flag and no converted file it includes, so undefined
  - TODO 255: #ifdef EXPORT_DEFAULT_SQUIRREL_FUNCTIONS: EXPORT_DEFAULT_SQUIRREL_FUNCTIONS defined by no build flag and no converted file it includes, so undefined
  - TODO 262: #ifdef EXPORT_DEFAULT_SQUIRREL_FUNCTIONS: EXPORT_DEFAULT_SQUIRREL_FUNCTIONS defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqclass.kpp
- sqclass.h: #if 3; C type names written as kpp's: unsigned char as u8 2; forward declarations removed 1; local function-like macro 7; local macro expanded 17; macro to constant 3; spliced macros 1; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 23; todo 2;
  - TODO 63: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 153: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
- sqclass.cpp: includes removed 7; local macro expanded 34; this-> added 70;
## src/3rdparty/squirrel/squirrel/sqclosure.kpp
- sqclosure.h: #if 4; forward declarations removed 1; local macro expanded 24; spliced macros 1; structs written as classes (design.md "struct and class"): a virtual function 3; this-> added 22; todo 3;
  - TODO 34: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 68: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 108: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqcompiler.kpp
- sqcompiler.h: #if 1; forward declarations removed 2; macro to constant 66; spliced macros 1; std renamed 2;
- sqcompiler.cpp: #if 2; C type names written as kpp's: unsigned char as u8 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls written toString(pieces) 3; includes removed 14; labels joined into one label listing their values 38; lines dropped by #if 2; local function-like macro 2; local macro expanded 31; macro constants of a source file written private 2; macro to constant 2; macros reading a member or an element written out 33; spliced macros 1; std renamed 7; this-> added 819; todo 2; trailing break removed 91;
  - TODO 171: #ifdef _DEBUG_DUMP: _DEBUG_DUMP defined by no build flag and no converted file it includes, so undefined
  - TODO 1300: #ifdef _DEBUG_DUMP: _DEBUG_DUMP defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqdebug.kpp
- sqdebug.cpp: fmt fields of a text's precision written std::codePoints(text, n): that many code points, as fmt counts them 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls written toString(pieces) 5; includes removed 10; local macro expanded 33; std renamed 1; this-> added 10; trailing break removed 3;
## src/3rdparty/squirrel/squirrel/sqfuncproto.kpp
- sqfuncproto.h: #if 1; includes removed 1; local function-like macro 3; local macro expanded 12; spliced macros 1; std renamed 2; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 56;
## src/3rdparty/squirrel/squirrel/sqfuncstate.kpp
- sqfuncstate.h: #if 2; includes removed 1; lines dropped by #if 1; spliced macros 1; std renamed 1; this-> added 7; todo 1;
  - TODO 11: #ifdef _DEBUG_DUMP: _DEBUG_DUMP defined by no build flag and no converted file it includes, so undefined
- sqfuncstate.cpp: #if 2; C type names written as kpp's: unsigned char as u8 9; includes removed 10; labels joined into one label listing their values 2; lines dropped by #if 171; local macro expanded 17; std renamed 14; this-> added 131; todo 2; trailing break removed 13;
  - TODO 18: #ifdef _DEBUG_DUMP: _DEBUG_DUMP defined by no build flag and no converted file it includes, so undefined
  - TODO 113: #ifdef _DEBUG_DUMP: _DEBUG_DUMP defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqlexer.kpp
- sqlexer.h: #if 1; spliced macros 1; std renamed 5; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 3;
- sqlexer.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 2; fallthrough added 16; fallthrough after a macro's use withdrawn: its expansion ends the case 3; includes removed 9; includes to imports 1; labels joined into one label listing their values 14; local function-like macro 4; local macro expanded 158; macro constants of a source file written private 1; macro to constant 6; spliced macros 1; spliced macros written out 67; std renamed 7; this-> added 76; trailing break removed 15;
## src/3rdparty/squirrel/squirrel/sqobject.kpp
- sqobject.h: #if 2; C type names written as kpp's: size_t as usize 3; forward declarations removed 5; implicit added 18; includes removed 2; lines dropped by #if 1; local function-like macro 33; local macro expanded 45; macro naming a type to alias 1; macro to constant 23; spliced macros 1; std renamed 11; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a private or protected member 1; structs written as classes (design.md "struct and class"): a virtual function 4; this-> added 104; todo 1;
  - TODO 370: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
- sqobject.cpp: #if 1; C type names written as kpp's: unsigned short as u16 2; fmt::format calls written toString(pieces) 2; includes removed 12; labels joined into one label listing their values 2; local function-like macro 1; local macro expanded 118; std renamed 8; this-> added 127; todo 1; trailing break removed 9;
  - TODO 489: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqopcodes.kpp
- sqopcodes.h: #if 1; C type names written as kpp's: unsigned char as u8 7; implicit added 1; includes removed 1; macro to constant 4; spliced macros 1; std renamed 1; this-> added 5;
## src/3rdparty/squirrel/squirrel/sqpcheader.kpp
- sqpcheader.h: #if 2; includes removed 4; spliced macros 1; todo 1;
  - TODO 5: #if defined(_MSC_VER) && defined(_DEBUG): _MSC_VER defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqstate.kpp
- sqstate.h: #if 4; forward declarations removed 4; includes removed 2; local function-like macro 1; macro to constant 1; spliced macros 12; std renamed 15; structs written as classes (design.md "struct and class"): a private or protected member 3; todo 3;
  - TODO 36: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 62: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 79: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
- sqstate.cpp: #if 7; C type names written as kpp's: size_t as usize 4; C++ names kept to their file written private 1; implicit added 1; includes removed 13; local function-like macro 2; local macro expanded 77; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 4; std renamed 8; std::ranges algorithms renamed 1; string macros written out 18; this-> added 157; todo 5; trailing break removed 26;
  - TODO 95: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 182: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 249: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 331: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 385: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/sqstring.kpp
- sqstring.h: #if 1; C type names written as kpp's: size_t as usize 1; implicit added 1; spliced macros 1; std renamed 7; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/3rdparty/squirrel/squirrel/sqtable.kpp
- sqtable.h: #if 2; includes removed 1; labels joined into one label listing their values 1; local function-like macro 1; local macro expanded 13; spliced macros 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 8; todo 1;
  - TODO 62: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
- sqtable.cpp: includes removed 7; local macro expanded 13; this-> added 52;
## src/3rdparty/squirrel/squirrel/squserdata.kpp
- squserdata.h: #if 2; local macro expanded 7; spliced macros 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 11; todo 1;
  - TODO 20: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
## src/3rdparty/squirrel/squirrel/squtils.kpp
- squtils.h: #if 1; C type names written as kpp's: size_t as usize 6; fmt::format calls written toString(pieces) 1; forward declarations removed 3; includes removed 2; local function-like macro 5; local macro expanded 2; spliced macros 1; std renamed 3; this-> added 62;
## src/3rdparty/squirrel/squirrel/sqvm.kpp
- sqvm.h: #if 4; C type names written as kpp's: int as i32 2; C type names written as kpp's: unsigned short as u16 2; forward declarations removed 1; implicit added 2; includes removed 2; lines dropped by #if 1; local function-like macro 5; local macro expanded 1; macro to constant 3; spliced macros 3; spliced macros written out 7; std renamed 2; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 16; todo 3;
  - TODO 110: #ifdef _DEBUG_DUMP: _DEBUG_DUMP defined by no build flag and no converted file it includes, so undefined
  - TODO 114: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
  - TODO 201: #ifndef NO_GARBAGE_COLLECTOR: NO_GARBAGE_COLLECTOR defined by no build flag and no converted file it includes, so undefined
- sqvm.cpp: #if 4; C type names written as kpp's: double as f64 2; C type names written as kpp's: int as i32 6; C type names written as kpp's: size_t as usize 1; [[fallthrough]] written as fallthrough 5; bare <cmath> calls written std:: 1; fallthrough added 11; fallthrough after a macro's use withdrawn: its expansion ends the case 9; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 5; fmt::format calls written toString(pieces) 27; implicit added 1; includes removed 15; includes to imports 1; labels joined into one label listing their values 17; lines dropped by #if 45; local function-like macro 7; local macro expanded 457; macros reading a member or an element written out 219; spliced macros 7; std renamed 18; this-> added 523; todo 3; trailing break removed 54;
  - TODO 750: #ifdef _DEBUG_DUMP: _DEBUG_DUMP defined by no build flag and no converted file it includes, so undefined
  - TODO 1058: #ifdef _DEBUG_DUMP: _DEBUG_DUMP defined by no build flag and no converted file it includes, so undefined
  - TODO 1561: #ifdef _DEBUG_DUMP: _DEBUG_DUMP defined by no build flag and no converted file it includes, so undefined
## src/ai/ai.kpp
- ai.hpp: #if 1; C type names written as kpp's: int as i32 2; includes removed 2; spliced macros 1; std renamed 8;
## src/ai/ai_config.kpp
- ai_config.hpp: #if 1; C type names written as kpp's: int as i32 1; includes removed 2; spliced macros 1; std renamed 1;
- ai_config.cpp: C type names written as kpp's: int as i32 1; includes removed 8; std renamed 2;
## src/ai/ai_core.kpp
- ai_core.cpp: C type names written as kpp's: int as i32 2; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 14; local macro expanded 2; std renamed 16;
## src/ai/ai_gui.kpp
- ai_gui.hpp: #if 1; forward declarations removed 1; spliced macros 1;
- ai_gui.cpp: C type names written as kpp's: int as i32 11; C++ names kept to their file written private 2; includes removed 16; labels joined into one label listing their values 5; name macros written out 8; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 27; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 12;
## src/ai/ai_info.kpp
- ai_info.hpp: #if 1; C type names written as kpp's: int as i32 2; includes removed 1; spliced macros 1; std renamed 5;
- ai_info.cpp: C type names written as kpp's: int as i32 1; C++ names kept to their file written private 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls written toString(pieces) 1; includes removed 8; local macro expanded 1; std renamed 10; std::ranges algorithms renamed 1;
## src/ai/ai_instance.kpp
- ai_instance.hpp: #if 1; C type names written as kpp's: int as i32 2; includes removed 1; spliced macros 1; std renamed 2;
- ai_instance.cpp: C type names written as kpp's: int as i32 2; includes removed 17; std renamed 4;
## src/ai/ai_scanner.kpp
- ai_scanner.hpp: #if 1; C type names written as kpp's: int as i32 2; includes removed 1; spliced macros 1; std renamed 10; string macros written out 2;
- ai_scanner.cpp: C type names written as kpp's: int as i32 3; __VA_OPT__ of no variadic arguments dropped 2; do/while statement macros written without the wrapper 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 2; fmt::format calls written toString(pieces) 3; includes removed 11; local macro expanded 2; std renamed 15; std::ranges algorithms renamed 2; std::views renamed 1; this-> added 1;
## src/aircraft.kpp
- aircraft.h: #if 1; C type names written as kpp's: int as i32 9; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 8; forward declarations removed 13; implicit added 1; includes removed 2; spliced macros 1; static dropped from a header declaration 5; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/aircraft_cmd.kpp
- aircraft_cmd.h: #if 1; forward declarations removed 1; includes removed 3; spliced macros 1;
- aircraft_cmd.cpp: C type names written as kpp's: int as i32 44; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint16_t as u16 7; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 13; C++ names kept to their file written private 46; __VA_OPT__ of a variadic macro's arguments written out 2; default arguments carried from declarations 2; do/while statement macros written without the wrapper 2; fallthrough added 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 2; forward declarations removed 7; includes removed 34; labels joined into one label listing their values 7; local macro expanded 4; name macros written out 2; std renamed 19; trailing break removed 9;
## src/aircraft_gui.kpp
- aircraft_gui.cpp: C type names written as kpp's: int as i32 7; includes removed 10; name macros written out 14;
## src/airport.kpp
- airport.h: #if 1; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 19; forward declarations removed 4; implicit added 1; includes removed 2; spliced macros 1; static dropped from a header declaration 7; std renamed 2; this-> added 2;
- airport.cpp: #undef removed 3; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 7; C++ names kept to their file written private 2; forward declarations removed 2; implicit added 1; includes removed 7; local function-like macro 3; local macro expanded 11; std renamed 3; trailing break removed 4;
## src/airport_cmd.kpp
- airport_cmd.h: #if 1; forward declarations removed 1; includes removed 1; spliced macros 1;
## src/airport_gui.kpp
- airport_gui.cpp: C type names written as kpp's: int as i32 21; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint8_t as u8 8; C++ names kept to their file written private 9; forward declarations removed 2; includes removed 30; labels joined into one label listing their values 1; name macros written out 18; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 7; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 18;
## src/animated_tile.kpp
- animated_tile.cpp: default arguments carried from declarations 2; includes removed 7; std renamed 15; std::ranges algorithms renamed 1;
## src/animated_tile_func.kpp
- animated_tile_func.h: #if 1; forward declarations removed 4; includes removed 1; spliced macros 1;
## src/animated_tile_map.kpp
- animated_tile_map.h: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 2; spliced macros 1;
## src/articulated_vehicles.kpp
- articulated_vehicles.h: #if 1; forward declarations removed 10; includes removed 2; spliced macros 1;
- articulated_vehicles.cpp: C type names written as kpp's: uint16_t as u16 2; C++ names kept to their file written private 4; fallthrough added 1; includes removed 11; std renamed 1; trailing break removed 2;
## src/autocompletion.kpp
- autocompletion.h: #if 1; C type names written as kpp's: size_t as usize 1; implicit added 1; includes removed 1; spliced macros 1; std renamed 12;
- autocompletion.cpp: C type names written as kpp's: size_t as usize 1; includes removed 3; std renamed 2; this-> added 6;
## src/autoreplace.kpp
- autoreplace.cpp: includes removed 7; std renamed 2; std::ranges algorithms renamed 3;
## src/autoreplace_cmd.kpp
- autoreplace_cmd.h: #if 1; forward declarations removed 2; includes removed 4; local macro expanded 2; spliced macros 1; std renamed 2;
- autoreplace_cmd.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 12; forward declarations removed 3; includes removed 26; std renamed 47; this-> added 3; trailing break removed 4;
## src/autoreplace_func.kpp
- autoreplace_func.h: #if 1; forward declarations removed 6; includes removed 2; spliced macros 1;
## src/autoreplace_gui.kpp
- autoreplace_gui.h: #if 1; forward declarations removed 3; includes removed 3; spliced macros 1;
- autoreplace_gui.cpp: C type names written as kpp's: int as i32 10; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 8; includes removed 26; labels joined into one label listing their values 4; name macros written out 22; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 19; std::ranges algorithms renamed 1; this-> added 4; trailing break removed 37;
## src/autoreplace_type.kpp
- autoreplace_type.h: #if 1; includes removed 2; spliced macros 1; std renamed 1;
## src/autoslope.kpp
- autoslope.h: #if 1; C type names written as kpp's: int as i32 2; includes removed 3; spliced macros 1;
## src/base_consist.kpp
- base_consist.h: #if 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 1; includes removed 3; spliced macros 1; std renamed 1; structs written as classes (design.md "struct and class"): a virtual function 1;
- base_consist.cpp: includes removed 3;
## src/base_media_base.kpp
- base_media_base.h: #if 1; C type names written as kpp's: int as i32 5; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 1; declarations of classes defined nowhere kept 1; forward declarations removed 5; includes removed 7; spliced macros 1; std renamed 45; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/base_media_func.kpp
- base_media_func.h: C type names written as kpp's: int as i32 6; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 1; __VA_OPT__ of a variadic macro's arguments written out 8; do/while statement macros written without the wrapper 7; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 9; fmt::format calls in macro expansions written toString(pieces) 8; fmt::format calls written toString(pieces) 8; fmt::format_to calls written formatTo(iterator, pieces) 6; fmt::join(range, separator) written std::join(range, separator) 4; forward declarations removed 1; includes removed 8; local macro expanded 8; std renamed 33; std::ranges algorithms renamed 2; trailing break removed 4;
## src/base_media_graphics.kpp
- base_media_graphics.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 1; includes removed 1; spliced macros 1; std renamed 6; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/base_media_music.kpp
- base_media_music.h: #if 1; C type names written as kpp's: int as i32 3; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 2; includes removed 1; spliced macros 1; static dropped from a header declaration 4; std renamed 12; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a polymorphic base 1;
## src/base_media_sounds.kpp
- base_media_sounds.h: #if 1; C type names written as kpp's: size_t as usize 1; includes removed 1; spliced macros 1; std renamed 2; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a polymorphic base 1;
## src/base_station_base.kpp
- base_station_base.h: #if 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 10; function templates only specialized kept 1; includes removed 4; spliced macros 1; std renamed 14; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a polymorphic base 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/blitter/32bpp_anim.kpp
- 32bpp_anim.hpp: #if 1; C type names written as kpp's: int as i32 28; C type names written as kpp's: ptrdiff_t as i64 3; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 2; includes removed 1; spliced macros 1; static dropped from a header declaration 1; std renamed 4; unique_ptr<T[]> to UniqueArray 1;
- 32bpp_anim.cpp: C type names written as kpp's: int as i32 38; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 25; C type names written as kpp's: uint32_t as u32 18; C type names written as kpp's: uint8_t as u8 8; C type names written as kpp's: uintptr_t as u64 1; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fallthrough added 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 7; local macro expanded 1; std renamed 9; this-> added 11; trailing break removed 6; unique_ptr<T[]> to UniqueArray 1;
## src/blitter/32bpp_base.kpp
- 32bpp_base.hpp: #if 1; C type names written as kpp's: int as i32 30; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 6; includes removed 3; spliced macros 1;
- 32bpp_base.cpp: C type names written as kpp's: int as i32 30; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 19; includes removed 4; std renamed 3;
## src/blitter/32bpp_optimized.kpp
- 32bpp_optimized.hpp: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; spliced macros 1; std renamed 3;
- 32bpp_optimized.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint16_t as u16 11; C type names written as kpp's: uint32_t as u32 12; C type names written as kpp's: uint8_t as u8 19; C++ names kept to their file written private 1; fallthrough added 1; includes removed 6; std renamed 12; this-> added 6; trailing break removed 6; unique_ptr<T[]> to UniqueArray 4;
## src/blitter/32bpp_simple.kpp
- 32bpp_simple.hpp: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 6; includes removed 2; spliced macros 1; std renamed 3;
- 32bpp_simple.cpp: C type names written as kpp's: int as i32 7; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 6; local macro expanded 1; std renamed 2; trailing break removed 6;
## src/blitter/8bpp_base.kpp
- 8bpp_base.hpp: #if 1; C type names written as kpp's: int as i32 29; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; spliced macros 1;
- 8bpp_base.cpp: C type names written as kpp's: int as i32 32; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 23; includes removed 6; std renamed 7;
## src/blitter/8bpp_optimized.kpp
- 8bpp_optimized.hpp: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; includes removed 2; spliced macros 1; std renamed 3;
- 8bpp_optimized.cpp: C type names written as kpp's: int as i32 7; C type names written as kpp's: uint8_t as u8 11; C++ names kept to their file written private 1; includes removed 5; labels joined into one label listing their values 2; std renamed 6; trailing break removed 4;
## src/blitter/8bpp_simple.kpp
- 8bpp_simple.hpp: #if 1; includes removed 2; spliced macros 1; std renamed 3;
- 8bpp_simple.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 1; includes removed 4; labels joined into one label listing their values 2; trailing break removed 4;
## src/blitter/base.kpp
- base.hpp: #if 1; C type names written as kpp's: int as i32 46; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint8_t as u8 4; includes removed 1; spliced macros 1; std renamed 1;
## src/blitter/common.kpp
- common.hpp: #if 1; C type names written as kpp's: int as i32 35; C type names written as kpp's: int64_t as i64 15; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 4; includes removed 2; spliced macros 1; std renamed 13;
## src/blitter/factory.kpp
- factory.hpp: #if 2; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt::format calls in macro expansions written toString(pieces) 2; fmt::format_to calls written formatTo(iterator, pieces) 3; includes removed 3; lines dropped by #if 2; local macro expanded 2; spliced macros 1; std renamed 18; todo 1;
  - TODO 116: #if defined(DEDICATED): DEDICATED defined by no build flag and no converted file it includes, so undefined
## src/blitter/null.kpp
- null.hpp: #if 1; C type names written as kpp's: int as i32 29; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; spliced macros 1; std renamed 3;
- null.cpp: C++ names kept to their file written private 1; includes removed 3;
## src/bmp.kpp
- bmp.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 2; includes removed 2; spliced macros 1; std renamed 2;
- bmp.cpp: C type names written as kpp's: size_t as usize 10; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 21; C++ names kept to their file written private 6; includes removed 5; trailing break removed 7;
## src/bootstrap_gui.kpp
- bootstrap_gui.cpp: #if 4; C type names written as kpp's: int as i32 5; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 8; __VA_OPT__ of no variadic arguments dropped 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 18; labels joined into one label listing their values 1; lines dropped by #if 64; local macro expanded 2; name macros written out 5; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 4; std renamed 4; structs written as classes (design.md "struct and class"): a virtual function 1; todo 4; trailing break removed 5;
  - TODO 16: #if defined(WITH_FREETYPE) || defined(WITH_UNISCRIBE) || defined(WITH_COCOA): WITH_FREETYPE, WITH_UNISCRIBE defined by no build flag and no converted file it includes, so undefined
  - TODO 287: #if defined(__EMSCRIPTEN__): __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 372: #if defined(__EMSCRIPTEN__) || (defined(_WIN32) && defined(WITH_UNISCRIBE)) || (defined(WITH_FREETYPE) && (defined(WITH_FONTCONFIG) || defined(__APPLE__))) || defined(WITH_COCOA): WITH_FONTCONFIG, WITH_FREETYPE, WITH_UNISCRIBE, _WIN32, __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 378: #if defined(__EMSCRIPTEN__): __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/bridge.kpp
- bridge.h: #if 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 4; forward declarations removed 6; includes removed 4; local macro expanded 1; spliced macros 1; static dropped from a header declaration 1; std renamed 3;
## src/bridge_gui.kpp
- bridge_gui.cpp: C type names written as kpp's: int as i32 5; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 4; includes removed 20; name macros written out 10; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 12; this-> added 2; trailing break removed 18;
## src/bridge_map.kpp
- bridge_map.h: #if 1; C type names written as kpp's: int as i32 1; forward declarations removed 4; includes removed 4; spliced macros 1;
- bridge_map.cpp: C type names written as kpp's: int as i32 1; C++ names kept to their file written private 1; includes removed 5;
## src/bridge_type.kpp
- bridge_type.h: #if 1; C type names written as kpp's: uint8_t as u8 4; includes removed 1; local macro expanded 1; spliced macros 1; static dropped from a header declaration 2;
## src/build_vehicle_gui.kpp
- build_vehicle_gui.cpp: C type names written as kpp's: double as f64 6; C type names written as kpp's: int as i32 96; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 8; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 32; default arguments carried from declarations 2; fallthrough added 3; includes removed 37; labels joined into one label listing their values 1; name macros written out 122; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 54; std::ranges algorithms renamed 4; std::string += written << 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 5; trailing break removed 51;
## src/cachecheck.kpp
- cachecheck.cpp: C type names written as kpp's: uint8_t as u8 4; __VA_OPT__ of a variadic macro's arguments written out 14; do/while statement macros written without the wrapper 14; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 13; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 4; fmt::format calls in macro expansions written toString(pieces) 14; forward declarations removed 2; includes removed 16; local macro expanded 14; std renamed 10; trailing break removed 11;
## src/cargo_type.kpp
- cargo_type.h: #if 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 2; includes removed 2; local macro expanded 1; spliced macros 1; static dropped from a header declaration 46; std renamed 3; std::ranges algorithms renamed 1;
## src/cargoaction.kpp
- cargoaction.h: #if 1; includes removed 1; spliced macros 1;
- cargoaction.cpp: includes removed 5; std renamed 1;
## src/cargomonitor.kpp
- cargomonitor.h: #if 1; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 7; forward declarations removed 6; includes removed 3; spliced macros 1; std renamed 1;
- cargomonitor.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: int32_t as i32 4; C++ names kept to their file written private 2; default arguments carried from declarations 3; includes removed 6; trailing break removed 3;
## src/cargopacket.kpp
- cargopacket.h: #if 5; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: uint16_t as u16 9; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 5; friend declarations kept 21; implicit added 1; includes removed 8; spliced macros 1; std renamed 10; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 1; typename dropped 4;
- cargopacket.cpp: #if 1; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint64_t as u64 2; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 2; implicit added 1; includes removed 8; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 30; std::ranges algorithms renamed 1; trailing break removed 3;
## src/cargotype.kpp
- cargotype.h: #if 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 8; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 8; explicit removed 1; forward declarations removed 6; friend declarations kept 4; implicit added 1; includes removed 6; local macro expanded 3; spliced macros 1; static dropped from a header declaration 2; std renamed 10; structs written as classes (design.md "struct and class"): a private or protected member 2;
- cargotype.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 5; includes removed 11; name macros written out 5; std renamed 40; std::ranges algorithms renamed 1; std::visit on a union enum 1;
## src/cheat.kpp
- cheat.cpp: includes removed 3;
## src/cheat_func.kpp
- cheat_func.h: #if 1; forward declarations removed 1; spliced macros 1;
## src/cheat_gui.kpp
- cheat_gui.cpp: C type names written as kpp's: int as i32 36; C type names written as kpp's: int32_t as i32 34; C type names written as kpp's: int64_t as i64 4; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 9; forward declarations removed 1; implicit added 1; includes removed 30; local macro expanded 4; macros reading a member or an element written out 19; name macros written out 30; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 23; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 10; trailing break removed 18;
## src/cheat_type.kpp
- cheat_type.h: #if 1; spliced macros 1;
## src/clear_cmd.kpp
- clear_cmd.cpp: C type names written as kpp's: int as i32 6; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 14; includes removed 17; std renamed 3; trailing break removed 13;
## src/clear_func.kpp
- clear_func.h: #if 1; forward declarations removed 3; includes removed 1; spliced macros 1;
## src/clear_map.kpp
- clear_map.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 1; fallthrough added 2; includes removed 2; spliced macros 1; static dropped from a header declaration 1; trailing break removed 4;
## src/command.kpp
- command.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 2; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 52; local macro expanded 1; std renamed 11;
## src/command_func.kpp
- command_func.h: #if 3; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 2; declarations of classes defined nowhere kept 1; forward declarations removed 6; includes removed 7; lines dropped by #if 9; spliced macros 1; static dropped from a header declaration 2; std renamed 95; structs written as classes (design.md "struct and class"): a private or protected member 2;
## src/command_type.kpp
- command_type.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 6; declarations of classes defined nowhere kept 2; explicit removed 2; forward declarations removed 2; includes removed 4; local function-like macro 1; spliced macros 1; std renamed 16;
## src/company_base.kpp
- company_base.h: #if 1; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 16; C type names written as kpp's: uint8_t as u8 6; forward declarations removed 2; implicit added 1; includes removed 7; spliced macros 1; static dropped from a header declaration 1; std renamed 16; this-> added 2;
## src/company_cmd.kpp
- company_cmd.h: #if 1; forward declarations removed 9; includes removed 3; local macro expanded 7; spliced macros 1; std renamed 10;
- company_cmd.cpp: C type names written as kpp's: int as i32 6; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: size_t as usize 7; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 14; C type names written as kpp's: uint64_t as u64 3; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 18; default arguments carried from declarations 2; fallthrough added 1; fmt::format calls written toString(pieces) 1; forward declarations removed 2; includes removed 40; labels joined into one label listing their values 2; local macro expanded 1; name macros written out 11; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 93; std::chrono renamed 1; std::ranges algorithms renamed 5; trailing break removed 5;
## src/company_func.kpp
- company_func.h: #if 1; forward declarations removed 18; includes removed 4; spliced macros 1; std renamed 3;
## src/company_gui.kpp
- company_gui.h: #if 1; forward declarations removed 9; includes removed 3; spliced macros 1;
- company_gui.cpp: C type names written as kpp's: int as i32 60; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint64_t as u64 8; C type names written as kpp's: uint8_t as u8 11; C++ names kept to their file written private 27; [[fallthrough]] written as fallthrough 3; continuation lines moved to keep their alignment 11; fallthrough added 2; forward declarations removed 2; includes removed 40; labels joined into one label listing their values 22; macros reading a member or an element written out 17; name macros written out 126; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 6; std renamed 110; std::chrono renamed 4; std::ranges algorithms renamed 2; struct bases written public (structs written as classes) 4; structs written as classes (design.md "struct and class"): a virtual function 5; this-> added 8; todo 1; trailing break removed 73;
  - TODO 1153: std::get on a variant the converter could not tell: left as written
## src/company_manager_face.kpp
- company_manager_face.h: #if 1; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint64_t as u64 5; C type names written as kpp's: uint8_t as u8 5; forward declarations removed 11; includes removed 5; name macros written out 1; spliced macros 1; std renamed 22; std::get on a union enum 2; std::variant to union enum 2; std::visit on a union enum 1;
## src/company_type.kpp
- company_type.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 5; forward declarations removed 1; includes removed 2; spliced macros 1; static dropped from a header declaration 16; std renamed 1;
## src/console.kpp
- console.cpp: C type names written as kpp's: size_t as usize 4; C++ names kept to their file written private 4; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 1; calls of the program's {fmt} format functions written with pieces 5; default arguments carried from declarations 1; do/while statement macros written without the wrapper 3; fmt::format calls in macro expansions written toString(pieces) 3; fmt::print statements written print(pieces) 2; includes removed 12; local macro expanded 3; name macros written out 2; std renamed 30; trailing break removed 11;
## src/console_cmds.kpp
- console_cmds.cpp: #if 7; C type names written as kpp's: int as i32 2; C type names written as kpp's: int8_t as i8 8; C type names written as kpp's: size_t as usize 7; C type names written as kpp's: uint32_t as u32 8; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 108; calls of the program's {fmt} format functions written with pieces 93; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 10; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 12; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls written toString(pieces) 3; forward declarations removed 4; includes removed 42; labels joined into one label listing their values 2; lines dropped by #if 1; name macros written out 2; std renamed 250; std::ranges algorithms renamed 2; std::string += written << 3; structs written as classes (design.md "struct and class"): a virtual function 1; todo 1; trailing break removed 4;
  - TODO 1748: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/console_func.kpp
- console_func.h: #if 1; forward declarations removed 6; includes removed 2; spliced macros 1; std renamed 4; {fmt} format functions of the program taking a Text 1;
## src/console_gui.kpp
- console_gui.h: #if 1; forward declarations removed 2; includes removed 1; spliced macros 1;
- console_gui.cpp: C type names written as kpp's: int as i32 17; C type names written as kpp's: ptrdiff_t as i64 3; C type names written as kpp's: size_t as usize 19; C type names written as kpp's: uint16_t as u16 2; C++ names kept to their file written private 15; calls of the program's {fmt} format functions written with pieces 2; fmt::format calls written toString(pieces) 1; forward declarations removed 3; includes removed 21; labels joined into one label listing their values 2; name macros written out 9; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 39; std::chrono renamed 1; string macros written out 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 1; trailing break removed 16;
## src/console_internal.kpp
- console_internal.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 5; includes removed 1; spliced macros 1; static dropped from a header declaration 1; std renamed 18;
## src/console_type.kpp
- console_type.h: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; spliced macros 1; static dropped from a header declaration 8;
## src/core/alloc_type.kpp
- alloc_type.hpp: #if 1; C type names written as kpp's: size_t as usize 2; spliced macros 1; std renamed 1;
## src/core/backup_type.kpp
- backup_type.hpp: #if 1; C type names written as kpp's: size_t as usize 2; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 1; implicit added 2; includes removed 1; local macro expanded 1; source_location::current() to caller 2; spliced macros 1; std renamed 5; structs written as classes (design.md "struct and class"): a private or protected member 2;
## src/core/base_bitset_type.kpp
- base_bitset_type.hpp: #if 1; appendTo written from the program's {fmt} formatter of its class (`out << this->base()`) 1; explicit removed 1; includes removed 1; spliced macros 1; std renamed 7;
## src/core/bitmath_func.kpp
- bitmath_func.hpp: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 13; explicit removed 1; implicit added 1; name macros written out 2; namespace std blocks of stand-ins for the library's functions removed (the library's stand) 1; spliced macros 1; static dropped from a header declaration 1; std renamed 14; structs written as classes (design.md "struct and class"): a private or protected member 2; trait class to its type 1; typename dropped 1;
## src/core/container_func.kpp
- container_func.hpp: #if 1; C type names written as kpp's: int as i32 1; spliced macros 1; std renamed 11; std::ranges algorithms renamed 2; typename dropped 2;
## src/core/convertible_through_base.kpp
- convertible_through_base.hpp: #if 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: size_t as usize 4; spliced macros 1; std renamed 2;
## src/core/endian_func.kpp
- endian_func.hpp: #if 1; C type names written as kpp's: uint16_t as u16 8; C type names written as kpp's: uint32_t as u32 8; includes removed 1; spliced macros 1; static dropped from a header declaration 8; std renamed 32;
## src/core/enum_type.kpp
- enum_type.hpp: #if 1; C type names written as kpp's: int as i32 7; C type names written as kpp's: size_t as usize 5; explicit removed 2; implicit added 4; includes removed 1; local function-like macro 4; name macros written out 2; spliced macros 1; std renamed 31; template keyword dropped 2; this-> added 5; typename dropped 2;
## src/core/flatset_type.kpp
- flatset_type.hpp: #if 1; C type names written as kpp's: size_t as usize 2; spliced macros 1; std renamed 18; std::ranges algorithms renamed 3;
## src/core/format.kpp
- format.hpp: #if 1; includes removed 2; spliced macros 1; std renamed 7; typename dropped 6; {fmt} format functions of the program taking a Text 1; {fmt} formatters of the program's types removed (each type's appendTo writes its text; an enumeration's field, its number) 1; {fmt}'s formatter of every enumeration written fmtText, which a field of a value of unknown type calls 1;
## src/core/geometry_func.kpp
- geometry_func.hpp: #if 1; forward declarations removed 2; includes removed 1; name macros written out 4; spliced macros 1;
- geometry_func.cpp: includes removed 5; name macros written out 4; std renamed 12;
## src/core/geometry_type.kpp
- geometry_type.hpp: #if 2; C type names written as kpp's: int as i32 36; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 6; implicit added 1; name macros written out 22; spliced macros 3; std renamed 4;
## src/core/kdtree.kpp
- kdtree.hpp: #if 2; C type names written as kpp's: int as i32 13; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 33; implicit added 1; lines dropped by #if 1; spliced macros 1; std renamed 19; todo 1; typename dropped 1;
  - TODO 399: #ifdef KDTREE_DEBUG: KDTREE_DEBUG defined by no build flag and no converted file it includes, so undefined
## src/core/label.kpp
- label.cpp: C type names written as kpp's: uint8_t as u8 1; includes removed 4; std renamed 3; std::isgraph (no mapping) 1; std::ranges algorithms renamed 1;
## src/core/label_type.kpp
- label_type.hpp: #if 1; C type names written as kpp's: uint8_t as u8 3; implicit added 2; spliced macros 1; std renamed 9; std::ranges algorithms renamed 2;
## src/core/math_func.kpp
- math_func.hpp: #if 1; C type names written as kpp's: int as i32 14; C type names written as kpp's: size_t as usize 10; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uintptr_t as u64 2; forward declarations removed 2; includes removed 1; spliced macros 1; std renamed 32; trait class to its type 3; trait class to its value 1; typename dropped 3;
- math_func.cpp: C type names written as kpp's: int as i32 6; C type names written as kpp's: uint32_t as u32 4; includes removed 3;
## src/core/multimap.kpp
- multimap.hpp: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 3; forward declarations removed 1; friend declarations kept 1; implicit added 1; spliced macros 1; std renamed 11; typename dropped 6;
## src/core/overflowsafe_type.kpp
- overflowsafe_type.hpp: #if 6; #undef removed 1; C type names written as kpp's: int as i32 6; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int64_t as i64 1; appendTo written from the program's {fmt} formatter of its class (`out << this->base()`) 1; hidden friends kept 5; implicit added 2; includes removed 1; lines dropped by #if 10; spliced macros 1; std renamed 19; todo 1;
  - TODO 16: #ifdef __has_builtin: __has_builtin defined by no build flag and no converted file it includes, so undefined
## src/core/pool_func.kpp
- pool_func.hpp: #if 2; #undef removed 1; C type names written as kpp's: size_t as usize 20; C type names written as kpp's: uint8_t as u8 2; __VA_OPT__ of a variadic macro's arguments written out 1; calls of the program's {fmt} format functions written with pieces 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 6; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 5; local function-like macro 2; local macro expanded 8; spliced macros 1; std renamed 23;
- pool_func.cpp: includes removed 3; std::ranges algorithms renamed 1;
## src/core/pool_type.kpp
- pool_type.hpp: #if 3; C type names written as kpp's: size_t as usize 46; C type names written as kpp's: uint8_t as u8 3; appendTo written from the program's {fmt} formatter of its class (`out << this->base()`) 1; explicit removed 3; implicit added 4; includes removed 1; spliced macros 1; spliced macros written out 1; static dropped from a header declaration 1; std renamed 28; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a private or protected member 3; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/core/random_func.kpp
- random_func.hpp: #if 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 22; C type names written as kpp's: uint64_t as u64 2; forward declarations removed 2; lines dropped by #if 1; source_location::current() to caller 5; spliced macros 1; static dropped from a header declaration 1; std renamed 7; todo 1;
  - TODO 72: #ifdef RANDOM_DEBUG: RANDOM_DEBUG defined by no build flag and no converted file it includes, so undefined
- random_func.cpp: #if 4; C type names written as kpp's: uint32_t as u32 5; C type names written as kpp's: uint8_t as u8 2; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 4; lines dropped by #if 25; local macro expanded 1; std renamed 5; todo 6;
  - TODO 14: #ifdef RANDOM_DEBUG: RANDOM_DEBUG defined by no build flag and no converted file it includes, so undefined
  - TODO 22: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 25: #elif defined(__APPLE__) || defined(__NetBSD__) || defined(__FreeBSD__): __FreeBSD__, __NetBSD__ defined by no build flag and no converted file it includes, so undefined
  - TODO 70: #ifdef RANDOM_DEBUG: RANDOM_DEBUG defined by no build flag and no converted file it includes, so undefined
  - TODO 95: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 98: #elif defined(__APPLE__) || defined(__NetBSD__) || defined(__FreeBSD__) || defined(__OpenBSD__): __FreeBSD__, __NetBSD__, __OpenBSD__ defined by no build flag and no converted file it includes, so undefined
## src/core/string_builder.kpp
- string_builder.hpp: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; implicit added 1; includes removed 1; name macros written out 1; spliced macros 1; std renamed 15; this-> added 2;
- string_builder.cpp: C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 17; includes removed 4; std renamed 5;
## src/core/string_consumer.kpp
- string_consumer.hpp: #if 1; C type names written as kpp's: int as i32 6; C type names written as kpp's: int16_t as i16 5; C type names written as kpp's: int32_t as i32 5; C type names written as kpp's: int64_t as i64 5; C type names written as kpp's: int8_t as i8 5; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 5; C type names written as kpp's: uint64_t as u64 4; C type names written as kpp's: uint8_t as u8 4; explicit removed 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 7; fmt::format calls written toString(pieces) 4; includes removed 2; labels joined into one label listing their values 2; spliced macros 1; std renamed 129; this-> added 4; trailing break removed 6;
- string_consumer.cpp: #if 2; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 9; C type names written as kpp's: uint8_t as u8 16; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls written toString(pieces) 1; includes removed 5; lines dropped by #if 1; std renamed 30; this-> added 4; todo 2; trailing break removed 7;
  - TODO 15: #if defined(STRGEN) || defined(SETTINGSGEN): SETTINGSGEN, STRGEN defined by no build flag and no converted file it includes, so undefined
  - TODO 32: #if defined(STRGEN) || defined(SETTINGSGEN): SETTINGSGEN, STRGEN defined by no build flag and no converted file it includes, so undefined
## src/core/string_inplace.kpp
- string_inplace.hpp: #if 1; C type names written as kpp's: int as i32 1; explicit removed 1; friend declarations kept 1; implicit added 2; includes removed 2; spliced macros 1; std renamed 12;
- string_inplace.cpp: implicit added 1; includes removed 3; std renamed 2; std::ranges algorithms renamed 1; this-> added 2;
## src/core/strong_typedef_type.kpp
- strong_typedef_type.hpp: #if 2; C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 1; appendTo written from the program's {fmt} formatter of its class (`out << this->base()`) 1; explicit removed 1; friend declarations kept 3; hidden friends kept 18; spliced macros 1; spliced macros written out 1; std renamed 9; structs written as classes (design.md "struct and class"): a private or protected member 1; template keyword dropped 1;
## src/core/utf8.kpp
- utf8.hpp: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 4; forward declarations removed 2; implicit added 1; includes removed 2; spliced macros 1; std renamed 11;
- utf8.cpp: C type names written as kpp's: size_t as usize 4; includes removed 3; std renamed 4;
## src/cpu.kpp
- cpu.h: #if 1; forward declarations removed 1; spliced macros 1;
- cpu.cpp: #if 4; C type names written as kpp's: int as i32 2; C++ names kept to their file written private 1; includes removed 4; lines dropped by #if 29; std renamed 1; todo 4;
  - TODO 37: #if defined(_MSC_VER) && (defined(_M_IX86) || defined(_M_X64)): _MSC_VER, _M_IX86, _M_X64 defined by no build flag and no converted file it includes, so undefined
  - TODO 39: #elif defined(__i386) && defined(__PIC__): __i386 defined by no build flag and no converted file it includes, so undefined
  - TODO 56: #elif defined(__x86_64__) || defined(__i386): __i386, __x86_64__ defined by no build flag and no converted file it includes, so undefined
  - TODO 62: #elif defined(__e2k__): __e2k__ defined by no build flag and no converted file it includes, so undefined
## src/crashlog.kpp
- crashlog.h: #if 1; includes removed 1; spliced macros 1; std renamed 10;
- crashlog.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 2; fmt fields of a time's fields of fmt::gmtime(t) written std::utcTime(t, pattern) 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 11; fmt::format calls written toString(pieces) 4; fmt::print statements written print(pieces) 28; includes removed 20; std renamed 18;
## src/currency.kpp
- currency.cpp: C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 2; default arguments carried from declarations 1; includes removed 10; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 2; string macros written out 33;
## src/currency_func.kpp
- currency_func.h: #if 1; forward declarations removed 3; includes removed 2; spliced macros 1;
## src/currency_type.kpp
- currency_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 3; includes removed 2; spliced macros 1; static dropped from a header declaration 3; std renamed 4;
## src/date_gui.kpp
- date_gui.h: #if 1; forward declarations removed 1; includes removed 2; spliced macros 1; std renamed 1;
- date_gui.cpp: C type names written as kpp's: int as i32 6; C type names written as kpp's: int16_t as i16 2; C++ names kept to their file written private 2; fallthrough added 1; includes removed 12; labels joined into one label listing their values 2; name macros written out 8; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 12; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 1; trailing break removed 11;
## src/debug.kpp
- debug.h: #if 1; C type names written as kpp's: double as f64 1; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint64_t as u64 1; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; forward declarations removed 8; implicit added 2; includes removed 4; local function-like macro 2; local macro expanded 1; spliced macros 1; std renamed 17; std::chrono renamed 5;
- debug.cpp: #if 3; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; calls of the program's {fmt} format functions written with pieces 2; default arguments carried from declarations 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls written toString(pieces) 3; fmt::format_to calls written formatTo(iterator, pieces) 4; fmt::print statements written print(pieces) 2; includes removed 10; lines dropped by #if 7; std renamed 29; std::ranges algorithms renamed 1; std::string += written << 1; todo 3;
  - TODO 18: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 95: #ifdef RANDOM_DEBUG: RANDOM_DEBUG defined by no build flag and no converted file it includes, so undefined
  - TODO 198: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/debug_type.kpp
- debug_type.h: #if 1; C type names written as kpp's: uint8_t as u8 2; spliced macros 1;
## src/dedicated.kpp
- dedicated.cpp: #if 1; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 2; fallthrough added 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 4; includes to imports 1; local macro expanded 2; std renamed 2; trailing break removed 1;
## src/depot.kpp
- depot.cpp: C type names written as kpp's: size_t as usize 5; includes removed 9; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1;
## src/depot_base.kpp
- depot_base.h: #if 1; C type names written as kpp's: uint16_t as u16 1; implicit added 1; includes removed 3; spliced macros 1; std renamed 1;
## src/depot_cmd.kpp
- depot_cmd.h: #if 1; forward declarations removed 2; includes removed 3; local macro expanded 1; spliced macros 1; std renamed 2;
- depot_cmd.cpp: C++ names kept to their file written private 1; includes removed 12; std renamed 2;
## src/depot_func.kpp
- depot_func.h: #if 1; forward declarations removed 3; includes removed 2; spliced macros 1;
## src/depot_gui.kpp
- depot_gui.cpp: C type names written as kpp's: int as i32 22; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 11; [[fallthrough]] written as fallthrough 1; declarations in a source file of functions defined nowhere with their parameters, never named in the file, removed 1; fallthrough added 3; forward declarations removed 2; includes removed 30; labels joined into one label listing their values 3; name macros written out 22; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 4; std renamed 17; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 4; trailing break removed 36;
## src/depot_map.kpp
- depot_map.h: #if 1; fallthrough added 2; includes removed 2; spliced macros 1;
## src/depot_type.kpp
- depot_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 1; includes removed 1; spliced macros 1; static dropped from a header declaration 2;
## src/direction_func.kpp
- direction_func.h: #if 1; includes removed 1; spliced macros 1;
## src/direction_type.kpp
- direction_type.h: #if 1; C type names written as kpp's: uint8_t as u8 7; includes removed 1; local macro expanded 3; spliced macros 1; static dropped from a header declaration 2; std renamed 8; trait class to its type 4;
## src/disaster_vehicle.kpp
- disaster_vehicle.h: #if 1; C type names written as kpp's: int as i32 5; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; implicit added 1; includes removed 2; spliced macros 1; structs written as classes (design.md "struct and class"): a virtual function 1;
- disaster_vehicle.cpp: C type names written as kpp's: int as i32 47; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 5; C++ names kept to their file written private 36; includes removed 27; labels joined into one label listing their values 12; local macro expanded 6; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 3; trailing break removed 8;
## src/dock_cmd.kpp
- dock_cmd.h: #if 1; forward declarations removed 2; includes removed 1; spliced macros 1;
## src/dock_gui.kpp
- dock_gui.cpp: C type names written as kpp's: int as i32 17; C type names written as kpp's: int16_t as i16 2; C++ names kept to their file written private 12; forward declarations removed 2; includes removed 29; labels joined into one label listing their values 4; name macros written out 11; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 4; std renamed 6; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 3; trailing break removed 24;
## src/driver.kpp
- driver.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 3; friend declarations kept 3; includes removed 2; spliced macros 1; std renamed 25;
- driver.cpp: C type names written as kpp's: int as i32 6; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 10; do/while statement macros written without the wrapper 4; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 3; fmt::format calls in macro expansions written toString(pieces) 10; fmt::format calls written toString(pieces) 2; fmt::format_to calls written formatTo(iterator, pieces) 3; includes removed 14; local macro expanded 10; std renamed 44; this-> added 2;
## src/dropdown.kpp
- dropdown.cpp: C type names written as kpp's: int as i32 29; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 2; default arguments carried from declarations 20; includes removed 17; name macros written out 18; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 50; std::chrono renamed 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 2;
## src/dropdown_common_type.kpp
- dropdown_common_type.h: #if 1; C type names written as kpp's: int as i32 24; explicit removed 9; includes removed 10; macros reading a member or an element written out 6; name macros written out 28; spliced macros 1; std renamed 39;
## src/dropdown_func.kpp
- dropdown_func.h: #if 1; forward declarations removed 7; includes removed 3; spliced macros 1; std renamed 17;
## src/dropdown_type.kpp
- dropdown_type.h: #if 1; C type names written as kpp's: int as i32 4; C type names written as kpp's: uint8_t as u8 2; explicit removed 1; forward declarations removed 4; includes removed 7; name macros written out 5; spliced macros 1; std renamed 6;
## src/economy.kpp
- economy.cpp: C type names written as kpp's: int as i32 33; C type names written as kpp's: int64_t as i64 5; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 7; C type names written as kpp's: uint32_t as u32 5; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 19; continuation lines moved to keep their alignment 1; default arguments carried from declarations 3; fallthrough added after a label sharing the next one's statements 1; includes removed 56; labels joined into one label listing their values 8; labels not joined: a default 1; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 73; std::ranges algorithms renamed 1; std::views renamed 3; this-> added 3; trailing break removed 17;
## src/economy_base.kpp
- economy_base.h: #if 1; implicit added 1; includes removed 1; spliced macros 1;
## src/economy_cmd.kpp
- economy_cmd.h: #if 1; forward declarations removed 1; includes removed 2; local macro expanded 1; spliced macros 1; std renamed 1;
## src/economy_func.kpp
- economy_func.h: #if 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: uint16_t as u16 2; forward declarations removed 12; includes removed 8; spliced macros 1; static dropped from a header declaration 1; std renamed 3;
## src/economy_type.kpp
- economy_type.h: #if 1; C type names written as kpp's: int as i32 10; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int64_t as i64 3; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint64_t as u64 3; C type names written as kpp's: uint8_t as u8 8; forward declarations removed 1; includes removed 3; spliced macros 1; static dropped from a header declaration 16;
## src/effectvehicle.kpp
- effectvehicle.cpp: #undef removed 2; C type names written as kpp's: int as i32 11; C type names written as kpp's: int8_t as i8 4; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 31; includes removed 9; local function-like macro 2; local macro expanded 111; std renamed 1;
## src/effectvehicle_base.kpp
- effectvehicle_base.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; implicit added 1; includes removed 2; spliced macros 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/effectvehicle_func.kpp
- effectvehicle_func.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 3; includes removed 1; spliced macros 1;
## src/elrail.kpp
- elrail.cpp: C type names written as kpp's: int as i32 7; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 8; includes removed 13; labels joined into one label listing their values 3; std renamed 4; trailing break removed 8;
## src/elrail_func.kpp
- elrail_func.h: #if 1; forward declarations removed 5; includes removed 3; spliced macros 1;
## src/engine.kpp
- engine.cpp: C type names written as kpp's: int as i32 9; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 12; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 12; fallthrough added 2; forward declarations removed 1; includes removed 32; labels joined into one label listing their values 1; local macro expanded 16; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 24; std::ranges algorithms renamed 4; trailing break removed 24;
## src/engine_base.kpp
- engine_base.h: #if 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint16_t as u16 19; C type names written as kpp's: uint64_t as u64 4; C type names written as kpp's: uint8_t as u8 7; includes removed 7; spliced macros 1; std renamed 11; std::get of a template's type on a union enum 2; std::variant to union enum 1;
## src/engine_cmd.kpp
- engine_cmd.h: #if 1; forward declarations removed 4; includes removed 2; local macro expanded 4; spliced macros 1; std renamed 5;
## src/engine_func.kpp
- engine_func.h: #if 1; forward declarations removed 11; includes removed 4; spliced macros 1;
## src/engine_gui.kpp
- engine_gui.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 15; includes removed 7; name macros written out 1; spliced macros 1; std renamed 4;
- engine_gui.cpp: C type names written as kpp's: int as i32 18; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 2; C++ names kept to their file written private 7; [[fallthrough]] written as fallthrough 1; fallthrough added 2; includes removed 22; name macros written out 29; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 31; std::ranges algorithms renamed 1; std::string += written << 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 1; trailing break removed 14;
## src/engine_type.kpp
- engine_type.h: #if 1; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint16_t as u16 12; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 3; C type names written as kpp's: uint8_t as u8 49; forward declarations removed 1; includes removed 10; spliced macros 1; static dropped from a header declaration 1; std renamed 1; std::variant to union enum 1;
## src/error.kpp
- error.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 9; includes removed 4; name macros written out 1; spliced macros 1; std renamed 1; this-> added 1;
- error.cpp: __VA_OPT__ of a variadic macro's arguments written out 2; default arguments carried from declarations 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 4; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 3; local macro expanded 2; std renamed 3;
## src/error_func.kpp
- error_func.h: #if 1; forward declarations removed 2; includes removed 1; local function-like macro 2; spliced macros 1; std renamed 2;
## src/error_gui.kpp
- error_gui.cpp: C type names written as kpp's: int as i32 12; C type names written as kpp's: int16_t as i16 2; C++ names kept to their file written private 5; default arguments carried from declarations 4; implicit added 1; includes removed 17; name macros written out 8; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 26; std::chrono renamed 1; std::string += written << 4; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 5;
## src/fileio.kpp
- fileio.cpp: #if 20; C type names written as kpp's: size_t as usize 19; C++ names kept to their file written private 13; [[fallthrough]] written as fallthrough 2; __VA_OPT__ of a variadic macro's arguments written out 21; __VA_OPT__ of no variadic arguments dropped 4; comment between labels joined into one moved above the label 3; default arguments carried from declarations 1; do/while statement macros written without the wrapper 25; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 4; fmt::format calls in macro expansions written toString(pieces) 25; fmt::format calls written toString(pieces) 4; functions declared extern in a body removed 2; includes removed 9; includes to imports 3; labels joined into one label listing their values 12; lines dropped by #if 86; local macro expanded 27; std renamed 147; std::string += written << 11; string macros written out 29; todo 9; trailing break removed 10; unique_ptr<T[]> to UniqueArray 4;
  - TODO 17: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 19: #elif defined(__HAIKU__): __HAIKU__ defined by no build flag and no converted file it includes, so undefined
  - TODO 153: #if !defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 189: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 206: #if !defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 663: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 743: #ifdef __HAIKU__: __HAIKU__ defined by no build flag and no converted file it includes, so undefined
  - TODO 863: #if !defined(GLOBAL_DATA_DIR): GLOBAL_DATA_DIR defined by no build flag and no converted file it includes, so undefined
  - TODO 1220: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/fileio_func.kpp
- fileio_func.h: #if 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 14; includes removed 2; spliced macros 1; std renamed 28; unique_ptr<T[]> to UniqueArray 1;
## src/fileio_type.kpp
- fileio_type.h: #if 2; C type names written as kpp's: uint8_t as u8 5; implicit added 3; includes removed 1; lines dropped by #if 1; spliced macros 1; std renamed 10;
## src/fios.kpp
- fios.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 19; implicit added 1; includes removed 5; spliced macros 1; std renamed 32; structs written as classes (design.md "struct and class"): a private or protected member 1;
- fios.cpp: #if 2; C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 6; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 6; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls written toString(pieces) 6; forward declarations removed 4; implicit added 1; includes removed 14; includes to imports 1; lines dropped by #if 2; local macro expanded 2; std renamed 112; std::chrono renamed 2; std::ranges algorithms renamed 1; std::string += written << 3; string macros written out 5; this-> added 2; todo 1; trailing break removed 10;
  - TODO 169: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/fios_gui.kpp
- fios_gui.cpp: C type names written as kpp's: int as i32 4; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 14; [[fallthrough]] written as fallthrough 1; continuation lines moved to keep their alignment 4; fallthrough added 1; includes removed 28; labels joined into one label listing their values 6; name macros written out 32; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 4; std renamed 22; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 7; trailing break removed 44;
## src/fontcache.kpp
- fontcache.h: #if 1; C type names written as kpp's: int as i32 10; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; fallthrough added 1; forward declarations removed 5; implicit added 1; includes removed 4; spliced macros 1; static dropped from a header declaration 1; std renamed 23;
- fontcache.cpp: #if 2; C type names written as kpp's: int as i32 4; C type names written as kpp's: size_t as usize 1; C++ names kept to their file written private 4; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 11; lines dropped by #if 1; local macro expanded 1; std renamed 23; std::ranges algorithms renamed 1; todo 2;
  - TODO 168: #if defined(WITH_FREETYPE) || defined(_WIN32) || defined(WITH_COCOA): WITH_FREETYPE, _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 193: #if defined(WITH_FREETYPE) || defined(_WIN32) || defined(WITH_COCOA): WITH_FREETYPE, _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/fontcache/spritefontcache.kpp
- spritefontcache.h: #if 1; implicit added 1; includes removed 1; spliced macros 1; std renamed 1;
- spritefontcache.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 4; comment between labels joined into one moved above the label 1; fallthrough added 1; implicit added 1; includes removed 11; labels joined into one label listing their values 1; std renamed 8; trailing break removed 3;
## src/fontcache/truetypefontcache.kpp
- truetypefontcache.h: #if 1; C type names written as kpp's: int as i32 6; C type names written as kpp's: uint8_t as u8 3; includes removed 1; spliced macros 1; static dropped from a header declaration 3; std renamed 3; this-> added 1; unique_ptr<T[]> to UniqueArray 1;
- truetypefontcache.cpp: C type names written as kpp's: int as i32 1; includes removed 7; std renamed 4;
## src/framerate_gui.kpp
- framerate_gui.cpp: C type names written as kpp's: double as f64 17; C type names written as kpp's: int as i32 54; C type names written as kpp's: int32_t as i32 4; C type names written as kpp's: int64_t as i64 8; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 5; C type names written as kpp's: uint64_t as u64 2; C++ anonymous namespaces unwrapped, their declarations private 1; C++ names kept to their file written private 16; calls of the program's {fmt} format functions written with pieces 3; explicit removed 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls written toString(pieces) 1; forward declarations removed 1; implicit added 2; includes removed 23; labels joined into one label listing their values 4; name macros written out 44; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 41; std::chrono names after using namespace std::chrono renamed 3; std::chrono renamed 2; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 7; trailing break removed 10; using namespace for chrono removed 1;
## src/framerate_type.kpp
- framerate_type.h: #if 1; C type names written as kpp's: double as f64 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 2; implicit added 2; includes removed 1; local macro expanded 1; spliced macros 1;
## src/game/game.kpp
- game.hpp: #if 1; C type names written as kpp's: int as i32 2; includes removed 2; spliced macros 1; std renamed 9;
## src/game/game_config.kpp
- game_config.hpp: #if 1; C type names written as kpp's: int as i32 1; includes removed 1; spliced macros 1; std renamed 1;
- game_config.cpp: C type names written as kpp's: int as i32 1; includes removed 6; std renamed 2;
## src/game/game_core.kpp
- game_core.cpp: C type names written as kpp's: int as i32 2; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 13; local macro expanded 2; std renamed 16;
## src/game/game_gui.kpp
- game_gui.hpp: #if 1; forward declarations removed 1; spliced macros 1;
- game_gui.cpp: C type names written as kpp's: int as i32 34; C type names written as kpp's: int32_t as i32 1; C++ names kept to their file written private 2; includes removed 22; macros reading a member or an element written out 11; name macros written out 14; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 13; std::chrono renamed 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 10;
## src/game/game_info.kpp
- game_info.hpp: #if 1; C type names written as kpp's: int as i32 2; includes removed 1; spliced macros 1; std renamed 5;
- game_info.cpp: C type names written as kpp's: int as i32 1; C++ names kept to their file written private 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls written toString(pieces) 1; includes removed 6; local macro expanded 1; std renamed 7; std::ranges algorithms renamed 1;
## src/game/game_instance.kpp
- game_instance.hpp: #if 1; C type names written as kpp's: int as i32 2; includes removed 1; spliced macros 1; std renamed 2;
- game_instance.cpp: C type names written as kpp's: int as i32 2; includes removed 15; std renamed 4;
## src/game/game_scanner.kpp
- game_scanner.hpp: #if 1; C type names written as kpp's: int as i32 2; includes removed 1; spliced macros 1; std renamed 8; string macros written out 2;
- game_scanner.cpp: C type names written as kpp's: int as i32 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls written toString(pieces) 3; includes removed 6; std renamed 6;
## src/game/game_text.kpp
- game_text.hpp: #if 1; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 5; implicit added 1; includes removed 2; spliced macros 1; std renamed 14;
- game_text.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 5; C++ names kept to their file written private 3; [[noreturn]] carried from a declaration to the definition 1; __VA_OPT__ of a variadic macro's arguments written out 3; do/while statement macros written without the wrapper 3; fmt::format calls in macro expansions written toString(pieces) 3; implicit added 2; includes removed 15; local macro expanded 4; spliced macros written out 3; std renamed 40; string macros written out 2; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a virtual function 3; this-> added 1;
## src/gamelog.kpp
- gamelog.h: #if 1; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 3; friend declarations kept 1; includes removed 3; spliced macros 1; std renamed 5;
- gamelog.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 5; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fallthrough added 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 1; fmt::format calls written toString(pieces) 2; fmt::format_to calls written formatTo(iterator, pieces) 30; includes removed 10; labels joined into one label listing their values 1; local macro expanded 1; std renamed 54; trailing break removed 10;
## src/gamelog_internal.kpp
- gamelog_internal.h: #if 1; C type names written as kpp's: int32_t as i32 6; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint64_t as u64 3; C type names written as kpp's: uint8_t as u8 2; implicit added 6; includes removed 3; spliced macros 1; std renamed 32; struct bases written public (structs written as classes) 13; structs written as classes (design.md "struct and class"): a virtual function 12;
## src/genworld.kpp
- genworld.h: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; forward declarations removed 15; includes removed 1; local macro expanded 1; spliced macros 1; static dropped from a header declaration 7;
- genworld.cpp: C type names written as kpp's: float as f32 4; C type names written as kpp's: int as i32 3; C type names written as kpp's: size_t as usize 2; C++ names kept to their file written private 4; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 3; default arguments carried from declarations 1; do/while statement macros written without the wrapper 4; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls in macro expansions written toString(pieces) 4; fmt::format calls written toString(pieces) 1; forward declarations removed 8; includes removed 33; local macro expanded 4; std renamed 9;
## src/genworld_gui.kpp
- genworld_gui.cpp: C type names written as kpp's: int as i32 10; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 27; __VA_OPT__ of a variadic macro's arguments written out 1; continuation lines moved to keep their alignment 46; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; forward declarations removed 1; implicit added 1; includes removed 28; labels joined into one label listing their values 23; local macro expanded 2; name macros written out 68; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 4; std renamed 20; structs written as classes (design.md "struct and class"): a virtual function 3; this-> added 6; trailing break removed 108;
## src/gfx.kpp
- gfx.cpp: C type names written as kpp's: float as f32 4; C type names written as kpp's: int as i32 182; C type names written as kpp's: size_t as usize 19; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 17; C++ names kept to their file written private 22; __VA_OPT__ of no variadic arguments dropped 1; anonymous std::variant types to union enum 1; anonymous std::variant types written as their union 1; default arguments carried from declarations 45; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; forward declarations removed 2; includes removed 21; local macro expanded 1; name macros written out 21; std renamed 109; std::get on a union enum 6; trailing break removed 12; unique_ptr<T[]> to UniqueArray 5;
## src/gfx_func.kpp
- gfx_func.h: #if 1; C type names written as kpp's: int as i32 4; C type names written as kpp's: uint16_t as u16 1; anonymous std::variant types written as their union 3; forward declarations removed 65; includes removed 2; name macros written out 18; spliced macros 1; std renamed 29; unique_ptr<T[]> to UniqueArray 1;
## src/gfx_layout.kpp
- gfx_layout.h: #if 1; C type names written as kpp's: int as i32 10; C type names written as kpp's: int16_t as i16 6; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 22; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 2; friend declarations kept 1; implicit added 2; includes removed 3; name macros written out 1; spliced macros 1; std renamed 63; this-> added 5;
- gfx_layout.cpp: #if 8; C type names written as kpp's: int as i32 5; C type names written as kpp's: ptrdiff_t as i64 2; C type names written as kpp's: size_t as usize 12; C++ names kept to their file written private 2; default arguments carried from declarations 2; includes removed 10; lines dropped by #if 14; name macros written out 2; std renamed 17; todo 6; typename dropped 4;
  - TODO 21: #if defined(WITH_ICU_I18N) && defined(WITH_HARFBUZZ): WITH_HARFBUZZ, WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 25: #ifdef WITH_UNISCRIBE: WITH_UNISCRIBE defined by no build flag and no converted file it includes, so undefined
  - TODO 129: #if defined(WITH_ICU_I18N) && defined(WITH_HARFBUZZ): WITH_HARFBUZZ, WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 138: #ifdef WITH_UNISCRIBE: WITH_UNISCRIBE defined by no build flag and no converted file it includes, so undefined
  - TODO 332: #if defined(WITH_ICU_I18N) && defined(WITH_HARFBUZZ): WITH_HARFBUZZ, WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 346: #if defined(WITH_UNISCRIBE): WITH_UNISCRIBE defined by no build flag and no converted file it includes, so undefined
## src/gfx_layout_fallback.kpp
- gfx_layout_fallback.h: #if 1; C type names written as kpp's: size_t as usize 1; includes removed 1; spliced macros 1; std renamed 1;
- gfx_layout_fallback.cpp: C type names written as kpp's: int as i32 27; C type names written as kpp's: size_t as usize 6; includes removed 7; std renamed 15;
## src/gfx_type.kpp
- gfx_type.h: #if 2; C type names written as kpp's: float as f32 2; C type names written as kpp's: int as i32 12; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 33; explicit removed 1; implicit added 5; includes removed 3; lines dropped by #if 1; local macro expanded 1; name macros written out 5; spliced macros 1; static dropped from a header declaration 3; std renamed 11; todo 1;
  - TODO 239: #if defined(__EMSCRIPTEN__): __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/gfxinit.kpp
- gfxinit.h: #if 1; forward declarations removed 1; spliced macros 1;
- gfxinit.cpp: #if 2; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 9; __VA_OPT__ of a variadic macro's arguments written out 10; __VA_OPT__ of no variadic arguments dropped 5; do/while statement macros written without the wrapper 9; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 15; fmt::format_to calls written formatTo(iterator, pieces) 5; includes removed 18; lines dropped by #if 5; local macro expanded 15; std renamed 44; std::bind written as a lambda 1; todo 2; trailing break removed 3;
  - TODO 288: #ifdef WITH_SSE: WITH_SSE defined by no build flag and no converted file it includes, so undefined
  - TODO 295: #ifdef WITH_SSE: WITH_SSE defined by no build flag and no converted file it includes, so undefined
## src/goal.kpp
- goal.cpp: C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 3; includes removed 18; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 1; trailing break removed 6;
## src/goal_base.kpp
- goal_base.h: #if 1; implicit added 1; includes removed 4; spliced macros 1;
## src/goal_cmd.kpp
- goal_cmd.h: #if 1; forward declarations removed 8; includes removed 2; local macro expanded 8; spliced macros 1; std renamed 9;
## src/goal_gui.kpp
- goal_gui.h: #if 1; forward declarations removed 2; includes removed 3; spliced macros 1;
- goal_gui.cpp: C type names written as kpp's: int as i32 6; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 7; includes removed 19; labels joined into one label listing their values 4; name macros written out 14; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 5; structs written as classes (design.md "struct and class"): a virtual function 2; trailing break removed 10;
## src/goal_type.kpp
- goal_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 1; includes removed 1; spliced macros 1;
## src/graph_gui.kpp
- graph_gui.h: #if 1; forward declarations removed 10; includes removed 1; spliced macros 1;
- graph_gui.cpp: C type names written as kpp's: double as f64 8; C type names written as kpp's: int as i32 65; C type names written as kpp's: int16_t as i16 3; C type names written as kpp's: int64_t as i64 11; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint64_t as u64 5; C type names written as kpp's: uint8_t as u8 17; C++ names kept to their file written private 27; bare <cmath> calls written std:: 1; includes removed 26; labels joined into one label listing their values 4; local macro expanded 1; name macros written out 56; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 11; std renamed 75; std::chrono renamed 1; std::ranges algorithms renamed 5; std::views renamed 2; struct bases written public (structs written as classes) 13; structs written as classes (design.md "struct and class"): a virtual function 13; this-> added 8; trailing break removed 19;
## src/ground_vehicle.kpp
- ground_vehicle.hpp: #if 2; C type names written as kpp's: int as i32 9; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: int8_t as i8 4; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 5; C type names written as kpp's: uint8_t as u8 3; implicit added 1; includes removed 4; lines dropped by #if 30; spliced macros 1; std renamed 6; structs written as classes (design.md "struct and class"): a virtual function 1;
- ground_vehicle.cpp: C type names written as kpp's: int as i32 5; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: int64_t as i64 7; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 2; explicit instantiations of classes removed: no effect in kpp 2; includes removed 5; std renamed 16;
## src/group.kpp
- group.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 10; implicit added 1; includes removed 8; spliced macros 1; std renamed 2;
## src/group_cmd.kpp
- group_cmd.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 12; includes removed 5; local macro expanded 8; spliced macros 1; std renamed 11;
- group_cmd.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 1; C++ names kept to their file written private 5; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fallthrough added 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 15; labels joined into one label listing their values 2; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 5; trailing break removed 2;
## src/group_gui.kpp
- group_gui.h: #if 1; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 4; includes removed 4; spliced macros 1;
- group_gui.cpp: C type names written as kpp's: int as i32 14; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 7; comment between labels joined into one moved above the label 2; default arguments carried from declarations 1; includes removed 26; labels joined into one label listing their values 4; local macro expanded 1; name macros written out 41; std renamed 71; std::ranges algorithms renamed 3; this-> added 9; trailing break removed 49;
## src/group_type.kpp
- group_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; forward declarations removed 1; includes removed 1; spliced macros 1; static dropped from a header declaration 4;
## src/gui.kpp
- gui.h: #if 1; forward declarations removed 24; includes removed 8; spliced macros 1;
## src/heightmap.kpp
- heightmap.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 4; includes removed 1; spliced macros 1; std renamed 2;
- heightmap.cpp: #if 3; C type names written as kpp's: int as i32 4; C type names written as kpp's: size_t as usize 6; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 19; C++ names kept to their file written private 10; fallthrough added 4; includes removed 13; includes to imports 1; std renamed 13; trailing break removed 6;
## src/help_gui.kpp
- help_gui.h: #if 1; forward declarations removed 1; spliced macros 1;
- help_gui.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 2; C++ names kept to their file written private 13; includes removed 11; name macros written out 2; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 18; structs written as classes (design.md "struct and class"): a virtual function 2; trailing break removed 9;
## src/highscore.kpp
- highscore.h: #if 1; C type names written as kpp's: uint16_t as u16 1; forward declarations removed 6; includes removed 3; spliced macros 1; std renamed 3;
- highscore.cpp: C type names written as kpp's: int8_t as i8 4; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 2; __VA_OPT__ of no variadic arguments dropped 2; do/while statement macros written without the wrapper 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 10; local macro expanded 3; name macros written out 2; std renamed 13; std::ranges algorithms renamed 2;
## src/highscore_gui.kpp
- highscore_gui.cpp: C type names written as kpp's: int as i32 7; C type names written as kpp's: int8_t as i8 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 4; default arguments carried from declarations 2; implicit added 2; includes removed 19; labels joined into one label listing their values 2; name macros written out 14; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 5; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a virtual function 3;
## src/hotkeys.kpp
- hotkeys.h: #if 1; C type names written as kpp's: int as i32 8; C type names written as kpp's: size_t as usize 7; C type names written as kpp's: uint16_t as u16 7; fallthrough added 1; forward declarations removed 5; includes removed 2; spliced macros 1; static dropped from a header declaration 1; std renamed 21; std::ranges algorithms renamed 1; structs written as classes (design.md "struct and class"): a private or protected member 1;
- hotkeys.cpp: C type names written as kpp's: int as i32 5; C type names written as kpp's: uint16_t as u16 10; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 8; includes removed 9; std renamed 34; std::ranges algorithms renamed 1; std::string += written << 13;
## src/house.kpp
- house.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 13; forward declarations removed 2; includes removed 7; spliced macros 1; static dropped from a header declaration 16; std renamed 2;
## src/house_type.kpp
- house_type.h: #if 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 1; includes removed 1; spliced macros 1;
## src/industry.kpp
- industry.h: #if 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 13; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 14; forward declarations removed 5; implicit added 1; includes removed 10; spliced macros 1; static dropped from a header declaration 5; std renamed 37; std::ranges algorithms renamed 4; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a private or protected member 1;
## src/industry_cmd.kpp
- industry_cmd.h: #if 1; forward declarations removed 5; includes removed 4; local macro expanded 5; spliced macros 1; std renamed 5;
- industry_cmd.cpp: C type names written as kpp's: int as i32 29; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: size_t as usize 24; C type names written as kpp's: uint16_t as u16 29; C type names written as kpp's: uint32_t as u32 30; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 27; C++ names kept to their file written private 76; comment between labels joined into one moved above the label 3; fallthrough added 2; forward declarations removed 3; includes removed 50; labels joined into one label listing their values 31; local macro expanded 4; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 160; std::ranges algorithms renamed 4; this-> added 1; trailing break removed 53;
## src/industry_gui.kpp
- industry_gui.cpp: C type names written as kpp's: int as i32 114; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: size_t as usize 6; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 14; C++ functions overloading a private one of their file written private 1; C++ names kept to their file written private 19; fallthrough added 1; forward declarations removed 3; implicit added 4; includes removed 46; labels joined into one label listing their values 2; local macro expanded 3; macros reading a member or an element written out 10; name macros written out 97; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 4; std renamed 240; std::chrono renamed 2; std::get_if on a union enum 5; std::holds_alternative on a union enum 2; std::ranges algorithms renamed 7; std::string += written << 1; std::variant to union enum 1; std::views renamed 1; std::visit on a union enum 3; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 9; todo 2; trailing break removed 62;
  - TODO 2543: std::holds_alternative on a variant the converter could not tell: left as written
  - TODO 3266: std::holds_alternative on a variant the converter could not tell: left as written
## src/industry_map.kpp
- industry_map.h: #if 1; C type names written as kpp's: uint8_t as u8 10; forward declarations removed 1; includes removed 2; spliced macros 1;
## src/industry_type.kpp
- industry_type.h: #if 1; C type names written as kpp's: int as i32 5; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 5; forward declarations removed 4; includes removed 1; spliced macros 1; static dropped from a header declaration 46;
## src/industrytype.kpp
- industrytype.h: #if 1; C type names written as kpp's: int8_t as i8 6; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 13; anonymous std::variant types to union enum 1; anonymous std::variant types written as their union 7; forward declarations removed 4; includes removed 9; spliced macros 1; static dropped from a header declaration 1; std renamed 23;
## src/ini.kpp
- ini.cpp: #if 4; C type names written as kpp's: size_t as usize 1; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 2; implicit added 1; includes removed 7; lines dropped by #if 6; local macro expanded 2; std renamed 10; todo 3;
  - TODO 15: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 19: #if (defined(_POSIX_C_SOURCE) && _POSIX_C_SOURCE >= 199309L) || (defined(_XOPEN_SOURCE) && _XOPEN_SOURCE >= 500) || defined(__HAIKU__) || defined(__ANDROID__): _POSIX_C_SOURCE, _XOPEN_SOURCE, __ANDROID__, __HAIKU__ defined by no build flag and no converted file it includes, so undefined
  - TODO 96: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/ini_load.kpp
- ini_load.cpp: C type names written as kpp's: size_t as usize 3; a std::list's remove_if written removeIf 2; fmt::format calls written toString(pieces) 2; implicit added 1; includes removed 5; std renamed 29; std::ranges algorithms renamed 2; std::string += written << 2;
## src/ini_type.kpp
- ini_type.h: #if 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 1; implicit added 3; includes removed 1; spliced macros 1; std renamed 32; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/intro_gui.kpp
- intro_gui.cpp: C type names written as kpp's: double as f64 2; C type names written as kpp's: int as i32 6; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint32_t as u32 1; C++ names kept to their file written private 4; implicit added 1; includes removed 28; name macros written out 12; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 12; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 13; trailing break removed 29;
## src/landscape.kpp
- landscape.h: #if 1; C type names written as kpp's: int as i32 9; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 21; includes removed 2; name macros written out 6; spliced macros 1; static dropped from a header declaration 2; std renamed 4;
- landscape.cpp: C type names written as kpp's: int as i32 55; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int8_t as i8 4; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 13; C++ names kept to their file written private 19; __VA_OPT__ of no variadic arguments dropped 1; comparisons before a conditional that shifts written in parentheses 1; default arguments carried from declarations 4; fallthrough added 2; fmt::format calls in macro expansions written toString(pieces) 1; forward declarations removed 6; includes removed 38; local macro expanded 4; name macros written out 6; std renamed 65; trailing break removed 22;
## src/landscape_cmd.kpp
- landscape_cmd.h: #if 1; forward declarations removed 2; includes removed 1; local macro expanded 2; spliced macros 1; std renamed 3;
## src/landscape_type.kpp
- landscape_type.h: #if 1; C type names written as kpp's: uint8_t as u8 4; includes removed 1; spliced macros 1; static dropped from a header declaration 2;
## src/language.kpp
- language.h: #if 3; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 12; forward declarations removed 2; includes removed 3; lines dropped by #if 1; spliced macros 1; static dropped from a header declaration 3; std renamed 13; std::ranges algorithms renamed 2; todo 2;
  - TODO 13: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 103: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
## src/league_base.kpp
- league_base.h: #if 1; C type names written as kpp's: int64_t as i64 2; forward declarations removed 1; implicit added 2; includes removed 4; spliced macros 1;
## src/league_cmd.kpp
- league_cmd.h: #if 1; forward declarations removed 5; includes removed 3; local macro expanded 5; spliced macros 1; std renamed 7;
- league_cmd.cpp: C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: size_t as usize 10; includes removed 12; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 2; std renamed 2;
## src/league_gui.kpp
- league_gui.h: #if 1; forward declarations removed 3; includes removed 1; spliced macros 1;
- league_gui.cpp: C type names written as kpp's: int as i32 13; C++ names kept to their file written private 7; includes removed 18; name macros written out 23; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 28; std::ranges algorithms renamed 1; trailing break removed 3;
## src/league_type.kpp
- league_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 2; includes removed 1; spliced macros 1;
## src/library_loader.kpp
- library_loader.h: #if 1; explicit removed 2; implicit added 1; spliced macros 1; std renamed 9;
## src/linkgraph/demands.kpp
- demands.h: #if 1; C type names written as kpp's: int32_t as i32 3; implicit added 1; includes removed 2; spliced macros 1;
- demands.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: int32_t as i32 5; file-local aliases renamed 11; implicit added 2; includes removed 6; std renamed 13; trailing break removed 3;
## src/linkgraph/flowmapper.kpp
- flowmapper.h: #if 1; implicit added 1; includes removed 1; spliced macros 1;
- flowmapper.cpp: file-local aliases renamed 3; includes removed 3;
## src/linkgraph/init.kpp
- init.h: #if 1; includes removed 1; spliced macros 1;
## src/linkgraph/linkgraph.kpp
- linkgraph.h: #if 1; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint64_t as u64 1; forward declarations removed 1; friend declarations kept 5; hidden friends kept 1; implicit added 3; includes removed 5; spliced macros 1; std renamed 13; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 2;
- linkgraph.cpp: C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint64_t as u64 5; implicit added 1; includes removed 4; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 11;
## src/linkgraph/linkgraph_base.kpp
- linkgraph_base.h: #if 1; file-local aliases renamed 2; includes removed 2; spliced macros 1;
## src/linkgraph/linkgraph_gui.kpp
- linkgraph_gui.h: #if 1; C type names written as kpp's: int as i32 8; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 2; forward declarations removed 1; includes removed 2; name macros written out 10; spliced macros 1; std renamed 8; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
- linkgraph_gui.cpp: C type names written as kpp's: float as f32 1; C type names written as kpp's: int as i32 32; C type names written as kpp's: int64_t as i64 20; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 9; C++ names kept to their file written private 2; file-local aliases renamed 1; includes removed 16; local macro expanded 3; name macros written out 20; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 43; this-> added 1;
## src/linkgraph/linkgraph_type.kpp
- linkgraph_type.h: #if 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 3; includes removed 1; spliced macros 1; static dropped from a header declaration 1;
## src/linkgraph/linkgraphjob.kpp
- linkgraphjob.h: #if 1; C type names written as kpp's: int as i32 9; C type names written as kpp's: size_t as usize 1; forward declarations removed 2; friend declarations kept 2; hidden friends kept 1; implicit added 3; includes removed 3; spliced macros 1; std renamed 16; std::ranges algorithms renamed 2; this-> added 1;
- linkgraphjob.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 1; includes removed 8; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 7;
## src/linkgraph/linkgraphjob_base.kpp
- linkgraphjob_base.h: #if 1; file-local aliases renamed 2; includes removed 3; spliced macros 1;
## src/linkgraph/linkgraphschedule.kpp
- linkgraphschedule.h: #if 1; forward declarations removed 3; friend declarations kept 1; includes removed 1; spliced macros 1; std renamed 4;
- linkgraphschedule.cpp: includes removed 11; std renamed 8;
## src/linkgraph/mcf.kpp
- mcf.h: #if 1; file-local aliases renamed 1; implicit added 3; includes removed 1; spliced macros 1; std renamed 1;
- mcf.cpp: C type names written as kpp's: int as i32 9; C type names written as kpp's: uint16_t as u16 4; file-local aliases renamed 5; implicit added 6; includes removed 5; std renamed 15; typename dropped 2;
## src/linkgraph/refresh.kpp
- refresh.h: #if 1; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint8_t as u8 2; includes removed 2; spliced macros 1; std renamed 3;
- refresh.cpp: C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; includes removed 8; this-> added 1;
## src/livery.kpp
- livery.h: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 8; forward declarations removed 1; includes removed 3; local macro expanded 2; spliced macros 1; static dropped from a header declaration 3; std renamed 8; trait class to its type 4;
## src/main_gui.kpp
- main_gui.cpp: #if 1; C type names written as kpp's: int as i32 9; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 2; default arguments carried from declarations 1; fallthrough added 1; forward declarations removed 1; implicit added 1; includes removed 32; labels joined into one label listing their values 17; name macros written out 5; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 5; std::chrono renamed 2; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 24;
## src/map.kpp
- map.cpp: #if 1; C type names written as kpp's: int as i32 18; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: uint32_t as u32 2; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 6; local macro expanded 2; std renamed 14; unique_ptr<T[]> to UniqueArray 4;
## src/map_func.kpp
- map_func.h: #if 2; C type names written as kpp's: int as i32 12; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 16; explicit removed 1; forward declarations removed 10; friend declarations kept 1; implicit added 4; includes removed 4; lines dropped by #if 1; local function-like macro 1; name macros written out 21; spliced macros 1; static dropped from a header declaration 4; std renamed 3; structs written as classes (design.md "struct and class"): a private or protected member 2; unique_ptr<T[]> to UniqueArray 2;
## src/map_type.kpp
- map_type.h: #if 1; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint8_t as u8 1; spliced macros 1; static dropped from a header declaration 4;
## src/misc.kpp
- misc.cpp: C type names written as kpp's: uint8_t as u8 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls written toString(pieces) 1; forward declarations removed 17; includes removed 25; std renamed 5; std::chrono renamed 3;
## src/misc/alternating_iterator.kpp
- alternating_iterator.hpp: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 3; includes removed 1; iterator member types through IteratorTraits 3; spliced macros 1; std renamed 12; std::ranges algorithms renamed 2; std::views renamed 2; this-> added 6; typename dropped 3;
## src/misc/autorelease.kpp
- autorelease.hpp: #if 1; spliced macros 1; std renamed 3;
## src/misc/binaryheap.kpp
- binaryheap.hpp: #if 3; C type names written as kpp's: size_t as usize 14; explicit removed 1; lines dropped by #if 10; local function-like macro 1; local macro expanded 4; macro to constant 1; spliced macros 1; std renamed 5; std::ranges algorithms renamed 1; this-> added 1;
## src/misc/dbg_helpers.kpp
- dbg_helpers.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 10; calls of the program's {fmt} format functions written with pieces 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls written toString(pieces) 1; forward declarations removed 4; includes removed 6; spliced macros 1; std renamed 45; std::string += written << 2;
- dbg_helpers.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 4; C++ names kept to their file written private 3; calls of the program's {fmt} format functions written with pieces 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 5; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls written toString(pieces) 6; includes removed 5; std renamed 18; std::string += written << 4;
## src/misc/endian_buffer.kpp
- endian_buffer.hpp: #if 1; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint8_t as u8 10; generic std::variant code removed 2; implicit added 3; includes removed 3; spliced macros 1; std renamed 43; this-> added 3; typename dropped 4;
## src/misc/getoptdata.kpp
- getoptdata.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 1; spliced macros 1; std renamed 6;
- getoptdata.cpp: C type names written as kpp's: int as i32 2; includes removed 3; labels joined into one label listing their values 1; std renamed 1;
## src/misc/hashtable.kpp
- hashtable.hpp: #if 1; C type names written as kpp's: int as i32 13; C type names written as kpp's: uint32_t as u32 1; spliced macros 1; this-> added 2; typename dropped 2;
## src/misc/history.kpp
- history.cpp: includes removed 5;
## src/misc/history_func.kpp
- history_func.hpp: #if 1; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 2; forward declarations removed 2; includes removed 4; spliced macros 1; static dropped from a header declaration 6; std renamed 29; typename dropped 1;
## src/misc/history_type.kpp
- history_type.hpp: #if 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 14; explicit removed 1; spliced macros 1; static dropped from a header declaration 8; std renamed 3;
## src/misc/lrucache.kpp
- lrucache.hpp: #if 1; C type names written as kpp's: size_t as usize 2; implicit added 1; includes removed 2; spliced macros 1; std renamed 12; this-> added 1;
## src/misc_cmd.kpp
- misc_cmd.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 6; includes removed 3; local macro expanded 6; spliced macros 1; std renamed 6;
- misc_cmd.cpp: C++ names kept to their file written private 1; includes removed 17; labels joined into one label listing their values 5; std renamed 2; trailing break removed 8;
## src/misc_gui.kpp
- misc_gui.cpp: #if 1; C type names written as kpp's: int as i32 37; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 13; [[fallthrough]] written as fallthrough 3; __VA_OPT__ of a variadic macro's arguments written out 11; default arguments carried from declarations 1; do/while statement macros written without the wrapper 11; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 1; fmt::format calls in macro expansions written toString(pieces) 11; implicit added 1; includes removed 32; labels joined into one label listing their values 1; lines dropped by #if 1; local macro expanded 11; name macros written out 60; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 5; std renamed 51; std::chrono renamed 1; structs written as classes (design.md "struct and class"): a virtual function 4; this-> added 4; trailing break removed 10;
## src/mixer.kpp
- mixer.h: #if 1; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: size_t as usize 1; forward declarations removed 11; spliced macros 1; std renamed 3;
- mixer.cpp: C type names written as kpp's: double as f64 1; C type names written as kpp's: float as f32 1; C type names written as kpp's: int as i32 8; C type names written as kpp's: int16_t as i16 6; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 10; C type names written as kpp's: uint8_t as u8 11; C++ names kept to their file written private 12; bare <cmath> calls written std:: 2; includes removed 7; macro use rewritten 2; std renamed 37;
## src/music.kpp
- music.cpp: C type names written as kpp's: size_t as usize 6; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 3; do/while statement macros written without the wrapper 3; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 7; local macro expanded 5; std renamed 25;
## src/music/cocoa_m.kpp
- cocoa_m.h: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; spliced macros 1; std renamed 5;
- cocoa_m.cpp: #if 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 7; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 4; do/while statement macros written without the wrapper 6; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 7; includes to imports 3; local macro expanded 6; std renamed 6;
## src/music/extmidi.kpp
- extmidi.h: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; spliced macros 1; std renamed 8;
- extmidi.cpp: #if 2; C type names written as kpp's: int as i32 3; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 2; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 2; do/while statement macros written without the wrapper 3; fallthrough added 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 12; includes to imports 6; lines dropped by #if 1; local macro expanded 3; macro constants of a source file written private 1; macro to constant 1; macro use rewritten 1; std renamed 10; string macros written out 1; todo 1; trailing break removed 1;
  - TODO 47: #ifndef MIDI_ARG: MIDI_ARG defined by no build flag and no converted file it includes, so undefined
## src/music/midi.kpp
- midi.h: #if 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 1; spliced macros 1;
## src/music/midifile.kpp
- midifile.hpp: #if 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 1; implicit added 1; includes removed 2; spliced macros 1; std renamed 7;
- midifile.cpp: C type names written as kpp's: int as i32 8; C type names written as kpp's: int16_t as i16 7; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int64_t as i64 3; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 16; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint32_t as u32 19; C type names written as kpp's: uint8_t as u8 43; C++ names kept to their file written private 6; calls of the program's {fmt} format functions written with pieces 1; fmt::format calls written toString(pieces) 2; includes removed 13; labels joined into one label listing their values 11; local macro expanded 4; std renamed 44; std::ranges algorithms renamed 2; trailing break removed 9;
## src/music/music_driver.kpp
- music_driver.hpp: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 1; includes removed 1; spliced macros 1; std renamed 1;
## src/music/null_m.kpp
- null_m.h: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; spliced macros 1; std renamed 7;
- null_m.cpp: C++ names kept to their file written private 1; includes removed 3;
## src/music_gui.kpp
- music_gui.cpp: C type names written as kpp's: int as i32 18; C type names written as kpp's: size_t as usize 10; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 6; includes removed 19; labels joined into one label listing their values 13; name macros written out 25; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 45; std::ranges algorithms renamed 3; structs written as classes (design.md "struct and class"): a private or protected member 1; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 2; trailing break removed 28;
## src/network/core/address.kpp
- address.h: #if 1; C type names written as kpp's: int as i32 14; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 1; implicit added 1; includes removed 2; spliced macros 1; std renamed 19;
- address.cpp: #if 1; C member macros expanded 2; C type names written as kpp's: int as i32 17; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 8; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 12; __VA_OPT__ of no variadic arguments dropped 1; argument macro expanded 5; do/while statement macros written without the wrapper 13; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 13; fmt::format calls written toString(pieces) 8; includes removed 7; labels joined into one label listing their values 2; lines dropped by #if 10; local macro expanded 13; std renamed 20; std::chrono renamed 6; todo 1; trailing break removed 4;
  - TODO 255: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/network/core/config.kpp
- config.h: #if 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint8_t as u8 4; forward declarations removed 5; spliced macros 1; static dropped from a header declaration 37; std renamed 6;
- config.cpp: includes removed 3; std renamed 5;
## src/network/core/core.kpp
- core.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 3; friend declarations kept 1; includes removed 1; spliced macros 1; std renamed 2;
- core.cpp: #if 2; includes removed 4; lines dropped by #if 9; todo 2;
  - TODO 24: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 43: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/network/core/host.kpp
- host.h: #if 1; forward declarations removed 1; includes removed 1; spliced macros 1;
- host.cpp: #if 1; C member macros expanded 3; C type names written as kpp's: int as i32 1; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 2; forward declarations removed 1; includes removed 5; lines dropped by #if 36; local macro expanded 2; std renamed 3; todo 1;
  - TODO 24: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/network/core/http.kpp
- http.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 1; forward declarations removed 2; spliced macros 1; std renamed 3; structs written as classes (design.md "struct and class"): a virtual function 1; unique_ptr<T[]> to UniqueArray 1;
## src/network/core/http_curl.kpp
- http_curl.cpp: #if 5; C type names kept: long 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 3; C++ names kept to their file written private 13; __VA_OPT__ of a variadic macro's arguments written out 5; __VA_OPT__ of no variadic arguments dropped 2; do/while statement macros written without the wrapper 7; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 4; fmt::format calls in macro expansions written toString(pieces) 7; fmt::format calls written toString(pieces) 1; includes removed 12; includes to imports 1; local macro expanded 7; macro use rewritten 1; std renamed 52; unique_ptr<T[]> to UniqueArray 2;
## src/network/core/http_shared.kpp
- http_shared.h: #if 1; C type names written as kpp's: size_t as usize 3; implicit added 1; includes removed 4; spliced macros 1; std renamed 25; this-> added 4; unique_ptr<T[]> to UniqueArray 3;
## src/network/core/network_game_info.kpp
- network_game_info.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 5; forward declarations removed 10; includes removed 6; spliced macros 1; std renamed 7;
- network_game_info.cpp: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 3; [[fallthrough]] written as fallthrough 6; __VA_OPT__ of a variadic macro's arguments written out 1; default arguments carried from declarations 2; do/while statement macros written without the wrapper 1; fallthrough moved out of the block ending its case 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 1; fmt::format calls written toString(pieces) 1; includes removed 20; lines dropped by #if 4; local macro expanded 1; name macros written out 1; std renamed 24; std::ranges algorithms renamed 1; trailing break removed 3;
## src/network/core/os_abstraction.kpp
- os_abstraction.h: #if 11; C type names written as kpp's: int as i32 6; C type names written as kpp's: ptrdiff_t as i64 2; C type names written as kpp's: uint8_t as u8 2; argument macro expanded 3; forward declarations removed 4; implicit added 1; includes to imports 11; lines dropped by #if 38; macro to constant 1; spliced macros 2; std renamed 7; todo 6;
  - TODO 36: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 66: #if defined(OPENBSD) || defined(__NetBSD__): OPENBSD, __NetBSD__ defined by no build flag and no converted file it includes, so undefined
  - TODO 89: #if defined(__GLIBC__) && (__GLIBC__ <= 2) && (__GLIBC_MINOR__ <= 1): __GLIBC_MINOR__, __GLIBC__ defined by no build flag and no converted file it includes, so undefined
  - TODO 97: #if defined(__EMSCRIPTEN__): __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 108: #if defined(__HAIKU__): __HAIKU__ defined by no build flag and no converted file it includes, so undefined
  - TODO 123: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
- os_abstraction.cpp: #if 8; C type names written as kpp's: int as i32 5; includes removed 5; lines dropped by #if 18; macro use rewritten 1; std renamed 5; todo 9;
  - TODO 41: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 56: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 69: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 83: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 120: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 135: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 138: #elif defined __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 153: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 169: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/network/core/packet.kpp
- packet.h: #if 1; C type names written as kpp's: ptrdiff_t as i64 5; C type names written as kpp's: size_t as usize 17; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 11; includes removed 4; spliced macros 1; std renamed 19; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 1;
- packet.cpp: C type names written as kpp's: size_t as usize 20; C type names written as kpp's: uint16_t as u16 8; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint64_t as u64 11; C type names written as kpp's: uint8_t as u8 10; includes removed 4; std renamed 18; std::ranges algorithms renamed 1; this-> added 16;
## src/network/core/tcp.kpp
- tcp.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 2; friend declarations kept 1; implicit added 1; includes removed 5; name macros written out 1; spliced macros 1; std renamed 21; std::chrono renamed 1;
- tcp.cpp: C type names written as kpp's: ptrdiff_t as i64 3; __VA_OPT__ of a variadic macro's arguments written out 3; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 4; fmt::format calls in macro expansions written toString(pieces) 4; includes removed 4; local macro expanded 4; name macros written out 9; std renamed 10;
## src/network/core/tcp_admin.kpp
- tcp_admin.h: #if 1; C type names written as kpp's: uint8_t as u8 6; implicit added 1; includes removed 2; name macros written out 1; spliced macros 1; std renamed 2;
- tcp_admin.cpp: C type names written as kpp's: uint8_t as u8 2; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 4; local macro expanded 2; name macros written out 2; std renamed 1;
## src/network/core/tcp_connect.kpp
- tcp_connect.cpp: C type names written as kpp's: int as i32 7; C type names written as kpp's: uint16_t as u16 2; __VA_OPT__ of a variadic macro's arguments written out 17; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 18; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 18; fmt::format calls written toString(pieces) 1; includes removed 6; labels joined into one label listing their values 1; local macro expanded 18; std renamed 9; std::chrono renamed 10; trailing break removed 5;
## src/network/core/tcp_content.kpp
- tcp_content.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 1; implicit added 1; includes removed 5; spliced macros 1;
- tcp_content.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 2; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fallthrough added 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 14; labels joined into one label listing their values 5; local macro expanded 2; std renamed 11; trailing break removed 9;
## src/network/core/tcp_content_type.kpp
- tcp_content_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 2; includes removed 3; spliced macros 1; static dropped from a header declaration 1; std renamed 8;
## src/network/core/tcp_coordinator.kpp
- tcp_coordinator.h: #if 1; C type names written as kpp's: uint8_t as u8 3; implicit added 1; includes removed 3; spliced macros 1;
- tcp_coordinator.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 2; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 4; local macro expanded 2; std renamed 1;
## src/network/core/tcp_game.kpp
- tcp_game.h: #if 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 1; implicit added 1; includes removed 4; name macros written out 2; spliced macros 1; std renamed 4; std::chrono renamed 1;
- tcp_game.cpp: C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 4; fmt::format calls in macro expansions written toString(pieces) 2; implicit added 1; includes removed 9; local macro expanded 2; name macros written out 4; std renamed 3; std::chrono renamed 2; this-> added 1;
## src/network/core/tcp_listen.kpp
- tcp_listen.h: #if 2; C type names written as kpp's: uint16_t as u16 1; __VA_OPT__ of a variadic macro's arguments written out 5; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 6; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 5; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 5; lines dropped by #if 1; local macro expanded 6; spliced macros 1; todo 1;
  - TODO 86: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/network/core/tcp_stun.kpp
- tcp_stun.h: #if 1; C type names written as kpp's: uint8_t as u8 1; implicit added 1; includes removed 3; spliced macros 1;
- tcp_stun.cpp: C type names written as kpp's: uint8_t as u8 1; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 4; local macro expanded 1;
## src/network/core/tcp_turn.kpp
- tcp_turn.h: #if 1; C type names written as kpp's: uint8_t as u8 1; implicit added 1; includes removed 3; spliced macros 1;
- tcp_turn.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 2; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 4; local macro expanded 2; std renamed 1;
## src/network/core/udp.kpp
- udp.h: #if 1; C type names written as kpp's: uint8_t as u8 1; implicit added 1; includes removed 2; spliced macros 1;
- udp.cpp: #if 1; C type names kept: unsigned long 1; C type names written as kpp's: int as i32 3; C type names written as kpp's: ptrdiff_t as i64 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 4; __VA_OPT__ of a variadic macro's arguments written out 6; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 7; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 7; implicit added 1; includes removed 4; lines dropped by #if 1; local macro expanded 7; std renamed 4; todo 1; trailing break removed 3;
  - TODO 127: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/network/network.kpp
- network.h: #if 1; forward declarations removed 4; spliced macros 1;
- network.cpp: #if 8; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 8; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 13; __VA_OPT__ of a variadic macro's arguments written out 10; __VA_OPT__ of no variadic arguments dropped 7; default arguments carried from declarations 7; do/while statement macros written without the wrapper 17; fallthrough added after a label sharing the next one's statements 1; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 2; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 2; fmt::format calls in macro expansions written toString(pieces) 17; fmt::format calls written toString(pieces) 1; forward declarations removed 1; implicit added 2; includes removed 29; labels joined into one label listing their values 5; labels not joined: a default 1; lines dropped by #if 132; local macro expanded 18; name macros written out 20; std renamed 58; std::ranges algorithms renamed 1; this-> added 1; todo 1; trailing break removed 21;
  - TODO 1350: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/network/network_admin.kpp
- network_admin.h: #if 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; forward declarations removed 14; includes removed 3; spliced macros 1; std renamed 13; std::chrono renamed 1;
- network_admin.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 4; __VA_OPT__ of a variadic macro's arguments written out 16; __VA_OPT__ of no variadic arguments dropped 1; default arguments carried from declarations 3; do/while statement macros written without the wrapper 17; fallthrough added after a label sharing the next one's statements 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 3; fmt::format calls in macro expansions written toString(pieces) 17; includes removed 17; labels joined into one label listing their values 3; labels not joined: a default 1; local macro expanded 18; name macros written out 8; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 112; std::chrono renamed 5; trailing break removed 10;
## src/network/network_base.kpp
- network_base.h: #if 1; implicit added 1; includes removed 4; spliced macros 1; std renamed 2;
## src/network/network_chat_gui.kpp
- network_chat_gui.cpp: C type names written as kpp's: int as i32 22; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 13; [[fallthrough]] written as fallthrough 1; continuation lines moved to keep their alignment 1; fmt::format calls written toString(pieces) 2; includes removed 20; name macros written out 7; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; spliced macros written out 1; std renamed 27; std::chrono renamed 10; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 2; trailing break removed 4;
## src/network/network_client.kpp
- network_client.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 1; friend declarations kept 2; includes removed 1; name macros written out 1; spliced macros 1; std renamed 10;
- network_client.cpp: #if 5; C type names written as kpp's: int as i32 2; C type names written as kpp's: int64_t as i64 3; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint32_t as u32 11; C type names written as kpp's: uint8_t as u8 12; C++ names kept to their file written private 3; __VA_OPT__ of a variadic macro's arguments written out 25; __VA_OPT__ of no variadic arguments dropped 34; calls of the program's {fmt} format functions written with pieces 1; default arguments carried from declarations 1; do/while statement macros written without the wrapper 59; fallthrough added after a label sharing the next one's statements 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 16; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls in macro expansions written toString(pieces) 59; forward declarations removed 2; includes removed 27; labels joined into one label listing their values 9; labels not joined: a default 2; lines dropped by #if 10; local macro expanded 59; name macros written out 6; std renamed 93; std::chrono renamed 13; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 6;
## src/network/network_command.kpp
- network_command.cpp: #if 3; C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 13; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 13; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 1; declarations of classes defined nowhere kept 1; do/while statement macros written without the wrapper 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 2; forward declarations removed 3; includes removed 46; lines dropped by #if 11; local macro expanded 2; std renamed 56; std::ranges algorithms renamed 2;
## src/network/network_content.kpp
- network_content.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint64_t as u64 1; forward declarations removed 2; friend declarations kept 1; includes removed 6; name macros written out 1; spliced macros 1; std renamed 11; std::chrono renamed 4; std::ranges algorithms renamed 1; std::views renamed 1; structs written as classes (design.md "struct and class"): a virtual function 1; unique_ptr<T[]> to UniqueArray 1;
- network_content.cpp: #if 5; C type names written as kpp's: int as i32 5; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 10; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 9; C++ names kept to their file written private 6; __VA_OPT__ of a variadic macro's arguments written out 2; calls of the program's {fmt} format functions written with pieces 1; do/while statement macros written without the wrapper 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 2; forward declarations removed 1; implicit added 1; includes removed 19; includes to imports 1; labels joined into one label listing their values 1; lines dropped by #if 3; local macro expanded 2; name macros written out 8; std renamed 71; std::chrono renamed 5; std::ranges algorithms renamed 3; std::string += of C text written << StringView(x) 1; std::string += written << 1; this-> added 2; todo 3; trailing break removed 3; unique_ptr<T[]> to UniqueArray 1;
  - TODO 32: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 38: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 551: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/network/network_content_gui.kpp
- network_content_gui.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 2; forward declarations removed 1; implicit added 1; includes removed 2; name macros written out 1; spliced macros 1; std renamed 1;
- network_content_gui.cpp: #if 1; C type names written as kpp's: int as i32 17; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 2; C type names written as kpp's: unsigned char as u8 1; C++ names kept to their file written private 7; [[fallthrough]] written as fallthrough 1; calls of the program's {fmt} format functions written with pieces 2; continuation lines moved to keep their alignment 9; default arguments carried from declarations 3; friend declarations kept 1; implicit added 1; includes removed 25; labels joined into one label listing their values 12; lines dropped by #if 4; name macros written out 35; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 29; std::string += written << 9; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 1; trailing break removed 40;
## src/network/network_coordinator.kpp
- network_coordinator.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 3; includes removed 4; name macros written out 1; spliced macros 1; std renamed 26; std::chrono renamed 4;
- network_coordinator.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 18; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 21; __VA_OPT__ of no variadic arguments dropped 6; do/while statement macros written without the wrapper 27; fallthrough added after a label sharing the next one's statements 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 4; fmt::format calls in macro expansions written toString(pieces) 27; implicit added 1; includes removed 17; labels not joined: a default 2; local macro expanded 27; name macros written out 14; std renamed 65; std::chrono renamed 13; trailing break removed 11;
## src/network/network_crypto.kpp
- network_crypto.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 7; friend declarations kept 1; implicit added 2; includes removed 1; spliced macros 1; std renamed 30; this-> added 1;
- network_crypto.cpp: C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 9; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 4; __VA_OPT__ of no variadic arguments dropped 6; do/while statement macros written without the wrapper 10; fmt::format calls in macro expansions written toString(pieces) 10; implicit added 1; includes removed 8; local macro expanded 10; std renamed 48; std::ranges algorithms renamed 1; this-> added 3; trailing break removed 2;
## src/network/network_crypto_internal.kpp
- network_crypto_internal.h: #if 1; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint8_t as u8 8; implicit added 4; includes removed 1; spliced macros 1; std renamed 53;
## src/network/network_func.kpp
- network_func.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 47; includes removed 6; spliced macros 1; spliced macros written out 1; std renamed 24;
## src/network/network_gamelist.kpp
- network_gamelist.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 3; implicit added 1; includes removed 1; spliced macros 1; std renamed 5;
- network_gamelist.cpp: C type names written as kpp's: int as i32 1; includes removed 5; std renamed 16; std::ranges algorithms renamed 2;
## src/network/network_gui.kpp
- network_gui.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 9; includes removed 4; spliced macros 1; std renamed 6;
- network_gui.cpp: #if 3; C type names written as kpp's: int as i32 32; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 20; [[fallthrough]] written as fallthrough 1; comment between labels joined into one moved above the label 6; continuation lines moved to keep their alignment 23; fallthrough added 3; forward declarations removed 2; implicit added 5; includes removed 40; labels joined into one label listing their values 18; lines dropped by #if 5; name macros written out 103; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 6; std renamed 135; std::chrono renamed 1; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a polymorphic base 1; structs written as classes (design.md "struct and class"): a virtual function 5; this-> added 14; todo 3; trailing break removed 73;
  - TODO 52: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 466: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 604: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/network/network_internal.kpp
- network_internal.h: #if 3; C type names written as kpp's: uint32_t as u32 9; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 19; includes removed 5; lines dropped by #if 15; spliced macros 1; std renamed 12; todo 1;
  - TODO 20: #ifdef RANDOM_DEBUG: RANDOM_DEBUG defined by no build flag and no converted file it includes, so undefined
## src/network/network_query.kpp
- network_query.h: #if 1; includes removed 1; name macros written out 1; spliced macros 1; std renamed 8;
- network_query.cpp: C type names written as kpp's: uint8_t as u8 1; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 4; do/while statement macros written without the wrapper 6; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 6; local macro expanded 6; name macros written out 3; std renamed 3; std::chrono renamed 3;
## src/network/network_server.kpp
- network_server.h: #if 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 3; includes removed 2; name macros written out 1; spliced macros 1; std renamed 14;
- network_server.cpp: #if 6; C type names written as kpp's: int as i32 3; C type names written as kpp's: int64_t as i64 3; C type names written as kpp's: size_t as usize 8; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 80; C type names written as kpp's: uint8_t as u8 15; C++ names kept to their file written private 16; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of a variadic macro's arguments written out 61; __VA_OPT__ of no variadic arguments dropped 1; calls of the program's {fmt} format functions written with pieces 18; default arguments carried from declarations 2; do/while statement macros written without the wrapper 61; fallthrough added after a label sharing the next one's statements 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 9; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 87; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 4; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 3; fmt::format calls in macro expansions written toString(pieces) 62; fmt::format calls written toString(pieces) 2; forward declarations removed 1; implicit added 1; includes removed 30; labels joined into one label listing their values 7; labels not joined: a default 1; lines dropped by #if 3; local macro expanded 64; name macros written out 15; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 7; std renamed 155; std::chrono renamed 9; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 1; trailing break removed 20;
## src/network/network_stun.kpp
- network_stun.h: #if 1; C type names written as kpp's: uint8_t as u8 3; includes removed 1; name macros written out 1; spliced macros 1; std renamed 5;
- network_stun.cpp: C type names written as kpp's: uint8_t as u8 4; __VA_OPT__ of a variadic macro's arguments written out 4; do/while statement macros written without the wrapper 4; fmt::format calls in macro expansions written toString(pieces) 4; includes removed 5; local macro expanded 4; name macros written out 2; std renamed 10;
## src/network/network_survey.kpp
- network_survey.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 1; includes removed 3; spliced macros 1; std renamed 5; unique_ptr<T[]> to UniqueArray 1;
- network_survey.cpp: #if 2; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 1; __VA_OPT__ of no variadic arguments dropped 5; do/while statement macros written without the wrapper 5; fmt fields of a time's fields of fmt::gmtime(t) written std::utcTime(t, pattern) 1; fmt::format calls in macro expansions written toString(pieces) 5; fmt::format calls written toString(pieces) 1; includes removed 9; lines dropped by #if 2; local macro expanded 6; std renamed 21; std::chrono renamed 5; todo 2; trait class to its value 2; unique_ptr<T[]> to UniqueArray 1;
  - TODO 21: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 48: #ifdef SURVEY_KEY: SURVEY_KEY defined by no build flag and no converted file it includes, so undefined
## src/network/network_turn.kpp
- network_turn.h: #if 1; C type names written as kpp's: uint8_t as u8 3; includes removed 1; name macros written out 1; spliced macros 1; std renamed 9;
- network_turn.cpp: C type names written as kpp's: uint8_t as u8 1; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 4; do/while statement macros written without the wrapper 6; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 5; local macro expanded 6; name macros written out 2; std renamed 10;
## src/network/network_type.kpp
- network_type.h: #if 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 6; forward declarations removed 1; includes removed 2; spliced macros 1; static dropped from a header declaration 1; std renamed 5;
## src/network/network_udp.kpp
- network_udp.h: #if 1; forward declarations removed 5; spliced macros 1;
- network_udp.cpp: C type names written as kpp's: uint16_t as u16 1; C++ names kept to their file written private 5; __VA_OPT__ of a variadic macro's arguments written out 3; __VA_OPT__ of no variadic arguments dropped 3; do/while statement macros written without the wrapper 6; fmt::format calls in macro expansions written toString(pieces) 6; implicit added 2; includes removed 7; local macro expanded 6; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 5;
## src/newgrf.kpp
- newgrf.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 17; forward declarations removed 12; implicit added 1; includes removed 12; local function-like macro 1; spliced macros 1; std renamed 35;
- newgrf.cpp: C type names written as kpp's: int as i32 8; C type names written as kpp's: size_t as usize 7; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 5; C type names written as kpp's: uint8_t as u8 22; C++ names kept to their file written private 26; __VA_OPT__ of a variadic macro's arguments written out 26; __VA_OPT__ of no variadic arguments dropped 10; anonymous std::variant types written as their union 1; default arguments carried from declarations 3; do/while statement macros written without the wrapper 35; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 4; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 8; fmt::format calls in macro expansions written toString(pieces) 36; fmt::format calls written toString(pieces) 1; forward declarations removed 3; implicit added 1; includes removed 41; labels joined into one label listing their values 6; local macro expanded 37; std renamed 61; std::ranges algorithms renamed 6; std::visit on a union enum 1; trailing break removed 14;
## src/newgrf/newgrf_act0.kpp
- newgrf_act0.cpp: C type names written as kpp's: int as i32 4; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint8_t as u8 15; C++ names kept to their file written private 3; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of a variadic macro's arguments written out 7; do/while statement macros written without the wrapper 7; fallthrough added 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 6; fmt::format calls in macro expansions written toString(pieces) 7; includes removed 13; local macro expanded 7; std renamed 11; std::ranges algorithms renamed 1; trailing break removed 6;
## src/newgrf/newgrf_act0_aircraft.kpp
- newgrf_act0_aircraft.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 1; comment between labels joined into one moved above the label 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 9; labels joined into one label listing their values 1; local macro expanded 1; trailing break removed 28;
## src/newgrf/newgrf_act0_airports.kpp
- newgrf_act0_airports.cpp: C type names written as kpp's: int as i32 7; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 12; C++ names kept to their file written private 3; __VA_OPT__ of a variadic macro's arguments written out 11; do/while statement macros written without the wrapper 11; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 11; includes removed 8; local macro expanded 11; std renamed 13; trailing break removed 18;
## src/newgrf/newgrf_act0_badges.kpp
- newgrf_act0_badges.cpp: C type names written as kpp's: int as i32 3; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 7; local macro expanded 2; std renamed 3; trailing break removed 3;
## src/newgrf/newgrf_act0_bridges.kpp
- newgrf_act0_bridges.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 7; local macro expanded 2; std renamed 4; trailing break removed 14;
## src/newgrf/newgrf_act0_canals.kpp
- newgrf_act0_canals.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 5; local macro expanded 1; trailing break removed 3;
## src/newgrf/newgrf_act0_cargo.kpp
- newgrf_act0_cargo.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 2; [[fallthrough]] written as fallthrough 2; __VA_OPT__ of a variadic macro's arguments written out 3; comment between labels joined into one moved above the label 2; do/while statement macros written without the wrapper 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 8; labels joined into one label listing their values 2; local macro expanded 3; std renamed 4; trailing break removed 32;
## src/newgrf/newgrf_act0_globalvar.kpp
- newgrf_act0_globalvar.cpp: C type names written as kpp's: int as i32 7; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 5; __VA_OPT__ of a variadic macro's arguments written out 15; comment between labels joined into one moved above the label 8; do/while statement macros written without the wrapper 15; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 15; includes removed 22; labels joined into one label listing their values 8; local macro expanded 15; std renamed 38; trailing break removed 20;
## src/newgrf/newgrf_act0_houses.kpp
- newgrf_act0_houses.cpp: C type names written as kpp's: int as i32 4; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 9; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 3; comment between labels joined into one moved above the label 1; do/while statement macros written without the wrapper 3; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 10; labels joined into one label listing their values 22; local macro expanded 5; std renamed 5; trailing break removed 36;
## src/newgrf/newgrf_act0_industries.kpp
- newgrf_act0_industries.cpp: C type names written as kpp's: int as i32 12; C type names written as kpp's: int8_t as i8 3; C type names written as kpp's: size_t as usize 9; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 25; C++ names kept to their file written private 5; __VA_OPT__ of a variadic macro's arguments written out 12; comment between labels joined into one moved above the label 6; do/while statement macros written without the wrapper 12; fmt::format calls in macro expansions written toString(pieces) 12; includes removed 12; labels joined into one label listing their values 39; local macro expanded 15; std renamed 34; trailing break removed 56;
## src/newgrf/newgrf_act0_objects.kpp
- newgrf_act0_objects.cpp: C type names written as kpp's: int as i32 3; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 3; do/while statement macros written without the wrapper 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 7; labels joined into one label listing their values 14; local macro expanded 3; std renamed 1; trailing break removed 24;
## src/newgrf/newgrf_act0_railtypes.kpp
- newgrf_act0_railtypes.cpp: C type names written as kpp's: int as i32 10; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 2; [[fallthrough]] written as fallthrough 2; __VA_OPT__ of a variadic macro's arguments written out 3; comment between labels joined into one moved above the label 19; do/while statement macros written without the wrapper 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 7; labels joined into one label listing their values 19; local macro expanded 3; std renamed 8; trailing break removed 31;
## src/newgrf/newgrf_act0_roadstops.kpp
- newgrf_act0_roadstops.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint16_t as u16 2; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 8; labels joined into one label listing their values 10; local macro expanded 2; std renamed 5; trailing break removed 22;
## src/newgrf/newgrf_act0_roadtypes.kpp
- newgrf_act0_roadtypes.cpp: C type names written as kpp's: int as i32 12; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 5; comment between labels joined into one moved above the label 14; do/while statement macros written without the wrapper 5; fallthrough added 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 5; includes removed 7; labels joined into one label listing their values 14; local macro expanded 5; std renamed 8; trailing break removed 28;
## src/newgrf/newgrf_act0_roadvehs.kpp
- newgrf_act0_roadvehs.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; comment between labels joined into one moved above the label 1; do/while statement macros written without the wrapper 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 10; labels joined into one label listing their values 1; local macro expanded 2; trailing break removed 33;
## src/newgrf/newgrf_act0_ships.kpp
- newgrf_act0_ships.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; comment between labels joined into one moved above the label 1; do/while statement macros written without the wrapper 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 11; labels joined into one label listing their values 1; local macro expanded 2; std renamed 2; trailing break removed 30;
## src/newgrf/newgrf_act0_sounds.kpp
- newgrf_act0_sounds.cpp: C type names written as kpp's: int as i32 3; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 6; local macro expanded 3; trailing break removed 4;
## src/newgrf/newgrf_act0_stations.kpp
- newgrf_act0_stations.cpp: C type names written as kpp's: int as i32 8; C type names written as kpp's: uint16_t as u16 7; C type names written as kpp's: uint8_t as u8 7; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 7; do/while statement macros written without the wrapper 7; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 7; includes removed 7; local macro expanded 7; std renamed 4; trailing break removed 26;
## src/newgrf/newgrf_act0_trains.kpp
- newgrf_act0_trains.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 10; __VA_OPT__ of a variadic macro's arguments written out 5; __VA_OPT__ of no variadic arguments dropped 1; comment between labels joined into one moved above the label 1; do/while statement macros written without the wrapper 6; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 9; labels joined into one label listing their values 1; local macro expanded 6; trailing break removed 45;
## src/newgrf/newgrf_act1.kpp
- newgrf_act1.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 3; do/while statement macros written without the wrapper 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 6; local macro expanded 3;
## src/newgrf/newgrf_act10.kpp
- newgrf_act10.cpp: C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 5; local macro expanded 1;
## src/newgrf/newgrf_act11.kpp
- newgrf_act11.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 4; __VA_OPT__ of a variadic macro's arguments written out 4; __VA_OPT__ of no variadic arguments dropped 7; do/while statement macros written without the wrapper 11; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 11; includes removed 9; local macro expanded 11; trailing break removed 3;
## src/newgrf/newgrf_act12.kpp
- newgrf_act12.cpp: C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 3; do/while statement macros written without the wrapper 3; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 7; local macro expanded 3;
## src/newgrf/newgrf_act13.kpp
- newgrf_act13.cpp: C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 3; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 9; local macro expanded 3; name macros written out 1; std renamed 1;
## src/newgrf/newgrf_act14.kpp
- newgrf_act14.cpp: C type names written as kpp's: size_t as usize 13; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 12; C++ names kept to their file written private 24; __VA_OPT__ of a variadic macro's arguments written out 15; __VA_OPT__ of no variadic arguments dropped 5; do/while statement macros written without the wrapper 20; file-local aliases renamed 5; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 20; forward declarations removed 2; includes removed 6; labels joined into one label listing their values 2; local macro expanded 20; std renamed 33; std::ranges algorithms renamed 1; std::variant to union enum 1; this-> added 7; todo 2; trailing break removed 11;
  - TODO 450: std::visit on a variant the converter could not tell: left as written
  - TODO 451: std::visit on a variant the converter could not tell: left as written
## src/newgrf/newgrf_act2.kpp
- newgrf_act2.cpp: C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: uint16_t as u16 15; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 28; C++ names kept to their file written private 12; __VA_OPT__ of a variadic macro's arguments written out 17; __VA_OPT__ of no variadic arguments dropped 5; comment between labels joined into one moved above the label 7; default arguments carried from declarations 2; do/while statement macros written without the wrapper 22; fallthrough added 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 2; fmt::format calls in macro expansions written toString(pieces) 22; includes removed 12; labels joined into one label listing their values 22; local macro expanded 22; std renamed 26; std::ranges algorithms renamed 3; std::views renamed 2; trailing break removed 3;
## src/newgrf/newgrf_act3.kpp
- newgrf_act3.cpp: C type names written as kpp's: uint16_t as u16 35; C type names written as kpp's: uint8_t as u8 21; C type names written as kpp's: unsigned int as u32 1; C++ names kept to their file written private 5; __VA_OPT__ of a variadic macro's arguments written out 23; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 24; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 5; fmt::format calls in macro expansions written toString(pieces) 24; function templates only specialized kept 1; includes removed 23; labels joined into one label listing their values 3; local macro expanded 24; std renamed 13; struct bases written public (structs written as classes) 15; structs written as classes (design.md "struct and class"): a polymorphic base 8; structs written as classes (design.md "struct and class"): a virtual function 8;
## src/newgrf/newgrf_act4.kpp
- newgrf_act4.cpp: C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 9; do/while statement macros written without the wrapper 9; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 9; includes removed 17; labels joined into one label listing their values 3; local macro expanded 9; std renamed 3; trailing break removed 8;
## src/newgrf/newgrf_act5.kpp
- newgrf_act5.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 4; __VA_OPT__ of a variadic macro's arguments written out 7; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 8; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 8; includes removed 9; local macro expanded 8; std renamed 7;
## src/newgrf/newgrf_act6.kpp
- newgrf_act6.cpp: C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 5; local macro expanded 3; std renamed 5;
## src/newgrf/newgrf_act7_9.kpp
- newgrf_act7_9.cpp: C type names written as kpp's: uint32_t as u32 10; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 3; __VA_OPT__ of a variadic macro's arguments written out 9; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 10; fmt::format calls in macro expansions written toString(pieces) 10; includes removed 13; local macro expanded 10; std renamed 7; trailing break removed 24;
## src/newgrf/newgrf_act8.kpp
- newgrf_act8.cpp: C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 3; do/while statement macros written without the wrapper 3; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 8; local macro expanded 3; std renamed 3;
## src/newgrf/newgrf_acta.kpp
- newgrf_acta.cpp: C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 3; __VA_OPT__ of a variadic macro's arguments written out 3; do/while statement macros written without the wrapper 3; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 7; local macro expanded 3;
## src/newgrf/newgrf_actb.kpp
- newgrf_actb.cpp: C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 4; do/while statement macros written without the wrapper 6; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 8; local macro expanded 8; std renamed 4; std::ranges algorithms renamed 1;
## src/newgrf/newgrf_actc.kpp
- newgrf_actc.cpp: C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 6; local macro expanded 1; std renamed 1;
## src/newgrf/newgrf_actd.kpp
- newgrf_actd.cpp: C type names written as kpp's: int32_t as i32 12; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 13; C++ names kept to their file written private 6; __VA_OPT__ of a variadic macro's arguments written out 15; comment between labels joined into one moved above the label 5; do/while statement macros written without the wrapper 15; fallthrough added 1; fallthrough added after a label sharing the next one's statements 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 15; includes removed 15; labels joined into one label listing their values 9; labels not joined: a default 1; local macro expanded 15; std renamed 21; trailing break removed 26;
## src/newgrf/newgrf_acte.kpp
- newgrf_acte.cpp: C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 6; local macro expanded 1;
## src/newgrf/newgrf_actf.kpp
- newgrf_actf.cpp: C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 8; do/while statement macros written without the wrapper 8; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls in macro expansions written toString(pieces) 8; includes removed 8; local macro expanded 8; std renamed 2;
## src/newgrf/newgrf_bytereader.kpp
- newgrf_bytereader.h: #if 1; C type names written as kpp's: size_t as usize 6; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 5; includes removed 2; spliced macros 1; std renamed 3; std::ranges algorithms renamed 1;
- newgrf_bytereader.cpp: C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; includes removed 4;
## src/newgrf/newgrf_internal.kpp
- newgrf_internal.h: #if 1; C type names written as kpp's: int as i32 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 16; includes removed 5; spliced macros 1; static dropped from a header declaration 1; std renamed 10; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 2;
## src/newgrf/newgrf_internal_vehicle.kpp
- newgrf_internal_vehicle.h: #if 1; C type names written as kpp's: uint8_t as u8 4; forward declarations removed 3; includes removed 5; spliced macros 1; static dropped from a header declaration 1; std renamed 3;
## src/newgrf/newgrf_stringmapping.kpp
- newgrf_stringmapping.h: #if 1; forward declarations removed 3; includes removed 2; spliced macros 1; std renamed 1;
- newgrf_stringmapping.cpp: #undef removed 1; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 10; local function-like macro 1; local macro expanded 14; std renamed 5;
## src/newgrf_act5.kpp
- newgrf_act5.h: #if 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 1; includes removed 1; spliced macros 1; std renamed 2;
## src/newgrf_airport.kpp
- newgrf_airport.h: #if 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 17; [[fallthrough]] written as fallthrough 1; fallthrough moved out of the block ending its case 1; forward declarations removed 2; friend declarations kept 1; includes removed 7; spliced macros 1; static dropped from a header declaration 5; std renamed 15; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a private or protected member 1; structs written as classes (design.md "struct and class"): a virtual function 2;
- newgrf_airport.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 8; C type names written as kpp's: uint8_t as u8 11; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 1; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 11; local macro expanded 3; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 18;
## src/newgrf_airporttiles.kpp
- newgrf_airporttiles.h: #if 1; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 4; forward declarations removed 4; friend declarations kept 1; includes removed 8; spliced macros 1; std renamed 1; structs written as classes (design.md "struct and class"): a private or protected member 1; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 2;
- newgrf_airporttiles.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 16; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 6; __VA_OPT__ of no variadic arguments dropped 1; default arguments carried from declarations 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; forward declarations removed 1; includes removed 13; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 16;
## src/newgrf_animation_base.kpp
- newgrf_animation_base.h: C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 6; includes removed 8; trailing break removed 7;
## src/newgrf_animation_type.kpp
- newgrf_animation_type.h: #if 1; C type names written as kpp's: uint8_t as u8 5; spliced macros 1;
## src/newgrf_badge.kpp
- newgrf_badge.h: #if 1; explicit removed 1; forward declarations removed 12; implicit added 1; includes removed 6; spliced macros 1; std renamed 14;
- newgrf_badge.cpp: C type names written as kpp's: uint32_t as u32 12; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 3; implicit added 1; includes removed 10; name macros written out 1; std renamed 46; std::ranges algorithms renamed 10; structs written as classes (design.md "struct and class"): a virtual function 2; trailing break removed 1;
## src/newgrf_badge_config.kpp
- newgrf_badge_config.h: #if 1; forward declarations removed 6; includes removed 1; spliced macros 1; std renamed 4;
- newgrf_badge_config.cpp: C type names written as kpp's: int as i32 4; C++ names kept to their file written private 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls written toString(pieces) 1; includes removed 9; std renamed 15; std::ranges algorithms renamed 2;
## src/newgrf_badge_gui.kpp
- newgrf_badge_gui.h: #if 1; C type names written as kpp's: uint8_t as u8 1; explicit removed 1; forward declarations removed 10; includes removed 5; name macros written out 2; spliced macros 1; std renamed 26;
- newgrf_badge_gui.cpp: C type names written as kpp's: int as i32 27; C++ names kept to their file written private 7; default arguments carried from declarations 6; explicit removed 2; implicit added 1; includes removed 19; labels joined into one label listing their values 1; macros reading a member or an element written out 6; name macros written out 23; std renamed 113; std::ranges algorithms renamed 7; std::string += written << 1; this-> added 5; trailing break removed 4;
## src/newgrf_badge_type.kpp
- newgrf_badge_type.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 2; includes removed 2; spliced macros 1; std renamed 4;
## src/newgrf_callbacks.kpp
- newgrf_callbacks.h: #if 1; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint8_t as u8 16; includes removed 1; spliced macros 1; static dropped from a header declaration 2;
## src/newgrf_canal.kpp
- newgrf_canal.h: #if 1; forward declarations removed 2; includes removed 3; spliced macros 1;
- newgrf_canal.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 15; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 1; includes removed 7; std renamed 1; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 8;
## src/newgrf_cargo.kpp
- newgrf_cargo.h: #if 1; forward declarations removed 7; includes removed 3; spliced macros 1; std renamed 3;
- newgrf_cargo.cpp: C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 8; C type names written as kpp's: uint8_t as u8 1; default arguments carried from declarations 2; implicit added 1; includes removed 5; std renamed 2; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/newgrf_class.kpp
- newgrf_class.h: #if 1; C type names written as kpp's: uint16_t as u16 2; includes removed 3; spliced macros 1; std renamed 5;
## src/newgrf_class_func.kpp
- newgrf_class_func.h: C type names written as kpp's: uint16_t as u16 3; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 2; local macro expanded 1; std renamed 14; std::ranges algorithms renamed 2;
## src/newgrf_commons.kpp
- newgrf_commons.h: #if 1; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 49; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 12; forward declarations removed 14; implicit added 2; includes removed 7; local macro expanded 1; spliced macros 1; static dropped from a header declaration 1; std renamed 19; std::ranges algorithms renamed 2; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 5;
- newgrf_commons.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: int16_t as i16 4; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: int8_t as i8 3; C type names written as kpp's: uint16_t as u16 28; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 8; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 4; default arguments carried from declarations 4; do/while statement macros written without the wrapper 6; fallthrough added after a label sharing the next one's statements 1; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 21; labels joined into one label listing their values 4; labels not joined: a default 1; local macro expanded 6; name macros written out 2; std renamed 23; trailing break removed 16;
## src/newgrf_config.kpp
- newgrf_config.h: #if 1; C type names written as kpp's: uint32_t as u32 14; C type names written as kpp's: uint8_t as u8 15; explicit removed 1; forward declarations removed 16; implicit added 1; includes removed 5; spliced macros 1; std renamed 24; structs written as classes (design.md "struct and class"): a virtual function 1;
- newgrf_config.cpp: C type names kept: long 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 9; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 4; __VA_OPT__ of a variadic macro's arguments written out 4; __VA_OPT__ of no variadic arguments dropped 2; calls of the program's {fmt} format functions written with pieces 1; default arguments carried from declarations 4; do/while statement macros written without the wrapper 6; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 16; local macro expanded 6; std renamed 63; std::chrono renamed 2; std::ranges algorithms renamed 4; std::string += written << 1; trailing break removed 3;
## src/newgrf_debug.kpp
- newgrf_debug.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 6; includes removed 3; spliced macros 1;
## src/newgrf_debug_gui.kpp
- newgrf_debug_gui.cpp: C type names written as kpp's: int as i32 17; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 10; C++ names of a source file that a header only it includes names kept global 2; default arguments carried from declarations 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 4; fmt::format calls written toString(pieces) 8; includes removed 36; labels joined into one label listing their values 3; name macros written out 40; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 41; std::holds_alternative on a union enum 1; std::variant to union enum 1; std::visit on a union enum 1; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2; trailing break removed 28;
## src/newgrf_engine.kpp
- newgrf_engine.h: #if 1; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 5; forward declarations removed 21; includes removed 6; spliced macros 1; static dropped from a header declaration 3; std renamed 4; structs written as classes (design.md "struct and class"): a virtual function 2;
- newgrf_engine.cpp: C type names written as kpp's: int as i32 10; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 17; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: uint16_t as u16 25; C type names written as kpp's: uint32_t as u32 16; C type names written as kpp's: uint8_t as u8 22; C++ names kept to their file written private 12; __VA_OPT__ of a variadic macro's arguments written out 1; comment between labels joined into one moved above the label 5; default arguments carried from declarations 5; do/while statement macros written without the wrapper 1; fallthrough added 3; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 20; labels joined into one label listing their values 27; local macro expanded 2; std renamed 53; std::ranges algorithms renamed 5; trailing break removed 75;
## src/newgrf_generic.kpp
- newgrf_generic.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 5; includes removed 3; spliced macros 1; static dropped from a header declaration 2; std renamed 1;
- newgrf_generic.cpp: C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 10; C type names written as kpp's: uint8_t as u8 14; C++ names kept to their file written private 2; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 1; implicit added 1; includes removed 8; local macro expanded 1; std renamed 8; structs written as classes (design.md "struct and class"): a virtual function 2; trailing break removed 1;
## src/newgrf_gui.kpp
- newgrf_gui.cpp: C type names written as kpp's: int as i32 64; C type names written as kpp's: int32_t as i32 5; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 16; [[fallthrough]] written as fallthrough 4; continuation lines moved to keep their alignment 8; fallthrough moved out of the block ending its case 2; forward declarations removed 2; implicit added 1; includes removed 31; labels joined into one label listing their values 6; macros reading a member or an element written out 13; name macros written out 56; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 5; std renamed 202; std::chrono renamed 1; std::ranges algorithms renamed 6; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 5; this-> added 6; trailing break removed 46;
## src/newgrf_house.kpp
- newgrf_house.h: #if 1; C type names written as kpp's: int as i32 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 5; forward declarations removed 16; includes removed 5; spliced macros 1; std renamed 2; structs written as classes (design.md "struct and class"): a virtual function 2;
- newgrf_house.cpp: C type names written as kpp's: int as i32 5; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 10; C type names written as kpp's: uint32_t as u32 20; C type names written as kpp's: uint8_t as u8 25; C++ names kept to their file written private 11; default arguments carried from declarations 5; includes removed 16; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 26; trailing break removed 5;
## src/newgrf_industries.kpp
- newgrf_industries.h: #if 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint32_t as u32 10; C type names written as kpp's: uint8_t as u8 3; [[fallthrough]] written as fallthrough 1; forward declarations removed 8; includes removed 1; spliced macros 1; std renamed 5; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 1;
- newgrf_industries.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: int32_t as i32 6; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 15; C type names written as kpp's: uint32_t as u32 20; C type names written as kpp's: uint8_t as u8 11; C++ names kept to their file written private 3; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of no variadic arguments dropped 2; default arguments carried from declarations 1; do/while statement macros written without the wrapper 2; fallthrough added 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 16; labels joined into one label listing their values 19; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 25; trailing break removed 4;
## src/newgrf_industrytiles.kpp
- newgrf_industrytiles.h: #if 1; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 9; includes removed 1; spliced macros 1; std renamed 1; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 2;
- newgrf_industrytiles.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint32_t as u32 22; C type names written as kpp's: uint8_t as u8 8; C++ names kept to their file written private 5; default arguments carried from declarations 1; forward declarations removed 1; includes removed 11; std renamed 2; this-> added 1;
## src/newgrf_object.kpp
- newgrf_object.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 13; [[fallthrough]] written as fallthrough 1; fallthrough moved out of the block ending its case 1; forward declarations removed 7; includes removed 11; spliced macros 1; static dropped from a header declaration 1; std renamed 6; structs written as classes (design.md "struct and class"): a virtual function 2;
- newgrf_object.cpp: C type names written as kpp's: int as i32 4; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint32_t as u32 21; C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 6; [[fallthrough]] written as fallthrough 1; default arguments carried from declarations 2; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 1; includes removed 17; labels joined into one label listing their values 5; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 5; trailing break removed 4;
## src/newgrf_profiling.kpp
- newgrf_profiling.h: #if 1; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint64_t as u64 3; implicit added 1; includes removed 3; spliced macros 1; std renamed 3;
- newgrf_profiling.cpp: #if 1; C type names written as kpp's: uint32_t as u32 11; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 1; calls of the program's {fmt} format functions written with pieces 4; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls written toString(pieces) 1; fmt::print statements written print(pieces) 2; implicit added 1; includes removed 11; lines dropped by #if 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 7; std::chrono names after using namespace std::chrono renamed 6; std::visit on a union enum 1; todo 1; using namespace for chrono removed 2;
  - TODO 151: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/newgrf_properties.kpp
- newgrf_properties.h: #if 1; C type names written as kpp's: uint8_t as u8 1; spliced macros 1;
## src/newgrf_railtype.kpp
- newgrf_railtype.h: #if 1; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 7; includes removed 3; spliced macros 1; structs written as classes (design.md "struct and class"): a virtual function 2;
- newgrf_railtype.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: uint32_t as u32 8; C type names written as kpp's: uint8_t as u8 4; default arguments carried from declarations 3; includes removed 10; std renamed 10; this-> added 1; trailing break removed 5;
## src/newgrf_roadstop.kpp
- newgrf_roadstop.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 14; [[fallthrough]] written as fallthrough 1; fallthrough moved out of the block ending its case 1; forward declarations removed 15; includes removed 9; spliced macros 1; static dropped from a header declaration 5; std renamed 9; structs written as classes (design.md "struct and class"): a virtual function 2;
- newgrf_roadstop.cpp: C type names written as kpp's: int as i32 6; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint32_t as u32 16; C type names written as kpp's: uint8_t as u8 11; C++ names kept to their file written private 1; default arguments carried from declarations 4; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 1; includes removed 19; std renamed 11; this-> added 1; trailing break removed 2;
## src/newgrf_roadtype.kpp
- newgrf_roadtype.h: #if 1; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 7; includes removed 3; spliced macros 1; structs written as classes (design.md "struct and class"): a virtual function 2;
- newgrf_roadtype.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 7; default arguments carried from declarations 2; includes removed 10; std renamed 11; this-> added 1; trailing break removed 4;
## src/newgrf_sound.kpp
- newgrf_sound.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 9; includes removed 3; spliced macros 1;
- newgrf_sound.cpp: C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; default arguments carried from declarations 1; do/while statement macros written without the wrapper 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 13; local macro expanded 2; std renamed 2;
## src/newgrf_spritegroup.kpp
- newgrf_spritegroup.h: #if 1; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 5; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 24; C type names written as kpp's: uint8_t as u8 21; forward declarations removed 5; implicit added 9; includes removed 6; spliced macros 1; std renamed 19; std::get_if on a union enum 1; std::variant to union enum 1; struct bases written public (structs written as classes) 8; structs written as classes (design.md "struct and class"): a polymorphic base 2; structs written as classes (design.md "struct and class"): a virtual function 10;
- newgrf_spritegroup.cpp: C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 4; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 16; C type names written as kpp's: uint8_t as u8 11; C++ names kept to their file written private 3; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 6; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 15; std::get_if on a union enum 1; std::ranges algorithms renamed 1; trailing break removed 6;
## src/newgrf_station.kpp
- newgrf_station.h: #if 1; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 13; C type names written as kpp's: uint8_t as u8 11; [[fallthrough]] written as fallthrough 1; fallthrough moved out of the block ending its case 1; forward declarations removed 15; includes removed 13; spliced macros 1; static dropped from a header declaration 4; std renamed 17; structs written as classes (design.md "struct and class"): a virtual function 2;
- newgrf_station.cpp: C type names written as kpp's: int as i32 14; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 7; C type names written as kpp's: uint32_t as u32 28; C type names written as kpp's: uint8_t as u8 17; C++ names kept to their file written private 5; default arguments carried from declarations 4; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 1; fallthrough added 1; includes removed 21; labels joined into one label listing their values 6; local macro expanded 1; std renamed 30; this-> added 1; trailing break removed 4;
## src/newgrf_storage.kpp
- newgrf_storage.h: #if 1; C type names written as kpp's: int32_t as i32 4; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 2; includes removed 3; spliced macros 1; std renamed 7; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a polymorphic base 1; structs written as classes (design.md "struct and class"): a virtual function 2;
- newgrf_storage.cpp: C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 6; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 2; trailing break removed 6;
## src/newgrf_text.kpp
- newgrf_text.h: #if 1; forward declarations removed 13; includes removed 3; spliced macros 1; std renamed 15;
- newgrf_text.cpp: C type names written as kpp's: int as i32 17; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 7; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 7; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint64_t as u64 3; C type names written as kpp's: uint8_t as u8 14; C++ names kept to their file written private 5; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 8; default arguments carried from declarations 1; do/while statement macros written without the wrapper 10; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 3; fmt::format calls in macro expansions written toString(pieces) 10; forward declarations removed 1; includes removed 16; labels joined into one label listing their values 44; local macro expanded 10; std renamed 60; std::ranges algorithms renamed 2; std::views renamed 1; structs written as classes (design.md "struct and class"): a private or protected member 1; trailing break removed 86;
## src/newgrf_text_type.kpp
- newgrf_text_type.h: #if 1; C type names written as kpp's: int as i32 5; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 3; includes removed 2; spliced macros 1; static dropped from a header declaration 2; std renamed 5;
## src/newgrf_town.kpp
- newgrf_town.h: #if 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 2; includes removed 2; spliced macros 1; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 1;
- newgrf_town.cpp: C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 16; C type names written as kpp's: uint32_t as u32 9; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 4; includes removed 7; std renamed 12; this-> added 2;
## src/newgrf_townname.kpp
- newgrf_townname.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 6; forward declarations removed 8; includes removed 2; spliced macros 1; std renamed 5;
- newgrf_townname.cpp: C type names written as kpp's: uint16_t as u16 8; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 3; includes removed 5; std renamed 5; std::ranges algorithms renamed 2;
## src/newgrf_type.kpp
- newgrf_type.h: #if 1; forward declarations removed 1; includes removed 1; spliced macros 1; static dropped from a header declaration 1;
## src/news_cmd.kpp
- news_cmd.h: #if 1; forward declarations removed 1; includes removed 3; local macro expanded 1; spliced macros 1; std renamed 1;
## src/news_func.kpp
- news_func.h: #if 1; forward declarations removed 9; includes removed 4; spliced macros 1; std renamed 14;
## src/news_gui.kpp
- news_gui.h: #if 1; forward declarations removed 4; includes removed 1; spliced macros 1;
- news_gui.cpp: C type names written as kpp's: int as i32 18; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 8; C++ names kept to their file written private 35; continuation lines moved to keep their alignment 14; default arguments carried from declarations 5; fallthrough added 2; implicit added 1; includes removed 33; labels joined into one label listing their values 4; local macro expanded 1; name macros written out 23; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 6; std renamed 150; std::chrono renamed 1; std::get of a template's type on a union enum 2; std::get on a union enum 10; std::holds_alternative of a template's type on a union enum 2; std::holds_alternative on a union enum 12; std::visit on a union enum 3; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 10; trailing break removed 26;
## src/news_type.kpp
- news_type.h: #if 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 7; includes removed 13; spliced macros 1; std renamed 13; std::variant to union enum 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a polymorphic base 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/object.kpp
- object.h: #if 1; forward declarations removed 3; includes removed 3; spliced macros 1;
## src/object_base.kpp
- object_base.h: #if 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 1; implicit added 1; includes removed 5; spliced macros 1; std renamed 2; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a private or protected member 1;
## src/object_cmd.kpp
- object_cmd.h: #if 1; forward declarations removed 2; includes removed 2; local macro expanded 2; spliced macros 1; std renamed 2;
- object_cmd.cpp: C type names written as kpp's: int as i32 12; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 21; default arguments carried from declarations 3; fallthrough added after a label sharing the next one's statements 1; forward declarations removed 2; includes removed 36; labels joined into one label listing their values 1; labels not joined: a default 1; local macro expanded 3; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 11; trailing break removed 19;
## src/object_gui.kpp
- object_gui.cpp: C type names written as kpp's: int as i32 28; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 3; continuation lines moved to keep their alignment 2; includes removed 23; name macros written out 8; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 14; this-> added 1; trailing break removed 10;
## src/object_map.kpp
- object_map.h: #if 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 1; includes removed 2; spliced macros 1;
## src/object_type.kpp
- object_type.h: #if 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 2; includes removed 1; spliced macros 1; static dropped from a header declaration 9;
## src/openttd.kpp
- openttd.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 6; forward declarations removed 10; includes removed 3; spliced macros 1; std renamed 7; std::chrono renamed 1;
- openttd.cpp: #if 11; C type names written as kpp's: int as i32 3; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 14; [[noreturn]] carried from a declaration to the definition 2; __VA_OPT__ of a variadic macro's arguments written out 3; __VA_OPT__ of no variadic arguments dropped 6; calls of the program's {fmt} format functions written with pieces 6; comment between labels joined into one moved above the label 2; default arguments carried from declarations 1; do/while statement macros written without the wrapper 4; fallthrough added after a label sharing the next one's statements 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls in macro expansions written toString(pieces) 9; fmt::format calls written toString(pieces) 1; fmt::format_to calls written formatTo(iterator, pieces) 1; fmt::print statements written print(pieces) 6; forward declarations removed 8; includes removed 68; labels joined into one label listing their values 3; labels not joined: a default 1; lines dropped by #if 8; local macro expanded 9; name macros written out 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 57; std::chrono renamed 8; std::string += written << 2; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 11; todo 7; trailing break removed 47;
  - TODO 84: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 117: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 168: #if !defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 212: #if !defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 249: #if !defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 474: #if !defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 549: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/order_backup.kpp
- order_backup.h: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 2; friend declarations kept 4; implicit added 1; includes removed 6; spliced macros 1; std renamed 1; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a private or protected member 1;
- order_backup.cpp: C type names written as kpp's: size_t as usize 5; implicit added 1; includes removed 14; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 6;
## src/order_base.kpp
- order_base.h: #if 1; C type names written as kpp's: uint16_t as u16 14; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; forward declarations removed 3; friend declarations kept 11; implicit added 1; includes removed 8; spliced macros 1; std renamed 11; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a private or protected member 2; this-> added 4;
## src/order_cmd.kpp
- order_cmd.h: #if 1; forward declarations removed 8; includes removed 3; local macro expanded 8; spliced macros 1; std renamed 8;
- order_cmd.cpp: #if 2; C type names written as kpp's: int as i32 10; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 5; C++ names kept to their file written private 8; [[fallthrough]] written as fallthrough 4; __VA_OPT__ of a variadic macro's arguments written out 2; default arguments carried from declarations 6; do/while statement macros written without the wrapper 2; fallthrough added 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 22; labels joined into one label listing their values 27; local macro expanded 3; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 32; std::ranges algorithms renamed 4; trailing break removed 77;
## src/order_func.kpp
- order_func.h: #if 1; forward declarations removed 10; includes removed 2; spliced macros 1; static dropped from a header declaration 15;
## src/order_gui.kpp
- order_gui.cpp: C type names written as kpp's: int as i32 31; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 19; [[fallthrough]] written as fallthrough 1; continuation lines moved to keep their alignment 5; forward declarations removed 2; includes removed 30; labels joined into one label listing their values 2; name macros written out 37; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 22; std::ranges algorithms renamed 1; std::string += written << 10; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 5; trailing break removed 72;
## src/order_type.kpp
- order_type.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 17; appendTo written from the program's {fmt} formatter of its class (`out << this->base()`) 1; explicit removed 1; forward declarations removed 2; implicit added 3; includes removed 4; spliced macros 1; static dropped from a header declaration 3;
## src/os/macosx/crashlog_osx.kpp
- crashlog_osx.cpp: #if 3; C member macros expanded 1; C type names written as kpp's: int as i32 11; C++ names kept to their file written private 4; fmt::format calls written toString(pieces) 1; fmt::print statements written print(pieces) 2; implicit added 1; includes removed 10; includes to imports 5; lines dropped by #if 13; local function-like macro 1; local macro expanded 1; macro constants of a source file written private 1; macro to constant 1; spliced macros written out 2; std renamed 8; this-> added 2; todo 3;
  - TODO 26: #ifdef WITH_UNOFFICIAL_BREAKPAD: WITH_UNOFFICIAL_BREAKPAD defined by no build flag and no converted file it includes, so undefined
  - TODO 34: #if defined(__i386__): __i386__ defined by no build flag and no converted file it includes, so undefined
  - TODO 72: #ifdef WITH_UNOFFICIAL_BREAKPAD: WITH_UNOFFICIAL_BREAKPAD defined by no build flag and no converted file it includes, so undefined
## src/os/macosx/font_osx.kpp
- font_osx.h: #if 1; C type names written as kpp's: int as i32 2; includes removed 2; includes to imports 1; spliced macros 1; std renamed 2; this-> added 2;
- font_osx.cpp: C type names written as kpp's: float as f32 1; C type names written as kpp's: int as i32 9; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 3; __VA_OPT__ of a variadic macro's arguments written out 4; __VA_OPT__ of no variadic arguments dropped 2; argument macro expanded 1; do/while statement macros written without the wrapper 2; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 14; local macro expanded 8; std renamed 44;
## src/os/macosx/macos.kpp
- macos.h: #if 1; C type names written as kpp's: int as i32 3; C type names written as kpp's: uint64_t as u64 1; spliced macros 1; std renamed 9; trait class to its type 2; typename dropped 2;
## src/os/macosx/osx_main.kpp
- osx_main.cpp: C type names written as kpp's: int as i32 4; includes removed 7; includes to imports 2; spliced macros written out 1; std renamed 2;
## src/os/macosx/osx_stdafx.kpp
- osx_stdafx.h: #if 7; #undef removed 9; C type names kept: long 1; C type names kept: unsigned long 1; includes to imports 4; lines dropped by #if 4; spliced macros 10; todo 2;
  - TODO 26: #if !defined(STRGEN) && !defined(SETTINGSGEN) && ((defined(__LP64__) && !defined(POINTER_IS_64BIT)) || (!defined(__LP64__) && defined(POINTER_IS_64BIT))): SETTINGSGEN, STRGEN defined by no build flag and no converted file it includes, so undefined
  - TODO 57: #ifndef NSInteger: NSInteger defined by no build flag and no converted file it includes, so undefined
## src/os/macosx/string_osx.kpp
- string_osx.h: #if 1; C type names written as kpp's: size_t as usize 7; forward declarations removed 4; includes removed 2; spliced macros 1; std renamed 11;
- string_osx.cpp: C type names written as kpp's: int as i32 22; C type names written as kpp's: ptrdiff_t as i64 3; C type names written as kpp's: size_t as usize 15; C++ names kept to their file written private 3; includes removed 10; includes to imports 1; std renamed 38; std::ranges algorithms renamed 1; this-> added 1; unique_ptr<T[]> to UniqueArray 4;
## src/os/macosx/survey_osx.kpp
- survey_osx.cpp: fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 3; fmt::format calls written toString(pieces) 1; includes removed 6; includes to imports 1; std static member renamed 1;
## src/os/unix/library_loader_unix.kpp
- library_loader_unix.cpp: #if 1; includes removed 3; includes to imports 1; lines dropped by #if 17; std renamed 2; todo 1;
  - TODO 19: #if defined(__EMSCRIPTEN__): __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/os/unix/unix.kpp
- unix.cpp: #if 18; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint64_t as u64 2; C++ names kept to their file written private 3; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 2; fmt::print statements written print(pieces) 1; includes removed 8; includes to imports 9; lines dropped by #if 52; local macro expanded 2; macro constants of a source file written private 1; macro to constant 1; macro use rewritten 1; std renamed 27; string macros written out 3; todo 4;
  - TODO 32: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 42: #if defined(OPENBSD) || defined(__NetBSD__) || defined(__FreeBSD__): OPENBSD, __FreeBSD__, __NetBSD__ defined by no build flag and no converted file it includes, so undefined
  - TODO 223: #if defined(__EMSCRIPTEN__): __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 247: #if defined(__GLIBC__): __GLIBC__ defined by no build flag and no converted file it includes, so undefined
## src/osk_gui.kpp
- osk_gui.cpp: C type names written as kpp's: int as i32 9; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 14; __VA_OPT__ of a variadic macro's arguments written out 4; __VA_OPT__ of no variadic arguments dropped 1; fmt::format calls in macro expansions written toString(pieces) 5; includes removed 14; local macro expanded 5; name macros written out 7; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 29; std::string += written << 2; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 2; trailing break removed 9;
## src/palette.kpp
- palette.cpp: C type names written as kpp's: int as i32 15; C type names written as kpp's: uint16_t as u16 9; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint64_t as u64 4; C type names written as kpp's: uint8_t as u8 21; C++ names kept to their file written private 6; default arguments carried from declarations 2; forward declarations removed 1; includes removed 10; local function-like macro 2; local macro expanded 5; std renamed 19; std::ranges algorithms renamed 2;
## src/palette_func.kpp
- palette_func.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint8_t as u8 6; forward declarations removed 8; includes removed 1; spliced macros 1; static dropped from a header declaration 26; std renamed 4;
## src/pathfinder/follow_track.kpp
- follow_track.hpp: #if 1; C type names written as kpp's: int as i32 8; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 1; implicit added 2; includes removed 9; name macros written out 4; spliced macros 1; std renamed 6; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 7; trailing break removed 1;
## src/pathfinder/pathfinder_func.kpp
- pathfinder_func.h: #if 1; includes removed 2; labels joined into one label listing their values 2; spliced macros 1; trailing break removed 3;
## src/pathfinder/pathfinder_type.kpp
- pathfinder_type.h: #if 1; C type names written as kpp's: int as i32 5; implicit added 1; includes removed 1; spliced macros 1; static dropped from a header declaration 5;
## src/pathfinder/water_regions.kpp
- water_regions.h: #if 1; C type names written as kpp's: int as i32 8; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 8; implicit added 1; includes removed 2; spliced macros 1; std renamed 1; this-> added 5;
- water_regions.cpp: C type names written as kpp's: int as i32 26; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 14; __VA_OPT__ of a variadic macro's arguments written out 9; do/while statement macros written without the wrapper 9; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 3; fmt::format calls in macro expansions written toString(pieces) 9; fmt::format calls written toString(pieces) 6; friend declarations kept 1; includes removed 14; local macro expanded 9; std renamed 12; std::ranges algorithms renamed 1; std::string += written << 1;
## src/pathfinder/yapf/nodelist.kpp
- nodelist.hpp: #if 1; C type names written as kpp's: int as i32 6; C type names written as kpp's: size_t as usize 1; includes removed 2; spliced macros 1; std renamed 1; typename dropped 1;
## src/pathfinder/yapf/yapf.kpp
- yapf.h: #if 1; forward declarations removed 8; includes removed 6; spliced macros 1;
- yapf.hpp: #if 1; includes removed 14; spliced macros 1;
## src/pathfinder/yapf/yapf_base.kpp
- yapf_base.hpp: #if 1; C type names written as kpp's: float as f32 3; C type names written as kpp's: int as i32 8; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 3; local macro expanded 1; spliced macros 1; this-> added 10; typename dropped 6;
## src/pathfinder/yapf/yapf_cache.kpp
- yapf_cache.h: #if 1; forward declarations removed 1; includes removed 2; spliced macros 1;
## src/pathfinder/yapf/yapf_common.kpp
- yapf_common.hpp: #if 1; C type names written as kpp's: int as i32 14; includes removed 2; spliced macros 1; std renamed 2; this-> added 6; typename dropped 6;
## src/pathfinder/yapf/yapf_costbase.kpp
- yapf_costbase.hpp: #if 1; includes removed 5; spliced macros 1;
## src/pathfinder/yapf/yapf_costcache.kpp
- yapf_costcache.hpp: #if 1; C type names written as kpp's: int as i32 3; includes removed 3; spliced macros 1; std renamed 2; this-> added 3; typename dropped 8;
## src/pathfinder/yapf/yapf_costrail.kpp
- yapf_costrail.hpp: #if 1; C type names written as kpp's: int as i32 33; includes removed 6; labels joined into one label listing their values 2; spliced macros 1; std renamed 3; this-> added 44; trailing break removed 5; typename dropped 5;
## src/pathfinder/yapf/yapf_destrail.kpp
- yapf_destrail.hpp: #if 1; [[fallthrough]] written as fallthrough 2; includes removed 3; spliced macros 1; this-> added 3; trailing break removed 2; typename dropped 10;
## src/pathfinder/yapf/yapf_node.kpp
- yapf_node.hpp: #if 1; C type names written as kpp's: int as i32 6; includes removed 2; spliced macros 1; std renamed 1;
## src/pathfinder/yapf/yapf_node_rail.kpp
- yapf_node_rail.hpp: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 2; implicit added 2; includes removed 5; spliced macros 1; typename dropped 1;
## src/pathfinder/yapf/yapf_node_road.kpp
- yapf_node_road.hpp: #if 1; includes removed 4; spliced macros 1;
## src/pathfinder/yapf/yapf_node_ship.kpp
- yapf_node_ship.hpp: #if 1; includes removed 2; spliced macros 1;
## src/pathfinder/yapf/yapf_rail.kpp
- yapf_rail.cpp: C type names written as kpp's: int as i32 10; C type names written as kpp's: uint8_t as u8 2; __VA_OPT__ of a variadic macro's arguments written out 4; do/while statement macros written without the wrapper 4; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 4; includes removed 9; local macro expanded 4; std renamed 2; this-> added 40; typename dropped 16;
## src/pathfinder/yapf/yapf_river_builder.kpp
- yapf_river_builder.h: #if 1; forward declarations removed 1; includes removed 1; spliced macros 1;
- yapf_river_builder.cpp: forward declarations removed 1; includes removed 6; std renamed 2; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a polymorphic base 1; this-> added 4;
## src/pathfinder/yapf/yapf_road.kpp
- yapf_road.cpp: C type names written as kpp's: int as i32 20; includes removed 5; std renamed 9; this-> added 22; trailing break removed 3; typename dropped 16;
## src/pathfinder/yapf/yapf_ship.kpp
- yapf_ship.cpp: C type names written as kpp's: int as i32 10; C type names written as kpp's: uint8_t as u8 1; explicit removed 1; includes removed 8; std renamed 11; std::ranges algorithms renamed 3; this-> added 5; typename dropped 12;
## src/pathfinder/yapf/yapf_ship_regions.kpp
- yapf_ship_regions.h: #if 1; forward declarations removed 2; includes removed 2; spliced macros 1; std renamed 1;
- yapf_ship_regions.cpp: C type names written as kpp's: int as i32 14; C++ names kept to their file written private 5; explicit removed 1; forward declarations removed 1; includes removed 6; std renamed 10; std::ranges algorithms renamed 1; this-> added 5; typename dropped 1;
## src/pathfinder/yapf/yapf_type.kpp
- yapf_type.hpp: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls written toString(pieces) 1; includes removed 2; spliced macros 1; static dropped from a header declaration 3; std renamed 3;
## src/pbs.kpp
- pbs.h: #if 1; forward declarations removed 8; includes removed 4; spliced macros 1;
- pbs.cpp: C type names written as kpp's: int as i32 1; C++ names kept to their file written private 2; default arguments carried from declarations 4; includes removed 6; trailing break removed 15;
## src/picker_func.kpp
- picker_func.h: #if 1; forward declarations removed 3; includes removed 1; spliced macros 1;
## src/picker_gui.kpp
- picker_gui.h: #if 1; C type names written as kpp's: int as i32 49; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 4; explicit removed 2; forward declarations removed 3; includes removed 11; name macros written out 2; spliced macros 1; std renamed 49; std::chrono renamed 1; this-> added 4; typename dropped 4;
- picker_gui.cpp: C type names written as kpp's: int as i32 48; C type names written as kpp's: uint16_t as u16 1; C++ names kept to their file written private 13; fmt::format calls written toString(pieces) 1; implicit added 1; includes removed 26; labels joined into one label listing their values 2; name macros written out 13; std renamed 78; std::ranges algorithms renamed 3; this-> added 17; trailing break removed 25;
## src/progress.kpp
- progress.h: #if 1; forward declarations removed 1; spliced macros 1;
- progress.cpp: includes removed 3;
## src/provider_manager.kpp
- provider_manager.h: #if 1; C type names written as kpp's: int as i32 3; spliced macros 1; std renamed 16; std::ranges algorithms renamed 1; typename dropped 1;
## src/querystring_gui.kpp
- querystring_gui.h: #if 1; C type names written as kpp's: int as i32 6; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 2; forward declarations removed 3; implicit added 1; includes removed 2; name macros written out 4; spliced macros 1; std renamed 2;
## src/rail.kpp
- rail.h: #if 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 10; forward declarations removed 14; includes removed 12; spliced macros 1; std renamed 8;
- rail.cpp: C type names written as kpp's: size_t as usize 1; default arguments carried from declarations 2; includes removed 9; std renamed 4; std::ranges algorithms renamed 2; trailing break removed 4;
## src/rail_cmd.kpp
- rail_cmd.h: #if 1; forward declarations removed 14; includes removed 5; local macro expanded 10; spliced macros 1; std renamed 10;
- rail_cmd.cpp: C type names written as kpp's: int as i32 43; C type names written as kpp's: int8_t as i8 3; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 20; C++ names kept to their file written private 48; [[fallthrough]] written as fallthrough 7; fallthrough added 4; fallthrough moved out of the block ending its case 1; file-local aliases renamed 2; includes removed 29; labels joined into one label listing their values 5; name macros written out 1; std renamed 33; std::ranges algorithms renamed 1; trailing break removed 132;
## src/rail_gui.kpp
- rail_gui.h: #if 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 6; includes removed 2; spliced macros 1;
- rail_gui.cpp: C type names written as kpp's: int as i32 66; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 40; [[fallthrough]] written as fallthrough 1; default arguments carried from declarations 3; fallthrough added 1; fallthrough moved out of the block ending its case 1; forward declarations removed 5; includes removed 41; labels joined into one label listing their values 37; name macros written out 28; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 5; std renamed 48; std::ranges algorithms renamed 4; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a polymorphic base 1; structs written as classes (design.md "struct and class"): a virtual function 4; this-> added 4; trailing break removed 45;
## src/rail_map.kpp
- rail_map.h: #if 1; C type names written as kpp's: uint8_t as u8 11; forward declarations removed 1; includes removed 7; name macros written out 5; spliced macros 1; static dropped from a header declaration 5;
## src/rail_type.kpp
- rail_type.h: #if 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; includes removed 2; spliced macros 1; static dropped from a header declaration 5;
## src/random_access_file.kpp
- random_access_file.cpp: C type names kept: long 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 10; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 3; __VA_OPT__ of a variadic macro's arguments written out 3; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 7; local macro expanded 3; std renamed 8;
## src/random_access_file_type.kpp
- random_access_file_type.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 9; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; includes removed 1; spliced macros 1; std renamed 6;
## src/rev.kpp
- rev.h: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 1; spliced macros 1; std renamed 5;
- rev.cpp: C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; includes removed 4; std renamed 5;
## src/road.kpp
- road.h: #if 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 4; forward declarations removed 6; includes removed 9; spliced macros 1; std renamed 2;
- road.cpp: C type names written as kpp's: size_t as usize 1; C++ names kept to their file written private 1; default arguments carried from declarations 2; includes removed 13; labels joined into one label listing their values 3; std renamed 6; std::ranges algorithms renamed 2; trailing break removed 5;
## src/road_cmd.kpp
- road_cmd.h: #if 1; forward declarations removed 9; includes removed 6; local macro expanded 5; spliced macros 1; std renamed 6;
- road_cmd.cpp: C type names written as kpp's: int as i32 23; C type names written as kpp's: int8_t as i8 10; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 32; default arguments carried from declarations 2; fallthrough added after a label sharing the next one's statements 4; forward declarations removed 1; includes removed 40; labels joined into one label listing their values 3; labels not joined: a default 4; local macro expanded 2; std renamed 44; std::ranges algorithms renamed 1; trailing break removed 57;
## src/road_func.kpp
- road_func.h: #if 1; C type names written as kpp's: uint32_t as u32 2; forward declarations removed 15; includes removed 4; spliced macros 1;
## src/road_gui.kpp
- road_gui.h: #if 1; forward declarations removed 6; includes removed 4; spliced macros 1;
- road_gui.cpp: C type names written as kpp's: int as i32 50; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 42; [[fallthrough]] written as fallthrough 1; continuation lines moved to keep their alignment 6; default arguments carried from declarations 2; fallthrough added 1; fallthrough moved out of the block ending its case 1; forward declarations removed 3; implicit added 1; includes removed 40; labels joined into one label listing their values 28; name macros written out 21; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 10; std renamed 28; std::ranges algorithms renamed 3; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a polymorphic base 1; structs written as classes (design.md "struct and class"): a virtual function 3; this-> added 2; trailing break removed 46;
## src/road_internal.kpp
- road_internal.h: #if 1; forward declarations removed 3; includes removed 2; spliced macros 1;
## src/road_map.kpp
- road_map.h: #if 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 2; includes removed 6; labels joined into one label listing their values 1; name macros written out 5; spliced macros 1; static dropped from a header declaration 5; trailing break removed 2;
- road_map.cpp: default arguments carried from declarations 1; fallthrough added 1; fallthrough added after a label sharing the next one's statements 1; includes removed 4; labels not joined: a default 1;
## src/road_type.kpp
- road_type.h: #if 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 7; includes removed 2; spliced macros 1; static dropped from a header declaration 10;
## src/roadstop.kpp
- roadstop.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint16_t as u16 1; C++ names kept to their file written private 1; includes removed 8; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 1;
## src/roadstop_base.kpp
- roadstop_base.h: #if 1; C type names written as kpp's: int as i32 3; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 2; friend declarations kept 1; implicit added 1; includes removed 3; spliced macros 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a private or protected member 2; trailing break removed 4;
## src/roadveh.kpp
- roadveh.h: #if 1; C type names written as kpp's: int as i32 5; C type names written as kpp's: uint16_t as u16 9; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 10; forward declarations removed 3; friend declarations kept 1; implicit added 1; includes removed 7; name macros written out 1; spliced macros 1; static dropped from a header declaration 10; std renamed 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/roadveh_cmd.kpp
- roadveh_cmd.h: #if 1; forward declarations removed 5; includes removed 3; local macro expanded 1; spliced macros 1; std renamed 1;
- roadveh_cmd.cpp: C type names written as kpp's: int as i32 39; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 25; __VA_OPT__ of no variadic arguments dropped 1; default arguments carried from declarations 1; fallthrough added 3; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 36; local macro expanded 4; name macros written out 4; std renamed 6; trailing break removed 12;
## src/roadveh_gui.kpp
- roadveh_gui.cpp: C type names written as kpp's: int as i32 7; default arguments carried from declarations 1; includes removed 10; name macros written out 18; std renamed 6; std::string += written << 1;
## src/safeguards.kpp
- safeguards.h: #if 10; lines dropped by #if 5; spliced macros 46; std renamed 4; todo 6;
  - TODO 20: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 57: #ifndef __HAIKU__: __HAIKU__ defined by no build flag and no converted file it includes, so undefined
  - TODO 96: #ifdef min: min defined by no build flag and no converted file it includes, so undefined
  - TODO 101: #ifdef max: max defined by no build flag and no converted file it includes, so undefined
  - TODO 106: #ifdef abs: abs defined by no build flag and no converted file it includes, so undefined
  - TODO 110: #if defined(NETWORK_CORE_OS_ABSTRACTION_H) && defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/saveload/afterload.kpp
- afterload.cpp: #if 1; C type names written as kpp's: int as i32 15; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 15; C++ names kept to their file written private 18; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 2; calls of the program's {fmt} format functions written with pieces 2; do/while statement macros written without the wrapper 3; fallthrough added 4; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 3; fmt::format calls in macro expansions written toString(pieces) 3; forward declarations removed 2; includes removed 59; includes to imports 1; labels joined into one label listing their values 10; local macro expanded 3; spliced macros written out 3; std renamed 20; std::ranges algorithms renamed 1; std::string += written << 3; trailing break removed 118;
## src/saveload/ai_sl.kpp
- ai_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 7; C++ names kept to their file written private 9; __VA_OPT__ of a variadic macro's arguments written out 4; __VA_OPT__ of no variadic arguments dropped 6; do/while statement macros written without the wrapper 10; fmt::format calls in macro expansions written toString(pieces) 10; includes removed 11; local macro expanded 17; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 15; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/airport_sl.kpp
- airport_sl.cpp: C++ names kept to their file written private 3; includes removed 4; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a polymorphic base 2;
## src/saveload/animated_tile_sl.kpp
- animated_tile_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 2; C++ names kept to their file written private 3; includes removed 6; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 3; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/autoreplace_sl.kpp
- autoreplace_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 6; C++ names kept to their file written private 2; includes removed 6; local macro expanded 6; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 7; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/cargomonitor_sl.kpp
- cargomonitor_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 2; C++ names kept to their file written private 5; includes removed 5; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 4; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/saveload/cargopacket_sl.kpp
- cargopacket_sl.cpp: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 13; C++ names kept to their file written private 2; includes removed 6; local macro expanded 13; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 14; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/cheat_sl.kpp
- cheat_sl.cpp: C type names written as kpp's: size_t as usize 19; C++ names kept to their file written private 3; includes removed 6; local macro expanded 18; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 22; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/company_sl.kpp
- company_sl.cpp: C type names written as kpp's: int as i32 5; C type names written as kpp's: size_t as usize 71; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 4; [[fallthrough]] written as fallthrough 1; includes removed 14; labels joined into one label listing their values 4; local macro expanded 67; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 94; std::ranges algorithms renamed 3; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 14;
## src/saveload/compat/ai_sl_compat.kpp
- ai_sl_compat.h: #if 1; includes removed 1; local macro expanded 4; spliced macros 1;
## src/saveload/compat/animated_tile_sl_compat.kpp
- animated_tile_sl_compat.h: #if 1; includes removed 1; local macro expanded 1; spliced macros 1;
## src/saveload/compat/autoreplace_sl_compat.kpp
- autoreplace_sl_compat.h: #if 1; includes removed 1; local macro expanded 5; spliced macros 1;
## src/saveload/compat/cargomonitor_sl_compat.kpp
- cargomonitor_sl_compat.h: #if 1; includes removed 1; local macro expanded 2; spliced macros 1;
## src/saveload/compat/cargopacket_sl_compat.kpp
- cargopacket_sl_compat.h: #if 1; includes removed 1; local macro expanded 9; spliced macros 1;
## src/saveload/compat/cheat_sl_compat.kpp
- cheat_sl_compat.h: #if 1; includes removed 1; local macro expanded 22; spliced macros 1;
## src/saveload/compat/company_sl_compat.kpp
- company_sl_compat.h: #if 1; includes removed 1; local macro expanded 85; spliced macros 1;
## src/saveload/compat/depot_sl_compat.kpp
- depot_sl_compat.h: #if 1; includes removed 1; local macro expanded 6; spliced macros 1;
## src/saveload/compat/economy_sl_compat.kpp
- economy_sl_compat.h: #if 1; includes removed 1; local macro expanded 15; spliced macros 1;
## src/saveload/compat/engine_sl_compat.kpp
- engine_sl_compat.h: #if 1; includes removed 1; local macro expanded 25; spliced macros 1;
## src/saveload/compat/game_sl_compat.kpp
- game_sl_compat.h: #if 1; includes removed 1; local macro expanded 8; spliced macros 1;
## src/saveload/compat/gamelog_sl_compat.kpp
- gamelog_sl_compat.h: #if 1; includes removed 1; local macro expanded 38; spliced macros 1;
## src/saveload/compat/goal_sl_compat.kpp
- goal_sl_compat.h: #if 1; includes removed 1; local macro expanded 6; spliced macros 1;
## src/saveload/compat/group_sl_compat.kpp
- group_sl_compat.h: #if 1; includes removed 1; local macro expanded 9; spliced macros 1;
## src/saveload/compat/industry_sl_compat.kpp
- industry_sl_compat.h: #if 1; includes removed 1; local macro expanded 54; spliced macros 1;
## src/saveload/compat/labelmaps_sl_compat.kpp
- labelmaps_sl_compat.h: #if 1; includes removed 1; local macro expanded 1; spliced macros 1;
## src/saveload/compat/linkgraph_sl_compat.kpp
- linkgraph_sl_compat.h: #if 1; includes removed 1; local macro expanded 31; spliced macros 1;
## src/saveload/compat/map_sl_compat.kpp
- map_sl_compat.h: #if 1; includes removed 1; local macro expanded 2; spliced macros 1;
## src/saveload/compat/misc_sl_compat.kpp
- misc_sl_compat.h: #if 1; includes removed 1; local macro expanded 41; spliced macros 1;
## src/saveload/compat/newgrf_sl_compat.kpp
- newgrf_sl_compat.h: #if 1; includes removed 1; local macro expanded 10; spliced macros 1;
## src/saveload/compat/object_sl_compat.kpp
- object_sl_compat.h: #if 1; includes removed 1; local macro expanded 8; spliced macros 1;
## src/saveload/compat/order_sl_compat.kpp
- order_sl_compat.h: #if 1; includes removed 1; local macro expanded 25; spliced macros 1;
## src/saveload/compat/settings_sl_compat.kpp
- settings_sl_compat.h: #if 1; includes removed 1; local macro expanded 227; spliced macros 1;
## src/saveload/compat/signs_sl_compat.kpp
- signs_sl_compat.h: #if 1; includes removed 1; local macro expanded 5; spliced macros 1;
## src/saveload/compat/station_sl_compat.kpp
- station_sl_compat.h: #if 1; includes removed 1; local macro expanded 125; spliced macros 1;
## src/saveload/compat/storage_sl_compat.kpp
- storage_sl_compat.h: #if 1; includes removed 1; local macro expanded 2; spliced macros 1;
## src/saveload/compat/story_sl_compat.kpp
- story_sl_compat.h: #if 1; includes removed 1; local macro expanded 9; spliced macros 1;
## src/saveload/compat/subsidy_sl_compat.kpp
- subsidy_sl_compat.h: #if 1; includes removed 1; local macro expanded 7; spliced macros 1;
## src/saveload/compat/town_sl_compat.kpp
- town_sl_compat.h: #if 1; includes removed 1; local macro expanded 56; spliced macros 1;
## src/saveload/compat/vehicle_sl_compat.kpp
- vehicle_sl_compat.h: #if 1; includes removed 1; local macro expanded 160; spliced macros 1;
## src/saveload/depot_sl.kpp
- depot_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 9; C++ names kept to their file written private 4; includes removed 6; local macro expanded 7; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 8; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/economy_sl.kpp
- economy_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 18; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint64_t as u64 2; C++ names kept to their file written private 7; includes removed 8; local macro expanded 14; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 16; struct bases written public (structs written as classes) 4; structs written as classes (design.md "struct and class"): a virtual function 4;
## src/saveload/engine_sl.kpp
- engine_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 25; C type names written as kpp's: uint16_t as u16 1; C++ names kept to their file written private 7; default arguments carried from declarations 2; includes removed 7; local macro expanded 24; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 40; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a virtual function 3;
## src/saveload/game_sl.kpp
- game_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 6; C type names written as kpp's: uint32_t as u32 4; C++ names kept to their file written private 11; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 4; do/while statement macros written without the wrapper 6; fmt::format calls in macro expansions written toString(pieces) 6; includes removed 11; local macro expanded 12; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 17; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/saveload/gamelog_sl.kpp
- gamelog_sl.cpp: C type names written as kpp's: size_t as usize 32; C++ names kept to their file written private 5; fallthrough added after a label sharing the next one's statements 1; includes removed 8; labels joined into one label listing their values 1; labels not joined: a default 1; local macro expanded 28; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 50; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 2;
## src/saveload/goal_sl.kpp
- goal_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 6; C++ names kept to their file written private 3; includes removed 5; local macro expanded 6; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 7; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/group_sl.kpp
- group_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 13; C++ names kept to their file written private 3; includes removed 7; local macro expanded 13; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 16; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/industry_sl.kpp
- industry_sl.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: size_t as usize 67; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 10; includes removed 7; local macro expanded 63; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 92; struct bases written public (structs written as classes) 5; structs written as classes (design.md "struct and class"): a polymorphic base 2; structs written as classes (design.md "struct and class"): a virtual function 3; this-> added 2;
## src/saveload/labelmaps_sl.kpp
- labelmaps_sl.cpp: C type names written as kpp's: size_t as usize 3; C++ names kept to their file written private 3; includes removed 9; local macro expanded 3; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 7; std::ranges algorithms renamed 2; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/saveload/league_sl.kpp
- league_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 11; C++ names kept to their file written private 5; includes removed 4; local macro expanded 11; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 13; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/saveload/linkgraph_sl.kpp
- linkgraph_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 23; C type names written as kpp's: uint16_t as u16 4; C++ names kept to their file written private 7; file-local aliases renamed 19; includes removed 11; local macro expanded 19; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 28; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a virtual function 3; trait class to its value 1;
## src/saveload/map_sl.kpp
- map_sl.cpp: C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 17; C++ names kept to their file written private 16; includes removed 8; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 25; struct bases written public (structs written as classes) 11; structs written as classes (design.md "struct and class"): a virtual function 11;
## src/saveload/misc_sl.kpp
- misc_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 32; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 6; includes removed 16; local macro expanded 31; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 35; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/saveload/newgrf_sl.kpp
- newgrf_sl.h: #if 1; includes removed 2; spliced macros 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
- newgrf_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 14; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 3; includes removed 7; local macro expanded 12; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 36; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/object_sl.kpp
- object_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 8; C++ names kept to their file written private 4; includes removed 8; local macro expanded 8; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 9; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a polymorphic base 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/oldloader.kpp
- oldloader.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 4; forward declarations removed 4; local function-like macro 8; local macro expanded 1; spliced macros 1; static dropped from a header declaration 2; std renamed 3;
- oldloader.cpp: C type names kept: long 1; C type names written as kpp's: int as i32 5; C type names written as kpp's: int16_t as i16 3; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: int8_t as i8 4; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint64_t as u64 3; C type names written as kpp's: uint8_t as u8 8; C++ names kept to their file written private 10; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 3; do/while statement macros written without the wrapper 5; fallthrough added 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls in macro expansions written toString(pieces) 5; includes removed 10; local macro expanded 7; std renamed 22; trailing break removed 20;
## src/saveload/oldloader_sl.kpp
- oldloader_sl.cpp: C type names written as kpp's: int as i32 24; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 37; C type names written as kpp's: uint16_t as u16 13; C type names written as kpp's: uint32_t as u32 8; C type names written as kpp's: uint8_t as u8 13; C++ names kept to their file written private 75; __VA_OPT__ of a variadic macro's arguments written out 6; __VA_OPT__ of no variadic arguments dropped 14; comment between labels joined into one moved above the label 1; do/while statement macros written without the wrapper 20; fallthrough added 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 20; includes removed 31; labels joined into one label listing their values 12; local macro expanded 430; std renamed 202; trailing break removed 72; typename dropped 1; unique_ptr<T[]> to UniqueArray 1;
## src/saveload/order_sl.kpp
- order_sl.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: size_t as usize 38; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 5; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 2; includes removed 9; labels joined into one label listing their values 2; local macro expanded 35; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 41; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a virtual function 3; trailing break removed 1;
## src/saveload/randomizer_sl.kpp
- randomizer_sl.cpp: C type names written as kpp's: size_t as usize 2; C++ names kept to their file written private 3; includes removed 5; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 2; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/saveload.kpp
- saveload.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: size_t as usize 11; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 10; comment between labels joined into one moved above the label 1; forward declarations removed 20; implicit added 2; includes removed 7; labels joined into one label listing their values 8; local function-like macro 4; spliced macros 1; static dropped from a header declaration 2; std renamed 95; structs written as classes (design.md "struct and class"): a virtual function 1; typename dropped 14;
- saveload.cpp: #if 11; C type names kept: long 1; C type names written as kpp's: int as i32 15; C type names written as kpp's: int16_t as i16 7; C type names written as kpp's: int32_t as i32 7; C type names written as kpp's: int64_t as i64 13; C type names written as kpp's: int8_t as i8 7; C type names written as kpp's: size_t as usize 75; C type names written as kpp's: uint16_t as u16 10; C type names written as kpp's: uint32_t as u32 21; C type names written as kpp's: uint64_t as u64 14; C type names written as kpp's: uint8_t as u8 68; C++ names kept to their file written private 70; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of a variadic macro's arguments written out 14; __VA_OPT__ of no variadic arguments dropped 4; allocator arguments dropped 1; calls of the program's {fmt} format functions written with pieces 4; comment between labels joined into one moved above the label 1; default arguments carried from declarations 2; do/while statement macros written without the wrapper 18; fallthrough added 13; fallthrough added after a label sharing the next one's statements 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 4; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls in macro expansions written toString(pieces) 18; fmt::format calls written toString(pieces) 1; forward declarations removed 3; implicit added 7; includes removed 35; includes to imports 2; labels joined into one label listing their values 42; labels not joined: a default 2; lines dropped by #if 90; local macro expanded 19; macro use rewritten 1; std renamed 166; std::ranges algorithms renamed 2; struct bases written public (structs written as classes) 8; structs written as classes (design.md "struct and class"): a virtual function 8; this-> added 3; todo 5; trailing break removed 109; unique_ptr<T[]> to UniqueArray 2;
  - TODO 56: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 60: #ifdef WITH_LZO: WITH_LZO defined by no build flag and no converted file it includes, so undefined
  - TODO 2474: #ifdef WITH_LZO: WITH_LZO defined by no build flag and no converted file it includes, so undefined
  - TODO 2861: #if defined(WITH_LZO): WITH_LZO defined by no build flag and no converted file it includes, so undefined
  - TODO 3000: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/saveload/saveload_error.kpp
- saveload_error.hpp: #if 1; forward declarations removed 2; includes removed 2; spliced macros 1; std renamed 3; {fmt} format functions of the program taking a Text 1;
## src/saveload/saveload_filter.kpp
- saveload_filter.h: #if 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint8_t as u8 3; implicit added 2; spliced macros 1; std renamed 14; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/saveload/saveload_func.kpp
- saveload_func.h: #if 1; forward declarations removed 11; includes removed 3; spliced macros 1; std renamed 6;
## src/saveload/saveload_internal.kpp
- saveload_internal.h: #if 1; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: uint32_t as u32 1; forward declarations removed 27; includes removed 5; spliced macros 1; std renamed 1;
## src/saveload/saveload_oldpool.kpp
- saveload_oldpool.h: #if 1; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint32_t as u32 2; spliced macros 1; std renamed 5; this-> added 1;
## src/saveload/saveload_type.kpp
- saveload_type.h: #if 1; C type names written as kpp's: uint8_t as u8 1; spliced macros 1; std renamed 1;
## src/saveload/settings_sl.kpp
- settings_sl.cpp: C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: size_t as usize 1; C++ names kept to their file written private 6; includes removed 10; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 5; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/saveload/signs_sl.kpp
- signs_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 10; C++ names kept to their file written private 3; includes removed 6; local macro expanded 10; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 11; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/station_sl.kpp
- station_sl.cpp: C type names written as kpp's: int as i32 3; C type names written as kpp's: size_t as usize 136; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 16; const keys of map entries dropped 2; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 2; includes removed 14; local macro expanded 128; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 170; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a virtual function 3;
## src/saveload/storage_sl.kpp
- storage_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 3; C++ names kept to their file written private 3; includes removed 5; local macro expanded 3; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 4; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/story_sl.kpp
- story_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 13; C type names written as kpp's: uint32_t as u32 2; C++ names kept to their file written private 5; includes removed 5; local macro expanded 13; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 15; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2;
## src/saveload/strings_sl.kpp
- strings_sl.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 4; includes removed 8; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 8; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 9; unique_ptr<T[]> to UniqueArray 2;
## src/saveload/subsidy_sl.kpp
- subsidy_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 10; C++ names kept to their file written private 3; includes removed 5; local macro expanded 10; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 11; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/town_sl.kpp
- town_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 75; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 5; C++ names kept to their file written private 6; includes removed 10; local macro expanded 68; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 75; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a polymorphic base 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/vehicle_sl.kpp
- vehicle_sl.cpp: C type names written as kpp's: int as i32 8; C type names written as kpp's: size_t as usize 183; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 10; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fallthrough added after a label sharing the next one's statements 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 1; forward declarations removed 2; includes removed 19; labels joined into one label listing their values 5; labels not joined: a default 1; local macro expanded 181; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 203; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 20;
## src/saveload/water_regions_sl.kpp
- water_regions_sl.cpp: C++ names kept to their file written private 2; forward declarations removed 1; includes removed 3; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/saveload/waypoint_sl.kpp
- waypoint_sl.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 14; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 5; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 11; local macro expanded 16; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 18; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/screensaver.kpp
- screensaver.h: #if 1; forward declarations removed 2; spliced macros 1;
- screensaver.cpp: C type names written as kpp's: int as i32 1; C++ names kept to their file written private 4; includes removed 12; std renamed 2;
## src/screenshot.kpp
- screenshot.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 5; spliced macros 1; std renamed 5;
- screenshot.cpp: C type names written as kpp's: int as i32 11; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 11; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 15; calls of the program's {fmt} format functions written with pieces 2; default arguments carried from declarations 2; fmt::format calls written toString(pieces) 1; includes removed 23; labels joined into one label listing their values 2; local macro expanded 1; std renamed 20; std::ranges algorithms renamed 1; trailing break removed 9;
## src/screenshot_bmp.kpp
- screenshot_bmp.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint8_t as u8 4; includes removed 6; std renamed 7; trailing break removed 2;
## src/screenshot_gui.kpp
- screenshot_gui.h: #if 1; forward declarations removed 2; spliced macros 1;
- screenshot_gui.cpp: C type names written as kpp's: int as i32 1; C++ names kept to their file written private 2; implicit added 1; includes removed 8; name macros written out 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 6;
## src/screenshot_pcx.kpp
- screenshot_pcx.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 13; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 7; local macro expanded 1; std renamed 4;
## src/screenshot_png.kpp
- screenshot_png.cpp: #if 2; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 1; __VA_OPT__ of a variadic macro's arguments written out 2; calls of the program's {fmt} format functions written with pieces 4; do/while statement macros written without the wrapper 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 8; fmt::format calls in macro expansions written toString(pieces) 2; fmt::join(range, separator) written std::join(range, separator) 1; includes removed 11; includes to imports 1; local macro expanded 2; std renamed 9; std::string += written << 2;
## src/screenshot_type.kpp
- screenshot_type.h: #if 1; C type names written as kpp's: int as i32 2; includes removed 2; spliced macros 1; std renamed 4;
## src/script/api/ai/ai_accounting.sq.kpp
- ai_accounting.sq.hpp: includes removed 2;
## src/script/api/ai/ai_airport.sq.kpp
- ai_airport.sq.hpp: includes removed 2;
## src/script/api/ai/ai_base.sq.kpp
- ai_base.sq.hpp: includes removed 2;
## src/script/api/ai/ai_basestation.sq.kpp
- ai_basestation.sq.hpp: includes removed 2;
## src/script/api/ai/ai_bridge.sq.kpp
- ai_bridge.sq.hpp: includes removed 2;
## src/script/api/ai/ai_bridgelist.sq.kpp
- ai_bridgelist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_cargo.sq.kpp
- ai_cargo.sq.hpp: includes removed 2;
## src/script/api/ai/ai_cargolist.sq.kpp
- ai_cargolist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_company.sq.kpp
- ai_company.sq.hpp: includes removed 2;
## src/script/api/ai/ai_controller.sq.kpp
- ai_controller.sq.hpp: includes removed 1;
## src/script/api/ai/ai_date.sq.kpp
- ai_date.sq.hpp: includes removed 2;
## src/script/api/ai/ai_depot.sq.kpp
- ai_depot.sq.hpp: includes removed 2;
## src/script/api/ai/ai_depotlist.sq.kpp
- ai_depotlist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_engine.sq.kpp
- ai_engine.sq.hpp: includes removed 2;
## src/script/api/ai/ai_enginelist.sq.kpp
- ai_enginelist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_error.sq.kpp
- ai_error.sq.hpp: includes removed 2;
## src/script/api/ai/ai_event.sq.kpp
- ai_event.sq.hpp: includes removed 2;
## src/script/api/ai/ai_event_types.sq.kpp
- ai_event_types.sq.hpp: includes removed 2;
## src/script/api/ai/ai_execmode.sq.kpp
- ai_execmode.sq.hpp: includes removed 2;
## src/script/api/ai/ai_gamesettings.sq.kpp
- ai_gamesettings.sq.hpp: includes removed 2;
## src/script/api/ai/ai_group.sq.kpp
- ai_group.sq.hpp: includes removed 2;
## src/script/api/ai/ai_grouplist.sq.kpp
- ai_grouplist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_includes.kpp
- ai_includes.hpp: includes removed 57;
## src/script/api/ai/ai_industry.sq.kpp
- ai_industry.sq.hpp: includes removed 2;
## src/script/api/ai/ai_industrylist.sq.kpp
- ai_industrylist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_industrytype.sq.kpp
- ai_industrytype.sq.hpp: includes removed 2;
## src/script/api/ai/ai_industrytypelist.sq.kpp
- ai_industrytypelist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_infrastructure.sq.kpp
- ai_infrastructure.sq.hpp: includes removed 2;
## src/script/api/ai/ai_list.sq.kpp
- ai_list.sq.hpp: includes removed 2;
## src/script/api/ai/ai_log.sq.kpp
- ai_log.sq.hpp: includes removed 2;
## src/script/api/ai/ai_map.sq.kpp
- ai_map.sq.hpp: includes removed 2;
## src/script/api/ai/ai_marine.sq.kpp
- ai_marine.sq.hpp: includes removed 2;
## src/script/api/ai/ai_newgrf.sq.kpp
- ai_newgrf.sq.hpp: includes removed 2;
## src/script/api/ai/ai_objecttype.sq.kpp
- ai_objecttype.sq.hpp: includes removed 2;
## src/script/api/ai/ai_objecttypelist.sq.kpp
- ai_objecttypelist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_order.sq.kpp
- ai_order.sq.hpp: includes removed 2;
## src/script/api/ai/ai_priorityqueue.sq.kpp
- ai_priorityqueue.sq.hpp: includes removed 2;
## src/script/api/ai/ai_rail.sq.kpp
- ai_rail.sq.hpp: includes removed 2;
## src/script/api/ai/ai_railtypelist.sq.kpp
- ai_railtypelist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_road.sq.kpp
- ai_road.sq.hpp: includes removed 2;
## src/script/api/ai/ai_roadtypelist.sq.kpp
- ai_roadtypelist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_sign.sq.kpp
- ai_sign.sq.hpp: includes removed 2;
## src/script/api/ai/ai_signlist.sq.kpp
- ai_signlist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_station.sq.kpp
- ai_station.sq.hpp: includes removed 2;
## src/script/api/ai/ai_stationlist.sq.kpp
- ai_stationlist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_subsidy.sq.kpp
- ai_subsidy.sq.hpp: includes removed 2;
## src/script/api/ai/ai_subsidylist.sq.kpp
- ai_subsidylist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_testmode.sq.kpp
- ai_testmode.sq.hpp: includes removed 2;
## src/script/api/ai/ai_tile.sq.kpp
- ai_tile.sq.hpp: includes removed 2;
## src/script/api/ai/ai_tilelist.sq.kpp
- ai_tilelist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_town.sq.kpp
- ai_town.sq.hpp: includes removed 2;
## src/script/api/ai/ai_townlist.sq.kpp
- ai_townlist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_tunnel.sq.kpp
- ai_tunnel.sq.hpp: includes removed 2;
## src/script/api/ai/ai_vehicle.sq.kpp
- ai_vehicle.sq.hpp: includes removed 2;
## src/script/api/ai/ai_vehiclelist.sq.kpp
- ai_vehiclelist.sq.hpp: includes removed 2;
## src/script/api/ai/ai_waypoint.sq.kpp
- ai_waypoint.sq.hpp: includes removed 2;
## src/script/api/ai/ai_waypointlist.sq.kpp
- ai_waypointlist.sq.hpp: includes removed 2;
## src/script/api/game/game_accounting.sq.kpp
- game_accounting.sq.hpp: includes removed 2;
## src/script/api/game/game_admin.sq.kpp
- game_admin.sq.hpp: includes removed 2;
## src/script/api/game/game_airport.sq.kpp
- game_airport.sq.hpp: includes removed 2;
## src/script/api/game/game_asyncmode.sq.kpp
- game_asyncmode.sq.hpp: includes removed 2;
## src/script/api/game/game_base.sq.kpp
- game_base.sq.hpp: includes removed 2;
## src/script/api/game/game_basestation.sq.kpp
- game_basestation.sq.hpp: includes removed 2;
## src/script/api/game/game_bridge.sq.kpp
- game_bridge.sq.hpp: includes removed 2;
## src/script/api/game/game_bridgelist.sq.kpp
- game_bridgelist.sq.hpp: includes removed 2;
## src/script/api/game/game_cargo.sq.kpp
- game_cargo.sq.hpp: includes removed 2;
## src/script/api/game/game_cargolist.sq.kpp
- game_cargolist.sq.hpp: includes removed 2;
## src/script/api/game/game_cargomonitor.sq.kpp
- game_cargomonitor.sq.hpp: includes removed 2;
## src/script/api/game/game_client.sq.kpp
- game_client.sq.hpp: includes removed 2;
## src/script/api/game/game_clientlist.sq.kpp
- game_clientlist.sq.hpp: includes removed 2;
## src/script/api/game/game_company.sq.kpp
- game_company.sq.hpp: includes removed 2;
## src/script/api/game/game_companymode.sq.kpp
- game_companymode.sq.hpp: includes removed 2;
## src/script/api/game/game_controller.sq.kpp
- game_controller.sq.hpp: includes removed 1;
## src/script/api/game/game_date.sq.kpp
- game_date.sq.hpp: includes removed 2;
## src/script/api/game/game_depot.sq.kpp
- game_depot.sq.hpp: includes removed 2;
## src/script/api/game/game_depotlist.sq.kpp
- game_depotlist.sq.hpp: includes removed 2;
## src/script/api/game/game_engine.sq.kpp
- game_engine.sq.hpp: includes removed 2;
## src/script/api/game/game_enginelist.sq.kpp
- game_enginelist.sq.hpp: includes removed 2;
## src/script/api/game/game_error.sq.kpp
- game_error.sq.hpp: includes removed 2;
## src/script/api/game/game_event.sq.kpp
- game_event.sq.hpp: includes removed 2;
## src/script/api/game/game_event_types.sq.kpp
- game_event_types.sq.hpp: includes removed 2;
## src/script/api/game/game_execmode.sq.kpp
- game_execmode.sq.hpp: includes removed 2;
## src/script/api/game/game_game.sq.kpp
- game_game.sq.hpp: includes removed 2;
## src/script/api/game/game_gamesettings.sq.kpp
- game_gamesettings.sq.hpp: includes removed 2;
## src/script/api/game/game_goal.sq.kpp
- game_goal.sq.hpp: includes removed 2;
## src/script/api/game/game_group.sq.kpp
- game_group.sq.hpp: includes removed 2;
## src/script/api/game/game_grouplist.sq.kpp
- game_grouplist.sq.hpp: includes removed 2;
## src/script/api/game/game_includes.kpp
- game_includes.hpp: includes removed 73;
## src/script/api/game/game_industry.sq.kpp
- game_industry.sq.hpp: includes removed 2;
## src/script/api/game/game_industrylist.sq.kpp
- game_industrylist.sq.hpp: includes removed 2;
## src/script/api/game/game_industrytype.sq.kpp
- game_industrytype.sq.hpp: includes removed 2;
## src/script/api/game/game_industrytypelist.sq.kpp
- game_industrytypelist.sq.hpp: includes removed 2;
## src/script/api/game/game_infrastructure.sq.kpp
- game_infrastructure.sq.hpp: includes removed 2;
## src/script/api/game/game_league.sq.kpp
- game_league.sq.hpp: includes removed 2;
## src/script/api/game/game_list.sq.kpp
- game_list.sq.hpp: includes removed 2;
## src/script/api/game/game_log.sq.kpp
- game_log.sq.hpp: includes removed 2;
## src/script/api/game/game_map.sq.kpp
- game_map.sq.hpp: includes removed 2;
## src/script/api/game/game_marine.sq.kpp
- game_marine.sq.hpp: includes removed 2;
## src/script/api/game/game_newgrf.sq.kpp
- game_newgrf.sq.hpp: includes removed 2;
## src/script/api/game/game_news.sq.kpp
- game_news.sq.hpp: includes removed 2;
## src/script/api/game/game_objecttype.sq.kpp
- game_objecttype.sq.hpp: includes removed 2;
## src/script/api/game/game_objecttypelist.sq.kpp
- game_objecttypelist.sq.hpp: includes removed 2;
## src/script/api/game/game_order.sq.kpp
- game_order.sq.hpp: includes removed 2;
## src/script/api/game/game_priorityqueue.sq.kpp
- game_priorityqueue.sq.hpp: includes removed 2;
## src/script/api/game/game_rail.sq.kpp
- game_rail.sq.hpp: includes removed 2;
## src/script/api/game/game_railtypelist.sq.kpp
- game_railtypelist.sq.hpp: includes removed 2;
## src/script/api/game/game_road.sq.kpp
- game_road.sq.hpp: includes removed 2;
## src/script/api/game/game_roadtypelist.sq.kpp
- game_roadtypelist.sq.hpp: includes removed 2;
## src/script/api/game/game_sign.sq.kpp
- game_sign.sq.hpp: includes removed 2;
## src/script/api/game/game_signlist.sq.kpp
- game_signlist.sq.hpp: includes removed 2;
## src/script/api/game/game_station.sq.kpp
- game_station.sq.hpp: includes removed 2;
## src/script/api/game/game_stationlist.sq.kpp
- game_stationlist.sq.hpp: includes removed 2;
## src/script/api/game/game_story_page.sq.kpp
- game_story_page.sq.hpp: includes removed 2;
## src/script/api/game/game_storypageelementlist.sq.kpp
- game_storypageelementlist.sq.hpp: includes removed 2;
## src/script/api/game/game_storypagelist.sq.kpp
- game_storypagelist.sq.hpp: includes removed 2;
## src/script/api/game/game_subsidy.sq.kpp
- game_subsidy.sq.hpp: includes removed 2;
## src/script/api/game/game_subsidylist.sq.kpp
- game_subsidylist.sq.hpp: includes removed 2;
## src/script/api/game/game_testmode.sq.kpp
- game_testmode.sq.hpp: includes removed 2;
## src/script/api/game/game_text.sq.kpp
- game_text.sq.hpp: includes removed 2;
## src/script/api/game/game_tile.sq.kpp
- game_tile.sq.hpp: includes removed 2;
## src/script/api/game/game_tilelist.sq.kpp
- game_tilelist.sq.hpp: includes removed 2;
## src/script/api/game/game_town.sq.kpp
- game_town.sq.hpp: includes removed 2;
## src/script/api/game/game_townlist.sq.kpp
- game_townlist.sq.hpp: includes removed 2;
## src/script/api/game/game_tunnel.sq.kpp
- game_tunnel.sq.hpp: includes removed 2;
## src/script/api/game/game_vehicle.sq.kpp
- game_vehicle.sq.hpp: includes removed 2;
## src/script/api/game/game_vehiclelist.sq.kpp
- game_vehiclelist.sq.hpp: includes removed 2;
## src/script/api/game/game_viewport.sq.kpp
- game_viewport.sq.hpp: includes removed 2;
## src/script/api/game/game_waypoint.sq.kpp
- game_waypoint.sq.hpp: includes removed 2;
## src/script/api/game/game_waypointlist.sq.kpp
- game_waypointlist.sq.hpp: includes removed 2;
## src/script/api/game/game_window.sq.kpp
- game_window.sq.hpp: includes removed 2;
## src/script/api/script_accounting.kpp
- script_accounting.hpp: #if 1; includes removed 1; spliced macros 1;
- script_accounting.cpp: includes removed 3;
## src/script/api/script_admin.kpp
- script_admin.hpp: #if 2; includes removed 1; lines dropped by #if 10; spliced macros 1; todo 1;
  - TODO 21: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_admin.cpp: C type names written as kpp's: int as i32 1; includes removed 7; local macro expanded 2; std renamed 7;
## src/script/api/script_airport.kpp
- script_airport.hpp: #if 1; includes removed 3; spliced macros 1;
- script_airport.cpp: C type names written as kpp's: int64_t as i64 1; includes removed 9; local macro expanded 9;
## src/script/api/script_asyncmode.kpp
- script_asyncmode.hpp: #if 2; implicit added 1; includes removed 1; lines dropped by #if 7; spliced macros 1; todo 1;
  - TODO 36: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_asyncmode.cpp: C type names written as kpp's: int as i32 1; implicit added 1; includes removed 5; local macro expanded 1;
## src/script/api/script_base.kpp
- script_base.hpp: #if 1; includes removed 1; spliced macros 1;
- script_base.cpp: includes removed 4; local macro expanded 1;
## src/script/api/script_basestation.kpp
- script_basestation.hpp: #if 1; includes removed 4; spliced macros 1; std renamed 2;
- script_basestation.cpp: includes removed 10; local macro expanded 6; name macros written out 1; std renamed 5;
## src/script/api/script_bridge.kpp
- script_bridge.hpp: #if 1; includes removed 2; spliced macros 1; std renamed 2;
- script_bridge.cpp: C++ names kept to their file written private 2; includes removed 13; local macro expanded 13; name macros written out 1; std renamed 8;
## src/script/api/script_bridgelist.kpp
- script_bridgelist.hpp: #if 1; implicit added 1; includes removed 1; spliced macros 1;
- script_bridgelist.cpp: C type names written as kpp's: uint8_t as u8 2; implicit added 1; includes removed 5;
## src/script/api/script_cargo.kpp
- script_cargo.hpp: #if 1; includes removed 3; spliced macros 1; std renamed 4;
- script_cargo.cpp: includes removed 7; name macros written out 1; std renamed 8;
## src/script/api/script_cargolist.kpp
- script_cargolist.hpp: #if 1; implicit added 3; includes removed 3; spliced macros 1;
- script_cargolist.cpp: implicit added 3; includes removed 8;
## src/script/api/script_cargomonitor.kpp
- script_cargomonitor.hpp: #if 1; includes removed 3; spliced macros 1;
- script_cargomonitor.cpp: includes removed 7;
## src/script/api/script_client.kpp
- script_client.hpp: #if 1; C type names written as kpp's: uint32_t as u32 1; includes removed 2; spliced macros 1; std renamed 2;
- script_client.cpp: C++ names kept to their file written private 1; includes removed 5; std renamed 4;
## src/script/api/script_clientlist.kpp
- script_clientlist.hpp: #if 1; implicit added 1; includes removed 2; spliced macros 1;
- script_clientlist.cpp: implicit added 1; includes removed 6;
## src/script/api/script_company.kpp
- script_company.hpp: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 4; local macro expanded 1; spliced macros 1; std renamed 4;
- script_company.cpp: includes removed 18; local macro expanded 44; name macros written out 2; std renamed 10;
## src/script/api/script_companymode.kpp
- script_companymode.hpp: #if 1; implicit added 1; includes removed 2; spliced macros 1;
- script_companymode.cpp: implicit added 1; includes removed 4;
## src/script/api/script_controller.kpp
- script_controller.hpp: #if 2; C type names written as kpp's: int as i32 7; friend declarations kept 2; implicit added 1; includes removed 2; lines dropped by #if 46; spliced macros 1; std renamed 8; todo 1;
  - TODO 50: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_controller.cpp: C type names written as kpp's: int as i32 7; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls written toString(pieces) 6; implicit added 1; includes removed 14; local macro expanded 2; std renamed 7;
## src/script/api/script_date.kpp
- script_date.hpp: #if 1; includes removed 2; spliced macros 1;
- script_date.cpp: C type names written as kpp's: int32_t as i32 1; includes removed 4; includes to imports 1;
## src/script/api/script_depot.kpp
- script_depot.hpp: #if 1; includes removed 2; spliced macros 1; std renamed 2;
- script_depot.cpp: includes removed 9; local macro expanded 5; name macros written out 1; std renamed 5;
## src/script/api/script_depotlist.kpp
- script_depotlist.hpp: #if 1; implicit added 1; includes removed 2; spliced macros 1;
- script_depotlist.cpp: implicit added 1; includes removed 5; local macro expanded 1; trailing break removed 3;
## src/script/api/script_engine.kpp
- script_engine.hpp: #if 1; includes removed 5; spliced macros 1; std renamed 2;
- script_engine.cpp: includes removed 13; labels joined into one label listing their values 2; local macro expanded 8; name macros written out 1; std renamed 13;
## src/script/api/script_enginelist.kpp
- script_enginelist.hpp: #if 1; implicit added 1; includes removed 2; spliced macros 1;
- script_enginelist.cpp: implicit added 1; includes removed 4; local macro expanded 1;
## src/script/api/script_error.kpp
- script_error.hpp: #if 1; includes removed 2; local function-like macro 8; spliced macros 1; std renamed 6;
- script_error.cpp: [[fallthrough]] written as fallthrough 1; includes removed 4; labels joined into one label listing their values 1; std renamed 4; trailing break removed 1;
## src/script/api/script_event.kpp
- script_event.hpp: #if 2; implicit added 1; includes removed 1; spliced macros 1; todo 1;
  - TODO 64: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_event.cpp: includes removed 4;
## src/script/api/script_event_types.kpp
- script_event_types.hpp: #if 37; C type names written as kpp's: int as i32 1; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 3; implicit added 19; includes removed 9; lines dropped by #if 6; spliced macros 1; std renamed 12; todo 36;
  - TODO 42: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 111: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 144: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 177: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 210: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 245: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 308: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 337: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 370: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 413: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 446: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 497: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 542: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 575: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 608: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 641: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 674: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 707: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 740: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 773: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 815: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 848: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 881: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 916: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 949: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 963: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 987: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 1040: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 1091: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 1135: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 1160: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 1184: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 1226: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 1277: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 1337: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 1399: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_event_types.cpp: C type names written as kpp's: int32_t as i32 4; C type names written as kpp's: int64_t as i64 1; C++ names kept to their file written private 1; fallthrough added after a label sharing the next one's statements 1; implicit added 1; includes removed 14; labels joined into one label listing their values 3; labels not joined: a default 1; local macro expanded 2; name macros written out 1; std renamed 15; trailing break removed 6;
## src/script/api/script_execmode.kpp
- script_execmode.hpp: #if 1; includes removed 1; spliced macros 1;
- script_execmode.cpp: includes removed 5;
## src/script/api/script_game.kpp
- script_game.hpp: #if 1; includes removed 2; spliced macros 1;
- script_game.cpp: includes removed 7;
## src/script/api/script_gamesettings.kpp
- script_gamesettings.hpp: #if 1; includes removed 1; spliced macros 1; std renamed 3;
- script_gamesettings.cpp: includes removed 7; local macro expanded 1; std renamed 3;
## src/script/api/script_goal.kpp
- script_goal.hpp: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; includes removed 3; spliced macros 1;
- script_goal.cpp: C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 2; includes removed 12; local macro expanded 32;
## src/script/api/script_group.kpp
- script_group.hpp: #if 1; includes removed 2; spliced macros 1; std renamed 2;
- script_group.cpp: C type names written as kpp's: uint32_t as u32 2; includes removed 15; local macro expanded 34; name macros written out 1; std renamed 5;
## src/script/api/script_grouplist.kpp
- script_grouplist.hpp: #if 2; implicit added 1; includes removed 1; lines dropped by #if 24; spliced macros 1; todo 1;
  - TODO 23: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_grouplist.cpp: implicit added 1; includes removed 5; local macro expanded 1;
## src/script/api/script_industry.kpp
- script_industry.hpp: #if 1; includes removed 4; spliced macros 1; std renamed 2;
- script_industry.cpp: includes removed 14; local macro expanded 10; name macros written out 1; std renamed 19;
## src/script/api/script_industrylist.kpp
- script_industrylist.hpp: #if 2; implicit added 3; includes removed 1; lines dropped by #if 22; spliced macros 1; todo 1;
  - TODO 22: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_industrylist.cpp: implicit added 3; includes removed 4;
## src/script/api/script_industrytype.kpp
- script_industrytype.hpp: #if 1; includes removed 2; spliced macros 1; std renamed 2;
- script_industrytype.cpp: C type names written as kpp's: uint32_t as u32 5; includes removed 9; local macro expanded 6; name macros written out 1; std renamed 6;
## src/script/api/script_industrytypelist.kpp
- script_industrytypelist.hpp: #if 1; includes removed 1; spliced macros 1;
- script_industrytypelist.cpp: C type names written as kpp's: int as i32 1; includes removed 5;
## src/script/api/script_infrastructure.kpp
- script_infrastructure.hpp: #if 1; includes removed 2; spliced macros 1;
- script_infrastructure.cpp: C type names written as kpp's: uint32_t as u32 3; includes removed 8;
## src/script/api/script_league.kpp
- script_league.hpp: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 3; spliced macros 1;
- script_league.cpp: includes removed 7; local macro expanded 23;
## src/script/api/script_list.kpp
- script_list.hpp: #if 18; C type names written as kpp's: int as i32 4; C type names written as kpp's: uint8_t as u8 1; allocator arguments dropped 2; const keys of map entries dropped 1; forward declarations removed 1; includes removed 2; lines dropped by #if 43; local macro expanded 1; spliced macros 1; static dropped from a header declaration 1; std renamed 11; todo 17; trailing break removed 1;
  - TODO 194: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 291: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 308: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 319: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 331: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 342: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 353: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 364: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 376: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 387: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 398: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 410: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 421: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 432: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 443: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 455: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 461: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_list.cpp: C type names written as kpp's: int as i32 3; __VA_OPT__ of no variadic arguments dropped 2; do/while statement macros written without the wrapper 2; fmt::format calls in macro expansions written toString(pieces) 2; implicit added 5; includes removed 5; local macro expanded 8; std renamed 61; std::views renamed 2; trailing break removed 6;
## src/script/api/script_log.kpp
- script_log.hpp: #if 1; friend declarations kept 1; includes removed 1; spliced macros 1; std renamed 4;
- script_log.cpp: __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 6; local macro expanded 1; std renamed 4; trailing break removed 6;
## src/script/api/script_log_types.kpp
- script_log_types.hpp: #if 1; spliced macros 1; std renamed 2;
## src/script/api/script_map.kpp
- script_map.hpp: #if 1; C type names written as kpp's: int as i32 1; includes removed 2; spliced macros 1;
- script_map.cpp: includes removed 4;
## src/script/api/script_marine.kpp
- script_marine.hpp: #if 1; includes removed 2; spliced macros 1;
- script_marine.cpp: includes removed 10; local macro expanded 28;
## src/script/api/script_newgrf.kpp
- script_newgrf.hpp: #if 1; includes removed 1; spliced macros 1; std renamed 2;
- script_newgrf.cpp: C type names written as kpp's: uint32_t as u32 3; includes removed 5; std renamed 16; std::ranges algorithms renamed 3;
## src/script/api/script_news.kpp
- script_news.hpp: #if 1; includes removed 2; spliced macros 1;
- script_news.cpp: C++ names kept to their file written private 1; includes removed 10; local macro expanded 6;
## src/script/api/script_object.kpp
- script_object.hpp: #if 1; C type names written as kpp's: int as i32 4; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 4; friend declarations kept 4; implicit added 3; includes removed 10; parenthesized declarator names unwrapped 2; spliced macros 1; static dropped from a header declaration 5; std renamed 36; structs written as classes (design.md "struct and class"): a private or protected member 1;
- script_object.cpp: C type names written as kpp's: int as i32 5; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 2; fmt::format calls in macro expansions written toString(pieces) 2; implicit added 1; includes removed 13; local macro expanded 2; std renamed 3;
## src/script/api/script_objecttype.kpp
- script_objecttype.hpp: #if 1; includes removed 2; spliced macros 1; std renamed 2;
- script_objecttype.cpp: C type names written as kpp's: uint32_t as u32 1; includes removed 8; local macro expanded 7; name macros written out 1; std renamed 6;
## src/script/api/script_objecttypelist.kpp
- script_objecttypelist.hpp: #if 1; includes removed 1; spliced macros 1;
- script_objecttypelist.cpp: includes removed 4;
## src/script/api/script_order.kpp
- script_order.hpp: #if 1; includes removed 2; local macro expanded 1; spliced macros 1;
- script_order.cpp: C type names written as kpp's: int as i32 22; C++ names kept to their file written private 5; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 14; labels joined into one label listing their values 5; local macro expanded 60; std renamed 19; std::ranges algorithms renamed 3; std::views renamed 2; trailing break removed 13;
## src/script/api/script_priorityqueue.kpp
- script_priorityqueue.hpp: #if 2; allocator arguments dropped 1; includes removed 2; lines dropped by #if 34; spliced macros 1; std renamed 2; todo 1;
  - TODO 38: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_priorityqueue.cpp: C++ names kept to their file written private 1; includes removed 6; std renamed 4;
## src/script/api/script_rail.kpp
- script_rail.hpp: #if 1; includes removed 5; spliced macros 1; std renamed 2;
- script_rail.cpp: C type names written as kpp's: int as i32 46; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 4; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 15; local macro expanded 79; name macros written out 1; std renamed 10;
## src/script/api/script_railtypelist.kpp
- script_railtypelist.hpp: #if 1; includes removed 1; spliced macros 1;
- script_railtypelist.cpp: includes removed 5; local macro expanded 1;
## src/script/api/script_road.kpp
- script_road.hpp: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 3; spliced macros 1; std renamed 2;
- script_road.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 8; includes removed 11; labels joined into one label listing their values 11; local macro expanded 48; name macros written out 1; std renamed 9; trailing break removed 1;
## src/script/api/script_roadtypelist.kpp
- script_roadtypelist.hpp: #if 1; implicit added 1; includes removed 2; spliced macros 1;
- script_roadtypelist.cpp: implicit added 1; includes removed 4; local macro expanded 1;
## src/script/api/script_sign.kpp
- script_sign.hpp: #if 1; includes removed 3; spliced macros 1; std renamed 2;
- script_sign.cpp: includes removed 10; local macro expanded 13; name macros written out 1; std renamed 6;
## src/script/api/script_signlist.kpp
- script_signlist.hpp: #if 2; implicit added 1; includes removed 1; lines dropped by #if 21; spliced macros 1; todo 1;
  - TODO 22: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_signlist.cpp: implicit added 1; includes removed 5;
## src/script/api/script_station.kpp
- script_station.hpp: #if 1; includes removed 3; local macro expanded 1; spliced macros 1;
- script_station.cpp: C type names written as kpp's: uint16_t as u16 1; includes removed 10; local macro expanded 6; std renamed 2;
## src/script/api/script_stationlist.kpp
- script_stationlist.hpp: #if 1; friend declarations kept 2; implicit added 2; includes removed 2; spliced macros 1;
- script_stationlist.cpp: [[fallthrough]] written as fallthrough 2; implicit added 2; includes removed 7; local macro expanded 1; std renamed 1; trailing break removed 12;
## src/script/api/script_story_page.kpp
- script_story_page.hpp: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; includes removed 5; spliced macros 1;
- script_story_page.cpp: C type names written as kpp's: uint32_t as u32 2; C++ names kept to their file written private 1; includes removed 10; labels joined into one label listing their values 6; local macro expanded 41; trailing break removed 6;
## src/script/api/script_storypageelementlist.kpp
- script_storypageelementlist.hpp: #if 1; implicit added 1; includes removed 2; spliced macros 1;
- script_storypageelementlist.cpp: implicit added 1; includes removed 5;
## src/script/api/script_storypagelist.kpp
- script_storypagelist.hpp: #if 1; implicit added 1; includes removed 2; spliced macros 1;
- script_storypagelist.cpp: implicit added 1; includes removed 4;
## src/script/api/script_subsidy.kpp
- script_subsidy.hpp: #if 1; includes removed 3; spliced macros 1;
- script_subsidy.cpp: includes removed 9; local macro expanded 6;
## src/script/api/script_subsidylist.kpp
- script_subsidylist.hpp: #if 2; implicit added 1; includes removed 1; lines dropped by #if 20; spliced macros 1; todo 1;
  - TODO 22: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_subsidylist.cpp: implicit added 1; includes removed 4;
## src/script/api/script_testmode.kpp
- script_testmode.hpp: #if 1; includes removed 1; spliced macros 1;
- script_testmode.cpp: includes removed 5;
## src/script/api/script_text.kpp
- script_text.hpp: #if 3; C type names written as kpp's: int as i32 5; C type names written as kpp's: size_t as usize 2; implicit added 2; includes removed 3; lines dropped by #if 20; spliced macros 1; std renamed 14; std::variant to union enum 1; todo 2;
  - TODO 77: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 92: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_text.cpp: C type names written as kpp's: int as i32 13; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint64_t as u64 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 9; fmt::format calls written toString(pieces) 8; implicit added 1; includes removed 11; local macro expanded 5; std renamed 25; std::get on a union enum 2; std::holds_alternative on a union enum 4; std::ranges algorithms renamed 1; std::visit on a union enum 1; trailing break removed 7;
## src/script/api/script_tile.kpp
- script_tile.hpp: #if 1; includes removed 4; spliced macros 1;
- script_tile.cpp: C type names written as kpp's: int as i32 2; fallthrough added after a label sharing the next one's statements 1; includes removed 14; labels not joined: a default 1; local macro expanded 17;
## src/script/api/script_tilelist.kpp
- script_tilelist.hpp: #if 3; implicit added 1; includes removed 3; lines dropped by #if 2; spliced macros 1; std renamed 1; todo 2;
  - TODO 37: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 58: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_tilelist.cpp: C type names written as kpp's: int as i32 6; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 1; implicit added 1; includes removed 7; std renamed 5;
## src/script/api/script_town.kpp
- script_town.hpp: #if 1; includes removed 4; spliced macros 1; std renamed 2;
- script_town.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 1; includes removed 13; local macro expanded 30; name macros written out 1; std renamed 16; trailing break removed 3;
## src/script/api/script_townlist.kpp
- script_townlist.hpp: #if 2; implicit added 1; includes removed 1; lines dropped by #if 22; spliced macros 1; todo 1;
  - TODO 22: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_townlist.cpp: implicit added 1; includes removed 4;
## src/script/api/script_tunnel.kpp
- script_tunnel.hpp: #if 1; includes removed 1; spliced macros 1;
- script_tunnel.cpp: C type names written as kpp's: int as i32 1; C++ names kept to their file written private 2; includes removed 9; local macro expanded 10; std renamed 4;
## src/script/api/script_types.kpp
- script_types.hpp: #if 2; C type names written as kpp's: uint32_t as u32 1; includes removed 1; lines dropped by #if 23; spliced macros 1; todo 1;
  - TODO 123: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
## src/script/api/script_vehicle.kpp
- script_vehicle.hpp: #if 1; includes removed 3; spliced macros 1; std renamed 2;
- script_vehicle.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint32_t as u32 2; includes removed 19; local macro expanded 34; name macros written out 1; std renamed 5;
## src/script/api/script_vehiclelist.kpp
- script_vehiclelist.hpp: #if 3; implicit added 7; includes removed 2; lines dropped by #if 34; spliced macros 1; todo 2;
  - TODO 23: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 61: #ifdef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
- script_vehiclelist.cpp: C type names written as kpp's: int as i32 1; implicit added 7; includes removed 10; local macro expanded 8; trailing break removed 4;
## src/script/api/script_viewport.kpp
- script_viewport.hpp: #if 1; includes removed 3; spliced macros 1;
- script_viewport.cpp: includes removed 8; local macro expanded 9;
## src/script/api/script_waypoint.kpp
- script_waypoint.hpp: #if 1; includes removed 3; local macro expanded 1; spliced macros 1;
- script_waypoint.cpp: includes removed 4; local macro expanded 1;
## src/script/api/script_waypointlist.kpp
- script_waypointlist.hpp: #if 1; implicit added 2; includes removed 2; spliced macros 1;
- script_waypointlist.cpp: implicit added 2; includes removed 6; local macro expanded 1;
## src/script/api/script_window.kpp
- script_window.hpp: #if 1; includes removed 63; spliced macros 1;
- script_window.cpp: includes removed 6;
## src/script/api/template/template_accounting.sq.kpp
- template_accounting.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_admin.sq.kpp
- template_admin.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_airport.sq.kpp
- template_airport.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_asyncmode.sq.kpp
- template_asyncmode.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_base.sq.kpp
- template_base.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_basestation.sq.kpp
- template_basestation.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_bridge.sq.kpp
- template_bridge.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_bridgelist.sq.kpp
- template_bridgelist.sq.hpp: C type names written as kpp's: int as i32 10; includes removed 1;
## src/script/api/template/template_cargo.sq.kpp
- template_cargo.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_cargolist.sq.kpp
- template_cargolist.sq.hpp: C type names written as kpp's: int as i32 20; includes removed 1;
## src/script/api/template/template_cargomonitor.sq.kpp
- template_cargomonitor.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_client.sq.kpp
- template_client.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_clientlist.sq.kpp
- template_clientlist.sq.hpp: C type names written as kpp's: int as i32 10; includes removed 1;
## src/script/api/template/template_company.sq.kpp
- template_company.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_companymode.sq.kpp
- template_companymode.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_date.sq.kpp
- template_date.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_depot.sq.kpp
- template_depot.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_depotlist.sq.kpp
- template_depotlist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_engine.sq.kpp
- template_engine.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_enginelist.sq.kpp
- template_enginelist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_error.sq.kpp
- template_error.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_event.sq.kpp
- template_event.sq.hpp: C type names written as kpp's: int as i32 10; includes removed 1;
## src/script/api/template/template_event_types.sq.kpp
- template_event_types.sq.hpp: C type names written as kpp's: int as i32 170; includes removed 1;
## src/script/api/template/template_execmode.sq.kpp
- template_execmode.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_game.sq.kpp
- template_game.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_gamesettings.sq.kpp
- template_gamesettings.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_goal.sq.kpp
- template_goal.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_group.sq.kpp
- template_group.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_grouplist.sq.kpp
- template_grouplist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_industry.sq.kpp
- template_industry.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_industrylist.sq.kpp
- template_industrylist.sq.hpp: C type names written as kpp's: int as i32 15; includes removed 1;
## src/script/api/template/template_industrytype.sq.kpp
- template_industrytype.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_industrytypelist.sq.kpp
- template_industrytypelist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_infrastructure.sq.kpp
- template_infrastructure.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_league.sq.kpp
- template_league.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_list.sq.kpp
- template_list.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_log.sq.kpp
- template_log.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_map.sq.kpp
- template_map.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_marine.sq.kpp
- template_marine.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_newgrf.sq.kpp
- template_newgrf.sq.hpp: C type names written as kpp's: int as i32 10; includes removed 1;
## src/script/api/template/template_news.sq.kpp
- template_news.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_objecttype.sq.kpp
- template_objecttype.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_objecttypelist.sq.kpp
- template_objecttypelist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_order.sq.kpp
- template_order.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_priorityqueue.sq.kpp
- template_priorityqueue.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_rail.sq.kpp
- template_rail.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_railtypelist.sq.kpp
- template_railtypelist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_road.sq.kpp
- template_road.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_roadtypelist.sq.kpp
- template_roadtypelist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_sign.sq.kpp
- template_sign.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_signlist.sq.kpp
- template_signlist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_station.sq.kpp
- template_station.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_stationlist.sq.kpp
- template_stationlist.sq.hpp: C type names written as kpp's: int as i32 65; includes removed 1;
## src/script/api/template/template_story_page.sq.kpp
- template_story_page.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_storypageelementlist.sq.kpp
- template_storypageelementlist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_storypagelist.sq.kpp
- template_storypagelist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_subsidy.sq.kpp
- template_subsidy.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_subsidylist.sq.kpp
- template_subsidylist.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_testmode.sq.kpp
- template_testmode.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_text.sq.kpp
- template_text.sq.hpp: C type names written as kpp's: int as i32 5; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls written toString(pieces) 1; includes removed 1; std renamed 1;
## src/script/api/template/template_tile.sq.kpp
- template_tile.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_tilelist.sq.kpp
- template_tilelist.sq.hpp: C type names written as kpp's: int as i32 25; includes removed 1;
## src/script/api/template/template_town.sq.kpp
- template_town.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_townlist.sq.kpp
- template_townlist.sq.hpp: C type names written as kpp's: int as i32 10; includes removed 1;
## src/script/api/template/template_tunnel.sq.kpp
- template_tunnel.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_vehicle.sq.kpp
- template_vehicle.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_vehiclelist.sq.kpp
- template_vehiclelist.sq.hpp: C type names written as kpp's: int as i32 35; includes removed 1;
## src/script/api/template/template_viewport.sq.kpp
- template_viewport.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_waypoint.sq.kpp
- template_waypoint.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/api/template/template_waypointlist.sq.kpp
- template_waypointlist.sq.hpp: C type names written as kpp's: int as i32 10; includes removed 1;
## src/script/api/template/template_window.sq.kpp
- template_window.sq.hpp: C type names written as kpp's: int as i32 5; includes removed 1;
## src/script/script_cmd.kpp
- script_cmd.h: #if 1; forward declarations removed 2; includes removed 1; spliced macros 1;
## src/script/script_config.kpp
- script_config.hpp: #if 1; C type names written as kpp's: int as i32 14; C type names written as kpp's: uint8_t as u8 3; includes removed 4; name macros written out 1; spliced macros 1; static dropped from a header declaration 1; std renamed 21;
- script_config.cpp: C type names written as kpp's: int as i32 7; C type names written as kpp's: size_t as usize 1; C++ names kept to their file written private 1; calls of the program's {fmt} format functions written with pieces 1; includes removed 7; name macros written out 3; std renamed 25; this-> added 1;
## src/script/script_fatalerror.kpp
- script_fatalerror.hpp: #if 1; implicit added 1; spliced macros 1; std renamed 3; this-> added 1;
## src/script/script_gui.kpp
- script_gui.h: #if 1; forward declarations removed 7; includes removed 2; spliced macros 1;
- script_gui.cpp: C type names written as kpp's: int as i32 55; C type names written as kpp's: int32_t as i32 1; C++ names kept to their file written private 8; default arguments carried from declarations 2; includes removed 36; macros reading a member or an element written out 11; name macros written out 36; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 32; std::chrono renamed 1; structs written as classes (design.md "struct and class"): a virtual function 4; this-> added 2; trailing break removed 20;
## src/script/script_info.kpp
- script_info.hpp: #if 1; C type names written as kpp's: int as i32 8; forward declarations removed 2; includes removed 3; spliced macros 1; static dropped from a header declaration 5; std renamed 24;
- script_info.cpp: C type names written as kpp's: int as i32 5; C type names written as kpp's: int32_t as i32 5; C type names written as kpp's: uint8_t as u8 2; fmt::format calls written toString(pieces) 3; includes removed 8; local macro expanded 14; std renamed 13;
## src/script/script_info_dummy.kpp
- script_info_dummy.cpp: C++ names kept to their file written private 1; calls of the program's {fmt} format functions written with pieces 2; fmt calls whose fields read their arguments out of order, or one of them twice, written with each argument where a field reads it 2; fmt::format calls written toString(pieces) 1; includes removed 6; local macro expanded 4; name macros written out 1; std renamed 20; std::string += written << 1;
## src/script/script_instance.kpp
- script_instance.hpp: #if 1; C type names written as kpp's: int as i32 5; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint8_t as u8 1; friend declarations kept 2; implicit added 1; includes removed 7; spliced macros 1; static dropped from a header declaration 1; std renamed 18; std::variant to union enum 1;
- script_instance.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: int64_t as i64 3; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 3; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 2; do/while statement macros written without the wrapper 3; fallthrough added 1; fmt::format calls in macro expansions written toString(pieces) 3; fmt::format calls written toString(pieces) 9; implicit added 1; includes removed 21; labels joined into one label listing their values 1; local macro expanded 10; std renamed 34; std::get on a union enum 1; std::string += written << 1; std::visit on a union enum 1; this-> added 8;
## src/script/script_scanner.kpp
- script_scanner.hpp: #if 1; C type names written as kpp's: size_t as usize 1; includes removed 2; spliced macros 1; std renamed 20;
- script_scanner.cpp: #if 1; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 4; __VA_OPT__ of no variadic arguments dropped 2; do/while statement macros written without the wrapper 6; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 6; fmt::format calls in macro expansions written toString(pieces) 6; fmt::format calls written toString(pieces) 1; fmt::format_to calls written formatTo(iterator, pieces) 3; implicit added 1; includes removed 12; lines dropped by #if 2; local macro expanded 6; std renamed 22; std::string += written << 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; todo 1;
  - TODO 94: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/script/script_storage.kpp
- script_storage.hpp: #if 1; C type names written as kpp's: int as i32 1; forward declarations removed 1; friend declarations kept 1; includes removed 8; parenthesized declarator names unwrapped 2; spliced macros 1; std renamed 2;
## src/script/script_suspend.kpp
- script_suspend.hpp: #if 1; C type names written as kpp's: int as i32 3; parenthesized declarator names unwrapped 1; spliced macros 1; this-> added 2;
## src/script/squirrel.kpp
- squirrel.hpp: #if 1; C type names written as kpp's: int as i32 17; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 1; friend declarations kept 2; implicit added 2; includes removed 2; spliced macros 1; std renamed 39;
- squirrel.cpp: #if 4; C type names written as kpp's: int as i32 13; C type names written as kpp's: size_t as usize 21; C type names written as kpp's: uint8_t as u8 2; C type names written as kpp's: unsigned char as u8 1; C type names written as kpp's: unsigned short as u16 1; C++ names kept to their file written private 3; __VA_OPT__ of a variadic macro's arguments written out 8; comment between labels joined into one moved above the label 1; do/while statement macros written without the wrapper 7; fmt calls whose fields read their arguments out of order, or one of them twice, written with each argument where a field reads it 2; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 8; fmt::format calls written toString(pieces) 9; fmt::print statements written print(pieces) 3; friend declarations kept 1; implicit added 1; includes removed 14; labels joined into one label listing their values 1; lines dropped by #if 6; local macro expanded 22; std renamed 61; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 18; trailing break removed 2;
## src/script/squirrel_class.kpp
- squirrel_class.hpp: #if 1; implicit added 1; includes removed 1; spliced macros 1; std renamed 12;
## src/script/squirrel_helper.kpp
- squirrel_helper.hpp: #if 1; C type names written as kpp's: int as i32 36; C type names written as kpp's: int16_t as i16 4; C type names written as kpp's: int32_t as i32 9; C type names written as kpp's: int64_t as i64 4; C type names written as kpp's: int8_t as i8 4; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 5; C type names written as kpp's: uint8_t as u8 4; declarations of classes defined nowhere kept 3; function templates only specialized kept 1; includes removed 5; local macro expanded 1; spliced macros 1; static dropped from a header declaration 1; std renamed 27; structs written as classes (design.md "struct and class"): a private or protected member 2;
## src/script/squirrel_helper_type.kpp
- squirrel_helper_type.hpp: #if 1; C type names written as kpp's: int32_t as i32 1; allocator arguments dropped 1; includes removed 1; spliced macros 1; std renamed 1;
## src/script/squirrel_std.kpp
- squirrel_std.hpp: #if 2; #undef removed 1; forward declarations removed 2; includes removed 1; spliced macros 1;
- squirrel_std.cpp: #if 1; includes removed 7; lines dropped by #if 1; local macro expanded 1; std renamed 7; std::string += written << 1;
## src/settingentry_gui.kpp
- settingentry_gui.h: #if 1; C type names written as kpp's: int as i32 23; C type names written as kpp's: uint8_t as u8 8; forward declarations removed 2; implicit added 2; includes removed 3; local macro expanded 1; spliced macros 1; static dropped from a header declaration 1; std renamed 3; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a virtual function 3;
- settingentry_gui.cpp: #if 1; C type names written as kpp's: int as i32 29; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; implicit added 1; includes removed 11; macros reading a member or an element written out 4; name macros written out 6; std renamed 2; this-> added 1;
## src/settings.kpp
- settings.cpp: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 29; C type names written as kpp's: int64_t as i64 5; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 24; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 28; __VA_OPT__ of a variadic macro's arguments written out 2; calls of the program's {fmt} format functions written with pieces 7; default arguments carried from declarations 5; do/while statement macros written without the wrapper 2; fallthrough added after a label sharing the next one's statements 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 4; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 1; fmt {:x} of a signed value or one of unknown type written hex(x) (a negative one's bits, where fmt wrote -ff) 1; fmt::format calls in macro expansions written toString(pieces) 2; fmt::format calls written toString(pieces) 8; forward declarations removed 2; implicit added 1; includes removed 33; labels joined into one label listing their values 10; labels not joined: a default 1; lines dropped by #if 1; local macro expanded 2; std renamed 161; std::ranges algorithms renamed 2; std::string += written << 6; todo 1; trailing break removed 13;
  - TODO 1285: #if defined(_WIN32) && !defined(DEDICATED): DEDICATED, _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/settings_cmd.kpp
- settings_cmd.h: #if 1; forward declarations removed 2; includes removed 1; local macro expanded 2; spliced macros 1; std renamed 4;
## src/settings_func.kpp
- settings_func.h: #if 1; forward declarations removed 16; includes removed 3; spliced macros 1; std renamed 10;
## src/settings_gui.kpp
- settings_gui.h: #if 1; forward declarations removed 6; includes removed 2; spliced macros 3;
- settings_gui.cpp: #if 7; C type names written as kpp's: int as i32 87; C type names written as kpp's: int32_t as i32 11; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 23; continuation lines moved to keep their alignment 22; forward declarations removed 1; implicit added 2; includes removed 43; labels joined into one label listing their values 31; lines dropped by #if 10; local macro expanded 1; macros reading a member or an element written out 22; name macros written out 73; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; spliced macros 1; std renamed 92; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 3; this-> added 17; todo 1; trailing break removed 96;
  - TODO 59: #if defined(WITH_FREETYPE) || defined(_WIN32) || defined(WITH_COCOA): WITH_FREETYPE, _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/settings_internal.kpp
- settings_internal.h: #if 1; C type names written as kpp's: int32_t as i32 27; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 10; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 7; implicit added 1; includes removed 3; spliced macros 1; static dropped from a header declaration 1; std renamed 56; std::variant to union enum 1; std::visit on a union enum 1; struct bases written public (structs written as classes) 7; structs written as classes (design.md "struct and class"): a virtual function 8;
## src/settings_table.kpp
- settings_table.h: #if 2; C type names written as kpp's: uint16_t as u16 1; includes removed 1; lines dropped by #if 1; spliced macros 1; static dropped from a header declaration 1; std renamed 3; todo 1;
  - TODO 34: #if defined(_WIN32) && !defined(DEDICATED): DEDICATED, _WIN32 defined by no build flag and no converted file it includes, so undefined
- settings_table.cpp: #if 2; C type names written as kpp's: int as i32 1; C type names written as kpp's: int32_t as i32 38; C type names written as kpp's: uint32_t as u32 3; C++ names of a source file that a header only it includes names kept global 42; includes removed 49; lines dropped by #if 1; spliced macros 1; std renamed 10; todo 2; trailing break removed 5;
  - TODO 27: #if defined(WITH_FREETYPE) || defined(_WIN32) || defined(WITH_COCOA): WITH_FREETYPE, _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 84: #if defined(_WIN32) && !defined(DEDICATED): DEDICATED, _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/settings_type.kpp
- settings_type.h: #if 1; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 42; C type names written as kpp's: uint32_t as u32 40; C type names written as kpp's: uint8_t as u8 142; includes removed 15; spliced macros 1; std renamed 19;
## src/ship.kpp
- ship.h: #if 1; C type names written as kpp's: int as i32 4; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 3; implicit added 2; includes removed 2; spliced macros 1; std renamed 3; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/ship_cmd.kpp
- ship_cmd.h: #if 1; forward declarations removed 1; includes removed 3; spliced macros 1;
- ship_cmd.cpp: C type names written as kpp's: int as i32 16; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 16; includes removed 31; labels joined into one label listing their values 2; local macro expanded 1; name macros written out 2; std renamed 12; trailing break removed 2;
## src/ship_gui.kpp
- ship_gui.cpp: C type names written as kpp's: int as i32 5; includes removed 10; name macros written out 13;
## src/signal.kpp
- signal.cpp: C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 17; [[fallthrough]] written as fallthrough 2; __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 1; implicit added 1; includes removed 10; labels joined into one label listing their values 1; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 2; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 3; trailing break removed 4;
## src/signal_func.kpp
- signal_func.h: #if 1; C type names written as kpp's: uint8_t as u8 7; forward declarations removed 5; includes removed 4; spliced macros 1;
## src/signal_type.kpp
- signal_type.h: #if 1; C type names written as kpp's: uint8_t as u8 3; spliced macros 1;
## src/signature.kpp
- signature.h: #if 1; forward declarations removed 1; spliced macros 1; std renamed 1;
- signature.cpp: #if 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint8_t as u8 5; C++ names kept to their file written private 6; __VA_OPT__ of a variadic macro's arguments written out 15; do/while statement macros written without the wrapper 15; fmt::format calls in macro expansions written toString(pieces) 15; includes removed 9; lines dropped by #if 2; local macro expanded 15; std renamed 34; todo 1;
  - TODO 272: #if defined(ALLOW_INVALID_SIGNATURE): ALLOW_INVALID_SIGNATURE defined by no build flag and no converted file it includes, so undefined
## src/signs.kpp
- signs.cpp: C type names written as kpp's: size_t as usize 5; includes removed 10; local macro expanded 1; name macros written out 2; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1;
## src/signs_base.kpp
- signs_base.h: #if 1; C type names written as kpp's: int32_t as i32 6; implicit added 1; includes removed 5; spliced macros 1; std renamed 2;
## src/signs_cmd.kpp
- signs_cmd.h: #if 1; forward declarations removed 4; includes removed 3; local macro expanded 3; spliced macros 1; std renamed 6;
- signs_cmd.cpp: C type names written as kpp's: int as i32 4; includes removed 13; std renamed 3;
## src/signs_func.kpp
- signs_func.h: #if 1; forward declarations removed 8; includes removed 2; spliced macros 1;
## src/signs_gui.kpp
- signs_gui.cpp: C type names written as kpp's: int as i32 10; C type names written as kpp's: size_t as usize 1; C++ names kept to their file written private 5; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of no variadic arguments dropped 1; continuation lines moved to keep their alignment 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 28; labels joined into one label listing their values 1; local macro expanded 1; name macros written out 14; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 22; std::chrono renamed 1; struct bases written public (structs written as classes) 4; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 3; trailing break removed 12;
## src/signs_type.kpp
- signs_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; forward declarations removed 1; includes removed 1; spliced macros 1; static dropped from a header declaration 1;
## src/slider.kpp
- slider.cpp: C type names written as kpp's: int as i32 24; C++ names kept to their file written private 1; default arguments carried from declarations 2; includes removed 8; name macros written out 9; std renamed 3;
## src/slider_func.kpp
- slider_func.h: #if 1; C type names written as kpp's: int as i32 7; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 2; includes removed 2; name macros written out 5; spliced macros 1; std renamed 2;
## src/slope_func.kpp
- slope_func.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 1; includes removed 4; labels joined into one label listing their values 4; spliced macros 1; static dropped from a header declaration 9;
## src/slope_type.kpp
- slope_type.h: #if 1; #undef removed 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 4; includes removed 1; local function-like macro 1; local macro expanded 8; spliced macros 1; static dropped from a header declaration 2; std renamed 2;
## src/smallmap_gui.kpp
- smallmap_gui.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 7; includes removed 4; name macros written out 1; spliced macros 1;
- smallmap_gui.cpp: C type names written as kpp's: int as i32 113; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 18; C type names written as kpp's: uint8_t as u8 9; C++ names kept to their file written private 39; [[fallthrough]] written as fallthrough 2; comment between labels joined into one moved above the label 6; default arguments carried from declarations 2; fallthrough added 1; fallthrough moved out of the block ending its case 1; friend declarations kept 1; includes removed 29; labels joined into one label listing their values 9; local function-like macro 5; local macro expanded 57; macros calling a function-like macro written out 31; name macros written out 58; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; spliced macros 3; std renamed 84; std::chrono renamed 1; this-> added 5; trailing break removed 33;
## src/social_integration.kpp
- social_integration.h: #if 1; C type names written as kpp's: uint8_t as u8 1; implicit added 1; spliced macros 1; std renamed 6;
- social_integration.cpp: #if 1; C type names written as kpp's: size_t as usize 1; C++ names kept to their file written private 3; __VA_OPT__ of a variadic macro's arguments written out 9; do/while statement macros written without the wrapper 9; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 9; fmt::format calls in macro expansions written toString(pieces) 9; fmt::format calls written toString(pieces) 1; includes removed 10; lines dropped by #if 2; local macro expanded 9; std renamed 19; this-> added 2; todo 1;
  - TODO 58: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/sortlist_type.kpp
- sortlist_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 10; implicit added 1; includes removed 2; spliced macros 1; std renamed 41; this-> added 2;
## src/sound.kpp
- sound.cpp: C type names written as kpp's: float as f32 3; C type names written as kpp's: int as i32 10; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 9; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 2; explicit instantiations of classes kept: a static data member runs code at startup, or the class is not known here 1; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 13; local macro expanded 2; name macros written out 2; std renamed 12;
## src/sound/cocoa_s.kpp
- cocoa_s.h: #if 1; includes removed 1; spliced macros 1; std renamed 5;
- cocoa_s.cpp: #if 1; #undef removed 2; C++ names kept to their file written private 3; __VA_OPT__ of no variadic arguments dropped 3; do/while statement macros written without the wrapper 3; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 7; includes to imports 1; local macro expanded 3; spliced macros 2; std renamed 6;
## src/sound/null_s.kpp
- null_s.h: #if 1; includes removed 1; spliced macros 1; std renamed 7;
- null_s.cpp: C++ names kept to their file written private 1; includes removed 3;
## src/sound/sdl3_s.kpp
- sdl3_s.cpp: #if 1; C type names written as kpp's: int as i32 2; C++ names kept to their file written private 2; includes removed 4; includes to imports 2; macro use rewritten 2; std renamed 4;
## src/sound/sdl_s.kpp
- sdl_s.h: #if 1; includes removed 1; spliced macros 1; std renamed 5;
## src/sound/sound_driver.kpp
- sound_driver.hpp: #if 1; includes removed 1; spliced macros 1; std renamed 1;
## src/sound_func.kpp
- sound_func.h: #if 1; forward declarations removed 7; includes removed 3; spliced macros 1;
## src/sound_type.kpp
- sound_type.h: #if 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 7; spliced macros 1; static dropped from a header declaration 3; std renamed 3;
## src/soundloader.kpp
- soundloader.cpp: C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint32_t as u32 1; C++ names kept to their file written private 1; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 2; explicit instantiations of classes removed: no effect in kpp 2; fmt::format calls in macro expansions written toString(pieces) 2; includes removed 11; local macro expanded 2; std renamed 5;
## src/soundloader_func.kpp
- soundloader_func.h: #if 1; forward declarations removed 2; includes removed 1; spliced macros 1; std renamed 1;
## src/soundloader_raw.kpp
- soundloader_raw.cpp: C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; includes removed 5; std renamed 7;
## src/soundloader_type.kpp
- soundloader_type.h: #if 1; C type names written as kpp's: int as i32 1; includes removed 2; spliced macros 1; std renamed 4;
## src/soundloader_wav.kpp
- soundloader_wav.cpp: C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; __VA_OPT__ of a variadic macro's arguments written out 3; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 4; fmt::format calls in macro expansions written toString(pieces) 4; includes removed 8; local macro expanded 4; std renamed 13; trailing break removed 2;
## src/soundresampler_type.kpp
- soundresampler_type.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint32_t as u32 1; includes removed 2; spliced macros 1; std renamed 2;
## src/source_type.kpp
- source_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; includes removed 5; spliced macros 1;
## src/sprite.kpp
- sprite.h: #if 1; C type names written as kpp's: int as i32 6; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: int8_t as i8 7; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 7; forward declarations removed 2; implicit added 2; includes removed 3; spliced macros 1; static dropped from a header declaration 1; std renamed 4; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 2;
- sprite.cpp: C type names written as kpp's: int as i32 6; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 4; includes removed 7; name macros written out 2;
## src/spritecache.kpp
- spritecache.h: #if 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 18; includes removed 3; spliced macros 1; std renamed 6; unique_ptr<T[]> to UniqueArray 1;
- spritecache.cpp: C type names written as kpp's: int as i32 12; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: size_t as usize 18; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 12; C++ names kept to their file written private 16; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of a variadic macro's arguments written out 8; __VA_OPT__ of no variadic arguments dropped 5; default arguments carried from declarations 2; do/while statement macros written without the wrapper 7; fallthrough added after a label sharing the next one's statements 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 13; includes removed 14; labels not joined: a default 1; local macro expanded 13; std renamed 48; unique_ptr<T[]> to UniqueArray 1;
## src/spritecache_internal.kpp
- spritecache_internal.h: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 3; forward declarations removed 1; includes removed 5; spliced macros 1; std renamed 2; unique_ptr<T[]> to UniqueArray 1;
## src/spritecache_type.kpp
- spritecache_type.h: #if 1; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 2; includes removed 1; spliced macros 1; std renamed 1;
## src/spriteloader/grf.kpp
- grf.hpp: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 2; implicit added 1; includes removed 1; spliced macros 1;
- grf.cpp: C type names written as kpp's: int as i32 11; C type names written as kpp's: int64_t as i64 5; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: size_t as usize 7; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 12; C++ names kept to their file written private 3; __FILE__, __LINE__, __FUNCTION__ replaced 11; __VA_OPT__ of a variadic macro's arguments written out 3; do/while statement macros written without the wrapper 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 10; local macro expanded 4; std renamed 6; trailing break removed 6; unique_ptr<T[]> to UniqueArray 2;
## src/spriteloader/makeindexed.kpp
- makeindexed.h: #if 1; C type names written as kpp's: size_t as usize 1; implicit added 1; includes removed 1; spliced macros 1;
- makeindexed.cpp: C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 1; includes removed 6; std renamed 2;
## src/spriteloader/sprite_file.kpp
- sprite_file.cpp: C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; includes removed 3; std renamed 2;
## src/spriteloader/sprite_file_type.kpp
- sprite_file_type.hpp: #if 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 2; includes removed 1; spliced macros 1; std renamed 1;
## src/spriteloader/spriteloader.kpp
- spriteloader.hpp: #if 1; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 7; forward declarations removed 1; includes removed 5; spliced macros 1; structs written as classes (design.md "struct and class"): a private or protected member 1;
## src/station.kpp
- station.cpp: C type names written as kpp's: size_t as usize 6; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; fallthrough added 1; includes removed 22; labels joined into one label listing their values 4; local macro expanded 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; std renamed 13; std::ranges algorithms renamed 2; this-> added 1;
## src/station_base.kpp
- station_base.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint8_t as u8 17; forward declarations removed 2; implicit added 1; includes removed 10; name macros written out 3; spliced macros 1; static dropped from a header declaration 2; std renamed 14; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a private or protected member 2; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 4;
## src/station_cmd.kpp
- station_cmd.h: #if 1; forward declarations removed 14; includes removed 9; local macro expanded 9; spliced macros 1; std renamed 11;
- station_cmd.cpp: C type names written as kpp's: int as i32 72; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 14; C type names written as kpp's: uint32_t as u32 25; C type names written as kpp's: uint8_t as u8 35; C++ functions overloading a private one of their file written private 1; C++ names kept to their file written private 68; [[fallthrough]] written as fallthrough 2; __VA_OPT__ of a variadic macro's arguments written out 1; __VA_OPT__ of no variadic arguments dropped 2; comment between labels joined into one moved above the label 1; default arguments carried from declarations 3; do/while statement macros written without the wrapper 3; fallthrough added 1; file-local aliases renamed 1; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 1; fmt::format calls in macro expansions written toString(pieces) 3; forward declarations removed 3; includes removed 72; labels joined into one label listing their values 23; labels joined into one label listing their values, C++'s [[fallthrough]] between them gone 1; local macro expanded 3; name macros written out 3; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 136; this-> added 1; trailing break removed 53;
## src/station_func.kpp
- station_func.h: #if 1; C type names written as kpp's: uint32_t as u32 1; forward declarations removed 24; includes removed 7; spliced macros 1; std renamed 1;
## src/station_gui.kpp
- station_gui.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 7; includes removed 4; name macros written out 1; spliced macros 1; std renamed 1;
- station_gui.cpp: C type names written as kpp's: int as i32 63; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 9; C++ names kept to their file written private 12; __VA_OPT__ of a variadic macro's arguments written out 2; comment between labels joined into one moved above the label 3; do/while statement macros written without the wrapper 2; fmt::format calls in macro expansions written toString(pieces) 2; fmt::format calls written toString(pieces) 2; forward declarations removed 1; implicit added 5; includes removed 36; labels joined into one label listing their values 7; local macro expanded 2; name macros written out 52; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 83; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 15; trailing break removed 41; typename dropped 10;
## src/station_kdtree.kpp
- station_kdtree.h: #if 1; C type names written as kpp's: int as i32 6; C type names written as kpp's: uint16_t as u16 7; includes removed 3; spliced macros 1; std renamed 8;
## src/station_layout_type.kpp
- station_layout_type.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: uint8_t as u8 2; implicit added 1; includes removed 2; spliced macros 1; std renamed 8;
## src/station_map.kpp
- station_map.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 9; forward declarations removed 2; includes removed 4; spliced macros 1; static dropped from a header declaration 6;
## src/station_type.kpp
- station_type.h: #if 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 12; forward declarations removed 5; implicit added 1; includes removed 2; spliced macros 1; static dropped from a header declaration 11; std renamed 1;
## src/statusbar_gui.kpp
- statusbar_gui.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 2; spliced macros 1;
- statusbar_gui.cpp: C type names written as kpp's: int as i32 15; C type names written as kpp's: int16_t as i16 2; C++ names kept to their file written private 3; fallthrough added 1; implicit added 1; includes removed 25; name macros written out 21; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 4; std::chrono renamed 2; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; trailing break removed 12;
## src/stdafx.kpp
- stdafx.h: #if 31; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; a path's native() given to a narrow string parameter written string() (kpp's path is wide on every target) 1; forward declarations removed 4; includes removed 23; includes to imports 12; lines dropped by #if 45; local function-like macro 3; macro known 2; macro to constant 3; macro todo 1; source_location::current() to caller 2; spliced macros 6; std renamed 10; std::literals (no mapping) 1; todo 15;
  - TODO 13: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 19: #ifdef _MSC_VER: _MSC_VER defined by no build flag and no converted file it includes, so undefined
  - TODO 36: #if defined(__HAIKU__): __HAIKU__ defined by no build flag and no converted file it includes, so undefined
  - TODO 79: #if defined(UNIX) || defined(__MINGW32__): __MINGW32__ defined by no build flag and no converted file it includes, so undefined
  - TODO 84: #if defined(__GNUC__) || (defined(__clang__) && !defined(_MSC_VER)): _MSC_VER defined by no build flag and no converted file it includes, so undefined
  - TODO 88: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 92: #if defined(_MSC_VER): _MSC_VER defined by no build flag and no converted file it includes, so undefined
  - TODO 100: #if defined(_MSC_VER): _MSC_VER defined by no build flag and no converted file it includes, so undefined
  - TODO 159: #if !defined(STRGEN) && !defined(SETTINGSGEN): SETTINGSGEN, STRGEN defined by no build flag and no converted file it includes, so undefined
  - TODO 160: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 181: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 217: #if !defined(_DEBUG) || defined(NO_DEBUG_INLINE): NO_DEBUG_INLINE defined by no build flag and no converted file it includes, so undefined
  - TODO 224: macro debug_inline kept as a comment
  - TODO 235: #if (!defined(UNIX) && !defined(__HAIKU__)) || defined(__QNXNTO__) || defined(__CYGWIN__): __CYGWIN__, __HAIKU__, __QNXNTO__ defined by no build flag and no converted file it includes, so undefined
  - TODO 244: #if defined(WITH_PERSONAL_DIR) && defined(UNIX) && !defined(__APPLE__) && !defined(__EMSCRIPTEN__): __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/story.kpp
- story.cpp: C type names written as kpp's: size_t as usize 10; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 6; C++ names kept to their file written private 2; includes removed 17; labels joined into one label listing their values 2; local macro expanded 2; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 2; std renamed 2; trailing break removed 10;
## src/story_base.kpp
- story_base.h: #if 1; C type names written as kpp's: uint32_t as u32 8; C type names written as kpp's: uint8_t as u8 4; implicit added 2; includes removed 7; spliced macros 1;
## src/story_cmd.kpp
- story_cmd.h: #if 1; forward declarations removed 9; includes removed 4; local macro expanded 9; spliced macros 1; std renamed 11;
## src/story_gui.kpp
- story_gui.cpp: C type names written as kpp's: int as i32 33; C type names written as kpp's: int32_t as i32 5; C type names written as kpp's: size_t as usize 6; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 4; default arguments carried from declarations 2; forward declarations removed 1; includes removed 21; labels joined into one label listing their values 11; name macros written out 16; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 28; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 16; trailing break removed 17;
## src/story_type.kpp
- story_type.h: #if 1; C type names written as kpp's: uint16_t as u16 2; forward declarations removed 3; includes removed 1; spliced macros 1;
## src/strgen/strgen.kpp
- strgen.h: #if 1; C type names written as kpp's: size_t as usize 15; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 7; implicit added 1; includes removed 6; local function-like macro 3; spliced macros 1; std renamed 35; structs written as classes (design.md "struct and class"): a virtual function 3;
## src/strgen/strgen_base.kpp
- strgen_base.cpp: C type names written as kpp's: size_t as usize 37; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 7; C type names written as kpp's: uint8_t as u8 12; C++ names kept to their file written private 14; __VA_OPT__ of a variadic macro's arguments written out 30; __VA_OPT__ of no variadic arguments dropped 10; default arguments carried from declarations 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 9; fmt::format calls in macro expansions written toString(pieces) 40; forward declarations removed 2; implicit added 1; includes removed 10; local macro expanded 41; std renamed 60; std::ranges algorithms renamed 2; this-> added 1;
## src/string.kpp
- string.cpp: #if 17; C type names written as kpp's: int as i32 13; C type names written as kpp's: ptrdiff_t as i64 3; C type names written as kpp's: size_t as usize 12; C type names written as kpp's: uint8_t as u8 2; C type names written as kpp's: unsigned char as u8 1; C++ names kept to their file written private 7; __VA_OPT__ of no variadic arguments dropped 1; calls of the program's {fmt} format functions written with pieces 1; default arguments carried from declarations 5; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 10; labels joined into one label listing their values 4; lines dropped by #if 204; local macro expanded 1; std renamed 88; todo 17;
  - TODO 20: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 24: #ifdef WITH_UNISCRIBE: WITH_UNISCRIBE defined by no build flag and no converted file it includes, so undefined
  - TODO 28: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 59: #if defined(STRGEN) || defined(SETTINGSGEN): SETTINGSGEN, STRGEN defined by no build flag and no converted file it includes, so undefined
  - TODO 444: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 452: #if defined(_WIN32) && !defined(STRGEN) && !defined(SETTINGSGEN): SETTINGSGEN, STRGEN, _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 457: #if defined(WITH_COCOA) && !defined(STRGEN) && !defined(SETTINGSGEN): SETTINGSGEN, STRGEN defined by no build flag and no converted file it includes, so undefined
  - TODO 466: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 508: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 513: #if defined(_WIN32) && !defined(STRGEN) && !defined(SETTINGSGEN): SETTINGSGEN, STRGEN, _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 518: #if defined(WITH_COCOA) && !defined(STRGEN) && !defined(SETTINGSGEN): SETTINGSGEN, STRGEN defined by no build flag and no converted file it includes, so undefined
  - TODO 535: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 540: #if defined(_WIN32) && !defined(STRGEN) && !defined(SETTINGSGEN): SETTINGSGEN, STRGEN, _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 545: #if defined(WITH_COCOA) && !defined(STRGEN) && !defined(SETTINGSGEN): SETTINGSGEN, STRGEN defined by no build flag and no converted file it includes, so undefined
  - TODO 603: #ifdef WITH_UNISCRIBE: WITH_UNISCRIBE defined by no build flag and no converted file it includes, so undefined
  - TODO 610: #elif defined(WITH_ICU_I18N): WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 840: #if defined(WITH_COCOA) && !defined(STRGEN) && !defined(SETTINGSGEN): SETTINGSGEN, STRGEN defined by no build flag and no converted file it includes, so undefined
## src/string_base.kpp
- string_base.h: #if 1; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint8_t as u8 1; spliced macros 1; std renamed 2;
## src/string_func.kpp
- string_func.h: #if 1; C type names written as kpp's: uint16_t as u16 1; forward declarations removed 21; includes removed 1; labels joined into one label listing their values 6; spliced macros 1; std renamed 42;
## src/string_type.kpp
- string_type.h: #if 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 3; includes removed 1; macro to constant 2; spliced macros 1; static dropped from a header declaration 7; std renamed 9;
## src/stringfilter.kpp
- stringfilter.cpp: C++ names kept to their file written private 4; includes removed 6; std renamed 5;
## src/stringfilter_type.kpp
- stringfilter_type.h: #if 1; implicit added 1; spliced macros 1; std renamed 4; structs written as classes (design.md "struct and class"): a private or protected member 1;
## src/strings.kpp
- strings.cpp: #if 8; C type names written as kpp's: double as f64 1; C type names written as kpp's: int as i32 9; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int64_t as i64 49; C type names written as kpp's: size_t as usize 14; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint32_t as u32 11; C type names written as kpp's: uint64_t as u64 19; C type names written as kpp's: uint8_t as u8 11; C type names written as kpp's: unsigned int as u32 2; C++ names kept to their file written private 45; __VA_OPT__ of a variadic macro's arguments written out 10; __VA_OPT__ of no variadic arguments dropped 2; comment between labels joined into one moved above the label 8; default arguments carried from declarations 12; do/while statement macros written without the wrapper 8; fallthrough added 4; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 10; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 1; fmt::format calls in macro expansions written toString(pieces) 12; fmt::format_to calls written formatTo(iterator, pieces) 9; forward declarations removed 3; functions declared extern in a body removed 1; includes removed 37; labels joined into one label listing their values 15; lines dropped by #if 54; local macro expanded 25; name macros written out 4; std renamed 131; std::get_if on a union enum 1; std::ranges algorithms renamed 1; string macros written out 1; todo 7; trailing break removed 79;
  - TODO 57: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 2106: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 2116: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 2149: #if !(defined(_WIN32) || defined(__APPLE__)): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 2400: #if defined(WITH_FREETYPE) || defined(_WIN32) || defined(WITH_COCOA): WITH_FREETYPE, _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 2447: #if !(defined(WITH_ICU_I18N) && defined(WITH_HARFBUZZ)) && !defined(WITH_UNISCRIBE) && !defined(WITH_COCOA): WITH_HARFBUZZ, WITH_ICU_I18N, WITH_UNISCRIBE defined by no build flag and no converted file it includes, so undefined
  - TODO 136: std::visit on a variant the converter could not tell: left as written
## src/strings_func.kpp
- strings_func.h: #if 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: uint64_t as u64 1; forward declarations removed 16; includes removed 3; name macros written out 2; spliced macros 1; static dropped from a header declaration 2; std renamed 24; std::array<T, N>({...}) written as the array's braces, std::Array<T, N>{{...}} 1;
## src/strings_internal.kpp
- strings_internal.h: #if 1; C type names written as kpp's: size_t as usize 15; C type names written as kpp's: uint64_t as u64 7; forward declarations removed 7; implicit added 1; includes removed 3; spliced macros 1; std renamed 22; std::visit on a union enum 2; this-> added 2;
## src/strings_type.kpp
- strings_type.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint64_t as u64 4; C type names written as kpp's: uint8_t as u8 2; explicit removed 1; friend declarations kept 4; implicit added 8; includes removed 3; spliced macros 1; static dropped from a header declaration 14; std renamed 20; std::variant to union enum 1;
## src/subsidy.kpp
- subsidy.cpp: C type names written as kpp's: int as i32 6; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 4; forward declarations removed 1; includes removed 23; local macro expanded 1; name macros written out 1; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 18; std::ranges algorithms renamed 1; trailing break removed 10;
## src/subsidy_base.kpp
- subsidy_base.h: #if 1; C type names written as kpp's: uint16_t as u16 2; implicit added 1; includes removed 5; spliced macros 1; static dropped from a header declaration 6;
## src/subsidy_cmd.kpp
- subsidy_cmd.h: #if 1; forward declarations removed 1; includes removed 4; local macro expanded 1; spliced macros 1; std renamed 1;
## src/subsidy_func.kpp
- subsidy_func.h: #if 1; forward declarations removed 3; includes removed 4; spliced macros 1;
## src/subsidy_gui.kpp
- subsidy_gui.cpp: C type names written as kpp's: int as i32 7; C++ names kept to their file written private 2; includes removed 12; name macros written out 16; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 3; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 2; trailing break removed 4;
## src/subsidy_type.kpp
- subsidy_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 1; includes removed 2; spliced macros 1;
## src/survey.kpp
- survey.h: #if 1; forward declarations removed 14; includes removed 1; spliced macros 1; std renamed 1;
- survey.cpp: #if 27; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint64_t as u64 1; C++ names kept to their file written private 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 12; fmt fields with options of a class whose formatter writes a member's value written that value's (`{:x}` of a TileIndex: hex(tile.base())) 2; fmt::format calls written toString(pieces) 15; fmt::join(range, separator) written std::join(range, separator) 3; includes removed 26; includes to imports 5; lines dropped by #if 23; local macro expanded 2; std renamed 48; std::chrono renamed 3; todo 16; trait class to its value 4;
  - TODO 43: #ifdef WITH_ALLEGRO: WITH_ALLEGRO defined by no build flag and no converted file it includes, so undefined
  - TODO 46: #ifdef WITH_FONTCONFIG: WITH_FONTCONFIG defined by no build flag and no converted file it includes, so undefined
  - TODO 54: #ifdef WITH_FREETYPE: WITH_FREETYPE defined by no build flag and no converted file it includes, so undefined
  - TODO 58: #ifdef WITH_HARFBUZZ: WITH_HARFBUZZ defined by no build flag and no converted file it includes, so undefined
  - TODO 61: #ifdef WITH_ICU_I18N: WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 67: #ifdef WITH_LZO: WITH_LZO defined by no build flag and no converted file it includes, so undefined
  - TODO 82: #ifndef DOXYGEN_API: DOXYGEN_API defined by no build flag and no converted file it includes, so undefined
  - TODO 172: #if defined(_WIN32) && !defined(DEDICATED): DEDICATED, _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 189: #if defined(_MSC_VER): _MSC_VER defined by no build flag and no converted file it includes, so undefined
  - TODO 227: #ifdef DEDICATED: DEDICATED defined by no build flag and no converted file it includes, so undefined
  - TODO 398: #ifdef WITH_ALLEGRO: WITH_ALLEGRO defined by no build flag and no converted file it includes, so undefined
  - TODO 402: #ifdef WITH_FONTCONFIG: WITH_FONTCONFIG defined by no build flag and no converted file it includes, so undefined
  - TODO 407: #ifdef WITH_FREETYPE: WITH_FREETYPE defined by no build flag and no converted file it includes, so undefined
  - TODO 416: #if defined(WITH_HARFBUZZ): WITH_HARFBUZZ defined by no build flag and no converted file it includes, so undefined
  - TODO 420: #if defined(WITH_ICU_I18N): WITH_ICU_I18N defined by no build flag and no converted file it includes, so undefined
  - TODO 433: #ifdef WITH_LZO: WITH_LZO defined by no build flag and no converted file it includes, so undefined
## src/table/airport_defaults.kpp
- airport_defaults.h: #if 1; #undef removed 3; includes removed 1; local function-like macro 3; local macro expanded 12; spliced macros 1; static dropped from a header declaration 18; std renamed 18;
## src/table/airport_movement.kpp
- airport_movement.h: #if 1; #undef removed 1; C type names written as kpp's: uint8_t as u8 19; includes removed 2; spliced macros 3; static dropped from a header declaration 45;
## src/table/airporttile_ids.kpp
- airporttile_ids.h: #if 1; C type names written as kpp's: uint8_t as u8 1; spliced macros 1;
## src/table/airporttiles.kpp
- airporttiles.h: #if 1; local macro expanded 1; spliced macros 1; static dropped from a header declaration 1;
## src/table/animcursors.kpp
- animcursors.h: static dropped from a header declaration 6; std renamed 1;
## src/table/autorail.kpp
- autorail.h: #undef removed 1; C type names written as kpp's: int as i32 1; local function-like macro 1; local macro expanded 24; static dropped from a header declaration 2; std renamed 1;
## src/table/bridge_land.kpp
- bridge_land.h: includes removed 1; static dropped from a header declaration 73; std renamed 15;
## src/table/build_industry.kpp
- build_industry.h: #if 1; #undef removed 1; C type names written as kpp's: uint8_t as u8 5; local function-like macro 1; local macro expanded 37; spliced macros 1; static dropped from a header declaration 102; std renamed 41;
## src/table/cargo_const.kpp
- cargo_const.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 2; anonymous std::variant types to union enum 1; includes removed 2; local function-like macro 6; local macro expanded 35; static dropped from a header declaration 2; std renamed 3; todo 1;
  - TODO 11: #ifndef CHECK_UNUSED_STRINGS: CHECK_UNUSED_STRINGS defined by no build flag and no converted file it includes, so undefined
## src/table/clear_land.kpp
- clear_land.h: C type names written as kpp's: uint8_t as u8 4; includes removed 1; static dropped from a header declaration 10;
## src/table/company_face.kpp
- company_face.h: #if 1; C type names written as kpp's: uint64_t as u64 2; includes removed 2; spliced macros 1; static dropped from a header declaration 5; std renamed 10;
## src/table/control_codes.kpp
- control_codes.h: #if 1; C type names written as kpp's: uint16_t as u16 1; spliced macros 1;
## src/table/elrail_data.kpp
- elrail_data.h: #if 1; C type names written as kpp's: int8_t as i8 8; C type names written as kpp's: uint8_t as u8 12; macro to constant 1; spliced macros 1; static dropped from a header declaration 23; std renamed 4;
## src/table/engines.kpp
- engines.h: #if 1; #undef removed 32; includes removed 1; local function-like macro 10; local macro expanded 512; macro to constant 1; macro todo 17; name macros written out 949; spliced macros 7; static dropped from a header declaration 5; todo 17;
  - TODO 91: macro T kept as a comment
  - TODO 93: macro A kept as a comment
  - TODO 95: macro S kept as a comment
  - TODO 97: macro Y kept as a comment
  - TODO 388: macro M kept as a comment
  - TODO 389: macro W kept as a comment
  - TODO 390: macro G kept as a comment
  - TODO 391: macro S kept as a comment
  - TODO 392: macro D kept as a comment
  - TODO 393: macro E kept as a comment
  - TODO 394: macro N kept as a comment
  - TODO 395: macro V kept as a comment
  - TODO 397: macro A kept as a comment
  - TODO 404: macro RC_S kept as a comment
  - TODO 405: macro RC_D kept as a comment
  - TODO 406: macro RC_E kept as a comment
  - TODO 407: macro RC_W kept as a comment
## src/table/genland.kpp
- genland.h: static dropped from a header declaration 1;
## src/table/heightmap_colours.kpp
- heightmap_colours.h: C type names written as kpp's: uint32_t as u32 3; local macro expanded 320; static dropped from a header declaration 3;
## src/table/industry_land.kpp
- industry_land.h: #undef removed 2; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint8_t as u8 7; local function-like macro 2; local macro expanded 750; static dropped from a header declaration 7;
## src/table/landscape_sprite.kpp
- landscape_sprite.h: static dropped from a header declaration 3; std renamed 3;
## src/table/newgrf_debug_data.kpp
- newgrf_debug_data.h: #undef removed 2; C type names written as kpp's: int32_t as i32 3; C type names written as kpp's: uint32_t as u32 106; includes removed 4; local function-like macro 13; local macro expanded 263; name macros written out 12; static dropped from a header declaration 34; std renamed 56;
## src/table/object_land.kpp
- object_land.h: #undef removed 8; includes removed 1; local function-like macro 4; local macro expanded 34; macro todo 4; name macros written out 17; static dropped from a header declaration 13; todo 4;
  - TODO 112: macro T kept as a comment
  - TODO 114: macro A kept as a comment
  - TODO 116: macro S kept as a comment
  - TODO 118: macro Y kept as a comment
## src/table/palette_convert.kpp
- palette_convert.h: C type names written as kpp's: uint8_t as u8 2; static dropped from a header declaration 1;
## src/table/palettes.kpp
- palettes.h: #undef removed 1; local function-like macro 1; local macro expanded 311; static dropped from a header declaration 7;
## src/table/pricebase.kpp
- pricebase.h: static dropped from a header declaration 1;
## src/table/railtypes.kpp
- railtypes.h: #if 1; includes removed 1; spliced macros 1; static dropped from a header declaration 1;
## src/table/road_land.kpp
- road_land.h: #undef removed 3; local function-like macro 2; local macro expanded 58; spliced macros 1; spliced macros written out 21; static dropped from a header declaration 11;
## src/table/roadtypes.kpp
- roadtypes.h: #if 1; includes removed 1; spliced macros 1; static dropped from a header declaration 1;
## src/table/roadveh_movement.kpp
- roadveh_movement.h: C type names written as kpp's: uint8_t as u8 1; static dropped from a header declaration 59;
## src/table/settings.kpp
- settings.h: #if 28; C type names written as kpp's: size_t as usize 439; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 42; includes removed 1; lines dropped by #if 8; local function-like macro 18; local macro expanded 439; static dropped from a header declaration 76; std renamed 494; std::variant constructions in an alternative written U(U::Tag, ...) in a macro's expansion 439; todo 3;
  - TODO 386: #ifdef DEDICATED: DEDICATED defined by no build flag and no converted file it includes, so undefined
  - TODO 389: #ifndef DEDICATED: DEDICATED defined by no build flag and no converted file it includes, so undefined
  - TODO 673: #if defined(_WIN32) && !defined(DEDICATED): DEDICATED, _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/table/signal_data.kpp
- signal_data.h: C type names written as kpp's: uint8_t as u8 3;
## src/table/sprites.kpp
- sprites.h: #if 1; C type names written as kpp's: uint16_t as u16 33; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 11; includes removed 2; spliced macros 1; static dropped from a header declaration 1278;
## src/table/station_land.kpp
- station_land.h: #undef removed 7; C type names written as kpp's: int8_t as i8 18; local function-like macro 7; local macro expanded 389; static dropped from a header declaration 33; std renamed 2;
## src/table/strgen_tables.kpp
- strgen_tables.h: C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 4; includes removed 1; static dropped from a header declaration 4; std renamed 175;
## src/table/string_colours.kpp
- string_colours.h: static dropped from a header declaration 1;
## src/table/strings.kpp
- strings.h: #if 1; spliced macros 1; static dropped from a header declaration 4823;
## src/table/town_land.kpp
- town_land.h: #undef removed 2; local function-like macro 2; local macro expanded 1872; static dropped from a header declaration 1;
## src/table/townname.kpp
- townname.h: C type names written as kpp's: uint8_t as u8 6; includes removed 1; static dropped from a header declaration 106; std renamed 102;
## src/table/track_data.kpp
- track_data.h:
## src/table/track_land.kpp
- track_land.h: #undef removed 1; local function-like macro 1; local macro expanded 6; static dropped from a header declaration 4;
## src/table/train_sprites.kpp
- train_sprites.h: C type names written as kpp's: uint8_t as u8 3; local macro expanded 6; static dropped from a header declaration 4;
## src/table/tree_land.kpp
- tree_land.h: #if 1; C type names written as kpp's: uint8_t as u8 3; spliced macros 1; static dropped from a header declaration 4;
## src/table/unicode.kpp
- unicode.h: C type names written as kpp's: uint8_t as u8 2; static dropped from a header declaration 2;
## src/table/water_land.kpp
- water_land.h: #undef removed 2; C type names written as kpp's: uint8_t as u8 6; local function-like macro 2; local macro expanded 46; static dropped from a header declaration 7;
## src/tar_type.kpp
- tar_type.h: #if 1; C type names written as kpp's: size_t as usize 2; includes removed 2; spliced macros 1; std renamed 8;
## src/terraform_cmd.kpp
- terraform_cmd.h: #if 1; forward declarations removed 4; includes removed 3; local macro expanded 2; spliced macros 1; std renamed 4;
- terraform_cmd.cpp: C type names written as kpp's: int as i32 17; C type names written as kpp's: uint32_t as u32 2; C++ names kept to their file written private 5; includes removed 17; std renamed 15; trailing break removed 3;
## src/terraform_gui.kpp
- terraform_gui.h: #if 1; forward declarations removed 2; includes removed 1; spliced macros 1;
- terraform_gui.cpp: C type names written as kpp's: int as i32 9; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: int8_t as i8 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 11; default arguments carried from declarations 1; fallthrough added 2; includes removed 33; labels joined into one label listing their values 12; name macros written out 11; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 10; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2; trailing break removed 56;
## src/tests/alternating_iterator.kpp
- alternating_iterator.cpp: C type names written as kpp's: int as i32 5; includes removed 4; local macro expanded 16; std renamed 7; std::ranges algorithms renamed 1;
## src/tests/bitmath_func.kpp
- bitmath_func.cpp: includes removed 4; local macro expanded 7; std renamed 1;
## src/tests/enum_over_optimisation.kpp
- enum_over_optimisation.cpp: C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint8_t as u8 1; includes removed 4; local macro expanded 7;
## src/tests/flatset_type.kpp
- flatset_type.cpp: C type names written as kpp's: uint8_t as u8 2; includes removed 5; local macro expanded 32; std renamed 1; std::ranges algorithms renamed 2;
## src/tests/history_func.kpp
- history_func.cpp: C type names written as kpp's: uint16_t as u16 6; C type names written as kpp's: uint32_t as u32 2; includes removed 5; local macro expanded 18; std renamed 7;
## src/tests/landscape_partial_pixel_z.kpp
- landscape_partial_pixel_z.cpp: C type names written as kpp's: int as i32 5; includes removed 5; local macro expanded 76; std renamed 1;
## src/tests/math_func.kpp
- math_func.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: int64_t as i64 10; C type names written as kpp's: int8_t as i8 11; C type names written as kpp's: uint64_t as u64 16; C type names written as kpp's: uint8_t as u8 10; includes removed 4; local macro expanded 48; std renamed 13;
## src/tests/mock_environment.kpp
- mock_environment.h: #if 1; includes removed 2; spliced macros 1;
## src/tests/mock_fontcache.kpp
- mock_fontcache.h: #if 1; implicit added 1; includes removed 2; spliced macros 1; std renamed 2;
## src/tests/mock_spritecache.kpp
- mock_spritecache.h: #if 1; forward declarations removed 1; spliced macros 1;
- mock_spritecache.cpp: C type names written as kpp's: uint32_t as u32 1; C++ names kept to their file written private 1; includes removed 6; std renamed 2;
## src/tests/overflowsafe_type.kpp
- overflowsafe_type.cpp: includes removed 4; local macro expanded 18;
## src/tests/string_builder.kpp
- string_builder.cpp: C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint64_t as u64 2; includes removed 4; local macro expanded 12; std renamed 3;
## src/tests/string_consumer.kpp
- string_consumer.cpp: C type names written as kpp's: int32_t as i32 141; C type names written as kpp's: int64_t as i64 45; C type names written as kpp's: uint32_t as u32 145; C type names written as kpp's: uint64_t as u64 44; includes removed 5; local macro expanded 432; std renamed 208;
## src/tests/string_func.kpp
- string_func.cpp: C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 6; forward declarations removed 2; includes removed 9; local macro expanded 179; std renamed 137;
## src/tests/string_inplace.kpp
- string_inplace.cpp: includes removed 4; local macro expanded 27; std renamed 1;
## src/tests/test_main.kpp
- test_main.cpp: includes removed 2; spliced macros 2;
## src/tests/test_network_crypto.kpp
- test_network_crypto.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 6; implicit added 2; includes removed 7; local macro expanded 29; std renamed 28; std::ranges algorithms renamed 1;
## src/tests/test_script_admin.kpp
- test_script_admin.cpp: C++ names kept to their file written private 2; fmt::format calls written toString(pieces) 1; forward declarations removed 1; includes removed 11; local macro expanded 49; std renamed 43;
## src/tests/test_window_desc.kpp
- test_window_desc.cpp: C type names written as kpp's: int as i32 1; C++ names kept to their file written private 1; fixture test bodies 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 6; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 6; local macro expanded 18; std renamed 24;
## src/tests/tilearea.kpp
- tilearea.cpp: C type names written as kpp's: size_t as usize 2; C++ names kept to their file written private 2; includes removed 6; local macro expanded 11; std renamed 4;
## src/tests/utf8.kpp
- utf8.cpp: includes removed 4; local macro expanded 97; std renamed 24;
## src/textbuf.kpp
- textbuf.cpp: C type names written as kpp's: int as i32 1; C type names written as kpp's: size_t as usize 11; C type names written as kpp's: uint16_t as u16 25; includes removed 9; labels joined into one label listing their values 12; std renamed 18; this-> added 1; trailing break removed 6;
## src/textbuf_gui.kpp
- textbuf_gui.h: #if 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 3; includes removed 3; spliced macros 1; static dropped from a header declaration 1; std renamed 3;
## src/textbuf_type.kpp
- textbuf_type.h: #if 1; C type names written as kpp's: size_t as usize 3; C type names written as kpp's: uint16_t as u16 17; C type names written as kpp's: uint8_t as u8 1; explicit removed 1; includes removed 2; spliced macros 1; std renamed 14; structs written as classes (design.md "struct and class"): a private or protected member 1;
## src/texteff.kpp
- texteff.hpp: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 11; includes removed 3; spliced macros 1; static dropped from a header declaration 1;
- texteff.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 1; includes removed 9; std renamed 12; std::chrono renamed 1; std::ranges algorithms renamed 1;
## src/textfile_gui.kpp
- textfile_gui.h: #if 1; C type names written as kpp's: int as i32 11; C type names written as kpp's: size_t as usize 9; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 1; implicit added 1; includes removed 5; name macros written out 6; spliced macros 1; std renamed 22; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
- textfile_gui.cpp: #if 10; C type names written as kpp's: int as i32 27; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 14; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 7; __VA_OPT__ of a variadic macro's arguments written out 4; do/while statement macros written without the wrapper 4; fmt fields of a text's precision written std::codePoints(text, n): that many code points, as fmt counts them 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 5; fmt::format calls in macro expansions written toString(pieces) 4; fmt::format calls written toString(pieces) 3; forward declarations removed 1; includes removed 18; includes to imports 2; local macro expanded 4; name macros written out 11; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 90; std::ranges algorithms renamed 4; std::string += written << 3; string macros written out 3; trailing break removed 14;
## src/textfile_type.kpp
- textfile_type.h: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; local macro expanded 1; spliced macros 1; std renamed 4; trait class to its type 2;
## src/tgp.kpp
- tgp.h: #if 1; forward declarations removed 2; spliced macros 1;
- tgp.cpp: #if 1; #undef removed 1; C type names kept: long 3; C type names written as kpp's: double as f64 49; C type names written as kpp's: float as f32 11; C type names written as kpp's: int as i32 80; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int64_t as i64 4; C type names written as kpp's: size_t as usize 5; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 33; bare <cmath> calls written std:: 8; forward declarations removed 1; includes removed 7; local function-like macro 1; local macro expanded 32; macro use rewritten 7; std renamed 47; std::ranges algorithms renamed 1; this-> added 2; trailing break removed 8;
## src/thread.kpp
- thread.h: #if 1; C type names written as kpp's: int as i32 1; __VA_OPT__ of a variadic macro's arguments written out 2; do/while statement macros written without the wrapper 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 2; fmt::format calls in macro expansions written toString(pieces) 2; forward declarations removed 1; includes removed 6; local macro expanded 2; spliced macros 1; std renamed 20; std::chrono renamed 1;
## src/tile_cmd.kpp
- tile_cmd.h: #if 1; C type names written as kpp's: int as i32 6; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 4; includes removed 9; spliced macros 1; std renamed 9;
## src/tile_map.kpp
- tile_map.h: #if 1; C type names written as kpp's: int as i32 7; C type names written as kpp's: uint8_t as u8 2; forward declarations removed 5; includes removed 4; name macros written out 3; spliced macros 1; static dropped from a header declaration 3; std renamed 5;
- tile_map.cpp: C type names written as kpp's: int as i32 26; C++ names kept to their file written private 1; default arguments carried from declarations 1; includes removed 3; std renamed 35;
## src/tile_type.kpp
- tile_type.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: int64_t as i64 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 2; includes removed 1; spliced macros 1; static dropped from a header declaration 18;
## src/tilearea.kpp
- tilearea.cpp: includes removed 3;
## src/tilearea_airport.kpp
- tilearea_airport.h: #if 1; C type names written as kpp's: ptrdiff_t as i64 1; implicit added 1; includes removed 2; spliced macros 1; std renamed 3; this-> added 1;
## src/tilearea_airportlayout.kpp
- tilearea_airportlayout.h: #if 1; C type names written as kpp's: ptrdiff_t as i64 1; includes removed 1; spliced macros 1; std renamed 8; this-> added 1;
## src/tilearea_bitmap.kpp
- tilearea_bitmap.h: #if 1; C type names written as kpp's: ptrdiff_t as i64 1; explicit removed 1; implicit added 1; includes removed 1; spliced macros 1; std renamed 7;
- tilearea_bitmap.cpp: C type names written as kpp's: size_t as usize 2; implicit added 1; includes removed 3; std::ranges algorithms renamed 1;
## src/tilearea_diagonal.kpp
- tilearea_diagonal.h: #if 1; C type names written as kpp's: int as i32 4; C type names written as kpp's: int16_t as i16 4; C type names written as kpp's: ptrdiff_t as i64 1; explicit removed 1; implicit added 1; includes removed 1; spliced macros 1; std renamed 5;
- tilearea_diagonal.cpp: C type names written as kpp's: int as i32 8; includes removed 3; std renamed 4;
## src/tilearea_orthogonal.kpp
- tilearea_orthogonal.h: #if 1; C type names written as kpp's: int as i32 4; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: uint16_t as u16 4; explicit removed 1; implicit added 1; includes removed 1; spliced macros 1; std renamed 5;
- tilearea_orthogonal.cpp: C type names written as kpp's: int as i32 13; includes removed 3; std renamed 24;
## src/tilearea_spiral.kpp
- tilearea_spiral.h: #if 1; C type names written as kpp's: ptrdiff_t as i64 1; includes removed 3; spliced macros 1; std renamed 5; this-> added 1;
- tilearea_spiral.cpp: includes removed 4; this-> added 1;
## src/tilearea_type.kpp
- tilearea_type.h: #if 1; forward declarations removed 1; includes removed 4; spliced macros 1;
## src/tilearea_wrapper.kpp
- tilearea_wrapper.h: #if 1; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 4; implicit added 4; includes removed 1; spliced macros 1; std renamed 21; std::variant to union enum 2; std::visit on a union enum 4;
## src/tilehighlight_func.kpp
- tilehighlight_func.h: #if 1; forward declarations removed 12; includes removed 2; spliced macros 1;
## src/tilehighlight_type.kpp
- tilehighlight_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 2; includes removed 4; local macro expanded 1; name macros written out 9; spliced macros 1;
## src/timer/timer.kpp
- timer.h: #if 1; friend declarations kept 1; implicit added 1; includes removed 1; spliced macros 1; std renamed 8; typename dropped 7;
## src/timer/timer_game_calendar.kpp
- timer_game_calendar.h: #if 1; C type names written as kpp's: int as i32 3; C type names written as kpp's: uint16_t as u16 1; includes removed 1; spliced macros 1;
- timer_game_calendar.cpp: #if 1; C type names written as kpp's: uint16_t as u16 3; includes removed 7; std renamed 2;
## src/timer/timer_game_common.kpp
- timer_game_common.h: #if 1; C type names written as kpp's: int as i32 4; C type names written as kpp's: int32_t as i32 5; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 4; includes removed 1; spliced macros 1; std renamed 1;
- timer_game_common.cpp: #undef removed 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint16_t as u16 15; C++ names kept to their file written private 14; includes removed 5; local function-like macro 1; local macro expanded 366;
## src/timer/timer_game_economy.kpp
- timer_game_economy.h: #if 1; C type names written as kpp's: int as i32 2; includes removed 1; spliced macros 1;
- timer_game_economy.cpp: #if 1; C type names written as kpp's: int as i32 2; includes removed 8;
## src/timer/timer_game_realtime.kpp
- timer_game_realtime.h: #if 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; spliced macros 1; std renamed 1; std::chrono renamed 4;
- timer_game_realtime.cpp: #if 1; includes removed 5; std::chrono renamed 2;
## src/timer/timer_game_tick.kpp
- timer_game_tick.h: #if 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; spliced macros 1; std renamed 1;
- timer_game_tick.cpp: #if 1; includes removed 4;
## src/timer/timer_manager.kpp
- timer_manager.h: #if 3; forward declarations removed 1; spliced macros 1; std renamed 2; typename dropped 2;
## src/timer/timer_window.kpp
- timer_window.h: #if 1; includes removed 1; spliced macros 1; static dropped from a header declaration 1; std::chrono renamed 4;
- timer_window.cpp: #if 1; includes removed 4; std::chrono renamed 2;
## src/timetable.kpp
- timetable.h: #if 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 5; includes removed 4; spliced macros 1; static dropped from a header declaration 1; std renamed 1;
## src/timetable_cmd.kpp
- timetable_cmd.h: #if 1; forward declarations removed 5; includes removed 4; local macro expanded 5; spliced macros 1; std renamed 5;
- timetable_cmd.cpp: C type names written as kpp's: int as i32 13; C type names written as kpp's: uint16_t as u16 3; C++ names kept to their file written private 2; includes removed 12; std renamed 5; trailing break removed 15;
## src/timetable_gui.kpp
- timetable_gui.cpp: C type names written as kpp's: int as i32 20; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint64_t as u64 4; C++ names kept to their file written private 5; [[fallthrough]] written as fallthrough 1; includes removed 23; name macros written out 46; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 18; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 5; trailing break removed 23;
## src/toolbar_gui.kpp
- toolbar_gui.h: #if 1; C type names written as kpp's: int32_t as i32 1; forward declarations removed 4; includes removed 2; spliced macros 1;
- toolbar_gui.cpp: C type names written as kpp's: int as i32 63; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint8_t as u8 6; C++ names kept to their file written private 110; implicit added 2; includes removed 64; labels joined into one label listing their values 5; local macro expanded 6; name macros written out 13; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 66; std::chrono renamed 2; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 2; this-> added 1; trailing break removed 132;
## src/town.kpp
- town.h: #if 1; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 14; C type names written as kpp's: uint32_t as u32 12; C type names written as kpp's: uint8_t as u8 12; forward declarations removed 27; implicit added 3; includes removed 7; spliced macros 1; static dropped from a header declaration 6; std renamed 39; std::ranges algorithms renamed 4; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a private or protected member 1;
## src/town_cmd.kpp
- town_cmd.h: #if 1; C type names written as kpp's: uint16_t as u16 1; forward declarations removed 14; includes removed 4; local macro expanded 11; spliced macros 1; std renamed 14;
- town_cmd.cpp: #if 1; C type names written as kpp's: int as i32 41; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 10; C type names written as kpp's: uint16_t as u16 17; C type names written as kpp's: uint32_t as u32 22; C type names written as kpp's: uint64_t as u64 6; C type names written as kpp's: uint8_t as u8 24; C++ names kept to their file written private 84; [[fallthrough]] written as fallthrough 3; default arguments carried from declarations 2; fallthrough added 4; forward declarations removed 5; includes removed 62; labels joined into one label listing their values 11; local macro expanded 5; name macros written out 6; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 2; std renamed 79; trailing break removed 58;
## src/town_gui.kpp
- town_gui.cpp: C type names written as kpp's: int as i32 78; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 3; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 15; [[fallthrough]] written as fallthrough 1; continuation lines moved to keep their alignment 5; fallthrough moved out of the block ending its case 1; fmt::format calls written toString(pieces) 1; implicit added 1; includes removed 44; labels joined into one label listing their values 7; name macros written out 63; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 6; std renamed 55; std::chrono renamed 3; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a virtual function 5; this-> added 11; trailing break removed 41;
## src/town_kdtree.kpp
- town_kdtree.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint16_t as u16 2; includes removed 2; spliced macros 1;
## src/town_map.kpp
- town_map.h: #if 1; C type names written as kpp's: uint8_t as u8 14; includes removed 3; spliced macros 1;
## src/town_type.kpp
- town_type.h: #if 1; C type names written as kpp's: int as i32 39; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 6; forward declarations removed 1; includes removed 2; spliced macros 1; static dropped from a header declaration 40;
## src/townname.kpp
- townname.cpp: C type names written as kpp's: int as i32 14; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 12; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 33; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 28; default arguments carried from declarations 2; implicit added 1; includes removed 9; labels joined into one label listing their values 1; name macros written out 5; std renamed 277; trailing break removed 3;
## src/townname_func.kpp
- townname_func.h: #if 1; forward declarations removed 4; includes removed 2; spliced macros 1; std renamed 2;
## src/townname_type.kpp
- townname_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; implicit added 2; includes removed 2; spliced macros 1; std renamed 2;
## src/track_func.kpp
- track_func.h: #if 1; includes removed 3; spliced macros 1;
## src/track_type.kpp
- track_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 3; includes removed 1; spliced macros 1; static dropped from a header declaration 10;
## src/train.kpp
- train.h: #if 1; C type names written as kpp's: int as i32 7; C type names written as kpp's: int16_t as i16 2; C type names written as kpp's: uint16_t as u16 13; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 9; forward declarations removed 9; friend declarations kept 1; implicit added 1; includes removed 7; name macros written out 1; spliced macros 1; static dropped from a header declaration 6; std renamed 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/train_cmd.kpp
- train_cmd.h: #if 1; forward declarations removed 6; includes removed 4; local macro expanded 3; spliced macros 1; std renamed 3;
- train_cmd.cpp: C type names written as kpp's: int as i32 81; C type names written as kpp's: int16_t as i16 1; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: uint16_t as u16 13; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 13; C++ names kept to their file written private 63; [[fallthrough]] written as fallthrough 2; __VA_OPT__ of no variadic arguments dropped 1; comment between labels joined into one moved above the label 1; default arguments carried from declarations 6; fallthrough added 2; fallthrough added after a label sharing the next one's statements 1; file-local aliases renamed 6; fmt::format calls in macro expansions written toString(pieces) 1; forward declarations removed 6; implicit added 1; includes removed 41; labels joined into one label listing their values 4; labels not joined: a default 1; local macro expanded 2; name macros written out 5; std renamed 44; std::ranges algorithms renamed 1; this-> added 1; trailing break removed 26;
## src/train_gui.kpp
- train_gui.cpp: C type names written as kpp's: int as i32 31; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: unsigned as u32 2; C++ names kept to their file written private 8; default arguments carried from declarations 1; includes removed 11; name macros written out 24; std renamed 23; std::ranges algorithms renamed 1; trailing break removed 2;
## src/transparency.kpp
- transparency.h: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; includes removed 3; spliced macros 1;
## src/transparency_gui.kpp
- transparency_gui.h: #if 1; forward declarations removed 1; spliced macros 1;
- transparency_gui.cpp: C type names written as kpp's: int as i32 4; C type names written as kpp's: int16_t as i16 2; C++ names kept to their file written private 2; includes removed 8; labels joined into one label listing their values 8; name macros written out 6; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 1; this-> added 7; trailing break removed 2;
## src/transport_type.kpp
- transport_type.h: #if 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; spliced macros 1;
## src/tree_cmd.kpp
- tree_cmd.h: #if 1; forward declarations removed 2; includes removed 1; local macro expanded 1; spliced macros 1; std renamed 1;
- tree_cmd.cpp: C type names written as kpp's: float as f32 9; C type names written as kpp's: int as i32 23; C type names written as kpp's: int32_t as i32 9; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 11; C type names written as kpp's: uint8_t as u8 8; C++ names kept to their file written private 22; [[fallthrough]] written as fallthrough 2; default arguments carried from declarations 1; fallthrough added 1; includes removed 25; labels joined into one label listing their values 1; local macro expanded 2; macro use rewritten 2; name macros written out 10; std renamed 25; trailing break removed 31;
## src/tree_gui.kpp
- tree_gui.cpp: C type names written as kpp's: int as i32 16; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 4; forward declarations removed 2; includes removed 17; local macro expanded 1; name macros written out 6; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 17; trailing break removed 9;
## src/tree_map.kpp
- tree_map.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: uint8_t as u8 3; includes removed 2; spliced macros 1; static dropped from a header declaration 5;
## src/tunnel_map.kpp
- tunnel_map.h: #if 1; forward declarations removed 3; includes removed 2; spliced macros 1;
- tunnel_map.cpp: C type names written as kpp's: int as i32 4; includes removed 3;
## src/tunnelbridge.kpp
- tunnelbridge.h: #if 1; C type names written as kpp's: int as i32 4; forward declarations removed 2; includes removed 2; spliced macros 1;
## src/tunnelbridge_cmd.kpp
- tunnelbridge_cmd.h: #if 1; forward declarations removed 3; includes removed 5; local macro expanded 2; spliced macros 1; std renamed 2;
- tunnelbridge_cmd.cpp: C type names written as kpp's: int as i32 61; C type names written as kpp's: int64_t as i64 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 11; C++ names kept to their file written private 32; default arguments carried from declarations 1; fallthrough added 1; includes removed 32; local macro expanded 2; std renamed 18; std::ranges algorithms renamed 1; trailing break removed 33;
## src/tunnelbridge_map.kpp
- tunnelbridge_map.h: #if 1; includes removed 2; spliced macros 1;
## src/vehicle.kpp
- vehicle.cpp: C type names written as kpp's: int as i32 54; C type names written as kpp's: int32_t as i32 5; C type names written as kpp's: int8_t as i8 11; C type names written as kpp's: size_t as usize 8; C type names written as kpp's: uint16_t as u16 5; C type names written as kpp's: uint32_t as u32 5; C type names written as kpp's: uint8_t as u8 8; C++ names kept to their file written private 34; [[fallthrough]] written as fallthrough 1; __VA_OPT__ of a variadic macro's arguments written out 2; __VA_OPT__ of no variadic arguments dropped 1; default arguments carried from declarations 2; do/while statement macros written without the wrapper 3; fallthrough added 4; fmt::format calls in macro expansions written toString(pieces) 3; implicit added 1; includes removed 58; labels joined into one label listing their values 5; local macro expanded 4; name macros written out 5; namespace- and class-scope objects initialized by parentheses written `= T(args)` (a library class, an alias, a class with an InitializerList constructor) 1; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 65; std::ranges algorithms renamed 4; this-> added 9; trailing break removed 32;
## src/vehicle_base.kpp
- vehicle_base.h: #if 1; C type names written as kpp's: int as i32 13; C type names written as kpp's: int32_t as i32 4; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 17; C type names written as kpp's: uint32_t as u32 9; C type names written as kpp's: uint8_t as u8 19; forward declarations removed 3; friend declarations kept 6; implicit added 2; includes removed 15; name macros written out 5; spliced macros 1; static dropped from a header declaration 1; std renamed 11; std::ranges algorithms renamed 1; struct bases written public (structs written as classes) 3; structs written as classes (design.md "struct and class"): a polymorphic base 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/vehicle_cmd.kpp
- vehicle_cmd.h: #if 1; forward declarations removed 13; includes removed 6; local macro expanded 11; spliced macros 1; std renamed 15;
- vehicle_cmd.cpp: C type names kept: long 1; C type names written as kpp's: int as i32 5; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint16_t as u16 10; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 12; C++ names kept to their file written private 5; fmt::format calls written toString(pieces) 1; includes removed 35; labels joined into one label listing their values 1; std renamed 35; std::ranges algorithms renamed 1; std::string += written << 1; trailing break removed 22;
## src/vehicle_func.kpp
- vehicle_func.h: #if 1; C type names written as kpp's: int as i32 3; C type names written as kpp's: int32_t as i32 6; C type names written as kpp's: ptrdiff_t as i64 2; C type names written as kpp's: uint8_t as u8 2; explicit removed 4; forward declarations removed 38; function templates only specialized kept 1; includes removed 10; name macros written out 1; spliced macros 1; static dropped from a header declaration 3; std renamed 12;
## src/vehicle_gui.kpp
- vehicle_gui.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 1; fallthrough added 1; forward declarations removed 25; includes removed 8; local macro expanded 1; name macros written out 5; spliced macros 1; std renamed 4; trait class to its type 2;
- vehicle_gui.cpp: C type names written as kpp's: int as i32 100; C type names written as kpp's: int32_t as i32 5; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint64_t as u64 2; C type names written as kpp's: uint8_t as u8 13; C++ names kept to their file written private 53; [[fallthrough]] written as fallthrough 5; __VA_OPT__ of a variadic macro's arguments written out 2; comment between labels joined into one moved above the label 3; default arguments carried from declarations 2; do/while statement macros written without the wrapper 2; fallthrough added 2; fallthrough moved out of the block ending its case 4; fmt fields of an enumeration written its number, as OpenTTD's formatter does (u8(x)) 2; fmt::format calls in macro expansions written toString(pieces) 2; forward declarations removed 23; includes removed 40; labels joined into one label listing their values 12; local macro expanded 2; name macros written out 125; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 5; std renamed 88; std::ranges algorithms renamed 4; struct bases written public (structs written as classes) 2; structs written as classes (design.md "struct and class"): a virtual function 4; this-> added 13; trailing break removed 88;
## src/vehicle_gui_base.kpp
- vehicle_gui_base.h: #if 1; C type names written as kpp's: int as i32 5; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: uint8_t as u8 3; forward declarations removed 5; includes removed 8; name macros written out 1; spliced macros 1; std renamed 21; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/vehicle_type.kpp
- vehicle_type.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 8; forward declarations removed 7; includes removed 2; local macro expanded 2; spliced macros 1; static dropped from a header declaration 3; std renamed 4; trait class to its type 2;
## src/vehiclelist.kpp
- vehiclelist.h: #if 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 3; includes removed 7; spliced macros 1; std renamed 1;
- vehiclelist.cpp: C type names written as kpp's: uint8_t as u8 1; [[fallthrough]] written as fallthrough 1; default arguments carried from declarations 1; includes removed 7; trailing break removed 4;
## src/vehiclelist_cmd.kpp
- vehiclelist_cmd.h: #if 1; includes removed 2; spliced macros 1;
## src/vehiclelist_func.kpp
- vehiclelist_func.h: #if 1; includes removed 2; spliced macros 1;
## src/video/dedicated_v.kpp
- dedicated_v.h: #if 2; C type names written as kpp's: int as i32 7; includes removed 1; lines dropped by #if 3; spliced macros 1; std renamed 5; todo 1;
  - TODO 36: #ifdef DEDICATED: DEDICATED defined by no build flag and no converted file it includes, so undefined
- dedicated_v.cpp: #if 9; C type names written as kpp's: int as i32 9; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint8_t as u8 2; C++ names kept to their file written private 5; __VA_OPT__ of no variadic arguments dropped 1; argument macro expanded 2; declarations in a source file of functions defined nowhere with their parameters, never named in the file, removed 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 17; includes to imports 4; lines dropped by #if 62; local macro expanded 1; macro constants of a source file written private 1; macro to constant 1; std renamed 11; std::string += written << 1; todo 4; unique_ptr<T[]> to UniqueArray 2;
  - TODO 46: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 124: #if defined(_WIN32): _WIN32 defined by no build flag and no converted file it includes, so undefined
  - TODO 131: #ifdef _MSC_VER: _MSC_VER defined by no build flag and no converted file it includes, so undefined
  - TODO 144: #ifdef _WIN32: _WIN32 defined by no build flag and no converted file it includes, so undefined
## src/video/null_v.kpp
- null_v.h: #if 1; C type names written as kpp's: int as i32 6; includes removed 1; spliced macros 1; std renamed 5;
- null_v.cpp: #if 1; C type names written as kpp's: int as i32 6; C++ names kept to their file written private 1; __VA_OPT__ of no variadic arguments dropped 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; includes removed 7; lines dropped by #if 4; local macro expanded 1; std renamed 4; todo 1;
  - TODO 24: #ifdef _MSC_VER: _MSC_VER defined by no build flag and no converted file it includes, so undefined
## src/video/sdl3_default_v.kpp
- sdl3_default_v.h: #if 1; C type names written as kpp's: int as i32 2; includes removed 1; spliced macros 1; std renamed 3;
- sdl3_default_v.cpp: #if 1; C type names written as kpp's: int as i32 4; C++ names kept to their file written private 5; __VA_OPT__ of a variadic macro's arguments written out 3; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 3; fmt::format calls in macro expansions written toString(pieces) 3; includes removed 8; includes to imports 1; local macro expanded 3; todo 1; trailing break removed 3;
  - TODO 18: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/video/sdl3_v.kpp
- sdl3_v.h: #if 2; C type names written as kpp's: int as i32 12; implicit added 1; includes removed 1; lines dropped by #if 2; name macros written out 1; spliced macros 1; std renamed 7; todo 1;
  - TODO 99: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
- sdl3_v.cpp: #if 8; C type names written as kpp's: float as f32 2; C type names written as kpp's: int as i32 15; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: size_t as usize 1; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 1; C++ names kept to their file written private 8; __VA_OPT__ of a variadic macro's arguments written out 9; do/while statement macros written without the wrapper 9; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 9; fmt {} of a floating value written as it is (the library's shortest text, positional to 1e16, where fmt chose the shorter form) 2; fmt::format calls in macro expansions written toString(pieces) 9; implicit added 1; includes removed 14; includes to imports 4; labels joined into one label listing their values 1; lines dropped by #if 22; local macro expanded 9; name macros written out 1; std renamed 26; std::ranges algorithms renamed 2; std::string += of C text written << StringView(x) 1; std::string += written << 2; string macros written out 2; this-> added 6; todo 6; trailing break removed 17;
  - TODO 27: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 259: #ifndef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 692: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 736: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 764: #ifndef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
  - TODO 771: #ifdef __EMSCRIPTEN__: __EMSCRIPTEN__ defined by no build flag and no converted file it includes, so undefined
## src/video/video_driver.kpp
- video_driver.hpp: #if 2; C type names written as kpp's: int as i32 9; C type names written as kpp's: uint8_t as u8 2; implicit added 1; includes removed 9; lines dropped by #if 3; spliced macros 1; std renamed 21; std::chrono renamed 9; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 5;
- video_driver.cpp: __VA_OPT__ of a variadic macro's arguments written out 1; do/while statement macros written without the wrapper 1; fmt::format calls in macro expansions written toString(pieces) 1; fmt::format calls written toString(pieces) 1; includes removed 15; local macro expanded 1; std renamed 14; std::chrono renamed 5; this-> added 3;
## src/viewport.kpp
- viewport.cpp: #if 1; C type names written as kpp's: int as i32 263; C type names written as kpp's: int32_t as i32 13; C type names written as kpp's: int64_t as i64 4; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 6; C type names written as kpp's: uint64_t as u64 1; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 63; [[fallthrough]] written as fallthrough 4; __VA_OPT__ of a variadic macro's arguments written out 1; anonymous std::variant types to union enum 1; default arguments carried from declarations 16; do/while statement macros written without the wrapper 1; fallthrough added 1; fallthrough added after a label sharing the next one's statements 1; fmt fields of a pointer (fmt::ptr(p), a void pointer) written std::pointer(p): 0x and its digits, as fmt writes them 1; fmt fields of a value whose type the converter does not know written fmtText(x) (an enumeration's number, as the program's formatter for enumerations writes it) 1; fmt::format calls in macro expansions written toString(pieces) 1; forward declarations removed 1; includes removed 39; labels joined into one label listing their values 4; labels not joined: a default 1; lines dropped by #if 1; local macro expanded 1; name macros written out 48; std renamed 99; std::get on a union enum 10; std::holds_alternative on a union enum 1; todo 1; trailing break removed 31;
  - TODO 3617: #ifdef WITH_SSE: WITH_SSE defined by no build flag and no converted file it includes, so undefined
## src/viewport_cmd.kpp
- viewport_cmd.h: #if 1; forward declarations removed 1; includes removed 2; local macro expanded 1; spliced macros 1; std renamed 1;
## src/viewport_func.kpp
- viewport_func.h: #if 1; C type names written as kpp's: int as i32 2; C type names written as kpp's: int32_t as i32 1; anonymous std::variant types written as their union 1; forward declarations removed 44; includes removed 7; name macros written out 5; spliced macros 1; static dropped from a header declaration 1; std renamed 2;
## src/viewport_gui.kpp
- viewport_gui.cpp: C type names written as kpp's: int as i32 9; C++ names kept to their file written private 2; default arguments carried from declarations 1; includes removed 10; name macros written out 5; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 2; this-> added 1; trailing break removed 4;
## src/viewport_kdtree.kpp
- viewport_kdtree.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int32_t as i32 5; C type names written as kpp's: size_t as usize 2; C type names written as kpp's: uint16_t as u16 1; forward declarations removed 1; includes removed 5; spliced macros 1; std renamed 4; std::variant to union enum 1;
## src/viewport_sprite_sorter.kpp
- viewport_sprite_sorter.h: #if 2; C type names written as kpp's: int32_t as i32 11; C type names written as kpp's: uint32_t as u32 1; forward declarations removed 1; includes removed 1; lines dropped by #if 2; spliced macros 1; std renamed 1; todo 1;
  - TODO 47: #ifdef WITH_SSE: WITH_SSE defined by no build flag and no converted file it includes, so undefined
## src/viewport_type.kpp
- viewport_type.h: #if 1; C type names written as kpp's: int as i32 14; C type names written as kpp's: int32_t as i32 2; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint8_t as u8 6; forward declarations removed 1; includes removed 2; local macro expanded 1; spliced macros 1; static dropped from a header declaration 2; std renamed 5;
## src/void_cmd.kpp
- void_cmd.cpp: C type names written as kpp's: int as i32 2; C++ names kept to their file written private 4; includes removed 8;
## src/void_map.kpp
- void_map.h: #if 1; includes removed 1; spliced macros 1;
## src/water.kpp
- water.h: #if 1; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 1; forward declarations removed 14; includes removed 2; spliced macros 1; static dropped from a header declaration 1;
## src/water_cmd.kpp
- water_cmd.h: #if 1; forward declarations removed 3; includes removed 2; local macro expanded 3; spliced macros 1; std renamed 3;
- water_cmd.cpp: C type names written as kpp's: int as i32 14; C type names written as kpp's: uint8_t as u8 4; C++ names kept to their file written private 30; [[fallthrough]] written as fallthrough 4; fallthrough added 2; includes removed 40; labels joined into one label listing their values 16; std renamed 3; trailing break removed 67;
## src/water_map.kpp
- water_map.h: #if 1; C type names written as kpp's: uint8_t as u8 16; forward declarations removed 1; includes removed 2; local macro expanded 1; spliced macros 1; static dropped from a header declaration 8;
## src/waypoint.kpp
- waypoint.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint16_t as u16 1; includes removed 8;
## src/waypoint_base.kpp
- waypoint_base.h: #if 1; C type names written as kpp's: uint16_t as u16 2; C type names written as kpp's: uint32_t as u32 1; C type names written as kpp's: uint8_t as u8 3; implicit added 1; includes removed 1; spliced macros 1; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1;
## src/waypoint_cmd.kpp
- waypoint_cmd.h: #if 1; forward declarations removed 8; includes removed 4; local macro expanded 7; spliced macros 1; std renamed 9;
- waypoint_cmd.cpp: C type names written as kpp's: int as i32 2; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 2; C type names written as kpp's: uint8_t as u8 7; C++ names kept to their file written private 3; forward declarations removed 6; includes removed 28; name macros written out 2; std renamed 5; this-> added 1;
## src/waypoint_func.kpp
- waypoint_func.h: #if 1; forward declarations removed 5; includes removed 4; spliced macros 1;
## src/waypoint_gui.kpp
- waypoint_gui.cpp: C type names written as kpp's: int as i32 3; C++ names kept to their file written private 2; includes removed 19; name macros written out 3; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 1; std renamed 4; struct bases written public (structs written as classes) 1; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 1; trailing break removed 7;
## src/widget.kpp
- widget.cpp: #if 1; C type names written as kpp's: float as f32 3; C type names written as kpp's: int as i32 132; C type names written as kpp's: size_t as usize 4; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 24; C++ names kept to their file written private 28; [[fallthrough]] written as fallthrough 5; anonymous std::variant types written as their union 1; default arguments carried from declarations 2; fallthrough added 1; forward declarations removed 1; implicit added 2; includes removed 17; labels joined into one label listing their values 29; labels joined into one label listing their values, C++'s [[fallthrough]] between them gone 3; macros reading a member or an element written out 4; name macros written out 61; std renamed 215; this-> added 12; trailing break removed 89;
## src/widget_type.kpp
- widget_type.h: #if 1; C type names written as kpp's: float as f32 4; C type names written as kpp's: int as i32 68; C type names written as kpp's: int16_t as i16 4; C type names written as kpp's: int32_t as i32 1; C type names written as kpp's: size_t as usize 6; C type names written as kpp's: uint16_t as u16 4; C type names written as kpp's: uint32_t as u32 4; C type names written as kpp's: uint8_t as u8 60; anonymous std::variant types written as their union 1; explicit removed 1; forward declarations removed 7; friend declarations kept 1; implicit added 20; includes removed 4; name macros written out 12; spliced macros 1; std renamed 35; trailing break removed 3;
## src/widgets/ai_widget.kpp
- ai_widget.h: #if 1; includes removed 1; spliced macros 1;
## src/widgets/airport_widget.kpp
- airport_widget.h: #if 1; spliced macros 1;
## src/widgets/autoreplace_widget.kpp
- autoreplace_widget.h: #if 1; spliced macros 1;
## src/widgets/bootstrap_widget.kpp
- bootstrap_widget.h: #if 1; spliced macros 1;
## src/widgets/bridge_widget.kpp
- bridge_widget.h: #if 1; spliced macros 1;
## src/widgets/build_vehicle_widget.kpp
- build_vehicle_widget.h: #if 1; spliced macros 1;
## src/widgets/cheat_widget.kpp
- cheat_widget.h: #if 1; spliced macros 1;
## src/widgets/company_widget.kpp
- company_widget.h: #if 1; spliced macros 1;
## src/widgets/console_widget.kpp
- console_widget.h: #if 1; spliced macros 1;
## src/widgets/date_widget.kpp
- date_widget.h: #if 1; spliced macros 1;
## src/widgets/depot_widget.kpp
- depot_widget.h: #if 1; spliced macros 1;
## src/widgets/dock_widget.kpp
- dock_widget.h: #if 1; spliced macros 1;
## src/widgets/dropdown_widget.kpp
- dropdown_widget.h: #if 1; spliced macros 1;
## src/widgets/engine_widget.kpp
- engine_widget.h: #if 1; spliced macros 1;
## src/widgets/error_widget.kpp
- error_widget.h: #if 1; spliced macros 1;
## src/widgets/fios_widget.kpp
- fios_widget.h: #if 1; spliced macros 1;
## src/widgets/framerate_widget.kpp
- framerate_widget.h: #if 1; spliced macros 1;
## src/widgets/game_widget.kpp
- game_widget.h: #if 1; includes removed 1; spliced macros 1;
## src/widgets/genworld_widget.kpp
- genworld_widget.h: #if 1; spliced macros 1;
## src/widgets/goal_widget.kpp
- goal_widget.h: #if 1; spliced macros 1;
## src/widgets/graph_widget.kpp
- graph_widget.h: #if 1; includes removed 2; spliced macros 1;
## src/widgets/group_widget.kpp
- group_widget.h: #if 1; spliced macros 1;
## src/widgets/help_widget.kpp
- help_widget.h: #if 1; spliced macros 1;
## src/widgets/highscore_widget.kpp
- highscore_widget.h: #if 1; spliced macros 1;
## src/widgets/industry_widget.kpp
- industry_widget.h: #if 1; spliced macros 1;
## src/widgets/intro_widget.kpp
- intro_widget.h: #if 1; spliced macros 1;
## src/widgets/league_widget.kpp
- league_widget.h: #if 1; spliced macros 1;
## src/widgets/link_graph_legend_widget.kpp
- link_graph_legend_widget.h: #if 1; includes removed 1; spliced macros 1;
## src/widgets/main_widget.kpp
- main_widget.h: #if 1; spliced macros 1;
## src/widgets/misc_widget.kpp
- misc_widget.h: #if 1; spliced macros 1;
## src/widgets/music_widget.kpp
- music_widget.h: #if 1; spliced macros 1;
## src/widgets/network_chat_widget.kpp
- network_chat_widget.h: #if 1; spliced macros 1;
## src/widgets/network_content_widget.kpp
- network_content_widget.h: #if 1; includes removed 1; spliced macros 1;
## src/widgets/network_widget.kpp
- network_widget.h: #if 1; spliced macros 1;
## src/widgets/newgrf_debug_widget.kpp
- newgrf_debug_widget.h: #if 1; spliced macros 1;
## src/widgets/newgrf_widget.kpp
- newgrf_widget.h: #if 1; includes removed 2; spliced macros 1;
## src/widgets/news_widget.kpp
- news_widget.h: #if 1; includes removed 1; spliced macros 1;
## src/widgets/object_widget.kpp
- object_widget.h: #if 1; spliced macros 1;
## src/widgets/order_widget.kpp
- order_widget.h: #if 1; spliced macros 1;
## src/widgets/osk_widget.kpp
- osk_widget.h: #if 1; spliced macros 1;
## src/widgets/picker_widget.kpp
- picker_widget.h: #if 1; spliced macros 1;
## src/widgets/rail_widget.kpp
- rail_widget.h: #if 1; spliced macros 1;
## src/widgets/road_widget.kpp
- road_widget.h: #if 1; spliced macros 1;
## src/widgets/screenshot_widget.kpp
- screenshot_widget.h: #if 1; spliced macros 1;
## src/widgets/script_widget.kpp
- script_widget.h: #if 1; includes removed 1; spliced macros 1;
## src/widgets/settings_widget.kpp
- settings_widget.h: #if 1; spliced macros 1;
## src/widgets/sign_widget.kpp
- sign_widget.h: #if 1; spliced macros 1;
## src/widgets/smallmap_widget.kpp
- smallmap_widget.h: #if 1; spliced macros 1;
## src/widgets/station_widget.kpp
- station_widget.h: #if 1; spliced macros 1;
## src/widgets/statusbar_widget.kpp
- statusbar_widget.h: #if 1; spliced macros 1;
## src/widgets/story_widget.kpp
- story_widget.h: #if 1; spliced macros 1;
## src/widgets/subsidy_widget.kpp
- subsidy_widget.h: #if 1; spliced macros 1;
## src/widgets/terraform_widget.kpp
- terraform_widget.h: #if 1; spliced macros 1;
## src/widgets/timetable_widget.kpp
- timetable_widget.h: #if 1; spliced macros 1;
## src/widgets/toolbar_widget.kpp
- toolbar_widget.h: #if 1; spliced macros 1;
## src/widgets/town_widget.kpp
- town_widget.h: #if 1; spliced macros 1;
## src/widgets/transparency_widget.kpp
- transparency_widget.h: #if 1; spliced macros 1;
## src/widgets/tree_widget.kpp
- tree_widget.h: #if 1; spliced macros 1;
## src/widgets/vehicle_widget.kpp
- vehicle_widget.h: #if 1; spliced macros 1;
## src/widgets/viewport_widget.kpp
- viewport_widget.h: #if 1; spliced macros 1;
## src/widgets/waypoint_widget.kpp
- waypoint_widget.h: #if 1; spliced macros 1;
## src/window.kpp
- window.cpp: C type names written as kpp's: float as f32 1; C type names written as kpp's: int as i32 168; C type names written as kpp's: int16_t as i16 16; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 8; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 3; C++ names kept to their file written private 46; [[fallthrough]] written as fallthrough 14; __VA_OPT__ of no variadic arguments dropped 4; comment between labels joined into one moved above the label 2; default arguments carried from declarations 14; do/while statement macros written without the wrapper 4; fmt::format calls in macro expansions written toString(pieces) 4; forward declarations removed 4; implicit added 1; includes removed 36; labels joined into one label listing their values 38; local macro expanded 4; name macros written out 41; namespace- and class-scope objects initialized by parentheses written with braces: a class of the program 3; std renamed 89; std::chrono renamed 21; std::ranges algorithms renamed 1; this-> added 1; trailing break removed 27;
## src/window_func.kpp
- window_func.h: #if 1; C type names written as kpp's: int32_t as i32 1; forward declarations removed 32; includes removed 4; name macros written out 1; spliced macros 1;
## src/window_gui.kpp
- window_gui.h: #if 1; C type names written as kpp's: float as f32 7; C type names written as kpp's: int as i32 42; C type names written as kpp's: int16_t as i16 10; C type names written as kpp's: int32_t as i32 4; C type names written as kpp's: ptrdiff_t as i64 1; C type names written as kpp's: size_t as usize 7; C type names written as kpp's: uint16_t as u16 3; C type names written as kpp's: uint8_t as u8 11; explicit removed 2; forward declarations removed 14; friend declarations kept 1; implicit added 1; includes removed 6; name macros written out 28; source_location::current() to caller 1; spliced macros 1; static dropped from a header declaration 2; std renamed 30; structs written as classes (design.md "struct and class"): a private or protected member 2; structs written as classes (design.md "struct and class"): a virtual function 1; this-> added 7;
## src/window_type.kpp
- window_type.h: #if 1; C type names written as kpp's: int as i32 1; C type names written as kpp's: int32_t as i32 6; C type names written as kpp's: uint16_t as u16 1; C type names written as kpp's: uint8_t as u8 7; forward declarations removed 1; implicit added 5; includes removed 2; spliced macros 1; static dropped from a header declaration 1; std renamed 3; structs written as classes (design.md "struct and class"): a private or protected member 1; this-> added 2;
## src/zoom_func.kpp
- zoom_func.h: #if 1; C type names written as kpp's: int as i32 17; includes removed 1; spliced macros 1; std renamed 4;
## src/zoom_type.kpp
- zoom_type.h: #if 1; C type names written as kpp's: int as i32 4; C type names written as kpp's: int8_t as i8 1; C type names written as kpp's: uint8_t as u8 1; includes removed 1; local macro expanded 2; spliced macros 1; static dropped from a header declaration 4;
## src/c-imports.kpp
- the library's C imports: 53
