단일행함수 (일반함수)

null 값을 처리
조건에 따라서 처리

coalesce -> 대상이 null 일 때 기본값
coalesce(대상, 기본값)
coalesce(대상1,대상2,대상3...) null이 아닌 첫번째 값

select
	sal,
	comm,
	(sal*12) + comm 연봉, -- null 때문에 계산이 안되기 때문에 coalesce를 쓰자
	(sal*12) + coalesce(comm, 0) 연봉 -- comm이 null이면 기본 값을 0으로 하겠다 라는 뜻
from emp; 

-- comm 0 sal*12 + commm
-- comm x sal*12

select
	sal,
	comm,
	sal*12 + comm
from emp
where comm is not null
union all
select
	sal,
	comm,
	sal*12
from emp
where comm is null;

select
	coalesce(null, 10),
	coalesce(5, 10),
	coalesce(null, 10, 20, 30), --10나옴
	coalesce(null, null, 20, 30) -- 1번째 null 보고 2번째 null 보고 20나옴
;

**CASE 문
case
	when 비교값 then 결과
	else 결과2 -- 생략가능 결과가 아무것도 걸리지 않으면 else가 생략됐으면 null 나올 수 있음
end

case
	when 조건 then 결과
	else
end

select
	case 10
		when 1 then '1이다'
		when 5 then '5다'
		when 10 then '10이다'
		else '모르겠다'
	end;

select 
	deptno,
	case deptno
		when 10 then '10번부서다'
		else '응아니야'
	end
from emp;

select
	grade,
	case grade
		when 1 then '저학년'
		when 2 then '저학년'
		when 3 then '고학년'
		when 4 then '고학년'
	end,

	case
		when grade in (1,2) then '저학년'
		when grade between 3 and 4 then '고학년'
		else '몰라이씨'
	end "컬럼별칭은 여기에"
from student;

select
	sal,
	comm,
	case
		when comm is null then sal*12
		when comm is not null then sal*12 + comm
	end "연봉",
	case comm
		when null then sal*12
		else (sal*12 + comm)
	end "연봉"
from emp;


select
	sal,
	case
		-- when sal > 4000 then '엄청 많이받네' 
		when sal > 2000 then ( 
								case
									when sal > 4000 then '엄청많이받네'
									else '2천보단 많이 받네'
								end
							) 
		else '2000보다 적게 받네'
	end
from emp;

