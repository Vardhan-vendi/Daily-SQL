use vcube;

select * from emp;

select * from dept;
select * from emp where job = 'clerk' or sal > 2500;


select * from emp where sal = 800 or sal = 5000;
select * from emp where sal in (800,5000);


select * from emp where deptno in (10,20,30)order by deptno;

select * from emp where ename like 'A%';
select * from emp where ename like '%S';
select * from emp where ename like '_____';



select * from emp where ename like 'M%' and sal > 1000;




select * from emp where job in ( 'clerk','manager') and sal > 1000;







