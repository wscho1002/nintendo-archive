-- Digital-only games: title-bearing official/promotional artwork or download-card art; not physical covers.
update public.games g set cover_url=v.url,source_urls=case when v.src=any(coalesce(g.source_urls,'{}'::text[])) then g.source_urls else array_append(coalesce(g.source_urls,'{}'::text[]),v.src) end,updated_at=now() from (values
('switch-jp-core-0003','https://www.nintendo.com/jp/hardware/switch/modal/img/restriction/img_02.jpg','https://www.nintendo.com/jp/hardware/switch/modal/restriction.html?width=960'),
('switch-jp-core-0033','https://pbs.twimg.com/media/EJ2fpQ6UwAAFTMg.jpg','https://twfan.net/hashtag/%E3%83%8F%E3%82%B3%E3%83%9C%E3%83%BC%E3%82%A4%E3%83%8F%E3%82%B3%E3%82%AC%E3%83%BC%E3%83%AB/old/1'),
('switch-jp-core-0042','https://www.nintendo.com/jp/switch/an5ea/files/img/main_visual.jpg','https://www.nintendo.com/jp/switch/an5ea/index.html'),
('switch-jp-core-0038','https://www.nintendo.com/jp/switch/apy8a/product.png','https://www.nintendo.com/jp/switch/apy8a/index.html'),
('switch-jp-core-0019','https://sgs109.com/images/i/articles/1528188811/top.jpg','https://sgs109.com/n/7551/d/')
) v(catalog_key,url,src) where g.catalog_key=v.catalog_key and g.platform_id='switch' and g.release_format='다운로드' and nullif(g.cover_url,'') is null returning g.catalog_key,g.title_ko;