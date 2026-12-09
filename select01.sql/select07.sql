-----------------------
복수행(다중행) 함수 (집계처리)

count(대상) 갯수세기

select *
from emp;

select count(*)
from emp;

count(대상)  대상에 따라서 갯수가 계산 (null 제외)
			* 전체 , 기본키(Primary Key, PK - 중복X유니크값, null이 아닌 값 존재)

select
	count(empno),
	count(ename),
	count(empno),
	count(mgr),
	count(comm)
from emp;

select
	count(*)
from emp
where comm is null;

-- student 4학년 학생 몇명?
select
	count(*)
from student
where grade = 4;

수치 집계
sum / avg / max / min / stddev / variance

select
	count(*), sum(sal), sum(comm)
from emp;

--총 직원수, 전체급여 합계, 전체 성과금 합계

--10 20 부서에 총 직원수, 전체급여 합계
select count(*), sum(sal), '1020부서' --리터럴 값
from emp
where deptno in (10, 20);

select 
	count(height),
	count(studno),
	sum(height),
	avg(height),
	max(height),
	min(height),
	stddev(height), --표준편차
	variance(height) -- 분산
from student;

/*----------------------*/
그룹화 group by

select ...
from ...
where ...
group by 컬럼대상을지정(지정된 컬럼으로 그룹지어서 계산)
		  * GROUP BY 에 지정한 컬럼 -> select 조회로 사용 가능
having -- group by랑 세트로 나와야함
order by ...

--학생들 학년별 평균키
select '1학년',avg(height)
from student
where grade = 1
union all
select '2학년',avg(height)
from student
where grade = 2
union all
select '3학년', avg(height)
from student
where grade = 3
union all
select '4학년', avg(height)
from student
where grade = 4;

select grade, avg(height) --group by에 사용한 grade는 사용가능하나 name 같이 쓰지 않은 값은 사용불가함
from student
group by grade;

select grade, avg(height) 
from student
group by grade
order by grade;

select grade, avg(height), count(*), avg(weight)
from student
group by grade
order by grade;

select
	studno, count(*)
from student
group by studno;

-- 1,2,3 학년만 학년별 평균키 학년기준 내림차순 정렬

select 
	grade, avg(height)
from student
where grade in (1,2,3)
group by grade
order by grade desc;


emp
1) 급여가 2000 이상인 직원들 대상, 부서별 평균급여
2) 부서별 평균급여가 2000 이상인 부서의 부서별 평균급여

select 
	deptno, avg(sal)
from emp
where sal >= 2000
group by deptno;

select
	deptno, avg(sal)
from emp
--where avg(sal) >= 2000 group by 및 집계함수 결과는 where에서 비교 불가능
group by deptno
having avg(sal) >= 2000; -- group by 집계 결과 -> 조건 having 절에서 가능

student
학생 학년별 평균 몸무게
평균몸무게가 65키로 이상만

select
	grade, avg(weight)
from student
-- where 
group by grade
having avg(weight) >= 65;

student
4학년을 제외하고
학생 학년별 평균 몸무게
평균 몸무게가 65키로 이상만
학년별 오름차순 정렬

select
	grade, avg(weight)
from student
where grade <> 4 
group by grade
having avg(weight) >= 65
order by grade;

select
	deptno, avg(sal)
from emp
group by deptno;

select job, avg(sal)
from emp
group by job;

select deptno, job, avg(sal)
from emp
group by deptno, job
order by job, deptno desc;
