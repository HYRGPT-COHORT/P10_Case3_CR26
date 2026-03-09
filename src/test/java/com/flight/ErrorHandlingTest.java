package com.flight;

import org.junit.Test;
import static org.junit.Assert.*;

public class ErrorHandlingTest {


    @Test
    public void testLoginError_EmptyEmail() {
        String email = "";
        String password = "pass123";

        String errorMsg = getLoginError(email, password);

        assertEquals("Email cannot be empty", errorMsg);
    }

    @Test
    public void testLoginError_EmptyPassword() {
        String email = "test@example.com";
        String password = "";

        String errorMsg = getLoginError(email, password);

        assertEquals("Password cannot be empty", errorMsg);
    }

    @Test
    public void testLoginError_BothEmpty() {
        String email = "";
        String password = "";

        String errorMsg = getLoginError(email, password);

        assertEquals("Email cannot be empty", errorMsg);
    }

    @Test
    public void testLoginError_NoError() {
        String email = "test@example.com";
        String password = "pass123";

        String errorMsg = getLoginError(email, password);

        assertNull("No error for valid inputs", errorMsg);
    }

    @Test
    public void testSignupError_EmailExists() {
        boolean emailExists = true;

        String errorMsg = getSignupError(emailExists, "pass123");

        assertEquals("Email already registered", errorMsg);
    }

    @Test
    public void testSignupError_PasswordTooShort() {
        boolean emailExists = false;
        String password = "123";

        String errorMsg = getSignupError(emailExists, password);

        assertEquals("Password must be at least 6 characters", errorMsg);
    }

    @Test
    public void testSignupError_NoError() {
        boolean emailExists = false;
        String password = "password123";

        String errorMsg = getSignupError(emailExists, password);

        assertNull("No error for valid signup", errorMsg);
    }

    // Test class method

    private String getLoginError(String email, String password) {
        if (email == null || email.isEmpty()) {
            return "Email cannot be empty";
        }
        if (password == null || password.isEmpty()) {
            return "Password cannot be empty";
        }
        return null;
    }

    private String getSignupError(boolean emailExists, String password) {
        if (emailExists) {
            return "Email already registered";
        }
        if (password == null || password.length() < 6) {
            return "Password must be at least 6 characters";
        }
        return null;
    }
}
