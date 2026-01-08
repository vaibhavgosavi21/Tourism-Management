package com.travel.DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.travel.DBConnection.DBConnection;
import com.travel.model.Booking;

public class BookingDAO {
    
    public boolean saveBooking(Booking booking) {
        String sql = "INSERT INTO bookings (booking_id, user_name, destination, amount, duration, status) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, booking.getBookingId());
            stmt.setString(2, booking.getUserName());
            stmt.setString(3, booking.getDestination());
            stmt.setDouble(4, booking.getAmount());
            stmt.setString(5, booking.getDuration());
            stmt.setString(6, booking.getStatus());
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Booking> getBookingsByUser(String userName) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT * FROM bookings WHERE user_name = ? ORDER BY booking_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, userName);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Booking booking = new Booking();
                booking.setId(rs.getInt("id"));
                booking.setBookingId(rs.getString("booking_id"));
                booking.setUserName(rs.getString("user_name"));
                booking.setDestination(rs.getString("destination"));
                booking.setAmount(rs.getDouble("amount"));
                booking.setDuration(rs.getString("duration"));
                booking.setStatus(rs.getString("status"));
                booking.setBookingDate(rs.getTimestamp("booking_date"));
                booking.setTravelDate(rs.getDate("travel_date"));
                bookings.add(booking);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return bookings;
    }
}