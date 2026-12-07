select *
from student

select 
	name as "이름",
	substr(birthday::text, 3, 2) as "년도",
	substr(birthday::text, 6, 2) as "월",
	substr(birthday::text, 9, 2) as "일"
from student;

select
	name,
	tel,
	strpos(tel,')') as "괄호위치"
from student
where deptno1 = 201;

select
	name,
	tel,
	strpos(tel,'3') as "첫3위치"
from student
where deptno1 = 101;

select
	name,
	tel,
	substr(tel, 1, strpos(tel,')')-1) as "지역번호"
from student
where deptno1 = 201;