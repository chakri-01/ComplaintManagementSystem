package com.cms.dao;

import com.cms.model.Staff;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class StaffDAO {
    public Staff findByEmail(String email) {
        String sql = "SELECT s.*, d.department_name FROM staff s LEFT JOIN departments d ON s.department_id = d.id WHERE s.email = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return map(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Staff> findAll() {
        List<Staff> staffList = new ArrayList<>();
        String sql = "SELECT s.*, d.department_name FROM staff s LEFT JOIN departments d ON s.department_id = d.id ORDER BY s.name";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                staffList.add(map(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return staffList;
    }

    public int count() {
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM staff")) {
            return rs.next() ? rs.getInt(1) : 0;
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    private Staff map(ResultSet rs) throws Exception {
        Staff staff = new Staff();
        staff.setId(rs.getInt("id"));
        staff.setName(rs.getString("name"));
        staff.setEmail(rs.getString("email"));
        staff.setPassword(rs.getString("password"));
        staff.setDepartmentId(rs.getInt("department_id"));
        staff.setDepartmentName(rs.getString("department_name"));
        return staff;
    }
}
