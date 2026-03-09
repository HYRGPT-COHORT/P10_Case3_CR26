package com.flight.service;

import com.flight.dao.TicketDAO;
import com.flight.model.Ticket;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TicketService {

    @Autowired
    private TicketDAO ticketDAO;

    public List<Ticket> getTicketsByBookingId(Long bookingId) {
        return ticketDAO.getTicketsByBookingId(bookingId);
    }
}
