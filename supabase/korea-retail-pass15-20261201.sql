-- Retail listing codes, retaining KOR suffix only where explicitly reported.
with v(k,c,s) as(values ('kr-switch-jp-core-0008','HAC-P-AAACA-KOR','https://msecure.e-himart.co.kr/app/display/homeApplianceCate?cateNo=1122030800'),
('kr-switch-jp-core-0028','HAC-P-AAABA-KOR','https://msecure.e-himart.co.kr/app/display/homeApplianceCate?cateNo=1122030800'),
('kr-switch-jp-core-0091','HAC-P-A2JYA-KOR','https://msecure.e-himart.co.kr/app/display/homeApplianceCate?cateNo=1122030800'),
('kr-switch-jp-core-0079','HAC-P-ARZGA-KOR','https://msecure.e-himart.co.kr/app/display/homeApplianceCate?cateNo=1122030800'),
('kr-switch-jp-core-0043','HAC-P-ALZAA-KOR','https://msecure.e-himart.co.kr/app/display/homeApplianceCate?cateNo=1122030800'),
('kr-switch-jp-core-0100','HAC-P-AQMXA','https://m.auction.co.kr/n/list?category=15200100&f=b%3A35688&k=0&p=1&s=4'),
('kr-switch-jp-core-0004','HAC-P-AABPA','https://m.auction.co.kr/n/list?category=15200100&f=b%3A35688&k=0&p=1&s=4')) update game_editions e set product_code=v.c,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.s]) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.product_code,'') is null;
-- Retail and indexed Korean cover image associations; Nintendogs Shiba/French references are sourced from the labeled image index and still need live visual validation.
with v(k,u,s) as(values ('kr-3ds-0011','https://img.danawa.com/prod_img/500000/840/464/img/2464840_1.jpg?_v=20170407093037','https://prod.danawa.com/info/?pcode=2464840'),
('kr-bulk3-3ds-curated-0001','https://timg.danawa.com/1802534_1.jpg','https://www.namu.moe/w/닌텐독스%20%2B%20캣츠'),
('kr-3ds-0012','https://file.thisisgame.com/20121011101310_3539.jpg','https://www.namu.moe/w/닌텐독스%20%2B%20캣츠'),
('kr-existing-switch-jp-core-0075','https://static.megamart.com/product/image/1348/13488710/13488710_1_960.jpg','https://www.megamart.com/product/13488710'),
('kr-existing-switch-jp-core-0076','https://contents.kyobobook.co.kr/sih/fit-in/600x0/gift/pdt/1728/hot1637218094580.jpg','https://hottracks.kyobobook.co.kr/ht/gift/detail/2310045376298')) update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.s]) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.cover_url,'') is null returning e.source_key;