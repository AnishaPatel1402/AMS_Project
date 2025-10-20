<%@ page import="java.sql.*, com.dbs.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true"%>
<%
    String alumniName = (String) session.getAttribute("alumniName");
    String alumniEmail = (String) session.getAttribute("alumniEmail");
    if (alumniName == null) {
        response.sendRedirect("alumniLogin.jsp");
        return;
    }

    String search = request.getParameter("search");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Networking | Alumni Portal</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        margin: 0;
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        color: #333;
    }
    header {
        background: white;
        padding: 20px;
        text-align: center;
        font-size: 26px;
        font-weight: 600;
        color: #2575fc;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }
    .container {
        max-width: 1000px;
        margin: 40px auto;
        background: white;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.2);
    }
    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 25px;
    }
    .search-box {
        text-align: center;
        margin-bottom: 25px;
    }
    input[type="text"] {
        padding: 10px 15px;
        width: 300px;
        border: 2px solid #2575fc;
        border-radius: 25px;
        outline: none;
    }
    input[type="submit"] {
        background-color: #2575fc;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 25px;
        cursor: pointer;
        font-weight: 500;
        transition: 0.3s;
    }
    input[type="submit"]:hover {
        background-color: #6a11cb;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }
    th, td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }
    th {
        background-color: #2575fc;
        color: white;
    }
    tr:hover {
        background-color: #f1f5ff;
    }
    .btn-connect {
        background-color: #2575fc;
        color: white;
        padding: 6px 14px;
        border-radius: 20px;
        text-decoration: none;
        transition: 0.3s;
    }
    .btn-connect:hover {
        background-color: #6a11cb;
    }
</style>
</head>
<body>
<header>🤝 Networking Hub</header>

<div class="container">
    <h2>Connect with Fellow Alumni</h2>

    <div class="search-box">
        <form action="networking.jsp" method="get">
            <input type="text" name="search" placeholder="Search by name, department or year..." value="<%= search != null ? search : "" %>">
            <input type="submit" value="Search">
        </form>
    </div>

    <table>
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Department</th>
            <th>Passing Year</th>
            <th>Profession</th>
            <th>Action</th>
        </tr>

        <%
            try (Connection con = DBConnection.getConnection()) {
                String sql = "SELECT name, email, department, passing_year, profession FROM alumni WHERE email <> ?";
                if (search != null && !search.trim().isEmpty()) {
                    sql += " AND (name LIKE ? OR department LIKE ? OR passing_year LIKE ?)";
                }

                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, alumniEmail);

                if (search != null && !search.trim().isEmpty()) {
                    String s = "%" + search + "%";
                    ps.setString(2, s);
                    ps.setString(3, s);
                    ps.setString(4, s);
                }

                ResultSet rs = ps.executeQuery();
                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
        %>
        <tr>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("department") %></td>
            <td><%= rs.getString("passing_year") %></td>
            <td><%= rs.getString("profession") %></td>
            <td><a href="mailto:<%= rs.getString("email") %>" class="btn-connect">Connect</a></td>
        </tr>
        <%
                }
                if (!hasData) {
        %>
        <tr><td colspan="6" style="color:red;">No alumni found!</td></tr>
        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </table>
</div>
</body>
</html>
