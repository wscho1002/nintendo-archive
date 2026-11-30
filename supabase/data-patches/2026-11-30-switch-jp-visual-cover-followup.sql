-- Japanese front covers visually checked in indexed source images; do not overwrite existing covers.
update public.games g set cover_url=v.url,source_urls=case when v.src=any(coalesce(g.source_urls,'{}'::text[])) then g.source_urls else array_append(coalesce(g.source_urls,'{}'::text[]),v.src) end,updated_at=now() from (values
('switch-jp-core-0092','https://item-shopping.c.yimg.jp/i/n/light-hikari_4902370551044','https://store.shopping.yahoo.co.jp/light-hikari/4902370551044.html'),
('switch-jp-core-0077','https://item-shopping.c.yimg.jp/i/n/yamatobunko-f_sw40552','https://store.shopping.yahoo.co.jp/yamatobunko-f/sw40552.html'),
('switch-jp-core-0110','https://item-shopping.c.yimg.jp/i/n/game-paani_4902370552300','https://store.shopping.yahoo.co.jp/game-paani/4902370552300.html'),
('switch-jp-core-0115','https://item-shopping.c.yimg.jp/i/n/media-world_10463561000','https://store.shopping.yahoo.co.jp/media-world/10463561000.html'),
('switch-jp-core-0101','https://item-shopping.c.yimg.jp/i/n/light-hikari_4902370551600','https://store.shopping.yahoo.co.jp/light-hikari/4902370551600.html'),
('switch-jp-core-0075','https://image.rakuten.co.jp/fjoonline/cabinet/compass1722147602.jpg','https://item.rakuten.co.jp/fjoonline/compass1722147519/')
) v(catalog_key,url,src) where g.catalog_key=v.catalog_key and g.platform_id='switch' and nullif(g.cover_url,'') is null returning g.catalog_key,g.title_ko;