-- New Japanese GBC retail titles cross-checked against the GameDataBase (CC BY 4.0, PigSaint) and Japanese chronological GB catalog. Conservative alias exclusion for both GB and GBC; translations are editorial.
WITH patch(catalog_key,title_ja,title_ko,title_en,release_jp,developer,publisher,genre,release_format,alias_regex) AS (VALUES
('gbc-gdb-20261130-animalbreeder3','あにまるぶり～だ～3','애니멀 브리더 3','Animal Breeder 3','1999-06-24','J-Wing','J-Wing','시뮬레이션','GB/GBC 공용 카트리지','あにまる.*3'),
('gbc-gdb-20261130-aqualife','アクアライフ','아쿠아 라이프','Aqualife','1999-10-22','Tam','Tam','시뮬레이션','GB/GBC 공용 카트리지','アクア.?ライフ'),
('gbc-gdb-20261130-arlenobouken','アルルの冒険 まほうのジュエル','아루루의 모험 마법의 주얼','Arle no Bouken: Mahou no Jewel','2000-03-31','Compile','Compile','RPG','GB/GBC 공용 카트리지','アルル.*冒険'),
('gbc-gdb-20261130-atelierelie','エリーのアトリエGB ～ザールブルグの妖精錬金術師～','엘리의 아틀리에 GB ~잘부르그의 요정 연금술사~','Atelier Elie GB','2000-01-08','TOSE','Imagineer','RPG','GB/GBC 공용 카트리지','エリー.*アトリエ'),
('gbc-gdb-20261130-ateliermarie','マリーのアトリエGB ～ザールブルグの妖精錬金術師～','마리의 아틀리에 GB ~잘부르그의 요정 연금술사~','Atelier Marie GB','2000-01-08','TOSE','Imagineer','RPG','GB/GBC 공용 카트리지','マリー.*アトリエ'),
('gbc-gdb-20261130-backgammon','バックギャモン','백개먼','Backgammon','1999-08-27','Altron','Altron','테이블 게임','GB/GBC 공용 카트리지','バック.?ギャモン'),
('gbc-gdb-20261130-bakusoudekotora','爆走デコトラ伝説GBスペシャル 男度胸の天下統一','폭주 데코트라 전설 GB 스페셜 남자의 배짱으로 천하통일','Bakusou Dekotora Densetsu GB Special: Otoko Dokyou no Tenka Touitsu','2000-07-21','Human','KID','레이싱','GBC 전용 카트리지','デコトラ'),
('gbc-gdb-20261130-metalwalker','爆走戦記メタルウォーカーGB ～鋼鉄の友情～','폭주전기 메탈 워커 GB ~강철의 우정~','Metal Walker GB','1999-12-24','Capcom','Capcom','RPG','GB/GBC 공용 카트리지','メタル.?ウォーカー'),
('gbc-gdb-20261130-bardigun','バーコード対戦 バーディガン','바코드 대전 바디건','Barcode Taisen Bardigun','1998-12-11','Graphic Research','Tam','RPG','GB/GBC 공용 카트리지','バーディガン'),
('gbc-gdb-20261130-beatmania2','ビートマニアGB2 ガッチャミックス','비트매니아 GB2 갓차 믹스','Beatmania GB 2: Gotcha Mix','1999-11-25','KCEJ','Konami','리듬 액션','GB/GBC 공용 카트리지','ビートマニアGB2|Beatmania GB2'),
('gbc-gdb-20261130-columns','コラムスGB ～手塚キャラクターズ～','컬럼스 GB ~데즈카 캐릭터즈~','Columns GB: Tezuka Osamu Characters','1999-11-05','Game Studio','Media Factory','퍼즐','GB/GBC 공용 카트리지','コラムス|Columns'),
('gbc-gdb-20261130-data-navi','データナビプロ野球','데이터 내비 프로야구','Data-Navi Pro Yakyuu','2000-07-21','Media Gallop','Now Production','스포츠','GB/GBC 공용 카트리지','データナビプロ野球$'),
('gbc-gdb-20261130-deardaniel','ディアダニエルのスウィートアドベンチャー ～キティちゃんをさがして～','디어 다니엘의 스위트 어드벤처 ~키티를 찾아서~','Dear Daniel no Sweet Adventure: Kitty-chan wo Sagashite','2000-07-19','TOSE','Imagineer','액션','GB/GBC 공용 카트리지','ダニエル.*スウィート.*キティ'),
('gbc-gdb-20261130-ddrgb','ダンスダンスレボリューションGB','댄스 댄스 레볼루션 GB','Dance Dance Revolution GB','2000-08-03','KCET','Konami','리듬 액션','GBC 전용 카트리지','ダンスダンスレボリューションGB$|Dance Dance Revolution GB$'),
('gbc-gdb-20261130-bokujou2','牧場物語GB2','목장 이야기 GB2','Bokujou Monogatari GB 2','1999-08-06','TOSE','Pack-In-Soft','시뮬레이션','GB/GBC 공용 카트리지','牧場物語.*2')
), inserted AS (INSERT INTO public.games (catalog_key,platform_id,title_ja,title_ko,title_en,title_ko_kind,release_jp,release_precision,developer,publisher,genre,release_format,japan_released,source_urls)
SELECT p.catalog_key,'gbc',p.title_ja,p.title_ko,p.title_en,'translated',p.release_jp::date,'day',p.developer,p.publisher,p.genre,p.release_format,true,ARRAY['https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_gameboycolor.csv','https://www.super-famicom.jp/etc00/gamelist/gb.html']
FROM patch p WHERE NOT EXISTS (SELECT 1 FROM public.games g WHERE g.platform_id IN ('gb','gbc') AND (g.title_ja ~* p.alias_regex OR lower(g.title_en)=lower(p.title_en) OR g.catalog_key=p.catalog_key))
ON CONFLICT (catalog_key) DO NOTHING RETURNING id,catalog_key,release_jp,release_format), editions AS (
INSERT INTO public.game_editions(game_id,region,edition_name,release_date,format,source_urls)
SELECT id,'JP','일본 일반판',release_jp,release_format,ARRAY['https://github.com/PigSaint/GameDataBase/blob/main/console_nintendo_gameboycolor.csv','https://www.super-famicom.jp/etc00/gamelist/gb.html'] FROM inserted RETURNING game_id)
SELECT (SELECT count(*) FROM inserted) AS games_added,(SELECT count(*) FROM editions) AS editions_added;