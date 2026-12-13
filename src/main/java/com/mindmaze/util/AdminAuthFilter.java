package com.mindmaze.util;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Restricts admin servlets, admin JSPs, and diagnostic endpoints to authenticated admin users.
 */
@WebFilter(urlPatterns = {
    "/adminDashboard", "/adminDashboard.jsp",
    "/manageUser", "/manageUser.jsp",
    "/editUser", "/editUser.jsp",
    "/updateUser", "/deleteUser",
    "/manageGame", "/manageGame.jsp",
    "/addGame", "/addGame.jsp",
    "/editGame", "/editGame.jsp",
    "/UpdateGame", "/deleteGame",
    "/setting.jsp", "/adminSidebar.jsp", "/adminSettings",
    "/TestDBServlet"
})
public class AdminAuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        if (SecurityUtil.isAdmin(req)) {
            HttpSession session = req.getSession(false);
            if (session != null) {
                SecurityUtil.getOrCreateCsrfToken(session);
            }
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        } else {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Admin access required.");
        }
    }

    @Override
    public void destroy() {
    }
}
