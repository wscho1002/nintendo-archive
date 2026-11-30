-- Individually inspected Korean package images with visible Korean age rating.
with v(k,u,s) as(values ('kr-existing-switch-jp-core-0060','https://static.megamart.com/product/image/1331/13313098/13313098_1_960.jpg','https://www.megamart.com/product/13313098'),
('kr-switch-jp-core-0004','https://i.ebayimg.com/images/g/F3gAAOSwVrhirrpP/s-l1200.jpg','https://www.ebay.com/itm/394121614592'),
('kr-switch-jp-core-0091','https://img.danuri.io/catalog-image/504/755/018/987a24adaf2f45fcba5eb709f8c23f73.jpg?_v=20260419200855','https://prod.danawa.com/info/?pcode=18755504'),
('kr-switch-jp-core-0026','https://i.ebayimg.com/00/s/MTAyNFgxMDI0/z/-OQAAOSwhhdj2dJ~/%24_57.JPG?set_id=880000500F','https://www.ebay.com/itm/195579733912'),
('kr-switch-jp-core-0036','https://i.ebayimg.com/images/g/P10AAOSweelj0708/s-l1200.jpg','https://www.ebay.com/itm/195573635322'),
('kr-switch-jp-core-0025','https://www.costco.co.kr/medias/sys_master/images/h86/h36/61932410044446.jpg','https://www.costco.co.kr/ElectronicsComputers/Game/Gaming-Accessories/Nintendo-Switch-Super-Mario-Party/p/641970'),
('kr-bulk3-switch-jp-core-0090','https://i.ebayimg.com/images/g/D5UAAOSwVcZkACmz/s-l1200.jpg','https://www.ebay.com/itm/234917450723'),
('kr-bulk3-switch-jp-core-0105','https://img.danawa.com/prod_img/500000/529/947/img/35947529_1.jpg?_v=20240502090548','https://prod.danawa.com/info/?pcode=35947529'),
('kr-bulk4b-switch-bundle-pikmin-1-2','https://image.yes24.com/goods/139939034/XL','https://www.yes24.com/product/goods/139939034'),
('kr-switch-jp-core-0089','https://image2.lotteimall.com/goods/90/45/69/2134694590_1.jpg/dims/resizemc/550x550/optimize','https://m.lotteimall.com/goods/viewGoodsDetail.lotte?goods_no=2134694590'),
('kr-bulk3-switch-jp-core-0108','https://image.yes24.com/goods/138954279/XL','https://www.yes24.com/product/goods/138954279'),
('kr-switch2-jp-core-002-0008','https://i.ebayimg.com/images/g/6RAAAeSwhRRofzSZ/s-l1200.jpg','https://www.ebay.com/itm/396889208648'),
('kr-existing-switch-jp-core-0066','https://www.etlandmall.co.kr/nas/cdn/attach/product/2022/04/26/S4661931/S4661931_0_600.jpg','https://www.etlandmall.co.kr/pc/product/product.do?cateIdx=4427&prdMstCd=S4661931'),
('kr-switch-jp-core-0031','https://i.ebayimg.com/images/g/JdAAAOSwULZg65IC/s-l1200.jpg','https://www.ebay.com/itm/393437982492'),
('kr-existing-switch-jp-core-0070','https://i2.ruliweb.com/img/21/06/11/179f875ca2d242da.jpg','https://m.ruliweb.com/nin/board/300004/read/2245432'),
('kr-switch-jp-core-0027','https://thumbnail.coupangcdn.com/thumbnails/remote/492x492ex/image/vendor_inventory/2c75/a81d3fcffeeb12c5dbcd956571f2c69707292a1834296459a47228c99714.jpg','https://www.coupang.com/vp/products/158994392'))
update game_editions e set cover_url=v.u,source_urls=array(select distinct x from unnest(coalesce(e.source_urls,array[]::text[])||array[v.s]) x) from v where e.source_key=v.k and e.region='KR' and nullif(e.cover_url,'') is null returning e.source_key;