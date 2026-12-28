#!/usr/bin/env bash
# Reproducible checks, one low-priority process at a time. Set ADV_FILE for a built frame.
set -euo pipefail
cd "$(dirname "$0")"
NODE=$(command -v node || echo ../tools/node/bin/node)
games=${1:-12}
seed=${2:-32917}
if [[ ! $games =~ ^[1-9][0-9]*$ || ! $seed =~ ^[1-9][0-9]*$ || $seed -ge 2147483647 ]]; then
  echo "usage: ./soak.sh [positive games per run] [seed 1..2147483646]" >&2
  exit 2
fi
unset HWA_OVERRIDE MAP SUMMARY_NOISE SUMMARY_SHOW DIAG
nice -n 19 "$NODE" regression.js
nice -n 19 "$NODE" fidelity.js "$seed" "$games"
export SEAT=rotate FIDELITY=1
for difficulty in 0 5 10; do
  nice -n 19 "$NODE" arena.js ai "$games" "$difficulty" "$seed"
done
export CONF=1 SUMMARY=1
for aggressive in 0 1; do
  HWA_AGGR=$aggressive nice -n 19 "$NODE" arena.js adv "$games" 10 "$seed"
done
SUMMARY_NOISE=0.1 nice -n 19 "$NODE" arena.js adv "$games" 5 "$seed"
