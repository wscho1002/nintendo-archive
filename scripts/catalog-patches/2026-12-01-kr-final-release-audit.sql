-- Korean release audit: preserve edition IDs and user records. Digital release confirmed; physical release not independently established.
update public.game_editions set format='다운로드',edition_name='한국 다운로드판 · 외국어판 (패키지 발매 미확인)',source_urls=array(select distinct s from unnest(coalesce(source_urls,'{}'::text[])||array['https://www.nintendo.com/kr/news/article/Z1p0aEhabDV3M2RLVkZIb0E5bkt1dz09','https://www.daewonshop.com/product/detail/113124895']) s) where id='601add39-457f-4b0c-90f1-9fb3c7848c7e'::uuid and region='KR' and format='패키지' and nullif(cover_url,'') is null;
-- Sources for the final three Wii covers; don't populate cover_url with expired or unverified URLs.
update public.game_editions e set source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||v.sources) s)
from (values
('64cef32a-d8e0-4900-ad8e-de5daf991e1d'::uuid,array['https://lmez0810.tistory.com/216','https://m.bunjang.co.kr/products/365602064','https://www.inven.co.kr/webzine/news/?news=20871']),
('18a6327d-d0a7-4e4b-8e7f-fd24a2bb44ab'::uuid,array['https://lmez0810.tistory.com/216','https://www.gamechosun.co.kr/webzine/article/view.php?no=58342&pvMode=pc','https://www.inven.co.kr/webzine/news/?news=19885']),
('31d51c81-b18d-4224-9c25-06219eb88f9a'::uuid,array['https://m.bunjang.co.kr/keywords/%ED%84%B8%EC%8B%A4%EC%BB%A4%EB%B9%84%EC%9D%B4%EC%95%BC%EA%B8%B0'])
) v(id,sources) where e.id=v.id and e.region='KR' and nullif(e.cover_url,'') is null returning e.local_title,e.source_urls;