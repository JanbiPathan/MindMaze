package com.mindmaze;

import com.mindmaze.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ManageGamesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<GameModel> gameList = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            if (con != null) {
                String sql = "SELECT id, name, description, filepath FROM games ORDER BY id ASC";
                try (PreparedStatement pst = con.prepareStatement(sql);
                     ResultSet rs = pst.executeQuery()) {
                    while (rs.next()) {
                        GameModel g = new GameModel();
                        g.setId(rs.getInt("id"));
                        g.setName(rs.getString("name"));
                        g.setDescription(rs.getString("description"));
                        g.setFilePath(rs.getString("filepath"));
                        gameList.add(g);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("games", gameList);
        request.getRequestDispatcher("manageGame.jsp").forward(request, response);
    }
}
