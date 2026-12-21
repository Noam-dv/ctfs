#!/bin/bash
set -u
cd "$(dirname "$0")"

MAX_ATTEMPTS=200
attempt=0

strip_ansi() {
    sed -r 's/\x1b\[[0-9;]*[a-zA-Z]//g'
}

while [ "$attempt" -lt "$MAX_ATTEMPTS" ]; do
    attempt=$((attempt+1))
    start_ts=$(date +%s)
    output=$(timeout 1800 python3 xpl.py 2>&1)
    end_ts=$(date +%s)
    clean=$(echo "$output" | strip_ansi)
    lasttry=$(echo "$clean" | grep -oE 'allocating pages: [0-9]+' | tail -1)
    stackphase=$(echo "$clean" | grep -c 'allocating stack frames')
    elapsed=$((end_ts - start_ts))
    echo "attempt $attempt (${elapsed}s): last=[$lasttry] stack_phase_hits=$stackphase"

    if echo "$clean" | grep -q "flag = "; then
        echo ""
        echo "=== SUCCESS on attempt $attempt ==="
        echo "$clean" | grep "flag = "
        exit 0
    fi
done

echo "=== gave up after $MAX_ATTEMPTS attempts, no flag ==="
exit 1
