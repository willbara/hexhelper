# Findings

This guide covers the game rules, the AI and the experiments that shaped the advisor.
The historical tuning runs used roughly 52,000 simulated games.

**Use the [December verification](#december-2026-verification) for current results.** The earlier
tuning table used only the first seat and an opponent missing Flash's capital-defense behavior.

All win rates are for your nation against three AI nations. On Hard (difficulty 10) the AI is biased to
target you and to avoid fighting each other, so it's effectively 1 vs 3.

## Game mechanics (from the decompiled code, verified move-for-move)

**Board.** 20 x 11 hexes, 4 nations, capitals start in the corners. Land, sea, towns and ports; ports are
land hexes next to sea and are the only way onto the water.

**Turns.** Each turn you get `min(5, number of armies)` moves. An army moves 1 hex, or 2 hexes if the hex in
between is empty and has no town or port. From a port it can also move into the sea; at sea it moves
through empty sea hexes and can land anywhere adjacent.

**Combat.** There's no randomness. Power = troops + morale, and morale is capped at the army's troop count.
- The attacker wins if its power is strictly greater; ties go to the defender.
- The winner loses `floor(loserPower / winnerPower * attackerTroops)` troops, with at least one survivor.
  Even when the defender wins, the formula uses the attacker's troop count.
- The losing side's whole nation loses `floor(loserTroops / 10)` morale on every army.

**Annexing.** Moving onto a land hex claims it plus every adjacent empty land hex without a town or port.
Morale gained (all armies / the moving army): capital 50/30 (an already-conquered capital 30/20),
town 10/10, port 5/5, each land hex 1/0. The previous owner loses 30 / 10 / 5 morale on all armies for a
conquered capital / town / port.

**Elimination.** Taking a nation's own capital eliminates it instantly: all its armies are destroyed and all
its land becomes yours. Capitals that nation had conquered are liberated with fresh 99/99 armies. Taking
any capital while you already hold two conquered capitals (whose nations have no armies left) wins the game.

**Income (end of each of your turns).** With T towns (capitals count), P ports and L land hexes, every town
gets `5 + floor((L + 5P) / T)` troops and each capital you hold gets 5 more. So a town and a port are each
worth about 5 troops per turn and each land hex about 1. Ports add to every town's spawn, and towns are
where the troops appear. Armies are capped at 99 and any overflow is lost.

**Morale upkeep.** Armies that didn't move lose 1 morale at the end of the turn, and every army's morale is
at least `floor(nation's total troops / 50)`.

**Give Speech** (once per game) adds 50 morale to every one of your armies, still capped by troops.
**Sign Pact** (once per game, refused when you're much weaker than someone) makes that nation's AI stop
attacking you while 3 or more nations still hold their capitals. Breaking it by moving onto their land
gives them 30 morale.

## How the game's AI decides

On each AI move, every movable army scores each hex it can reach with `finalProfitability`:
- distance to the nearest enemy capital (precomputed paths; on Hard, +20 toward your capital);
- +1,000,000 for a capital it can take, +20 near capitals, +5 for towns, +3 for ports and hexes near towns;
- +1,000 for attacking an enemy near the moving nation's capital, where it also skips the wait for support
- on Hard, -250 for attacking non-human armies, which is why all three AIs gang up on you;
- a "wait for support" flag when the area around the target is stronger than its own forces nearby.

It moves the best army to its best hex. If that move is flagged "wait for support", it moves the nearest
other army toward the target instead, for up to 5 turns of waiting. The AI has no randomness except in
how it breaks ties, which goes through Flash's unstable `Array.sort` (measured in
`test/sorttest/README.md`). With that sort reproduced, the advisor's copy predicts 100% of AI turns in tests.

## Historical tuning results (Hard, % of games won)

| step | normal | notes |
|---|---|---|
| Game's own AI in your seat | 0% | baseline (0/50) |
| Score each move on its own (first version) | - | easily outplayed by the AI |
| Simulator + beam search of whole turns | 23-33% | exact rules model, 5-move plans |
| Wider search | 38-42% | little gain past ~400 positions per turn |
| Replay the enemy turn with a copy of the AI, re-rank the top 16 plans | 52-64% | the biggest single jump |
| Sign Pact + Give Speech as plan steps | +5-6 points | the pact does most of it (+8-9 points in aggressive mode) |
| Tuning: less fear of counter-attacks, enemy losses worth ~2x | 82% | it had been playing too passively |
| Exact AI copy (Flash tie-breaking) | 84% | measured against the faithful opponent |

Aggressive mode goes after the nation that's cheapest to eliminate. It won 64% when introduced, 76-85%
after its first tuning, and 87-92% with pacts, speeches and the original AI model. It wins in ~32-34 turns,
against ~37 for normal mode. On Medium both modes win 94-96%.

### What didn't help
- Looking one more turn ahead (a greedy version of your next turn after the enemy replay).
- A "gang-up" threat model (several enemy armies attacking one target in sequence), either for every
  target or only for your capital.
- Moving distant armies toward the next target before the current one falls. It weakens the assault.
- Ignoring armies of nations other than the target: 70% wins against 89%.
- More caution in aggressive mode, or using the speech more freely.
- Fine-tuning aggressive mode past its current settings. All ~35 variants landed within noise.

### Where games are decided (aggressive mode, Hard)
On average the eliminations happen at turns 11, 24 and 33, so the second nation takes longest. The ~10% of
losses are all your capital falling (turns 6-35), usually to an AI that builds up nearby over several turns.

## Method notes
- Every comparison ran on the same maps (same seed), and we confirmed each winner on a second, unseen set of
  maps before adopting it. With 200 games, differences under ~10 games are noise.
- `test/fidelity.js` checks the rules model against the game's real functions after every move and end of
  turn, and expects 0 mismatches.
- The earlier rows were measured against an opponent that broke ties like JavaScript. We re-measured the last
  row and the aggressive figures using the measured Flash sort.

## December 2026 verification

A live Flash Player 9 replay on Hard map 569294 exposed a discrepancy on Greenland's last
move of turn four. Flash merged army 195 into 185. Both the old simulator and the offline
opponent chose a support move instead. The game initializes `n_capital` to `false`, then
writes indexed flags to it. Flash retained those flags and JavaScript silently discarded them.
The arena now initializes the array before calling the game's helper, and the advisor reads
the actual flag. Replaying that map in an instrumented Flash build then matched all 58 enemy
moves over six rounds, including the merge. Those six rounds also matched army counts and morale.

The updated arena sets the game's duel flag, advances the turn number when the human seat starts,
and uses the in-game N / autoplay executor. Runs below used the advisor exported from the rebuilt
SWF, fixed search size, no time limit and equal representation of all four seats. Easy and Medium
used 16 games each. Hard used 48 games per mode per seed.

| Difficulty | Mode | Seeds | Wins | Losses | Draws |
|---|---|---|---:|---:|---:|
| Easy | Normal | 83 | 15 | 1 | 0 |
| Medium | Normal | 83 | 15 | 1 | 0 |
| Hard | Normal | 83, 32917 | 58 | 37 | 1 |
| Hard | Aggressive | 83, 32917 | 60 | 36 | 0 |

The 224 games matched 16,460 completed AI turns in the Node sandbox. All 7,614 graded turns played
to plan had zero gap. These counts exclude turns interrupted by game over. Independently,
`node fidelity.js 1 200` checked 186,751 moves, including 34,103 battles, and 40,133 turn endings
with zero mismatches. The movement check includes the order and duplicates used by the AI.

For a separate timing comparison, both planners played the same 24 Hard games as Redosia
(seed 777) against the corrected opponent. The original and revised versions won 16 and 17 games
respectively in normal mode, and 20 each in aggressive mode. This sample is too small to establish
a change in playing strength. Average Node search time fell from 43.6 to 41.8 ms in normal mode
and from 56.1 to 46.2 ms in aggressive mode. These are local timings under concurrent load.
Flash adjusts the search size and has a six-second budget.
