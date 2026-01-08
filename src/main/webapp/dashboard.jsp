<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.travel.DAO.BookingDAO" %>
<%@ page import="com.travel.model.Booking" %>
<%
    String userName = (String) session.getAttribute("user");
    BookingDAO bookingDAO = new BookingDAO();
    List<Booking> bookings = bookingDAO.getBookingsByUser(userName);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Travel & Tourism Management</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #74b9ff, #0984e3); min-height: 100vh; }
        
        .header { background: white; padding: 15px 0; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 0 20px; }
        .logo { font-size: 24px; font-weight: bold; color: #0984e3; }
        .nav-links { display: flex; gap: 30px; }
        .nav-links a { text-decoration: none; color: #2d3436; font-weight: 500; transition: color 0.3s; }
        .nav-links a:hover { color: #0984e3; }
        
        .container { max-width: 1200px; margin: 0 auto; padding: 40px 20px; }
        .welcome { text-align: center; color: white; margin-bottom: 40px; }
        .welcome h1 { font-size: 36px; margin-bottom: 10px; }
        
        .places-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 30px; }
        .place-card { background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.1); transition: transform 0.3s; cursor: pointer; }
        .place-card:hover { transform: translateY(-10px); }
        .place-img { width: 100%; height: 200px; background-size: cover; background-position: center; }
        .place-content { padding: 20px; }
        .place-name { font-size: 22px; font-weight: bold; color: #2d3436; margin-bottom: 10px; }
        .place-desc { color: #636e72; margin-bottom: 15px; }
        .view-btn { background: #0984e3; color: white; padding: 10px 20px; border: none; border-radius: 25px; cursor: pointer; transition: background 0.3s; }
        .view-btn:hover { background: #74b9ff; }
        
        @media (max-width: 768px) {
            .nav { flex-direction: column; gap: 15px; }
            .nav-links { gap: 20px; }
            .welcome h1 { font-size: 28px; }
            .places-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="nav">
            <div class="logo">Travel & Tourism Management</div>
            <div class="nav-links">
                <a href="#" onclick="showDashboard()">Home</a>
                <a href="#" onclick="showPlaces()">Places</a>
                <a href="#" onclick="showProfile()">Profile</a>
                <a href="logout.jsp">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <div class="welcome">
            <h1>Welcome, <%= session.getAttribute("user") %>!</h1>
            <p>Discover amazing places and plan your perfect trip</p>
        </div>
        
        <div class="company-info" id="companyInfo" style="display: none;">
            <div style="background: white; border-radius: 20px; padding: 40px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin-bottom: 30px;">
                <div style="text-align: center; margin-bottom: 40px;">
                    <h1 style="color: #0984e3; font-size: 36px; margin-bottom: 10px;">Vaibhav's Travel & Tourism</h1>
                    <p style="color: #636e72; font-size: 18px;">Your Gateway to Unforgettable Journeys</p>
                </div>
                
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 30px; margin-bottom: 40px;">
                    <div style="background: #f8f9fa; padding: 25px; border-radius: 15px; text-align: center;">
                        <i class="fas fa-globe-asia" style="font-size: 48px; color: #0984e3; margin-bottom: 15px;"></i>
                        <h3 style="color: #2d3436; margin-bottom: 10px;">10+ Years Experience</h3>
                        <p style="color: #636e72;">Serving travelers with excellence since 2014</p>
                    </div>
                    <div style="background: #f8f9fa; padding: 25px; border-radius: 15px; text-align: center;">
                        <i class="fas fa-users" style="font-size: 48px; color: #00b894; margin-bottom: 15px;"></i>
                        <h3 style="color: #2d3436; margin-bottom: 10px;">50,000+ Happy Customers</h3>
                        <p style="color: #636e72;">Trusted by thousands of satisfied travelers</p>
                    </div>
                    <div style="background: #f8f9fa; padding: 25px; border-radius: 15px; text-align: center;">
                        <i class="fas fa-map-marked-alt" style="font-size: 48px; color: #e17055; margin-bottom: 15px;"></i>
                        <h3 style="color: #2d3436; margin-bottom: 10px;">100+ Destinations</h3>
                        <p style="color: #636e72;">Covering all major tourist destinations in India</p>
                    </div>
                </div>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 40px; align-items: center;">
                    <div>
                        <h2 style="color: #2d3436; margin-bottom: 20px;">About Our Company</h2>
                        <p style="color: #636e72; line-height: 1.6; margin-bottom: 15px;">We are India's leading travel and tourism management company, dedicated to creating memorable experiences for our customers. Our expert team curates the best travel packages, ensuring comfort, safety, and unforgettable memories.</p>
                        <p style="color: #636e72; line-height: 1.6; margin-bottom: 20px;">From serene beaches to majestic mountains, from historical monuments to modern cities, we cover all of India's incredible destinations with personalized service and competitive pricing.</p>
                        <div style="display: flex; gap: 15px;">
                            <div style="background: #0984e3; color: white; padding: 10px 20px; border-radius: 25px; font-weight: bold;">✓ 24/7 Support</div>
                            <div style="background: #00b894; color: white; padding: 10px 20px; border-radius: 25px; font-weight: bold;">✓ Best Prices</div>
                        </div>
                    </div>
                    <div style="text-align: center;">
                        <div style="background: linear-gradient(135deg, #74b9ff, #0984e3); border-radius: 15px; padding: 30px; color: white;">
                            <h3 style="margin-bottom: 20px;">Contact Information</h3>
                            <div style="margin-bottom: 15px;"><i class="fas fa-phone"></i> +91 9657160283</div>
                            <div style="margin-bottom: 15px;"><i class="fas fa-envelope"></i> info@travelmanagement.com</div>
                            <div style="margin-bottom: 15px;"><i class="fas fa-map-marker-alt"></i> Pune, Maharashtra, India</div>
                            <div><i class="fas fa-clock"></i> Mon-Sun: 9:00 AM - 9:00 PM</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="places-grid" id="placesGrid">
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?w=400')"></div>
                <div class="place-content">
                    <div class="place-name">Goa Beach</div>
                    <div class="place-desc">Beautiful beaches and vibrant nightlife</div>
                    <button class="view-btn" onclick="viewPlace('goa')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0b/c0/f7/b6/foghills-cottages-outer.jpg?w=1800&h=1000&s=1')"></div>
                <div class="place-content">
                    <div class="place-name">Manali Hills</div>
                    <div class="place-desc">Snow-capped mountains and adventure sports</div>
                    <button class="view-btn" onclick="viewPlace('manali')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://www.andbeyond.com/wp-content/uploads/sites/5/Jaipur-2.jpg')"></div>
                <div class="place-content">
                    <div class="place-name">Jaipur City</div>
                    <div class="place-desc">Pink city with royal palaces and forts</div>
                    <button class="view-btn" onclick="viewPlace('jaipur')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?w=400')"></div>
                <div class="place-content">
                    <div class="place-name">Kerala Backwaters</div>
                    <div class="place-desc">Serene backwaters and lush greenery</div>
                    <button class="view-btn" onclick="viewPlace('kerala')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400')"></div>
                <div class="place-content">
                    <div class="place-name">Kashmir Valley</div>
                    <div class="place-desc">Paradise on earth with stunning landscapes</div>
                    <button class="view-btn" onclick="viewPlace('kashmir')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://images.unsplash.com/photo-1564507592333-c60657eea523?w=400')"></div>
                <div class="place-content">
                    <div class="place-name">Agra - Taj Mahal</div>
                    <div class="place-desc">Symbol of love and architectural marvel</div>
                    <button class="view-btn" onclick="viewPlace('agra')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://images.unsplash.com/photo-1544735716-392fe2489ffa?w=400')"></div>
                <div class="place-content">
                    <div class="place-name">Rishikesh</div>
                    <div class="place-desc">Yoga capital and adventure sports hub</div>
                    <button class="view-btn" onclick="viewPlace('rishikesh')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://chandrarajmahal.com/wp-content/uploads/2024/02/Must-visit-places-in-udaipur.jpg-1-1-1536x864.png')"></div>
                <div class="place-content">
                    <div class="place-name">Udaipur</div>
                    <div class="place-desc">City of lakes and royal palaces</div>
                    <button class="view-btn" onclick="viewPlace('udaipur')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://sikkimdarjeelingtourism.com/wp-content/uploads/2025/04/GMB-graphics-SDT-19201080-4.webp')"></div>
                <div class="place-content">
                    <div class="place-name">Darjeeling</div>
                    <div class="place-desc">Tea gardens and mountain railways</div>
                    <button class="view-btn" onclick="viewPlace('darjeeling')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://images.travelandleisureasia.com/wp-content/uploads/sites/2/2025/02/12133950/Hampi-places-to-visit-FI.jpg?tr=w-1280,f-jpg,pr-true')"></div>
                <div class="place-content">
                    <div class="place-name">Hampi</div>
                    <div class="place-desc">Ancient ruins and historical temples</div>
                    <button class="view-btn" onclick="viewPlace('hampi')">View Details</button>
                </div>
            </div>
            
            <div class="place-card">
                <div class="place-img" style="background-image: url('https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400')"></div>
                <div class="place-content">
                    <div class="place-name">Andaman Islands</div>
                    <div class="place-desc">Pristine beaches and coral reefs</div>
                    <button class="view-btn" onclick="viewPlace('andaman')">View Details</button>
                </div>
            </div>
        </div>
        
        <div class="profile-section" id="profileSection" style="display: none;">
            <div style="background: white; border-radius: 20px; padding: 40px; box-shadow: 0 10px 30px rgba(0,0,0,0.1);">
                <h2 style="color: #2d3436; margin-bottom: 30px; text-align: center;"><i class="fas fa-user-circle"></i> My Profile</h2>
                
                <div style="display: grid; grid-template-columns: 1fr 2fr; gap: 30px; align-items: start;">
                    <div style="text-align: center;">
                        <div style="width: 120px; height: 120px; background: linear-gradient(135deg, #74b9ff, #0984e3); border-radius: 50%; margin: 0 auto 20px; display: flex; align-items: center; justify-content: center;">
                            <i class="fas fa-user" style="font-size: 50px; color: white;"></i>
                        </div>
                        <h3 style="color: #2d3436; margin-bottom: 10px;"><%= session.getAttribute("user") %></h3>
                        <p style="color: #636e72;">Travel Enthusiast</p>
                    </div>
                    
                    <div>
                        <div style="display: grid; gap: 20px;">
                            <div style="background: #f8f9fa; padding: 20px; border-radius: 10px;">
                                <h4 style="color: #2d3436; margin-bottom: 15px;"><i class="fas fa-info-circle"></i> Personal Information</h4>
                                <div style="display: grid; gap: 10px;">
                                    <div><strong>Name:</strong> <%= session.getAttribute("user") %></div>
                                    <div><strong>Role:</strong> <%= session.getAttribute("role") %></div>
                                    <div><strong>Member Since:</strong> January 2024</div>
                                    <div><strong>Status:</strong> <span style="color: #00b894;">Active</span></div>
                                </div>
                            </div>
                            
                            <div style="background: #f8f9fa; padding: 20px; border-radius: 10px;">
                                <h4 style="color: #2d3436; margin-bottom: 15px;"><i class="fas fa-chart-line"></i> Travel Statistics</h4>
                                <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 15px; text-align: center;">
                                    <div>
                                        <div style="font-size: 24px; font-weight: bold; color: #0984e3;"><%= bookings.size() %></div>
                                        <div style="font-size: 12px; color: #636e72;">Trips Booked</div>
                                    </div>
                                    <div>
                                        <div style="font-size: 24px; font-weight: bold; color: #00b894;">
                                            ₹<%= bookings.stream().mapToDouble(Booking::getAmount).sum() %>
                                        </div>
                                        <div style="font-size: 12px; color: #636e72;">Total Spent</div>
                                    </div>
                                    <div>
                                        <div style="font-size: 24px; font-weight: bold; color: #e17055;"><%= bookings.size() %></div>
                                        <div style="font-size: 12px; color: #636e72;">Places Visited</div>
                                    </div>
                                </div>
                            </div>
                            
                            <div style="background: #f8f9fa; padding: 20px; border-radius: 10px;">
                                <h4 style="color: #2d3436; margin-bottom: 15px;"><i class="fas fa-history"></i> Recent Bookings</h4>
                                <div style="display: grid; gap: 15px;">
                                    <% if (bookings.isEmpty()) { %>
                                        <div style="text-align: center; color: #636e72; padding: 20px;">
                                            <i class="fas fa-suitcase" style="font-size: 48px; margin-bottom: 10px;"></i>
                                            <p>No bookings yet. Start exploring amazing destinations!</p>
                                        </div>
                                    <% } else { %>
                                        <% for (int i = 0; i < Math.min(3, bookings.size()); i++) { 
                                            Booking booking = bookings.get(i);
                                            String statusColor = "confirmed".equals(booking.getStatus()) ? "#00b894" : 
                                                               "cancelled".equals(booking.getStatus()) ? "#e17055" : "#0984e3";
                                        %>
                                            <div style="background: white; padding: 15px; border-radius: 8px; border-left: 4px solid <%= statusColor %>;">
                                                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px;">
                                                    <strong><%= booking.getDestination() %></strong>
                                                    <span style="color: <%= statusColor %>; font-weight: bold; text-transform: capitalize;"><%= booking.getStatus() %></span>
                                                </div>
                                                <div style="font-size: 14px; color: #636e72; margin-bottom: 5px;">Duration: <%= booking.getDuration() %></div>
                                                <div style="font-size: 14px; color: #636e72; margin-bottom: 5px;">Booking ID: <%= booking.getBookingId() %></div>
                                                <div style="font-size: 14px; color: #636e72;">Amount: ₹<%= String.format("%.0f", booking.getAmount()) %></div>
                                            </div>
                                        <% } %>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function viewPlace(place) {
            window.location.href = 'placeDetails.jsp?place=' + place;
        }
        
        function showDashboard() {
            document.getElementById('placesGrid').style.display = 'none';
            document.getElementById('profileSection').style.display = 'none';
            document.getElementById('companyInfo').style.display = 'block';
        }
        
        function showPlaces() {
            document.getElementById('placesGrid').style.display = 'grid';
            document.getElementById('profileSection').style.display = 'none';
            document.getElementById('companyInfo').style.display = 'none';
        }
        
        function showProfile() {
            document.getElementById('placesGrid').style.display = 'none';
            document.getElementById('profileSection').style.display = 'block';
            document.getElementById('companyInfo').style.display = 'none';
        }
    </script>
</body>
</html>