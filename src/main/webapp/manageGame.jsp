<%-- 
    Document   : manageGame
    Created on : 16 Nov 2025, 9:40:54?am
    Author     : janbi
--%>

<%@ page import="java.util.List" %>
<%@ page import="com.mindmaze.GameModel" %>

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
<a href="addGame" class="btn-add-game">? Add New Game</a>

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
    int serial = 1;   // <-- this was missing!
    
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
                <td><%= serial++ %></td>     <!-- This now works perfectly -->
                <td><%= g.getName() %></td>
                <td><%= g.getDescription() %></td>
                <td><%= g.getFilePath() %></td>

                <td>
                    <a href="editGame?id=<%= g.getId() %>" class="edit-btn">Edit</a>
                    <a href="deleteGame?id=<%= g.getId() %>" class="delete-btn">Delete</a>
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
