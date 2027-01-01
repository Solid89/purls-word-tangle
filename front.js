// The front of the game, matching the Swift game: a title page, then a hub with two doors (Worlds and Secret Messages),
// and a red Home button on every other screen. It sits in front of the old game and only calls its own navigation.
(function () {
  const stage = document.getElementById('stage'); if (!stage || typeof game === 'undefined') return;
  const el = (h) => { const t = document.createElement('template'); t.innerHTML = h.trim(); return t.content.firstChild; };
  // the shared picture of the loading screen and the main page: knit, yarn at the screen edges, the felt placard with LIVE title
  // lettering, Purl on the rug, the WORD tiles. Numbers are the same as the Swift app's (IntroLayout).
  const P = (img, m, x, y, w, r = 0) => `<img class="pc ${m}" style="--x:${x};--y:${y};--w:${w};--r:${r}deg" src="img/h-${img}.webp" alt="" draggable="false">`;
  const scene = (bottom) => `<img class="fk" src="img/h-knit-big.webp" alt="" draggable="false"><div class="fs">
    ${[['ball-coral','l',0.10,0.088,0.27],['ball-mustard','r',0.10,0.080,0.23],['ball-teal','l',0.08,0.735,0.26],['ball-orange','r',0.07,0.815,0.21],
       ['leaf','r',0.21,0.135,0.11,20],['heart-c1','r',0.13,0.20,0.09,12],['heart-c2','l',0.09,0.385,0.10,-12],['heart-o1','r',0.07,0.44,0.10,10],
       ['fl1','l',0.30,0.185,0.075],['fl2','l',0.07,0.31,0.09],['fl3','r',0.07,0.33,0.10],['fl4','l',0.13,0.56,0.09],['fl5','r',0.09,0.58,0.085],
       ['fl6','r',0.08,0.95,0.09],['fl7','l',0.08,0.96,0.08],['heart-o2','r',0.13,0.755,0.10,-6]].map(a => P(...a.slice(0,1), a[1], ...a.slice(2))).join('')}
    <img class="pc s" style="--x:0.5;--y:0.165;--w:0.92;--r:0deg" src="img/h-plate.webp" alt="Purl's Word Tangle" draggable="false">
    ${P('rug','s',0.5,0.585,0.98)}${P('cat','s',0.47,0.46,0.6)}${P('tiles','s',0.5,0.685,0.93)}
    ${bottom}
  </div>`;
  const front = el(`<div id="front" role="main">
    <section id="fLoad" class="fp fx" aria-label="Loading">${scene(`
        <img class="f-art" style="--y:.812;--w:.5" src="img/h-t-loading.webp" alt="Loading..." draggable="false">
        <div class="f-tray" style="--y:.878"><div class="tb"></div><i id="fFill"></i><img src="img/h-ring.webp" alt="" draggable="false"><img class="yb" id="fBall" src="img/h-yarn.webp" alt="" draggable="false"></div>
        <div class="f-ltxt f-say" id="fSay" style="--y:.945"></div><img class="f-art" id="fSayArt" style="--y:.945;--w:.6;display:none" src="img/h-t-untangle.webp" alt="Untangling letters..." draggable="false">`)}</section>
    <section id="fTitle" class="fp fx" aria-label="Purl's Word Tangle">${scene(`
        <div class="f-splash" id="fSplash"></div>
        <button id="fPlay" class="f-play2" type="button" aria-label="Play"><img src="img/p-play-patch.webp" alt="" draggable="false"><span class="pw">Play</span></button>`)}</section>
    <section id="fMap" class="fp fx" aria-label="Levels"><div class="mk"></div><div class="ms" id="mStage"><img class="mp" style="--l:63.542%;--t:0.000%;--w:11.310%" data-fl src="img/m-d1.webp" alt="" draggable="false"><img class="mp" style="--l:93.155%;--t:10.056%;--w:5.952%" src="img/m-d2.webp" alt="" draggable="false"><img class="mp" style="--l:16.369%;--t:20.182%;--w:18.750%" data-yarn src="img/m-d4.webp" alt="" draggable="false"><img class="mp" style="--l:8.929%;--t:22.835%;--w:12.798%" src="img/m-d5.webp" alt="" draggable="false"><img class="mp" style="--l:22.173%;--t:27.863%;--w:12.649%" data-fl src="img/m-d6.webp" alt="" draggable="false"><img class="mp" style="--l:1.488%;--t:31.355%;--w:18.006%" data-yarn src="img/m-d7.webp" alt="" draggable="false"><img class="mp" style="--l:17.857%;--t:39.176%;--w:15.774%" data-yarn src="img/m-d8.webp" alt="" draggable="false"><img class="mp" style="--l:76.190%;--t:47.346%;--w:12.500%" data-fl src="img/m-d9b.webp" alt="" draggable="false"><img class="mp" style="--l:21.577%;--t:53.980%;--w:12.649%" data-fl src="img/m-d10.webp" alt="" draggable="false"><img class="mp" style="--l:0.000%;--t:63.128%;--w:17.708%" data-yarn src="img/m-d11.webp" alt="" draggable="false"><img class="mp" style="--l:87.351%;--t:64.665%;--w:12.649%" src="img/m-d12.webp" alt="" draggable="false"><img class="mp" style="--l:62.351%;--t:70.740%;--w:18.601%" data-yarn src="img/m-d13.webp" alt="" draggable="false"><img class="mp" style="--l:19.345%;--t:84.078%;--w:13.542%" src="img/m-d14.webp" alt="" draggable="false"><img class="mp" style="--l:90.179%;--t:85.196%;--w:7.738%" src="img/m-d15.webp" alt="" draggable="false"><div id="mThings"></div><div class="m-scroll" id="mScroll"><div class="m-content" id="mContent"></div></div><img class="mp" style="--l:69.940%;--t:11.313%;--w:30.060%" src="img/m-d3b.webp" alt="" draggable="false"><div id="mLock" class="mp" role="img" aria-label="Secret message locked" style="--l:70.536%;--t:22.067%;--w:23.512%"><img src="img/m-lock-tile.webp" alt="" draggable="false"><b id="mCount"></b></div><button id="mMsgs" class="mb" type="button" aria-label="Secret message" style="--l:63.839%;--t:46.788%;--w:34.524%;display:none"><img src="img/m-d9.webp" alt="" draggable="false"></button><button id="mEvent" class="mb" type="button" aria-label="Events" style="--l:0.000%;--t:0.000%;--w:55.952%"><img src="img/m-e1.webp" alt="" draggable="false"></button><button id="mGear" class="mb" type="button" aria-label="Settings" style="--l:75.446%;--t:0.838%;--w:23.958%"><img src="img/m-e2.webp" alt="" draggable="false"></button><div class="m-bar" style="--t:84.777%"><img class="m-barimg" id="mBar" src="img/m-bar.webp" alt="" draggable="false"><button class="mi" id="mStore" type="button" aria-label="Store" style="left:calc(var(--u)*38);top:calc(var(--u)*52)"><img src="img/m-i-cart.webp" alt="" style="width:calc(var(--u)*88);height:calc(var(--u)*88)"></button><button class="mi" id="mAwards" type="button" aria-label="Awards" style="left:calc(var(--u)*205);top:calc(var(--u)*52)"><img src="img/m-i-trophy.webp" alt="" style="width:calc(var(--u)*88);height:calc(var(--u)*88)"></button><button class="mi" id="mDaily" type="button" aria-label="Daily" style="left:calc(var(--u)*368);top:calc(var(--u)*52)"><img src="img/m-i-calendar.webp" alt="" style="width:calc(var(--u)*88);height:calc(var(--u)*88)"></button><button class="mi" id="mGoals" type="button" aria-label="Goals" style="left:calc(var(--u)*532);top:calc(var(--u)*52)"><img src="img/m-clip.webp" alt="" style="width:calc(var(--u)*74);height:calc(var(--u)*74)"><span class="cks"><em class="ck" data-i="0"><img src="img/m-chk.webp" alt=""></em><em class="ck" data-i="1"><img src="img/m-chk.webp" alt=""></em><em class="ck" data-i="2"><img src="img/m-chk.webp" alt=""></em></span></button></div></section>
    <section id="fHub" class="fp">
      <button id="fGear" class="f-round f-gear" type="button" aria-label="Settings"><img src="img/f-gear.webp" alt="" draggable="false"></button>
      <div class="f-plaque"><h1>Purl's Word Tangle</h1></div>
      <div class="f-doors">
        <button id="fWorlds" class="f-door" type="button"><img src="img/f-door-w.webp" alt="" draggable="false"><b>Worlds</b><small>Join the yarn, find the word</small></button>
        <button id="fMsgs" class="f-door" type="button"><img src="img/f-door-m.webp" alt="" draggable="false"><b>Secret Messages</b><small>Crack the icon key</small></button>
      </div>
      <img class="f-hubpurl" src="img/h-cat.webp" alt="" draggable="false">
      <div class="f-bar">
        <button id="fMap" type="button"><img src="img/f-pin.webp" alt=""><span>Map</span></button>
        <button id="fHome" type="button"><img src="img/f-home.webp" alt=""><span>Home</span></button>
        <button id="fDaily" type="button"><img src="img/f-cal.webp" alt=""><span>Daily</span></button>
      </div>
    </section>
  </div>`);
  const home = el(`<button id="fRed" class="f-round" type="button" aria-label="Home"><img src="img/f-home.webp" alt="" draggable="false"></button>`);
  document.body.appendChild(front); stage.appendChild(home);   // the front fills the whole window; the red Home button stays inside the game
  const $ = (id) => document.getElementById(id), title = $('fTitle'), hub = $('fHub'), load = $('fLoad'), mapS = $('fMap');
  let shown = 'load';
  // A whole-page change: Kelly's knit closes softly over the old page, the page changes behind it, and it opens on the new one.
  const calm = matchMedia('(prefers-reduced-motion:reduce)').matches, veil = el('<div id="veil" aria-hidden="true"></div>'); let turning = false; document.body.appendChild(veil);
  const page = (change) => {
    if (turning) return; if (calm) return change(); turning = true; veil.className = 'on';
    setTimeout(() => {
      let open = () => { open = () => {}; requestAnimationFrame(() => requestAnimationFrame(() => { veil.className = 'out'; document.dispatchEvent(new Event('pageopen')); setTimeout(() => { veil.className = ''; turning = false; }, 420); })); };
      try { change(); } finally { // it opens once the new page's pictures are ready to be drawn, and never waits long for them
        const now = shown === 'map' ? $('fMap') : document.getElementById('felt'), pics = [...now.querySelectorAll('img')].filter((i) => i.src).map((i) => i.decode().catch(() => {})); Promise.all(pics).then(() => open()); setTimeout(() => open(), 700);
      }
    }, 240);
  };
  const show = (w) => { shown = w; front.style.display = w ? 'block' : 'none'; title.style.display = w === 'title' ? 'block' : 'none'; load.style.display = w === 'load' ? 'block' : 'none'; hub.style.display = w === 'hub' ? 'flex' : 'none'; mapS.style.display = w === 'map' ? 'block' : 'none'; if (w === 'map') buildMap(); home.style.display = 'none'; sync(); };
  const sync = () => { try { home.style.display = !shown && ['map', 'path', 'play', 'back', 'note', 'home', 'daily', 'end'].includes(game.g().screen) ? 'flex' : 'none'; } catch (e) { /* the game is still starting */ } };
  setInterval(sync, 300);
  const to = (screen, after) => () => page(() => { try { const s = game.g(); game.setState({ menu: null, event: null }); game.up({ ...game.leave(s), screen, turned: game.sides(s), go: null, open: game.opened(s) }); if (after) after(); } catch (e) { console.error(e); } show(null); });
  $('fPlay').onclick = () => page(() => show('map'));
  $('fWorlds').onclick = to('map');
  $('fMsgs').onclick = to('back');
  $('fHome').onclick = to('home'); $('fDaily').onclick = to('daily');
  $('fGear').onclick = to('map', () => game.setState({ menu: 'open' }));
  home.onclick = () => page(() => show('map'));

  // ---- the main level page (after Play): Kelly's mockup pieces, the straight level path on the knitted ribbon.
  // The page only moves up: finished levels show a paw and are not replayed; 5 levels either side can be pulled into view.
  // The ribbon moves under the finger, coasts when it is let go, and stretches and springs back at both ends.
  const ribbon = (() => {
    const box = $('mScroll'), roll = $('mContent'); let y = 0, min = 0, max = 0, v = 0, raf = 0, then = 0, held = null, moved = false, aim = null;
    const reach = () => box.clientHeight * 0.3, give = (d) => (1 - 1 / (d * 0.55 / reach() + 1)) * reach();      // how far it gives for a pull of d: less and less
    const soft = (p) => p < min ? min - give(min - p) : p > max ? max + give(p - max) : p;
    const draw = (p) => { roll.style.transform = `translate3d(0,${-p}px,0)`; }, stop = () => { cancelAnimationFrame(raf); raf = 0; };
    const run = () => { stop(); then = performance.now(); raf = requestAnimationFrame(step); };
    function step(now) {
      let dt = Math.min(0.05, (now - then) / 1000); then = now; const goal = aim !== null ? aim : y < min ? min : y > max ? max : null;
      for (; dt > 0; dt -= 0.004) { const t = Math.min(dt, 0.004); if (goal !== null) v += (-150 * (y - goal) - 24 * v) * t; else v *= Math.exp(-2.1 * t); y += v * t; }
      if (goal !== null ? Math.abs(y - goal) < 0.4 && Math.abs(v) < 8 : Math.abs(v) < 8) { if (goal !== null) y = goal; aim = null; v = 0; raf = 0; draw(y); return; }
      draw(y); raf = requestAnimationFrame(step);
    }
    const all = $('fMap'), off = (e) => e.target.closest('.tut,.cal');      // a drag can start anywhere on the page, buttons and tiles too
    all.addEventListener('pointerdown', (e) => { if (held || e.button > 0 || off(e)) return; moved = Math.abs(v) > 60; stop(); aim = null; v = 0; held = { id: e.pointerId, from: e.clientY, y, raw: y, last: e.clientY, t: e.timeStamp, on: moved }; });
    addEventListener('pointermove', (e) => { if (!held || e.pointerId !== held.id) return; const d = e.clientY - held.from; if (!held.on) { if (Math.abs(d) < 7) return; held.on = moved = true; held.from = e.clientY; held.last = e.clientY; held.t = e.timeStamp; return; }
      const dt = Math.max(1, e.timeStamp - held.t); v = 0.65 * ((held.last - e.clientY) / dt * 1000) + 0.35 * v; held.last = e.clientY; held.t = e.timeStamp; y = soft(held.y - (e.clientY - held.from)); draw(y); });
    const up = (e) => { if (!held || e.pointerId !== held.id) return; if (e.timeStamp - held.t > 90) v = 0; held = null; if (calm && y >= min && y <= max) v = 0; run(); };
    addEventListener('pointerup', up); addEventListener('pointercancel', up);
    all.addEventListener('dragstart', (e) => e.preventDefault());
    all.addEventListener('click', (e) => { if (moved && !off(e)) { e.stopPropagation(); e.preventDefault(); moved = false; } }, true);
    all.addEventListener('wheel', (e) => { if (off(e)) return; e.preventDefault(); aim = null; y += e.deltaY * (y < min || y > max ? 0.12 : 1); y = Math.max(min - reach() * 0.3, Math.min(max + reach() * 0.3, y)); v = 0; draw(y); run(); }, { passive: false });
    box.addEventListener('focusin', (e) => { box.scrollTop = 0; if (!held && e.target.matches(':focus-visible')) { const b = e.target.getBoundingClientRect(), r = box.getBoundingClientRect(); if (b.top < r.top + 60 || b.bottom > r.bottom - 20) { aim = Math.min(max, Math.max(min, y + b.top - r.top - r.height * 0.5)); run(); } } });
    return { range(a, b, p) { stop(); held = null; aim = null; v = 0; min = a; max = b; y = p; draw(y); }, glide(p) { aim = p; run(); } };
  })();
  const PITCH = 204, BEFORE = 5, EXTRA = 5;
  const curWorld = () => { const s = game.g(); for (let i = 0; i < HERE; i++) if (s.prog[i] < PATH) return i; return HERE - 1; };   // the first world that is not finished
  // straight onto the board: no old path page and no rolling cloth in between
  const startLevel = (w, lv) => { if (game.can(game.g(), w, lv)) page(() => { try { const s = game.g(); game.setState({ menu: null, event: null }); game.up({ ...game.leave(s), w, lv, go: null, turned: game.sides(s), open: game.opened(s) }); game.start(); } catch (e) { console.error(e); } show(null); }); };
  // the clipboard's Daily Puzzle button: straight onto today's board
  let straight = false;
  const daily = () => page(() => { gs.classList.remove('on', 'off'); try { const s = game.g(); game.setState({ menu: null, event: null }); game.up({ ...game.leave(s), go: null, turned: game.sides(s), open: game.opened(s) }); straight = true; game.openDaily(); } catch (e) { console.error(e); } show(null); });
  // the win card's button: back to the level page, where the finished level gets its paw and the next one unlocks.
  const oldNext = game.next.bind(game);
  game.next = () => page(() => {
    const s = game.g(); if (s.dp && !straight) return oldNext();
    if (s.dp) { straight = false; game.up({ ...game.leave(s), go: null, screen: 'map', turned: game.sides(s), open: game.opened(s) }); return show('map'); }   // from the clipboard, and back to the level page
    const w = s.w;
    if (s.lv === PATH - 1 && w < HERE - 1 && !s.open[w + 1]) game.up({ open: s.open.map((o, i) => o || i === w + 1) });       // the fiftieth level opens the next world
    game.up({ ...game.leave(s), go: null, screen: 'path', turned: game.sides(s), open: game.opened(game.g()) }); show('map');
  });
  let lastDone = [false, false, false];
  // What the page last showed. When a level was won since, the page opens as it was and the change plays once:
  // the number leaves, a paw is stamped in its place, the next lock shakes and opens, its circle turns coral and its number pops in.
  let before = null, playing = 0;
  const sound = (n, i = 0) => { try { Sound.play(n, i); } catch (e) { /* no sound */ } };
  function celebrate(won, next, glide, then) {
    const id = ++playing, steps = [], at = (ms, f) => steps.push([ms, f]), start = () => steps.forEach(([ms, f]) => setTimeout(() => { if (id === playing && shown === 'map') f(); }, ms)), EASE = 'cubic-bezier(.3,1.4,.5,1)';
    let t = 450;
    if (won) {
      const paw = won.querySelector('.pw'), num = won.querySelector('b'); paw.style.opacity = 0;
      at(t, () => { num.animate([{ scale: 1 }, { scale: 1.3, offset: 0.35 }, { scale: 0, opacity: 0 }], { duration: 300, easing: 'ease-in', fill: 'forwards' }).onfinish = () => num.remove(); });
      at(t + 300, () => { paw.style.opacity = ''; paw.animate([{ scale: 2.3, rotate: '-28deg', opacity: 0 }, { scale: 2, rotate: '-20deg', opacity: 1, offset: 0.25 }, { scale: 0.84, rotate: '3deg', offset: 0.55 }, { scale: 1.12, rotate: '0deg', offset: 0.78 }, { scale: 1, rotate: '0deg' }], { duration: 560, easing: 'ease-out' }); });
      at(t + 600, () => { won.animate([{ scale: 1 }, { scale: '1.12 .86' }, { scale: '.95 1.07' }, { scale: 1 }], { duration: 380, easing: 'ease-out' }); sound('drop'); try { navigator.vibrate && navigator.vibrate(12); } catch (e) { /* no haptics */ } });
      t += 1050;
    }
    if (!next) { if (then) at(t + 350, then); else at(t - 250, glide); return start; } const lock = next.querySelector('.lk2'), loop = lock.firstChild, num = next.querySelector('b'); num.style.opacity = 0;
    at(t - 250, glide);
    at(t + 150, () => { lock.animate([0, -13, 12, -10, 9, -5, 0].map((d) => ({ rotate: d + 'deg' })), { duration: 480 }); sound('tap'); });
    at(t + 650, () => { loop.animate([{ transform: 'none' }, { transform: 'translate(3%,-17%)', offset: 0.45 }, { transform: 'translate(1%,-15%) rotate(24deg)' }], { duration: 340, easing: EASE, fill: 'forwards' }); sound('coin'); next.classList.add('opening'); next.classList.remove('lock'); next.animate([{ scale: 1 }, { scale: 1.16 }, { scale: 0.96 }, { scale: 1 }], { duration: 520, easing: 'ease-out' }); });
    at(t + 1120, () => { lock.animate([{ translate: '0 0', opacity: 1 }, { translate: '6% -16%', offset: 0.25, opacity: 1 }, { translate: '34% 120%', rotate: '38deg', opacity: 0 }], { duration: 420, easing: 'ease-in', fill: 'forwards' }).onfinish = () => lock.remove(); });
    at(t + 1400, () => { num.style.opacity = ''; num.animate([{ scale: 0 }, { scale: 1.3, offset: 0.6 }, { scale: 1 }], { duration: 380, easing: 'ease-out' }); next.classList.add('here'); next.classList.remove('opening'); sound('good'); });
    return start;      // the clipboard may come first
  }
  // each world has its own colours and its own things lying round the path: (picture, left, top, width) on the mockup
  const AROUND = [[], [['birdhouse', 14, 272, 208], ['shroom', -6, 614, 204], ['teddy', -8, 880, 216], ['gnome', 454, 998, 206]], [['lolly', 16, 272, 208], ['cupcake', -6, 614, 208], ['gumball', -6, 874, 212], ['pie', 442, 1008, 224]],
    [['sunny', 14, 272, 212], ['can', -10, 628, 218], ['cactus', -8, 880, 214], ['beehive', 448, 1002, 212]], [['globe', 14, 272, 208], ['mitten', 0, 620, 196], ['penguin', -6, 882, 212], ['snowman', 450, 994, 212]], [['clock', 14, 272, 208], ['gramo', -8, 478, 208], ['robot', -6, 878, 212], ['lantern', 454, 998, 204]]];
  function dress(el, w) {
    if (!feltWorld(el, w)) return;
    $('mThings').innerHTML = AROUND[w].map(([n, x, y, z]) => `<img class="mp" src="img/c-${n}.webp" alt="" draggable="false" style="--l:${x / 6.72}%;--t:${y / 14.32}%;--w:${z / 6.72}%">`).join('');
    $('mBar').src = w ? art(`w-${W[w].k}-nav`) : 'img/m-bar.webp';
  }
  function buildMap() {
    if (Object.keys(game.settle(game.g())).length) game.up(game.settle(game.g()));
    // levels are numbered straight through, 1 to 300 (n counts from 0). After the last level of a world its paw is stamped on that
    // world's page first; then the page turns to the next world. Above level 300 waits one locked circle with a sign: coming soon.
    const s = game.mark(), next = curWorld(), left50 = !calm && before && before.w !== next && s.prog[before.w] > before.prog, w = left50 ? before.w : next, c = $('mContent'); badge(s); dress(mapS, w);
    const isDone = (n) => n < LAST && n % PATH < s.prog[Math.floor(n / PATH)];
    // Where the page can rest, in the mockup's units: level `lv` sits at Y(lv), and S is the top of the window. The current level rests
    // at 60% down. Pulled back, the oldest level stops at 72% down; pulled on, the fifth level ahead stops at 35%. Past that it stretches
    // like a rubber band, and ribbon (and circles) are drawn a whole window further both ways, so its ends are never seen.
    const cur = w * PATH + Math.min(s.prog[w], left50 ? PATH - 1 : PATH), sw = Math.min(innerWidth, innerHeight * 0.4693), u = sw / 672, V = $('mScroll').clientHeight / u, last = LAST;
    const lo = Math.max(0, cur - BEFORE), hi = Math.min(last, cur + EXTRA), Y = (lv) => -lv * PITCH;
    const home = Y(cur) - 0.6 * V, top = Math.min(home, Y(hi) - 0.35 * V), end = Math.max(home, Y(lo) - 0.72 * V), minS = 0, maxS = end - top, rest = (lv) => Math.min(maxS, Math.max(0, Y(lv) - 0.6 * V - top));
    const far = Math.ceil(0.75 * V / PITCH) + 1, from = Math.max(0, lo - far), shown = Array.from({ length: Math.min(last, hi + far) + 1 - from }, (_, i) => from + i);
    let h = `<div class="m-rib" style="top:calc(var(--u)*${-V});height:calc(var(--u)*${maxS + 3 * V})"></div><div class="m-line" style="top:calc(var(--u)*${-V});height:calc(var(--u)*${maxS + 3 * V})"></div>`;
    const was = before, moved = !calm && was && (left50 || (was.w === w && was.prog < s.prog[w])), wonLv = moved && !was.enter ? w * PATH + s.prog[w] - 1 : -1, newLv = moved && !left50 && cur < LAST ? cur : -1;
    before = left50 ? { w: next, prog: s.prog[next] - 1, enter: true } : { w, prog: s.prog[w] }; playing++;
    shown.forEach((lv) => {
      const fin = isDone(lv), play = !fin && lv === cur && lv < LAST, here = play, y = Y(lv) - top, big = lv > 98 ? ' class="n3"' : '';
      if (lv % PATH === 0 && lv < LAST) { const k = lv / PATH; h += `<div class="m-sign" style="top:calc(var(--u)*${y + PITCH / 2 + 2})"><b>${W[k].n}</b><i>Levels ${lv + 1}\u2013${lv + PATH}</i></div>`; }
      if (lv === LAST) h += `<div class="m-sign soon" style="top:calc(var(--u)*${y - 6})"><b>Coming soon!</b></div>`;
      const inner = lv === wonLv ? `<b class="old${lv > 98 ? ' n3' : ''}">${lv + 1}</b><img class="pw" src="img/m-paw.webp" alt="">` : lv === newLv ? `<span class="lk2"><img src="img/m-lock-loop.webp" alt=""><img src="img/m-lock-body.webp" alt=""></span><b${big}>${lv + 1}</b>` : fin ? '<img class="pw" src="img/m-paw.webp" alt="">' : play ? `<b${big}>${lv + 1}</b>` : '';
      h += `<button class="m-node${fin ? ' fin' : play ? '' : ' lock'}${lv === newLv ? ' lock nx' : here ? ' here' : ''}" type="button" data-lv="${lv}" aria-label="${lv === LAST ? 'More levels' : 'Level ' + (lv + 1)}${fin ? ', finished' : play ? '' : lv === LAST ? ', coming soon' : ', locked'}"${play ? '' : ' aria-disabled="true"'} style="top:calc(var(--u)*${y})">${inner}</button>`;
    });
    c.innerHTML = h;
    c.querySelectorAll('.m-node:not([aria-disabled])').forEach((b) => { b.onclick = () => startLevel(w, +b.dataset.lv % PATH); });
    c.querySelectorAll('.m-node[aria-disabled]').forEach((b) => { b.onclick = () => { try { navigator.vibrate && navigator.vibrate(8); } catch (e) {} b.classList.remove('gig'); void b.offsetWidth; b.classList.add('gig'); }; });
    const node = (lv) => c.querySelector(`[data-lv="${lv}"]`), at = wonLv >= 0 ? wonLv : cur;
    ribbon.range(minS * u, maxS * u, rest(at) * u);
    const start = moved ? celebrate(node(wonLv), node(newLv), () => ribbon.glide(rest(cur) * u), left50 ? () => page(buildMap) : null) : null;
    // the secret-message level: a padlock with a countdown, the envelope once it opens
    const notes = s.notes || [], left = game.nextNote(s, w) < 0 ? null : game.noteLeft(s, w);
    const open = left === 0; $('mMsgs').style.display = open ? 'block' : 'none'; $('mLock').style.display = open ? 'none' : 'block';
    $('mCount').textContent = left ? String(left) : ''; $('mCount').style.display = left ? 'flex' : 'none';
    $('mLock').setAttribute('aria-label', left ? `Secret message opens in ${left} levels` : 'Secret messages');
    // the daily objectives: a felt check pops into each box as it is done 
    const was3 = goalsWere, now3 = game.today(s), news = was3 && ['daily', 'lv', 'early'].some((k) => (was3.n === now3.n ? was3[k] : 0) != now3[k]); goalsWere = now3;
    if (news) sheet(was3.n === now3.n ? was3 : { ...now3, daily: false, lv: 0, early: false }, () => { ticks(); if (start) start(); }); else { ticks(); if (start) start(); }
  }
  let goalsWere = null; // the clipboard as it was last seen: after a win that moved a goal it comes up by itself, before the next level opens
  function ticks() {
    const now = goals().map((g) => g.done), n = game.ready(game.g()).length, b = $('mGoals'); let e = b.querySelector('.gn');
    if (!n) { if (e) e.remove(); } else { if (!e) { e = document.createElement('em'); e.className = 'gn'; b.appendChild(e); } e.textContent = n; } b.setAttribute('aria-label', n ? `Goals, ${n} to claim` : 'Goals');
    document.querySelectorAll('#mGoals .ck').forEach((el, i) => { const was = lastDone[i]; el.classList.toggle('on', now[i]); if (now[i] && !was) { el.classList.remove('pop'); void el.offsetWidth; el.classList.add('pop'); } });
    lastDone = now;
  }
  $('mEvent').onclick = to('map'); $('mMsgs').onclick = to('back'); $('mStore').onclick = to('map', () => game.setState({ store: 'open' })); $('mAwards').onclick = () => awards();
  $('mGear').onclick = to('map', () => game.setState({ menu: 'open' }));
  $('mDaily').onclick = () => calendar(); $('mGoals').onclick = () => sheet();
  // today's goals: the same felt card as the tutorials, up from the bottom edge, with a check in place of each finished number
  const art = (n) => (window.FELT_ART && window.FELT_ART[n]) || `img/p-${n}.webp`;
  function goals(g = game.today(game.g())) {
    const now = g === game.today(game.g()) || g.n === undefined, ready = game.ready(game.g());
    return [[g.daily || (now && game.g().sday === g.n), 'Solve the daily puzzle', '1 hint', 'i-bulb'], [g.lv > 2, 'Finish 3 levels', '1 check', 'i-check'], [g.early, 'Solve a bonus word early', '1 hint', 'i-bulb']]
      .map(([done, t, prize, pic], i) => ({ done, t: done ? t : `${t} to earn ${prize.replace(' ', '\u00a0')}`, prize, pic, claim: done && ready.includes(i), far: i === 1 && !done ? `${g.lv} / 3` : '' }));
  }
  const gs = document.createElement('div'); gs.className = 'tut'; gs.setAttribute('role', 'dialog'); gs.setAttribute('aria-modal', 'true'); gs.setAttribute('aria-label', 'Today’s goals'); $('fMap').appendChild(gs);
  // `was` is the clipboard before a win: the card comes up showing that, then the tick is stamped and the Claim button pops in. `then` runs once it is put away
  let after = null;
  function sheet(was, then) {
    const play = !was && !goals()[0].done; let seen = goals(was || undefined), timer = 0; after = then || null;
    const row = (g, i, old) => `<li class="${g.done && old && !old.done ? 'hit' : ''}"><i class="gi"><img src="${art('tu-n' + (i + 1))}" alt=""${g.done && !(old && !old.done) ? ' hidden' : ''}>${g.done ? '<img class="gk" src="img/m-chk.webp" alt="Done">' : ''}</i><span>${g.t}</span>${g.claim ? `<button class="gc${old && !old.claim ? ' in' : ''}" type="button" data-i="${i}" aria-label="Claim ${g.prize}" style="background-image:url(${art('cal-claim')})"><b>Claim</b><img src="${art(g.pic)}" alt=""></button>` : g.done ? `<em class="gd${old && old.claim ? ' in' : ''}">+1<img src="${art(g.pic)}" alt="${g.prize}"></em>` : g.far ? `<em class="gf${old && old.far !== g.far ? ' in' : ''}">${g.far}</em>` : ''}</li>`;
    gs.innerHTML = `<div class="tc"><img class="tk" src="${art('tu-cat')}" alt=""><img class="tt" src="${art('tu-tag')}" alt="Purl"><h2>Today’s goals</h2><ol>${seen.map((g, i) => row(g, i)).join('')}</ol><button class="t-go" type="button">${play ? 'Daily Puzzle' : 'Keep playing'}</button></div>`;
    const list = gs.querySelector('ol'), turn = () => { const old = seen; seen = goals(); list.innerHTML = seen.map((g, i) => row(g, i, old[i])).join(''); return seen.some((g, i) => g.done && !old[i].done); };
    const shut = (next) => { if (gs.classList.contains('off')) return; clearTimeout(timer); gs.classList.add('off'); setTimeout(() => { gs.classList.remove('on', 'off'); const f = after; after = null; if (next) next(); else if (f) f(); else ticks(); }, 250); };
    gs.onclick = (e) => { if (e.target === gs) return shut(); const c = e.target.closest('.gc'); if (c && game.claimGoal(+c.dataset.i)) { buzz(12); turn(); } };
    gs.querySelector('.t-go').onclick = () => play ? shut(daily) : shut(); gs.classList.add('on');
    if (was) timer = setTimeout(() => { const hit = turn(); sound(hit ? 'good' : 'tap'); buzz(hit ? 18 : 8); }, calm ? 300 : 1150);
  }
  const buzz = (n) => { try { navigator.vibrate && navigator.vibrate(n); } catch (e) { /* no haptics */ } };
  // the calendar: two felt cards up from the bottom edge, the days in a row above and the daily bonus below (Kelly's mockup, 781 wide).
  // Pull them down anywhere, or tap the background, to put them away.
  const cs = document.createElement('div'); cs.className = 'cal'; cs.setAttribute('role', 'dialog'); cs.setAttribute('aria-modal', 'true'); cs.setAttribute('aria-label', 'Daily calendar'); $('fMap').appendChild(cs);
  const cat = document.createElement('div'); cat.className = 'cc'; cs.appendChild(cat);
  let say2 = false, dragged = false;
  const ICON = { get button() { return art('coin'); }, get hint() { return art('i-bulb'); }, get check() { return art('i-check'); } }, back = (n) => `background-image:url(${art(n)})`;
  function cards() {
    const s = game.g(), dn = dayNo(), mon = dn - dayWorld(dn), run = s.sday >= dn - 1 || (s.sday === dn - 2 && s.spare) ? s.streak : 0, aim = GIFTS.find(([d, c]) => d > run && !s.owned.includes(c));
    const kept = (d) => s.saved.includes(d) || (d === dn - 1 && s.sday === dn - 2 && s.spare > 0 && s.streak > 0);
    const text = say2 ? (s.spare ? 'Saves a missed day' : 'Back on day ' + (Math.floor(run / 7) * 7 + 7)) : run === 1 ? 'day in a row' : 'days in a row';
    const week = [...'MTWTFSS'].map((l, i) => { const d = mon + i, ok = s.solved.includes(d), now = d === dn;
      return `<div class="cd${now ? ' now' : ''}" role="img" aria-label="${['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'][i]}${ok ? ', solved' : kept(d) ? ', saved by spare yarn' : now ? ', today' : ''}" style="--x:${[97, 197.5, 297, 397, 497, 597, 695][i]};${back(now ? 'cal-today' : ok ? 't-coral' : 'cal-day')}">${l}${ok ? `<img src="${ICON.check}" alt="">` : kept(d) ? `<img src="${art('cal-ball')}" alt="">` : ''}</div>`; }).join('');
    const X = [126, 307, 487.5, 668, 126, 307, 577.5], days = DAYS.map(([ic, t], i) => { const got = i + 1 < s.day || (i + 1 === s.day && s.claimed), now = i + 1 === s.day;
      return `<div data-d="${i + 1}" class="cb${now && !got ? ' now' : ''}${i === 6 ? ' wide' : ''}${got ? ' got' : ''}" role="img" aria-label="Day ${i + 1}: ${ic === 'button' ? t + ' buttons' : t}${got ? ', claimed' : now ? ', today' : ''}" style="--x:${X[i]};--y:${i < 4 ? 948 : 1114.5};${back(now && !got ? (i === 6 ? 'cal-bgold' : 'cal-bnow') : i === 6 ? 'cal-bgift' : 'cal-bday')}">${i < 6 ? `<img class="ic" src="${ICON[ic]}" alt="">` : ''}<span>${t}</span>${got ? `<img class="ok" src="${ICON.check}" alt="">` : ''}</div>`; }).join('');
    cat.innerHTML = `<div class="cp" style="--y:127;${back('cal-card1')}"></div><div class="cp" style="--y:745;${back('cal-card1')}"></div><img class="ct" src="img/h-cat.webp" alt="">
      <div class="cr"><b>${run}</b><span>${text}</span></div><button class="cy${s.spare ? '' : ' none'}" type="button" aria-label="${s.spare ? 'Spare yarn: it saves one missed day' : 'No spare yarn. Seven days in a row brings a new one'}"><img src="${art('cal-ball')}" alt=""></button>
      ${aim ? `<span class="ca">Day ${aim[0]}</span><img class="cm${aim[0] === 3 ? '' : ' off'}" src="${aim[0] === 3 ? art('cal-mug') : A['c-' + COL[aim[1]][0]]}" alt="A gift on day ${aim[0]}">` : ''}
      ${week}<button class="go" type="button" style="${back('tu-btn')}">Carry on</button>
      <h2>Daily bonus</h2><p aria-live="polite">${s.claimed && game.gift ? game.gift : `Day ${s.day} of 7`}</p>${days}<button class="cl${s.claimed ? ' used' : ''}" type="button"${s.claimed ? ' aria-disabled="true"' : ''} style="${back('cal-claim')}">Claim</button>`;
    cat.querySelector('.cy').onclick = () => { if (dragged) return; say2 = !say2; cards(); };
    cat.querySelector('.go').onclick = () => { if (!dragged) away(); };
    cat.querySelector('.cl').onclick = () => { if (dragged) return; const b = cat.querySelector('.cl');
      if (game.g().claimed) { try { navigator.vibrate && navigator.vibrate([18, 30, 18]); } catch (e) { /* no haptics */ } b.animate([0, -7, 7, -6, 5, -3, 0].map((x) => ({ translate: x + 'px 0' })), { duration: 340 }); return; }
      game.claim(); cards(); const t = cat.querySelector(`[data-d="${game.g().day}"] .ok`); if (t && !calm) t.animate([{ scale: 0, rotate: '-25deg' }, { scale: 1.25, offset: 0.6 }, { scale: 1, rotate: '0deg' }], { duration: 420, easing: 'ease-out' }); };
  }
  let shutting = 0;
  function calendar() { clearTimeout(shutting); say2 = false; dragged = false; cards(); cat.style.transform = ''; cs.classList.remove('hold'); cs.style.display = 'block'; void cat.offsetWidth; cs.classList.add('on'); }
  function away() { cs.classList.remove('on', 'hold'); cat.style.transform = ''; clearTimeout(shutting); shutting = setTimeout(() => { cs.style.display = 'none'; }, calm ? 0 : 280); }
  let pull = null;
  // a card that came up from the bottom edge goes back down when it is pulled, or when the background is tapped. `may` can leave a touch to a list that scrolls
  function pulls(root, box, hide, may) {
    root.addEventListener('pointerdown', (e) => { if (!root.classList.contains('on') || pull) return; dragged = false; pull = { id: e.pointerId, y: e.clientY, d: 0, v: 0, last: e.clientY, t: e.timeStamp, at: e.target }; });
    root.addEventListener('pointermove', (e) => { if (!pull || e.pointerId !== pull.id) return; const d = e.clientY - pull.y;
      if (!dragged && Math.abs(d) < 8) return; if (!dragged) { if (may && !may(pull.at, d)) { pull = null; return; } dragged = true; root.classList.add('hold'); try { root.setPointerCapture(e.pointerId); } catch (x) { /* the finger has gone */ } }
      pull.v = (e.clientY - pull.last) / Math.max(1, e.timeStamp - pull.t); pull.last = e.clientY; pull.t = e.timeStamp; pull.d = d; box.style.transform = `translateY(${d > 0 ? d : d / 6}px)`; });
    const drop = (e) => { if (!pull || e.pointerId !== pull.id) return; const p = pull; pull = null; if (!dragged) return; root.classList.remove('hold'); if (e.type === 'pointerup' && (p.d > innerHeight * 0.14 || (p.d > 24 && p.v > 0.5))) hide(); else box.style.transform = ''; };
    root.addEventListener('pointerup', drop); root.addEventListener('pointercancel', drop);
    root.addEventListener('click', (e) => { if (!dragged && (e.target === root || e.target === box)) hide(); });
  }
  pulls(cs, cat, away);
  // the awards: a felt folder with three tabs, up from the bottom edge (Kelly's mockup, 756 wide). Trophies and medals pay a prize when claimed; rosettes carry their date
  const as = document.createElement('div'); as.className = 'cal aws'; as.setAttribute('role', 'dialog'); as.setAttribute('aria-modal', 'true'); as.setAttribute('aria-label', 'Awards'); $('fMap').appendChild(as);
  const box = document.createElement('div'); box.className = 'ac'; as.appendChild(box);
  const SHELVES = [['t', 'Trophies', 'i1'], ['m', 'Medals', 'i2'], ['r', 'Rosettes', 'i3']], PAY = { button: 'coin', hint: 'i-bulb', check: 'i-check', gift: 'cal-mug' };
  // trophies and medals: a whole medal (m1 to m9), or a felt circle and what stands on it (1 gold cup, 2 silver, 3 teal, 4 and 5 rosettes, 6 star medal)
  const LOOK = { 'first-stitch': '11', 'bonus-first': '34', 'rosette-collector': '45', 'rosette-royalty': '84', 'secret-keeper': '56', 'full-wall': '63', 'every-message': '51', 'woolly-hollow-done': '22', 'seven-worlds': '41', 'star-stitcher': '36', 'perfect-quilt': '21', 'three-days': '73', 'week-of-purl': '12', 'home-sweet-home': '25', decorator: '83', 'no-help-needed': '16', 'winter-week': '52', 'hundred-rosettes': 'm5', 'every-rosette': 'm9', 'perfect-world': 'm1', 'perfect-everything': 'm8', 'thirty-days': 'm7', 'hundred-dailies': 'm2', 'year-of-seasons': 'm6', 'button-jar': '86', 'big-spender': 'm4', 'full-house': '56', collector: 'm3', unaided: '26' };
  let shelf = 'r', order = {}, won = {}, leaving = 0;
  const onDay = (n) => new Date(n * 864e5).toLocaleDateString('en-US', { month: 'short', day: '2-digit', year: 'numeric', timeZone: 'UTC' });
  function foot(s, k, v, on) { // under each award: how far it is, its prize to claim, or the day it was won
    if (on === undefined) return `<div class="ab" role="img" aria-label="${v.toLocaleString('en-US')} of ${k.goal.toLocaleString('en-US')}"><i class="tr" style="${back('aw-track')}"></i><i class="go"><b style="width:${v ? Math.max(14, 100 * v / k.goal).toFixed(1) : 0}%;${back('aw-fill')}"></b></i><span${k.goal > 999 ? ' class="sm"' : ''}>${v.toLocaleString('en-US')} / ${k.goal.toLocaleString('en-US')}</span><img src="${art('aw-ball')}" alt=""></div>`;
    if (k.pay && !s.aw.paid.includes(k.id)) return `<button class="ap" type="button" data-id="${k.id}" style="${back('cal-claim')}" aria-label="Claim ${k.pay === 'gift' ? 'a gift' : k.v + ' ' + k.pay + (k.v > 1 ? 's' : '')} for ${k.n}"><span>Claim</span><img src="${k.pay === 'gift' ? A['c-' + COL[k.v][0]] : art(PAY[k.pay])}" alt="">${k.pay === 'gift' ? '' : `<span>${k.v}</span>`}</button>`;
    return `<div class="ad" style="${back('aw-date')}"><span>${on ? onDay(on) : 'Earned'}</span></div>`;
  }
  function badgeOf(p, no) { // her whole rosettes and medals are one picture; trophies are a circle, the cup on it, and a padlock until it is won
    const say = no ? 'Locked' : 'Won'; if (/^[rm]/.test(p)) return `<img class="ag" src="${art('aw-' + p + (no ? 'x' : ''))}" alt="${say}">`;
    const o = no ? { 1: 7, 2: 7, 3: 7, 4: 8, 5: 8, 6: 9 }[p[1]] : p[1];
    return `<div class="ag at3" role="img" aria-label="${say}"><img src="${art('aw-d' + (no ? 7 : p[0]))}" alt=""><img class="o${o}" src="${art('aw-c' + o)}" alt="">${no ? `<img class="lk" src="${art('aw-lock')}" alt="">` : p[1] < 4 ? `<img class="sp" src="${art('aw-spark')}" alt="">` : ''}</div>`;
  }
  function award(s, k) {
    const on = s.aw.on[k.id], v = Math.min(k.goal, game.count(s, k.m)), no = on === undefined, pic = LOOK[k.id] || k.id, d = won[k.id] ? 'You got ' + won[k.id] + '!' : k.d;
    return `<article class="aa${on === undefined ? '' : ' won'}" data-a="${k.id}" style="${back(no ? 'aw-cardx' : 'aw-card')}">${badgeOf(pic, no)}<h3><b>${k.n}</b></h3><p><b>${d.replace(/\d+-day/, '<span style="white-space:nowrap">$&</span>')}</b></p>${foot(s, k, v, on)}</article>`;
  }
  function folder(keep) {
    const s = game.g(), wait = game.waiting(s), list = (order[shelf] = order[shelf] || AWARDS.filter((k) => k.shelf === shelf).sort((a, b) => wait.includes(b) - wait.includes(a))), old = box.querySelector('.al'), y = keep && old ? old.scrollTop : 0;
    box.innerHTML = `<div class="ah" role="tablist">${SHELVES.map(([k, n, ic], i) => { const w = wait.filter((x) => x.shelf === k).length, on = k === shelf; return `<button class="at${on ? ' on' : ''}" type="button" role="tab" aria-selected="${on}" data-k="${k}" style="--i:${i};${back(on ? 'aw-tabon' : 'aw-tab')}"><img src="${art('aw-' + ic)}" alt=""><span>${n}</span>${w ? `<em aria-label="${w} to claim">${w}</em>` : ''}</button>`; }).join('')}</div>
      <div class="ai"></div><div class="al${list.length > 9 ? ' long' : ''}" role="tabpanel" aria-label="${SHELVES.find(([k]) => k === shelf)[1]}">${list.map((k) => award(s, k)).join('')}</div><div class="af" style="${back('aw-frame')}"></div>`;
    box.querySelector('.al').scrollTop = y; fit(); badge(s);
  }
  function fit() { // words that are too long for their card are set a little smaller; measured first, then set, so the page is laid out twice at most
    const all = [...box.querySelectorAll('.aa h3 b,.aa p b,.ad span')].map((el) => { const m = el.parentNode, two = m.tagName === 'P', w = m.clientWidth - (m.className === 'ad' ? parseFloat(getComputedStyle(m).paddingLeft) + parseFloat(getComputedStyle(m).paddingRight) : 0); return [el, Math.min(1, w / el.offsetWidth, two ? Math.sqrt(m.clientHeight / el.offsetHeight) : 1)]; });
    all.forEach(([el, k]) => { if (k < 1) el.style.fontSize = (Math.floor(k * 97) / 100) + 'em'; });
  }
  box.addEventListener('click', (e) => {
    if (dragged) return; const t = e.target.closest('.at'), c = e.target.closest('.ap');
    if (t && t.dataset.k !== shelf) { shelf = t.dataset.k; folder(); }
    if (c) { const id = c.dataset.id, got = game.prizeOf(id); if (!got) return; won[id] = got; folder(true); const el = box.querySelector(`[data-a="${id}"] .ag`); if (el && !calm) el.animate([{ scale: 1 }, { scale: 1.18, rotate: '-5deg', offset: 0.35 }, { scale: 0.96, rotate: '3deg', offset: 0.7 }, { scale: 1, rotate: '0deg' }], { duration: 480, easing: 'ease-out' }); }
  });
  // in a long list a finger scrolls; pulled down from its very top, the folder follows instead
  const inList = (t) => t.closest && t.closest('.al.long'); let ty = 0;
  box.addEventListener('touchstart', (e) => { ty = e.touches[0].clientY; }, { passive: true });
  box.addEventListener('touchmove', (e) => { const l = inList(e.target); if (l && l.scrollTop <= 0 && e.touches[0].clientY > ty && e.cancelable) e.preventDefault(); }, { passive: false });
  function awards() { clearTimeout(leaving); game.mark(); order = {}; won = {}; dragged = false; const w = game.waiting(game.g())[0]; shelf = w ? w.shelf : 'r'; as.style.display = 'block'; folder(); box.style.transform = ''; as.classList.remove('hold'); void box.offsetWidth; as.classList.add('on'); }
  function close() { as.classList.remove('on', 'hold'); box.style.transform = ''; clearTimeout(leaving); leaving = setTimeout(() => { as.style.display = 'none'; }, calm ? 0 : 280); }
  pulls(as, box, close, (t, d) => { const l = inList(t); return !l || (d > 0 && l.scrollTop <= 0); });
  let early = false; function ahead() { if (early) return; early = true; ['frame', 'tab', 'tabon', 'card', 'i1', 'i2', 'i3', 'date', 'fill', 'ball', 'track', 'cardx', 'lock', 'spark', ...[1, 2, 3, 4, 5, 6, 7, 8, 9].flatMap((i) => ['r' + i, 'r' + i + 'x', 'm' + i, 'm' + i + 'x', 'c' + i, ...(i < 9 ? ['d' + i] : [])])].forEach((n) => { const i = new Image(); i.src = art('aw-' + n); early = [].concat(early, i); }); } // its pictures are fetched before it is opened
  function badge(s) { setTimeout(ahead, 900); const n = game.waiting(s).length, b = $('mAwards'); let e = b.querySelector('em'); if (!n) { if (e) e.remove(); } else { if (!e) { e = document.createElement('em'); b.appendChild(e); } e.textContent = n; } b.setAttribute('aria-label', n ? `Awards, ${n} to claim` : 'Awards'); }
  // anything in the old game that still asks for its Daily page gets the level page with the two cards
  const up0 = game.up.bind(game); game.up = (x) => { if (x && x.screen === 'daily' && !shown) { return page(() => { up0({ ...x, screen: 'map' }); show('map'); if (after) { const f = after; after = () => { f(); calendar(); }; } else calendar(); }); } return up0(x); };
  // the loading screen: every launch, at least 1.8 s, one saying per launch (the first launch is "Untangling letters...")
  const SAYINGS = ['Untangling letters...', 'Winding the yarn...', 'Threading the needle...', 'Counting stitches...', 'Fluffing the felt...', 'Purl is stretching...', 'Sorting the buttons...', 'Hunting for the missing word...'];
  let n = 0; try { n = parseInt(localStorage.getItem('purl-launch-count') || '0', 10) || 0; localStorage.setItem('purl-launch-count', String(n + 1)); } catch (e) { /* private mode: always the first saying */ }
  const say = SAYINGS[((n % SAYINGS.length) + SAYINGS.length) % SAYINGS.length];
  if (say === SAYINGS[0]) { $('fSay').style.display = 'none'; $('fSayArt').style.display = 'block'; } else $('fSay').textContent = say;   // Kelly's yarn lettering for the first saying; the rest are live text
  // a small buzz under the finger on every button (phones that allow it)
  document.addEventListener('pointerdown', (e) => { if (e.target.closest && e.target.closest('button,[role=button]')) { try { navigator.vibrate && navigator.vibrate(8); } catch (x) { /* not supported */ } } }, true);
  let sized = 0; addEventListener('resize', () => { clearTimeout(sized); sized = setTimeout(() => { if (shown === 'map') buildMap(); }, 160); });
  show('load');
  // the loading screen always stays at least 2.5 s (the bar fills empty to full); then a short pause, then it fades and Play pops in with a splash
  setTimeout(() => {
    if (shown !== 'load') return;
    const sp = $('fSplash'), cols = ['#F08A3C', '#E8A838', '#E2604B', '#2E8F95', '#F6C453'];
    sp.innerHTML = '<i></i>' + Array.from({ length: 14 }, (_, k) => `<b style="--a:${Math.round(k * 360 / 14 + 8)}deg;--c:${cols[k % cols.length]}"></b>`).join('');
    shown = 'title'; title.style.display = 'block'; hub.style.display = 'none';
    load.classList.add('fadeout'); setTimeout(() => $('fPlay').classList.add('pop'), calm ? 0 : 380);
    setTimeout(() => { load.style.display = 'none'; load.classList.remove('fadeout'); }, 700);
  }, 2850);
})();
