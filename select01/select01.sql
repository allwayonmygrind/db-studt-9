/*

1. Read 조회하기 -> Select

SELECT 조회대상(컬럼명) FROM 테이블명;
조회대상 전체컬럼 ALL : *

테이블 구조 확인 
pgAdmin -> 테이블정보 -> Properties -> Columns
*/

select *
from information_schema.columns
where table_name = 'emp';

select * from dept;
SELECT * FROM DEPT; --전체조회 대소문자 구분 X

select * from loan;

select * from emp;
select job from emp;
select ename, job from emp;
select ename, job hiredate from emp;


select
	ename,
	job,
	hiredate;
from emp;

-- 컬럼의 별명 지정
select 
	컬럼명,
	컬럼명 AS '컬럼별칭',
	컬럼명 컬럼별칭
from 테이블명;

select 
	empno AS "사원번호",
	ename "사원이름",
	job 직업,
	hiredate "고용일자"
from emp;

select
	empno empnumber,
	hiredate "empHireDate" -- 대소문자 표기하려면 ""을 붙여야함
from emp;

---------------------------------------------
조회시 리터럴 값 활용

select empno, ename, 123, '문자열' from emp; --- 123이랑 문자열이 리터럴 값
select 123, '문자열' from emp; -- 12개
select 123 number, '문자열' string from dept; -- 4개 이유는 없는 값은 그 테이블에 있는 값 만큼 보임

select * from dept;

-- from 없이 그냥 단독으로 select가능
select 123, '문자열';

select
	'문자문자' as "문자별칭",
	1+2+3+4 숫자덧셈;


-----------------------
--문자 이어붙이기
||

select '문자' || '이어붙이기' || '완료';

select * from dept;

select deptno, dname from dept;
select deptno || dname from dept;
select 
	'부서번호 :' || deptno as "부서번호", 
	'부서이름 :' || dname 부서이름
from dept;

-- concat 함수

select 
	concat('부서번호', deptno) deptno,
	concat('부서이름', dname, '입니다~') dname
from dept;

------------------------
-- distinct 중복제거
select * from emp;
select distinct job from emp;
select distinct(job) from emp;
select distinct job, deptno from emp;


