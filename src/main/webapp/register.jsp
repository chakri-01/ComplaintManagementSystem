<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
    <title>Register | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <script src="js/validation.js"></script>
</head>
<body>
<div class="page-shell">
    <div class="row justify-content-center">
        <div class="col-lg-7">
            <div class="app-card p-4">
                <h3 class="mb-3">Student Registration</h3>
                <% if (request.getParameter("error") != null) { %><div class="alert alert-danger"><%= request.getParameter("error") %></div><% } %>
                <form action="register" method="post" onsubmit="return validatePasswordMatch()">
                    <div class="row g-3">
                        <div class="col-md-6"><label class="form-label">Full Name</label><input class="form-control" name="name" required></div>
                        <div class="col-md-6"><label class="form-label">Email</label><input class="form-control" type="email" name="email" required></div>
                        <div class="col-md-6"><label class="form-label">Phone</label><input class="form-control" name="phone" pattern="[0-9]{10}" required></div>
                        <div class="col-md-6"><label class="form-label">Department</label><input class="form-control" name="department" required></div>
                        <div class="col-md-6"><label class="form-label">Year</label><select class="form-select" name="year" required><option>1st Year</option><option>2nd Year</option><option>3rd Year</option><option>4th Year</option></select></div>
                        <div class="col-md-6"><label class="form-label">Password</label><input class="form-control" type="password" name="password" required minlength="6"></div>
                        <div class="col-md-6"><label class="form-label">Confirm Password</label><input class="form-control" type="password" name="confirmPassword" required minlength="6"></div>
                    </div>
                    <button class="btn btn-brand mt-4" type="submit">Register</button>
                    <a class="btn btn-link mt-4" href="login.jsp">Already registered?</a>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>
