package com.cms.filter;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AuthFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        String role = session == null ? null : (String) session.getAttribute("role");
        String path = req.getRequestURI().substring(req.getContextPath().length());

        if (requires(path, "admin") && !"admin".equals(role)) {
            res.sendRedirect(req.getContextPath() + "/login.jsp?error=Please login as admin");
            return;
        }
        if (requires(path, "staff") && !"staff".equals(role)) {
            res.sendRedirect(req.getContextPath() + "/login.jsp?error=Please login as staff");
            return;
        }
        if (requires(path, "user") && !"user".equals(role)) {
            res.sendRedirect(req.getContextPath() + "/login.jsp?error=Please login first");
            return;
        }
        if ("/updateComplaint".equals(path) && !("admin".equals(role) || "staff".equals(role))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp?error=Please login first");
            return;
        }
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }

    private boolean requires(String path, String role) {
        if ("admin".equals(role)) {
            return path.startsWith("/admin/")
                || "/assignComplaint".equals(path)
                || "/deleteComplaint".equals(path)
                || "/deleteUser".equals(path)
                || "/addDepartment".equals(path);
        }
        if ("staff".equals(role)) {
            return path.startsWith("/staff/");
        }
        if ("user".equals(role)) {
            return path.startsWith("/user/")
                || "/addComplaint".equals(path)
                || "/updateProfile".equals(path)
                || "/changePassword".equals(path)
                || "/feedback".equals(path);
        }
        return false;
    }
}
