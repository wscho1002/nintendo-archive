-- Nintendo DS Japanese retail-card verification.
-- Stable catalog key, same Japanese date, unique normalized title match and source-supplied J-region code.
with groups(source_url,genre,entries) as (
  values
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/37', null, array[
      'ds-list-0001:2004-12-02:NTR-AZWJ', 'ds-list-0002:2004-12-02:NTR-ASMJ', 'ds-list-0003:2004-12-02:NTR-ABBJ', 'ds-list-0004:2004-12-02:NTR-ASNJ', 'ds-list-0005:2004-12-02:NTR-APDJ', 'ds-list-0013:2004-12-24:NTR-APYJ',
      'ds-list-0016:2005-01-27:NTR-AYIJ', 'ds-list-0017:2005-02-17:NTR-ATWJ', 'ds-list-0019:2005-03-10:NTR-APCJ', 'ds-list-0020:2005-03-10:NTR-AMTJ', 'ds-list-0021:2005-03-17:NTR-ABCJ', 'ds-list-0022:2005-03-24:NTR-AKVJ',
      'ds-list-0023:2005-03-24:NTR-AGGJ', 'ds-list-0025:2005-03-24:NTR-ATKJ', 'ds-list-0026:2005-03-31:NTR-AMJJ', 'ds-list-0027:2005-04-07:NTR-ATIJ', 'ds-list-0028:2005-04-21:NTR-ANRJ', 'ds-list-0032:2005-04-28:NTR-AMMJ',
      'ds-list-0034:2005-04-28:NTR-ADVJ', 'ds-list-0035:2005-05-19:NTR-ANDJ', 'ds-list-0036:2005-05-19:NTR-ABMJ', 'ds-list-0038:2005-06-04:NTR-APSJ', 'ds-list-0039:2005-06-16:NTR-AKDJ', 'ds-list-0040:2005-06-16:NTR-ADJJ',
      'ds-list-0042:2005-06-23:NTR-AWRJ', 'ds-list-0044:2005-06-30:NTR-ASHJ', 'ds-list-0045:2005-06-30:NTR-AZMJ', 'ds-list-0046:2005-06-30:NTR-AZBJ', 'ds-list-0047:2005-06-30:NTR-AZ6J', 'ds-list-0048:2005-06-30:NTR-AYAJ',
      'ds-list-0049:2005-07-14:NTR-AN2J', 'ds-list-0050:2005-07-21:NTR-A5TJ', 'ds-list-0051:2005-07-21:NTR-AYGJ', 'ds-list-0053:2005-07-28:NTR-APNJ', 'ds-list-0054:2005-07-28:NTR-AOSJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/38', null, array[
      'ds-list-0006:2004-12-02:NTR-AZAJ', 'ds-list-0008:2004-12-02:NTR-AMAJ', 'ds-list-0009:2004-12-02:NTR-AZKJ', 'ds-list-0010:2004-12-02:NTR-AKTJ', 'ds-list-0011:2004-12-02:NTR-APRJ', 'ds-list-0012:2004-12-02:NTR-ADRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/38', '어드벤처', array[
      'ds-list-0007:2004-12-02:NTR-ASIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/37', '액션', array[
      'ds-list-0015:2005-01-06:NTR-AS2J', 'ds-list-0033:2005-04-28:NTR-AGRJ', 'ds-list-0056:2005-07-28:NTR-ASTJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/37', '어드벤처', array[
      'ds-list-0018:2005-02-24:NTR-ANOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/37', '슈팅', array[
      'ds-list-0024:2005-03-24:NTR-AIRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/37', '커뮤니케이션', array[
      'ds-list-0029:2005-04-21:NTR-AD3J', 'ds-list-0030:2005-04-21:NTR-ADGJ', 'ds-list-0031:2005-04-21:NTR-AD2J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/37', '시뮬레이션 RPG', array[
      'ds-list-0037:2005-05-26:NTR-ASGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/37', '액션 어드벤처', array[
      'ds-list-0041:2005-06-23:NTR-A5EJ', 'ds-list-0055:2005-07-28:NTR-ARBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/36', null, array[
      'ds-list-0057:2005-08-04:NTR-AGEJ', 'ds-list-0061:2005-08-25:NTR-AKGJ', 'ds-list-0063:2005-08-25:NTR-ASKJ', 'ds-list-0064:2005-08-25:NTR-APZJ', 'ds-list-0066:2005-09-08:NTR-ATPJ', 'ds-list-0067:2005-09-08:NTR-ADDJ',
      'ds-list-0068:2005-09-15:NTR-AGYJ', 'ds-list-0069:2005-09-15:NTR-AG7J', 'ds-list-0070:2005-09-22:NTR-ADCJ', 'ds-list-0071:2005-09-29:NTR-AWQJ', 'ds-list-0072:2005-10-13:NTR-ALGJ', 'ds-list-0073:2005-10-20:NTR-AK2J',
      'ds-list-0074:2005-10-20:NTR-AKAJ', 'ds-list-0075:2005-10-20:NTR-AURJ', 'ds-list-0077:2005-10-20:NTR-APTJ', 'ds-list-0078:2005-10-27:NTR-ATBJ', 'ds-list-0079:2005-10-27:NTR-AZVJ', 'ds-list-0081:2005-11-03:NTR-ATGJ',
      'ds-list-0082:2005-11-10:NTR-ATEJ', 'ds-list-0083:2005-11-10:NTR-AMNJ', 'ds-list-0084:2005-11-10:NTR-AGFJ', 'ds-list-0085:2005-11-17:NTR-APHJ', 'ds-list-0086:2005-11-23:NTR-AUKJ', 'ds-list-0087:2005-11-23:NTR-AU4J',
      'ds-list-0088:2005-11-23:NTR-AUHJ', 'ds-list-0089:2005-11-23:NTR-ASCJ', 'ds-list-0093:2005-11-24:NTR-ASYJ', 'ds-list-0094:2005-11-24:NTR-AMIJ', 'ds-list-0095:2005-11-24:NTR-A2BJ', 'ds-list-0096:2005-11-24:NTR-AB6J',
      'ds-list-0097:2005-11-24:NTR-AKFJ', 'ds-list-0101:2005-12-01:NTR-AP8J', 'ds-list-0103:2005-12-01:NTR-AMOJ', 'ds-list-0104:2005-12-01:NTR-ACMJ', 'ds-list-0106:2005-12-01:NTR-ADBJ', 'ds-list-0107:2005-12-01:NTR-AFPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/36', '스포츠', array[
      'ds-list-0058:2005-08-04:NTR-APKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/36', '액션', array[
      'ds-list-0060:2005-08-11:NTR-AMGJ', 'ds-list-0062:2005-08-25:NTR-ACVJ', 'ds-list-0076:2005-10-20:NTR-ASPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/36', '커뮤니케이션', array[
      'ds-list-0091:2005-11-23:NTR-ADMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/36', '어드벤처', array[
      'ds-list-0098:2005-11-26:NTR-AHPJ', 'ds-list-0099:2005-12-01:NTR-APMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/35', null, array[
      'ds-list-0100:2005-12-01:NTR-ARKJ', 'ds-list-0108:2005-12-01:NTR-AHMJ', 'ds-list-0110:2005-12-08:NTR-AMRJ', 'ds-list-0111:2005-12-08:NTR-AKMJ', 'ds-list-0112:2005-12-08:NTR-AB4J', 'ds-list-0113:2005-12-08:NTR-AMCJ',
      'ds-list-0114:2005-12-15:NTR-ACKJ', 'ds-list-0115:2005-12-22:NTR-ALDJ', 'ds-list-0117:2005-12-22:NTR-AR4J', 'ds-list-0120:2005-12-24:NTR-APFJ', 'ds-list-0121:2005-12-29:NTR-AWZJ', 'ds-list-0122:2005-12-29:NTR-ARIJ',
      'ds-list-0123:2005-12-29:NTR-ARXJ', 'ds-list-0124:2005-12-29:NTR-AHGJ', 'ds-list-0125:2005-12-29:NTR-ANMJ', 'ds-list-0126:2005-12-29:NTR-ARMJ', 'ds-list-0127:2006-01-12:NTR-AYJJ', 'ds-list-0132:2006-01-19:NTR-AP2J',
      'ds-list-0133:2006-01-19:NTR-AK7J', 'ds-list-0134:2006-01-26:NTR-ABLJ', 'ds-list-0136:2006-01-26:NTR-ANGJ', 'ds-list-0137:2006-02-02:NTR-APBJ', 'ds-list-0138:2006-02-02:NTR-AE4J', 'ds-list-0141:2006-02-09:NTR-AM7J',
      'ds-list-0143:2006-02-23:NTR-A3GJ', 'ds-list-0145:2006-02-23:NTR-AI4J', 'ds-list-0146:2006-02-23:NTR-AIIJ', 'ds-list-0147:2006-03-02:NTR-ADKJ', 'ds-list-0149:2006-03-02:NTR-ADEJ', 'ds-list-0150:2006-03-02:NTR-A2WJ',
      'ds-list-0151:2006-03-02:NTR-APLJ', 'ds-list-0153:2006-03-16:NTR-AMBJ', 'ds-list-0154:2006-03-16:NTR-AKRJ', 'ds-list-0158:2006-03-23:NTR-ACCJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/36', '액션 어드벤처', array[
      'ds-list-0102:2005-12-01:NTR-ADQJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/35', '어드벤처', array[
      'ds-list-0109:2005-12-08:NTR-ASJJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/35', '퍼즐', array[
      'ds-list-0116:2005-12-22:NTR-AS8J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/35', '액션', array[
      'ds-list-0118:2005-12-22:NTR-AOMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/35', '액션 RPG', array[
      'ds-list-0130:2006-01-19:NTR-AIFJ', 'ds-list-0148:2006-03-02:NTR-ASEJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/35', '슈팅', array[
      'ds-list-0135:2006-01-26:NTR-ANSJ', 'ds-list-0144:2006-02-23:NTR-APGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/35', 'RPG', array[
      'ds-list-0152:2006-03-09:NTR-ATMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/34', null, array[
      'ds-list-0155:2006-03-23:NTR-ADLJ', 'ds-list-0156:2006-03-23:NTR-ACTJ', 'ds-list-0157:2006-03-23:NTR-AB9J', 'ds-list-0159:2006-03-23:NTR-AZGJ', 'ds-list-0160:2006-03-23:NTR-ACWJ', 'ds-list-0168:2006-03-30:NTR-AUNJ',
      'ds-list-0169:2006-03-30:NTR-ASXJ', 'ds-list-0170:2006-03-30:NTR-AM2J', 'ds-list-0171:2006-03-30:NTR-ALAJ', 'ds-list-0174:2006-04-06:NTR-ANNJ', 'ds-list-0175:2006-04-06:NTR-AF2J', 'ds-list-0176:2006-04-06:NTR-ACUJ',
      'ds-list-0178:2006-04-13:NTR-ARJJ', 'ds-list-0179:2006-04-13:NTR-A4DJ', 'ds-list-0180:2006-04-20:NTR-ATUJ', 'ds-list-0181:2006-04-20:NTR-ADPJ', 'ds-list-0183:2006-04-20:NTR-AUBJ', 'ds-list-0184:2006-04-20:NTR-AUCJ',
      'ds-list-0185:2006-04-20:NTR-AUEJ', 'ds-list-0186:2006-04-27:NTR-AOCJ', 'ds-list-0187:2006-04-27:NTR-ANBJ', 'ds-list-0188:2006-04-27:NTR-AGWJ', 'ds-list-0189:2006-04-27:NTR-AN4J', 'ds-list-0191:2006-04-27:NTR-ATRJ',
      'ds-list-0192:2006-04-27:NTR-AUAJ', 'ds-list-0193:2006-04-27:NTR-AUDJ', 'ds-list-0194:2006-05-18:NTR-AGLJ', 'ds-list-0195:2006-05-25:NTR-ASRJ', 'ds-list-0197:2006-05-25:NTR-AZ3J', 'ds-list-0198:2006-05-25:NTR-A4GJ',
      'ds-list-0199:2006-05-25:NTR-AKQJ', 'ds-list-0200:2006-05-25:NTR-AP9J', 'ds-list-0201:2006-05-25:NTR-A2DJ', 'ds-list-0202:2006-06-01:NTR-AKNJ', 'ds-list-0204:2006-06-08:NTR-AHSJ', 'ds-list-0206:2006-06-15:NTR-AZHJ',
      'ds-list-0207:2006-06-15:NTR-ARSJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/34', '액션 어드벤처', array[
      'ds-list-0165:2006-03-23:NTR-ARGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/34', 'RPG', array[
      'ds-list-0173:2006-03-30:NTR-ACOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/34', '어드벤처', array[
      'ds-list-0177:2006-04-13:NTR-AOZJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/34', '퍼즐', array[
      'ds-list-0190:2006-04-27:NTR-AZIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/34', '액션', array[
      'ds-list-0196:2006-05-25:NTR-AU2J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/33', null, array[
      'ds-list-0208:2006-06-15:NTR-ADNJ', 'ds-list-0209:2006-06-22:NTR-AZCJ', 'ds-list-0211:2006-06-29:NTR-AETJ', 'ds-list-0212:2006-06-29:NTR-AFNJ', 'ds-list-0218:2006-07-06:NTR-ACZJ', 'ds-list-0219:2006-07-06:NTR-AH4J',
      'ds-list-0220:2006-07-06:NTR-A2UJ', 'ds-list-0221:2006-07-13:NTR-ANTJ', 'ds-list-0223:2006-07-20:NTR-AQQJ', 'ds-list-0225:2006-07-20:NTR-AMEJ', 'ds-list-0226:2006-07-20:NTR-AMZJ', 'ds-list-0227:2006-07-20:NTR-A4VJ',
      'ds-list-0228:2006-07-20:NTR-ABXJ', 'ds-list-0229:2006-07-20:NTR-ACFJ', 'ds-list-0230:2006-07-24:NTR-UBRJ', 'ds-list-0232:2006-07-27:NTR-AKOJ', 'ds-list-0233:2006-07-27:NTR-AB3J', 'ds-list-0234:2006-07-27:NTR-AG8J',
      'ds-list-0235:2006-08-03:NTR-APXJ', 'ds-list-0236:2006-08-03:NTR-AINJ', 'ds-list-0237:2006-08-03:NTR-ASFJ', 'ds-list-0238:2006-08-03:NTR-AJDJ', 'ds-list-0239:2006-08-03:NTR-AJCJ', 'ds-list-0240:2006-08-03:NTR-A3OJ',
      'ds-list-0241:2006-08-10:NTR-AE9J', 'ds-list-0242:2006-08-10:NTR-AE8J', 'ds-list-0243:2006-08-10:NTR-AKLJ', 'ds-list-0244:2006-08-10:NTR-APJJ', 'ds-list-0245:2006-08-10:NTR-AKSJ', 'ds-list-0247:2006-08-10:NTR-AQ6J',
      'ds-list-0249:2006-08-24:NTR-ADIJ', 'ds-list-0250:2006-08-24:NTR-ARFJ', 'ds-list-0251:2006-08-31:NTR-AONJ', 'ds-list-0252:2006-08-31:NTR-ACQJ', 'ds-list-0254:2006-09-01:NTR-AJNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/33', 'RPG', array[
      'ds-list-0210:2006-06-22:NTR-AVCJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/33', '어드벤처', array[
      'ds-list-0222:2006-07-13:NTR-ADHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/33', '액션 어드벤처', array[
      'ds-list-0224:2006-07-20:NTR-AC2J', 'ds-list-0253:2006-08-31:NTR-AKZJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/33', '보드게임', array[
      'ds-list-0231:2006-07-27:NTR-AJGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/33', '퍼즐', array[
      'ds-list-0246:2006-08-10:NTR-AH6J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/33', '액션', array[
      'ds-list-0255:2006-09-02:NTR-AIGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/32', 'RPG', array[
      'ds-list-0256:2006-09-02:NTR-ACHJ', 'ds-list-0290:2006-10-26:NTR-ALEJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/32', null, array[
      'ds-list-0257:2006-09-07:NTR-AM5J', 'ds-list-0258:2006-09-07:NTR-AIDJ', 'ds-list-0259:2006-09-07:NTR-AECJ', 'ds-list-0260:2006-09-07:NTR-AQKJ', 'ds-list-0261:2006-09-14:NTR-A5CJ', 'ds-list-0262:2006-09-14:NTR-AYKJ',
      'ds-list-0263:2006-09-14:NTR-ACNJ', 'ds-list-0265:2006-09-21:NTR-AGTJ', 'ds-list-0266:2006-09-28:NTR-A4NJ', 'ds-list-0267:2006-09-28:NTR-A4KJ', 'ds-list-0268:2006-09-28:NTR-A4JJ', 'ds-list-0269:2006-09-28:NTR-AJAJ',
      'ds-list-0270:2006-09-28:NTR-ACPJ', 'ds-list-0271:2006-09-28:NTR-AXDJ', 'ds-list-0272:2006-09-28:NTR-ADAJ', 'ds-list-0273:2006-09-28:NTR-APAJ', 'ds-list-0275:2006-10-05:NTR-AKKJ', 'ds-list-0278:2006-10-12:NTR-ABKJ',
      'ds-list-0283:2006-10-19:NTR-AGPJ', 'ds-list-0284:2006-10-26:NTR-AR7J', 'ds-list-0285:2006-10-26:NTR-ANEJ', 'ds-list-0286:2006-10-26:NTR-A2GJ', 'ds-list-0288:2006-10-26:NTR-AODJ', 'ds-list-0289:2006-10-26:NTR-ALRJ',
      'ds-list-0291:2006-11-02:NTR-A4CJ', 'ds-list-0293:2006-11-02:NTR-AWEJ', 'ds-list-0296:2006-11-09:NTR-AK9J', 'ds-list-0297:2006-11-09:NTR-AJKJ', 'ds-list-0299:2006-11-09:NTR-A6QJ', 'ds-list-0301:2006-11-16:NTR-AJQJ',
      'ds-list-0302:2006-11-16:NTR-A3LJ', 'ds-list-0303:2006-11-16:NTR-AILJ', 'ds-list-0304:2006-11-16:NTR-AXWJ', 'ds-list-0307:2006-11-22:NTR-ALBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/32', '액션 RPG', array[
      'ds-list-0264:2006-09-21:NTR-AYHJ', 'ds-list-0282:2006-10-19:NTR-ACLJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/32', '커뮤니케이션', array[
      'ds-list-0294:2006-11-02:NTR-ALVJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/32', '액션', array[
      'ds-list-0295:2006-11-02:NTR-AKWJ', 'ds-list-0300:2006-11-16:NTR-ACBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/30', null, array[
      'ds-list-0353:2006-12-21:NTR-AH3J', 'ds-list-0354:2006-12-21:NTR-AI9J', 'ds-list-0357:2006-12-21:NTR-AOOJ', 'ds-list-0360:2006-12-21:NTR-AHIJ', 'ds-list-0363:2006-12-21:NTR-AHOJ', 'ds-list-0365:2006-12-28:NTR-AJRJ',
      'ds-list-0366:2007-01-11:NTR-ANKJ', 'ds-list-0367:2007-01-11:NTR-AVYJ', 'ds-list-0368:2007-01-18:NTR-AKYJ', 'ds-list-0369:2007-01-18:NTR-AOHJ', 'ds-list-0370:2007-01-18:NTR-AWAJ', 'ds-list-0371:2007-01-25:NTR-A3DJ',
      'ds-list-0374:2007-01-25:NTR-AN5J', 'ds-list-0375:2007-02-01:NTR-AM8J', 'ds-list-0376:2007-02-01:NTR-ABJJ', 'ds-list-0377:2007-02-08:NTR-AWGJ', 'ds-list-0379:2007-02-08:NTR-A4UJ', 'ds-list-0381:2007-02-15:NTR-ABZJ',
      'ds-list-0382:2007-02-15:NTR-A5FJ', 'ds-list-0383:2007-02-22:NTR-AUXJ', 'ds-list-0384:2007-02-22:NTR-A5QJ', 'ds-list-0386:2007-02-22:NTR-AC3J', 'ds-list-0387:2007-02-22:NTR-AKHJ', 'ds-list-0388:2007-02-22:NTR-AKEJ',
      'ds-list-0389:2007-02-22:NTR-AC7J', 'ds-list-0390:2007-02-22:NTR-AVUJ', 'ds-list-0391:2007-03-01:NTR-AB5J', 'ds-list-0393:2007-03-01:NTR-AE5J', 'ds-list-0394:2007-03-01:NTR-AE6J', 'ds-list-0395:2007-03-01:NTR-AW7J',
      'ds-list-0397:2007-03-08:NTR-AQFJ', 'ds-list-0398:2007-03-08:NTR-AQGJ', 'ds-list-0399:2007-03-08:NTR-AQHJ', 'ds-list-0400:2007-03-08:NTR-AEQJ', 'ds-list-0401:2007-03-08:NTR-AOEJ', 'ds-list-0402:2007-03-08:NTR-AO7J',
      'ds-list-0404:2007-03-08:NTR-AHEJ', 'ds-list-0405:2007-03-08:NTR-AIBJ', 'ds-list-0406:2007-03-08:NTR-AIHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/30', '어드벤처', array[
      'ds-list-0372:2007-01-25:NTR-AWIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/30', '퍼즐', array[
      'ds-list-0373:2007-01-25:NTR-AXPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/30', '시뮬레이션 RPG', array[
      'ds-list-0392:2007-03-01:NTR-AS6J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/29', '액션', array[
      'ds-list-0396:2007-03-08:NTR-AYWJ', 'ds-list-0427:2007-03-21:NTR-ABNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/29', null, array[
      'ds-list-0407:2007-03-08:NTR-AX7J', 'ds-list-0408:2007-03-08:NTR-AR3J', 'ds-list-0410:2007-03-08:NTR-ALLJ', 'ds-list-0411:2007-03-08:NTR-AUUJ', 'ds-list-0412:2007-03-08:NTR-AVVJ', 'ds-list-0414:2007-03-15:NTR-AFQJ',
      'ds-list-0415:2007-03-15:NTR-AQBJ', 'ds-list-0416:2007-03-15:NTR-AJMJ', 'ds-list-0417:2007-03-15:NTR-A5KJ', 'ds-list-0418:2007-03-15:NTR-AL2J', 'ds-list-0420:2007-03-15:NTR-A8QJ', 'ds-list-0421:2007-03-15:NTR-A2FJ',
      'ds-list-0422:2007-03-15:NTR-A8CJ', 'ds-list-0424:2007-03-15:NTR-AY7J', 'ds-list-0425:2007-03-21:NTR-AQCJ', 'ds-list-0429:2007-03-22:NTR-AX9J', 'ds-list-0431:2007-03-29:NTR-ANHJ', 'ds-list-0432:2007-03-29:NTR-AOUJ',
      'ds-list-0433:2007-03-29:NTR-AH7J', 'ds-list-0437:2007-03-29:NTR-AXXJ', 'ds-list-0440:2007-03-29:NTR-A3VJ', 'ds-list-0441:2007-03-29:NTR-A6RJ', 'ds-list-0442:2007-03-29:NTR-AG9J', 'ds-list-0443:2007-03-29:NTR-AEYJ',
      'ds-list-0444:2007-03-29:NTR-AMYJ', 'ds-list-0445:2007-03-29:NTR-AOFJ', 'ds-list-0446:2007-03-29:NTR-AJZJ', 'ds-list-0447:2007-04-05:NTR-A3MJ', 'ds-list-0449:2007-04-05:NTR-AIKJ', 'ds-list-0450:2007-04-05:NTR-ANAJ',
      'ds-list-0452:2007-04-12:NTR-A4HJ', 'ds-list-0453:2007-04-12:NTR-AGCJ', 'ds-list-0454:2007-04-12:NTR-A5RJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/29', '퍼즐', array[
      'ds-list-0409:2007-03-08:NTR-A2XJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/29', '액션 RPG', array[
      'ds-list-0413:2007-03-15:NTR-ASUJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/29', '액션 어드벤처', array[
      'ds-list-0419:2007-03-15:NTR-AVKJ', 'ds-list-0439:2007-03-29:NTR-A8GJ', 'ds-list-0455:2007-04-12:NTR-AC4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/29', '슈팅', array[
      'ds-list-0423:2007-03-15:NTR-AH8J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/29', '시뮬레이션', array[
      'ds-list-0435:2007-03-29:NTR-AQ8J', 'ds-list-0436:2007-03-29:NTR-AQ7J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/29', '레이싱', array[
      'ds-list-0438:2007-03-29:NTR-AG6J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/28', null, array[
      'ds-list-0451:2007-04-12:NTR-AMQJ', 'ds-list-0457:2007-04-12:NTR-AR9J', 'ds-list-0458:2007-04-19:NTR-ATDJ', 'ds-list-0459:2007-04-19:NTR-AU9J', 'ds-list-0461:2007-04-19:NTR-AXCJ', 'ds-list-0462:2007-04-19:NTR-AVPJ',
      'ds-list-0463:2007-04-19:NTR-AROJ', 'ds-list-0464:2007-04-26:NTR-A8NJ', 'ds-list-0466:2007-04-26:NTR-A6LJ', 'ds-list-0467:2007-04-26:NTR-A6JJ', 'ds-list-0472:2007-04-26:NTR-AV7J', 'ds-list-0473:2007-04-26:NTR-AV8J',
      'ds-list-0474:2007-04-26:NTR-A8RJ', 'ds-list-0478:2007-04-26:NTR-A8UJ', 'ds-list-0481:2007-04-26:NTR-A6PJ', 'ds-list-0482:2007-04-26:NTR-ADZJ', 'ds-list-0484:2007-05-10:NTR-A4QJ', 'ds-list-0485:2007-05-17:NTR-AO2J',
      'ds-list-0486:2007-05-17:NTR-AUYJ', 'ds-list-0487:2007-05-17:NTR-AD9J', 'ds-list-0488:2007-05-17:NTR-AWNJ', 'ds-list-0489:2007-05-17:NTR-AJVJ', 'ds-list-0490:2007-05-17:NTR-AJWJ', 'ds-list-0491:2007-05-24:NTR-A2KJ',
      'ds-list-0492:2007-05-24:NTR-A8IJ', 'ds-list-0493:2007-05-24:NTR-AOJJ', 'ds-list-0494:2007-05-24:NTR-AXEJ', 'ds-list-0495:2007-05-24:NTR-AQYJ', 'ds-list-0498:2007-05-24:NTR-ARTJ', 'ds-list-0499:2007-05-24:NTR-AYUJ',
      'ds-list-0500:2007-05-24:NTR-AHKJ', 'ds-list-0502:2007-05-31:NTR-A3QJ', 'ds-list-0503:2007-05-31:NTR-AJHJ', 'ds-list-0504:2007-05-31:NTR-AIWJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/28', '어드벤처', array[
      'ds-list-0456:2007-04-12:NTR-AN9J', 'ds-list-0460:2007-04-19:NTR-YALJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/28', '퍼즐', array[
      'ds-list-0465:2007-04-26:NTR-A2AJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/28', '커뮤니케이션', array[
      'ds-list-0479:2007-04-26:NTR-A8DJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/28', '보드게임', array[
      'ds-list-0483:2007-04-26:NTR-ADXJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/27', null, array[
      'ds-list-0501:2007-05-31:NTR-AG3J', 'ds-list-0505:2007-05-31:NTR-YZMJ', 'ds-list-0507:2007-05-31:NTR-ANZJ', 'ds-list-0508:2007-06-07:NTR-AFHJ', 'ds-list-0510:2007-06-07:NTR-AK4J', 'ds-list-0512:2007-06-07:NTR-AEJJ',
      'ds-list-0513:2007-06-07:NTR-AYOJ', 'ds-list-0514:2007-06-07:NTR-AYNJ', 'ds-list-0515:2007-06-14:NTR-YIIJ', 'ds-list-0516:2007-06-14:NTR-YPPJ', 'ds-list-0517:2007-06-14:NTR-AVOJ', 'ds-list-0518:2007-06-14:NTR-AVLJ',
      'ds-list-0520:2007-06-21:NTR-AUVJ', 'ds-list-0522:2007-06-21:NTR-YNAJ', 'ds-list-0523:2007-06-21:NTR-YHKJ', 'ds-list-0525:2007-06-21:NTR-A8VJ', 'ds-list-0526:2007-06-23:NTR-AZEJ', 'ds-list-0527:2007-06-28:NTR-AIVJ',
      'ds-list-0528:2007-06-28:NTR-AYZJ', 'ds-list-0529:2007-06-28:NTR-AO9J', 'ds-list-0530:2007-06-28:NTR-YH6J', 'ds-list-0532:2007-06-28:NTR-AI5J', 'ds-list-0533:2007-06-28:NTR-AK3J', 'ds-list-0535:2007-06-28:NTR-YZ6J',
      'ds-list-0537:2007-06-28:NTR-YCPJ', 'ds-list-0538:2007-06-28:NTR-YKNJ', 'ds-list-0539:2007-07-05:NTR-AJBJ', 'ds-list-0541:2007-07-05:NTR-AEXJ', 'ds-list-0542:2007-07-05:NTR-YMDJ', 'ds-list-0543:2007-07-05:NTR-YQDJ',
      'ds-list-0547:2007-07-05:NTR-A3BJ', 'ds-list-0548:2007-07-05:NTR-AY5J', 'ds-list-0549:2007-07-05:NTR-AQDJ', 'ds-list-0550:2007-07-05:NTR-AGDJ', 'ds-list-0555:2007-07-12:NTR-YK3J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/27', '리듬 액션', array[
      'ds-list-0509:2007-06-07:NTR-AO6J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/27', '액션 어드벤처', array[
      'ds-list-0511:2007-06-07:NTR-AW3J', 'ds-list-0531:2007-06-28:NTR-ANYJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/27', '보드게임', array[
      'ds-list-0519:2007-06-21:NTR-AEEJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/27', '액션', array[
      'ds-list-0536:2007-06-28:NTR-ALHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/26', null, array[
      'ds-list-0553:2007-07-12:NTR-A2YJ', 'ds-list-0554:2007-07-12:NTR-AFMJ', 'ds-list-0556:2007-07-12:NTR-YM4J', 'ds-list-0557:2007-07-12:NTR-AUQJ', 'ds-list-0558:2007-07-12:NTR-AYBJ', 'ds-list-0559:2007-07-12:NTR-YDNJ',
      'ds-list-0560:2007-07-12:NTR-YBMJ', 'ds-list-0561:2007-07-12:NTR-A2RJ', 'ds-list-0563:2007-07-19:NTR-YK6J', 'ds-list-0564:2007-07-19:NTR-A6IJ', 'ds-list-0565:2007-07-19:NTR-YPDJ', 'ds-list-0566:2007-07-19:NTR-AYMJ',
      'ds-list-0567:2007-07-19:NTR-A4LJ', 'ds-list-0568:2007-07-19:NTR-AZ2J', 'ds-list-0569:2007-07-19:NTR-A8XJ', 'ds-list-0571:2007-07-19:NTR-YJGJ', 'ds-list-0572:2007-07-19:NTR-AENJ', 'ds-list-0573:2007-07-26:NTR-YIPJ',
      'ds-list-0574:2007-07-26:NTR-ALZJ', 'ds-list-0575:2007-07-26:NTR-YVXJ', 'ds-list-0577:2007-07-26:NTR-A2JJ', 'ds-list-0580:2007-07-26:NTR-YKTJ', 'ds-list-0581:2007-07-26:NTR-A3ZJ', 'ds-list-0582:2007-07-26:NTR-YBIJ',
      'ds-list-0583:2007-07-26:NTR-A5MJ', 'ds-list-0584:2007-07-26:NTR-YCNJ', 'ds-list-0585:2007-07-27:NTR-AWLJ', 'ds-list-0586:2007-08-02:NTR-AGUJ', 'ds-list-0587:2007-08-02:NTR-YKOJ', 'ds-list-0588:2007-08-02:NTR-AEOJ',
      'ds-list-0589:2007-08-02:NTR-AWCJ', 'ds-list-0591:2007-08-02:NTR-YDAJ', 'ds-list-0592:2007-08-02:NTR-ALWJ', 'ds-list-0593:2007-08-02:NTR-AWYJ', 'ds-list-0596:2007-08-09:NTR-AXHJ', 'ds-list-0597:2007-08-09:NTR-AFAJ',
      'ds-list-0598:2007-08-09:NTR-YEOJ', 'ds-list-0602:2007-08-09:NTR-A8AJ', 'ds-list-0603:2007-08-09:NTR-A8EJ', 'ds-list-0604:2007-08-09:NTR-A8HJ', 'ds-list-0605:2007-08-09:NTR-A8WJ', 'ds-list-0606:2007-08-09:NTR-A8YJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/26', '액션', array[
      'ds-list-0578:2007-07-26:NTR-A6UJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/26', 'RPG', array[
      'ds-list-0590:2007-08-02:NTR-YOTJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/25', '액션', array[
      'ds-list-0594:2007-08-09:NTR-ABUJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/25', null, array[
      'ds-list-0595:2007-08-09:NTR-AKXJ', 'ds-list-0599:2007-08-09:NTR-YE9J', 'ds-list-0607:2007-08-09:NTR-YPTJ', 'ds-list-0608:2007-08-09:NTR-AOQJ', 'ds-list-0609:2007-08-09:NTR-AY3J', 'ds-list-0610:2007-08-09:NTR-YWUJ',
      'ds-list-0611:2007-08-16:NTR-YC6J', 'ds-list-0613:2007-08-23:NTR-A5BJ', 'ds-list-0614:2007-08-23:NTR-YG3J', 'ds-list-0615:2007-08-23:NTR-YH5J', 'ds-list-0619:2007-08-30:NTR-YO2J', 'ds-list-0620:2007-08-30:NTR-YA2J',
      'ds-list-0621:2007-08-30:NTR-AS7J', 'ds-list-0622:2007-08-30:NTR-A6HJ', 'ds-list-0623:2007-08-30:NTR-YTMJ', 'ds-list-0624:2007-08-30:NTR-YPQJ', 'ds-list-0626:2007-08-30:NTR-YWPJ', 'ds-list-0628:2007-09-06:NTR-AXIJ',
      'ds-list-0629:2007-09-06:NTR-A6ZJ', 'ds-list-0631:2007-09-13:NTR-YFTJ', 'ds-list-0632:2007-09-13:NTR-YFYJ', 'ds-list-0633:2007-09-13:NTR-A6EJ', 'ds-list-0634:2007-09-13:NTR-YTOJ', 'ds-list-0635:2007-09-13:NTR-YHOJ',
      'ds-list-0636:2007-09-13:NTR-YB8J', 'ds-list-0639:2007-09-20:NTR-AEMJ', 'ds-list-0640:2007-09-20:NTR-YGPJ', 'ds-list-0641:2007-09-20:NTR-YH4J', 'ds-list-0642:2007-09-20:NTR-YKYJ', 'ds-list-0643:2007-09-20:NTR-A3UJ',
      'ds-list-0645:2007-09-20:NTR-YOCJ', 'ds-list-0646:2007-09-20:NTR-AQUJ', 'ds-list-0647:2007-09-27:NTR-YOAJ', 'ds-list-0648:2007-09-27:NTR-AEUJ', 'ds-list-0649:2007-09-27:NTR-YK2J', 'ds-list-0651:2007-09-27:NTR-YT3J',
      'ds-list-0652:2007-09-27:NTR-A8ZJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/26', '슈팅', array[
      'ds-list-0601:2007-08-09:NTR-A6XJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/25', '시뮬레이션', array[
      'ds-list-0612:2007-08-23:NTR-AERJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/25', '커뮤니케이션', array[
      'ds-list-0625:2007-08-30:NTR-AQ9J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/25', '어드벤처', array[
      'ds-list-0638:2007-09-20:NTR-YUNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/24', null, array[
      'ds-list-0653:2007-09-27:NTR-YPIJ', 'ds-list-0654:2007-09-27:NTR-A6GJ', 'ds-list-0655:2007-10-04:NTR-YASJ', 'ds-list-0660:2007-10-04:NTR-YCBJ', 'ds-list-0661:2007-10-04:NTR-YKUJ', 'ds-list-0662:2007-10-10:NTR-AIOJ',
      'ds-list-0663:2007-10-11:NTR-YYSJ', 'ds-list-0664:2007-10-11:NTR-YY3J', 'ds-list-0665:2007-10-11:NTR-AEZJ', 'ds-list-0666:2007-10-11:NTR-YAEJ', 'ds-list-0667:2007-10-11:NTR-YNHJ', 'ds-list-0668:2007-10-11:NTR-ARQJ',
      'ds-list-0669:2007-10-11:NTR-YNMJ', 'ds-list-0670:2007-10-11:NTR-YF6J', 'ds-list-0671:2007-10-18:NTR-YBNJ', 'ds-list-0672:2007-10-18:NTR-AUWJ', 'ds-list-0673:2007-10-18:NTR-YNZJ', 'ds-list-0674:2007-10-18:NTR-YUVJ',
      'ds-list-0675:2007-10-18:NTR-YPBJ', 'ds-list-0676:2007-10-18:NTR-YDOJ', 'ds-list-0677:2007-10-18:NTR-A3YJ', 'ds-list-0678:2007-10-25:NTR-YN9J', 'ds-list-0679:2007-10-25:NTR-YLLJ', 'ds-list-0680:2007-10-25:NTR-AEVJ',
      'ds-list-0681:2007-10-25:NTR-YESJ', 'ds-list-0682:2007-10-25:NTR-YCWJ', 'ds-list-0683:2007-10-25:NTR-AR8J', 'ds-list-0684:2007-10-25:NTR-YFSJ', 'ds-list-0685:2007-10-25:NTR-YV2J', 'ds-list-0687:2007-10-25:NTR-A6OJ',
      'ds-list-0688:2007-10-25:NTR-YS4J', 'ds-list-0689:2007-10-25:NTR-YLDJ', 'ds-list-0690:2007-10-25:NTR-YVYJ', 'ds-list-0691:2007-10-25:NTR-YGRJ', 'ds-list-0693:2007-10-25:NTR-YKMJ', 'ds-list-0694:2007-10-25:NTR-YMEJ',
      'ds-list-0695:2007-10-25:NTR-YW8J', 'ds-list-0697:2007-11-01:NTR-A3FJ', 'ds-list-0698:2007-11-01:NTR-AGOJ', 'ds-list-0700:2007-11-08:NTR-YKEJ', 'ds-list-0701:2007-11-08:NTR-YOSJ', 'ds-list-0702:2007-11-15:NTR-YKCJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/24', '액션', array[
      'ds-list-0686:2007-10-25:NTR-YZSJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/24', '파티 게임', array[
      'ds-list-0699:2007-11-08:NTR-A8TJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/23', null, array[
      'ds-list-0703:2007-11-15:NTR-YCQJ', 'ds-list-0704:2007-11-15:NTR-YCXJ', 'ds-list-0705:2007-11-15:NTR-YPEJ', 'ds-list-0706:2007-11-15:NTR-AXJJ', 'ds-list-0707:2007-11-15:NTR-YLPJ', 'ds-list-0708:2007-11-15:NTR-YFAJ',
      'ds-list-0710:2007-11-22:NTR-YUQJ', 'ds-list-0711:2007-11-22:NTR-A6KJ', 'ds-list-0713:2007-11-22:NTR-YJNJ', 'ds-list-0714:2007-11-22:NTR-YB6J', 'ds-list-0715:2007-11-22:NTR-YIVJ', 'ds-list-0716:2007-11-22:NTR-YJ3J',
      'ds-list-0717:2007-11-22:NTR-YOKJ', 'ds-list-0718:2007-11-22:NTR-YV6J', 'ds-list-0719:2007-11-22:NTR-YV7J', 'ds-list-0720:2007-11-22:NTR-YV8J', 'ds-list-0721:2007-11-22:NTR-YV9J', 'ds-list-0722:2007-11-22:NTR-A5PJ',
      'ds-list-0723:2007-11-22:NTR-YK7J', 'ds-list-0724:2007-11-22:NTR-YRVJ', 'ds-list-0725:2007-11-22:NTR-YRWJ', 'ds-list-0727:2007-11-29:NTR-YQ5J', 'ds-list-0728:2007-11-29:NTR-YKVJ', 'ds-list-0729:2007-11-29:NTR-YC8J',
      'ds-list-0730:2007-11-29:NTR-YIZJ', 'ds-list-0732:2007-11-29:NTR-YLIJ', 'ds-list-0733:2007-11-29:NTR-AQWJ', 'ds-list-0734:2007-11-29:NTR-YZ4J', 'ds-list-0736:2007-11-29:NTR-YKBJ', 'ds-list-0737:2007-11-29:NTR-YMJJ',
      'ds-list-0738:2007-11-29:NTR-YFKJ', 'ds-list-0739:2007-11-29:NTR-YSVJ', 'ds-list-0740:2007-11-29:NTR-YG8J', 'ds-list-0741:2007-11-29:NTR-YLTJ', 'ds-list-0742:2007-11-29:NTR-YGUJ', 'ds-list-0743:2007-11-29:NTR-YIQJ',
      'ds-list-0744:2007-12-06:NTR-YAAJ', 'ds-list-0745:2007-12-06:NTR-YGMJ', 'ds-list-0746:2007-12-06:NTR-YKIJ', 'ds-list-0747:2007-12-06:NTR-YU2J', 'ds-list-0748:2007-12-06:NTR-AVRJ', 'ds-list-0750:2007-12-06:NTR-YUDJ',
      'ds-list-0751:2007-12-06:NTR-YNBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/23', '퍼즐', array[
      'ds-list-0735:2007-11-29:NTR-YZIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/23', 'RPG', array[
      'ds-list-0749:2007-12-06:NTR-AYTJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/22', null, array[
      'ds-list-0752:2007-12-06:NTR-YHTJ', 'ds-list-0753:2007-12-06:NTR-YPJJ', 'ds-list-0754:2007-12-06:NTR-AQIJ', 'ds-list-0756:2007-12-06:NTR-YKZJ', 'ds-list-0757:2007-12-06:NTR-YEIJ', 'ds-list-0758:2007-12-13:NTR-YOFJ',
      'ds-list-0759:2007-12-13:NTR-YKQJ', 'ds-list-0760:2007-12-13:NTR-YQPJ', 'ds-list-0768:2007-12-20:NTR-YCHJ', 'ds-list-0769:2007-12-20:NTR-YO3J', 'ds-list-0770:2007-12-20:NTR-YO6J', 'ds-list-0771:2007-12-20:NTR-YOHJ',
      'ds-list-0772:2007-12-20:NTR-YL3J', 'ds-list-0773:2007-12-20:NTR-YR3J', 'ds-list-0774:2007-12-20:NTR-YZQJ', 'ds-list-0776:2007-12-20:NTR-YZBJ', 'ds-list-0777:2007-12-20:NTR-YL4J', 'ds-list-0778:2007-12-20:NTR-YQZJ',
      'ds-list-0780:2007-12-20:NTR-YZ2J', 'ds-list-0781:2007-12-20:NTR-YKJJ', 'ds-list-0782:2007-12-20:NTR-YDCJ', 'ds-list-0783:2007-12-20:NTR-ADUJ', 'ds-list-0784:2007-12-20:NTR-YR7J', 'ds-list-0786:2007-12-20:NTR-YHEJ',
      'ds-list-0788:2007-12-20:NTR-YPKJ', 'ds-list-0791:2007-12-27:NTR-YAYJ', 'ds-list-0792:2008-01-03:NTR-A6NJ', 'ds-list-0793:2008-01-10:NTR-YTXJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/22', '퍼즐 액션', array[
      'ds-list-0755:2007-12-06:NTR-YDDJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/22', '스포츠', array[
      'ds-list-0775:2007-12-20:NTR-YZPJ', 'ds-list-0794:2008-01-17:NTR-AY9J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/22', '퍼즐', array[
      'ds-list-0779:2007-12-20:NTR-YNQJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/22', '보드게임', array[
      'ds-list-0789:2007-12-27:NTR-YJ4J', 'ds-list-0790:2007-12-27:NTR-YJHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/21', null, array[
      'ds-list-0797:2008-01-24:NTR-YKKJ', 'ds-list-0798:2008-01-24:NTR-YS2J', 'ds-list-0799:2008-01-24:NTR-YHPJ', 'ds-list-0800:2008-01-24:NTR-AWVJ', 'ds-list-0801:2008-01-24:NTR-YPSJ', 'ds-list-0802:2008-01-24:NTR-YK9J',
      'ds-list-0803:2008-01-24:NTR-YEXJ', 'ds-list-0804:2008-01-31:NTR-YUUJ', 'ds-list-0805:2008-01-31:NTR-YUMJ', 'ds-list-0807:2008-01-31:NTR-YZZJ', 'ds-list-0823:2008-01-31:NTR-YHGJ', 'ds-list-0824:2008-01-31:NTR-YMSJ',
      'ds-list-0825:2008-01-31:NTR-ARWJ', 'ds-list-0826:2008-01-31:NTR-YLSJ', 'ds-list-0828:2008-02-07:NTR-YULJ', 'ds-list-0829:2008-02-14:NTR-YLVJ', 'ds-list-0830:2008-02-14:NTR-YQHJ', 'ds-list-0832:2008-02-14:NTR-YRHJ',
      'ds-list-0833:2008-02-14:NTR-YRYJ', 'ds-list-0834:2008-02-14:NTR-YDIJ', 'ds-list-0835:2008-02-14:NTR-YF2J', 'ds-list-0836:2008-02-14:NTR-YNRJ', 'ds-list-0837:2008-02-14:NTR-YH9J', 'ds-list-0838:2008-02-14:NTR-YH7J',
      'ds-list-0839:2008-02-14:NTR-YKXJ', 'ds-list-0840:2008-02-21:NTR-YVHJ', 'ds-list-0841:2008-02-21:NTR-YINJ', 'ds-list-0843:2008-02-21:NTR-YIKJ', 'ds-list-0844:2008-02-21:NTR-YVGJ', 'ds-list-0845:2008-02-21:NTR-YB3J',
      'ds-list-0846:2008-02-21:NTR-YPOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/21', '액션', array[
      'ds-list-0806:2008-01-31:NTR-YZAJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/20', null, array[
      'ds-list-0848:2008-02-28:NTR-YOQJ', 'ds-list-0849:2008-02-28:NTR-YL6J', 'ds-list-0850:2008-02-28:NTR-YVBJ', 'ds-list-0851:2008-02-28:NTR-YTKJ', 'ds-list-0852:2008-02-28:NTR-YDKJ', 'ds-list-0854:2008-03-06:NTR-YE3J',
      'ds-list-0855:2008-03-06:NTR-YD8J', 'ds-list-0856:2008-03-06:NTR-YHNJ', 'ds-list-0857:2008-03-13:NTR-AVMJ', 'ds-list-0858:2008-03-13:NTR-YEBJ', 'ds-list-0860:2008-03-13:NTR-YHAJ', 'ds-list-0862:2008-03-13:NTR-YCTJ',
      'ds-list-0863:2008-03-13:NTR-CBOJ', 'ds-list-0864:2008-03-13:NTR-YY5J', 'ds-list-0866:2008-03-13:NTR-YZ8J', 'ds-list-0867:2008-03-13:NTR-YBFJ', 'ds-list-0868:2008-03-13:NTR-YECJ', 'ds-list-0869:2008-03-13:NTR-YYYJ',
      'ds-list-0870:2008-03-14:NTR-YHBJ', 'ds-list-0871:2008-03-14:NTR-YHQJ', 'ds-list-0872:2008-03-19:NTR-YK4J', 'ds-list-0873:2008-03-19:NTR-YC2J', 'ds-list-0874:2008-03-19:NTR-YZTJ', 'ds-list-0876:2008-03-19:NTR-YHLJ',
      'ds-list-0878:2008-03-19:NTR-YS9J', 'ds-list-0879:2008-03-19:NTR-AY6J', 'ds-list-0881:2008-03-20:NTR-AYDJ', 'ds-list-0882:2008-03-20:NTR-AYEJ', 'ds-list-0883:2008-03-20:NTR-YRCJ', 'ds-list-0884:2008-03-20:NTR-YQ2J',
      'ds-list-0885:2008-03-20:NTR-YNGJ', 'ds-list-0886:2008-03-20:NTR-YDUJ', 'ds-list-0890:2008-03-27:NTR-YREJ', 'ds-list-0891:2008-03-27:NTR-YG7J', 'ds-list-0892:2008-03-27:NTR-YYGJ', 'ds-list-0893:2008-03-27:NTR-YAQJ',
      'ds-list-0894:2008-03-27:NTR-YZGJ', 'ds-list-0895:2008-03-27:NTR-YJRJ', 'ds-list-0896:2008-03-27:NTR-YVZJ', 'ds-list-0897:2008-03-27:NTR-YVWJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/20', '액션', array[
      'ds-list-0859:2008-03-13:NTR-YLKJ', 'ds-list-0875:2008-03-19:NTR-AQ3J', 'ds-list-0877:2008-03-19:NTR-YD5J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/20', '퍼즐', array[
      'ds-list-0865:2008-03-13:NTR-YZCJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/20', '액션 어드벤처', array[
      'ds-list-0880:2008-03-20:NTR-YP2J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/20', '어드벤처', array[
      'ds-list-0888:2008-03-20:NTR-YVLJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/19', null, array[
      'ds-list-0889:2008-03-27:NTR-A3IJ', 'ds-list-0898:2008-03-27:NTR-YQYJ', 'ds-list-0899:2008-03-27:NTR-AVFJ', 'ds-list-0900:2008-03-27:NTR-A5AJ', 'ds-list-0901:2008-04-03:NTR-YJZJ', 'ds-list-0902:2008-04-03:NTR-YC4J',
      'ds-list-0904:2008-04-03:NTR-YO7J', 'ds-list-0906:2008-04-03:NTR-YC7J', 'ds-list-0908:2008-04-10:NTR-YGYJ', 'ds-list-0910:2008-04-17:NTR-YU4J', 'ds-list-0913:2008-04-24:NTR-YX9J', 'ds-list-0914:2008-04-24:NTR-YXWJ',
      'ds-list-0915:2008-04-24:NTR-YX7J', 'ds-list-0916:2008-04-24:NTR-YHMJ', 'ds-list-0917:2008-04-24:NTR-YURJ', 'ds-list-0918:2008-04-24:NTR-CQTJ', 'ds-list-0919:2008-04-24:NTR-YSMJ', 'ds-list-0920:2008-04-24:NTR-YJJJ',
      'ds-list-0921:2008-04-24:NTR-CUKJ', 'ds-list-0922:2008-04-24:NTR-YVOJ', 'ds-list-0923:2008-04-24:NTR-CONJ', 'ds-list-0924:2008-04-24:NTR-COTJ', 'ds-list-0925:2008-04-24:NTR-CNRJ', 'ds-list-0926:2008-04-24:NTR-CNKJ',
      'ds-list-0927:2008-04-24:NTR-CHZJ', 'ds-list-0928:2008-04-24:NTR-CH2J', 'ds-list-0929:2008-04-24:NTR-CH3J', 'ds-list-0932:2008-04-24:NTR-YWVJ', 'ds-list-0933:2008-04-24:NTR-YUAJ', 'ds-list-0934:2008-04-24:NTR-AYCJ',
      'ds-list-0935:2008-04-24:NTR-YL7J', 'ds-list-0936:2008-04-24:NTR-ARUJ', 'ds-list-0939:2008-05-01:NTR-APEJ', 'ds-list-0942:2008-05-01:NTR-YGBJ', 'ds-list-0943:2008-05-15:NTR-YVVJ', 'ds-list-0944:2008-05-15:NTR-YWEJ',
      'ds-list-0945:2008-05-15:NTR-YJ7J', 'ds-list-0947:2008-05-15:NTR-YD7J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/19', 'RPG', array[
      'ds-list-0911:2008-04-17:NTR-YKHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/18', 'RPG', array[
      'ds-list-0948:2008-05-22:NTR-YEKJ', 'ds-list-0966:2008-05-29:NTR-CFRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/18', null, array[
      'ds-list-0949:2008-05-22:NTR-YY4J', 'ds-list-0950:2008-05-22:NTR-YEAJ', 'ds-list-0951:2008-05-22:NTR-COEJ', 'ds-list-0956:2008-05-22:NTR-YILJ', 'ds-list-0957:2008-05-22:NTR-YQ8J', 'ds-list-0958:2008-05-29:NTR-YZ9J',
      'ds-list-0959:2008-05-29:NTR-YSUJ', 'ds-list-0961:2008-05-29:NTR-YZNJ', 'ds-list-0962:2008-05-29:NTR-YEMJ', 'ds-list-0963:2008-05-29:NTR-YMHJ', 'ds-list-0964:2008-05-29:NTR-YQMJ', 'ds-list-0967:2008-05-29:NTR-YH3J',
      'ds-list-0968:2008-06-05:NTR-YUGJ', 'ds-list-0970:2008-06-05:NTR-YYAJ', 'ds-list-0972:2008-06-12:NTR-CN6J', 'ds-list-0973:2008-06-12:NTR-CEGJ', 'ds-list-0974:2008-06-12:NTR-YUFJ', 'ds-list-0975:2008-06-12:NTR-YFMJ',
      'ds-list-0977:2008-06-12:NTR-CT2J', 'ds-list-0978:2008-06-19:NTR-YW4J', 'ds-list-0979:2008-06-19:NTR-YROJ', 'ds-list-0980:2008-06-19:NTR-CB2J', 'ds-list-0982:2008-06-19:NTR-CDKJ', 'ds-list-0983:2008-06-19:NTR-CDHJ',
      'ds-list-0984:2008-06-19:NTR-YWWJ', 'ds-list-0986:2008-06-26:NTR-CHGJ', 'ds-list-0988:2008-06-26:NTR-YU5J', 'ds-list-0990:2008-06-26:NTR-YZWJ', 'ds-list-0992:2008-06-26:NTR-AUMJ', 'ds-list-0994:2008-06-26:NTR-YOMJ',
      'ds-list-0995:2008-06-26:NTR-CTWJ', 'ds-list-0996:2008-06-26:NTR-AL3J', 'ds-list-0998:2008-06-26:NTR-YUJJ', 'ds-list-0999:2008-06-26:NTR-YNVJ', 'ds-list-1000:2008-06-26:NTR-YDTJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/18', '액션 RPG', array[
      'ds-list-0955:2008-05-22:NTR-YQNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/18', '시뮬레이션', array[
      'ds-list-0969:2008-06-05:NTR-YQ4J', 'ds-list-0997:2008-06-26:NTR-YHJJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/18', '커뮤니케이션', array[
      'ds-list-0981:2008-06-19:NTR-AUFJ', 'ds-list-0991:2008-06-26:NTR-AXVJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/17', null, array[
      'ds-list-0985:2008-06-26:NTR-AXBJ', 'ds-list-0989:2008-06-26:NTR-CDGJ', 'ds-list-0993:2008-06-26:NTR-YO9J', 'ds-list-1001:2008-07-03:NTR-YFQJ', 'ds-list-1002:2008-07-03:NTR-YU3J', 'ds-list-1003:2008-07-03:NTR-YY8J',
      'ds-list-1004:2008-07-10:NTR-CD9J', 'ds-list-1005:2008-07-10:NTR-CN3J', 'ds-list-1007:2008-07-10:NTR-CP2J', 'ds-list-1008:2008-07-10:NTR-YZVJ', 'ds-list-1009:2008-07-10:NTR-YZUJ', 'ds-list-1011:2008-07-10:NTR-YSSJ',
      'ds-list-1012:2008-07-10:NTR-CNSJ', 'ds-list-1013:2008-07-10:NTR-CHDJ', 'ds-list-1014:2008-07-10:NTR-YP4J', 'ds-list-1015:2008-07-10:NTR-CYGJ', 'ds-list-1016:2008-07-17:NTR-YGVJ', 'ds-list-1017:2008-07-17:NTR-CQDJ',
      'ds-list-1018:2008-07-17:NTR-YZDJ', 'ds-list-1019:2008-07-17:NTR-YV5J', 'ds-list-1020:2008-07-17:NTR-CHPJ', 'ds-list-1021:2008-07-17:NTR-YM7J', 'ds-list-1023:2008-07-24:NTR-CNOJ', 'ds-list-1024:2008-07-24:NTR-YKFJ',
      'ds-list-1025:2008-07-24:NTR-YJ9J', 'ds-list-1026:2008-07-24:NTR-CTSJ', 'ds-list-1027:2008-07-24:NTR-CKRJ', 'ds-list-1028:2008-07-24:NTR-CWGJ', 'ds-list-1029:2008-07-24:NTR-CKMJ', 'ds-list-1030:2008-07-24:NTR-YYRJ',
      'ds-list-1031:2008-07-24:NTR-CYWJ', 'ds-list-1032:2008-07-24:NTR-YOLJ', 'ds-list-1033:2008-07-24:NTR-YFJJ', 'ds-list-1035:2008-07-24:NTR-CMYJ', 'ds-list-1036:2008-07-24:NTR-YE6J', 'ds-list-1037:2008-07-31:NTR-YUIJ',
      'ds-list-1038:2008-07-31:NTR-CGXJ', 'ds-list-1039:2008-07-31:NTR-YBRJ', 'ds-list-1040:2008-07-31:NTR-YP9J', 'ds-list-1044:2008-07-31:NTR-YYJJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/17', '스포츠', array[
      'ds-list-1034:2008-07-24:NTR-AFEJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/16', null, array[
      'ds-list-1046:2008-07-31:NTR-CN2J', 'ds-list-1048:2008-07-31:NTR-CZ5J', 'ds-list-1049:2008-07-31:NTR-CZ3J', 'ds-list-1050:2008-07-31:NTR-CMMJ', 'ds-list-1052:2008-07-31:NTR-YM3J', 'ds-list-1053:2008-07-31:NTR-CWMJ',
      'ds-list-1054:2008-07-31:NTR-CQUJ', 'ds-list-1055:2008-07-31:NTR-YLZJ', 'ds-list-1056:2008-07-31:NTR-CRMJ', 'ds-list-1057:2008-08-07:NTR-CGKJ', 'ds-list-1058:2008-08-07:NTR-YYKJ', 'ds-list-1060:2008-08-07:NTR-YSKJ',
      'ds-list-1061:2008-08-07:NTR-CNTJ', 'ds-list-1062:2008-08-07:NTR-YW3J', 'ds-list-1063:2008-08-07:NTR-YFEJ', 'ds-list-1064:2008-08-07:NTR-CM6J', 'ds-list-1065:2008-08-07:NTR-CNLJ', 'ds-list-1066:2008-08-07:NTR-CFMJ',
      'ds-list-1067:2008-08-07:NTR-CQHJ', 'ds-list-1068:2008-08-07:NTR-CWVJ', 'ds-list-1071:2008-08-21:NTR-YYMJ', 'ds-list-1072:2008-08-21:NTR-CHUJ', 'ds-list-1073:2008-08-22:NTR-YEEJ', 'ds-list-1080:2008-08-28:NTR-CX3J',
      'ds-list-1081:2008-08-28:NTR-CJDJ', 'ds-list-1082:2008-08-28:NTR-COIJ', 'ds-list-1083:2008-08-28:NTR-YZJJ', 'ds-list-1086:2008-08-28:NTR-CNUJ', 'ds-list-1087:2008-08-28:NTR-CHTJ', 'ds-list-1088:2008-08-28:NTR-CURJ',
      'ds-list-1089:2008-09-04:NTR-CZKJ', 'ds-list-1091:2008-09-04:NTR-YYBJ', 'ds-list-1092:2008-09-04:NTR-YMVJ', 'ds-list-1093:2008-09-11:NTR-YM8J', 'ds-list-1094:2008-09-11:NTR-YSPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/16', '커뮤니케이션', array[
      'ds-list-1047:2008-07-31:NTR-YU6J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/16', '스포츠', array[
      'ds-list-1051:2008-07-31:NTR-AMKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/16', '어드벤처', array[
      'ds-list-1059:2008-08-07:NTR-CD2J', 'ds-list-1069:2008-08-21:NTR-CUWJ', 'ds-list-1085:2008-08-28:NTR-YRXJ', 'ds-list-1090:2008-09-04:NTR-CSHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/16', '시뮬레이션 RPG', array[
      'ds-list-1084:2008-08-28:NTR-YYQJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/15', null, array[
      'ds-list-1095:2008-09-11:NTR-YJAJ', 'ds-list-1096:2008-09-11:NTR-CMAJ', 'ds-list-1097:2008-09-12:NTR-YZKJ', 'ds-list-1099:2008-09-18:NTR-AL4J', 'ds-list-1100:2008-09-18:NTR-YOXJ', 'ds-list-1102:2008-09-18:NTR-YJUJ',
      'ds-list-1103:2008-09-18:NTR-CILJ', 'ds-list-1104:2008-09-25:NTR-CUUJ', 'ds-list-1105:2008-09-25:NTR-A2OJ', 'ds-list-1106:2008-09-25:NTR-CAIJ', 'ds-list-1107:2008-09-25:NTR-YGHJ', 'ds-list-1108:2008-09-25:NTR-CKUJ',
      'ds-list-1109:2008-09-25:NTR-YZLJ', 'ds-list-1110:2008-09-25:NTR-CR9J', 'ds-list-1111:2008-09-25:NTR-CKNJ', 'ds-list-1112:2008-09-25:NTR-CP4J', 'ds-list-1113:2008-09-25:NTR-YUPJ', 'ds-list-1115:2008-10-01:NTR-CO4J',
      'ds-list-1116:2008-10-02:NTR-CUMJ', 'ds-list-1117:2008-10-02:NTR-CC4J', 'ds-list-1118:2008-10-09:NTR-CWKJ', 'ds-list-1121:2008-10-09:NTR-CTKJ', 'ds-list-1123:2008-10-09:NTR-CN5J', 'ds-list-1125:2008-10-16:NTR-YKRJ',
      'ds-list-1126:2008-10-16:NTR-YIXJ', 'ds-list-1127:2008-10-16:NTR-CY2J', 'ds-list-1130:2008-10-23:NTR-AQXJ', 'ds-list-1131:2008-10-23:NTR-YKDJ', 'ds-list-1132:2008-10-23:NTR-CI8J', 'ds-list-1133:2008-10-23:NTR-CJHJ',
      'ds-list-1134:2008-10-23:NTR-CSEJ', 'ds-list-1135:2008-10-23:NTR-YL5J', 'ds-list-1136:2008-10-23:NTR-CNEJ', 'ds-list-1138:2008-10-30:NTR-CQGJ', 'ds-list-1139:2008-10-30:NTR-CCTJ', 'ds-list-1141:2008-10-30:NTR-CYVJ',
      'ds-list-1142:2008-10-30:NTR-COKJ', 'ds-list-1143:2008-11-01:NTR-YOGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/15', 'RPG', array[
      'ds-list-1098:2008-09-13:NTR-CPUJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/15', '액션 어드벤처', array[
      'ds-list-1101:2008-09-18:NTR-CG7J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/15', '액션', array[
      'ds-list-1119:2008-10-09:NTR-YSTJ', 'ds-list-1128:2008-10-23:NTR-YR9J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/15', '어드벤처', array[
      'ds-list-1122:2008-10-09:NTR-CTMJ', 'ds-list-1129:2008-10-23:NTR-CGYJ', 'ds-list-1140:2008-10-30:NTR-YDSJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/15', '액션 RPG', array[
      'ds-list-1124:2008-10-16:NTR-YAWJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/14', null, array[
      'ds-list-1144:2008-11-01:NTR-IMWJ', 'ds-list-1146:2008-11-06:NTR-CJ6J', 'ds-list-1147:2008-11-06:NTR-YG2J', 'ds-list-1148:2008-11-06:NTR-CIPJ', 'ds-list-1149:2008-11-06:NTR-CU5J', 'ds-list-1152:2008-11-06:NTR-CPGJ',
      'ds-list-1153:2008-11-13:NTR-CLMJ', 'ds-list-1154:2008-11-13:NTR-CIKJ', 'ds-list-1156:2008-11-13:NTR-CJ5J', 'ds-list-1157:2008-11-13:NTR-C5GJ', 'ds-list-1158:2008-11-13:NTR-C6RJ', 'ds-list-1160:2008-11-13:NTR-CU2J',
      'ds-list-1161:2008-11-13:NTR-YWFJ', 'ds-list-1163:2008-11-13:NTR-CRRJ', 'ds-list-1164:2008-11-13:NTR-CRBJ', 'ds-list-1167:2008-11-20:NTR-CSKJ', 'ds-list-1168:2008-11-20:NTR-C6HJ', 'ds-list-1169:2008-11-27:NTR-YHHJ',
      'ds-list-1170:2008-11-27:NTR-CJEJ', 'ds-list-1171:2008-11-27:NTR-COVJ', 'ds-list-1173:2008-11-27:NTR-CZDJ', 'ds-list-1174:2008-11-27:NTR-CG4J', 'ds-list-1175:2008-11-27:NTR-CCGJ', 'ds-list-1176:2008-11-27:NTR-CH7J',
      'ds-list-1177:2008-11-27:NTR-CIGJ', 'ds-list-1178:2008-11-27:NTR-CIBJ', 'ds-list-1179:2008-11-27:NTR-C3JJ', 'ds-list-1180:2008-12-04:NTR-CETJ', 'ds-list-1181:2008-12-04:NTR-YLHJ', 'ds-list-1184:2008-12-04:NTR-CR2J',
      'ds-list-1185:2008-12-04:NTR-CMEJ', 'ds-list-1187:2008-12-04:NTR-CE4J', 'ds-list-1188:2008-12-04:NTR-C2PJ', 'ds-list-1189:2008-12-04:NTR-YDWJ', 'ds-list-1190:2008-12-04:NTR-CHJJ', 'ds-list-1192:2008-12-04:NTR-C2LJ',
      'ds-list-1193:2008-12-04:NTR-CVZJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/14', 'RPG', array[
      'ds-list-1145:2008-11-01:NTR-YVPJ', 'ds-list-1150:2008-11-06:NTR-CJKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/14', '액션', array[
      'ds-list-1151:2008-11-06:NTR-YKWJ', 'ds-list-1183:2008-12-04:NTR-YBAJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/14', '퍼즐', array[
      'ds-list-1155:2008-11-13:NTR-CTOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/14', '커뮤니케이션', array[
      'ds-list-1159:2008-11-13:NTR-YNNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/13', null, array[
      'ds-list-1194:2008-12-04:NTR-CK5J', 'ds-list-1195:2008-12-04:NTR-CAZJ', 'ds-list-1196:2008-12-04:NTR-CFEJ', 'ds-list-1197:2008-12-04:NTR-CNVJ', 'ds-list-1198:2008-12-11:NTR-YWLJ', 'ds-list-1200:2008-12-11:NTR-CGRJ',
      'ds-list-1201:2008-12-11:NTR-YV4J', 'ds-list-1202:2008-12-11:NTR-C5YJ', 'ds-list-1203:2008-12-11:NTR-CVEJ', 'ds-list-1204:2008-12-11:NTR-CQ9J', 'ds-list-1205:2008-12-11:NTR-C3EJ', 'ds-list-1206:2008-12-18:NTR-CE6J',
      'ds-list-1207:2008-12-18:NTR-C2WJ', 'ds-list-1208:2008-12-18:NTR-YG4J', 'ds-list-1210:2008-12-18:NTR-CTHJ', 'ds-list-1212:2008-12-18:NTR-CTGJ', 'ds-list-1213:2008-12-18:NTR-YT6J', 'ds-list-1214:2008-12-18:NTR-C4CJ',
      'ds-list-1215:2008-12-18:NTR-CXIJ', 'ds-list-1217:2008-12-18:NTR-CB9J', 'ds-list-1219:2008-12-18:NTR-YRBJ', 'ds-list-1222:2008-12-20:NTR-C6KJ', 'ds-list-1223:2008-12-25:NTR-CIAJ', 'ds-list-1224:2008-12-25:NTR-CZWJ',
      'ds-list-1225:2008-12-25:NTR-C3CJ', 'ds-list-1226:2008-12-25:NTR-CQIJ', 'ds-list-1227:2008-12-25:NTR-CEKJ', 'ds-list-1228:2008-12-25:NTR-C4WJ', 'ds-list-1229:2008-12-25:NTR-C24J', 'ds-list-1230:2008-12-25:NTR-YMAJ',
      'ds-list-1233:2008-12-30:NTR-CJ8J', 'ds-list-1234:2009-01-15:NTR-C5JJ', 'ds-list-1235:2009-01-15:NTR-YNUJ', 'ds-list-1236:2009-01-15:NTR-CK4J', 'ds-list-1238:2009-01-22:NTR-CKYJ', 'ds-list-1239:2009-01-22:NTR-CTTJ',
      'ds-list-1240:2009-01-22:NTR-CTJJ', 'ds-list-1241:2009-01-22:NTR-YWZJ', 'ds-list-1242:2009-01-22:NTR-CT8J', 'ds-list-1243:2009-01-22:NTR-C33J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/13', '액션 어드벤처', array[
      'ds-list-1199:2008-12-11:NTR-YERJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/13', '보드게임', array[
      'ds-list-1218:2008-12-18:NTR-CMOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/13', '액션', array[
      'ds-list-1220:2008-12-18:NTR-YJBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/13', '시뮬레이션 RPG', array[
      'ds-list-1237:2009-01-15:NTR-CVIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/11', null, array[
      'ds-list-1291:2009-03-19:NTR-C4AJ', 'ds-list-1296:2009-03-19:NTR-C4TJ', 'ds-list-1297:2009-03-19:NTR-C59J', 'ds-list-1298:2009-03-19:NTR-CG3J', 'ds-list-1299:2009-03-19:NTR-CL4J', 'ds-list-1301:2009-03-19:NTR-CNCJ',
      'ds-list-1302:2009-03-19:NTR-C45J', 'ds-list-1303:2009-03-19:NTR-CX9J', 'ds-list-1305:2009-03-26:NTR-BIDJ', 'ds-list-1306:2009-03-26:NTR-CINJ', 'ds-list-1307:2009-03-26:NTR-COWJ', 'ds-list-1308:2009-03-26:NTR-CEZJ',
      'ds-list-1310:2009-03-26:NTR-C2XJ', 'ds-list-1313:2009-03-26:NTR-C3UJ', 'ds-list-1314:2009-03-26:NTR-C4FJ', 'ds-list-1315:2009-03-26:NTR-CX8J', 'ds-list-1316:2009-03-26:NTR-CR6J', 'ds-list-1317:2009-03-26:NTR-CEAJ',
      'ds-list-1318:2009-03-26:NTR-UEIJ', 'ds-list-1319:2009-03-26:NTR-CVBJ', 'ds-list-1320:2009-03-26:NTR-CY8J', 'ds-list-1321:2009-04-02:NTR-CDFJ', 'ds-list-1322:2009-04-02:NTR-CI6J', 'ds-list-1323:2009-04-02:NTR-CPTJ',
      'ds-list-1324:2009-04-02:NTR-C29J', 'ds-list-1325:2009-04-09:NTR-CUNJ', 'ds-list-1326:2009-04-09:NTR-CHVJ', 'ds-list-1327:2009-04-09:NTR-CNQJ', 'ds-list-1328:2009-04-09:NTR-CQNJ', 'ds-list-1330:2009-04-09:NTR-BR8J',
      'ds-list-1331:2009-04-16:NTR-C22J', 'ds-list-1333:2009-04-18:NTR-C2SJ', 'ds-list-1334:2009-04-23:NTR-CMZJ', 'ds-list-1335:2009-04-23:NTR-BARJ', 'ds-list-1336:2009-04-23:NTR-CJUJ', 'ds-list-1337:2009-04-23:NTR-C6XJ',
      'ds-list-1338:2009-04-23:NTR-CT3J', 'ds-list-1339:2009-04-23:NTR-CK8J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/11', '시뮬레이션 RPG', array[
      'ds-list-1304:2009-03-20:NTR-YSDJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/10', 'RPG', array[
      'ds-list-1342:2009-04-29:NTR-BRPJ', 'ds-list-1356:2009-05-28:NTR-YVRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/10', null, array[
      'ds-list-1343:2009-04-29:NTR-BR3J', 'ds-list-1344:2009-04-29:NTR-UORJ', 'ds-list-1345:2009-04-30:NTR-BJPJ', 'ds-list-1346:2009-04-30:NTR-BTTJ', 'ds-list-1347:2009-04-30:NTR-CVUJ', 'ds-list-1348:2009-05-14:NTR-C4BJ',
      'ds-list-1349:2009-05-21:NTR-CVJJ', 'ds-list-1350:2009-05-21:NTR-CZSJ', 'ds-list-1352:2009-05-21:NTR-CV5J', 'ds-list-1353:2009-05-21:NTR-B89J', 'ds-list-1354:2009-05-21:NTR-CBEJ', 'ds-list-1358:2009-05-28:NTR-C32J',
      'ds-list-1360:2009-05-28:NTR-C44J', 'ds-list-1361:2009-05-28:NTR-CT6J', 'ds-list-1362:2009-05-28:NTR-CHBJ', 'ds-list-1363:2009-05-28:NTR-C63J', 'ds-list-1364:2009-05-28:NTR-CHIJ', 'ds-list-1366:2009-06-04:NTR-CHAJ',
      'ds-list-1368:2009-06-04:NTR-CFNJ', 'ds-list-1369:2009-06-11:NTR-CEHJ', 'ds-list-1370:2009-06-11:NTR-C4IJ', 'ds-list-1371:2009-06-11:NTR-CJ7J', 'ds-list-1373:2009-06-18:NTR-C5EJ', 'ds-list-1374:2009-06-18:NTR-C55J',
      'ds-list-1378:2009-06-18:NTR-CCUJ', 'ds-list-1379:2009-06-18:NTR-C5KJ', 'ds-list-1380:2009-06-25:NTR-B72J', 'ds-list-1381:2009-06-25:NTR-B3TJ', 'ds-list-1382:2009-06-25:NTR-BF4J', 'ds-list-1384:2009-06-25:NTR-BPHJ',
      'ds-list-1385:2009-06-25:NTR-CW2J', 'ds-list-1386:2009-06-25:NTR-BRRJ', 'ds-list-1387:2009-07-02:NTR-CWCJ', 'ds-list-1388:2009-07-02:NTR-C6GJ', 'ds-list-1389:2009-07-09:NTR-C42J', 'ds-list-1390:2009-07-11:NTR-YDQJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/10', '시뮬레이션 RPG', array[
      'ds-list-1357:2009-05-28:NTR-C2EJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/10', '리듬 액션', array[
      'ds-list-1375:2009-06-18:NTR-C4DJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/10', '레이싱', array[
      'ds-list-1383:2009-06-25:NTR-CQRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/10', '액션 어드벤처', array[
      'ds-list-1391:2009-07-16:NTR-YLEJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/9', null, array[
      'ds-list-1392:2009-07-16:NTR-B53J', 'ds-list-1393:2009-07-16:NTR-CH6J', 'ds-list-1394:2009-07-23:NTR-B62J', 'ds-list-1396:2009-07-23:NTR-BNKJ', 'ds-list-1397:2009-07-23:NTR-CK9J', 'ds-list-1398:2009-07-23:NTR-B7PJ',
      'ds-list-1399:2009-07-23:NTR-CYMJ', 'ds-list-1400:2009-07-30:NTR-BQSJ', 'ds-list-1401:2009-07-30:NTR-BM2J', 'ds-list-1402:2009-07-30:NTR-B5EJ', 'ds-list-1403:2009-07-30:NTR-CN8J', 'ds-list-1404:2009-07-30:NTR-BHKJ',
      'ds-list-1405:2009-07-30:NTR-BEVJ', 'ds-list-1406:2009-07-30:NTR-BYOJ', 'ds-list-1407:2009-08-06:NTR-CW4J', 'ds-list-1410:2009-08-06:NTR-B4CJ', 'ds-list-1411:2009-08-06:NTR-CFGJ', 'ds-list-1413:2009-08-06:NTR-C2VJ',
      'ds-list-1415:2009-08-06:NTR-CYJJ', 'ds-list-1417:2009-08-06:NTR-CHLJ', 'ds-list-1418:2009-08-06:NTR-YNKJ', 'ds-list-1419:2009-08-13:NTR-BORJ', 'ds-list-1420:2009-08-13:NTR-BOHJ', 'ds-list-1421:2009-08-13:NTR-CBKJ',
      'ds-list-1422:2009-08-20:NTR-BCDJ', 'ds-list-1423:2009-08-27:NTR-C2YJ', 'ds-list-1424:2009-08-27:NTR-BTOJ', 'ds-list-1425:2009-08-27:TWL-VANJ', 'ds-list-1426:2009-08-27:NTR-B74J', 'ds-list-1427:2009-08-27:NTR-BETJ',
      'ds-list-1428:2009-09-03:NTR-A3PJ', 'ds-list-1431:2009-09-10:NTR-BALJ', 'ds-list-1432:2009-09-12:NTR-IPGJ', 'ds-list-1433:2009-09-12:NTR-IPKJ', 'ds-list-1435:2009-09-17:NTR-BOKJ', 'ds-list-1436:2009-09-17:NTR-CKDJ',
      'ds-list-1438:2009-09-17:TWL-VKGJ', 'ds-list-1440:2009-09-17:NTR-CH9J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/9', '어드벤처', array[
      'ds-list-1409:2009-08-06:NTR-BCNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/9', 'RPG', array[
      'ds-list-1412:2009-08-06:NTR-C5RJ', 'ds-list-1439:2009-09-17:NTR-CSGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/9', '퍼즐', array[
      'ds-list-1414:2009-08-06:NTR-CLOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/9', '액션', array[
      'ds-list-1416:2009-08-06:NTR-BL4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/9', '커뮤니케이션', array[
      'ds-list-1430:2009-09-03:NTR-CXTJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/8', null, array[
      'ds-list-1442:2009-10-01:NTR-BEEJ', 'ds-list-1443:2009-10-01:NTR-BEBJ', 'ds-list-1444:2009-10-01:TWL-VK5J', 'ds-list-1445:2009-10-01:NTR-C38J', 'ds-list-1446:2009-10-08:NTR-BIMJ', 'ds-list-1450:2009-10-08:NTR-YBUJ',
      'ds-list-1452:2009-10-15:NTR-BM3J', 'ds-list-1453:2009-10-15:NTR-C4PJ', 'ds-list-1455:2009-10-22:NTR-BELJ', 'ds-list-1456:2009-10-22:NTR-BMEJ', 'ds-list-1457:2009-10-22:NTR-CG8J', 'ds-list-1458:2009-10-22:NTR-BRFJ',
      'ds-list-1459:2009-10-29:NTR-CUHJ', 'ds-list-1461:2009-10-29:NTR-BGWJ', 'ds-list-1462:2009-10-29:NTR-BG2J', 'ds-list-1464:2009-10-29:NTR-BFPJ', 'ds-list-1465:2009-11-05:NTR-BOCJ', 'ds-list-1466:2009-11-05:NTR-BSAJ',
      'ds-list-1467:2009-11-05:NTR-CS7J', 'ds-list-1468:2009-11-05:NTR-BT3J', 'ds-list-1469:2009-11-05:NTR-BGVJ', 'ds-list-1470:2009-11-05:NTR-CPMJ', 'ds-list-1473:2009-11-12:NTR-B32J', 'ds-list-1474:2009-11-12:NTR-BOSJ',
      'ds-list-1475:2009-11-12:NTR-BOLJ', 'ds-list-1476:2009-11-12:NTR-B6XJ', 'ds-list-1478:2009-11-19:NTR-C2DJ', 'ds-list-1480:2009-11-19:NTR-YW6J', 'ds-list-1481:2009-11-19:TWL-DMFJ', 'ds-list-1482:2009-11-19:NTR-BWZJ',
      'ds-list-1483:2009-11-26:NTR-BO4J', 'ds-list-1484:2009-11-26:NTR-BE5J', 'ds-list-1485:2009-11-26:NTR-B3CJ', 'ds-list-1487:2009-11-26:NTR-C27J', 'ds-list-1489:2009-11-26:NTR-BC4J', 'ds-list-1490:2009-11-26:NTR-BLFJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/8', 'RPG', array[
      'ds-list-1447:2009-10-08:NTR-BMTJ', 'ds-list-1463:2009-10-29:NTR-BFXJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/8', '스포츠', array[
      'ds-list-1454:2009-10-15:NTR-YUXJ', 'ds-list-1479:2009-11-19:NTR-COLJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/8', '액션', array[
      'ds-list-1472:2009-11-05:NTR-C6WJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/8', '시뮬레이션', array[
      'ds-list-1488:2009-11-26:NTR-CSRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/7', null, array[
      'ds-list-1492:2009-12-03:NTR-CUYJ', 'ds-list-1493:2009-12-03:NTR-BKXJ', 'ds-list-1494:2009-12-03:NTR-BKHJ', 'ds-list-1495:2009-12-03:TWL-VCGJ', 'ds-list-1497:2009-12-03:NTR-BKLJ', 'ds-list-1500:2009-12-03:NTR-BQMJ',
      'ds-list-1501:2009-12-03:NTR-B4YJ', 'ds-list-1502:2009-12-03:NTR-BJMJ', 'ds-list-1503:2009-12-03:TWL-VPTJ', 'ds-list-1506:2009-12-03:NTR-BBUJ', 'ds-list-1507:2009-12-03:NTR-BYGJ', 'ds-list-1508:2009-12-03:NTR-BKMJ',
      'ds-list-1509:2009-12-10:NTR-CA5J', 'ds-list-1510:2009-12-10:NTR-BSKJ', 'ds-list-1511:2009-12-10:NTR-BQPJ', 'ds-list-1512:2009-12-10:NTR-BM7J', 'ds-list-1513:2009-12-10:NTR-BCSJ', 'ds-list-1514:2009-12-10:NTR-BCGJ',
      'ds-list-1515:2009-12-10:NTR-BBOJ', 'ds-list-1517:2009-12-17:NTR-BAPJ', 'ds-list-1518:2009-12-17:TWL-VHRJ', 'ds-list-1519:2009-12-17:NTR-B54J', 'ds-list-1520:2009-12-17:NTR-BJEJ', 'ds-list-1521:2009-12-17:NTR-BDGJ',
      'ds-list-1522:2009-12-17:NTR-BD2J', 'ds-list-1524:2009-12-17:NTR-B2PJ', 'ds-list-1525:2009-12-17:NTR-BIPJ', 'ds-list-1526:2009-12-17:NTR-C34J', 'ds-list-1527:2009-12-22:NTR-BTAJ', 'ds-list-1528:2009-12-23:NTR-BKIJ',
      'ds-list-1529:2009-12-23:TWL-VFUJ', 'ds-list-1530:2009-12-24:NTR-B8TJ', 'ds-list-1531:2009-12-24:NTR-B75J', 'ds-list-1532:2009-12-24:NTR-BPPJ', 'ds-list-1534:2010-01-14:NTR-BA4J', 'ds-list-1535:2010-01-14:NTR-BITJ',
      'ds-list-1537:2010-01-21:NTR-B5GJ', 'ds-list-1538:2010-01-28:NTR-BGRJ', 'ds-list-1539:2010-01-28:NTR-B34J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/7', 'RPG', array[
      'ds-list-1496:2009-12-03:NTR-BDNJ', 'ds-list-1541:2010-01-28:NTR-YVIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/7', '보드게임', array[
      'ds-list-1498:2009-12-03:NTR-BJ9J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/7', '퍼즐', array[
      'ds-list-1499:2009-12-03:TWL-VPGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/7', '액션', array[
      'ds-list-1533:2010-01-07:TWL-VAVJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/7', '어드벤처', array[
      'ds-list-1536:2010-01-14:NTR-YLUJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/4', null, array[
      'ds-list-1642:2010-07-15:NTR-BKSJ', 'ds-list-1643:2010-07-15:TWL-VI2J', 'ds-list-1644:2010-07-15:NTR-BBJJ', 'ds-list-1645:2010-07-22:TWL-VXHJ', 'ds-list-1646:2010-07-22:NTR-BHXJ', 'ds-list-1647:2010-07-22:NTR-BH6J',
      'ds-list-1648:2010-07-22:NTR-B5DJ', 'ds-list-1649:2010-07-29:NTR-BWYJ', 'ds-list-1650:2010-07-29:NTR-B8RJ', 'ds-list-1651:2010-07-29:NTR-BZ9J', 'ds-list-1654:2010-08-05:NTR-BJUJ', 'ds-list-1655:2010-08-05:NTR-BKAJ',
      'ds-list-1657:2010-08-05:NTR-BQFJ', 'ds-list-1658:2010-08-05:NTR-BB4J', 'ds-list-1659:2010-08-05:NTR-BG8J', 'ds-list-1660:2010-08-19:NTR-BDXJ', 'ds-list-1661:2010-08-19:NTR-BRHJ', 'ds-list-1664:2010-09-02:NTR-BRAJ',
      'ds-list-1666:2010-09-02:NTR-BIYJ', 'ds-list-1667:2010-09-02:NTR-BIKJ', 'ds-list-1669:2010-09-16:NTR-BVLJ', 'ds-list-1673:2010-09-23:NTR-BGUJ', 'ds-list-1675:2010-09-30:NTR-BUYJ', 'ds-list-1676:2010-09-30:NTR-BDEJ',
      'ds-list-1678:2010-10-07:NTR-B5KJ', 'ds-list-1679:2010-10-07:NTR-B23J', 'ds-list-1680:2010-10-14:NTR-BO2J', 'ds-list-1681:2010-10-14:TWL-VKNJ', 'ds-list-1682:2010-10-14:NTR-CVAJ', 'ds-list-1683:2010-10-14:NTR-B39J',
      'ds-list-1684:2010-10-21:NTR-B22J', 'ds-list-1685:2010-10-21:NTR-BNGJ', 'ds-list-1686:2010-10-28:NTR-BO5J', 'ds-list-1691:2010-11-04:NTR-BVIJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/4', 'RPG', array[
      'ds-list-1652:2010-07-29:NTR-BM9J', 'ds-list-1670:2010-09-18:TWL-IRBJ', 'ds-list-1671:2010-09-18:TWL-IRAJ', 'ds-list-1690:2010-11-03:NTR-BRJJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/4', '액션 어드벤처', array[
      'ds-list-1674:2010-09-30:NTR-BOOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/4', '어드벤처', array[
      'ds-list-1687:2010-10-28:NTR-BZQJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/3', null, array[
      'ds-list-1692:2010-11-11:NTR-BQ8J', 'ds-list-1693:2010-11-11:NTR-B7KJ', 'ds-list-1695:2010-11-11:NTR-B7QJ', 'ds-list-1696:2010-11-18:NTR-BRGJ', 'ds-list-1700:2010-11-25:TWL-VMMJ', 'ds-list-1702:2010-11-25:NTR-BV3J',
      'ds-list-1703:2010-11-25:TWL-V3RJ', 'ds-list-1704:2010-11-25:TWL-VPLJ', 'ds-list-1705:2010-11-25:NTR-B56J', 'ds-list-1706:2010-11-25:NTR-BQVJ', 'ds-list-1707:2010-11-25:NTR-BUKJ', 'ds-list-1709:2010-12-02:NTR-B3GJ',
      'ds-list-1710:2010-12-02:NTR-BUCJ', 'ds-list-1711:2010-12-02:NTR-BRIJ', 'ds-list-1712:2010-12-02:TWL-V2GJ', 'ds-list-1713:2010-12-02:NTR-BRZJ', 'ds-list-1714:2010-12-02:NTR-BQJJ', 'ds-list-1715:2010-12-02:NTR-BO9J',
      'ds-list-1717:2010-12-03:NTR-BZMJ', 'ds-list-1720:2010-12-09:NTR-B33J', 'ds-list-1721:2010-12-09:NTR-B5FJ', 'ds-list-1723:2010-12-15:TWL-VOSJ', 'ds-list-1724:2010-12-16:NTR-BOEJ', 'ds-list-1726:2010-12-16:NTR-B2NJ',
      'ds-list-1727:2010-12-16:NTR-B8JJ', 'ds-list-1728:2010-12-16:NTR-B8MJ', 'ds-list-1731:2011-01-20:NTR-BYVJ', 'ds-list-1732:2011-01-20:NTR-BZBJ', 'ds-list-1733:2011-01-20:NTR-B3LJ', 'ds-list-1735:2011-01-27:NTR-BSLJ',
      'ds-list-1736:2011-02-03:NTR-BXOJ', 'ds-list-1737:2011-02-03:NTR-TPSJ', 'ds-list-1738:2011-02-03:NTR-TDBJ', 'ds-list-1740:2011-02-10:NTR-TPGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/3', '커뮤니케이션', array[
      'ds-list-1694:2010-11-11:NTR-BMOJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/3', '액션', array[
      'ds-list-1697:2010-11-18:NTR-BXSJ', 'ds-list-1698:2010-11-18:NTR-B3IJ', 'ds-list-1719:2010-12-09:NTR-B4BJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/3', 'RPG', array[
      'ds-list-1699:2010-11-18:TWL-VDEJ', 'ds-list-1718:2010-12-09:NTR-B2KJ', 'ds-list-1730:2011-01-06:NTR-BZ3J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/3', '시뮬레이션 RPG', array[
      'ds-list-1701:2010-11-25:NTR-BRWJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/3', '보드게임', array[
      'ds-list-1716:2010-12-02:NTR-BWRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/', null, array[
      'ds-list-1786:2011-08-25:NTR-TPQJ', 'ds-list-1787:2011-08-25:NTR-TH3J', 'ds-list-1788:2011-09-15:NTR-BXPJ', 'ds-list-1791:2011-11-10:NTR-TGCJ', 'ds-list-1792:2011-11-17:NTR-TGKJ', 'ds-list-1796:2011-11-23:NTR-TKDJ',
      'ds-list-1797:2011-11-24:NTR-TM4J', 'ds-list-1799:2011-12-01:TWL-VP4J', 'ds-list-1805:2011-12-15:NTR-TBQJ', 'ds-list-1806:2011-12-22:NTR-TC4J', 'ds-list-1807:2012-01-26:NTR-TPPJ', 'ds-list-1811:2012-02-20:NTR-TQLJ',
      'ds-list-1815:2012-02-20:NTR-TQDJ', 'ds-list-1823:2012-02-20:NTR-TQAJ', 'ds-list-1824:2012-03-08:NTR-THTJ', 'ds-list-1829:2012-04-05:NTR-TP2J', 'ds-list-1831:2012-04-26:NTR-THRJ', 'ds-list-1832:2012-06-14:NTR-TAQJ',
      'ds-list-1836:2012-08-02:NTR-TFQJ', 'ds-list-1837:2012-08-02:NTR-TCKJ', 'ds-list-1839:2012-09-06:NTR-TAAJ', 'ds-list-1840:2012-09-27:NTR-TQ5J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/', '시뮬레이션', array[
      'ds-list-1793:2011-11-17:NTR-TMPJ', 'ds-list-1825:2012-03-17:TWL-VPYJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/', '액션 RPG', array[
      'ds-list-1794:2011-11-17:NTR-YMPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/', 'RPG', array[
      'ds-list-1802:2011-12-08:NTR-TMXJ', 'ds-list-1833:2012-06-23:TWL-IREJ', 'ds-list-1834:2012-06-23:TWL-IRDJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/', '커뮤니케이션', array[
      'ds-list-1803:2011-12-10:NTR-TB4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/DScard_new/', '액션', array[
      'ds-list-1838:2012-08-02:NTR-TRGJ'
    ])
), verified as (
  select split_part(entry,':',1) catalog_key,split_part(entry,':',2)::date release_jp,
    split_part(entry,':',3) product_code,source_url,genre
  from groups cross join lateral unnest(entries) as t(entry)
), matched as (
  select g.id game_id,v.* from public.games g join verified v using (catalog_key,release_jp)
  where g.platform_id='ds'
), patched_genres as (
  update public.games g set genre=m.genre,
    source_urls=array(select distinct url from unnest(coalesce(g.source_urls,'{}')||array[m.source_url]) u(url) order by url)
  from matched m where g.id=m.game_id and nullif(btrim(g.genre),'') is null and m.genre is not null
  returning g.id
), editions_added as (
  insert into public.game_editions(game_id,region,edition_name,release_date,product_code,format,source_urls)
  select m.game_id,'JP','일본 일반 카드판',m.release_jp,m.product_code,'카트리지',array[m.source_url]
  from matched m where not exists(select 1 from public.game_editions e where e.game_id=m.game_id and e.region='JP'
    and (e.product_code=m.product_code or e.edition_name='일본 일반 카드판'))
  returning id
)
select (select count(*) from matched) matched,(select count(*) from patched_genres) genres_filled,
       (select count(*) from editions_added) editions_added;
