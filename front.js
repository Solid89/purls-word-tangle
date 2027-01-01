// The front of the game, matching the Swift game: a title page, then a hub with two doors (Worlds and Secret Messages),
// and a red Home button on every other screen. It sits in front of the old game and only calls its own navigation.
(function () {
  const stage = document.getElementById('stage'); if (!stage || typeof game === 'undefined') return;
  const el = (h) => { const t = document.createElement('template'); t.innerHTML = h.trim(); return t.content.firstChild; };
  const front = el(`<div id="front" role="main">
    <section id="fLoad" class="fp fx" aria-label="Loading">
      <img class="fk" src="img/p-knit.webp" alt="" draggable="false">
      <div class="fs"><img class="pc l" style="--x:0.08;--y:0.325;--w:0.27;--r:-8deg" src="img/p-yarn-coral.webp" alt="" draggable="false"><img class="pc r" style="--x:0.06;--y:0.385;--w:0.27;--r:6deg" src="img/p-yarn-purple.webp" alt="" draggable="false"><img class="pc s" style="--x:0.86;--y:0.305;--w:0.19;--r:14deg" src="img/p-hooks.webp" alt="" draggable="false"><img class="pc l" style="--x:0.04;--y:0.585;--w:0.24;--r:0deg" src="img/p-yarn-teal.webp" alt="" draggable="false"><img class="pc r" style="--x:0.03;--y:0.555;--w:0.22;--r:-6deg" src="img/p-yarn-mustard.webp" alt="" draggable="false"><img class="pc l" style="--x:0.1;--y:0.045;--w:0.17;--r:12deg" src="img/p-yarn-coral.webp" alt="" draggable="false"><img class="pc r" style="--x:0.09;--y:0.055;--w:0.17;--r:0deg" src="img/p-flower.webp" alt="" draggable="false"><img class="pc l" style="--x:0.05;--y:0.735;--w:0.12;--r:0deg" src="img/p-strand-purple.webp" alt="" draggable="false"><img class="pc r" style="--x:0.02;--y:0.69;--w:0.3;--r:0deg" src="img/p-strand-coral.webp" alt="" draggable="false"><img class="pc l" style="--x:0.13;--y:0.925;--w:0.15;--r:-10deg" src="img/p-sprig-a.webp" alt="" draggable="false"><img class="pc l" style="--x:0.09;--y:0.965;--w:0.09;--r:-6deg" src="img/p-heart.webp" alt="" draggable="false"><img class="pc r" style="--x:0.16;--y:0.955;--w:0.3;--r:0deg" src="img/p-strand-coral.webp" alt="" draggable="false"><img class="pc s hh" style="--x:0.5;--y:0.155;--w:0.9;--r:0deg;--h:0.5233" src="img/p-cloud.webp" alt="" draggable="false"><img class="pc s" style="--x:0.5;--y:0.16;--w:0.7;--r:0deg" src="img/p-title.webp" alt="" draggable="false"><img class="pc s hh" style="--x:0.5;--y:0.485;--w:0.92;--r:0deg;--h:0.5704" src="img/p-rug.webp" alt="" draggable="false"><img class="pc s" style="--x:0.47;--y:0.375;--w:0.47;--r:0deg" src="img/p-purl.webp" alt="" draggable="false"><img class="pc s" style="--x:0.245;--y:0.555;--w:0.17;--r:-8deg" src="img/p-tile-w.webp" alt="" draggable="false"><img class="pc s" style="--x:0.415;--y:0.563;--w:0.17;--r:5deg" src="img/p-tile-o.webp" alt="" draggable="false"><img class="pc s" style="--x:0.585;--y:0.555;--w:0.17;--r:-5deg" src="img/p-tile-r.webp" alt="" draggable="false"><img class="pc s" style="--x:0.755;--y:0.563;--w:0.17;--r:8deg" src="img/p-tile-d.webp" alt="" draggable="false">
        <div class="f-ltxt" style="--y:.755">Loading...</div>
        <div class="f-bar2" style="--y:.8"><i id="fFill"></i><img id="fBall" src="img/p-yarn-coral.webp" alt="" draggable="false"></div>
        <div class="f-ltxt f-say" id="fSay" style="--y:.85"></div>
      </div>
    </section>
    <section id="fTitle" class="fp fx" aria-label="Purl's Word Tangle">
      <img class="fk" src="img/p-knit.webp" alt="" draggable="false">
      <div class="fs"><img class="pc l" style="--x:0.08;--y:0.325;--w:0.27;--r:-8deg" src="img/p-yarn-coral.webp" alt="" draggable="false"><img class="pc r" style="--x:0.06;--y:0.385;--w:0.27;--r:6deg" src="img/p-yarn-purple.webp" alt="" draggable="false"><img class="pc s" style="--x:0.86;--y:0.305;--w:0.19;--r:14deg" src="img/p-hooks.webp" alt="" draggable="false"><img class="pc l" style="--x:0.04;--y:0.585;--w:0.24;--r:0deg" src="img/p-yarn-teal.webp" alt="" draggable="false"><img class="pc r" style="--x:0.03;--y:0.555;--w:0.22;--r:-6deg" src="img/p-yarn-mustard.webp" alt="" draggable="false"><img class="pc l" style="--x:0.1;--y:0.045;--w:0.17;--r:12deg" src="img/p-yarn-coral.webp" alt="" draggable="false"><img class="pc r" style="--x:0.09;--y:0.055;--w:0.17;--r:0deg" src="img/p-flower.webp" alt="" draggable="false"><img class="pc l" style="--x:0.05;--y:0.735;--w:0.12;--r:0deg" src="img/p-strand-purple.webp" alt="" draggable="false"><img class="pc r" style="--x:0.02;--y:0.69;--w:0.3;--r:0deg" src="img/p-strand-coral.webp" alt="" draggable="false"><img class="pc l" style="--x:0.13;--y:0.925;--w:0.15;--r:-10deg" src="img/p-sprig-a.webp" alt="" draggable="false"><img class="pc l" style="--x:0.09;--y:0.965;--w:0.09;--r:-6deg" src="img/p-heart.webp" alt="" draggable="false"><img class="pc r" style="--x:0.16;--y:0.955;--w:0.3;--r:0deg" src="img/p-strand-coral.webp" alt="" draggable="false"><img class="pc s hh" style="--x:0.5;--y:0.155;--w:0.9;--r:0deg;--h:0.5233" src="img/p-cloud.webp" alt="" draggable="false"><img class="pc s" style="--x:0.5;--y:0.16;--w:0.7;--r:0deg" src="img/p-title.webp" alt="" draggable="false"><img class="pc s hh" style="--x:0.5;--y:0.485;--w:0.92;--r:0deg;--h:0.5704" src="img/p-rug.webp" alt="" draggable="false"><img class="pc s" style="--x:0.47;--y:0.375;--w:0.47;--r:0deg" src="img/p-purl.webp" alt="" draggable="false"><img class="pc s" style="--x:0.245;--y:0.555;--w:0.17;--r:-8deg" src="img/p-tile-w.webp" alt="" draggable="false"><img class="pc s" style="--x:0.415;--y:0.563;--w:0.17;--r:5deg" src="img/p-tile-o.webp" alt="" draggable="false"><img class="pc s" style="--x:0.585;--y:0.555;--w:0.17;--r:-5deg" src="img/p-tile-r.webp" alt="" draggable="false"><img class="pc s" style="--x:0.755;--y:0.563;--w:0.17;--r:8deg" src="img/p-tile-d.webp" alt="" draggable="false">
        <button id="fPlay" class="f-play2" type="button" aria-label="Play"><img src="img/p-play-patch.webp" alt="" draggable="false"><img class="pw" src="img/p-play-word.webp" alt="" draggable="false"></button>
      </div>
    </section>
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
  $('fSay').textContent = SAYINGS[((n % SAYINGS.length) + SAYINGS.length) % SAYINGS.length];
  show('load');
  setTimeout(() => { if (shown === 'load') show('title'); }, 1800);
})();
