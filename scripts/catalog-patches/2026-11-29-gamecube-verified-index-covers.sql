-- Japan-labelled exact Libretro Named_Boxarts directory entries, manually title-matched.
-- Source: https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/
-- URL existence in source index confirmed, image bytes not independently inspected.
WITH patch(catalog_key,title_ja,cover_url) AS (VALUES
('gc-list-0124','ドラえもん みんなで遊ぼう!ミニドランド','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Doraemon%20-%20Minna%20de%20Asobou!%20Miniland%20(Japan).png'),
('gc-list-0129','ボンバーマンランド2 ゲーム史上最大のテーマパーク','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Bomberman%20Land%202%20(Japan).png'),
('gc-list-0137','激闘プロ野球 水島新司オールスターズ VS プロ野球','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Gekitou%20Pro%20Yakyuu%20-%20Mizushima%20Shinji%20All%20Stars%20vs.%20Pro%20Yakyuu%20(Japan).png'),
('gc-list-0141','ジャイアントエッグ ビリー・ハッチャーの大冒険','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Giant%20Egg%20-%20Billy%20Hatcher%20no%20Daibouken%20(Japan)%20(Rev%201).png'),
('gc-list-0160','ハドソンセレクション Vol.3 PC原人','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Hudson%20Selection%20Vol.%203%20-%20PC%20Genjin%20-%20Pithecanthropus%20Computerurus%20(Japan).png'),
('gc-list-0227','牧場物語 しあわせの詩','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Bokujou%20Monogatari%20-%20Shiawase%20no%20Uta%20(Japan).png'),
('gc-list-0252','牧場物語 しあわせの詩 for ワールド','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Bokujou%20Monogatari%20-%20Shiawase%20no%20Uta%20for%20World%20(Japan).png'),
('gc-list-0258','クラッシュ・バンディクー がっちゃんこワールド','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Crash%20Bandicoot%20-%20Gatchanko%20World%20(Japan).png'),
('gc-list-0004','ピクミン','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Pikmin%20(Japan).png'),
('gc-list-0118','ハドソンセレクション Vol.1 キュービックロードランナー','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Hudson%20Selection%20Vol.%201%20-%20Cubic%20Lode%20Runner%20(Japan).png'),
('gc-list-0173','ハドソンセレクション Vol.4 高橋名人の冒険島','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Hudson%20Selection%20Vol.%204%20-%20Takahashi-Meijin%20no%20Boukenjima%20(Japan).png'),
('gc-list-0180','学園都市ヴァラノワール ローゼス','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Gakuen%20Toshi%20Vara%20Noir%20Roses%20(Japan).png'),
('gc-list-0269','バテン・カイトス2 始まりの翼と神々の嗣子','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Baten%20Kaitos%20II%20-%20Hajimari%20no%20Tsubasa%20to%20Kamigami%20no%20Shishi%20(Japan)%20(Disc%201)%20(Rev%201).png'),
('gc-list-0190','ピクミン2','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Pikmin%202%20(Japan).png'),
('gc-list-0207','マリオテニスGC','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Mario%20Tennis%20GC%20(Japan).png'),
('gc-list-0234','ホームランド','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Homeland%20(Japan).png'),
('gc-list-0074','ボンバーマンジェッターズ','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Bomberman%20Jetters%20(Japan).png'),
('gc-list-0090','ロックマンエグゼ トランスミッション','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Rockman%20EXE%20Transmission%20(Japan)%20(Rev%201).png'),
('gc-list-0103','ギフトピア','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Giftpia%20(Japan).png'),
('gc-list-0107','ポケモンボックス ルビー＆サファイア','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Pokemon%20Box%20-%20Ruby%20_%20Sapphire%20(Japan).png'),
('gc-list-0112','GT CUBE','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/GT%20Cube%20(Japan).png'),
('gc-list-0119','ハドソンセレクション Vol.2 スターソルジャー','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Hudson%20Selection%20Vol.%202%20-%20Star%20Soldier%20(Japan).png'),
('gc-list-0125','ポケモンチャンネル ピカチュウといっしょ!','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Pokemon%20Channel%20(Japan).png'),
('gc-list-0138','牧場物語 ワンダフルライフ','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Bokujou%20Monogatari%20-%20Wonderful%20Life%20(Japan)%20(Rev%201).png'),
('gc-list-0148','ポケモンコロシアム','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Pokemon%20Colosseum%20(Japan).png'),
('gc-list-0200','ロックマンX コマンドミッション','https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/Rockman%20X%20-%20Command%20Mission%20(Japan).png')
) UPDATE public.games g SET cover_url=p.cover_url,source_urls=CASE WHEN 'https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/'=ANY(coalesce(g.source_urls,ARRAY[]::text[])) THEN g.source_urls ELSE array_append(coalesce(g.source_urls,ARRAY[]::text[]),'https://thumbnails.libretro.com/Nintendo%20-%20GameCube/Named_Boxarts/') END FROM patch p WHERE g.platform_id='gc' AND g.catalog_key=p.catalog_key AND g.title_ja=p.title_ja AND nullif(trim(g.cover_url),'') IS NULL;