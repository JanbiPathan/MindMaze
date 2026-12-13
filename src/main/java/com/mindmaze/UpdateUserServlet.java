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

@WebServlet("/updateUser")
public class UpdateUserServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!SecurityUtil.isValidCsrf(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF token.");
            return;
        }

        Integer id = SecurityUtil.parseIntOrNull(request.getParameter("id"));
        String username = request.getParameter("username");
        String email = request.getParameter("email");

        if (id != null && username != null && email != null
                && !username.trim().isEmpty() && !email.trim().isEmpty()) {
            try (Connection con = DBConnection.getConnection()) {
                if (con != null) {
                    String sql = "UPDATE users SET username=?, email=? WHERE id=?";
                    try (PreparedStatement pst = con.prepareStatement(sql)) {
                        pst.setString(1, username.trim());
                        pst.setString(2, email.trim());
                        pst.setInt(3, id);
                        pst.executeUpdate();
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect("manageUser");
    }
}
