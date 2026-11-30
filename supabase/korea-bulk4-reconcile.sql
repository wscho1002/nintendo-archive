-- Evidence-backed regional additions; preserve all personal records and edition UUIDs.
with v(k,t,d,u,pub) as(values ('ds-list-0143','삼국지DS','2007-09-13','https://librewiki.net/wiki/닌텐도_DS_게임_목록/대한민국_정식_발매','코에이코리아'),
('switch-jp-core-0016','Nintendo Labo Toy-Con 01: 버라이어티 키트','2019-01-17','https://www.nintendo.com/kr/interview/awuxa/','한국닌텐도'),
('switch-jp-core-0017','Nintendo Labo Toy-Con 02: 로봇 키트','2019-07-18','https://www.nintendo.com/kr/news/article/OGY5RnNHYnU4dS9tSDNNNzJ6dDNyQT09','한국닌텐도'),
('switch-jp-core-0023','Nintendo Labo Toy-Con 03: 드라이브 키트','2019-07-18','https://www.nintendo.com/kr/news/article/OGY5RnNHYnU4dS9tSDNNNzJ6dDNyQT09','한국닌텐도'),
('switch-jp-core-0032','Nintendo Labo Toy-Con 04: VR 키트','2019-04-12','https://www.nintendo.com/kr/labo/','한국닌텐도'),
('switch-jp-core-0018','동키콩 트로피컬 프리즈','2018-05-03','https://www.nintendo.com/kr/switch/detail/afwta/','한국닌텐도'),
('switch-jp-core-0022','Captain Toad: Treasure Tracker','2018-07-13','https://www.nintendo.com/kr/software/switch?sftab=package&spage=26','한국닌텐도'),
('switch-jp-core-0035','MARVEL ULTIMATE ALLIANCE 3: The Black Order','2019-07-19','https://www.nintendo.com/kr/switch/detail/apy2a/','한국닌텐도'),
('switch-jp-core-0051','세계 게임전집 51','2025-08-21','https://www.nintendo.com/kr/switch/as7ta/products/soft.html','한국닌텐도'),
('switch-jp-core-0077','말랑말랑 두뇌학원','2021-12-03','https://www.nintendo.com/kr/switch/azlsa/products/soft.html','한국닌텐도'),
('switch-jp-core-002-0035','파이어 엠블렘 무쌍 풍화설월','2022-06-24','https://www.nintendo.com/kr/switch/fe_fs/','한국닌텐도'),
('switch-jp-core-0118','Pokémon LEGENDS Z-A','2025-10-16','https://www.nintendo.com/kr/software/switch?sftab=package&spage=3','한국닌텐도'),
('switch2-jp-core-002-0010','젤다무쌍 봉인 전기','2025-11-06','https://www.nintendo.com/kr/games/switch2/lineup?spage=13','한국닌텐도'),
('switch2-jp-core-002-0011','커비의 에어 라이더','2025-11-20','https://www.nintendo.com/kr/games/switch2/lineup?spage=12','한국닌텐도'),
('switch2-jp-core-002-0013','모여봐요 동물의 숲 Nintendo Switch 2 Edition','2026-01-15','https://www.nintendo.com/kr/games/switch2/acbaa/products/soft.html','한국닌텐도'))
insert into public.korea_release_candidates(id,platform_id,title_ko,release_date,suggested_catalog_key,publisher,source_url,game_id,match_status)
select 'kr-bulk4-'||g.catalog_key,g.platform_id,v.t,v.d::date,g.catalog_key,v.pub,v.u,g.id,'linked' from v join public.games g on g.catalog_key=v.k where not exists(select 1 from public.korea_release_candidates c where c.game_id=g.id or c.suggested_catalog_key=g.catalog_key) on conflict(id) do nothing;
with v(cid,k,code,u) as(values ('kr-ds-0069','ds-list-0599','YE9K','https://d.namu.moe/w/닌텐도_DS/한국어판_목록'),
('kr-ds-0070','ds-list-0598','YE0K','https://d.namu.moe/w/닌텐도_DS/한국어판_목록'),
('kr-ds-bulk2-024','ds-list-0825',null,'https://librewiki.net/wiki/닌텐도_DS_게임_목록/대한민국_정식_발매'),
('kr-ds-bulk2-072','ds-list-1408',null,'https://librewiki.net/wiki/닌텐도_DS_게임_목록/대한민국_정식_발매'),
('kr-wii-bulk2-004','wii-jp-2008-0026',null,'https://librewiki.net/wiki/Wii_게임_목록/대한민국_정식_발매'))
update public.korea_release_candidates c set game_id=g.id,suggested_catalog_key=g.catalog_key,product_code=coalesce(v.code,c.product_code),source_url=v.u,match_status='linked' from v join public.games g on g.catalog_key=v.k where c.id=v.cid and c.game_id is null and c.platform_id=g.platform_id and not exists(select 1 from game_editions e where e.game_id=g.id and e.region='KR');
-- ONE PIECE GEARSPIRIT and Gigant Battle are different titles.
update public.game_editions e set game_id=g.id from public.games g where g.catalog_key='ds-list-0626' and e.source_key='kr-ds-bulk2-029' and e.region='KR';
update public.korea_release_candidates c set game_id=g.id,suggested_catalog_key=g.catalog_key,source_url='https://librewiki.net/wiki/닌텐도_DS_게임_목록/대한민국_정식_발매' from public.games g where g.catalog_key='ds-list-0626' and c.id='kr-ds-bulk2-029';
update public.games set title_ko='원피스 기간트 배틀!',title_ko_kind='translated',korea_released=null where catalog_key='ds-list-1668' and not exists(select 1 from game_editions e where e.game_id=games.id and e.region='KR');
-- Preserve independently documented releases as provisional; no unsupported Japan release date.
with v(cid,en,description) as(values ('kr-ds-0025',null,'스코넥 개발; 일본 대응판 검토'),
('kr-ds-0066',null,'한국판 대응작 검토'),
('kr-ds-0068',null,'한국판 대응작 검토'),
('kr-ds-bulk2-031',null,'한국판 대응작 검토'),
('kr-ds-bulk2-038',null,'한국판 대응작 검토'),
('kr-ds-bulk2-055',null,'한국판 대응작 검토'),
('kr-ds-bulk2-069',null,'한국판 대응작 검토'),
('kr-ds-bulk2-081',null,'한국판 대응작 검토'),
('kr-bulk3-extra-3',null,'한국판 대응작 검토'),
('kr-wii-0064','Rodea the Sky Soldier','Wii판 별도; 일본 대응 판본 검토'),
('kr-3ds-bulk2-011',null,'한국판 대응작 검토'))
insert into public.games(catalog_key,platform_id,title_ko,title_ja,title_en,title_ko_kind,japan_released,korea_released,release_precision,publisher,release_format,source_urls,synopsis)
select 'kr-provisional-'||c.id,c.platform_id,c.title_ko,'',v.en,'unverified',null,true,'unknown',c.publisher,case when c.platform_id='wii' then '디스크' else '카트리지' end,array[case c.platform_id when 'ds' then 'https://librewiki.net/wiki/닌텐도_DS_게임_목록/대한민국_정식_발매' when 'wii' then 'https://librewiki.net/wiki/Wii_게임_목록/대한민국_정식_발매' else 'https://d.namu.moe/w/닌텐도_3DS/한국어판_목록' end],v.description from v join public.korea_release_candidates c on c.id=v.cid where c.match_status='pending' and c.game_id is null and c.release_date is not null on conflict(catalog_key) do nothing;
update public.korea_release_candidates c set game_id=g.id,suggested_catalog_key=g.catalog_key,match_status='linked' from public.games g where g.catalog_key='kr-provisional-'||c.id and c.game_id is null;
-- Missing physical compilation and dictionary from release lists.
insert into public.korea_release_candidates(id,platform_id,title_ko,release_date,publisher,source_url) values ('kr-bulk4-wii-sports-bundle','wii','Wii Sports + Wii Sports Resort','2014-11-06','한국닌텐도','https://librewiki.net/wiki/Wii_게임_목록/대한민국_정식_발매'),('kr-bulk4-ds-dictionary','ds','TOUCH DICTIONARY 터치 딕셔너리','2007-04-23','대원C&A홀딩스','https://librewiki.net/wiki/닌텐도_DS_게임_목록/대한민국_정식_발매') on conflict(id) do nothing;
insert into public.games(catalog_key,platform_id,title_ko,title_ja,title_ko_kind,japan_released,korea_released,release_precision,publisher,release_format,source_urls)
select 'kr-provisional-'||c.id,c.platform_id,c.title_ko,'','unverified',null,true,'unknown',c.publisher,case when c.platform_id='wii' then '디스크' else '카트리지' end,array[c.source_url] from korea_release_candidates c where c.id in ('kr-bulk4-wii-sports-bundle','kr-bulk4-ds-dictionary') and c.game_id is null on conflict(catalog_key) do nothing;
update public.korea_release_candidates c set game_id=g.id,suggested_catalog_key=g.catalog_key,match_status='linked' from public.games g where g.catalog_key='kr-provisional-'||c.id and c.game_id is null;
insert into public.game_editions(game_id,region,edition_name,release_date,product_code,format,source_urls,local_title,local_publisher,source_key)
select c.game_id,'KR',case when c.id='kr-bulk4-wii-sports-bundle' then 'Nintendo Selects 합본' when g.catalog_key like 'kr-provisional-%' then '한국 정발판 · 일본판 대응 검토 중' else '한국 정발판' end,c.release_date,c.product_code,case when c.platform_id='wii' then '디스크' when c.platform_id in ('switch','switch2') then '패키지' else '카트리지' end,array[c.source_url],c.title_ko,c.publisher,c.id from korea_release_candidates c join games g on g.id=c.game_id where c.match_status='linked' and c.release_date is not null and not exists(select 1 from game_editions e where e.source_key=c.id) on conflict(source_key) do nothing;
update public.games g set korea_released=true,title_ko=c.title_ko,title_ko_kind=case when g.catalog_key like 'kr-provisional-%' then 'unverified' else 'official' end from korea_release_candidates c where c.game_id=g.id and c.match_status='linked' and (c.id like 'kr-bulk4-%' or c.id in ('kr-ds-bulk2-029','kr-ds-0069','kr-ds-0070','kr-ds-bulk2-024','kr-ds-bulk2-072','kr-wii-bulk2-004'));
insert into game_relations(from_game_id,to_game_id,relation_type,note) select b.id,g.id,'compilation','한국 정발 Wii Sports 합본 구성 작품' from games b cross join games g where b.catalog_key='kr-provisional-kr-bulk4-wii-sports-bundle' and g.catalog_key in ('wii-curated-0001','wii-curated-0040') on conflict do nothing;