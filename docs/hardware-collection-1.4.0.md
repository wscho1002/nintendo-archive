# 1.4.0 — Hardware collection and component references

- Separate owner-scoped hardware_items table with row-level security, per-copy condition, working status, yellowing, repair notes, purchase details, components, and private photos.
- Hardware gallery ownership stamps, owned-only filter, direct inventory add/edit, existing photo studio integration, JSON and photo backup support (legacy V2 backups remain readable).
- Public read-only component_reference records with product/edition foreign keys, documented quantity, and source URL. References are partial where source does not list every insert. Checkbox means recorded presence, not verified quantity or full-box completion.
- 312 hardware catalog rows (213 consoles, 44 controllers, 55 accessories); 264 component references, 37 hardware variants and 7 game editions. 75 candidate rows submitted, net +74. Dates and photos not comprehensively verified; some collector listings need individual audit.
- Existing games and personal records were not edited. Post-update counts: games 8382, user games 23, achievements 1571, game collection items 1.
- Schema: supabase/hardware-inventory-components.sql. Seed patches: supabase/data-patches/component-reference-20261201.sql, hardware-expansion-1.4.0.sql, game-component-reference-1.4.0.sql.
- Mock browser + regression passed at c37cd8b0: https://github.com/wscho1002/nintendo-archive/actions/runs/46642546098 . Final application and cache release: https://github.com/wscho1002/nintendo-archive/actions/runs/46642762513 . No real personal account writes were used for tests.
