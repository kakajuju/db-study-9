타입변환

TO_CHAR		문자로		to_char	(값, '형식')
TO_DATE		날짜로		to_date	(값, '형식')
TO_NUMBER	숫자로		to_number (값, '형식')
::타입		postgresql 형변환 연산자	::int ::text ::date ::numeric
CAST(값 AS 타입)  SQL 형변환


select 2 + 3;
select 2 + '4';		--자동형변환(암묵적/묵시적) : '4' 숫자로 바꿔서 계산
select 2 || '4';
select 2 + '4'::int;		-- 명시적 형변환
select 2 + CAST('4' AS int)	-- 명시적 형변환

select * from emp;
select sal + 500 from emp;

select * from student;
select jumin::numeric + 500 from student;


select
	12345,
	12345::text,
	CURRENT_DATE,
	TO_CHAR(CURRENT_DATE, 'YYYY'),		--Yaer Month Day
	TO_CHAR(CURRENT_DATE, 'YY'),
	TO_CHAR(CURRENT_DATE, 'MM'),
	TO_CHAR(CURRENT_DATE, 'DD'),
	TO_CHAR(CURRENT_DATE, 'YYYYMMDD'),
	TO_CHAR(CURRENT_DATE, 'YYMMDD'),
	TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD'),
	TO_CHAR(CURRENT_DATE, 'YYYY/MM/DD'),
	TO_CHAR(CURRENT_DATE, 'YYYY년 MM월 DD일'),
	TO_CHAR(CURRENT_DATE, 'Day'),	-- 요일
	TO_CHAR(CURRENT_DATE, 'Q')		-- 분기
;
	

select
	TO_CHAR(birthday, 'YY'),
	TO_CHAR(birthday, 'MM'),
	TO_CHAR(birthday, 'DD')
from student;

-- Y M D  Q Day			HH24	MI	SS

select
	TO_CHAR(CURRENT_DATE,'YYY-MM-DD HH24:MI:SS'),
	TO_CHAR(CURRENT_TIMESTAMP,'YYY-MM-DD HH24:MI:SS'),
	TO_CHAR( NOW(), 'YYY-MM-DD HH24:MI:SS'),
	TO_CHAR( NOW(), 'YYY-MM-DD HH:MI:SS'),
	TO_CHAR( NOW(), 'YYY-MM-DD AM HH:MI:SS')
;

select
	'12345'::int,
	TO_NUMBER('12345', '99999'),
	TO_NUMBER('12345', '999'),		-- 데이터 손실
	'123456789'::int,
	'123456789123456789'::numeric		--정수+소수
	-- '123456789123456789'::int		--int 정수형 숫자
	, 5/2
	, 5/2.0
	, 5/2::numeric
	, TO_NUMBER('12a345', '99999')
	, TO_NUMBER('12,345', '99999')
	, TO_NUMBER('12,345', '99,999')
;


select
	TO_CHAR(12345, '99999'),
	TO_CHAR(12345, '09999999'),
	TO_CHAR(12345, '999,999.99'),
	TO_CHAR(12345678, 'FM9,999,999,999')	--FM 앞쪽 공백 제거
;


-- TO_DATE

select
	-- '2025-11-23' + 3
	'2025-11-23' || 3,	
	'2025-11-23'::date + 3,		--일단위 계산
	'2025-11-23'::date + 5,
	'2025/11/23'::date + 5,
	'20251123'::date + 8,
	TO_DATE('2025-04-03', 'YYYY-MM-DD'),
	TO_DATE('25/04/03', 'YY/MM/DD'),
	TO_DATE('2025,04,03', 'YYYY,MM,DD')
;

select
	'2026-03-23'
	,SUBSTR('2026-03-23', 6, 2)
	,TO_DATE('2026-03-23', 'YYY-MM-DD')
	,'2026-03-23'::date
	,TO_CHAR('2026-03-23'::date, 'MM') --월을 추출
;


-- 이번달의 마지막날 조회
-- 다음달 1일 -> -1일

select
	CURRENT_DATE,
	CURRENT_DATE + interval '1 month',
	date_trunc('month', (CURRENT_DATE + interval '1 month')),
	(date_trunc('month', (CURRENT_DATE + interval '1 month') ))::date -1 "이번달마지막날"
;