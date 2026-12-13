<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.mindmaze.util.SecurityUtil" %>
<html>
<head>
    <title>User Profile</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(120deg, #1b2735, #090a0f);
            color: white;
            text-align: center;
        }
        .profile-container {
            width: 80%;
            margin: 40px auto;
            background: rgba(255, 255, 255, 0.05);
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.4);
        }
        .profile-pic img {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #00bcd4;
        }
        table {
            width: 100%;
            margin-top: 25px;
            border-collapse: collapse;
            background: rgba(255,255,255,0.08);
        }
        th, td {
            padding: 12px;
            border-bottom: 1px solid rgba(255,255,255,0.2);
        }
        th {
            background: rgba(0, 188, 212, 0.2);
        }
        tr:hover { background: rgba(255,255,255,0.05); }
        .back-btn {
            display: inline-block;
            margin: 20px 8px 0;
            padding: 10px 20px;
            background: #00bcd4;
            color: white;
            border-radius: 8px;
            text-decoration: none;
        }
    </style>
</head>
<body>
<%
    String rawPic = (String) request.getAttribute("profilePic");
    String picSrc = (rawPic != null && !rawPic.trim().isEmpty())
            ? "uploads/" + SecurityUtil.escapeHtml(rawPic.trim())
            : "image/backg.png";
%>
    <div class="profile-container">
        <div class="profile-pic">
            <img src="<%= picSrc %>" alt="Profile Picture">
        </div>
        <h2><%= SecurityUtil.escapeHtml(request.getAttribute("username")) %></h2>
        <p><%= SecurityUtil.escapeHtml(request.getAttribute("email")) %></p>

        <h3>🎮 Game Progress</h3>
        <table>
            <tr>
                <th>Game Name</th>
                <th>Level</th>
                <th>Correct Matches</th>
                <th>Flips</th>
                <th>Score</th>
                <th>Date Played</th>
            </tr>
            <%
                List<Map<String,Object>> list = (List<Map<String,Object>>) request.getAttribute("progressList");
                if (list != null && !list.isEmpty()) {
                    for (Map<String,Object> r : list) {
            %>
            <tr>
                <td><%= SecurityUtil.escapeHtml(r.get("game_name")) %></td>
                <td><%= SecurityUtil.escapeHtml(r.get("level")) %></td>
                <td><%= SecurityUtil.escapeHtml(r.get("correct_matches")) %></td>
                <td><%= SecurityUtil.escapeHtml(r.get("flips")) %></td>
                <td><%= SecurityUtil.escapeHtml(r.get("score")) %></td>
                <td><%= SecurityUtil.escapeHtml(r.get("date_played")) %></td>
            </tr>
            <%  } } else { %>
            <tr><td colspan="6">No games played yet.</td></tr>
            <% } %>
        </table>

        <a href="game" class="back-btn">Play Games</a>
        <a href="index.jsp" class="back-btn">← Back to Home</a>
        <a href="logout" class="back-btn">Logout</a>
    </div>
</body>
</html>
