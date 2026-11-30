-- Official Korean package image link and two contemporary press image links.
-- Direct image fetch returned cache miss; actual rendering and press image composition unverified.
update public.game_editions e set cover_url=v.cover,source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||array[v.source]) s) from (values
('3e720e6b-cb60-43e6-9ffa-247011fd0723'::uuid,'https://www.arcsystemworks.jp/cubecreatordx_kr/img/home/info_package_2.png','https://www.arcsystemworks.jp/cubecreatordx_kr/'),
('d5ab9be0-4b37-4f43-b446-ca20fcb7882d'::uuid,'https://static.inven.co.kr/column/2013/08/06/news/i4409861604.jpg','https://www.inven.co.kr/webzine/news/?news=61688'),
('20cb413a-22d0-4fc5-b607-c1e90ff4e7e7'::uuid,'https://static.inven.co.kr/column/2016/02/25/news/i10539317744.jpg','https://www.inven.co.kr/webzine/news/?news=151973')
) v(id,cover,source) where e.id=v.id and e.region='KR' and nullif(e.cover_url,'') is null returning e.local_title,e.cover_url;