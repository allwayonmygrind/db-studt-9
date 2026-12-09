select * from emp2

select
	empno as "사번",
	name as "이름",
	birthday as "생년월일",
	hobby as "취미",
	pay as "급여",
	(pay*1.5) as "성과금",
	split_part(emp_type, ' ', 1)|| ' family' as "직원분류",
	tel as "전화번호",
	case
		when pay between 35000001 and 45000000 then '하'
		when pay between 45000001 and 60000000 then '중'
		when pay >= 60000001 then '상'
		else '화이팅'
	end as "급여수준"
from emp2
where substring(birthday::text, 3 , 1) = '7' 
		and split_part(tel, ')', 1) in ('02' , '031')