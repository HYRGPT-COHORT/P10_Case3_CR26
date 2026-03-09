package com.flight.service;

import com.flight.dao.FlightDAO;
import com.flight.model.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class FlightService {
    @Autowired
    private FlightDAO flightDAO;

    public List<Flight> searchFlights(String source, String destination) {
        return flightDAO.searchFlights(source, destination);
    }

    public Flight getFlightById(Long flightId) {
        return flightDAO.getFlightById(flightId);
    }



    public boolean isFlightNumberExists(String flightNumber) {
        return flightDAO.isFlightNumberExists(flightNumber);
    }


    public void addFlight(Flight flight) {
        flightDAO.addFlight(flight);
    }


    public List<Flight> getAllUpcomingFlights() {
        return flightDAO.getAllUpcomingFlights();
    }


    public List<Flight> getAllCompletedFlights() {
        return flightDAO.getAllCompletedFlights();
    }






}
