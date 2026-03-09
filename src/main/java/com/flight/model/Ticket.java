package com.flight.model;

import java.util.Date;

public class Ticket {
    private Long ticketId;           // ticket_id (PRIMARY KEY)
    private Long bookingId;          // booking_id (FOREIGN KEY)
    private String passengerName;
    private Integer passengerAge;
    private String passengerGender;
    private String status;
    private Date journeyDate;


    public Ticket() {}

    public Ticket(Long ticketId, Long bookingId, String passengerName,
                  Integer passengerAge, String passengerGender, String status) {
        this.ticketId = ticketId;
        this.bookingId = bookingId;
        this.passengerName = passengerName;
        this.passengerAge = passengerAge;
        this.passengerGender = passengerGender;
        this.status = status;
    }

    public Long getTicketId() {
        return ticketId;
    }

    public void setTicketId(Long ticketId) {
        this.ticketId = ticketId;
    }

    public Long getBookingId() {
        return bookingId;
    }

    public void setBookingId(Long bookingId) {
        this.bookingId = bookingId;
    }

    public String getPassengerName() {
        return passengerName;
    }

    public void setPassengerName(String passengerName) {
        this.passengerName = passengerName;
    }

    public Integer getPassengerAge() {
        return passengerAge;
    }

    public void setPassengerAge(Integer passengerAge) {
        this.passengerAge = passengerAge;
    }

    public String getPassengerGender() {
        return passengerGender;
    }

    public void setPassengerGender(String passengerGender) {
        this.passengerGender = passengerGender;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
    public Date getJourneyDate() {
        return journeyDate;
    }

    public void setJourneyDate(Date journeyDate) {
        this.journeyDate = journeyDate;
    }
}
