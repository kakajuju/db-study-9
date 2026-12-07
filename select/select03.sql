/*************/
집합 연산자

조회 결과를 집합 연산

합집합 UNION		(합치면서 중복제거)
      UNION ALL	(전체 다 합치기 중복제거X)

교집합 INTERSECT

차집합 EXCEPT

* 제약조건
1. 컬럼 갯수 동일
2. 컬럼 데이터 타입 동일
3. 컬럼명은 상관없음


-- 101번 학과 학생, 102번 학과 학생의 종합 정보 조회

select *
from student
where deptno1 IN (101, 102);

select *
from student
where deptno1 = 101
UNION ALL
select *
from student
where deptno1 = 102;


-- 101번학과 + 102학과에서는 107넘는 학생만

select *
from student
where deptno1 = 101
UNION ALL
select *
from student
where deptno1 = 102 AND height > 170;


select *
from student
where deptno1 = 101 OR (deptno1 = 102 AND height > 170);


-- 101학과 다니는 학생
-- 101학과 재직중인 교수
select studno, name, deptno1
from student
where deptno1 = 101
UNION ALL
select profno, name, deptno
from professor
where deptno = 101;



-- select studno 식별번호, name 이름, deptno1 학과
select studno 식별번호, name, deptno1 학과
from student
where deptno1 = 101
UNION ALL
select profno, name, deptno
from professor
where deptno = 101
order by 2;
-- order by name;
-- order by 식별번호;
-- order by 이름;



select studno 식별번호, name, deptno1 학과, tel
from student
where deptno1 = 101
UNION ALL
select profno, name, deptno, null
-- select profno, name, deptno, '연락처비공개'
-- select profno, name, deptno, email
from professor
where deptno = 101;



-- 교집합
-- 주전공 101	부전공 201

select *
from student
where deptno1 = 101 AND deptno2 = 201;

select *
from student
where deptno1 = 101
INTERSECT
select *
from student
where deptno2 = 201;


-- 차집합
select *
from student
where deptno1 = 101
EXCEPT
select *
from student
where deptno2 = 201;