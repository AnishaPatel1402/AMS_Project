<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="javax.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Manage Events & Jobs</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f5f5f5;
            padding: 20px;
        }
        h2 { text-align: center; }
        form {
            background: #fff;
            padding: 10px;
            border-radius: 12px;
            width: 400px;
            margin: 0 auto 30px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        input, textarea, select {
            width: 100%;
            padding: 8px;
            margin: 6px 0;
        }
        button {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 6px;
            border-radius: 6px;
            cursor: pointer;
            margin: 5px;
        }
        table {
            border-collapse: collapse;
            width: 95%;
            margin: auto;
            background-color: #fff;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }
        th {
            background-color: #007bff;
            color: white;
        }
    </style>
</head>
<body>

<h2>Manage Upcoming Events / Job Vacancies</h2>

<form action="AddEventServlet" method="post">
    <h3>Add New</h3>
    <input type="text" name="title" placeholder="Title" required />
    <textarea name="description" placeholder="Description" required></textarea>
    <input type="date" name="date" required />
    <select name="type">
        <option value="Event">Event</option>
        <option value="Job">Job</option>
    </select>
    <button type="submit">Add</button>
</form>

<%
    // Display existing events/jobs
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/alumni_db", "root", "root"
        );
        PreparedStatement ps = con.prepareStatement("SELECT * FROM events ORDER BY date DESC");
        ResultSet rs = ps.executeQuery();
%>

<table>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Type</th>
        <th>Date</th>
        <th>Description</th>
        <th>Actions</th>
    </tr>

    <%
        while(rs.next()) {
    %>
    <tr>
        <td><%=rs.getInt("id")%></td>
        <td><%=rs.getString("title")%></td>
        <td><%=rs.getString("type")%></td>
        <td><%=rs.getDate("date")%></td>
        <td><%=rs.getString("description")%></td>
        <td>
            <form action="DeleteEventServlet" method="post" style="display:inline;">
                <input type="hidden" name="id" value="<%=rs.getInt("id")%>" />
                <button type="submit">Delete</button>
            </form>
            <form action="updateEvent.jsp" method="get" style="display:inline;">
                <input type="hidden" name="id" value="<%=rs.getInt("id")%>" />
                <button type="submit">Edit</button>
            </form>
        </td>
    </tr>
    <% } %>
</table>

<%
    con.close();
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

</body>
</html>
