-- Three Korean edition images linked from exact retailer/press article image elements.
-- Image bytes and browser display unverified (web fetch cache miss).
update public.game_editions e set cover_url=v.cover, source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||array[v.source]) s) from (values
('863ca7bf-67ce-4715-bd70-6b2e3c96678c'::uuid,'https://image.auction.co.kr/itemimage/4f/9b/ad/4f9bad5cc6.jpg','https://itempage3.auction.co.kr/DetailView.aspx?itemno=E413938722'),
('8d37e794-2de9-44cb-8de1-f0c0c9eb6c0a'::uuid,'https://thumbnail.coupangcdn.com/thumbnails/remote/492x492ex/image/vendor_inventory/e676/1e7cae0ee722bc63a0e824c9049c75b4dd8c14089112fd4502dc7ff50b96.jpg','https://www.coupang.com/vp/products/5325021631?itemId=7757329690'),
('7b3248a2-42c0-4d4d-8628-819c4ce2e5e9'::uuid,'https://cdn.gamemeca.com/gmdata/0000/313/475/jong31_20130808-001.jpg','https://www.gamemeca.com/view.php?gid=313475')
) v(id,cover,source) where e.id=v.id and e.region='KR' and nullif(e.cover_url,'') is null returning e.local_title,e.edition_name,e.cover_url;