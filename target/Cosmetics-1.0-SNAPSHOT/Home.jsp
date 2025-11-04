<%-- 
    Document   : Home
    Created on : Mar 22, 2025, 10:19:55 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="connect.Products" %>
<!DOCTYPE html>
<%
    if (request.getAttribute("featuredProducts") == null) {
        response.sendRedirect("Sv_home");
        return;
    }
%>

<html>
    <head>
        <link rel="stylesheet" href="home_customer.css">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Home</title>
<style>
h2{
    padding: 15px 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

    .product-title a {
    text-decoration: none; 
    color: black; 
}
.product-title a:hover {
    color: #ff4081; 
    text-decoration: none; 
}
</style>
    </head>
    <body>
    <%@ include file="header.jsp" %>    

    <main>    
    <h2>Featured Products</h2>
    <div class="product-list">
        <%
            List<Products> products = (List<Products>) request.getAttribute("featuredProducts");
            if (products != null && !products.isEmpty()) {
                for (Products p : products) {
        %>
        <div class="product">
            <a href="ProductDetail.jsp?id=<%= p.getProductID() %>">
                <img src="images/<%= p.getImage() %>" alt="<%= p.getProductName() %>" />
            </a>
            <div class="product-title">
                 <a href="ProductDetail.jsp?id=<%= p.getProductID() %>"><%= p.getProductName() %></a>
            </div>
            <div class="product-price"><%= String.format("%,.0f", p.getPrice()) %> VND</div>
            
            <form action="Sv_addToCart" method="post"> 
                <input type="hidden" name="productID" value="<%= p.getProductID() %>">
                <input type="hidden" name="quantity" value="1">
                <button type="submit">Add to Cart</button>
            </form>

        </div>
        <%
                }
            } else {
        %>
        <p>No featured products available.</p>
        <%
            }
        %>
    </div>
</main>

    <%@ include file="footer.jsp" %>    
    </body>
</html>

