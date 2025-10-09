<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f7;
        margin: 0;
        padding: 0;
        display: flex;
        height: 100vh;
        justify-content: center;
        align-items: center;
    }
    .login-container {
        background-color: white;
        padding: 40px 50px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        width: 350px;
    }
    h2 {
        font-weight: 500;
        color: #202124;
        margin-bottom: 30px;
        font-size: 28px;
        text-align: center;
    }
    .s-textfield {
        margin-bottom: 20px;
    }
    label {
        display: block;
        color: #3c4043;
        font-weight: 600;
        margin-bottom: 6px;
        font-size: 14px;
    }
    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 10px 12px;
        font-size: 16px;
        border: 1px solid #dadce0;
        border-radius: 4px;
        box-sizing: border-box;
        transition: border-color 0.2s ease-in-out;
    }
    input[type="text"]:focus, input[type="password"]:focus {
        border-color: #1a73e8;
        outline: none;
        box-shadow: 0 0 0 1px #1a73e8;
    }
    .s-submit {
        width: 100%;
        background-color: #1a73e8;
        border: none;
        color: white;
        font-weight: 600;
        padding: 12px 0;
        font-size: 16px;
        border-radius: 4px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }
    .s-submit:hover {
        background-color: #1669c1;
    }
</style>
</head>
<body>
<div class="login-container">
    <h2>Sign Up</h2>
    <s:form action="Registration" theme="simple">
        <div class="s-textfield">
            <label for="name">Name:</label>
            <s:textfield name="name" id="name" />
        </div>
        <div class="s-textfield">
            <label for="mobile">Mobile:</label>
            <s:textfield name="mobile" id="mobile" />
        </div>
        <div class="s-textfield">
            <label for="email">Email:</label>
            <s:textfield name="email" id="email" />
        </div>
        <div class="s-textfield">
            <label for="username">Username:</label>
            <s:textfield name="username" id="username" />
        </div>
        <div class="s-textfield">
            <label for="password">Password:</label>
            <s:password name="password" id="password" />
        </div>
        <s:submit cssClass="s-submit" value="Register"/>
    </s:form>
</div>
</body>
</html>
