#!/usr/bin/env bash
# Compare configurations on identical maps. Input lines: N {} or A {"rerank":8}.
set -eu
cd "$(dirname "$0")"
NODE=$(command -v node || echo ../tools/node/bin/node)
JOBS=${JOBS:-4}
if [[ $# != 3 || ! $JOBS =~ ^[1-9][0-9]*$ ]]; then
  echo "usage: JOBS=4 ./sweep.sh GAMES DIFFICULTY SEED < configs" >&2
  exit 2
fi

run_config() {
  local line=$1 aggr=0 out
  shift
  case "$line" in
    "A "*) aggr=1 ;;
    "N "*) ;;
    *) echo "expected N or A followed by settings: $line" >&2; return 1 ;;
  esac
  if ! out=$(HWA_AGGR="$aggr" HWA_OVERRIDE="${line#* }" nice -n 19 "$NODE" arena.js adv "$@" 2>&1); then
    printf 'FAILED %s\n%s\n' "$line" "$out" >&2
    return 1
  fi
  printf '%s\n' "$out" | awk -v cfg="$line" '
    /^mode=/ { sub(/^.* wins=/, "wins="); result=$0 }
    /^avgWin/ { turns=$0 }
    /^speeches/ { special=$0 }
    /^searches=/ { speed=$0 }
    END {
      if (!result) exit 1
      print result, turns, special, speed, cfg
    }'
}

# Wait for each child explicitly. A bare wait loses a failing arena's exit code.
failed=0
pids=()
while IFS= read -r line || [[ -n $line ]]; do
  [[ -n $line ]] || continue
  if (( ${#pids[@]} >= JOBS )); then
    wait "${pids[0]}" || failed=1
    pids=("${pids[@]:1}")
  fi
  run_config "$line" "$@" &
  pids+=("$!")
done
if (( ! ${#pids[@]} )); then echo "no sweep configurations" >&2; exit 2; fi
for pid in "${pids[@]}"; do wait "$pid" || failed=1; done
exit "$failed"
