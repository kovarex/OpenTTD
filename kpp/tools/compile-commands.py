# What OpenTTD's compile_commands.json gives the pipeline: the game's own sources (not 3rdparty's, not the host
# tools strgen and settingsgen), as paths relative to the checkout, and the game's -D flags as `#define` lines,
# taken from its most common set (the main target's); and, to INCLUDES_OUT, the include folders of its libraries
# (-I and -isystem outside the checkout and the build, SDL3's or FreeType's: kpp's C imports search them), one a line.
# usage: compile-commands.py COMPILE_COMMANDS CHECKOUT SOURCES_OUT DEFINES_OUT [INCLUDES_OUT]
import collections, json, os, shlex, sys

commands, checkout, sourcesOut, definesOut = sys.argv[1:5]
includesOut = sys.argv[5] if len(sys.argv) > 5 else None
checkout = os.path.realpath(checkout)
build = os.path.realpath(os.path.dirname(commands))
sources = []
defineSets = collections.Counter()
includes = []
for entry in json.load(open(commands)):
    path = os.path.realpath(os.path.join(entry['directory'], entry['file']))
    arguments = entry.get('arguments') or shlex.split(entry['command'])
    defines = tuple(a[2:] for a in arguments if a.startswith('-D'))
    # The host tools by the define their targets add, not by directory: the game builds strgen_base.cpp too (game_text.cpp's
    # StringReader and LanguageWriter).
    if '/3rdparty/' in path or 'STRGEN' in defines or 'SETTINGSGEN' in defines:
        continue
    defineSets[defines] += 1
    if path.startswith(checkout + '/src/'):
        sources.append(os.path.relpath(path, checkout))
    for i, a in enumerate(arguments):
        folder = None
        for flag in ('-isystem', '-I'):
            if a == flag and i + 1 < len(arguments):
                folder = arguments[i + 1]
            elif a.startswith(flag) and len(a) > len(flag):
                folder = a[len(flag):]
            if folder is not None:
                break
        if folder is None:
            continue
        folder = os.path.realpath(os.path.join(entry['directory'], folder))
        if folder.startswith(checkout + '/') or folder == checkout or folder.startswith(build + '/') or folder == build:
            continue
        if folder not in includes:
            includes.append(folder)
with open(sourcesOut, 'w') as out:
    out.write(''.join(s + '\n' for s in sorted(set(sources))))
defines = defineSets.most_common(1)[0][0]
with open(definesOut, 'w') as out:
    for d in defines:
        name, _, value = d.partition('=')
        out.write(f'#define {name} {value or 1}\n')
if includesOut:
    with open(includesOut, 'w') as out:
        out.write(''.join(f + '\n' for f in includes))
print(f'{len(set(sources))} sources, {len(defines)} defines: {" ".join(d.partition("=")[0] for d in defines)}'
      + (f'; library includes: {" ".join(includes)}' if includes else ''))
