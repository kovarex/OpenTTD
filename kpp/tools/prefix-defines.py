# The macros OpenTTD's stdafx.h defines under the build's -D flags that a header's #if reads, as `#define` lines.
# Every source includes stdafx.h first, so every header sees them (fileio_type.h's `#ifdef USE_XDG`, which keeps
# Searchpath::PersonalDirXdg on Linux), where the converter reads a header on its own: given as predefined macros,
# they hold in every file. Only object-like ones that some header's condition names: the rest of stdafx.h's
# (PATHSEP, EMPTY_BASES, ...) the converter reads where the sources include it.
# Then the system headers' macros that a condition of OpenTTD's reads, in a header or a source: the converter reads no
# system header, so each such #if took the branch of a system that has none of them. random_func.cpp's
# `defined(__GLIBC__)` picks getrandom (without it the dedicated server said "Cryptographically-strong random generator
# unavailable; using fallback"), stdafx.h's PATH_MAX sizes MAX_PATH (4096 on Linux: without it the fallback, 260, the
# size of fileio.cpp's getcwd buffer), ini.cpp's _POSIX_SYNCHRONIZED_IO picks fdatasync, crashlog_unix.cpp's
# __GLIBC__ the backtrace. Those of <unistd.h> too, which stdafx.h does not include and those sources do. Not the
# ones OpenTTD defines itself (errno for its safeguards, AI_ADDRCONFIG where a system has none) or clang predefines.
# For Windows, clang targets llvm-mingw's x86_64-w64-windows-gnu, kpp's windows-gnu (MinGW-w64's headers), and
# <unistd.h> is not there. For macOS, it is Apple's clang on the Mac, for its arm64, with the SDK.
# usage: prefix-defines.py CHECKOUT DEFINES [linux|windows|macos]   (DEFINES: compile-commands.py's -D flags as #define
#        lines; prints them)
import os, re, subprocess, sys

checkout, definesFile = sys.argv[1:3]
platform = (sys.argv[3:4] or ['linux'])[0]
windows = platform == 'windows'
flags = []
for line in open(definesFile):
    m = re.match(r'#define (\w+) ?(.*)$', line.rstrip('\n'))
    if m:
        flags.append(f'-D{m.group(1)}={m.group(2)}')
clang = ['clang++', *(['--target=x86_64-w64-windows-gnu'] if windows else []), '-std=c++20',
         *([] if platform == 'macos' else ['-march=x86-64', '-msse2'])]
includes = '#include "stdafx.h"\n' + ('' if windows else '#include <unistd.h>\n')
text = subprocess.run([*clang, '-E', '-dD', '-x', 'c++', *flags, '-I', 'src', '-'], input=includes, cwd=checkout,
                      capture_output=True, text=True, errors='replace', check=True).stdout
predefined = set(re.findall(r'^#define (\w+)', subprocess.run([*clang, '-dM', '-E', '-x', 'c++', '/dev/null'], capture_output=True,
                                                               text=True, check=True).stdout, re.M))
defined, system, current = [], [], None
for line in text.splitlines():
    m = re.match(r'# \d+ "([^"]+)"', line)
    if m:
        current = m.group(1)
        continue
    m = re.match(r'#define (\w+)( .*)?$', line)
    if current and current.endswith('src/stdafx.h') and m and m.group(1) != 'STDAFX_H':
        defined.append((m.group(1), line))
    elif current and current.startswith('/') and m and m.group(1) not in predefined:
        system.append((m.group(1), line))
tested, testedAnywhere, own = set(), set(), set()
for root, dirs, files in os.walk(os.path.join(checkout, 'src')):
    dirs[:] = [d for d in dirs if d != '3rdparty']
    for f in files:
        if f.endswith(('.h', '.hpp', '.cpp')):
            for line in open(os.path.join(root, f), errors='replace'):
                if re.match(r'\s*#\s*(if|ifdef|ifndef|elif)\b', line):
                    names = re.findall(r'\w+', line)
                    testedAnywhere.update(names)
                    if not f.endswith('.cpp') and f != 'stdafx.h':
                        tested.update(names)
                m = re.match(r'\s*#\s*define\s+(\w+)', line)
                if m:
                    own.add(m.group(1))
for name, line in defined:
    if name in tested:
        print(line)
printed = set()
for name, line in system:
    if name in testedAnywhere and name not in own and name not in printed:
        printed.add(name)
        print(line)
