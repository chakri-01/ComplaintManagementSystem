<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
    <title>Online Complaint Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg bg-white border-bottom">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">Complaint Management System</a>
        <div class="d-flex gap-2">
            <a class="btn btn-outline-secondary" href="about.jsp">About</a>
            <a class="btn btn-outline-secondary" href="contact.jsp">Contact</a>
            <a class="btn btn-brand" href="login.jsp">Login</a>
        </div>
    </div>
</nav>
<main class="hero">
    <div class="container">
        <h1>Online Complaint Management System</h1>
        <p class="mt-3">A JSP, Servlet, JDBC, and MySQL project for registering complaints, assigning departments, tracking progress, and collecting feedback.</p>
        <div class="d-flex flex-wrap gap-2 mt-4">
            <a href="register.jsp" class="btn btn-light btn-lg">Register as Student</a>
            <a href="login.jsp" class="btn btn-outline-light btn-lg">Open Login</a>
        </div>
    </div>
</main>
<section class="page-shell">
    <div class="row g-3">
        <div class="col-md-4"><div class="app-card p-4 h-100"><h5>Student Portal</h5><p class="text-muted mb-0">Raise complaints, upload proof, track status, and submit feedback.</p></div></div>
        <div class="col-md-4"><div class="app-card p-4 h-100"><h5>Admin Console</h5><p class="text-muted mb-0">Manage users, departments, complaints, assignments, and reports.</p></div></div>
        <div class="col-md-4"><div class="app-card p-4 h-100"><h5>Staff Workspace</h5><p class="text-muted mb-0">View assigned complaints and update resolution progress.</p></div></div>
    </div>
</section>
</body>
</html>
