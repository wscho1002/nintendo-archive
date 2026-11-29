-- Unique Japan-only source entry, exact NFKC/case/whitespace-normalized original title. No fuzzy match.
WITH p(k,t,u) AS (VALUES
('gbc-jp-exp002-0037','SPIDER-MAN','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy%20Color/Named_Boxarts/Spider-Man%20(Japan).png'),
('gbc-jp-exp003-0022','BIOHAZARD GAIDEN','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy%20Color/Named_Boxarts/Biohazard%20Gaiden%20(Japan).png'),
('gbc-list-0820','QUI QUI','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy%20Color/Named_Boxarts/Qui%20Qui%20(Japan)%20(GB%20Compatible).png')
), upd AS (UPDATE games g SET cover_url=p.u,source_urls=ARRAY(SELECT DISTINCT u FROM unnest(coalesce(g.source_urls,ARRAY[]::text[])||ARRAY['https://github.com/libretro-thumbnails/Nintendo_-_Game_Boy_Color/tree/master/Named_Boxarts']) u) FROM p WHERE g.catalog_key=p.k AND g.title_ja=p.t AND g.platform_id='gbc' AND nullif(trim(g.cover_url),'') IS NULL AND NOT EXISTS(SELECT 1 FROM games x WHERE x.id<>g.id AND x.cover_url=p.u) RETURNING g.id) SELECT count(*) cover_updates FROM upd;
WITH p(k,t,d) AS (VALUES
('gbc-jp-exp003-0022','BIOHAZARD GAIDEN','M4 Ltd.')
), upd AS (UPDATE games g SET developer=p.d,source_urls=ARRAY(SELECT DISTINCT u FROM unnest(coalesce(g.source_urls,ARRAY[]::text[])||ARRAY['https://github.com/libretro/libretro-database/blob/master/metadat/developer/Nintendo%20-%20Game%20Boy%20Color.dat']) u) FROM p WHERE g.catalog_key=p.k AND g.title_ja=p.t AND g.platform_id='gbc' AND nullif(trim(g.developer),'') IS NULL RETURNING g.id) SELECT count(*) developer_updates FROM upd;