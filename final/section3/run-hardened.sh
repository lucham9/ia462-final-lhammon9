#!/bin/bash
set -e

cd "$(dirname "$0")"

docker run -d \
  --name ia462-hardened \
  -p 127.0.0.1:5000:5000 \
  --read-only \
  --tmpfs /tmp:rw,noexec,nosuid,size=16m \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --security-opt seccomp=seccomp-profile.json \
  --memory 256m \
  ia462-midterm:hardened
