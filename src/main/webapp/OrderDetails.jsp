<%-- 
    Document   : OrderDetails
    Created on : Apr 9, 2025, 8:46:23 AM
    Author     : Admin
--%>

<%@page import="connect.OrderDetail"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="OrderDetails.css"/>
    <title>Order Details</title>
</head>
<body>

    <%@include file="header.jsp" %> 
        <div class="container">
<h2>Order Details</h2>

<%
    List<OrderDetail> details = (List<OrderDetail>) request.getAttribute("details");
    if (details != null && !details.isEmpty()) {
%>
    <table>
<tr>
    
    <th>Product Name</th>
    <th>Image</th>
    <th>Quantity</th>
    <th>Price</th>
</tr>
<%
    for (OrderDetail d : details) {
%>
<tr>
    
    
    <!-- Tên sản phẩm có link -->
    <td> 
        <a href="ProductDetail.jsp?id=<%= d.getProductID() %>">
            <%= d.getProductName() %>
        </a>
    </td>
    
    <!-- Ảnh sản phẩm -->
    <td>
        <a href="ProductDetail.jsp?id=<%= d.getProductID() %>">
            <img src="images/<%= d.getImage() %>" width="60" height="60" />
        </a>
    </td>
    
    <td><%= d.getQuantity() %></td>
    <td><%= String.format("%,.0f", d.getPrice()) %> VND</td>
</tr>

<%
    }
%>
</table>
<%
    Double totalPrice = (Double) request.getAttribute("totalPrice");
    if (totalPrice != null) {
%>
    <div style="width: fit-content; margin-left: auto; margin-top: 10px; padding-right: 80px;">
        <span style="font-weight: bold; font-size: 18px;">
            🧾 Total Price: <%= String.format("%,.0f", totalPrice) %> VND
        </span>
    </div>
    <a href="Sv_ordersList" class="back-button">Back to Orders List</a>
<%
    }
%>

        <%
            }
else{
        %>
    
    
    <p style="text-align:center;">No details found for this order.</p>
    <%
        }
%>

        </div>
<%@ include file="footer.jsp" %>
</body>
</html>

