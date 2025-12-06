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

            resultVO.setSidId(rs.getInt("sid_id"));
            resultVO.setUsersName(rs.getString("users_name"));
            resultVO.setUsersId(rs.getString("users_id"));
            resultVO.setUsersPw(rs.getString("users_pw"));
            resultVO.setUsersTEL(rs.getString("users_tel"));
            resultVO.setUsersEmail(rs.getString("users_email"));
            resultVO.setNickName(rs.getString("nickname"));
            resultVO.setRegId(rs.getTimestamp("reg_id"));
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
        sb.append("     sid_id,                             \n");
        sb.append("     users_name,                         \n");
        sb.append("     users_id,                           \n");
        sb.append("     users_pw,                           \n");
        sb.append("     users_tel,                          \n");
        sb.append("     users_email,                        \n");
        sb.append("     nickname,                           \n");
        sb.append("     reg_id,                             \n");
        sb.append("     admin_chk                           \n");
        sb.append(" ) VALUES (                              \n");
        sb.append("     users_seq.NEXTVAL, ?, ?, ?, ?, ?, ?, ?, ?  \n");
        sb.append(" )                                       \n");

        log.debug("sql : " + sb.toString());
        log.debug("parameters: " + param.toString());

        Object[] args = {
                         param.getUsersName(),
                         param.getUsersId(),
                         param.getUsersPw(),
                         param.getUsersTEL(),
                         param.getUsersEmail(),
                         param.getNickName(),
                         param.getRegId(),
                         param.getAdminChk()};

        flag = jdbcTemplate.update(sb.toString(), args);

        return flag;
    }


    
}
