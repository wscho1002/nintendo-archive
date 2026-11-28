-- Nintendo 3DS Japanese retail-card verification.
-- Stable catalog key, same Japanese date, unique normalized title match and source-supplied J-region code.
with groups(source_url,genre,entries) as (
  values
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/13', '커뮤니케이션', array[
      '3ds-curated-0001:2011-02-26:CTR-ADAJ', '3ds-curated-0002:2011-02-26:CTR-ADCJ', '3ds-curated-0003:2011-02-26:CTR-ADBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/13', null, array[
      '3ds-curated-0004:2011-02-26:CTR-ARRJ', '3ds-curated-0006:2011-04-14:CTR-AWAJ', '3ds-curated-0008:2011-06-30:CTR-AABJ', '3ds-jp-2011-0003:2011-02-26:CTR-A66J', '3ds-jp-2011-0005:2011-02-26:CTR-AKKJ', '3ds-jp-2011-0007:2011-03-03:CTR-ASMJ',
      '3ds-jp-2011-0010:2011-03-24:CTR-A78J', '3ds-jp-2011-0012:2011-03-31:CTR-AV4J', '3ds-jp-2011-0013:2011-03-31:CTR-ANTJ', '3ds-jp-2011-0015:2011-03-31:CTR-ABLJ', '3ds-jp-2011-0016:2011-03-31:CTR-AFSJ', '3ds-jp-2011-0017:2011-04-01:CTR-AS3J',
      '3ds-jp-2011-0020:2011-04-14:CTR-APSJ', '3ds-jp-2011-0021:2011-04-28:CTR-ADEJ', '3ds-jp-2011-0023:2011-05-19:CTR-ANMJ', '3ds-jp-2011-0029:2011-06-02:CTR-APPJ', '3ds-jp-2011-0032:2011-06-23:CTR-ARFJ', '3ds-jp-2011-0033:2011-07-07:CTR-AKNJ',
      '3ds-jp-2011-0034:2011-07-07:CTR-ADLJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/13', '대전 격투', array[
      '3ds-curated-0005:2011-02-26:CTR-ASSJ', '3ds-jp-2011-0025:2011-05-19:CTR-ADDJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/13', '액션 어드벤처', array[
      '3ds-curated-0007:2011-06-16:CTR-AQEJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/12', '슈팅', array[
      '3ds-curated-0009:2011-07-14:CTR-ANRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/12', '액션', array[
      '3ds-curated-0010:2011-08-11:CTR-ACCJ', '3ds-curated-0012:2011-11-17:CTR-ASVJ', '3ds-jp-2011-0042:2011-09-22:CTR-ABHJ', '3ds-jp-2012-0002:2012-01-12:CTR-ATNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/12', null, array[
      '3ds-curated-0011:2011-11-03:CTR-AREJ', '3ds-curated-0013:2011-12-01:CTR-AMKJ', '3ds-curated-0014:2011-12-10:CTR-AMHJ', '3ds-jp-2011-0035:2011-07-14:CTR-AUCJ', '3ds-jp-2011-0036:2011-07-21:CTR-AG3J', '3ds-jp-2011-0037:2011-07-21:CTR-AB9J',
      '3ds-jp-2011-0038:2011-08-04:CTR-ANWJ', '3ds-jp-2011-0039:2011-08-11:CTR-AMPJ', '3ds-jp-2011-0040:2011-08-25:CTR-ASKJ', '3ds-jp-2011-0043:2011-09-22:CTR-AFRJ', '3ds-jp-2011-0044:2011-09-29:CTR-ASUJ', '3ds-jp-2011-0045:2011-10-06:CTR-ASBJ',
      '3ds-jp-2011-0048:2011-10-27:CTR-AYGJ', '3ds-jp-2011-0052:2011-11-03:CTR-ANLJ', '3ds-jp-2011-0053:2011-11-10:CTR-AJPJ', '3ds-jp-2011-0054:2011-11-10:CTR-ADRJ', '3ds-jp-2011-0055:2011-11-17:CTR-AS4J', '3ds-jp-2011-0056:2011-11-24:CTR-AH9J',
      '3ds-jp-2011-0057:2011-11-24:CTR-AUMJ', '3ds-jp-2011-0061:2011-12-01:CTR-ACHJ', '3ds-jp-2011-0062:2011-12-01:CTR-ASNJ', '3ds-jp-2011-0065:2011-12-15:CTR-AE4J', '3ds-jp-2011-0066:2011-12-15:CTR-AEDJ', '3ds-jp-2011-0067:2011-12-15:CTR-ACTJ',
      '3ds-jp-2011-0068:2011-12-15:CTR-AK9J', '3ds-jp-2011-0070:2011-12-15:CTR-AP5J', '3ds-jp-2011-0071:2011-12-15:CTR-AMAJ', '3ds-jp-2011-0073:2011-12-22:CTR-AEZJ', '3ds-jp-2012-0003:2012-01-12:CTR-ALCJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/13', '퍼즐', array[
      '3ds-jp-2011-0004:2011-02-26:CTR-ABBJ', '3ds-jp-2011-0006:2011-03-03:CTR-ASHJ', '3ds-jp-2011-0014:2011-03-31:CTR-ANQJ', '3ds-jp-2011-0028:2011-06-02:CTR-AS9J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/13', '레이싱', array[
      '3ds-jp-2011-0008:2011-03-10:CTR-ASFJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/13', '액션', array[
      '3ds-jp-2011-0011:2011-03-24:CTR-ARBJ', '3ds-jp-2011-0018:2011-04-07:CTR-AQNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/12', '시뮬레이션 RPG', array[
      '3ds-jp-2011-0041:2011-09-01:CTR-ADVJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/12', '커뮤니케이션', array[
      '3ds-jp-2011-0047:2011-10-27:CTR-AMEJ', '3ds-jp-2011-0051:2011-11-03:CTR-APYJ', '3ds-jp-2011-0059:2011-12-01:CTR-AE3J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/12', '액션 어드벤처', array[
      '3ds-jp-2011-0049:2011-11-02:CTR-AMRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/12', '축구', array[
      '3ds-jp-2011-0064:2011-12-08:CTR-AE2J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/12', '레이싱', array[
      '3ds-jp-2011-0074:2011-12-22:CTR-AF4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/11', null, array[
      '3ds-curated-0015:2012-01-26:CTR-ABRJ', '3ds-curated-0016:2012-02-23:CTR-ABQJ', '3ds-curated-0019:2012-03-22:CTR-AKDJ', '3ds-curated-0021:2012-04-19:CTR-AFEJ', '3ds-curated-0023:2012-06-28:CTR-ACBJ', '3ds-curated-0024:2012-07-05:CTR-ASJJ',
      '3ds-jp-2012-0005:2012-01-19:CTR-ARNJ', '3ds-jp-2012-0006:2012-01-19:CTR-ARTJ', '3ds-jp-2012-0010:2012-02-16:CTR-AKGJ', '3ds-jp-2012-0013:2012-03-01:CTR-AA2J', '3ds-jp-2012-0014:2012-03-08:CTR-ACJJ', '3ds-jp-2012-0015:2012-03-08:CTR-AM9J',
      '3ds-jp-2012-0017:2012-03-15:CTR-AWMJ', '3ds-jp-2012-0019:2012-03-22:CTR-AHGJ', '3ds-jp-2012-0020:2012-04-05:CTR-ATEJ', '3ds-jp-2012-0021:2012-04-05:CTR-AP4J', '3ds-jp-2012-0024:2012-04-19:CTR-AGUJ', '3ds-jp-2012-0028:2012-04-26:CTR-ASZJ',
      '3ds-jp-2012-0029:2012-04-26:CTR-AS5J', '3ds-jp-2012-0030:2012-04-26:CTR-AM6J', '3ds-jp-2012-0031:2012-05-17:CTR-AU3J', '3ds-jp-2012-0032:2012-05-24:CTR-AHTJ', '3ds-jp-2012-0033:2012-05-24:CTR-AFMJ', '3ds-jp-2012-0034:2012-05-24:CTR-AH7J',
      '3ds-jp-2012-0035:2012-05-24:CTR-AENJ', '3ds-jp-2012-0037:2012-05-31:CTR-ATWJ', '3ds-jp-2012-0040:2012-06-21:CTR-AHKJ', '3ds-jp-2012-0041:2012-06-28:CTR-AJGJ', '3ds-jp-2012-0042:2012-07-05:CTR-ADNJ', '3ds-jp-2012-0043:2012-07-05:CTR-ATCJ',
      '3ds-jp-2012-0044:2012-07-12:CTR-ATDJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/11', '퍼즐 액션', array[
      '3ds-curated-0017:2012-02-23:CTR-ACRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/11', '스포츠', array[
      '3ds-curated-0018:2012-03-01:CTR-ACMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/10', '액션', array[
      '3ds-curated-0025:2012-07-28:CTR-ABEJ', '3ds-jp-2012-0049:2012-07-19:CTR-ARMJ', '3ds-jp-2012-0056:2012-08-30:CTR-AVHJ', '3ds-jp-2012-0077:2012-11-29:CTR-AN4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/10', null, array[
      '3ds-curated-0026:2012-07-28:CTR-ASRJ', '3ds-curated-0028:2012-09-13:CTR-AACJ', '3ds-curated-0031:2012-12-06:CTR-AG5J', '3ds-jp-2012-0045:2012-07-12:CTR-AHBJ', '3ds-jp-2012-0047:2012-07-19:CTR-ADWJ', '3ds-jp-2012-0048:2012-07-19:CTR-AR4J',
      '3ds-jp-2012-0050:2012-07-26:CTR-AKVJ', '3ds-jp-2012-0051:2012-07-26:CTR-ACVJ', '3ds-jp-2012-0052:2012-08-02:CTR-APQJ', '3ds-jp-2012-0053:2012-08-02:CTR-AMCJ', '3ds-jp-2012-0055:2012-08-23:CTR-AHWJ', '3ds-jp-2012-0057:2012-09-06:CTR-AU2J',
      '3ds-jp-2012-0058:2012-09-06:CTR-ALHJ', '3ds-jp-2012-0059:2012-09-13:CTR-AZCJ', '3ds-jp-2012-0065:2012-10-11:CTR-AHZJ', '3ds-jp-2012-0068:2012-10-25:CTR-AKBJ', '3ds-jp-2012-0070:2012-11-08:CTR-AN9J', '3ds-jp-2012-0071:2012-11-08:CTR-AJYJ',
      '3ds-jp-2012-0076:2012-11-22:CTR-ADZJ', '3ds-jp-2012-0078:2012-11-29:CTR-AUXJ', '3ds-jp-2012-0079:2012-11-29:CTR-AVSJ', '3ds-jp-2012-0080:2012-12-13:CTR-ANPJ', '3ds-jp-2012-0081:2012-12-13:CTR-ARAJ', '3ds-jp-2012-0082:2012-12-13:CTR-AK7J',
      '3ds-jp-2012-0083:2012-12-13:CTR-AKCJ', '3ds-jp-2012-0084:2012-12-13:CTR-AT6J', '3ds-jp-2012-0085:2012-12-13:CTR-ARLJ', '3ds-jp-2012-0086:2012-12-20:CTR-AYDJ', '3ds-jp-2012-0087:2012-12-20:CTR-AWKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/10', 'RPG', array[
      '3ds-curated-0027:2012-08-30:CTR-AHQJ', '3ds-jp-2012-0060:2012-09-13:CTR-AQBJ', '3ds-jp-2012-0061:2012-09-13:CTR-AQWJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/10', '커뮤니케이션', array[
      '3ds-curated-0029:2012-11-08:CTR-EGDJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/12', 'RPG', array[
      '3ds-jp-2012-0004:2012-01-19:CTR-ALVJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/11', '커뮤니케이션', array[
      '3ds-jp-2012-0009:2012-02-14:CTR-ALPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/11', '파티 게임', array[
      '3ds-jp-2012-0018:2012-03-22:CTR-AP9J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/11', '퍼즐', array[
      '3ds-jp-2012-0022:2012-04-12:CTR-AZNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/10', '슈팅', array[
      '3ds-jp-2012-0063:2012-09-27:CTR-AK8J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/10', '축구', array[
      '3ds-jp-2012-0069:2012-11-01:CTR-AWTJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/9', null, array[
      '3ds-jp-2012-0088:2012-12-20:CTR-APIJ', '3ds-jp-2012-0089:2012-12-20:CTR-AVCJ', '3ds-jp-2012-0090:2012-12-20:CTR-AN6J', '3ds-jp-2012-0091:2012-12-27:CTR-AETJ', '3ds-curated-0035:2013-06-27:CTR-BSKJ', '3ds-curated-0037:2013-07-18:CTR-AYMJ',
      '3ds-jp-2013-0004:2013-02-28:CTR-ADGJ', '3ds-jp-2013-0005:2013-02-28:CTR-AL6J', '3ds-jp-2013-0006:2013-03-07:CTR-ARCJ', '3ds-jp-2013-0010:2013-03-20:CTR-APTJ', '3ds-jp-2013-0011:2013-03-28:CTR-AFUJ', '3ds-jp-2013-0012:2013-04-04:CTR-AL3J',
      '3ds-jp-2013-0013:2013-04-04:CTR-AFZJ', '3ds-jp-2013-0014:2013-04-04:CTR-AX2J', '3ds-jp-2013-0015:2013-04-04:CTR-AX3J', '3ds-jp-2013-0016:2013-04-11:CTR-AVGJ', '3ds-jp-2013-0017:2013-04-18:CTR-EC6J', '3ds-jp-2013-0018:2013-04-18:CTR-APOJ',
      '3ds-jp-2013-0021:2013-05-23:CTR-AWCJ', '3ds-jp-2013-0022:2013-05-23:CTR-AT8J', '3ds-jp-2013-0023:2013-05-30:CTR-AATJ', '3ds-jp-2013-0026:2013-06-20:CTR-AUFJ', '3ds-jp-2013-0028:2013-06-20:CTR-AKMJ', '3ds-jp-2013-0031:2013-07-04:CTR-BT5J',
      '3ds-jp-2013-0032:2013-07-04:CTR-AGWJ', '3ds-jp-2013-0034:2013-07-18:CTR-BDWJ', '3ds-jp-2013-0035:2013-07-18:CTR-AHMJ', '3ds-jp-2013-0036:2013-07-25:CTR-AGKJ', '3ds-jp-2013-0037:2013-07-25:CTR-BEAJ', '3ds-jp-2013-0040:2013-07-25:CTR-ADSJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/9', 'RPG', array[
      '3ds-jp-2012-0092:2012-12-27:CTR-AFLJ', '3ds-curated-0032:2013-02-07:CTR-AD7J', '3ds-curated-0034:2013-05-23:CTR-AMXJ', '3ds-curated-0036:2013-07-11:CTR-AYWJ', '3ds-jp-2013-0024:2013-06-13:CTR-ABCJ', '3ds-jp-2013-0038:2013-07-25:CTR-BLKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/9', '액션 어드벤처', array[
      '3ds-curated-0033:2013-03-20:CTR-AGGJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/8', null, array[
      '3ds-curated-0038:2013-09-14:CTR-AH4J', '3ds-jp-2013-0041:2013-08-01:CTR-AMQJ', '3ds-jp-2013-0042:2013-08-01:CTR-BPQJ', '3ds-jp-2013-0043:2013-08-01:CTR-AYUJ', '3ds-jp-2013-0044:2013-08-08:CTR-AAKJ', '3ds-jp-2013-0045:2013-08-08:CTR-BRDJ',
      '3ds-jp-2013-0046:2013-08-08:CTR-AK2J', '3ds-jp-2013-0047:2013-08-08:CTR-AX5J', '3ds-jp-2013-0048:2013-08-08:CTR-AAUJ', '3ds-jp-2013-0051:2013-08-22:CTR-AYVJ', '3ds-jp-2013-0053:2013-08-29:CTR-AHAJ', '3ds-jp-2013-0054:2013-09-05:CTR-AEUJ',
      '3ds-jp-2013-0055:2013-09-19:CTR-BNBJ', '3ds-jp-2013-0056:2013-09-19:CTR-BGKJ', '3ds-jp-2013-0057:2013-09-19:CTR-AJ5J', '3ds-jp-2013-0059:2013-09-26:CTR-BDPJ', '3ds-jp-2013-0061:2013-09-26:CTR-ARJJ', '3ds-jp-2013-0062:2013-09-26:CTR-BGMJ',
      '3ds-jp-2013-0063:2013-10-03:CTR-BSPJ', '3ds-jp-2013-0064:2013-10-17:CTR-BCBJ', '3ds-jp-2013-0065:2013-10-24:CTR-ARVJ', '3ds-jp-2013-0067:2013-10-31:CTR-BDNJ', '3ds-jp-2013-0071:2013-11-07:CTR-BNGJ', '3ds-jp-2013-0073:2013-11-14:CTR-ANEJ',
      '3ds-jp-2013-0074:2013-11-14:CTR-BJPJ', '3ds-jp-2013-0075:2013-11-14:CTR-AZSJ', '3ds-jp-2013-0078:2013-11-14:CTR-AYCJ', '3ds-jp-2013-0079:2013-11-14:CTR-BDCJ', '3ds-jp-2013-0083:2013-11-21:CTR-BC5J', '3ds-jp-2013-0085:2013-11-28:CTR-AXAJ',
      '3ds-jp-2013-0091:2013-11-28:CTR-AY5J', '3ds-jp-2013-0092:2013-11-28:CTR-AY4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/8', 'RPG', array[
      '3ds-curated-0039:2013-10-12:CTR-EKJJ', '3ds-curated-0040:2013-10-12:CTR-EK2J', '3ds-jp-2013-0050:2013-08-22:CTR-BCCJ', '3ds-jp-2013-0069:2013-11-07:CTR-AX4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/7', '액션 어드벤처', array[
      '3ds-curated-0041:2013-12-26:CTR-BZLJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/9', '액션 RPG', array[
      '3ds-jp-2013-0002:2013-02-21:CTR-ALMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/9', '퍼즐', array[
      '3ds-jp-2013-0003:2013-02-28:CTR-APMJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/9', '시뮬레이션 RPG', array[
      '3ds-jp-2013-0008:2013-03-14:CTR-AS6J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/9', '어드벤처', array[
      '3ds-jp-2013-0020:2013-04-25:CTR-AAXJ', '3ds-jp-2013-0029:2013-06-27:CTR-AZPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/9', '액션', array[
      '3ds-jp-2013-0025:2013-06-13:CTR-AYTJ', '3ds-jp-2013-0027:2013-06-20:CTR-ANNJ', '3ds-jp-2013-0033:2013-07-12:CTR-ASPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/8', '커뮤니케이션', array[
      '3ds-jp-2013-0039:2013-07-25:CTR-BHPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/8', '어드벤처', array[
      '3ds-jp-2013-0052:2013-08-29:CTR-AX6J', '3ds-jp-2013-0066:2013-10-31:CTR-AX7J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/8', '액션 RPG', array[
      '3ds-jp-2013-0058:2013-09-19:CTR-BMBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/8', '액션 어드벤처', array[
      '3ds-jp-2013-0060:2013-09-26:CTR-AECJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/8', '축구', array[
      '3ds-jp-2013-0080:2013-11-14:CTR-BW4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/7', null, array[
      '3ds-jp-2013-0084:2013-11-28:CTR-AHNJ', '3ds-jp-2013-0086:2013-11-28:CTR-BSDJ', '3ds-jp-2013-0087:2013-11-28:CTR-BTCJ', '3ds-jp-2013-0089:2013-11-28:CTR-BP2J', '3ds-jp-2013-0090:2013-11-28:CTR-ADYJ', '3ds-jp-2013-0093:2013-12-05:CTR-AGYJ',
      '3ds-jp-2013-0095:2013-12-05:CTR-BGVJ', '3ds-jp-2013-0096:2013-12-05:CTR-BGSJ', '3ds-jp-2013-0097:2013-12-05:CTR-BGAJ', '3ds-jp-2013-0098:2013-12-05:CTR-AYXJ', '3ds-jp-2013-0099:2013-12-12:CTR-AZGJ', '3ds-jp-2013-0100:2013-12-12:CTR-BVZJ',
      '3ds-jp-2013-0101:2013-12-12:CTR-BHKJ', '3ds-jp-2013-0102:2013-12-12:CTR-BK2J', '3ds-jp-2013-0103:2013-12-12:CTR-BSWJ', '3ds-jp-2013-0104:2013-12-12:CTR-AHXJ', '3ds-jp-2013-0105:2013-12-19:CTR-BBBJ', '3ds-jp-2013-0106:2013-12-19:CTR-BLCJ',
      '3ds-jp-2013-0107:2013-12-19:CTR-BBKJ', '3ds-jp-2013-0109:2013-12-19:CTR-BDDJ', '3ds-curated-0043:2014-02-06:CTR-BDMJ', '3ds-jp-2014-0001:2014-01-16:CTR-BVXJ', '3ds-jp-2014-0003:2014-01-30:CTR-BTTJ', '3ds-jp-2014-0004:2014-02-06:CTR-BPTJ',
      '3ds-jp-2014-0005:2014-02-13:CTR-AALJ', '3ds-jp-2014-0009:2014-02-27:CTR-BTSJ', '3ds-jp-2014-0010:2014-03-06:CTR-AEWJ', '3ds-jp-2014-0011:2014-03-06:CTR-BNMJ', '3ds-jp-2014-0012:2014-03-13:CTR-BKMJ', '3ds-jp-2014-0013:2014-03-13:CTR-BUBJ',
      '3ds-jp-2014-0015:2014-03-20:CTR-BCXJ', '3ds-jp-2014-0016:2014-03-20:CTR-BHBJ', '3ds-jp-2014-0018:2014-04-10:CTR-BGBJ', '3ds-jp-2014-0022:2014-04-17:CTR-BHDJ', '3ds-jp-2014-0023:2014-04-24:CTR-BGGJ', '3ds-jp-2014-0025:2014-04-24:CTR-BJSJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/7', '액션', array[
      '3ds-curated-0042:2014-01-11:CTR-BALJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/6', null, array[
      '3ds-curated-0044:2014-05-01:CTR-AJ3J', '3ds-curated-0048:2014-10-11:CTR-BFGJ', '3ds-jp-2014-0027:2014-05-01:CTR-AN7J', '3ds-jp-2014-0029:2014-06-05:CTR-BVGJ', '3ds-jp-2014-0031:2014-06-19:CTR-BUXJ', '3ds-jp-2014-0032:2014-06-19:CTR-AEJJ',
      '3ds-jp-2014-0033:2014-06-19:CTR-BPCJ', '3ds-jp-2014-0034:2014-06-26:CTR-AJXJ', '3ds-jp-2014-0035:2014-06-26:CTR-BT7J', '3ds-jp-2014-0037:2014-07-17:CTR-BTAJ', '3ds-jp-2014-0038:2014-07-17:CTR-BATJ', '3ds-jp-2014-0039:2014-07-17:CTR-BH2J',
      '3ds-jp-2014-0040:2014-07-24:CTR-ATAJ', '3ds-jp-2014-0041:2014-07-31:CTR-BS2J', '3ds-jp-2014-0042:2014-07-31:CTR-BTFJ', '3ds-jp-2014-0043:2014-07-31:CTR-BHCJ', '3ds-jp-2014-0044:2014-07-31:CTR-AYLJ', '3ds-jp-2014-0046:2014-08-07:CTR-BDBJ',
      '3ds-jp-2014-0047:2014-08-07:CTR-BFSJ', '3ds-jp-2014-0048:2014-08-21:CTR-ARKJ', '3ds-jp-2014-0051:2014-09-04:CTR-BGDJ', '3ds-jp-2014-0053:2014-09-04:CTR-AKXJ', '3ds-jp-2014-0054:2014-09-25:CTR-AXFJ', '3ds-jp-2014-0055:2014-09-25:CTR-BTKJ',
      '3ds-jp-2014-0056:2014-09-25:CTR-BHQJ', '3ds-jp-2014-0058:2014-10-02:CTR-BREJ', '3ds-jp-2014-0059:2014-10-09:CTR-BCHJ', '3ds-jp-2014-0060:2014-10-09:CTR-BZRJ', '3ds-jp-2014-0061:2014-10-23:CTR-ATUJ', '3ds-jp-2014-0062:2014-10-23:CTR-BEDJ',
      '3ds-jp-2014-0063:2014-11-06:CTR-BS8J', '3ds-jp-2014-0065:2014-11-13:CTR-BAMJ', '3ds-jp-2014-0067:2014-11-13:CTR-BSNJ', '3ds-jp-2014-0068:2014-11-13:CTR-AVNJ', '3ds-jp-2014-0070:2014-11-20:CTR-BWTJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/6', 'RPG', array[
      '3ds-curated-0045:2014-07-10:CTR-BYGJ', '3ds-curated-0046:2014-07-10:CTR-BYHJ', '3ds-jp-2014-0030:2014-06-05:CTR-AQQJ', '3ds-jp-2014-0049:2014-08-28:CTR-BMKJ', '3ds-jp-2014-0050:2014-08-28:CTR-BMQJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/6', '액션', array[
      '3ds-curated-0047:2014-09-13:CTR-AXCJ', '3ds-jp-2014-0045:2014-08-07:CTR-BNUJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/5', 'RPG', array[
      '3ds-curated-0049:2014-11-21:CTR-ECRJ', '3ds-curated-0050:2014-11-21:CTR-ECLJ', '3ds-curated-0051:2014-12-13:CTR-BYSJ', '3ds-curated-0053:2015-04-02:KTR-CAFJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/7', '액션 RPG', array[
      '3ds-jp-2014-0006:2014-02-13:CTR-BNWJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/7', 'RPG', array[
      '3ds-jp-2014-0008:2014-02-27:CTR-AHRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/7', '파티 게임', array[
      '3ds-jp-2014-0014:2014-03-20:CTR-ATSJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/7', '커뮤니케이션', array[
      '3ds-jp-2014-0017:2014-03-27:CTR-BLPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/6', '축구', array[
      '3ds-jp-2014-0028:2014-05-22:CTR-BSBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/6', '시뮬레이션 RPG', array[
      '3ds-jp-2014-0057:2014-10-02:CTR-BKKJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/6', '액션 어드벤처', array[
      '3ds-jp-2014-0064:2014-11-06:CTR-AFJJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/5', null, array[
      '3ds-jp-2014-0071:2014-11-20:CTR-BCNJ', '3ds-jp-2014-0072:2014-11-20:CTR-BDEJ', '3ds-jp-2014-0075:2014-11-20:CTR-BM8J', '3ds-jp-2014-0076:2014-11-27:CTR-BLTJ', '3ds-jp-2014-0077:2014-11-27:CTR-BM9J', '3ds-jp-2014-0078:2014-11-27:CTR-BNKJ',
      '3ds-jp-2014-0079:2014-12-04:CTR-BA3J', '3ds-jp-2014-0080:2014-12-04:CTR-BG2J', '3ds-jp-2014-0081:2014-12-04:CTR-BC4J', '3ds-jp-2014-0082:2014-12-04:CTR-BSAJ', '3ds-jp-2014-0083:2014-12-04:CTR-BDSJ', '3ds-jp-2014-0084:2014-12-04:CTR-BPMJ',
      '3ds-jp-2014-0085:2014-12-18:CTR-BTVJ', '3ds-jp-2014-0086:2014-12-18:CTR-BFKJ', '3ds-jp-2014-0087:2014-12-18:CTR-BSYJ', '3ds-jp-2014-0089:2014-12-18:CTR-BGYJ', '3ds-jp-2014-0090:2014-12-25:CTR-BNAJ', '3ds-jp-2015-0007:2015-02-05:CTR-BL2J',
      '3ds-jp-2015-0009:2015-02-26:CTR-BC3J', '3ds-jp-2015-0010:2015-02-26:CTR-BKVJ', '3ds-jp-2015-0011:2015-03-05:CTR-BTPJ', '3ds-jp-2015-0012:2015-03-05:CTR-BFDJ', '3ds-jp-2015-0015:2015-03-12:CTR-BKLJ', '3ds-jp-2015-0016:2015-03-19:CTR-BPAJ',
      '3ds-jp-2015-0017:2015-03-19:CTR-JYLJ', '3ds-jp-2015-0019:2015-03-26:CTR-BTQJ', '3ds-jp-2015-0020:2015-03-26:CTR-BF4J', '3ds-jp-2015-0024:2015-04-09:CTR-BRSJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/5', '액션 어드벤처', array[
      '3ds-curated-0052:2015-02-14:CTR-AJRJ', '3ds-jp-2015-0001:2015-01-15:CTR-BC6J', '3ds-jp-2015-0014:2015-03-05:CTR-AA8J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/4', '액션 RPG', array[
      '3ds-curated-0054:2015-07-11:CTR-BYAJ', '3ds-curated-0055:2015-07-11:CTR-BYBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/4', null, array[
      '3ds-curated-0056:2015-07-30:CTR-EDHJ', '3ds-jp-2015-0025:2015-04-16:CTR-ECDJ', '3ds-jp-2015-0026:2015-04-16:CTR-BDYJ', '3ds-jp-2015-0028:2015-04-23:CTR-BM5J', '3ds-jp-2015-0031:2015-04-30:CTR-BKAJ', '3ds-jp-2015-0032:2015-05-14:CTR-AY6J',
      '3ds-jp-2015-0033:2015-05-21:CTR-ATJJ', '3ds-jp-2015-0034:2015-05-28:CTR-BNJJ', '3ds-jp-2015-0035:2015-05-28:CTR-BQRJ', '3ds-jp-2015-0036:2015-05-28:CTR-BRXJ', '3ds-jp-2015-0037:2015-06-04:CTR-BRAJ', '3ds-jp-2015-0039:2015-06-11:CTR-BDVJ',
      '3ds-jp-2015-0040:2015-06-11:CTR-BPJJ', '3ds-jp-2015-0041:2015-06-18:CTR-BPPJ', '3ds-jp-2015-0042:2015-06-25:CTR-AKJJ', '3ds-jp-2015-0043:2015-06-25:CTR-BFXJ', '3ds-jp-2015-0044:2015-06-25:CTR-BFYJ', '3ds-jp-2015-0045:2015-07-09:CTR-BDGJ',
      '3ds-jp-2015-0046:2015-07-09:CTR-BTUJ', '3ds-jp-2015-0047:2015-07-16:CTR-AZUJ', '3ds-jp-2015-0048:2015-07-16:CTR-BKTJ', '3ds-jp-2015-0049:2015-07-23:CTR-BH3J', '3ds-jp-2015-0051:2015-07-30:CTR-BSGJ', '3ds-jp-2015-0053:2015-07-30:CTR-BG5J',
      '3ds-jp-2015-0055:2015-08-06:CTR-BSJJ', '3ds-jp-2015-0056:2015-08-06:CTR-BNYJ', '3ds-jp-2015-0057:2015-08-06:CTR-AVRJ', '3ds-jp-2015-0058:2015-08-13:CTR-AULJ', '3ds-jp-2015-0060:2015-08-27:CTR-BTYJ', '3ds-jp-2015-0064:2015-09-10:CTR-BARJ',
      '3ds-jp-2015-0065:2015-09-17:CTR-BPXJ', '3ds-jp-2015-0067:2015-10-08:CTR-BXLJ', '3ds-jp-2015-0068:2015-10-08:CTR-BP5J', '3ds-jp-followup-001-0001:2015-08-27:CTR-BKQJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/5', '시뮬레이션 RPG', array[
      '3ds-jp-2015-0005:2015-01-29:CTR-ADXJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/4', '액션', array[
      '3ds-jp-2015-0030:2015-04-30:CTR-BFCJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/4', '시뮬레이션 RPG', array[
      '3ds-jp-2015-0059:2015-08-20:CTR-BSRJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/4', 'RPG', array[
      '3ds-jp-2015-0061:2015-08-27:CTR-BQ8J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/4', '퍼즐', array[
      '3ds-jp-2015-0066:2015-10-01:CTR-BBPJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/2', '액션', array[
      '3ds-curated-0061:2016-04-28:CTR-AT3J', '3ds-jp-2016-0056:2016-12-01:CTR-ARUJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/2', 'RPG', array[
      '3ds-curated-0062:2016-07-16:CTR-BY3J', '3ds-curated-0063:2016-07-16:CTR-BY4J', '3ds-curated-0064:2016-11-18:CTR-BNDJ', '3ds-curated-0065:2016-11-18:CTR-BNEJ', '3ds-jp-2016-0038:2016-10-08:CTR-AAHJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/2', null, array[
      '3ds-curated-0066:2016-12-01:CTR-AJHJ', '3ds-jp-2016-0018:2016-05-19:CTR-BHAJ', '3ds-jp-2016-0019:2016-06-09:CTR-BG6J', '3ds-jp-2016-0020:2016-06-16:CTR-BKJJ', '3ds-jp-2016-0021:2016-06-16:CTR-BT8J', '3ds-jp-2016-0022:2016-06-23:CTR-BB3J',
      '3ds-jp-2016-0024:2016-06-30:CTR-BZGJ', '3ds-jp-2016-0025:2016-07-07:CTR-AY3J', '3ds-jp-2016-0026:2016-07-21:CTR-BVSJ', '3ds-jp-2016-0027:2016-07-28:CTR-BTGJ', '3ds-jp-2016-0030:2016-08-04:CTR-BA7J', '3ds-jp-2016-0031:2016-08-04:CTR-BMZJ',
      '3ds-jp-2016-0032:2016-08-04:CTR-BDLJ', '3ds-jp-2016-0034:2016-08-25:CTR-BCAJ', '3ds-jp-2016-0035:2016-09-15:CTR-AJSJ', '3ds-jp-2016-0037:2016-10-06:CTR-BK3J', '3ds-jp-2016-0041:2016-10-27:CTR-AWFJ', '3ds-jp-2016-0043:2016-10-27:CTR-BDJJ',
      '3ds-jp-2016-0044:2016-11-10:CTR-AKAJ', '3ds-jp-2016-0046:2016-11-10:CTR-BUTJ', '3ds-jp-2016-0047:2016-11-10:CTR-AR8J', '3ds-jp-2016-0048:2016-11-10:CTR-BP7J', '3ds-jp-2016-0051:2016-11-23:CTR-BNHJ', '3ds-jp-2016-0052:2016-11-24:CTR-BRPJ',
      '3ds-jp-2016-0053:2016-11-24:CTR-AKFJ', '3ds-jp-2016-0054:2016-11-24:CTR-BTXJ', '3ds-jp-2016-0055:2016-12-01:CTR-BN3J', '3ds-jp-2016-0057:2016-12-01:CTR-AUDJ', '3ds-jp-2016-0058:2016-12-08:CTR-BGJJ', '3ds-jp-2016-0059:2016-12-08:CTR-BKCJ',
      '3ds-jp-2016-0060:2016-12-08:CTR-BPUJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/', 'RPG', array[
      '3ds-curated-0067:2016-12-15:CTR-ALZJ', '3ds-curated-0071:2017-07-29:CTR-BTZJ', '3ds-jp-followup-001-0007:2017-06-22:CTR-AL4J', '3ds-jp-followup-001-0008:2017-06-29:CTR-BRBJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/2', '파티 게임', array[
      '3ds-jp-2016-0040:2016-10-20:CTR-BAAJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/2', '액션 어드벤처', array[
      '3ds-jp-2016-0042:2016-10-27:CTR-BS6J', '3ds-jp-2016-0062:2016-12-15:CTR-AVTJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/2', '커뮤니케이션', array[
      '3ds-jp-2016-0050:2016-11-23:CTR-EAAJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/', null, array[
      '3ds-jp-2016-0063:2016-12-15:CTR-BPYJ', '3ds-jp-2016-0064:2016-12-22:CTR-BW3J', '3ds-jp-2016-0065:2016-12-22:CTR-BF3J', '3ds-curated-0068:2017-03-18:CTR-AGQJ', '3ds-curated-0069:2017-04-20:CTR-AJJJ', '3ds-curated-0070:2017-07-13:CTR-BRCJ',
      '3ds-jp-followup-001-0004:2017-03-16:CTR-BFAJ', '3ds-jp-followup-001-0005:2017-04-06:CTR-BHSJ', '3ds-jp-followup-001-0006:2017-05-11:CTR-AEVJ', '3ds-jp-followup-001-0010:2017-07-20:CTR-B2KJ', '3ds-jp-followup-001-0011:2017-07-20:CTR-AWHJ', '3ds-jp-followup-001-0012:2017-08-31:CTR-BG9J',
      '3ds-jp-followup-001-0013:2017-08-31:CTR-BD5J', '3ds-jp-followup-001-0014:2017-10-26:CTR-AJ9J', '3ds-jp-followup-001-0016:2017-10-26:CTR-A2PJ', '3ds-jp-followup-001-0020:2017-11-22:CTR-AXRJ', '3ds-jp-followup-001-0021:2017-11-23:CTR-BVBJ', '3ds-jp-followup-001-0022:2017-11-30:CTR-BWKJ',
      '3ds-jp-followup-001-0024:2017-11-30:CTR-B2SJ', '3ds-jp-late-001-0003:2017-03-02:CTR-BDUJ', '3ds-jp-late-001-0006:2017-04-27:CTR-BD9J', '3ds-jp-late-001-0007:2017-07-13:CTR-BAGJ', '3ds-jp-late-001-0008:2017-07-13:CTR-BP4J', '3ds-jp-late-001-0009:2017-07-20:CTR-BLFJ',
      '3ds-jp-late-001-0010:2017-08-03:CTR-AJ2J', '3ds-jp-late-001-0011:2017-09-28:KTR-CFMJ', '3ds-jp-late-001-0013:2017-11-16:CTR-BT4J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/', '보드게임', array[
      '3ds-jp-2016-0066:2016-12-22:CTR-AKQJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/', '액션', array[
      '3ds-curated-0072:2017-09-15:CTR-A9AJ', '3ds-jp-late-001-0001:2017-01-19:CTR-AJNJ'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/', '퍼즐 액션', array[
      '3ds-jp-late-001-0002:2017-02-02:CTR-BC2J'
    ]),
    ('https://maru-chang.com/gamedb/gamelist.php/3DScard_new/', '스포츠', array[
      '3ds-jp-late-001-0005:2017-03-30:CTR-AUNJ'
    ])
), verified as (
  select split_part(entry,':',1) catalog_key,split_part(entry,':',2)::date release_jp,
    split_part(entry,':',3) product_code,source_url,genre
  from groups cross join lateral unnest(entries) as t(entry)
), matched as (
  select g.id game_id,v.* from public.games g join verified v using (catalog_key,release_jp)
  where g.platform_id='3ds'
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
