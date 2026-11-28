-- Game Boy Advance Japanese retail cartridge verification.
-- Stable catalog key, same Japanese date, unique normalized title match and source-supplied J-region code.
with groups(source_url,genre,entries) as (
  values
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/16', null, array[
      'gba-list-0001:2001-03-21:AGB-AFZJ', 'gba-list-0004:2001-03-21:AGB-ANPJ', 'gba-list-0006:2001-03-21:AGB-AG7J', 'gba-list-0013:2001-03-21:AGB-AWPJ', 'gba-list-0014:2001-03-21:AGB-AKWJ', 'gba-list-0015:2001-03-21:AGB-AGRJ', 'gba-list-0016:2001-03-21:AGB-AJPJ', 'gba-list-0017:2001-03-21:AGB-AGTJ',
      'gba-list-0018:2001-03-21:AGB-ACRJ', 'gba-list-0019:2001-03-21:AGB-AMJJ', 'gba-list-0020:2001-03-21:AGB-ADFJ', 'gba-list-0021:2001-03-21:AGB-AP3J', 'gba-list-0022:2001-03-21:AGB-APBJ', 'gba-list-0023:2001-03-21:AGB-AFPJ', 'gba-list-0024:2001-03-21:AGB-ASHJ', 'gba-list-0026:2001-03-21:AGB-AD2J',
      'gba-list-0027:2001-03-21:AGB-AMMJ', 'gba-list-0028:2001-03-21:AGB-AMNJ', 'gba-list-0030:2001-03-21:AGB-AREJ', 'gba-list-0032:2001-04-26:AGB-AYMJ', 'gba-list-0033:2001-04-27:AGB-AJSJ', 'gba-list-0035:2001-04-27:AGB-ABSJ', 'gba-list-0037:2001-06-21:AGB-ATOJ', 'gba-list-0038:2001-06-28:AGB-ATRJ',
      'gba-list-0039:2001-06-29:AGB-AQAJ', 'gba-list-0040:2001-06-29:AGB-AYRJ', 'gba-list-0041:2001-07-05:AGB-AY5J', 'gba-list-0042:2001-07-06:AGB-ABFJ', 'gba-list-0043:2001-07-12:AGB-AMPJ', 'gba-list-0044:2001-07-12:AGB-AMSJ', 'gba-list-0045:2001-07-13:AGB-AMOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/16', '액션', array[
      'gba-list-0002:2001-03-21:AGB-AKRJ', 'gba-list-0003:2001-03-21:AGB-AMAJ', 'gba-list-0005:2001-03-21:AGB-AAMJ', 'gba-list-0034:2001-04-27:AGB-ADRJ', 'gba-list-0036:2001-05-25:AGB-AFFJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/16', '시뮬레이션', array[
      'gba-list-0025:2001-03-21:AGB-ABCJ', 'gba-list-0029:2001-03-21:AGB-AYDJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/16', 'RPG', array[
      'gba-list-0031:2001-04-26:AGB-AGBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/15', '액션', array[
      'gba-list-0046:2001-07-13:AGB-AXRJ', 'gba-list-0061:2001-08-21:AGB-AWAJ', 'gba-list-0062:2001-08-30:AGB-AJQJ', 'gba-list-0078:2001-10-05:AGB-AKIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/15', '어드벤처', array[
      'gba-list-0047:2001-07-13:AGB-AB7J', 'gba-list-0057:2001-08-03:AGB-AW7J', 'gba-list-0091:2001-11-22:AGB-ADEJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/15', null, array[
      'gba-list-0048:2001-07-19:AGB-AKLJ', 'gba-list-0049:2001-07-21:AGB-AMKJ', 'gba-list-0050:2001-07-26:AGB-AK4J', 'gba-list-0051:2001-07-26:AGB-AGMJ', 'gba-list-0052:2001-07-26:AGB-ASKJ', 'gba-list-0053:2001-07-26:AGB-AMBJ', 'gba-list-0054:2001-07-27:AGB-AZTJ', 'gba-list-0055:2001-08-01:AGB-AGSJ',
      'gba-list-0058:2001-08-09:AGB-AJ3J', 'gba-list-0059:2001-08-10:AGB-AKMJ', 'gba-list-0060:2001-08-10:AGB-AABJ', 'gba-list-0063:2001-08-31:AGB-A52J', 'gba-list-0064:2001-08-31:AGB-A53J', 'gba-list-0065:2001-08-31:AGB-A54J', 'gba-list-0066:2001-09-07:AGB-AVIJ', 'gba-list-0067:2001-09-07:AGB-ANAJ',
      'gba-list-0068:2001-09-07:AGB-ALHJ', 'gba-list-0069:2001-09-13:AGB-AGKJ', 'gba-list-0070:2001-09-13:AGB-ACVJ', 'gba-list-0071:2001-09-13:AGB-ARPJ', 'gba-list-0072:2001-09-20:AGB-AF9J', 'gba-list-0074:2001-09-27:AGB-AZEJ', 'gba-list-0075:2001-09-28:AGB-ASMJ', 'gba-list-0076:2001-09-28:AGB-ANBJ',
      'gba-list-0077:2001-10-04:AGB-AHSJ', 'gba-list-0079:2001-10-12:AGB-ASBJ', 'gba-list-0080:2001-10-18:AGB-APYJ', 'gba-list-0081:2001-10-19:AGB-AHBJ', 'gba-list-0082:2001-10-19:AGB-AKTJ', 'gba-list-0083:2001-10-25:AGB-AXSJ', 'gba-list-0085:2001-10-25:AGB-AHKJ', 'gba-list-0086:2001-10-26:AGB-AYAJ',
      'gba-list-0087:2001-10-26:AGB-AH7J', 'gba-list-0088:2001-10-26:AGB-APXJ', 'gba-list-0089:2001-11-01:AGB-ADNJ', 'gba-list-0090:2001-11-15:AGB-A4VJ', 'gba-list-0092:2001-11-29:AGB-AGCJ', 'gba-list-0093:2001-11-30:AGB-AOKJ', 'gba-list-0094:2001-11-30:AGB-AKGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/15', 'RPG', array[
      'gba-list-0056:2001-08-03:AGB-ADQJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/15', '시뮬레이션', array[
      'gba-list-0073:2001-09-21:AGB-ASRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/15', '테이블 게임', array[
      'gba-list-0084:2001-10-25:AGB-AKPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/15', '액션 RPG', array[
      'gba-list-0095:2001-11-30:AGB-ACBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/14', null, array[
      'gba-list-0096:2001-11-30:AGB-ASXJ', 'gba-list-0098:2001-12-06:AGB-AK5J', 'gba-list-0100:2001-12-07:AGB-AMVJ', 'gba-list-0101:2001-12-07:AGB-AR7J', 'gba-list-0102:2001-12-07:AGB-AYSJ', 'gba-list-0103:2001-12-07:AGB-ADSJ', 'gba-list-0104:2001-12-07:AGB-ADDJ', 'gba-list-0105:2001-12-07:AGB-ANMJ',
      'gba-list-0106:2001-12-07:AGB-AMFJ', 'gba-list-0109:2001-12-13:AGB-AJWJ', 'gba-list-0110:2001-12-13:AGB-AHMJ', 'gba-list-0114:2001-12-14:AGB-ATHJ', 'gba-list-0115:2001-12-14:AGB-AE2J', 'gba-list-0116:2001-12-20:AGB-AWXJ', 'gba-list-0117:2001-12-20:AGB-AMGJ', 'gba-list-0118:2001-12-20:AGB-ASOJ',
      'gba-list-0120:2001-12-20:AGB-AY6J', 'gba-list-0122:2001-12-21:AGB-AWZJ', 'gba-list-0123:2001-12-21:AGB-AALJ', 'gba-list-0124:2001-12-21:AGB-ABGJ', 'gba-list-0126:2001-12-21:AGB-ATKJ', 'gba-list-0128:2001-12-21:AGB-APNJ', 'gba-list-0129:2001-12-21:AGB-AB2J', 'gba-list-0130:2001-12-21:AGB-AMUJ',
      'gba-list-0131:2001-12-28:AGB-AIBJ', 'gba-list-0132:2001-12-28:AGB-ASFJ', 'gba-list-0133:2002-01-01:AGB-AKOJ', 'gba-list-0134:2002-01-11:AGB-APCJ', 'gba-list-0135:2002-01-17:AGB-AGAJ', 'gba-list-0140:2002-01-31:AGB-AANJ', 'gba-list-0141:2002-01-31:AGB-AWIJ', 'gba-list-0142:2002-01-31:AGB-AHRJ',
      'gba-list-0145:2002-02-08:AGB-AWEJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/14', 'RPG', array[
      'gba-list-0097:2001-11-30:AGB-ATZJ', 'gba-list-0112:2001-12-14:AGB-ASNJ', 'gba-list-0119:2001-12-20:AGB-AT2J', 'gba-list-0136:2002-01-17:AGB-AEAJ', 'gba-list-0138:2002-01-25:AGB-AGLJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/14', '액션', array[
      'gba-list-0099:2001-12-06:AGB-AHEJ', 'gba-list-0107:2001-12-07:AGB-AASJ', 'gba-list-0111:2001-12-14:AGB-AA2J', 'gba-list-0121:2001-12-20:AGB-ARHJ', 'gba-list-0127:2001-12-21:AGB-AADJ', 'gba-list-0139:2002-01-25:AGB-AGXJ', 'gba-list-0143:2002-02-07:AGB-AMHJ', 'gba-list-0144:2002-02-07:AGB-AMYJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/14', '퍼즐', array[
      'gba-list-0108:2001-12-13:AGB-ACGJ', 'gba-list-0113:2001-12-14:AGB-ASVJ', 'gba-list-0125:2001-12-21:AGB-ABMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/14', '어드벤처', array[
      'gba-list-0137:2002-01-24:AGB-AUYJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/13', null, array[
      'gba-list-0146:2002-02-14:AGB-ACIJ', 'gba-list-0147:2002-02-14:AGB-AMCJ', 'gba-list-0148:2002-02-21:AGB-ADOJ', 'gba-list-0149:2002-02-21:AGB-AKYJ', 'gba-list-0151:2002-02-28:AGB-AJ2J', 'gba-list-0153:2002-03-08:AGB-KHPJ', 'gba-list-0155:2002-03-08:AGB-AFAJ', 'gba-list-0156:2002-03-14:AGB-AKVJ',
      'gba-list-0157:2002-03-15:AGB-AN5J', 'gba-list-0158:2002-03-20:AGB-ARVJ', 'gba-list-0159:2002-03-20:AGB-AP4J', 'gba-list-0160:2002-03-21:AGB-AAGJ', 'gba-list-0161:2002-03-22:AGB-AJUJ', 'gba-list-0162:2002-03-22:AGB-AI7J', 'gba-list-0164:2002-03-28:AGB-AG2J', 'gba-list-0165:2002-03-28:AGB-AHUJ',
      'gba-list-0166:2002-03-28:AGB-AFUJ', 'gba-list-0167:2002-03-29:AGB-AFEJ', 'gba-list-0169:2002-03-29:AGB-ARAJ', 'gba-list-0170:2002-03-29:AGB-ADPJ', 'gba-list-0171:2002-03-29:AGB-AJHJ', 'gba-list-0172:2002-03-29:AGB-AJOJ', 'gba-list-0173:2002-04-01:AGB-AHCJ', 'gba-list-0175:2002-04-12:AGB-ALNJ',
      'gba-list-0176:2002-04-18:AGB-AZGJ', 'gba-list-0178:2002-04-19:AGB-AGOJ', 'gba-list-0179:2002-04-19:AGB-ATDJ', 'gba-list-0180:2002-04-19:AGB-AHIJ', 'gba-list-0181:2002-04-25:AGB-AEWJ', 'gba-list-0182:2002-04-25:AGB-ATIJ', 'gba-list-0183:2002-04-26:AGB-A2GJ', 'gba-list-0184:2002-04-26:AGB-AINJ',
      'gba-list-0185:2002-04-26:AGB-AICJ', 'gba-list-0188:2002-04-26:AGB-ASEJ', 'gba-list-0189:2002-04-26:AGB-ATBJ', 'gba-list-0191:2002-04-26:AGB-ANTJ', 'gba-list-0192:2002-04-26:AGB-APUJ', 'gba-list-0194:2002-05-02:AGB-AKCJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/13', '액션', array[
      'gba-list-0150:2002-02-28:AGB-AGNJ', 'gba-list-0152:2002-03-01:AGB-AMXJ', 'gba-list-0193:2002-04-26:AGB-ARZJ', 'gba-list-0195:2002-05-02:AGB-AFMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/13', 'RPG', array[
      'gba-list-0154:2002-03-08:AGB-AGDJ', 'gba-list-0168:2002-03-29:AGB-AKDJ', 'gba-list-0186:2002-04-26:AGB-ATSJ', 'gba-list-0187:2002-04-26:AGB-ATPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/13', '테이블 게임', array[
      'gba-list-0163:2002-03-28:AGB-AIEJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/13', '퍼즐', array[
      'gba-list-0174:2002-04-11:AGB-ADBJ', 'gba-list-0177:2002-04-19:AGB-AKUJ', 'gba-list-0190:2002-04-26:AGB-ATWJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/10', null, array[
      'gba-list-0296:2002-11-28:AGB-A2OJ', 'gba-list-0297:2002-11-28:AGB-AJKJ', 'gba-list-0298:2002-11-28:AGB-AQ2J', 'gba-list-0299:2002-11-29:AGB-AHZJ', 'gba-list-0301:2002-12-05:AGB-AZBJ', 'gba-list-0304:2002-12-06:AGB-AK2J', 'gba-list-0305:2002-12-06:AGB-A64J', 'gba-list-0307:2002-12-06:AGB-A8PJ',
      'gba-list-0311:2002-12-06:AGB-ABDJ', 'gba-list-0312:2002-12-06:AGB-A6BJ', 'gba-list-0313:2002-12-06:AGB-AW3J', 'gba-list-0314:2002-12-12:AGB-AVAJ', 'gba-list-0315:2002-12-12:AGB-A2HJ', 'gba-list-0316:2002-12-12:AGB-AOHJ', 'gba-list-0317:2002-12-13:AGB-AAZJ', 'gba-list-0319:2002-12-13:AGB-AK7J',
      'gba-list-0320:2002-12-13:AGB-AL3J', 'gba-list-0321:2002-12-13:AGB-A2DJ', 'gba-list-0322:2002-12-13:AGB-A5BJ', 'gba-list-0323:2002-12-13:AGB-A2IJ', 'gba-list-0324:2002-12-13:AGB-AA5J', 'gba-list-0325:2002-12-13:AGB-AA4J', 'gba-list-0326:2002-12-19:AGB-AYLJ', 'gba-list-0327:2002-12-19:AGB-A2NJ',
      'gba-list-0328:2002-12-19:AGB-A2AJ', 'gba-list-0329:2002-12-19:AGB-A8VJ', 'gba-list-0334:2002-12-20:AGB-AO2J', 'gba-list-0335:2002-12-20:AGB-A59J', 'gba-list-0337:2002-12-24:AGB-A83J', 'gba-list-0339:2002-12-26:AGB-A4SJ', 'gba-list-0340:2002-12-27:AGB-AOSJ', 'gba-list-0342:2003-01-01:AGB-A2VJ',
      'gba-list-0343:2003-01-01:AGB-AEXJ', 'gba-list-0344:2003-01-03:AGB-AEKJ', 'gba-list-0345:2003-01-09:AGB-AF4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/10', 'RPG', array[
      'gba-list-0300:2002-11-29:AGB-ALQJ', 'gba-list-0332:2002-12-20:AGB-AUCJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/10', '액션', array[
      'gba-list-0302:2002-12-06:AGB-A9QJ', 'gba-list-0303:2002-12-06:AGB-AWWJ', 'gba-list-0308:2002-12-06:AGB-AL9J', 'gba-list-0309:2002-12-06:AGB-A3EJ', 'gba-list-0310:2002-12-06:AGB-A3WJ', 'gba-list-0331:2002-12-20:AGB-AAOJ', 'gba-list-0333:2002-12-20:AGB-ANWJ', 'gba-list-0338:2002-12-25:AGB-AB9J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/10', '어드벤처', array[
      'gba-list-0306:2002-12-06:AGB-A4LJ', 'gba-list-0318:2002-12-13:AGB-AI9J', 'gba-list-0330:2002-12-19:AGB-AWKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/10', '시뮬레이션', array[
      'gba-list-0336:2002-12-20:AGB-ACOJ', 'gba-list-0341:2002-12-27:AGB-A2ZJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/9', '퍼즐', array[
      'gba-list-0346:2003-01-10:AGB-A8MJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/9', null, array[
      'gba-list-0347:2003-01-16:AGB-A5DJ', 'gba-list-0348:2003-01-16:AGB-AG6J', 'gba-list-0349:2003-01-23:AGB-AIYJ', 'gba-list-0350:2003-01-23:AGB-A5PJ', 'gba-list-0352:2003-02-13:AGB-AOMJ', 'gba-list-0354:2003-02-14:AGB-AFXJ', 'gba-list-0356:2003-02-20:AGB-A9LJ', 'gba-list-0357:2003-02-20:AGB-A8RJ',
      'gba-list-0360:2003-02-27:AGB-A73J', 'gba-list-0361:2003-03-07:AGB-A9PJ', 'gba-list-0362:2003-03-14:AGB-AZLJ', 'gba-list-0363:2003-03-14:AGB-A8OJ', 'gba-list-0364:2003-03-20:AGB-ANNJ', 'gba-list-0369:2003-03-20:AGB-AY8J', 'gba-list-0370:2003-03-21:AGB-AZWJ', 'gba-list-0371:2003-03-28:AGB-AAUJ',
      'gba-list-0372:2003-03-28:AGB-A9SJ', 'gba-list-0373:2003-03-28:AGB-AEHJ', 'gba-list-0374:2003-03-28:AGB-AUSJ', 'gba-list-0375:2003-03-28:AGB-A3XJ', 'gba-list-0377:2003-04-17:AGB-AYWJ', 'gba-list-0378:2003-04-18:AGB-AFNJ', 'gba-list-0380:2003-04-18:AGB-A4NJ', 'gba-list-0384:2003-04-24:AGB-A8NJ',
      'gba-list-0386:2003-04-24:AGB-A2PJ', 'gba-list-0388:2003-04-25:AGB-AE7J', 'gba-list-0389:2003-04-25:AGB-AZAJ', 'gba-list-0390:2003-04-25:AGB-A8TJ', 'gba-list-0391:2003-04-25:AGB-AB4J', 'gba-list-0396:2003-05-23:AGB-BHCJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/9', 'RPG', array[
      'gba-list-0351:2003-01-24:AGB-ANSJ', 'gba-list-0365:2003-03-20:AGB-A8GJ', 'gba-list-0376:2003-03-29:AGB-A9HJ', 'gba-list-0379:2003-04-18:AGB-AZ2J', 'gba-list-0381:2003-04-18:AGB-A5KJ', 'gba-list-0382:2003-04-18:AGB-A5QJ', 'gba-list-0385:2003-04-24:AGB-APJJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/9', '액션', array[
      'gba-list-0353:2003-02-14:AGB-AMTJ', 'gba-list-0355:2003-02-14:AGB-ALPJ', 'gba-list-0358:2003-02-21:AGB-A39J', 'gba-list-0368:2003-03-20:AGB-AZ9J', 'gba-list-0387:2003-04-24:AGB-AWNJ', 'gba-list-0392:2003-05-01:AGB-A7AJ', 'gba-list-0393:2003-05-02:AGB-A62J', 'gba-list-0394:2003-05-08:AGB-A2CJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/9', '액션 RPG', array[
      'gba-list-0359:2003-02-27:AGB-A7GJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/9', '어드벤처', array[
      'gba-list-0366:2003-03-20:AGB-A4PJ', 'gba-list-0383:2003-04-24:AGB-AF3J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/9', '테이블 게임', array[
      'gba-list-0367:2003-03-20:AGB-AZKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/8', null, array[
      'gba-list-0395:2003-05-23:AGB-A84J', 'gba-list-0397:2003-06-05:AGB-AFBJ', 'gba-list-0398:2003-06-12:AGB-A6GJ', 'gba-list-0402:2003-07-04:AGB-A8EJ', 'gba-list-0404:2003-07-11:AGB-BGBJ', 'gba-list-0405:2003-07-11:AGB-BKIJ', 'gba-list-0406:2003-07-11:AGB-A82J', 'gba-list-0409:2003-07-17:AGB-U3IJ',
      'gba-list-0410:2003-07-18:AGB-AZ3J', 'gba-list-0411:2003-07-18:AGB-A5GJ', 'gba-list-0415:2003-07-24:AGB-AU2J', 'gba-list-0416:2003-07-25:AGB-A6OJ', 'gba-list-0417:2003-07-25:AGB-A8ZJ', 'gba-list-0418:2003-07-25:AGB-AYEJ', 'gba-list-0419:2003-07-25:AGB-AC4J', 'gba-list-0420:2003-07-25:AGB-BWDJ',
      'gba-list-0421:2003-08-01:AGB-APPJ', 'gba-list-0424:2003-08-01:AGB-BDIJ', 'gba-list-0426:2003-08-07:AGB-AA9J', 'gba-list-0427:2003-08-07:AGB-BOBJ', 'gba-list-0429:2003-08-08:AGB-A8DJ', 'gba-list-0430:2003-08-08:AGB-A89J', 'gba-list-0431:2003-08-29:AGB-BO3J', 'gba-list-0434:2003-09-05:AGB-AVFJ',
      'gba-list-0435:2003-09-05:AGB-BOJJ', 'gba-list-0436:2003-09-05:AGB-AAJJ', 'gba-list-0440:2003-09-12:AGB-AUEJ', 'gba-list-0441:2003-09-18:AGB-BTQJ', 'gba-list-0442:2003-09-19:AGB-BKGJ', 'gba-list-0443:2003-09-26:AGB-A5TJ', 'gba-list-0445:2003-09-26:AGB-BBFJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/8', 'RPG', array[
      'gba-list-0399:2003-06-20:AGB-A2UJ', 'gba-list-0400:2003-06-20:AGB-A9TJ', 'gba-list-0425:2003-08-01:AGB-AN8J', 'gba-list-0433:2003-09-04:AGB-BGFJ', 'gba-list-0438:2003-09-12:AGB-BDYJ', 'gba-list-0439:2003-09-12:AGB-BDHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/8', '어드벤처', array[
      'gba-list-0401:2003-06-27:AGB-BKKJ', 'gba-list-0412:2003-07-18:AGB-A4KJ', 'gba-list-0423:2003-08-01:AGB-BGMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/8', '액션', array[
      'gba-list-0403:2003-07-11:AGB-AX4J', 'gba-list-0407:2003-07-17:AGB-BK2J', 'gba-list-0413:2003-07-18:AGB-A29J', 'gba-list-0414:2003-07-19:AGB-AJ8J', 'gba-list-0422:2003-08-01:AGB-AJ6J', 'gba-list-0444:2003-09-26:AGB-BZDJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/8', '테이블 게임', array[
      'gba-list-0408:2003-07-17:AGB-A86J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/8', '시뮬레이션', array[
      'gba-list-0428:2003-08-08:AGB-A6SJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/8', '액션 RPG', array[
      'gba-list-0432:2003-08-29:AGB-AVSJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/8', '퍼즐', array[
      'gba-list-0437:2003-09-11:AGB-BMPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/7', null, array[
      'gba-list-0446:2003-10-09:AGB-BMAJ', 'gba-list-0447:2003-10-16:AGB-BOMJ', 'gba-list-0448:2003-10-16:AGB-BMRJ', 'gba-list-0450:2003-10-24:AGB-AVDJ', 'gba-list-0454:2003-11-01:AGB-A85J', 'gba-list-0456:2003-11-14:AGB-BISJ', 'gba-list-0457:2003-11-14:AGB-A9KJ', 'gba-list-0458:2003-11-21:AGB-A88J',
      'gba-list-0459:2003-11-21:AGB-BPZJ', 'gba-list-0460:2003-11-21:AGB-BHYJ', 'gba-list-0462:2003-11-27:AGB-BGAJ', 'gba-list-0463:2003-11-28:AGB-BFZJ', 'gba-list-0464:2003-11-28:AGB-BHSJ', 'gba-list-0466:2003-12-04:AGB-BAMJ', 'gba-list-0468:2003-12-04:AGB-BSBJ', 'gba-list-0469:2003-12-04:AGB-BP6J',
      'gba-list-0471:2003-12-04:AGB-BMOJ', 'gba-list-0475:2003-12-05:AGB-BPSJ', 'gba-list-0476:2003-12-05:AGB-BS5J', 'gba-list-0478:2003-12-11:AGB-BGKJ', 'gba-list-0480:2003-12-11:AGB-AG4J', 'gba-list-0483:2003-12-12:AGB-BK3J', 'gba-list-0484:2003-12-12:AGB-A4GJ', 'gba-list-0485:2003-12-12:AGB-BPNJ',
      'gba-list-0486:2003-12-12:AGB-BFGJ', 'gba-list-0487:2003-12-12:AGB-B4BJ', 'gba-list-0488:2003-12-12:AGB-B4WJ', 'gba-list-0492:2003-12-18:AGB-BM8J', 'gba-list-0494:2003-12-19:AGB-BDRJ', 'gba-list-0495:2003-12-19:AGB-BWMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/7', 'RPG', array[
      'gba-list-0449:2003-10-24:AGB-AORJ', 'gba-list-0470:2003-12-04:AGB-BPDJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/7', '퍼즐', array[
      'gba-list-0451:2003-10-31:AGB-BSHJ', 'gba-list-0452:2003-10-31:AGB-BMZJ', 'gba-list-0465:2003-11-28:AGB-BTTJ', 'gba-list-0490:2003-12-18:AGB-BS3J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/7', '테이블 게임', array[
      'gba-list-0453:2003-10-31:AGB-BMJJ', 'gba-list-0491:2003-12-18:AGB-BS4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/7', '액션', array[
      'gba-list-0455:2003-11-13:AGB-BHPJ', 'gba-list-0461:2003-11-21:AGB-BM3J', 'gba-list-0467:2003-12-04:AGB-AC8J', 'gba-list-0473:2003-12-05:AGB-A4XJ', 'gba-list-0474:2003-12-05:AGB-A4WJ', 'gba-list-0477:2003-12-06:AGB-BFNJ', 'gba-list-0479:2003-12-11:AGB-B3KJ', 'gba-list-0482:2003-12-12:AGB-A5NJ',
      'gba-list-0489:2003-12-18:AGB-BTAJ', 'gba-list-0493:2003-12-18:AGB-BMHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/7', '어드벤처', array[
      'gba-list-0472:2003-12-05:AGB-BGSJ', 'gba-list-0481:2003-12-11:AGB-BMYJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/6', null, array[
      'gba-list-0496:2003-12-30:AGB-BWAJ', 'gba-list-0498:2004-01-22:AGB-B4PJ', 'gba-list-0499:2004-01-23:AGB-A3JJ', 'gba-list-0502:2004-02-05:AGB-BY3J', 'gba-list-0504:2004-02-12:AGB-BRPJ', 'gba-list-0508:2004-02-14:AGB-FEBJ', 'gba-list-0509:2004-02-14:AGB-FZLJ', 'gba-list-0511:2004-02-14:AGB-FXVJ',
      'gba-list-0514:2004-02-14:AGB-FSOJ', 'gba-list-0515:2004-03-04:AGB-BTIJ', 'gba-list-0516:2004-03-05:AGB-A5SJ', 'gba-list-0517:2004-03-05:AGB-BU6J', 'gba-list-0518:2004-03-05:AGB-BDTJ', 'gba-list-0519:2004-03-05:AGB-BDDJ', 'gba-list-0520:2004-03-11:AGB-B08J', 'gba-list-0522:2004-03-18:AGB-B4GJ',
      'gba-list-0523:2004-03-18:AGB-B4SJ', 'gba-list-0524:2004-03-18:AGB-BD2J', 'gba-list-0525:2004-03-18:AGB-B3MJ', 'gba-list-0526:2004-03-18:AGB-BYSJ', 'gba-list-0527:2004-03-25:AGB-BB9J', 'gba-list-0528:2004-03-25:AGB-BE2J', 'gba-list-0529:2004-03-26:AGB-BAZJ', 'gba-list-0530:2004-03-26:AGB-AZJJ',
      'gba-list-0532:2004-03-26:AGB-BPQJ', 'gba-list-0533:2004-03-26:AGB-BRNJ', 'gba-list-0534:2004-04-01:AGB-BDJJ', 'gba-list-0535:2004-04-01:AGB-BTFJ', 'gba-list-0536:2004-04-09:AGB-BI2J', 'gba-list-0539:2004-04-22:AGB-BMGJ', 'gba-list-0540:2004-04-22:AGB-ANVJ', 'gba-list-0541:2004-04-23:AGB-BUVJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/6', '액션 RPG', array[
      'gba-list-0497:2004-01-08:AGB-BLRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/6', 'RPG', array[
      'gba-list-0500:2004-01-29:AGB-BPRJ', 'gba-list-0501:2004-01-29:AGB-BPGJ', 'gba-list-0531:2004-03-26:AGB-BHRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/6', '액션', array[
      'gba-list-0503:2004-02-11:AGB-BJBJ', 'gba-list-0505:2004-02-14:AGB-FSMJ', 'gba-list-0506:2004-02-14:AGB-FDKJ', 'gba-list-0507:2004-02-14:AGB-FICJ', 'gba-list-0510:2004-02-14:AGB-FPMJ', 'gba-list-0512:2004-02-14:AGB-FMPJ', 'gba-list-0513:2004-02-14:AGB-FBMJ', 'gba-list-0521:2004-03-18:AGB-BZGJ',
      'gba-list-0537:2004-04-15:AGB-B8KJ', 'gba-list-0538:2004-04-16:AGB-BKCJ', 'gba-list-0544:2004-04-23:AGB-BZ3J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/6', '어드벤처', array[
      'gba-list-0542:2004-04-23:AGB-BKSJ', 'gba-list-0545:2004-04-29:AGB-BZOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/6', '시뮬레이션', array[
      'gba-list-0543:2004-04-23:AGB-BP3J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/5', '액션', array[
      'gba-list-0546:2004-04-29:AGB-BN2J', 'gba-list-0551:2004-05-21:AGB-FMBJ', 'gba-list-0552:2004-05-21:AGB-FCLJ', 'gba-list-0553:2004-05-21:AGB-FBFJ', 'gba-list-0554:2004-05-21:AGB-FWRJ', 'gba-list-0556:2004-05-21:AGB-FDDJ', 'gba-list-0557:2004-05-21:AGB-FTBJ', 'gba-list-0558:2004-05-21:AGB-FMKJ',
      'gba-list-0560:2004-05-21:AGB-FGGJ', 'gba-list-0561:2004-05-27:AGB-BMXJ', 'gba-list-0562:2004-05-27:AGB-BNJJ', 'gba-list-0565:2004-06-17:AGB-BFJJ', 'gba-list-0571:2004-07-01:AGB-B2DJ', 'gba-list-0581:2004-07-22:AGB-BK4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/5', null, array[
      'gba-list-0547:2004-04-29:AGB-BPBJ', 'gba-list-0548:2004-04-29:AGB-BM4J', 'gba-list-0550:2004-05-13:AGB-BGNJ', 'gba-list-0555:2004-05-21:AGB-FDMJ', 'gba-list-0559:2004-05-21:AGB-FTWJ', 'gba-list-0563:2004-06-10:AGB-BM5J', 'gba-list-0564:2004-06-17:AGB-B3SJ', 'gba-list-0566:2004-06-24:AGB-BSAJ',
      'gba-list-0569:2004-06-25:AGB-BWKJ', 'gba-list-0573:2004-07-15:AGB-BKOJ', 'gba-list-0575:2004-07-15:AGB-A3NJ', 'gba-list-0576:2004-07-15:AGB-BWFJ', 'gba-list-0577:2004-07-16:AGB-BKBJ', 'gba-list-0578:2004-07-16:AGB-BZ2J', 'gba-list-0580:2004-07-22:AGB-BGIJ', 'gba-list-0582:2004-07-22:AGB-U32J',
      'gba-list-0583:2004-07-22:AGB-BD5J', 'gba-list-0587:2004-07-24:AGB-BPFJ', 'gba-list-0589:2004-07-29:AGB-BHAJ', 'gba-list-0590:2004-07-29:AGB-B8PJ', 'gba-list-0592:2004-07-29:AGB-BLJJ', 'gba-list-0594:2004-08-05:AGB-BUTJ', 'gba-list-0595:2004-08-05:AGB-BG4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/5', '슈팅', array[
      'gba-list-0549:2004-04-30:AGB-BKTJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/5', 'RPG', array[
      'gba-list-0567:2004-06-24:AGB-BD3J', 'gba-list-0570:2004-06-26:AGB-BHTJ', 'gba-list-0584:2004-07-22:AGB-BNRJ', 'gba-list-0585:2004-07-22:AGB-BH2J', 'gba-list-0591:2004-07-29:AGB-BFFJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/5', '시뮬레이션', array[
      'gba-list-0568:2004-06-24:AGB-A8LJ', 'gba-list-0574:2004-07-15:AGB-BDKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/5', '스포츠', array[
      'gba-list-0572:2004-07-15:AGB-B85J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/5', '어드벤처', array[
      'gba-list-0579:2004-07-22:AGB-BGHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/5', '액션 RPG', array[
      'gba-list-0586:2004-07-23:AGB-ALFJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/5', '퍼즐', array[
      'gba-list-0588:2004-07-29:AGB-BDAJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/4', null, array[
      'gba-list-0593:2004-08-05:AGB-B3DJ', 'gba-list-0597:2004-08-05:AGB-BDCJ', 'gba-list-0598:2004-08-05:AGB-BNBJ', 'gba-list-0599:2004-08-05:AGB-BDXJ', 'gba-list-0600:2004-08-06:AGB-BR4J', 'gba-list-0605:2004-08-10:AGB-FLBJ', 'gba-list-0606:2004-08-10:AGB-FFMJ', 'gba-list-0607:2004-08-10:AGB-FTKJ',
      'gba-list-0608:2004-08-10:AGB-FTUJ', 'gba-list-0611:2004-08-12:AGB-BFVJ', 'gba-list-0612:2004-08-20:AGB-BSKJ', 'gba-list-0613:2004-08-26:AGB-BMVJ', 'gba-list-0615:2004-09-09:AGB-BOSJ', 'gba-list-0617:2004-09-22:AGB-BAGJ', 'gba-list-0618:2004-09-22:AGB-BECJ', 'gba-list-0619:2004-09-22:AGB-BDNJ',
      'gba-list-0621:2004-10-07:AGB-BE8J', 'gba-list-0622:2004-10-14:AGB-RZWJ', 'gba-list-0623:2004-10-21:AGB-BFTJ', 'gba-list-0624:2004-10-21:AGB-BSYJ', 'gba-list-0625:2004-10-22:AGB-BOPJ', 'gba-list-0626:2004-10-28:AGB-BIKJ', 'gba-list-0627:2004-10-28:AGB-BRXJ', 'gba-list-0628:2004-10-28:AGB-BFDJ',
      'gba-list-0630:2004-11-04:AGB-BZMJ', 'gba-list-0631:2004-11-04:AGB-B4KJ', 'gba-list-0632:2004-11-04:AGB-B4RJ', 'gba-list-0634:2004-11-04:AGB-BDMJ', 'gba-list-0636:2004-11-18:AGB-BASJ', 'gba-list-0638:2004-11-18:AGB-BSMJ', 'gba-list-0640:2004-11-25:AGB-BGWJ', 'gba-list-0641:2004-11-25:AGB-B82J',
      'gba-list-0642:2004-11-25:AGB-B42J', 'gba-list-0643:2004-11-25:AGB-BBSJ', 'gba-list-0644:2004-11-25:AGB-BREJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/4', 'RPG', array[
      'gba-list-0596:2004-08-05:AGB-AF5J', 'gba-list-0616:2004-09-16:AGB-BPEJ', 'gba-list-0635:2004-11-11:AGB-B8CJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/4', '액션', array[
      'gba-list-0601:2004-08-10:AGB-FM2J', 'gba-list-0602:2004-08-10:AGB-FNMJ', 'gba-list-0603:2004-08-10:AGB-FMRJ', 'gba-list-0604:2004-08-10:AGB-FPTJ', 'gba-list-0609:2004-08-10:AGB-FADJ', 'gba-list-0629:2004-10-28:AGB-BJCJ', 'gba-list-0637:2004-11-18:AGB-BDVJ', 'gba-list-0639:2004-11-19:AGB-BZIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/4', '시뮬레이션', array[
      'gba-list-0610:2004-08-10:AGB-FSDJ', 'gba-list-0633:2004-11-04:AGB-BDLJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/4', '레이싱', array[
      'gba-list-0614:2004-08-26:AGB-BCNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/4', '테이블 게임', array[
      'gba-list-0620:2004-09-24:AGB-BSGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/3', '액션', array[
      'gba-list-0645:2004-11-26:AGB-BABJ', 'gba-list-0648:2004-12-02:AGB-B2SJ', 'gba-list-0654:2004-12-09:AGB-BKDJ', 'gba-list-0657:2004-12-09:AGB-BS8J', 'gba-list-0668:2004-12-16:AGB-BJ3J', 'gba-list-0680:2004-12-23:AGB-BGJJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/3', null, array[
      'gba-list-0646:2004-12-02:AGB-B2KJ', 'gba-list-0649:2004-12-02:AGB-BSFJ', 'gba-list-0650:2004-12-02:AGB-BP7J', 'gba-list-0651:2004-12-02:AGB-BICJ', 'gba-list-0652:2004-12-09:AGB-KYGJ', 'gba-list-0655:2004-12-09:AGB-BKJJ', 'gba-list-0656:2004-12-09:AGB-BK5J', 'gba-list-0658:2004-12-09:AGB-BHDJ',
      'gba-list-0659:2004-12-09:AGB-BFPJ', 'gba-list-0660:2004-12-09:AGB-B3PJ', 'gba-list-0661:2004-12-09:AGB-BTDJ', 'gba-list-0662:2004-12-09:AGB-BRBJ', 'gba-list-0663:2004-12-10:AGB-BQMJ', 'gba-list-0664:2004-12-10:AGB-BHFJ', 'gba-list-0665:2004-12-10:AGB-BMWJ', 'gba-list-0666:2004-12-10:AGB-BWNJ',
      'gba-list-0667:2004-12-16:AGB-BGPJ', 'gba-list-0670:2004-12-16:AGB-BDUJ', 'gba-list-0673:2004-12-16:AGB-BLIJ', 'gba-list-0674:2004-12-16:AGB-BWPJ', 'gba-list-0675:2004-12-16:AGB-BWXJ', 'gba-list-0676:2004-12-17:AGB-BKPJ', 'gba-list-0677:2004-12-17:AGB-B2PJ', 'gba-list-0678:2004-12-22:AGB-BGYJ',
      'gba-list-0679:2004-12-22:AGB-B3AJ', 'gba-list-0681:2004-12-30:AGB-BYIJ', 'gba-list-0682:2005-01-06:AGB-B3TJ', 'gba-list-0683:2005-01-13:AGB-B8MJ', 'gba-list-0685:2005-01-20:AGB-AH9J', 'gba-list-0687:2005-01-27:AGB-BG8J', 'gba-list-0688:2005-01-27:AGB-B3EJ', 'gba-list-0689:2005-01-27:AGB-B3QJ',
      'gba-list-0691:2005-02-03:AGB-B2RJ', 'gba-list-0692:2005-02-17:AGB-BLVJ', 'gba-list-0694:2005-02-24:AGB-BRKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/3', '어드벤처', array[
      'gba-list-0647:2004-12-02:AGB-BOCJ', 'gba-list-0690:2005-01-27:AGB-BT3J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/3', 'RPG', array[
      'gba-list-0653:2004-12-09:AGB-BITJ', 'gba-list-0669:2004-12-16:AGB-BZFJ', 'gba-list-0671:2004-12-16:AGB-BKVJ', 'gba-list-0672:2004-12-16:AGB-BKUJ', 'gba-list-0686:2005-01-20:AGB-BOVJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/3', '테이블 게임', array[
      'gba-list-0684:2005-01-14:AGB-BTLJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/2', null, array[
      'gba-list-0695:2005-03-10:AGB-BKAJ', 'gba-list-0696:2005-03-10:AGB-BMKJ', 'gba-list-0698:2005-03-24:AGB-B36J', 'gba-list-0699:2005-03-24:AGB-BNYJ', 'gba-list-0702:2005-04-21:AGB-BQAJ', 'gba-list-0704:2005-04-28:AGB-BTRJ', 'gba-list-0705:2005-04-28:AGB-BCUJ', 'gba-list-0708:2005-05-03:AGB-BQSJ',
      'gba-list-0709:2005-05-03:AGB-BQBJ', 'gba-list-0710:2005-05-19:AGB-BBKJ', 'gba-list-0711:2005-05-19:AGB-BFCJ', 'gba-list-0713:2005-06-16:AGB-BKRJ', 'gba-list-0714:2005-06-23:AGB-BK6J', 'gba-list-0715:2005-06-30:AGB-BM9J', 'gba-list-0716:2005-06-30:AGB-BM2J', 'gba-list-0717:2005-07-07:AGB-BEJJ',
      'gba-list-0718:2005-07-07:AGB-BO5J', 'gba-list-0720:2005-07-21:AGB-BH6J', 'gba-list-0721:2005-07-21:AGB-BKMJ', 'gba-list-0722:2005-07-21:AGB-BLEJ', 'gba-list-0724:2005-07-28:AGB-BKEJ', 'gba-list-0725:2005-07-28:AGB-U33J', 'gba-list-0726:2005-07-28:AGB-BFMJ', 'gba-list-0727:2005-07-28:AGB-BRTJ',
      'gba-list-0728:2005-08-04:AGB-BBMJ', 'gba-list-0729:2005-08-11:AGB-BQKJ', 'gba-list-0730:2005-08-11:AGB-B2OJ', 'gba-list-0732:2005-08-25:AGB-B9AJ', 'gba-list-0733:2005-09-08:AGB-BNCJ', 'gba-list-0734:2005-09-08:AGB-BMIJ', 'gba-list-0735:2005-09-13:AGB-BZPJ', 'gba-list-0736:2005-09-13:AGB-BTMJ',
      'gba-list-0738:2005-09-15:AGB-B6JJ', 'gba-list-0739:2005-09-22:AGB-V49J', 'gba-list-0740:2005-10-06:AGB-BGXJ', 'gba-list-0742:2005-10-13:AGB-BYGJ', 'gba-list-0743:2005-10-27:AGB-B9BJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/2', '액션', array[
      'gba-list-0697:2005-03-17:AGB-BK8J', 'gba-list-0700:2005-03-31:AGB-B9TJ', 'gba-list-0701:2005-04-21:AGB-BG2J', 'gba-list-0703:2005-04-21:AGB-B4ZJ', 'gba-list-0706:2005-04-28:AGB-BR9J', 'gba-list-0719:2005-07-07:AGB-BLWJ', 'gba-list-0723:2005-07-21:AGB-BLSJ', 'gba-list-0731:2005-08-11:AGB-BGZJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/2', '액션 RPG', array[
      'gba-list-0707:2005-04-28:AGB-BIPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/2', '어드벤처', array[
      'gba-list-0712:2005-06-09:AGB-BNGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/2', '퍼즐', array[
      'gba-list-0741:2005-10-13:AGB-BIIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/', '액션 RPG', array[
      'gba-list-0744:2005-10-27:AGB-BCMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/', null, array[
      'gba-list-0745:2005-11-03:AGB-B3IJ', 'gba-list-0746:2005-11-17:AGB-B24J', 'gba-list-0747:2005-11-23:AGB-BR5J', 'gba-list-0748:2005-11-23:AGB-BR6J', 'gba-list-0749:2005-11-24:AGB-BUDJ', 'gba-list-0752:2005-12-08:AGB-B3CJ', 'gba-list-0753:2005-12-08:AGB-B4LJ', 'gba-list-0756:2005-12-22:AGB-BAYJ',
      'gba-list-0757:2005-12-22:AGB-BO2J', 'gba-list-0760:2005-12-22:AGB-B72J', 'gba-list-0762:2005-12-22:AGB-B74J', 'gba-list-0763:2006-01-19:AGB-B75J', 'gba-list-0765:2006-01-26:AGB-BW3J', 'gba-list-0767:2006-01-26:AGB-BW6J', 'gba-list-0768:2006-02-09:AGB-BN4J', 'gba-list-0770:2006-02-16:AGB-B9CJ',
      'gba-list-0771:2006-02-23:AGB-BY6J', 'gba-list-0772:2006-03-02:AGB-BUHJ', 'gba-list-0773:2006-03-03:AGB-BZWJ', 'gba-list-0774:2006-03-23:AGB-BC2J', 'gba-list-0775:2006-03-23:AGB-BBQJ', 'gba-list-0777:2006-03-23:AGB-BYUJ', 'gba-list-0778:2006-04-06:AGB-BE4J', 'gba-list-0781:2006-05-18:AGB-BIXJ',
      'gba-list-0782:2006-05-18:AGB-BAXJ', 'gba-list-0783:2006-07-06:AGB-BCAJ', 'gba-list-0789:2006-07-27:AGB-BVGJ', 'gba-list-0791:2006-08-03:AGB-BRIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/', '액션', array[
      'gba-list-0750:2005-12-01:AGB-BDQJ', 'gba-list-0751:2005-12-01:AGB-B43J', 'gba-list-0754:2005-12-15:AGB-BCHJ', 'gba-list-0758:2005-12-22:AGB-BHHJ', 'gba-list-0759:2005-12-22:AGB-B7IJ', 'gba-list-0761:2005-12-22:AGB-B73J', 'gba-list-0764:2006-01-19:AGB-B76J', 'gba-list-0766:2006-01-26:AGB-BW4J',
      'gba-list-0769:2006-02-09:AGB-BIQJ', 'gba-list-0786:2006-07-13:AGB-BVDJ', 'gba-list-0787:2006-07-27:AGB-BVEJ', 'gba-list-0790:2006-07-27:AGB-BVHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/', 'RPG', array[
      'gba-list-0755:2005-12-15:AGB-BZ4J', 'gba-list-0780:2006-04-20:AGB-A3UJ', 'gba-list-0792:2006-10-12:AGB-BZ5J', 'gba-list-0793:2006-11-30:AGB-BZ6J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/', '어드벤처', array[
      'gba-list-0776:2006-03-23:AGB-BNMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/', '퍼즐', array[
      'gba-list-0779:2006-04-06:AGB-BUOJ', 'gba-list-0784:2006-07-13:AGB-BVBJ', 'gba-list-0788:2006-07-27:AGB-BVAJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/GBALineup_new/', '레이싱', array[
      'gba-list-0785:2006-07-13:AGB-BVCJ'
    ])
), verified as (
  select split_part(entry,':',1) catalog_key,split_part(entry,':',2)::date release_jp,
    split_part(entry,':',3) product_code,source_url,genre
  from groups cross join lateral unnest(entries) as t(entry)
), matched as (
  select g.id game_id,v.* from public.games g join verified v using (catalog_key,release_jp)
  where g.platform_id='gba'
), patched_genres as (
  update public.games g set genre=m.genre,
    source_urls=array(select distinct url from unnest(coalesce(g.source_urls,'{}')||array[m.source_url]) u(url) order by url)
  from matched m where g.id=m.game_id and nullif(btrim(g.genre),'') is null and m.genre is not null
  returning g.id
), editions_added as (
  insert into public.game_editions(game_id,region,edition_name,release_date,product_code,format,source_urls)
  select m.game_id,'JP','일본 일반 카트리지판',m.release_jp,m.product_code,'카트리지',array[m.source_url]
  from matched m where not exists(select 1 from public.game_editions e where e.game_id=m.game_id and e.region='JP'
    and (e.product_code=m.product_code or e.edition_name='일본 일반 카트리지판'))
  returning id
)
select (select count(*) from matched) matched,(select count(*) from patched_genres) genres_filled,
       (select count(*) from editions_added) editions_added;
