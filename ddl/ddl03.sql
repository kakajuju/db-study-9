----------------------------
DDL 제약조건 KEY

PK(Primary Key) 기본키 (테이블당 한개만 설정 가능)
FK(Foreign Key) 외래키 (다른 테이블 식별 참조)

CREATE TABLE T4
(
	no numeric(3) PRIMARY KEY,
	name varchar(8),	--기본키 설정(NOT NULL, UNIQUE 포함)
	birth date
);

select * from T4;

INSERT INTO t4 values (1, 'name1', current_date);
INSERT INTO t4 values (1, 'name2', current_date);	--PK 중복불가
INSERT INTO t4 values (null, 'name2', current_date);--PK null불가


------------------기본키 한개만 설정
CREATE TABLE T5
(
	no numeric(3) PRIMARY KEY,
	id varchar(32)PRIMARY KEY,	--pk 두개 설정하는 표기 XXXX
	name varchar(8),
	birth date
);


CREATE TABLE T5
(
	no numeric(3),
	id varchar(32),
	name varchar(8),
	birth date,
	constraint T4_PK PRIMARY KEY (no, id) -- no id 두개 컬럼을 묶어서 PK로 설정
);

INSERT INTO T5
VALUES(1, '1', 'name1', current_date);

INSERT INTO T5
VALUES(1, '2', 'name1', current_date);

select * from t5;

INSERT INTO T5
VALUES(2, '1', 'name1', current_date);

INSERT INTO T5
VALUES(2, '2', 'name1', current_date);
