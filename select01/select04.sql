--DB 함수

--단일행 함수, 복수행 함수

-- 행 하나에 적용해서 행마다 결과가 나오는 함수 : 단일행 함수 ( 문자, 숫자, 날짜, 형변화 ... )



SELECT initcap('abc'); -- initcap : 첫글자만 대문자로 하겠다

select ename from emp;
select ename, initcap(ename)from emp;

select name, lower(name), upper(name)from student; -- lower : 모두 소문자, uppper : 모두 대문자

select name, length(name) from student; -- 길이를 재기

select Length('abcd'), octet_length('adcd'),
	   Length('한글'), octet_length('한글') -- 랭스는 글자 길이, 옥텍랭스는 글자의 크기 출력값은 각각 2 / 6 으로 나온다 한글은 한글자에 3바이트

-- emp 직원이름이 5글자 이상인 직원들은?
select *
from emp
where Length(ename) >= 5;

select '아침'||'점심',
concat('아침', '점심')

-- substr(대상값|컬럼, 시작지점, 자릿수)
select SUBSTR('abcdefg', 1, 3);
select substr(name, 3, 5) from student;

select 
	left('abcdefg',3), -- abc 왼쪽에서 세글자 
	right('abcdefg',3); -- efg 오른쪽에서 세글자

	--뒤에서 4번째부터 2글짜 -4, 2 xx
select 
	substr(right ('abcdefg', 4),1, 2)
	
--특정 대상의 시작위치
select
	'2026-02-14 10:11:36',
	strpos('2026-02-14 10:11:36', '-'), -- -의 위치가 어디에 있냐 가장 첫번째 위치를 알려줌
	position(':' in '2026-02-14 10:11:36'),
	substr('2026-02-14 10:11:36', 5+1),
	substr('2026-02-14 10:11:36', (strpos('2026-02-14 10:11:36', '-'))+1),
	strpos(substr('2026-02-14 10:11:36', (strpos('2026-02-14 10:11:36', '-')) + 1), '-'),
	strpos('2026-02-14 10:11:36', '-') + strpos(substr('2026-02-14 10:11:36', (strpos('2026-02-14 10:11:36', '-')) + 1), '-');
	-- 5                                            3
	-- 두번쨰 - 표시 위치값


-- split_part(대상값, 구분자, 몇번째)
select
	'2026-02-14',
	split_part('2026-02-14', '-', 1),
	split_part('2026-02-14', '-', 2),
	split_part('2026-02-14', '-', 3);


select 
	tel,
	split_part(tel,')', 1),
	strpos(tel,')'),
	substr(tel, 1, 3),
	substr(tel, 1, strpos(tel,')')-1)
from student;
--055)381-2158
--지역번호 추출

--LPAD RPAD 왼쪽 오른쪽 채우기

select
	LPAD('문자', 10, '-'),
	RPAD('abcd',8,'*'),
	LPAD(5::text,2,'0'), -- 숫자::text 문자형태로 변환
	LPAD(5::text,3,'0'),
	LPAD(19::text,2,'0');

-- 공백/특수문자 양쪽 제거
trim()

select
	'*'||trim(' abcd ')||'*',
	'*'||ltrim(' abcd ')||'*',
	'*'||rtrim(' abcd ')||'*',
	'*'||'abcd'||'*',
	ltrim('**abcd**', '*'),
	rtrim('//abcd//', '/');

--replace(대상,찾는값,바꿀값)

select
	replace('abcde', 'c', '!');

select
	birthday,
	replace(birthday::text, '-', '/')
from student;

/----------------/
숫자


select
	round(1.123), -- 1
	round(1.789), 
	round(1.789, 1), --소수점 1번쨰 자리수 까지 반올림 
	round(1.7892134, 3), 
	round(1.7892134, 0), --기본 값 
	round(3214.7892134, -1), --3210
	round(3214.7892134, -2), --3200
	trunc(1.7893414, 2),	-- 버림 1.78
	mod(15, 4), -- 나머지 연산자 3
	15%4,
	ceil(123.123), -- 가장 인접한 큰 정수 124
	floor(123.123), -- 가장 인접한 작은 정수 123
	power(2, 5) -- 제곱함수 32 2^5
	
	;

--주의사항 나누기
select
	7/2, --3 정수 / 정수 -> 결과도 정수(소수점 자리수 손실)
	7/2.0, --3.50000000000 실수형제시
	7::numeric/2 -- 3.50000000000000 자료형 변환
;

select
	Row_Number() Over() 행번호, 
	ceil(row_number() over()/3.0) 그룹번호,
	ceil(row_number() over()/4.0) 팀번호,
	empno,
	ename
from emp;

/*
	1 / 3.0 = 0.333 -> 1
	2 / 3.0 = 0.666 -> 1
	3 / 3.0 = 1.0 -> 1

	4 / 3.0 = 1.333 -> 2
	5 / 3.0 = 1.666 -> 2
	6 / 3.0 = 1.999 -> 2
*/

------------------
날짜

select
	current_date, --현재날짜
	now(), --현재 날짜 +시간
	current_timestamp
;

select
	age('2026-05-15', '2026-12-05'),
	age('2026-12-05', '2026-05-15'),
	'2026-12-05'::date - '2026-05-15'::date -- date는 날짜로 타입변환 날짜 - 날짜 연산
	--일수단위의 차이
;

--월단위
select
	extract(month from age('2026-12-05', '2026-5-15')),
	extract(month from age('2026-12-05', '2024-5-15')),
	extract(year from age('2026-12-05', '2024-5-15')),
	extract(day from age('2026-12-05', '2024-5-15')),
	extract(year from age('2026-12-05', '2024-5-15')) * 12 + extract(month from age('2026-12-05', '2024-5-15')),
	age(current_date,'2024-05-15')
;
	
select
	current_date + interval '3 months',
	current_date + interval '6 months',
	current_date + interval '9 months',
	current_date - interval '4 months',
	current_date + interval '3 years',
	current_date + interval '3 days',
	(current_date + interval '3 days')::date -- 시간을 제외하고 날짜만 남기기
	
;

select
	now(),
	current_timestamp,
	date_trunc('day', now()),
	date_trunc('month', now()),
	date_trunc('year', now()),
	current_date + 7, --date 타입의 일단위 계산이 기본값
	current_date + interval '7 days',
	date_trunc('month', current_Date + interval '1 months'), --다음날의 첫날
	((date_trunc('month', current_date)) - interval '1 day')::date --저번달의 마지막날
	(date_trunc('month', current_date))::date - 1 -- -1이 되는건 date타입이면 된다
;

select 
	hiredate,
	extract(year from hiredate), 
	extract(month from hiredate), 
	extract(day from hiredate),
	age(current_date, hiredate) -- 오늘기준 근속일
from emp;











