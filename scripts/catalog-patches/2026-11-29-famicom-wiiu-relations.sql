-- 2026-11-29 Famicom identity, Wii U release formats, and Switch 2 relationships.
with game_input(catalog_key,cover_url,source_urls) as (
  values
    ('fc-list-0276',null,array['https://futaman.futabanet.jp/articles/-/132838?page=2','https://consoledictionary.com/games/281']),
    ('fc-list-0860',null,array['https://futaman.futabanet.jp/articles/-/132838?page=2','https://fc.game-kit.net/fc-db/fc-d/?fc-id=860']),
    ('wiiu-curated-0028',null,array['https://www.nintendo.co.jp/wiiu/arsj/index.html']),
    ('wiiu-curated-0038','https://www.nintendo.co.jp/wiiu/awsj/img/pkg_img.png',array['https://www.nintendo.co.jp/wiiu/awsj/index.html']),
    ('wiiu-curated-0090',null,array['https://www.nintendo.com/jp/topics/article/7be4e4bc-1d7b-11e6-8360-063b7ac45a6d','https://www.nintendo.com/jp/topics/article/3e95bff1-974f-11e5-87cc-0a6d14145cb1'])
), proposed_games as (
  select g.id,coalesce(nullif(btrim(g.cover_url),''),i.cover_url) cover_url,
    array(select distinct url from unnest(coalesce(g.source_urls,'{}') || i.source_urls) as u(url) where url is not null order by url) source_urls
  from games g join game_input i using (catalog_key)
), updated as (
  update games g set cover_url=i.cover_url,source_urls=i.source_urls
  from proposed_games i where g.id=i.id
    and (g.cover_url,g.source_urls) is distinct from (i.cover_url,i.source_urls)
  returning g.catalog_key
), edition_input(catalog_key,edition_name,release_date,product_code,format,source_urls) as (
  values
    ('wiiu-curated-0028','다운로드 추가 콘텐츠',date '2013-06-19',null,'다운로드',array['https://www.nintendo.co.jp/wiiu/arsj/index.html']),
    ('wiiu-curated-0038','다운로드판',date '2013-10-30',null,'다운로드',array['https://www.nintendo.co.jp/wiiu/awsj/index.html']),
    ('wiiu-curated-0090','다운로드판',date '2015-12-17',null,'다운로드',array['https://www.nintendo.com/jp/topics/article/3e95bff1-974f-11e5-87cc-0a6d14145cb1']),
    ('wiiu-curated-0090','일본 패키지판',date '2016-06-23','WUP-P-AUMJ','디스크',array['https://www.nintendo.com/jp/topics/article/7be4e4bc-1d7b-11e6-8360-063b7ac45a6d','https://www.neowing.co.jp/product/WUP-P-AUMJ'])
), added_editions as (
  insert into game_editions(game_id,region,edition_name,release_date,product_code,format,source_urls)
  select g.id,'JP',i.edition_name,i.release_date,i.product_code,i.format,i.source_urls
  from games g join edition_input i using (catalog_key)
  where not exists(select 1 from game_editions e where e.game_id=g.id and e.region='JP'
    and (e.edition_name=i.edition_name or (i.product_code is not null and e.product_code=i.product_code)))
  returning game_id
), relation_input(switch_key,switch2_key) as (
  values ('switch-jp-core-0115','switch2-jp-core-002-0015'),
         ('switch-jp-core-0050','switch2-jp-core-002-0019'),
         ('switch-jp-core-0010','switch2-jp-core-002-0022')
), added_relations as (
  insert into game_relations(from_game_id,to_game_id,relation_type,note)
  select a.id,b.id,'related','Nintendo Switch 2 Edition · 일본 닌텐도 공식 안내의 업그레이드 패스 대응작'
  from relation_input i join games a on a.catalog_key=i.switch_key join games b on b.catalog_key=i.switch2_key
  where not exists(select 1 from game_relations r where (r.from_game_id,r.to_game_id) in ((a.id,b.id),(b.id,a.id)))
  on conflict do nothing
  returning from_game_id
)
select (select count(*) from updated) games_updated, (select count(*) from added_editions) editions_added,
       (select count(*) from added_relations) relations_added;
