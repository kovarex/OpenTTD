# The macros OpenTTD's stdafx.h defines under the build's -D flags that a header's #if reads, as `#define` lines.
# Every source includes stdafx.h first, so every header sees them (fileio_type.h's `#ifdef USE_XDG`, which keeps
# Searchpath::PersonalDirXdg on Linux), where the converter reads a header on its own: given as predefined macros,
# they hold in every file. Only object-like ones that some header's condition names: the rest of stdafx.h's
# (PATHSEP, EMPTY_BASES, ...) the converter reads where the sources include it.
# usage: prefix-defines.py CHECKOUT DEFINES   (DEFINES: compile-commands.py's -D flags as #define lines; prints them)
import os, re, subprocess, sys

checkout, definesFile = sys.argv[1:3]
flags = []
for line in open(definesFile):
    m = re.match(r'#define (\w+) ?(.*)$', line.rstrip('\n'))
    if m:
        flags.append(f'-D{m.group(1)}={m.group(2)}')
text = subprocess.run(['clang++', '-std=c++20', '-march=x86-64', '-msse2', '-E', '-dD', '-x', 'c++', *flags, '-I', 'src',
                       'src/stdafx.h'], cwd=checkout, capture_output=True, text=True, check=True).stdout
defined, current = [], None
for line in text.splitlines():
    m = re.match(r'# \d+ "([^"]+)"', line)
    if m:
        current = m.group(1)
        continue
    m = re.match(r'#define (\w+)( .*)?$', line)
    if current and current.endswith('src/stdafx.h') and m and m.group(1) != 'STDAFX_H':
        defined.append((m.group(1), line))
tested = set()
for root, dirs, files in os.walk(os.path.join(checkout, 'src')):
    dirs[:] = [d for d in dirs if d != '3rdparty']
    for f in files:
        if f.endswith(('.h', '.hpp')) and f != 'stdafx.h':
            for line in open(os.path.join(root, f), errors='replace'):
                if re.match(r'\s*#\s*(if|ifdef|ifndef|elif)\b', line):
                    tested.update(re.findall(r'\w+', line))
for name, line in defined:
    if name in tested:
        print(line)
