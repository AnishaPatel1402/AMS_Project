package com.Servlet;
import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
@WebServlet("/UpdateEventServlet")
public class UpdateEventServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String date = request.getParameter("date");
        String type = request.getParameter("type");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/alumni_db", "root", "root"
            );

            PreparedStatement ps = con.prepareStatement(
                "UPDATE events SET title=?, description=?, date=?, type=? WHERE id=?"
            );
            ps.setString(1, title);
            ps.setString(2, description);
            ps.setString(3, date);
            ps.setString(4, type);
            ps.setInt(5, id);
            ps.executeUpdate();
            con.close();

            response.sendRedirect("manageEvents.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
