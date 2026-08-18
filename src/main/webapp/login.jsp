<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
    <title>Login | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>
<body>
<div class="page-shell">
    <div class="row justify-content-center">
        <div class="col-lg-5">
            <div class="app-card p-4">
                <h3 class="mb-3">Login</h3>
                <% if (request.getParameter("error") != null) { %><div class="alert alert-danger"><%= request.getParameter("error") %></div><% } %>
                <% if (request.getParameter("success") != null) { %><div class="alert alert-success"><%= request.getParameter("success") %></div><% } %>
                <form action="login" method="post">
                    <div class="mb-3">
                        <label class="form-label">Role</label>
                        <select class="form-select" name="role" required>
                            <option value="user">Student/User</option>
                            <option value="admin">Admin</option>
                            <option value="staff">Staff</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email or Admin Username</label>
                        <input class="form-control" name="identifier" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input class="form-control" type="password" name="password" required>
                    </div>
                    <button class="btn btn-brand w-100" type="submit">Login</button>
                </form>
                <div class="d-flex justify-content-between mt-3">
                    <a href="register.jsp">Create account</a>
                    <a href="forgotPassword.jsp">Forgot password?</a>
                </div>
                <p class="text-muted small mt-3 mb-0">Default admin: admin / admin123. Default staff password: staff123.</p>
            </div>
        </div>
    </div>
</div>
</body>
</html>
