package com.mindmaze.util;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class TestDBServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {
            out.println("<html><body>");
            out.println("<h2>Testing Database Connection...</h2>");

            try (Connection conn = DBConnection.getConnection()) {
                if (conn != null && !conn.isClosed()) {
                    out.println("<h3 style='color:green;'>Database Connected Successfully!</h3>");
                } else {
                    out.println("<h3 style='color:red;'>Connection Failed!</h3>");
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<h3 style='color:red;'>Connection Error! Check server logs.</h3>");
            }

            out.println("</body></html>");
        }
    }
}
