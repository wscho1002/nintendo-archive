-- Japanese 3DS packages missing from the archive, and one title correction.
with incoming(catalog_key,title_ja,title_ko,release_jp,publisher,source_url) as (
  values
    ('3ds-jp-famista-climax','プロ野球 ファミスタ クライマックス','프로야구 패미스타 클라이맥스',date '2017-04-20','バンダイナムコエンターテインメント','https://www.famitsu.com/news/201701/18125025.html'),
    ('3ds-jp-cube-creator-dx','キューブクリエイターDX','큐브 크리에이터 DX',date '2017-04-27','アークシステムワークス','https://game.watch.impress.co.jp/docs/news/1057286.html'),
    ('3ds-jp-snack-world-trejarers','スナックワールド トレジャラーズ','스낵 월드 트레저러스',date '2017-08-10','レベルファイブ','https://www.level5.co.jp/news/20170626/'),
    ('3ds-jp-medarot-classics-kabuto','メダロット クラシックス カブトVer.','메다로트 클래식스 장수풍뎅이 버전',date '2017-12-21','イマジニア','https://www.famitsu.com/news/201712/18148370.html'),
    ('3ds-jp-medarot-classics-kuwagata','メダロット クラシックス クワガタVer.','메다로트 클래식스 사슴벌레 버전',date '2017-12-21','イマジニア','https://www.famitsu.com/news/201712/18148370.html')
), inserted as (
  insert into public.games (catalog_key,platform_id,title_ja,title_ko,title_ko_kind,release_jp,release_precision,publisher,japan_released,nintendo_published,nintendo_developed,release_format,source_urls)
  select i.catalog_key,'3ds',i.title_ja,i.title_ko,'translated',i.release_jp,'day',i.publisher,true,false,false,'카트리지',array[i.source_url,'https://www.nintendo.com/jp/games/howtodl/prepaidcard/img/3dscat_all.pdf']
  from incoming i
  where not exists (
    select 1 from public.games g where g.platform_id='3ds'
    and regexp_replace(lower(g.title_ja),'[[:space:]　.]+','','g')=regexp_replace(lower(i.title_ja),'[[:space:]　.]+','','g')
  )
  on conflict (catalog_key) do nothing
  returning catalog_key
), corrected as (
  update public.games
  set title_ja='弱虫ペダル 明日への高回転', title_ko='겁쟁이 페달 내일을 향한 고회전',
      source_urls=array_append(coalesce(source_urls,'{}'::text[]),'https://yowapeda.com/news/index_45.html')
  where catalog_key='3ds-jp-2015-0006'
    and title_ja='弱虫ペダル 栄光への高回転'
    and title_ko='겁쟁이 페달 영광을 향한 고회전'
    and title_ko_kind='translated' and release_jp=date '2015-01-29'
  returning catalog_key
)
select (select array_agg(catalog_key order by catalog_key) from inserted) as added,
       (select array_agg(catalog_key) from corrected) as corrected;
