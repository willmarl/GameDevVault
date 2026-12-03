# proto-check

A headless browser check for the one-file HTML prototypes (M0, before Gate A). It replaces
checking a prototype by hand in the app's browser pane, which drops to about 1 fps when hidden.
Headless Chromium runs the page at a real frame rate, plays a steps file (dev keys, the verb with
real keys and mouse, the panel's buttons), takes screenshots and fails on any error.

## Setup (once per PC)

```
cd Tools/proto-check
npm install
```

`npm install` fetches `playwright-core` only (a few MB, no browser). The script starts the first
browser it finds: Playwright's own Chromium (when its build is cached), then Google Chrome, then
Microsoft Edge. With none of them: `npx playwright-core install chromium` (about 150 MB).

## Run

```
node Tools/proto-check/proto-check.mjs <Game>/prototype/index.html [steps.json] [--out <dir>]
```

- **No steps file:** loads the page, runs it 1 s, measures the frame rate, takes a screenshot.
- **Report:** JSON on stdout (progress lines on stderr): `ok`, `fps` (headless Chromium is not
  capped at 60, so a light page can report 200+), `globals` (the page's own
  window globals, so its `window.<Game>`), `errors` (page, console, network), step counts, the
  first failure, `evals` (each eval step's value by label), `screenshots`.
- **Exit code:** 0 green; 1 a page error, a console error or failed request, or a failed step;
  2 bad arguments or no browser.
- **Output:** screenshots (`NN-name.png`, plus `NN-fail.png` where a run broke) and `report.json`
  go to `<temp>/proto-check/<Game>/` unless `--out` says otherwise.
- **file:// or a server:** a page that loads module scripts (a three.js view split into files),
  workers or `fetch()` is served from a local `127.0.0.1` server automatically, since file://
  blocks those. `--serve` / `--no-serve` force it.
- Every option: `--help` (`--viewport`, `--browser`, `--timeout`, `--allow-console-errors`,
  `--keep-going`, `--headed` to watch a steps file run).

## Steps file

```json
{
  "ready": "window.MyGame && MyGame.state",
  "steps": [
    { "key": "1", "repeat": 3, "label": "dev coins" },
    { "assert": "MyGame.state.coins >= 3000" },
    { "screenshot": "start" }
  ]
}
```

Top level (all optional): `name`, `ready` (a JS expression the page must reach before the steps),
`viewport`, `timeout`, `settle`, `serve`, `root`, `allowConsoleErrors`, `ignoreErrors` (a list of
regexes for errors to skip). The file can also be a bare array of steps.

Each step has one action. `"label"` names it in the report; `{ "//": "..." }` is a comment.

| Step | Does |
|---|---|
| `{ "eval": "<js>" }` | runs JS in the page; the value goes in the report's `evals` |
| `{ "assert": "<js>", "timeout": 2000, "show": "<js>" }` | fails the run unless truthy; with `timeout`, polls until truthy; `show` is printed on failure |
| `{ "key": "d", "hold": 1500 }` | presses a key, or holds it N ms; `"repeat"`, `"gap"` (ms); `"action": "down"` / `"up"` to hold across steps. Key names as in Playwright: `"a"`, `"1"`, `" "`, `"Shift+C"`, `"ArrowLeft"` |
| `{ "mouse": "hold", "cell": [7, 7], "cellSize": 40, "target": "#cv", "ms": 15000, "refresh": 150 }` | `click`, `down`, `up`, `move` or `hold` at the centre of a canvas cell (canvas pixels, scaled if the canvas is CSS-sized) or at `"x"`/`"y"` (in `target`, or the viewport without one). `refresh` re-sends a 1 px move every N ms while held, for views that read the cell only on a move |
| `{ "click": "#shop button:has-text('Buy')", "dispatch": true, "repeat": 3 }` | clicks an element (a Playwright selector; `"nth"` picks one). `dispatch` sends one click event: use it for panels that rebuild their buttons every few frames, where a real click can land on a rebuilt button and be lost |
| `{ "wait": 1000 }` or `{ "wait": "<js>", "timeout": 60000 }` | sleeps, or waits until the expression is truthy |
| `{ "screenshot": "name", "fullPage": true, "selector": "#hud" }` | saves `NN-name.png` |
| `{ "viewport": "mobile" }` | `desktop` 1280x800, `mobile` 375x812, `landscape` 812x375, `"WxH"` or `[w, h]`; only resizes (no touch emulation), so the game keeps its state |

## Examples

- `examples/dinodig.json`: dev coins, hatch eggs from the panel, buy up to the Wide Shovel,
  25 s of mouse and key digging, sell, rebirth, screenshots at three sizes.
- `examples/toyfactory.json`: dev coins, the guide's steps, fast-forward, skip a minute.
- `examples/sailhome.json`: a three.js view (served): sail, steer, wait for the run to end.

## Writing a steps file for a new prototype

1. Run it with no steps file: the report lists the page's globals (its `window.<Game>`) and
   saves a screenshot.
2. Play the loop the way a player does: dev keys and the panel's buttons for the setup, real
   keys and mouse for the verb. Assert on the `window.<Game>` state after each phase, and assert
   that the page shows it too (the panel's text), not just the state.
3. Screenshot each phase and the three viewports, then look at the screenshots.

A failed assert is often a real find: the first DinoDig run showed that Surface (U) can drop the
player straight back down their own shaft.
