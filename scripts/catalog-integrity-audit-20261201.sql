-- Read-only whole catalog audit. NULL means unknown, not false.
with issues as (
 select g.catalog_key,g.platform_id,g.title_ko,g.title_ja, v.issue
 from public.games g cross join lateral (values
 ('developer_missing',nullif(btrim(g.developer),'') is null),
 ('publisher_missing',nullif(btrim(g.publisher),'') is null),
 ('korean_title_unverified',g.title_ko_kind='unverified'),
 ('japanese_release_unresolved',g.japan_released is null),
 ('base_cover_missing',nullif(btrim(g.cover_url),'') is null),
 ('no_cover_in_game_or_editions',nullif(btrim(g.cover_url),'') is null and not exists(select 1 from public.game_editions e where e.game_id=g.id and nullif(btrim(e.cover_url),'') is not null)),
 ('korean_release_flag_without_edition',g.korea_released=true and not exists(select 1 from public.game_editions e where e.game_id=g.id and e.region='KR')),
 ('regional_flag_missing',g.korea_released is distinct from true and exists(select 1 from public.game_editions e where e.game_id=g.id and e.region='KR')),
 ('nintendo_internal_developer_flag_missing',g.nintendo_developed is distinct from true and lower(btrim(g.developer)) in ('nintendo','nintendo ead','nintendo ead tokyo','nintendo epd','nintendo r&d1','nintendo r&d2','nintendo r&d3','nintendo r&d4','nintendo spd','任天堂')),
 ('japanese_date_missing',g.japan_released=true and g.release_jp is null),
 ('prelaunch_year',g.release_jp is not null and extract(year from g.release_jp)<(select p.launch_year from public.platforms p where p.id=g.platform_id)),
 ('invalid_cover_url',nullif(btrim(g.cover_url),'') is not null and g.cover_url !~* '^https?://')
 ) v(issue,flag) where v.flag
)
select issue,platform_id,count(*) as records from issues group by 1,2 order by 1,2;
-- Same-name releases and reused product codes are review candidates, not automatic duplicates.
select platform_id,lower(btrim(title_ja)) as title_key,count(*) as games,array_agg(catalog_key order by release_jp) as keys
from public.games where nullif(btrim(title_ja),'') is not null group by 1,2 having count(*)>1;
select g.platform_id,e.region,upper(btrim(e.product_code)) as product_code,count(distinct e.game_id) as games
from public.game_editions e join public.games g on g.id=e.game_id where nullif(btrim(e.product_code),'') is not null
group by 1,2,3 having count(distinct e.game_id)>1;
