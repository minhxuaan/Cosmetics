<%-- 
    Document   : Orders
    Created on : Mar 22, 2025, 10:22:49 PM
    Author     : Admin
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="connect.Order"%>
<%@page import="connect.OrderDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Orders.css"/>
        <title>Orders</title>
    </head>
    <body>
    <%@ include file="header.jsp" %>
    <h2>My Orders</h2>

<div class="orders-container">

    <%
        Integer userID = (Integer) session.getAttribute("userID");
        if (userID != null) {
            OrderDAO dao = new OrderDAO();
            List<Order> orders = dao.getOrdersByUserId(userID);

            if (orders.size() > 0) {
    %>
    <table class="orders-table">
        <tr>
            
            <th>Order Date</th>
            <th>Total</th>
            <th>Status</th>
        </tr>
        <%
            for (Order o : orders) {
                String formattedDate = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm").format(o.getOrderDate());
        %>
        
        <tr onclick="window.location.href='Sv_orderDetailByOrderID?orderID=<%= o.getOrderID() %>'">
    
    <td><%= formattedDate %></td>
    <td><%= String.format("%,.0f", o.getTotal()) %> VND</td>
    <td><%= o.getStatus() %></td>
</tr>

        <%
            }
        %>
    </table>
    <%
            } else {
    %>
        <p>You don't have any orders yet.</p>
    <%
            }
        } else {
    %>
        <p>Please log in to view your orders.</p>
    <%
        }
    %>
</div>
    
    <%@ include file="footer.jsp" %>  
    </body>
</html>


