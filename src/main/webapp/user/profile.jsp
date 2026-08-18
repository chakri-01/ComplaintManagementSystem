<%@ page import="com.cms.dao.UserDAO,com.cms.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = new UserDAO().findById((Integer) session.getAttribute("userId"));
%>
<!doctype html>
<html>
<head>
    <title>Profile | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Student Panel</h5>
            <a href="dashboard.jsp">Dashboard</a><a href="addComplaint.jsp">Raise Complaint</a><a href="myComplaints.jsp">My Complaints</a><a class="active" href="profile.jsp">Profile</a><a href="feedback.jsp">Feedback</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <h3>Profile</h3>
            <% if (request.getParameter("success") != null) { %><div class="alert alert-success"><%= request.getParameter("success") %></div><% } %>
            <% if (request.getParameter("error") != null) { %><div class="alert alert-danger"><%= request.getParameter("error") %></div><% } %>
            <div class="row g-3">
                <div class="col-lg-7">
                    <div class="app-card p-4">
                        <form action="../updateProfile" method="post">
                            <div class="row g-3">
                                <div class="col-md-6"><label class="form-label">Name</label><input class="form-control" name="name" value="<%= user.getName() %>" required></div>
                                <div class="col-md-6"><label class="form-label">Email</label><input class="form-control" value="<%= user.getEmail() %>" disabled></div>
                                <div class="col-md-6"><label class="form-label">Phone</label><input class="form-control" name="phone" value="<%= user.getPhone() %>" required></div>
                                <div class="col-md-6"><label class="form-label">Department</label><input class="form-control" name="department" value="<%= user.getDepartment() %>" required></div>
                                <div class="col-md-6"><label class="form-label">Year</label><input class="form-control" name="year" value="<%= user.getYear() %>" required></div>
                            </div>
                            <button class="btn btn-brand mt-4" type="submit">Save Profile</button>
                        </form>
                    </div>
                </div>
                <div class="col-lg-5">
                    <div class="app-card p-4">
                        <h5>Change Password</h5>
                        <form action="../changePassword" method="post">
                            <label class="form-label">Old Password</label><input class="form-control mb-3" type="password" name="oldPassword" required>
                            <label class="form-label">New Password</label><input class="form-control mb-3" type="password" name="newPassword" minlength="6" required>
                            <button class="btn btn-outline-secondary" type="submit">Change Password</button>
                        </form>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>
</body>
</html>
