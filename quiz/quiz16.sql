--1--
select * from student;
select * from department;

select
	s.name as "STU_NAME",
	s.deptno1 as "DEPTNO1",
	d.dname as "DEPT_NAME"
from student s, department d
where s.deptno1 = d.deptno
order by deptno1;

--------------------------------
--2--
select
	e.name,
	e.position,
	to_char(e.pay, '999,999,999,999') as "PAY",
	p.s_pay as "LOW PAY",
	p.e_pay as "HIGH PAY"
from emp2 e, p_grade p
where e.position = p.position

--------------------------------
--3--

select
	e.name,
	(2010 - (to_char(e.birthday::date, 'yyyy')::numeric)) + 1 as "한국나이",
	e.position as "지금포지션",
	p.position as "그 나이에 맞는 포지션"
from emp2 e, p_grade p
where (2010 - (to_char(e.birthday::date, 'yyyy')::numeric)) + 1 between p.s_age and p.e_age
order by "한국나이"

--------------------------------
--4--

select
	c.gname,
	c.point,
	g.gname
from customer c, gift g
where c.point > g.g_start and g.gname = 'Notebook'

-------------------------------
--5--

select
	profno,
	name,
	hiredate,
	rank() over (order by hiredate) -1 AS "COUNT"
from professor
order by "COUNT";
---------------------------------
--6--

select
	empno,
	ename,
	hiredate,
	rank() over (order by hiredate) -1 AS "COUNT"
from emp
order by "COUNT";





