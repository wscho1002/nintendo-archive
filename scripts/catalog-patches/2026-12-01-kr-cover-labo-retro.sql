-- Six Korean cover links. Labo official box image hrefs, retailer and press links, Bunjang w840 variant, visually confirmed Marvel Korean box image (search result page title unrelated). Browser loading not verified; press image composition unverified.
update public.game_editions e set cover_url=v.cover,source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||array[v.source]) s) from (values
('d6560a90-4355-46ea-ab8a-fed73092e97d'::uuid,'https://game.donga.com/media/gamedonga/media/images/news_images_j/jjanggu111017.jpg','https://game.donga.com/59121/'),
('94384201-0278-48c8-9b2d-3464fcde77ab'::uuid,'https://img.danuri.io/catalog-image/101/494/002/c70b9cf59fd243e6945bc7870aabd1ce.jpg?_v=20260723183832&shrink=330%3A%2A','https://prod.danawa.com/info/?pcode=2494101'),
('37c0c2c8-4519-48bf-98e9-2b9d54236a3b'::uuid,'https://media.bunjang.co.kr/product/392815012_1_1772463805_w840.jpg','https://m.bunjang.co.kr/products/392815012'),
('5a7df68a-9e4b-46a3-ba08-0de7e7435c96'::uuid,'https://www.nintendo.com/kr/labo/kit/img/box_robot.jpg','https://www.nintendo.com/kr/labo/kit/robot.html'),
('245cb8c9-bae9-4b42-9ea0-98e77b65533a'::uuid,'https://www.nintendo.com/kr/labo/kit/img/box_drive.jpg','https://www.nintendo.com/kr/labo/kit/drive.html'),
('2eb15e3d-dc0e-486d-bc99-dcaf0c6fc95e'::uuid,'https://i.ebayimg.com/images/g/JmEAAOSwpqFoKlwY/s-l500.jpg','https://www.ebay.com/itm/204321410328')
) v(id,cover,source) where e.id=v.id and e.region='KR' and nullif(e.cover_url,'') is null returning e.local_title,e.cover_url;