<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.mindmaze.util.SecurityUtil" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add New Game | MindMaze</title>
    <link rel="stylesheet" href="css/admin.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>
        .form-container {
            width: 60%;
            margin: 40px auto;
            background: #0d0d0d;
            padding: 25px;
            border-radius: 8px;
            border: 1px solid #00eaff;
        }
        .form-container h2 {
            color: white;
            text-align: center;
            margin-bottom: 25px;
        }
        .form-group {
            margin-bottom: 18px;
        }
        label {
            color: #00eaff;
            font-weight: 500;
        }
        input, textarea, select {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #333;
            background: #111;
            color: white;
            margin-top: 5px;
        }
        .btn-submit {
            background: #00eaff;
            padding: 12px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            width: 100%;
            color: black;
        }
        .btn-submit:hover {
            background: #06cddb;
        }
        .preview {
            margin-top: 10px;
            width: 120px;
            height: 120px;
            border: 1px solid #00eaff;
            object-fit: cover;
            border-radius: 6px;
            display: none;
        }
    </style>
</head>

<body>

<%@ include file="adminSidebar.jsp" %>

<div class="main-content">
    <h1 style="color:white;">Add New Game</h1>

    <div class="form-container">
        <h2>Upload Game</h2>

        <% if ("filetype".equals(request.getParameter("error"))) { %>
            <p style="color:#ff5252; text-align:center;">Only PNG, JPG, GIF, or WEBP images are allowed.</p>
        <% } %>

        <form action="addGame" method="post" enctype="multipart/form-data">
            <input type="hidden" name="csrfToken" value="<%= SecurityUtil.escapeHtml(SecurityUtil.getOrCreateCsrfToken(session)) %>">

            <div class="form-group">
                <label>Game Name</label>
                <input type="text" name="name" required>
            </div>

            <div class="form-group">
                <label>Slug (unique URL name)</label>
                <input type="text" name="slug" placeholder="sudoku-game, math-quiz" required>
            </div>

            <div class="form-group">
                <label>Description</label>
                <textarea name="description" rows="3" required></textarea>
            </div>

            <div class="form-group">
                <label>Game File Path (example: sudoku.jsp)</label>
                <input type="text" name="filepath" required>
            </div>

            <div class="form-group">
                <label>Category</label>
                <select name="category" required>
                    <option value="logic">Logic</option>
                    <option value="puzzle">Puzzle</option>
                    <option value="memory">Memory</option>
                    <option value="strategy">Strategy</option>
                </select>
            </div>

            <div class="form-group">
                <label>Upload Game Image</label>
                <input type="file" name="image" accept="image/*" onchange="previewImage(event)" required>
                <img id="img-preview" class="preview">
            </div>

            <button type="submit" class="btn-submit">Add Game</button>
        </form>
    </div>
</div>

<script>
function previewImage(event) {
    const preview = document.getElementById('img-preview');
    if (event.target.files && event.target.files[0]) {
        preview.src = URL.createObjectURL(event.target.files[0]);
        preview.style.display = "block";
    }
}
</script>

</body>
</html>
