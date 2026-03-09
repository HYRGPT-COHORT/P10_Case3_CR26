package com.flight.controller;

import com.flight.exception.UserNotAuthenticatedException;
import com.flight.model.Flight;
import com.flight.model.User;
import com.flight.service.FlightService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private FlightService flightService;


    @GetMapping("/dashboard")
    public String adminDashboard(HttpSession session, Model model) {
        // if user is logged in
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            throw new UserNotAuthenticatedException("Please login to access admin panel..");
        }

        if (!"Admin".equals(loggedInUser.getRole())) {
            return "redirect:/user/dashboard";
        }

        return "admin-dashboard";
    }


    @GetMapping("/add-flight")
    public String showAddFlightForm(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            return "redirect:/login";
        }

        if (!"Admin".equals(loggedInUser.getRole())) {
            return "redirect:/user/dashboard";
        }

        model.addAttribute("flight", new Flight());
        return "add-flight";
    }


    @PostMapping("/add-flight")
    public String addFlight(@Valid @ModelAttribute("flight") Flight flight,
                            BindingResult bindingResult,
                            HttpSession session,
                            RedirectAttributes redirectAttributes,
                            Model model) {

        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            return "redirect:/login";
        }

        if (!"Admin".equals(loggedInUser.getRole())) {
            return "redirect:/user/dashboard";
        }

        if (bindingResult.hasErrors()) {
            return "add-flight";
        }

        if (flightService.isFlightNumberExists(flight.getFlightNumber())) {
            model.addAttribute("errorMessage", "Flight number '" + flight.getFlightNumber() + "' already exists!");
            return "add-flight";
        }

        try {
            flightService.addFlight(flight);
            redirectAttributes.addFlashAttribute("successMessage", "Flight added successfully!");
        } catch (Exception e) {
            model.addAttribute("errorMessage", "Error adding flight: " + e.getMessage());
            return "add-flight";
        }

        return "redirect:/admin/add-flight";
    }


    @GetMapping("/view-flights")
    public String viewFlights(HttpSession session, Model model) {

        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            return "redirect:/login";
        }

        if (!"Admin".equals(loggedInUser.getRole())) {
            return "redirect:/user/dashboard";
        }

        List<Flight> upcomingFlights = flightService.getAllUpcomingFlights();
        List<Flight> completedFlights = flightService.getAllCompletedFlights();

        model.addAttribute("upcomingFlights", upcomingFlights);
        model.addAttribute("completedFlights", completedFlights);

        return "view-flights";
    }
}
