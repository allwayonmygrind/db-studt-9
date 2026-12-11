--1--

select
	s.name,
	s.deptno1,
	d.dname
from student s, department d
where s.deptno1 = d.deptno
and s.deptno1 = (select deptno1 from student where name = 'Anthony Hopkins')

--------------------------
--2--

select
	p.name,
	p.hiredate,
	d.dname
from professor p, department d
where p.deptno = d.deptno
and p.hiredate > (select hiredate from professor where name = 'Meg Ryan')
order by hiredate;

--------------------------
--3--

select
	name,
	weight
from student 
where weight > (select avg(weight) from student where deptno1 = 201)
order by weight;

----------------------------------------
--4--

select
	empno,
	name,
	deptno
from emp2 
where deptno in (select dcode from dept2 where area = 'Pohang Main Office');


