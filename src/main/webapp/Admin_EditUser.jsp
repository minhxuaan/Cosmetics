<%-- 
    Document   : Admin_EditUser
    Created on : Apr 17, 2025, 8:57:55 PM
    Author     : Admin
--%>

<%@page import="connect.Users"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <link rel="stylesheet" href="Admin_EditUser.css"/>
        <title>Edit User</title>
    </head>
    <%
    Users user = (Users) request.getAttribute("user");
    %>

    <body>
    <%@include file="Admin_header.jsp" %>    
    <div class="edit-form">
        <h1>Edit User</h1>
        <form action="Sv_AdminUpdateUser" method="post">
            <input type="hidden" name="userID" value="<%= user.getUserID() %>">

            <label>Username</label>
            <input type="text" name="username" value="<%= user.getUsername() %>" readonly>

            <label>Full Name</label>
            <input type="text" name="fullName" value="<%= user.getFullName() %>">

            <label>Email</label>
            <input type="email" name="email" value="<%= user.getEmail() %>">

            <label>Phone</label>
            <input type="text" name="phone" value="<%= user.getPhone() %>">

            <label>Address</label>
            <input type="text" name="address" value="<%= user.getAddress() %>">

            <label>Role</label>
            <select name="role">
                <option value="Customer" <%= user.getRole().equals("Customer") ? "selected" : "" %>>Customer</option>
                <option value="Admin" <%= user.getRole().equals("Admin") ? "selected" : "" %>>Admin</option>
            </select>

            <div class="button-group">
                <button type="submit" class="save-button">Save</button>
                <a href="Sv_AdminUserList"><button type="button" class="cancel-button">Cancel</button></a>
            </div>
        </form>
    </div>
    <%@include file="Admin_footer.jsp" %>
    </body>
</html>
