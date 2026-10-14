// Full games against the game's real AI. Your seat (nation 0) is played by Hex Helper ("adv") or by the
// game's own AI ("ai"); nations 1-3 are always the game's AI at the given difficulty (0, 5 or 10 = hard).
//   node arena.js [adv|ai] [games] [difficulty] [seed]
// Environment:
//   HWA_AGGR=1           aggressive mode
//   HWA_OVERRIDE='{...}' override advisor settings (HWA_W), e.g. '{"rerank":8}'
//   CONF=1               also report step confidence and live enemy-prediction accuracy
//   FIDELITY=1           (mode ai) report how often the advisor's copy of the AI predicts a whole AI turn exactly
//   ADV_FILE=path        test a decompiled DoAction.as from a built SWF instead of advisor/advisor.as
//   SUMMARY=1            also collect the end-of-match summary; prints playstyle metrics and their spread
//   SUMMARY_SHOW=n       print the full summary text of the first n games
//   SUMMARY_NOISE=0.3    (mode adv) now and then play a random legal move instead of the plan, then end the turn
const { createSandbox, makeBoard, clearDead, endTurn } = require("./lib");
const mode = process.argv[2] || "adv";
const games = +(process.argv[3] || 10);
const difficulty = +(process.argv[4] || 10);
const seed = +(process.argv[5] || 7);
const ctx = createSandbox({ seed, difficulty });
ctx.hwa.aggr = !!process.env.HWA_AGGR;
if (process.env.HWA_OVERRIDE) Object.assign(ctx.HWA_W, JSON.parse(process.env.HWA_OVERRIDE));
const SUM = !!process.env.SUMMARY, SHOW = +(process.env.SUMMARY_SHOW || 0), NOISE = +(process.env.SUMMARY_NOISE || 0);
if (SUM) ctx.hwaStatsInstall();
// noise has its own random numbers so the maps stay the same as without it
let nseed = seed * 7919 + 1;
const nrnd = () => { nseed = (nseed * 16807) % 2147483647; return nseed / 2147483647; };
const sums = [];

const diag = [];
let wins = 0, losses = 0, draws = 0, winTurns = 0, firstKills = [];
let searches = 0, searchMs = 0, maxSearch = 0, evals = 0, speeches = 0, pacts = 0;
let confSum = 0, confN = 0, fidTurns = 0, fidSame = 0;
const origEval = ctx.hwaEval;
ctx.hwaEval = function (a, b) { evals++; return origEval(a, b); };

for (let g = 0; g < games; g++) {
  const B = makeBoard(ctx, 0);
  ctx.hwa.target = -1; ctx.hwa.predNext = null;
  if (SUM) ctx.hwaStatsReset(B);
  let result = "draw", firstKill = 0; const killTurns = [];
  for (let turn = 0; turn < 120 && result == "draw"; turn++) {
    B.turns = turn + 1;
    for (let p = 0; p < 4 && result == "draw"; p++) {
      if (!B.hw_parties_armies[p].length) continue;
      B.turn_party = p;
      B.move_points = Math.min(5, B.hw_parties_armies[p].length);
      if (p == 0 && SUM) { if (ctx.hwa.predNext) ctx.hwaCheckPrediction(B); ctx.hwaStatsTurnStart(B); }
      if (p == 0 && mode == "adv") {
        if (process.env.CONF && ctx.hwa.predNext) ctx.hwaCheckPrediction(B);
        const t0 = Date.now();
        ctx.hwaStartSearch(B);
        while (!ctx.hwa.job.done) ctx.hwaStep();
        ctx.hwaFinish();
        const ms = Date.now() - t0; searchMs += ms; searches++; if (ms > maxSearch) maxSearch = ms;
        if (process.env.CONF) for (const d of ctx.hwa.plan) { confSum += d.conf; confN++; }
        for (const d of ctx.hwa.plan) {
          if (d.code < 0) {
            if (d.code == -1) { ctx.addMoraleForAll(50, 0, B); B.hw_parties_speech_given[0] = true; speeches++; }
            else if (ctx.signPact(-d.code - 10, B)) { B.hw_pact_signed = true; pacts++; }
            continue;
          }
          if (NOISE && nrnd() < NOISE) {
            // play some other legal move instead, then end the turn (the rest of the plan no longer applies)
            const own = ctx.getMovableArmies(0, B).filter((a) => ctx.getPossibleMoves(a.field, true, false).length);
            if (own.length) {
              const a = own[Math.floor(nrnd() * own.length)], to = ctx.getPossibleMoves(a.field, true, false);
              ctx.moveArmy(a, to[Math.floor(nrnd() * to.length)]);
              B.move_points--; clearDead(B); ctx.updateBoard(B);
            }
            break;
          }
          const sf = ctx.hwa.S.fld[d.s], tf = ctx.hwa.S.fld[d.t];
          if (!sf.army || sf.army.party != 0) { console.log("plan step invalid"); break; }
          ctx.moveArmy(sf.army, tf);
          B.move_points--;
          clearDead(B); ctx.updateBoard(B);
          if (B.stopped) break;
        }
      } else {
        let pst = null, XX = null;
        if (process.env.FIDELITY) {
          ctx.hwaBuildStatic(B); ctx.hwa.S.human = 0;
          pst = ctx.hwaRootState(B);
          const X = ctx.hwaAIContext(B);
          XX = { human: 0, diff: difficulty, turns: B.turns, wfs: new Array(ctx.hwa.S.n), wfsF: X.wfsF.slice(), wfsC: X.wfsC.slice(), peace: B.hw_peace };
          let di = 0; for (let z = 0; z < 4; z++) if (pst.ow[ctx.hwa.S.capF[z]] == z) di++;
          XX.duel = di < 3; XX.wfsField = XX.wfsF[p]; XX.wfsCount = XX.wfsC[p];
          let pmp = B.move_points;
          while (pmp > 0) { let mv = 0; for (let i = 0; i < ctx.hwa.S.n; i++) if (pst.ap[i] == p && !pst.mv[i]) mv++; if (pmp > mv) pmp = mv; if (pmp <= 0) break; ctx.hwaAIMove(pst, p, XX); pmp--; }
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
          let diff = 0; for (let i = 0; i < ctx.hwa.S.n; i++) if (real.ap[i] != pst.ap[i] || real.ac[i] != pst.ac[i]) diff++;
          fidTurns++; if (!diff) fidSame++;
        }
      }
      if (p == 0 && SUM) { ctx.hwaStatsWatch(B); if (ctx.hwa.ms.cur) ctx.hwa.ms.cur.mp = Math.max(0, Math.min(B.move_points, ctx.getMovableArmies(0, B).length)); }
      if (B.stopped) { result = B.win ? "win" : "loss"; break; }
      endTurn(ctx, B, p);
      if ((process.env.CONF && mode == "adv" || SUM) && p == 0) { ctx.hwa.S = null; ctx.hwaSnapshotPrediction(B); }
      if (SUM && p == 0) ctx.hwaStatsTurnEnd(B);
      if (B.hw_parties_capitals[0].party != 0) result = "loss";
      else if ([1, 2, 3].every((q) => !B.hw_parties_armies[q].length && B.hw_parties_capitals[q].party != q)) result = "win";
    }
    if (!firstKill && [1, 2, 3].some((q) => B.hw_parties_capitals[q].party != q)) { firstKill = B.turns; firstKills.push(firstKill); }
    if (process.env.DIAG) {
      const dead = [1, 2, 3].filter((q) => B.hw_parties_capitals[q].party != q).length;
      while (killTurns.length < dead) killTurns.push(B.turns);
    }
  }
  if (result == "win") { wins++; winTurns += B.turns; } else if (result == "loss") losses++; else draws++;
  if (SUM) {
    ctx.hwaStatsGameOver(B, result);
    const M = ctx.hwa.ms, A = M.A;
    if (g < SHOW) printSummary(M, A);
    const gaps = M.tr.filter((c) => c.gap !== undefined).map((c) => c.gap);
    const mv = Math.max(1, A.moves);
    let top = 0; for (let q = 1; q < 4; q++) if (A.R[q].myAtt > A.R[top].myAtt || top == 0) top = q;
    sums.push({ att: A.att / mv, expand: A.expand / mv, merge: A.merge / mv, sea: A.sea / mv, held: A.def ? A.held / A.def : NaN, def: A.def,
      kd: A.kills / Math.max(1, A.myLoss), firstKill: A.firstKill || NaN, focus: A.att ? A.R[top].myAtt / A.att : NaN,
      gapMax: gaps.length ? Math.max(...gaps) : NaN, gapMin: gaps.length ? Math.min(...gaps) : NaN, graded: gaps.length, turns: M.tr.length,
      fol: A.fol + A.dev ? A.fol / (A.fol + A.dev) : NaN, styles: A.styles.map((s) => s.n).join(",") || "Balanced", lessons: A.lessons.length });
  }
  if (process.env.DIAG) {
    const cap = B.hw_parties_capitals[0];
    const pw = B.hw_parties_total_power.map((x) => x | 0).join("/");
    diag.push({ result, turn: B.turns, kills: killTurns.slice(), by: result == "loss" ? cap.party : -1, pw });
  }
  process.stdout.write(result[0]);
}
if (process.env.DIAG) {
  for (const d of diag) console.log(`${d.result.padEnd(4)} turn ${String(d.turn).padStart(3)}  eliminations at ${d.kills.join(",") || "-"}${d.by >= 0 ? "  capital taken by " + d.by : ""}  power ${d.pw}`);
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
if (process.env.CONF) console.log(`avg step confidence ${(confSum / confN).toFixed(1)}%  enemy prediction accuracy (rolling) ${(ctx.hwa.predAcc * 100).toFixed(1)}%`);
if (mode == "adv") console.log(`speeches=${speeches} pacts=${pacts}`);
console.log(`avgWinTurn=${wins ? (winTurns / wins).toFixed(1) : "-"} firstKill=${avg(firstKills)}`);
console.log(`mode=${mode}${ctx.hwa.aggr ? "/aggressive" : ""} difficulty=${difficulty} games=${games}  wins=${wins} losses=${losses} draws=${draws}`);
if (searches) console.log(`searches=${searches} avg=${(searchMs / searches).toFixed(1)}ms max=${maxSearch}ms evals/search=${(evals / searches).toFixed(0)}`);
