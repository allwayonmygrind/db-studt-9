select 
	studno
	,name
	,birthday
from student
where to_char(birthday::date, 'mm') = '01';

--------
select
	empno
	,ename
	,hiredate
from emp
where to_char(hiredate::date, 'mm') in ('01','02','03');