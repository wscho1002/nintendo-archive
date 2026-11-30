-- Korea-tagged Libretro assets confirmed by directory index; regional artwork not pixel-verified.
with v(k,u) as(values ('kr-bulk3-extra-2','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/007%20-%20Quantum%20of%20Solace%20(Korea)%20%5Bb%5D.png'),
('kr-ds-bulk2-019','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/FIFA%2008%20(Korea).png'),
('kr-ds-bulk2-050','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/FIFA%2009%20(Korea)%20%5Bb%5D.png'),
('kr-ds-bulk2-070','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/FIFA%2010%20(Korea)%20%5Bb%5D.png'),
('kr-ds-bulk2-051','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Geurigo%2C%20Malhago%2C%20Sijakaja!%20-%20Monster%20Farm%20DS%20(Korea)%20%5Bb%5D.png'),
('kr-ds-0074','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Metal%20Beyblade%20-%20Cyber%20Pegasis%20(Korea)%20%5Bb%5D.png'),
('kr-ds-bulk2-085','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Metal%20Beyblade%202%20-%20Big%20Bang%20Bladers%20(Korea)%20%5Bb%5D.png'),
('kr-ds-0054','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Metal%20Slug%207%20(Korea)%20%5Bb%5D.png'),
('kr-ds-bulk2-047','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/Spore%20Creatures%20(Korea)%20%5Bb%5D.png'),
('kr-ds-bulk2-053','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/TOEIC%20DS%20-%20Haru%2010-bun%20Yakjeomgeukbok%20%2B200%20(Korea)%20%5Bb%5D.png'),
('kr-ds-0062','https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/TOEIC%20Test%20DS%20Training%20(Korea)%20%5Bb%5D.png'))
update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array['https://thumbnails.libretro.com/Nintendo%20-%20Nintendo%20DS/Named_Boxarts/']) x) from v where e.region='KR' and e.source_key=v.k and coalesce(e.cover_url,'')='';
-- GameTDB explicitly lists KO cover assets for these exact Wii titles. Prefer its regional scan over a ROM-region-labelled Libretro asset.
with v(k,code) as(values ('kr-wii-0001','RHAK01'),
('kr-wii-0004','RYWK01'),
('kr-wii-0016','RSBK01'),
('kr-wii-0029','SIIK01'),
('kr-wii-0031','SSQK01'),
('kr-wii-0033','SOMK01'),
('kr-wii-0044','RKPK52'),
('kr-wii-0048','RWAK78'),
('kr-wii-bulk2-003','RSSK52'),
('kr-wii-bulk2-020','SERK8M'))
update game_editions e set product_code=v.code,cover_url='https://art.gametdb.com/wii/cover/KO/'||v.code||'.png',source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array['https://www.gametdb.com/Wii/'||v.code]) x) from v where e.region='KR' and e.source_key=v.k;
with v(k,code) as(values ('kr-wii-0001','RHAK01'),
('kr-wii-0004','RYWK01'),
('kr-wii-0016','RSBK01'),
('kr-wii-0029','SIIK01'),
('kr-wii-0031','SSQK01'),
('kr-wii-0033','SOMK01'),
('kr-wii-0044','RKPK52'),
('kr-wii-0048','RWAK78'),
('kr-wii-bulk2-003','RSSK52'),
('kr-wii-bulk2-020','SERK8M')) update korea_release_candidates c set product_code=v.code from v where c.id=v.k;
