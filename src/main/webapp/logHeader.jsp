<%@ page session="true" %>
<%@ page import="com.mindmaze.util.SecurityUtil" %>

<!-- Profile Modal -->
<div id="profileModal" class="profile-modal">
    <div class="profile-card">
        <span class="close-btn" id="closeProfile">&times;</span>
        <div class="profile-header">
            <img src="image/backg.png" alt="Profile" class="profile-img">
        </div>
        <h2><%= SecurityUtil.escapeHtml(session.getAttribute("username")) %></h2>
        <p><%= SecurityUtil.escapeHtml(session.getAttribute("email")) %></p>
        <p>MindMaze Player</p>
        <a href="profile" class="show-more">View Full Profile</a>
    </div>
</div>

<script src="js/profile.js"></script>
<link rel="stylesheet" href="css/style3.css">
