select
	empno
	,ename
	,to_char((sal*12) + comm , 'fm999,999,999') as "SALARY"
from emp
where ename = 'ALLEN';

------------

select 
	empno
	,ename
	,hiredate
	,(sal*12)+comm as "연봉"
	,round(((sal*12)+comm)*1.15) as "15% 인상"
from emp
where comm is not null;