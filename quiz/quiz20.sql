select
	p.profno,
	p.name,
	d.dname
from professor p, department d
where p.deptno = d.deptno
and p.hiredate = (select min(hiredate) from professor where deptno = p.deptno)
order by hiredate

----------------------------------

select
	name,
	position,
	pay
from emp2 e
where pay = (select max(pay) from emp2 where position = e.position)
order by pay;