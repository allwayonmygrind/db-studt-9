
select
	d.dname,
	s.height as "Max Height",
	s.name,
	height
from student s, department d
where s.deptno1 = d.deptno
and s.height = (select max(height) from student where deptno1 = s.deptno1)
order by height;

------------------------

select
	grade,
	name,
	height,
	(select round(avg(height), 1) from student where grade = s.grade) as "Avg_Height"
from student s
where s.height > (select avg(height) from student where grade = s.grade)
order by grade, height