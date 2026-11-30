-- Korean cover pass. Rhythm Heaven Megamix Nintendo Selects image fetched and visually confirmed.
-- Other five exact image hrefs obtained from official Korean or retailer product pages; image requests failed in current environment and require browser verification.
update public.game_editions e set cover_url=v.cover,source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||array[v.source]) s) from (values
('16bae113-9fa0-452d-913c-9c715ef5abf1'::uuid,'https://thumbnail.coupangcdn.com/thumbnails/remote/492x492ex/image/product/image/vendoritem/2019/01/10/4183274819/1e344455-fa5a-430f-aac2-c080b9b73076.jpg','https://www.coupang.com/vp/products/7701621539'),
('eae3565b-c91a-4338-bff4-541b4a8918f4'::uuid,'https://www.nintendo.com/kr/switch/bflta/assets/img/product/package.webp','https://www.nintendo.com/kr/switch/bflta/'),
('dd6e9ede-6225-4b07-bf31-b9794c3f2bb5'::uuid,'https://image.yes24.com/goods/138954247/XL','https://www.yes24.com/product/goods/138954247'),
('be1788f6-5235-46e6-a73c-9637046ce620'::uuid,'https://image.yes24.com/goods/193180170/XL','https://www.yes24.com/product/goods/193180170'),
('a77e703b-a0e0-458d-ae8d-4d5954f6dc66'::uuid,'https://image.yes24.com/goods/182294544/XL','https://www.yes24.com/product/goods/182294544'),
('12e80c2a-7469-4da0-a4e9-8db4206bace1'::uuid,'https://www.nintendo.com/kr/games/switch2/aacha/assets/img/product/package.webp','https://www.nintendo.com/kr/games/switch2/aacha/index.html')
) v(id,cover,source) where e.id=v.id and e.region='KR' and nullif(e.cover_url,'') is null returning e.local_title,e.cover_url;