-- Public catalog history; signed-in users may only read.
create table if not exists public.archive_history_events (
 id text primary key, event_year integer not null check(event_year between 1800 and 2200),
 category text not null check(category in ('company','technology','hardware','game','service','culture')),
 title text not null, description text not null, platform_id text references public.platforms(id),
 source_url text not null
);
alter table public.archive_history_events enable row level security;
revoke all on public.archive_history_events from public, anon, authenticated;
grant select on public.archive_history_events to authenticated;
create policy "authenticated_read_history" on public.archive_history_events for select to authenticated using(true);
insert into public.archive_history_events(id,event_year,category,title,description,platform_id,source_url) values
('nintendo-history-01',1889,'company','화투 제작 시작','교토에서 화투를 제조하며 사업을 시작했다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-02',1902,'company','트럼프 카드 제조','서양식 카드 제조로 사업 영역을 확장했다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-03',1953,'company','플라스틱 카드 양산','플라스틱 트럼프 생산에 성공했다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-04',1963,'company','닌텐도 주식회사로 사명 변경','현재의 회사 이름을 사용하기 시작했다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-05',1973,'technology','레이저 클레이 사격 시스템','업무용 오락 시스템을 개발했다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-06',1977,'hardware','컬러 TV 게임 6·15','가정용 비디오 게임 시장에 진입했다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-07',1980,'hardware','게임 & 워치','휴대용 액정 게임기를 발매했다.','gw','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-08',1981,'game','동키콩 아케이드','아케이드 게임을 개발하고 판매했다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-09',1983,'hardware','패밀리 컴퓨터','교환식 소프트웨어를 사용하는 가정용 게임기 시대를 열었다.','fc','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-10',1985,'game','슈퍼 마리오브라더스','패미컴 대표 액션 게임을 발매했다.','fc','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-11',1989,'hardware','게임보이','카트리지 교환형 휴대용 게임기를 발매했다.','gb','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-12',1990,'hardware','슈퍼 패미컴','차세대 가정용 콘솔을 발매했다.','sfc','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-13',1996,'hardware','NINTENDO 64','3D 게임 중심의 가정용 콘솔을 선보였다.','n64','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-14',2001,'hardware','게임보이 어드밴스','휴대용 게임기 계보를 이어 갔다.','gba','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-15',2001,'hardware','닌텐도 게임큐브','광디스크 기반 가정용 게임기를 발매했다.','gc','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-16',2004,'hardware','닌텐도 DS','두 화면과 터치 조작을 특징으로 하는 휴대용 게임기를 발매했다.','ds','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-17',2006,'hardware','Wii','동작 감지 리모컨을 활용한 가정용 콘솔을 발매했다.','wii','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-18',2008,'hardware','닌텐도 DSi','DS 계열에 카메라와 디지털 기능을 추가했다.','ds','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-19',2011,'hardware','닌텐도 3DS','입체 화면을 제공하는 휴대용 게임기를 발매했다.','3ds','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-20',2012,'hardware','Wii U','화면이 내장된 게임패드를 활용하는 콘솔을 발매했다.','wiiu','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-21',2014,'hardware','New 닌텐도 3DS','3DS의 하드웨어 개선 모델을 발매했다.','3ds','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-22',2016,'service','Miitomo','스마트 기기용 애플리케이션을 출시했다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-23',2017,'hardware','Nintendo Switch','휴대와 거치 플레이를 결합한 게임기를 발매했다.','switch','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-24',2018,'service','Nintendo Switch Online','온라인 서비스가 시작됐다.','switch','https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-25',2019,'culture','Nintendo TOKYO','일본 최초 공식 스토어를 열었다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-26',2021,'culture','슈퍼 닌텐도 월드','유니버설 스튜디오 재팬에 테마 구역을 개장했다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-27',2023,'culture','슈퍼 마리오 브라더스 영화','닌텐도가 제작에 참여한 애니메이션 영화가 공개됐다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-28',2024,'culture','닌텐도 뮤지엄','교토 우지시에 역사 전시·체험 시설을 열었다.',null,'https://www.nintendo.co.jp/corporate/history/index.html'),
('nintendo-history-29',2025,'hardware','Nintendo Switch 2','Switch 후속 기기를 발매했다.','switch2','https://www.nintendo.co.jp/corporate/history/index.html')
on conflict(id) do nothing;