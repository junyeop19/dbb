package com.diary.dao;

import java.sql.ResultSet;
import java.sql.SQLException;

import javax.sql.DataSource;
import org.springframework.jdbc.core.RowMapper;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.jdbc.core.JdbcTemplate;

import com.diary.vo.UserVO;

public class UserDao {

    Logger log = LogManager.getLogger(getClass());
    
    private DataSource dataSource;

    private JdbcTemplate jdbcTemplate;

    public UserDao() {
    }

    public void setDataSource(DataSource dataSource) {
        this.dataSource = dataSource;
        this.jdbcTemplate = new JdbcTemplate(this.dataSource);
    }

    private RowMapper<UserVO> userMapper = new RowMapper<UserVO>() {
        @Override
        public UserVO mapRow(ResultSet rs, int rowNum) throws SQLException {
            UserVO resultVO = new UserVO();

            resultVO.setUserId(rs.getString("user_id"));
            resultVO.setUserName(rs.getString("user_name"));
            resultVO.setUserPw(rs.getString("user_pw"));
            resultVO.setUserTel(rs.getString("user_tel"));
            resultVO.setUserEmail(rs.getString("user_email"));
            resultVO.setNickName(rs.getString("nickname"));
            resultVO.setAdminChk(rs.getString("admin_chk"));

            return resultVO;
        }
    };

    // 전체 삭제
    	public int deleteAll() throws SQLException {
		int flag = 0;
		StringBuilder sb = new StringBuilder(100);
		sb.append("  DELETE FROM users     \n");
		log.debug("1 sql:\n" + sb.toString());

		flag = jdbcTemplate.update(sb.toString());
		log.debug("2 flag:" + flag);
		return flag;
	}

    // 유저 등록
    public int addUser(UserVO param) {

        int flag = 0;

        StringBuilder sb = new StringBuilder(300);
        sb.append(" INSERT INTO users (                     \n");
        sb.append("     user_id,                            \n");
        sb.append("     user_name,                          \n");
        sb.append("     user_pw,                            \n");
        sb.append("     user_tel,                           \n");
        sb.append("     user_email,                         \n");
        sb.append("     nickname,                           \n");
        sb.append("     admin_chk,                          \n");
        sb.append("     last_rec_time,                      \n");
        sb.append("     last_report_time                    \n");
        sb.append(" ) VALUES (                              \n");
        sb.append("     ?, ?, ?, ?, ?, ?, ?,                \n");
        sb.append("     SYSTIMESTAMP, SYSTIMESTAMP          \n");
        sb.append(" )                                       \n");

        log.debug("sql : " + sb.toString());
        log.debug("parameters: " + param.toString());

        Object[] args = {
                         param.getUserId(),
                         param.getUserName(),
                         param.getUserPw(),
                         param.getUserTel(),
                         param.getUserEmail(),
                         param.getNickName(),
                         param.getAdminChk()};

        flag = jdbcTemplate.update(sb.toString(), args);

        return flag;
    }

    public int getCount() {
        StringBuilder sb = new StringBuilder(100);
        sb.append(" SELECT COUNT(*) FROM users    \n");

        log.debug("sql:\n" + sb.toString());

        int count = jdbcTemplate.queryForObject(sb.toString(), Integer.class);

        log.debug("count:" + count);

        return count;
    }
    public UserVO doSelectOne(String userId) {
        StringBuilder sb = new StringBuilder(200);
        sb.append(" SELECT                                 \n");
        sb.append("     user_id,                           \n");
        sb.append("     user_name,                         \n");
        sb.append("     user_pw,                           \n");
        sb.append("     user_tel,                          \n");
        sb.append("     user_email,                        \n");
        sb.append("     nickname,                          \n");
        sb.append("     admin_chk                          \n");
        sb.append(" FROM users                             \n");
        sb.append(" WHERE user_id = ?                      \n");

        log.debug("sql:\n" + sb.toString());
        log.debug("userId:" + userId);

        Object[] args = {userId};

        UserVO outVO = jdbcTemplate.queryForObject(sb.toString(), args, userMapper);

        log.debug("outVO:" + outVO.toString());

        return outVO;
    }
        

    
}
