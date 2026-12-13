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




public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null || email.trim().isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Email and password are required!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                request.setAttribute("error", "Database unavailable. Please try again later.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            String query = "SELECT id, username, email, password, role FROM users WHERE email = ?";
            try (PreparedStatement pst = con.prepareStatement(query)) {
                pst.setString(1, email.trim());

                try (ResultSet rs = pst.executeQuery()) {
                    if (rs.next()) {
                        String storedHash = rs.getString("password");

                        if (storedHash != null && BCrypt.checkpw(password, storedHash)) {
                            String role = rs.getString("role");

                            HttpSession session = request.getSession(true);
                            request.changeSessionId();
                            session.setAttribute("userId", rs.getInt("id"));
                            session.setAttribute("username", rs.getString("username"));
                            session.setAttribute("email", rs.getString("email"));
                            session.setAttribute("role", role);

                            if ("admin".equalsIgnoreCase(role)) {
                                response.sendRedirect("adminDashboard");
                            } else {
                                response.sendRedirect("index.jsp");
                            }
                        } else {
                            request.setAttribute("error", "Incorrect password!");
                            request.getRequestDispatcher("login.jsp").forward(request, response);
                        }
                    } else {
                        request.setAttribute("error", "User not found!");
                        request.getRequestDispatcher("login.jsp").forward(request, response);
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
