<%-- 
    Document   : Admin_OrderDetails
    Created on : Apr 18, 2025, 3:03:53 PM
    Author     : Admin
--%>

<%@page import="connect.Order"%>
<%@page import="connect.OrderDetail"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Admin_OrderDetails.css"/>
        <title>Order Details</title>
    </head>
    
    <body>
        <%@include file="Admin_header.jsp" %>
        <div class="container">
        <h1>Order Details</h1>
        <table border="1">
            <tr>
                <th>Image</th>
                <th>Product Name</th>
                <th>Quantity</th>
                <th>Price</th>
                <th>Subtotal</th>
            </tr>
            <%
                List<OrderDetail> detailList = (List<OrderDetail>) request.getAttribute("orderDetails");
                double total = 0;
                for (OrderDetail detail : detailList) {
                    double subTotal = detail.getPrice() * detail.getQuantity();
                    total += subTotal;
            %>
            <tr>
                <td><img src="images/<%= detail.getImage() %>" width="60" height="60"></td>
                <td><%= detail.getProductName() %></td>
                <td><%= detail.getQuantity() %></td>
                <td><%= String.format("%,.0f", detail.getPrice()) %> VND</td>
                <td><%= String.format("%,.0f", subTotal) %> VND</td>
            </tr>
            <% } %>
            <tr>
                <td colspan="4" style="text-align: right;" ><strong>Total:</strong></td>
                <td><strong><%= String.format("%,.0f", total) %> VND</strong></td>
            </tr>
        </table>
        <br>
        <a href="Sv_AdminManageOrders" class="btn btn-back">Back to Orders</a>
        </div>
        <%@include file="Admin_footer.jsp" %>
    </body>
</html>
