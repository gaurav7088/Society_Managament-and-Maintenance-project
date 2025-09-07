<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login - Society Maintenance</title>
    <style>
        body {
            background: linear-gradient(135deg,#74ebd5,#ACB6E5);
            display: flex; justify-content: center; align-items: center;
            height: 100vh; margin:0;
            font-family: Arial, sans-serif;
        }
        .login-box {
            background:#fff; padding:30px; border-radius:14px;
            box-shadow:0 8px 20px rgba(0,0,0,.15);
            width:350px; text-align:center;
        }
        .login-box h2 { margin-bottom:20px; }
        input {
            width:90%; padding:10px; margin:10px 0; border-radius:6px; border:1px solid #ccc;
        }
        button {
            width:95%; padding:12px; margin-top:10px; border:none; border-radius:8px;
            background:#2196F3; color:white; cursor:pointer;
        }
        button:hover { background:#1976D2; }
        .error { color:red; margin-top:10px; }
    </style>
</head>
<body>
<div class="login-box">
    <h2>Admin Login</h2>
    <form action="adminLogin" method="post">
        <input type="email" name="email" placeholder="Email" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <button type="submit">Login</button>
    </form>
    <div class="error">
        ${errorMessage}
    </div>
</div>
</body>
</html>
    