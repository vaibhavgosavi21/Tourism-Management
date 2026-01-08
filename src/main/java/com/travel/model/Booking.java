package com.travel.model;

import java.sql.Timestamp;
import java.sql.Date;

public class Booking {
    private int id;
    private String bookingId;
    private String userName;
    private String destination;
    private double amount;
    private String duration;
    private String status;
    private Timestamp bookingDate;
    private Date travelDate;
    
    public Booking() {}
    
    public Booking(String bookingId, String userName, String destination, double amount) {
        this.bookingId = bookingId;
        this.userName = userName;
        this.destination = destination;
        this.amount = amount;
        this.duration = "4 Days 3 Nights";
        this.status = "confirmed";
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getBookingId() { return bookingId; }
    public void setBookingId(String bookingId) { this.bookingId = bookingId; }
    
    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }
    
    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }
    
    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }
    
    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public Timestamp getBookingDate() { return bookingDate; }
    public void setBookingDate(Timestamp bookingDate) { this.bookingDate = bookingDate; }
    
    public Date getTravelDate() { return travelDate; }
    public void setTravelDate(Date travelDate) { this.travelDate = travelDate; }
}