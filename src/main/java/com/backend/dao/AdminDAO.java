package com.backend.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.backend.model.Admin;
import com.backend.util.DBConnection;

public class AdminDAO {

    public boolean validateAdmin(Admin admin) {
        boolean isValid = false;
        try {
            Connection conn = DBConnection.getConnection();
            String sql = "SELECT * FROM admin WHERE email = ? AND password = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, admin.getEmail());
            ps.setString(2, admin.getPassword());

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                isValid = true;
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isValid;
    }
}
