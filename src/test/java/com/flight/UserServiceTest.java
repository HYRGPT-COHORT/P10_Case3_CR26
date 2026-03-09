package com.flight;
import com.flight.model.User;
import org.junit.Test;
import static org.junit.Assert.*;


public class UserServiceTest {

    @Test
    public void testPasswordMatching() {
        User user = new User();
        user.setEmail("test@example.com");
        user.setPassword("password123");
        user.setRole("User");

        String inputPassword = "password123";
        boolean passwordMatches = user.getPassword().equals(inputPassword);

        assertTrue("Password should match", passwordMatches);
    }

    @Test
    public void testPasswordNotMatching() {
        User user = new User();
        user.setEmail("test@example.com");
        user.setPassword("password123");
        user.setRole("User");


        String wrongPassword = "wrongpassword";
        boolean passwordMatches = user.getPassword().equals(wrongPassword);

        assertFalse("Password should NOT match", passwordMatches);
    }

    @Test
    public void testUserRoleIsUser() {
        User user = new User();
        user.setRole("User");

        assertEquals("Role should be User", "User", user.getRole());
    }

    @Test
    public void testUserRoleIsAdmin() {
        User user = new User();
        user.setRole("Admin");

        assertEquals("Role should be Admin", "Admin", user.getRole());
    }

    @Test
    public void testUserEmailIsSet() {
        User user = new User();
        user.setEmail("test@example.com");

        assertEquals("Email should match", "test@example.com", user.getEmail());
    }

    @Test
    public void testUserIdIsSet() {
        User user = new User();
        user.setUserId(100L);

        assertEquals("User ID should be 100", Long.valueOf(100L), user.getUserId());
    }

    @Test
    public void testNewUserHasNullId() {
        User user = new User();

        assertNull("New user should have null ID", user.getUserId());
    }

    @Test
    public void testUserObjectCreation() {
        User user = new User(1L, "test@example.com", "password123", "User");

        assertNotNull("User should not be null", user);
        assertEquals("test@example.com", user.getEmail());
        assertEquals("password123", user.getPassword());
        assertEquals("User", user.getRole());
        assertEquals(Long.valueOf(1L), user.getUserId());
    }
}
