package com.diary.dao;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.sql.SQLException;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit.jupiter.SpringExtension;

import com.diary.vo.UserVO;


@ExtendWith(SpringExtension.class)
@ContextConfiguration(locations = {"classpath:/applicationContext.xml"})
public class UserDaoJunit {
    final Logger log = LogManager.getFormatterLogger(getClass());
    
    @Autowired
    ApplicationContext context;

    UserDao dao;
    UserVO user01, user02;
    
    private void debug(String message) {
        log.debug(message);
    }

    @BeforeEach
    public void setUp() {
        // Initialize UserDao with a mock or real DataSource
        debug("┌──────────────────────────┐");
        debug("│──setup───────────────────│");
        debug("└──────────────────────────┘");
        dao = context.getBean("userDao", UserDao.class);

        user01 = new UserVO("johndoe", "John Doe", "password123", "123-456-7890", 
                            "johndoe@example.com", "Johnny", "Y");
        user02 = new UserVO("johndoe2", "John Doe", "password123", "123-456-7891", 
                            "johndoe2@example.com", "Johnny2", "Y");

        log.debug("user01: " + user01.toString());
        log.debug("user02: " + user02.toString());
        log.debug(dao);
    }
    @Disabled
    @AfterEach
    public void tearDown() {
        debug("┌──────────────────────────┐");
        debug("│─tearDown─────────────────│");
        debug("└──────────────────────────┘");
    }



    @Test
    public void testAddUser() throws SQLException {
        // Create a UserVO object with test data
        
        dao.deleteAll();

        // Call addUser and assert the result
        int result = dao.addUser(user01);
        assertEquals(1, result);

        result = dao.addUser(user02);
        assertEquals(1, result);

        int count = dao.getCount();
        assertEquals(2, count);

        UserVO selectedUser = dao.doSelectOne(user01.getUserId());
        assertEquals(user01.getUserName(), selectedUser.getUserName());
        assertEquals(user01.getUserId(), selectedUser.getUserId());

    }
       
}