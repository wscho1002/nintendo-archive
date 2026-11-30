-- Requires korea_release_candidate_excluded_status migration.
begin;
-- Korean retail releases, including officially distributed foreign-language editions.
with v(k,t,d,u,n) as(values ('switch-jp-core-0006','Splatoon 2','2019-05-02','https://www.nintendo.com/kr/switch/detail/aab6b/','한국 정발 · 외국어판'),
('switch-jp-core-002-0032','Fire Emblem Warriors','2018-04-03','https://www.nintendo.com/kr/switch/detail/adxhb/','한국 정발 · 외국어판'),
('switch-jp-core-0020','Sushi Striker: The Way of Sushido','2018-06-08','https://www.nintendo.com/kr/switch/detail/ala2b/','한국 정발 · 외국어판'),
('switch-jp-core-002-0036','케이던스 오브 하이랄: 크립트 오브 더 네크로댄서 feat. 젤다의 전설','2020-10-23','https://www.nintendo.com/kr/switch/detail/aswbb/','한국판'),
('switch-jp-core-0109','Nintendo World Championships NES Edition','2024-07-18','https://www.nintendo.com/kr/software/switch?sftab=package&spage=5','한국 정발'))
insert into game_editions(game_id,region,edition_name,local_title,release_date,format,local_publisher,source_key,source_urls)
select g.id,'KR',v.n,v.t,v.d::date,'패키지','한국닌텐도','kr-audit-'||v.k,array[v.u] from v join games g on g.catalog_key=v.k
where not exists(select 1 from game_editions e where e.game_id=g.id and e.region='KR') on conflict(source_key) do nothing;
with v(k,t,d,u,n) as(values ('switch-jp-core-0006','Splatoon 2','2019-05-02','https://www.nintendo.com/kr/switch/detail/aab6b/','한국 정발 · 외국어판'),
('switch-jp-core-002-0032','Fire Emblem Warriors','2018-04-03','https://www.nintendo.com/kr/switch/detail/adxhb/','한국 정발 · 외국어판'),
('switch-jp-core-0020','Sushi Striker: The Way of Sushido','2018-06-08','https://www.nintendo.com/kr/switch/detail/ala2b/','한국 정발 · 외국어판'),
('switch-jp-core-002-0036','케이던스 오브 하이랄: 크립트 오브 더 네크로댄서 feat. 젤다의 전설','2020-10-23','https://www.nintendo.com/kr/switch/detail/aswbb/','한국판'),
('switch-jp-core-0109','Nintendo World Championships NES Edition','2024-07-18','https://www.nintendo.com/kr/software/switch?sftab=package&spage=5','한국 정발'))
insert into korea_release_candidates(id,platform_id,title_ko,release_date,suggested_catalog_key,publisher,source_url,game_id,match_status)
select 'kr-audit-'||v.k,g.platform_id,v.t,v.d::date,v.k,'한국닌텐도',v.u,g.id,'linked' from v join games g on g.catalog_key=v.k
on conflict(id) do update set match_status='linked',game_id=excluded.game_id;
with v(k,t,d,u,n) as(values ('switch-jp-core-0006','Splatoon 2','2019-05-02','https://www.nintendo.com/kr/switch/detail/aab6b/','한국 정발 · 외국어판'),
('switch-jp-core-002-0032','Fire Emblem Warriors','2018-04-03','https://www.nintendo.com/kr/switch/detail/adxhb/','한국 정발 · 외국어판'),
('switch-jp-core-0020','Sushi Striker: The Way of Sushido','2018-06-08','https://www.nintendo.com/kr/switch/detail/ala2b/','한국 정발 · 외국어판'),
('switch-jp-core-002-0036','케이던스 오브 하이랄: 크립트 오브 더 네크로댄서 feat. 젤다의 전설','2020-10-23','https://www.nintendo.com/kr/switch/detail/aswbb/','한국판'),
('switch-jp-core-0109','Nintendo World Championships NES Edition','2024-07-18','https://www.nintendo.com/kr/software/switch?sftab=package&spage=5','한국 정발'))
update games g set korea_released=true,source_urls=array(select distinct x from unnest(coalesce(g.source_urls,array[]::text[])||array[v.u]) x) from v where g.catalog_key=v.k;
with v(k,d,u) as(values ('kr-existing-switch-jp-core-0050','2020-05-29','https://www.nintendo.com/kr/switch/aubqa/products/soft.html'),
('kr-existing-switch2-jp-core-002-0020','2026-07-02','https://www.nintendo.com/kr/games/switch2/abgwa/products/soft.html'),
('kr-existing-switch2-jp-pikmin4-edition','2026-11-12','https://www.nintendo.com/kr/news/article/AdHxrsc7IHNK8ssdoMX60'))
update game_editions e set release_date=v.d::date,edition_name='한국판',local_publisher=coalesce(e.local_publisher,'한국닌텐도'),source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.u]) x) from v where e.source_key=v.k and e.region='KR' and e.release_date is null;
with v(k,d,u) as(values ('kr-existing-switch-jp-core-0050','2020-05-29','https://www.nintendo.com/kr/switch/aubqa/products/soft.html'),
('kr-existing-switch2-jp-core-002-0020','2026-07-02','https://www.nintendo.com/kr/games/switch2/abgwa/products/soft.html'),
('kr-existing-switch2-jp-pikmin4-edition','2026-11-12','https://www.nintendo.com/kr/news/article/AdHxrsc7IHNK8ssdoMX60'))
update korea_release_candidates c set release_date=v.d::date,source_url=v.u,publisher=coalesce(c.publisher,'한국닌텐도') from v where c.id=v.k and c.release_date is null;
with v(k,u) as(values ('kr-ds-0052','https://seore.org/w/젤다의%20전설%20대지의%20기적?rev=132'),
('kr-3ds-0049','https://seore.org/w/마리오%26루이지%20RPG%203%20DX'),
('kr-3ds-0046','https://seore.org/w/메이드%20인%20와리오%20고져스?rev=31'),
('kr-3ds-0045','https://namu.moe/w/Nintendo%20Switch/대한민국'))
update korea_release_candidates c set match_status='excluded',source_url=v.u from v where c.id=v.k and c.game_id is null and c.match_status in ('pending','review');
commit;