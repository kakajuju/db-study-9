emp2 dept2 테이블을 참고하여,

'AL Pacino'와 "같은 지역"에서
근무하는 직원들의 평균 연봉보다
많이 받는 직원들의 사번, 이름, 부서번호, 부서이름, 근무지역, 급여 를 출력하세요.


select * from emp2;
select * from dept2;


SELECT 
	e.empno 사번,
	e.name 이름,
	d.dcode 부서번호,
	d.dname 부서이름,
	d.area 근무지역,
	e.pay 급여
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode
AND e.pay > (
    SELECT avg(e2.pay)
    FROM emp2 e2, dept2 d2
    WHERE e2.deptno = d2.dcode
	and d.area = (
		SELECT d2.area
		FROM emp2 e2, dept2 d2
		WHERE e2.deptno = d2.dcode
		AND e2.name = 'AL Pacino'
));


-- 셈 ----------------------------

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
