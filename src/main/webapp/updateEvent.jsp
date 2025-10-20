<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Event | Alumni Management System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: #333;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 700px;
            background: #fff;
            margin: 80px auto;
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.2);
        }

        h2 {
            text-align: center;
            color: #2575fc;
            margin-bottom: 30px;
            font-weight: 600;
        }

        label {
            font-weight: 500;
            color: #333;
            margin-top: 10px;
        }

        input[type="text"],
        input[type="date"],
        textarea,
        select {
            width: 100%;
            padding: 12px;
            margin-top: 8px;
            border: 1px solid #ccc;
            border-radius: 10px;
            outline: none;
            font-size: 15px;
            transition: all 0.3s ease;
        }

        input:focus,
        textarea:focus,
        select:focus {
            border-color: #2575fc;
            box-shadow: 0 0 8px rgba(37, 117, 252, 0.3);
        }

        textarea {
            height: 100px;
            resize: none;
        }

        button {
            display: block;
            width: 100%;
            background: #2575fc;
            color: #fff;
            border: none;
            padding: 12px;
            margin-top: 25px;
            border-radius: 30px;
            font-size: 16px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        button:hover {
            background: #6a11cb;
            transform: translateY(-2px);
        }

        .back-link {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            color: #2575fc;
            font-weight: 500;
        }

        .back-link:hover {
            color: #6a11cb;
            text-decoration: underline;
        }
    </style>
</head>

<body>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/alumni_db", "root", "root");
    PreparedStatement ps = con.prepareStatement("SELECT * FROM events WHERE id=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();
    if (rs.next()) {
%>
    <div class="container">
        <h2>Update Event / Job</h2>
        <form action="UpdateEventServlet" method="post">
            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

            <label>Title:</label>
            <input type="text" name="title" value="<%= rs.getString("title") %>" required>

            <label>Description:</label>
            <textarea name="description" required><%= rs.getString("description") %></textarea>

            <label>Date:</label>
            <input type="date" name="date" value="<%= rs.getDate("date") %>" required>

            <label>Type:</label>
            <select name="type">
                <option value="Event" <%= rs.getString("type").equals("Event") ? "selected" : "" %>>Event</option>
                <option value="Job" <%= rs.getString("type").equals("Job") ? "selected" : "" %>>Job</option>
            </select>

            <button type="submit">Update</button>
            <a href="manageEvents.jsp" class="back-link">← Back to Events</a>
        </form>
    </div>
<%
    } else {
%>
    <div class="container">
        <h2 style="color:red;">Event not found!</h2>
        <a href="manageEvents.jsp" class="back-link">← Back to Events</a>
    </div>
<%
    }
    con.close();
%>
</body>
</html>
