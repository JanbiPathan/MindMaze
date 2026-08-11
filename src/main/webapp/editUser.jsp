<%-- 
    Document   : editUser
    Created on : 4 Dec 2025, 9:06:02?pm
    Author     : janbi
--%>

<%@ page import="com.mindmaze.UserModel" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit User</title>
    <link rel="stylesheet" href="css/admin.css">
</head>
<body>

<%
    UserModel u = (UserModel) request.getAttribute("user");
%>

<link rel="stylesheet" href="css/editform.css">

<div class="main-content">
    <div class="edit-container">
        <h1>Edit User</h1>

        <form action="updateUser" method="post" class="edit-form">

            <input type="hidden" name="id" value="<%= u.getId() %>">

            <label>Username:</label>
            <input type="text" name="username" value="<%= u.getUsername() %>" required>

            <label>Email:</label>
            <input type="email" name="email" value="<%= u.getEmail() %>" required>

            <button type="submit" class="update-btn">Update User</button>
        </form>
    </div>
</div>


</body>
</html>

