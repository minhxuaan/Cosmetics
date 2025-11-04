<%-- 
    Document   : Admin_home
    Created on : Apr 10, 2025, 7:49:25 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin home</title>
        <style>
            html, body {
                height: 100%;
                margin: 0;
                padding: 0;
            }

            .wrapper {
                display: flex;
                flex-direction: column;
                min-height: 100vh;
            }

            .admin-content {
                text-align: center;
                padding: 50px 20px;
                flex: 1; 
            }

            .admin-content h2 {
                color: #333;
                font-size: 28px;
            }

            .admin-content p {
                color: #555;
                font-size: 16px;
            }
        </style>
    </head>
    <body>
        <div class="wrapper">
            <%@include file="Admin_header.jsp" %>

            <div class="admin-content">
                <h2>Admin Page</h2>
                <p>Welcome to the admin page. Please select a category to get started.</p>
            </div>

            <%@include file="Admin_footer.jsp" %>
        </div>
    </body>
</html>

