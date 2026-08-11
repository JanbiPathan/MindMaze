<%-- 
    Document   : logHeader.jsp
    Created on : 24 Aug 2025, 10:04:12?am
    Author     : janbi
--%>

<!-- header.jsp -->
<%@ page session="true" %>

<!-- Profile Modal -->
<div id="profileModal" class="profile-modal">
    <div class="profile-card">
        <span class="close-btn" id="closeProfile">&times;</span>
        <div class="profile-header">
            <img src="images/user.png" alt="Profile" class="profile-img">
        </div>
        <h2><%= session.getAttribute("username") %></h2>
        <p><%= session.getAttribute("email") %></p>
        <p>Web Developer - MindMaze</p>
        <div class="stats">
            <div><strong>65</strong><span>Friends</span></div>
            <div><strong>43</strong><span>Photos</span></div>
            <div><strong>21</strong><span>Comments</span></div>
        </div>
        <button class="show-more">Show more</button>
    </div>
</div>

<script src="profile.js"></script>
<link rel="stylesheet" href="style3.css">
