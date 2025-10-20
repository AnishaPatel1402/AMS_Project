package com.Servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import com.dbs.DBConnection;

@WebServlet("/AlumniLoginServlet")
public class AlumniLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection con = DBConnection.getConnection()) {
            String query = "SELECT * FROM alumni WHERE email = ? AND password = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ Create session for alumni
                HttpSession session = request.getSession();
                session.setAttribute("alumniName", rs.getString("name"));
                session.setAttribute("alumniEmail", rs.getString("email"));
                session.setAttribute("alumniDept", rs.getString("department"));

                // ✅ Redirect to Alumni Dashboard
                response.sendRedirect("alumniDashboard.jsp");
            } else {
                // ❌ Invalid credentials — show message
                HttpSession session = request.getSession();
                session.setAttribute("loginError", "Invalid email or password!");
                response.sendRedirect("alumniLogin.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}
