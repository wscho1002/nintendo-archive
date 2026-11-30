-- 2026-12-01 KST: Korean edition cover additions, existing covers untouched.
-- 9 Danawa product IDs confirmed; CDN paths inferred from existing pattern, HTTP/visual checks pending.
-- 2 Libretro Korea paths verified in repository tree; visual checks pending.
update public.game_editions e set cover_url=v.cover,source_urls=array(select distinct s from unnest(coalesce(e.source_urls,'{}'::text[])||array[v.source]) s) from (values
('2a5c3c35-dbe7-4fe3-9a0b-e959c054984e'::uuid,'https://img.danawa.com/prod_img/500000/310/307/img/18307310_1.jpg','https://prod.danawa.com/info/?pcode=18307310'),
('c83210ad-91d4-4cb9-8ec0-9df5f683abef'::uuid,'https://img.danawa.com/prod_img/500000/805/215/img/6215805_1.jpg','https://prod.danawa.com/info/?pcode=6215805'),
('93f0c297-2c74-4092-ab66-b966b95620eb'::uuid,'https://img.danawa.com/prod_img/500000/280/491/img/14491280_1.jpg','https://prod.danawa.com/info/?pcode=14491280'),
('efbca6b5-76ad-43ec-b46b-854cb053586e'::uuid,'https://img.danawa.com/prod_img/500000/106/458/img/17458106_1.jpg','https://prod.danawa.com/info/?pcode=17458106'),
('2ad44061-e0e1-4e4e-b618-8300a6a2e9ae'::uuid,'https://img.danawa.com/prod_img/500000/984/310/img/31310984_1.jpg','https://prod.danawa.com/info/?pcode=31310984'),
('24437760-134d-4824-a0ed-16aa6f89888f'::uuid,'https://img.danawa.com/prod_img/500000/730/199/img/12199730_1.jpg','https://prod.danawa.com/info/?pcode=12199730'),
('91571eb5-abf7-4d6f-906a-4d6a42cb964d'::uuid,'https://img.danawa.com/prod_img/500000/068/368/img/52368068_1.jpg','https://prod.danawa.com/info/?pcode=52368068'),
('21918007-2c7f-4a4a-a428-0e597c829b74'::uuid,'https://img.danawa.com/prod_img/500000/290/165/img/2165290_1.jpg','https://prod.danawa.com/info/?pcode=2165290'),
('61d0e6d8-5570-4268-a81d-669ee7b95425'::uuid,'https://img.danawa.com/prod_img/500000/519/211/img/2211519_1.jpg','https://prod.danawa.com/info/?pcode=2211519'),
('9977d259-f7e6-494f-82cc-fe8d0ff6101b'::uuid,'https://raw.githubusercontent.com/libretro-thumbnails/Nintendo_-_Nintendo_3DS/master/Named_Boxarts/LEGO%20Legends%20of%20Chima%20-%20Laval%27s%20Journey%20(Korea).png','https://github.com/libretro-thumbnails/Nintendo_-_Nintendo_3DS/tree/master/Named_Boxarts'),
('f9a97c13-f7b3-4457-b1f8-d8c471169605'::uuid,'https://raw.githubusercontent.com/libretro-thumbnails/Nintendo_-_Nintendo_3DS/master/Named_Boxarts/Yeolhyeolgyeongpa%20Kunio-Kun%20Special%20(Korea).png','https://github.com/libretro-thumbnails/Nintendo_-_Nintendo_3DS/tree/master/Named_Boxarts')
) v(id,cover,source) where e.id=v.id and e.region='KR' and nullif(e.cover_url,'') is null returning e.local_title,e.cover_url;
