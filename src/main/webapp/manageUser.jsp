<%-- 
    Document   : manageUser
    Created on : 16 Nov 2025, 9:40:14?am
    Author     : janbi
--%>

<%@ page import="java.util.List" %>
<%@ page import="com.mindmaze.UserModel" %>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Users | MindMaze</title>
    <link rel="stylesheet" href="css/admin.css">
</head>

<body>

<%@ include file="adminSidebar.jsp" %>

<div class="main-content">
    <h1>Manage Users</h1>
    <p>View, edit or delete registered users</p>

    <table class="neon-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Username</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
        </thead>

    
        <tbody>
<%
    List<UserModel> users = (List<UserModel>) request.getAttribute("users");
    int serial = 1;

    if (users == null || users.isEmpty()) {
%>
        <tr>
            <td colspan="4" style="text-align:center; color:yellow;">
                No users found.
            </td>
        </tr>
<%
    } else {
        for (UserModel u : users) {
%>
        <tr>
            <td><%= serial++ %></td>   <!-- SERIAL NUMBER instead of database ID -->
            <td><%= u.getUsername() %></td>
            <td><%= u.getEmail() %></td>

            <td>
                <a href="editUser?id=<%= u.getId() %>" class="edit-btn">Edit</a>
                <a href="deleteUser?id=<%= u.getId() %>" class="delete-btn">Delete</a>
            </td>
        </tr>
<%
        }
    }
%>
</tbody>

    </table>

</div>
</body>
</html>
