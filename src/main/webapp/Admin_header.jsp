<%-- 
    Document   : Admin_header
    Created on : Apr 10, 2025, 7:44:38 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    HttpSession session1 = request.getSession();
    String username = (String) session1.getAttribute("username");
    if (username == null || !"Admin".equals(session1.getAttribute("select"))) {
        response.sendRedirect("Login.jsp");
    }
%>
<div class ="content-wrapper">
<div class="admin-header">
    <div class="top-bar">
        <div class="left">
            <h1>Admin Dashboard</h1>
        </div>
        <div class="center">
            <p>Hello, <%= username %>!</p>
        </div>
        <div class="right">
            <a href="logout" class="logout-btn">Log out</a>
        </div>
    </div>

    <!-- GỘP menu vào đây -->
    <div class="admin-navbar">
        <a href="Sv_AdminProductList">Manage products</a>
        <a href="Sv_AdminUserList">Manage users</a>
        <a href="Sv_AdminManageOrders">Manage orders</a>
        <a href="Sv_AdminStatistics">View Statistics</a>
    </div>
</div>
</div>
<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
}

.admin-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background-color: #333;
    color: white;
    z-index: 1000;
    box-shadow: 0 2px 5px rgba(0,0,0,0.2);
}

.admin-header .top-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px 20px;
}

.admin-header .left h1 {
    margin: 0;
    font-size: 24px;
}

.admin-header .center {
    margin-right: 66px;
    font-size: 16px;
}

.admin-header .right .logout-btn {
    background-color: #e74c3c;
    color: white;
    padding: 8px 12px;
    border: none;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
}

.admin-navbar {
    background-color: #444;
    padding: 10px 0;
    text-align: center;
}

.admin-navbar a {
    color: white;
    margin: 0 20px;
    text-decoration: none;
    transition: color 0.3s;
}


.content-wrapper {
    padding-top: 110px; 
    padding-left: 20px;
    padding-right: 20px;
}
</style>
