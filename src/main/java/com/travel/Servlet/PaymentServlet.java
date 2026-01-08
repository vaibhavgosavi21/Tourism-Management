package com.travel.Servlet;

import java.io.IOException;
import java.net.URLEncoder;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.travel.DAO.BookingDAO;
import com.travel.model.Booking;

@WebServlet("/processPayment")
public class PaymentServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String totalAmountStr = req.getParameter("totalAmount");
        String paymentAmountStr = req.getParameter("paymentAmount");
        String place = req.getParameter("place");
        
        HttpSession session = req.getSession();
        String userName = (String) session.getAttribute("user");
        
        try {
            // Clean the total amount string by removing currency symbol and commas
            String cleanTotalAmount = totalAmountStr.replace("₹", "").replace(",", "").trim();
            double totalAmount = Double.parseDouble(cleanTotalAmount);
            double paymentAmount = Double.parseDouble(paymentAmountStr);
            
            // Check if payment amount matches total amount (allowing small floating point differences)
            if (Math.abs(paymentAmount - totalAmount) < 0.01) {
                // Generate booking ID
                String bookingId = "TM" + System.currentTimeMillis() % 100000;
                
                // Save booking to database
                Booking booking = new Booking(bookingId, userName, place, totalAmount);
                BookingDAO bookingDAO = new BookingDAO();
                
                if (bookingDAO.saveBooking(booking)) {
                    // Encode parameters to handle special characters
                    String encodedPlace = java.net.URLEncoder.encode(place, "UTF-8");
                    String encodedAmount = java.net.URLEncoder.encode(totalAmountStr, "UTF-8");
                    String encodedBookingId = java.net.URLEncoder.encode(bookingId, "UTF-8");
                    resp.sendRedirect("paymentResult.jsp?status=success&place=" + encodedPlace + "&amount=" + encodedAmount + "&bookingId=" + encodedBookingId);
                } else {
                    String errorMsg = "Payment processed but booking could not be saved. Please contact support.";
                    String encodedMsg = java.net.URLEncoder.encode(errorMsg, "UTF-8");
                    resp.sendRedirect("paymentResult.jsp?status=failed&message=" + encodedMsg);
                }
            } else {
                String errorMsg = "Payment amount (₹" + paymentAmount + ") does not match total amount (" + totalAmountStr + ")";
                String encodedMsg = java.net.URLEncoder.encode(errorMsg, "UTF-8");
                resp.sendRedirect("paymentResult.jsp?status=failed&message=" + encodedMsg);
            }
            
        } catch (NumberFormatException e) {
            String errorMsg = "Invalid payment amount entered. Please enter a valid number.";
            String encodedMsg = java.net.URLEncoder.encode(errorMsg, "UTF-8");
            resp.sendRedirect("paymentResult.jsp?status=failed&message=" + encodedMsg);
        } catch (Exception e) {
            String errorMsg = "An error occurred while processing payment. Please try again.";
            String encodedMsg = java.net.URLEncoder.encode(errorMsg, "UTF-8");
            resp.sendRedirect("paymentResult.jsp?status=failed&message=" + encodedMsg);
        }
    }
}