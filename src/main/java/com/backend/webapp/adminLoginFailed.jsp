<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login Failed</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #ffeeee; /* Light red background for error */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .box {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(255, 0, 0, 0.2); /* Softer red shadow */
            text-align: center;
            max-width: 400px;
            width: 90%;
            box-sizing: border-box;
        }
        h2 {
            color: #cc0000; /* Darker red for heading */
            margin-bottom: 15px;
            font-size: 2em;
        }
        p {
            color: #666;
            font-size: 1.1em;
            margin-bottom: 25px;
        }
        a {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 20px;
            text-decoration: none;
            color: #333;
            border: 1px solid #ccc;
            border-radius: 5px;
            transition: background 0.3s ease, color 0.3s ease;
        }
        a:hover {
            background: #f0f0f0;
            color: #000;
        }
    </style>
</head>
<body>
<div class="box">
    <h2>❌ Admin login failed!</h2>
    <p>Invalid email or password. Please try again.</p>
    <a href="adminLogin.jsp">🔙 Try Again</a>
</div>
</body>
</html>
