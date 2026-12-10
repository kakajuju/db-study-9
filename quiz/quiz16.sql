-- 1. 학생 테이블 (student) 과 학과 테이블 (department) 테이블을 사용하여 학생이름, 1전공학과번호(deptno1) ,
-- 1전공 학과 이름을 출력하세요.
select * from student;
select * from department;

select s.name "STU_NAME", s.deptno1, d.dname "DEPT_NAME"
from student s, department d
where s.deptno1 = d.deptno;



-- 2. emp2 테이블과 p_grade 테이블을 조회하여
-- 현재 직급이 있는 사원의 이름과 직급, 현재 연봉,
-- 해당 직급의 연봉의 하한금액과
-- 상한 금액을 아래 결과 화면과 같이 출력하세요.
-- emp2 = name, position, pay
-- p_grade  = s_pay, e_pay
select * from emp2;
select * from p_grade;

select
	e.name,
	e.position,
	TO_CHAR(e.pay, 'FM9,999,999,999'),
	TO_CHAR(g.s_pay, 'FM9,999,999,999'),
	TO_CHAR(g.e_pay, 'FM9,999,999,999')
from emp2 e LEFT OUTER JOIN p_grade g
ON e.position = g.position
WHERE e.position is not null;

-- 셈
select
	e.name 이름,
	e.position 직급,
	TO_CHAR(e.pay, 'FM9,999,999,999') 현재연봉,
	TO_CHAR(p.s_pay, 'FM9,999,999,999') 하한금액,
	TO_CHAR(p.e_pay, 'FM9,999,999,999')	상한금액
-- from emp2 e, p_grade p
-- WHERE e.position = p.position
from emp2 e LEFT OUTER JOIN p_grade p
ON e.position = p.position
WHERE e.position is not null;


-- 3. Emp2 테이블과 p_grade 테이블을 조회하여
-- 사원들의 이름과 나이, 현재 직급 , 예상 직급 을 출력하세요.
-- 예상 직급은 나이로 계산하며 해당 나이가 받아야 하는 직급을 의미합니다.
-- 나이는 '2010-05-30'을 기준으로 하되 가능하면 trunc 로 소수점 이하는 절삭해서 계산하세요.
-- 99년생은 2010-05-30 - 1999 +1
select * from emp2;
select * from p_grade;

select
	e.name,
	2010 - (TO_CHAR(e.birthday, 'YYYY'))::int +1 한국나이,
	e.position,
	e.position 
from emp2 e LEFT OUTER JOIN p_grade g
ON e.position = g.position
order by 한국나이;

-- 셈
-- 기준년도 - 태어난년도 +1 = 한국나이
select
	e.name,
	-- 2010 - TO_CHAR(e.birthday, 'YYYY')::int +1 한국나이,
	2010 - extract('year' from e.birthday) +1 ,
	e.position,
	p.position
from emp2 e, p_grade p
-- ON e.position = p.position
WHERE (2010 - TO_CHAR(e.birthday, 'YYYY')::int +1 ) BETWEEN p.s_age AND p.e_age;

-- 만나이 계산?
--생일 일자까지 계산
select
	birthday,
	'2010-05-30'::date,
	TO_DATE('2010-05-30', 'YYYY-MM-DD'),
	'2010-05-30'::date - birthday,
	('2010-05-30'::date - birthday) / 365.0,
	TRUNC(('2010-05-30'::date - birthday) / 365.0),
	('2010-05-30'::date - birthday) / 365,
	AGE('2010-05-30'::date, birthday),
	extract('year' from AGE('2010-05-30'::date, birthday))
from emp2;



-- 4 . customer 테이블과 gift 테이블을 Join하여 고객이 자기 포인트보다 낮은 포인트의 상품 중 한가지를
-- 선택할 수 있다고 할 때 Notebook 을 선택할 수 있는 고객명과 포인트, 상품명을 출력하세요.
-- where로 Notebook만 필터
select * from customer;
select * from gift;

select
	c.gname,
	c.point,
	g.gname
from customer c LEFT OUTER JOIN gift g
ON c.point BETWEEN 600001 AND 1000000
where g.gname = 'Notebook';

-- 셈

select
	c.gname,
	c.point,
	g.gname
from customer c , gift g
where c.point BETWEEN g.g_start AND g.g_end
-- where g.gname = 'Notebook';
AND g.gno = 7;

-- 방법1
select
	-- *
	c.gname,
	c.point,
	g.gname
from customer c , gift g
WHERE c.point >= g.g_start
AND g.gno = 7
order by c.gno, g.gno;

-- 방법2
select
	-- *
	c.gname,
	c.point,
	'Notebook' gname -- g.gname
from customer c , gift g
WHERE c.point BETWEEN g.g_start AND g.g_end
AND g.gno >= 7;




-- 5. professor 테이블에서 교수의 번호, 교수이름, 입사일, 자신보다 입사일 빠른 사람 인원수를 출력하세요.
-- 단 자신보다 입사일이 빠른 사람수를 오름차순으로 출력하세요.
-- count = 몇등이냐
select * from professor;

select 
	profno,
	name,
	TO_CHAR(hiredate, 'YY/MM/DD'),
	count(num),
	TO_CHAR(CURRENT_DATE, 'YYYYMMDD')::int-TO_CHAR(hiredate, 'YYYYMMDD')::int
from professor
order by hiredate, profno desc;

-- 셈
select COUNT(*)
from professor
WHERE hiredate < '1987-01-30';

-- 작업 순서 [1]--
select *
from professor p1, professor p2 
where p1.hiredate > p2.hiredate;

-- 작업 순서 [2]--
select
	p1.profno, p1.name, p1.hiredate,
	p2.profno, p2.name, p2.hiredate
from professor p1, professor p2 
where p1.hiredate > p2.hiredate;

-- 작업 순서 [3]--
select
	p1.profno, p1.name, p1.hiredate, COUNT(*)
from professor p1, professor p2 
where p1.hiredate > p2.hiredate
group by p1.profno, p1.name, p1.hiredate
order by p1.hiredate;

-- 작업 순서 [4]--
select
	p1.profno, p1.name, p1.hiredate, COUNT(p2.profno)
from professor p1 LEFT OUTER JOIN professor p2 
ON p1.hiredate > p2.hiredate
group by p1.profno, p1.name, p1.hiredate
order by p1.hiredate;



-- 6. emp 테이블에서 사원번호,
-- 사원이름, 입사일, 자신보다 먼저 입사한 사람 인원수를 출력하세요. 단 자신보다 입사일이 빠른 사람수를 오름차순으로 출력하세요.
select * from emp;


select
	empno,
	ename,
	TO_CHAR(hiredate, 'YY/MM/DD')
	
from emp;

-- 셈

select
	empno,
	ename,
	hiredate,
	RANK() OVER (order by hiredate) -1 "COUNT"
from emp;