#!/bin/bash
set -e

cd "$(dirname "$0")"

docker run -d \
  --name ia462-final-hardened \
  -p 127.0.0.1:5000:5000 \
  --read-only \
  --tmpfs /tmp:rw,noexec,nosuid,size=16m \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --security-opt seccomp=./seccomp.json \
  --pids-limit 100 \
  --memory 256m \
  --cpus 0.5 \
  ia462-final:reproduce

