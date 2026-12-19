#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

SEGMENTS_DIR="out/segments"
FINAL_OUTPUT="out/final-local.mp4"
CONCAT_LIST="out/concat-local.txt"

mkdir -p "$SEGMENTS_DIR"

start_time="$(date +%s.%N)"

: > "$CONCAT_LIST"
for i in 0 1 2 3 4 5 6 7; do
  seg_file="${SEGMENTS_DIR}/segment-${i}.mp4"
  bash "$SCRIPT_DIR/render-segment.sh" "$i" "$seg_file"
  printf "file '%s'\n" "${SCRIPT_DIR}/${seg_file}" >> "$CONCAT_LIST"
done

ffmpeg -y -f concat -safe 0 -i "$CONCAT_LIST" -c copy "$FINAL_OUTPUT"

ffprobe -v error \
  -select_streams v:0 \
  -show_entries stream=codec_name,width,height \
  -show_entries format=duration \
  -of default=noprint_wrappers=1 \
  "$FINAL_OUTPUT"

end_time="$(date +%s.%N)"
elapsed="$(awk -v s="$start_time" -v e="$end_time" 'BEGIN { printf "%.2f", e - s }')"
echo "Waktu dinding total: ${elapsed} detik"
