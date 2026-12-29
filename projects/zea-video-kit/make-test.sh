#!/usr/bin/env bash
set -euo pipefail
# Synthetic fixture. Never overwrite an existing file.
ffmpeg -hide_banner -loglevel error -nostdin -n \
  -f lavfi -i "color=blue:s=640x360:r=30:d=3" \
  -f lavfi -i "color=red:s=640x360:r=30:d=3" \
  -f lavfi -i "color=green:s=640x360:r=30:d=3" \
  -f lavfi -i "sine=frequency=440:sample_rate=48000:duration=9" \
  -filter_complex "[0:v][1:v][2:v]concat=n=3:v=1:a=0,drawgrid=w=640:h=360:t=2,format=yuv420p[bg];color=white:s=40x40:r=30:d=9[box];[bg][box]overlay=x='mod(t,3)*200':y=160:shortest=1[v];[3:a]volume=0:enable='between(t,3,6)'[a]" \
  -map "[v]" -map "[a]" -c:v libx264 -pix_fmt yuv420p -c:a aac zea-test.mp4
