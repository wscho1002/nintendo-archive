-- Super Famicom media audit. Match stable catalog keys with the observed date.
-- Dates are only modified with a documented correction. Preserve existing genre and media metadata.
with verified_groups(release_format,genre,corrected_date,source_one,source_two,entries) as (
  values
    ('카트리지', '액션', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0001:1990-11-21', 'sfc-list-0004:1990-12-16', 'sfc-list-0008:1990-12-21', 'sfc-list-0025:1991-07-19', 'sfc-list-0032:1991-09-13', 'sfc-list-0035:1991-10-04', 'sfc-list-0038:1991-10-31', 'sfc-list-0039:1991-11-21',
      'sfc-list-0041:1991-12-06', 'sfc-list-0042:1991-12-13', 'sfc-list-0053:1991-12-27', 'sfc-list-0057:1992-01-11', 'sfc-list-0064:1992-02-28', 'sfc-list-0065:1992-02-28', 'sfc-list-0071:1992-03-20', 'sfc-list-0072:1992-03-20',
      'sfc-list-0075:1992-03-27', 'sfc-list-0076:1992-03-27', 'sfc-list-0083:1992-03-27', 'sfc-list-0084:1992-03-28', 'sfc-list-0089:1992-04-21', 'sfc-list-0100:1992-05-29', 'sfc-list-0105:1992-06-26', 'sfc-list-0114:1992-07-03',
      'sfc-list-0125:1992-07-24', 'sfc-list-0131:1992-07-31', 'sfc-list-0134:1992-07-31', 'sfc-list-0137:1992-08-07', 'sfc-list-0139:1992-08-07', 'sfc-list-0143:1992-08-11', 'sfc-list-0151:1992-09-12', 'sfc-list-0156:1992-09-25',
      'sfc-list-0166:1992-10-23', 'sfc-list-0170:1992-11-06', 'sfc-list-0175:1992-11-20', 'sfc-list-0182:1992-11-27', 'sfc-list-0185:1992-11-27', 'sfc-list-0202:1992-12-11', 'sfc-list-0205:1992-12-18', 'sfc-list-0212:1992-12-18',
      'sfc-list-0214:1992-12-18', 'sfc-list-0219:1992-12-22', 'sfc-list-0220:1992-12-22', 'sfc-list-0221:1992-12-22', 'sfc-list-0222:1992-12-22', 'sfc-list-0223:1992-12-23', 'sfc-list-0234:1993-01-08', 'sfc-list-0238:1993-01-22',
      'sfc-list-0241:1993-01-25', 'sfc-list-0244:1993-01-29', 'sfc-list-0245:1993-01-29', 'sfc-list-0251:1993-02-19', 'sfc-list-0257:1993-02-26', 'sfc-list-0262:1993-02-26', 'sfc-list-0264:1993-02-26', 'sfc-list-0276:1993-03-12',
      'sfc-list-0277:1993-03-12', 'sfc-list-0285:1993-03-25', 'sfc-list-0288:1993-03-26', 'sfc-list-0292:1993-03-26', 'sfc-list-0302:1993-04-09', 'sfc-list-0305:1993-04-23', 'sfc-list-0308:1993-04-23', 'sfc-list-0309:1993-04-28',
      'sfc-list-0314:1993-05-22', 'sfc-list-0315:1993-05-28', 'sfc-list-0325:1993-06-25', 'sfc-list-0327:1993-06-25', 'sfc-list-0331:1993-06-25', 'sfc-list-0333:1993-06-25', 'sfc-list-0334:1993-07-02', 'sfc-list-0337:1993-07-09',
      'sfc-list-0340:1993-07-14', 'sfc-list-0343:1993-07-16', 'sfc-list-0353:1993-07-23', 'sfc-list-0358:1993-07-30', 'sfc-list-0361:1993-07-30', 'sfc-list-0363:1993-07-30', 'sfc-list-0364:1993-07-30', 'sfc-list-0376:1993-08-27',
      'sfc-list-0380:1993-08-27', 'sfc-list-0383:1993-09-03', 'sfc-list-0395:1993-09-23', 'sfc-list-0396:1993-09-23', 'sfc-list-0405:1993-10-08', 'sfc-list-0411:1993-10-29', 'sfc-list-0415:1993-10-29', 'sfc-list-0424:1993-11-12',
      'sfc-list-0435:1993-11-26', 'sfc-list-0436:1993-11-26', 'sfc-list-0441:1993-11-26', 'sfc-list-0460:1993-12-10', 'sfc-list-0463:1993-12-10', 'sfc-list-0465:1993-12-17', 'sfc-list-0466:1993-12-17', 'sfc-list-0467:1993-12-17',
      'sfc-list-0469:1993-12-17', 'sfc-list-0471:1993-12-17', 'sfc-list-0479:1993-12-22', 'sfc-list-0480:1993-12-22', 'sfc-list-0484:1993-12-22', 'sfc-list-0485:1993-12-22', 'sfc-list-0496:1993-12-25', 'sfc-list-0497:1993-12-28',
      'sfc-list-0500:1993-12-29', 'sfc-list-0503:1994-01-07', 'sfc-list-0504:1994-01-07', 'sfc-list-0522:1994-02-11', 'sfc-list-0524:1994-02-11', 'sfc-list-0526:1994-02-18', 'sfc-list-0530:1994-02-18', 'sfc-list-0532:1994-02-25',
      'sfc-list-0542:1994-03-04', 'sfc-list-0546:1994-03-11', 'sfc-list-0554:1994-03-18', 'sfc-list-0566:1994-03-19', 'sfc-list-0569:1994-03-25', 'sfc-list-0573:1994-03-25', 'sfc-list-0576:1994-03-25', 'sfc-list-0592:1994-04-08',
      'sfc-list-0595:1994-04-15', 'sfc-list-0600:1994-04-28', 'sfc-list-0607:1994-04-29', 'sfc-list-0615:1994-05-27', 'sfc-list-0624:1994-06-10', 'sfc-list-0625:1994-06-10', 'sfc-list-0630:1994-06-17', 'sfc-list-0631:1994-06-17',
      'sfc-list-0636:1994-06-24', 'sfc-list-0648:1994-07-08', 'sfc-list-0655:1994-07-15', 'sfc-list-0660:1994-07-15', 'sfc-list-0661:1994-07-22', 'sfc-list-0662:1994-07-22', 'sfc-list-0677:1994-07-29', 'sfc-list-0681:1994-08-05',
      'sfc-list-0698:1994-08-26', 'sfc-list-0700:1994-08-26', 'sfc-list-0709:1994-09-09', 'sfc-list-0711:1994-09-15', 'sfc-list-0713:1994-09-16', 'sfc-list-0716:1994-09-18', 'sfc-list-0718:1994-09-21', 'sfc-list-0719:1994-09-22',
      'sfc-list-0726:1994-09-23', 'sfc-list-0737:1994-09-30', 'sfc-list-0742:1994-10-07', 'sfc-list-0752:1994-10-21', 'sfc-list-0759:1994-10-28', 'sfc-list-0767:1994-10-28', 'sfc-list-0772:1994-11-11', 'sfc-list-0774:1994-11-11',
      'sfc-list-0775:1994-11-11', 'sfc-list-0778:1994-11-18', 'sfc-list-0780:1994-11-18', 'sfc-list-0802:1994-11-26', 'sfc-list-0818:1994-12-09', 'sfc-list-0819:1994-12-16', 'sfc-list-0821:1994-12-16', 'sfc-list-0822:1994-12-16',
      'sfc-list-0823:1994-12-16', 'sfc-list-0826:1994-12-16', 'sfc-list-0841:1994-12-17', 'sfc-list-0863:1994-12-23', 'sfc-list-0867:1994-12-23', 'sfc-list-0869:1994-12-27', 'sfc-list-0872:1995-01-03', 'sfc-list-0873:1995-01-03',
      'sfc-list-0875:1995-01-03', 'sfc-list-0888:1995-01-27', 'sfc-list-0898:1995-02-17', 'sfc-list-0902:1995-02-17', 'sfc-list-0923:1995-02-25', 'sfc-list-0927:1995-03-03', 'sfc-list-0930:1995-03-10', 'sfc-list-0933:1995-03-17',
      'sfc-list-0938:1995-03-17', 'sfc-list-0949:1995-03-24', 'sfc-list-0966:1995-03-31', 'sfc-list-0984:1995-04-28', 'sfc-list-0991:1995-04-28', 'sfc-list-0995:1995-04-28', 'sfc-list-0999:1995-05-19', 'sfc-list-1003:1995-05-26',
      'sfc-list-1007:1995-05-26', 'sfc-list-1008:1995-05-26', 'sfc-list-1009:1995-05-26', 'sfc-list-1012:1995-06-09', 'sfc-list-1017:1995-06-23', 'sfc-list-1018:1995-06-23', 'sfc-list-1019:1995-06-23', 'sfc-list-1020:1995-06-23',
      'sfc-list-1044:1995-07-14', 'sfc-list-1051:1995-07-21', 'sfc-list-1052:1995-07-21', 'sfc-list-1059:1995-07-28', 'sfc-list-1061:1995-07-28', 'sfc-list-1071:1995-08-04', 'sfc-list-1075:1995-08-05', 'sfc-list-1081:1995-08-11',
      'sfc-list-1083:1995-08-11', 'sfc-list-1088:1995-08-25', 'sfc-list-1090:1995-08-25', 'sfc-list-1100:1995-09-15', 'sfc-list-1128:1995-09-29', 'sfc-list-1130:1995-09-29', 'sfc-list-1136:1995-10-13', 'sfc-list-1144:1995-10-27',
      'sfc-list-1150:1995-10-27', 'sfc-list-1151:1995-10-27', 'sfc-list-1157:1995-10-27', 'sfc-list-1167:1995-11-17', 'sfc-list-1168:1995-11-17', 'sfc-list-1171:1995-11-24', 'sfc-list-1176:1995-12-01', 'sfc-list-1177:1995-12-01',
      'sfc-list-1186:1995-12-08', 'sfc-list-1191:1995-12-08', 'sfc-list-1196:1995-12-15', 'sfc-list-1198:1995-12-15', 'sfc-list-1200:1995-12-15', 'sfc-list-1211:1995-12-22', 'sfc-list-1212:1995-12-22', 'sfc-list-1215:1995-12-22',
      'sfc-list-1222:1995-12-22', 'sfc-list-1269:1996-03-21', 'sfc-list-1271:1996-03-22', 'sfc-list-1286:1996-03-29', 'sfc-list-1295:1996-04-26', 'sfc-list-1296:1996-04-26', 'sfc-list-1309:1996-05-31', 'sfc-list-1339:1996-08-09',
      'sfc-list-1343:1996-08-23', 'sfc-list-1362:1996-10-18', 'sfc-list-1365:1996-11-23', 'sfc-list-1374:1996-12-20', 'sfc-list-1380:1996-12-20', 'sfc-list-1383:1996-12-27', 'sfc-list-1384:1997-01-15', 'sfc-list-1391:1997-02-28',
      'sfc-list-1392:1997-02-28', 'sfc-list-1393:1997-03-07', 'sfc-list-1395:1997-03-14', 'sfc-list-1419:1998-03-27', 'sfc-list-1421:1998-04-24'
    ]),
    ('카트리지', '레이싱', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0002:1990-11-21', 'sfc-list-0063:1992-02-21', 'sfc-list-0070:1992-03-19', 'sfc-list-0080:1992-03-27', 'sfc-list-0081:1992-03-27', 'sfc-list-0096:1992-04-28', 'sfc-list-0113:1992-07-03', 'sfc-list-0118:1992-07-17',
      'sfc-list-0129:1992-07-24', 'sfc-list-0146:1992-08-27', 'sfc-list-0165:1992-10-23', 'sfc-list-0177:1992-11-20', 'sfc-list-0213:1992-12-18', 'sfc-list-0265:1993-02-26', 'sfc-list-0283:1993-03-19', 'sfc-list-0329:1993-06-25',
      'sfc-list-0357:1993-07-29', 'sfc-list-0406:1993-10-15', 'sfc-list-0428:1993-11-12', 'sfc-list-0434:1993-11-26', 'sfc-list-0482:1993-12-22', 'sfc-list-0489:1993-12-24', 'sfc-list-0502:1994-01-03', 'sfc-list-0531:1994-02-25',
      'sfc-list-0588:1994-04-01', 'sfc-list-0597:1994-04-22', 'sfc-list-0621:1994-06-04', 'sfc-list-0633:1994-06-17', 'sfc-list-0656:1994-07-15', 'sfc-list-0665:1994-07-22', 'sfc-list-0734:1994-09-30', 'sfc-list-0739:1994-09-30',
      'sfc-list-0750:1994-10-21', 'sfc-list-0808:1994-12-02', 'sfc-list-0813:1994-12-09', 'sfc-list-0831:1994-12-16', 'sfc-list-0849:1994-12-22', 'sfc-list-0920:1995-02-24', 'sfc-list-0929:1995-03-04', 'sfc-list-0935:1995-03-17',
      'sfc-list-0987:1995-04-28', 'sfc-list-1033:1995-06-30', 'sfc-list-1040:1995-07-07', 'sfc-list-1045:1995-07-14', 'sfc-list-1092:1995-08-25', 'sfc-list-1129:1995-09-29', 'sfc-list-1154:1995-10-27', 'sfc-list-1175:1995-11-25',
      'sfc-list-1268:1996-03-15', 'sfc-list-1287:1996-03-29'
    ]),
    ('카트리지', '퍼즐', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0003:1990-12-01', 'sfc-list-0046:1991-12-18', 'sfc-list-0097:1992-04-28', 'sfc-list-0142:1992-08-07', 'sfc-list-0194:1992-12-04', 'sfc-list-0208:1992-12-18', 'sfc-list-0243:1993-01-29', 'sfc-list-0256:1993-02-26',
      'sfc-list-0336:1993-07-09', 'sfc-list-0427:1993-11-12', 'sfc-list-0456:1993-12-10', 'sfc-list-0481:1993-12-22', 'sfc-list-0492:1993-12-24', 'sfc-list-0495:1993-12-24', 'sfc-list-0508:1994-01-21', 'sfc-list-0518:1994-02-04',
      'sfc-list-0544:1994-03-04', 'sfc-list-0579:1994-03-25', 'sfc-list-0617:1994-05-27', 'sfc-list-0649:1994-07-08', 'sfc-list-0652:1994-07-15', 'sfc-list-0658:1994-07-15', 'sfc-list-0682:1994-08-05', 'sfc-list-0706:1994-08-31',
      'sfc-list-0707:1994-08-31', 'sfc-list-0749:1994-10-19', 'sfc-list-0763:1994-10-28', 'sfc-list-0779:1994-11-18', 'sfc-list-0798:1994-11-25', 'sfc-list-0815:1994-12-09', 'sfc-list-0829:1994-12-16', 'sfc-list-0836:1994-12-16',
      'sfc-list-0838:1994-12-16', 'sfc-list-0879:1995-01-13', 'sfc-list-0895:1995-02-10', 'sfc-list-0897:1995-02-10', 'sfc-list-0907:1995-02-24', 'sfc-list-0924:1995-03-01', 'sfc-list-0942:1995-03-17', 'sfc-list-0943:1995-03-17',
      'sfc-list-0972:1995-04-14', 'sfc-list-1001:1995-05-26', 'sfc-list-1054:1995-07-21', 'sfc-list-1065:1995-07-28', 'sfc-list-1077:1995-08-11', 'sfc-list-1097:1995-09-14', 'sfc-list-1106:1995-09-22', 'sfc-list-1137:1995-10-13',
      'sfc-list-1139:1995-10-20', 'sfc-list-1142:1995-10-27', 'sfc-list-1179:1995-12-01', 'sfc-list-1184:1995-12-08', 'sfc-list-1188:1995-12-08', 'sfc-list-1189:1995-12-08', 'sfc-list-1236:1996-01-26', 'sfc-list-1255:1996-03-01',
      'sfc-list-1262:1996-03-08', 'sfc-list-1304:1996-05-24', 'sfc-list-1316:1996-06-28', 'sfc-list-1352:1996-09-20', 'sfc-list-1359:1996-09-27', 'sfc-list-1388:1997-01-31', 'sfc-list-1403:1997-04-25'
    ]),
    ('카트리지', '시뮬레이션', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0005:1990-12-16', 'sfc-list-0033:1991-09-15', 'sfc-list-0051:1991-12-21', 'sfc-list-0055:1991-12-29', 'sfc-list-0086:1992-04-05', 'sfc-list-0101:1992-05-29', 'sfc-list-0106:1992-06-26', 'sfc-list-0124:1992-07-24',
      'sfc-list-0135:1992-08-05', 'sfc-list-0155:1992-09-24', 'sfc-list-0157:1992-09-25', 'sfc-list-0158:1992-09-25', 'sfc-list-0161:1992-09-29', 'sfc-list-0162:1992-10-09', 'sfc-list-0164:1992-10-22', 'sfc-list-0171:1992-11-08',
      'sfc-list-0183:1992-11-27', 'sfc-list-0186:1992-11-27', 'sfc-list-0211:1992-12-18', 'sfc-list-0217:1992-12-19', 'sfc-list-0236:1993-01-16', 'sfc-list-0240:1993-01-22', 'sfc-list-0247:1993-01-29', 'sfc-list-0253:1993-02-19',
      'sfc-list-0258:1993-02-26', 'sfc-list-0259:1993-02-26', 'sfc-list-0260:1993-02-26', 'sfc-list-0275:1993-03-12', 'sfc-list-0286:1993-03-25', 'sfc-list-0293:1993-03-26', 'sfc-list-0298:1993-04-02', 'sfc-list-0301:1993-04-07',
      'sfc-list-0332:1993-06-25', 'sfc-list-0342:1993-07-16', 'sfc-list-0349:1993-07-23', 'sfc-list-0352:1993-07-23', 'sfc-list-0365:1993-08-05', 'sfc-list-0377:1993-08-27', 'sfc-list-0417:1993-10-29', 'sfc-list-0446:1993-11-26',
      'sfc-list-0455:1993-12-09', 'sfc-list-0477:1993-12-22', 'sfc-list-0483:1993-12-22', 'sfc-list-0509:1994-01-21', 'sfc-list-0511:1994-01-28', 'sfc-list-0516:1994-01-28', 'sfc-list-0523:1994-02-11', 'sfc-list-0525:1994-02-11',
      'sfc-list-0535:1994-02-25', 'sfc-list-0549:1994-03-11', 'sfc-list-0552:1994-03-11', 'sfc-list-0572:1994-03-25', 'sfc-list-0590:1994-04-06', 'sfc-list-0598:1994-04-22', 'sfc-list-0614:1994-05-27', 'sfc-list-0690:1994-08-12',
      'sfc-list-0727:1994-09-23', 'sfc-list-0743:1994-10-07', 'sfc-list-0766:1994-10-28', 'sfc-list-0769:1994-10-28', 'sfc-list-0777:1994-11-18', 'sfc-list-0811:1994-12-09', 'sfc-list-0846:1994-12-22', 'sfc-list-0856:1994-12-22',
      'sfc-list-0860:1994-12-22', 'sfc-list-0891:1995-02-03', 'sfc-list-0899:1995-02-17', 'sfc-list-0905:1995-02-19', 'sfc-list-0912:1995-02-24', 'sfc-list-0919:1995-02-24', 'sfc-list-0934:1995-03-17', 'sfc-list-0958:1995-03-30',
      'sfc-list-0974:1995-04-21', 'sfc-list-0979:1995-04-21', 'sfc-list-0996:1995-05-19', 'sfc-list-1000:1995-05-26', 'sfc-list-1030:1995-06-30', 'sfc-list-1031:1995-06-30', 'sfc-list-1034:1995-06-30', 'sfc-list-1035:1995-06-30',
      'sfc-list-1038:1995-07-07', 'sfc-list-1064:1995-07-28', 'sfc-list-1069:1995-07-28', 'sfc-list-1079:1995-08-11', 'sfc-list-1093:1995-09-01', 'sfc-list-1096:1995-09-08', 'sfc-list-1116:1995-09-29', 'sfc-list-1124:1995-09-29',
      'sfc-list-1134:1995-10-06', 'sfc-list-1146:1995-10-27', 'sfc-list-1158:1995-11-02', 'sfc-list-1187:1995-12-08', 'sfc-list-1199:1995-12-15', 'sfc-list-1201:1995-12-15', 'sfc-list-1203:1995-12-15', 'sfc-list-1208:1995-12-22',
      'sfc-list-1213:1995-12-22', 'sfc-list-1214:1995-12-22', 'sfc-list-1221:1995-12-22', 'sfc-list-1226:1995-12-28', 'sfc-list-1238:1996-01-26', 'sfc-list-1241:1996-01-26', 'sfc-list-1245:1996-02-09', 'sfc-list-1246:1996-02-09',
      'sfc-list-1261:1996-03-08', 'sfc-list-1282:1996-03-29', 'sfc-list-1303:1996-05-14', 'sfc-list-1312:1996-06-14', 'sfc-list-1328:1996-07-26', 'sfc-list-1329:1996-07-26', 'sfc-list-1330:1996-07-26', 'sfc-list-1335:1996-07-26',
      'sfc-list-1341:1996-08-23', 'sfc-list-1342:1996-08-23', 'sfc-list-1354:1996-09-27', 'sfc-list-1356:1996-09-27', 'sfc-list-1357:1996-09-27', 'sfc-list-1376:1996-12-20', 'sfc-list-1381:1996-12-27'
    ]),
    ('카트리지', '스포츠', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0006:1990-12-21', 'sfc-list-0010:1991-02-23', 'sfc-list-0013:1991-04-05', 'sfc-list-0016:1991-05-17', 'sfc-list-0020:1991-07-02', 'sfc-list-0022:1991-07-12', 'sfc-list-0028:1991-08-09', 'sfc-list-0030:1991-08-30',
      'sfc-list-0034:1991-09-20', 'sfc-list-0043:1991-12-13', 'sfc-list-0047:1991-12-20', 'sfc-list-0058:1992-01-17', 'sfc-list-0073:1992-03-27', 'sfc-list-0074:1992-03-27', 'sfc-list-0088:1992-04-10', 'sfc-list-0090:1992-04-24',
      'sfc-list-0092:1992-04-24', 'sfc-list-0095:1992-04-28', 'sfc-list-0103:1992-06-19', 'sfc-list-0107:1992-06-26', 'sfc-list-0108:1992-06-26', 'sfc-list-0110:1992-07-03', 'sfc-list-0111:1992-07-03', 'sfc-list-0127:1992-07-24',
      'sfc-list-0133:1992-07-31', 'sfc-list-0138:1992-08-07', 'sfc-list-0148:1992-08-28', 'sfc-list-0154:1992-09-18', 'sfc-list-0187:1992-11-27', 'sfc-list-0188:1992-11-27', 'sfc-list-0191:1992-12-04', 'sfc-list-0193:1992-12-04',
      'sfc-list-0196:1992-12-11', 'sfc-list-0200:1992-12-11', 'sfc-list-0204:1992-12-18', 'sfc-list-0209:1992-12-18', 'sfc-list-0225:1992-12-25', 'sfc-list-0226:1992-12-25', 'sfc-list-0227:1992-12-25', 'sfc-list-0230:1992-12-25',
      'sfc-list-0242:1993-01-29', 'sfc-list-0248:1993-01-29', 'sfc-list-0250:1993-02-12', 'sfc-list-0263:1993-02-26', 'sfc-list-0271:1993-03-05', 'sfc-list-0274:1993-03-12', 'sfc-list-0278:1993-03-12', 'sfc-list-0279:1993-03-19',
      'sfc-list-0290:1993-03-26', 'sfc-list-0295:1993-03-26', 'sfc-list-0300:1993-04-03', 'sfc-list-0310:1993-04-28', 'sfc-list-0313:1993-05-21', 'sfc-list-0326:1993-06-25', 'sfc-list-0338:1993-07-09', 'sfc-list-0344:1993-07-16',
      'sfc-list-0346:1993-07-16', 'sfc-list-0348:1993-07-16', 'sfc-list-0350:1993-07-23', 'sfc-list-0355:1993-07-23', 'sfc-list-0366:1993-08-06', 'sfc-list-0367:1993-08-06', 'sfc-list-0369:1993-08-06', 'sfc-list-0370:1993-08-06',
      'sfc-list-0371:1993-08-06', 'sfc-list-0375:1993-08-20', 'sfc-list-0378:1993-08-27', 'sfc-list-0379:1993-08-27', 'sfc-list-0382:1993-08-27', 'sfc-list-0388:1993-09-14', 'sfc-list-0390:1993-09-17', 'sfc-list-0391:1993-09-17',
      'sfc-list-0394:1993-09-22', 'sfc-list-0398:1993-09-24', 'sfc-list-0400:1993-09-30', 'sfc-list-0401:1993-10-01', 'sfc-list-0416:1993-10-29', 'sfc-list-0421:1993-10-29', 'sfc-list-0423:1993-11-05', 'sfc-list-0425:1993-11-12',
      'sfc-list-0433:1993-11-23', 'sfc-list-0437:1993-11-26', 'sfc-list-0438:1993-11-26', 'sfc-list-0439:1993-11-26', 'sfc-list-0443:1993-11-26', 'sfc-list-0447:1993-11-26', 'sfc-list-0452:1993-12-03', 'sfc-list-0459:1993-12-10',
      'sfc-list-0470:1993-12-17', 'sfc-list-0474:1993-12-17', 'sfc-list-0487:1993-12-22', 'sfc-list-0490:1993-12-24', 'sfc-list-0519:1994-02-04', 'sfc-list-0533:1994-02-25', 'sfc-list-0538:1994-02-25', 'sfc-list-0541:1994-03-04',
      'sfc-list-0545:1994-03-04', 'sfc-list-0547:1994-03-11', 'sfc-list-0548:1994-03-11', 'sfc-list-0553:1994-03-18', 'sfc-list-0570:1994-03-25', 'sfc-list-0578:1994-03-25', 'sfc-list-0582:1994-03-25', 'sfc-list-0586:1994-03-31',
      'sfc-list-0591:1994-04-08', 'sfc-list-0602:1994-04-28', 'sfc-list-0608:1994-04-29', 'sfc-list-0609:1994-04-29', 'sfc-list-0611:1994-05-01', 'sfc-list-0628:1994-06-17', 'sfc-list-0632:1994-06-17', 'sfc-list-0643:1994-06-25',
      'sfc-list-0644:1994-06-28', 'sfc-list-0650:1994-07-08', 'sfc-list-0651:1994-07-08', 'sfc-list-0663:1994-07-22', 'sfc-list-0667:1994-07-28', 'sfc-list-0668:1994-07-29', 'sfc-list-0670:1994-07-29', 'sfc-list-0673:1994-07-29',
      'sfc-list-0678:1994-08-03', 'sfc-list-0679:1994-08-05', 'sfc-list-0686:1994-08-05', 'sfc-list-0689:1994-08-12', 'sfc-list-0692:1994-08-12', 'sfc-list-0695:1994-08-12', 'sfc-list-0704:1994-08-26', 'sfc-list-0721:1994-09-22',
      'sfc-list-0724:1994-09-22', 'sfc-list-0730:1994-09-23', 'sfc-list-0732:1994-09-30', 'sfc-list-0738:1994-09-30', 'sfc-list-0748:1994-10-16', 'sfc-list-0753:1994-10-21', 'sfc-list-0756:1994-10-21', 'sfc-list-0761:1994-10-28',
      'sfc-list-0762:1994-10-28', 'sfc-list-0765:1994-10-28', 'sfc-list-0773:1994-11-11', 'sfc-list-0793:1994-11-25', 'sfc-list-0794:1994-11-25', 'sfc-list-0801:1994-11-25', 'sfc-list-0812:1994-12-09', 'sfc-list-0825:1994-12-16',
      'sfc-list-0828:1994-12-16', 'sfc-list-0830:1994-12-16', 'sfc-list-0832:1994-12-16', 'sfc-list-0835:1994-12-16', 'sfc-list-0842:1994-12-20', 'sfc-list-0850:1994-12-22', 'sfc-list-0851:1994-12-22', 'sfc-list-0864:1994-12-23',
      'sfc-list-0865:1994-12-23', 'sfc-list-0901:1995-02-17', 'sfc-list-0908:1995-02-24', 'sfc-list-0916:1995-02-24', 'sfc-list-0917:1995-02-24', 'sfc-list-0925:1995-03-03', 'sfc-list-0932:1995-03-17', 'sfc-list-0960:1995-03-31',
      'sfc-list-0976:1995-04-21', 'sfc-list-0988:1995-04-28', 'sfc-list-0990:1995-04-28', 'sfc-list-1026:1995-06-30', 'sfc-list-1027:1995-06-30', 'sfc-list-1032:1995-06-30', 'sfc-list-1046:1995-07-14', 'sfc-list-1067:1995-07-28',
      'sfc-list-1070:1995-08-04', 'sfc-list-1073:1995-08-04', 'sfc-list-1076:1995-08-10', 'sfc-list-1084:1995-08-11', 'sfc-list-1086:1995-08-25', 'sfc-list-1087:1995-08-25', 'sfc-list-1112:1995-09-22', 'sfc-list-1113:1995-09-29',
      'sfc-list-1133:1995-10-06', 'sfc-list-1140:1995-10-20', 'sfc-list-1147:1995-10-27', 'sfc-list-1152:1995-10-27', 'sfc-list-1166:1995-11-17', 'sfc-list-1190:1995-12-08', 'sfc-list-1204:1995-12-15', 'sfc-list-1205:1995-12-15',
      'sfc-list-1216:1995-12-22', 'sfc-list-1218:1995-12-22', 'sfc-list-1225:1995-12-27', 'sfc-list-1237:1996-01-26', 'sfc-list-1252:1996-02-29', 'sfc-list-1253:1996-02-29', 'sfc-list-1258:1996-03-01', 'sfc-list-1259:1996-03-01',
      'sfc-list-1276:1996-03-22', 'sfc-list-1283:1996-03-29', 'sfc-list-1297:1996-04-26', 'sfc-list-1310:1996-05-31', 'sfc-list-1311:1996-06-01', 'sfc-list-1324:1996-07-19', 'sfc-list-1325:1996-07-19', 'sfc-list-1338:1996-08-09',
      'sfc-list-1344:1996-08-24', 'sfc-list-1350:1996-09-13', 'sfc-list-1385:1997-01-17', 'sfc-list-1390:1997-02-21', 'sfc-list-1398:1997-03-20', 'sfc-list-1406:1997-08-01'
    ]),
    ('카트리지', '슈팅', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0007:1990-12-21', 'sfc-list-0012:1991-03-29', 'sfc-list-0023:1991-07-13', 'sfc-list-0027:1991-07-26', 'sfc-list-0031:1991-08-31', 'sfc-list-0040:1991-11-29', 'sfc-list-0049:1991-12-20', 'sfc-list-0052:1991-12-27',
      'sfc-list-0094:1992-04-28', 'sfc-list-0126:1992-07-24', 'sfc-list-0140:1992-08-07', 'sfc-list-0149:1992-09-11', 'sfc-list-0150:1992-09-11', 'sfc-list-0167:1992-10-29', 'sfc-list-0173:1992-11-13', 'sfc-list-0203:1992-12-14',
      'sfc-list-0255:1993-02-21', 'sfc-list-0281:1993-03-19', 'sfc-list-0289:1993-03-26', 'sfc-list-0294:1993-03-26', 'sfc-list-0323:1993-06-21', 'sfc-list-0324:1993-06-21', 'sfc-list-0341:1993-07-14', 'sfc-list-0351:1993-07-23',
      'sfc-list-0362:1993-07-30', 'sfc-list-0397:1993-09-24', 'sfc-list-0402:1993-10-01', 'sfc-list-0413:1993-10-29', 'sfc-list-0458:1993-12-10', 'sfc-list-0536:1994-02-25', 'sfc-list-0619:1994-05-27', 'sfc-list-0639:1994-06-24',
      'sfc-list-0694:1994-08-12', 'sfc-list-0791:1994-11-25', 'sfc-list-0881:1995-01-13', 'sfc-list-0926:1995-03-03', 'sfc-list-1036:1995-07-07', 'sfc-list-1194:1995-12-15', 'sfc-list-1251:1996-02-23', 'sfc-list-1260:1996-03-01',
      'sfc-list-1332:1996-07-26', 'sfc-list-1375:1996-12-20', 'sfc-list-1412:1997-12-19'
    ]),
    ('카트리지', 'RPG', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0017:1991-05-24', 'sfc-list-0018:1991-05-28', 'sfc-list-0024:1991-07-19', 'sfc-list-0037:1991-10-29', 'sfc-list-0048:1991-12-20', 'sfc-list-0059:1992-01-25', 'sfc-list-0060:1992-01-28', 'sfc-list-0062:1992-02-14',
      'sfc-list-0068:1992-03-19', 'sfc-list-0091:1992-04-24', 'sfc-list-0093:1992-04-24', 'sfc-list-0112:1992-07-03', 'sfc-list-0130:1992-07-28', 'sfc-list-0160:1992-09-27', 'sfc-list-0168:1992-10-30', 'sfc-list-0169:1992-10-30',
      'sfc-list-0189:1992-11-27', 'sfc-list-0195:1992-12-06', 'sfc-list-0197:1992-12-11', 'sfc-list-0206:1992-12-18', 'sfc-list-0266:1993-03-05', 'sfc-list-0267:1993-03-05', 'sfc-list-0272:1993-03-05', 'sfc-list-0306:1993-04-23',
      'sfc-list-0307:1993-04-23', 'sfc-list-0317:1993-06-04', 'sfc-list-0321:1993-06-18', 'sfc-list-0328:1993-06-25', 'sfc-list-0356:1993-07-23', 'sfc-list-0372:1993-08-06', 'sfc-list-0392:1993-09-19', 'sfc-list-0410:1993-10-22',
      'sfc-list-0422:1993-11-05', 'sfc-list-0445:1993-11-26', 'sfc-list-0457:1993-12-10', 'sfc-list-0468:1993-12-17', 'sfc-list-0473:1993-12-17', 'sfc-list-0476:1993-12-18', 'sfc-list-0488:1993-12-24', 'sfc-list-0543:1994-03-04',
      'sfc-list-0558:1994-03-18', 'sfc-list-0565:1994-03-18', 'sfc-list-0589:1994-04-02', 'sfc-list-0610:1994-04-29', 'sfc-list-0635:1994-06-24', 'sfc-list-0647:1994-07-08', 'sfc-list-0654:1994-07-15', 'sfc-list-0676:1994-07-29',
      'sfc-list-0680:1994-08-05', 'sfc-list-0701:1994-08-26', 'sfc-list-0705:1994-08-27', 'sfc-list-0708:1994-09-02', 'sfc-list-0755:1994-10-21', 'sfc-list-0760:1994-10-28', 'sfc-list-0781:1994-11-18', 'sfc-list-0787:1994-11-18',
      'sfc-list-0807:1994-12-02', 'sfc-list-0847:1994-12-22', 'sfc-list-0870:1994-12-29', 'sfc-list-0910:1995-02-24', 'sfc-list-0922:1995-02-25', 'sfc-list-0928:1995-03-04', 'sfc-list-0931:1995-03-11', 'sfc-list-0936:1995-03-17',
      'sfc-list-0940:1995-03-17', 'sfc-list-0965:1995-03-31', 'sfc-list-0975:1995-04-21', 'sfc-list-0978:1995-04-21', 'sfc-list-1022:1995-06-23', 'sfc-list-1043:1995-07-14', 'sfc-list-1047:1995-07-14', 'sfc-list-1068:1995-07-28',
      'sfc-list-1072:1995-08-04', 'sfc-list-1107:1995-09-22', 'sfc-list-1117:1995-09-29', 'sfc-list-1119:1995-09-29', 'sfc-list-1120:1995-09-29', 'sfc-list-1135:1995-10-06', 'sfc-list-1153:1995-10-27', 'sfc-list-1161:1995-11-11',
      'sfc-list-1178:1995-12-01', 'sfc-list-1192:1995-12-09', 'sfc-list-1193:1995-12-15', 'sfc-list-1210:1995-12-22', 'sfc-list-1223:1995-12-22', 'sfc-list-1232:1996-01-12', 'sfc-list-1240:1996-01-26', 'sfc-list-1244:1996-02-02',
      'sfc-list-1264:1996-03-09', 'sfc-list-1290:1996-04-05', 'sfc-list-1292:1996-04-12', 'sfc-list-1305:1996-05-24', 'sfc-list-1306:1996-05-24', 'sfc-list-1308:1996-05-31', 'sfc-list-1323:1996-07-19', 'sfc-list-1336:1996-08-02',
      'sfc-list-1340:1996-08-09', 'sfc-list-1351:1996-09-20', 'sfc-list-1370:1996-12-06', 'sfc-list-1377:1996-12-20', 'sfc-list-1389:1997-01-31', 'sfc-list-1399:1997-03-28', 'sfc-list-1400:1997-03-28'
    ]),
    ('카트리지', '액션 RPG', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0019:1991-06-21', 'sfc-list-0045:1991-12-13', 'sfc-list-0054:1991-12-28', 'sfc-list-0061:1992-01-31', 'sfc-list-0141:1992-08-07', 'sfc-list-0261:1993-02-26', 'sfc-list-0282:1993-03-19', 'sfc-list-0368:1993-08-06',
      'sfc-list-0403:1993-10-01', 'sfc-list-0408:1993-10-22', 'sfc-list-0429:1993-11-19', 'sfc-list-0448:1993-11-27', 'sfc-list-0515:1994-01-28', 'sfc-list-0574:1994-03-25', 'sfc-list-0642:1994-06-25', 'sfc-list-0981:1995-04-21',
      'sfc-list-1016:1995-06-23', 'sfc-list-1131:1995-09-30', 'sfc-list-1138:1995-10-20', 'sfc-list-1228:1995-12-29', 'sfc-list-1267:1996-03-15', 'sfc-list-1273:1996-03-22', 'sfc-list-1314:1996-06-28', 'sfc-list-1386:1997-01-17'
    ]),
    ('카트리지', '테이블 게임', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0029:1991-08-23', 'sfc-list-0044:1991-12-13', 'sfc-list-0087:1992-04-05', 'sfc-list-0104:1992-06-19', 'sfc-list-0122:1992-07-17', 'sfc-list-0136:1992-08-07', 'sfc-list-0145:1992-08-22', 'sfc-list-0152:1992-09-12',
      'sfc-list-0210:1992-12-18', 'sfc-list-0216:1992-12-18', 'sfc-list-0224:1992-12-25', 'sfc-list-0228:1992-12-25', 'sfc-list-0254:1993-02-19', 'sfc-list-0270:1993-03-05', 'sfc-list-0303:1993-04-16', 'sfc-list-0312:1993-05-14',
      'sfc-list-0316:1993-05-28', 'sfc-list-0320:1993-06-11', 'sfc-list-0322:1993-06-18', 'sfc-list-0359:1993-07-30', 'sfc-list-0360:1993-07-30', 'sfc-list-0399:1993-09-24', 'sfc-list-0412:1993-10-29', 'sfc-list-0419:1993-10-29',
      'sfc-list-0426:1993-11-12', 'sfc-list-0431:1993-11-19', 'sfc-list-0432:1993-11-19', 'sfc-list-0442:1993-11-26', 'sfc-list-0450:1993-12-02', 'sfc-list-0454:1993-12-03', 'sfc-list-0461:1993-12-10', 'sfc-list-0472:1993-12-17',
      'sfc-list-0506:1994-01-08', 'sfc-list-0517:1994-02-04', 'sfc-list-0521:1994-02-11', 'sfc-list-0556:1994-03-18', 'sfc-list-0560:1994-03-18', 'sfc-list-0563:1994-03-18', 'sfc-list-0577:1994-03-25', 'sfc-list-0581:1994-03-25',
      'sfc-list-0584:1994-03-30', 'sfc-list-0587:1994-04-01', 'sfc-list-0593:1994-04-08', 'sfc-list-0601:1994-04-28', 'sfc-list-0604:1994-04-28', 'sfc-list-0613:1994-05-20', 'sfc-list-0634:1994-06-17', 'sfc-list-0645:1994-07-01',
      'sfc-list-0653:1994-07-15', 'sfc-list-0659:1994-07-15', 'sfc-list-0666:1994-07-22', 'sfc-list-0671:1994-07-29', 'sfc-list-0674:1994-07-29', 'sfc-list-0675:1994-07-29', 'sfc-list-0685:1994-08-05', 'sfc-list-0687:1994-08-05',
      'sfc-list-0693:1994-08-12', 'sfc-list-0696:1994-08-19', 'sfc-list-0697:1994-08-19', 'sfc-list-0714:1994-09-16', 'sfc-list-0723:1994-09-22', 'sfc-list-0728:1994-09-23', 'sfc-list-0729:1994-09-23', 'sfc-list-0733:1994-09-30',
      'sfc-list-0747:1994-10-15', 'sfc-list-0754:1994-10-21', 'sfc-list-0757:1994-10-21', 'sfc-list-0758:1994-10-28', 'sfc-list-0771:1994-10-28', 'sfc-list-0784:1994-11-18', 'sfc-list-0788:1994-11-18', 'sfc-list-0790:1994-11-18',
      'sfc-list-0792:1994-11-25', 'sfc-list-0795:1994-11-25', 'sfc-list-0799:1994-11-25', 'sfc-list-0800:1994-11-25', 'sfc-list-0805:1994-12-02', 'sfc-list-0809:1994-12-09', 'sfc-list-0814:1994-12-09', 'sfc-list-0827:1994-12-16',
      'sfc-list-0833:1994-12-16', 'sfc-list-0837:1994-12-16', 'sfc-list-0839:1994-12-16', 'sfc-list-0840:1994-12-16', 'sfc-list-0858:1994-12-22', 'sfc-list-0859:1994-12-22', 'sfc-list-0862:1994-12-22', 'sfc-list-0866:1994-12-23',
      'sfc-list-0878:1995-01-13', 'sfc-list-0882:1995-01-13', 'sfc-list-0887:1995-01-27', 'sfc-list-0889:1995-01-27', 'sfc-list-0890:1995-01-27', 'sfc-list-0893:1995-02-10', 'sfc-list-0903:1995-02-17', 'sfc-list-0904:1995-02-17',
      'sfc-list-0911:1995-02-24', 'sfc-list-0921:1995-02-24', 'sfc-list-0937:1995-03-17', 'sfc-list-0950:1995-03-24', 'sfc-list-0963:1995-03-31', 'sfc-list-0964:1995-03-31', 'sfc-list-0980:1995-04-21', 'sfc-list-0982:1995-04-21',
      'sfc-list-0985:1995-04-28', 'sfc-list-0986:1995-04-28', 'sfc-list-0994:1995-04-28', 'sfc-list-1006:1995-05-26', 'sfc-list-1010:1995-06-02', 'sfc-list-1013:1995-06-10', 'sfc-list-1021:1995-06-23', 'sfc-list-1023:1995-06-23',
      'sfc-list-1028:1995-06-30', 'sfc-list-1039:1995-07-07', 'sfc-list-1041:1995-07-07', 'sfc-list-1050:1995-07-14', 'sfc-list-1055:1995-07-21', 'sfc-list-1056:1995-07-21', 'sfc-list-1066:1995-07-28', 'sfc-list-1080:1995-08-11',
      'sfc-list-1085:1995-08-11', 'sfc-list-1094:1995-09-01', 'sfc-list-1095:1995-09-08', 'sfc-list-1099:1995-09-14', 'sfc-list-1110:1995-09-22', 'sfc-list-1114:1995-09-29', 'sfc-list-1127:1995-09-29', 'sfc-list-1155:1995-10-27',
      'sfc-list-1156:1995-10-27', 'sfc-list-1159:1995-11-02', 'sfc-list-1182:1995-12-01', 'sfc-list-1185:1995-12-08', 'sfc-list-1195:1995-12-15', 'sfc-list-1202:1995-12-15', 'sfc-list-1206:1995-12-15', 'sfc-list-1207:1995-12-20',
      'sfc-list-1224:1995-12-22', 'sfc-list-1227:1995-12-29', 'sfc-list-1229:1995-12-29', 'sfc-list-1231:1995-12-29', 'sfc-list-1239:1996-01-26', 'sfc-list-1242:1996-01-26', 'sfc-list-1248:1996-02-16', 'sfc-list-1250:1996-02-23',
      'sfc-list-1263:1996-03-08', 'sfc-list-1275:1996-03-22', 'sfc-list-1277:1996-03-22', 'sfc-list-1291:1996-04-05', 'sfc-list-1301:1996-04-26', 'sfc-list-1318:1996-06-28', 'sfc-list-1326:1996-07-19', 'sfc-list-1333:1996-07-26',
      'sfc-list-1346:1996-08-30', 'sfc-list-1348:1996-08-30', 'sfc-list-1363:1996-10-25', 'sfc-list-1366:1996-11-29', 'sfc-list-1367:1996-11-29', 'sfc-list-1371:1996-12-06', 'sfc-list-1372:1996-12-19', 'sfc-list-1379:1996-12-20',
      'sfc-list-1382:1996-12-27', 'sfc-list-1396:1997-03-14', 'sfc-list-1397:1997-03-15', 'sfc-list-1402:1997-04-18', 'sfc-list-1404:1997-05-16', 'sfc-list-1408:1997-09-12', 'sfc-list-1415:1998-01-30'
    ]),
    ('카트리지', '어드벤처', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0067:1992-03-07', 'sfc-list-0252:1993-02-19', 'sfc-list-0268:1993-03-05', 'sfc-list-0389:1993-09-17', 'sfc-list-0444:1993-11-26', 'sfc-list-0567:1994-03-25', 'sfc-list-0796:1994-11-25', 'sfc-list-0810:1994-12-09',
      'sfc-list-1014:1995-06-16', 'sfc-list-1074:1995-08-04', 'sfc-list-1098:1995-09-14', 'sfc-list-1101:1995-09-15', 'sfc-list-1104:1995-09-22', 'sfc-list-1173:1995-11-24', 'sfc-list-1219:1995-12-22', 'sfc-list-1220:1995-12-22',
      'sfc-list-1256:1996-03-01', 'sfc-list-1364:1996-10-26'
    ]),
    ('카트리지', '대전 격투', null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0082:1992-03-27', 'sfc-list-0098:1992-05-01', 'sfc-list-0102:1992-06-10', 'sfc-list-0132:1992-07-31', 'sfc-list-0144:1992-08-21', 'sfc-list-0179:1992-11-20', 'sfc-list-0180:1992-11-20', 'sfc-list-0190:1992-11-27',
      'sfc-list-0229:1992-12-25', 'sfc-list-0284:1993-03-20', 'sfc-list-0287:1993-03-26', 'sfc-list-0291:1993-03-26', 'sfc-list-0345:1993-07-16', 'sfc-list-0374:1993-08-12', 'sfc-list-0420:1993-10-29', 'sfc-list-0430:1993-11-19',
      'sfc-list-0440:1993-11-26', 'sfc-list-0451:1993-12-03', 'sfc-list-0464:1993-12-17', 'sfc-list-0550:1994-03-11', 'sfc-list-0603:1994-04-28', 'sfc-list-0616:1994-05-27', 'sfc-list-0623:1994-06-10', 'sfc-list-0627:1994-06-17',
      'sfc-list-0646:1994-07-01', 'sfc-list-0669:1994-07-29', 'sfc-list-0699:1994-08-26', 'sfc-list-0703:1994-08-26', 'sfc-list-0731:1994-09-29', 'sfc-list-0745:1994-10-14', 'sfc-list-0776:1994-11-11', 'sfc-list-0789:1994-11-18',
      'sfc-list-0804:1994-12-02', 'sfc-list-0817:1994-12-09', 'sfc-list-0844:1994-12-21', 'sfc-list-0854:1994-12-22', 'sfc-list-0855:1994-12-22', 'sfc-list-0868:1994-12-27', 'sfc-list-0876:1995-01-03', 'sfc-list-0900:1995-02-17',
      'sfc-list-0948:1995-03-24', 'sfc-list-0977:1995-04-21', 'sfc-list-0992:1995-04-28', 'sfc-list-1057:1995-07-21', 'sfc-list-1111:1995-09-22', 'sfc-list-1280:1996-03-29', 'sfc-list-1285:1996-03-29', 'sfc-list-1321:1996-06-28',
      'sfc-list-1373:1996-12-20'
    ]),
    ('카트리지', null, null, 'https://www.super-famicom.jp/d_03.html', null, array[
      'sfc-list-0115:1992-07-10', 'sfc-list-0117:1992-07-14', 'sfc-list-0178:1992-11-20', 'sfc-list-0232:1992-12-28', 'sfc-list-0297:1993-03-26', 'sfc-list-0311:1993-05-14', 'sfc-list-0373:1993-08-10', 'sfc-list-0381:1993-08-27',
      'sfc-list-0385:1993-09-10', 'sfc-list-0386:1993-09-10', 'sfc-list-0404:1993-10-08', 'sfc-list-0407:1993-10-21', 'sfc-list-0418:1993-10-29', 'sfc-list-0462:1993-12-10', 'sfc-list-0527:1994-02-18', 'sfc-list-0540:1994-02-28',
      'sfc-list-0559:1994-03-18', 'sfc-list-0605:1994-04-28', 'sfc-list-0606:1994-04-28', 'sfc-list-0622:1994-06-08', 'sfc-list-0715:1994-09-16', 'sfc-list-0717:1994-09-20', 'sfc-list-0741:1994-09-30', 'sfc-list-0768:1994-10-28',
      'sfc-list-0786:1994-11-18', 'sfc-list-0797:1994-11-25', 'sfc-list-0861:1994-12-22', 'sfc-list-0883:1995-01-20', 'sfc-list-0894:1995-02-10', 'sfc-list-0913:1995-02-24', 'sfc-list-0945:1995-03-18', 'sfc-list-0953:1995-03-24',
      'sfc-list-0959:1995-03-31', 'sfc-list-0973:1995-04-14', 'sfc-list-0993:1995-04-28', 'sfc-list-0997:1995-05-19', 'sfc-list-1002:1995-05-26', 'sfc-list-1004:1995-05-26', 'sfc-list-1029:1995-06-30', 'sfc-list-1037:1995-07-07',
      'sfc-list-1048:1995-07-14', 'sfc-list-1049:1995-07-14', 'sfc-list-1058:1995-07-21', 'sfc-list-1089:1995-08-25', 'sfc-list-1105:1995-09-22', 'sfc-list-1121:1995-09-29', 'sfc-list-1123:1995-09-29', 'sfc-list-1160:1995-11-10',
      'sfc-list-1174:1995-11-24', 'sfc-list-1197:1995-12-15', 'sfc-list-1233:1996-01-19', 'sfc-list-1243:1996-01-31', 'sfc-list-1266:1996-03-15', 'sfc-list-1293:1996-04-12', 'sfc-list-1298:1996-04-26', 'sfc-list-1299:1996-04-26',
      'sfc-list-1302:1996-04-26', 'sfc-list-1307:1996-05-31', 'sfc-list-1347:1996-08-30', 'sfc-list-1360:1996-10-04', 'sfc-list-1361:1996-10-18', 'sfc-list-1369:1996-11-29'
    ]),
    ('Nintendo Power', '어드벤처', null, 'https://www.super-famicom.jp/d_03.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1411:1997-12-01', 'sfc-list-1420:1998-04-01', 'sfc-list-1437:1999-07-01'
    ]),
    ('Nintendo Power', '스포츠', null, 'https://www.super-famicom.jp/d_03.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1416:1998-02-01', 'sfc-list-1417:1998-03-01', 'sfc-list-1425:1998-06-01'
    ]),
    ('Nintendo Power', '시뮬레이션', null, 'https://www.super-famicom.jp/d_03.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1422:1998-05-01', 'sfc-list-1424:1998-06-01', 'sfc-list-1433:1999-05-01'
    ]),
    ('Nintendo Power', '퍼즐', null, 'https://www.super-famicom.jp/d_03.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1423:1998-06-01', 'sfc-list-1430:1999-01-01', 'sfc-list-1432:1999-04-01', 'sfc-list-1434:1999-06-01', 'sfc-list-1435:1999-06-01', 'sfc-list-1438:1999-08-01', 'sfc-list-1439:1999-08-01', 'sfc-list-1441:1999-10-01',
      'sfc-list-1442:1999-11-01', 'sfc-list-1443:1999-12-01', 'sfc-list-1444:2000-02-01', 'sfc-list-1445:2000-04-01', 'sfc-list-1446:2000-06-01'
    ]),
    ('Nintendo Power', '테이블 게임', null, 'https://www.super-famicom.jp/d_03.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1426:1998-07-01'
    ]),
    ('Nintendo Power', 'RPG', null, 'https://www.super-famicom.jp/d_03.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1436:1999-06-01'
    ]),
    ('Nintendo Power / 카트리지', null, null, 'https://www.nintendo.co.jp/wii/vc/vc_hsoz/vc_hsoz_01.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1409:1997-12-01'
    ]),
    ('Nintendo Power / 카트리지', null, null, 'https://www.nintendo.co.jp/wii/vc/vc_hsok/vc_hsok_01.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1410:1997-12-01'
    ]),
    ('Nintendo Power / 카트리지', null, null, 'https://w.atwiki.jp/nitendo/pages/3972.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1413:1998-01-01', 'sfc-list-1429:1998-10-01'
    ]),
    ('Nintendo Power / 카트리지', null, '1998-02-01', 'https://www.nintendo.co.jp/wii/vc/vc_kak/vc_kak_01.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1414:1998-01-25'
    ]),
    ('Nintendo Power / 카트리지', null, null, 'https://www.nintendo.co.jp/wii/vc/vc_sh/vc_sh_01.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1427:1998-08-01'
    ]),
    ('Nintendo Power / 카트리지', null, null, 'https://www.suruga-ya.jp/product/detail/167001455', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1431:1999-01-01'
    ]),
    ('Nintendo Power / 카트리지', null, null, 'https://www.nintendo.co.jp/wii/vc/vc_fet/vc_fet_01.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1440:1999-09-01'
    ]),
    ('Nintendo Power', '육성 시뮬레이션', null, 'https://www.super-famicom.jp/data/ta/index.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1428:1998-08-25'
    ]),
    ('Nintendo Power / 프리라이트 패키지', '어드벤처', null, 'https://www.nintendo.co.jp/n02/shvc/bmsj/mg.html', 'https://www.nintendo.co.jp/n03/index.html', array[
      'sfc-list-1447:2000-11-29'
    ]),
    ('카트리지', null, null, 'https://retrothunderdb.com/platforms/SFC/skus', null, array[
      'sfc-list-1209:1995-12-22'
    ])
), verified as (
  select split_part(entry,':',1) catalog_key,split_part(entry,':',2)::date observed_date,
    release_format,genre,corrected_date,source_one,source_two
  from verified_groups cross join lateral unnest(entries) as t(entry)
), targets as (
  select g.id,coalesce(nullif(btrim(g.release_format),''),v.release_format) release_format,
    coalesce(nullif(btrim(g.genre),''),v.genre) genre,coalesce(v.corrected_date::date,g.release_jp) release_jp,
    array(select distinct u from unnest(coalesce(g.source_urls,'{}')||array[v.source_one,v.source_two]) u where u is not null order by u) source_urls,
    g.release_format prior_format,g.genre prior_genre,g.release_jp prior_date
  from public.games g join verified v using(catalog_key)
  where g.platform_id='sfc' and g.release_jp in (v.observed_date,v.corrected_date::date)
), patched_games as (
  update public.games g set release_format=t.release_format,genre=t.genre,release_jp=t.release_jp,source_urls=t.source_urls
  from targets t where t.id=g.id and (g.release_format,g.genre,g.release_jp,g.source_urls)
    is distinct from (t.release_format,t.genre,t.release_jp,t.source_urls)
  returning (t.prior_format is distinct from t.release_format) format_changed,
    (t.prior_genre is distinct from t.genre) genre_changed,(t.prior_date is distinct from t.release_jp) date_changed
), edition_input(catalog_key,edition_name,release_date,product_code,format,source_url) as (
  values
    ('sfc-list-1409', '일본 ROM 카트리지판', '1998-05-23', null, '카트리지', 'https://www.nintendo.co.jp/wii/vc/vc_hsoz/vc_hsoz_01.html'),
    ('sfc-list-1409', 'Nintendo Power 기입판', '1997-12-01', null, 'Nintendo Power', 'https://www.nintendo.co.jp/wii/vc/vc_hsoz/vc_hsoz_01.html'),
    ('sfc-list-1410', '일본 ROM 카트리지판', '1998-05-23', null, '카트리지', 'https://www.nintendo.co.jp/wii/vc/vc_hsok/vc_hsok_01.html'),
    ('sfc-list-1410', 'Nintendo Power 기입판', '1997-12-01', null, 'Nintendo Power', 'https://www.nintendo.co.jp/wii/vc/vc_hsok/vc_hsok_01.html'),
    ('sfc-list-1413', '일본 ROM 카트리지판', '1998-05-23', null, '카트리지', 'https://w.atwiki.jp/nitendo/pages/3972.html'),
    ('sfc-list-1413', 'Nintendo Power 기입판', '1998-01-01', null, 'Nintendo Power', 'https://w.atwiki.jp/nitendo/pages/3972.html'),
    ('sfc-list-1414', '일본 ROM 카트리지판', '1999-06-25', null, '카트리지', 'https://www.nintendo.co.jp/wii/vc/vc_kak/vc_kak_01.html'),
    ('sfc-list-1414', 'Nintendo Power 기입판', '1998-02-01', null, 'Nintendo Power', 'https://www.nintendo.co.jp/wii/vc/vc_kak/vc_kak_01.html'),
    ('sfc-list-1427', '일본 ROM 카트리지판', '1999-06-25', null, '카트리지', 'https://www.nintendo.co.jp/wii/vc/vc_sh/vc_sh_01.html'),
    ('sfc-list-1427', 'Nintendo Power 기입판', '1998-08-01', null, 'Nintendo Power', 'https://www.nintendo.co.jp/wii/vc/vc_sh/vc_sh_01.html'),
    ('sfc-list-1429', '일본 ROM 카트리지판', '1998-12-04', null, '카트리지', 'https://w.atwiki.jp/nitendo/pages/3972.html'),
    ('sfc-list-1429', 'Nintendo Power 기입판', '1998-10-01', null, 'Nintendo Power', 'https://w.atwiki.jp/nitendo/pages/3972.html'),
    ('sfc-list-1431', '일본 ROM 카트리지판', '1999-06-25', null, '카트리지', 'https://www.suruga-ya.jp/product/detail/167001455'),
    ('sfc-list-1431', 'Nintendo Power 기입판', '1999-01-01', null, 'Nintendo Power', 'https://w.atwiki.jp/nitendo/pages/3972.html'),
    ('sfc-list-1440', '일본 ROM 카트리지판', '2000-01-21', null, '카트리지', 'https://www.nintendo.co.jp/wii/vc/vc_fet/vc_fet_01.html'),
    ('sfc-list-1440', 'Nintendo Power 기입판', '1999-09-01', null, 'Nintendo Power', 'https://www.nintendo.co.jp/wii/vc/vc_fet/vc_fet_01.html'),
    ('sfc-list-1447', 'SF 메모리 프리라이트판', '2000-11-29', null, '프리라이트 패키지', 'https://www.nintendo.co.jp/n02/shvc/bmsj/mg.html'),
    ('sfc-list-1447', 'Nintendo Power 기입판', '2000-12-01', null, 'Nintendo Power', 'https://www.nintendo.co.jp/n02/shvc/bmsj/mg.html'),
    ('sfc-list-0755', '일본 일반 카트리지판', '1994-10-21', 'SHVC-4E', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-1209', '일본 일반 카트리지판', '1995-12-22', 'SHVC-A4GJ', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-0411', '일본 일반 카트리지판', '1993-10-29', 'SHVC-A8', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-1178', '일본 일반 카트리지판', '1995-12-01', 'SHVC-AAXJ-JPN', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-1097', '일본 일반 카트리지판', '1995-09-14', 'SHVC-ACXJ-JPN', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-1051', '일본 일반 카트리지판', '1995-07-21', 'SHVC-ADZJ-JPN', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-0817', '일본 일반 카트리지판', '1994-12-09', 'SHVC-AG2J-JPN', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-1034', '일본 일반 카트리지판', '1995-06-30', 'SHVC-ALGJ-JPN', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-1142', '일본 일반 카트리지판', '1995-10-27', 'SHVC-AYLJ-JPN', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-1210', '일본 일반 카트리지판', '1995-12-22', 'SHVC-AZRJ-JPN', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-1370', '일본 일반 카트리지판', '1996-12-06', 'SHVC-DQ', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-0027', '일본 일반 카트리지판', '1991-07-26', 'SHVC-E8', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus'),
    ('sfc-list-0195', '일본 일반 카트리지판', '1992-12-06', 'SHVC-F5', '카트리지', 'https://retrothunderdb.com/platforms/SFC/skus')
), new_editions as (
  insert into public.game_editions(game_id,region,edition_name,release_date,product_code,format,source_urls)
  select g.id,'JP',i.edition_name,i.release_date::date,i.product_code,i.format,array[i.source_url]
  from public.games g join edition_input i using(catalog_key)
  where g.platform_id='sfc' and not exists(select 1 from public.game_editions d where d.game_id=g.id and d.region='JP'
    and (d.edition_name=i.edition_name or (i.product_code is not null and d.product_code=i.product_code)))
  returning id
)
select (select count(*) from patched_games) games_updated,
   (select count(*) from patched_games where format_changed) formats_filled,
   (select count(*) from patched_games where genre_changed) genres_filled,
   (select count(*) from patched_games where date_changed) dates_corrected,
   (select count(*) from new_editions) editions_added;
