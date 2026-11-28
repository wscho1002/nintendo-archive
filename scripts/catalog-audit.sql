-- Read-only catalog and linkage checks. Outputs aggregate counts and public catalog metadata.
with platform_stats as (
  select p.id,p.name,p.sort_order,count(g.id) games,
    count(g.id) filter (where g.japan_released) japanese_releases,
    count(g.id) filter (where exists (
      select 1 from public.game_editions e where e.game_id=g.id and e.region='JP'
        and nullif(btrim(e.product_code),'') is not null
    )) jp_product_code_games,
    count(g.id) filter (where nullif(btrim(g.cover_url),'') is not null) cover_urls,
    count(g.id) filter (where nullif(btrim(g.developer),'') is not null) developers,
    count(g.id) filter (where g.title_ko_kind='official') official_korean_titles,
    count(g.id) filter (where nullif(btrim(g.title_ko),'') is null or btrim(g.title_ko)=btrim(g.title_ja)) japanese_title_fallbacks,
    count(g.id) filter (where g.release_format='다운로드') download_only,
    count(g.id) filter (where nullif(btrim(g.release_format),'') is null) unknown_format,
    count(g.id) filter (where g.release_jp is null) unknown_release_date
  from public.platforms p left join public.games g on g.platform_id=p.id
  group by p.id,p.name,p.sort_order
), same_title as (
  select platform_id,lower(btrim(title_ja)) title_key,
    jsonb_agg(jsonb_build_object('catalog_key',catalog_key,'release_jp',release_jp,'publisher',publisher) order by release_jp,catalog_key) entries
  from public.games where nullif(btrim(title_ja),'') is not null
  group by 1,2 having count(*)>1
)
select jsonb_build_object(
  'platforms',(select jsonb_agg(to_jsonb(p) - 'sort_order' order by sort_order) from platform_stats p),
  'same_title_candidates',coalesce((select jsonb_agg(to_jsonb(d) order by platform_id,title_key) from same_title d),'[]'::jsonb),
  'catalog',jsonb_build_object(
    'games',(select count(*) from public.games),
    'nintendo_developed',(select count(*) from public.games where nintendo_developed),
    'nintendo_published',(select count(*) from public.games where nintendo_published),
    'editions',(select count(*) from public.game_editions),
    'jp_product_code_editions',(select count(*) from public.game_editions where region='JP' and nullif(btrim(product_code),'') is not null),
    'series',(select count(*) from public.series),
    'series_links',(select count(*) from public.game_series),
    'relations',(select count(*) from public.game_relations),
    'libretro_match_rows',(select count(*) from public.libretro_cover_matches),
    'libretro_matched_urls',(select count(*) from public.libretro_cover_matches where nullif(btrim(matched_url),'') is not null)
  ),
  'records',jsonb_build_object(
    'personal_games',(select count(*) from public.user_games),
    'unlinked_personal_games',(select count(*) from public.user_games where catalog_id is null),
    'catalog_orphans',(select count(*) from public.user_games u left join public.games g on g.id=u.catalog_id where u.catalog_id is not null and g.id is null),
    'achievements',(select count(*) from public.achievements),
    'achievement_orphans',(select count(*) from public.achievements a left join public.user_games u on u.id=a.user_game_id where u.id is null)
  )
) as audit;
