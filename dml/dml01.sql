------------------------------------
dml 테이블 내부의 데이터 조작

데이터(행단위) -> 컬럼값

저장	insert
수정	update
삭제	delete
병합	merge

insert into 테이블명 (컬럼명, 컬럼명, ...)
value (데이터값, 데이터값, 데이터값 ...)

--전체 컬럼에 데이터 저장 + 컬럼 순서에 맞춰서 저장 -> 컬럼명 생략 가능
--컬럼 갯수가 맞지 않으면 -> 컬럼 순서대로 앞에서부터 저장, 나머지는 기본값
insert into 테이블명
values (데이터 값, 데이터 값, 데이터 값 ...)

select * from new_table1

insert into new_table1 (no, name, birth)
values (1, 'name1', current_date);

insert into new_table1 (no, name, birth)  -- 컬럼 / 값 순서도 다르고, 컬럼 타입도 달라서 작동하지 않음
values ('name1', 1, current_date);  -- 저장불가

insert into new_table1 (name, no, birth) -- 처럼 컬럼 순서를 바꿔주면 작동하긴함  
values ('name1', 1, current_date); 

insert into new_table1 (name, no, birth) 
values ('name3', 3, '2020-02-25'); -- to_date() ::date 날짜자동타입변환

select * from new_table1

insert into new_table1   --no, name, birth
values (4, 'name4', current_date);

insert into new_table1   --no, name, birth
values (5, 'name5');   -- 값을 넣지 않고 insert하면 [null]이 들어감

insert into new_table1   --no, name, birth
values (6, 'name6', null)  --이게 정석

--여러데이터를 한번에 저장
insert into new_table1
values 
	(7, 'name7', null),
	(8, 'name8', current_date),
 	(9, 'name9', '2021-12-31'); ---세개가 쫘르륵 들어감

-------------------------------------------
데이터 복사

다른 테이블에 있는 데이터를 조회 -> 데이터 복사

select * from new_table1;
select * from new_table2;	

insert into new_table2 (no, name, birth)
select no, name, birth from new_table1

insert into new_table2 (no, name, birth)
select no, name, birth from new_table1
where no < 5

insert into ner_table2 (nom name, birth)
select 10, 'name10', current_date

-----------------------------------------------
데이터 수정 update

update 테이블명
set 
	컬럼명 = 값,
	컬럼명 = 값,
	컬럼명 = 값
where 조건;

--dept2 복사 -> dept3
select * from dept3;

seoul Branch Office -> Incheon Branch Office

update dept3
set area = 'Incheon Branch Office'
where area = 'Seoul Branch Office'

Sales Team -> Sales First Team

update dept3
set dname = 'Sales First Team'
-- where dname = 'Sales1 Team'
where dcode = '1008'
-- select * from dept
-- delete update 처리 할 때 -> 타겟을 명확하게 지정하고 진행 -> 식별자|기본키|pk 역할 컬럼을 기준으로 처리
-- 조건을 누락하면 전체 데이터가 다 적용됨 주의!!!!!!!!!

--테이블 복사
create table professor2
as
select * from professor;

select * from professor;
> bonus를 받는 교수들의 보너스 금액을 + 100원  (100원 인상)

select * from professor2

update professor2
--set bonus = 200 x 모든 애들을 200으로 설정하겠다
set bonus = bonus + 100
-- select *
where bonus is not null;

교수번호 1001 인사람 bonus 10만원 더 인상

update professor2
set bonus = bonus + 10
where profno = 1001;

------------------------------------
tcl
transaction

begin		트랜잭션 시작
commit		확정
rollback	취소(되돌리기)

pgAdmin 툴로 접근. sql 쿼리 실행. 기본값 auto commit

begin -> commit
begin -> rollback

1) rollback

select * from new_table2;

begin;
insert into new_table2 (no, name, birth) values (11, 'name11', current_date);
select * from new_table2;
rollback;
select * from new_table2;

2) commit 

begin;
insert into new_table2 (no, name, birth) values (12, 'name11', current_date);
select * from new_table2;
commit;
rollback;
select * from new_table2;

3) DDL 테이블 생성/수정/삭제

begin;
drop table new_table2;		-- drop table rollback -> Postgresql제공, 다른 프로그램은 롤백이 안됨
rollback;
select * from new_table2

/************************************/
데이터 삭제
delete

delete from 테이블명
where 조건;

select *
from dept3;

delete 
from dept3
where dcode = '0001';

begin ;
select *
-- delete 
from dept3
where dcode = '0001';
rollback;

--삭제
truncate vs delete
delete		: DML 	where조건 적용후 삭제가능		특정행만 삭제	상대적으로 느림
truncate	: DDL 	전체포맷삭제					전체초기화		빠름
*트렌잭션 적용시 rollback 가능 (오라클 DB의 경우 truncate 적용시 바로 적용)







