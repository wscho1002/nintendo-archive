-- Unique Japan-only source entry, exact NFKC/case/whitespace-normalized original title. No fuzzy match.
WITH p(k,t,u) AS (VALUES
('n64-list-0041','TOP GEAR RALLY','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%2064/Named_Boxarts/Top%20Gear%20Rally%20(Japan).png'),
('n64-list-0074','F-ZERO X','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%2064/Named_Boxarts/F-Zero%20X%20(Japan).png'),
('n64-list-0078','RAKUGAKIDS','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%2064/Named_Boxarts/Rakugakids%20(Japan).png'),
('n64-list-0099','BUCK BUMBLE','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%2064/Named_Boxarts/Buck%20Bumble%20(Japan).png'),
('n64-list-0106','SNOW SPEEDER','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%2064/Named_Boxarts/Snow%20Speeder%20(Japan).png'),
('n64-list-0117','TOP GEAR OVERDRIVE','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%2064/Named_Boxarts/Top%20Gear%20Overdrive%20(Japan).png'),
('n64-list-0127','NBA IN THE ZONE 2','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%2064/Named_Boxarts/NBA%20in%20the%20Zone%202%20(Japan).png'),
('n64-list-0139','HYBRID HEAVEN','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%2064/Named_Boxarts/Hybrid%20Heaven%20(Japan).png'),
('n64-list-0148','V-RALLY EDITION 99','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%2064/Named_Boxarts/V-Rally%20Edition%2099%20(Japan).png')
), upd AS (UPDATE games g SET cover_url=p.u,source_urls=ARRAY(SELECT DISTINCT u FROM unnest(coalesce(g.source_urls,ARRAY[]::text[])||ARRAY['https://github.com/libretro-thumbnails/Nintendo_-_Nintendo_64/tree/master/Named_Boxarts']) u) FROM p WHERE g.catalog_key=p.k AND g.title_ja=p.t AND g.platform_id='n64' AND nullif(trim(g.cover_url),'') IS NULL AND NOT EXISTS(SELECT 1 FROM games x WHERE x.id<>g.id AND x.cover_url=p.u) RETURNING g.id) SELECT count(*) cover_updates FROM upd;
WITH p(k,t,d) AS (VALUES
('n64-list-0106','SNOW SPEEDER','Natsume')
), upd AS (UPDATE games g SET developer=p.d,source_urls=ARRAY(SELECT DISTINCT u FROM unnest(coalesce(g.source_urls,ARRAY[]::text[])||ARRAY['https://github.com/libretro/libretro-database/blob/master/metadat/developer/Nintendo%20-%20Nintendo%2064.dat']) u) FROM p WHERE g.catalog_key=p.k AND g.title_ja=p.t AND g.platform_id='n64' AND nullif(trim(g.developer),'') IS NULL RETURNING g.id) SELECT count(*) developer_updates FROM upd;