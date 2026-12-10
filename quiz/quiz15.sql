select * from student;
select * from score;
select * from hakjum;

select 
	st.studno as "학번",
	st.name as "이름",
	s.total as "점수",
	h.grade as "학점"
from student st, score s, hakjum h
where st.studno = s.studno 
and s.total between h.min_point and h.max_point;

-----------------------

select 
	st.studno as "학번",
	st.name as "이름",
	s.total as "점수",
	h.grade as "학점"
from student st, score s, hakjum h
where st.studno = s.studno and st.deptno1 in (101, 102)
and s.total between h.min_point and h.max_point;

------------------------
select * from student;
select * from department;
select * from professor;

select
	s.name,
	s.grade,
	p.name,
	p.deptno,
	d.dname
from student s, department d, professor p
where s.profno = p.profno
and p.deptno = d.deptno
and p.deptno <> 301;