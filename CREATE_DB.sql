DROP TABLE comments CASCADE CONSTRAINTS;
DROP TABLE users CASCADE CONSTRAINTS;
DROP TABLE famous_collection CASCADE CONSTRAINTS;
DROP TABLE notice CASCADE CONSTRAINTS;
DROP TABLE diary CASCADE CONSTRAINTS;

-- Sequence 삭제
DROP SEQUENCE users_seq;
DROP SEQUENCE diary_seq;
DROP SEQUENCE comments_seq;
DROP SEQUENCE famous_seq;
DROP SEQUENCE notice_seq;

-- Sequence 생성
CREATE SEQUENCE users_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE diary_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE comments_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE famous_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE notice_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;

-- Table: users (ERD: user)
-- Oracle 예약어 'USER' 충돌 방지를 위해 'users' 사용
CREATE TABLE users
(
  sid_id     NUMBER(10)    NOT NULL,
  user_name  VARCHAR2(20)  NOT NULL,
  user_id    VARCHAR2(20)  NOT NULL UNIQUE,
  user_pw    VARCHAR2(100) NOT NULL,
  user_tel   VARCHAR2(13)  NOT NULL,
  user_email VARCHAR2(255) NOT NULL UNIQUE,
  nickname   VARCHAR2(10)  NOT NULL,
  admin_chk  CHAR(1)       DEFAULT 'N' NOT NULL,
  CONSTRAINT PK_users PRIMARY KEY (sid_id)
);
COMMENT ON TABLE users IS '사용자';

-- Table: famous_collection (ERD: famous_collection)
CREATE TABLE famous_collection
(
  famous_sid            NUMBER(10)    NOT NULL,
  famous_writer         VARCHAR2(20)  NOT NULL,
  famous_content        VARCHAR2(100) NOT NULL,
  famous_emotion        CHAR(1)       DEFAULT 'P' NOT NULL,
  famous_viewcount      NUMBER(5)     DEFAULT 0 NOT NULL,
  famous_recommendcount NUMBER(5)     DEFAULT 0 NOT NULL,
  famous_time           TIMESTAMP     NOT NULL,
  famous_reportcount    NUMBER(5)     DEFAULT 0 NOT NULL,
  sid_id                NUMBER(10)    NOT NULL,
  CONSTRAINT PK_famous_collection PRIMARY KEY (famous_sid)
);

COMMENT ON TABLE famous_collection IS '명언 모음집';

-- Table: notice (ERD: notice)
CREATE TABLE notice
(
  notice_sid        NUMBER(10)     NOT NULL,
  notice_title      VARCHAR2(20)   NOT NULL,
  notice_content    VARCHAR2(3000),
  notice_updatedate TIMESTAMP      NOT NULL,
  notice_time       TIMESTAMP      NOT NULL,
  sid_id            NUMBER(10)     NOT NULL,
  CONSTRAINT PK_notice PRIMARY KEY (notice_sid)
);


COMMENT ON TABLE notice IS '공지사항';

-- Table: diary (ERD: diary)
CREATE TABLE diary
(
  diary_no             NUMBER(10)     NOT NULL,
  diary_title          VARCHAR2(20)   NOT NULL,
  diary_content        VARCHAR2(3000) NOT NULL,
  diary_uploaddate     TIMESTAMP      NOT NULL,
  diary_viewcount      NUMBER(5)      DEFAULT 0 NOT NULL,
  diary_recommendcount NUMBER(5)      DEFAULT 0 NOT NULL,
  diary_reportcount    NUMBER(5)      DEFAULT 0 NOT NULL,
  diary_status         CHAR(1)        NOT NULL,
  diary_category       VARCHAR(10)    NOT NULL,
  sid_id               NUMBER(10)     NOT NULL,
  CONSTRAINT PK_diary PRIMARY KEY (diary_no)
);

COMMENT ON TABLE diary IS '메인일기장';

-- Table: comments (ERD: comment)
-- Oracle 예약어 'COMMENT' 충돌 방지 및 관례상 'comments' 사용
CREATE TABLE comments
(
  comment_sid            NUMBER(10)    NOT NULL,
  comment_content        VARCHAR2(255) NOT NULL,
  comment_recommendcount NUMBER(5)     DEFAULT 0 NOT NULL,
  comment_reportcount    NUMBER(5)     DEFAULT 0 NOT NULL,
  comment_uploaddate     TIMESTAMP     NOT NULL,
  sid_id                 NUMBER(10)    NOT NULL,
  diary_no               NUMBER(10)    NULL,
  famous_sid             NUMBER(10)    NULL,
  CONSTRAINT PK_comments PRIMARY KEY (comment_sid)
);

COMMENT ON TABLE comments IS '댓글';

--foreign Keys
ALTER TABLE comments
  ADD CONSTRAINT FK_users_TO_comments
    FOREIGN KEY (sid_id)
    REFERENCES users (sid_id);

ALTER TABLE comments
  ADD CONSTRAINT FK_diary_TO_comments
    FOREIGN KEY (diary_no)
    REFERENCES diary (diary_no);

ALTER TABLE diary
  ADD CONSTRAINT FK_users_TO_diary
    FOREIGN KEY (sid_id)
    REFERENCES users (sid_id);

ALTER TABLE famous_collection
  ADD CONSTRAINT FK_users_TO_famous_collection
    FOREIGN KEY (sid_id)
    REFERENCES users (sid_id);

ALTER TABLE comments
  ADD CONSTRAINT FK_famous_collection_TO_comments
    FOREIGN KEY (famous_sid)
    REFERENCES famous_collection (famous_sid);

ALTER TABLE notice
  ADD CONSTRAINT FK_users_TO_notice
    FOREIGN KEY (sid_id)
    REFERENCES users (sid_id);

ALTER TABLE comments
ADD CONSTRAINT check_exclusive_parent
CHECK (
    (diary_no IS NOT NULL AND famous_sid IS NULL) OR
    (diary_no IS NULL AND famous_sid IS NOT NULL)
);