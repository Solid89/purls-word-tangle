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
    <section id="fHub" class="fp">
      <button id="fGear" class="f-round f-gear" type="button" aria-label="Settings"><img src="img/f-gear.webp" alt="" draggable="false"></button>
      <div class="f-plaque"><h1>Purl's Word Tangle</h1></div>
      <div class="f-doors">
        <button id="fWorlds" class="f-door" type="button"><img src="img/f-door-w.webp" alt="" draggable="false"><b>Worlds</b><small>Join the yarn, find the word</small></button>
        <button id="fMsgs" class="f-door" type="button"><img src="img/f-door-m.webp" alt="" draggable="false"><b>Secret Messages</b><small>Crack the icon key</small></button>
      </div>
      <img class="f-hubpurl" src="img/f-purl.webp" alt="" draggable="false">
      <div class="f-bar">
        <button id="fMap" type="button"><img src="img/f-pin.webp" alt=""><span>Map</span></button>
        <button id="fHome" type="button"><img src="img/f-home.webp" alt=""><span>Home</span></button>
        <button id="fDaily" type="button"><img src="img/f-cal.webp" alt=""><span>Daily</span></button>
      </div>
    </section>
  </div>`);
  const home = el(`<button id="fRed" class="f-round" type="button" aria-label="Home"><img src="img/f-home.webp" alt="" draggable="false"></button>`);
  document.body.appendChild(front); stage.appendChild(home);   // the front fills the whole window; the red Home button stays inside the game
  const $ = (id) => document.getElementById(id), title = $('fTitle'), hub = $('fHub'), load = $('fLoad');
  let shown = 'load';
  const show = (w) => { shown = w; front.style.display = w ? 'block' : 'none'; title.style.display = w === 'title' ? 'block' : 'none'; load.style.display = w === 'load' ? 'block' : 'none'; hub.style.display = w === 'hub' ? 'flex' : 'none'; home.style.display = 'none'; sync(); };
  const sync = () => { try { home.style.display = !shown && ['map', 'path', 'play', 'back', 'note', 'home', 'daily', 'end'].includes(game.g().screen) ? 'flex' : 'none'; } catch (e) { /* the game is still starting */ } };
  setInterval(sync, 300);
  const to = (screen, after) => () => { try { const s = game.g(); game.setState({ menu: null, event: null }); game.up({ ...game.leave(s), screen, turned: game.sides(s), go: null, open: game.opened(s) }); if (after) after(); } catch (e) { console.error(e); } show(null); };
  $('fPlay').onclick = () => show('hub');
  $('fWorlds').onclick = to('map'); $('fMap').onclick = to('map');
  $('fMsgs').onclick = to('back');
  $('fHome').onclick = to('home'); $('fDaily').onclick = to('daily');
  $('fGear').onclick = to('map', () => game.setState({ menu: 'open' }));
  home.onclick = () => show('hub');
  // the loading screen: every launch, at least 1.8 s, one saying per launch (the first launch is "Untangling letters...")
  const SAYINGS = ['Untangling letters...', 'Winding the yarn...', 'Threading the needle...', 'Counting stitches...', 'Fluffing the felt...', 'Purl is stretching...', 'Sorting the buttons...', 'Hunting for the missing word...'];
  let n = 0; try { n = parseInt(localStorage.getItem('purl-launch-count') || '0', 10) || 0; localStorage.setItem('purl-launch-count', String(n + 1)); } catch (e) { /* private mode: always the first saying */ }
  const say = SAYINGS[((n % SAYINGS.length) + SAYINGS.length) % SAYINGS.length];
  if (say === SAYINGS[0]) { $('fSay').style.display = 'none'; $('fSayArt').style.display = 'block'; } else $('fSay').textContent = say;   // Kelly's yarn lettering for the first saying; the rest are live text
  // a small buzz under the finger on every button (phones that allow it)
  document.addEventListener('pointerdown', (e) => { if (e.target.closest && e.target.closest('button,[role=button]')) { try { navigator.vibrate && navigator.vibrate(8); } catch (x) { /* not supported */ } } }, true);
  show('load');
  // the loading screen always stays at least 2.5 s (the bar fills empty to full); then a short pause, then it fades and Play pops in with a splash
  setTimeout(() => {
    if (shown !== 'load') return;
    const sp = $('fSplash'), cols = ['#F08A3C', '#E8A838', '#E2604B', '#2E8F95', '#F6C453'];
    sp.innerHTML = '<i></i>' + Array.from({ length: 14 }, (_, k) => `<b style="--a:${Math.round(k * 360 / 14 + 8)}deg;--c:${cols[k % cols.length]}"></b>`).join('');
    shown = 'title'; title.style.display = 'block'; hub.style.display = 'none';
    $('fPlay').classList.add('pop'); load.classList.add('fadeout');
    setTimeout(() => { load.style.display = 'none'; load.classList.remove('fadeout'); }, 520);
  }, 2850);
})();
