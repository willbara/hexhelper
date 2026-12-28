// Full games against the game's real AI. Your seat (default nation 0) is played by Hex Helper ("adv") or by the
// game's own AI ("ai"); the other seats are always the game's AI at the given difficulty (0, 5 or 10 = hard).
//   node arena.js [adv|ai] [games] [difficulty] [seed]
// Environment:
//   SEAT=0..3            human nation, or "rotate" to cycle through all four
//   MAP=number           replay a particular in-game map
//   HWA_AGGR=1           aggressive mode
//   HWA_OVERRIDE='{...}' override advisor settings (HWA_W), e.g. '{"rerank":8}'
//   CONF=1               also report step confidence and live enemy-prediction accuracy
//   FIDELITY=1           check each completed AI turn in either mode
//   ADV_FILE=path        test a decompiled DoAction.as from a built SWF instead of advisor/advisor.as
//   SUMMARY=1            also collect the end-of-match summary; prints playstyle metrics and their spread
//   SUMMARY_SHOW=n       print the full summary text of the first n games
//   SUMMARY_NOISE=0.3    (mode adv) now and then play a random legal move instead of the plan, then end the turn
const { createSandbox, makeBoard, startTurn, clearDead, endTurn } = require("./lib");
const mode = process.argv[2] || "adv";
const games = +(process.argv[3] || 10);
const difficulty = +(process.argv[4] || 10);
const seed = +(process.argv[5] || 7);
const seat = process.env.SEAT ?? "0";
const map = process.env.MAP === undefined ? undefined : Number(process.env.MAP);
if (!["adv", "ai"].includes(mode) || !Number.isSafeInteger(games) || games < 1 ||
    ![0, 5, 10].includes(difficulty) || !Number.isInteger(seed) || seed <= 0 || seed >= 2147483647 ||
    !["0", "1", "2", "3", "rotate"].includes(seat) ||
    (map !== undefined && (!Number.isSafeInteger(map) || map < 0 || map > 999999))) {
  throw new Error("usage: [SEAT=0|1|2|3|rotate] [MAP=0..999999] node arena.js adv|ai games 0|5|10 seed(1..2147483646)");
}
const ctx = createSandbox({ seed, difficulty });
ctx.hwa.aggr = process.env.HWA_AGGR === "1";
if (process.env.HWA_OVERRIDE) {
  const changes = JSON.parse(process.env.HWA_OVERRIDE);
  if (!changes || typeof changes !== "object" || Array.isArray(changes)) throw new Error("expected a settings object");
  for (const [k, v] of Object.entries(changes)) {
    if (!Object.hasOwn(ctx.HWA_W, k) || !Number.isFinite(v)) throw new Error("invalid advisor setting: " + k);
    ctx.HWA_W[k] = v;
  }
}
const SUM = !!process.env.SUMMARY, SHOW = +(process.env.SUMMARY_SHOW || 0), NOISE = +(process.env.SUMMARY_NOISE || 0);
if (!(NOISE >= 0 && NOISE <= 1)) throw new Error("SUMMARY_NOISE must be in [0, 1]");
if (SUM) ctx.hwaStatsInstall();
// noise has its own random numbers so the maps stay the same as without it
let nseed = seed * 7919 + 1;
const nrnd = () => { nseed = (nseed * 16807) % 2147483647; return nseed / 2147483647; };
const sums = [];

const diag = [];
let wins = 0, losses = 0, draws = 0, winTurns = 0, firstKills = [];
let searches = 0, searchMs = 0, maxSearch = 0, evals = 0, speeches = 0, pacts = 0;
let predOk = 0, predTot = 0, graded = 0;
let confSum = 0, confN = 0, fidTurns = 0, fidSame = 0;
const origEval = ctx.hwaEval;
ctx.hwaEval = function (a, b) { evals++; return origEval(a, b); };

for (let g = 0; g < games; g++) {
  const me = seat === "rotate" ? g % 4 : Number(seat);
  const foes = [0, 1, 2, 3].filter((p) => p !== me);
  const B = makeBoard(ctx, me, map);
  const fail = (msg) => { throw new Error(`game ${g + 1}, MAP=${B._parent.seed} SEAT=${me}, turn ${B.turns}, party ${B.turn_party}: ${msg}`); };
  ctx.hwa.target = -1; ctx.hwa.predNext = null; ctx.hwa.keepPlan = false;
  if (SUM) ctx.hwaStatsReset(B);
  let result = "draw", firstKill = 0; const killTurns = [];
  for (let turn = 0; turn < 120 && result == "draw"; turn++) {
    for (let p = 0; p < 4 && result == "draw"; p++) {
      if (!B.hw_parties_armies[p].length) continue;
      startTurn(ctx, B, p);
      if (p === me && ctx.hwa.predNext) ctx.hwaCheckPrediction(B);
      if (p === me && SUM) ctx.hwaStatsTurnStart(B);
      if (p == me && mode == "adv") {
        const t0 = Date.now();
        ctx.hwaStartSearch(B);
        while (!ctx.hwa.job.done) ctx.hwaStep();
        ctx.hwaFinish();
        const ms = Date.now() - t0; searchMs += ms; searches++; if (ms > maxSearch) maxSearch = ms;
        if (process.env.CONF) for (const d of ctx.hwa.plan) { confSum += d.conf; confN++; }
        // Exercise the same plan executor that N and autoplay use in Flash.
        while (ctx.hwa.plan.length) {
          const d = ctx.hwa.plan[0];
          if (d.code >= 0 && NOISE && nrnd() < NOISE) {
            // play some other legal move instead, then end the turn (the rest of the plan no longer applies)
            const own = ctx.getMovableArmies(me, B).filter((a) => ctx.getPossibleMoves(a.field, true, false).length);
            if (own.length) {
              const a = own[Math.floor(nrnd() * own.length)], to = ctx.getPossibleMoves(a.field, true, false);
              ctx.moveArmy(a, to[Math.floor(nrnd() * to.length)]);
              B.move_points--; clearDead(B); ctx.updateBoard(B);
            }
            break;
          }
          if (!ctx.hwaDoPlanStep(B)) fail("unplayable plan step " + d.code);
          if (d.code === -1) speeches++;
          else if (d.code <= -10) pacts++;
          else {
            B.move_points = Math.min(B.move_points, ctx.getMovableArmies(me, B).length);
            clearDead(B);
            ctx.updateBoard(B);
          }
          if (SUM) ctx.hwaStatsWatch(B);
          if (B.stopped) {
            if (ctx.hwa.plan.length) fail("plan continues past game over");
            break;
          }
        }
      } else {
        let pst, X;
        if (process.env.FIDELITY) {
          ctx.hwaBuildStatic(B);
          pst = ctx.hwaRootState(B);
          X = ctx.hwaAIContext(B);
          X.duel = B.duel;
          X.wfsField = X.wfsF[p];
          X.wfsCount = X.wfsC[p];
          // After a merge the game can permanently reduce the move budget,
          // even if a later overflow leaves another army free to move.
          let remaining = B.move_points;
          while (remaining > 0) {
            let movable = 0;
            for (let i = 0; i < ctx.hwa.S.n; i++) if (pst.ap[i] === p && !pst.mv[i]) movable++;
            remaining = Math.min(remaining, movable);
            if (!remaining) break;
            X.peace = pst.peace;
            ctx.hwaAIMove(pst, p, X);
            remaining--;
          }
        }
        for (let guard = 0; guard < 10; guard++) {
          const movable = ctx.getMovableArmies(p, B).length;
          if (B.move_points > movable) B.move_points = movable;
          if (B.move_points <= 0) break;
          ctx.makeMove(p, B, false);
          clearDead(B); ctx.updateBoard(B);
          if (B.stopped) break;
        }
        if (pst && !B.stopped) {
          const real = ctx.hwaRootState(B);
          let diff = 0;
          for (let i = 0; i < ctx.hwa.S.n; i++) {
            if (real.ap[i] !== pst.ap[i] || real.ac[i] !== pst.ac[i] || real.am[i] !== pst.am[i] ||
                real.mv[i] !== pst.mv[i] || (ctx.hwa.S.typ[i] && real.ow[i] !== pst.ow[i])) diff++;
          }
          const after = ctx.hwaAIContext(B);
          if (real.peace !== pst.peace || after.wfsF[p] !== X.wfsField || after.wfsC[p] !== X.wfsCount) diff++;
          if (diff && fidTurns === fidSame) console.error("First AI mismatch", { map: B._parent.seed, me, turn: B.turns, p, diff });
          fidTurns++; if (!diff) fidSame++;
        }
      }
      if (p == me && SUM) { ctx.hwaStatsWatch(B); if (ctx.hwa.ms.cur) ctx.hwa.ms.cur.mp = Math.max(0, Math.min(B.move_points, ctx.getMovableArmies(me, B).length)); }
      if (B.stopped) { result = B.win ? "win" : "loss"; break; }
      endTurn(ctx, B, p);
      if ((process.env.CONF && mode == "adv" || SUM) && p == me) { ctx.hwaSnapshotPrediction(B); }
      if (SUM && p == me) ctx.hwaStatsTurnEnd(B);
      if (B.hw_parties_capitals[me].party != me) result = "loss";
      else if (foes.every((q) => !B.hw_parties_armies[q].length && B.hw_parties_capitals[q].party != q)) result = "win";
    }
    if (!firstKill && foes.some((q) => B.hw_parties_capitals[q].party != q)) { firstKill = B.turns; firstKills.push(firstKill); }
    if (process.env.DIAG) {
      const dead = foes.filter((q) => B.hw_parties_capitals[q].party != q).length;
      while (killTurns.length < dead) killTurns.push(B.turns);
    }
  }
  if (result == "win") { wins++; winTurns += B.turns; } else if (result == "loss") losses++; else draws++;
  if (SUM) {
    ctx.hwaStatsGameOver(B, result);
    const M = ctx.hwa.ms, A = M.A;
    if (g < SHOW) printSummary(M, A);
    const gaps = M.tr.filter((c) => c.gap !== undefined).map((c) => c.gap);
    predOk += M.predOk;
    predTot += M.predTot;
    if (process.env.FIDELITY && M.predOk !== M.predTot)
      fail(`enemy round predictions matched ${M.predOk}/${M.predTot} army positions`);
    graded += gaps.length;
    if (gaps.some((v) => !Number.isFinite(v))) fail("invalid turn grade");
    if (mode === "adv" && !NOISE && !ctx.HWA_W.ply2) {
      const bad = M.tr.find((c) => c.gap !== undefined && Math.abs(c.gap) > 1e-6);
      if (bad) fail(`on-plan turn ${bad.t} graded ${bad.gap}`);
      if (ctx.HWA_W.rerank > 0 && M.tr.some((c) => c.done && c.gap === undefined)) fail("missing grade");
    }
    const mv = Math.max(1, A.moves);
    const top = foes.reduce((a, b) => A.R[b].myAtt > A.R[a].myAtt ? b : a);
    sums.push({ att: A.att / mv, expand: A.expand / mv, merge: A.merge / mv, sea: A.sea / mv, held: A.def ? A.held / A.def : NaN, def: A.def,
      kd: A.kills / Math.max(1, A.myLoss), firstKill: A.firstKill || NaN, focus: A.att ? A.R[top].myAtt / A.att : NaN,
      gapMax: gaps.length ? Math.max(...gaps) : NaN, gapMin: gaps.length ? Math.min(...gaps) : NaN, graded: gaps.length, turns: M.tr.length,
      fol: A.fol + A.dev ? A.fol / (A.fol + A.dev) : NaN, styles: A.styles.map((s) => s.n).join(",") || "Balanced", lessons: A.lessons.length });
  }
  if (process.env.DIAG) {
    const cap = B.hw_parties_capitals[me];
    const pw = B.hw_parties_total_power.map((x) => x | 0).join("/");
    diag.push({ map: B._parent.seed, me, result, turn: B.turns, kills: killTurns.slice(), by: result == "loss" ? cap.party : -1, pw });
  }
  process.stdout.write(result[0]);
}
if (process.env.DIAG) {
  console.log("");
  for (const d of diag) console.log(`MAP=${d.map} SEAT=${d.me} ${d.result.padEnd(4)} turn ${String(d.turn).padStart(3)}  eliminations at ${d.kills.join(",") || "-"}${d.by >= 0 ? "  capital taken by " + d.by : ""}  power ${d.pw}`);
  const k = (i) => { const v = diag.filter((d) => d.kills.length > i).map((d) => d.kills[i]); return v.length ? (v.reduce((a, b) => a + b, 0) / v.length).toFixed(1) : "-"; };
  console.log(`avg elimination turns: 1st ${k(0)}  2nd ${k(1)}  3rd ${k(2)}`);
  const lt = diag.filter((d) => d.result == "loss").map((d) => d.turn);
  console.log(`loss turns: ${lt.join(",")}`);
}
if (SUM) {
  const pct = (k, f = (x) => x.toFixed(2)) => {
    const v = sums.map((s) => s[k]).filter((x) => !Number.isNaN(x)).sort((a, b) => a - b);
    if (!v.length) return `${k} -`;
    const at = (p) => f(v[Math.min(v.length - 1, Math.floor(p * v.length))]);
    return `${k} ${at(0.1)}/${at(0.5)}/${at(0.9)}`;
  };
  console.log("\nsummary metrics (10th/50th/90th percentile over games):");
  console.log("  " + ["att", "expand", "merge", "sea", "held", "focus", "fol"].map((k) => pct(k)).join("  "));
  console.log("  " + [pct("def", String), pct("kd"), pct("firstKill", String), pct("graded", String), pct("gapMin", (x) => x.toFixed(1)), pct("gapMax", (x) => x.toFixed(1)), pct("lessons", String)].join("  "));
  const st = {}; for (const s of sums) for (const n of s.styles.split(",")) st[n] = (st[n] || 0) + 1;
  console.log("  styles: " + Object.entries(st).sort((a, b) => b[1] - a[1]).map(([n, c]) => `${n} ${c}`).join(", "));
}
function printSummary(M, A) {
  const plain = (h) => h.replace(/<\/?(font|b|p|textformat)[^>]*>/g, "").replace(/&gt;/g, ">").replace(/&lt;/g, "<").replace(/&amp;/g, "&");
  const cols = (h) => plain(h).split("\n").map((l) => l.split("\t").map((c, i, a) => (i < a.length - 1 ? c.padEnd(i ? 13 : 22) : c)).join("")).join("\n");
  console.log("\n" + "=".repeat(70));
  for (let pg = 0; pg < 3; pg++) {
    console.log(plain(ctx.hwaSumHead(M, A, pg)));
    if (pg == 0) console.log(cols(ctx.hwaSumNumbers(M, A)) + "\n" + plain(ctx.hwaSumStyleCol(M, A)));
    if (pg == 1) {
      console.log("power: " + A.series.map((s) => s.pw.join("/")).join("  "));
      console.log(cols(ctx.hwaSumRivals(M, A)));
    }
    if (pg == 2) console.log(plain(ctx.hwaSumLessonsCol(M, A)) + "\n" + plain(ctx.hwaSumAdvisorCol(M, A)));
    console.log("-".repeat(70));
  }
}
const avg = (a) => (a.length ? (a.reduce((x, y) => x + y, 0) / a.length).toFixed(1) : "-");
console.log("");
if (process.env.FIDELITY) console.log(`AI turns predicted exactly: ${fidSame}/${fidTurns}`);
if (SUM) console.log(`graded turns=${graded} predicted army positions=${predOk}/${predTot}`);
if (process.env.CONF && confN) console.log(`avg step confidence ${(confSum / confN).toFixed(1)}%  enemy prediction accuracy (rolling) ${(ctx.hwa.predAcc * 100).toFixed(1)}%`);
if (mode == "adv") console.log(`speeches=${speeches} pacts=${pacts}`);
console.log(`avgWinTurn=${wins ? (winTurns / wins).toFixed(1) : "-"} firstKill=${avg(firstKills)}`);
console.log(`mode=${mode}${ctx.hwa.aggr ? "/aggressive" : ""} difficulty=${difficulty} seed=${seed} seat=${seat} games=${games}  wins=${wins} losses=${losses} draws=${draws}`);
if (searches) console.log(`searches=${searches} avg=${(searchMs / searches).toFixed(1)}ms max=${maxSearch}ms evals/search=${(evals / searches).toFixed(0)}`);
if (process.env.FIDELITY && fidSame !== fidTurns) process.exitCode = 1;
