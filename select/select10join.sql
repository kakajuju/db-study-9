--조인 join 2

select * from student;
select * from professor;
select * from department;


select s.name, s.deptno1, d.dname, d.build
from student s, department d
where s.deptno1 = d.deptno;

select p.name, p.deptno, d.dname, d.build
from professor p, department d
where p.deptno = d.deptno;


--학생, 학생의 지도교수, 학생의 학과정보
select s.studno, s.name, p.profno, p.name, d.dname
from student s, professor p, department d
where s.profno = p.profno
 AND s.deptno1 = d.deptno;


select s.studno, s.name, p.profno, p.name, d.dname
from student s INNER JOIN professor p
	ON s.profno = p.profno
INNER JOIN department d
 ON s.deptno1 = d.deptno;


--학생이 101번 학과 다니는 학생
select s.studno, s.name, p.profno, p.name, d.dname, s.deptno1
from student s, professor p, department d
where s.profno = p.profno
 AND s.deptno1 = d.deptno
 AND s.deptno1 = 101;

/****************************************************/

1) 학생명, 학생학과번호, 학생의학과명, 교수명, 교수학과번호

select s.name, s.deptno1, d.dname, p.name, p.deptno
from student s, department d, professor p
where s.deptno1 = d.deptno
AND s.profno = p.profno;



1) 학생명, 학생학과번호, 교수명, 교수학과번호, 교수의 학과명

select s.name, s.deptno1, p.name, p.deptno, d.dname
from student s, department d, professor p
where s.profno = p.profno
AND p.deptno = d.deptno;



1) 학생명, 학생학과번호, 학생의학과명, 교수명, 교수학과번호, 교수의 학과명


select s.name, s.deptno1, ds.dname, p.name, p.deptno, dp.dname
from student s, professor p, department ds, department dp
where s.profno = p.profno	-- 학생 <--> 지도교수	(profno)
AND s.deptno1 = ds.deptno	-- 학생 <--> 학과정보	(deptno1 = deptno)
AND p.deptno = dp.deptno;	-- 교수 <--> 학과정보	(deptno)



/************************************/
조인
INNER JOIN
OUTER JOIN
--카타션곱 조인
--FULL OUTER JOIN


등가조인		: 조인 연결 조건 = 같다
비등가조인	: 조인 연결 조건 = 같다가아니아 다른 비교 조건으로 연결


select * from customer;
select * from gift;

point 누적점수 -> gift g_dtart 와 g_end 사이에 들어가는 기준으로 연결(사은품 수령)

--select *
select c.gname, g.gname
from customer c, gift g
-- where c.point >= g.g_start AND c.point <= g.g_end;
where c.point BETWEEN g.g_start AND g.g_end;



SELF JOIN
그냥 조인
table A, table B 조인
table A, table A 같은 테이블을 대상으로 조회 -> 셀프조인



select *
from emp;


select e1.empno, e1.ename, e1.mgr, e2.empno, e2.ename
from emp e1, emp e2
where e1.mgr = e2.empno;

-- null을 보존하려면 OUTER JOIN
select e1.empno, e1.ename, e1.mgr, e2.empno, e2.ename
from emp e1 LEFT OUTER JOIN emp e2
ON e1.mgr = e2.empno;



select *
from emp2;

select e1.empno, e1.name, e1.pempno, e2.empno, e2.name
from emp2 e1, emp2 e2
where e1.pempno = e2.empno;
