package com.flight.dao;

import com.flight.model.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class FlightDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private static final class FlightRowMapper implements RowMapper<Flight> {
        @Override
        public Flight mapRow(ResultSet rs, int rowNum) throws SQLException {
            Flight flight = new Flight();
            flight.setFlightId(rs.getLong("flight_id"));
            flight.setFlightNumber(rs.getString("flight_number"));
            flight.setSource(rs.getString("source"));
            flight.setDestination(rs.getString("destination"));
            flight.setDepartureTime(rs.getString("departure_time"));
            flight.setArrivalTime(rs.getString("arrival_time"));
            flight.setCapacity(rs.getInt("capacity"));
            flight.setPricePerSeat(rs.getDouble("price_per_seat"));
            return flight;
        }
    }

    public List<Flight> searchFlights(String source, String destination) {
        String sql = "SELECT * FROM flight WHERE source = ? AND destination = ?";
        return jdbcTemplate.query(sql, new FlightRowMapper(), source, destination);
    }

    public Flight getFlightById(Long flightId) {
        String sql = "SELECT * FROM flight WHERE flight_id = ?";
        return jdbcTemplate.queryForObject(sql, new FlightRowMapper(), flightId);
    }


    public boolean isFlightNumberExists(String flightNumber) {
        String sql = "SELECT COUNT(*) FROM flight WHERE flight_number = ?";
        try {
            Integer count = jdbcTemplate.queryForObject(sql, Integer.class, flightNumber);
            return count != null && count > 0;
        } catch (Exception e) {
            return false;
        }
    }

    public void addFlight(Flight flight) {
        String sql = "INSERT INTO flight (flight_number, source, destination, departure_time, arrival_time, capacity, price_per_seat) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";

        jdbcTemplate.update(sql,
                flight.getFlightNumber(),
                flight.getSource(),
                flight.getDestination(),
                flight.getDepartureTime(),
                flight.getArrivalTime(),
                flight.getCapacity(),
                flight.getPricePerSeat()
        );
    }



    public List<Flight> getAllUpcomingFlights() {
        String sql = "SELECT flight_id, flight_number, source, destination, " +
                "departure_time, arrival_time, capacity, price_per_seat " +
                "FROM flight " +
                "WHERE departure_time >= NOW() " +
                "ORDER BY departure_time";

        return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(Flight.class));
    }


    public List<Flight> getAllCompletedFlights() {
        String sql = "SELECT flight_id, flight_number, source, destination, " +
                "departure_time, arrival_time, capacity, price_per_seat " +
                "FROM flight " +
                "WHERE departure_time < NOW() " +
                "ORDER BY departure_time DESC";

        return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(Flight.class));
    }

}
