package com.cms.servlet;

import com.cms.dao.ComplaintDAO;
import com.cms.model.Complaint;
import java.io.File;
import java.io.IOException;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@MultipartConfig(maxFileSize = 1024 * 1024 * 5)
public class AddComplaintServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer userId = (Integer) request.getSession().getAttribute("userId");
        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String imageName = null;
        Part imagePart = request.getPart("image");
        if (imagePart != null && imagePart.getSize() > 0) {
            String submitted = new File(imagePart.getSubmittedFileName()).getName();
            String extension = submitted.contains(".") ? submitted.substring(submitted.lastIndexOf('.')) : "";
            imageName = UUID.randomUUID().toString() + extension;
            String uploadPath = getServletContext().getRealPath("/uploads");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            imagePart.write(new File(uploadDir, imageName).getAbsolutePath());
        }

        Complaint complaint = new Complaint();
        complaint.setUserId(userId);
        complaint.setDepartmentId(Integer.parseInt(request.getParameter("departmentId")));
        complaint.setTitle(request.getParameter("title"));
        complaint.setDescription(request.getParameter("description"));
        complaint.setCategory(request.getParameter("category"));
        complaint.setPriority(request.getParameter("priority"));
        complaint.setImage(imageName);

        if (new ComplaintDAO().create(complaint)) {
            response.sendRedirect("user/myComplaints.jsp?success=Complaint submitted");
        } else {
            response.sendRedirect("user/addComplaint.jsp?error=Could not submit complaint");
        }
    }
}
