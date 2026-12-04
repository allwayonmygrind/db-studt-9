
select 
	name || '''s ID :' || id  || ', WEIGHT is' || weight || 'kg' as "ID AND WEIGHT"
from student;

select 
	ename || '(' || job || '), ' || ename || '''' || job || '''' as "NAME AND JOB"
from emp;

select * from emp;

select
	ename || '''s sal is $' || sal  as "Name and Sal"
from emp;