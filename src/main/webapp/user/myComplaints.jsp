<%@ page import="com.cms.dao.ComplaintDAO,com.cms.model.Complaint,java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    List<Complaint> complaints = new ComplaintDAO().findByUser(userId);
%>
<!doctype html>
<html>
<head>
    <title>My Complaints | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Student Panel</h5>
            <a href="dashboard.jsp">Dashboard</a><a href="addComplaint.jsp">Raise Complaint</a><a class="active" href="myComplaints.jsp">My Complaints</a><a href="profile.jsp">Profile</a><a href="feedback.jsp">Feedback</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <h3>My Complaints</h3>
            <% if (request.getParameter("success") != null) { %><div class="alert alert-success"><%= request.getParameter("success") %></div><% } %>
            <div class="app-card p-3">
                <div class="table-responsive">
                    <table class="table align-middle">
                        <thead><tr><th>ID</th><th>Title</th><th>Category</th><th>Priority</th><th>Staff</th><th>Status</th><th>Resolution</th><th>Image</th></tr></thead>
                        <tbody>
                        <% for (Complaint c : complaints) { %>
                            <tr>
                                <td>#<%= c.getComplaintId() %></td>
                                <td><%= c.getTitle() %><br><span class="text-muted small"><%= c.getDescription() %></span></td>
                                <td><%= c.getCategory() %></td>
                                <td><%= c.getPriority() %></td>
                                <td><%= c.getStaffName() == null ? "Not assigned" : c.getStaffName() %></td>
                                <td><span class="status-badge status-<%= c.getStatus().replace(" ", "") %>"><%= c.getStatus() %></span></td>
                                <td><%= c.getResolution() == null ? "-" : c.getResolution() %></td>
                                <td><% if (c.getImage() != null) { %><a href="../uploads/<%= c.getImage() %>" target="_blank">View</a><% } else { %>-<% } %></td>
                            </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>
</div>
</body>
</html>
