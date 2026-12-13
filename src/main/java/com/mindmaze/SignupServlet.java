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
import org.mindrot.jbcrypt.BCrypt;

public class SignupServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (username == null || email == null || password == null
                || username.trim().isEmpty() || email.trim().isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "All fields are required!");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) {
                request.setAttribute("error", "Database unavailable. Try again later!");
                request.getRequestDispatcher("signup.jsp").forward(request, response);
                return;
            }

            try (PreparedStatement ps = conn.prepareStatement("SELECT id FROM users WHERE email = ?")) {
                ps.setString(1, email.trim());
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        request.setAttribute("error", "Email already exists!");
                        request.getRequestDispatcher("signup.jsp").forward(request, response);
                        return;
                    }
                }
            }

            String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
            try (PreparedStatement insert = conn.prepareStatement(
                    "INSERT INTO users (username, email, password, role) VALUES (?, ?, ?, 'user')")) {
                insert.setString(1, username.trim());
                insert.setString(2, email.trim());
                insert.setString(3, hashedPassword);
                insert.executeUpdate();
            }

            response.sendRedirect("login.jsp?success=1");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Signup failed. Try again!");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }
}
