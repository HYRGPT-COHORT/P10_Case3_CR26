package com.flight.controller;

import com.flight.exception.UserNotAuthenticatedException;
import com.flight.model.Booking;
import com.flight.model.BookingWithFlightDTO;
import com.flight.model.Flight;
import com.flight.model.Ticket;
import com.flight.model.User;
import com.flight.service.BookingService;
import com.flight.service.FlightService;
import com.flight.service.TicketService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/user")
public class UserDashboardController {

    @Autowired
    private BookingService bookingService;

    @Autowired
    private TicketService ticketService;

    @Autowired
    private FlightService flightService;


    @GetMapping("/dashboard")
    public String showDashboard(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            //Global Exception
            throw new UserNotAuthenticatedException("Please login to continue..");
        }

        model.addAttribute("user", loggedInUser);
        return "user-dashboard";
    }


    @GetMapping("/my-bookings")
    public String showMyBookings(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/login";
        }
        List<BookingWithFlightDTO> bookings = bookingService.getBookingsWithFlightDetails(loggedInUser.getUserId());

        model.addAttribute("bookings", bookings);
        model.addAttribute("user", loggedInUser);
        return "my-bookings";
    }


    @GetMapping("/view-tickets")
    public String showTickets(@RequestParam("bookingId") Long bookingId,
                              HttpSession session,
                              Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        Booking booking = bookingService.getBookingById(bookingId);
        Flight flight = flightService.getFlightById(booking.getFlightId());
        List<Ticket> tickets = ticketService.getTicketsByBookingId(bookingId);

        model.addAttribute("booking", booking);
        model.addAttribute("flight", flight);
        model.addAttribute("tickets", tickets);
        model.addAttribute("user", loggedInUser);
        return "view-tickets";
    }

    @PostMapping("/cancel-booking")
    public String cancelBooking(@RequestParam("bookingId") Long bookingId,
                                HttpSession session,
                                RedirectAttributes redirectAttributes) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        bookingService.cancelBooking(bookingId);

        redirectAttributes.addFlashAttribute("successMessage", "Booking cancelled successfully!");
        return "redirect:/user/my-bookings";
    }
}
