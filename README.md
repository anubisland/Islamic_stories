# Islamic_stories
قصص عن صغار الصحابة — صغار الصحابة (Little Companions): illustrated, narrated Arabic stories of the young Companions for children. An installable, offline-capable PWA.

Live: https://sahaba-kids.elwazir.org/

## Run locally

Plain static HTML, no build step and no dependencies. Serve the folder with any static server, e.g.:

```sh
python3 -m http.server 8000   # then open http://localhost:8000/
```

(The service worker needs http(s), not `file://`.)

## Structure

- `index.html` — home screen / story picker; `story1.html`–`story9.html` — the stories
- `narrator.js`, `scenes-svg.js` — shared narration and scene art; `audio/storyN/` — narration MP3s
- `sw.js`, `manifest.json`, `icon-*.png` — PWA. Bump `CACHE_NAME` in `sw.js` when the asset list changes.
- `tools/` — authoring helpers (narration extraction, audio generation); not deployed

## Hosting

Deploy with `scripts/deploy_elwazir.sh` (no build step; ships only runtime files). GitHub Pages keeps working: all paths are relative.
