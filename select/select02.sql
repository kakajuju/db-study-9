
-- select 컬럼 from 테이블;

조건 WHERE 절
필터링 기능.

SELECT ...
FROM ...
WHERE ...


select * from emp;

select * from emp where empno = 7369;


select *  			--전체 컬럼 조회
from emp			--emp 테이블에서
where sal > 2500;	--sal 값이 2500보다 큰 경우



select ename  		--이름을 조회
from emp			--emp 테이블에서
where sal > 2500;	--sal 값이 2500보다 큰 경우


select *
from emp
where job = 'SALESMAN';


-- 부서번호가 10번인 사원들의 정보 조회
select *
from emp
where deptno = 10;




--부서번호가 10번이 아닌 사원정보
--10번 부서 아닌 다른부서 사람들 정보
select *
from emp
--where deptno != 10;
where deptno <> 10;

-- AND OR
select *
from student
where weight >= 55; -- 몸무게 55kg 이상

-- 몸무게 55kg ~ 70kg
select *
from student
where weight BETWEEN 55 AND 70; 	-- 55<=대상<=70
-- where weight >= 55 AND weight <= 70;



-- student 학생테이블 1~3학년만 조회 (1,2,3,4)
select *
from student
-- where grade >= 1 AND grade <=3;
-- where grade BETWEEN 1 AND 3;
-- where grade = 1 OR grade = 2 OR grade = 3;
-- where grade <> 4;
-- where grade != 4;
where grade IN (1,2,3);		--IN (2,4)


-- NOT
-- 2학년 4학년만 조회
select *
from student
-- where grade IN (2,4);
-- where grade = 2 OR grade = 4;
-- where grade != 1 AND grade <> 3;
where grade NOT IN (1,3);



-- 패턴 검색
LIKE	패턴검색(문자)
	% : 0~n개 아무갯수나
	_ : 해당 위치에 한개



select *
from emp
-- where ename = 'SMITH';
-- where ename LIKE '%M%';		-- 123M123  M123  123M
-- where ename LIKE 'M%';		-- M으로 시작하는 값
-- where ename LIKE '%M';		-- M으로 끝나는 값
-- where ename LIKE '__M%'		-- JAMES

-- null  : 데이터가 없다. 비어있다.
select * from emp;

select *
from emp
where comm is not null;	--null아닌것 찾기
-- where comm is null; -- null 찾기
-- where comm = null;	비교x



--날짜비교
미래일수록 큰값
과거일수록 작은값
1201
1202

select *
from emp
-- where hiredate = '81/02/20';		--YY/MM/DD
-- where hiredate = '1981-02-20';	--YYYY-MM-DD
where hiredate <= '1981-04-05';
where hiredate > '1981-04-05';
--고용일자(취업일)


/************************/
정렬
기본조회는 정렬(순서)이 보장되지 않는다
order by
order by 정렬기준컬럼 [ASC(오름차순) | DESC(내림차순)]

select *
from emp;
-- 정렬(순서)
SELECT ...
FROM ...
WHERE ...
ORDER BY ...
-- 정렬(순서) WHERE이 없는 경우
SELECT ...
FROM ...
ORDER BY ...


select *
from student
order by name ASC;
-- order by name;	--ASC 오름차순 기본값

select *
from student
order by name DESC;


--학년 내림차순 정렬 -> 이름과 학년만 조회
select name, grade
from student
order by grade desc;

-- 1,2,3 학년 학생들만, 이름, 학년, 키 정보만 조회. 키 내림차순으로 조회.

select name, grade, height
from student
where grade IN (1,2,3)
order by height desc;


select name, grade, height
from student
order by height, grade desc;

select name, grade, height
from student
order by grade desc, height;
order by grade desc, height desc;
-- order by 정렬할 이름, 정렬할 이름의 순서 기준; 뒤에 desc 붙이면 내림차순으로



select *
from student		--date 날짜도 정렬	오름차순 작은값->큰값	과거->미래	날짜 내림차순  미래 -> 과거
-- order by birthday asc;
order by birthday desc;


-- NULL 정렬
select *
from emp
-- order by comm;
order by comm desc;
-- order by comm desc NULLS LAST;


select *
from emp
order by comm NULLS FIRST;


select *
from emp
where comm is not null
order by comm desc;