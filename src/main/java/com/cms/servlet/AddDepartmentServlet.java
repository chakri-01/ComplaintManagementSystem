package com.cms.servlet;

import com.cms.dao.DepartmentDAO;
import com.cms.model.Department;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddDepartmentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Department department = new Department();
        department.setDepartmentName(request.getParameter("departmentName"));
        department.setDescription(request.getParameter("description"));
        new DepartmentDAO().add(department);
        response.sendRedirect("admin/departments.jsp?success=Department added");
    }
}
