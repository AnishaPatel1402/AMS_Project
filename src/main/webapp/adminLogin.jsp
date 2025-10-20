<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Login | Alumni Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- ✅ Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: url('https://images.unsplash.com/photo-1521791136064-7986c2920216?auto=format&fit=crop&w=1600&q=80') no-repeat center center/cover;
            background-attachment: fixed;
        }

        .overlay {
            background-color: rgba(0, 0, 0, 0.6);
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
        }

        .login-container {
            position: relative;
            z-index: 2;
            max-width: 400px;
            margin: 100px auto;
            background: rgba(255, 255, 255, 0.9);
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
        }

        h2 {
            text-align: center;
            color: #dc3545;
            margin-bottom: 25px;
            font-weight: bold;
        }

        .btn-danger {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
        }

        .text-center a {
            color: #0d6efd;
            text-decoration: none;
        }

        .text-center a:hover {
            text-decoration: underline;
        }

        .note {
            text-align: center;
            font-size: 0.9rem;
            color: #555;
            margin-top: 10px;
        }
    </style>
</head>
<body>

<div class="overlay"></div>

<div class="login-container">
    <h2>Admin Login</h2>
    
    <% String errorMsg = (String) request.getAttribute("errorMsg");
   if (errorMsg != null) { %>
   <div style="color: red; text-align: center; margin-bottom: 10px;">
       <%= errorMsg %>
   </div>
<% } %>

    <form action="AdminLoginServlet" method="post">
        <div class="mb-3">
            <label for="username" class="form-label">Admin Username</label>
            <input type="text" name="username" class="form-control" id="username" placeholder="Enter admin username" required>
        </div>

        <div class="mb-3">
            <label for="password" class="form-label">Password</label>
            <input type="password" name="password" class="form-control" id="password" placeholder="Enter password" required>
        </div>

        <button type="submit" class="btn btn-danger">Login</button>

        <p class="note">Authorized access only</p>

        <div class="text-center mt-3">
            <a href="index.jsp">← Back to Home</a>
        </div>
    </form>
</div>

<!-- ✅ Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
