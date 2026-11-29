-- Manually reviewed Japanese title aliases, exact matching Japan-only source files. Separate disc-side/part editions excluded.
WITH p(k,t,u) AS (VALUES
('fds-list-0003','ゴルフ','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Golf%20(Japan).png'),
('fds-list-0004','サッカー','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Soccer%20(Japan).png'),
('fds-list-0005','テニス','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Tennis%20(Japan).png'),
('fds-list-0008','謎の村雨城','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Nazo%20no%20Murasamejou%20(Japan).png'),
('fds-list-0010','バレーボール','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Volleyball%20(Japan).png'),
('fds-list-0040','ゴルフJAPANコース','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Golf%20-%20Japan%20Course%20(Japan).png'),
('fds-list-0066','スマッシュピンポン','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Smash%20Ping%20Pong%20(Japan).png'),
('fds-list-0069','ゴルフUSコース','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Golf%20-%20US%20Course%20(Japan).png'),
('fds-list-0092','ファミコングランプリ F1レース','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Famicom%20Grand%20Prix%20-%20F1%20Race%20(Japan).png'),
('fds-list-0106','アイスホッケー','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Ice%20Hockey%20(Japan).png'),
('fds-list-0157','VS.エキサイトバイク','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Vs.%20Excitebike%20(Japan)%20(En).png'),
('fds-list-0184','ナイトムーブ','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Knight%20Move%20(Japan).png'),
('fds-list-0189','バックギャモン','https://thumbnails.libretro.com/Nintendo%20-%20Family%20Computer%20Disk%20System/Named_Boxarts/Backgammon%20(Japan).png')
), upd AS (UPDATE games g SET cover_url=p.u,source_urls=ARRAY(SELECT DISTINCT u FROM unnest(coalesce(g.source_urls,ARRAY[]::text[])||ARRAY['https://github.com/libretro-thumbnails/Nintendo_-_Family_Computer_Disk_System/tree/master/Named_Boxarts']) u) FROM p WHERE g.catalog_key=p.k AND g.title_ja=p.t AND g.platform_id='fds' AND nullif(trim(g.cover_url),'') IS NULL AND NOT EXISTS(SELECT 1 FROM games x WHERE x.id<>g.id AND x.cover_url=p.u) RETURNING g.id) SELECT count(*) AS covers_updated FROM upd;