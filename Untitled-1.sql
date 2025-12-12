/* 시퀀스 삭제 */
DROP SEQUENCE seq_diary;
DROP SEQUENCE seq_notice;
DROP SEQUENCE seq_famous;
DROP SEQUENCE seq_comments;
DROP SEQUENCE seq_report;

/* 사용자 */
DROP TABLE users 
	CASCADE CONSTRAINTS;

/* 일기장 */
DROP TABLE diary 
	CASCADE CONSTRAINTS;

/* 공지사항 */
DROP TABLE notice 
	CASCADE CONSTRAINTS;

/* 명언 모음집 */
DROP TABLE famous_collection 
	CASCADE CONSTRAINTS;

/* 댓글 */
DROP TABLE comments 
	CASCADE CONSTRAINTS;

/* 신고 */
DROP TABLE report 
	CASCADE CONSTRAINTS;

/* 시퀀스 생성 */
CREATE SEQUENCE seq_diary START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_notice START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_famous START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_comments START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_report START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;

/* 사용자 */
CREATE TABLE users (
	user_id VARCHAR2(40) NOT NULL, /* 아이디 */
	user_name VARCHAR2(20) NOT NULL, /* 이름 */
	user_pw VARCHAR2(30) NOT NULL, /* 비밀번호 */
	user_tel VARCHAR2(13) NOT NULL UNIQUE, /* 전화번호 */
	user_email VARCHAR2(255) NOT NULL UNIQUE, /* 이메일 */
	nickname VARCHAR2(30) NOT NULL UNIQUE, /* 닉네임 */
	user_intro VARCHAR2(100), /* 자기소개 */
	last_rec_time TIMESTAMP NOT NULL, /* 마지막 추천 시간 */
	last_report_time TIMESTAMP NOT NULL, /* 마지막 신고 시간 */
	admin_chk CHAR(1) DEFAULT 'N' NOT NULL CHECK (admin_chk IN ('Y', 'N')) /* 관리자확인 */
);

COMMENT ON TABLE users IS '사용자';

COMMENT ON COLUMN users.user_id IS '아이디';

COMMENT ON COLUMN users.user_name IS '이름';

COMMENT ON COLUMN users.user_pw IS '비밀번호';

COMMENT ON COLUMN users.user_tel IS '전화번호';

COMMENT ON COLUMN users.user_email IS '이메일';

COMMENT ON COLUMN users.nickname IS '닉네임';

COMMENT ON COLUMN users.user_intro IS '자기소개';

COMMENT ON COLUMN users.last_rec_time IS '마지막 추천 시간';

COMMENT ON COLUMN users.last_report_time IS '마지막 신고 시간';

COMMENT ON COLUMN users.admin_chk IS '관리자확인';

CREATE UNIQUE INDEX PK_users
	ON users (
		user_id ASC
	);

ALTER TABLE users
	ADD
		CONSTRAINT PK_users
		PRIMARY KEY (
			user_id
		);

/* 일기장 */
CREATE TABLE diary (
	diary_sid NUMBER(10) NOT NULL, /* 일기 고유번호 */
	diary_title VARCHAR2(100) NOT NULL, /* 제목 */
	diary_content CLOB NOT NULL, /* 내용 */
	diary_viewcount NUMBER(5) DEFAULT 0 NOT NULL, /* 조회수 */
	diary_reccount NUMBER(5) DEFAULT 0 NOT NULL, /* 추천수 */
	diary_status CHAR(1) DEFAULT 'N' NOT NULL CHECK (diary_status IN ('Y', 'N')), /* 공개여부 */
	diary_category NUMBER(2) NOT NULL, /* 일기종류 */
	diary_uploadDate TIMESTAMP NOT NULL, /* 일기가 생성 시간 */
	user_id VARCHAR2(40) /* 아이디 */
);

COMMENT ON TABLE diary IS '일기장';

COMMENT ON COLUMN diary.diary_sid IS '일기 고유번호';

COMMENT ON COLUMN diary.diary_title IS '제목';

COMMENT ON COLUMN diary.diary_content IS '내용';

COMMENT ON COLUMN diary.diary_viewcount IS '조회수';

COMMENT ON COLUMN diary.diary_reccount IS '추천수';

COMMENT ON COLUMN diary.diary_status IS '공개여부';

COMMENT ON COLUMN diary.diary_category IS '일기종류';

COMMENT ON COLUMN diary.diary_uploadDate IS '일기가 생성 시간';

COMMENT ON COLUMN diary.user_id IS '아이디';

CREATE UNIQUE INDEX PK_diary
	ON diary (
		diary_sid ASC
	);

ALTER TABLE diary
	ADD
		CONSTRAINT PK_diary
		PRIMARY KEY (
			diary_sid
		);

/* 공지사항 */
CREATE TABLE notice (
	notice_sid NUMBER(10) NOT NULL, /* 공지사항 식별번호 */
	notice_title VARCHAR2(100) NOT NULL, /* 공지사항 제목 */
	notice_content CLOB NOT NULL, /* 내용 */
	notice_update TIMESTAMP, /* 수정일 */
	notice_time TIMESTAMP NOT NULL, /* 게시글이 생성된 시간 */
	user_id VARCHAR2(40) /* 아이디 */
);

COMMENT ON TABLE notice IS '공지사항';

COMMENT ON COLUMN notice.notice_sid IS '공지사항 식별번호';

COMMENT ON COLUMN notice.notice_title IS '공지사항 제목';

COMMENT ON COLUMN notice.notice_content IS '내용';

COMMENT ON COLUMN notice.notice_update IS '수정일';

COMMENT ON COLUMN notice.notice_time IS '게시글이 생성된 시간';

COMMENT ON COLUMN notice.user_id IS '아이디';

CREATE UNIQUE INDEX PK_notice
	ON notice (
		notice_sid ASC
	);

ALTER TABLE notice
	ADD
		CONSTRAINT PK_notice
		PRIMARY KEY (
			notice_sid
		);

/* 명언 모음집 */
CREATE TABLE famous_collection (
	famous_sid NUMBER(10) NOT NULL, /* 명언식별번호 */
	famous_author VARCHAR2(50) NOT NULL, /* 명언저자 */
	famous_content VARCHAR2(500) NOT NULL, /* 명언 내용 */
	famous_emotion CHAR(1) NOT NULL CHECK (famous_emotion IN ('P', 'N')), /* 명언감정확인 */
	famous_viewcount NUMBER(5) DEFAULT 0 NOT NULL, /* 조회수 */
	famous_reccount NUMBER(5) DEFAULT 0 NOT NULL, /* 추천수 */
	famous_time TIMESTAMP NOT NULL, /* 게시글이 생성된 시간 */
	user_id VARCHAR2(40) /* 아이디 */
);

COMMENT ON TABLE famous_collection IS '명언 모음집';

COMMENT ON COLUMN famous_collection.famous_sid IS '명언식별번호';

COMMENT ON COLUMN famous_collection.famous_author IS '명언저자';

COMMENT ON COLUMN famous_collection.famous_content IS '명언 내용';

COMMENT ON COLUMN famous_collection.famous_emotion IS '명언감정확인';

COMMENT ON COLUMN famous_collection.famous_viewcount IS '조회수';

COMMENT ON COLUMN famous_collection.famous_reccount IS '추천수';

COMMENT ON COLUMN famous_collection.famous_time IS '게시글이 생성된 시간';

COMMENT ON COLUMN famous_collection.user_id IS '아이디';

CREATE UNIQUE INDEX PK_famous_collection
	ON famous_collection (
		famous_sid ASC
	);

ALTER TABLE famous_collection
	ADD
		CONSTRAINT PK_famous_collection
		PRIMARY KEY (
			famous_sid
		);

/* 댓글 */
CREATE TABLE comments (
	comment_sid NUMBER(10) NOT NULL, /* 댓글식별번호 */
	comment_content VARCHAR2(1000) NOT NULL, /* 댓글내용 */
	cooment_reccount NUMBER(5) DEFAULT 0 NOT NULL, /* 추천수 */
	comment_uploaddate TIMESTAMP NOT NULL, /* 댓글등록시간 */
	diary_sid NUMBER(10), /* 일기 고유번호 */
	famous_sid NUMBER(10), /* 명언식별번호 */
	user_id VARCHAR2(40) /* 아이디 */
);

COMMENT ON TABLE comments IS '댓글';

COMMENT ON COLUMN comments.comment_sid IS '댓글식별번호';

COMMENT ON COLUMN comments.comment_content IS '댓글내용';

COMMENT ON COLUMN comments.cooment_reccount IS '추천수';

COMMENT ON COLUMN comments.comment_uploaddate IS '댓글등록시간';

COMMENT ON COLUMN comments.diary_sid IS '일기 고유번호';

COMMENT ON COLUMN comments.famous_sid IS '명언식별번호';

COMMENT ON COLUMN comments.user_id IS '아이디';

CREATE UNIQUE INDEX PK_comments
	ON comments (
		comment_sid ASC
	);

ALTER TABLE comments
	ADD
		CONSTRAINT PK_comments
		PRIMARY KEY (
			comment_sid
		);

/* 신고 */
CREATE TABLE report (
	report_sid NUMBER(10) NOT NULL, /* 신고 식별번호 */
	report_content VARCHAR2(2000) NOT NULL, /* 신고 내용 */
	report_category NUMBER(2) NOT NULL, /* 신고 사유 */
	famous_sid NUMBER(10), /* 명언식별번호 */
	comment_sid NUMBER(10), /* 댓글식별번호 */
	diary_sid NUMBER(10), /* 일기 고유번호 */
	user_id VARCHAR2(40) /* 아이디 */
);

COMMENT ON TABLE report IS '신고';

COMMENT ON COLUMN report.report_sid IS '신고 식별번호';

COMMENT ON COLUMN report.report_content IS '신고 내용';

COMMENT ON COLUMN report.report_category IS '신고 사유';

COMMENT ON COLUMN report.famous_sid IS '명언식별번호';

COMMENT ON COLUMN report.comment_sid IS '댓글식별번호';

COMMENT ON COLUMN report.diary_sid IS '일기 고유번호';

COMMENT ON COLUMN report.user_id IS '아이디';

CREATE UNIQUE INDEX PK_report
	ON report (
		report_sid ASC
	);

ALTER TABLE report
	ADD
		CONSTRAINT PK_report
		PRIMARY KEY (
			report_sid
		);

ALTER TABLE diary
	ADD
		CONSTRAINT FK_users_TO_diary
		FOREIGN KEY (
			user_id
		)
		REFERENCES users (
			user_id
		);

ALTER TABLE notice
	ADD
		CONSTRAINT FK_users_TO_notice
		FOREIGN KEY (
			user_id
		)
		REFERENCES users (
			user_id
		);

ALTER TABLE famous_collection
	ADD
		CONSTRAINT FK_users_TO_famous_collection
		FOREIGN KEY (
			user_id
		)
		REFERENCES users (
			user_id
		);

ALTER TABLE comments
	ADD
		CONSTRAINT FK_diary_TO_comments
		FOREIGN KEY (
			diary_sid
		)
		REFERENCES diary (
			diary_sid
		);

ALTER TABLE comments
	ADD
		CONSTRAINT FK_famous_collection_TO_comments
		FOREIGN KEY (
			famous_sid
		)
		REFERENCES famous_collection (
			famous_sid
		);

ALTER TABLE comments
	ADD
		CONSTRAINT FK_users_TO_comments
		FOREIGN KEY (
			user_id
		)
		REFERENCES users (
			user_id
		);

ALTER TABLE report
	ADD
		CONSTRAINT FK_famous_collection_TO_report
		FOREIGN KEY (
			famous_sid
		)
		REFERENCES famous_collection (
			famous_sid
		);

ALTER TABLE report
	ADD
		CONSTRAINT FK_comments_TO_report
		FOREIGN KEY (
			comment_sid
		)
		REFERENCES comments (
			comment_sid
		);

ALTER TABLE report
	ADD
		CONSTRAINT FK_diary_TO_report
		FOREIGN KEY (
			diary_sid
		)
		REFERENCES diary (
			diary_sid
		);

ALTER TABLE report
	ADD
		CONSTRAINT FK_users_TO_report
		FOREIGN KEY (
			user_id
		)
		REFERENCES users (
			user_id
		);
		
ALTER TABLE comments
ADD CONSTRAINT check_exclusive_parent_comments
CHECK (
    (diary_sid IS NOT NULL AND famous_sid IS NULL) OR
    (diary_sid IS NULL AND famous_sid IS NOT NULL)
);

ALTER TABLE REPORT
ADD CONSTRAINT check_exclusive_parent_report
CHECK (
	(famous_sid IS NOT NULL AND comment_sid IS NULL AND diary_sid IS NULL) OR
	(famous_sid IS NULL AND comment_sid IS NOT NULL AND diary_sid IS NULL) OR
	(famous_sid IS NULL AND comment_sid IS NULL AND diary_sid IS NOT NULL)
);

