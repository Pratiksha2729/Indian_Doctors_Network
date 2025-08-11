<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
  <title>Sign Up</title>
  <link rel="stylesheet" href="styles/style.css" /> <!-- Assuming you are using an external CSS file -->
  <style>
    /* General body styling */
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f4f7f6;
    }

    /* Navbar styling */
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

    /* Container for form */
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

    footer {
        text-align: center;
        margin-top: 20px;
        font-size: 14px;
        color: #666;
        width: 100%;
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
    <a href="index.jsp">Home</a>
    <a href="index.jsp#about">About</a>
    <a href="SignIn.jsp">Login</a>
  </div>

  <!-- Sign-up Form Section -->
  <div class="form-container">
    <h2>Sign Up</h2>
    <form action="signup" method="post">
      
      <label for="fullname">Full Name:</label>
      <input type="text" name="full_name" required /><br />
      

      <label for="email">Email:</label>
      <input type="email" name="email" required /><br />

      <label for="mobilenumber">Mobile Number:</label>
      <input type="tel" name="mobile_number" pattern="[0-9]{10}" maxlength="10" required title="Enter exactly 10 digits" oninput="this.value=this.value.replace(/[^0-9]/g,'');" />

      <label for="specialistdomain">Specialist Domain:</label>
      <input type="text" name="specialist_domain" required /><br />

      <label for="college">College:</label>
      <input type="text" name="college" /><br />

      <label for="location">Location:</label>
      <input type="text" name="location" /><br />

      <label for="password">Password:</label>
      <input type="password" name="password" required /><br />

      <button type="submit">Register</button>
    </form>

    <!-- Footer section -->
    <footer>
      <p>Already have an account? <a href="SignIn.jsp">SignIn</a></p>
      
    </footer>
  </div>

</body>
</html>
