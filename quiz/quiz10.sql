select 
	deptno,
	name,
	case
		when (deptno = 101 and name = 'Audie Murphy') then 'Best!'
		when (deptno = 101) then 'Good!'
	end,
	case
		when deptno = 101 then (case when name = 'Audie Murphy' then 'Best!' end)
	end
from professor;
---------------------------
select 
	deptno,
	name,
	case
		when (deptno = 101 and name = 'Audie Murphy') then 'Best!'
	end,
	case
		when deptno = 101 then (case 
									when name = 'Audie Murphy' then 'Best!' 
									else 'Good' 
								end)
		else null 
	end
from professor;
-------------------------------------
select 
	deptno,
	name,
	case
		when (deptno = 101 and name = 'Audie Murphy') then 'Best!'
		when (deptno = 101 and name != 'Audie Murphy') then 'Good!'
		else 'N/A'
	end,
	case
		when deptno = 101 then (case 
									when name = 'Audie Murphy' then 'Best!' 
									else 'Good' 
								end)
		else 'N/A'
	end
from professor;
-------------------------------
select 
	name,
	jumin,
	substr(jumin, 7, 1),
	case substr(jumin, 7, 1)
		when '1' then '남자'
		when '2' then '여자'
	end 성별
from student
where deptno1 = 101;
-------------------------------------
select 
	name,
	tel,
	substr(tel, 1, 3),
	case substr(tel, 1, 3)
		when '02)' then '서울'
		when '031' then '경기'
		when '051' then '부산'
		when '055' then '경남'
	end,
	substr(tel,1, strpos(tel,')')-1),
	split_part(tel, ')', 1),
	case split_part(tel, ')', 1)
		when '02' then '서울'
		when '031' then '경기'
		when '051' then '부산'
		when '055' then '경남'
	end
from student
where deptno1 = 101;