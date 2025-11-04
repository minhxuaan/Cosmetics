<%-- 
    Document   : order-success
    Created on : Apr 10, 2025, 8:48:24 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Order Success</title>
    <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                background-color: #f8f9fa;                
                padding: 50px;
                padding-top: 200px; 
                text-align: center;
            }
            .success-box {
                text-align: center;
                margin: 60px;
                background-color: #ffffff;
                padding: 40px;
                border-radius: 15px;
                box-shadow: 0 4px 10px rgba(0,0,0,0.1);
                display: inline-block;
            }
            .success-box h1 {
                color: #28a745;
                margin-bottom: 20px;
            }
            .btn-back {
                display: inline-block;
                padding: 10px 20px;
                background-color: #ff66a3;
                color: white;
                border-radius: 10px;
                text-decoration: none;
                font-weight: bold;
            }
            .btn-back:hover {
                background-color: #e05592;
            }
        </style>        
    </head>
    <body>
        <%@ include file="header.jsp" %>
        <div class="success-box">
            <h1>🎉 Order successful!</h1>
            <p>Thank you for your purchase. 💖</p>
            <a class="btn-back" href="Sv_ordersList">⬅️ Back to orders list</a>
        </div>   
        <%@ include file="footer.jsp" %>
    </body>
</html>
