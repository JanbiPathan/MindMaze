package com.mindmaze;

import com.mindmaze.util.DBConnection;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int totalUsers = 0;
        int totalGames = 0;
        int activePlayers = 0;
        int totalReports = 0;

        try (Connection con = DBConnection.getConnection()) {

            // Total users
            PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM users");
            ResultSet rs1 = ps1.executeQuery();
            if (rs1.next()) totalUsers = rs1.getInt(1);

            // Total games
            PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM games");
            ResultSet rs2 = ps2.executeQuery();
            if (rs2.next()) totalGames = rs2.getInt(1);

            // Active players (use game_records instead)
            PreparedStatement ps3 = con.prepareStatement("SELECT COUNT(DISTINCT user_id) FROM game_records");
            ResultSet rs3 = ps3.executeQuery();
            if (rs3.next()) activePlayers = rs3.getInt(1);

            // Reports (if you don't have reports table → show 0)
            totalReports = 0;

            // send data to JSP
            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("totalGames", totalGames);
            request.setAttribute("activePlayers", activePlayers);
            request.setAttribute("totalReports", totalReports);

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
    }
}
