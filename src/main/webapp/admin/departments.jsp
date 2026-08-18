<%@ page import="com.cms.dao.DepartmentDAO,com.cms.model.Department,java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<Department> departments = new DepartmentDAO().findAll();
%>
<!doctype html>
<html>
<head>
    <title>Departments | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Admin Panel</h5>
            <a href="dashboard.jsp">Dashboard</a><a href="users.jsp">Users</a><a href="complaints.jsp">Complaints</a><a class="active" href="departments.jsp">Departments</a><a href="reports.jsp">Reports</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <div class="row g-3">
                <div class="col-lg-5">
                    <div class="app-card p-4">
                        <h3>Add Department</h3>
                        <% if (request.getParameter("success") != null) { %><div class="alert alert-success"><%= request.getParameter("success") %></div><% } %>
                        <form action="../addDepartment" method="post">
                            <label class="form-label">Department Name</label><input class="form-control mb-3" name="departmentName" required>
                            <label class="form-label">Description</label><textarea class="form-control" name="description"></textarea>
                            <button class="btn btn-brand mt-3">Add Department</button>
                        </form>
                    </div>
                </div>
                <div class="col-lg-7">
                    <div class="app-card p-4">
                        <h3>Departments</h3>
                        <table class="table"><thead><tr><th>ID</th><th>Name</th><th>Description</th></tr></thead><tbody>
                        <% for (Department d : departments) { %><tr><td><%= d.getId() %></td><td><%= d.getDepartmentName() %></td><td><%= d.getDescription() %></td></tr><% } %>
                        </tbody></table>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>
</body>
</html>
