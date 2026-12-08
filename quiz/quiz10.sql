-- 1.
-- professor 테이블에서 교수의 이름과 부서번호를 출력하고
-- 101 번 부서 중에서 이름이 "Audie Murphy" 교수에게 "BEST!" 라고 출력하고
-- 101번 부서 중에서 이름이 "Audie Murphy" 교수가 아닌 나머지에는 NULL 값을 출력하세요.
-- 만약 101 번 외 다른 학과에 "Audie Murphy" 교수가 있어도 "BEST!" 가 출력되면 안됩니다.
SELECT * 
FROM professor;

SELECT
	deptno,
	name,
	CASE
		WHEN deptno = '101' THEN (
								CASE
									WHEN name = 'Audie Murphy' THEN 'BEST!'
									ELSE 'NULL'
								END)
		ELSE 'NULL'
	END
FROM professor;

-- 2.
-- professor 테이블에서 교수의 이름과 부서번호를 출력하고 101 번 부서 중에서 이름이 "Audie Murphy" 교수에게
-- 비고란에 “BEST!”라고 출력하고 101번 학과의 "Audie Murphy" 교수 외에는 비고란에
-- “GOOD!”을 출력하고 101번 교수가 아닐 경우는 비고란이 공란이 되도록 출력하세요.
SELECT
	deptno,
	name,
	CASE
		WHEN deptno = '101' THEN (
								CASE
									WHEN name = 'Audie Murphy' THEN 'BEST!'
									ELSE 'GOOD!'
								END)
		ELSE 'NULL'
	END
FROM professor;

-- 3.
-- professor 테이블에서 교수의 이름과 부서번호를 출력하고 101 번 부서 중에서
-- 이름이 "Audie Murphy" 교수에게 비고란에 “BEST!” 이라고 출력하고
-- 101번 학과의 "Audie Murphy" 교수 외에는 비고란에 “GOOD!”을 출력하고
-- 101번 교수가 아닐 경우는 비고란에 "N/A" 을 출력하세요.
SELECT
	deptno,
	name,
	CASE
		WHEN deptno = '101' THEN (
								CASE
									WHEN name = 'Audie Murphy' THEN 'BEST!'
									ELSE 'GOOD!'
								END)
		ELSE 'N/A'
	END
FROM professor;



-- 4.
-- Student 테이블을 사용하여 제 1 전공 (deptno1) 이 101 번인 학과 학생들의 이름과 주민번호,
-- 성별을 출력하되 성별은 주민번호(jumin) 컬럼을 이용하여
-- 7번째 숫자가 1일 경우 '남자' , 2일 경우 '여자' 로 출력하세요.
SELECT
	name,
	jumin,
	CASE
		WHEN (SUBSTR(jumin, 7, 1))::int = 1 THEN '남자'
		ELSE '여자'
	END
FROM Student
WHERE deptno1 = 101;

-- 5.
-- Student 테이블에서 1 전공이 (deptno1) 101번인 학생의 이름과 연락처와 지역을 출력하세요.
-- 단,지역번호가 02 는 "SEOUL" , 031 은 "GYEONGGI" , 051 은 "BUSAN" , 052 는 "ULSAN" , 055 는 "GYEONGNAM"입니다.
SELECT
	name,
	tel,
	CASE
		WHEN split_part(tel, ')', 1)::int = 02 THEN 'SEOUL'
		WHEN split_part(tel, ')', 1)::int = 031 THEN 'GYEONGGI'
		WHEN split_part(tel, ')', 1)::int = 051 THEN 'BUSAN'
		WHEN split_part(tel, ')', 1)::int = 055 THEN 'GYEONGNAM'
		ELSE '어딘가'
	END 지역명
FROM Student
WHERE deptno1 = 101;