// The front of the game, matching the Swift game: a title page, then a hub with two doors (Worlds and Secret Messages),
// and a red Home button on every other screen. It sits in front of the old game and only calls its own navigation.
(function () {
  const stage = document.getElementById('stage'); if (!stage || typeof game === 'undefined') return;
  const el = (h) => { const t = document.createElement('template'); t.innerHTML = h.trim(); return t.content.firstChild; };
  const front = el(`<div id="front" role="main">
    <section id="fTitle" class="fp">
      <img class="f-spark" src="img/f-spark.webp" alt="" draggable="false">
      <div class="f-cloud"><img src="img/f-cloud.webp" alt="" draggable="false"><h1>Purl's Word Tangle</h1></div>
      <img class="f-purl" src="img/f-purl.webp" alt="" draggable="false">
      <button id="fPlay" class="f-play" type="button" aria-label="Play"><img src="img/f-play.webp" alt="" draggable="false"></button>
      <img class="f-yp" src="img/f-yarnp.webp" alt="" draggable="false"><img class="f-yt" src="img/f-yarnt.webp" alt="" draggable="false">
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
  stage.appendChild(front); stage.appendChild(home);
  const $ = (id) => document.getElementById(id), title = $('fTitle'), hub = $('fHub');
  let shown = 'title';
  const show = (w) => { shown = w; front.style.display = w ? 'block' : 'none'; title.style.display = w === 'title' ? 'flex' : 'none'; hub.style.display = w === 'hub' ? 'flex' : 'none'; home.style.display = 'none'; sync(); };
  const sync = () => { try { home.style.display = !shown && ['map', 'path', 'play', 'back', 'note', 'home', 'daily', 'end'].includes(game.g().screen) ? 'flex' : 'none'; } catch (e) { /* the game is still starting */ } };
  setInterval(sync, 300);
  const to = (screen, after) => () => { try { const s = game.g(); game.setState({ menu: null, event: null }); game.up({ ...game.leave(s), screen, turned: game.sides(s), go: null, open: game.opened(s) }); if (after) after(); } catch (e) { console.error(e); } show(null); };
  $('fPlay').onclick = () => show('hub');
  $('fWorlds').onclick = to('map'); $('fMap').onclick = to('map');
  $('fMsgs').onclick = to('back');
  $('fHome').onclick = to('home'); $('fDaily').onclick = to('daily');
  $('fGear').onclick = to('map', () => game.setState({ menu: 'open' }));
  home.onclick = () => show('hub');
  show('title');
})();
