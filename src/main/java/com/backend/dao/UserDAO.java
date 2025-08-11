package com.backend.dao;

import com.backend.model.User;
import com.backend.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UserDAO {
    public boolean registerUser(User user) {
        boolean success = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO users (full_name, email, mobile_number, specialist_domain, college, location, password) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getFullName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getMobileNumber());
            ps.setString(4, user.getSpecialistDomain());
            ps.setString(5, user.getCollege());
            ps.setString(6, user.getLocation());

            // Hash the password before storing
            String hashedPwd = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
            ps.setString(7, hashedPwd);

            success = ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return success;
    }
}
