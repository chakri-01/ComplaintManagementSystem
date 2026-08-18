<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
    <title>Forgot Password | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>
<body>
<div class="page-shell">
    <div class="row justify-content-center">
        <div class="col-lg-5">
            <div class="app-card p-4">
                <h3 class="mb-3">Reset Password</h3>
                <% if (request.getParameter("error") != null) { %><div class="alert alert-danger"><%= request.getParameter("error") %></div><% } %>
                <form action="forgotPassword" method="post">
                    <label class="form-label">Registered Email</label>
                    <input class="form-control mb-3" type="email" name="email" required>
                    <label class="form-label">Registered Phone</label>
                    <input class="form-control mb-3" name="phone" pattern="[0-9]{10}" required>
                    <label class="form-label">New Password</label>
                    <input class="form-control mb-3" type="password" name="newPassword" minlength="6" required>
                    <button class="btn btn-brand w-100" type="submit">Reset Password</button>
                </form>
                <a class="d-inline-block mt-3" href="login.jsp">Back to login</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
