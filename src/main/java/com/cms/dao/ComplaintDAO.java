package com.cms.dao;

import com.cms.model.Complaint;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class ComplaintDAO {
    private static final String SELECT_BASE =
        "SELECT c.*, u.name AS user_name, d.department_name, s.name AS staff_name " +
        "FROM complaints c " +
        "JOIN users u ON c.user_id = u.id " +
        "LEFT JOIN departments d ON c.department_id = d.id " +
        "LEFT JOIN staff s ON c.assigned_staff = s.id ";

    public boolean create(Complaint complaint) {
        String sql = "INSERT INTO complaints(user_id, department_id, title, description, category, priority, status, image) VALUES (?, ?, ?, ?, ?, ?, 'Pending', ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, complaint.getUserId());
            ps.setInt(2, complaint.getDepartmentId());
            ps.setString(3, complaint.getTitle());
            ps.setString(4, complaint.getDescription());
            ps.setString(5, complaint.getCategory());
            ps.setString(6, complaint.getPriority());
            ps.setString(7, complaint.getImage());
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Complaint> findByUser(int userId) {
        return query(SELECT_BASE + "WHERE c.user_id = ? ORDER BY c.created_date DESC", userId);
    }

    public List<Complaint> findByStaff(int staffId) {
        return query(SELECT_BASE + "WHERE c.assigned_staff = ? ORDER BY c.updated_date DESC", staffId);
    }

    public List<Complaint> findAll() {
        List<Complaint> complaints = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(SELECT_BASE + "ORDER BY c.created_date DESC")) {
            while (rs.next()) {
                complaints.add(map(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return complaints;
    }

    public boolean assign(int complaintId, int departmentId, int staffId) {
        String sql = "UPDATE complaints SET department_id = ?, assigned_staff = ?, status = 'Assigned', updated_date = CURRENT_TIMESTAMP WHERE complaint_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, departmentId);
            ps.setInt(2, staffId);
            ps.setInt(3, complaintId);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateStatus(int complaintId, String status, String resolution) {
        String sql = "UPDATE complaints SET status = ?, resolution = ?, updated_date = CURRENT_TIMESTAMP WHERE complaint_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setString(2, resolution);
            ps.setInt(3, complaintId);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int complaintId) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM complaints WHERE complaint_id = ?")) {
            ps.setInt(1, complaintId);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public int count() {
        return countWhere(null);
    }

    public int countByStatus(String status) {
        return countWhere(status);
    }

    public Map<String, Integer> countByDepartment() {
        Map<String, Integer> values = new LinkedHashMap<>();
        String sql = "SELECT COALESCE(d.department_name, 'Unassigned') AS label, COUNT(*) AS total FROM complaints c LEFT JOIN departments d ON c.department_id = d.id GROUP BY label ORDER BY total DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                values.put(rs.getString("label"), rs.getInt("total"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return values;
    }

    private int countWhere(String status) {
        String sql = status == null ? "SELECT COUNT(*) FROM complaints" : "SELECT COUNT(*) FROM complaints WHERE status = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            if (status != null) {
                ps.setString(1, status);
            }
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    private List<Complaint> query(String sql, int id) {
        List<Complaint> complaints = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    complaints.add(map(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return complaints;
    }

    private Complaint map(ResultSet rs) throws Exception {
        Complaint complaint = new Complaint();
        complaint.setComplaintId(rs.getInt("complaint_id"));
        complaint.setUserId(rs.getInt("user_id"));
        complaint.setDepartmentId(rs.getInt("department_id"));
        complaint.setUserName(rs.getString("user_name"));
        complaint.setDepartmentName(rs.getString("department_name"));
        complaint.setStaffName(rs.getString("staff_name"));
        complaint.setTitle(rs.getString("title"));
        complaint.setDescription(rs.getString("description"));
        complaint.setCategory(rs.getString("category"));
        complaint.setPriority(rs.getString("priority"));
        complaint.setStatus(rs.getString("status"));
        int staffId = rs.getInt("assigned_staff");
        complaint.setAssignedStaff(rs.wasNull() ? null : staffId);
        complaint.setImage(rs.getString("image"));
        complaint.setCreatedDate(rs.getTimestamp("created_date"));
        complaint.setUpdatedDate(rs.getTimestamp("updated_date"));
        complaint.setResolution(rs.getString("resolution"));
        return complaint;
    }
}
