-- 2026-12-01 whole-catalog audit corrections. Preserve game and existing edition IDs.
-- Explicit internal developer credits only; no subsidiary or uncertain co-development inference.
begin;
update public.games set nintendo_developed=true
where nintendo_developed is distinct from true
and lower(btrim(developer)) in ('nintendo','nintendo ead','nintendo ead tokyo','nintendo epd','nintendo r&d1','nintendo r&d2','nintendo r&d3','nintendo r&d4','nintendo spd','任天堂');
-- 1991 JVC/Victor version, not the different 1987 Namco game.
update public.games set developer='Lucasfilm Games / Beam Software',
source_urls=array(select distinct s from unnest(coalesce(source_urls,'{}'::text[])||array['https://www.mobygames.com/game/6986/star-wars/credits/nes/','https://www.mobygames.com/game/6986/star-wars/','https://vgmpf.com/Wiki/index.php?title=Star_Wars%3A_Lucasfilm_Games_%28NES%29']) s)
where catalog_key='fc-list-0860' and developer='Namco' and release_jp='1991-11-15';
-- The two individual Switch games are digital releases; the cartridge belongs to the combined product.
update public.game_editions e set format='다운로드',edition_name='일본 개별 다운로드판',product_code=null,local_title=g.title_ja,
source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||array['https://www.nintendo.com/jp/switch/bpdpa/products/soft.html']) s)
from public.games g where e.game_id=g.id and e.region='JP' and e.product_code='HAC-P-BPDPA' and g.catalog_key in ('switch-jp-core-0116','switch-jp-core-0117');
update public.game_editions e set product_code='HAC-P-BPDPA',source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||array['https://www.nintendo.com/jp/switch/bpdpa/products/soft.html']) s)
from public.games g where e.game_id=g.id and g.catalog_key='switch-bundle-galaxy-1-2' and e.region='JP' and e.format='카트리지' and e.product_code is null;
-- Already-catalogued Nintendo digital titles: complete confirmed regional records; no additional games.
insert into public.game_editions(game_id,region,edition_name,release_date,format,local_title,local_publisher,source_key,source_urls)
select g.id,v.region,v.edition,v.release_date::date,'다운로드',case when v.region='KR' then g.title_ko else g.title_ja end,
case when v.region='KR' then '한국닌텐도' else 'Nintendo' end,v.source_key,array[v.url]
from (values
('switch-jp-core-0116','KR','한국 개별 다운로드판','2025-10-02','kr-audit-20261201-galaxy1-dl','https://www.nintendo.com/kr/switch/bpdpa/products/soft.html'),
('switch-jp-core-0117','KR','한국 개별 다운로드판','2025-10-02','kr-audit-20261201-galaxy2-dl','https://www.nintendo.com/kr/switch/bpdpa/products/soft.html'),
('switch-jp-core-0059','KR','한국 다운로드판','2020-11-03','kr-audit-20261201-ufo-dl','https://www.nintendo.com/kr/switch/detail/azd8a/'),
('switch-bundle-galaxy-1-2','KR','한국 다운로드 합본판','2025-10-02','kr-audit-20261201-galaxy-bundle-dl','https://www.nintendo.com/kr/switch/bpdpa/products/soft.html'),
('switch-bundle-galaxy-1-2','JP','일본 다운로드 합본판','2025-10-02','jp-audit-20261201-galaxy-bundle-dl','https://www.nintendo.com/jp/switch/bpdpa/products/soft.html')
) v(catalog_key,region,edition,release_date,source_key,url) join public.games g on g.catalog_key=v.catalog_key
where not exists(select 1 from public.game_editions e where e.game_id=g.id and e.region=v.region and e.format='다운로드')
on conflict do nothing;
commit;