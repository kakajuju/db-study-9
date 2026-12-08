--1. 학생들 중에 키가 160~175인 학생들의 학번/이름/아이디 와
-- 교수들 중에 101/102/103/201 학과에 속하면서 보너스를 받지 않는 교수들의
-- 교수번호/이름/아이디 를 모두 취합해서 한번에 보여주시오.
select * from student;
select * from professor;

select
	studno,
	name,
	id
from student
WHERE height BETWEEN 160 AND 175
UNION ALL
select
	profno,
	name,
	id
from professor
WHERE deptno BETWEEN 101 AND 201 AND bonus is null;

--2.학생들의 이름, 아이디, 주민번호를 아래와 같은 형태로 정리해서 보여주시오.

select * from student;
select
	concat('이름:',name) 이름,
	concat('아이디:',id) 아이디,
	LEFT(concat('주민번호:',jumin),11)||'-'||RIGHT(concat('주민번호:',jumin),7) 주민번호
from student;