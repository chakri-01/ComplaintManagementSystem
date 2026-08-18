package com.cms.servlet;

import com.cms.dao.UserDAO;
import com.cms.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ProfileServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer userId = (Integer) request.getSession().getAttribute("userId");
        User user = new User();
        user.setId(userId);
        user.setName(request.getParameter("name"));
        user.setPhone(request.getParameter("phone"));
        user.setDepartment(request.getParameter("department"));
        user.setYear(request.getParameter("year"));
        new UserDAO().updateProfile(user);
        request.getSession().setAttribute("displayName", user.getName());
        response.sendRedirect("user/profile.jsp?success=Profile updated");
    }
}
