-- Core developer credits only; fill blanks, keep existing values and records.
update public.games g set developer=v.dev,nintendo_developed=case when v.internal then true else g.nintendo_developed end,source_urls=array(select distinct s from unnest(coalesce(g.source_urls,'{}'::text[])||array[v.source]) s)
from (values ('3ds-curated-0007','Grezzo / Nintendo EAD',true,'https://iwataasks.nintendo.com/interviews/3ds/zelda-ocarina-of-time/3/0/'),
('3ds-curated-0009','Q-Games / Nintendo EAD',true,'https://iwataasks.nintendo.com/interviews/3ds/starfox/0/1/'),
('3ds-curated-0029','Nintendo EAD',true,'https://iwataasks.nintendo.com/interviews/3ds/animalcrossing-newleaf/0/0/'),
('3ds-curated-0031','Intelligent Systems',false,'https://iwataasks.nintendo.com/interviews/3ds/papermario/0/0/'),
('3ds-jp-2015-0032','Intelligent Systems',false,'https://www.nintendo.com/en-za/News/2014/November/The-Legend-of-Zelda-Majora-s-Mask-3D-descends-on-Nintendo-3DS-in-2015-932880.html'),
('3ds-jp-late-001-0002','HAL Laboratory',false,'https://www.hallab.co.jp/eng/works/detail/002906/'),
('3ds-curated-0057','Nintendo EPD / Grezzo',true,'https://www.grezzo.co.jp/en/game')) v(key,dev,internal,source)
where g.catalog_key=v.key and nullif(trim(g.developer),'') is null returning g.catalog_key,g.title_ko,g.developer;