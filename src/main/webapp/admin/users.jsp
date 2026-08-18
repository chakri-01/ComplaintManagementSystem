<%@ page import="com.cms.dao.UserDAO,com.cms.model.User,java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<User> users = new UserDAO().findAll();
%>
<!doctype html>
<html>
<head>
    <title>Users | CMS</title>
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
            <a href="dashboard.jsp">Dashboard</a><a class="active" href="users.jsp">Users</a><a href="complaints.jsp">Complaints</a><a href="departments.jsp">Departments</a><a href="reports.jsp">Reports</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <h3>Registered Users</h3>
            <% if (request.getParameter("success") != null) { %><div class="alert alert-success"><%= request.getParameter("success") %></div><% } %>
            <div class="app-card p-3">
                <div class="table-responsive">
                    <table class="table align-middle">
                        <thead><tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Department</th><th>Year</th><th>Action</th></tr></thead>
                        <tbody>
                        <% for (User u : users) { %>
                            <tr>
                                <td><%= u.getId() %></td><td><%= u.getName() %></td><td><%= u.getEmail() %></td><td><%= u.getPhone() %></td><td><%= u.getDepartment() %></td><td><%= u.getYear() %></td>
                                <td><form action="../deleteUser" method="post" onsubmit="return confirmDelete('Delete this user?')"><input type="hidden" name="userId" value="<%= u.getId() %>"><button class="btn btn-sm btn-outline-danger">Delete</button></form></td>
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
