<%@ page import="java.sql.*, com.backend.util.DBConnection" %>
<%
    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;
    try {
        conn = DBConnection.getConnection();
        String sql = "SELECT p.title, p.content, p.created_at, u.full_name " +
                     "FROM posts p JOIN users u ON p.user_id = u.id " +
                     "ORDER BY p.created_at DESC";
        stmt = conn.prepareStatement(sql);
        rs = stmt.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Community Posts</title>
</head>
<body>
    <h2>Community Posts</h2>
    <a href="add_post.jsp">Create New Post</a>
    <hr>
    <%
        while (rs.next()) {
    %>
        <div>
            <h3><%= rs.getString("title") %></h3>
            <p><%= rs.getString("content") %></p>
            <small>By <%= rs.getString("full_name") %> on <%= rs.getTimestamp("created_at") %></small>
            <hr>
        </div>
    <%
        }
    %>
</body>
</html>
<%
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>
