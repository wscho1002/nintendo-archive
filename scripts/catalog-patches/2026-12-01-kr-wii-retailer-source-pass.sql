-- MySims Kingdom: image href directly linked from the Korean retailer listing.
-- Image bytes unavailable in search cache; visual verification pending.
update public.game_editions set cover_url='https://gdimg.gmarket.co.kr/3460994937/still/400?ver=1756307533',source_urls=array(select distinct s from unnest(coalesce(source_urls,'{}'::text[])||array['https://m.gmarket.co.kr/vi/product/3460994937','https://m.gmarket.co.kr/n/minishop/ykcm/list?isShopCategory=true&lcode=02000000']) s) where id='18a6327d-d0a7-4e4b-8e7f-fd24a2bb44ab'::uuid and region='KR' and nullif(cover_url,'') is null;
-- Keep sources without an independently retrieved image href as candidates, not confirmed covers.
update public.game_editions e set source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||v.sources) s)
from (values
('64cef32a-d8e0-4900-ad8e-de5daf991e1d'::uuid,array['https://item.gmarket.co.kr/Item?goodsCode=3624522290','https://www.inven.co.kr/webzine/news/?news=20603','https://kr.aving.net/news/articleView.html?idxno=122780']),
('31d51c81-b18d-4224-9c25-06219eb88f9a'::uuid,array['https://www.coupang.com/vp/products/8700055544'])
) v(id,sources) where e.id=v.id and e.region='KR' and nullif(e.cover_url,'') is null returning e.local_title,e.source_urls;