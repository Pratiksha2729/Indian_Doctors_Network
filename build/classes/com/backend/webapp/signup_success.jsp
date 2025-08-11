<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Signup Success</title>
    <style>
    /* General body styling */
    body {
        font-family: 'Segoe UI', Arial, sans-serif;
        background-color: #f9fafb;
        margin: 0;
        padding: 0;
    }

    /* Navbar styling */
    .navbar {
        background-color: #4CAF50;
        overflow: hidden;
        display: flex;
        align-items: center;
        padding: 0 20px;
    }

    .navbar .logo {
        font-size: 22px;
        font-weight: bold;
        color: white;
        margin-right: auto;
    }

    .navbar a {
        color: white;
        text-decoration: none;
        padding: 14px 18px;
        border-radius: 5px;
        transition: background-color 0.3s ease;
    }

    .navbar a:hover {
        background-color: rgba(255, 255, 255, 0.15);
    }

    /* Red message styling */
    .red-message {
        color: red;
        font-weight: bold;
        text-align: center;
        font-size: 18px;
        margin-top: 20px;
    }

    .red-message a {
        display: inline-block;
        padding: 6px 14px;
        background-color: #1e40af;
        color: white;
        font-size: 15px;
        text-decoration: none;
        border-radius: 4px;
        margin-left: 8px;
        transition: background-color 0.3s ease;
    }

    .red-message a:hover {
        background-color: #163384;
    }

    /* Success message container */
    .success-container {
        background-color: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        width: 420px;
        margin: 50px auto;
        text-align: center;
    }

    h2 {
        color: #4CAF50;
        font-size: 24px;
        margin-bottom: 20px;
    }

    .success-container a {
        display: inline-block;
        padding: 12px 30px;
        background-color: #1e40af;
        color: white;
        font-size: 16px;
        text-decoration: none;
        border-radius: 5px;
        transition: background-color 0.3s ease;
    }

    .success-container a:hover {
        background-color: #163384;
    }

    /* Footer styling */
    footer {
        text-align: center;
        margin-top: 30px;
        font-size: 14px;
        padding: 12px 0;
        background-color: transparent;
    }

    footer p {
        margin: 10px 0;
    }

    footer a {
        text-decoration: none;
        color: #1e40af;
        font-weight: 500;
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

  <!-- Already Registered Message -->
  <div class="red-message">
      Already registered? <strong><a href="SignIn.jsp">Click here to login</a></strong>
  </div>

  <!-- Success Message Section -->
  <div class="success-container">
    <h2>✅ Registration Successful!</h2>
    <a href="SignIn.jsp">Click here to login</a>
  </div>

  <!-- Footer Section -->
  <footer>
      <p><a href="#">Terms & Conditions</a> | <a href="#">Privacy Policy</a></p>
  </footer>

</body>
</html>
