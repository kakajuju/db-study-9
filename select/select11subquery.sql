/******************/
서브쿼리 (Sub-Query)

SELECT	(쿼리 : 스칼라 서브쿼리)
FROM	(쿼리 : 인라인 뷰)
WHERE	(쿼리 : 서브쿼리)
;


SELECT * FROM EMP;

--20번 부서사람들만 조회
SELECT * FROM EMP
WHERE deptno = 20;


사번이 7844인 사원과 같은 부서 사람들 조회

SELECT * FROM EMP
WHERE deptno = 30;


SELECT * FROM EMP
WHERE deptno = (SELECT deptno 
				FROM EMP
				WHERE empno = 7844);


---------------------------------------------
SELECT * FROM emp2;
SELECT * FROM dept2;

-- 포항 사무실에서 일하는 직원 목록 조회

--JOIN
SELECT * 
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode
AND d.area = 'Pohang Main Office';


--서브쿼리
SELECT * 
FROM emp2
WHERE deptno IN (SELECT dcode
				FROM dept2
				WHERE area = 'Pohang Main Office');



-- 포항 사무실에서 일하는 직원 목록 조회 + 0001번 부서를 제외하고
SELECT * 
FROM emp2
WHERE deptno IN (SELECT dcode
				FROM dept2
				WHERE area = 'Pohang Main Office')
AND deptno <> '0001';



SELECT * 
FROM emp2
WHERE deptno IN (SELECT dcode
				FROM dept2
				WHERE area = 'Pohang Main Office'
					AND dcode <> '0001');

------------------------------------------------------

SELECT * 
FROM emp2
WHERE deptno IN (SELECT dcode
			  FROM dept2
			  WHERE area = 'Pohang Main Office'
				AND dcode  = deptno);


SELECT * 
FROM emp2
WHERE EXISTS (SELECT dcode
			  FROM dept2
			  WHERE area = 'Pohang Main Office'
				AND dcode  = deptno);


-- deptno 같은 이름을 가졌을때 별칭을 추가한다.
SELECT * 
FROM emp2 e2
WHERE EXISTS (SELECT dcode
			  FROM dept2
			  WHERE area = 'Pohang Main Office'
				AND deptno  = e2.deptno);

----------------------------------------------------------------
student

SELECT * FROM student;

> 학번 9513 학생의 키보다 작은 학생들 조회



SELECT height
FROM student
WHERE studno = 9513;

SELECT * 
FROM student
WHERE height < (SELECT height
				FROM student
				WHERE studno = 9513);

> 2학년 중 제일 많이 나가는 몸무게보다,
전체 학생들중 더 많이 나가는 학생 목록 조회

SELECT * 
FROM student
WHERE weight > (SELECT MAX(weight)
				FROM student
				WHERE grade = 2);


SELECT MAX(weight)
FROM student
WHERE grade = 2;

------------------------------------

ANY
ALL


--학년별 가장 큰몸무게
SELECT grade, MAX(weight)
FROM student
GROUP BY grade;


SELECT * 
FROM student
WHERE weight < ANY (SELECT MAX(weight)
				FROM student
				GROUP BY grade);

SELECT * 
FROM student
WHERE weight < ALL (SELECT MAX(weight)
				FROM student
				GROUP BY grade);

비교군 < ANY (58 81 83 82)		< 83 보다 작아야한다
비교군 < ALL (58 81 83 82)		< 58 보다 작아야한다
비교군 > ANY (58 81 83 82)		> 58 보다 커야한다
비교군 > ALL (58 81 83 82)		> 83 보다 커야한다

서브쿼리 결과
>> 내부에 존재하는가만 따짐 EXISTS
>> 단일행 비교  			(부등호)IN
>> 다중행 비교			IN, NOT IN, (부등호)ANY, (부등호)ALL
>> 다중컬럼 비교 (컬럼수에 맞춰서) = IN ...

------------------------------------------
각 한년별로 가장 큰 몸무게를 가진 학생들 조회

SELECT *
FROM student
WHERE (grade, weight) IN (SELECT grade, MAX(weight)		-- (58 81 83 82)
					FROM student
					GROUP BY grade);

----------------------------------
emp2 기준	전체 평균급요보다 많이 받는 직원들 조회


SELECT *
FROM emp2
WHERE pay > (SELECT AVG(pay)
				FROM emp2;)

-------------------------------------
emp2 특정 사람의 포지션의 평균급여
'AL Pacino' OR 19960101

SELECT position
FROM emp2
WHERE empno = 19960101;
-- WHERE name = 'AL Pacino'

SELECT ROUND(AVG(pay))
FROM emp2
WHERE position = (SELECT position
					FROM emp2
					WHERE empno = 19960101);


--emp2 기준,		각자 자기자신의 직급(position)의 평균급여보다 많이 받는 직원

SELECT * 
FROM emp2 a
WHERE pay > (SELECT ROUND(AVG(pay))
			FROM emp2 b
			WHERE b.position = a.position)
			-- WHERE position = 각자 자신의 포지션

SELECT ROUND(AVG(pay))
			FROM emp2 b
			WHERE b.position = 'Department head'


--emp2 기준	자신과 같은 고용형태(emp_type)의 평균급여보다 적게 받는 직원 목록 조회

SELECT * 
FROM emp2 a
WHERE pay < (SELECT AVG(pay)
			FROM emp2 b
			WHERE b.emp_type = a.emp_type);


SELECT AVG(pay)
			FROM emp2 b
			WHERE b.emp_type = 'Perment employee'


----------------------------------------------------------

-- selcect

사원이름 부서번호 부서이름

select * from emp2;
select * from dept2;


-- join
select e.name, e.deptno, d.dname
from emp2 e, dept2 d
where e.deptno = d.deptno;

-- Subquery
select e.name, e.deptno, (select dname
							from dept2
							where dcode = e.deptno)
from emp2 e;


select dname
from dept2
where dcode = '1004';

-------------------------------------------


select * from panmae;
select * from product;

-- 날짜, 상품코드, 상품명


-- JOIN

select
	pm.p_date, pm.p_code, pd.p_name
from panmae pm, product pd
where pm.p_code = pd.p_code;

-- Subquery
select
	pm.p_date,
	pm.p_code,
	(select p_name
		from product
		where p_code = 103)
from panmae pm;



select p_name
from product
where p_code = 103;

------------------------------------------------
-- from절 쿼리

select empno, ename, job, sal, comm
from emp;


select empno, ename, job --, sal, comm		from절에 속해있는 select 결과를 테이블(뷰)로 간주
from(
	select empno, ename, job
	from emp
	)
;


select
	-- empno, ename,
	enum, emp_name,
	job
from(
	select -- 컬럼 별칭 설정시, 외부 조회시 별칭을 컬럼명으로 인식
		empno enum,
		ename emp_name,
		job
	from emp
	)
;




select *
from(
	select
	pm.p_date, pm.p_code, pd.p_name
	from panmae pm, product pd
	where pm.p_code = pd.p_code
	)
;


--emp2 기준	자신과 같은 고용형태(emp_type)의 평균급여보다 적게 받는 직원 목록 조회

select emp_type, TRUNC(AVG(pay)) avg_pay
from emp2
group by emp_type


--select A.name, A.pay, B.avg_pay
select *
from
	emp2 A, (select emp_type, TRUNC(AVG(pay)) avg_pay
			from emp2
			group by emp_type) B
where A.emp_type = B.emp_type
AND A.pay < B.avg_pay;



--emp2 내 pay 내 emp_type 평균급여
select name, pay, emp_type, (select AVG(pay)
							from emp2
							where emp_type = A.emp_type
							)
from emp2 A;
