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
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/addGame")
@MultipartConfig
public class AddGameServlet extends HttpServlet {
    
    @Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    request.getRequestDispatcher("AddGame.jsp").forward(request, response);
}


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Form data
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String filepath = request.getParameter("filepath");
        String category = request.getParameter("category");

        // Generate slug automatically
        String slug = name.toLowerCase().replace(" ", "-");

        // Image upload handling
        Part imagePart = request.getPart("image");
        String fileName = imagePart.getSubmittedFileName();

        // Folder where image will be saved (inside webapp/image/games/)
        String uploadDirPath = request.getServletContext().getRealPath("") + "image/games/";
        File uploadDir = new File(uploadDirPath);

        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        // Save image file
        String filePath = uploadDirPath + fileName;
        imagePart.write(filePath);

        // DB image path (used in frontend)
        String imageDBPath = "image/games" + fileName;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO games (name, slug, description, filepath, category, image) "
                    + "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, slug);
            pst.setString(3, description);
            pst.setString(4, filepath);
            pst.setString(5, category);
            pst.setString(6, imageDBPath);

            pst.executeUpdate();

            System.out.println("✅ Game Added Successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Redirect to Manage Games Page
        response.sendRedirect("manageGame");
    }
}
