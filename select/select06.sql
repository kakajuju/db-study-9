단일행함수 (일반함수)

null 값을 처리
조건에 따라서 처리

COALESCE -> 대상이 NULL일 때 기본값
COALESCE(대상, 기본값)
COALESCE(대상1, 대상2, 대상3...) NULL이 아닌 첫번째 값


SELECT
	sal,
	comm,
	(sal*12) + comm 연봉,	--null 때문에 계산이 잘 안됨
	COALESCE(comm, 0),
	(sal*12) + COALESCE(comm, 0) 연봉
FROM emp;


-- comm O 	sal*12 + comm
-- comm X 	sal*12

SELECT
	sal,
	comm,
	sal*12 + comm 
FROM emp
WHERE comm IS NOT NULL
UNION ALL
SELECT
	sal,
	comm,
	sal*12
FROM emp
WHERE comm IS NULL;

SELECT
	COALESCE(NULL, 10),
	COALESCE(5, 10),
	COALESCE(NULL, 10, 20, 30),
	COALESCE(NULL, NULL, 20, 30)
;


-- CASE문

CASE 대상
	WHEN 비교값 THEN 결과1
	WHEN 비교값 THEN 결과2
	WHEN 비교값 THEN 결과3 
	ELSE 결과4	--생략가능 -> NULL
END


CASE
	WHEN 조건 THEN 결과
	WHEN 조건 THEN 결과
	ELSE
END

SELECT
	CASE 10
		WHEN 1 THEN '1이다'		-- 10 == 1
		WHEN 5 THEN '5이다'		-- 10 == 5
		WHEN 10 THEN '10이다'	-- 10 == 10
		ELSE '모르겠다'
	END
;

SELECT
	CASE deptno
		WHEN 10 THEN '10번부서네'
		ELSE '10번부서가 아니네'
	END
FROM EMP;


--1,2 저학년
--3,4 고학년
SELECT
	grade,
	CASE grade
		WHEN 1 THEN '저학년'
		WHEN 2 THEN '저학년'
		WHEN 3 THEN '고학년'
		WHEN 4 THEN '고학년'
	END,
	CASE
		WHEN grade IN (1,2) THEN '저학년'
		WHEN grade BETWEEN 3 AND 4 THEN '고학년'
		ELSE '몇학년?'
	END "컬럼별칭",
	grade 학년,
	grade AS "학년"
FROM STUDENT;


SELECT 
	sal,
	comm,
	CASE
		WHEN comm is null THEN sal*12
		WHEN comm is not null THEN sal*12 + comm
	END 연봉,
	CASE comm
		WHEN null THEN sal*12	--comm = null	comm is null
		ELSE (sal*12 + comm)
	END 연봉	 -- 안되는 케이스
FROM emp;


SELECT 
	sal,
	CASE
		-- WHEN sal > 4000 THEN '엄청 많이받네'
		WHEN sal > 2000 THEN (
								CASE
									WHEN sal > 4000 THEN '엄청많이받네'
									ELSE '2천보단 많이 받네'
								END
							)
		ELSE '2000보다 적게 받네'
	END
FROM emp;