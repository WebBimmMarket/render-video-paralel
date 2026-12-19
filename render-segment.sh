#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Pemakaian: $0 <index 0-7> <output.mp4>" >&2
  exit 1
fi

index="$1"
output="$2"

if [[ ! "$index" =~ ^[0-7]$ ]]; then
  echo "Error: index harus bilangan bulat 0 sampai 7 (diterima: '$index')" >&2
  exit 1
fi

if [[ -z "$output" ]]; then
  echo "Error: path output tidak boleh kosong" >&2
  exit 1
fi

offset=$((index * 8))
mkdir -p "$(dirname "$output")"

ffmpeg -y \
  -ss "$offset" \
  -f lavfi -i "testsrc2=size=1920x1080:rate=30:duration=64" \
  -t 8 \
  -vf "hue=h='t*45',noise=alls=10:allf=t,unsharp=5:5:1.0:5:5:0.0" \
  -c:v libx264 \
  -preset medium \
  -crf 18 \
  -pix_fmt yuv420p \
  -threads 4 \
  -r 30 \
  -an \
  "$output"
