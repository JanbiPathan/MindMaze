<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.mindmaze.util.SecurityUtil" %>
<!DOCTYPE html>
<html>
<head>
    <title>Settings | MindMaze</title>
    <link rel="stylesheet" href="css/admin.css">
</head>
<body>

<%@ include file="adminSidebar.jsp" %>

<div class="main-content">
    <h1>Settings</h1>

    <% if (request.getAttribute("success") != null) { %>
        <p style="color:#00e676;"><%= SecurityUtil.escapeHtml(request.getAttribute("success")) %></p>
    <% } %>
    <% if (request.getAttribute("error") != null) { %>
        <p style="color:#ff5252;"><%= SecurityUtil.escapeHtml(request.getAttribute("error")) %></p>
    <% } %>

    <form action="adminSettings" method="post" class="settings-form">
        <input type="hidden" name="csrfToken" value="<%= SecurityUtil.escapeHtml(SecurityUtil.getOrCreateCsrfToken(session)) %>">

        <label>Change Admin Name</label>
        <input type="text" name="username" value="<%= SecurityUtil.escapeHtml(session.getAttribute("username")) %>" placeholder="Enter admin name">

        <label>Change Password (leave blank to keep current)</label>
        <input type="password" name="password" placeholder="Enter new password">

        <button type="submit" class="save-btn">Save Changes</button>
    </form>

</div>

</body>
</html>
