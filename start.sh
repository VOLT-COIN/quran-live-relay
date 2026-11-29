#!/bin/bash
set -e
curl -sL -o video.mp4 "https://drive.google.com/uc?export=download&id=${DRIVE_ID:-1XxVx-P8BOLAw41-IRro9mVeK5jjYST5v}"
SIZE=$(stat -c%s video.mp4 || echo 0)
echo "video size: $SIZE"
python3 -m http.server "${PORT:-10000}" --bind 0.0.0.0 --directory /tmp >/dev/null 2>&1 &
while true; do
  ffmpeg -hide_banner -loglevel warning -re -stream_loop -1 -i video.mp4 \
    -c copy -f flv "rtmps://live-api-s.facebook.com:443/rtmp/${STREAM_KEY}" \
    || echo "ffmpeg exited rc=$?"
  sleep 5
done
