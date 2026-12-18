-- 수업 복습용 예제 — 출처: https://github.com/Yong-jin/db-study-9/blob/main/quiz/quiz22.sql

emp2 dept2 테이블을 참고하여,

'AL Pacino'와 "같은 지역"에서
근무하는 직원들의 평균 연봉보다
많이 받는 직원들의 사번, 이름, 부서번호, 부서이름, 근무지역, 급여 를 출력하세요.

select * from emp2;

select * from dept2;


--알파치노 -> 어디부서 -> 어디지역 -> 지역에속한부서들 -> 직원들의 평균연봉 -> 그거보다 많이 받는 ~

select deptno from emp2
where name = 'AL Pacino';

select * from dept2;

select area from emp2 e, dept2 d
where e.name = 'AL Pacino'
AND e.deptno =d.dcode;



--사번, 이름, 부서번호, 부서이름, 근무지역, 급여
select empno, name, deptno, dname, area ,pay
from emp2 e, dept2 d
where pay > (
			select AVG(pay)
			from emp2
			where deptno IN (select dcode
								from dept2
								where area = (select area from dept2
												where dcode = (select deptno from emp2
																where name = 'AL Pacino'))))
AND e.deptno = d.dcode
;







