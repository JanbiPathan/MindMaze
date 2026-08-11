/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mindmaze.util;

import java.io.IOException;
import java.io.PrintWriter;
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

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                java.sql.Connection conn = com.mindmaze.util.DBConnection.getConnection();

                if (conn != null && !conn.isClosed()) {
                    out.println("<h3 style='color:green;'>✅ Database Connected Successfully!</h3>");
                } else {
                    out.println("<h3 style='color:red;'>❌ Connection Failed!</h3>");
                }
            } catch (Exception e) {
                out.println("<h3 style='color:red;'>❌ Error: " + e.getMessage() + "</h3>");
                e.printStackTrace(out);
            }

            out.println("</body></html>");
        }
    }
}
