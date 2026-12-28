// Fast regressions that full-game win counts can miss. Works with ADV_FILE too.
const assert = require("node:assert/strict");
const vm = require("node:vm");
const { createSandbox, makeBoard, startTurn } = require("./lib");
const { res, trials, cmp } = require("./sorttest/analyze");
const ctx = createSandbox();
const flashSort = vm.runInContext("Array.prototype.sort", ctx);
for (const [i, input] of trials.entries()) {
  const ids = flashSort.call(input.slice(), cmp).map((x) => x.id);
  assert.deepEqual(ids, res[i], "Flash sort trial " + i);
}

const B = makeBoard(ctx, 0, 2603);
const h = ctx.hwa;
B.turn_party = 0;
ctx.hwaStatsTick(B);
assert.equal(h.ms.tr.length, 0, "no phantom turn while Flash initializes");
startTurn(ctx, B, 0);
ctx.hwaStatsTick(B);
assert.equal(h.ms.tr.length, 1);
ctx.hwaStartSearch(B);
const S = h.S;
const cap = S.capF[0];
while (!h.job.done) ctx.hwaStep();
ctx.hwaFinish();
ctx.hwaBuildStatic(B);
assert.equal(h.S, S);
assert.equal(h.det0.inc, ctx.hwaStatsSnap(B).inc[0]);
assert.ok(h.plan.length);
const steps = h.plan.length;
h.sumVis = true;
assert.equal(ctx.hwaDoPlanStep(B), false);
h.sumVis = false;
B._parent.wnd = {};
assert.equal(ctx.hwaDoPlanStep(B), false);
delete B._parent.wnd;
assert.equal(h.plan.length, steps);
assert.equal(B.move_points, 1);

// R draws rings for predicted captures. No replay means no rings.
{
  let circles = 0;
  const plan = h.plan;
  h.plan = [];
  h.replies = true;
  h.danger = [cap];
  ctx._root.createEmptyMovieClip = () => ({ lineStyle() {} });
  ctx.hwaPt = () => ({ x: 0, y: 0 });
  ctx.hwaCircle = () => circles++;
  h.predict = null;
  ctx.hwaDraw(B);
  assert.equal(circles, 0);
  h.predict = [{ t: cap, took: true }];
  ctx.hwaDraw(B);
  assert.equal(circles, 2, "one ring with a dark outline");
  h.replies = false;
  ctx.hwaDraw(B);
  assert.equal(circles, 2);
  h.plan = plan;
}

// Merging two fresh armies ends a two-army turn unless an overflow stays behind.
const root = ctx.hwaRootState(B);
const from = ctx.hwaReach(root, cap).find((i) => S.typ[i] === 1);
assert.ok(from >= 0);
for (const count of [10, 99]) {
  const st = ctx.hwaClone(root);
  st.left = 2;
  st.ap[from] = 0;
  st.ac[from] = count;
  ctx.hwaApply(st, from, cap, null);
  assert.equal(st.left, count === 99 ? 1 : 0);
  assert.equal(st.mv[cap], 1);
}

// signPact uses the current human_condition, including the exact 60% threshold.
const power = ctx.hwaClone(root);
for (const i of S.capF) { power.ac[i] = 50; power.am[i] = 0; }
power.ac[cap] = 30;
assert.equal(ctx.hwaCanSign(power, 0), true);
power.ac[cap]--;
assert.equal(ctx.hwaCanSign(power, 0), false);
power.am[cap]++;
assert.equal(ctx.hwaCanSign(power, 0), true);

const changed = ctx.hwaClone(root);
changed.mv[cap] = 1;
assert.notEqual(ctx.hwaKey(changed), ctx.hwaKey(root));
changed.mv[cap] = 0;
changed.ow[from] = (changed.ow[from] + 1) % 4;
assert.notEqual(ctx.hwaKey(changed), ctx.hwaKey(root));

// Check the panel's rounded spawn income with two towns and an odd land count.
const towns = S.est.map((e, i) => e === 1 && S.cap[i] < 0 ? i : -1).filter((i) => i >= 0);
const income = ctx.hwaClone(root);
income.ow.fill(-1);
income.ow[cap] = 0;
income.ow[towns[0]] = 0;
income.ow[S.est.findIndex((e, i) => !e && S.typ[i])] = 0;
const detail = {};
ctx.hwaEvalCore(income, detail, 0, 0);
assert.equal(detail.inc, 15);

h.predN = 9;
h.predAcc = 0.78;
h.auto = h.awaitSnap = true;
h.target = 1;
const next = makeBoard(ctx, 3, 2860);
ctx.hwaStatsTick(next);
assert.equal(h.predN, 0);
assert.equal(h.predAcc, 0);
assert.equal(h.target, -1);
assert.ok(!h.auto && !h.awaitSnap);
startTurn(ctx, next, 0);
assert.equal(next.turns, 0);
startTurn(ctx, next, 3);
assert.equal(next.turns, 1);
assert.equal(next.duel, false);
next.hw_parties_capitals[0].party = next.hw_parties_capitals[1].party = 2;
startTurn(ctx, next, 2);
assert.equal(next.duel, true);
ctx.hwaBuildStatic(next);
assert.equal(h.S.board, next);
assert.equal(h.S.human, 3);
// Recorded in Flash Player 9 on Hard, map 569294. Greenland's fifth
// move on turn four merges 195 into 185 despite the larger friendly army.
// This checks an external observation, since the sandbox and the planner
// previously agreed with each other on the wrong wait-for-support flag.
const live = makeBoard(ctx, 0, 569294);
startTurn(ctx, live, 0);
ctx.hwaBuildStatic(live);
assert.equal(h.S.fld[185].n_capital[3], true);
const board = ctx.hwaRootState(live);
board.ap[195] = board.ap[185] = 3;
board.ac[195] = board.am[195] = 15;
board.ac[185] = board.am[185] = 18;
const X = ctx.hwaAIContext(live);
X.turns = 4;
X.tp = ctx.hwaPowers(board);
X.peace = X.wfsField = -1;
ctx.hwaAIProf(board, 3, 185, 195, X);
assert.ok(!X.wfs[185], "a home defender should move immediately");
board.ap[185] = board.ow[185] = 0;
assert.ok(ctx.hwaAIProf(board, 3, 185, 195, X) > 900, "prioritize clearing the capital");
console.log("Passed 400 Flash sort trials and advisor regressions.");
