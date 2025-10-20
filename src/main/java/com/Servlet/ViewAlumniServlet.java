package com.Servlet;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.dbs.DBConnection;
import com.dto.Alumni;

@WebServlet("/ViewAlumniServlet")
public class ViewAlumniServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String adminName = (String) session.getAttribute("adminName");
        if (adminName == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        ArrayList<Alumni> alumniList = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM alumni";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Alumni a = new Alumni();
                a.setId(rs.getInt("id"));
                a.setName(rs.getString("name"));
                a.setEmail(rs.getString("email"));
                a.setDepartment(rs.getString("department"));
                a.setPassingYear(rs.getString("passing_year"));
                a.setProfession(rs.getString("profession"));
                a.setContact(rs.getString("contact"));
                alumniList.add(a);
            }

            request.setAttribute("alumniList", alumniList);
            RequestDispatcher rd = request.getRequestDispatcher("viewAlumni.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
