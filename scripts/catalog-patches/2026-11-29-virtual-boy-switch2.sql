-- 2026-11-29 Nintendo Archive catalog corrections. Run as one atomic statement.
-- Existing IDs are preserved. Sources are attached to the rows they substantiate.
with game_input(catalog_key, title_ko, release_format, cover_url, source_one, source_two) as (
  values
    ('vb-curated-0002', null, null, 'https://www.nintendo.co.jp/n09/vue/p_vgpj/p_vgpj_p.gif', 'https://natsugee.com/vb-database/', 'https://www.nintendo.co.jp/n09/vue/p_vgpj/index.html'),
    ('vb-curated-0003', null, null, 'https://www.nintendo.co.jp/n09/vue/p_vtbj/p_vtbj_p.gif', 'https://natsugee.com/vb-database/', 'https://www.nintendo.co.jp/n09/vue/p_vtbj/index.html'),
    ('vb-curated-0005', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0001', null, null, 'https://www.nintendo.co.jp/n09/vue/p_vmtj/p_vmtj_p.gif', 'https://natsugee.com/vb-database/', 'https://www.nintendo.co.jp/n09/vue/p_vmtj/index.html'),
    ('vb-curated-0004', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0006', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0007', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0008', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0009', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0011', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0010', null, null, 'https://www.nintendo.co.jp/n09/vue/p_vmcj/p_vmcj_p.gif', 'https://natsugee.com/vb-database/', 'https://www.nintendo.co.jp/n09/vue/p_vmcj/index.html'),
    ('vb-curated-0012', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0013', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0014', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0016', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0015', null, null, 'https://www.nintendo.co.jp/n09/vue/p_vwlj/p_vwlj_p.gif', 'https://natsugee.com/vb-database/', 'https://www.nintendo.co.jp/n09/vue/p_vwlj/index.html'),
    ('vb-curated-0017', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0019', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('vb-curated-0018', null, null, null, 'https://natsugee.com/vb-database/', null),
    ('switch2-jp-core-002-0002', 'Nintendo Switch 2 웰컴 투어', null, null, 'https://www.nintendo.com/jp/games/switch2/aahea/products/soft.html', 'https://www.nintendo.com/kr/games/switch2/aahea/products/soft.html'),
    ('switch2-jp-core-002-0015', null, '다운로드 선행 / Switch 2 Edition 패키지', null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html', 'https://www.nintendo.com/kr/news/article/49Rhl000VhyrFdw1EiOF0u'),
    ('switch2-jp-core-002-0016', null, '키 카드 / 다운로드', null, 'https://www.nintendo.com/jp/topics/article/04b5a02b-433d-4596-9e3c-8268e6f9879f', 'https://www.nintendo.com/kr/news/article/1t1oxjV25A39umcKKZR5Su'),
    ('switch2-jp-core-002-0019', '제노블레이드 크로니클스 디피니티브 에디션 Nintendo Switch 2 Edition', '다운로드 선행 / Switch 2 Edition 패키지', null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html', 'https://www.nintendo.com/kr/news/article/5dv6UrdrF8un1F9TIWuibi'),
    ('switch2-jp-core-002-0022', null, '다운로드 선행 / Switch 2 Edition 패키지', null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html', 'https://www.nintendo.com/kr/games/switch2-edition/'),
    ('switch2-jp-core-002-0009', null, null, null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html', 'https://www.nintendo.com/jp/topics/article/e5c65331-dd99-431f-8d4d-d2dabee40279')
), proposed_games as (
  select g.id, coalesce(i.title_ko,g.title_ko) as title_ko,
    case when i.title_ko is not null then 'official' else g.title_ko_kind end as title_ko_kind,
    coalesce(i.release_format,g.release_format) as release_format,
    coalesce(nullif(btrim(g.cover_url),''),i.cover_url) as cover_url,
    array(select distinct url from unnest(coalesce(g.source_urls,'{}') || array[i.source_one,i.source_two]) as u(url) where url is not null order by url) as source_urls
  from games g join game_input i using (catalog_key)
), updated as (
  update games g set title_ko=s.title_ko, title_ko_kind=s.title_ko_kind, release_format=s.release_format, cover_url=s.cover_url, source_urls=s.source_urls
  from proposed_games s where g.id=s.id and
    (g.title_ko,g.title_ko_kind,g.release_format,g.cover_url,g.source_urls) is distinct from
    (s.title_ko,s.title_ko_kind,s.release_format,s.cover_url,s.source_urls)
  returning g.platform_id, g.catalog_key
), edition_input(catalog_key, edition_name, release_date, product_code, format, cover_url, source_url) as (
  values
    ('switch2-jp-core-002-0015', '다운로드판', '2026-02-19', null, '다운로드', null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html'),
    ('switch2-jp-core-002-0015', '일반 패키지판', '2026-04-16', null, '패키지', null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html'),
    ('switch2-jp-core-002-0019', '다운로드판', '2026-06-10', null, '다운로드', null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html'),
    ('switch2-jp-core-002-0019', '일반 패키지판', '2026-07-30', null, '패키지', null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html'),
    ('switch2-jp-core-002-0022', '다운로드판', '2026-07-30', null, '다운로드', null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html'),
    ('switch2-jp-core-002-0022', '일반 패키지판', '2026-10-01', null, '패키지', null, 'https://www.nintendo.com/jp/games/switch2-edition/index.html'),
    ('switch2-jp-core-002-0016', '일반 패키지판', '2026-03-05', null, '키 카드', null, 'https://www.nintendo.com/jp/topics/article/04b5a02b-433d-4596-9e3c-8268e6f9879f'),
    ('switch2-jp-core-002-0016', 'ぽこ あ ポケモン ＋ エキスパンションパス', '2026-10-29', null, '키 카드', null, 'https://www.nintendo.com/jp/topics/article/e5c65331-dd99-431f-8d4d-d2dabee40279'),
    ('switch2-jp-core-002-0009', 'Pokémon LEGENDS Z-A Nintendo Switch 2 Edition ＋ M次元ラッシュ', '2026-10-29', null, '패키지', null, 'https://www.nintendo.com/jp/topics/article/e5c65331-dd99-431f-8d4d-d2dabee40279'),
    ('vb-curated-0001', '일본 일반판', '1995-07-21', 'VUE-VMTJ-JPN', '카트리지', 'https://www.nintendo.co.jp/n09/vue/p_vmtj/p_vmtj_p.gif', 'https://www.virtual-boy.com/regions/japan/'),
    ('vb-curated-0002', '일본 일반판', '1995-07-21', 'VUE-VGPJ-JPN', '카트리지', 'https://www.nintendo.co.jp/n09/vue/p_vgpj/p_vgpj_p.gif', 'https://www.virtual-boy.com/regions/japan/'),
    ('vb-curated-0004', '일본 일반판', '1995-07-21', 'VUE-VREJ-JPN', '카트리지', 'https://thumbnails.libretro.com/Nintendo%20-%20Virtual%20Boy/Named_Boxarts/Red%20Alarm%20(Japan).png', 'https://www.virtual-boy.com/regions/japan/'),
    ('vb-curated-0006', '일본 일반판', '1995-08-11', 'VUE-VVGJ-JPN', '카트리지', 'https://thumbnails.libretro.com/Nintendo%20-%20Virtual%20Boy/Named_Boxarts/T_E%20Virtual%20Golf%20(Japan).png', 'https://www.virtual-boy.com/games/golf/releases/'),
    ('vb-curated-0009', '일본 일반판', '1995-08-25', 'VUE-VTRJ-JPN', '카트리지', 'https://thumbnails.libretro.com/Nintendo%20-%20Virtual%20Boy/Named_Boxarts/V-Tetris%20(Japan).png', 'https://www.virtual-boy.com/games/v-tetris/releases/'),
    ('vb-curated-0010', '일본 일반판', '1995-09-28', 'VUE-VMCJ-JPN', '카트리지', 'https://www.nintendo.co.jp/n09/vue/p_vmcj/p_vmcj_p.gif', 'https://www.virtual-boy.com/regions/japan/'),
    ('vb-curated-0012', '일본 일반판', '1995-09-29', 'VUE-VJBJ-JPN', '카트리지', 'https://thumbnails.libretro.com/Nintendo%20-%20Virtual%20Boy/Named_Boxarts/Jack%20Bros.%20no%20Meiro%20de%20Hiihoo!%20(Japan).png', 'https://www.virtual-boy.com/regions/japan/'),
    ('vb-curated-0013', '일본 일반판', '1995-10-06', 'VUE-VVFJ-JPN', '카트리지', 'https://thumbnails.libretro.com/Nintendo%20-%20Virtual%20Boy/Named_Boxarts/Virtual%20Fishing%20(Japan).png', 'https://www.virtual-boy.com/games/virtual-fishing/releases/'),
    ('vb-curated-0014', '일본 일반판', '1995-10-13', 'VUE-VIMJ-JPN', '카트리지', 'https://thumbnails.libretro.com/Nintendo%20-%20Virtual%20Boy/Named_Boxarts/Innsmouth%20no%20Yakata%20(Japan).png', 'https://www.virtual-boy.com/regions/japan/'),
    ('vb-curated-0019', '일본 일반판', '1995-12-22', 'VUE-VSDJ-JPN', '카트리지', 'https://thumbnails.libretro.com/Nintendo%20-%20Virtual%20Boy/Named_Boxarts/SD%20Gundam%20-%20Dimension%20War%20(Japan).png', 'https://www.virtual-boy.com/regions/japan/')
), added as (
  insert into game_editions(game_id,region,edition_name,release_date,product_code,format,cover_url,source_urls)
  select g.id,'JP',i.edition_name,i.release_date::date,i.product_code,i.format,i.cover_url,array[i.source_url]
  from games g join edition_input i using (catalog_key)
  where not exists(select 1 from game_editions e where e.game_id=g.id and e.region='JP'
    and (e.edition_name=i.edition_name or (i.product_code is not null and e.product_code=i.product_code)))
  returning game_id, edition_name
)
select (select count(*) from updated) as games_updated,
       (select count(*) from added) as editions_added,
       (select jsonb_object_agg(platform_id,n) from (select platform_id,count(*) n from updated group by platform_id) s) as updates_by_platform;
