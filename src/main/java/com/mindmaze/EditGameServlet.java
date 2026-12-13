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

@WebServlet("/editGame")
public class EditGameServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer id = SecurityUtil.parseIntOrNull(request.getParameter("id"));
        if (id == null) {
            response.sendRedirect("manageGame");
            return;
        }

        boolean found = false;
        try (Connection con = DBConnection.getConnection()) {
            if (con != null) {
                String sql = "SELECT id, name, slug, description, filepath, category, image FROM games WHERE id = ?";
                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setInt(1, id);
                    try (ResultSet rs = pst.executeQuery()) {
                        if (rs.next()) {
                            found = true;
                            request.setAttribute("id", rs.getInt("id"));
                            request.setAttribute("name", rs.getString("name"));
                            request.setAttribute("slug", rs.getString("slug"));
                            request.setAttribute("description", rs.getString("description"));
                            request.setAttribute("filepath", rs.getString("filepath"));
                            request.setAttribute("category", rs.getString("category"));
                            request.setAttribute("image", rs.getString("image"));
                        }
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (!found) {
            response.sendRedirect("manageGame");
            return;
        }

        request.getRequestDispatcher("editGame.jsp").forward(request, response);
    }
}
