<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome - Choose Login</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg,#74ebd5,#ACB6E5);
            display: flex; justify-content: center; align-items: center;
            height: 100vh; margin:0;
        }
        .box {
            background:#fff; padding:30px; border-radius:14px; text-align:center;
            box-shadow:0 8px 20px rgba(0,0,0,.15);
            width:320px;
        }
        button {
            width:100%; padding:14px; margin:10px 0;
            border:none; border-radius:8px; cursor:pointer;
            font-size:16px;
            background:#2196F3; color:white;
            transition: background 0.3s;
        }
        button:hover { background:#1976D2; }
    </style>
</head>
<body>
<div class="box">
    <h2>Choose Login</h2>
    
    <!-- Admin Login Button -->
    <form action="adminLogin.jsp" method="get">
        <button type="submit">Admin Login</button>
    </form>
    
    <!-- User Login Button -->
    <form action="userLogin.jsp" method="post">
        <button type="submit">User Login</button>
    </form>
</div>
</body>
</html>
