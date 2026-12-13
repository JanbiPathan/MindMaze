package com.mindmaze;

import com.mindmaze.util.DBConnection;
import com.mindmaze.util.SecurityUtil;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/** Persists completed game stats to game_records for logged-in users. */
@WebServlet("/saveScore")
public class SaveScoreServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");

        HttpSession session = request.getSession(false);
        Object userIdObj = session != null ? session.getAttribute("userId") : null;
        if (!(userIdObj instanceof Integer)) {
            response.getWriter().write("{\"saved\":false,\"reason\":\"guest\"}");
            return;
        }

        int userId = ((Integer) userIdObj).intValue();
        String gameKey = request.getParameter("game");
        int level = orDefault(SecurityUtil.parseIntOrNull(request.getParameter("level")), 1);
        int correctMatches = orDefault(SecurityUtil.parseIntOrNull(request.getParameter("correctMatches")), 0);
        int flips = orDefault(SecurityUtil.parseIntOrNull(request.getParameter("flips")), 0);
        int score = orDefault(SecurityUtil.parseIntOrNull(request.getParameter("score")), 0);

        if (gameKey == null || gameKey.trim().isEmpty()) {
            response.getWriter().write("{\"saved\":false,\"reason\":\"missing_game\"}");
            return;
        }

        String key = gameKey.trim();
        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                response.getWriter().write("{\"saved\":false,\"reason\":\"db_unavailable\"}");
                return;
            }

            Integer gameId = null;
            String lookupSql = "SELECT id FROM games WHERE LOWER(slug) = LOWER(?) "
                    + "OR LOWER(filepath) = LOWER(?) OR LOWER(name) = LOWER(?) LIMIT 1";
            try (PreparedStatement lookup = con.prepareStatement(lookupSql)) {
                lookup.setString(1, key);
                lookup.setString(2, key);
                lookup.setString(3, key);
                try (ResultSet rs = lookup.executeQuery()) {
                    if (rs.next()) {
                        gameId = Integer.valueOf(rs.getInt("id"));
                    }
                }
            }

            if (gameId == null) {
                response.getWriter().write("{\"saved\":false,\"reason\":\"unknown_game\"}");
                return;
            }

            String insertSql = "INSERT INTO game_records "
                    + "(user_id, game_id, level, correct_matches, flips, score, date_played) "
                    + "VALUES (?, ?, ?, ?, ?, ?, NOW())";
            try (PreparedStatement insert = con.prepareStatement(insertSql)) {
                insert.setInt(1, userId);
                insert.setInt(2, gameId.intValue());
                insert.setInt(3, level);
                insert.setInt(4, correctMatches);
                insert.setInt(5, flips);
                insert.setInt(6, score);
                insert.executeUpdate();
            }

            response.getWriter().write("{\"saved\":true}");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"saved\":false,\"reason\":\"error\"}");
        }
    }

    private static int orDefault(Integer value, int fallback) {
        return value != null ? value.intValue() : fallback;
    }
}
