package com.cms.servlet;

import com.cms.dao.UserDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class DeleteUserServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        new UserDAO().delete(Integer.parseInt(request.getParameter("userId")));
        response.sendRedirect("admin/users.jsp?success=User deleted");
    }
}
