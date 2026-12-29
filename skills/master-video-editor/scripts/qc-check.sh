#!/bin/bash
# Pro QC check for a finished video file.
# Usage: qc-check.sh <video-file>
# Measures: stream info, loudness (LUFS / true peak), black segments,
# frozen segments and long silences. Read-only; never modifies the file.
set -u
FILE="${1:-}"
if [ -z "$FILE" ] || [ ! -f "$FILE" ]; then
  echo "Usage: qc-check.sh <video-file>"
  exit 1
fi

echo "== File =="
echo "$FILE"
ffprobe -v error -show_entries format=duration,size,bit_rate \
  -show_entries stream=codec_type,codec_name,width,height,r_frame_rate,sample_rate,channels \
  -of default=noprint_wrappers=1 "$FILE"

echo
echo "== Loudness (target: about -14 LUFS, true peak <= -1 dBTP) =="
ffmpeg -hide_banner -nostats -i "$FILE" -vn \
  -af loudnorm=print_format=json -f null - 2>&1 | tail -n 15

echo
echo "== Black segments (blackdetect, min 0.5s) =="
OUT=$(ffmpeg -hide_banner -nostats -i "$FILE" -an \
  -vf "blackdetect=d=0.5:pix_th=0.10" -f null - 2>&1 | grep -i "black_start" || true)
if [ -z "$OUT" ]; then echo "None found. OK"; else echo "$OUT"; fi

echo
echo "== Frozen segments (freezedetect, min 2s) =="
OUT=$(ffmpeg -hide_banner -nostats -i "$FILE" -an \
  -vf "freezedetect=n=-60dB:d=2" -f null - 2>&1 | grep -i "freeze_start" || true)
if [ -z "$OUT" ]; then echo "None found. OK"; else echo "$OUT"; fi

echo
echo "== Long silences (silencedetect below -45dB, min 1.5s) =="
OUT=$(ffmpeg -hide_banner -nostats -i "$FILE" -vn \
  -af "silencedetect=noise=-45dB:d=1.5" -f null - 2>&1 | grep -i "silence_start" || true)
if [ -z "$OUT" ]; then echo "None found. OK"; else echo "$OUT"; fi

echo
echo "QC measured checks done. Now check sampled frames and caption sync by eye."
