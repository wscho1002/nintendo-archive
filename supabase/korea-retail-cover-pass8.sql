-- Korean retail package photographs; foreign-language domestic issue is eligible.
with v(k,u,s) as(values ('kr-existing-switch-jp-core-0050','https://img.danawa.com/prod_img/500000/414/441/img/9441414_1.jpg?_v=20240424171549','https://prod.danawa.com/info/?pcode=9441414'),
('kr-switch-jp-core-0080','https://img.danuri.io/catalog-image/405/397/016/8d574ff3e1a64f52bc018ed83dc2ee46.jpg?_v=20260425160626&shrink=360%3A360','https://prod.danawa.com/info/?pcode=18529424'),
('kr-switch-jp-core-0054','https://img.danawa.com/prod_img/500000/636/352/img/11352636_1.jpg?_v=20240424163711','https://prod.danawa.com/info/?pcode=11352636'),
('kr-switch-jp-core-0069','https://img.danawa.com/prod_img/500000/510/439/img/13439510_1.jpg?_v=20220120163438','https://prod.danawa.com/info/?pcode=13439510'),
('kr-switch-jp-core-0040','https://gamewoori.com/web/product/big/shop1_9af3e1cd7086bd0069b1f4f17ad3452f.jpg','https://gamewoori.com/product/detail.html?product_no=12272'),
('kr-bulk4-switch-jp-core-0018','https://img.danawa.com/prod_img/500000/679/811/img/5811679_1.jpg?_v=20180423144100','https://prod.danawa.com/info/?pcode=5811679')) update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.s]) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.cover_url,'') is null returning e.source_key;
