-- Unique Japan-only source entry, exact NFKC/case/whitespace-normalized original title. No fuzzy match.
WITH p(k,t,u) AS (VALUES
('gb-list-0060','PITMAN','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy/Named_Boxarts/Pitman%20(Japan).png'),
('gb-list-0160','R-TYPE','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy/Named_Boxarts/R-Type%20(Japan).png'),
('gb-list-0261','TWIN','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy/Named_Boxarts/Twin%20(Japan).png'),
('gb-list-0327','SPOT','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy/Named_Boxarts/Spot%20(Japan).png'),
('gb-list-0345','R-TYPE II','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy/Named_Boxarts/R-Type%20II%20(Japan).png'),
('gb-list-0409','MYSTERIUM','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy/Named_Boxarts/Mysterium%20(Japan).png'),
('gb-list-0649','SAME GAME','https://thumbnails.libretro.com/Nintendo%20-%20Game%20Boy/Named_Boxarts/Same%20Game%20(Japan)%20(SGB%20Enhanced).png')
), upd AS (UPDATE games g SET cover_url=p.u,source_urls=ARRAY(SELECT DISTINCT u FROM unnest(coalesce(g.source_urls,ARRAY[]::text[])||ARRAY['https://github.com/libretro-thumbnails/Nintendo_-_Game_Boy/tree/master/Named_Boxarts']) u) FROM p WHERE g.catalog_key=p.k AND g.title_ja=p.t AND g.platform_id='gb' AND nullif(trim(g.cover_url),'') IS NULL AND NOT EXISTS(SELECT 1 FROM games x WHERE x.id<>g.id AND x.cover_url=p.u) RETURNING g.id) SELECT count(*) cover_updates FROM upd;
WITH p(k,t,d) AS (VALUES
('gb-list-0060','PITMAN','ASK Kodansha'),
('gb-list-0160','R-TYPE','Irem'),
('gb-list-0261','TWIN','Absolute Entertainment'),
('gb-list-0345','R-TYPE II','Irem')
), upd AS (UPDATE games g SET developer=p.d,source_urls=ARRAY(SELECT DISTINCT u FROM unnest(coalesce(g.source_urls,ARRAY[]::text[])||ARRAY['https://github.com/libretro/libretro-database/blob/master/metadat/developer/Nintendo%20-%20Game%20Boy.dat']) u) FROM p WHERE g.catalog_key=p.k AND g.title_ja=p.t AND g.platform_id='gb' AND nullif(trim(g.developer),'') IS NULL RETURNING g.id) SELECT count(*) developer_updates FROM upd;