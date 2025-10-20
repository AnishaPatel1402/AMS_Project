<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Alumni Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- ✅ Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- ✅ Custom CSS -->
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
        }

        .navbar {
            background-color: #0d6efd;
        }

        .navbar-brand, .nav-link {
            color: white !important;
        }

        .hero-section {
           background: rgba(0,0,0,0.4) url('https://images.pexels.com/photos/17615704/pexels-photo-17615704.jpeg') no-repeat center center/cover;
            background-blend-mode: darken;
            height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-shadow: 2px 2px 5px #000;
        }
        
        

        .hero-content {
            background: rgba(0, 0, 0, 0.5);
            padding: 30px;
            border-radius: 15px;
        }

        .hero-content h1 {
            font-size: 3rem;
            font-weight: bold;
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

        .section-title {
            text-align: center;
            margin: 50px 0 30px;
            font-weight: bold;
            color: #0d6efd;
        }
    </style>
</head>
<body>

<!-- ✅ Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">Alumni Management System</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="about.jsp">About</a></li>
                <li class="nav-item"><a class="nav-link" href="events.jsp">Events</a></li>
                <li class="nav-item"><a class="nav-link" href="alumniLogin.jsp">Alumni Login</a></li>
                <li class="nav-item"><a class="nav-link" href="adminLogin.jsp">Admin Login</a></li>
                <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact</a></li>
            </ul>
        </div>
    </div>
</nav>


<!-- ✅ Upcoming Events Section -->
<section class="bg-light py-5">
    <div class="container">
        <h2 class="section-title">Upcoming Events</h2>
        <div class="row">
            <div class="col-md-4">
                <div class="card shadow-sm">
                    <img src="https://images.unsplash.com/photo-1529333166437-7750a6dd5a70?auto=format&fit=crop&w=800&q=80" class="card-img-top" alt="Event 1">
                    <div class="card-body">
                        <h5 class="card-title">Annual Alumni Meet 2025</h5>
                        <p class="card-text">Join us for a reunion filled with memories, fun, and networking.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm">
                    <img src="https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=800&q=80" class="card-img-top" alt="Event 2">
                    <div class="card-body">
                        <h5 class="card-title">Career Guidance Seminar</h5>
                        <p class="card-text">Expert talks and mentoring sessions from senior alumni.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm">
                    <img src="https://images.unsplash.com/photo-1521737604893-d14cc237f11d?auto=format&fit=crop&w=800&q=80" class="card-img-top" alt="Event 3">
                    <div class="card-body">
                        <h5 class="card-title">Alumni Awards Night</h5>
                        <p class="card-text">Celebrating the success and contributions of our proud alumni.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ✅ Footer -->
<footer>
    <p>© 2025 Alumni Management System | Developed by Anisha Patel</p>
</footer>

<!-- ✅ Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
