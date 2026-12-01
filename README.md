# Nintendo Archive V2 — 2.0.0

Personal Nintendo game archive, achievement tracker, physical collection and digital museum.

[Open the archive](https://wscho1002.github.io/nintendo-archive/)

## Release highlights
- Mobile-first dashboard, regional game catalog (JP/KR), hardware and physical collection records.
- Achievement studio: text batch creation, templates, copying, completion history and image management.
- Era-based museum, hardware exhibits, release chronology, franchise and creator archives.
- Indexed catalog searches, incremental card rendering and deferred private photos.
- Archive status, scoped personal backup validation and non-overwriting recovery.

## Data protection
The existing Supabase schema and backup format remain unchanged. Personal JSON backups are separate from private photo files. Restore adds missing records rather than overwriting existing IDs. Same-account ownership and link checks apply. Retro Log compatibility is limited to fields supported by its format.

## Regression checks
Run the release tests with Node.js 22 or later:

```sh
node --check app.js
node --check archive-core.js
for test in tests/release-*.test.mjs; do node "$test" || exit 1; done
```

The tests use synthetic data and mocked browser/database interactions. They do not certify the live Supabase account, GitHub Pages deployment, or iPhone browser rendering. Before declaring production acceptance, verify login, record creation, backup download, restore preview and mobile navigation using a test account.
