select
name,
pay, 
bonus,
pay*12 + bonus,
pay*12 + COALESCE(bonus, 0) total,
TO_CHAR(pay*12 + COALESCE(bonus, 0), '999,999') total,
CASE
    WHEN bonus is null THEN pay*12
    ELSE pay*12 + bonus
END,
pay*12
+ CASE
    WHEN bonus is null THEN 0
    ELSE bonus
END
from Professor;

select
empno,
ename,
comm,
CASE WHEN comm is NULL THEN 'NULL'
    ELSE 'Exist'
END AS "NVL2"
from emp
where deptno = 30;