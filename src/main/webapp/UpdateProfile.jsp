<%-- 
    Document   : UpdateProfile
    Created on : Apr 11, 2025, 4:40:11 PM
    Author     : Admin
--%>

<%@page import="connect.Users"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="UpdateProfile.css"/>
        <title>Update Profile</title>
    </head>
    <%
    Users user = (Users) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
    %>
    
<body>
        
    <%@ include file="header.jsp" %>
    <h2>Update Your Information</h2>
    <form action="Sv_updateProfile" method="post" class="infor" >
        <label>Full Name:</label>
        <input type="text" name="fullName" value="<%= user.getFullName() %>" required><br>

        <label>Email:</label>
        <input type="email" name="email" value="<%= user.getEmail() %>" required><br>

        <label>Phone:</label>
        <input type="text" name="phone" value="<%= user.getPhone() %>" required><br>

        <label>Address:</label>
        <input type="text" name="address" value="<%= user.getAddress() %>" required><br>

        <button type="submit">Update Information</button>
    </form>
         <%@ include file="footer.jsp" %>
</body>
</html>

