
select 
	name,
	position,
	pay
from emp2
where pay > (select min(pay) from emp2 where position = 'Section head')
order by pay desc;

----------------------------

select
	name,
	grade,
	weight
from student
where weight < (select min(weight) from student where grade = 2)

------------------------------

select
    d.dname,
    e.name,
    e.pay
from emp2 e, dept2 d
where e.deptno = d.dcode
and e.pay < all (
    select avg(pay)
    from emp2
    group by deptno
);

