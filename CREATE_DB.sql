drop table diary cascade constraints;
drop table comments cascade constraints;
drop table users cascade constraints;

-- Sequence 삭제 (이미 있을 경우)
DROP SEQUENCE users_seq;
DROP SEQUENCE diary_seq;
DROP SEQUENCE comments_seq;

-- Sequence 생성
CREATE SEQUENCE users_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

CREATE SEQUENCE diary_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

CREATE SEQUENCE comments_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

CREATE TABLE comments
(
  comments_sid            NUMBER(10)    NOT NULL,
  comments_content        VARCHAR2(255) NOT NULL,
  comments_recommendcount NUMBER(5)     DEFAULT 0 NOT NULL,
  comments_reportcount    NUMBER(5)     DEFAULT 0 NOT NULL,
  comments_uploaddate     TIMESTAMP     NOT NULL,
  sid_id                 NUMBER(10)    NOT NULL,
  diary_no               NUMBER(10)    NOT NULL,
  CONSTRAINT PK_comment PRIMARY KEY (comments_sid)
);

COMMENT ON TABLE comments IS '댓글';

CREATE TABLE diary
(
  diary_no             NUMBER(10)   NOT NULL,
  diary_title          VARCHAR2(20) NOT NULL,
  diary_content        VARCHAR2(20) NOT NULL,
  diary_uploaddate     TIMESTAMP    NOT NULL,
  diary_viewcount      NUMBER(5)    DEFAULT 0 NOT NULL,
  diary_recommendcount NUMBER(5)    DEFAULT 0 NOT NULL,
  diary_reportcount    NUMBER(5)    DEFAULT 0 NOT NULL,
  diary_status         CHAR(1)      NOT NULL,
  diary_category       VARCHAR(10)  NOT NULL,
  sid_id               NUMBER(10)   NOT NULL,
  CONSTRAINT PK_diary PRIMARY KEY (diary_no)
);

COMMENT ON TABLE diary IS '메인일기장';

CREATE TABLE users
(
  sid_id     NUMBER(10)    NOT NULL,
  users_name  VARCHAR2(20)  NOT NULL,
  users_id    VARCHAR2(20)  NOT NULL UNIQUE,
  users_pw    VARCHAR2(100) NOT NULL,
  users_tel   VARCHAR2(13)  NOT NULL,
  users_email VARCHAR2(255) NOT NULL,
  nickname   VARCHAR2(10)  NOT NULL,
  reg_id     TIMESTAMP     NOT NULL,
  admin_chk  CHAR(1)       DEFAULT 'N' NOT NULL,
  CONSTRAINT PK_user PRIMARY KEY (sid_id)
);

COMMENT ON TABLE users IS '사용자';

ALTER TABLE comments
  ADD CONSTRAINT FK_user_TO_comments
    FOREIGN KEY (sid_id)
    REFERENCES users (sid_id);

ALTER TABLE comments
  ADD CONSTRAINT FK_diary_TO_comments
    FOREIGN KEY (diary_no)
    REFERENCES diary (diary_no);

ALTER TABLE diary
  ADD CONSTRAINT FK_user_TO_diary
    FOREIGN KEY (sid_id)
    REFERENCES users (sid_id);