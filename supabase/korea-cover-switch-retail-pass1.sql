-- Korean retail package photos manually checked for Korean language label and Korean age-rating artwork, not merely Korean-language support in overseas editions.
with v(k,u,src) as(values
('kr-switch-jp-core-0001','https://mstatic1.e-himart.co.kr/contents/goods/00/00/30/61/37/0000306137__HAC-P-AAAAA-KOR__M_640_640.jpg','https://www.e-himart.co.kr/app/goods/goodsDetail?goodsNo=0000306137'),
('kr-switch-jp-core-0008','https://asset.m-gs.kr/prod/1077405722/1/550','https://m.gsshop.com/prd/prd.gs?prdid=1077405722'),
('kr-switch-jp-core-0048','https://img.danuri.io/catalog-image/428/467/006/6fff47b350c64a828cc7cb3aefdc9bd0.jpg?_v=20260421183233&shrink=360%3A360','https://prod.danawa.com/info/?pcode=6467428'),
('kr-switch-jp-core-0079','https://daewonshop.cdn-nhncommerce.com/20231226/111910.541180000/%EB%B3%84%EC%9D%98%EC%BB%A4%EB%B9%84%20%EB%94%94%EC%8A%A4%EC%BB%A4%EB%B2%84%EB%A6%AC.jpg','https://www.daewonshop.com/product/detail/113129917'),
('kr-switch-jp-core-0093','https://img.danuri.io/catalog-image/058/488/014/d8489059479643c0b0d7debfa2a9e7e5.jpg?_v=20260418100206&shrink=360%3A360','https://prod.danawa.com/info/?pcode=14488058'),
('kr-switch-jp-core-0100','https://img.danuri.io/catalog-image/775/661/027/73c70fe2cd534c4d849574ec59d156cc.jpg?_v=20260420014902&shrink=360%3A360','https://prod.danawa.com/info/?pcode=27661775'),
('kr-switch2-jp-core-002-0001','https://img.danuri.io/catalog-image/987/136/088/507194aaee4d4f8cbc1114abd7a64384.jpg','https://prod.danawa.com/info/?pcode=88136987'),
('kr-switch2-jp-core-002-0005','https://image.coupangcdn.com/image/vendor_inventory/82a6/a8be131e996b499f145d833d33e9a5c4f48758ddaca1aef691b023f13e1d.jpg','https://www.coupang.com/vp/products/8882880328')
)
update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.src]) x) from v where e.source_key=v.k and e.region='KR' and coalesce(e.cover_url,'')='';