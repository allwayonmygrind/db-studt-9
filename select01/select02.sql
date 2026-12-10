-- select 컬럼 from 테이블;

조건 where 절
필터링 기능.

select ...
from ...
where ... 

select * from emp;

select * from emp where empno = 7369;

select *		--전체컬럼 조회
from emp		--emp 테이블에서
where sal > 2500; -- sal 값이 2500보다 큰 경우

select ename		--이름을 조회
from emp		--emp 테이블에서
where sal > 2500; -- sal 값이 2500보다 큰 경우

select *
from emp
where job = 'SALESMAN'

--부서번호가 10번인 사원들의 정보 조회
select *
from emp
where deptno = 10;

--부서번호가 10번이 아닌 사원정보
--10번 부서 아닌 다른부서 사람들 정보

select *
from emp
-- where deptno != 10;
where deptno <> 10; -- <>도 != 라는 의미로 쓸 수 있다

-- AND OR 
select *
from student
where weight >= 55;	-- 몸무게 55kg 이상

--몸무게 55kg ~ 70kg
select *
from student
where weight between 55 and 70 -- 55<=대상<=60
-- where weight >= 55 and weight <= 70

-- student 학생테이블 1~3 학년만 조회 (1,2,3,4)

select *
from student
where grade between 1 and 3
-- where grade >= 1 and grade <=3;
-- where grade = 1 or grade = 2 or grade = 3;
-- where grade <> 4;
-- where grade != 4;
where grade in (1,2,3) ---- in(2,4)

-- not
-- 2학년 4학년만 조회
select *
-- from student
-- where grade in (2,4);
-- where grade = 2 or grade = 4;
-- where grade != 1 and grade <> 3;
where grade not in (1,3)

-- 패턴 검색
like 패턴 검색(문자)
	% : 0~n개 아무갯수나
	_ : 해당 위치에 한개

select *
from emp
--where ename = 'SMITH';
where ename LIKE '%M%' 	-- 얘는 어디에 M이 이는 노 상관
where ename LIKE 'M%' 	-- 첫글자가 M으로 시작해서 뒤에 ~~
where ename LIKE '%M' 	-- ~~하다가 마지막 끝나는게 M
where ename like '__m%' -- 앞에 두 글자가 있고 세번쨰에 M이 있는 패턴

-- 만두 name      name like '%만두%' 만두국 튀김만두 김치만두국


-- null : 데이터가 없다 비어있다.

select * from emp;

select *
from emp
where comm is not null;
-- -where comm is null;
-- where comm = null; 비교 x



--날짜비교
미래일수록 큰값
과거일수록 작은값

1201
1202

select *
from emp
-- where hiredate = '1981-02-20';
where hiredate <= '1981-04-05';


--고용일자(취업일)
/*********************/
정렬
기본조회는 정렬(순서)이 보장되지 않는다
order by
order by 정렬기준컬럼 [asc(오름차순 | desc(내림차순)])]

select *
from emp;

select ...
from ...
order by ...

select *
from student
order by name asc;
--order by name; -- ASC 오름차순 기본 값

select *
from student
order by name desc;

--학년 내림차순 정렬 -> 이름과 학년만 조회
select name,grade 
from student
order by grade desc;

-- 1,2,3 학년 학생들만, 이름, 학년, 키 정보만 조회 키를 내림차순으로 조회
select name, grade, height
from student
where grade <> 4
order by height desc;

select name, grade, height
from student
order by height, grade; --키를 오름차순으로 정리하는데 같은 키를 가질경우 학년을 기준으로 정렬하겠다
-- order by grade desc, height;

select *
from student  -- date 날짜도 정렬 오름차순 작은 값 -> 큰 값 , 과거->미래 날짜 내림차순 미래->과거
--order by birthday asc;
order by birthday desc; 

--Null 정렬
select *
from emp
-- order by comm;
order by comm desc nulls last;

select *
from emp
order by comm nulls first;