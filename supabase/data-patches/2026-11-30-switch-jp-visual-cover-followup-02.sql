-- Japanese package images observed visually; preserve all existing images.
update public.games g set cover_url=v.url,source_urls=case when v.src=any(coalesce(g.source_urls,'{}'::text[])) then g.source_urls else array_append(coalesce(g.source_urls,'{}'::text[]),v.src) end,updated_at=now() from (values
('switch-jp-core-002-0030','https://ec.treasure-f.com/images/1045010334744064/1500/1045010334744064_01_5354w.jpeg','https://ec.treasure-f.com/item/1045010334744064'),
('switch2-jp-core-002-0010','https://online.nojima.co.jp/image/shop/1/commodity/4988615211102_l.jpg','https://online.nojima.co.jp/commodity/1/4988615211102/'),
('switch-jp-core-002-0035','https://item-shopping.c.yimg.jp/i/n/193_74287','https://store.shopping.yahoo.co.jp/193/74287.html'),
('switch-jp-core-0118','https://mrmax.jp/static_files/product_images/4902370553550_01.jpg','https://mrmax.jp/products/detail/92121'),
('switch-jp-core-002-0026','https://shop.r10s.jp/mediaworldkaitoriworld/cabinet/1046/2/cg10462242.jpg','https://item.rakuten.co.jp/mediaworldkaitoriworld/10462242000/'),
('switch-jp-core-0013','https://8-bits.cl/cdn/shop/products/bayonetta_20japan.png?v=1697305011','https://8-bits.cl/products/bayonetta-nsw-japan-import'),
('switch-jp-core-0076','https://www.pokemoncenter-online.com/a/img/item/4902370549003/L/496420a8845ac63c33cf10d6d18c0ecc2644206f3654157f9542034d3a52ad8d.jpg','https://www.pokemoncenter-online.com/4902370549003.html'),
('switch-jp-core-0016','https://moegirl.uk/images/2/29/Nintendo_Switch_JP_-_Nintendo_Labo_Toy-Con_01_Variety_Kit_.png','https://moegirl.uk/index.php?title=File%3ANintendo_Switch_JP_-_Nintendo_Labo_Toy-Con_01_Variety_Kit_.png&variant=zh-tw'),
('switch-jp-core-0023','https://img.amiami.jp/images/product/main/183/GAME-0020822.jpg','https://www.amiami.jp/top/detail/detail?gcode=GAME-0020822'),
('switch-jp-core-0017','https://s.pacn.ws/1/p/un/nintendo-labo-toycon-02-robot-kit-551929.5.jpg?v=p2qilt','https://www.play-asia.com/nintendo-labo-toy-con-02--robot-kit/13/70btvd')
) v(catalog_key,url,src) where g.catalog_key=v.catalog_key and g.platform_id in ('switch','switch2') and nullif(g.cover_url,'') is null returning g.catalog_key,g.title_ko;