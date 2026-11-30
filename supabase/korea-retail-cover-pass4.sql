-- Visually matched Korean retail covers, including Korean game-key-card packaging.
with v(k,u,s) as(values ('kr-existing-switch2-jp-core-002-0016','https://img.danuri.io/catalog-image/432/877/103/f8ee0dd9b3ee4cd6bdf2b74545888837.jpg','https://prod.danawa.com/info/?pcode=103877432'),
('kr-bulk4-switch2-jp-core-002-0011','https://img.danawa.com/prod_img/500000/915/125/img/99125915_1.jpg?_v=20251017102355&shrink=360%3A360','https://prod.danawa.com/info/?pcode=99125915'),
('kr-switch-jp-core-0043','https://image.yes24.com/goods/135354869/XL','https://www.yes24.com/product/goods/135354869'),
('kr-switch-jp-core-0044','https://img.danuri.io/catalog-image/679/350/007/76a7cfc4968e44c89d8b92c54b85729a.jpg?_v=20260418014607','https://prod.danawa.com/info/?pcode=7350679'))
update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.s]) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.cover_url,'') is null;
update game_editions set format='키 카드' where source_key='kr-existing-switch2-jp-core-002-0016' and region='KR';