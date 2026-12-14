----------------------------------
DDL 테이블 제약조건

- DEFAULT : 저장되는 값이 없을때 저장할 기본값

create table new_table3		--테이블 설계 정의	테이블 스키마
(
	no numeric(3) DEFAULT 0, --3자리 숫자
	name varchar(8) DEFAULT 'NONAME', --8자리 문자
	birth date DEFAULT CURRENT_DATE		-- 날짜
);

insert into new_table3
VALUES ( 1, 'name1', '2020-02-01');

select * from new_table3;

insert into new_table3
VALUES ( 2, null, '2020-02-02');		--null 이라는 값을 지정해서 저장


insert into new_table3 (no, birth)
VALUES ( 3, '2020-02-03'); --지정하지 않은 name 컬럼은 기본값(default) 적용

insert into new_table3 (no, name)
VALUES ( 4, 'name4');

insert into new_table3 (name, birth)
VALUES ( 'name5', '2020-02-05');


insert into new_table3
VALUES (DEFAULT, DEFAULT, DEFAULT);

insert into new_table3
VALUES ( 6, 'name6', DEFAULT);

-------------------------------------------------------------

UNIQUE : 중복되지 않는 유일한 값
NOT NULL : null 값은 저장 불가 (꼭 값이 있어야한다 )

무결성 ( DB 기본내용 -> 키값 -> 중복X + NOT NULL)
	> 정확성 : 실제값이 정확하게 올바르게 저장
			키 저장 : 172.4 -> 1724
			생일		: 1995-10-30	-> 1995-20-30
	> 일관성 : 같은 의미를 가진  데이터는 일관된 값을 보존(유지) - 데이터가 동일
			식당 테이블 키오스크 : 15,000원
			식당 포스기(인포카운터) : 13,000원
	> 완전성 : 필요 데이터가 존재
			회원가입 -> 전화번호 인증 필수 -> 전화번호: null ?? XXX
			배달주문 -> 메뉴O, 주문O -> 메뉴만있고 주문자가 없다 ??? XXX
	> 신뢰성 : 데이터에 대한 믿음(신뢰)
			계좌 잔액 10만원 -> 조회할때마다 10만원. -> 8만원 9만원 ??? XXX
			신발 구매 -> 재고확인 1개 -> 창고 -> 가지러갔더니 0개? 없네? XXX


CHECK : 저장 가능한 범위 설정

------------------------------------------

create table t1
(
	no numeric(3) UNIQUE,
	name varchar(8) NOT NULL,
	birth DATE
);

INSERT INTO t1
values (1, 'name1', CURRENT_DATE);

INSERT INTO t1
values (2, null, CURRENT_DATE);	--not null 제약인 name 컬럼에 null 저장 시도 -> XXX

INSERT INTO t1
values (2, 'name2', CURRENT_DATE);

select * from t1;

INSERT INTO t1
values (2, 'name3', CURRENT_DATE);	--UNIQUE 제약인 no 컬럼값에 중복된 값 저장 시도 -> XXX


INSERT INTO t1
values (3, 'name3', CURRENT_DATE); -- 중복 아니면 잘 저장됨

INSERT INTO t1 (no, birth)	-- name 컬럼 생략
values (4, CURRENT_DATE);	-- default 가 있으면 default 저장, 생략한 name에는 null 이 저장될 예정.
							-- NOT NULL 제약 위배

INSERT INTO t1 (name, birth) 	-- no 컬럼 생략 no UNIQUE 보유
values ('name4', CURRENT_DATE); -- null 저장 가능, 중복된 값 저장 불가


----------------------------------------

create table t2
(
	no numeric(3) CONSTRAINT t2_NO_UNIQUE UNIQUE,
	name varchar(8) CONSTRAINT t2_NAME_NOTNULL NOT NULL,
	birth DATE,
	score numeric(3) CONSTRAINT t2_SCORE_CHECK CHECK (score BETWEEN 0 AND 100),
	pass varchar(2) CONSTRAINT t2_PASS_CHECK CHECK (pass IN ('Y', 'N'))		-- Y|N	T|F  True|false  1|0
	--pass boolean
);

select * from t2;

데이터탕비
숫자 / 문자 / 날짜
numeric, integer / varchar, text / date, timestamp


numeric(자릿수)
numeric(3) : 3자리수
numeric(6) : 6자리수

numeric(전체자리수, 소수점자리수)
numeric(6, 3) : 전체 6자리, 소수점 3자리
				213.456 O
				10.551	O
				1234.56 X		(6,2) (7,3)
numeric : 자리수 없이 표기 -> 제한없이 숫자

varchar(글자수)
varchar(6) : 6글자 , 한글 6글자포함		<--- postgresql 은 글자수
			바이트 : 숫장여문 1바이트, 한글 3바이트
			varchar(12) -> 12자리? 12byre? 인식기준 확인
						-> 만약 12byte로 인식시 한글(한글자3byte) 저장하면 4글자까지 제한 (byte인식 oracle db)


date / timestamp

bollean		True|False


---------------------------------------------------------------------

INSERT INTO t2
VALUES (1, 'name1', CURRENT_DATE, 60, 'Y');

select * from t2;

INSERT INTO t2
VALUES (1, 'name1', CURRENT_DATE, 60, 'Y');  --no unique 위배

INSERT INTO t2
VALUES (2, null, CURRENT_DATE, 60, 'Y');	-- name not null 위배

INSERT INTO t2
VALUES (2, 'name2', CURRENT_DATE, 160, 'Y');	-- score (0~100) 위배

INSERT INTO t2
VALUES (2, 'name2', CURRENT_DATE, 70, 'T');		--pass ('Y', 'N') 위배


INSERT INTO t2
VALUES (2, 'name2', CURRENT_DATE, 70, 'Y');

INSERT INTO t2
VALUES (3, 'name3', CURRENT_DATE, 66, 'N');


------ boolean 컬럼

create table t3
(
	no integer,
	pass boolean default false
);

insert into t3 values (1, true);
insert into t3 values (2, false);
insert into t3 values (3);

select * from t3;

select * from t3 where pass = false;

select * from t3 where pass;

select * from t3 where not pass;

select*
from information_schema.table_constraints
where table_name = 't2';
