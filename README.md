# Nintendo Archive V2 — 2.1.2 (Library Management)

Personal Nintendo game archive, achievement tracker, physical collection and digital museum.

[Open the archive](https://wscho1002.github.io/nintendo-archive/)

## Release highlights
- Mobile-first dashboard, regional game catalog (JP/KR), hardware and physical collection records.
- Achievement studio: text batch creation, templates, copying, completion history and image management.
- Era-based museum, hardware exhibits, release chronology, franchise and creator archives.
- Indexed catalog searches, incremental card rendering and deferred private photos.
- Archive status, scoped personal backup validation and non-overwriting recovery.

## 2.0.x release notes
- 2.0.1–2.0.4: mobile filters, navigation sheet, public-only guest mode, standalone gestures and session-local tab state.
- 2.0.5: short-lived IndexedDB catalog-only cache; personal records are fetched from the server.
- 2.0.6–2.0.8: celebration receipts, derived milestones, private curator profile and featured exhibits, play calendar, monthly review and photo journal.
- 2.0.9: snapshot ownership validation, serialized interactive operations, navigation restoration, guest request isolation and faster mobile access to play logging.

- 2.1.0: dedicated home-screen PNG icons, contextual installation instructions, network-only personal data and offline connection page, improved modal cleanup and release verification.

- 2.1.1: final maintenance pass: stale-write guard, bulk-edit conflict stop, hidden-achievement privacy, safer library add and clearer journal photo controls.

- 2.1.2: explicit library removal, cascade preview, acknowledgement and fresh-record verification; public catalog remains unchanged.

## Data protection
The existing Supabase schema and backup format remain unchanged. Personal JSON backups are separate from private photo files. Restore adds missing records rather than overwriting existing IDs. Same-account ownership and link checks apply. Retro Log compatibility is limited to fields supported by its format.

## Regression checks
Run the release tests with Node.js 22 or later:

```sh
node --check app.js
node --check archive-core.js
for test in tests/release-*.test.mjs; do node "$test" || exit 1; done
```

The tests use synthetic data and mocked browser/database interactions. They do not certify the live Supabase account, GitHub Pages deployment, or iPhone browser rendering. Before declaring production acceptance, complete the checklist in RELEASE-CHECKLIST.md. No live personal records are created or modified by the regression tests.
