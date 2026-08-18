<%@ page import="com.cms.dao.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    ComplaintDAO complaintDAO = new ComplaintDAO();
    UserDAO userDAO = new UserDAO();
    DepartmentDAO departmentDAO = new DepartmentDAO();
    StaffDAO staffDAO = new StaffDAO();
%>
<!doctype html>
<html>
<head>
    <title>Admin Dashboard | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Admin Panel</h5>
            <a class="active" href="dashboard.jsp">Dashboard</a><a href="users.jsp">Users</a><a href="complaints.jsp">Complaints</a><a href="departments.jsp">Departments</a><a href="reports.jsp">Reports</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <h2>Admin Dashboard</h2>
            <div class="row g-3 mt-2">
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Total Complaints</span><div class="value"><%= complaintDAO.count() %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Pending</span><div class="value"><%= complaintDAO.countByStatus("Pending") %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">In Progress</span><div class="value"><%= complaintDAO.countByStatus("In Progress") %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Resolved</span><div class="value"><%= complaintDAO.countByStatus("Resolved") %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Closed</span><div class="value"><%= complaintDAO.countByStatus("Closed") %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Users</span><div class="value"><%= userDAO.count() %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Departments</span><div class="value"><%= departmentDAO.count() %></div></div></div>
                <div class="col-md-3"><div class="app-card metric p-3"><span class="text-muted">Staff</span><div class="value"><%= staffDAO.count() %></div></div></div>
            </div>
            <div class="app-card p-4 mt-4">
                <h5>Complaint Flow</h5>
                <p class="text-muted mb-0">Student raises complaint → Admin assigns department and staff → Staff updates progress → Student tracks status → Complaint is resolved or closed → Student submits feedback.</p>
            </div>
        </main>
    </div>
</div>
</body>
</html>
