# kpp/ci.sh's screen test: what differs between two PNG screenshots, printed in the job's log, as a run's artifacts are not
# readable everywhere: their size and pixel format, the palette entries that differ, the pixels that differ (their count,
# where they are, the commonest changes and a map of the image with each cell's share of them) and the text chunks that
# differ. Python's standard library only (zlib): macOS's runner has no Pillow, nor ImageMagick.
# usage: python3 -I kpp/tools/png-diff.py A.png B.png
import collections, difflib, os, struct, sys, zlib

CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}
FORMATS = {0: "grey", 2: "RGB", 3: "palette", 4: "grey and alpha", 6: "RGBA"}


def read(path):
    data = open(path, "rb").read()
    if data[:8] != b"\x89PNG\r\n\x1a\n":
        sys.exit(f"png-diff: {path} is not a PNG")
    image = {"palette": [], "text": {}, "idat": b""}
    pos = 8
    while pos + 8 <= len(data):
        length, kind = struct.unpack(">I4s", data[pos:pos + 8])
        body = data[pos + 8:pos + 8 + length]
        pos += 12 + length
        if kind == b"IHDR":
            image["width"], image["height"], image["depth"], image["type"], _, _, image["interlace"] = struct.unpack(">IIBBBBB", body)
        elif kind == b"PLTE":
            image["palette"] = [tuple(body[i:i + 3]) for i in range(0, len(body), 3)]
        elif kind == b"IDAT":
            image["idat"] += body
        elif kind == b"tEXt":
            key, _, value = body.partition(b"\0")
            image["text"][key.decode("latin-1")] = value.decode("latin-1")
        elif kind == b"zTXt":
            key, _, value = body.partition(b"\0")
            image["text"][key.decode("latin-1")] = zlib.decompress(value[1:]).decode("latin-1")
        elif kind == b"iTXt":
            key, _, rest = body.partition(b"\0")
            compressed, rest = rest[0], rest[2:]
            _, _, rest = rest.partition(b"\0")
            _, _, value = rest.partition(b"\0")
            image["text"][key.decode("latin-1")] = (zlib.decompress(value) if compressed else value).decode("utf-8", "replace")
    return image


def rows(image):
    """The image's rows, unfiltered (8 bits per channel, not interlaced: what OpenTTD writes)."""
    if image["depth"] != 8 or image["interlace"] != 0:
        sys.exit(f"png-diff: {image['depth']}-bit or interlaced PNGs are not read here")
    step = CHANNELS[image["type"]]
    stride = image["width"] * step
    raw = zlib.decompress(image["idat"])
    previous = bytearray(stride)
    result = []
    for y in range(image["height"]):
        kind = raw[y * (stride + 1)]
        line = bytearray(raw[y * (stride + 1) + 1:(y + 1) * (stride + 1)])
        if kind == 1:
            for i in range(step, stride):
                line[i] = (line[i] + line[i - step]) & 0xFF
        elif kind == 2:
            for i in range(stride):
                line[i] = (line[i] + previous[i]) & 0xFF
        elif kind == 3:
            for i in range(stride):
                left = line[i - step] if i >= step else 0
                line[i] = (line[i] + ((left + previous[i]) >> 1)) & 0xFF
        elif kind == 4:
            for i in range(stride):
                a = line[i - step] if i >= step else 0
                b = previous[i]
                c = previous[i - step] if i >= step else 0
                p = a + b - c
                pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
                line[i] = (line[i] + (a if pa <= pb and pa <= pc else b if pb <= pc else c)) & 0xFF
        result.append(bytes(line))
        previous = line
    return result


def describe(image):
    return f"{image['width']} x {image['height']}, {FORMATS.get(image['type'], image['type'])}"


def main():
    a_path, b_path = sys.argv[1:3]
    a, b = read(a_path), read(b_path)
    print(f"png-diff: {os.path.basename(a_path)}: {describe(a)}; {os.path.basename(b_path)}: {describe(b)}")
    for key in sorted(set(a["text"]) | set(b["text"])):
        if a["text"].get(key) != b["text"].get(key):
            print(f"png-diff: text {key!r} differs:")
            for line in list(difflib.unified_diff((a["text"].get(key) or "").splitlines(), (b["text"].get(key) or "").splitlines(), lineterm="", n=0))[2:22]:
                print(f"  {line}")
    if (a["width"], a["height"], a["type"]) != (b["width"], b["height"], b["type"]):
        print("png-diff: the sizes or pixel formats differ: no pixels compared")
        return
    if a["palette"] != b["palette"]:
        changed = [i for i in range(max(len(a["palette"]), len(b["palette"])))
                   if a["palette"][i:i + 1] != b["palette"][i:i + 1]]
        entry = lambda palette, i: palette[i] if i < len(palette) else None
        shown = ", ".join(f"{i}: {entry(a['palette'], i)} -> {entry(b['palette'], i)}" for i in changed[:12])
        print(f"png-diff: palette: {len(changed)} of {len(a['palette'])} entries differ: {shown}{', ...' if len(changed) > 12 else ''}")
    width, height, step = a["width"], a["height"], CHANNELS[a["type"]]
    a_rows, b_rows = rows(a), rows(b)
    cell = max(1, -(-width // 64))
    columns, lines = -(-width // cell), -(-height // cell)
    grid = [[0] * columns for _ in range(lines)]
    changes = collections.Counter()
    count, left, right, top, bottom, seen = 0, width, -1, height, -1, 0
    colour_count = 0
    for y in range(height):
        if a_rows[y] == b_rows[y]:
            continue
        ra, rb = a_rows[y], b_rows[y]
        for x in range(width):
            pa, pb = ra[x * step:(x + 1) * step], rb[x * step:(x + 1) * step]
            if pa == pb:
                continue
            count += 1
            left, right, top, bottom = min(left, x), max(right, x), min(top, y), max(bottom, y)
            grid[y // cell][x // cell] += 1
            changes[(tuple(pa), tuple(pb))] += 1
            if a["type"] == 3 and a["palette"][pa[0]:pa[0] + 1] != b["palette"][pb[0]:pb[0] + 1]:
                colour_count += 1
            if seen < 8:
                seen += 1
                print(f"png-diff: pixel ({x}, {y}): {tuple(pa)} -> {tuple(pb)}")
    total = width * height
    if count == 0:
        print("png-diff: every pixel is the same" + (" (as palette indices)" if a["type"] == 3 else ""))
        return
    print(f"png-diff: {count} of {total} pixels differ ({100.0 * count / total:.2f}%), in x {left}..{right}, y {top}..{bottom}"
          + (f"; {colour_count} of them in colour too" if a["type"] == 3 else ""))
    print("png-diff: commonest changes: " + ", ".join(f"{pa} -> {pb} ({n})" for (pa, pb), n in changes.most_common(8)))
    print(f"png-diff: where ({cell} x {cell} pixels a character; . none, 1-9 tenths of a cell, # all of it):")
    for line in grid:
        print("  " + "".join("." if n == 0 else "#" if n >= cell * cell else str(min(9, max(1, 10 * n // (cell * cell)))) for n in line))


main()
