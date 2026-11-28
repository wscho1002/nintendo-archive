-- Confirm existing Switch 2 Japan products and attach separate physical editions.
with game_input(catalog_key,title_ko,cover_url,source_urls) as (
  values
    ('switch2-jp-core-002-0001', null, null, array['https://www.nintendo.com/jp/games/switch2/aaaaa/products/soft.html']),
    ('switch2-jp-core-002-0005', '동키콩 바난자', null, array['https://www.nintendo.com/jp/games/switch2/aaaca/products/soft.html', 'https://www.nintendo.com/kr/games/switch2/aaaca/products/soft.html']),
    ('switch2-jp-core-002-0011', '커비의 에어 라이더', null, array['https://www.nintendo.com/jp/games/switch2/aaaba/products/soft.html', 'https://www.nintendo.com/kr/games/switch2/aaaba/products/soft.html']),
    ('switch2-jp-core-002-0014', null, null, array['https://www.nintendo.com/jp/games/switch2/aaaea/products/soft.html']),
    ('switch2-jp-core-002-0018', '요시와 신기한 도감', null, array['https://www.nintendo.com/jp/games/switch2/aakga/products/soft.html', 'https://www.nintendo.com/kr/games/switch2/aakga/products/soft.html']),
    ('switch2-jp-core-002-0024', null, null, array['https://www.nintendo.com/jp/games/switch2/aacha/products/soft.html']),
    ('switch2-jp-core-002-0025', '젤다의 전설 시간의 오카리나', null, array['https://www.nintendo.com/jp/games/switch2/aa9ja/products/soft.html', 'https://www.nintendo.com/kr/games/switch2/aa9ja/products/soft.html']),
    ('switch2-jp-pikmin4-edition', null, null, array['https://www.nintendo.com/jp/games/switch2/ampyc/products/soft.html']),
    ('switch2-jp-core-002-0006', null, null, array['https://www.nintendo.com/jp/games/switch2/a7hla/products/soft.html']),
    ('switch2-jp-core-002-0008', null, null, array['https://www.nintendo.com/jp/games/switch2/arzga/products/soft.html']),
    ('switch2-jp-core-002-0013', '모여봐요 동물의 숲 Nintendo Switch 2 Edition', null, array['https://www.nintendo.com/jp/games/switch2/acbaa/products/soft.html', 'https://www.nintendo.com/kr/games/switch2/acbaa/products/soft.html']),
    ('switch2-jp-core-002-0017', '슈퍼 마리오브라더스 원더 Nintendo Switch 2 Edition + 다 함께 방울 파크', null, array['https://www.nintendo.com/jp/games/switch2/aqmxa/products/soft.html', 'https://www.nintendo.com/kr/games/switch2/aqmxa/products/soft.html']),
    ('switch2-jp-core-002-0022', null, null, array['https://www.nintendo.com/jp/games/switch2/adeng/products/soft.html']),
    ('switch2-jp-core-002-0019', null, null, array['https://www.nintendo.com/jp/games/switch2/aubqb/products/soft.html']),
    ('switch2-jp-core-002-0012', null, null, array['https://www.nintendo.com/jp/games/switch2/bgw5a/products/soft.html']),
    ('switch2-jp-core-002-0015', null, null, array['https://www.nintendo.com/jp/games/switch2/bas6a/products/soft.html']),
    ('switch2-jp-core-002-0020', '스타폭스', null, array['https://www.nintendo.com/jp/games/switch2/abgwa/products/soft.html', 'https://www.nintendo.com/kr/games/switch2/abgwa/products/soft.html']),
    ('switch2-jp-core-002-0021', null, null, array['https://www.nintendo.com/jp/games/switch2/aadla/products/soft.html']),
    ('switch2-jp-core-002-0023', null, null, array['https://www.nintendo.com/jp/games/switch2/aacsa/products/soft.html']),
    ('switch2-jp-core-002-0003', null, null, array['https://www.nintendo.com/jp/games/zelda/botw/edition/products/soft.html']),
    ('switch2-jp-core-002-0004', null, null, array['https://www.nintendo.com/jp/games/zelda/totk/edition/products/soft.html']),
    ('switch2-jp-core-002-0009', null, null, array['https://www.pokemon.co.jp/ex/legends_z-a/ja/lineup/250722_01/']),
    ('switch2-jp-core-002-0010', '젤다무쌍 봉인 전기', null, array['https://www.gamecity.ne.jp/zelda-fuuin/jp/', 'https://www.nintendo.com/kr/games/switch2/zelda-fuuin/']),
    ('switch2-jp-core-002-0016', null, 'https://www.pocoapokemon.jp/assets/img/common/ja/img_package.webp', array['https://www.pocoapokemon.jp/ja/lineup/260227_01/']),
    ('switch2-jp-core-002-0002', null, null, array['https://www.nintendo.com/jp/games/switch2/aahea/products/soft.html']),
    ('switch2-jp-core-002-0007', 'Drag x Drive (드래그 앤드 드라이브)', null, array['https://www.nintendo.com/jp/games/switch2/aaaqa/products/soft.html', 'https://www.nintendo.com/kr/games/switch2/aaaqa/products/soft.html'])
), gtarget as (
  select g.id,coalesce(i.title_ko,g.title_ko) title_ko,
    case when i.title_ko is not null then 'official' else g.title_ko_kind end title_ko_kind,
    coalesce(nullif(btrim(g.cover_url),''),i.cover_url) cover_url,
    array(select distinct u from unnest(coalesce(g.source_urls,'{}')||i.source_urls) u order by u) source_urls
  from public.games g join game_input i using(catalog_key) where g.platform_id='switch2'
), gpatch as (
  update public.games g set title_ko=t.title_ko,title_ko_kind=t.title_ko_kind,cover_url=t.cover_url,source_urls=t.source_urls
  from gtarget t where g.id=t.id and (g.title_ko,g.title_ko_kind,g.cover_url,g.source_urls)
    is distinct from (t.title_ko,t.title_ko_kind,t.cover_url,t.source_urls) returning g.id
), edition_input(catalog_key,edition_name,release_date,product_code,format,cover_url,source_urls) as (
  values
    ('switch2-jp-core-002-0001', '일반 패키지판', '2025-06-05', 'BEE-P-AAAAA', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aaaaa/products/soft.html']),
    ('switch2-jp-core-002-0005', '일반 패키지판', '2025-07-17', 'BEE-P-AAACA', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aaaca/products/soft.html']),
    ('switch2-jp-core-002-0011', '일반 패키지판', '2025-11-20', 'BEE-P-AAABA', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aaaba/products/soft.html']),
    ('switch2-jp-core-002-0014', '일반 패키지판', '2026-02-12', 'BEE-P-AAAEA', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aaaea/products/soft.html']),
    ('switch2-jp-core-002-0018', '일반 패키지판', '2026-05-21', 'BEE-P-AAKGA', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aakga/products/soft.html']),
    ('switch2-jp-core-002-0024', '일반 패키지판', '2026-10-22', 'BEE-P-AACHA', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aacha/products/soft.html']),
    ('switch2-jp-core-002-0025', '일반 패키지판', '2026-11-05', null, '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aa9ja/products/soft.html']),
    ('switch2-jp-pikmin4-edition', '일반 패키지판', '2026-11-12', null, '패키지', null, array['https://www.nintendo.com/jp/games/switch2/ampyc/products/soft.html']),
    ('switch2-jp-core-002-0006', '일반 패키지판', '2025-07-24', null, '패키지', null, array['https://www.nintendo.com/jp/games/switch2/a7hla/products/soft.html']),
    ('switch2-jp-core-002-0008', '일반 패키지판', '2025-08-28', null, '패키지', null, array['https://www.nintendo.com/jp/games/switch2/arzga/products/soft.html']),
    ('switch2-jp-core-002-0013', '일반 패키지판', '2026-01-15', null, '패키지', null, array['https://www.nintendo.com/jp/games/switch2/acbaa/products/soft.html']),
    ('switch2-jp-core-002-0017', '일반 패키지판', '2026-03-26', null, '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aqmxa/products/soft.html']),
    ('switch2-jp-core-002-0022', '일반 패키지판', '2026-10-01', null, '패키지', null, array['https://www.nintendo.com/jp/games/switch2/adeng/products/soft.html']),
    ('switch2-jp-core-002-0019', '일반 패키지판', '2026-07-30', null, '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aubqb/products/soft.html']),
    ('switch2-jp-core-002-0012', '일반 패키지판', '2025-12-04', 'NXS-P-BGW5B', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/bgw5a/products/soft.html']),
    ('switch2-jp-core-002-0015', '일반 패키지판', '2026-04-16', null, '패키지', null, array['https://www.nintendo.com/jp/games/switch2/bas6a/products/soft.html']),
    ('switch2-jp-core-002-0020', '일반 패키지판', '2026-06-25', 'BEE-P-ABGWA', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/abgwa/products/soft.html']),
    ('switch2-jp-core-002-0021', '일반 패키지판', '2026-07-23', 'BEE-P-AADLA', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aadla/products/soft.html']),
    ('switch2-jp-core-002-0023', '일반 패키지판', '2026-09-17', 'BEE-P-AACSA', '패키지', null, array['https://www.nintendo.com/jp/games/switch2/aacsa/products/soft.html']),
    ('switch2-jp-core-002-0003', '일반 패키지판', '2025-06-05', null, '패키지', null, array['https://www.nintendo.com/jp/games/zelda/botw/edition/products/soft.html']),
    ('switch2-jp-core-002-0004', '일반 패키지판', '2025-06-05', null, '패키지', null, array['https://www.nintendo.com/jp/games/zelda/totk/edition/products/soft.html']),
    ('switch2-jp-core-002-0009', '일반 패키지판', '2025-10-16', null, '패키지', null, array['https://www.pokemon.co.jp/ex/legends_z-a/ja/lineup/250722_01/']),
    ('switch2-jp-core-002-0010', '일반 패키지판', '2025-11-06', 'BEE-P-AAGAA', '패키지', null, array['https://www.gamecity.ne.jp/zelda-fuuin/jp/', 'https://books.rakuten.co.jp/rb/18379506/']),
    ('switch2-jp-core-002-0010', 'TREASURE BOX', '2025-11-06', null, '패키지', null, array['https://www.gamecity.ne.jp/zelda-fuuin/jp/']),
    ('switch2-jp-core-002-0016', '일반 패키지판', '2026-03-05', 'POT-P-AAB5A', '키 카드', 'https://www.pocoapokemon.jp/assets/img/common/ja/img_package.webp', array['https://www.pocoapokemon.jp/ja/lineup/260227_01/', 'https://books.rakuten.co.jp/rb/18437525/']),
    ('switch2-jp-core-002-0023', 'Dagdan Collection', '2026-09-17', null, '패키지', null, array['https://www.nintendo.com/jp/topics/article/e3898bff-83d3-422a-a97d-be5ce56b6fac']),
    ('switch-jp-core-0116', '슈퍼 마리오 갤럭시 + 슈퍼 마리오 갤럭시 2 합본 패키지', '2025-10-02', 'HAC-P-BPDPA', '패키지', null, array['https://www.nintendo.com/jp/switch/bpdpa/products/soft.html', 'https://books.rakuten.co.jp/rb/18379502/']),
    ('switch-jp-core-0117', '슈퍼 마리오 갤럭시 + 슈퍼 마리오 갤럭시 2 합본 패키지', '2025-10-02', 'HAC-P-BPDPA', '패키지', null, array['https://www.nintendo.com/jp/switch/bpdpa/products/soft.html', 'https://books.rakuten.co.jp/rb/18379502/'])
), etarget as (
 select g.id game_id,i.*,
    (select e.id from public.game_editions e where e.game_id=g.id and e.region='JP'
      and (e.edition_name=i.edition_name or (i.product_code is not null and e.product_code=i.product_code))
      order by coalesce(e.product_code=i.product_code,false) desc,e.id limit 1) edition_id
 from public.games g join edition_input i using(catalog_key)
), eexisting as (
  select e.id,i.release_date::date release_date,coalesce(i.product_code,e.product_code) product_code,
    coalesce(nullif(btrim(e.cover_url),''),i.cover_url) cover_url,
    array(select distinct u from unnest(coalesce(e.source_urls,'{}')||i.source_urls) u order by u) source_urls
  from public.game_editions e join etarget i on e.id=i.edition_id
  where e.product_code is null or i.product_code is null or e.product_code=i.product_code
), epatch as (
  update public.game_editions e set release_date=i.release_date,product_code=i.product_code,cover_url=i.cover_url,source_urls=i.source_urls
  from eexisting i where i.id=e.id and (e.release_date,e.product_code,e.cover_url,e.source_urls)
    is distinct from (i.release_date,i.product_code,i.cover_url,i.source_urls) returning e.id
), enew as (
  insert into public.game_editions(game_id,region,edition_name,release_date,product_code,format,cover_url,source_urls)
  select game_id,'JP',edition_name,release_date::date,product_code,format,cover_url,source_urls
  from etarget where edition_id is null returning id
), relation_input(original_key,new_key,relation_type,note,source_url) as (
  values
    ('switch-jp-core-0001', 'switch2-jp-core-002-0003', 'related', 'Nintendo Switch 원작과 Switch 2 Edition', 'https://www.nintendo.com/jp/games/zelda/botw/edition/products/soft.html'),
    ('switch-jp-core-0093', 'switch2-jp-core-002-0004', 'related', 'Nintendo Switch 원작과 Switch 2 Edition', 'https://www.nintendo.com/jp/games/zelda/totk/edition/products/soft.html'),
    ('switch-jp-core-0112', 'switch2-jp-core-002-0006', 'related', 'Nintendo Switch 원작과 Switch 2 Edition', 'https://www.nintendo.com/jp/games/switch2/a7hla/products/soft.html'),
    ('switch-jp-core-0079', 'switch2-jp-core-002-0008', 'related', 'Nintendo Switch 원작과 Switch 2 Edition', 'https://www.nintendo.com/jp/games/switch2/arzga/products/soft.html'),
    ('switch-jp-core-0118', 'switch2-jp-core-002-0009', 'related', 'Nintendo Switch 원작과 Switch 2 Edition', 'https://www.pokemon.co.jp/ex/legends_z-a/ja/lineup/250722_01/'),
    ('switch-jp-core-002-0026', 'switch2-jp-core-002-0012', 'related', 'Nintendo Switch 원작과 Switch 2 Edition', 'https://www.nintendo.com/jp/games/switch2/bgw5a/products/soft.html'),
    ('switch-jp-core-0048', 'switch2-jp-core-002-0013', 'related', 'Nintendo Switch 원작과 Switch 2 Edition', 'https://www.nintendo.com/jp/games/switch2/acbaa/products/soft.html'),
    ('switch-jp-core-0100', 'switch2-jp-core-002-0017', 'related', 'Nintendo Switch 원작과 Switch 2 Edition', 'https://www.nintendo.com/jp/games/switch2/aqmxa/products/soft.html'),
    ('switch-jp-core-0097', 'switch2-jp-pikmin4-edition', 'related', 'Nintendo Switch 원작과 Switch 2 Edition', 'https://www.nintendo.com/jp/games/switch2/ampyc/products/soft.html'),
    ('n64-list-0017', 'switch2-jp-core-002-0020', 'remake', 'NINTENDO 64 스타폭스 64 리메이크', 'https://www.nintendo.com/jp/topics/article/9a0459fb-f330-4303-b9e2-334274ed714b'),
    ('n64-list-0088', 'switch2-jp-core-002-0025', 'remake', 'NINTENDO 64 시간의 오카리나 리메이크', 'https://www.nintendo.com/jp/topics/article/a21969a1-522b-4c9e-9f40-c2ce1b289b56')
), relations_new as (
  insert into public.game_relations(from_game_id,to_game_id,relation_type,note)
  select a.id,b.id,i.relation_type,i.note||' · 출처 '||i.source_url
  from relation_input i join public.games a on a.catalog_key=i.original_key join public.games b on b.catalog_key=i.new_key
  where not exists(select 1 from public.game_relations r where (r.from_game_id,r.to_game_id) in ((a.id,b.id),(b.id,a.id)))
  on conflict do nothing returning from_game_id
)
select (select count(*) from gtarget) checked,(select count(*) from gpatch) games_updated,
   (select count(*) from epatch) editions_updated,(select count(*) from enew) editions_added,
   (select count(*) from relations_new) relations_added;
