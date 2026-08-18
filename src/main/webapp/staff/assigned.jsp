<%@ page import="com.cms.dao.ComplaintDAO,com.cms.model.Complaint,java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Integer staffId = (Integer) session.getAttribute("staffId");
    List<Complaint> complaints = new ComplaintDAO().findByStaff(staffId);
%>
<!doctype html>
<html>
<head>
    <title>Assigned Complaints | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Staff Panel</h5>
            <a href="dashboard.jsp">Dashboard</a><a class="active" href="assigned.jsp">Assigned Complaints</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <h3>Assigned Complaints</h3>
            <% if (request.getParameter("success") != null) { %><div class="alert alert-success"><%= request.getParameter("success") %></div><% } %>
            <div class="app-card p-3">
                <div class="table-responsive">
                    <table class="table align-middle">
                        <thead><tr><th>ID</th><th>Student</th><th>Complaint</th><th>Status</th><th>Resolution Update</th></tr></thead>
                        <tbody>
                        <% for (Complaint c : complaints) { %>
                            <tr>
                                <td>#<%= c.getComplaintId() %></td>
                                <td><%= c.getUserName() %></td>
                                <td><strong><%= c.getTitle() %></strong><br><span class="text-muted small"><%= c.getDescription() %></span></td>
                                <td><span class="status-badge status-<%= c.getStatus().replace(" ", "") %>"><%= c.getStatus() %></span></td>
                                <td>
                                    <form action="../updateComplaint" method="post">
                                        <input type="hidden" name="complaintId" value="<%= c.getComplaintId() %>">
                                        <div class="row g-2">
                                            <div class="col-md-4"><select class="form-select form-select-sm" name="status"><option>In Progress</option><option>Resolved</option><option>Closed</option></select></div>
                                            <div class="col-md-6"><input class="form-control form-control-sm" name="resolution" placeholder="Progress or resolution note" value="<%= c.getResolution() == null ? "" : c.getResolution() %>"></div>
                                            <div class="col-md-2"><button class="btn btn-sm btn-brand w-100">Update</button></div>
                                        </div>
                                    </form>
                                </td>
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
