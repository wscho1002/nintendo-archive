-- High-confidence classification inferred from explicit Japanese title terms, not external publisher metadata.
-- Only empty genre values, excludes mixed products and conflicting categories; existing category vocabulary.
WITH flags AS (
 SELECT catalog_key,
 title_ja ~* '(パチスロ|パチンコ|ぱちんこ|ぱちすろ)' AS pachinko,
 title_ja ~* '(麻雀|マージャン|まあじゃん|まーじゃん|将棋|しょうぎ|詰将棋|囲碁|詰碁|碁盤)' AS board,
 title_ja ~* '(数独|ナンプレ|ナンバープレース|SUDOKU|ピクロス|お絵かきロジック|イラストロジック|クロスワード)' AS puzzle,
 title_ja ~* '(辞典|辞書|漢字検定|漢検|英検|TOEIC|英単語|英会話|英語漬け|えいご漬け|中学英語|小学校英語|中国語[学会]|韓国語[学会]|算数トレーニング|計算ドリル|学習ドリル)' AS education,
 title_ja ~* '(家計簿|献立|料理レシピ|お料理ナビ|クッキングナビ|競馬予想|馬券予想)' AS utility
 FROM public.games WHERE nullif(btrim(genre),'') IS NULL AND title_ja IS NOT NULL AND title_ja !~* '(コンピレーション|大全集|詰め合わせ|[+＋]|コレクション|バラエティ|セット|タイピング|RPG|ロールプレイング|で学ぼう|アドベンチャー|育成|謎解き)'
), inferred AS (
 SELECT catalog_key,CASE WHEN pachinko THEN '시뮬레이션' WHEN board THEN '테이블 게임' WHEN puzzle THEN '퍼즐' WHEN education THEN '교육' WHEN utility THEN '실용' END AS genre
 FROM flags WHERE pachinko::int+board::int+puzzle::int+education::int+utility::int=1
), changed AS (
 UPDATE public.games g SET genre=i.genre FROM inferred i WHERE g.catalog_key=i.catalog_key AND nullif(btrim(g.genre),'') IS NULL RETURNING g.platform_id,g.genre
)
SELECT platform_id,genre,count(*) AS updated FROM changed GROUP BY 1,2 ORDER BY 1,2;