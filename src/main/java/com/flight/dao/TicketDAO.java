package com.flight.dao;
import com.flight.model.Ticket;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class TicketDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private static final class TicketRowMapper implements RowMapper<Ticket> {
        @Override
        public Ticket mapRow(ResultSet rs, int rowNum) throws SQLException {
            Ticket ticket = new Ticket();
            ticket.setTicketId(rs.getLong("pnr_no"));
            ticket.setBookingId(rs.getLong("booking_id"));
            ticket.setPassengerName(rs.getString("passenger_name"));
            ticket.setPassengerAge(rs.getInt("age"));
            ticket.setPassengerGender(rs.getString("gender"));
            ticket.setStatus(rs.getString("status"));
            return ticket;
        }
    }

    public int insertTicket(Ticket ticket) {
        String sql = "INSERT INTO ticket (booking_id, passenger_name, age, gender,journey_date,status) " +  // ✅ FIXED
                "VALUES (?, ?, ?, ?, ?, ?)";

        return jdbcTemplate.update(sql,
                ticket.getBookingId(),
                ticket.getPassengerName(),
                ticket.getPassengerAge(),
                ticket.getPassengerGender(),
                ticket.getJourneyDate(),
                ticket.getStatus()
        );
    }


    public List<Ticket> getTicketsByBookingId(Long bookingId) {
        String sql = "SELECT * FROM ticket WHERE booking_id = ? ORDER BY pnr_no";
        return jdbcTemplate.query(sql, new TicketRowMapper(), bookingId);
    }


    public void cancelTicketsForBooking(Long bookingId) {
        String sql = "UPDATE ticket SET status = 'CANCELLED' WHERE booking_id = ?";
        jdbcTemplate.update(sql, bookingId);
    }


}
