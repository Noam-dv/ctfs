#!/bin/sh
set -eu

image="nuclear"
container="nuclear"

cd "$(dirname "$0")"

docker build -t "$image" .
docker rm -f "$container" >/dev/null 2>&1 || true

docker run -d \
  --name "$container" \
  --restart always \
  --cap-add=SYS_PTRACE \
  --security-opt seccomp=unconfined \
  --pids-limit 512 \
  --memory 2g \
  --cpus 1.0 \
  -v "$PWD:/work" \
  -p 127.0.0.1:10053:10053 \
  "$image"

docker exec "$container" sh -c '
  apt-get update &&
  apt-get install -y --no-upgrade \
    gdb gdbserver python3 python3-pip git tmux procps &&
  pip3 install pwntools
'

printf "running: nc 127.0.0.1 10053\n"
printf "debugging: docker exec -it nuclear bash\n"ls