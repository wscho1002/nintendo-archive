# Phase 03 — Web application

Version 0.3.0. Static HTML/CSS/JS connected to Supabase via the publishable key and email/password authentication. The private data remains in Supabase under RLS.

Deployment: Settings → Pages → Deploy from a branch → main → / (root). The original retro-log repository is not modified.

Implemented: responsive navigation and themes, catalog/series filters, personal game CRUD, achievement categories and hidden achievements, bulk achievement JSON, play sessions, journal, review ratings, collection and private photo upload, statistics, legacy JSON import, JSON export. Catalog content is not yet populated. Legacy imports retain original JSON and skip existing legacy IDs; use backups before testing. Export is metadata JSON, not binary photo backup. The current implementation loads data in pages into memory; server-side search and large-catalog optimization are future work. No offline mode or automatic realtime subscriptions. Photo unlinking does not delete physical objects. Production login, photo upload and mobile interaction tests still require the owner's session. Disable public sign-ups in Supabase Auth settings for personal use.
