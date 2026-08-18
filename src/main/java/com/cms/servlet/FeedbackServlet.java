package com.cms.servlet;

import com.cms.dao.FeedbackDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class FeedbackServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer userId = (Integer) request.getSession().getAttribute("userId");
        int complaintId = Integer.parseInt(request.getParameter("complaintId"));
        int rating = Integer.parseInt(request.getParameter("rating"));
        String comments = request.getParameter("comments");
        new FeedbackDAO().add(userId, complaintId, rating, comments);
        response.sendRedirect("user/feedback.jsp?success=Feedback submitted");
    }
}
