select * from emp

select 
	avg(sal)
from emp;

----------

select 
	avg(sal)
from emp
where deptno = 30;

------------

select
	deptno, avg(sal)
from emp
group by deptno;

----------------

select
	deptno, count(*), avg(sal) as"평균급여"
from emp
group by deptno;

---------------

select
	job, avg(sal)
from emp
group by job;

----------------

select
	job, max(sal) as "가장 높은 급여"
from emp
group by job;

---------------------

select
	deptno, max(sal) as "가장 높은 급여"
from emp
group by deptno;