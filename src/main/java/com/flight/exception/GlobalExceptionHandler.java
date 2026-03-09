package com.flight.exception;

import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@ControllerAdvice
public class GlobalExceptionHandler {


    @ExceptionHandler(UserNotAuthenticatedException.class)
    public String handleUserNotAuthenticated(
            UserNotAuthenticatedException ex,
            RedirectAttributes redirectAttributes) {

        redirectAttributes.addFlashAttribute("infoMessage", ex.getMessage());

        return "redirect:/login";
    }
}


