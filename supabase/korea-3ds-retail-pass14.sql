with v(k,u,s) as(values
('kr-3ds-bulk2-007','https://cdn.gamemeca.com/gmdata/0000/830/146/work20150113-005.jpg','https://www.gametrics.com/news/News01_View.aspx?seqid=22350'),
('kr-bulk4b-3ds-jp-2015-0036','https://img.danawa.com/prod_img/500000/687/186/img/3186687_1.jpg?_v=20191002135503','https://prod.danawa.com/info/?pcode=3186687'),
('kr-3ds-bulk2-028','https://m.tcoa.co.kr/web/product/big/201709/544_shop1_459430.jpg','https://m.tcoa.co.kr/product/3ds-레이튼-미스터리-저니-일곱-대부호의-음모-한글/544/'))
update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.s]) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.cover_url,'') is null;
with v(k,n) as(values ('kr-bulk3-3ds-curated-0001','nintendogs + cats 시바 이누 & NEW친구들'),('kr-3ds-0011','nintendogs + cats 푸들 & NEW친구들'),('kr-3ds-0012','nintendogs + cats 프렌치 불 & NEW친구들'))
update game_editions e set local_title=v.n,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array['https://www.newspim.com/news/view/20120925000412']) x) from v where e.source_key=v.k and e.region='KR';