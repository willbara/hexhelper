# Tests

Offline tests for Hex Helper (`../advisor/advisor.as`). They load the game's **real rules** (frame 11 of
your decompiled copy in `../game/src`, created by `scripts/setup.sh`) and the advisor into one Node.js
sandbox, generate maps with the game's own map generator, and play full games against the game's own AI.
Nothing here modifies any game file.

Needs Node.js 18+. The shell runners fall back to `tools/node/bin/node` when Node is missing from
your PATH. On Linux x64, `scripts/setup.sh <exe> --with-node` can install that copy. For the direct
Node commands below, run `export PATH="$PWD/../tools/node/bin:$PATH"` from this folder if needed.

| file | what it does |
|---|---|
| `soak.sh` | one command for regression checks, rules, AI, both advisor modes and off-plan grading |
| `regression.js` | 400 recorded Flash sorts, merge budgets, pact thresholds, match resets, controls and income |
| `lib.js` | loads rules + advisor, builds boards (graphics stubbed), installs Flash's sort, shared helpers |
| `fidelity.js` | checks the advisor's model reproduces the real rules exactly (every move and end of turn) |
| `arena.js` | full games: your seat played by Hex Helper (`adv`) or the game's AI (`ai`) vs 3 AIs |
| `sweep.sh` | runs several advisor configurations on the same maps (4 at a time, low priority; `JOBS=n` to change) |
| `sorttest/` | the experiment that measured how Flash's `Array.sort` orders ties (see its README) |

## Commands (from this folder)

```sh
./soak.sh                                  # 12 maps and six 12-game runs, one worker
./soak.sh 200 777                          # longer run, 200 maps and 1,200 games
node regression.js
SEAT=rotate FIDELITY=1 SUMMARY=1 node arena.js adv 48 10 83
MAP=2603 SEAT=0 HWA_AGGR=1 node arena.js adv 1 10 1   # replay a particular Flash map
node fidelity.js 1 10                       # rules check: expect "mismatches=0"
node arena.js adv 50 10 777                 # 50 hard games, Hex Helper in normal mode
HWA_AGGR=1 node arena.js adv 50 10 777      # same, aggressive mode
node arena.js ai 50 10 777                  # baseline: the game's own AI in your seat
FIDELITY=1 node arena.js ai 20 10 11        # share of AI turns the advisor's copy of the AI predicts exactly
CONF=1 node arena.js adv 20 10 1            # also report step confidence and live prediction accuracy
DIAG=1 HWA_AGGR=1 node arena.js adv 50 10 1 # per-game elimination turns and how losses happened
HWA_OVERRIDE='{"rerank":8}' node arena.js adv 50 10 777   # try other settings (HWA_W in advisor.as)
SUMMARY=1 SUMMARY_SHOW=2 node arena.js adv 20 10 777       # collect the match summary; print the first 2 as text
SUMMARY=1 SUMMARY_NOISE=0.1 node arena.js adv 20 10 777    # same, with random off-plan moves (tests turn grading)

# compare settings on the same maps (N = normal, A = aggressive):
./sweep.sh 200 10 777 <<'EOF'
N {}
A {}
A {"aggThreat":0.5}
EOF
```

Arguments are `[adv|ai] [games] [difficulty] [seed]`; difficulty is 0, 5 or 10 (hard). The same seed gives the
same maps, so compare settings with one seed and confirm a winner on a second seed before adopting it -
differences of under ~10 games in 200 are noise.

The default human seat is 0 (Redosia). Set `SEAT=1`, `2` or `3` for Violetnam, Bluegaria or
Greenland. `SEAT=rotate` cycles through them in turn order starting at 0. Use a multiple of four games
for equal coverage. `DIAG=1` prints the map number and seat. `MAP` takes an in-game map number,
whereas the seed chooses a series of maps. Seeds must be between 1 and 2147483646.

The arena executes plan steps through the same function as N and autoplay. Unplayable plans fail
the run. `FIDELITY=1` checks completed AI turns against the model, including land ownership, troop
counts, morale, moved flags, pacts and wait-for-support state. With `SUMMARY=1` it also checks
changed army positions across full enemy rounds. `SUMMARY=1` checks every graded turn
played to plan, including outliers that would be invisible in the printed percentiles. Deliberate
noise and the experimental second ply skip the zero-gap check. The sweep fails if any worker fails.

To test a *built* game instead of the source, decompile it and point `ADV_FILE` at the script:

```sh
java -jar ../tools/ffdec/ffdec.jar -export script /tmp/hexcheck ../game/hexhelper.swf
ADV_FILE=/tmp/hexcheck/scripts/frame_11/DoAction.as ./soak.sh 12 32917
```

## Flash smoke test

Run the built projector in Flash Player 9. Check that map selection remains unobstructed.
On Hard, choose a capital, wait for a plan, press N, then A. Check R on a turn with predicted
losses. Toggle M and check the target. Open S, cycle through all pages and try N and E while
the summary is open. Neither should play a move. Repeat with the pact dialog. Close the panel
with H, finish or surrender the match and start another. Check that the first turn has no
accuracy percentage from the prior game.

## Notes
- Every game runs on one core. `sweep.sh` runs 4 at a time at the lowest priority by default, and a
  200-game run can take several minutes per configuration.
- Search times reported here use Node's JIT; Flash's ActionScript 2 engine is much slower. `node --jitless`
  gives a closer idea. In the game the advisor adapts its search size to how long it takes.
- ActionScript 2 returns `undefined` when reading a property of something missing, and the game relies on
  that; `lib.js` rewrites the rules to use optional chaining so they run the same way in JavaScript.
- `SUMMARY=1` also prints the spread of the playstyle metrics, which is how `HWA_STYLE` in `advisor.as` was
  calibrated (against Hex Helper's own play, so a label means "unusual even for a strong player"). Turns played
  exactly to plan must grade 0 (`gapMin`/`gapMax` 0.0 without noise). The summary doesn't change any game:
  results are identical with and without it.
- The game's AI occasionally "moves" an army that has nowhere to go. That's a bug in the game, and in
  Flash the army drops off the board. Both the tests and the advisor's copy of the AI reproduce it.
