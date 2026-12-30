#!/usr/bin/env bash
set -euo pipefail

# Generate full-resolution MP4 (H.264), WebM (VP9), and WebP posters from animated GIFs
# (preserving original dimensions & visual quality at ~10-16x smaller size),
# plus crisp 640px Retina WebP/fallback thumbnails for static images.

mkdir -p tn/images

for gif in images/*.gif; do
  [ -e "$gif" ] || continue
  stem="${gif%.gif}"
  ffmpeg -y -i "$gif" -movflags +faststart -pix_fmt yuv420p -c:v libx264 -crf 18 -preset slow "${stem}.mp4"
  ffmpeg -y -i "$gif" -c:v libvpx-vp9 -crf 28 -b:v 0 -pix_fmt yuv420p -row-mt 1 "${stem}.webm"
  ffmpeg -y -i "$gif" -frames:v 1 -c:v libwebp -q:v 88 "${stem}_poster.webp"
done

for img in images/*.png images/*.jpg; do
  [ -e "$img" ] || continue
  base=$(basename "$img")
  stem="${base%.*}"
  ffmpeg -y -i "$img" -vf "scale='min(640,iw)':-1:flags=lanczos" "tn/images/$base"
  ffmpeg -y -i "$img" -vf "scale='min(640,iw)':-1:flags=lanczos" -c:v libwebp -q:v 90 "tn/images/${stem}.webp"
done
