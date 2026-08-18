package com.cms.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class FeedbackDAO {
    public boolean add(int userId, int complaintId, int rating, String comments) {
        String sql = "INSERT INTO feedback(user_id, complaint_id, rating, comments) VALUES (?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, complaintId);
            ps.setInt(3, rating);
            ps.setString(4, comments);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
