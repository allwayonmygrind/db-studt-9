select * from emp

select
	deptno as "부서번호",
	avg(sal) as "평균급여"
from emp
group by deptno
having avg(sal) >= 2000;

--------------------
select * from panmae

select
	p_date as "판매일자",
	sum(p_qty) as "판매수량",
	sum(p_total) as "판매금액"
from panmae
group by p_date
order by "판매일자";

---------------------

select 
	coalesce(p_date, '총 합계') as "판매일자",
	coalesce(p_code::text, '소계') as "상품코드",
	sum(p_qty) as "판매수량",
	sum(p_total) as "판매금액"
from panmae
group by rollup(p_date, p_code)
order by "판매일자", "상품코드";