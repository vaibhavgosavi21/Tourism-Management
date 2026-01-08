package com.travel.Servlet;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/login")
public class loginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            Connection con = com.travel.DBConnection.DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=? AND password=?"
            );
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = req.getSession();
                session.setAttribute("user", rs.getString("name"));
                session.setAttribute("role", "user");
                resp.sendRedirect("dashboard.jsp");
            } else {
                resp.sendRedirect("userLogin.jsp?error=invalid");
            }
            
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("userLogin.jsp?error=invalid");
        }
    }
}
