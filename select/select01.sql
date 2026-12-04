1. Read 조회하기 -> Select

SELECT 조회대상(컬럼명) FROM 테이블명;
조회대상 전체컬럼 ALL : *

테이블 구조 확인
pgAdmin -> 테이블정보 -> Properties -> Columns

select *
from information_schema.columns
where table_name = 'emp';



select * from dept;
SELECT * FROM DEPT;		-- 전체조회	대소문자 구분 X

select * from fruit;
select * from loan;


select * from emp;
select job from emp;
select ename, job from emp;
select ename, job, hiredate from emp;


select
	ename,
	job,
	hiredate
from emp;


--컬럼의 별명 지정
select 
	컬럼명,
	컬럼명 AS "컬럼별칭",
	컬럼명 "컬럼별칭",
	컬럼명 컬럼별칭
from 테이블명;

select
	empno as "사원번호",
	ename "사원이름",
	job 직업,
	hiredate "고용일자"
from emp;

select
	empno empnumber,
	hiredate empHireDate,
	hiredate "empHireDate"	--대소문자 표기하려면 ""붙여서
from emp;

----------------------------------------------------------------
조회시 리터럴 값 활용

select empno, ename, 123, '문자열' from emp;

select 123, '문자열' from emp;

select 123 number, '문자열' string from dept;
select * from dept;

-- select * from asdf;	asdf라는 테이블은 없다


-- from 없이 그냥 단독으로 select 가능
select 123, '문자열';

select
	'문자문자' AS "문자별칭",
	1+2+3+4 숫자덧셈;


----------------------------------------
--문자 이어붙이기
||

select '문자' || '이어붙이기'|| '완료';

select * from dept;

select deptno, dname from dept;
select deptno || dname from dept;

select
	'부서번호: ' || deptno AS "부서번호",
	'부서이름: ' || dname 부서이름
from dept;

-- concat 함수

select 
	concat('부서번호', deptno) deptno,
	concat('부서번호:', dname, '입니다~') dname
from dept;

------------------------------------------
-- distinct 중복제거
select * from emp;
select job from emp;

select distinct job from emp;

select distinct(job) from emp;

select distinct job, deptno from emp;	--셋트로 보고 중복 제거

