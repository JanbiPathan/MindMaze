<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.mindmaze.UserModel" %>
<%@ page import="com.mindmaze.util.SecurityUtil" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit User | MindMaze</title>
    <link rel="stylesheet" href="css/admin.css">
    <link rel="stylesheet" href="css/editform.css">
</head>
<body>

<%@ include file="adminSidebar.jsp" %>

<%
    UserModel u = (UserModel) request.getAttribute("user");
%>

<div class="main-content">
    <div class="edit-container">
        <h1>Edit User</h1>

        <% if (u == null) { %>
            <p style="color:#ff5252;">User not found.</p>
        <% } else { %>
            <form action="updateUser" method="post" class="edit-form">
                <input type="hidden" name="csrfToken" value="<%= SecurityUtil.escapeHtml(SecurityUtil.getOrCreateCsrfToken(session)) %>">
                <input type="hidden" name="id" value="<%= u.getId() %>">

                <label>Username:</label>
                <input type="text" name="username" value="<%= SecurityUtil.escapeHtml(u.getUsername()) %>" required>

                <label>Email:</label>
                <input type="email" name="email" value="<%= SecurityUtil.escapeHtml(u.getEmail()) %>" required>

                <button type="submit" class="update-btn">Update User</button>
            </form>
        <% } %>
    </div>
</div>

</body>
</html>
