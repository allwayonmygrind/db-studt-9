타입변환

to_char 문자로
to_date 날짜로
to_number 숫자로
::타입   postgresql 형변환 연산자 ::int ::text ::date ::numeric
CAST(값 as 타입) SQL 형변환

select 2 + 3;
select 2+ '4'; -- 자동형변환 (암묵적/묵시적) : '4'를 숫자형으로 바꿔서 계산 6나옴
select 2 || '4'; --24
select  '4'::int;
select 2 + cast('4' as int);

select * from emp;
select sal + 500 from emp;
select jumin::numeric + 500 from student;

select
	12345,
	12345::text,
	current_date,
	to_char(current_Date, 'yyyy'), -- Year Mmonth Day 년도 네개 뽑아줌
	to_char(current_Date, 'mm'), -- Year Mmonth Day 월 두개
	to_char(current_Date, 'dd'), -- Year Mmonth Day 일 두개
	to_char(current_Date, 'yy/mm/dd'), -- 26/12/08
	to_char(current_Date, 'day'), --요일
	to_char(current_Date, 'q') --분기
;

select
	to_char(birthday, 'yy'),
	to_char(birthday, 'mm'),
	to_char(birthday, 'dd')
from student;

select
	to_char(current_date, 'yyyy-mm-dd hh24:mi:ss'), --연월일 시분초 2026-12-08 00:00:00
	to_char(current_timestamp, 'yyyy-mm-dd hh24:mi:ss'), --2026-12-08 09:42:02
	to_char(now(), 'yyyy-mm-dd hh24:mi:ss'),
	to_char(now(), 'yyyy-mm-dd hh:mi:ss'),
	to_char(now(), 'yyyy-mm-dd am hh:mi:ss') --2026-12-08 am 09:43:32
;

select
	'12345'::int,
	to_number('12345', '99999'),
	to_number('12345', '999'), --데이터 손실
	'123456789'::int,
	'123456789123456789'::numeric, -- 정수+소수
	-- '123456789123456789'::int -- int 정수형 숫자 자료형 범위 초과 오류
	5/2
	, 5/2.0
	, 5/2::numeric
	, to_number('12a345', '999999')
	, to_number('12,345', '99,999')
;

select
	to_Char(12345, '99999'),
	to_Char(12345, '099999999'), -- 글자를 늘리고 앞에 0을 붙이면 그 수 만큼 0이 채워진다 000012345
	to_char(12345, '999999.9'), -- 소숫점 몇자리 수 까지 표기하겠다 라고 인식됨 12345.0
	to_char(12345, '9,999,999' ), -- , 을 넣으면 자릿수 만큼 , 넣어줌
	to_char(12345678, 'fm9,999,999,999') -- fm을 넣으면 앞 공백이 사라짐
;

select
	-- '2025-11-23' + 3		--날짜처럼 작성했지만 텍스트 오류남
	'2025-11-23' || 3 -- 2025-11-233 이 됨
	'2025-11-23'::date + 3 --3일이 + 됨
	, '2025-11-23'::date + 5
	, '2025/11/23'::date + 5
	, '20251123'::date + 8 -- 위 셋 다 정상 작동
	, to_date('2025-03-04', 'yyyy-mm-dd')
	, to_date('2025/03/04', 'yyyy/mm/dd')
	, to_date('2025,03,04', 'yyyy,mm,dd')
;

select
	'2026-03-23'
	,substr('2026-03-23', 6 , 2)
	,to_date('2026-03-23','yyyy-mm-dd') --date 타입으로 바꿈
	,'2026-03-23'::date
	,to_char('2026-03-23'::date, 'mm') --월을 추출

;

--이번달의 마지막 날 조회
--다음달 1일 -> -1일

select
	current_date
	,current_date + interval '1 month'
	,date_trunc('month', (current_date + interval'1 month'))
	,(date_trunc('month', (current_date + interval'1 month')))::date -1 "이번달 마지막 날"
	
;











