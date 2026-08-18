<%@ page import="com.cms.dao.DepartmentDAO,com.cms.model.Department,java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<Department> departments = new DepartmentDAO().findAll();
    String[] categories = {"Electricity","Water Supply","Internet","Hostel","Transport","Library","Laboratory","Classroom","Cafeteria","Accounts","Examination","Others"};
%>
<!doctype html>
<html>
<head>
    <title>Raise Complaint | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Student Panel</h5>
            <a href="dashboard.jsp">Dashboard</a><a class="active" href="addComplaint.jsp">Raise Complaint</a><a href="myComplaints.jsp">My Complaints</a><a href="profile.jsp">Profile</a><a href="feedback.jsp">Feedback</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <div class="app-card p-4">
                <h3>Raise Complaint</h3>
                <% if (request.getParameter("error") != null) { %><div class="alert alert-danger"><%= request.getParameter("error") %></div><% } %>
                <form action="../addComplaint" method="post" enctype="multipart/form-data">
                    <div class="row g-3">
                        <div class="col-md-8"><label class="form-label">Title</label><input class="form-control" name="title" required></div>
                        <div class="col-md-4"><label class="form-label">Priority</label><select class="form-select" name="priority"><option>Low</option><option selected>Medium</option><option>High</option><option>Urgent</option></select></div>
                        <div class="col-md-6"><label class="form-label">Category</label><select class="form-select" name="category" required><% for (String category : categories) { %><option><%= category %></option><% } %></select></div>
                        <div class="col-md-6"><label class="form-label">Department</label><select class="form-select" name="departmentId" required><% for (Department d : departments) { %><option value="<%= d.getId() %>"><%= d.getDepartmentName() %></option><% } %></select></div>
                        <div class="col-12"><label class="form-label">Description</label><textarea class="form-control" name="description" required></textarea></div>
                        <div class="col-md-6"><label class="form-label">Upload Image</label><input class="form-control" type="file" name="image" accept="image/*"></div>
                    </div>
                    <button class="btn btn-brand mt-4" type="submit">Submit Complaint</button>
                </form>
            </div>
        </main>
    </div>
</div>
</body>
</html>
