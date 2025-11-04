<%-- 
    Document   : Admin_ManageProducts
    Created on : Apr 13, 2025, 2:18:20 PM
    Author     : Admin
--%>

<%@page import="connect.Products"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Admin_ManageProducts.css"/>
        <title>Manage Products</title>
    </head>
    <body>
        <%@include file="Admin_header.jsp" %>
        <h2>Manage Products</h2>

        <!-- Product List -->
        <div class="header-products">
            <h2>Products List</h2>
            <a href="Admin_AddProduct.jsp">
                <button class="add-product-btn">+ Add New Product</button>
            </a>
        </div>

        <div class="product-table-wrapper">
        <table border="1" cellspacing="0" cellpadding="10">
            <tr>
                <th>Name</th>
                <th>Price</th>
                <th>Description</th>
                <th>Image</th>
                <th>Stock</th>
                <th>Actions</th>
            </tr>
            <%
                List<Products> products = (List<Products>) request.getAttribute("products");
                if (products != null) {
                    for (Products p : products) {
            %>
            <tr>
                <td><%= p.getProductName() %></td>
                <td><%= String.format("%,.0f", p.getPrice()) %></td>
                <td><%= p.getDescription() %></td>
                <td><img src="images/<%= p.getImage() %>" alt="img" width="60"></td>
                <td><%= p.getStock() %></td>
                <td>
                    <!-- Edit button -->
                    <form action="Sv_AdminEditProduct?productID=<%= p.getProductID() %>" method="get" style="display:inline;">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="productID" value="<%= p.getProductID() %>">
                        <button type="submit" class="button edit">Edit</button>
                    </form>

                    <!-- Delete button -->
                    <form action="Sv_AdminDeleteProduct" method="post" style="display:inline;">
                        <input type="hidden" name="productID" value="<%= p.getProductID() %>">
                        <button type="submit" class="button delete" onclick="return confirm('Are you sure you want to delete this product?');">Delete</button>
                    </form>
                </td>
            </tr>
            <%
                    }
                }
            %>
        </table>
        </div>
        <%@include file="Admin_footer.jsp" %>
    </body>
</html>
