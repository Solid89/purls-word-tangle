#!/usr/bin/env node
// Reads the frozen web build (game.js at the repo root) and writes the game's content as JSON
// for the native Swift package. Re-run only to re-derive content; the JSON is what the app uses.
//   node source/tools/extract-content.js
// The web build is reference only: this script never edits it.
const fs = require('fs'), vm = require('vm'), path = require('path');
const root = path.join(__dirname, '..', '..');
const out = path.join(__dirname, '..', 'Sources', 'PurlCore', 'Resources');
const L = fs.readFileSync(path.join(root, 'game.js'), 'utf8').split('\n');
// the data tables sit in the first 31 lines and around the seasons block; evaluate them without the page
const src = [...L.slice(0, 31), ...L.slice(213, 225)].join('\n') +
  '\n;({OWN,DAILY,W,NOTES,EVENTS,SIGN,COL,DAYS,STORE,GIFTS,SEASONS,MATES,SHOP,NEED,FINDS})';
const d = vm.runInNewContext(src, { Date, Math, console, wide: () => false, document: {}, window: {},
  localStorage: { getItem() {}, setItem() {} }, navigator: {} });

const pt = ([w, i]) => ({ w, i });
const level = (L) => {
  const known = new Set(['t', 'h', 'w', 'b', 'g', 'k', 'z', 'c', 'j', 's']);
  for (const k of Object.keys(L)) if (!known.has(k)) throw new Error('unknown level field ' + k + ' in ' + L.t);
  const o = { title: L.t, hint: L.h, words: L.w, bonus: L.b, given: (L.g || []).map(pt) };
  if (L.k) o.cogLineWords = L.k;
  if (L.z) o.ice = L.z.map(pt);
  if (L.c) o.cogs = L.c.map(([w, i, letters]) => ({ w, i, letters }));
  if (L.j) o.pairs = L.j.map(pt);
  if (L.s) o.seeds = true;
  return o;
};
const keys = d.W.map((w) => w.k);
const write = (n, v) => fs.writeFileSync(path.join(out, n), JSON.stringify(v, null, 1) + '\n');

write('worlds.json', d.W.map((w, n) => ({ id: w.k, name: w.n, mate: d.MATES[w.k], index: n })));
write('levels.json', Object.fromEntries(keys.map((k) => [k, d.OWN[k].map(level)])));
write('daily.json', Object.fromEntries(keys.map((k) => [k, d.DAILY[k].map(level)])));
write('events.json', Object.fromEntries(Object.entries(d.EVENTS).map(([k, v]) => [k, v.map(level)])));
write('messages.json', d.NOTES.map((n, i) => ({ index: i, world: n.w, title: n.t, rows: n.m, display: n.s,
  symbols: n.k, given: n.g, pays: n.p, extra: { r: n.r, x: n.x, y: n.y } })));
write('economy.json', { shopSteps: d.STORE, dailyLadder: d.DAYS, streakGifts: d.GIFTS, starsNeeded: d.NEED, finds: d.FINDS,
  shop: d.SHOP, seasons: d.SEASONS });
write('collectibles.json', d.COL.map(([id, name]) => ({ id, name })));
console.log('levels', keys.map((k) => k + ':' + d.OWN[k].length).join(' '), '| messages', d.NOTES.length);
