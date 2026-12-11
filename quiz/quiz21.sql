1.
student, department 테이블 활용
학과 이름, 학과별 최대키, 학과별 최대키를 가진 학생들의 이름과 키를 출력 하세요.

select * from student;
select * from department;

select d.dname, s.height max_height, s.name, s.height
from student s, department d
where s.deptno1 = d.deptno
AND (deptno1, height) IN (select deptno1, MAX(height)
								from student
								group by deptno1);


-- 학과별 최대 키
select deptno1, MAX(height)
from student
group by deptno1;


2.
student 테이블에서 학생의 키가 동일 학년의 평균 키 보다 큰 학생들의 학년과 이름과 키,
해당 학년의 평균 키를 출력 하세요.
(학년 컬럼으로 오름차순 정렬해서 출력하세요)

select * from student;

-- 학년별 평균 키
select grade, avg(height) avg_height
from student
group by grade;

select A.grade, A.name, A.height, B.avg_height
from student A, (select grade, avg(height) avg_height
				from student
				group by grade) B
where A.grade = B.grade
AND A.height > B.avg_height
order by grade;
