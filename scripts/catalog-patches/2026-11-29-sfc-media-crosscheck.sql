-- Complete Super Famicom media fields via exact matches and individually checked title aliases.
with source_groups(source_url,entries) as (
  values
    ('https://www.gavas.jp/user_data/superfamicom_game_title.php', array[
      'sfc-list-0009:1990-12-29', 'sfc-list-0021:1991-07-06', 'sfc-list-0026:1991-07-20', 'sfc-list-0050:1991-12-21', 'sfc-list-0056:1991-12-29', 'sfc-list-0069:1992-03-19', 'sfc-list-0077:1992-03-27', 'sfc-list-0078:1992-03-27', 'sfc-list-0079:1992-03-27', 'sfc-list-0099:1992-05-23',
      'sfc-list-0109:1992-07-03', 'sfc-list-0116:1992-07-10', 'sfc-list-0120:1992-07-17', 'sfc-list-0123:1992-07-23', 'sfc-list-0153:1992-09-18', 'sfc-list-0159:1992-09-25', 'sfc-list-0172:1992-11-13', 'sfc-list-0174:1992-11-20', 'sfc-list-0181:1992-11-21', 'sfc-list-0184:1992-11-27',
      'sfc-list-0192:1992-12-04', 'sfc-list-0198:1992-12-11', 'sfc-list-0199:1992-12-11', 'sfc-list-0201:1992-12-11', 'sfc-list-0207:1992-12-18', 'sfc-list-0218:1992-12-21', 'sfc-list-0231:1992-12-28', 'sfc-list-0233:1993-01-03', 'sfc-list-0235:1993-01-14', 'sfc-list-0246:1993-01-29',
      'sfc-list-0249:1993-02-05', 'sfc-list-0269:1993-03-05', 'sfc-list-0273:1993-03-05', 'sfc-list-0280:1993-03-19', 'sfc-list-0296:1993-03-26', 'sfc-list-0299:1993-04-03', 'sfc-list-0304:1993-04-16', 'sfc-list-0335:1993-07-09', 'sfc-list-0384:1993-09-10', 'sfc-list-0387:1993-09-10',
      'sfc-list-0393:1993-09-19', 'sfc-list-0409:1993-10-22', 'sfc-list-0414:1993-10-29', 'sfc-list-0453:1993-12-03', 'sfc-list-0478:1993-12-22', 'sfc-list-0491:1993-12-24', 'sfc-list-0493:1993-12-24', 'sfc-list-0494:1993-12-24', 'sfc-list-0498:1993-12-28', 'sfc-list-0499:1993-12-28',
      'sfc-list-0501:1993-12-29', 'sfc-list-0505:1994-01-07', 'sfc-list-0507:1994-01-14', 'sfc-list-0510:1994-01-28', 'sfc-list-0512:1994-01-28', 'sfc-list-0520:1994-02-10', 'sfc-list-0529:1994-02-18', 'sfc-list-0534:1994-02-25', 'sfc-list-0537:1994-02-25', 'sfc-list-0539:1994-02-26',
      'sfc-list-0551:1994-03-11', 'sfc-list-0555:1994-03-18', 'sfc-list-0557:1994-03-18', 'sfc-list-0561:1994-03-18', 'sfc-list-0562:1994-03-18', 'sfc-list-0564:1994-03-18', 'sfc-list-0568:1994-03-25', 'sfc-list-0575:1994-03-25', 'sfc-list-0580:1994-03-25', 'sfc-list-0585:1994-03-30',
      'sfc-list-0596:1994-04-15', 'sfc-list-0612:1994-05-13', 'sfc-list-0620:1994-05-27', 'sfc-list-0626:1994-06-17', 'sfc-list-0629:1994-06-17', 'sfc-list-0637:1994-06-24', 'sfc-list-0640:1994-06-24', 'sfc-list-0657:1994-07-15', 'sfc-list-0684:1994-08-05', 'sfc-list-0688:1994-08-12',
      'sfc-list-0691:1994-08-12', 'sfc-list-0702:1994-08-26', 'sfc-list-0725:1994-09-22', 'sfc-list-0735:1994-09-30', 'sfc-list-0736:1994-09-30', 'sfc-list-0740:1994-09-30', 'sfc-list-0744:1994-10-07', 'sfc-list-0746:1994-10-14', 'sfc-list-0751:1994-10-21', 'sfc-list-0764:1994-10-28',
      'sfc-list-0770:1994-10-28', 'sfc-list-0782:1994-11-18', 'sfc-list-0783:1994-11-18', 'sfc-list-0785:1994-11-18', 'sfc-list-0816:1994-12-09', 'sfc-list-0820:1994-12-16', 'sfc-list-0824:1994-12-16', 'sfc-list-0843:1994-12-21', 'sfc-list-0845:1994-12-22', 'sfc-list-0852:1994-12-22',
      'sfc-list-0853:1994-12-22', 'sfc-list-0857:1994-12-22', 'sfc-list-0871:1994-12-30', 'sfc-list-0877:1995-01-03', 'sfc-list-0880:1995-01-13', 'sfc-list-0885:1995-01-20', 'sfc-list-0886:1995-01-27', 'sfc-list-0896:1995-02-10', 'sfc-list-0915:1995-02-24', 'sfc-list-0939:1995-03-17',
      'sfc-list-0941:1995-03-17', 'sfc-list-0947:1995-03-24', 'sfc-list-0951:1995-03-24', 'sfc-list-0952:1995-03-24', 'sfc-list-0954:1995-03-25', 'sfc-list-0955:1995-03-25', 'sfc-list-0956:1995-03-25', 'sfc-list-0957:1995-03-30', 'sfc-list-0961:1995-03-31', 'sfc-list-0962:1995-03-31',
      'sfc-list-0967:1995-03-31', 'sfc-list-0968:1995-03-31', 'sfc-list-0969:1995-03-31', 'sfc-list-0970:1995-04-01', 'sfc-list-0971:1995-04-07', 'sfc-list-0983:1995-04-21', 'sfc-list-0989:1995-04-28', 'sfc-list-0998:1995-05-19', 'sfc-list-1005:1995-05-26', 'sfc-list-1015:1995-06-23',
      'sfc-list-1025:1995-06-30', 'sfc-list-1042:1995-07-07', 'sfc-list-1053:1995-07-21', 'sfc-list-1060:1995-07-28', 'sfc-list-1062:1995-07-28', 'sfc-list-1063:1995-07-28', 'sfc-list-1078:1995-08-11', 'sfc-list-1082:1995-08-11', 'sfc-list-1102:1995-09-15', 'sfc-list-1108:1995-09-22',
      'sfc-list-1109:1995-09-22', 'sfc-list-1118:1995-09-29', 'sfc-list-1122:1995-09-29', 'sfc-list-1125:1995-09-29', 'sfc-list-1126:1995-09-29', 'sfc-list-1132:1995-10-06', 'sfc-list-1141:1995-10-20', 'sfc-list-1145:1995-10-27', 'sfc-list-1148:1995-10-27', 'sfc-list-1149:1995-10-27',
      'sfc-list-1162:1995-11-17', 'sfc-list-1163:1995-11-17', 'sfc-list-1164:1995-11-17', 'sfc-list-1165:1995-11-17', 'sfc-list-1169:1995-11-21', 'sfc-list-1172:1995-11-24', 'sfc-list-1180:1995-12-01', 'sfc-list-1181:1995-12-01', 'sfc-list-1217:1995-12-22', 'sfc-list-1234:1996-01-19',
      'sfc-list-1235:1996-01-19', 'sfc-list-1249:1996-02-23', 'sfc-list-1254:1996-03-01', 'sfc-list-1265:1996-03-15', 'sfc-list-1270:1996-03-22', 'sfc-list-1272:1996-03-22', 'sfc-list-1274:1996-03-22', 'sfc-list-1278:1996-03-29', 'sfc-list-1279:1996-03-29', 'sfc-list-1281:1996-03-29',
      'sfc-list-1284:1996-03-29', 'sfc-list-1288:1996-03-29', 'sfc-list-1289:1996-03-29', 'sfc-list-1294:1996-04-19', 'sfc-list-1300:1996-04-26', 'sfc-list-1313:1996-06-14', 'sfc-list-1315:1996-06-28', 'sfc-list-1317:1996-06-28', 'sfc-list-1319:1996-06-28', 'sfc-list-1320:1996-06-28',
      'sfc-list-1322:1996-06-28', 'sfc-list-1327:1996-07-19', 'sfc-list-1334:1996-07-26', 'sfc-list-1337:1996-08-06', 'sfc-list-1349:1996-09-13', 'sfc-list-1353:1996-09-27', 'sfc-list-1355:1996-09-27', 'sfc-list-1358:1996-09-27', 'sfc-list-1368:1996-11-29', 'sfc-list-1378:1996-12-20',
      'sfc-list-1387:1997-01-31', 'sfc-list-1394:1997-03-07', 'sfc-list-1401:1997-03-28', 'sfc-list-1405:1997-05-30', 'sfc-list-1407:1997-08-29', 'sfc-list-0011:1991-03-20', 'sfc-list-0014:1991-04-06', 'sfc-list-0015:1991-04-26', 'sfc-list-0036:1991-10-25', 'sfc-list-0066:1992-03-06',
      'sfc-list-0121:1992-07-17', 'sfc-list-0128:1992-07-24', 'sfc-list-0147:1992-08-28', 'sfc-list-0163:1992-10-16', 'sfc-list-0176:1992-11-20', 'sfc-list-0215:1992-12-18', 'sfc-list-0237:1993-01-22', 'sfc-list-0239:1993-01-22', 'sfc-list-0318:1993-06-11', 'sfc-list-0319:1993-06-11',
      'sfc-list-0330:1993-06-25', 'sfc-list-0347:1993-07-16', 'sfc-list-0354:1993-07-23', 'sfc-list-0449:1993-11-30', 'sfc-list-0475:1993-12-17', 'sfc-list-0513:1994-01-28', 'sfc-list-0514:1994-01-28', 'sfc-list-0528:1994-02-18', 'sfc-list-0571:1994-03-25', 'sfc-list-0583:1994-03-26',
      'sfc-list-0594:1994-04-15', 'sfc-list-0599:1994-04-22', 'sfc-list-0618:1994-05-27', 'sfc-list-0638:1994-06-24', 'sfc-list-0641:1994-06-25', 'sfc-list-0672:1994-07-29', 'sfc-list-0683:1994-08-05', 'sfc-list-0712:1994-09-15', 'sfc-list-0720:1994-09-22', 'sfc-list-0803:1994-12-02',
      'sfc-list-0806:1994-12-02', 'sfc-list-0848:1994-12-22', 'sfc-list-0874:1995-01-03', 'sfc-list-0884:1995-01-20', 'sfc-list-0892:1995-02-10', 'sfc-list-0906:1995-02-24', 'sfc-list-0914:1995-02-24', 'sfc-list-0944:1995-03-17', 'sfc-list-0946:1995-03-21', 'sfc-list-1011:1995-06-09',
      'sfc-list-1024:1995-06-30', 'sfc-list-1091:1995-08-25', 'sfc-list-1103:1995-09-15', 'sfc-list-1115:1995-09-29', 'sfc-list-1143:1995-10-27', 'sfc-list-1183:1995-12-01', 'sfc-list-1230:1995-12-29', 'sfc-list-1247:1996-02-09', 'sfc-list-1257:1996-03-01', 'sfc-list-1331:1996-07-26',
      'sfc-list-1345:1996-08-30'
    ]),
    ('https://www.super-famicom.jp/d_03.html', array[
      'sfc-list-0085:1992-04-03', 'sfc-list-0119:1992-07-17', 'sfc-list-0339:1993-07-11', 'sfc-list-0664:1994-07-22', 'sfc-list-0710:1994-09-09', 'sfc-list-1418:1998-03-19'
    ]),
    ('https://www.gavas.jp/products/detail.php?product_id=2698', array[
      'sfc-list-0486:1993-12-22'
    ]),
    ('https://www.suruga-ya.jp/product/detail/167000746', array[
      'sfc-list-0722:1994-09-22'
    ]),
    ('https://www.gavas.jp/products/detail.php?product_id=3314', array[
      'sfc-list-0834:1994-12-16'
    ]),
    ('https://www.suruga-ya.jp/product/detail/167000921', array[
      'sfc-list-0909:1995-02-24'
    ]),
    ('https://www.suruga-ya.jp/product/detail/167001193', array[
      'sfc-list-1170:1995-11-24'
    ]),
    ('https://www.otakaraou.com/product/15662', array[
      'sfc-list-0918:1995-02-24'
    ])
), verified as (
  select split_part(entry,':',1) catalog_key,split_part(entry,':',2)::date release_jp,source_url
  from source_groups cross join lateral unnest(entries) as t(entry)
), matched as (
  select g.id,v.release_jp,v.catalog_key,v.source_url
  from public.games g join verified v on v.catalog_key=g.catalog_key and v.release_jp=g.release_jp
  where g.platform_id='sfc'
), games_updated as (
  update public.games g set release_format='카트리지',
    source_urls=array(select distinct url from unnest(coalesce(g.source_urls,'{}')||array[i.source_url]) u(url) order by url)
  from matched i where i.id=g.id and nullif(btrim(g.release_format),'') is null returning g.id
), verified_codes(catalog_key,product_code,source_url) as (
  values
    ('sfc-list-0710', 'SHVC-3C', 'https://chromagi.com/nintendo/sfc-snes/shvc-3c/?lang=ja_JP'),
    ('sfc-list-0722', 'SHVC-P-A7SJ', 'https://www.suruga-ya.jp/product/detail/167000746'),
    ('sfc-list-0834', 'SHVC-P-AFTJ', 'https://www.suruga-ya.jp/product/detail/167000875'),
    ('sfc-list-0909', 'SHVC-P-AGCJ', 'https://www.suruga-ya.jp/product/detail/167000921'),
    ('sfc-list-1170', 'SHVC-52', 'https://www.suruga-ya.jp/product/detail/167001193')
), editions_added as (
  insert into public.game_editions(game_id,region,edition_name,release_date,product_code,format,source_urls)
  select m.id,'JP','일본 일반 카트리지판',m.release_jp,c.product_code,'카트리지',array[c.source_url]
  from matched m join verified_codes c using(catalog_key)
  where not exists(select 1 from public.game_editions e where e.game_id=m.id and e.region='JP'
    and (e.edition_name='일본 일반 카트리지판' or e.product_code=c.product_code))
  returning id
)
select (select count(*) from matched) matched,(select count(*) from games_updated) formats_filled,
       (select count(*) from editions_added) editions_added;
