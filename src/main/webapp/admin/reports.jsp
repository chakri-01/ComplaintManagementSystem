<%@ page import="com.cms.dao.ComplaintDAO,java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    ComplaintDAO complaintDAO = new ComplaintDAO();
    Map<String, Integer> byDepartment = complaintDAO.countByDepartment();
    StringBuilder labels = new StringBuilder();
    StringBuilder data = new StringBuilder();
    for (Map.Entry<String, Integer> entry : byDepartment.entrySet()) {
        if (labels.length() > 0) { labels.append(","); data.append(","); }
        labels.append("'").append(entry.getKey().replace("'", "\\'")).append("'");
        data.append(entry.getValue());
    }
%>
<!doctype html>
<html>
<head>
    <title>Reports | CMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <aside class="col-md-3 col-lg-2 sidebar p-3">
            <h5 class="text-white mb-3">Admin Panel</h5>
            <a href="dashboard.jsp">Dashboard</a><a href="users.jsp">Users</a><a href="complaints.jsp">Complaints</a><a href="departments.jsp">Departments</a><a class="active" href="reports.jsp">Reports</a><a href="../logout">Logout</a>
        </aside>
        <main class="col-md-9 col-lg-10 p-4">
            <h3>Reports</h3>
            <div class="row g-3">
                <div class="col-lg-6"><div class="app-card p-4"><h5>Status-wise Complaints</h5><canvas id="statusChart"></canvas></div></div>
                <div class="col-lg-6"><div class="app-card p-4"><h5>Department-wise Complaints</h5><canvas id="departmentChart"></canvas></div></div>
            </div>
        </main>
    </div>
</div>
<script>
new Chart(document.getElementById('statusChart'), {
    type: 'pie',
    data: {
        labels: ['Pending', 'Assigned', 'In Progress', 'Resolved', 'Closed'],
        datasets: [{ data: [<%= complaintDAO.countByStatus("Pending") %>, <%= complaintDAO.countByStatus("Assigned") %>, <%= complaintDAO.countByStatus("In Progress") %>, <%= complaintDAO.countByStatus("Resolved") %>, <%= complaintDAO.countByStatus("Closed") %>], backgroundColor: ['#f59e0b','#3b82f6','#06b6d4','#22c55e','#64748b'] }]
    }
});
new Chart(document.getElementById('departmentChart'), {
    type: 'bar',
    data: {
        labels: [<%= labels %>],
        datasets: [{ label: 'Complaints', data: [<%= data %>], backgroundColor: '#0f766e' }]
    },
    options: { scales: { y: { beginAtZero: true, ticks: { precision: 0 } } } }
});
</script>
</body>
</html>
