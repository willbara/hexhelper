# Hex Helper

![Hex Helper's panel in game: a 3-step plan with confidence %, predicted enemy replies, and the plan's arrows on the map](example.png)

This started as a mod I wanted for a Flash game I used to play. Hex Empire, the 2009 turn-based strategy
one where you're a little red (or purple, or blue, or green) nation trying to take over a hex map. I just
wanted a "next best move" hint. It kind of got out of hand.

It turned into an in-game panel that plans your whole turn, draws the moves on the map, tells you
what the enemies are going to do next, and can play the turn for you if you want. It simulates
the game's rules and AI, including Flash's unusual tie-breaking. The latest Hard test rotated through
all four nations. Normal won 58 of 96 games and aggressive won 60 of 96. See [the results](docs/FINDINGS.md).

> **Bring your own unmodified `hex_empire.exe` Flash projector to build the game.** This checkout
> tracks exported scripts in `game/src` and the combined frame in `game/mods`. The projector and SWF
> binaries are ignored by Git.

## What you get

- **A turn plan.** Up to 5 moves as one plan, so it finds combos like softening up a defender with one
  army and finishing it with another. Shows up as numbered arrows plus one line per step, each with a
  confidence %. Confidence measures agreement among the best plans.
- **Enemy predictions.** It replays the enemies' next turn with a copy of their AI and tells you what's
  coming ("Replies 100%: Bluegaria takes Turku"). The percentage is a rolling score for
  changed army positions and troop counts.
  Press `R` to circle the places the enemy is predicted to take if you follow the plan.
- **Speech and pact timing.** You only get one of each per game; it figures out when the speech is worth
  it and who to sign the pact with.
- **Aggressive mode.** Picks the nation that's cheapest to wipe out, puts a crosshair on its capital, and
  goes for it, including multi-army assaults where the first armies wear the garrison down.
- **Hover preview.** Select an army, hover a hex, see what that move would do.
- **Match summary.** When the game ends (win, loss or surrender) the panel expands into a three-page
  report:
  - **Overview:** your numbers (battles, troops traded, towns taken and lost, peak power and income,
    speech and pact), your playstyle with the stat behind each label ("Aggressive: 34% of your moves were
    attacks", "Defender: you held off 17 of 22 attacks, mostly from Greenland"), your main rival, and a
    career record kept on your computer.
  - **Timeline:** a line chart of every nation's power across the match (point at it for the numbers),
    plus a table of who attacked whom and who knocked out whom.
  - **Lessons:** the turning point, your best turn, the enemy round that hurt most, close calls on your
    capital, and how your turns compared with Hex Helper's plan. Each turn is graded by replaying the
    enemies' reply to your moves and to its plan, and the costliest turns are listed with what it wanted
    to do instead.

  Press `S` to open it mid-game for a "match so far".
- It adapts how hard it thinks to how fast your machine runs it (the panel shows seconds per plan).

### Keys (on your turn)

| key | what it does |
|---|---|
| `N` | play the next step of the plan |
| `A` | auto-play the rest of the plan |
| `E` | end turn |
| `M` | switch normal / aggressive (or click the mode button) |
| `R` | toggle red rings around predicted direct losses (off by default) |
| `H` | show / hide the panel (after a match: the summary) |
| `S` | match summary on / off (`←` `→` switch pages, `Esc` closes) |

You can drag the panel by its background. Opening the summary cancels autoplay.
Close the summary or any game dialog before playing a step. Income is the scheduled troop
spawn before the 99-unit limit, rounded down per town.

## Setting it up

You'll need Python 3, Java 11+, `curl` and `unzip`. On Linux/macOS the game runs fine under Wine; on
Windows, run the scripts from Git Bash or WSL and launch the built `.exe` like normal.

```sh
scripts/setup.sh /path/to/hex_empire.exe     # extracts + decompiles your copy (grabs the FFDec decompiler)
scripts/build.sh                             # -> game/hex_empire_hexhelper.exe
wine game/hex_empire_hexhelper.exe
```

Setup reads your projector and refreshes the script export after checking the game.
The build compiles in a temporary directory and decompiles the result to check for the advisor
before replacing the playable files.

Run `test/soak.sh` for a repeatable offline check with Node.js 18+.
See [the test guide](test/README.md) for longer runs and replaying a particular map.

## How it works (short version)

1. **It rebuilt the rules.** It copies the board into plain arrays and re-implements the game's rules on
   top: movement (sea travel through ports included), combat (fully deterministic, no dice), annexing,
   morale, wiping out nations, spawning troops. `test/fidelity.js` checks it against the game's real
   functions after every single move: 0 mismatches over 186,751 moves in the latest rules check.
2. **It searches whole turns.** A beam search over up to 5 moves (plus speech/pact) scores where each plan
   leaves you: troops, morale, income, what the enemies can take back, what you can hit next turn, and how
   far your armies are from their targets.
3. **It plays out the enemy's turn.** For the 16 best plans it runs every enemy's next turn with a copy of
   the game's AI and keeps the plan that holds up best. The simulator models how
   Flash's (unstable) `Array.sort` breaks ties, which I had to measure inside the real Flash Player
   ([test/sorttest](test/sorttest/README.md)).
4. **Then it got tuned.** I ran tens of thousands of simulated games, compared settings on the same maps,
   and only kept the winners that held up on maps they'd never seen.

The long version (game mechanics, how the AI decides, what worked and what flopped) is in
[docs/FINDINGS.md](docs/FINDINGS.md).

## What's in here

| path | what it is |
|---|---|
| `advisor/advisor.as` | the mod itself (ActionScript 2), spliced into the game's main script by `build.sh` |
| `scripts/` | `setup.sh`, `build.sh`, `projector.py` (splits/joins Flash projector exes), `sorttest.sh` |
| `test/` | offline test rig: rules check, full games vs the real AI, settings sweeps ([README](test/README.md)) |
| `docs/FINDINGS.md` | mechanics, AI behaviour, results, lessons |

If you want to fiddle with it, the knobs are in the `HWA_W` line at the top of `advisor/advisor.as`. Run
them through `test/arena.js` or `test/sweep.sh` before rebuilding so you know whether a change helps.

## Credits and the fine print

- Hex Empire is © its original authors (Meta:Sauce / Minijuegos). The scripts patch a copy you bring yourself.
- Decompiling and recompiling uses [JPEXS Free Flash Decompiler](https://github.com/jindrapetrik/jpexs-decompiler)
  (GPL), which `setup.sh` downloads for you.
- Single-player only. Hex Empire doesn't have multiplayer, so nobody's getting cheated here.
