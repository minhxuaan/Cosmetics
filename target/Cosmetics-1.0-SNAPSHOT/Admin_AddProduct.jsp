<%-- 
    Document   : Admin_AddProduct
    Created on : Apr 13, 2025, 2:50:23 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Admin_AddProduct.css"/>
        <title>Add new product</title>
    </head>    
    <body>
        <%@include file="Admin_header.jsp" %>
        <div class="container">
            <h1>Add New Product</h1>
            <form action="Sv_AdminAddProduct" method="post" class="product-form" enctype="multipart/form-data">
               <input type="hidden" name="action" value="add">

                <label for="name">Product Name:</label>
                <input type="text" id="name" name="productName" required>

                <label for="price">Price:</label>
                <input type="number" id="price" name="price" required>

                <label for="description">Description:</label>
                <textarea id="description" name="description" rows="5" required></textarea>

                <label for="image">Image URL:</label>
                <input type="file" name="image" accept="image/*" required>

                <label for="stock">Stock Quantity:</label>
                <input type="number" id="stock" name="stock" required>

                <button type="submit">Add Product</button>
            </form>
            <a href="Sv_AdminProductList" class="back-button">Back to Product List</a>
        </div>
        <%@include file="Admin_footer.jsp" %>
    </body>
</html>
