package com.flight.service;

import com.flight.dao.BookingDAO;
import com.flight.dao.TicketDAO;
import com.flight.model.Booking;
import com.flight.model.BookingWithFlightDTO;
import com.flight.model.Flight;
import com.flight.model.Ticket;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
public class BookingService {

    @Autowired
    private BookingDAO bookingDAO;

    @Autowired
    private TicketDAO ticketDAO;

    @Autowired
    private FlightService flightService;


    public Integer getAvailableSeats(Long flightId, Date journeyDate) {

        Flight flight = flightService.getFlightById(flightId);

        Integer bookedSeats = bookingDAO.getBookedSeatsCount(flightId, journeyDate);

        return flight.getCapacity() - bookedSeats;
    }


    @Transactional
    public Long createBooking(Long userId, Long flightId, Date journeyDate,
                              Integer numberOfSeats, Double totalAmount, List<Ticket> tickets) {

        Booking booking = new Booking();
        booking.setUserId(userId);
        booking.setFlightId(flightId);
        booking.setBookingDate(new Date());
        booking.setJourneyDate(journeyDate);
        booking.setSeats(numberOfSeats);
        booking.setTotalPrice(totalAmount);
        booking.setStatus("CONFIRMED");

        Long bookingId = bookingDAO.createBooking(booking);

        // Insert all tickets with this booking_id
        for (Ticket ticket : tickets) {
            ticket.setBookingId(bookingId);
            ticket.setStatus("CONFIRMED");
            ticket.setJourneyDate(journeyDate);
            ticketDAO.insertTicket(ticket);
        }

        return bookingId;
    }

    public List<BookingWithFlightDTO> getBookingsWithFlightDetails(Long userId) {
        return bookingDAO.getBookingsWithFlightDetails(userId);
    }

    public Booking getBookingById(Long bookingId) {
        return bookingDAO.getBookingById(bookingId);
    }

    @Transactional
    public void cancelBooking(Long bookingId) {
        bookingDAO.cancelBooking(bookingId);
        ticketDAO.cancelTicketsForBooking(bookingId);
    }




}
