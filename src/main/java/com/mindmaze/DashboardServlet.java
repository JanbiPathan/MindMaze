package com.mindmaze;

import com.mindmaze.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int totalUsers = 0;
        int totalGames = 0;
        int activePlayers = 0;
        int totalReports = 0;

        try (Connection con = DBConnection.getConnection()) {
            if (con != null) {
                totalUsers = queryCount(con, "SELECT COUNT(*) FROM users");
                totalGames = queryCount(con, "SELECT COUNT(*) FROM games");
                activePlayers = queryCount(con, "SELECT COUNT(DISTINCT user_id) FROM game_records");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalGames", totalGames);
        request.setAttribute("activePlayers", activePlayers);
        request.setAttribute("totalReports", totalReports);

        request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
    }

    private static int queryCount(Connection con, String sql) throws Exception {
        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }
}
