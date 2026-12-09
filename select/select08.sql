/**************************/
기타 복수형 함수


내역 집계 (소개)

--emp 부서와 직업별 평균 급여와 사원수

select
	deptno, job, AVG(sal), COUNT(*)
from emp
group by deptno, job;

--emp 부서별 평균 급여와 사원수
select
	deptno, AVG(sal), COUNT(*)
from emp
group by deptno;

--emp 전체 평균 급여와 사원수
select
	AVG(sal), COUNT(*)
from emp;


-- 위에  3개 결과를  하나의 결과로 통합
select
	deptno, job, AVG(sal) 평균급여, COUNT(*) 사원수
from emp
group by deptno, job
UNION ALL
select
	deptno, null,  AVG(sal), COUNT(*)
from emp
group by deptno
UNION ALL
select
	null, null, AVG(sal), COUNT(*)
from emp
-- order by 1, 2;
order by deptno, job;

----
group by ROLLUP

group by rollup (deptno, job)
1) group by deptno, job 집계
2) group by deptno 집계
3) 전체 집계


select
	deptno, job, AVG(sal) 평균급여, COUNT(*) 사원수
from emp
group by rollup (deptno, job)
order by 1, 2;


group by rollup (job, deptno)
group by job, deptno
group by job
()


group by rollup (job, deptno, emptno)
group by job, deptno, emptno
group by job, deptno
group by job
()


select
	deptno, job, AVG(sal) 평균급여, COUNT(*) 사원수
from emp
group by rollup ( (deptno, job) )
order by 1, 2;


group by rollup ( (deptno, job) )
group by (deptno, job)
()

group by rollup (job, (deptno, emptno) )
group by job, (deptno, emptno)
group by job
()



select
	deptno, job, AVG(sal) 평균급여, COUNT(*) 사원수
from emp
group by rollup(deptno, job)
order by 1, 2;

select
	deptno, job, AVG(sal) 평균급여, COUNT(*) 사원수
from emp
group by CUBE(deptno, job)
order by 1, 2;




----
ROLLUP
1) deptno, job
2) deptno
3) ()

CUBE
1) deptno, job
2) deptno
3) 		   job
4) ()


/**********************************/
순위 RANK() OVER (order by 정렬기준)
그룹단위 그룹내 순위 RANK() OVER (partition by 그룹기준 order by 정렬기준)

DENSE_RANK()

select
	ename,
	sal
from emp
order by sal desc;


select
	ename,
	sal,
	RANK() OVER (order by sal)	급여낮은순위,
	RANK() OVER (order by sal desc)	급여높은순위,
	DENSE_RANK() OVER (order by sal desc)	급여높은순위
from emp;


select
	name,
	height,
	RANK() OVER (order by height desc),
	DENSE_RANK() OVER (order by height desc),
	height,
	grade,
	RANK() OVER (partition by grade order by height desc)
from student
order by grade;