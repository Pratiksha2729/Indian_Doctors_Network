<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Signup Failed</title>
    <style>
        /* General body styling */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 0;
        }

        /* Navbar styling */
        .navbar {
            background-color: #1e40af;
            overflow: hidden;
            width: 100%;
            padding: 15px 0;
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

        /* Error message styling */
        .error-message {
            color: red;
            font-weight: bold;
            text-align: center;
            font-size: 18px;
            margin-top: 20px;
        }

        /* Success/Error container styling */
        .container {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            width: 400px;
            margin: 50px auto;
            text-align: center;
            box-sizing: border-box;
        }

        h2 {
            color: red;
            font-size: 24px;
            margin-bottom: 20px;
        }

        a {
            display: inline-block;
            padding: 12px 30px;
            background-color: #4CAF50;
            color: white;
            font-size: 18px;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 20px;
        }

        a:hover {
            background-color: #45a049;
        }

        /* Footer styling */
        footer {
            text-align: center;
            margin-top: 40px;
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

  <!-- Error Message Section -->
  <div class="container">
    <h2>❌ Something went wrong. Please try again.</h2>
    <a href="signup.jsp">Go back</a>
  </div>

  <!-- Footer Section -->
  <footer>
      <p><a href="#">Terms & Conditions</a> | <a href="#">Privacy Policy</a></p>
  </footer>

</body>
</html>
