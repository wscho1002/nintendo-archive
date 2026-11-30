-- GameDataBase: exact normalized Japanese title + Japan release date, unique metadata.
-- DS library: exact Japanese boxart filename + release year, unique developer; derived from Wikipedia DS game list (CC BY-SA).
-- Only fill blanks; never change keys, titles, or personal records.
WITH p(catalog_key,developer,genre,src) AS (VALUES
('fc-list-0825',NULL,'액션','https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_famicom_nes.csv'),
('fc-list-1034',NULL,'대전 격투','https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_famicom_nes.csv'),
('fds-list-0084',NULL,'슈팅','https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_famicomdisksystem.csv'),
('n64-list-0151',NULL,'테이블 게임','https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_nintendo64.csv'),
('n64-list-0184',NULL,'시뮬레이션','https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_nintendo64.csv'),
('gb-list-0447',NULL,'액션','https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_gameboy.csv'),
('sfc-list-0409',NULL,'액션','https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_superfamicom_snes.csv'),
('gbc-list-1067','Dream Vision','어드벤처','https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_gameboycolor.csv'),
('ds-list-0244','Sammy Studios',NULL,'https://github.com/HexLions/ds-game-library/blob/master/data.js'),
('ds-list-0532','Benesse',NULL,'https://github.com/HexLions/ds-game-library/blob/master/data.js'),
('ds-list-0947','Media Works',NULL,'https://github.com/HexLions/ds-game-library/blob/master/data.js'),
('ds-list-1136','Route24',NULL,'https://github.com/HexLions/ds-game-library/blob/master/data.js'),
('ds-list-1364','Alchemist',NULL,'https://github.com/HexLions/ds-game-library/blob/master/data.js')
)
UPDATE public.games g SET
 developer=coalesce(nullif(btrim(g.developer),''),p.developer),
 genre=coalesce(nullif(btrim(g.genre),''),p.genre),
 source_urls=CASE WHEN p.src=ANY(coalesce(g.source_urls,'{}')) THEN g.source_urls ELSE array_append(coalesce(g.source_urls,'{}'),p.src) END
FROM p WHERE g.catalog_key=p.catalog_key AND ((nullif(btrim(g.developer),'') IS NULL AND p.developer IS NOT NULL) OR (nullif(btrim(g.genre),'') IS NULL AND p.genre IS NOT NULL))
RETURNING g.catalog_key;