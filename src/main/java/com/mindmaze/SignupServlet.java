/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mindmaze;

import com.mindmaze.util.DBConnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import org.mindrot.jbcrypt.BCrypt;

public class SignupServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (username == null || email == null || password == null ||
            username.isEmpty() || email.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "All fields are required!");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM users WHERE email = ?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("error", "Email already exists!");
                request.getRequestDispatcher("signup.jsp").forward(request, response);
            } else {
                String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
                PreparedStatement insert = conn.prepareStatement(
                        "INSERT INTO users (username, email, password, role) VALUES (?, ?, ?, 'user')");
                insert.setString(1, username);
                insert.setString(2, email);
                insert.setString(3, hashedPassword);
                insert.executeUpdate();

                response.sendRedirect("login.jsp?success=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Signup failed. Try again!");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }
}
