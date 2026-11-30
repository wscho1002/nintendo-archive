-- Korean artwork checked against actual search images.
with v(k,u,s) as(values ('kr-bulk3-switch-jp-core-0085','https://img.danawa.com/prod_img/500000/106/458/img/17458106_1.jpg?_v=20230428101123','https://prod.danawa.com/info/?pcode=17458106'),
('kr-wii-0028','https://cdn.gamemeca.com/gmdata/0000/123/338/NINTENWII18_120208.jpg','https://www.gamemeca.com/view.php?gid=123338'),
('kr-wii-0012','https://img.danawa.com/prod_img/500000/782/773/img/1773782_1.jpg?_v=20130809103954','https://prod.danawa.com/info/?pcode=1773782'),
('kr-existing-switch-jp-core-0073','https://img.danuri.io/catalog-image/280/491/014/bca9f6e960ac499b983dc4bf18f8dc2b.jpg?_v=20260415204724','https://prod.danawa.com/info/?pcode=14491280'),
('kr-bulk4-switch-jp-core-0077','https://image2.lotteimall.com/goods/77/14/99/1874991477_1.jpg/dims/resizemc/550x550/optimize','https://m.lotteimall.com/goods/viewGoodsDetail.lotte?goods_no=1874991477'),
('kr-bulk3-switch-jp-core-0037','https://cimg.cowave.kr/image/vendor_inventory/acd1/7fd56edc718ab20d9839c3c05e1309e497f3ebea602d125e72c52cc1db73.png','https://search.danawa.com/dsearch.php?query=아스트랄체인'),
('kr-switch-jp-core-0099','https://img.danawa.com/prod_img/500000/682/661/img/27661682_1.jpg?_v=20231005174828&shrink=360%3A360','https://prod.danawa.com/info/?pcode=27661682'),
('kr-switch-jp-core-0078','https://img.danawa.com/prod_img/500000/271/480/img/13480271_1.jpg?_v=20240425090817&shrink=360%3A360','https://prod.danawa.com/info/?pcode=13480271'),
('kr-switch-jp-core-0101','https://i.ebayimg.com/images/g/MVoAAOSw-iRlDXuY/s-l1200.jpg','https://www.ebay.com/itm/394894873912'),
('kr-switch-jp-core-0104','https://img.danawa.com/prod_img/500000/230/479/img/31479230_1.jpg?_v=20240219132926&shrink=360%3A360','https://prod.danawa.com/info/?pcode=31479230')) update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.s]) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.cover_url,'') is null returning e.source_key;
