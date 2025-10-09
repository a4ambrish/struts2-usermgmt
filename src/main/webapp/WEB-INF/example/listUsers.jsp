<%@ taglib prefix="s" uri="/struts-tags" %>
<html>
<head>
    <title>All Users</title>
    <style>
        table {
            border-collapse: collapse;
            width: 80%;
            margin: auto;
        }
        th, td {
            border: 1px solid #ccc;
            padding: 10px;
        }
        th {
            background-color: #f0f0f0;
        }
    </style>
</head>
<body>

<h2 style="text-align: center;">Registered Users</h2>

<table>
    <tr>
        <th>Name</th>
        <th>Mobile</th>
        <th>Email</th>
        <th>Username</th>
        <th>Password</th>
    </tr>

    <s:iterator value="userList">
        <tr>
            <td><s:property value="name" /></td>
            <td><s:property value="mobile" /></td>
            <td><s:property value="email" /></td>
            <td><s:property value="username" /></td>
            <td><s:property value="password" /></td>
        </tr>
    </s:iterator>
</table>

</body>
</html>
