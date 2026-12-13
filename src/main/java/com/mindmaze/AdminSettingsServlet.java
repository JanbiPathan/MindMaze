package com.mindmaze;

import com.mindmaze.util.DBConnection;
import com.mindmaze.util.SecurityUtil;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.mindrot.jbcrypt.BCrypt;

/** Handles admin profile name and password updates from setting.jsp. */
@WebServlet("/adminSettings")
public class AdminSettingsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("setting.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!SecurityUtil.isValidCsrf(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF token.");
            return;
        }

        HttpSession session = request.getSession(false);
        Object userIdObj = session != null ? session.getAttribute("userId") : null;
        if (!(userIdObj instanceof Integer)) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = ((Integer) userIdObj).intValue();
        String newName = request.getParameter("username");
        String newPassword = request.getParameter("password");

        boolean hasName = newName != null && !newName.trim().isEmpty();
        boolean hasPassword = newPassword != null && !newPassword.isEmpty();

        if (!hasName && !hasPassword) {
            request.setAttribute("error", "Enter a new admin name or password to update.");
            request.getRequestDispatcher("setting.jsp").forward(request, response);
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                request.setAttribute("error", "Database unavailable.");
                request.getRequestDispatcher("setting.jsp").forward(request, response);
                return;
            }

            if (hasName && hasPassword) {
                String sql = "UPDATE users SET username = ?, password = ? WHERE id = ?";
                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setString(1, newName.trim());
                    pst.setString(2, BCrypt.hashpw(newPassword, BCrypt.gensalt()));
                    pst.setInt(3, userId);
                    pst.executeUpdate();
                }
            } else if (hasName) {
                String sql = "UPDATE users SET username = ? WHERE id = ?";
                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setString(1, newName.trim());
                    pst.setInt(2, userId);
                    pst.executeUpdate();
                }
            } else {
                String sql = "UPDATE users SET password = ? WHERE id = ?";
                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setString(1, BCrypt.hashpw(newPassword, BCrypt.gensalt()));
                    pst.setInt(2, userId);
                    pst.executeUpdate();
                }
            }

            if (hasName) {
                session.setAttribute("username", newName.trim());
            }
            request.setAttribute("success", "Admin settings updated successfully.");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to update settings.");
        }

        request.getRequestDispatcher("setting.jsp").forward(request, response);
    }
}
