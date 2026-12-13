<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.mindmaze.util.SecurityUtil" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Game | MindMaze</title>
    <link rel="stylesheet" href="css/admin.css">
    <link rel="stylesheet" href="css/editform.css">
</head>

<body>

<%@ include file="adminSidebar.jsp" %>

<div class="main-content">
    <div class="edit-container">

        <h1>Edit Game</h1>

        <form action="UpdateGame" method="post" enctype="multipart/form-data" class="edit-form">
            <input type="hidden" name="csrfToken" value="<%= SecurityUtil.escapeHtml(SecurityUtil.getOrCreateCsrfToken(session)) %>">
            <input type="hidden" name="id" value="<%= SecurityUtil.escapeHtml(request.getAttribute("id")) %>" />

            <label>Game Name:</label>
            <input type="text" name="name" value="<%= SecurityUtil.escapeHtml(request.getAttribute("name")) %>" required>

            <label>Slug:</label>
            <input type="text" name="slug" value="<%= SecurityUtil.escapeHtml(request.getAttribute("slug")) %>" required>

            <label>Description:</label>
            <textarea name="description" required><%= SecurityUtil.escapeHtml(request.getAttribute("description")) %></textarea>

            <label>File Path:</label>
            <input type="text" name="filepath" value="<%= SecurityUtil.escapeHtml(request.getAttribute("filepath")) %>" required>

            <label>Category:</label>
            <select name="category" required>
                <option value="logic" <%= "logic".equals(request.getAttribute("category"))?"selected":"" %>>Logic</option>
                <option value="puzzle" <%= "puzzle".equals(request.getAttribute("category"))?"selected":"" %>>Puzzle</option>
                <option value="memory" <%= "memory".equals(request.getAttribute("category"))?"selected":"" %>>Memory</option>
                <option value="strategy" <%= "strategy".equals(request.getAttribute("category"))?"selected":"" %>>Strategy</option>
            </select>

            <div class="image-block">
                <label>Current Image:</label>
                <img src="<%= SecurityUtil.escapeHtml(request.getAttribute("image")) %>" class="edit-image-preview" alt="Current game image">
            </div>

            <label>Upload New Image (optional):</label>
            <input type="file" name="image" accept="image/*">

            <button type="submit" class="update-btn">Update Game</button>

        </form>

    </div>
</div>

</body>
</html>
