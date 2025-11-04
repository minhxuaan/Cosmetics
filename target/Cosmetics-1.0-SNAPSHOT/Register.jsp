<%-- 
    Document   : Register
    Created on : Apr 11, 2025, 1:47:20 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Register.css"/>
        <title>Register</title>
    </head>
    <body>
        <div class="register-container">
        <h1>Create a new account</h1>

        <form action="Sv_register" method="post">
            <div class="form-row">
                <label>Username:</label>
                <input type="text" name="username" required>
            </div>
            <div class="form-row">
                <label>Password:</label>
                <input type="password" name="password" required>
            </div>
            <div class="form-row">
                <label>Full Name:</label>
                <input type="text" name="fullname" required>
            </div>
            <div class="form-row">
                <label>Email:</label>
                <input type="email" name="email" required>
            </div>
            <div class="form-row">
                <label>Phone:</label>
                <input type="tel" name="phone" required>
            </div>
            <div class="form-row">
                <label>Address:</label>
                <input type="text" name="address" required>
            </div>

            <div class="form-actions">
                <button type="submit">Sign up</button>
            </div>
            <div class="form-link">
                <a href="Login.jsp">Already have an account?</a>
            </div>
        </form>


        <%
            String msg = (String) request.getAttribute("message");
            if (msg != null) {
        %>
            <p class="message"><%= msg %></p>
        <%
            }
        %>
    </div>
    </body>
</html>
