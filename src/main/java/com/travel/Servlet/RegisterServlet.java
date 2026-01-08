package com.travel.Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.travel.DBConnection.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String mobile = req.getParameter("mobile");

        try {
            Connection con = DBConnection.getConnection();

            if (con == null) {
                resp.sendRedirect("userRegister.jsp?error=db");
                return;
            }

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(name, email, mobile, password) VALUES(?,?,?,?)"
            );

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, mobile);
            ps.setString(4, password);

            int i = ps.executeUpdate();
            con.close();

            if (i > 0) {
                resp.sendRedirect("userLogin.jsp?success=registered");
            } else {
                resp.sendRedirect("userRegister.jsp?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("userRegister.jsp?error=db");
        }
    }
}
