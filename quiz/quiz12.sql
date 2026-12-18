select * from student

select 
	name
	,jumin
	,birthday
	,to_char(birthday,'q')||'분기' as "분기"
from student;

---------
select * from emp

select
	empno
	,ename
	,sal
	, case 
		when sal between 1 and 1000 then 'Level 1'
		when sal between 1001 and 2000 then 'Level 2'
		when sal between 2001 and 3000 then 'Level 3'
		when sal between 3001 and 4000 then 'Level 4'
		when sal >= 4001 then 'Level 5'
	end as "급여등급"
from emp
order by "급여등급";