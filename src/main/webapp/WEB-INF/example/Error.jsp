<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Login Error</title>
    <style>
        body {
            background: #f8d7da;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .error-container {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            width: 350px;
            margin: 80px auto;
            padding: 32px 24px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .error-container h2 {
            color: #721c24;
            margin-bottom: 24px;
        }
        .error-message {
            color: #721c24;
            background: #f8d7da;
            border: 1px solid #f5c6cb;
            border-radius: 6px;
            padding: 16px;
            width: 100%;
            text-align: center;
            margin-bottom: 16px;
        }
        .error-container a {
            color: #1877f2;
            text-decoration: none;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <h2>Login Failed</h2>
        <div class="error-message">
            Invalid username or password. Please try again.
        </div>
        <a href="Login.action">Back to Login</a>
    </div>
</body>
</html>
