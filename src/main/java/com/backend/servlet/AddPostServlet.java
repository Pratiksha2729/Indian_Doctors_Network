package com.backend.servlet;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import com.backend.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/AddPostServlet")
@MultipartConfig
public class AddPostServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get the title and content from the form
        String title = request.getParameter("title");
        String content = request.getParameter("content");

        // Get the logged-in user ID from the session
        Integer userId = (Integer) request.getSession().getAttribute("userId");
        if (userId == null) {
            response.sendRedirect("SignIn.jsp"); // Redirect to SignIn if not logged in
            return;
        }

        // Handle file upload (optional)
        Part filePart = request.getPart("media");
        String mediaPath = null;
        if (filePart != null && filePart.getSize() > 0) {
            mediaPath = processFile(filePart);
        }

        // DB connection and post insertion logic
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = DBConnection.getConnection();
            String sql = "INSERT INTO posts (user_id, title, content, media_path, created_at) VALUES (?, ?, ?, ?, NOW())";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);  // Set the user_id from session
            pstmt.setString(2, title);
            pstmt.setString(3, content);
            pstmt.setString(4, mediaPath);

            int rowsInserted = pstmt.executeUpdate();
            if (rowsInserted > 0) {
                // Post added successfully, redirect to myposts.jsp
                response.sendRedirect("myposts.jsp");
            } else {
                response.getWriter().println("Error adding post.");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("Database error: " + e.getMessage());
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    private String processFile(Part filePart) throws IOException {
        String fileName = filePart.getSubmittedFileName();
        String uploadPath = "uploads/" + fileName;

        File uploadsDir = new File(uploadPath);
        filePart.write(uploadPath);  // Save the file

        return fileName;
    }
}
