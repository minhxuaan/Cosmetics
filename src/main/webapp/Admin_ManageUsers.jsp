<%-- 
    Document   : Admin_ManageUsers
    Created on : Apr 17, 2025, 2:37:27 PM
    Author     : Admin
--%>

<%@page import="connect.Users"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Admin_ManageUsers.css"/>
        <title>Manage Users</title>       
    </head>
    <body>
        <%@include file="Admin_header.jsp" %>
        <div class="wrapper">
            <div class="main-content">
                <h2>Manage Users</h2>
                <table>
                    <thead>
                        <tr>
                            <th>Username</th>
                            <th>Full Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Address</th>
                            <th>Role</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Users> users = (List<Users>) request.getAttribute("users");
                            if (users != null) {
                                for (Users u : users) {
                        %>
                        <tr>
                            <td><%= u.getUsername() %></td>
                            <td><%= u.getFullName() %></td>
                            <td><%= u.getEmail() %></td>
                            <td><%= u.getPhone() %></td>
                            <td><%= u.getAddress() %></td>
                            <td><%= u.getRole() %></td>
                            <td class="action-buttons">
                                <form action="Sv_AdminEditUser" method="get" style="display:inline;">
                                    <input type="hidden" name="userID" value="<%= u.getUserID() %>">
                                    <button class="edit-button">Edit</button>
                                </form>
                                <form action="Sv_AdminDeleteUser" method="post" style="display:inline;" onsubmit="return confirm('Are you sure to delete this user?');">
                                    <input type="hidden" name="userID" value="<%= u.getUserID() %>">
                                    <button class="delete-button">Delete</button>
                                </form>
                            </td>
                        </tr>
                        <%
                                }
                            }
                        %>
                    </tbody>
                </table>

                <a href="Admin_home.jsp" class="back-button">Back to Admin Home</a>
            </div>
        </div>
        <%@include file="Admin_footer.jsp" %>
    </body>
</html>

