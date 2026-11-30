-- Match ten remaining explicit Korean eShop aliases. CTR-N codes are catalog identifiers.
with v(k,c) as(values ('kr-3ds-0033','CTR-P-AXCK'),
('kr-3ds-extra-3ds-jp-2015-0063','CTR-P-BLSK'),
('kr-bulk3-final-3ds-jp-2016-0039','CTR-P-BLWK'),
('kr-3ds-0005','CTR-P-ACMK'),
('kr-3ds-0051','CTR-N-BGXK'),
('kr-bulk3-3ds-jp-2014-0065','CTR-N-BAMK'),
('kr-3ds-0010','CTR-N-AQEK'),
('kr-bulk4b-3ds-jp-2015-0032','CTR-N-AY6A'),
('kr-bulk3-3ds-jp-2015-0052','CTR-N-BCPK'),
('kr-3ds-0043','CTR-N-BRCK')) update game_editions e set product_code=v.c,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array['https://github.com/hax0kartik/3dsdb/blob/master/xmls/titlelist_KR.xml']) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.product_code,'') is null;
-- Korean retail box photographs, matched against visible Korean ratings.
with v(k,u,s) as(values ('kr-3ds-bulk2-019','https://image.xportsnews.com/contents/images/upload/article/2015/1201/1448927699482.jpg','https://www.xportsnews.com/article/664533'),('kr-3ds-bulk2-021','https://i.ebayimg.com/images/g/GbcAAOSwhgFoKljJ/s-l500.jpg','https://www.ebay.ca/itm/395453430508'))
update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.s]) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.cover_url,'') is null;
-- Physical in Japan, download only in Korea; do not count as physical Korean packages.
with v(k,n,d,c) as(values ('kr-3ds-ever-oasis-en','한국 다운로드판 · 영어','2017-06-26'::date,'CTR-N-BAGE'),('kr-3ds-ever-oasis-ja','한국 다운로드판 · 일본어','2017-07-13'::date,'CTR-N-BAGJ'))
insert into game_editions(game_id,region,edition_name,local_title,release_date,format,product_code,local_publisher,source_key,source_urls)
select g.id,'KR',v.n,'Ever Oasis',v.d,'다운로드',v.c,'한국닌텐도',v.k,array['https://github.com/hax0kartik/3dsdb/blob/master/xmls/titlelist_KR.xml','https://namu.moe/w/닌텐도%203DS/게임%20목록/정식%20발매'] from v cross join games g where g.catalog_key='3ds-jp-late-001-0007' on conflict(source_key) do nothing;
update games g set korea_released=true where catalog_key='3ds-jp-late-001-0007' and exists(select 1 from game_editions e where e.game_id=g.id and e.region='KR');