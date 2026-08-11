<%-- 
    Document   : setting
    Created on : 16 Nov 2025, 9:42:09 am
    Author     : janbi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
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

    <form class="settings-form">
        <label>Change Admin Name</label>
        <input type="text" placeholder="Enter admin name">

        <label>Change Password</label>
        <input type="password" placeholder="Enter new password">

        <button class="save-btn">Save Changes</button>
    </form>

</div>

</body>
</html>
