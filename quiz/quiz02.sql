select * 
from emp
order by ename asc;

select *
from emp
order by deptno asc,sal desc;

select *
from emp
where sal >= 2000
order by sal desc;

select *
from student
where grade <> 1
order by birthday desc;