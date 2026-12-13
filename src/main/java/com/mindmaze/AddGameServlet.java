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

@WebServlet("/addGame")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024, maxRequestSize = 10 * 1024 * 1024)
public class AddGameServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("addGame.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!SecurityUtil.isValidCsrf(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF token.");
            return;
        }

        String name = request.getParameter("name");
        String slugInput = request.getParameter("slug");
        String description = request.getParameter("description");
        String filepath = request.getParameter("filepath");
        String category = request.getParameter("category");

        if (name == null || name.trim().isEmpty()
                || description == null || filepath == null || category == null) {
            response.sendRedirect("addGame?error=invalid");
            return;
        }

        String slug = (slugInput != null && !slugInput.trim().isEmpty())
                ? SecurityUtil.toSlug(slugInput)
                : SecurityUtil.toSlug(name);

        Part imagePart = request.getPart("image");
        String uploadDirPath = request.getServletContext().getRealPath("") + "image/games/";
        String imageDBPath;
        try {
            imageDBPath = SecurityUtil.saveImageUpload(imagePart, uploadDirPath);
        } catch (IllegalArgumentException e) {
            response.sendRedirect("addGame?error=filetype");
            return;
        }

        if (imageDBPath == null) {
            response.sendRedirect("addGame?error=noimage");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            if (con != null) {
                String sql = "INSERT INTO games (name, slug, description, filepath, category, image) "
                        + "VALUES (?, ?, ?, ?, ?, ?)";
                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setString(1, name.trim());
                    pst.setString(2, slug);
                    pst.setString(3, description.trim());
                    pst.setString(4, filepath.trim());
                    pst.setString(5, category.trim());
                    pst.setString(6, imageDBPath);
                    pst.executeUpdate();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("manageGame");
    }
}
