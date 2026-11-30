-- Officially documented limited editions containing the game; no standalone merchandise.
with v(k,n,s) as(values ('kr-switch-jp-core-0036','Fódlan Collection (한정판)','https://www.nintendo.com/kr/switch/anvya/products/soft.html'),
('kr-existing-switch-jp-core-0073','스페셜 에디션','https://www.nintendo.com/kr/switch/ayl8a/products/soft.html'),
('kr-bulk3-switch-jp-core-0085','트리니티 마스커레이드 에디션','https://www.nintendo.com/kr/switch/axb7a/products/soft.html'),
('kr-switch-jp-core-0089','Elyos Collection (엘레오스 컬렉션)','https://www.nintendo.com/kr/switch/ayfna/products/soft.html'))
insert into game_editions(game_id,region,edition_name,local_title,release_date,format,local_publisher,source_key,source_urls)
select e.game_id,'KR',v.n,e.local_title,e.release_date,e.format,coalesce(e.local_publisher,'한국닌텐도'),e.source_key||'-limited',array[v.s] from v join game_editions e on e.source_key=v.k and e.region='KR' where not exists(select 1 from game_editions z where z.game_id=e.game_id and z.region='KR' and z.edition_name=v.n) on conflict(source_key) do nothing returning source_key,edition_name;