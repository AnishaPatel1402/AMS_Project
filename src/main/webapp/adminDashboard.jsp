<%@ page contentType="text/html;charset=UTF-8" language="java" session="true" %>
<%
    String adminName = (String) session.getAttribute("adminName");
    if (adminName == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | Alumni Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- ✅ Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f8f9fa;
        }

        .navbar {
            background-color: #0d6efd;
        }

        .navbar-brand, .nav-link {
            color: white !important;
        }

        .dashboard-header {
            text-align: center;
            margin: 50px 0 30px;
        }

        .dashboard-header h2 {
            font-weight: bold;
            color: #0d6efd;
        }

        .dashboard-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            padding: 0 40px 60px;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
            transition: all 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card-body {
            text-align: center;
            padding: 30px;
        }

        .card-body h5 {
            margin-bottom: 15px;
            color: #0d6efd;
            font-weight: bold;
        }

        .btn-primary {
            border-radius: 8px;
        }

        footer {
            background: #0d6efd;
            color: white;
            text-align: center;
            padding: 15px 0;
            position: relative;
            bottom: 0;
            width: 100%;
        }

        .welcome-box {
            background: #0d6efd;
            color: white;
            text-align: center;
            padding: 15px;
            border-radius: 10px;
            width: fit-content;
            margin: 20px auto;
            box-shadow: 0 3px 10px rgba(0,0,0,0.3);
        }
    </style>
</head>

<body>

<!-- ✅ Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="adminDashboard.jsp">Admin Dashboard</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="viewAlumni.jsp">Manage Alumni</a></li>
                <li class="nav-item"><a class="nav-link" href="manageEvents.jsp">Manage Events</a></li>
                <li class="nav-item"><a class="nav-link" href="#">View Messages</a></li>
                <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- ✅ Welcome Box -->
<div class="welcome-box">
    <h4>Welcome, <%= adminName %> 👋</h4>
</div>

<!-- ✅ Dashboard Header -->
<div class="dashboard-header">
    <h2>Admin Control Panel</h2>
    <p>Manage alumni, events, and communications from here.</p>
</div>

<!-- ✅ Dashboard Cards -->
<div class="dashboard-container container">
    <div class="card">
        <div class="card-body">
            <h5>Manage Alumni</h5>
            <p>View, search or delete alumni records.</p>
            <a href="ViewAlumniServlet" class="btn btn-primary">Go</a>
        </div>
    </div>

    <div class="card">
        <div class="card-body">
            <h5>Manage Events</h5>
            <p>Create, update, and delete upcoming alumni events and job vancancies.</p>
            <a href="manageEvents.jsp" class="btn btn-primary">Go</a>
        </div>
    </div>

    <div class="card">
        <div class="card-body">
            <h5>View Messages</h5>
            <p>Check contact form submissions and alumni queries.</p>
            <a href="#" class="btn btn-primary">Go</a>
        </div>
    </div>

    <div class="card">
        <div class="card-body">
            <h5>Logout</h5>
            <p>End your current session safely.</p>
            <a href="logout.jsp" class="btn btn-danger">Logout</a>
        </div>
    </div>
</div>

<!-- ✅ Footer -->
<footer>
    <p>© 2025 Alumni Management System | Admin Panel</p>
</footer>

<!-- ✅ Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
