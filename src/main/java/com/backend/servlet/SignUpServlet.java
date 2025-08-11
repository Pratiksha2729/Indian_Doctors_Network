package com.backend.servlet;

import com.backend.util.DBConnection;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/signup")
public class SignUpServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ClassCastException, IOException {

        String fullName = request.getParameter("full_name");
        String email = request.getParameter("email");
        String mobileNumber = request.getParameter("mobile_number");
        String specialistDomain = request.getParameter("specialist_domain");
        String college = request.getParameter("college");
        String location = request.getParameter("location");
        String password = request.getParameter("password");

        // Hash the password using BCrypt
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

        try {
            Connection conn = DBConnection.getConnection();
            String sql = "INSERT INTO users (full_name, email, mobile_number, specialist_domain, college, location, password) VALUES (?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, fullName);
            stmt.setString(2, email);
            stmt.setString(3, mobileNumber);
            stmt.setString(4, specialistDomain);
            stmt.setString(5, college);
            stmt.setString(6, location);
            stmt.setString(7, hashedPassword);


            int rowsInserted = stmt.executeUpdate();
            if (rowsInserted > 0) {
                response.sendRedirect("signup_success.jsp");
            } else {
                response.sendRedirect("signup_error.jsp");
            }

            stmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("signup_error.jsp");
        }
    }
}
