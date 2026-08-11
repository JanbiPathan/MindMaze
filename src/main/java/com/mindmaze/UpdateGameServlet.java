/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mindmaze;

import com.mindmaze.util.DBConnection;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateGame")
@MultipartConfig
public class UpdateGameServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String filepath = request.getParameter("filepath");
        String category = request.getParameter("category");

        // slug
        String slug = name.toLowerCase().replace(" ", "-");

        // image upload
        Part imagePart = request.getPart("image");
        String fileName = imagePart.getSubmittedFileName();

        String imagePath = null;

        if (fileName != null && !fileName.trim().isEmpty()) {

            String uploadDir = request.getServletContext().getRealPath("") + "image/games/";
            File dir = new File(uploadDir);

            if (!dir.exists()) dir.mkdirs();

            String fullPath = uploadDir + fileName;
            imagePart.write(fullPath);

            imagePath = "image/games/" + fileName;
        }

        try (Connection con = DBConnection.getConnection()) {

            String sql;

            if (imagePath != null) {  
                sql = "UPDATE games SET name=?, slug=?, description=?, filepath=?, category=?, image=? WHERE id=?";
            } else {
                sql = "UPDATE games SET name=?, slug=?, description=?, filepath=?, category=? WHERE id=?";
            }

            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, slug);
            pst.setString(3, description);
            pst.setString(4, filepath);
            pst.setString(5, category);

            if (imagePath != null) {
                pst.setString(6, imagePath);
                pst.setInt(7, id);
            } else {
                pst.setInt(6, id);
            }

            pst.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("manageGame");
    }
}
