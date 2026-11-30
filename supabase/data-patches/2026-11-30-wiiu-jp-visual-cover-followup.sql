-- Japanese package images observed in source pages; preserve existing images.
update public.games g set cover_url=v.url,source_urls=case when v.src=any(coalesce(g.source_urls,'{}'::text[])) then g.source_urls else array_append(coalesce(g.source_urls,'{}'::text[]),v.src) end,updated_at=now() from (values
('wiiu-curated-0012','https://s.pacn.ws/1/p/e8/sangokushi-12-256401.8.jpg?v=n1hjd7&width=1132','https://www.play-asia.com/en/sangokushi-12/13/705hu9'),
('wiiu-curated-0034','https://cdn.base.geonet.jp/img/prod/600/512/11/5121104-01-01.jpg','https://geo-online.co.jp/store_info/item/5121104/'),
('wiiu-curated-0025','https://i.ebayimg.com/00/s/MTMzOVgxMTA4/z/ZAgAAeSwFo9o2ddb/%24_57.PNG?set_id=880000500F','https://www.ebay.com/itm/313399402286'),
('wiiu-curated-0032','https://www.4gamer.net/games/212/G021211/screenshot_3.jpg','https://www.4gamer.net/games/212/G021211/')
) v(catalog_key,url,src) where g.catalog_key=v.catalog_key and g.platform_id='wiiu' and nullif(g.cover_url,'') is null returning g.catalog_key,g.title_ko;