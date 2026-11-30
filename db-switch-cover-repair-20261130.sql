-- 2026-11-30: source-observed Japanese Switch package art. Fill only missing URLs.
update public.games g set cover_url=v.cover_url,updated_at=now()
from (values
('switch-jp-core-0009','https://online.nojima.co.jp/image/shop/1/commodity/4902370538137_l.jpg'),
('switch-jp-core-0012','https://www.japanzon.com/13601-product_hd/mario-rabbids-kingdom-battle-nintendo-switch.jpg'),
('switch-jp-core-0024','https://8-bits.cl/cdn/shop/files/XenobladeChronicles2TornaTheGoldenCountryNSW_JapanImport.jpg?v=1696453222'),
('switch-jp-core-0035','https://img1.kakaku.k-img.com/images/productimage/fullscale/K0001129830.jpg'),
('switch-jp-core-0047','https://img.japanbang.kr/data/mall/362/3/36113620200414153839.thumb.png'),
('switch-jp-core-002-0034','https://ec.treasure-f.com/images/1983001221058002/1500/1983001221058002_01_8308w.jpeg'),
('switch-jp-core-0061','https://www.japanzon.com/26669-product_hd/nintendo-buddy-mission-bond-nintendo-switch.jpg'),
('switch-jp-core-0063','https://media.esports-guide.jp/switch-pokemon-games/pokemonpksn_img0_480_as_p.webp'),
('switch-jp-core-0067','https://img.danawa.com/prod_img/500000/184/286/img/15286184_1.jpg?_v=20210923143011&shrink=360%3A360'),
('switch-jp-core-0072','https://item-shopping.c.yimg.jp/i/n/193_74052'),
('switch-jp-core-0078','https://i.ebayimg.com/images/g/TXgAAOSwLPtmWFE-/s-l1200.jpg')
) as v(catalog_key,cover_url)
where g.catalog_key=v.catalog_key and g.platform_id='switch' and nullif(g.cover_url,'') is null;
