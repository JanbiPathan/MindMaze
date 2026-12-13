package com.mindmaze;

import com.mindmaze.util.DBConnection;
import com.mindmaze.util.SecurityUtil;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/UpdateGame")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024, maxRequestSize = 10 * 1024 * 1024)
public class UpdateGameServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!SecurityUtil.isValidCsrf(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF token.");
            return;
        }

        Integer id = SecurityUtil.parseIntOrNull(request.getParameter("id"));
        String name = request.getParameter("name");
        String slugInput = request.getParameter("slug");
        String description = request.getParameter("description");
        String filepath = request.getParameter("filepath");
        String category = request.getParameter("category");

        if (id == null || name == null || name.trim().isEmpty()) {
            response.sendRedirect("manageGame");
            return;
        }

        String slug = (slugInput != null && !slugInput.trim().isEmpty())
                ? SecurityUtil.toSlug(slugInput)
                : SecurityUtil.toSlug(name);

        Part imagePart = request.getPart("image");
        String uploadDir = request.getServletContext().getRealPath("") + "image/games/";
        String imagePath;
        try {
            imagePath = SecurityUtil.saveImageUpload(imagePart, uploadDir);
        } catch (IllegalArgumentException e) {
            response.sendRedirect("editGame?id=" + id + "&error=filetype");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            if (con != null) {
                String sql = (imagePath != null)
                        ? "UPDATE games SET name=?, slug=?, description=?, filepath=?, category=?, image=? WHERE id=?"
                        : "UPDATE games SET name=?, slug=?, description=?, filepath=?, category=? WHERE id=?";

                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setString(1, name.trim());
                    pst.setString(2, slug);
                    pst.setString(3, description != null ? description.trim() : "");
                    pst.setString(4, filepath != null ? filepath.trim() : "");
                    pst.setString(5, category != null ? category.trim() : "");

                    if (imagePath != null) {
                        pst.setString(6, imagePath);
                        pst.setInt(7, id);
                    } else {
                        pst.setInt(6, id);
                    }

                    pst.executeUpdate();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("manageGame");
    }
}
