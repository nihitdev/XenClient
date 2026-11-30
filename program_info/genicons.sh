#!/usr/bin/env bash
set -eu

cd "$(dirname "$0")"
icon=io.github.xenclient.XenClient
temp_dir=$(mktemp -d)
trap 'rm -rf "$temp_dir"' EXIT

magick -background none "$icon.svg" -resize 256x256 "PNG32:${icon}_256.png"
magick "${icon}_256.png" -define icon:auto-resize=256,128,64,48,32,24,16 xenclient.ico

for size in 32 64 128 256 512 1024; do
    magick -background none "$icon.svg" -resize "${size}x${size}" "PNG32:$temp_dir/$size.png"
done

python3 - "$temp_dir" <<'PY'
from pathlib import Path
from struct import pack
import sys

frames = []
for code, size in [(b"icp5", 32), (b"icp6", 64), (b"ic07", 128), (b"ic08", 256), (b"ic09", 512), (b"ic10", 1024)]:
    png = (Path(sys.argv[1]) / f"{size}.png").read_bytes()
    frames.append(code + pack(">I", len(png) + 8) + png)

data = b"".join(frames)
Path("xenclient.icns").write_bytes(b"icns" + pack(">I", len(data) + 8) + data)
PY
