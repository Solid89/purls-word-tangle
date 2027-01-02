// Makes the apps' copy of the game (www) from the web version in the folder above, so all of them are always the same game.
import { cpSync, rmSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { buildSync } from 'esbuild';
const from = new URL('../', import.meta.url).pathname, to = new URL('./www/', import.meta.url).pathname;
rmSync(to, { recursive: true, force: true }); mkdirSync(to);
for (const f of ['img', 'audio', 'baloo.woff2', 'front.js', 'felt.js']) cpSync(from + f, to + f, { recursive: true });
const swap = (text, a, b) => { if (text.split(a).length !== 2) throw new Error('expected exactly once: ' + a); return text.replace(a, () => b); };
let game = readFileSync(from + 'game.js', 'utf8'), page = readFileSync(from + 'index.html', 'utf8');
game = swap(game, "if ('serviceWorker' in navigator) navigator.serviceWorker.register('sw.js').catch(() => {});", ''); // the app already holds every file
page = swap(page, '<link rel="manifest" href="manifest.webmanifest">\n', ''); page = swap(page, '<link rel="icon" href="icons/icon-192.png">\n', ''); page = swap(page, '<link rel="apple-touch-icon" href="icons/apple-touch-icon.png">\n', '');
page = swap(page, 'padding:env(safe-area-inset-top,0px) 0 env(safe-area-inset-bottom,0px)', 'padding:var(--safe-area-inset-top,env(safe-area-inset-top,0px)) 0 var(--safe-area-inset-bottom,env(safe-area-inset-bottom,0px))');
page = swap(page, '<script src="game.js"></script>\n<script src="front.js"></script>\n<script src="felt.js"></script>', '<script src="native.js"></script>'); // native.js loads the three in turn, once the save is back
writeFileSync(to + 'game.js', game + '\nwindow.game = game;\n'); writeFileSync(to + 'index.html', page);
buildSync({ entryPoints: [new URL('./src/native.js', import.meta.url).pathname], outfile: to + 'native.js', bundle: true, minify: true, target: ['safari15', 'chrome100'] });
console.log('www is ready');
