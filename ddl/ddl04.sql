-- 자식 테이블 데이터를 먼저 삭제 -> 부모테이블 데이터 삭제


select *
--delete
from t_member
where club_id = 4;


----------------------------------

테이블 생성후, 추후에 외래키 추가 / 삭제

ALTER TABLE T_MEMBER DROP CONSTRAINT t_member_club_id_fkey; --테이블_컬럼_fkey

ALTER TABLE T_MEMBER
ADD CONSTRAINT FK_MEMBER_CLUB FOREIGN KEY (club_id) REFERENCES T_CLUB(id) ON DELETE SET NULL;

select * 
from information_schema.table_constraints
where table_name = 't_member';