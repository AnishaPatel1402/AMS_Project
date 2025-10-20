<%@ page contentType="text/html;charset=UTF-8" language="java" session="true" %>
<%
    String adminName = (String) session.getAttribute("adminName");
    if (adminName == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Alumni | Admin Panel</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <!-- ✅ Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #ffffff);
            min-height: 100vh;
            padding-top: 80px;
        }

        .search-container {
            max-width: 600px;
            margin: auto;
            background: white;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            color: #0d6efd;
            font-weight: bold;
            margin-bottom: 25px;
        }

        .btn-primary {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            background-color: #0d6efd;
        }

        .btn-primary:hover {
            background-color: #0b5ed7;
        }

        .back-btn {
            display: inline-block;
            margin-bottom: 15px;
            text-decoration: none;
            color: #0d6efd;
            font-weight: bold;
        }

        .table-container {
            margin-top: 40px;
        }

        table {
            border-radius: 10px;
            overflow: hidden;
        }

        th {
            background-color: #0d6efd;
            color: white;
        }

        td {
            background-color: #f8f9fa;
        }
    </style>
</head>
<body>

<div class="container">
    <a href="ViewAlumniServlet" class="back-btn">← Back to View Alumni</a>

    <div class="search-container">
        <h2>🔍 Search Alumni</h2>

        <% if (error != null) { %>
            <div class="alert alert-danger text-center"><%= error %></div>
        <% } else if (success != null) { %>
            <div class="alert alert-success text-center"><%= success %></div>
        <% } %>

        <form action="SearchAlumniServlet" method="post">
            <div class="mb-3">
                <label for="searchBy" class="form-label">Search By</label>
                <select id="searchBy" name="searchBy" class="form-select" required>
                    <option value="">-- Select --</option>
                    <option value="id">Alumni ID</option>
                    <option value="name">Name</option>
                </select>
            </div>

            <div class="mb-3">
                <label for="keyword" class="form-label">Enter Keyword</label>
                <input type="text" class="form-control" id="keyword" name="keyword" placeholder="Enter name or ID" required>
            </div>

            <button type="submit" class="btn btn-primary">Search</button>
        </form>
    </div>

    <%-- Display search result if available --%>
    <div class="table-container">
        <%
            java.util.List<java.util.Map<String, String>> alumniList =
                    (java.util.List<java.util.Map<String, String>>) request.getAttribute("alumniList");

            if (alumniList != null && !alumniList.isEmpty()) {
        %>
        <table class="table table-bordered table-hover mt-4">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Department</th>
                    <th>Passing Year</th>
                    <th>Profession</th>
                    <th>Contact</th>
                </tr>
            </thead>
            <tbody>
            <% for (java.util.Map<String, String> alumni : alumniList) { %>
                <tr>
                    <td><%= alumni.get("id") %></td>
                    <td><%= alumni.get("name") %></td>
                    <td><%= alumni.get("email") %></td>
                    <td><%= alumni.get("department") %></td>
                    <td><%= alumni.get("year") %></td>
                    <td><%= alumni.get("profession") %></td>
                    <td><%= alumni.get("contact") %></td>
                </tr>
            <% } %>
            </tbody>
        </table>
        <% } %>
    </div>
</div>

<!-- ✅ Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
