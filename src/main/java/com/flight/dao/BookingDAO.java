package com.flight.dao;

import com.flight.model.Booking;
import com.flight.model.BookingWithFlightDTO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;


@Repository
public class BookingDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;


    public Long createBooking(Booking booking) {
        String sql = "INSERT INTO booking (user_id, flight_id, booking_date, journey_date, seats, total_price, status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setLong(1, booking.getUserId());
            ps.setLong(2, booking.getFlightId());
            ps.setDate(3, new Date(booking.getBookingDate().getTime()));
            ps.setDate(4, new Date(booking.getJourneyDate().getTime()));
            ps.setInt(5, booking.getSeats());  // ✅ Changed from getNumberOfSeats()
            ps.setDouble(6, booking.getTotalPrice());
            ps.setString(7, booking.getStatus());
            return ps;
        }, keyHolder);

        return keyHolder.getKey().longValue();
    }


    public int getBookedSeatsCount(Long flightId, java.util.Date journeyDate) {
        String sql = "SELECT COALESCE(SUM(seats), 0) FROM booking " +  // ✅ Changed from number_of_seats
                "WHERE flight_id = ? AND journey_date = ? AND status = 'CONFIRMED'";

        return jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                flightId,
                new Date(journeyDate.getTime())
        );
    }


    public List<Booking> getBookingsByUserId(Long userId) {
        String sql = "SELECT * FROM booking WHERE user_id = ? ORDER BY booking_date DESC";

        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            Booking booking = new Booking();
            booking.setBookingId(rs.getLong("booking_id"));
            booking.setUserId(rs.getLong("user_id"));
            booking.setFlightId(rs.getLong("flight_id"));
            booking.setBookingDate(rs.getDate("booking_date"));
            booking.setJourneyDate(rs.getDate("journey_date"));
            booking.setSeats(rs.getInt("seats"));  // ✅ Changed from number_of_seats
            booking.setTotalPrice(rs.getDouble("total_price"));
            booking.setStatus(rs.getString("status"));
            return booking;
        }, userId);
    }


    public Booking getBookingById(Long bookingId) {
        String sql = "SELECT * FROM booking WHERE booking_id = ?";

        return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {
            Booking booking = new Booking();
            booking.setBookingId(rs.getLong("booking_id"));
            booking.setUserId(rs.getLong("user_id"));
            booking.setFlightId(rs.getLong("flight_id"));
            booking.setBookingDate(rs.getDate("booking_date"));
            booking.setJourneyDate(rs.getDate("journey_date"));
            booking.setSeats(rs.getInt("seats"));  // ✅ Changed from number_of_seats
            booking.setTotalPrice(rs.getDouble("total_price"));
            booking.setStatus(rs.getString("status"));
            return booking;
        }, bookingId);
    }


    public void cancelBooking(Long bookingId) {
        String sql = "UPDATE booking SET status = 'CANCELLED' WHERE booking_id = ?";
        jdbcTemplate.update(sql, bookingId);
    }
    public List<BookingWithFlightDTO> getBookingsWithFlightDetails(Long userId) {
        String sql = "SELECT b.booking_id, b.user_id, b.booking_date, b.journey_date, " +
                "b.seats, b.total_price, b.status, " +
                    "f.flight_id, f.flight_number, f.source, f.destination, " +
                "f.departure_time, f.arrival_time " +
                "FROM booking b " +
                "JOIN flight f ON b.flight_id = f.flight_id " +
                "WHERE b.user_id = ? " +
                "ORDER BY b.booking_date DESC";

        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            BookingWithFlightDTO dto = new BookingWithFlightDTO();
            // Booking fields
            dto.setBookingId(rs.getLong("booking_id"));
            dto.setUserId(rs.getLong("user_id"));
            dto.setBookingDate(rs.getDate("booking_date"));
            dto.setJourneyDate(rs.getDate("journey_date"));
            dto.setSeats(rs.getInt("seats"));
            dto.setTotalPrice(rs.getDouble("total_price"));
            dto.setStatus(rs.getString("status"));
            // Flight fields
            dto.setFlightId(rs.getLong("flight_id"));
            dto.setFlightNumber(rs.getString("flight_number"));
            dto.setSource(rs.getString("source"));
            dto.setDestination(rs.getString("destination"));
            dto.setDepartureTime(rs.getString("departure_time"));
            dto.setArrivalTime(rs.getString("arrival_time"));
            return dto;
        }, userId);
    }
}
