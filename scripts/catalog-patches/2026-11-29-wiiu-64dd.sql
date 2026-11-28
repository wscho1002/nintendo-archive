-- Wii U Japanese physical releases and 64DD disk catalog.
-- Only public catalog tables are written. Existing game and edition IDs are preserved.
with new_games as (
  insert into public.games(catalog_key,platform_id,title_ko,title_ja,title_en,title_ko_kind,release_jp,release_precision,publisher,developer,japan_released,nintendo_published,nintendo_developed,release_format,source_urls)
  select 'wiiu-jp-bayonetta-bundled','wiiu','베요네타','ベヨネッタ','Bayonetta','translated',date '2014-09-20','day','Nintendo','PlatinumGames',true,true,false,'다운로드 / 동봉 디스크',array['https://www.nintendo.co.jp/wiiu/aquj/products/index.html','https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region']
  where not exists(select 1 from public.games where platform_id='wiiu' and trim(title_ja)='ベヨネッタ')
  on conflict (catalog_key) do nothing
  returning id,catalog_key
), game_ids as (
  select id,catalog_key from public.games
  union all
  select id,catalog_key from new_games
), game_input(catalog_key,release_format,developer,publisher,nintendo_developed,cover_url,source_urls) as (
  values
    ('n64-list-0159', null, 'Param', null, null, 'https://ksnk.jp/ddlab/hard/soft00.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0160', null, null, null, null, 'https://ksnk.jp/ddlab/hard/soft10.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0169', null, 'HAL Laboratory / Nintendo', 'Nintendo', true, 'https://ksnk.jp/ddlab/hard/soft30.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0170', null, 'Nintendo', 'Nintendo', true, 'https://ksnk.jp/ddlab/hard/soft40.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0176', null, null, null, null, 'https://ksnk.jp/ddlab/hard/soft50.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0182', null, 'SETA', null, null, 'https://ksnk.jp/ddlab/hard/soft80.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0183', null, 'Param', null, null, 'https://ksnk.jp/ddlab/hard/soft90.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0186', null, 'Nintendo', 'Nintendo', true, 'https://ksnk.jp/ddlab/hard/soft60.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0191', null, 'Nintendo', 'Nintendo', true, 'https://ksnk.jp/ddlab/hard/soft70.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('wiiu-curated-0049', '디스크 / 다운로드', null, null, null, null, array['https://www.nintendo.co.jp/ir/events/131031/03.html', 'https://www.famitsu.com/news/201310/21041988.html']),
    ('wiiu-curated-0060', null, 'PlatinumGames', null, null, null, array['https://www.nintendo.co.jp/wiiu/aquj/products/index.html']),
    ('wiiu-curated-0053', null, null, null, null, null, array['https://www.nintendo.co.jp/wiiu/afdj/detail/index.html']),
    ('wiiu-curated-0048', null, null, null, null, null, array['https://www.4gamer.net/games/034/G003450/20131211110/'])
), proposed_games as (
  select g.id,coalesce(i.release_format,g.release_format) release_format,
    coalesce(i.developer,g.developer) developer,coalesce(i.publisher,g.publisher) publisher,
    coalesce(i.nintendo_developed,g.nintendo_developed) nintendo_developed,
    case when i.publisher='Nintendo' then true else g.nintendo_published end nintendo_published,
    coalesce(nullif(btrim(g.cover_url),''),i.cover_url) cover_url,
    array(select distinct url from unnest(coalesce(g.source_urls,'{}') || i.source_urls) as u(url) where url is not null order by url) source_urls
  from public.games g join game_input i using (catalog_key)
), patched_games as (
  update public.games g set release_format=i.release_format,developer=i.developer,publisher=i.publisher,
    nintendo_developed=i.nintendo_developed,nintendo_published=i.nintendo_published,cover_url=i.cover_url,source_urls=i.source_urls
  from proposed_games i where g.id=i.id and (g.release_format,g.developer,g.publisher,g.nintendo_developed,g.nintendo_published,g.cover_url,g.source_urls)
    is distinct from (i.release_format,i.developer,i.publisher,i.nintendo_developed,i.nintendo_published,i.cover_url,i.source_urls)
  returning g.id
), edition_input(catalog_key,existing_name,edition_name,release_date,product_code,format,cover_url,source_urls) as (
  values
    ('wiiu-curated-0008', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-ASSJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3', 'https://books.rakuten.co.jp/search?g=006511005&h=100&l-id=search-l-genre-3&s=7&v=2&won=1']),
    ('wiiu-curated-0044', '일본 일반판', '일본 일반판', '2013-11-28', 'WUP-P-ASBJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region']),
    ('wiiu-curated-0005', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-ABTJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0047', '일본 일반판', '일본 일반판', '2013-12-05', 'WUP-P-AZEJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region']),
    ('wiiu-jp-bayonetta-bundled', '베요네타 2 동봉 디스크', '베요네타 2 동봉 디스크', '2014-09-20', 'WUP-P-AAFJ', '디스크', null, array['https://www.nintendo.co.jp/wiiu/aquj/products/index.html', 'https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region']),
    ('wiiu-curated-0060', '일본 패키지판 (베요네타 동봉)', '일본 패키지판 (베요네타 동봉)', '2014-09-20', 'WUP-P-AQUJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/', 'https://www.nintendo.co.jp/wiiu/aquj/products/index.html']),
    ('wiiu-curated-0021', '일본 일반판', '일본 일반판', '2013-05-23', 'WUP-P-ABHJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0013', '일본 패키지판 (일본어 더빙)', '일본 패키지판 (일본어 더빙)', '2012-12-20', 'WUP-P-AECJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0040', '일본 패키지판 (일본어 자막)', '일본 패키지판 (일본어 자막)', '2013-11-14', 'WUP-P-ACPJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2', 'https://web.jp.square-enix.com/tgs13/ghosts/']),
    ('wiiu-curated-0070', '일본 일반판', '일본 일반판', '2014-12-06', 'WUP-P-AXFJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0082', '일본 일반판', '일본 일반판', '2015-08-04', 'WUP-P-ADNJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0035', '일본 일반판', '일본 일반판', '2013-09-26', 'WUP-P-AEMJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0043', '일본 일반판', '일본 일반판', '2013-11-28', 'WUP-P-ADSJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region']),
    ('wiiu-curated-0086', '일본 일반판', '일본 일반판', '2015-11-12', 'WUP-P-BD3J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0051', '일본 일반판', '일본 일반판', '2014-02-13', 'WUP-P-ARKJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0087', '일본 일반판', '일본 일반판', '2015-11-21', 'WUP-P-AALJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0103', '일본 일반판', '일본 일반판', '2017-11-16', 'WUP-P-AXTJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0058', '일본 일반판', '일본 일반판', '2014-08-07', 'WUP-P-BTPJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2', 'https://member.jp.square-enix.com/article/2533/']),
    ('wiiu-curated-0058', '2015년판 올인원 패키지', '2015년판 올인원 패키지', '2015-12-03', 'WUP-P-BDQJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/', 'https://books.rakuten.co.jp/rb/13409708/']),
    ('wiiu-curated-0058', '2018년판 올인원 패키지', '2018년판 올인원 패키지', '2018-07-26', 'WUP-P-WDQJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://books.rakuten.co.jp/rb/15470902/']),
    ('wiiu-curated-0079', '일본 일반판', '일본 일반판', '2015-04-30', 'WUP-P-BDLJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0020', '일본 일반판', '일본 일반판', '2013-03-30', 'WUP-P-ADQJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0046', '일본 일반판', '일본 일반판', '2013-12-05', 'WUP-P-ANYJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://books.rakuten.co.jp/rb/12481457/']),
    ('wiiu-curated-0024', '일본 일반판', '일본 일반판', '2013-06-27', 'WUP-P-AF9J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0053', '일본 일반판', '일본 일반판', '2014-04-24', 'WUP-P-AFDJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2', 'https://www.nintendo.co.jp/wiiu/afdj/detail/index.html']),
    ('wiiu-curated-0010', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-AF3J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0065', '일본 일반판', '일본 일반판', '2014-11-20', 'WUP-P-BSFJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0019', '일본 일반판', '일본 일반판', '2013-03-28', 'WUP-P-ASAJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0091', '일본 일반판', '일본 일반판', '2015-12-26', 'WUP-P-ASEJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0093', '일본 일반판', '일본 일반판', '2016-02-25', 'WUP-P-AGZJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0067', '일본 일반판', '일본 일반판', '2014-11-27', 'WUP-P-BLTJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0023', '일본 일반판', '일본 일반판', '2013-06-27', 'WUP-P-AJSJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0085', '일본 일반판', '일본 일반판', '2015-11-12', 'WUP-P-BXAJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0052', '일본 일반판', '일본 일반판', '2014-04-03', 'WUP-P-AJ5J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0068', '일본 일반판', '일본 일반판', '2014-12-04', 'WUP-P-BRSJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0057', '일본 일반판', '일본 일반판', '2014-06-26', 'WUP-P-ABWJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0057', '프리미엄 TV & MOVIE 사운드 에디션', '프리미엄 TV & MOVIE 사운드 에디션', '2014-06-26', 'WUP-P-APWJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0076', '일본 일반판', '일본 일반판', '2015-04-02', 'WUP-P-BTMJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0029', '일본 일반판', '일본 일반판', '2013-07-25', 'WUP-P-APLJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0084', '일본 일반판', '일본 일반판', '2015-11-05', 'WUP-P-ALJJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0097', '일본 일반판', '일본 일반판', '2016-04-28', 'WUP-P-ALRJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0073', '일본 일반판', '일본 일반판', '2015-01-22', 'WUP-P-ALMJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0063', '일본 일반판', '일본 일반판', '2014-11-06', 'WUP-P-ALAJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0101', '일본 일반판', '일본 일반판', '2016-10-13', 'WUP-P-BLGJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0098', '일본 일반판', '일본 일반판', '2016-06-23', 'WUP-P-ABJJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0045', '일본 일반판', '일본 일반판', '2013-12-05', 'WUP-P-AURJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region']),
    ('wiiu-curated-0055', '일본 일반판', '일본 일반판', '2014-05-29', 'WUP-P-AMKJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0074', '일본 일반판', '일본 일반판', '2015-03-12', 'WUP-P-ABAJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0092', '일본 일반판', '일본 일반판', '2016-01-28', 'WUP-P-AVXJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0075', '일본 일반판', '일본 일반판', '2015-03-19', 'WUP-P-WAFJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/', 'https://books.rakuten.co.jp/rb/13093674/']),
    ('wiiu-curated-0011', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-AMEJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0090', '일본 패키지판', '일본 패키지판', '2016-06-23', 'WUP-P-AUMJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://www.neowing.co.jp/product/WUP-P-AUMJ']),
    ('wiiu-curated-0004', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-AHDJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0048', '비기너스 패키지', '비기너스 패키지', '2013-12-11', 'WUP-P-AMFJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0048', '프리미엄 패키지', '메모리얼 패키지', '2014-02-05', 'WUP-P-AMMJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2', 'https://www.4gamer.net/games/034/G003450/20131211110/']),
    ('wiiu-curated-0048', 'G5 프리미엄 패키지', 'G5 프리미엄 패키지', '2014-07-23', 'WUP-P-AG5J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0048', 'G6 프리미엄 패키지', 'G6 프리미엄 패키지', '2014-11-19', 'WUP-P-AG6J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0048', 'G7 프리미엄 패키지', 'G7 프리미엄 패키지', '2015-04-15', 'WUP-P-AM7J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0048', 'G8 프리미엄 패키지', 'G8 프리미엄 패키지', '2015-07-22', 'WUP-P-AM8J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0048', 'G9 프리미엄 패키지', 'G9 프리미엄 패키지', '2015-11-18', 'WUP-P-BH9J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0048', 'GG 프리미엄 패키지', 'GG 프리미엄 패키지', '2014-04-23', 'WUP-P-APPJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0006', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-AHBJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0018', '일본 일반판', '일본 일반판', '2013-03-20', 'WUP-P-ANSJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0028', '일본 패키지판', '일본 패키지판', '2013-07-13', 'WUP-P-ARSJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2', 'https://www.nintendo.co.jp/wiiu/arsj/index.html']),
    ('wiiu-curated-0001', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-ARPJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0007', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-ANGJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0002', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-ALCJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0056', '일본 일반판', '일본 일반판', '2014-06-12', 'WUP-P-AUNJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0100', '일본 일반판', '일본 일반판', '2016-10-13', 'WUP-P-CNFJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0026', '일본 일반판', '일본 일반판', '2013-07-13', 'WUP-P-AC3J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0095', '일본 일반판', '일본 일반판', '2016-03-18', 'WUP-P-APKJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0050', '일본 일반판', '일본 일반판', '2014-02-06', 'WUP-P-APTJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0022', '일본 일반판', '일본 일반판', '2013-06-06', 'WUP-P-ARBJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0036', '일본 일반판', '일본 일반판', '2013-10-17', 'WUP-P-ARMJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0077', '일본 일반판', '일본 일반판', '2015-04-02', 'WUP-P-BRDJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0030', '일본 일반판', '일본 일반판', '2013-08-08', 'WUP-P-ARYJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0012', '일본 일반판', '일본 일반판', '2012-12-13', 'WUP-P-AG9J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0034', '일본 일반판', '일본 일반판', '2013-09-26', 'WUP-P-APUJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0016', '일본 일반판', '일본 일반판', '2013-01-31', 'WUP-P-AH9J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0015', '일본 일반판', '일본 일반판', '2012-12-20', 'WUP-P-AFPJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0025', '일본 일반판', '일본 일반판', '2013-07-12', 'WUP-P-AS7J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0027', '일본 일반판', '일본 일반판', '2013-07-18', 'WUP-P-AS8J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0054', '일본 일반판', '일본 일반판', '2014-05-15', 'WUP-P-AS2J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0037', '일본 일반판', '일본 일반판', '2013-10-24', 'WUP-P-ASNJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0071', '일본 일반판', '일본 일반판', '2014-12-18', 'WUP-P-BSSJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0080', '일본 일반판', '일본 일반판', '2015-05-28', 'WUP-P-AGMJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0014', '일본 일반판', '일본 일반판', '2012-12-20', 'WUP-P-ASPJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-jp-dl-0008', '스타폭스 제로 더블 팩 동봉판', '스타폭스 제로 더블 팩 동봉판', '2016-04-21', 'WUP-P-BWFJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://www.nintendo.co.jp/wiiu/bwfj/index.html']),
    ('wiiu-curated-0096', '일본 일반판', '일본 일반판', '2016-04-21', 'WUP-P-AFXJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0041', '일본 일반판', '일본 일반판', '2013-11-21', 'WUP-P-ARDJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region']),
    ('wiiu-curated-0083', '일본 일반판', '일본 일반판', '2015-09-10', 'WUP-P-AMAJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0064', '일본 일반판', '일본 일반판', '2014-11-13', 'WUP-P-AKBJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0088', '일본 일반판', '일본 일반판', '2015-11-26', 'WUP-P-BT3J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0066', '일본 일반판', '일본 일반판', '2014-11-20', 'WUP-P-BT9J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0042', '일본 일반판', '일본 일반판', '2013-11-21', 'WUP-P-AT5J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0017', '일본 일반판', '일본 일반판', '2013-02-21', 'WUP-P-ATKJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0003', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-AKNJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0099', '일본 일반판', '일본 일반판', '2016-09-15', 'WUP-P-BTXJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0031', '일본 일반판', '일본 일반판', '2013-08-24', 'WUP-P-ACMJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0032', '일본 일반판', '일본 일반판', '2013-09-05', 'WUP-P-AS9J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0072', '일본 일반판', '일본 일반판', '2015-01-22', 'WUP-P-AXYJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0069', '일본 일반판', '일본 일반판', '2014-12-04', 'WUP-P-AWCJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0049', '일본 일반판', '일본 일반판', '2014-02-01', 'WUP-P-ASTJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0039', '일본 패키지판 (GamePad 수평 스탠드 동봉)', '일본 패키지판 (GamePad 수평 스탠드 동봉)', '2013-10-31', 'WUP-P-ANXJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2', 'https://www.nintendo.co.jp/wiiu/anxj/index.html']),
    ('wiiu-curated-0038', '일본 패키지판', '일본 패키지판', '2014-07-17', 'WUP-P-AWSJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://www.nintendo.co.jp/wiiu/awsj/index.html']),
    ('wiiu-curated-0078', '일본 일반판', '일본 일반판', '2015-04-29', 'WUP-P-AX5J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0081', '일본 일반판', '일본 일반판', '2015-07-16', 'WUP-P-AYCJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0089', '일본 일반판', '일본 일반판', '2015-12-05', 'WUP-P-AVAJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0059', '일본 일반판', '일본 일반판', '2014-08-14', 'WUP-P-BWPJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0102', '일본 일반판', '일본 일반판', '2017-03-03', 'WUP-P-ALZJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0033', '일본 일반판', '일본 일반판', '2013-09-26', 'WUP-P-BCZJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/2']),
    ('wiiu-curated-0094', '일본 일반판', '일본 일반판', '2016-03-10', 'WUP-P-AZAJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0061', '일본 일반판', '일본 일반판', '2014-09-27', 'WUP-P-AL5J', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0009', '일본 일반판', '일본 일반판', '2012-12-08', 'WUP-P-AZUJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/3']),
    ('wiiu-curated-0062', '일본 일반판', '일본 일반판', '2014-10-23', 'WUP-P-AZBJ', '디스크', null, array['https://glitchmod.com/wiki/page/wiiu-list-of-every-wii-u-game-released-physically-in-the-ntsc-j-region', 'https://maru-chang.com/gamedb/gamelist.php/WiiUDisc_new/']),
    ('wiiu-curated-0050', '스페셜 프라이스', '스페셜 프라이스', '2015-11-19', 'WUP-2-APTJ', '디스크', null, array['https://puyo.sega.jp/portal/topics/info/20151001_000899/', 'https://www.suruga-ya.jp/product/detail/106000194']),
    ('wiiu-curated-0049', '일본 정식 다운로드판', '일본 정식 다운로드판', '2014-02-01', null, '다운로드', null, array['https://www.famitsu.com/news/201310/21041988.html']),
    ('n64-list-0159', '랜드넷 일본 디스크', '랜드넷 일본 디스크', '1999-12-11', 'NUD-DKDJ-JPN', '64DD', 'https://ksnk.jp/ddlab/hard/soft00.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0160', 'N64 마우스 동봉판', 'N64 마우스 동봉판', '1999-12-11', 'NUD-DMPJ-JPN', '64DD', 'https://ksnk.jp/ddlab/hard/soft10.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0169', '랜드넷 일본 디스크', '랜드넷 일본 디스크', '2000-02-23', 'NUD-DSCJ-JPN', '64DD', 'https://ksnk.jp/ddlab/hard/soft30.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0170', '캡처 카세트·마이크 동봉판', '캡처 카세트·마이크 동봉판', '2000-02-23', 'NUD-DMTJ-JPN', '64DD', 'https://ksnk.jp/ddlab/hard/soft40.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0176', '확장 디스크', '확장 디스크', '2000-04-21', 'NUD-EFZJ-JPN', '64DD', 'https://ksnk.jp/ddlab/hard/soft50.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0182', '랜드넷 통신판매판', '랜드넷 통신판매판', '2000-05-02', 'NUD-DPGJ-JPN', '64DD', 'https://ksnk.jp/ddlab/hard/soft80.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0183', '랜드넷 통신판매 확장 디스크', '랜드넷 통신판매 확장 디스크', '2000-05-17', 'NUD-DKKJ-JPN', '64DD', 'https://ksnk.jp/ddlab/hard/soft90.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0186', '랜드넷 일본 디스크', '랜드넷 일본 디스크', '2000-06-29', 'NUD-DMBJ-JPN', '64DD', 'https://ksnk.jp/ddlab/hard/soft60.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml']),
    ('n64-list-0191', '랜드넷 일본 디스크', '랜드넷 일본 디스크', '2000-08-29', 'NUD-DMGJ-JPN', '64DD', 'https://ksnk.jp/ddlab/hard/soft70.png', array['https://ksnk.jp/ddlab/hard/soft.html', 'https://sources.debian.org/src/mame/0.251%2Bdfsg.1-1/hash/n64dd.xml'])
), resolved as (
  select g.id game_id,i.*,
    (select d.id from public.game_editions d where d.game_id=g.id and d.region='JP'
       and (d.edition_name in (i.existing_name,i.edition_name) or (i.product_code is not null and d.product_code=i.product_code))
       order by coalesce(d.product_code=i.product_code,false) desc, d.id limit 1) existing_id
  from edition_input i join game_ids g using (catalog_key)
), proposed_editions as (
  select d.id,i.edition_name,i.release_date::date release_date,coalesce(i.product_code,d.product_code) product_code,i.format,
    coalesce(nullif(btrim(d.cover_url),''),i.cover_url) cover_url,
    array(select distinct url from unnest(coalesce(d.source_urls,'{}') || i.source_urls) as u(url) where url is not null order by url) source_urls
  from resolved i join public.game_editions d on d.id=i.existing_id
  where i.product_code is null or d.product_code is null or i.product_code=d.product_code
), patched_editions as (
  update public.game_editions d set edition_name=i.edition_name,release_date=i.release_date,
    product_code=i.product_code,format=i.format,cover_url=i.cover_url,source_urls=i.source_urls
  from proposed_editions i where d.id=i.id and (d.edition_name,d.release_date,d.product_code,d.format,d.cover_url,d.source_urls)
    is distinct from (i.edition_name,i.release_date,i.product_code,i.format,i.cover_url,i.source_urls)
  returning d.id
), new_editions as (
  insert into public.game_editions(game_id,region,edition_name,release_date,product_code,format,cover_url,source_urls)
  select i.game_id,'JP',i.edition_name,i.release_date::date,i.product_code,i.format,i.cover_url,i.source_urls
  from resolved i where i.existing_id is null
  returning id
), relation_input(from_key,to_key,relation_type,note,source) as (
  values
    ('n64-list-0159', 'gc-list-0015', 'remake', '닌텐도 게임큐브판 리메이크', 'https://ksnk.jp/ddlab/hard/soft.html'),
    ('n64-list-0159', 'n64-list-0183', 'related', '원본 디스크가 필요한 확장 디스크', 'https://ksnk.jp/ddlab/hard/soft.html'),
    ('n64-list-0074', 'n64-list-0176', 'related', 'F-ZERO X의 64DD 확장 디스크', 'https://ksnk.jp/ddlab/hard/soft.html'),
    ('wiiu-jp-bayonetta-bundled', 'wiiu-curated-0060', 'related', '일본판 베요네타 2 패키지에 전작의 Wii U 이식판이 동봉', 'https://www.nintendo.co.jp/wiiu/aquj/products/index.html'),
    ('wiiu-jp-bayonetta-bundled', 'switch-jp-core-0013', 'port', 'Wii U와 Nintendo Switch로 각각 이식된 베요네타', 'https://www.nintendo.co.jp/wiiu/aquj/products/index.html'),
    ('wiiu-curated-0053', 'wiiu-jp-core-dl-002-0003', 'compilation', '합본 수록 1편', 'https://www.nintendo.co.jp/wiiu/afdj/detail/index.html'),
    ('wiiu-curated-0053', 'wiiu-jp-core-dl-002-0005', 'compilation', '합본 수록 2편', 'https://www.nintendo.co.jp/wiiu/afdj/detail/index.html')
), new_relations as (
  insert into public.game_relations(from_game_id,to_game_id,relation_type,note)
  select a.id,b.id,i.relation_type,i.note||' · 출처 '||i.source from relation_input i
  join game_ids a on a.catalog_key=i.from_key join game_ids b on b.catalog_key=i.to_key
  where not exists (select 1 from public.game_relations r where r.relation_type=i.relation_type
    and (r.from_game_id,r.to_game_id) in ((a.id,b.id),(b.id,a.id)))
  on conflict do nothing
  returning from_game_id
)
select (select count(*) from new_games) games_added,(select count(*) from patched_games) games_updated,
  (select count(*) from new_editions) editions_added,(select count(*) from patched_editions) editions_updated,
  (select count(*) from new_relations) relations_added,(select count(*) from resolved) edition_targets;
