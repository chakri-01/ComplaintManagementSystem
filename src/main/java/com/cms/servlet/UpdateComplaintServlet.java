package com.cms.servlet;

import com.cms.dao.ComplaintDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class UpdateComplaintServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int complaintId = Integer.parseInt(request.getParameter("complaintId"));
        String status = request.getParameter("status");
        String resolution = request.getParameter("resolution");
        new ComplaintDAO().updateStatus(complaintId, status, resolution);
        String role = (String) request.getSession().getAttribute("role");
        if ("staff".equals(role)) {
            response.sendRedirect("staff/assigned.jsp?success=Status updated");
        } else {
            response.sendRedirect("admin/complaints.jsp?success=Status updated");
        }
    }
}
