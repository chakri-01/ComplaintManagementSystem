package com.cms.servlet;

import com.cms.dao.UserDAO;
import com.cms.model.User;
import com.cms.util.PasswordUtil;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        UserDAO dao = new UserDAO();
        if (dao.findByEmail(email) != null) {
            response.sendRedirect("register.jsp?error=Email already registered");
            return;
        }

        User user = new User();
        user.setName(request.getParameter("name"));
        user.setEmail(email);
        user.setPhone(request.getParameter("phone"));
        user.setPassword(PasswordUtil.hashPassword(request.getParameter("password")));
        user.setDepartment(request.getParameter("department"));
        user.setYear(request.getParameter("year"));

        if (dao.register(user)) {
            response.sendRedirect("login.jsp?success=Registration successful");
        } else {
            response.sendRedirect("register.jsp?error=Registration failed");
        }
    }
}
