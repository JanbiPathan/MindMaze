<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.mindmaze.GameModel" %>
<%@ page import="com.mindmaze.util.SecurityUtil" %>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Games | MindMaze</title>
    <link rel="stylesheet" href="css/admin.css">
</head>

<body>

<%@ include file="adminSidebar.jsp" %>

<div class="main-content">
    <h1>Manage Games</h1>
    <p>View, edit or delete game entries</p>
    <a href="addGame" class="btn-add-game">+ Add New Game</a>

    <table class="neon-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Game Name</th>
                <th>Description</th>
                <th>File Path</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>
<%
    List<GameModel> games = (List<GameModel>) request.getAttribute("games");
    String csrf = SecurityUtil.escapeHtml(SecurityUtil.getOrCreateCsrfToken(session));
    int serial = 1;

    if (games == null || games.isEmpty()) {
%>
        <tr>
            <td colspan="5" style="text-align:center; color:yellow;">
                No games found.
            </td>
        </tr>
<%
    } else {
        for (GameModel g : games) {
%>
            <tr>
                <td><%= serial++ %></td>
                <td><%= SecurityUtil.escapeHtml(g.getName()) %></td>
                <td><%= SecurityUtil.escapeHtml(g.getDescription()) %></td>
                <td><%= SecurityUtil.escapeHtml(g.getFilePath()) %></td>
                <td>
                    <a href="editGame?id=<%= g.getId() %>" class="edit-btn">Edit</a>
                    <form action="deleteGame" method="post" style="display:inline;" onsubmit="return confirm('Delete this game?');">
                        <input type="hidden" name="id" value="<%= g.getId() %>">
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
