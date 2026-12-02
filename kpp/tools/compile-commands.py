# What OpenTTD's compile_commands.json gives the pipeline: the game's own sources (not 3rdparty's, not the host
# tools strgen and settingsgen), as paths relative to the checkout, and the game's -D flags as `#define` lines,
# taken from its most common set (the main target's).
# usage: compile-commands.py COMPILE_COMMANDS CHECKOUT SOURCES_OUT DEFINES_OUT
import collections, json, os, shlex, sys

commands, checkout, sourcesOut, definesOut = sys.argv[1:5]
checkout = os.path.realpath(checkout)
sources = []
defineSets = collections.Counter()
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
with open(sourcesOut, 'w') as out:
    out.write(''.join(s + '\n' for s in sorted(set(sources))))
defines = defineSets.most_common(1)[0][0]
with open(definesOut, 'w') as out:
    for d in defines:
        name, _, value = d.partition('=')
        out.write(f'#define {name} {value or 1}\n')
print(f'{len(set(sources))} sources, {len(defines)} defines: {" ".join(d.partition("=")[0] for d in defines)}')
