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

@WebServlet("/editUser")
public class EditUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer id = SecurityUtil.parseIntOrNull(request.getParameter("id"));
        if (id == null) {
            response.sendRedirect("manageUser");
            return;
        }

        UserModel user = null;
        try (Connection con = DBConnection.getConnection()) {
            if (con != null) {
                String sql = "SELECT id, username, email FROM users WHERE id=?";
                try (PreparedStatement pst = con.prepareStatement(sql)) {
                    pst.setInt(1, id);
                    try (ResultSet rs = pst.executeQuery()) {
                        if (rs.next()) {
                            user = new UserModel();
                            user.setId(rs.getInt("id"));
                            user.setUsername(rs.getString("username"));
                            user.setEmail(rs.getString("email"));
                        }
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (user == null) {
            response.sendRedirect("manageUser");
            return;
        }

        request.setAttribute("user", user);
        request.getRequestDispatcher("editUser.jsp").forward(request, response);
    }
}
