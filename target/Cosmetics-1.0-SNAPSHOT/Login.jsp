<%-- 
    Document   : Login
    Created on : Mar 22, 2025, 10:21:43 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Login.css"/>
        <title>Log in</title>
    </head>
    <body>
<form action="Login" method="post" class="login-container">
    <h1>Log in</h1>           

    <div class="form-control">
        <label for="select">You are:</label>
        <select name="select">
            <option>Customer</option>
            <option>Admin</option>
        </select>
    </div>

    <div class="form-control">
        <label for="name">Name:</label>
        <input type="text" name="name">
    </div>

    <div class="form-control">
        <label for="pass">Password:</label>
        <input type="password" name="pass">
    </div>

    <div class="form-buttons">
        <button type="reset">Reset</button>
        <button type="submit">Log in</button>
    </div>

    <p class="create-account">
        Don't have an account?<br>
        <a href="Register.jsp" class="create">Create new account</a>
    </p>

    <%
        String error = (String) request.getAttribute("Error.");
        if (error != null) {
    %>
        <p class="error-message"><%= error %></p>
    <%
        }
    %>
</form>
    </body>
</html>


