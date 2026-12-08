-- --1.
-- emp 테이블에서 20 번 부서에 소속된 직원들의 이름과 3-4 번째
-- 글자만 '-' 으로 변경해서 출력하세요 .
select * from emp;

select
	ename,
	replace(ename, SUBSTR(ename, 3, 2), '--')
from emp
WHERE deptno = 20;

-- 셈

select
	ename,
	-- SUBSTR(ename, 1, 2),
	-- '--',
	-- SUBSTR(ename, 5)
	SUBSTR(ename, 1, 2) ||'--'||SUBSTR(ename, 5) "REPLACE",
	-- REPLACE('asdasdas', 'd', '!'),
	SUBSTR(ename, 3, 2),
	REPLACE(ename, SUBSTR(ename, 3, 2), '--') "REPLACE",
	OVERLAY(ename placing '--' from 3 for 2)
from emp
WHERE deptno = 20;

-- 덮어쓰기 OVERLAY(대상 placing 바꿀문자 from 시작위치 for 길이)



-- --2.
-- Student 테이블에서 1전공(deptno1)이 101 번인 학생들의 이름과
-- 주민등록번호를 출력하되 주민등록번호의 뒤 7자리는 ‘-’ 과 '/' 로 표시되게
-- 출력하세요.
select * from Student;

select
	name,
	jumin,
	LEFT(jumin,6)||replace(RIGHT(jumin, 7), RIGHT(jumin, 7), '-/-/-/-')
from Student
WHERE deptno1 = 101;


-- 셈

-- 주민번호 뒷자리를 '-/-/-/-'
select
	name,
	jumin,
	SUBSTR(jumin,1,6) || '-/-/-/-',
	REPLACE(jumin, RIGHT(jumin, 7), '-/-/-/-'),
	OVERLAY(jumin placing '-/-/-/-' from 3 for 2)
from Student
WHERE deptno1 = 101;




-- --3,
-- Student 테이블에서 아래 그림과 같이 1 전공이 102 번인 학생들의 이름과 전화번호, 전화번호에서 국번 부분만 ‘*’ 처리하여 출력하세요.
-- 단 모든 국번은 3자리로 간주합니다.
-- ++Option
-- 응용) 가운데 자리 숫자의 자리수에 맞춰서 *로 바꾸기
--   3자리 -> ***
--   4자리 -> ****
select * from Student;

select
	name,
	tel,
	SUBSTR(tel, 1, STRPOS(tel, ')'))||'***-'||split_part(tel, SUBSTR(tel, 1, STRPOS(tel, '-')), 2)
from Student
WHERE deptno1 = 102;


-- 셈
select
	name,
	tel,
	SUBSTR(tel, 1, 4)||'***-'||SUBSTR(tel, 8),
	REPLACE(tel, SUBSTR(tel, 5, 3), '***') REPLACE,
	-- split_part(tel, ')', 1) || ')' || '***' || split_part(tel, '-', 2), -- 이건 안됨!!
	SUBSTR(tel, 1, STRPOS(tel, ')'))||'***-'||split_part(tel, SUBSTR(tel, 1, STRPOS(tel, '-')), 2)
from Student
WHERE deptno1 = 102;


-- 가운데 자리수가 몇자리냐 !!! 3개 *** 4개 ****
select
	RPAD('123', 5, '0'),
	LPAD('123', 5, '*'),
	LPAD('*', 3, '*'),
	LPAD('*', 4, '*'),
	REPEAT('*', 10),
	REPEAT('*', 4),
	REPEAT('*', 3)

select
	tel,
	split_part(split_part(tel, ')', 2), '-', 1),
	LENGTH(split_part(split_part(tel, ')', 2), '-', 1)) "가운데자리수",
	STRPOS(tel, ')'),
	STRPOS(tel, '-'),
	STRPOS(tel, '-') - STRPOS(tel, ')') -1 "가운데자리수",
	SUBSTR(tel, STRPOS(tel, ')')+1),
	-- SUBSTR(대상, 1, -위치-1)
	-- SUBSTR(SUBSTR(tel, STRPOS(tel, ')')+1), 1, (-위치)-1)
	LENGTH(SUBSTR(SUBSTR(tel, STRPOS(tel, ')')+1), 1, STRPOS(STRPOS(tel, ')')+1, '-')-1))
from Student;

-- ++Option
-- 응용) 가운데 자리 숫자의 자리수에 맞춰서 *로 바꾸기
select
	name,
	tel,
	SUBSTR(tel, 1, STRPOS(tel, ')')) || REPEAT('*',STRPOS(tel, '-') - STRPOS(tel, ')') -1) || STRPOS(tel, '-')
from Student
WHERE deptno1 = 102;




-- --4.
-- Student 테이블에서 아래와 같이 deptno1 이
-- 101 번인 학과 학생들의 이름과 전화번호와 전화번호에서
-- 지역번호와 국번을 제외한 나머지 번호(끝 4자리 번호)를 * 로 표시해서 출력하세요.
select
	name,
	tel,
	SUBSTR(tel, 1, STRPOS(tel, '-'))||'****'
from Student
WHERE deptno1 = 101;


-- 셈
select
	name,
	tel,
	REPLACE(tel, RIGHT(tel, 4), '****'),
	split_part(tel, '-',1)||'-****',
	SUBSTR(tel, 1, STRPOS(tel, '-'))||'****'
from Student
WHERE deptno1 = 101;