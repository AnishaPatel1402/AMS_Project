package com.Servlet;

import com.dbs.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteAlumniServlet")
public class DeleteAlumniServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    doPost(request, response);
	}

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "DELETE FROM alumni WHERE id = ?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, Integer.parseInt(id));

            int rowsDeleted = pst.executeUpdate();

            HttpSession session = request.getSession();

            if (rowsDeleted > 0) {
                session.setAttribute("message", "✅ Alumni record deleted successfully!");
            } else {
                session.setAttribute("message", "⚠️ Alumni not found or could not be deleted!");
            }

            response.sendRedirect("viewAlumni.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = request.getSession();
            session.setAttribute("message", "❌ Error deleting alumni: " + e.getMessage());
            response.sendRedirect("ViewAlumniServlet");
        }
    }
}
