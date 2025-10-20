<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Alumni Registration | Alumni Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- ✅ Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: url('https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1600&q=80') no-repeat center center/cover;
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

        .register-container {
            position: relative;
            z-index: 2;
            max-width: 600px;
            margin: 50px auto;
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.3);
        }

        h2 {
            text-align: center;
            color: #0d6efd;
            margin-bottom: 30px;
            font-weight: bold;
        }

        .btn-primary {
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
    </style>
</head>
<body>

<div class="overlay"></div>

<div class="register-container">
    <h2>Alumni Registration</h2>
    
       <% String errorMsg = (String) request.getAttribute("error");
   if (errorMsg != null) { %>
   <div style="color: red; text-align: center; margin-bottom: 10px;">
       <%= errorMsg %>
   </div>
<% } %>


 <% String msg = (String) request.getAttribute("message");
   if (msg != null) { %>
   <div style="color: green; text-align: center; margin-bottom: 10px;">
       <%= msg %>
   </div>
<% } %>
    

    <form action="AlumniRegisterServlet" method="post">
        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" placeholder="Enter your name" required>
            </div>

            <div class="col-md-6">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
            </div>

            <div class="col-md-6">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter a password" required>
            </div>

            <div class="col-md-6">
                <label class="form-label">Contact Number</label>
                <input type="text" name="contact" class="form-control" placeholder="Enter your phone number" required>
            </div>

            <div class="col-md-6">
                <label class="form-label">Passing Year</label>
                <input type="number" name="passing_year" class="form-control" placeholder="e.g. 2023" required>
            </div>

            <div class="col-md-6">
                <label class="form-label">Department</label>
                <select name="department" class="form-select" required>
                    <option value="">Select Department</option>
                    <option>Computer Science</option>
                    <option>Information Technology</option>
                    <option>Electronics</option>
                    <option>Mechanical</option>
                    <option>Civil</option>
                </select>
            </div>

            <div class="col-12">
                <label class="form-label">Current Profession</label>
                <input type="text" name="profession" class="form-control" placeholder="Enter your current profession (optional)">
            </div>

            <div class="col-12">
                <label class="form-label">Address</label>
                <textarea name="address" class="form-control" rows="2" placeholder="Enter your address"></textarea>
            </div>

            <div class="col-12">
                <button type="submit" class="btn btn-primary">Register</button>
            </div>

            <div class="text-center mt-3">
                <p>Already have an account? <a href="alumniLogin.jsp">Login Here</a></p>
            </div>
        </div>
    </form>
</div>

<!-- ✅ Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
