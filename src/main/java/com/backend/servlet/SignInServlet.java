package com.backend.servlet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import com.backend.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/SignIn")
public class SignInServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        request.setCharacterEncoding("UTF-8");
        
        String email = request.getParameter("email").trim().toLowerCase();

        String password = request.getParameter("password");

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement stmt = conn.prepareStatement("SELECT password FROM users WHERE email = ?");
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String hashedPassword = rs.getString("password");

                if (BCrypt.checkpw(password, hashedPassword)) {
                    // Set session or cookies as needed
                    HttpSession session = request.getSession();
                    session.setAttribute("userEmail", email);
                    System.out.println("in home");
                    response.sendRedirect("doctor_dashboard.jsp");
                } else {
                	System.out.println("error1");
                    response.sendRedirect("signin_error.jsp?error=invalid");
                }
            } else {
            	System.out.println("error2");

                response.sendRedirect("signin_error.jsp?error=invalid");
            }
        } catch (Exception e) {
            e.printStackTrace();
        	System.out.println("error3");

            response.sendRedirect("signin_error.jsp?error=invalid");
        }
    }
}
