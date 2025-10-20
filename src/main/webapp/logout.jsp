<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Get the username before invalidating the session
    String username = null;
    if (session != null) {
        username = (String) session.getAttribute("adminUser"); // for admin
        if (username == null) {
            username = (String) session.getAttribute("alumniUser"); // for alumni
        }
        session.invalidate(); // destroy session
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Logout | Alumni Management System</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #0d6efd, #6c63ff);
            color: white;
            text-align: center;
            padding-top: 100px;
        }
        .container {
            background: rgba(0,0,0,0.6);
            display: inline-block;
            padding: 40px;
            border-radius: 15px;
        }
        h1 {
            font-size: 2.5rem;
            margin-bottom: 20px;
        }
        p {
            font-size: 1.2rem;
            margin-bottom: 30px;
        }
        a {
            display: inline-block;
            padding: 10px 20px;
            background-color: #ffffff;
            color: #0d6efd;
            font-weight: bold;
            border-radius: 8px;
            text-decoration: none;
            transition: 0.3s;
        }
        a:hover {
            background-color: #0d6efd;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Goodbye, <%= username != null ? username : "User" %>!</h1>
        <p>Thank you for visiting. Hope to see you again soon!</p>
        <a href="index.jsp">Back to Home</a>
    </div>
</body>
</html>
