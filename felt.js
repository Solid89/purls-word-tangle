// The puzzle screen in Kelly's felt (the same layout as the Swift PuzzleScreen). It is only a picture of the game: every square, key and
// tool comes from the game's own view values and calls the game's own handlers, so saves, rules and payouts are untouched.
// It sits BEHIND the stage, which holds only the sheets that open over it (win card, hint and check shop).
(function () {
  const stage = document.getElementById('stage'); if (!stage || typeof game === 'undefined' || !game.renderVals) return;
  const FRAMES = [[6, 3, 0, 1, 2], [1, 3, 2, 6, 0], [0, 3, 1, 2, 6]];                       // gold, coral, teal, purple, blue, as in the mockup
  const ROPES = ['red', 'teal', 'purple', 'blue', 'pink', 'green', 'orange'], PLAIN = 'gold';       // a rope is plain jute until its letter is right, then it is dyed
  const im = (n) => (window.FELT_ART && window.FELT_ART[n]) || `img/p-${n}.webp`;
  const box = document.createElement('section'); box.id = 'felt'; box.setAttribute('aria-label', 'Puzzle');
  box.innerHTML = `<div class="fw"><header><button class="w-home" type="button" aria-label="Home"><img src="img/f-home.webp" alt=""></button>
      <div class="w-head"><b class="w-world"></b><span><i class="w-lv"></i><em class="w-stars"></em></span></div>
      <div class="w-bal"><img src="${im('coin')}" alt=""><b></b></div></header>
    <div class="w-clue"><h1></h1><p></p></div>
    <div class="w-board"><canvas aria-hidden="true"></canvas><div class="w-tiles"></div><div class="w-note"></div></div>
    <div class="w-tray"><button class="w-star" type="button"><img src="${im('bigstar')}" alt=""></button><div class="w-bonus"></div><img class="w-tick" src="${im('i-check')}" alt=""><div class="w-pay"><img src="${im('coin')}" alt=""><b></b></div></div>
    <div class="w-keys"></div>
    <div class="w-tools">${[['hint', 'bulb'], ['undo', 'undo'], ['check', 'check']].map(([t, i]) => `<button type="button" data-t="${t}"><img class="ic" src="${im('i-' + i)}" alt=""><u></u></button>`).join('')}</div></div>`;
  // the tutorial page (Kelly's mockup): the same page for every world, only the words change
  const tut = document.createElement('div'); tut.className = 'tut'; tut.setAttribute('role', 'dialog'); tut.setAttribute('aria-modal', 'true');
  tut.innerHTML = `<div class="tc"><img class="tk" src="${im('tu-cat')}" alt=""><img class="tt" src="${im('tu-tag')}" alt="Purl"><h2></h2>
    <ol>${[1, 2, 3].map((n) => `<li><img src="${im('tu-n' + n)}" alt=""><span></span></li>`).join('')}</ol><button class="t-go" type="button"></button></div>`;
  box.insertAdjacentHTML('afterbegin', `<img class="dz orange" src="${im('tu-orange')}" alt=""><img class="dz spool" src="${im('tu-spool')}" alt="">`);   // in the corners of the screen itself, whatever the width of the game's column
  box.appendChild(tut); let tip = null; ['tu-card', 'tu-btn', 'board', 'bar'].forEach((n) => { new Image().src = im(n); });   // ready before they are first shown
  const showTip = (v) => {
    const now = (on || nt) && v.tip ? v : null; if (!!now !== !!tip) { tut.classList.toggle('on', !!now); box.querySelector('.fw').inert = !!now; }
    tip = now; if (!now) return; tut.querySelector('h2').textContent = v.tipH; tut.querySelector('.t-go').textContent = v.tipGo;
    tut.querySelectorAll('li span').forEach((e, i) => { e.textContent = [v.tipA, v.tipB, v.tipC][i]; }); tut.setAttribute('aria-label', v.tipH);
  };
  // a world's own felt: the knit is dyed here, once, at the size of the screen, the ribbon and frames are dyed pictures (img/p-w-*). The first world, and anything without a set, keeps Kelly's teal and coral
  const DYE = [null, '#58701C', '#B02C68', '#6E4630', '#1F62B4', '#6A3E8E'];
  const knit = document.createElement('canvas'), raw = new Image(); knit.className = 'knit'; knit.setAttribute('aria-hidden', 'true'); let dyed = '';
  const dye = (el, w) => { // one picture for both screens: it goes to the one that is shown
    if (!w) { if (knit.parentNode && el.contains(knit)) knit.remove(); return; }
    const k = Math.min(devicePixelRatio || 1, 3), X = innerWidth, Y = innerHeight, now = [w, X, Y].join(), to = el.querySelector('.mk') || el; if (knit.parentNode !== to) to.prepend(knit);
    if (dyed === now) return; if (!raw.src) { raw.onload = () => { const on = knit.parentNode; if (on) dye(on.closest('#felt,#fMap'), +knit.dataset.w); }; raw.src = 'img/m-knit-big.webp'; }
    knit.dataset.w = w; if (!raw.naturalWidth) return; dyed = now; knit.width = Math.round(X * k); knit.height = Math.round(Y * k);
    const c = knit.getContext('2d', { alpha: false }), z = Math.max(1404, X, Y * 0.86) * k; c.imageSmoothingQuality = 'high'; c.drawImage(raw, (knit.width - z) / 2, (knit.height - z * 7 / 6) / 2, z, z * 7 / 6);
    c.globalCompositeOperation = 'color'; c.fillStyle = DYE[w]; c.fillRect(0, 0, knit.width, knit.height);
  };
  addEventListener('resize', () => { const on = knit.parentNode; if (on) dye(on.closest('#felt,#fMap'), +knit.dataset.w); });
  // Kelly's felt things, a set for each world: four at a time, and another four every ten levels, until all have been seen
  const THINGS = [11, 8, 6, 9, 10, 9];
  window.feltThings = (w, lv) => [0, 1, 2, 3].map((i) => im(`w-${W[w].k}-t${(Math.floor(lv / 10) * 4 + i) % THINGS[w]}`));
  window.feltWorld = (el, w) => {
    w = DYE[w] ? w : 0; dye(el, w); if (el.dataset.w === String(w)) return false; el.dataset.w = w;
    ['rib', 'board', 'bar', 'card'].forEach((n) => { if (w) el.style.setProperty('--' + n, `url(${im(`w-${W[w].k}-${n}`)})`); else el.style.removeProperty('--' + n); }); return true;
  };
  let worn = ''; const wear = (w, lv) => { window.feltWorld(box, w); w = +box.dataset.w; const now = w + '/' + Math.floor(lv / 10); if (now === worn) return; worn = now; const c = w ? window.feltThings(w, lv) : [im('tu-orange'), im('tu-spool')]; ['orange', 'spool'].forEach((n, i) => { box.querySelector('.dz.' + n).src = c[i]; }); };
  document.body.insertBefore(box, stage);
  const q = (s) => box.querySelector(s), board = q('.w-board'), cv = q('canvas'), tiles = q('.w-tiles'), bonus = q('.w-bonus'), keys = q('.w-keys');
  let strips = {}, V = null, M = null, S = null, on = false, nt = false, sig = '', G = null, keySig = '';
  // ---- a secret message: the same page, with brown squares and a felt symbol under each
  const nbox = q('.w-note'); let nsig = '', nfx = -1, N = [];
  function nplace() { // squares as large as the board allows, rows spread over it
    const W = board.clientWidth, H = board.clientHeight, u = parseFloat(getComputedStyle(box).getPropertyValue('--px')) || 1, n = V.rows, t = Math.min(112 * u, (W * 0.9) / (Math.max(V.wide, 7) * 1.05), (H * 0.9) / (n * 2)), pitch = n > 1 ? Math.min(t * 3.4, (H * 0.89 - t * 1.78) / (n - 1)) : 0;
    nbox.style.setProperty('--t', t + 'px'); nbox.style.setProperty('--p', t * 1.05 + 'px'); N.forEach((e, k) => { const c = V.ncells[k]; e.style.left = W / 2 + c.x * t * 1.05 + 'px'; e.style.top = H / 2 + (c.row - (n - 1) / 2) * pitch + 'px'; });
  }
  function note(v, s) {
    V = v; S = s; const sigN = s.np.i + '/' + v.ncells.length; if (sigN !== nsig || !nbox.firstChild) {
      nsig = sigN; nfx = s.np.fx.n; nbox.innerHTML = v.ncells.map((_, k) => `<button class="n-t" type="button" data-k="${k}"><span class="tl"><img class="bg" src="${im('t-brown')}" alt="" draggable="false"><span class="fc"><img class="br" src="${im('t-brown')}" alt="" draggable="false"><img class="cr" src="${im('t-cream')}" alt="" draggable="false"><img class="go" src="${im('t-coral')}" alt="" draggable="false"><b></b></span><img class="hd" alt="" draggable="false"><em>\u2715</em></span><img class="sy" alt="" draggable="false"><i></i></button>`).join(''); N = [...nbox.children];
    }
    wear(NOTES[s.np.i].w, 0); q('.w-world').textContent = v.world; q('.w-lv').textContent = v.note; q('.w-stars').innerHTML = [0, 1, 2].map((i) => `<img src="${im('bigstar')}" alt="" class="${i < v.kept ? '' : 'off'}">`).join('');
    q('.w-bal b').textContent = v.coins; q('.w-clue h1').textContent = v.title; q('.w-clue p').textContent = v.msg || ''; const news = s.np.fx.n !== nfx && !calm; nfx = s.np.fx.n;
    const todo = [], wk = W[NOTES[s.np.i].w].k; N.forEach((e, k) => { // the tiles move exactly as in a level: the same landing, dances and shake
      const c = v.ncells[k], [tl, sy, face] = e.children, [, fc, hd] = tl.children, b = fc.lastChild, art = c.sy && c.sy !== 'worn' ? im('sy-' + c.sy) : '', lands = news && c.land !== undefined && !!c.v, dances = news && c.dance !== undefined;
      if (lands || dances || !c.set) { e.style.setProperty('--d', dances ? c.dance + 0.12 + 's' : '0s'); e.style.setProperty('--bd', dances ? c.dance + 0.12 + 's' : lands ? c.land + 0.35 + 's' : '0s'); } e.setAttribute('aria-label', c.label);
      [['set', c.set], ['done', c.done], ['sel', c.sel], ['bad', c.bad], ['flip', c.flip], ['worn', c.sy === 'worn'], ['full', c.v || c.set]].forEach(([n, y]) => e.classList.toggle(n, !!y)); if (c.hid) { e.dataset.h = c.hid; hd.src = im(c.hid === 'soil' ? 't-soil' : 'wrapped'); } else delete e.dataset.h;
      if (b.textContent !== c.v) b.textContent = c.v; sy.hidden = !art; if (art && sy.dataset.s !== c.sy) { sy.dataset.s = c.sy; sy.src = art; } face.textContent = c.sy === 'worn' ? '?' : '';
      if (!c.v) still(fc); if (c.hid) still(hd); if (!c.done && !c.bad) still(tl); if (!news) return;
      if (lands) todo.push([fc, wk === 'moon' ? `risea .55s ${c.land}s both` : `popa .42s ${c.land}s both`]);
      if (dances) todo.push([tl, `win-${wk}a .85s ${c.dance}s ease-in-out both`]); else if (c.bad) todo.push([tl, 'shakea .5s both']);
      if (c.open !== undefined) todo.push([hd, `${wk === 'clay' ? 'sprout' : 'melt'}a .5s ${c.open}s ease-in both`], [sy, `showa .3s ${c.open + 0.3}s both`]);
    });
    if (todo.length) { todo.forEach(([el]) => { el.style.animation = 'none'; }); void nbox.offsetWidth; todo.forEach(([el, a]) => { el.style.animation = a; }); }
    const list = [v.k1, v.k2, v.k3]; if (keySig !== 'note') { keySig = 'note'; keys.className = 'w-keys abc sym'; keys.innerHTML = list.map((l, r) => `<div>${l.map((k, i) => `<button type="button" data-r="${r}" data-i="${i}">${k.k}<img class="ks" alt="" hidden></button>`).join('')}</div>`).join(''); }
    keys.querySelectorAll('button').forEach((e) => { const k = list[e.dataset.r][e.dataset.i], pic = e.firstElementChild; e.classList.toggle('off', k.off); e.setAttribute('aria-label', k.label); pic.hidden = !k.sy; if (k.sy && pic.dataset.s !== k.sy) { pic.dataset.s = k.sy; pic.src = im('sk-' + k.sy); } }); keys.list = list;
    tools(v); nplace();
  }
  const tools = (v) => [['hint', v.hints], ['undo', ''], ['check', v.checks]].forEach(([t, n]) => { const b = q(`[data-t=${t}]`), u = b.lastChild; u.textContent = n; u.style.display = n === '' ? 'none' : 'flex'; b.setAttribute('aria-label', t[0].toUpperCase() + t.slice(1) + (n === '' ? '' : ' ' + n)); });
  const buzz = () => { try { navigator.vibrate && navigator.vibrate(8); } catch (e) { /* no haptics here */ } };
  const ropeImg = {}; [PLAIN, ...ROPES].forEach((n) => { const i = new Image(); i.onload = () => { strips = {}; R.forEach((q) => { q.full = q.bare = null; }); if (on) wake(); }; i.src = im('rope-' + n); ropeImg[n] = i; });

  function layout() { // squares sized and rows spread to fill the cream card, whatever the screen
    const W = board.clientWidth, H = board.clientHeight, u = parseFloat(getComputedStyle(box).getPropertyValue('--px')) || 1, n = M.n, long = Math.max(...M.ws.slice(0, n).map((t) => t.length), 4);
    const pad = W * 0.065, t = Math.min(128 * u, (W - pad * 2) / (long * 1.13), (H - pad * 2) / (n * 1.5)), gap = t * 0.12;
    const pitch = n > 1 ? Math.min(t * 2.6, (H - pad * 2 - t * 1.25) / (n - 1)) : 0, top = (H - pitch * (n - 1)) / 2;
    G = { W, H, t, x: (r, i) => W / 2 + (i - (M.ws[r].length - 1) / 2) * (t + gap), y: (r) => top + r * pitch };
  }
  const links = () => M.links.map((k, x) => ({ k, x })).filter((q) => q.k.w < M.n);
  // ---- the ropes. Every rope is laid along its curve in short slices. It grows when the level opens, is dyed from the letter that was
  // found to the one it reaches, and its ends are held by their squares: when a square hops, the rope goes with it, so an end never shows.
  let R = [], raf = 0, dance = 0, ctx = null, dpr = 1;
  const strip = (n) => { // the rope picture once, at the size it is drawn in
    if (strips[n]) return strips[n]; const pic = ropeImg[n]; if (!pic.naturalWidth) return null; const w = Math.max(2, Math.round(G.t * 0.33 * dpr)), c = document.createElement('canvas'); c.width = w; c.height = Math.round(pic.naturalHeight * w / pic.naturalWidth);
    const g = c.getContext('2d'); g.imageSmoothingQuality = 'high'; g.drawImage(pic, 0, 0, c.width, c.height); return (strips[n] = c);
  };
  const ease = (u) => (u <= 0 ? 0 : u >= 1 ? 1 : u * u * (3 - 2 * u));
  let hops = {}, hopAt = -1; const held = (r, i, now) => { // where its hop has this square just now; asked once a frame, however many ropes hold it
    if (now > dance) return [0, 0]; if (hopAt !== now) { hopAt = now; hops = {}; } const n = r * 10 + i; if (hops[n]) return hops[n];
    const e = tile(r, i), m = e && getComputedStyle(e.parts.wn).transform; if (!m || m === 'none') return (hops[n] = [0, 0]); const q = new DOMMatrixReadOnly(m); return (hops[n] = [q.e, q.f]); };
  const ends = (k) => [[k.w, k.i], k.side ? [k.w, k.j] : [k.w + 1, k.j]];
  function curve(k, oa = [0, 0], ob = [0, 0]) {
    const [A, B] = ends(k), a = [G.x(...A) + oa[0], G.y(A[0]) + oa[1]], b = [G.x(...B) + ob[0], G.y(B[0]) + ob[1]];
    const dy = k.side ? G.t * (k.w === 0 && M.n > 1 ? -1.05 : 1.05) : (b[1] - a[1]) / 2, p1 = [a[0], a[1] + dy], p2 = [b[0], k.side ? b[1] + dy : b[1] - dy];
    return (s) => { const r = 1 - s; return [0, 1].map((z) => r * r * r * a[z] + 3 * r * r * s * p1[z] + 3 * r * s * s * p2[z] + s * s * s * b[z]); };
  }
  // A rope is laid once, slice by slice, into a picture of its own. After that the picture is only moved, stretched and uncovered: laying
  // every rope again on every frame was far too much for a phone, and the squares stuttered with it.
  function laid(q, dyed) {
    const key = dyed ? 'full' : 'bare'; if (q[key]) return q[key]; const k = q.k, pic = strip(dyed ? ROPES[(M.hue[M.root(k.w, k.i)] || 0) % ROPES.length] : PLAIN); if (!pic) return null;
    const at = curve(k), N = 64, P = []; for (let s = 0; s <= N; s++) P.push(at(s / N)); const wide = G.t * 0.33, xs = P.map((p) => p[0]), ys = P.map((p) => p[1]), f = (v) => Math.floor(v * dpr) / dpr;
    const x = f(Math.min(...xs) - wide), y = f(Math.min(...ys) - wide), w = Math.ceil((Math.max(...xs) + wide - x) * dpr), h = Math.ceil((Math.max(...ys) + wide * 1.2 - y) * dpr), c = document.createElement('canvas'), g = c.getContext('2d');
    c.width = w; c.height = h; g.scale(dpr, dpr); g.translate(-x, -y); g.lineCap = 'butt'; g.lineJoin = 'round'; g.imageSmoothingQuality = 'high';
    [[1.02, 0.2, 0.2], [0.8, 0.27, 0.22]].forEach(([w, y, o]) => { g.beginPath(); P.forEach((a, i) => g[i ? 'lineTo' : 'moveTo'](a[0], a[1] + wide * y)); g.lineWidth = wide * w; g.strokeStyle = `rgba(70,30,5,${o})`; g.stroke(); });
    let run = 0; for (let s = 1; s < P.length; s++) {
      const a = P[s - 1], b = P[s], len = Math.hypot(b[0] - a[0], b[1] - a[1]); if (len < 0.05) continue; const sy = (run * dpr) % pic.height, sh = Math.min(len * dpr + 2, pic.height - sy);
      g.save(); g.translate(a[0], a[1]); g.rotate(Math.atan2(b[1] - a[1], b[0] - a[0]) - Math.PI / 2); g.drawImage(pic, 0, sy, pic.width, Math.max(1, sh), -wide / 2, 0, wide, len + 1.4); g.restore(); run += len;
    }
    return (q[key] = { c, x, y, w, h });
  }
  function rope(x, now) { // true while it is still moving
    const q = R[x], k = q.k, grow = ease((now - q.born) / 320), dye = q.dyed ? ease((now - q.from) / 550) : 0, u = (now - q.tug) / 620, sway = u > 0 && u < 1 ? 0.13 * Math.sin(u * Math.PI * 3) * (1 - u) * G.t : 0, more = grow < 1 || (q.dyed && dye < 1) || (u < 1 && q.tug > 0);
    if (grow <= 0) return true; const full = dye > 0 && laid(q, true), bare = dye < 1 && laid(q, false); if ((dye > 0 && !full) || (dye < 1 && !bare)) return false;
    const [A, B] = ends(k), oa = held(...A, now), ob = held(...B, now), ax = G.x(...A), ay = G.y(A[0]), bx = G.x(...B), by = G.y(B[0]), at = curve(k), z = k.side ? 0 : 1;
    // its two ends go where their squares are, and everything between them follows
    const t = k.side ? [1 + (ob[0] - oa[0]) / (bx - ax), (ob[1] - oa[1]) / (bx - ax), sway / (G.t * (k.w === 0 && M.n > 1 ? -1.05 : 1.05)), 1] : [1, 0, (ob[0] - oa[0]) / (by - ay), 1 + (ob[1] - oa[1]) / (by - ay)];
    ctx.save(); ctx.transform(...t, ax + oa[0] - t[0] * ax - t[2] * ay, ay + oa[1] - t[1] * ax - t[3] * ay);
    const part = (p, s0, s1) => { // the stretch of the rope from s0 to s1
      if (s1 <= s0) return; const long = z ? p.h : p.w, o = z ? p.y : p.x, away = at(1)[z] >= at(0)[z], px = (s) => (s <= 0 ? (away ? 0 : long) : s >= 1 ? (away ? long : 0) : Math.round((at(s)[z] - o) * dpr)), c0 = Math.min(px(s0), px(s1)), c1 = Math.max(px(s0), px(s1));
      const cut = (a, b, dx) => { if (b > a) z ? ctx.drawImage(p.c, 0, a, p.w, b - a, p.x + dx, p.y + a / dpr, p.w / dpr, (b - a) / dpr) : ctx.drawImage(p.c, a, 0, b - a, p.h, p.x + a / dpr, p.y, (b - a) / dpr, p.h / dpr); };
      if (!z || !sway) return cut(c0, c1, 0); const n = 24, e = long / n; // plucked: it swings one way above the middle and the other way below it
      for (let i = 0; i < n; i++) { const a = Math.max(c0, Math.round(i * e)), b = Math.min(c1, Math.round((i + 1) * e)), v = Math.min(1, Math.max(0, (p.y + (a + b) / 2 / dpr - ay) / (by - ay))); cut(a, b, sway * 3 * v * (1 - v) * (1 - 2 * v)); }
    };
    if (dye >= 1) part(full, 0, grow); else if (q.back) { part(bare, 0, Math.min(grow, 1 - dye)); if (full) part(full, 1 - dye, grow); } else { if (full) part(full, 0, Math.min(grow, dye)); part(bare, dye, grow); }
    ctx.restore(); return more;
  }
  // now and then a bead runs along a dyed rope. It is drawn right after its own rope, so a rope that crosses over that one crosses over the bead too.
  let bead = null, was = null, dirty = true;
  function spot(now) {
    if (!bead) return null; const u = (now - bead.t0) / 2200, q = R[bead.i]; if (u >= 1 || !q || !q.dyed) { bead = null; dirty = true; return null; } if (u <= 0) return { skip: true };
    const s = ease(u), [A, B] = ends(q.k), p = curve(q.k, held(...A, now), held(...B, now))(0.2 + 0.6 * (bead.up ? 1 - s : s)); return { x: p[0], y: p[1], z: G.t * 0.15 * Math.min(1, 0.3 + Math.min(u, 1 - u) * 14), c: bead.c };
  }
  function dot({ x, y, z, c }) { const g = ctx.createRadialGradient(x - z * 0.32, y - z * 0.44, 0, x - z * 0.32, y - z * 0.44, z * 1.5); [[0, '#fff'], [0.09, '#fff'], [0.46, c], [0.7, c], [1, 'rgb(90,35,15)']].forEach(([s, v]) => g.addColorStop(s, v)); ctx.fillStyle = g; ctx.beginPath(); ctx.arc(x, y, z, 0, 7); ctx.fill(); }
  function frame(now) {
    raf = 0; if (!on || !G || !ctx) return; const b = spot(now), all = dirty, at = b && !b.skip ? b : null, next = at ? [at.x - at.z - 2, at.y - at.z - 2, at.x + at.z + 2, at.y + at.z + 2] : null; let busy = all && now < dance;
    const draw = () => R.forEach((_, x) => { if (rope(x, now)) busy = true; if (at && bead.i === x) dot(at); });
    if (all) { ctx.clearRect(0, 0, G.W, G.H); draw(); }
    else if (was || next) { // only the bead moves: redraw just the patch it left and the one it reached
      const q = [was || next, next || was], f = (v) => Math.floor(v * dpr) / dpr, x = f(Math.min(q[0][0], q[1][0])), y = f(Math.min(q[0][1], q[1][1])), w = f(Math.max(q[0][2], q[1][2])) - x + 1 / dpr, h = f(Math.max(q[0][3], q[1][3])) - y + 1 / dpr;
      ctx.save(); ctx.beginPath(); ctx.rect(x, y, w, h); ctx.clip(); ctx.clearRect(x, y, w, h); draw(); ctx.restore();
    }
    dirty = busy; was = next; if (busy || bead) raf = requestAnimationFrame(frame);
  }
  const wake = () => { dirty = true; if (!raf) raf = requestAnimationFrame(frame); };
  function canvas() { dpr = Math.min(3, devicePixelRatio || 1); cv.width = Math.round(G.W * dpr); cv.height = Math.round(G.H * dpr); ctx = cv.getContext('2d'); ctx.scale(dpr, dpr); strips = {}; R.forEach((q) => { q.full = q.bare = null; }); dirty = true; if (!raf) frame(performance.now()); }
  const right = (k) => S.p.won || game.lock(M, S.p, k.w, k.i);                              // given, hinted, or in a word that is finished and right
  function dyeAll(fx) { // a rope is dyed only when its letter is given or one of its words is finished and right
    const now = performance.now(), fresh = R.filter((q) => !q.dyed && right(q.k)); R.forEach((q) => { if (q.dyed && !right(q.k)) { q.dyed = false; wake(); } }); if (!fresh.length) return wake();
    if (!fx || calm) { fresh.forEach((q) => { q.dyed = true; q.from = -1e9; }); return wake(); }
    const reach = {}, queue = []; Object.entries(fx.at || {}).forEach(([r, t]) => [...M.ws[r]].forEach((_, i) => { if (+r < M.n) { reach[r * 10 + i] = t; queue.push(+r * 10 + i); } }));
    const go = (q, t, back) => { q.dyed = true; q.back = back; q.from = now + t * 1000; };
    fresh.forEach((q) => { const f = (fx.links || {})[q.x]; if (f) go(q, f.d || 0, !!f.back); });                                     // the letter just typed takes its colour along with it
    queue.sort((a, b) => reach[a] - reach[b]); while (queue.length) { const c = queue.shift(); fresh.forEach((q) => { if (q.dyed) return; const [a, b] = ends(q.k).map(([r, i]) => r * 10 + i), to = a === c ? b : b === c ? a : null; if (to === null) return; go(q, reach[c], b === c); if (reach[to] === undefined) { reach[to] = reach[c] + 0.55; queue.push(to); } }); }
    fresh.forEach((q) => { if (!q.dyed) go(q, 0, false); }); wake();
  }
  const INK = { red: '#E2503F', teal: '#1FA39B', purple: '#8E55C9', blue: '#3C78CF', pink: '#E8639A', green: '#79A62B', orange: '#F0822A' }; let lastBead = -1;
  (function run() {
    const now = performance.now(), all = on && !calm && !tip && S && !S.p.won && !raf && !document.hidden && document.getElementById('front').style.display === 'none' ? R.map((q, i) => i).filter((i) => R[i].dyed && !R[i].k.side && R[i].from < now - 900 && i !== lastBead) : [], i = all[Math.floor(Math.random() * all.length)];
    if (i !== undefined) { const k = R[i].k; lastBead = i; bead = { i, t0: now, up: Math.random() < 0.5, c: INK[ROPES[(M.hue[M.root(k.w, k.i)] || 0) % ROPES.length]] }; if (!raf) raf = requestAnimationFrame(frame); }
    setTimeout(run, 2600 + Math.random() * 1800);
  })();
  const still = (el) => { if (el.style.animation) el.style.animation = ''; };
  let squares = []; const at = []; // every square's [row, place], in the order the game lists them
  function build() {
    at.length = 0; let a = '', b = '';
    M.ws.forEach((t, r) => [...t].forEach((_, i) => { const h = `<button class="w-t" type="button" data-n="${at.length}"><span class="sp"><span class="wn"><img class="bg" alt="" draggable="false"><span class="fc"><img class="fr" alt="" draggable="false"><b></b><span class="cr"><img src="${im('t-cream')}" alt="" draggable="false"><b></b></span><span class="go"><img src="${im('t-coral')}" alt="" draggable="false"><b></b></span></span><img class="st" src="${im('star')}" alt=""></span><img class="lid" src="${im('wrapped')}" alt="" draggable="false"></span><i class="bad">✕</i></button>`; if (r < M.n) a += h; else b += h; at.push([r, i]); }));
    tiles.innerHTML = a; bonus.innerHTML = b; box.querySelectorAll('.w-t').forEach((e) => { e.parts = Object.fromEntries(['bg', 'wn', 'fc', 'fr', 'cr', 'go', 'lid'].map((k) => [k, e.querySelector('.' + k)])); }); box.querySelectorAll('.w-fly').forEach((e) => e.remove());
    squares = [...box.querySelectorAll('.w-t')]; layout(); place(); arrive();
  }
  function arrive() { // the squares are simply there, at their full size, when the page opens; then the ropes run down between them
    const now = performance.now(); dance = 0; bead = was = null; R = links().map(({ k, x }) => ({ k, x, born: calm ? -1e9 : now + 500 + k.w * 110, dyed: right(k), from: -1e9, back: false, tug: 0 })); canvas(); wake(); fresh = now;
    const mine = R, coat = (i) => { if (R !== mine || i >= R.length * 2) return; if (dance < performance.now()) { try { laid(R[i % R.length], i >= R.length); } catch (e) { /* drawn when it is needed */ } i++; } setTimeout(coat, i < R.length ? 0 : 60, i); }; coat(0);   // their pictures are made ahead, so none is made while something moves
  }
  let fresh = 0; document.addEventListener('pageopen', () => { const now = performance.now(); if (on && !calm && now - fresh < 2500) { R.forEach((q) => { q.born = now + 160 + q.k.w * 110; }); wake(); } });
  function place() { tiles.querySelectorAll('.w-t').forEach((e) => { const [r, i] = at[+e.dataset.n]; e.style.cssText = `--t:${G.t}px;left:${G.x(r, i)}px;top:${G.y(r)}px`; }); bonus.style.setProperty('--n', M.ws[M.n].length); }
  const calm = matchMedia('(prefers-reduced-motion:reduce)').matches; let fxN = 0;
  const tile = (r, i) => squares[at.findIndex((c) => c[0] === r && c[1] === i)];
  function fly(f) { // a star square's letter flies down into the bonus word
    const a = tile(f.w, f.i), b = tile(M.n, f.j); if (!a || !b) return; const A = a.getBoundingClientRect(), B = b.getBoundingClientRect(), z = A.width * 0.72, e = document.createElement('div'); e.className = 'w-fly'; e.textContent = M.ws[M.n][f.j];
    e.style.cssText = `width:${z}px;height:${z}px;font-size:${z * 0.46}px;background-image:url(${im('bigstar')})`; box.appendChild(e);
    const x1 = A.left + A.width / 2 - z / 2, y1 = A.top + A.height / 2 - z / 2, x2 = B.left + B.width / 2 - z / 2, y2 = B.top + B.height / 2 - z / 2, P = [0, 0.25, 0.5, 0.75, 1].map((s) => ({ transform: `translate(${x1 + (x2 - x1) * s + Math.sin(s * Math.PI) * z * 0.9}px,${y1 + (y2 - y1) * s * s - Math.sin(s * Math.PI) * z * 0.6}px) rotate(${s * 360}deg) scale(${1 + Math.sin(s * Math.PI) * 0.35 - s * 0.25})`, opacity: 1 }));
    e.animate(P, { duration: 800, delay: f.at * 1000, easing: 'linear' }).onfinish = () => e.remove();
  }
  // nobody has touched the game for a moment: one tile after another rocks, hops or wiggles, never the one being typed in
  let quiet = Date.now(), lastIdle = -1; ['pointerdown', 'keydown'].forEach((k) => window.addEventListener(k, () => { quiet = Date.now(); }, true));
  const IDLE = [
    [{ transform: 'none' }, { transform: 'rotate(-9deg)' }, { transform: 'rotate(8deg)' }, { transform: 'rotate(-5deg)' }, { transform: 'rotate(2deg)' }, { transform: 'none' }],
    [{ transform: 'none' }, { transform: 'scale(1.1,.88)' }, { transform: 'translateY(-16%) rotate(7deg) scale(.97,1.06)' }, { transform: 'scale(1.07,.93)' }, { transform: 'none' }],
    [{ transform: 'none' }, { transform: 'translateX(-5%) rotate(-5deg)' }, { transform: 'translateX(5%) rotate(5deg)' }, { transform: 'translateX(-4%) rotate(-4deg)' }, { transform: 'translateX(3%) rotate(3deg)' }, { transform: 'none' }]];
  (function idle() {
    const st = game.state || {}; if ((on || nt) && !calm && !tip && !(nt ? S.np : S.p).won && !st.shop && !st.menu && !st.store && !document.hidden && document.getElementById('front').style.display === 'none' && Date.now() - quiet > 4000) {
      const id = (e) => +(nt ? e.dataset.k : e.dataset.n), all = (nt ? N : [...box.querySelectorAll('.w-t')]).filter((e) => !e.classList.contains('sel') && id(e) !== lastIdle), e = all[Math.floor(Math.random() * all.length)];
      if (e) { lastIdle = id(e); e.firstChild.animate(IDLE[Math.floor(Math.random() * 3)], { duration: 900, easing: 'ease-in-out' }); }
    } setTimeout(idle, 1500 + Math.random() * 900);
  })();
  function paint() {
    const p = S.p, d = S.dp; wear(S.w, S.dp ? 0 : S.lv); q('.w-world').textContent = V.world; q('.w-lv').textContent = d ? (d.t ? 'Event' : 'Daily') : 'Level ' + numOf(S.w, S.lv);
    const lit = V.live ? V.live.filter((x) => x.i < 3 && x.on).length : 3; q('.w-stars').innerHTML = d ? '' : [0, 1, 2].map((i) => `<img src="${im('bigstar')}" alt="" class="${i < lit ? '' : 'off'}">`).join('');
    q('.w-bal b').textContent = V.coins; q('.w-clue h1').textContent = V.title; q('.w-clue p').textContent = p.msg || M.L.s || ''; 
    const fx = p.fx, news = fx && fx.n !== fxN && !calm, todo = [];
    box.querySelectorAll('.w-t').forEach((e) => {
      const n = +e.dataset.n, [r, i] = at[n], c = { ...V.cells[n], at: fx ? fx.at[at[n][0]] : undefined }, root = M.root(r, i), lid = game.shut(M, p, r, i) && !p.won, set = !lid && !!c.v && (p.won || game.lock(M, p, r, i)), cog = !!M.cog[root];
      const art = 't-f' + (r >= M.n ? 0 : FRAMES[r % 3][i % 5]), T = e.parts, now = lid ? '' : c.v;
      if (T.bg.dataset.a !== art) { T.bg.dataset.a = art; T.bg.src = T.fr.src = im(art); }
      // one tile with three coats: the coloured frame, cream once its letter is settled, coral once its word is. They all move together, so there is never a second tile under it
      if (now) T.fc.querySelectorAll('b').forEach((b) => { if (b.textContent !== now) b.textContent = now; }); const made = !!now && (c.ok || p.won), cream = set && (!made || !!e.cream), secs = (a) => +(/s ([\d.]+)s/.exec(a) || [0, 0])[1];
      const lands = news && now && c.pop !== 'none', turns = news && made && !e.made && c.done !== 'none', pales = news && cream && !e.cream && !lands && e.full;
      const first = pales ? Math.min(...Object.values(fx.at), 9) % 9 : 0; if (lands || turns || pales) e.style.setProperty('--sd', (turns ? secs(c.done) + 0.1 : lands ? secs(c.pop) + 0.35 : first + 0.1) + 's'); else if (!now) e.style.removeProperty('--sd');
      if (e.full && !now) [T.fc, T.wn].forEach(still); if (e.made && !made) still(T.go); if (e.cream && !cream) still(T.cr); e.full = !!now; e.made = made; e.cream = cream;
      [['full', now], ['made', made], ['cream', cream], ['solid', made || cream]].forEach(([k, v]) => e.classList.toggle(k, !!v));
      // a movement starts once, when the game asks for it, and always plays to its end: the next letter never cuts it short
      if (news) { [[T.fc, now ? c.pop : 'none'], [T.wn, c.idle0 !== 'none' ? c.idle0 : c.win], [T.go, turns ? `wOn .01s ${secs(c.done) + 0.08}s both` : 'none'], [T.cr, pales ? `wOn .01s ${first + 0.08}s both` : 'none'], [T.lid, c.lift]].forEach(([el, a]) => { if (a !== 'none') todo.push([el, a]); }); if (c.at !== undefined && r < M.n) dance = Math.max(dance, performance.now() + (c.at + i * 0.07 + 0.9) * 1000); }
      T.lid.style.display = c.cover ? 'block' : 'none';
      const sel = !p.won && !set && p.sel[0] === r && (p.sel[1] === i || M.mate[r * 10 + p.sel[1]] === i);
      e.classList.toggle('set', set); e.classList.toggle('sel', sel && !lid); e.classList.toggle('wrong', !!p.bad[root] && !lid); e.classList.toggle('cog', cog && !set && !lid); e.classList.toggle('star', c.star && !lid); e.setAttribute('aria-label', c.label);
    });
    if (todo.length) { todo.forEach(([el]) => { el.style.animation = 'none'; }); void box.offsetWidth; todo.forEach(([el, a]) => { el.style.animation = a; }); }
    dyeAll(news ? fx : null);
    if (news) { Object.entries(fx.links || {}).forEach(([x, f]) => { const q = R.find((z) => z.x === +x); if (q && !q.dyed) q.tug = performance.now() + (f.d || 0) * 1000; }); (fx.fly || []).forEach((f) => fly(f)); wake(); }
    fxN = fx ? fx.n : 0;
    q('.w-tick').classList.toggle('on', !!V.bonusDone);
    q('.w-pay').style.visibility = V.worth ? 'visible' : 'hidden'; q('.w-pay b').textContent = V.worth ? '+' + V.extraPay : ''; q('.w-star').setAttribute('aria-label', V.bonusLabel);
    const mode = V.sweets && V.sweets.length ? 'sweet' : V.rocks && V.rocks.length ? 'rock' : 'abc', list = mode === 'sweet' ? [V.sweets] : mode === 'rock' ? [V.rocks.slice(0, Math.ceil(V.rocks.length / 2)), V.rocks.slice(Math.ceil(V.rocks.length / 2))] : [V.k1, V.k2, V.k3];
    const ks = mode + list.map((l) => l.length).join(); if (ks !== keySig) { keySig = ks; keys.className = 'w-keys ' + mode; keys.innerHTML = list.map((l, r) => `<div>${l.map((_, i) => `<button type="button" data-r="${r}" data-i="${i}"></button>`).join('')}</div>`).join(''); }
    keys.querySelectorAll('button').forEach((e) => { const k = list[e.dataset.r][e.dataset.i], t = k.a ? k.a + k.b : k.k; if (e.textContent !== t) e.textContent = t; e.classList.toggle('off', k.off === 'true' || k.off === true); e.setAttribute('aria-label', k.label || t); });
    keys.list = list;
    tools(V);
  }
  box.addEventListener('click', (ev) => {
    const b = ev.target.closest('button'); if (!b || !(on || nt)) return; buzz();
    if (b.classList.contains('t-go')) { if (tut.classList.contains('off')) return; tut.classList.add('off'); return void setTimeout(() => { tut.classList.remove('off'); if (tip) tip.shutTip(); }, 260); }   // the card slides back down first
    if (b.dataset.k) { if (ev.target.closest('em') && !S.np.won) { V.ncells[+b.dataset.k].pick(); return game.nback(); } return V.ncells[+b.dataset.k].pick(); }
    if (b.dataset.n) { // the red x rubs out its letter; a finger needs more room than the x itself, so the square's whole corner counts
      const z = b.getBoundingClientRect(), [r, i] = at[+b.dataset.n], x = ev.target.closest('.bad') || (ev.clientX && ev.clientX < z.left + z.width * 0.45 && ev.clientY < z.top + z.height * 0.45);
      if (x && b.classList.contains('wrong') && game.rub(r, i)) return; return V.cells[+b.dataset.n].pick();
    }
    if (b.dataset.t) return V[b.dataset.t]();
    if (b.dataset.r) return keys.list[b.dataset.r][b.dataset.i].press();
    if (b.classList.contains('w-star')) return V.guess();
    if (b.classList.contains('w-home')) return document.getElementById('fRed').click();
  });
  const again = () => { if (nt) return nplace(); if (on && (board.clientWidth !== G.W || board.clientHeight !== G.H)) { layout(); place(); canvas(); wake(); } };
  new ResizeObserver(again).observe(board);
  function show(v) {
    const s = game.g(), now = !!(v.isPlay && s.p && v.cells), was = nt; nt = !!(v.isNote && s.np && v.ncells); if (now !== on || nt !== was) { on = now; document.body.classList.toggle('felt', on || nt); document.body.classList.toggle('fnote', nt); box.classList.toggle('note', nt); if (!on) sig = ''; if (!nt) nsig = ''; }
    if (nt) return note(v, s); if (!on) return; V = v; S = s; M = game.model(s); V.extraPay = game.blanks(M, s.p) * (typeof EARLY_PAY === 'undefined' ? 10 : EARLY_PAY);
    const g = [s.w, s.lv, M.ws.join(), JSON.stringify(s.dp || 0)].join('|'); if (g !== sig) { sig = g; build(); } paint();
  }
  const vals = game.renderVals.bind(game); game.renderVals = () => { const v = vals(); try { show(v); showTip(v); if (on || nt) v.tip = false; } catch (e) { console.error(e); on = nt = false; document.body.classList.remove('felt'); } return v; };
  try { game.renderVals(); } catch (e) { /* the game is still starting */ }
})();
