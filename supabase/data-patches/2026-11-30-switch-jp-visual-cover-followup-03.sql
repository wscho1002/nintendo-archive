-- Observed Japanese retail package images, including peripheral bundle packages.
update public.games g set cover_url=v.url,source_urls=case when v.src=any(coalesce(g.source_urls,'{}'::text[])) then g.source_urls else array_append(coalesce(g.source_urls,'{}'::text[]),v.src) end,updated_at=now() from (values
('switch2-jp-core-002-0012','https://www.takashimaya.co.jp/sto/image/product/product_image_main/4718/0002444718-001.jpg','https://www.takashimaya.co.jp/shopping/product.html?p_cd=0002444718&sub_cd=001'),
('switch-jp-core-0032','https://i.ebayimg.com/images/g/zpkAAOSwT2NnFbx5/s-l1200.jpg','https://www.ebay.com/itm/196552680683'),
('switch-jp-core-002-0036','https://ec.treasure-f.com/images/1983001221072002/1500/1983001221072002_01_2201w.jpeg','https://ec.treasure-f.com/item/1983001221072002'),
('switch-jp-core-0068','https://www.aeon-kyushu.com/img/Product/kids/games/4902370548174_1.jpg','https://www.aeon-kyushu.com/item/game3074902370548174'),
('switch-jp-core-0058','https://www.gameshop.my/cdn/shop/products/Shopify_445e1aaf-8c56-432c-a219-25110d846a94.jpg?v=1604574180','https://www.gameshop.my/products/mario-kart-live-home-circuit-mario-nintendo-switch-japan')
) v(catalog_key,url,src) where g.catalog_key=v.catalog_key and g.platform_id in ('switch','switch2') and nullif(g.cover_url,'') is null returning g.catalog_key,g.title_ko;