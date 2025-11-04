<%-- 
    Document   : Admin_EditProduct
    Created on : Apr 16, 2025, 2:27:36 PM
    Author     : Admin
--%>

<%@page import="connect.Products"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Admin_EditProduct.css"/>
        <title>Edit Product</title>
    </head>
        <%
    Products p = (Products) request.getAttribute("product");
    %>

    <body>
        <%@include file="Admin_header.jsp" %>
        <div class="body-constraint"  >  
            <h2>Edit Product</h2>
            <form action="Sv_AdminEditProduct" method="post" enctype="multipart/form-data">
                <input type="hidden" name="productID" value="<%= p.getProductID() %>">

                <label>Product Name:</label>
                <input type="text" name="productName" value="<%= p.getProductName() %>" required>

                <label>Price:</label>
                <input type="number" step="0.01" name="price" value="<%= p.getPrice() %>" required>

                <label>Description:</label>
                <textarea name="description" rows="4" required><%= p.getDescription() %></textarea>

                <label>Stock:</label>
                <input type="number" name="stock" value="<%= p.getStock() %>" required>

                <label>Image (leave blank to keep current):</label>
                <input type="file" name="image">

                <button type="submit">Save Changes</button>
            </form>

            <div class="back-link">
                <a href="Sv_AdminProductList">← Back to Product List</a>
            </div>
        </div>
        <%@include file="Admin_footer.jsp" %>
    </body>
</html>
