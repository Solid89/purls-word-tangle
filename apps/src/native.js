// What the phone apps add around the game: progress in the phone's own storage, the back button, and the opening picture.
import { Capacitor, registerPlugin } from '@capacitor/core';
import { App } from '@capacitor/app';
import { Preferences } from '@capacitor/preferences';
import { SplashScreen } from '@capacitor/splash-screen';

const KEYS = ['purl-save-1', 'purl-sound-1', 'purl-tune-1'], wait = (ms) => new Promise((r) => setTimeout(r, ms));

// The game keeps its progress in the web view, which a phone short of space may empty. Every save is also written to the
// phone's own storage, and that copy is put back before the game starts.
async function restore() {
  for (const key of KEYS) {
    const { value } = await Preferences.get({ key });
    if (value !== null) localStorage.setItem(key, value);
    else if (localStorage.getItem(key) !== null) await Preferences.set({ key, value: localStorage.getItem(key) });
  }
}
let line = Promise.resolve(); // one write after another, so an older save can never land on top of a newer one
function mirror() {
  const set = Storage.prototype.setItem;
  Storage.prototype.setItem = function (key, value) {
    set.call(this, key, value);
    if (this === localStorage && KEYS.includes(key)) line = line.then(() => Preferences.set({ key, value: String(value) })).catch(() => {});
  };
}
const load = (src) => new Promise((yes, no) => { const s = document.createElement('script'); s.src = src; s.onload = yes; s.onerror = no; document.body.appendChild(s); });

// Android's back button: close what is open, else back to the level page; from there it leaves the game.
function back() {
  const game = window.game; if (!game || game.moving) return;
  const s = game.g(), t = game.state, v = game.renderVals();
  if (t.shop) return game.setState({ shop: null });
  if (t.store) return game.setState({ store: null });
  if (t.menu || t.event) return game.setState({ menu: null, event: null });
  if (s.screen === 'end') return v.goTake();
  const red = document.getElementById('fRed'); // on every screen but the level page the red Home button is there, and does the same
  if (red && red.style.display !== 'none') red.click(); else App.minimizeApp();
}

async function start() {
  await Promise.race([restore().catch(() => {}), wait(2500)]); mirror();
  for (const part of ['game.js', 'front.js', 'felt.js']) await load(part);
  [60, 300, 1000].forEach((ms) => setTimeout(() => dispatchEvent(new Event('resize')), ms)); // the phone may tell its safe edges a little late
  App.addListener('backButton', back);
  // Purl stays up until the first screen's letters and pictures are ready to show
  const pics = [...document.images].map((i) => i.decode().catch(() => {}));
  await Promise.race([Promise.all([document.fonts.ready, ...pics]), wait(6000)]); await wait(150);
  if (Capacitor.getPlatform() === 'android') registerPlugin('Opening').done(); else SplashScreen.hide();
}
start();
