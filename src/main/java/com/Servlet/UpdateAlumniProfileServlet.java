package com.Servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateAlumniProfileServlet")
public class UpdateAlumniProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String contact = request.getParameter("contact");
        String profession = request.getParameter("profession");
        String address = request.getParameter("address");
        String email = request.getParameter("email");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            // Load JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Database Connection
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/alumni_db", "root", "root");

            // Update alumni details
            String query = "UPDATE alumni SET name=?, contact=?, profession=?, address=? WHERE email=?";
            ps = con.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, contact);
            ps.setString(3, profession);
            ps.setString(4, address);
            ps.setString(5, email);

            int result = ps.executeUpdate();

            HttpSession session = request.getSession();

            if (result > 0) {
                session.setAttribute("updateSuccess", "Profile updated successfully!");
            } else {
                session.setAttribute("updateError", "Failed to update profile. Please try again.");
            }

            response.sendRedirect("alumniProfile.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}
