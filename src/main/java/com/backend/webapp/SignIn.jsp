<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Sign In</title>
    <link rel="stylesheet" href="styles/style.css" />
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 0;
        }

        .navbar {
            background-color: #1e40af;
            overflow: hidden;
            width: 100%;
            padding: 10px 0;
        }

        .navbar a {
            float: left;
            display: block;
            color: white;
            text-align: center;
            padding: 14px 20px;
            text-decoration: none;
        }

        .navbar a:hover {
            background-color: #ddd;
            color: black;
        }

        .navbar .logo {
            font-size: 24px;
            font-weight: bold;
            color: white;
            margin-left: 20px;
        }

        .form-container {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            width: 400px;
            margin: 50px auto;
            text-align: left;
            box-sizing: border-box;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        label {
            font-size: 14px;
            font-weight: bold;
            margin-bottom: 8px;
            display: block;
            color: #333;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 12px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 16px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 12px;
            background-color: #1e40af;
            color: white;
            font-size: 18px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background-color: #45a049;
        }

        .error-message {
            color: red;
            text-align: center;
            margin-bottom: 15px;
        }

        footer {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #666;
        }

        footer p {
            margin: 10px 0;
        }

        footer a {
            text-decoration: none;
            color: #007BFF;
        }

        footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

  <!-- Navbar Section -->
  <div class="navbar">
    <div class="logo">Indian Doctors Network</div>
    <a href="index.jsp#home">Home</a>
    <a href="index.jsp#about">About</a>
    <a href="signup.jsp">Sign Up</a>
  </div>

  <!-- Sign-In Form Section -->
  <div class="form-container">
    <h2>User Sign In</h2>

    <div class="error-message">
      <% if ("invalid".equals(request.getParameter("error"))) { %>
          Invalid email or password. Please try again.
      <% } %>
    </div>

    <!-- ✅ Update this action to match your servlet's mapping -->
    <form action="SignIn" method="post">
        <label for="email">Email:</label>
        <input type="email" name="email" required />

        <label for="password">Password:</label>
        <input type="password" name="password" required />

        <button type="submit">Login</button>
    </form>

    <p>
        Not registered yet? <a href="signup.jsp">Sign Up</a><br />
        <a href="forgetPassword.jsp">Forgot Password?</a>
    </p>
  </div>

  <!-- Footer -->
  <footer>
      <p><a href="#">Terms & Conditions</a> | <a href="#">Privacy Policy</a></p>
  </footer>

</body>
</html>
