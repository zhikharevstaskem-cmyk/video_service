#!/usr/bin/env bash
set -euo pipefail
for attempt in {1..30}; do
  if curl -s --max-time 1 -o /dev/null http://127.0.0.1:8888/; then break; fi
  sleep 1
done
marker=$(mktemp)
trap 'rm -f "$marker"' EXIT
ffmpeg -hide_banner -loglevel error -re -f lavfi -i testsrc2=size=320x180:rate=15 -f lavfi -i sine=frequency=440 -t 16 -c:v libx264 -g 15 -c:a aac -f flv rtmp://127.0.0.1/live/lesson &
publisher=$!
curl --retry 12 --retry-all-errors --retry-delay 1 --max-time 5 -fsS http://127.0.0.1:8888/live/lesson/index.m3u8 | grep '#EXTM3U'
wait "$publisher"
sleep 2
recording=$(find recordings -name '*.mp4' -newer "$marker" -print -quit)
ffprobe -v error -show_entries stream=codec_name -of csv=p=0 "$recording" | grep -Fx h264
