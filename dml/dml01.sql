--------------------------------
DML		테이블 내부의 데이터 조작

데이터(행단위) -> 컬럼값

저장		INSERT
수정		UPDATE
삭제		DELETE
병합		MERGE

INSERT INTO 테이블명 (컬럼명, 컬럼명, ...)
VALUES (데이터값,데이터값,데이터값, ...)

--전체 컬럼에 데이터 저장 + 컬럼 순서에 맞춰서 저장 -> 컬럼명 생략 가능
--컬럼 갯수가 맞지 않으면 -> 컬럼 순서대로 앞에서부터 저장, 나머지는 기본값
INSERT INTO 테이블명
VALUES (데이터값,데이터값,데이터값, ...)

SELECT * FROM new_table1;

INSERT INTO new_table1 (no, name, birth)
VALUES(1, 'name1', CURRENT_DATE);

INSERT INTO new_table1 (no, name, birth)	--컬럼/값 순서가 다름& 컬럼 타입이 다름
VALUES('name2', 2, CURRENT_DATE);	--저장 불가

INSERT INTO new_table1 (name, no, birth)
VALUES('name2', 2, CURRENT_DATE);

INSERT INTO new_table1 (name, no, birth)
VALUES('name3', 3, '2020-02-25');	--TO_DATE()	::date	날짜자동타입변환

SELECT * FROM new_table1;

INSERT INTO new_table1		--no, name, birth
VALUES (4, 'name4', CURRENT_DATE);

INSERT INTO new_table1		--no, name, birth
VALUES (5, 'name5');

INSERT INTO new_table1		--no, name, birth
VALUES (6, 'name6', null);

-- 여러데이터를 한번에 저장
INSERT INTO new_table1
values
	(7, 'name7', null),
	(8, 'name8', CURRENT_DATE),
	(9, 'name9', '2021-12-31');

---------------------------------------------
데이터 복사

다른 테이블에 있는 데이터를 조회 -> 데이터 복사

SELECT * FROM new_table1;
SELECT * FROM new_table2;

INSERT INTO new_table2 (no, name, birth)	--5개컬럼존재 3개컬럼 복사, 나머지 2개는 기본값(DEFAULT)
select no, name, birth from new_table1;


INSERT INTO new_table2 (no, name, birth)
select no, name, birth from new_table1
where no <5;

INSERT INTO new_table2 (no, name, birth)
select 10, 'name10', CURRENT_DATE;

-------------------------------------------
데이터 수정 UPDATE

UPDATE 테이블명
SET 컬럼명 = 값,
	컬럼명 = 값,
	컬럼명 = 값
WHERE 조건;

--dept2 복사 -> dept3
select * from dept3;

Seoul Branch Office -> Incheon Branch Office

UPDATE dept3
SET area = 'Incheon Branch Office'
-- select * from dept3
where area = 'Seoul Branch Office';


Sales1 Team -> Sales1 First Team

UPDATE dept3
SET dname = 'Sales1 First Team'
-- select * from dept3
where dcode = '1008';
-- where dname = 'Sales1 Team';

--delete update 처리 -> 타겟을 명확하게 지정하고 진행 -> 식별자|기본키|PK 역할 컬럼을 기준으로 처리
--조건을 누락하면 전체 데이터가 다 적용됨 주의!!!!


--테이블 복사
CREATE TABLE professor2
AS
SELECT * FROM professor;

SELECT * FROM professor2;
> bonus 를 받는 교수들의 보너스 금액을 +100	(100원 인상)

UPDATE professor2
SET bonus = bonus + 100
-- SELECT * FROM professor2
where bonus is not null;


SELECT * FROM professor2;

교수번호 1001 인사람 bouns 10만원 더 인상


UPDATE professor2
SET bonus = bonus + 10
-- SELECT * FROM professor2
where profno = 1001;


--------------------------------
TCL
Transaction

BEGIN		트랜잭션 시작
COMMIT		확정
ROLLBACK	취소(되돌리기)

pgAdmin 툴로 접근. sql 쿼리 실행. 기본값 Auto Commit;

begin -> coomit
begin -> rollback

1) rollback

select * from new_table2;

BEGIN;
INSERT INTO new_table2 (no, name, birth) VALUES (11, 'name11', CURRENT_DATE);
-- INSERT
-- INSERT
-- UPDATE
select * from new_table2;
rollback;
select * from new_table2;


2) commit

BEGIN;
INSERT INTO new_table2 (no, name, birth) VALUES (12, 'name12', CURRENT_DATE);
select * from new_table2;
COMMIT;
select * from new_table2;



3) DDL	테이블 생서/수정/삭제
BEGIN;
DROP TABLE new_table2;		--drop table rollback -> Postgresql 제공
ROLLBACK;
select * from new_table2;



/*****************************************/
데이터 삭제
DELETE

DELETE FROM 테이블명
WHERE 조건;

select * 
from dept3;

DELETE FROM dept3
WHERE dcode = '0001';

select * 
-- DELETE
from dept3
WHERE dcode = '0001';

BEGIN;
select * 
-- DELETE
from dept3
WHERE dcode = '0003';
ROLLBACK;


--삭제
truncate vs delete
delete	 : DML	where조건 적용후 삭제가능		특정행만삭제		상대적으로느림
truncate : DDL	전체포맷삭제					전체초기화		빠름
*트랜잭션 적용시 rollback 가능 (오라클 DB의 경우 trunacte 적용시 바로 적용)