package com.flight.exception;

public class UserNotAuthenticatedException extends RuntimeException {

    public UserNotAuthenticatedException(String message) {
        super(message);
    }
}

//Used in BookingController
//Used in UserDashboardController
//Used in AdminController
