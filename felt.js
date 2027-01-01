// The puzzle screen in Kelly's felt (the same layout as the Swift PuzzleScreen). It is only a picture of the game: every square, key and
// tool comes from the game's own view values and calls the game's own handlers, so saves, rules and payouts are untouched.
// It sits BEHIND the old stage; while a level is played the stage keeps only its sheets (win card, shop, tips), which open over it.
(function () {
  const stage = document.getElementById('stage'); if (!stage || typeof game === 'undefined' || !game.renderVals) return;
  const FRAMES = [[6, 3, 0, 1, 2], [1, 3, 2, 6, 0], [0, 3, 1, 2, 6]];                       // gold, coral, teal, purple, blue, as in the mockup
  const ROPES = ['gold', 'teal', 'red', 'purple', 'blue', 'green', 'pink', 'orange'];
  const im = (n) => (window.FELT_ART && window.FELT_ART[n]) || `img/p-${n}.webp`, esc = (t) => String(t).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  const box = document.createElement('section'); box.id = 'felt'; box.setAttribute('aria-label', 'Puzzle');
  box.innerHTML = `<div class="fw"><header><button class="w-home" type="button" aria-label="Home"><img src="img/f-home.webp" alt=""></button>
      <div class="w-head"><b class="w-world"></b><span><i class="w-lv"></i><em class="w-stars"></em></span></div>
      <div class="w-bal"><img src="${im('coin')}" alt=""><b></b></div></header>
    <div class="w-clue"><h1></h1><p></p></div>
    <div class="w-board"><canvas aria-hidden="true"></canvas><div class="w-tiles"></div></div>
    <div class="w-tray"><button class="w-star" type="button"><img src="${im('bigstar')}" alt=""></button><div class="w-bonus"></div><div class="w-pay"><img src="${im('coin')}" alt=""><b></b></div></div>
    <div class="w-keys"></div>
    <div class="w-tools">${[['hint', 'bulb'], ['undo', 'undo'], ['check', 'check']].map(([t, i]) => `<button type="button" data-t="${t}"><img class="ic" src="${im('i-' + i)}" alt=""><u></u></button>`).join('')}</div></div>`;
  // the tutorial page (Kelly's mockup): the same page for every world, only the words change
  const tut = document.createElement('div'); tut.className = 'tut'; tut.setAttribute('role', 'dialog'); tut.setAttribute('aria-modal', 'true');
  tut.innerHTML = `${['tl', 'ball', 'violet', 'patch', 'pom', 'orange', 'spool'].map((n) => `<img class="d ${n}" src="${im('tu-' + n)}" alt="">`).join('')}
    <div class="tc"><img class="tk" src="${im('tu-cat')}" alt=""><img class="tt" src="${im('tu-tag')}" alt="Purl"><h2></h2>
    <ol>${[1, 2, 3].map((n) => `<li><img src="${im('tu-n' + n)}" alt=""><span></span></li>`).join('')}</ol><button class="t-go" type="button"></button></div>`;
  box.appendChild(tut); let tip = null; ['tu-card', 'tu-btn', 'board', 'bar'].forEach((n) => { new Image().src = im(n); });   // ready before they are first shown
  const showTip = (v) => {
    const now = on && v.tip ? v : null; if (!!now !== !!tip) { tut.classList.toggle('on', !!now); box.querySelector('.fw').inert = !!now; }
    tip = now; if (!now) return; tut.querySelector('h2').textContent = v.tipH; tut.querySelector('.t-go').textContent = v.tipGo;
    tut.querySelectorAll('li span').forEach((e, i) => { e.textContent = [v.tipA, v.tipB, v.tipC][i]; }); tut.setAttribute('aria-label', v.tipH);
  };
  document.body.insertBefore(box, stage);
  const q = (s) => box.querySelector(s), board = q('.w-board'), cv = q('canvas'), tiles = q('.w-tiles'), bonus = q('.w-bonus'), keys = q('.w-keys');
  let V = null, M = null, S = null, on = false, sig = '', G = null, keySig = '';
  const buzz = () => { try { navigator.vibrate && navigator.vibrate(8); } catch (e) { /* no haptics here */ } };
  const ropeImg = {}; ROPES.forEach((n) => { const i = new Image(); i.onload = () => on && ropes(); i.src = im('rope-' + n); ropeImg[n] = i; });

  function layout() { // squares sized and rows spread to fill the cream card, whatever the screen
    const W = board.clientWidth, H = board.clientHeight, u = parseFloat(getComputedStyle(box).getPropertyValue('--px')) || 1, n = M.n, long = Math.max(...M.ws.slice(0, n).map((t) => t.length), 4);
    const pad = W * 0.065, t = Math.min(128 * u, (W - pad * 2) / (long * 1.13), (H - pad * 2) / (n * 1.5)), gap = t * 0.12;
    const pitch = n > 1 ? Math.min(t * 2.6, (H - pad * 2 - t * 1.25) / (n - 1)) : 0, top = (H - pitch * (n - 1)) / 2;
    G = { W, H, t, x: (r, i) => W / 2 + (i - (M.ws[r].length - 1) / 2) * (t + gap), y: (r) => top + r * pitch };
  }
  function ropes() {
    if (!G) return; const d = Math.min(3, devicePixelRatio || 1), c = cv.getContext('2d'); cv.width = G.W * d; cv.height = G.H * d; c.scale(d, d); c.clearRect(0, 0, G.W, G.H);
    const wide = G.t * 0.33;
    M.links.filter((k) => k.w < M.n).forEach((k) => {
      const pic = ropeImg[ROPES[(M.hue[M.root(k.w, k.i)] || 0) % 8]]; if (!pic.naturalWidth) return;
      const a = [G.x(k.w, k.i), G.y(k.w)], b = k.side ? [G.x(k.w, k.j), G.y(k.w)] : [G.x(k.w + 1, k.j), G.y(k.w + 1)];
      const dy = k.side ? G.t * (k.w === 0 && M.n > 1 ? -1.05 : 1.05) : (b[1] - a[1]) / 2, p1 = [a[0], a[1] + dy], p2 = [b[0], k.side ? b[1] + dy : b[1] - dy];
      const at = (s) => { const r = 1 - s; return [0, 1].map((z) => r * r * r * a[z] + 3 * r * r * s * p1[z] + 3 * r * s * s * p2[z] + s * s * s * b[z]); };
      const N = 90, sc = pic.naturalWidth / wide, L = pic.naturalHeight; let dist = 0, prev = at(0);
      const body = document.createElement('canvas'); body.width = cv.width; body.height = cv.height; const o = body.getContext('2d'); o.scale(d, d);
      for (let s = 1; s <= N; s++) { // the straight rope picture, laid along the curve in thin slices
        const p = at(s / N), len = Math.hypot(p[0] - prev[0], p[1] - prev[1]); if (len < 0.05) continue;
        const sy = (dist * sc) % L, sh = Math.min(len * sc + 1.5, L - sy);
        o.save(); o.translate(prev[0], prev[1]); o.rotate(Math.atan2(p[1] - prev[1], p[0] - prev[0]) - Math.PI / 2); o.drawImage(pic, 0, sy, pic.naturalWidth, Math.max(1, sh), -wide / 2, 0, wide, len + 1.2); o.restore();
        dist += len; prev = p;
      }
      c.save(); c.setTransform(1, 0, 0, 1, 0, 0); c.shadowColor = 'rgba(60,25,5,.45)'; c.shadowBlur = wide * 0.35 * d; c.shadowOffsetY = wide * 0.22 * d; c.drawImage(body, 0, 0); c.restore();
    });
  }
  const at = []; // every square's [row, place], in the order the game lists them
  function build() {
    at.length = 0; let a = '', b = '';
    M.ws.forEach((t, r) => [...t].forEach((_, i) => { const h = `<button class="w-t" type="button" data-n="${at.length}"><img class="bg" alt="" draggable="false"><b></b><img class="st" src="${im('star')}" alt=""><i class="bad">✕</i></button>`; if (r < M.n) a += h; else b += h; at.push([r, i]); }));
    tiles.innerHTML = a; bonus.innerHTML = b; layout(); place(); ropes();
  }
  function place() { tiles.querySelectorAll('.w-t').forEach((e) => { const [r, i] = at[+e.dataset.n]; e.style.cssText = `--t:${G.t}px;left:${G.x(r, i)}px;top:${G.y(r)}px`; }); bonus.style.setProperty('--n', M.ws[M.n].length); }
  function paint() {
    const p = S.p, d = S.dp; q('.w-world').textContent = V.world; q('.w-lv').textContent = d || S.lv > 19 ? (d ? (d.t ? 'Event' : 'Daily') : 'Star level') : 'Level ' + (S.lv + 1);
    const lit = V.live ? V.live.filter((x) => x.i < 3 && x.on).length : 3; q('.w-stars').innerHTML = d ? '' : [0, 1, 2].map((i) => `<img src="${im('bigstar')}" alt="" class="${i < lit ? '' : 'off'}">`).join('');
    q('.w-bal b').textContent = V.coins; q('.w-clue h1').textContent = V.title; q('.w-clue p').textContent = p.msg || M.L.s || ''; 
    box.querySelectorAll('.w-t').forEach((e) => {
      const n = +e.dataset.n, [r, i] = at[n], c = V.cells[n], root = M.root(r, i), lid = game.shut(M, p, r, i) && !p.won, set = !lid && (p.won || game.lock(M, p, r, i)), cog = !!M.cog[root];
      const art = lid ? 'wrapped' : set ? 't-cream' : 't-f' + (r >= M.n ? 0 : FRAMES[r % 3][i % 5]), bg = e.firstChild; if (bg.dataset.a !== art) { bg.dataset.a = art; bg.src = im(art); }
      const was = e.children[1].textContent, now = lid ? '' : c.v; if (was !== now) { e.children[1].textContent = now; if (now) { e.classList.remove('pop'); void e.offsetWidth; e.classList.add('pop'); } }
      const sel = !p.won && !set && p.sel[0] === r && (p.sel[1] === i || M.mate[r * 10 + p.sel[1]] === i);
      e.classList.toggle('set', set); e.classList.toggle('sel', sel && !lid); e.classList.toggle('wrong', !!p.bad[root] && !lid); e.classList.toggle('cog', cog && !set && !lid); e.classList.toggle('star', c.star && !lid); e.setAttribute('aria-label', c.label);
    });
    q('.w-pay').style.visibility = V.worth ? 'visible' : 'hidden'; q('.w-pay b').textContent = V.worth ? '+' + V.extraPay : ''; q('.w-star').setAttribute('aria-label', V.bonusLabel);
    const mode = V.sweets && V.sweets.length ? 'sweet' : V.rocks && V.rocks.length ? 'rock' : 'abc', list = mode === 'sweet' ? [V.sweets] : mode === 'rock' ? [V.rocks.slice(0, Math.ceil(V.rocks.length / 2)), V.rocks.slice(Math.ceil(V.rocks.length / 2))] : [V.k1, V.k2, V.k3];
    const ks = mode + list.map((l) => l.length).join(); if (ks !== keySig) { keySig = ks; keys.className = 'w-keys ' + mode; keys.innerHTML = list.map((l, r) => `<div>${l.map((_, i) => `<button type="button" data-r="${r}" data-i="${i}"></button>`).join('')}</div>`).join(''); }
    keys.querySelectorAll('button').forEach((e) => { const k = list[e.dataset.r][e.dataset.i], t = k.a ? k.a + k.b : k.k; if (e.textContent !== t) e.textContent = t; e.classList.toggle('off', k.off === 'true' || k.off === true); e.setAttribute('aria-label', k.label || t); });
    keys.list = list;
    [['hint', V.hints], ['undo', ''], ['check', V.checks]].forEach(([t, n]) => { const b = q(`[data-t=${t}]`), u = b.lastChild; u.textContent = n; u.style.display = n === '' ? 'none' : 'flex'; b.setAttribute('aria-label', t[0].toUpperCase() + t.slice(1) + (n === '' ? '' : ' ' + n)); });
  }
  box.addEventListener('click', (ev) => {
    const b = ev.target.closest('button'); if (!b || !on) return; buzz();
    if (b.classList.contains('t-go')) return tip.shutTip();
    if (b.dataset.n) return V.cells[+b.dataset.n].pick();
    if (b.dataset.t) return V[b.dataset.t]();
    if (b.dataset.r) return keys.list[b.dataset.r][b.dataset.i].press();
    if (b.classList.contains('w-star')) return V.guess();
    if (b.classList.contains('w-home')) return document.getElementById('fRed').click();
  });
  const again = () => { if (on) { layout(); place(); ropes(); } };
  new ResizeObserver(again).observe(board);
  function show(v) {
    const s = game.g(), now = !!(v.isPlay && s.p && v.cells); if (now !== on) { on = now; document.body.classList.toggle('felt', on); if (!on) sig = ''; }
    if (!on) return; V = v; S = s; M = game.model(s); V.extraPay = game.blanks(M, s.p) * (typeof EARLY_PAY === 'undefined' ? 10 : EARLY_PAY);
    const g = [s.w, s.lv, M.ws.join(), JSON.stringify(s.dp || 0)].join('|'); if (g !== sig) { sig = g; build(); } paint();
  }
  const vals = game.renderVals.bind(game); game.renderVals = () => { const v = vals(); try { show(v); showTip(v); if (on) v.tip = false; } catch (e) { console.error(e); on = false; document.body.classList.remove('felt'); } return v; };
  try { game.renderVals(); } catch (e) { /* the game is still starting */ }
})();
