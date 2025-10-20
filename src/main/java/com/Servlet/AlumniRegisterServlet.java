package com.Servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import com.dbs.DBConnection;

@WebServlet("/AlumniRegisterServlet")
public class AlumniRegisterServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String contact = request.getParameter("contact");
        String passingYear = request.getParameter("passing_year");
        String department = request.getParameter("department");
        String profession = request.getParameter("profession");
        String address = request.getParameter("address");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DBConnection.getConnection();

            // Check if email already exists
            PreparedStatement check = con.prepareStatement("SELECT * FROM alumni WHERE email=?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();
            if (rs.next()) {
                request.setAttribute("error", "Email already registered. Try logging in!");
                RequestDispatcher rd = request.getRequestDispatcher("alumniRegister.jsp");
                rd.forward(request, response);
                return;
            }

            String sql = "INSERT INTO alumni (name, email, password, contact, passing_year, department, profession, address) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, contact);
            ps.setString(5, passingYear);
            ps.setString(6, department);
            ps.setString(7, profession);
            ps.setString(8, address);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                request.setAttribute("message", "Registration Successful! Please Login Now.");
            } else {
                request.setAttribute("error", "Something went wrong! Please try again.");
            }

            RequestDispatcher rd = request.getRequestDispatcher("alumniRegister.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("alumniRegister.jsp");
            rd.forward(request, response);
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}
