<%-- 
    Document   : ProductDetail
    Created on : Apr 7, 2025, 8:56:04 PM
    Author     : Admin
--%>

<%@page import="java.util.List"%>
<%@page import="connect.ProductDAO"%>
<%@page import="connect.Products"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <link rel="stylesheet" href="home_customer.css">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="ProductDetail.css"/>
        <title>Product Detail</title>
    </head>
 <body>
    <%@ include file="header.jsp" %>
<%
    String productId = request.getParameter("id");
    if (productId == null || productId.isEmpty()) {
%>
        <p style="color:red;">Missing product ID. Please go back to <a href="Products.jsp">Products</a>.</p>
<%
        return;
    }

    ProductDAO productDAO = new ProductDAO();
    Products product = productDAO.getProductById(Integer.parseInt(productId));
    List<Products> randomProducts = productDAO.getFeaturedProducts(8);
%>
<h2>Product Detail</h2>

<% if (product != null) { %>
    <div class="product-detail">
    <img class="product-image" src="images/<%= product.getImage() %>" alt="<%= product.getProductName() %>">

    <div class="detail-info">
        <h3 class="detail-title"><%= product.getProductName() %></h3>

        <p class="detail-description"><strong>Description:</strong> <%= product.getDescription() %></p>

        <p class="detail-price"><strong>Price:</strong> <%= String.format("%,.0f", product.getPrice()) %> VND</p>

        <p class="detail-stock"><strong>Stock:</strong> <%= product.getStock() %></p>
        
<form action="Sv_addToCart" method="post">
    <input type="hidden" name="productID" value="<%= product.getProductID() %>">
    <label for="quantity">Quantity:</label>
    <input type="number" id="quantity" name="quantity" min="1" value="1" class="cart-input" required>

    <input type="submit" value="Add to Cart" class="add-cart-btn">
</form>



    </div>
</div>


    <h3>Other Products You May Like:</h3>
    <div class="product-list">
        <% for (Products p : randomProducts) { %>
            <div class="product">
                <a href="ProductDetail.jsp?id=<%= p.getProductID() %>">
                    <img src="images/<%= p.getImage() %>" alt="<%= p.getProductName() %>" />
                </a>
                <div class="product-title">
                    <a href="ProductDetail.jsp?id=<%= p.getProductID() %>"><%= p.getProductName() %></a>
                </div>
                <div class="product-price">
                    <%= String.format("%,.0f", p.getPrice()) %> VND
                </div>
                <form action="CartServlet" method="post">
                    <input type="hidden" name="productID" value="<%= p.getProductID() %>">
                    <input type="hidden" name="productName" value="<%= p.getProductName() %>">
                    <input type="hidden" name="price" value="<%= p.getPrice() %>">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>
        <% } %>
    </div>
<% } else { %>
    <p>Product not found!</p>
<% } %>

  <%@ include file="footer.jsp" %>  
</body>
</html> 

