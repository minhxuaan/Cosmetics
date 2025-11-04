<%-- 
    Document   : Cart
    Created on : Apr 9, 2025, 4:07:04 PM
    Author     : Admin
--%>

<%@page import="connect.CartItem"%>
<%@page import="connect.Cart"%>
<%@page import="connect.Products"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="Cart.css"/>
        <title>Your Cart</title>
    </head>
    <body>
     <%@ include file="header.jsp" %> 
     
    <div class="cart-container">
    <h2>🛒 Your Cart</h2>
    
    <%
    List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
    double totalPrice = 0;
    if (cartItems != null && !cartItems.isEmpty()) {
        for (CartItem item : cartItems) {
            Cart c = item.getCart();
            Products p = item.getProduct();
            
            totalPrice += p.getPrice() * c.getQuantity();
%>
    <div class="cart-item">
        <a href="ProductDetail.jsp?id=<%= p.getProductID() %>">
            <img src="images/<%= p.getImage() %>" width="100" />
        </a>
        <h3>
            <a href="ProductDetail.jsp?id=<%= p.getProductID() %>" style="text-decoration: none; color: black;">
                <%= p.getProductName() %>
            </a>
        </h3>
            <p>Price: <%= String.format("%,.0f", p.getPrice()) %> VND</p>

        <form action="Sv_UpdateCart" method="post" class="cart-form">
            <input type="hidden" name="cartID" value="<%= c.getCartID() %>" />
            <input type="hidden" name="quantity" id="quantity-<%= c.getCartID() %>" value="<%= c.getQuantity() %>" />
            
            <div class="quantity-controls">
                <button type="button" onclick="updateQuantity(<%= c.getCartID() %>, -1)">➖</button>
                <span id="displayQuantity-<%= c.getCartID() %>"><%= c.getQuantity() %></span>
                <button type="button" onclick="updateQuantity(<%= c.getCartID() %>, 1)">➕</button>
            </div>
        </form>

            <form action="Sv_DeleteCart" method="get" style="margin-top: 5px;" class="cart-form">
                <input type="hidden" name="cartID" value="<%= c.getCartID() %>"/>
                <button type="submit" class="delete-btn">Delete 🗑️</button>
            </form>
        </div>
        
<%
        }
%>
    <div class="total-price">
            <h3 style="text-align: right;">🧾 Total: <%= String.format("%,.0f", totalPrice) %> VND</h3>
        </div>
    <form action="Sv_BuyNow" method="post" style="text-align: right; margin-top: 20px;">
    <button type="submit" class="buy-now-btn">🛍️ Buy Now</button>
</form>
            <script>
    function updateTotal() {
        const checkboxes = document.querySelectorAll('.select-checkbox');
        let total = 0;

        checkboxes.forEach((cb, index) => {
            if (cb.checked) {
                const price = parseFloat(document.getElementsByClassName("price")[index].value);
                const quantity = parseInt(document.getElementsByClassName("quantity")[index].value);
                total += price * quantity;
            }
        });

        document.getElementById("calculatedTotal").innerText = total.toLocaleString('vi-VN');
    }

    function updateQuantity(cartID, delta) {
        const input = document.getElementById("quantity-" + cartID);
        const display = document.getElementById("displayQuantity-" + cartID);

        let quantity = parseInt(input.value) + delta;
        if (quantity < 1) quantity = 1;

        input.value = quantity;
        display.innerText = quantity;

        // Submit form
        input.form.submit();
    }
    </script>
    <%
    }else {
%>
    <p>Your cart is empty.</p>
<%
    }
%>
    </div>
<%@ include file="footer.jsp" %>
</body>
</html>
