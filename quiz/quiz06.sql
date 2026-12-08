select 
	ename
	,overlay(ename placing '--' from 3 for 2)
from emp;

--------

select 
	name
	,overlay(jumin::text placing '-/-/-/-' from 7 for 7)
from student
where deptno1 = 101;

------------

select 
	name
	,tel
	,overlay(tel::text placing '***' from strpos(tel,')')+1 for 3)
from student
where deptno1 = 102;

------------

select 
	name
	,tel
	,overlay(tel::text placing '****' from strpos(tel, '-')+1 for 4)
from student
where deptno1 = 101
