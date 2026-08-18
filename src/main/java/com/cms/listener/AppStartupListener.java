package com.cms.listener;

import com.cms.dao.DBConnection;
import com.cms.util.PasswordUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

public class AppStartupListener implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try (Connection con = DBConnection.getConnection()) {
            ensureDefaultAdmin(con);
            ensureDefaultDepartments(con);
            ensureDefaultStaff(con);
        } catch (Exception e) {
            sce.getServletContext().log("Startup seed skipped. Run database.sql first if tables are missing.", e);
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }

    private void ensureDefaultAdmin(Connection con) throws Exception {
        try (Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM admin")) {
            if (rs.next() && rs.getInt(1) > 0) {
                return;
            }
        }
        try (PreparedStatement ps = con.prepareStatement("INSERT INTO admin(username, password) VALUES (?, ?)")) {
            ps.setString(1, "admin");
            ps.setString(2, PasswordUtil.hashPassword("admin123"));
            ps.executeUpdate();
        }
    }

    private void ensureDefaultDepartments(Connection con) throws Exception {
        try (Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM departments")) {
            if (rs.next() && rs.getInt(1) > 0) {
                return;
            }
        }
        String[][] rows = {
            {"Electricity", "Power supply and wiring complaints"},
            {"Water Supply", "Water availability and plumbing"},
            {"Internet", "Wi-Fi, LAN, and connectivity"},
            {"Hostel", "Hostel room and facility issues"},
            {"Transport", "Bus and transport service"},
            {"Library", "Library resources and services"},
            {"Laboratory", "Lab equipment and access"},
            {"Classroom", "Classroom infrastructure"},
            {"Cafeteria", "Food and cafeteria facility"},
            {"Accounts", "Fees and account queries"},
            {"Examination", "Exam and result issues"},
            {"Others", "General complaints"}
        };
        try (PreparedStatement ps = con.prepareStatement("INSERT INTO departments(department_name, description) VALUES (?, ?)")) {
            for (String[] row : rows) {
                ps.setString(1, row[0]);
                ps.setString(2, row[1]);
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    private void ensureDefaultStaff(Connection con) throws Exception {
        try (Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM staff")) {
            if (rs.next() && rs.getInt(1) > 0) {
                return;
            }
        }
        String sql = "INSERT INTO staff(name, email, password, department_id) SELECT ?, ?, ?, id FROM departments WHERE department_name = ? LIMIT 1";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            seedStaff(ps, "Electricity Staff", "electricity@cms.local", "staff123", "Electricity");
            seedStaff(ps, "Internet Staff", "internet@cms.local", "staff123", "Internet");
            seedStaff(ps, "Hostel Staff", "hostel@cms.local", "staff123", "Hostel");
            ps.executeBatch();
        }
    }

    private void seedStaff(PreparedStatement ps, String name, String email, String password, String department) throws Exception {
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, PasswordUtil.hashPassword(password));
        ps.setString(4, department);
        ps.addBatch();
    }
}
