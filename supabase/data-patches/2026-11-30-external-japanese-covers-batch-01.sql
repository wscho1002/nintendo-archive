-- Japanese edition cover images visually checked in source search results; retailer-hosted images may change. Only fill empty covers.
WITH p(catalog_key,url,source) AS (VALUES
('switch-jp-core-0010','https://www.japanzon.com/13199-product_hd/monolith-xenoblade-2-nintendo-switch.jpg','https://www.nintendo.com/jp/switch/adena/products/soft.html'),
('switch-jp-core-0025','https://img.gamefun-house.com/8/83085/original/cover.jpg','https://www.gamefun-house.com/product/4902370540437-super-mario-party.html'),
('switch-jp-core-0043','https://item-shopping.c.yimg.jp/i/n/osprr-y_be00539-3889','https://store.shopping.yahoo.co.jp/osprr-y/be00539-3889.html'),
('switch-jp-core-0044','https://shop.r10s.jp/otaichi/cabinet/item20250330-201757/4902370543896-1.jpg','https://item.rakuten.co.jp/otaichi/4902370543896/'),
('switch-jp-core-0028','https://item-shopping.c.yimg.jp/i/n/newstar_soft-sumashu','https://store.shopping.yahoo.co.jp/newstar/soft-sumashu.html'),
('switch-jp-core-0084','https://item-shopping.c.yimg.jp/i/n/light-hikari_4902370550337','https://store.shopping.yahoo.co.jp/light-hikari/4902370550337.html'),
('switch-jp-core-0031','https://image.auction.co.kr/origin/55/de/39/55de39e2b6.jpg','https://www.nintendo.com/jp/switch/aea2a/products/soft.html'),
('switch-jp-core-0054','https://img1.kakaku.k-img.com/images/productimage/fullscale/K0001257441.jpg','https://kakaku.com/item/K0001257441/'),
('switch-jp-core-0055','https://down-sg.img.susercontent.com/file/5fb80629ea796e6cc928f4882e3ba484','https://shopee.sg/i.220926053.5253882397'),
('switch-jp-core-0105','https://down-th.img.susercontent.com/file/sg-11134201-7rdvs-m000t5jv5axhe1','https://shopee.co.th/i.1313868902.27960826368'),
('3ds-jp-late-001-0011','https://shop.r10s.jp/machida/cabinet/img10330000/10335012.jpg','https://item.rakuten.co.jp/machida/4988615096440/'),
('3ds-curated-0053','https://s.pacn.ws/1/p/m1/xenoblade-396507.7.jpg?v=nm48en','https://www.play-asia.com/en/xenoblade/13/708hy3'),
('gc-list-0186','https://item-shopping.c.yimg.jp/i/f/mediaworld-plus_10340208001','https://shopping.yahoo.co.jp/products/2941cdb87d'),
('gc-list-0194','https://images.nintendolife.com/78f5519329731/donkey-konga-2-jp.large.jpg','https://www.gamingdeputy.com/jp/gaming-news/'),
('3ds-jp-followup-001-0025','https://www.marv.jp/uploads/title/9123/59d4c2e1208d7.png','https://www.marv.jp/titles/cs/9123/'),
('3ds-jp-2014-0052','https://www.ncsx.com/2014/090214/Monday/4988601008891.jpg','https://www.ncsx.com/2014/090214/ncs0902f.htm'),
('3ds-jp-late-001-0019','https://youplus-eu.myshopify.com/cdn/shop/files/product_image_1_a357cf89-89c7-4c67-b1ff-ceb23b468eea.jpg?v=1759429839','https://youplus-eu.myshopify.com/'),
('3ds-jp-2013-0049','https://commondatastorage.googleapis.com/images.pricecharting.com/c6a8e1e9f4f3639389106535a8790f1df37089553039138d64470085015c6deb/1600.jpg','https://www.pricecharting.com/es/game/jp-nintendo-3ds/pokemon-tretta-lab')
), changed AS (UPDATE public.games g SET cover_url=p.url,source_urls=CASE WHEN p.source=ANY(coalesce(g.source_urls,'{}')) THEN g.source_urls ELSE array_append(coalesce(g.source_urls,'{}'),p.source) END FROM p WHERE g.catalog_key=p.catalog_key AND nullif(trim(g.cover_url),'') IS NULL AND NOT EXISTS(SELECT 1 FROM public.games x WHERE x.cover_url=p.url AND x.id<>g.id) RETURNING g.id,g.catalog_key,g.platform_id,g.cover_url), matched AS (UPDATE public.libretro_cover_matches m SET status='matched',matched_url=c.cover_url,reason='Japanese cover visually confirmed from external source; live browser loading not independently tested',updated_at=now() FROM changed c WHERE m.game_id=c.id RETURNING m.game_id) SELECT (SELECT count(*) FROM changed) updated,(SELECT count(*) FROM matched) match_records,(SELECT json_agg(catalog_key) FROM changed) keys;