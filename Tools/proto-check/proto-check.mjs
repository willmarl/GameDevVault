#!/usr/bin/env node
// proto-check: a headless browser check for one-file HTML game prototypes.
//
//   node proto-check.mjs <prototype.html> [steps.json] [options]
//
// Opens the page in headless Chromium (real frame rate, unlike a hidden browser pane), collects
// page errors, console errors and failed requests, runs the optional steps (eval, assert, key,
// mouse, click, wait, screenshot, viewport), prints a short JSON report on stdout and exits
// non-zero if anything failed. Progress lines go to stderr. See README.md for the step format.

import { chromium } from 'playwright-core';
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';
import http from 'node:http';
import { pathToFileURL } from 'node:url';

const USAGE = `Usage: node proto-check.mjs <prototype.html> [steps.json] [options]

Options:
  --out <dir>              where screenshots and report.json go
                           (default: <temp>/proto-check/<Game>)
  --serve / --no-serve     load over a local http server instead of file://
                           (default: auto, on when the page loads module scripts or workers)
  --root <dir>             folder the server serves (default: the page's folder)
  --viewport <v>           desktop | mobile | landscape | <w>x<h> (default: desktop)
  --browser <b>            chromium | chrome | msedge | <path to a browser exe>
                           (default: try chromium, then chrome, then msedge)
  --timeout <ms>           default timeout for waits, asserts and clicks (default: 10000)
  --settle <ms>            run the page this long after it is ready, before the steps (default: 1000)
  --allow-console-errors   console errors and failed requests are reported but do not fail the run
  --keep-going             run every step even after one fails
  --headed                 show the browser window (for debugging a steps file)
  --quiet                  no progress lines on stderr
  -h, --help               this text

Exit code: 0 green, 1 the check failed, 2 bad arguments or no browser.`;

const VIEWPORTS = { desktop: [1280, 800], mobile: [375, 812], landscape: [812, 375] };
const STEP_TYPES = ['eval', 'assert', 'key', 'mouse', 'click', 'wait', 'screenshot', 'viewport'];
const MAX_ERRORS = 20;

// ---------------------------------------------------------------- arguments
function parseArgs(argv) {
  const o = { pos: [], serve: 'auto', viewport: 'desktop', timeout: 10000, settle: 1000 };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i], next = () => { if (i + 1 >= argv.length) die(`${a} needs a value`); return argv[++i]; };
    if (a === '-h' || a === '--help') { console.log(USAGE); process.exit(0); }
    else if (a === '--out') o.out = next();
    else if (a === '--serve') o.serve = true;
    else if (a === '--no-serve') o.serve = false;
    else if (a === '--root') o.root = next();
    else if (a === '--viewport') o.viewport = next();
    else if (a === '--browser') o.browser = next();
    else if (a === '--timeout') o.timeout = num(next(), a);
    else if (a === '--settle') o.settle = num(next(), a);
    else if (a === '--allow-console-errors') o.allowConsole = true;
    else if (a === '--keep-going') o.keepGoing = true;
    else if (a === '--headed') o.headed = true;
    else if (a === '--quiet') o.quiet = true;
    else if (a.startsWith('--')) die(`unknown option ${a}`);
    else o.pos.push(a);
  }
  if (o.pos.length < 1 || o.pos.length > 2) die('give the prototype .html file and, optionally, a steps .json file');
  return o;
}
function num(v, name) { const n = Number(v); if (!Number.isFinite(n) || n < 0) die(`${name} wants a number of ms`); return n; }
function die(msg) { console.error(`proto-check: ${msg}\n\n${USAGE}`); process.exit(2); }

// ---------------------------------------------------------------- helpers
const sleep = ms => new Promise(r => setTimeout(r, ms));
const clip = (s, n = 300) => (s.length > n ? s.slice(0, n) + '...' : s);
function short(v) { // a value small enough for the printed report
  if (v === undefined) return null;
  let s; try { s = JSON.stringify(v); } catch { return String(v); }
  if (s === undefined) return null;
  return s.length > 400 ? clip(s, 400) : v;
}
function viewportSize(v) {
  if (Array.isArray(v) && v.length === 2) return { width: +v[0], height: +v[1] };
  if (VIEWPORTS[v]) return { width: VIEWPORTS[v][0], height: VIEWPORTS[v][1] };
  const m = /^(\d+)x(\d+)$/i.exec(String(v));
  if (m) return { width: +m[1], height: +m[2] };
  throw new Error(`unknown viewport "${v}" (desktop, mobile, landscape, <w>x<h> or [w, h])`);
}
function gameName(file) { // .../<Game>/prototype/index.html -> <Game>; otherwise the file's own name
  const dir = path.dirname(file), base = path.basename(file, path.extname(file));
  if (path.basename(dir).toLowerCase() === 'prototype') return path.basename(path.dirname(dir)) + (base === 'index' ? '' : '-' + base);
  return base === 'index' ? path.basename(dir) : base;
}
const safeName = s => String(s).replace(/[^\w.-]+/g, '-').replace(/^-+|-+$/g, '').slice(0, 60) || 'shot';

// Counts repeated messages instead of storing each one (a game loop can throw 60 times a second).
class ErrorList {
  constructor() { this.map = new Map(); }
  add(msg) { msg = clip(String(msg)); this.map.set(msg, (this.map.get(msg) || 0) + 1); }
  get size() { return this.map.size; }
  list() { return [...this.map].slice(0, MAX_ERRORS).map(([m, n]) => (n > 1 ? `${m} (x${n})` : m)); }
}

// ---------------------------------------------------------------- local server (for module scripts)
const TYPES = { '.html': 'text/html', '.htm': 'text/html', '.js': 'text/javascript', '.mjs': 'text/javascript',
  '.css': 'text/css', '.json': 'application/json', '.png': 'image/png', '.jpg': 'image/jpeg', '.jpeg': 'image/jpeg',
  '.gif': 'image/gif', '.svg': 'image/svg+xml', '.webp': 'image/webp', '.wav': 'audio/wav', '.mp3': 'audio/mpeg',
  '.ogg': 'audio/ogg', '.glb': 'model/gltf-binary', '.gltf': 'model/gltf+json', '.wasm': 'application/wasm', '.txt': 'text/plain' };
function startServer(root) {
  root = path.resolve(root);
  const srv = http.createServer((req, res) => {
    let p; try { p = decodeURIComponent(new URL(req.url, 'http://localhost').pathname); } catch { p = '/'; }
    if (p === '/favicon.ico') { res.writeHead(204); return res.end(); }
    const f = path.resolve(root, '.' + p);
    if (f !== root && !f.startsWith(root + path.sep)) { res.writeHead(403); return res.end(); }
    fs.readFile(f, (err, buf) => {
      if (err) { res.writeHead(404, { 'content-type': 'text/plain' }); return res.end('not found'); }
      res.writeHead(200, { 'content-type': TYPES[path.extname(f).toLowerCase()] || 'application/octet-stream', 'cache-control': 'no-store' });
      res.end(buf);
    });
  });
  return new Promise((resolve, reject) => { srv.once('error', reject); srv.listen(0, '127.0.0.1', () => resolve(srv)); });
}
function needsServer(html) { // file:// can't load module scripts, workers or fetch() from the page's folder
  return /<script[^>]*type\s*=\s*["']module["']/i.test(html) || /new\s+(Shared)?Worker\s*\(/.test(html) || /\bfetch\s*\(\s*["'`](?!https?:|data:)/.test(html);
}

// ---------------------------------------------------------------- browser
async function launchBrowser(o) {
  const pref = o.browser || process.env.PROTO_CHECK_BROWSER;
  const tries = pref ? [pref] : ['chromium', 'chrome', 'msedge'];
  const fails = [];
  for (const b of tries) {
    const opt = { headless: !o.headed };
    if (b === 'chrome' || b === 'msedge') opt.channel = b;
    else if (b !== 'chromium') opt.executablePath = b;
    try { return { browser: await chromium.launch(opt), name: b === 'chromium' ? 'playwright chromium' : b === 'chrome' || b === 'msedge' ? b : 'custom' }; }
    catch (e) { fails.push(`${b}: ${String(e.message).split('\n').find(l => l.trim()) || e}`); }
  }
  console.error('proto-check: no browser could start.\n  ' + fails.join('\n  ') +
    '\nInstall one: `npx playwright-core install chromium` (about 150 MB) in this folder, or Google Chrome or Microsoft Edge.');
  process.exit(2);
}

// ---------------------------------------------------------------- steps
function stepType(st) {
  if (typeof st !== 'object' || st === null || Array.isArray(st)) throw new Error('a step must be an object');
  const t = STEP_TYPES.filter(k => k in st);
  if (t.length > 1) throw new Error(`a step has one action, this one has ${t.join(' and ')}`);
  if (t.length === 1) return t[0];
  if ('//' in st || 'note' in st) return 'note';
  throw new Error(`unknown step ${JSON.stringify(st)} (one of: ${STEP_TYPES.join(', ')})`);
}
function describe(type, st) {
  if (st.label) return st.label;
  const v = st[type];
  switch (type) {
    case 'note': return String(st['//'] ?? st.note);
    case 'key': return `key ${v}${st.hold ? ' hold ' + st.hold + ' ms' : ''}${st.repeat ? ' x' + st.repeat : ''}${st.action ? ' ' + st.action : ''}`;
    case 'mouse': return `mouse ${v}${st.cell ? ' cell ' + st.cell.join(',') : st.x !== undefined ? ` ${st.x},${st.y}` : ''}${st.ms ? ' ' + st.ms + ' ms' : ''}`;
    case 'wait': return typeof v === 'number' ? `wait ${v} ms` : `wait for ${clip(v, 60)}`;
    default: return `${type} ${clip(typeof v === 'string' ? v : JSON.stringify(v), 70)}`;
  }
}

async function mousePoint(page, st, timeout) {
  if (!st.cell && !st.target) {
    if (st.x === undefined || st.y === undefined) throw new Error('mouse needs cell, x/y or target');
    return { x: st.x, y: st.y };
  }
  const loc = page.locator(st.target || 'canvas').first();
  await loc.waitFor({ state: 'visible', timeout });
  await loc.scrollIntoViewIfNeeded({ timeout });
  const b = await loc.evaluate(el => { const r = el.getBoundingClientRect();
    return { x: r.left, y: r.top, w: r.width, h: r.height, iw: el.width || r.width, ih: el.height || r.height }; });
  const sx = b.w / b.iw, sy = b.h / b.ih; // a canvas's own pixels -> CSS pixels, if it is scaled
  let lx, ly;
  if (st.cell) {
    const cs = Array.isArray(st.cellSize) ? st.cellSize : [st.cellSize || 32, st.cellSize || 32];
    lx = (st.cell[0] + 0.5) * cs[0]; ly = (st.cell[1] + 0.5) * cs[1];
  } else { lx = st.x ?? b.iw / 2; ly = st.y ?? b.ih / 2; }
  return { x: b.x + lx * sx, y: b.y + ly * sy };
}

async function runStep(ctx, type, st, i) {
  const { page, o } = ctx, timeout = st.timeout ?? ctx.timeout;
  switch (type) {
    case 'note': return undefined;
    case 'eval': return page.evaluate(st.eval);
    case 'assert': {
      if (timeout > 0 && st.timeout !== undefined) {
        try { await page.waitForFunction(st.assert, null, { timeout, polling: 100 }); return true; }
        catch (e) { if (!/Timeout/i.test(e.message)) throw e; }
      } else if (await page.evaluate(st.assert)) return true;
      let shown = ''; if (st.show) { try { shown = ' | ' + JSON.stringify(await page.evaluate(st.show)); } catch (e) { shown = ' | show failed: ' + e.message; } }
      throw new Error(`assert failed: ${st.assert}${shown}`);
    }
    case 'key': {
      const k = st.key, action = st.action || 'press', n = st.repeat || 1, gap = st.gap ?? 60;
      for (let r = 0; r < n; r++) {
        if (action === 'down') await page.keyboard.down(k);
        else if (action === 'up') await page.keyboard.up(k);
        else if (st.hold) { await page.keyboard.down(k); await sleep(st.hold); await page.keyboard.up(k); }
        else if (action === 'press') await page.keyboard.press(k);
        else throw new Error(`key action is press, down or up, not ${action}`);
        if (r < n - 1) await sleep(gap);
      }
      return undefined;
    }
    case 'mouse': {
      const act = st.mouse, button = st.button || 'left', p = await mousePoint(page, st, timeout);
      if (act === 'move') await page.mouse.move(p.x, p.y);
      else if (act === 'click') await page.mouse.click(p.x, p.y, { button });
      else if (act === 'down') { await page.mouse.move(p.x, p.y); await page.mouse.down({ button }); }
      else if (act === 'up') { await page.mouse.move(p.x, p.y); await page.mouse.up({ button }); }
      else if (act === 'hold') {
        const ms = st.ms ?? 1000, every = st.refresh || 0, end = Date.now() + ms;
        await page.mouse.move(p.x, p.y); await page.mouse.down({ button });
        try { // refresh: re-send a 1 px mouse move every N ms, for views that read the cell only on a move
          let flip = 1;
          while (Date.now() < end) {
            await sleep(Math.max(0, Math.min(every || ms, end - Date.now())));
            if (every && Date.now() < end) { flip = -flip; await page.mouse.move(p.x + (flip > 0 ? 1 : 0), p.y); }
          }
        } finally { await page.mouse.up({ button }); }
      } else throw new Error(`mouse action is click, down, up, move or hold, not ${act}`);
      return undefined;
    }
    case 'click': {
      const n = st.repeat || 1, gap = st.gap ?? 100;
      for (let r = 0; r < n; r++) {
        const loc = st.nth !== undefined ? page.locator(st.click).nth(st.nth) : page.locator(st.click).first();
        await loc.waitFor({ state: 'visible', timeout });
        if (st.dispatch) { // one synchronous click event: safe on panels that rebuild their buttons every frame
          if (!(await loc.isEnabled())) throw new Error(`button is disabled: ${st.click}`);
          await loc.dispatchEvent('click');
        } else await loc.click({ timeout });
        if (r < n - 1) await sleep(gap);
      }
      return undefined;
    }
    case 'wait': {
      if (typeof st.wait === 'number') { await sleep(st.wait); return undefined; }
      await page.waitForFunction(st.wait, null, { timeout, polling: 100 });
      return true;
    }
    case 'screenshot': {
      const file = path.join(ctx.out, `${String(i + 1).padStart(2, '0')}-${safeName(st.screenshot)}.png`);
      if (st.selector) await page.locator(st.selector).first().screenshot({ path: file, timeout });
      else await page.screenshot({ path: file, fullPage: !!st.fullPage, timeout });
      ctx.shots.push(file);
      return file;
    }
    case 'viewport': {
      await page.setViewportSize(viewportSize(st.viewport));
      await sleep(st.settle ?? 300); // let resize handlers and layout run
      return undefined;
    }
  }
}

// ---------------------------------------------------------------- main
async function main() {
  const o = parseArgs(process.argv.slice(2));
  const log = o.quiet ? () => {} : (...a) => console.error(...a);
  const file = path.resolve(o.pos[0]);
  if (!fs.existsSync(file)) die(`no such file: ${file}`);
  const html = fs.readFileSync(file, 'utf8');

  let plan = { steps: [] };
  if (o.pos[1]) {
    const sf = path.resolve(o.pos[1]);
    if (!fs.existsSync(sf)) die(`no such steps file: ${sf}`);
    try { plan = JSON.parse(fs.readFileSync(sf, 'utf8')); } catch (e) { die(`steps file is not valid JSON: ${e.message}`); }
    if (Array.isArray(plan)) plan = { steps: plan };
    if (!Array.isArray(plan.steps)) die('steps file needs a "steps" array (or be an array)');
    plan.file = sf;
  }
  try { plan.steps.forEach(stepType); } catch (e) { die(`steps file: ${e.message}`); }
  const ignore = (plan.ignoreErrors || []).map(r => new RegExp(r, 'i'));
  const ignored = msg => ignore.some(r => r.test(msg));
  const allowConsole = o.allowConsole || plan.allowConsoleErrors === true;
  const timeout = plan.timeout ?? o.timeout;
  const settle = plan.settle ?? o.settle;

  const out = path.resolve(o.out || path.join(os.tmpdir(), 'proto-check', safeName(gameName(file))));
  fs.mkdirSync(out, { recursive: true });
  for (const f of fs.readdirSync(out)) if (/^\d\d-.+\.png$/.test(f) || f === 'report.json') fs.rmSync(path.join(out, f)); // only our own old files

  const serve = o.serve === 'auto' ? (plan.serve ?? needsServer(html)) : o.serve;
  let server = null, url;
  if (serve) {
    const root = path.resolve(o.root || plan.root || path.dirname(file));
    const rel = path.relative(root, file);
    if (rel.startsWith('..') || path.isAbsolute(rel)) die(`--root ${root} does not contain ${file}`);
    server = await startServer(root);
    url = `http://127.0.0.1:${server.address().port}/${rel.split(path.sep).map(encodeURIComponent).join('/')}`;
  } else url = pathToFileURL(file).href;

  const t0 = Date.now();
  const { browser, name: browserName } = await launchBrowser(o);
  const errors = { page: new ErrorList(), console: new ErrorList(), network: new ErrorList() };
  const warnings = [];
  const ctx = { o, out, shots: [], timeout };
  const steps = [];
  let failed = null, fps = null, globals = [];

  try {
    const context = await browser.newContext({ viewport: viewportSize(plan.viewport || o.viewport) });
    const page = ctx.page = await context.newPage();
    page.on('pageerror', e => errors.page.add((e.stack || e.message || String(e)).split('\n').slice(0, 3).map(s => s.trim()).join(' | ')));
    page.on('console', m => {
      if (m.type() !== 'error') return; const t = m.text();
      if (ignored(t)) return; const l = m.location();
      errors.console.add(l && l.url ? `${t} [${path.basename(l.url.split('?')[0])}:${l.lineNumber + 1}]` : t);
    });
    page.on('requestfailed', r => { const t = `${r.failure()?.errorText || 'failed'} ${r.url()}`; if (!ignored(t)) errors.network.add(t); });
    page.on('response', r => { if (r.status() >= 400) { const t = `HTTP ${r.status()} ${r.url()}`; if (!ignored(t)) errors.network.add(t); } });
    page.on('dialog', d => { warnings.push(clip(`${d.type()} dialog dismissed: ${d.message()}`)); d.dismiss().catch(() => {}); });

    log(`proto-check: ${url}\n  browser ${browserName}, out ${out}`);
    await page.goto(url, { waitUntil: 'load', timeout: Math.max(timeout, 30000) });
    if (plan.ready) {
      try { await page.waitForFunction(plan.ready, null, { timeout, polling: 100 }); }
      catch (e) { failed = { step: 0, label: 'ready', error: `page never became ready: ${plan.ready}` }; }
    }
    if (!failed) {
      await sleep(settle); // the first second after load is slow: measure after it
      fps = await page.evaluate(() => new Promise(res => { let n = 0; const s = performance.now();
        const f = () => { n++; const d = performance.now() - s; if (d < 1000) requestAnimationFrame(f); else res(Math.round(n * 1000 / d)); };
        requestAnimationFrame(f); }));
      if (fps < 20) warnings.push(`the page drew only ${fps} frames per second`);
      globals = await page.evaluate(() => { // the page's own window globals, e.g. its window.<Game>
        const fr = document.createElement('iframe'); fr.style.display = 'none'; document.body.appendChild(fr);
        const base = new Set(Object.getOwnPropertyNames(fr.contentWindow)); fr.remove();
        return Object.getOwnPropertyNames(window).filter(k => !base.has(k) && !/^(webkit|on)/.test(k)).slice(0, 30);
      });
      log(`  ready: ${fps} fps, globals ${globals.join(', ') || '(none)'}`);
    }

    for (let i = 0; i < plan.steps.length && (!failed || o.keepGoing); i++) {
      const st = plan.steps[i], type = stepType(st), label = describe(type, st), s0 = Date.now();
      const rec = { step: i + 1, type, label };
      try {
        const v = await runStep(ctx, type, st, i);
        if (type === 'eval') rec.value = short(v);
        if (type === 'screenshot') rec.file = v;
        rec.ok = true;
      } catch (e) {
        rec.ok = false; rec.error = clip(String(e.message || e).split('\n').filter(Boolean).slice(0, 3).join(' | '), 500);
        if (!failed) failed = { step: i + 1, label, error: rec.error };
      }
      rec.ms = Date.now() - s0;
      steps.push(rec);
      if (type !== 'note') log(`  [${String(i + 1).padStart(2)}/${plan.steps.length}] ${rec.ok ? 'ok  ' : 'FAIL'} ${label}${rec.value !== undefined ? ' = ' + clip(JSON.stringify(rec.value), 120) : ''}${rec.ok ? '' : ': ' + rec.error} (${(rec.ms / 1000).toFixed(1)} s)`);
    }
    if (failed) { // a picture of the moment it broke
      const f = path.join(out, `${String(failed.step).padStart(2, '0')}-fail.png`);
      try { await page.screenshot({ path: f }); ctx.shots.push(f); } catch { /* the page may be gone */ }
    } else if (!plan.steps.some(s => 'screenshot' in s)) {
      const f = path.join(out, '00-loaded.png'); await page.screenshot({ path: f }); ctx.shots.push(f);
    }
    await sleep(100); // let late errors from the last step arrive
  } finally {
    await browser.close().catch(() => {});
    if (server) server.close();
  }

  const consoleBad = !allowConsole && (errors.console.size > 0 || errors.network.size > 0);
  const ok = !failed && errors.page.size === 0 && !consoleBad;
  const evals = {};
  for (const s of steps) if (s.type === 'eval') evals[s.label] = s.value;
  const report = {
    ok, file, url, browser: browserName, fps, globals,
    errors: { page: errors.page.list(), console: errors.console.list(), network: errors.network.list() },
    steps: { run: steps.filter(s => s.type !== 'note').length, of: plan.steps.filter(s => stepType(s) !== 'note').length, failed: steps.filter(s => !s.ok).length },
    failed, evals, screenshots: ctx.shots, warnings, out, seconds: Math.round((Date.now() - t0) / 100) / 10,
  };
  if (!ok && !failed) report.failed = { error: errors.page.size ? 'page errors' : 'console errors or failed requests (--allow-console-errors to accept them)' };
  fs.writeFileSync(path.join(out, 'report.json'), JSON.stringify({ ...report, stepLog: steps, stepsFile: plan.file || null }, null, 2));
  console.log(JSON.stringify(report, null, 2));
  log(ok ? `proto-check: GREEN (${report.seconds} s)` : `proto-check: FAILED: ${report.failed.error}`);
  process.exit(ok ? 0 : 1);
}

main().catch(e => { console.error('proto-check: ' + (e.stack || e)); process.exit(2); });
