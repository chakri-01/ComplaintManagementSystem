<%@ page import="com.cms.dao.ComplaintDAO,com.cms.model.Complaint,java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    ComplaintDAO complaintDAO = new ComplaintDAO();
    List<Complaint> complaints = complaintDAO.findByUser(userId);
    int pending = 0, resolved = 0, closed = 0;
    for (Complaint c : complaints) {
        if ("Pending".equals(c.getStatus())) pending++;
        if ("Resolved".equals(c.getStatus())) resolved++;
        if ("Closed".equals(c.getStatus())) closed++;
    }
%>
<!doctype html>
<html>
<head>
    <title>User Dashboard | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Student Panel</h5>
            <a class="active" href="dashboard.jsp">Dashboard</a>
            <a href="addComplaint.jsp">Raise Complaint</a>
            <a href="myComplaints.jsp">My Complaints</a>
            <a href="profile.jsp">Profile</a>
            <a href="feedback.jsp">Feedback</a>
            <a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <h2>Welcome, <%= session.getAttribute("displayName") %></h2>
            <div class="row g-3 mt-2">
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Total</span><div class="value"><%= complaints.size() %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Pending</span><div class="value"><%= pending %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Resolved</span><div class="value"><%= resolved %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Closed</span><div class="value"><%= closed %></div></div></div>
            </div>
            <div class="app-card p-3 mt-4">
                <h5>Recent Complaints</h5>
                <div class="table-responsive">
                    <table class="table align-middle">
                        <thead><tr><th>ID</th><th>Title</th><th>Department</th><th>Status</th><th>Date</th></tr></thead>
                        <tbody>
                        <% for (Complaint c : complaints) { %>
                            <tr>
                                <td>#<%= c.getComplaintId() %></td>
                                <td><%= c.getTitle() %></td>
                                <td><%= c.getDepartmentName() == null ? "-" : c.getDepartmentName() %></td>
                                <td><span class="status-badge status-<%= c.getStatus().replace(" ", "") %>"><%= c.getStatus() %></span></td>
                                <td><%= c.getCreatedDate() %></td>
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
