<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<html>
<head>
    <title>Welcome</title>
    <link href="<s:url value="/css/examplecss"/>" rel="stylesheet"
          type="text/css"/>
          <style>
  body {
    font-family: Arial, sans-serif;
    background-color: #f9f9f9;
    color: #202124;
    margin: 0;
    padding: 40px;
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  h3 {
    color: #1a73e8;
    font-weight: 600;
    margin-bottom: 30px;
  }

  ul {
    list-style: none;
    padding: 0;
    margin: 0;
    display: flex;
    gap: 25px;
  }

  ul li {
    background-color: white;
    padding: 12px 24px;
    border-radius: 6px;
    box-shadow: 0 2px 6px rgb(0 0 0 / 0.1);
    transition: background-color 0.3s ease, box-shadow 0.3s ease;
  }

  ul li a {
    text-decoration: none;
    color: #1a73e8;
    font-weight: 600;
    font-size: 16px;
  }

  ul li:hover {
    background-color: #e8f0fe;
    box-shadow: 0 4px 10px rgb(26 115 232 / 0.3);
  }
</style>
          
</head>

<body>
<h3>Registration Successful</h3>
<ul>
    <li><a href="<s:url action="Login_input"/>">Sign In</a></li>
    <li><a href="<s:url action="Registration"/>">Register</a></li>
    <li><a href="<s:url action="listUsers"/>">View Registered Users</a></li>
    
</ul>

</body>
</html>
