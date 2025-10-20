<%@ page contentType="text/html;charset=UTF-8" language="java" session="true" %>
<%@ page import="java.util.*, com.dto.Alumni" %>
<%
    String adminName = (String) session.getAttribute("adminName");
    if (adminName == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
    ArrayList<Alumni> alumniList = (ArrayList<Alumni>) request.getAttribute("alumniList");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Alumni | Admin Dashboard</title>
<style>
    body { font-family: 'Segoe UI', sans-serif; margin: 0; background:#f4f4f4; }
    header { background:#0d6efd; color:white; padding:20px; text-align:center; font-size:24px; }
    .container { max-width:1000px; margin:40px auto; background:white; padding:20px; border-radius:15px; box-shadow:0 4px 15px rgba(0,0,0,0.2);}
    table { width:100%; border-collapse:collapse; margin-top:20px; }
    th, td { padding:12px; text-align:center; border-bottom:1px solid #ddd; }
    th { background:#0d6efd; color:white; }
    a.btn { padding:6px 12px; border-radius:8px; text-decoration:none; color:white; margin:0 2px;}
    .edit { background:#28a745; }
    .delete { background:#dc3545; }
    
    .search-btn {
    display: flex;
  justify-content: flex-end;
  align-items: center;
  margin-top: 10px;
  margin-bottom: 15px;
  background-color: #f8f9fa;       /* light background */
  border: 2px solid #0d6efd;       /* Bootstrap blue border */
  color: black;
  padding: 12px 25px;
  border: none;
  border-radius: 10px;
  font-size: 16px;
  text-decoration: none;
  font-weight: 600;
  transition: all 0.3s ease;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
}
.search-btn:hover {

  transform: scale(1.02);
 
}
.search-btn:active {
  transform: scale(0.98);
}
</style>
</head>
<body>
<header>View All Alumni</header>

<a href="searchAlumni.jsp" class="search-btn">🔍 Search Alumni</a>

<div class="container">
    <table>
        <tr>
            <th>ID</th><th>Name</th><th>Email</th><th>Department</th>
            <th>Passing Year</th><th>Profession</th><th>Contact</th><th>Actions</th>
        </tr>
        <%
            if(alumniList != null){
                for(Alumni a : alumniList){
        %>
        <tr>
            <td><%= a.getId() %></td>
            <td><%= a.getName() %></td>
            <td><%= a.getEmail() %></td>
            <td><%= a.getDepartment() %></td>
            <td><%= a.getPassingYear() %></td>
            <td><%= a.getProfession() %></td>
            <td><%= a.getContact() %></td>
            <td>
                <a href="DeleteAlumniServlet?id=<%=a.getId()%>" class="btn delete" onclick="return confirm('Are you sure?')">Delete</a>
            </td>
        </tr>
        <%
                }
            }
        %>
    </table>
</div>
</body>
</html>
