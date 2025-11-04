<%-- 
    Document   : Profile
    Created on : Mar 22, 2025, 10:24:21 PM
    Author     : Admin
--%>

<%@page import="connect.UsersDAO"%>
<%@page import="connect.Users"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Integer userID = (Integer) session.getAttribute("userID");

    Users user = null;
    if (userID != null) {
        UsersDAO userDAO = new UsersDAO();
        user = userDAO.getUserById(userID);
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Profile</title>
<style>
body {
    padding-top: 150px; 
}
h2{
    padding: 15px 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}
.profile-container {
    border: 1px solid #ddd;
    padding: 15px;
    width: 50%;
    margin: auto;
    text-align: left;
    background-color: #fffefc;
    border-radius: 16px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}
button {
    background-color: #e94d58;
    color: white;
    border: none;
    padding: 8px;
    cursor: pointer;
}
a{
    text-decoration: none;
}

</style>
    </head>
    <body>
    <%@ include file="header.jsp" %>
    <h2>Profile Page</h2>
    

    <div class="profile-container">
    <% if (user != null) { %>
        <div class="profile-info">
            <p><strong>Full Name:</strong> <%= user.getFullName() %></p>
            <p><strong>Email:</strong> <%= user.getEmail() %></p>
            <p><strong>Phone:</strong> <%= user.getPhone() %></p>
            <p><strong>Address:</strong> <%= user.getAddress() %></p>
            <p><strong>Role:</strong> <%= user.getRole() %></p>
        </div>
    <% } else { %>
        <p style="color: red;">Not find your information.</p>
    <% } %>
    
    <a href="UpdateProfile.jsp">
    <button>Update Information</button>
</a>

</div>
    
    
    <%@ include file="footer.jsp" %>  
    </body>
</html>
