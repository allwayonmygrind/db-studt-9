--서브쿼리2


행번호 : row_number() over()
행번호 : row_number() over(order by 기준)


select 
row_number() over(),
studno,
name
from student
-- where row_number < 5;
-- where grade = 4;

select *
from (
	select 
		row_number() over(),
		studno,
		name
	from student
)
where row_number < 5;

select 
	row_number() over(),
	studno,
	name
from student
limit 5; -- 몇개만 자른다

select 
	row_number() over(order by height) row_number,
	studno,
	name	
from student
limit 5 offset 5;  -- limit은 5개 제한 offset은 5개 건너뛰기 6 7 8 9 10 나옴

-- 페이징 공식 limit 한페이지에보여줄갯수 offset (페이지번호 - 1) * 한페이지에 보여줄 갯수
--							10				1
--							10				2
--							10				3			


--학생들 -> 3명씩 한팀 -> 팀별로 조회

select *
from(
select
	row_number() over() row_number,
	ceil(row_number() over()/ 3.0 )team,
	studno,
	name,
	height
from student
)
where team = 3;

/*-----------------------*/
group by 집계 + subquery

부서별로 최대 급여

select ename, sal, deptno, Max(sal) -- ename, sal 집계기준도 아니고 집계결과 + 일반컬럼 같이 조회
from emp
group by deptno, ename; --목적에 맞는 그룹화아님

select deptno, Max(sal)
from emp
group by deptno; 

이름, 급여, 부서, 부서별 최대급여
select A.ename, A.sal, A.deptno, B.max_sal
from emp A, (
	select deptno, Max(sal) max_sal
		from emp
		group by deptno) B
where A.deptno =  B.deptno

select A.ename, A.sal, A.deptno, (select max(sal) from emp B where B.deptno = A.deptno) as "max_sal" 
from emp A

부서번호, 부서이름, 부서별 최대급여

select * from emp;
select * from dept;

--join
select A.deptno, A.dname, B.max_sal
from dept A,
(select deptno, max(sal) max_sal
	from emp
	group by deptno) B
where A.deptno = B.deptno;

--subquery
select deptno, max(sal) max_sal, (select dname from dept where deptno = e.deptno)
	from emp e
	group by deptno

select deptno, dname, max(sal)
from (
	select e.deptno, d.dname, e.sal
		from emp e, dept d
		where e.deptno = d.deptno
	)
group by deptno, dname

