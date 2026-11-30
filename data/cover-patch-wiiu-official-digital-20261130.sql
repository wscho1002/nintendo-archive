-- Official Japanese Nintendo pages explicitly label these individual download-only game images.
with v(catalog_key,new_url,source) as (values
('wiiu-jp-dl-0004','https://www.nintendo.co.jp/wiiu/localize/img/thumb01.png','https://www.nintendo.co.jp/wiiu/localize/index.html'),
('wiiu-jp-dl-0003','https://www.nintendo.co.jp/wiiu/localize/img/thumb02.png','https://www.nintendo.co.jp/wiiu/localize/index.html'),
('wiiu-jp-dl-0001','https://www.nintendo.co.jp/wiiu/localize/img/thumb03.png','https://www.nintendo.co.jp/wiiu/localize/index.html'),
('wiiu-jp-dl-0002','https://www.nintendo.co.jp/wiiu/localize/img/thumb04.png','https://www.nintendo.co.jp/wiiu/localize/index.html'),
('wiiu-jp-dl-0007','https://www.nintendo.co.jp/wiiu/localize/img/thumb05.png','https://www.nintendo.co.jp/wiiu/localize/index.html'),
('wiiu-jp-dl-0006','https://www.nintendo.co.jp/wiiu/localize/img/thumb07.png','https://www.nintendo.co.jp/wiiu/localize/index.html'),
('wiiu-jp-dl-0005','https://www.nintendo.co.jp/wiiu/localize/img/thumb08.png','https://www.nintendo.co.jp/wiiu/localize/index.html'),
('wiiu-jp-core-dl-002-0003','https://www.nintendo.co.jp/wiiu/wmgj/img/top/productinfo_softicon.jpg','https://www.nintendo.co.jp/wiiu/wmgj/index.html')
) update public.games g set cover_url=v.new_url,source_urls=case when v.source=any(coalesce(g.source_urls,array[]::text[])) then g.source_urls else array_append(coalesce(g.source_urls,array[]::text[]),v.source) end,updated_at=now() from v where g.platform_id='wiiu' and g.catalog_key=v.catalog_key and nullif(trim(g.cover_url),'') is null returning g.catalog_key;