-- Final three verified title-matched catalog images.
with v(catalog_key,new_url,source) as (values
('ds-list-1293','https://cdn.suruga-ya.jp/database/pics_webp/game/176001598.jpg.webp','https://www.suruga-ya.jp/kaitori/kaitori_detail/176001598'),
('gc-list-0040','https://images.launchbox-app.com//1035c83d-9529-47f9-a78b-5080d450012b.jpg','https://gamesdb.launchbox-app.com/games/details/9459-ufc-throwdown'),
('wiiu-jp-bayonetta-bundled','https://images.launchbox-app.com/6f45182f-9584-44e2-9b22-0fc9c01b4fdd.png','https://gamesdb.launchbox-app.com/games/images/23563-bayonetta')
) update public.games g set cover_url=v.new_url,source_urls=case when v.source=any(coalesce(g.source_urls,array[]::text[])) then g.source_urls else array_append(coalesce(g.source_urls,array[]::text[]),v.source) end,updated_at=now() from v where g.catalog_key=v.catalog_key and nullif(trim(g.cover_url),'') is null returning g.platform_id,g.catalog_key,g.cover_url;