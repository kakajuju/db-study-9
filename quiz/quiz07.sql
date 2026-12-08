
-- 1.
-- Student 테이블의 birthday 컬럼을 사용하여 생일이 1월인 학생의 이름과 birthday 를 출력하세요.
select * from Student;

select
	name,
	birthday
from Student
WHERE extract('month' from birthday) = 01;


--셈
select * from Student;

select
	name,
	birthday,
	SUBSTR(birthday::text, 6, 2),
	TO_CHAR(birthday, 'MM'),		--문자	'01'
	extract('month' from birthday)	--숫자	1
from Student
WHERE extract('month' from birthday) = 1;
-- WHERE TO_CHAR(birthday, 'MM') = '01';




-- 2.
-- emp 테이블의 hiredate 컬럼을 사용하여 입사일이 1,2,3 월인 사람들의 사번과 이름, 입사일을 출력하세요.
select * from emp;

select
	empno,
	ename,
	TO_CHAR(hiredate, 'YY/MM/DD')
from emp
WHERE extract('month' from hiredate) IN (1,2,3);

--셈
select
	empno,
	hiredate
from emp
WHERE extract('month' from hiredate) IN (1,2,3);