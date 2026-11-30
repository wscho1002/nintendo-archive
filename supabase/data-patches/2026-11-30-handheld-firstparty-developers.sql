-- Cross-checked handheld developer and international title metadata; fill blanks only.
WITH patch(catalog_key,developer,title_en,src) AS (VALUES
('ds-list-0001','Intelligent Systems; Nintendo SPD','WarioWare: Touched!','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0003','Nintendo R&D2; Nintendo SPD','Daigasso! Band Brothers','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0029','Nintendo EAD',NULL,'https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0030','Nintendo EAD','Nintendogs: Dachshund & Friends','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0031','Nintendo EAD','Nintendogs: Chihuahua & Friends','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0035','Nintendo SPD','Brain Age: Train Your Brain in Minutes a Day!','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0048','Nintendo EAD','Big Brain Academy','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0077','Genius Sonority','Pokémon Trozei!','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0084','T&E Soft','True Swing Golf','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0091','Nintendo EAD','Animal Crossing: Wild World','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('ds-list-0108','AlphaDream','Tottoko Hamtaro Nazonazo Q: Kumo no Ue no Hatena-jō','https://en.wikipedia.org/wiki/List_of_Nintendo_handheld_video_games'),
('3ds-curated-0001','Nintendo EAD',NULL,'https://en.wikipedia.org/wiki/Nintendogs_%2B_Cats'),
('3ds-curated-0002','Nintendo EAD',NULL,'https://en.wikipedia.org/wiki/Nintendogs_%2B_Cats'),
('3ds-curated-0003','Nintendo EAD',NULL,'https://en.wikipedia.org/wiki/Nintendogs_%2B_Cats'),
('3ds-curated-0004','Bandai Namco Games; Xeen',NULL,'https://en.wikipedia.org/wiki/List_of_Nintendo_3DS_games_(N%E2%80%93Z)'),
('3ds-jp-2011-0015','Arc System Works',NULL,'https://gamefaqs.gamespot.com/3ds/618776-blazblue-continuum-shift-ii/data')
)
UPDATE public.games g SET developer=p.developer,title_en=coalesce(nullif(btrim(g.title_en),''),p.title_en),source_urls=CASE WHEN p.src=ANY(coalesce(g.source_urls,'{}')) THEN g.source_urls ELSE array_append(coalesce(g.source_urls,'{}'),p.src) END FROM patch p WHERE g.catalog_key=p.catalog_key AND nullif(btrim(g.developer),'') IS NULL RETURNING g.catalog_key,g.developer;