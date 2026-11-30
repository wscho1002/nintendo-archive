-- Official Japanese Switch package art, visually verified.
WITH p(catalog_key,url,source) AS (VALUES
('switch-jp-core-0079','https://www.nintendo.com/jp/switch/arzga/products/img/soft/img__package.png','https://www.nintendo.com/jp/switch/arzga/products/soft.html'),
('switch-jp-core-0082','https://www.nintendo.com/jp/switch/az3ha/products/img/soft/img__package.png','https://www.nintendo.com/jp/switch/az3ha/products/soft.html')
), changed AS (
UPDATE public.games g SET cover_url=p.url, source_urls=CASE WHEN p.source=ANY(coalesce(g.source_urls,'{}')) THEN g.source_urls ELSE array_append(coalesce(g.source_urls,'{}'),p.source) END
FROM p WHERE g.catalog_key=p.catalog_key AND g.platform_id='switch' AND nullif(trim(g.cover_url),'') IS NULL AND NOT EXISTS(SELECT 1 FROM games x WHERE x.cover_url=p.url AND x.id<>g.id) RETURNING g.id,g.catalog_key,g.cover_url
), matched AS (UPDATE public.libretro_cover_matches m SET status='matched', matched_url=c.cover_url, reason='Official Japanese package image, visually verified', updated_at=now() FROM changed c WHERE m.game_id=c.id RETURNING m.game_id)
SELECT (SELECT count(*) FROM changed) updated,(SELECT count(*) FROM matched) match_records;