<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String place = request.getParameter("place");
    String placeName = "";
    String location = "";
    String country = "India";
    String price = "";
    String description = "";
    String image = "";
    
    if ("goa".equals(place)) {
        placeName = "Goa Beach";
        location = "Goa";
        price = "₹15,000";
        description = "Experience the golden beaches, vibrant nightlife, and Portuguese heritage of Goa. Perfect for beach lovers and party enthusiasts.";
        image = "https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?w=600";
    } else if ("manali".equals(place)) {
        placeName = "Manali Hills";
        location = "Himachal Pradesh";
        price = "₹20,000";
        description = "Discover the snow-capped mountains, adventure sports, and scenic beauty of Manali. Ideal for honeymoons and adventure seekers.";
        image = "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0b/c0/f7/b6/foghills-cottages-outer.jpg?w=1800&h=1000&s=1";
    } else if ("jaipur".equals(place)) {
        placeName = "Jaipur City";
        location = "Rajasthan";
        price = "₹12,000";
        description = "Explore the Pink City's magnificent palaces, forts, and rich cultural heritage. A perfect blend of history and architecture.";
        image = "https://www.andbeyond.com/wp-content/uploads/sites/5/Jaipur-2.jpg";
    } else if ("kerala".equals(place)) {
        placeName = "Kerala Backwaters";
        location = "Kerala";
        price = "₹18,000";
        description = "Cruise through serene backwaters, lush greenery, and traditional houseboats. Experience God's Own Country at its best.";
        image = "https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?w=600";
    } else if ("kashmir".equals(place)) {
        placeName = "Kashmir Valley";
        location = "Jammu & Kashmir";
        price = "₹25,000";
        description = "Visit the paradise on earth with stunning landscapes, Dal Lake, and snow-covered peaks. Perfect for nature lovers.";
        image = "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=600";
    } else if ("agra".equals(place)) {
        placeName = "Agra - Taj Mahal";
        location = "Uttar Pradesh";
        price = "₹10,000";
        description = "Marvel at the iconic Taj Mahal, a UNESCO World Heritage Site and symbol of eternal love. Explore Agra Fort and Mehtab Bagh.";
        image = "https://images.unsplash.com/photo-1564507592333-c60657eea523?w=600";
    } else if ("rishikesh".equals(place)) {
        placeName = "Rishikesh";
        location = "Uttarakhand";
        price = "₹14,000";
        description = "Experience the yoga capital of the world with river rafting, bungee jumping, and spiritual retreats along the holy Ganges.";
        image = "https://images.unsplash.com/photo-1544735716-392fe2489ffa?w=600";
    } else if ("udaipur".equals(place)) {
        placeName = "Udaipur";
        location = "Rajasthan";
        price = "₹16,000";
        description = "Discover the City of Lakes with magnificent palaces, romantic boat rides, and stunning architecture reflecting Rajput grandeur.";
        image = "https://chandrarajmahal.com/wp-content/uploads/2024/02/Must-visit-places-in-udaipur.jpg-1-1-1536x864.png";
    } else if ("darjeeling".equals(place)) {
        placeName = "Darjeeling";
        location = "West Bengal";
        price = "₹13,000";
        description = "Enjoy the famous Darjeeling tea, toy train rides, and breathtaking views of Kanchenjunga from the Queen of Hills.";
        image = "https://sikkimdarjeelingtourism.com/wp-content/uploads/2025/04/GMB-graphics-SDT-19201080-4.webp";
    } else if ("hampi".equals(place)) {
        placeName = "Hampi";
        location = "Karnataka";
        price = "₹11,000";
        description = "Explore the ancient Vijayanagara Empire ruins, stunning temples, and boulder landscapes in this UNESCO World Heritage Site.";
        image = "https://images.travelandleisureasia.com/wp-content/uploads/sites/2/2025/02/12133950/Hampi-places-to-visit-FI.jpg?tr=w-1280,f-jpg,pr-true";
    } else if ("andaman".equals(place)) {
        placeName = "Andaman Islands";
        location = "Andaman & Nicobar";
        price = "₹30,000";
        description = "Dive into crystal clear waters, pristine beaches, and vibrant coral reefs. Perfect for water sports and beach relaxation.";
        image = "https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=600";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= placeName %> - Travel Details</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #74b9ff, #0984e3); min-height: 100vh; }
        
        .header { background: white; padding: 15px 0; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 0 20px; }
        .logo { font-size: 24px; font-weight: bold; color: #0984e3; }
        .nav-links { display: flex; gap: 30px; }
        .nav-links a { text-decoration: none; color: #2d3436; font-weight: 500; transition: color 0.3s; }
        .nav-links a:hover { color: #0984e3; }
        
        .container { max-width: 1000px; margin: 0 auto; padding: 40px 20px; }
        .details-card { background: white; border-radius: 20px; overflow: hidden; box-shadow: 0 20px 40px rgba(0,0,0,0.1); }
        .place-image { width: 100%; height: 400px; background-size: cover; background-position: center; }
        .details-content { padding: 40px; }
        .place-title { font-size: 32px; font-weight: bold; color: #2d3436; margin-bottom: 20px; }
        .place-info { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-bottom: 30px; }
        .info-item { background: #f8f9fa; padding: 15px; border-radius: 10px; text-align: center; }
        .info-label { font-size: 14px; color: #636e72; margin-bottom: 5px; }
        .info-value { font-size: 18px; font-weight: bold; color: #2d3436; }
        .price { color: #00b894; }
        .description { font-size: 16px; line-height: 1.6; color: #636e72; margin-bottom: 30px; }
        .book-btn { background: linear-gradient(135deg, #00b894, #00a085); color: white; padding: 15px 40px; border: none; border-radius: 30px; font-size: 18px; font-weight: bold; cursor: pointer; transition: transform 0.3s; }
        .book-btn:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(0,184,148,0.3); }
        .back-btn { background: #74b9ff; color: white; padding: 10px 20px; border: none; border-radius: 20px; margin-bottom: 20px; cursor: pointer; }
        
        @media (max-width: 768px) {
            .nav { flex-direction: column; gap: 15px; }
            .place-image { height: 250px; }
            .details-content { padding: 20px; }
            .place-title { font-size: 24px; }
            .place-info { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="nav">
            <div class="logo">Travel & Tourism Management</div>
            <div class="nav-links">
                <a href="dashboard.jsp">Home</a>
                <a href="dashboard.jsp">Places</a>
                <a href="logout.jsp">Logout</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <button class="back-btn" onclick="history.back()">← Back to Places</button>
        
        <div class="details-card">
            <div class="place-image" style="background-image: url('<%= image %>')"></div>
            <div class="details-content">
                <h1 class="place-title"><%= placeName %></h1>
                
                <div class="place-info">
                    <div class="info-item">
                        <div class="info-label">Location</div>
                        <div class="info-value"><%= location %></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Country</div>
                        <div class="info-value"><%= country %></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Duration</div>
                        <div class="info-value">4 Days 3 Nights</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Package Price</div>
                        <div class="info-value price"><%= price %></div>
                    </div>
                </div>
                
                <div class="description">
                    <%= description %>
                </div>
                
                <button class="book-btn" onclick="bookNow()">Book Now</button>
            </div>
        </div>
    </div>
    
    <script>
        function bookNow() {
            window.location.href = 'payment.jsp?place=<%= placeName %>&price=<%= price %>';
        }
    </script>
</body>
</html>