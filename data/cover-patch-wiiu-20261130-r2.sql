-- Visually matched Japanese Wii U retail covers and download cards.
with v(catalog_key,url,source) as (values
('wiiu-jp-core-dl-002-0004','https://ecx.images-amazon.com/images/I/61tKq6aeMVL._SL500_.jpg','https://t011.org/wiiu/drluigi'),
('wiiu-jp-core-dl-002-0006','https://www.famitsu.com/images/000/053/969/l_538555d67e79d.jpg','https://www.famitsu.com/news/201405/28053969.html'),
('wiiu-jp-core-dl-002-0001','https://www.famitsu.com/images/000/031/954/l_516bcaefd3ade.jpg','https://www.famitsu.com/news/201304/15031954.html'),
('wiiu-curated-0088','https://shop.r10s.jp/book/cabinet/1633/4573173301633.jpg','https://books.rakuten.co.jp/rb/13369943/'),
('wiiu-curated-0066','https://item-shopping.c.yimg.jp/i/f/media-world_10430080000','https://shopping.yahoo.co.jp/products/7d7af31482'),
('wiiu-curated-0048','https://cdn.shopify.com/s/files/1/0318/2649/products/79198_original_0e54f01d-f10a-444a-80f5-057aa8e063cb_900x.jpeg?v=1571438964','https://solarisjapan.com/products/monster-hunter-frontier-g-beginners-package-1'),
('wiiu-curated-0075','https://i.ebayimg.com/images/g/0eoAAOSwIJVnXrCK/s-l1200.jpg','https://www.ebay.com/itm/286216258857')
) update public.games g set cover_url=v.url,source_urls=case when v.source=any(coalesce(g.source_urls,array[]::text[])) then g.source_urls else array_append(coalesce(g.source_urls,array[]::text[]),v.source) end,updated_at=now() from v where g.catalog_key=v.catalog_key and g.platform_id='wiiu' and nullif(trim(g.cover_url),'') is null returning g.catalog_key,g.title_ja;