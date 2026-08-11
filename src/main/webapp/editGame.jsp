<%-- 
    Document   : editGame
    Created on : 5 Dec 2025, 7:11:04?am
    Author     : janbi
--%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Game | MindMaze</title>
    <link rel="stylesheet" href="css/editform.css">
</head>

<body>

<%@ include file="adminSidebar.jsp" %>

<link rel="stylesheet" href="css/editform.css">

<div class="main-content">
    <div class="edit-container">

        <h1>Edit Game</h1>

        <form action="UpdateGame" method="post" enctype="multipart/form-data" class="edit-form">

            <!-- form here -->
            <input type="hidden" name="id" value="<%= request.getAttribute("id") %>" />

            <label>Game Name:</label>
            <input type="text" name="name" value="<%= request.getAttribute("name") %>" required>

            <label>Description:</label>
            <textarea name="description" required><%= request.getAttribute("description") %></textarea>

            <label>File Path:</label>
            <input type="text" name="filepath" value="<%= request.getAttribute("filepath") %>" required>

            <label>Category:</label>
            <select name="category" required>
                <option value="logic" <%= "logic".equals(request.getAttribute("category"))?"selected":"" %>>Logic</option>
                <option value="puzzle" <%= "puzzle".equals(request.getAttribute("category"))?"selected":"" %>>Puzzle</option>
                <option value="memory" <%= "memory".equals(request.getAttribute("category"))?"selected":"" %>>Memory</option>
                <option value="strategy" <%= "strategy".equals(request.getAttribute("category"))?"selected":"" %>>Strategy</option>
            </select>

            <div class="image-block">
                <label>Current Image:</label>
                <img src="<%= request.getAttribute("image") %>" class="edit-image-preview">
            </div>

            <label>Upload New Image (optional):</label>
            <input type="file" name="image">

            <button type="submit" class="update-btn">Update Game</button>

        </form>

    </div>
</div>

</body>
</html>
