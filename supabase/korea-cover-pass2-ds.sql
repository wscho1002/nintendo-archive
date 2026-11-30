-- Distinct Korean Labrador release, not Japan-only Shiba. Existing edition UUID retained.
insert into public.games(catalog_key,platform_id,title_ko,title_ja,title_en,title_ko_kind,japan_released,korea_released,release_precision,publisher,developer,nintendo_published,nintendo_developed,release_format,source_urls)
select 'kr-nintendogs-labrador','ds','닌텐독스 래브라도 & 친구들','','Nintendogs - Labrador & Friends','official',false,true,'unknown','Nintendo','Nintendo EAD',true,true,'카트리지',array['https://www.inven.co.kr/webzine/news/?news=10572&vtype=pc','https://librewiki.net/wiki/닌텐도_DS_게임_목록/대한민국_정식_발매']
where exists(select 1 from korea_release_candidates where id='kr-bulk3-ds-list-0029') on conflict(catalog_key) do nothing;
update game_editions ed set game_id=g.id,local_title='닌텐독스 래브라도 & 친구들',source_urls=array['https://www.inven.co.kr/webzine/news/?news=10572&vtype=pc','https://librewiki.net/wiki/닌텐도_DS_게임_목록/대한민국_정식_발매'] from games g where g.catalog_key='kr-nintendogs-labrador' and ed.source_key='kr-bulk3-ds-list-0029' and ed.region='KR';
update korea_release_candidates c set game_id=g.id,suggested_catalog_key=g.catalog_key,title_ko='닌텐독스 래브라도 & 친구들',source_url='https://www.inven.co.kr/webzine/news/?news=10572&vtype=pc' from games g where g.catalog_key='kr-nintendogs-labrador' and c.id='kr-bulk3-ds-list-0029';
update games set korea_released=false,title_ko_kind='translated' where catalog_key='ds-list-0029' and not exists(select 1 from game_editions e where e.game_id=games.id and e.region='KR');
with v(k,t) as(values ('kr-ds-0011','닌텐독스 닥스훈트 & 친구들'),('kr-ds-0012','닌텐독스 치와와 & 친구들'))
update korea_release_candidates c set title_ko=v.t,source_url='https://www.inven.co.kr/webzine/news/?news=10572&vtype=pc' from v where c.id=v.k;
with v(k,t) as(values ('kr-ds-0011','닌텐독스 닥스훈트 & 친구들'),('kr-ds-0012','닌텐독스 치와와 & 친구들'))
update game_editions ed set local_title=v.t,source_urls=array(select distinct x from unnest(coalesce(ed.source_urls,array[]::text[])||array['https://www.inven.co.kr/webzine/news/?news=10572&vtype=pc']) x) from v where ed.source_key=v.k;
update games g set title_ko=c.title_ko,title_ko_kind='official' from korea_release_candidates c where c.game_id=g.id and c.id in ('kr-ds-0011','kr-ds-0012');
insert into game_series(game_id,series_id,entry_kind) select g.id,gs.series_id,'parallel' from games g join games j on j.catalog_key='ds-list-0029' join game_series gs on gs.game_id=j.id where g.catalog_key='kr-nintendogs-labrador' on conflict do nothing;
with v(k,u) as(values ('kr-ds-0053','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Moyeora!%20Kirby%20(Korea).png'),
('kr-ds-0044','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Layton%20Gyosuwa%20Angmaui%20Sangja%20(Korea)%20%5Bb%5D.png'),
('kr-ds-0048','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Layton%20Gyosuwa%20Isanghan%20Maeul%20(Korea)%20%5Bb%5D.png'),
('kr-ds-bulk2-083','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Pucca%20-%20Power%20Up%20(Korea).png'),
('kr-ds-0012','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Nintendogs%20-%20Chihuahua%20_%20Chingudeul%20(Korea).png'),
('kr-ds-0011','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Nintendogs%20-%20Dachshund%20_%20Chingudeul%20(Korea).png'),
('kr-bulk3-ds-list-0029','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Nintendogs%20-%20Labrador%20_%20Chingudeul%20(Korea).png'),
('kr-ds-0029','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Hotel%20Duskui%20Bimil%20(Korea)%20%5Bb%5D.png'),
('kr-ds-bulk2-025','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Yu-Gi-Oh!%20-%20World%20Championship%202008%20(Korea)%20(En%2CJa%2CKo).png'),
('kr-ds-bulk2-074','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Yu-Gi-Oh!%205D''s%20-%20World%20Championship%202010%20-%20Reverse%20of%20Arcadia%20(Korea)%20(En%2CJa%2CKo).png'),
('kr-ds-bulk2-086','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Yu-Gi-Oh!%205D''s%20-%20World%20Championship%202011%20-%20Over%20the%20Nexus%20(Korea)%20(En%2CJa%2CKo).png')) update game_editions ed set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(ed.source_urls,array[]::text[])||array['https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/']) x) from v where ed.source_key=v.k and ed.region='KR' and coalesce(ed.cover_url,'')='';
