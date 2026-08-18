package com.cms.servlet;

import com.cms.dao.UserDAO;
import com.cms.model.User;
import com.cms.util.PasswordUtil;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ChangePasswordServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer userId = (Integer) request.getSession().getAttribute("userId");
        UserDAO dao = new UserDAO();
        User user = dao.findById(userId);
        if (user == null || !PasswordUtil.verifyPassword(request.getParameter("oldPassword"), user.getPassword())) {
            response.sendRedirect("user/profile.jsp?error=Old password is incorrect");
            return;
        }
        dao.updatePassword(userId, PasswordUtil.hashPassword(request.getParameter("newPassword")));
        response.sendRedirect("user/profile.jsp?success=Password changed");
    }
}
