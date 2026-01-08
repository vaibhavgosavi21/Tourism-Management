<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 20px; background: linear-gradient(135deg, #2c3e50, #34495e); min-height: 100vh; }
        .container { max-width: 1200px; margin: 0 auto; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; border-bottom: 2px solid #f0f0f0; padding-bottom: 20px; }
        .welcome { color: #2c3e50; }
        .logout { background: #e74c3c; color: white; padding: 10px 20px; text-decoration: none; border-radius: 8px; transition: background 0.3s; }
        .logout:hover { background: #c0392b; }
        .admin-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 25px; margin-top: 20px; }
        .admin-card { background: linear-gradient(135deg, #667eea, #764ba2); color: white; padding: 30px; border-radius: 12px; text-align: center; transition: transform 0.3s; }
        .admin-card:hover { transform: translateY(-8px); box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3); }
        .admin-card i { font-size: 50px; margin-bottom: 20px; }
        .admin-card h3 { margin-bottom: 15px; font-size: 20px; }
        .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-bottom: 30px; }
        .stat-box { background: #f8f9fa; padding: 20px; border-radius: 10px; text-align: center; border-left: 4px solid #e74c3c; }
        .stat-number { font-size: 32px; font-weight: bold; color: #e74c3c; }
    </style>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="welcome">
                <h1><i class="fas fa-crown"></i> Admin Dashboard</h1>
                <p>Welcome Admin, <%= session.getAttribute("user") %>!</p>
            </div>
            <a href="logout.jsp" class="logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </div>
        
        <div class="stats">
            <div class="stat-box">
                <div class="stat-number">150</div>
                <p>Total Users</p>
            </div>
            <div class="stat-box">
                <div class="stat-number">45</div>
                <p>Active Bookings</p>
            </div>
            <div class="stat-box">
                <div class="stat-number">₹2,50,000</div>
                <p>Revenue</p>
            </div>
            <div class="stat-box">
                <div class="stat-number">12</div>
                <p>New Registrations</p>
            </div>
        </div>

        <div class="admin-grid">
            <div class="admin-card">
                <i class="fas fa-users"></i>
                <h3>Manage Users</h3>
                <p>View, edit, and manage user accounts</p>
            </div>
            <div class="admin-card">
                <i class="fas fa-calendar-alt"></i>
                <h3>Manage Bookings</h3>
                <p>Handle all travel bookings and reservations</p>
            </div>
            <div class="admin-card">
                <i class="fas fa-chart-bar"></i>
                <h3>View Reports</h3>
                <p>Generate and analyze business reports</p>
            </div>
            <div class="admin-card">
                <i class="fas fa-cogs"></i>
                <h3>System Settings</h3>
                <p>Configure system preferences and settings</p>
            </div>
            <div class="admin-card">
                <i class="fas fa-money-bill-wave"></i>
                <h3>Financial Management</h3>
                <p>Track payments and financial transactions</p>
            </div>
            <div class="admin-card">
                <i class="fas fa-shield-alt"></i>
                <h3>Security</h3>
                <p>Monitor system security and access logs</p>
            </div>
        </div>
    </div>
</body>
</html>