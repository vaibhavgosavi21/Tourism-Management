<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String status = request.getParameter("status");
    String place = request.getParameter("place");
    String amount = request.getParameter("amount");
    String bookingId = request.getParameter("bookingId");
    String message = request.getParameter("message");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment Result</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #74b9ff, #0984e3); min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .result-container { background: white; border-radius: 20px; padding: 40px; max-width: 500px; text-align: center; box-shadow: 0 20px 40px rgba(0,0,0,0.1); }
        .success-icon { font-size: 64px; color: #00b894; margin-bottom: 20px; }
        .error-icon { font-size: 64px; color: #e17055; margin-bottom: 20px; }
        .result-title { font-size: 28px; font-weight: bold; margin-bottom: 20px; }
        .success-title { color: #00b894; }
        .error-title { color: #e17055; }
        .result-details { background: #f8f9fa; padding: 20px; border-radius: 10px; margin-bottom: 30px; }
        .detail-item { display: flex; justify-content: space-between; margin-bottom: 10px; }
        .home-btn { background: #0984e3; color: white; padding: 15px 30px; border: none; border-radius: 10px; font-size: 16px; cursor: pointer; text-decoration: none; display: inline-block; }
        .home-btn:hover { background: #74b9ff; }
    </style>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <div class="result-container">
        <% if ("success".equals(status)) { %>
            <i class="fas fa-check-circle success-icon"></i>
            <h1 class="result-title success-title">Payment Successful!</h1>
            <p>Your booking has been confirmed.</p>
            
            <div class="result-details">
                <div class="detail-item">
                    <span><strong>Destination:</strong></span>
                    <span><%= place %></span>
                </div>
                <div class="detail-item">
                    <span><strong>Amount Paid:</strong></span>
                    <span><%= amount %></span>
                </div>
                <div class="detail-item">
                    <span><strong>Booking ID:</strong></span>
                    <span><%= bookingId %></span>
                </div>
                <div class="detail-item">
                    <span><strong>Status:</strong></span>
                    <span style="color: #00b894;">Confirmed</span>
                </div>
            </div>
        <% } else { %>
            <i class="fas fa-times-circle error-icon"></i>
            <h1 class="result-title error-title">Payment Failed!</h1>
            <p><%= message != null ? message : "Something went wrong. Please try again." %></p>
        <% } %>
        
        <a href="dashboard.jsp" class="home-btn">Back to Dashboard</a>
    </div>
</body>
</html>