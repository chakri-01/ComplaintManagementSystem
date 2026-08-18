package com.cms.servlet;

import com.cms.dao.UserDAO;
import com.cms.model.User;
import com.cms.util.PasswordUtil;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ForgotPasswordServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String newPassword = request.getParameter("newPassword");
        UserDAO dao = new UserDAO();
        User user = dao.findByEmail(email);
        if (user == null || !phone.equals(user.getPhone())) {
            response.sendRedirect("forgotPassword.jsp?error=Email and phone number do not match");
            return;
        }
        dao.updatePassword(user.getId(), PasswordUtil.hashPassword(newPassword));
        response.sendRedirect("login.jsp?success=Password reset successful");
    }
}
