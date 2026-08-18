package com.cms.servlet;

import com.cms.dao.AdminDAO;
import com.cms.dao.StaffDAO;
import com.cms.dao.UserDAO;
import com.cms.model.Admin;
import com.cms.model.Staff;
import com.cms.model.User;
import com.cms.util.PasswordUtil;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String role = request.getParameter("role");
        String identifier = request.getParameter("identifier");
        String password = request.getParameter("password");
        HttpSession session = request.getSession();

        if ("admin".equals(role)) {
            Admin admin = new AdminDAO().findByUsername(identifier);
            if (admin != null && PasswordUtil.verifyPassword(password, admin.getPassword())) {
                session.setAttribute("role", "admin");
                session.setAttribute("adminId", admin.getId());
                session.setAttribute("displayName", admin.getUsername());
                response.sendRedirect("admin/dashboard.jsp");
                return;
            }
        } else if ("staff".equals(role)) {
            Staff staff = new StaffDAO().findByEmail(identifier);
            if (staff != null && PasswordUtil.verifyPassword(password, staff.getPassword())) {
                session.setAttribute("role", "staff");
                session.setAttribute("staffId", staff.getId());
                session.setAttribute("displayName", staff.getName());
                response.sendRedirect("staff/dashboard.jsp");
                return;
            }
        } else {
            User user = new UserDAO().findByEmail(identifier);
            if (user != null && PasswordUtil.verifyPassword(password, user.getPassword())) {
                session.setAttribute("role", "user");
                session.setAttribute("userId", user.getId());
                session.setAttribute("displayName", user.getName());
                response.sendRedirect("user/dashboard.jsp");
                return;
            }
        }
        response.sendRedirect("login.jsp?error=Invalid credentials");
    }
}
