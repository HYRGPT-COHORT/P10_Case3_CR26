    package com.flight.controller;

    import com.flight.exception.UserNotAuthenticatedException;
    import com.flight.model.*;
    import com.flight.service.BookingService;
    import com.flight.service.FlightService;
    import org.springframework.beans.factory.annotation.Autowired;
    import org.springframework.format.annotation.DateTimeFormat;
    import org.springframework.stereotype.Controller;
    import org.springframework.ui.Model;
    import org.springframework.validation.BindingResult;
    import org.springframework.web.bind.annotation.*;
    import org.springframework.web.servlet.mvc.support.RedirectAttributes;

    import java.util.Date;
    import javax.servlet.http.HttpSession;
    import javax.validation.Valid;
    import java.util.ArrayList;
    import java.util.List;


    @Controller
    @RequestMapping("/booking")
    public class BookingController {

        @Autowired
        private FlightService flightService;

        @Autowired
        private BookingService bookingService;

        @GetMapping("/form")
        public String showBookingForm(@RequestParam("flightId") Long flightId,
                                      @RequestParam(value = "journeyDate", required = false)
                                      @DateTimeFormat(pattern = "yyyy-MM-dd") Date journeyDate,
                                      HttpSession session,
                                      Model model,
                                      RedirectAttributes redirectAttributes) {

            User loggedInUser = (User) session.getAttribute("loggedInUser");
            if (loggedInUser == null) {
                //Exception I have created
                throw new UserNotAuthenticatedException("Please Login to book the flight..");
            }

            Flight flight = flightService.getFlightById(flightId);

            // If journeyDate is provided I am calculaing the available seats
            Integer availableSeats = null;
            if (journeyDate != null) {
                availableSeats = bookingService.getAvailableSeats(flightId, journeyDate);
            }

            model.addAttribute("flight", flight);
            model.addAttribute("bookingForm", new BookingForm());
            model.addAttribute("availableSeats", availableSeats);
            model.addAttribute("selectedDate", journeyDate);

            return "booking-form";
        }


        @PostMapping("/form")
        public String processBookingForm(@RequestParam("flightId") Long flightId,
                                         @Valid @ModelAttribute("bookingForm") BookingForm bookingForm,
                                         BindingResult bindingResult,
                                         HttpSession session,
                                         Model model) {


            Flight flight = flightService.getFlightById(flightId);
            model.addAttribute("flight", flight);

            if (bindingResult.hasErrors()) {
                return "booking-form";
            }


            Integer availableSeats = bookingService.getAvailableSeats(
                    flightId,
                    bookingForm.getJourneyDate()
            );

            if (availableSeats < bookingForm.getSeats()) {
                model.addAttribute("errorMessage",
                        "Only " + availableSeats + " seats available. Please reduce number of passengers.");
                return "booking-form";
            }

            session.setAttribute("bookingFlightId", flightId);
            session.setAttribute("bookingJourneyDate", bookingForm.getJourneyDate());
            session.setAttribute("bookingNumberOfPassengers", bookingForm.getSeats());
            session.setAttribute("currentPassengerIndex", 0);
            session.setAttribute("passengersList", new ArrayList<Ticket>());


            return "redirect:/booking/add-passenger";
        }


        @GetMapping("/add-passenger")
        public String showAddPassengerForm(HttpSession session, Model model) {

            Integer currentIndex = (Integer) session.getAttribute("currentPassengerIndex");
            Integer totalPassengers = (Integer) session.getAttribute("bookingNumberOfPassengers");
            Long flightId = (Long) session.getAttribute("bookingFlightId");


            Flight flight = flightService.getFlightById(flightId);


            model.addAttribute("flight", flight);
            model.addAttribute("passengerForm", new PassengerForm());
            model.addAttribute("currentPassengerNumber", currentIndex + 1);
            model.addAttribute("totalPassengers", totalPassengers);

            return "add-passenger";
        }


        @PostMapping("/add-passenger")
        public String processAddPassengerForm(@Valid @ModelAttribute("passengerForm") PassengerForm passengerForm,
                                              BindingResult bindingResult,
                                              HttpSession session,
                                              Model model) {


            Integer currentIndex = (Integer) session.getAttribute("currentPassengerIndex");
            Integer totalPassengers = (Integer) session.getAttribute("bookingNumberOfPassengers");
            Long flightId = (Long) session.getAttribute("bookingFlightId");

            Flight flight = flightService.getFlightById(flightId);
            model.addAttribute("flight", flight);
            model.addAttribute("currentPassengerNumber", currentIndex + 1);
            model.addAttribute("totalPassengers", totalPassengers);

            if (bindingResult.hasErrors()) {
                return "add-passenger";
            }

            Ticket ticket = new Ticket();
            ticket.setPassengerName(passengerForm.getPassengerName());
            ticket.setPassengerAge(passengerForm.getPassengerAge());
            ticket.setPassengerGender(passengerForm.getPassengerGender());

            @SuppressWarnings("unchecked")
            List<Ticket> passengersList = (List<Ticket>) session.getAttribute("passengersList");
            passengersList.add(ticket);

            currentIndex++;
            session.setAttribute("currentPassengerIndex", currentIndex);


            if (currentIndex < totalPassengers) {

                return "redirect:/booking/add-passenger";
            } else {

                return "redirect:/booking/confirm";
            }
        }

        @GetMapping("/confirm")
        public String confirmBooking(HttpSession session, Model model) {


            User loggedInUser = (User) session.getAttribute("loggedInUser");

            // Get booking data from session
            Long flightId = (Long) session.getAttribute("bookingFlightId");
            Date journeyDate = (Date) session.getAttribute("bookingJourneyDate");
            Integer numberOfPassengers = (Integer) session.getAttribute("bookingNumberOfPassengers");

            @SuppressWarnings("unchecked")
            List<Ticket> passengersList = (List<Ticket>) session.getAttribute("passengersList");

            Flight flight = flightService.getFlightById(flightId);

            // Calculate total amount
            Double totalAmount = flight.getPricePerSeat() * numberOfPassengers;

            Long bookingId = bookingService.createBooking(
                    loggedInUser.getUserId(),
                    flightId,
                    journeyDate,
                    numberOfPassengers,
                    totalAmount,
                    passengersList
            );

            // Clear session booking data
            session.removeAttribute("bookingFlightId");
            session.removeAttribute("bookingJourneyDate");
            session.removeAttribute("bookingNumberOfPassengers");
            session.removeAttribute("currentPassengerIndex");
            session.removeAttribute("passengersList");

            // Add data to model for confirmation page
            model.addAttribute("bookingId", bookingId);
            model.addAttribute("flight", flight);
            model.addAttribute("journeyDate", journeyDate);
            model.addAttribute("numberOfPassengers", numberOfPassengers);
            model.addAttribute("totalAmount", totalAmount);

            return "booking-confirmation";
        }
    }
