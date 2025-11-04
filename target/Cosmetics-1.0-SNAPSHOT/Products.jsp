<%-- 
    Document   : Products
    Created on : Mar 22, 2025, 10:23:22 PM
    Author     : Admin
--%>

<%@page import="connect.ProductDAO"%>
<%@ page import="connect.Products" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link rel="stylesheet" type="text/css" href="home_customer.css">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Products</title>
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
        <h2>Products Page</h2>

        <%
        ProductDAO productDAO = new ProductDAO();
        List<Products> products = productDAO.getAllProducts();
        %>

        <div class="product-list">
            <% for (Products p : products) { %>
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
            <% } %>
        </div>

        <%@ include file="footer.jsp" %>  
    </body> 
</html>

    

