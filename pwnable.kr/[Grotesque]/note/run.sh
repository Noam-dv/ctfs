#!/bin/sh
set -eu

image="note"
container="note"

docker build -t "$image" .
docker rm -f "$container" >/dev/null 2>&1 || true
docker run -d \
  --name "$container" \
  --restart always \
  --privileged \
  --pids-limit 30 \
  --memory 256m \
  --cpus 1.0 \
  -p 127.0.0.1:10040:10040 \
  "$image"

printf 'running: nc 127.0.0.1 10040\n'
