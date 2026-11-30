-- Supplement missing links for known catalog entries. No game or personal record is edited.
with curated(slug,catalog_key,kind) as (values
('mario-party','3ds-jp-2014-0014','main'),
('mario-party','3ds-jp-2016-0040','main'),
('mario-party','3ds-jp-late-001-0015','compilation'),
('metroid','wii-jp-2009-0009','port'),
('metroid','wii-jp-2009-0045','port'),
('metroid','3ds-jp-2016-0034','spin_off'),
('pikmin','wii-jp-2008-0116','port'),
('pikmin','wii-jp-2009-0015','port'),
('rhythm-heaven','3ds-jp-2015-0040','main'),
('star-fox','wiiu-jp-dl-0008','spin_off'),
('wario-land','gba-list-0061','main'),
('wario-land','wii-jp-2008-0051','main'),
('wii-sports','switch-jp-core-0080','main')
)
insert into public.game_series(game_id,series_id,entry_kind) select g.id,s.id,c.kind from curated c join public.series s on s.slug=c.slug join public.games g on g.catalog_key=c.catalog_key on conflict(game_id,series_id) do nothing;
with curated(a,b,kind) as (values
('gc-list-0089','wii-jp-2009-0009','port'),
('gc-list-0236','wii-jp-2009-0045','port'),
('gc-list-0004','wii-jp-2008-0116','port'),
('gc-list-0190','wii-jp-2009-0015','port'),
('wii-curated-0057','3ds-jp-2015-0040','sequel'),
('3ds-jp-2015-0040','switch-jp-core-002-0031','sequel'),
('gbc-list-0974','gba-list-0061','sequel'),
('gba-list-0061','wii-jp-2008-0051','sequel')
)
insert into public.game_relations(from_game_id,to_game_id,relation_type,note) select a.id,b.id,c.kind,'시리즈 누락 연결 보강' from curated c join public.games a on a.catalog_key=c.a join public.games b on b.catalog_key=c.b on conflict do nothing;