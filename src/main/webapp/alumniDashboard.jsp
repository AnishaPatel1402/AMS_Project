<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>
<%
    // Check if alumni is logged in
    String alumniName = (String) session.getAttribute("alumniName");
    if (alumniName == null) {
        response.sendRedirect("alumniLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Alumni Dashboard</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        margin: 0;
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        color: #333;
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
        margin: 60px auto;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0px 4px 20px rgba(0,0,0,0.2);
        text-align: center;
    }
    h2 {
        color: #333;
        font-size: 24px;
    }
    p {
        font-size: 16px;
        margin-bottom: 20px;
        color: #555;
    }
    .btn {
        display: inline-block;
        background-color: #2575fc;
        color: white;
        padding: 12px 25px;
        border-radius: 30px;
        text-decoration: none;
        font-weight: 500;
        transition: 0.3s;
    }
    .btn:hover {
        background-color: #6a11cb;
        transform: translateY(-2px);
    }
    .grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-top: 30px;
    }
    .card {
        background: #f9f9f9;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0px 3px 10px rgba(0,0,0,0.1);
        transition: 0.3s;
    }
    .card:hover {
        transform: scale(1.05);
        background-color: #eef4ff;
    }
</style>
</head>
<body>
    <header>🎓 Alumni Dashboard</header>
    <div class="container">
        <h2>Welcome, <%= alumniName %> 👋</h2>
        <p>We’re glad to have you here! Explore the alumni portal to stay connected with your university community.</p>

        <div class="grid">
            <div class="card">
                <h3>Profile</h3>
                <p>View and update your personal information.</p>
                <a href="alumniProfile.jsp" class="btn">View Profile</a>
            </div>

            <div class="card">
                <h3>Events</h3>
                <p>Stay updated on upcoming alumni events and meetups and job vacancies.</p>
                <a href="alumniEvents.jsp" class="btn">View Events</a>
            </div>

            <div class="card">
                <h3>Networking</h3>
                <p>Connect with other alumni and grow your professional network.</p>
                <a href="networking.jsp" class="btn">Connect</a>
            </div>

            <div class="card">
                <h3>Logout</h3>
                <p>Log out securely from your session.</p>
                <a href="logout.jsp" class="btn">Logout</a>
            </div>
        </div>
    </div>
</body>
</html>
