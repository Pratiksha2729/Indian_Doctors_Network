package com.backend.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/indian_doctors_network";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Root@001";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // --- ADD THESE LINES FOR DEBUGGING ---
        System.out.println("DEBUG: Received Email from form: '" + email + "'");
        System.out.println("DEBUG: Received Password from form: '" + password + "'");
        // --- END DEBUGGING LINES ---

        boolean isValid = false;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            String sql = "SELECT * FROM admin WHERE email = ? AND password = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                isValid = true;
                HttpSession session = request.getSession();
                session.setAttribute("adminEmail", email);
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            // Optionally, log the error and redirect to a generic error page
            // response.sendRedirect("error.jsp");
        }

        if (isValid) {
            response.sendRedirect("adminDashboard.jsp");
        } else {
            response.sendRedirect("adminLoginFailed.jsp");
        }
    }
}