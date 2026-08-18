<%@ page import="com.cms.dao.ComplaintDAO,com.cms.model.Complaint,java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    List<Complaint> complaints = new ComplaintDAO().findByUser(userId);
%>
<!doctype html>
<html>
<head>
    <title>Feedback | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Student Panel</h5>
            <a href="dashboard.jsp">Dashboard</a><a href="addComplaint.jsp">Raise Complaint</a><a href="myComplaints.jsp">My Complaints</a><a href="profile.jsp">Profile</a><a class="active" href="feedback.jsp">Feedback</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <div class="app-card p-4">
                <h3>Feedback</h3>
                <% if (request.getParameter("success") != null) { %><div class="alert alert-success"><%= request.getParameter("success") %></div><% } %>
                <form action="../feedback" method="post">
                    <label class="form-label">Complaint</label>
                    <select class="form-select mb-3" name="complaintId" required>
                        <% for (Complaint c : complaints) { if ("Resolved".equals(c.getStatus()) || "Closed".equals(c.getStatus())) { %>
                            <option value="<%= c.getComplaintId() %>">#<%= c.getComplaintId() %> - <%= c.getTitle() %></option>
                        <% }} %>
                    </select>
                    <label class="form-label">Rating</label>
                    <select class="form-select mb-3" name="rating"><option>5</option><option>4</option><option>3</option><option>2</option><option>1</option></select>
                    <label class="form-label">Comments</label>
                    <textarea class="form-control" name="comments" required></textarea>
                    <button class="btn btn-brand mt-3" type="submit">Submit Feedback</button>
                </form>
            </div>
        </main>
    </div>
</div>
</body>
</html>
