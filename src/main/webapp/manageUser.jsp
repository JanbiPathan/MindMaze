<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.mindmaze.UserModel" %>
<%@ page import="com.mindmaze.util.SecurityUtil" %>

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
    String csrf = SecurityUtil.escapeHtml(SecurityUtil.getOrCreateCsrfToken(session));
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
            <td><%= serial++ %></td>
            <td><%= SecurityUtil.escapeHtml(u.getUsername()) %></td>
            <td><%= SecurityUtil.escapeHtml(u.getEmail()) %></td>
            <td>
                <a href="editUser?id=<%= u.getId() %>" class="edit-btn">Edit</a>
                <form action="deleteUser" method="post" style="display:inline;" onsubmit="return confirm('Delete this user?');">
                    <input type="hidden" name="id" value="<%= u.getId() %>">
                    <input type="hidden" name="csrfToken" value="<%= csrf %>">
                    <button type="submit" class="delete-btn" style="border:none; cursor:pointer;">Delete</button>
                </form>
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
