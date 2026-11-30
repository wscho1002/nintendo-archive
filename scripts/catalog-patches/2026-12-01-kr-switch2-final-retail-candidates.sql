-- Four Switch 2 Korean cover candidates. Fire Emblem visually verified in image search.
-- YES24 product IDs verified against product listings; CDN URLs derived from standard pattern, HTTP and visual verification pending.
update public.game_editions e set cover_url=v.cover,source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||array[v.source]) s) from (values
('a01e75d0-607f-4477-a2dd-68b7a51d8e3f'::uuid,'https://yepan.run/web/product/extra/small/202608/6af759fe2377c9e8b483bd116abf95a2.jpg','https://yepan.run/product/detail.html?cate_no=1&product_no=427'),
('d93c937e-41e6-4156-885e-d697619412e5'::uuid,'https://image.yes24.com/goods/195444246/XL','https://www.yes24.com/product/goods/195444246'),
('38078fcc-8d3c-4498-b325-2beccef7851c'::uuid,'https://image.yes24.com/goods/197207907/XL','https://www.yes24.com/product/goods/197207907'),
('0808abf4-f226-44c5-8519-33d50c0822da'::uuid,'https://image.yes24.com/goods/197711469/XL','https://www.yes24.com/product/goods/197711469')
) v(id,cover,source) where e.id=v.id and e.region='KR' and nullif(e.cover_url,'') is null returning e.local_title,e.cover_url;