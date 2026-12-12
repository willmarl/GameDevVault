// LocHub: in-page helpers for Creator Hub > <game> > Localization (the built-in browser, owner
// signed in). Paste this whole file into javascript_tool on the game's localization page
// (https://create.roblox.com/dashboard/creations/experiences/<universeId>/localization), again after
// every reload, then call one helper per javascript_tool call, e.g. `await LocHub.settings()`.
// Each helper returns within ~40 s (javascript_tool stops waiting at 45 s) and reports what it did.
// The upload reads the CSV from sessionStorage '__loccsv' (put there by csv_payload.py's snippet).
// Selectors as of 2026-12-03; if one breaks, fix it here and note the date.
window.LocHub = (() => {
  const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
  const text = () => document.body.innerText;
  const btn = (label, root = document) =>
    [...root.querySelectorAll('button')].find((b) => b.innerText.trim() === label);
  // the open dialog (the hidden notifications panel is a [role=dialog] too)
  const dialog = () => [...document.querySelectorAll('[role=dialog]')]
    .filter((d) => d.getClientRects().length && d.querySelector('button')).pop();
  async function waitFor(fn, ms = 8000, step = 300) {
    const end = Date.now() + ms;
    while (Date.now() < end) {
      const v = fn();
      if (v) return v;
      await sleep(step);
    }
    return null;
  }
  async function tab(name) {
    const t = await waitFor(() =>
      [...document.querySelectorAll('[role=tab]')].find((b) => b.innerText.trim() === name));
    if (!t) throw new Error(`no "${name}" tab: is this the Localization page?`);
    t.click();
    await sleep(1500);
  }
  // the nearest ancestor with text (labels a switch)
  function nearText(el) {
    let e = el;
    for (let i = 0; i < 8 && e; i++) {
      e = e.parentElement;
      const t = (e && e.innerText || '').trim();
      if (t) return t;
    }
    return '';
  }

  // Roblox's code -> the name the Add Language picker shows
  const NAMES = {
    ar: 'Arabic', de: 'German', es: 'Spanish', fr: 'French', hi: 'Hindi', id: 'Indonesian',
    it: 'Italian', ja: 'Japanese', ko: 'Korean', nl: 'Dutch', pl: 'Polish', pt: 'Portuguese',
    ru: 'Russian', th: 'Thai', tr: 'Turkish', vi: 'Vietnamese',
    'zh-hans': 'Chinese (Simplified)', 'zh-hant': 'Chinese (Traditional)',
  };

  // the languages Roblox auto-translates English into (read-only GET); unknown codes come back raw
  async function targets() {
    const r = await fetch(
      'https://gameinternationalization.roblox.com/v1/automatic-translation/languages/en/target-languages',
      { credentials: 'include' }).then((x) => x.json());
    return r.targetLanguages.filter((l) => l.isAutomaticTranslationAllowed)
      .map((l) => NAMES[l.languageCode] || l.languageCode);
  }

  // Settings: Automatic Text Capture + "Enable translated text in experience" on (image ones untouched)
  async function settings() {
    await tab('Settings');
    await waitFor(() => document.querySelectorAll('input[type=checkbox]').length >= 4);
    const boxes = [...document.querySelectorAll('input[type=checkbox]')];
    const want = {
      textCapture: (c) => nearText(c).startsWith('Automatic Text Capture'),
      translatedText: (c) => nearText(c) === 'Enable translated text in experience',
    };
    const out = {};
    for (const [k, match] of Object.entries(want)) {
      const c = boxes.find(match);
      if (!c) { out[k] = 'switch not found'; continue; }
      if (c.checked) { out[k] = 'already on'; continue; }
      c.click();
      await sleep(1500);
      out[k] = c.checked ? 'turned on' : 'click did not stick: click the switch by hand';
    }
    return out;
  }

  // Table Management: one Upload CSV try. Roblox saves ~50 new entries per try, then reports
  // "upstream request timeout": reload, re-paste this file, call upload() again until done = true.
  async function upload() {
    const csv = sessionStorage.getItem('__loccsv');
    if (!csv) return { error: 'no CSV in sessionStorage: paste the csv_payload.py snippet first' };
    await tab('Table Management');
    const inp = await waitFor(() => document.querySelector('input[type=file][accept=".csv"]'));
    if (!inp) return { error: 'no Upload CSV input yet: reload and retry' };
    const dt = new DataTransfer();
    dt.items.add(new File([csv], 'source.csv', { type: 'text/csv' }));
    inp.files = dt.files;
    inp.dispatchEvent(new Event('change', { bubbles: true }));
    const m = await waitFor(() => text().match(
      /Added entries: (\d+)[\s\S]*?Modified Translations: (\d+)[\s\S]*?Newly added languages: (\d+)[\s\S]*?Deleted Translations: (\d+)/), 10000);
    if (!m) {
      const err = text().match(/CSV Upload Errors[\s\S]{0,300}/);
      return { error: err ? err[0] : 'no confirm dialog: an upload already ran on this page? reload first' };
    }
    const [added, modified, languages, deleted] = m.slice(1).map(Number);
    const counts = { added, modified, languages, deleted };
    const dlg = dialog() || document;
    if (added === 0 && modified === 0 && languages === 0 && deleted === 0) {
      btn('Cancel', dlg)?.click();
      return { ...counts, done: true };
    }
    if (deleted > 0) {
      return { ...counts, stopped: 'Deleted > 0: ask the owner; the dialog is still open (Cancel or Confirm)' };
    }
    btn('Confirm', dlg).click();
    await sleep(3000);
    const res = await waitFor(() => {
      const t = text();
      if (/CSV Upload Errors/.test(t)) return 'partial (timeout)';
      if (!/Upload Progress|Confirm Localization Table Updates/.test(t)) return 'finished';
      return null;
    }, 24000, 1000);
    return { ...counts, result: res || 'still uploading', next: 'reload, re-paste hub.js, upload() again' };
  }

  // the languages on the Languages tab, with their auto-translation switches
  function languageRows() {
    const t = text().split('Supported Languages').pop().split('©')[0];
    return t.split(/\n(?=[^\n]+\n\d+% Complete)/).slice(1).map((b) => {
      const f = b.replace(/\s+/g, ' ');
      return {
        name: b.split('\n')[0].trim(),
        complete: Number((f.match(/(\d+)% Complete/) || [])[1]),
        strings: (f.match(/Products: ?(On|Off)/) || [])[1],
        info: (f.match(/Information: ?(On|Off)/) || [])[1],
      };
    });
  }

  // Languages: add each missing name, one Add Language dialog per name (default: all 18)
  async function addLanguages(names = Object.values(NAMES), budgetMs = 30000) {
    await tab('Languages');
    await sleep(800);
    const have = () => new Set(languageRows().map((r) => r.name));
    const t0 = Date.now();
    const added = [], failed = [];
    for (const name of names) {
      if (have().has(name)) continue;
      if (Date.now() - t0 > budgetMs) break;
      document.querySelector('button[aria-label="add language"]').click();
      const dlg = await waitFor(dialog, 4000);
      const inp = dlg.querySelector('input');
      inp.focus(); inp.click();
      await sleep(300);
      Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set.call(inp, name);
      inp.dispatchEvent(new Event('input', { bubbles: true }));
      const opt = await waitFor(() => [...document.querySelectorAll('[role=option], li')]
        .find((o) => o.innerText.split('\n')[0].trim() === name), 3000);
      if (!opt) { failed.push(name); btn('Cancel', dlg)?.click(); await sleep(500); continue; }
      opt.click();
      await sleep(400);
      // (2026-12-12: the Add Language dialog's button is now "Continue"; was "Confirm")
      (btn('Continue', dlg) || btn('Confirm', dlg)).click();
      await waitFor(() => have().has(name), 6000);
      added.push(name);
    }
    return { added, failed, missing: names.filter((n) => !have().has(n)) };
  }

  // the per-language "more" menu buttons, in page order (skips the sidebar's "more")
  function rowMenus() {
    return [...document.querySelectorAll('button[aria-label=more]')]
      .filter((b) => /% Complete/.test(nearText(b)) || /Auto Translation/.test(nearText(b)));
  }
  async function closeMenu() {
    document.activeElement?.dispatchEvent(new KeyboardEvent('keydown', { key: 'Escape', bubbles: true }));
    await sleep(200);
    document.querySelector('.MuiBackdrop-root')?.click();
    await sleep(300);
  }
  // one row's "Turn on auto translation" item for `what` ("Strings" or "Information"), if offered
  async function turnOn(i, what) {
    rowMenus()[i].click();
    await sleep(500);
    const item = [...document.querySelectorAll('[role=button]')].find((m) => m.offsetParent
      && /Turn on auto translation/.test(m.innerText) && m.innerText.includes(what));
    if (!item) { await closeMenu(); return 'on already'; }
    item.click();
    await sleep(1100);
    return 'turned on';
  }
  // Languages: automatic translation of the strings and of the experience information (name +
  // description) on for rows start..start+count-1; call again with `next` until it is null
  async function autoTranslate(start = 0, count = 9) {
    await tab('Languages');
    await sleep(800);
    const n = rowMenus().length;
    const done = [];
    for (let i = start; i < Math.min(n, start + count); i++) {
      done.push(`${languageRows()[i]?.name}: strings ${await turnOn(i, 'Strings')}, info ${await turnOn(i, 'Information')}`);
    }
    return { rows: n, done, next: start + count < n ? start + count : null };
  }

  // Languages tab summary; verify after a reload (switches can look on before they save)
  async function status() {
    await tab('Languages');
    await sleep(1000);
    const rows = languageRows();
    return {
      count: rows.length,
      stringsOn: rows.filter((r) => r.strings === 'On').length,
      infoOn: rows.filter((r) => r.info === 'On').length,
      rows: rows.map((r) => `${r.name} ${r.complete}% strings ${r.strings} info ${r.info}`),
    };
  }

  return { targets, settings, upload, addLanguages, autoTranslate, status, NAMES };
})();
'LocHub ready: ' + Object.keys(window.LocHub).join(', ');
