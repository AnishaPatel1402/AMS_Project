package com.Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/RegisterEventServlet")
public class RegisterEventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get the session and check if alumni is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("alumniId") == null) {
            response.sendRedirect("alumniLogin.jsp");
            return;
        }

        int alumniId = (int) session.getAttribute("alumniId"); // Assume you store alumniId in session
        int eventId = Integer.parseInt(request.getParameter("eventId"));

        Connection con = null;
        PreparedStatement ps = null;

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Connect to database
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/alumni_db", "root", "root");

            // Check if already registered (optional)
            ps = con.prepareStatement("SELECT * FROM event_registrations WHERE alumni_id=? AND event_id=?");
            ps.setInt(1, alumniId);
            ps.setInt(2, eventId);
            if (ps.executeQuery().next()) {
                // Already registered
                response.sendRedirect("alumniEvents.jsp?msg=alreadyRegistered");
                return;
            }

            // Insert registration
            ps = con.prepareStatement("INSERT INTO event_registrations(alumni_id, event_id) VALUES(?, ?)");
            ps.setInt(1, alumniId);
            ps.setInt(2, eventId);
            int row = ps.executeUpdate();

            if (row > 0) {
                response.sendRedirect("alumniEvents.jsp?msg=success");
            } else {
                response.sendRedirect("alumniEvents.jsp?msg=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("alumniEvents.jsp?msg=error");
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect GET requests to alumniEvents page
    	doPost(request,response);
//        response.sendRedirect("alumniEvents.jsp");
    }
}
