RDBMS postgresql
----------------------
join 조인

-> join 기준 -> 해당 기준을 연결하여 여러 테이블 데이터를 합쳐서 조회

select * from emp; 		--deptno 부서번호
select * from dept;		--부서정보 테이블 deptno 컬럼 식별자

select * 
from emp E,dept D
where                 --join 기준 조건
	E.deptno = D.deptno

select E.empno, E.ename, E.sal, D.deptno, D.deptno, D.dname, D.loc
from emp E,dept D
where E.deptno = D.deptno	;

select E.empno, E.ename, E.sal, D.deptno, D.deptno, D.dname, D.loc
from emp E inner join dept D
on E.deptno = D.deptno	;

-- emp dept 조인 + 부서번호가 20, 30 번 부서만 조회

select E.empno, E.ename, E.sal, D.deptno, D.deptno, D.dname, D.loc
from emp E,dept D
where E.deptno = D.deptno
and E.deptno in (20, 30);  --조인 조건 E 든 D든 아무곳에나 걸면됨	

select E.empno, E.ename, E.sal, D.deptno, D.deptno, D.dname, D.loc
from emp E inner join dept D
on E.deptno = D.deptno	;
where E.deptno in (20, 30);

--------------------------
select *
from emp e, dept d
-- 조인 조건 없음 -> 카티션 곱 결과가 무지막지하게 많이 나오게 됨 emp 12 dept 4 곱해져서 48개가 됨
;
--------------------------

select * from student;
select * from professor;

select s.name as "학생명", p.name as "교수명", s.studno, p.profno
from student s, professor p
where s.profno = p.profno;

select s.name as "학생명", p.name as "교수명", s.studno, p.profno
from student s inner join professor p
on s.profno = p.profno;


/*****-----------------*****/
inner join vs outer join

select s.name as "학생명", p.name as "교수명", s.studno, p.profno
from student s, professor p
where s.profno = p.profno; -- 얘네는 이너조인 

select count(*) --->15개
from student s, professor p
where s.profno = p.profno;

select count(*) from student; -->20명 profno가 null인게 5개 라서 5개 뺌
select count(*) from professor; --> 16명

-----
inner join --> 조인 기준에 따라서 합침 (profno 같은가?) -> profno null 이면 합침불가 -> 제외
(*inner join 시 null은 제외)

outer join --> 합치는 기준이 null인 데이터(행)도 그대로 보존해서 합침

select *
from student s left outer join professor p -- student 테이블 기준으로 테이블을 조인함 * 메인테이블에 뭘 둬야할지 항상 생각할 것
-- from student s right outer join professor p LEFT 대신 RIGHT를 사용해도 됨 오른쪽 테이블이 메인 테이블이 됨
on s.profno = p.profno;


--outer
select count(*) --> 15개 20명중 5개가 null
from student s, professor p
where s.profno = p.profno;

select count(*)         -->20개 20명중 5개가 null 보존 50개
from student s left outer join professor p
on s.profno = p.profno;

select count(*)         --> 22개 20명중 5개가 null 보존 50개
from professor p left outer join student s
on s.profno = p.profno;
-- 교수는 16명 -> 지도학생이 없는 (null) 보존 + 조인조건에 맞춰서 교수 데이터가 복제되면서 조인

select *
from professor p left outer join student s
on s.profno = p.profno
order by p.profno;

--지도학생이 없는 교수의 수는?

select count(*)
from professor p left outer join student s
on s.profno = p.profno
where s.studno is null;


---------------------
full outer join : 양쪽 모두 유지

select *
from professor p full outer join student s
on s.profno = p.profno
