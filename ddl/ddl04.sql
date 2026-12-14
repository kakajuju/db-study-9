---------------------------------
FK (외래키)

student (profno 컬럼)  --> professor (profno)

외래키 FK : 다른테이블에 있는 키값 참조하는 컬럼
- 참조하는 테이블(부모테이블)에 존재하는 값만 사용 가능 (+null도 가능)
- 외래키 대상으로 설정된 부모테이블 입장 : 자신을 참조하는 자식테이블 데이터가 존재하면, 설정에 따라 삭제 불가(+삭제가능)

외래키 삭제 조건
ON DELETE CASCADE  -> 해당값 참조하는 자식 데이터도 같이 삭제
ON DELETE SET NULL -> 부모값 삭제시 자식 데이터를 NULL 로 변경
ON DELETE SET DEFAULT -> 부모값 삭제시 자식 데이터를 DEFAULT 값으로 변경

ON DELETE NO ACTION -> 참조하는 자식값이 있으면 부모 데이터 삭제 불가 (기본값)



--멤버, 취미클럽

DROP TABLE T_CLUB;

CREATE TABLE T_CLUB
(
	id numeric(3) primary key,
	name varchar(16)
);

DROP TABLE T_MEMBER;

CREATE TABLE T_MEMBER
(
	id numeric(3) primary key,
	name varchar(16),
	--외래키 FK 설정
	--club_id numeric(3) REFERENCES T_CLUB(id)  --기본설정
	--club_id numeric(3) REFERENCES T_CLUB(id) ON DELETE CASCADE 
	club_id numeric(3) REFERENCES T_CLUB(id) ON DELETE SET NULL 
	-- club_id numeric(3) CONSTRAINT T_MEMBER_CLUB_ID_FK REFERENCES T_CLUB(id) ON DELETE SET NULL 
);

select * from T_CLUB;
select * from T_MEMBER;


INSERT INTO T_CLUB VALUES (1, '독서');
INSERT INTO T_CLUB VALUES (2, '낮잠');
INSERT INTO T_CLUB VALUES (3, '등산');
INSERT INTO T_CLUB VALUES (4, '낚시');

INSERT INTO T_MEMBER VALUES
	(1, 'name1', 2),
	(2, 'name2', 1),
	(3, 'name3', 4);

select *
from T_member m, t_club c
where m.club_id = c.id;

INSERT INTO T_MEMBER VALUES (3, 'name4', 4);  --pk 중복  id 3
INSERT INTO T_MEMBER VALUES (null, 'name4', 4);	--pk not null 
INSERT INTO T_MEMBER VALUES (4, 'name4', 5);	--참조하는 부모테이블에 없는 값    1~4만존재함 5는 없음

INSERT INTO T_MEMBER VALUES (4, 'name4', null);	--null은 가능
INSERT INTO T_MEMBER VALUES (5, 'name5', 3);

select *
from T_member m LEFT OUTER JOIN t_club c
ON m.club_id = c.id;



--부모클래스 데이터 삭제 시도 

select *
--delete
from t_club
where id = 3;		--자식테이블에서 참조중이기 때문에 삭제 불가

-- 자식 테이블 데이터를 먼저 삭제 -> 부모테이블 데이터 삭제

select *
--delete
from t_member
where club_id = 4;


--------------------------

테이블 생성후, 추후에 외래키 추가 / 삭제

ALTER TABLE T_MEMBER DROP CONSTRAINT t_member_club_id_fkey;  -- 테이블_컬럼_fkey

ALTER TABLE T_MEMBER
ADD CONSTRAINT FK_MEMBER_CLUB FOREIGN KEY (club_id) REFERENCES T_CLUB(id) ON DELETE SET NULL;

select *
from information_schema.table_constraints
where table_name = 't_member';