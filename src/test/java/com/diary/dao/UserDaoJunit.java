package com.diary.dao;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNotNull;

import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.List;

import org.junit.After;
import org.junit.Before;
import org.junit.Ignore;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringRunner;

import com.diary.vo.UserVO;

import org.apache.logging.log4j.Logger;
import org.apache.logging.log4j.LogManager;


@RunWith(SpringRunner.class)
@ContextConfiguration(locations = {"classpath:/applicationContext.xml"})
public class UserDaoJunit {
    final Logger log = LogManager.getFormatterLogger(getClass());
    
    @Autowired
    ApplicationContext context;

    private UserDao userDao;

    UserDao dao;
    UserVO user01, user02;
    
    private void debug(String message) {
        log.debug(message);
    }

    @Before
    public void setUp() {
        // Initialize UserDao with a mock or real DataSource
        debug("┌──────────────────────────┐");
        debug("│──setup───────────────────│");
        debug("└──────────────────────────┘");
        dao = context.getBean("userDao", UserDao.class);

        user01 = new UserVO("John Doe", "johndoe", "password123", "123-456-7890", 
                            "johndoe@example.com", "Johnny", 
                            new Timestamp(System.currentTimeMillis()), 
                            "Y");
        user02 = new UserVO("John Doe", "johndoe2", "password123", "123-456-7890", 
                            "johndoe@example.com", "Johnny", 
                            new Timestamp(System.currentTimeMillis()), 
                            "Y");

        log.debug("user01: " + user01.toString());
        log.debug("user02: " + user02.toString());
        log.debug(dao);
    }
    @Ignore
    @After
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
    }
    
}