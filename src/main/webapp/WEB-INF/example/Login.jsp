<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<html>
<head>
    <title>Sign On</title>
    <style>
        body {
            background: #1877f2;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .login-container {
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
        .login-container h2 {
            color: #1877f2;
            margin-bottom: 24px;
        }
        .login-container .s-textfield,
        .login-container .s-password {
            width: 100%;
            margin-bottom: 16px;
        }
        .login-container input[type="text"],
        .login-container input[type="password"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 16px;
        }
        .login-container input[type="submit"] {
            background: #1877f2;
            color: #fff;
            border: none;
            border-radius: 6px;
            padding: 10px;
            font-size: 16px;
            cursor: pointer;
            width: 100%;
            margin-top: 8px;
        }
        .login-container input[type="submit"]:hover {
            background: #145db2;
        }
    </style>
</head>

<body>
    <div class="login-container">
        <h2>Sign In</h2>
        <s:form action="Login" theme="simple">
            <div class="s-textfield">
                <s:textfield key="username" label="Username"/>
            </div>
            <div class="s-password">
                <s:password key="password" label="Password"/>
            </div>
            <s:submit value="Log In"/>
        </s:form>
    </div>
</body>
</html>