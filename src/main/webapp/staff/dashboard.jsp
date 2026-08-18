<%@ page import="com.cms.dao.ComplaintDAO,com.cms.model.Complaint,java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Integer staffId = (Integer) session.getAttribute("staffId");
    List<Complaint> complaints = new ComplaintDAO().findByStaff(staffId);
    int progress = 0, resolved = 0;
    for (Complaint c : complaints) {
        if ("In Progress".equals(c.getStatus())) progress++;
        if ("Resolved".equals(c.getStatus())) resolved++;
    }
%>
<!doctype html>
<html>
<head>
    <title>Staff Dashboard | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Staff Panel</h5>
            <a class="active" href="dashboard.jsp">Dashboard</a><a href="assigned.jsp">Assigned Complaints</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <h2>Welcome, <%= session.getAttribute("displayName") %></h2>
            <div class="row g-3 mt-2">
                <div class="col-md-4"><div class="app-card metric p-3"><span class="text-muted">Assigned</span><div class="value"><%= complaints.size() %></div></div></div>
                <div class="col-md-4"><div class="app-card metric p-3"><span class="text-muted">In Progress</span><div class="value"><%= progress %></div></div></div>
                <div class="col-md-4"><div class="app-card metric p-3"><span class="text-muted">Resolved</span><div class="value"><%= resolved %></div></div></div>
            </div>
            <a href="assigned.jsp" class="btn btn-brand mt-4">View Assigned Complaints</a>
        </main>
    </div>
</div>
</body>
</html>
