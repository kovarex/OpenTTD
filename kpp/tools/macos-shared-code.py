# kpp/convert.sh: macOS's conversion made the code Linux's and Windows' conversions have, where the two say the same in
# a way kpp/convert.sh's merge (kpp --convert-merge-platform) cannot see. Run on the macOS conversion's src/, before
# the merge; every edit must find what it edits, or the run stops.
#   1. OpenTTD's names for its own Rect, Point, GetString, DrawString and CloseConnection on macOS, OTTD_Rect ...
#      (geometry_type.hpp's and stdafx.h's #defines, `#if defined(__APPLE__)`, which the converter wrote out, with the
#      marks of their #if group where it marked them): OpenTTD's names again. Apple's own names are renamed in kpp's C
#      import instead (kpp/added/src/os/macosx/macos_headers.kpp).
#   2. The network byte order macros of macOS's SDK (sys/_endian.h's ntohs, htons and htonl, libkern's swaps, which
#      the converter wrote out: no function of those names is declared there): the calls the other platforms have.
#      kpp/added/src/os/macosx/macos_byte_order.kpp has them for macOS.
#   3. The declarations the converter kept of the functions macos.mm defines (Objective-C++, not converted:
#      kpp/added/src/os/macosx/macos_mm.kpp defines them), which the other platforms' conversions removed, their
#      definitions being in the converted tree.
# usage: python3 -I kpp/tools/macos-shared-code.py SRC
import os, re, sys

root = sys.argv[1]
names = "GetString|DrawString|CloseConnection|Rect|Point"
marked = re.compile(r"/\*kpp:if ([^*]+)\*/OTTD_(" + names + r")/\*kpp:endif \1\*/")
bare = re.compile(r"\bOTTD_(" + names + r")\b")
renamed = files = 0
for dirpath, _, filenames in os.walk(root):
    for name in sorted(filenames):
        path = os.path.join(dirpath, name)
        if not name.endswith(".kpp"):
            continue
        text = open(path, encoding="utf-8", newline="").read()
        new, a = marked.subn(r"\2", text)
        new, b = bare.subn(r"\1", new)
        if a + b:
            open(path, "w", encoding="utf-8", newline="").write(new)
            files += 1
            renamed += a + b

def edit(rel, old, new):
    path = os.path.join(root, rel)
    text = open(path, encoding="utf-8", newline="").read()
    if text.count(old) != 1:
        sys.exit(f"macos-shared-code: {rel}: {text.count(old)} matches of {old!r}")
    open(path, "w", encoding="utf-8", newline="").write(text.replace(old, new))

address = "network/core/address.kpp"
for family in ("sockaddr_in *)&this.address)->sin_port", "sockaddr_in6 *)&this.address)->sin6_port"):
    edit(address, f"return ((__uint16_t)_OSSwapInt16(((const struct {family}));", f"return ntohs(((const struct {family});")
for family in ("sockaddr_in*)&this.address)->sin_port", "sockaddr_in6*)&this.address)->sin6_port"):
    edit(address, f"((struct {family} = ((__uint16_t)_OSSwapInt16(port));", f"((struct {family} = htons(port);")
edit(address, "(u32)-1 : (_OSSwapInt32(-(1 << (32 - cidr))));", "(u32)-1 : htonl(-(1 << (32 - cidr)));")
edit("textbuf.kpp", "std::Optional<std::String> GetClipboardContents();\n", "")
edit("openttd.kpp", "extern void OSOpenBrowser(const std::String &url);\nextern void ShowOSErrorBox(std::StringView buf, bool system);\n", "")
print(f"macos-shared-code: {renamed} names in {files} files OpenTTD's again, 5 byte order calls, 3 declarations removed")
