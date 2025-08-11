<%@ page contentType="text/html;charset=UTF-8" %>
<%
    // Retrieve admin email from session
    String email = (session != null) ? (String) session.getAttribute("adminEmail") : null;

    // If email is null, it means the user is not logged in, redirect to login page
    if (email == null) {
        response.sendRedirect("adminLogin.jsp"); // Corrected to adminLogin.jsp
        return; // Important: Stop further execution of JSP
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 250px;
            background-color: #2c3e50;
            color: white;
            padding-top: 20px;
            position: fixed;
            height: 100%;
            box-sizing: border-box;
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        .sidebar a {
            display: block;
            color: white;
            padding: 15px;
            text-decoration: none;
            font-size: 1.1em;
            border-bottom: 1px solid #34495e;
            transition: background 0.3s;
        }

        .sidebar a:hover {
            background-color: #34495e;
        }

        .main-content {
            margin-left: 250px;
            padding: 20px;
            flex-grow: 1;
            background-color: #ecf0f1;
        }

        .dashboard-container {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        h1 {
            font-size: 2.5em;
            color: #2c3e50;
            margin-bottom: 20px;
        }

        .module-box {
            background-color: #fff;
            padding: 20px;
            margin: 10px 0;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .module-box a {
            display: block;
            color: #2c3e50;
            font-size: 1.2em;
            text-decoration: none;
            margin-top: 10px;
        }

        .module-box:hover {
            background-color: #f9f9f9;
            transform: translateY(-5px);
        }

        .logout-button {
            padding: 12px 25px;
            background-color: #e74c3c;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 1em;
            transition: background 0.3s, transform 0.2s ease;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
        }

        .logout-button:hover {
            background-color: #c0392b;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>Admin Panel</h2>
        <a href="addUser.jsp">Add Users</a>
        <a href="removeUser.jsp">Remove Users</a>
        <a href="addPoll.jsp">Add Poll</a>
        <a href="addQuiz.jsp">Add Quiz</a>
        <a href="editAboutPage.jsp">Edit About Page</a>
        <a href="viewPosts.jsp">View Posts</a>
        <a href="manageCategories.jsp">Manage Categories</a>
        <a href="logout.jsp" class="logout-button">Logout</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="dashboard-container">
            <h1>Welcome, Admin!</h1>
            <p>This is your admin dashboard. From here, you can manage various aspects of the Indian Doctors Network.</p>
            <div class="module-box">
                <h3>Manage Users</h3>
                <a href="addUser.jsp">Add Users</a>
                <a href="removeUser.jsp">Remove Users</a>
            </div>
            <div class="module-box">
                <h3>Manage Content</h3>
                <a href="addPoll.jsp">Add Poll</a>
                <a href="addQuiz.jsp">Add Quiz</a>
                <a href="editAboutPage.jsp">Edit About Page</a>
            </div>
            <div class="module-box">
                <h3>Manage Posts</h3>
                <a href="viewPosts.jsp">View Posts</a>
            </div>
        </div>
    </div>

</body>
</html>
