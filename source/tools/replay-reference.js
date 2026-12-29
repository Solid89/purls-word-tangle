#!/usr/bin/env node
// Drives the ORIGINAL web build's game rules (game.js, frozen reference) with seeded random play and
// records a fingerprint of the state after every move. The Swift tests replay the same moves and must
// land on the same fingerprints, which proves the port matches the web rules.
//   node source/tools/replay-reference.js                 -> writes Tests/PurlCoreTests/Fixtures/replay.json
//   node source/tools/replay-reference.js show W LV STEP  -> prints the web build's state at that step
const fs = require('fs'), vm = require('vm'), path = require('path');
const root = path.join(__dirname, '..', '..');
const L = fs.readFileSync(path.join(root, 'game.js'), 'utf8').split('\n');
let src = L.slice(0, 1134).join('\n').replace(/Sound\.play\(/g, 'NOSOUND(');
src += '\n;({Component,OWN,W})';
const sb = { Date, Math, console, wide: () => false, draw() {}, NOSOUND() {}, document: {}, window: {}, navigator: {},
  localStorage: { getItem() {}, setItem() {} }, matchMedia: undefined, setTimeout, clearTimeout, requestAnimationFrame() {} };
const { Component, OWN, W } = vm.runInNewContext(src, sb);

function rng(seed) { let s = seed >>> 0; return () => { s = (s * 1664525 + 1013904223) >>> 0; return s / 4294967296; }; }
const fnv = (str) => { let h = 2166136261; for (let i = 0; i < str.length; i++) { h ^= str.charCodeAt(i); h = Math.imul(h, 16777619) >>> 0; } return h >>> 0; };

function make(w, lv) {
  const g = new Component({}); const later = [];
  const S = { w, lv, dp: null, hints: 99, checks: 99, coins: 0, screen: 'play', p: null, go: false, prog: W.map(() => 0), rate: W.map(() => Array(22).fill(0)) };
  g.g = () => S; g.up = (x) => { Object.assign(S, x); };
  g.later = (f) => { later.push(f); }; g.sheet = () => null; g.lose = () => {}; g.honour = () => {}; g.burst = () => {};
  g.finish = () => { if (!S.p.won) S.p = { ...S.p, won: true }; };
  g.say = (msg) => { S.p = { ...S.p, msg }; };
  g.setState = () => {}; g.state = {};
  S.p = g.deal(S, 'fresh');
  return { g, S, later, flush() { while (later.length) later.shift()(); } };
}
function fingerprint(S) {
  const p = S.p, num = (a, b) => a - b;
  const val = Object.keys(p.val).map(Number).sort(num).filter((k) => p.val[k]).map((k) => k + ':' + p.val[k]).join(',');
  const fixed = Object.keys(p.fixed).map(Number).sort(num).filter((k) => p.fixed[k]).join(',');
  const bad = Object.keys(p.bad || {}).map(Number).sort(num).filter((k) => p.bad[k]).join(',');
  return [val, fixed, bad, p.sel.join('.'), p.used, p.early || 0, p.won ? 1 : 0, p.msg || '', p.cog ? p.cog.join('.') : '-', Math.min(p.hist.length, 99)].join('|');
}
function plan(g, S, r) { // choose the next action by looking at the web build's own state
  const m = g.model(S), p = S.p, [w, i] = p.sel, B = m.n, x = r();
  const cells = []; m.ws.forEach((t, v) => [...t].forEach((_, j) => cells.push([v, j])));
  const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  if (x < 0.50) { // type the right letter, or sometimes a wrong one
    const right = m.ws[w][i], wrong = letters[Math.floor(r() * 26)];
    return ['put', r() < 0.85 ? right : wrong];
  }
  if (x < 0.60) return ['hint'];
  if (x < 0.66) return ['undo'];
  if (x < 0.72) return ['back'];
  if (x < 0.75) return ['check'];
  if (x < 0.78 && m.L.j) { const sw = g.sweets(m); const mine = m.mate[w * 10 + i] !== undefined ? m.ws[w].slice(Math.min(i, m.mate[w * 10 + i]), Math.min(i, m.mate[w * 10 + i]) + 2) : null; const pick = mine && r() < 0.8 ? mine : sw[Math.floor(r() * sw.length)].t; return ['stick', pick]; }
  const c = cells[Math.floor(r() * cells.length)]; return ['tap', c[0], c[1]];
}
function apply(g, S, a) {
  const p = S.p;
  switch (a[0]) {
    case 'put': return g.put(a[1]);
    case 'hint': return g.hint();
    case 'undo': return g.undo();
    case 'back': return g.back();
    case 'check': return g.check();
    case 'stick': return g.stick(a[1]);
    case 'tap': { // the square's own tap handler from the web build's template, as written there
      const m = g.model(S), [r, i] = [a[1], a[2]], B = m.n; const lid = g.shut(m, p, r, i) && !p.won;
      const good = m.L.w.map((_, v) => g.ok(m, p, v)); good[B] = g.ok(m, p, B);
      const cog = m.cog[m.root(r, i)], shut = !!cog && g.lock(m, p, r, i);
      if (lid) return g.say(r < B && r >= g.grown(m, p) ? 'Still a seed' : 'Still frozen');
      if (cog && !shut && !p.won) return g.turn(r, i);
      return g.up({ p: { ...p, msg: '', sel: g.lock(m, p, r, i) ? (good[r] ? p.sel : g.free(m, p, r)) : [r, i], cog: null } });
    }
  }
}
const STEPS = 90;
const out = { steps: STEPS, runs: [] };
const mode = process.argv[2];
for (let w = 0; w < W.length; w++) for (let lv = 0; lv < OWN[W[w].k].length; lv++) {
  const r = rng(1000 * (w + 1) + lv * 7 + 13), { g, S, flush } = make(w, lv);
  const acts = [], hashes = [], start = fingerprint(S); let winAt = -1;
  for (let step = 0; step < STEPS; step++) {
    const a = plan(g, S, r); if (a[0] === 'check' && S.checks < 1) continue;
    apply(g, S, a); flush(); acts.push(a); hashes.push(fnv(fingerprint(S)));
    if (mode === 'show' && w === +process.argv[3] && lv === +process.argv[4] && step === +process.argv[5]) console.log(JSON.stringify(a), '\n' + fingerprint(S));
    if (S.p.won) break; // no screen offers moves after the win
  }
  out.runs.push({ w, lv, start: fnv(start), acts, hashes, won: S.p.won });
}
if (mode !== 'show') {
  const dir = path.join(__dirname, '..', 'Tests', 'PurlCoreTests', 'Fixtures'); fs.mkdirSync(dir, { recursive: true });
  fs.writeFileSync(path.join(dir, 'replay.json'), JSON.stringify(out));
  console.log('runs', out.runs.length, 'won', out.runs.filter((x) => x.won).length, 'moves', out.runs.reduce((a, x) => a + x.acts.length, 0));
}
