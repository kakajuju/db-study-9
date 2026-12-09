
복수행(다중행) 함수	(집계처리)

COUNT(대상)  갯수세기

select *
from emp;


select COUNT(*)
from emp;

COUNT(대상)	 대상에 따라서 갯수가 계산 (null 제외)
		   * 전체  , 기본키 (Primary key, PK - 중복X유니크값, null이아닌값존재)



select
	COUNT(empno),
	COUNT(ename),
	COUNT(empno),
	COUNT(mgr),
	COUNT(comm)
from emp;


select
	COUNT(*)
from emp
WHERE comm is not null;

select
	COUNT(*)
from emp
WHERE comm is null;

--student 4학년 학생 몇명?
select COUNT(*)
from student
where grade = 4;


수치 집계
SUM / AVG / MAX / MIN / STDDEV / VARIANCE

select
	empno, ename,
	COUNT(*)
from emp;

--총직원수, 전체급여 합계, 전체 성과금(comm) 합계
select
	COUNT(*), SUM(sal), SUM(comm) --, comm
from emp;

-- 10,20부서에 다니는 사람들만, 총직원수, 전체급여 합계
select
	COUNT(*), SUM(sal), '1020부서' --리터럴값
from emp
where deptno IN (10, 20);


select
	COUNT(height),
	COUNT(student),
	SUM(height),
	AVG(height),
	MAX(height),
	MIN(height),
	STDDEV(height),		--표준편차
	VARIANCE(height),	--분산
	AVG(weight)
from student;




/*******************/
그룹화 group by

SELECT ...
FROM ...
WHERE ...
GROUP BY 컬럼대상을지정 (지정된 컬럼으로 그룹지어서 계산)
		  * GROUP BY 에 지정한 컬럼 -> SELECT 조회로 사용 가능

HAVING
ORDER BY ...


--학생들 학년별 평균키
select '1학년', AVG(height)
from student
where grade = 1
UNION ALL
select '2학년', AVG(height)
from student
where grade = 2
UNION ALL
select '3학년', AVG(height)
from student
where grade = 3
UNION ALL
select '4학년', AVG(height)
from student
where grade = 4;


select grade, AVG(height)
from student
group by grade;


select grade, AVG(height), COUNT(*), AVG(weight)
from student
group by grade
order by grade;

select
	studno, COUNT(*)
from student
group by studno;


-- 1,2,3학년만 학년별 평균키	 학년기준 내림차순 정렬


select grade, AVG(height)
from student
where grade IN (1,2,3)
group by grade
-- order by 1 desc;
order by grade desc;



emp
1) 급여가 2000 이상인 직원들 대상, 부서별 평균급여
2) 부서별 평균급여가 2000 이상인 부서의 부서별 평균급여

-- 1)
select
	deptno, avg(sal)
from emp
where sal >= 2000
group by deptno;

-- 2)
select
	deptno, avg(sal)
from emp
--where avg(height) >= 2000		group by 및 집계함수 결과는 where에서 비교 불가능
group by deptno
having avg(sal) >= 2000;	--group by 집계 결과 -> 조건	having 절에서 가능


student
학생 학년별 평균 몸무게
평균몸구게가 65키로 이상만

select
	grade, avg(weight)
from student
group by grade
having avg(weight) >= 65;

student
4학년을 제외하고
학생 학년별 평균 몸무게
평균몸구게가 65키로 이상만
학년별 오름차순 정렬

select
	grade, avg(weight)
from student
where grade <> 4
group by grade
having avg(weight) >= 65
order by grade;



select
	deptno, avg(sal)
from emp
group by deptno;


select
	job, avg(sal)
from emp
group by job;


select
	deptno, job, avg(sal)
from emp
group by deptno, job
order by job,  deptno desc;