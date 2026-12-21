#!/bin/bash
set -u
cd "$(dirname "$0")"

PARALLEL=6
ROUNDS=10

for round in $(seq 1 $ROUNDS); do
    echo "=== round $round: launching $PARALLEL parallel attempts ==="
    pids=()
    for i in $(seq 1 $PARALLEL); do
        timeout 310 python3 xpl.py > "/tmp/note_run_${round}_${i}.log" 2>&1 &
        pids+=($!)
    done
    for pid in "${pids[@]}"; do
        wait "$pid"
    done

    for i in $(seq 1 $PARALLEL); do
        f="/tmp/note_run_${round}_${i}.log"
        flagline=$(grep "flag = " "$f")
        if [ -n "$flagline" ]; then
            echo "=== FOUND IT: round $round attempt $i ==="
            echo "$flagline"
            exit 0
        fi
    done
    echo "round $round: no luck yet"
done

echo "=== exhausted $ROUNDS rounds without flag ==="
exit 1
