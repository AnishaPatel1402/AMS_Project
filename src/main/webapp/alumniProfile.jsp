<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true"%>
<%
    String alumniEmail = (String) session.getAttribute("alumniEmail");
    if (alumniEmail == null) {
        response.sendRedirect("alumniLogin.jsp");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/alumni_db";
    String user = "root";
    String pass = "root";

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String name = "", contact = "", year = "", dept = "", profession = "", address = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);
        ps = con.prepareStatement("SELECT * FROM alumni WHERE email = ?");
        ps.setString(1, alumniEmail);
        rs = ps.executeQuery();
        if (rs.next()) {
            name = rs.getString("name");
            contact = rs.getString("contact");
            year = rs.getString("passing_year");
            dept = rs.getString("department");
            profession = rs.getString("profession");
            address = rs.getString("address");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (con != null) con.close();
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        margin: 0;
        padding: 0;
    }
    .container {
        background: #fff;
        max-width: 600px;
        margin: 60px auto;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.2);
    }
    h2 {
        color: #2575fc;
        text-align: center;
    }
    label {
        display: block;
        margin: 10px 0 5px;
        font-weight: 600;
    }
    input, textarea {
        width: 100%;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 15px;
    }
    .btn {
        display: inline-block;
        background-color: #2575fc;
        color: white;
        padding: 10px 20px;
        border-radius: 25px;
        text-decoration: none;
        margin-top: 20px;
        transition: 0.3s;
        text-align: center;
    }
    .btn:hover {
        background-color: #6a11cb;
    }
</style>
</head>
<body>
    <div class="container">
        <h2>My Profile</h2>
        
        
        <% 
    String successMsg = (String) session.getAttribute("updateSuccess");
    String errorMsg = (String) session.getAttribute("updateError");
    if (successMsg != null) { 
%>
    <p style="color: green; font-weight: bold;"><%= successMsg %></p>
<% 
        session.removeAttribute("updateSuccess");
    } else if (errorMsg != null) { 
%>
    <p style="color: red; font-weight: bold;"><%= errorMsg %></p>
<% 
        session.removeAttribute("updateError");
    } 
%>
        
        <form action="UpdateAlumniProfileServlet" method="post">
            <label>Name</label>
            <input type="text" name="name" value="<%= name %>" required>

            <label>Contact</label>
            <input type="text" name="contact" value="<%= contact %>" required>

            <label>Passing Year</label>
            <input type="text" name="year" value="<%= year %>" readonly>

            <label>Department</label>
            <input type="text" name="department" value="<%= dept %>" readonly>

            <label>Current Profession</label>
            <input type="text" name="profession" value="<%= profession %>">

            <label>Address</label>
            <textarea name="address"><%= address %></textarea>

            <input type="hidden" name="email" value="<%= alumniEmail %>">
            <button type="submit" class="btn">Update Profile</button>
        </form>
        <a href="alumniDashboard.jsp" class="btn" style="background:#555;">Back</a>
    </div>
</body>
</html>
