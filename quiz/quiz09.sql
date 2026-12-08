-- 1.
-- Professor 테이블에서 201번 학과 교수들의 이름과 급여, bonus , 총 연봉을 아래와 같이 출력하세요.
-- 단 총 연봉은 (pay*12+bonus) 로 계산하고 bonus 가 없는 교수는 0으로 계산하세요.

SELECT *
FROM Professor;

SELECT
	name,
	pay,
	bonus,
	TO_CHAR(CASE
		WHEN bonus is null THEN pay*12
		WHEN bonus is not null THEN pay*12 + bonus
	END, 'FM999,999') "TOTAL"
FROM Professor
WHERE deptno = 201;


--셈
SELECT
	name,
	pay,
	bonus,
	pay*12 + bonus,
	pay*12 + COALESCE(bonus, 0) total,
	TO_CHAR(pay*12 + COALESCE(bonus, 0), 'FM999,999') total,
	TO_CHAR(CASE
		WHEN bonus is null THEN pay*12
		ELSE pay*12 + bonus
	END, 'FM999,999') "TOTAL",
	pay*12
	+ CASE
		WHEN bonus is null THEN 0
		ELSE bonus
	END
FROM Professor
WHERE deptno = 201;





-- 2.
-- 아래 화면과 같이 emp 테이블에서 deptno 가 30 번인 사원들을 조회하여
-- comm 값이 있을 경우 'Exist' 을 출력하고 comm 값이 null 일 경우 'NULL' 을 출력하세요.
SELECT *
FROM emp;

SELECT
	empno,
	ename,
	ROUND(comm),
	CASE
		WHEN comm is null THEN 'NULL'
		ELSE 'Exist'
	END "NVL2"
FROM emp
WHERE deptno = 30;


-- 셈
SELECT
	empno,
	ename,
	comm,
	CASE
		WHEN comm is null THEN 'NULL'
		ELSE 'Exist'
	END AS "NVL2"
FROM emp
WHERE deptno = 30;