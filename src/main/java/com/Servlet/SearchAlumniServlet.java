package com.Servlet;

import com.dbs.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SearchAlumniServlet")
public class SearchAlumniServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String searchBy = request.getParameter("searchBy");
        String keyword = request.getParameter("keyword");

        List<Map<String, String>> alumniList = new ArrayList<>();

        Connection conn = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();

            String query = "";
            if ("id".equals(searchBy)) {
                query = "SELECT * FROM alumni WHERE id = ?";
                pst = conn.prepareStatement(query);
                pst.setInt(1, Integer.parseInt(keyword));
            } else if ("name".equals(searchBy)) {
                query = "SELECT * FROM alumni WHERE name LIKE ?";
                pst = conn.prepareStatement(query);
                pst.setString(1, "%" + keyword + "%");
            }

            rs = pst.executeQuery();

            while (rs.next()) {
                Map<String, String> alumni = new HashMap<>();
                alumni.put("id", String.valueOf(rs.getInt("id")));
                alumni.put("name", rs.getString("name"));
                alumni.put("email", rs.getString("email"));
                alumni.put("department", rs.getString("department"));
                alumni.put("year", rs.getString("passing_year"));
                alumni.put("profession", rs.getString("profession"));
                alumni.put("contact", rs.getString("contact"));
                alumniList.add(alumni);
            }

            if (alumniList.isEmpty()) {
                request.setAttribute("error", "❌ No alumni found for the given search.");
            } else {
                request.setAttribute("success", "✅ Found " + alumniList.size() + " record(s).");
                request.setAttribute("alumniList", alumniList);
            }

            // Forward back to search page with results
            RequestDispatcher rd = request.getRequestDispatcher("searchAlumni.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "⚠️ Error while searching: " + e.getMessage());
            request.getRequestDispatcher("searchAlumni.jsp").forward(request, response);
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (pst != null) pst.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}
