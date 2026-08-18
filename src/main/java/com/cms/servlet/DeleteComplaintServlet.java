package com.cms.servlet;

import com.cms.dao.ComplaintDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class DeleteComplaintServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        new ComplaintDAO().delete(Integer.parseInt(request.getParameter("complaintId")));
        response.sendRedirect("admin/complaints.jsp?success=Complaint deleted");
    }
}
