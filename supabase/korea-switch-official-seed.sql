insert into public.korea_release_candidates(id,platform_id,title_ko,release_date,suggested_catalog_key,publisher,source_url) values
('kr-switch-jp-core-0001','switch','젤다의 전설 브레스 오브 더 와일드','2018-02-01','switch-jp-core-0001','한국닌텐도','https://www.nintendo.com/kr/switch/detail/aaaaa/'),
('kr-switch-jp-core-0004','switch','마리오 카트 8 디럭스','2017-12-15','switch-jp-core-0004','한국닌텐도','https://www.nintendo.com/kr/news/article/Vy9hOUhmZFc0NzJkbzQxc0h4RHJXUT09'),
('kr-switch-jp-core-0012','switch','마리오 + 래비드 킹덤 배틀','2018-01-18','switch-jp-core-0012','한국닌텐도','https://www.nintendo.com/kr/news/article/Vy9hOUhmZFc0NzJkbzQxc0h4RHJXUT09'),
('kr-switch-jp-core-0009','switch','Snipperclips Plus: Cut it out, together!','2018-02-08','switch-jp-core-0009','한국닌텐도','https://www.nintendo.com/kr/news/article/Vy9hOUhmZFc0NzJkbzQxc0h4RHJXUT09'),
('kr-switch-jp-core-002-0033','switch','젤다무쌍 하이랄의 전설들 DX','2018-03-22','switch-jp-core-002-0033','KOEI TECMO GAMES','https://www.nintendo.com/kr/software/switch?sftab=package&spage=27'),
('kr-switch-jp-core-0079','switch','별의 커비 디스커버리','2022-03-25','switch-jp-core-0079','한국닌텐도','https://www.nintendo.com/kr/switch/ranking/ranking_2022_full.html'),
('kr-switch-jp-core-0084','switch','스플래툰 3','2022-09-09','switch-jp-core-0084','한국닌텐도','https://www.nintendo.com/kr/switch/ranking/ranking_2022_full.html'),
('kr-switch-jp-core-002-0031','switch','리듬 천국 미라클 스타즈','2026-07-02','switch-jp-core-002-0031','한국닌텐도','https://www.nintendo.com/kr/software/switch'),
('kr-switch-jp-core-002-0030','switch','친구모아 아일랜드 두근두근 라이프','2026-04-16','switch-jp-core-002-0030','한국닌텐도','https://www.nintendo.com/kr/software/switch'),
('kr-switch-jp-core-0114','switch','동키콩 리턴즈 HD','2025-01-16','switch-jp-core-0114','한국닌텐도','https://www.nintendo.com/kr/software/switch'),
('kr-switch-jp-core-0112','switch','슈퍼 마리오 파티 잼버리','2024-10-17','switch-jp-core-0112','한국닌텐도','https://www.nintendo.com/kr/software/switch'),
('kr-switch-jp-core-0100','switch','Super Mario Bros. Wonder(슈퍼 마리오브라더스 원더)','2023-10-20','switch-jp-core-0100','한국닌텐도','https://www.nintendo.com/kr/software/switch'),
('kr-switch-jp-core-0093','switch','젤다의 전설 티어스 오브 더 킹덤','2023-05-12','switch-jp-core-0093','한국닌텐도','https://www.nintendo.com/kr/software/switch'),
('kr-switch-jp-core-0080','switch','Nintendo Switch Sports','2022-04-29','switch-jp-core-0080','한국닌텐도','https://www.nintendo.com/kr/software/switch'),
('kr-switch-jp-core-0048','switch','모여봐요 동물의 숲','2020-03-20','switch-jp-core-0048','한국닌텐도','https://www.nintendo.com/kr/software/switch'),
('kr-switch2-jp-core-002-0001','switch2','마리오 카트 월드','2025-06-05','switch2-jp-core-002-0001','한국닌텐도','https://www.nintendo.com/kr/games/index.html'),
('kr-switch2-jp-core-002-0005','switch2','동키콩 바난자','2025-07-17','switch2-jp-core-002-0005','한국닌텐도','https://www.nintendo.com/kr/games/index.html'),
('kr-switch2-jp-core-002-0008','switch2','별의 커비 디스커버리 Nintendo Switch 2 Edition + 스타리 월드','2025-08-28','switch2-jp-core-002-0008','한국닌텐도','https://www.nintendo.com/kr/games/index.html'),
('kr-switch2-jp-core-002-0024','switch2','Nintendo Switch Sports Resort','2026-10-22','switch2-jp-core-002-0024','한국닌텐도','https://www.nintendo.com/kr/news/article/6JYDmv0HypBWeBdYvRtjq2')
on conflict(id) do nothing;
update public.korea_release_candidates c set game_id=g.id,match_status='linked' from public.games g where c.platform_id in ('switch','switch2') and c.suggested_catalog_key=g.catalog_key and c.game_id is null;
insert into public.game_editions(game_id,region,edition_name,release_date,format,source_urls,local_title,local_publisher,source_key) select game_id,'KR','한국 정발판',release_date,'패키지',array[source_url],title_ko,publisher,id from public.korea_release_candidates where platform_id in ('switch','switch2') and match_status='linked' on conflict(source_key) do nothing;
update public.games g set korea_released=true,title_ko=c.title_ko,title_ko_kind='official' from public.korea_release_candidates c where c.platform_id in ('switch','switch2') and c.match_status='linked' and g.id=c.game_id;