<%-- 
    Document   : header
    Created on : Mar 22, 2025, 10:25:31 PM
    Author     : Admin
--%>

<%@page import="connect.CartDAO"%>
<%@page import="connect.Users"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link rel="stylesheet" type="text/css" href="home_customer.css">

<%
            HttpSession session1=request.getSession();
            String username= (String) session1.getAttribute("username");
        %>
        

<div class="fixed-header">
    <div class="header">
        <div>Welcome to My Store</div>
        <div class="user-account">Hello, <%= username %>!</div>
    </div>
    <div class="navbar">
        <a href="Sv_home">Home</a>
        <a href="Products.jsp">Products</a>
        <a href="Sv_ordersList">Orders</a>
        <a href="Profile.jsp">Profile</a>
        <a href="logout">Logout</a>
         <!-- Cart -->
        <a href="Sv_cart" class="cart-btn">
            🛒 Cart 
            <span class="cart-count"> ${sessionScope.cartSize} </span>
            </a>
    </div>
    <div class="search-container">
        <form action="Sv_searchProduct" method="get">
            <input type="text" name="query" class="search-bar" placeholder="Search for products...">

        </form>
    </div>
</div>
<style>
.fixed-header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    background-color: white;
    z-index: 1000;
    box-shadow: 0 1px 2px rgba(0,0,0,0.05);
}

</style>

                
                
                

