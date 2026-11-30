-- Verified package images from the actual retail listings.
with v(k,u,s) as(values
('kr-3ds-bulk2-003','https://img.danawa.com/prod_img/500000/451/459/img/3459451_1.jpg?_v=20151001092455','https://prod.danawa.com/info/?pcode=3459451'),
('kr-3ds-0050','https://thumbnail.coupangcdn.com/thumbnails/remote/492x492ex/image/vendor_inventory/5a85/b07427e229fbefb384e2b086b9d00842cfb50b019df83ac1fbfeb4d90804.jpg','https://www.coupang.com/vp/products/8222887272'))
update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.s]) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.cover_url,'') is null;
-- Korean eShop download only, no Korean physical box.
update game_editions set format='다운로드',edition_name='한국 다운로드판 · 영어/일본어',source_urls=array(select distinct x from unnest(coalesce(source_urls,array[]::text[])||array['https://www.readonly.wiki/w/메트로이드%20사무스%20리턴즈','https://github.com/hax0kartik/3dsdb/blob/master/xmls/titlelist_KR.xml']) x) where source_key='kr-3ds-0044' and region='KR';
-- Happy Home Designer was never released domestically; retain Japanese master and candidate history.
update korea_release_candidates set match_status='excluded',source_url='https://seore.org/w/동물의%20숲:%20해피%20홈%20디자이너?rev=53' where id='kr-3ds-0039' and not exists(select 1 from collection_items c join game_editions e on c.edition_id=e.id where e.source_key='kr-3ds-0039');
delete from game_editions e where e.source_key='kr-3ds-0039' and e.region='KR' and not exists(select 1 from collection_items c where c.edition_id=e.id);
update games g set korea_released=false where catalog_key='3ds-curated-0056' and not exists(select 1 from game_editions e where e.game_id=g.id and e.region='KR');