<%-- 
    Document   : searchProduct
    Created on : Apr 9, 2025, 2:08:02 PM
    Author     : Admin
--%>

<%@page import="connect.ProductDAO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="connect.Products"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search</title>
        <style>
            .products-container {
                display: flex;
                flex-wrap: wrap;
                justify-content: center; 
                gap: 20px; 
                padding: 20px;
            }

            .product {
                background-color: white;
                border-radius: 15px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
                overflow: hidden;
                text-align: center;
                width: 250px;
                margin: 0px;
                padding-bottom: 15px;
                transition: transform 0.3s ease;
            }

            .product img {
                width: 100%;
                height: auto;
                border-top-left-radius: 15px;
                border-top-right-radius: 15px;
            }

            .product-title a {
                text-decoration: none;
                color: #333;
                font-weight: bold;
            }

            .product-price {
                color: #EE1C47;
                margin-top: 10px;
            }
        </style>
    </head>
    <body>
        <jsp:include page="header.jsp" />
<%
    List<Products> foundProducts = (List<Products>) request.getAttribute("searchResults");
    String keyword = (String) request.getAttribute("keyword");
%>

        <div class="container">
            <h2 style="text-align:center;">Search Results</h2>
            <div class="products-container">
                <%
                    if (!foundProducts.isEmpty()) {
                        for (Products p : foundProducts) {
                %>
                    <div class="product">
                        <a href="ProductDetail.jsp?id=<%= p.getProductID() %>">
                            <img src="images/<%= p.getImage() %>" width="150" height="150" />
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
                <%
                        }
                    } else {
                %>
                    <p style="text-align:center; color:gray;">No products found matching "<%= keyword %>"</p>
                <%
                    }
                %>
            </div>
        </div>

        <jsp:include page="footer.jsp" />
    </body>
</html>
