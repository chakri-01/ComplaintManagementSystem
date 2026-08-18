<%@ page import="com.cms.dao.*,com.cms.model.*,java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    ComplaintDAO complaintDAO = new ComplaintDAO();
    List<Complaint> complaints = complaintDAO.findAll();
    List<Department> departments = new DepartmentDAO().findAll();
    List<Staff> staffList = new StaffDAO().findAll();
%>
<!doctype html>
<html>
<head>
    <title>Complaints | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
    <script src="../js/validation.js"></script>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Admin Panel</h5>
            <a href="dashboard.jsp">Dashboard</a><a href="users.jsp">Users</a><a class="active" href="complaints.jsp">Complaints</a><a href="departments.jsp">Departments</a><a href="reports.jsp">Reports</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <h3>Complaints</h3>
            <% if (request.getParameter("success") != null) { %><div class="alert alert-success"><%= request.getParameter("success") %></div><% } %>
            <div class="app-card p-3">
                <div class="table-responsive">
                    <table class="table align-middle">
                        <thead><tr><th>ID</th><th>Student</th><th>Title</th><th>Category</th><th>Status</th><th>Assign</th><th>Update</th><th>Delete</th></tr></thead>
                        <tbody>
                        <% for (Complaint c : complaints) { %>
                            <tr>
                                <td>#<%= c.getComplaintId() %></td>
                                <td><%= c.getUserName() %></td>
                                <td><%= c.getTitle() %><br><span class="text-muted small"><%= c.getDepartmentName() == null ? "No department" : c.getDepartmentName() %> | <%= c.getPriority() %></span></td>
                                <td><%= c.getCategory() %></td>
                                <td><span class="status-badge status-<%= c.getStatus().replace(" ", "") %>"><%= c.getStatus() %></span></td>
                                <td>
                                    <form action="../assignComplaint" method="post" class="d-flex gap-2">
                                        <input type="hidden" name="complaintId" value="<%= c.getComplaintId() %>">
                                        <select class="form-select form-select-sm" name="departmentId"><% for (Department d : departments) { %><option value="<%= d.getId() %>"><%= d.getDepartmentName() %></option><% } %></select>
                                        <select class="form-select form-select-sm" name="staffId"><% for (Staff s : staffList) { %><option value="<%= s.getId() %>"><%= s.getName() %></option><% } %></select>
                                        <button class="btn btn-sm btn-outline-primary">Assign</button>
                                    </form>
                                </td>
                                <td>
                                    <form action="../updateComplaint" method="post" class="d-flex gap-2">
                                        <input type="hidden" name="complaintId" value="<%= c.getComplaintId() %>">
                                        <input type="hidden" name="resolution" value="<%= c.getResolution() == null ? "" : c.getResolution() %>">
                                        <select class="form-select form-select-sm" name="status"><option>Pending</option><option>Assigned</option><option>In Progress</option><option>Resolved</option><option>Closed</option></select>
                                        <button class="btn btn-sm btn-outline-secondary">Save</button>
                                    </form>
                                </td>
                                <td><form action="../deleteComplaint" method="post" onsubmit="return confirmDelete('Delete this complaint?')"><input type="hidden" name="complaintId" value="<%= c.getComplaintId() %>"><button class="btn btn-sm btn-outline-danger">Delete</button></form></td>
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
