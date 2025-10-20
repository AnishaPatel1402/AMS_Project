<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" session="true"%>
<%
    String alumniName = (String) session.getAttribute("alumniName");
    if(alumniName == null){
        response.sendRedirect("alumniLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Events & Jobs | Alumni Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: #333;
            min-height: 100vh;
        }
        header {
            background: #ffffff;
            padding: 20px;
            text-align: center;
            font-size: 28px;
            font-weight: 600;
            color: #2575fc;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .container {
            max-width: 900px;
            background: white;
            margin: 40px auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 4px 20px rgba(0,0,0,0.2);
        }
        h2 { color: #2575fc; margin-bottom: 25px; }
        table { width: 100%; }
        th { background: #2575fc; color: white; }
        tr:hover { background: #eef4ff; }
        .btn-register { background: #2575fc; color: white; border-radius: 8px; }
        .btn-register:hover { background: #6a11cb; }
    </style>
</head>
<body>
<header>🎓 Alumni Events & Jobs</header>

<div class="container">
    <h2>Welcome, <%= alumniName %> 👋</h2>
    <p>Here you can see upcoming events and job vacancies for alumni.</p>

    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Title</th>
                <th>Description</th>
                <th>Date</th>
                <th>Type</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/alumni_db","root","root");
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM events ORDER BY type ASC");

            while(rs.next()){
                int id = rs.getInt("id");
                String title = rs.getString("title");
                String description = rs.getString("description");
                Date date = rs.getDate("date");
                String type = rs.getString("type");
        %>
            <tr>
                <td><%= title %></td>
                <td><%= description %></td>
                <td><%= date %></td>
                <td><%= type %></td>
                <td>
                    <%
                        if(type.equals("Event")) {
                    %>
                        <a href="RegisterEventServlet?id=<%=id%>" class="btn btn-register btn-sm">Register</a>
                    <%
                        } else if(type.equals("Job")) {
                    %>
                        
                    <%
                        }
                    %>
                </td>
            </tr>
        <%
            }
            con.close();
        %>
        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
