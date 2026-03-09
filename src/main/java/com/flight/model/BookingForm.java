package com.flight.model;

import org.springframework.format.annotation.DateTimeFormat;
import javax.validation.constraints.*;
import java.util.Date;


public class BookingForm {

    @NotNull(message = "Flight ID is required")
    private Long flightId;

    @NotNull(message = "Journey date is required")
    @Future(message = "Journey date must be in the future")
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date journeyDate;

    @NotNull(message = "Number of seats is required")
    @Min(value = 1, message = "At least 1 seat must be selected")
    @Max(value = 10, message = "Cannot book more than 10 seats at once")
    private Integer seats;

    public BookingForm() {
    }

    public BookingForm(Long flightId, Date journeyDate, Integer seats) {
        this.flightId = flightId;
        this.journeyDate = journeyDate;
        this.seats = seats;
    }

    

    public Long getFlightId() {
        return flightId;
    }

    public void setFlightId(Long flightId) {
        this.flightId = flightId;
    }

    public Date getJourneyDate() {
        return journeyDate;
    }

    public void setJourneyDate(Date journeyDate) {
        this.journeyDate = journeyDate;
    }

    public Integer getSeats() {
        return seats;
    }

    public void setSeats(Integer seats) {
        this.seats = seats;
    }
}
