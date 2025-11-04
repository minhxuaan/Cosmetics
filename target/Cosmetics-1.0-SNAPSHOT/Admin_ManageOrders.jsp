<%-- 
    Document   : Admin_ManageOrders
    Created on : Apr 18, 2025, 2:20:09 PM
    Author     : Admin
--%>

<%@page import="connect.Order"%>
<%@page import="java.util.List"%>
<%@page import="connect.UsersDAO"%>
<%@page import="connect.OrderDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Admin_ManageOrders.css"/>
        <title>Manage Orders</title>
    </head>
    <%
    OrderDAO orderDAO = new OrderDAO();
    UsersDAO userDAO = new UsersDAO();
    List<Order> orderList = orderDAO.getAllOrders(); 
    %>

    <body>
        <%@include file="Admin_header.jsp" %>
        <h2>Manage Orders</h2>  
        <div class="contraint">
          <table>
              <tr>      
                  <th>Customer Name</th>
                  <th>Order Date</th>
                  <th>Total</th>
                  <th>Status</th>
                  <th>Actions</th>
              </tr>
              <%
                  for (Order order : orderList) {
                      String userName = userDAO.getUserById(order.getUserID()).getFullName();
              %>
              <tr>
              <form action="Sv_AdminUpdateOrderStatus" method="post">                   
                      <td><%= userName %></td>
                      <td><%= order.getOrderDate() %></td>
                      <td><%= String.format("%,.0f", order.getTotal()) %> VND</td>
                      <td>
                          <input type="hidden" name="orderID" value="<%= order.getOrderID() %>">
                          <select name="status">
                              <option value="Pending" <%= "Pending".equals(order.getStatus()) ? "selected" : "" %>>Pending</option>
                              <option value="Processing" <%= "Processing".equals(order.getStatus()) ? "selected" : "" %>>Processing</option>
                              <option value="Completed" <%= "Completed".equals(order.getStatus()) ? "selected" : "" %>>Completed</option>
                              <option value="Cancelled" <%= "Cancelled".equals(order.getStatus()) ? "selected" : "" %>>Cancelled</option>
                          </select>
                      </td>
                      <td>
                          <button  type="submit">Save Status</button>
                          <a class="btn-view" href="Sv_AdminOrderDetails?orderID=<%= order.getOrderID() %>">View</a>
                      </td>
              </form>
              </tr>
              <% } %>
            </table>
        </div>
        <%@include file="Admin_footer.jsp" %>
    </body>
</html>
