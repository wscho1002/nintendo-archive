# 2.1.0 release acceptance checklist
## Verified in 2.0.9
- [x] JavaScript syntax checks and mocked regression tests (including guest read-only behavior).
- [x] Database metadata audit: all examined public tables have RLS enabled; anonymous roles have no table-level insert/update/delete privileges; private record tables have no anonymous SELECT column grants.
- [x] Cache field allowlist matches the five catalog table schemas as inspected.
- [x] Interaction locking, stale lease protection, owner validation, mobile navigation restoration.
- [x] Release asset version consistency.
- [x] No production personal record or schema changes during the audit.
## Required before claiming full production acceptance
- [ ] GitHub Pages serves the latest version; no script or stylesheet load failures.
- [ ] Actual iPhone Safari and home-screen standalone: login, keyboard, tab navigation, back gesture, sheet layout, photos, accessibility and narrow viewport.
- [ ] Test account: create/edit/delete a game and achievement; verify collection, profile and journal saves, session dates and summary counts.
- [ ] Two sessions: concurrent writes are rejected safely; refresh and account switching never display another account's records.
- [ ] Guest session: public browsing, pagination during detail loading, close and reopen detail; no private information.
- [ ] Cold and warm startup on real mobile network: cache behavior and measured latency.
- [ ] Download JSON and private photo backup; inspect restore plan with same-account test data. Never test destructive operations on the primary account.
- [ ] Verify real deployment and smoke tests before calling 2.1.0 production-ready.

These are acceptance checks, not claims of browser or live-write testing. Mock tests are deliberately non-destructive.
