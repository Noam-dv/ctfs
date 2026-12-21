#!/bin/bash
set -u
cd "$(dirname "$0")"

for i in $(seq 1 8); do
    out=$(timeout 90 python3 xpl.py 2>&1)
    lasttry=$(echo "$out" | grep -oE 'allocating pages: [0-9]+' | tail -1)
    stackphase=$(echo "$out" | grep -c 'allocating stack frames')
    flag=$(echo "$out" | grep -c 'flag = ')
    echo "run $i: last=[$lasttry] reached_stack_phase=$stackphase got_flag=$flag"
done
