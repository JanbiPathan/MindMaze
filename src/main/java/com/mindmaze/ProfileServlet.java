/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mindmaze;

import com.mindmaze.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = ((Integer) session.getAttribute("userId")).intValue();

        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) {
                response.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE, "Database unavailable.");
                return;
            }

            String userQuery = "SELECT username, email, profile_pic FROM users WHERE id = ?";
            try (PreparedStatement userStmt = conn.prepareStatement(userQuery)) {
                userStmt.setInt(1, userId);
                try (ResultSet userRs = userStmt.executeQuery()) {
                    if (userRs.next()) {
                        request.setAttribute("username", userRs.getString("username"));
                        request.setAttribute("email", userRs.getString("email"));
                        request.setAttribute("profilePic", userRs.getString("profile_pic"));
                    }
                }
            }

            String progressQuery = "SELECT g.name, gr.level, gr.correct_matches, gr.flips, gr.score, gr.date_played "
                    + "FROM game_records gr JOIN games g ON gr.game_id = g.id WHERE gr.user_id = ? "
                    + "ORDER BY gr.date_played DESC";
            List<Map<String, Object>> progressList = new ArrayList<>();
            try (PreparedStatement progressStmt = conn.prepareStatement(progressQuery)) {
                progressStmt.setInt(1, userId);
                try (ResultSet rs = progressStmt.executeQuery()) {
                    while (rs.next()) {
                        Map<String, Object> record = new HashMap<>();
                        record.put("game_name", rs.getString("name"));
                        record.put("level", rs.getInt("level"));
                        record.put("correct_matches", rs.getInt("correct_matches"));
                        record.put("flips", rs.getInt("flips"));
                        record.put("score", rs.getInt("score"));
                        record.put("date_played", rs.getTimestamp("date_played"));
                        progressList.add(record);
                    }
                }
            }

            request.setAttribute("progressList", progressList);
            RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
            rd.forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Unable to load profile.");
        }
    }
}
