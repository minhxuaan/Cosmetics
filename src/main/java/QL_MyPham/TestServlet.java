/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package QL_MyPham;

import connect.Cart;
import connect.CartDAO;
import connect.Category;
import connect.CategoryDAO;
import connect.Order;
import connect.OrderDAO;
import connect.OrderDetail;
import connect.OrderDetailDAO;
import connect.ProductDAO;
import connect.Products;
import connect.Users;
import connect.UsersDAO;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



/**
 *
 * @author Admin
 */
@WebServlet(name = "TestServlet", urlPatterns = {"/TestServlet"})
public class TestServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet TestServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet TestServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //processRequest(request, response);
         response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        out.println("<h1>TestServlet Running...</h1>");

        // Test UsersDAO
        UsersDAO usersDAO = new UsersDAO();
        Users user = usersDAO.getUserById(1);
        if (user != null) {
            out.println("<p>User: " + user.getUsername() + " - " + user.getEmail() + "</p>");
        } else {
            out.println("<p>User not found!</p>");
        }

        // Test OrderDAO
        OrderDAO orderDAO = new OrderDAO();
        List<Order> orders = orderDAO.getOrdersByUserId(1);
        if (!orders.isEmpty()) {
            for (Order order : orders) {
                out.println("<p>Order ID: " + order.getOrderID() + " - Total: $" + order.getTotal() + "</p>");
            }
        } else {
            out.println("<p>No orders found for user 1.</p>");
        }

        // Test CartDAO
        CartDAO cartDAO = new CartDAO();
        List<Cart> cartList = cartDAO.getCartByUserId(1);
        if (!cartList.isEmpty()) {
            for (Cart cart : cartList) {
                out.println("<p>Cart Item: Product ID " + cart.getProductID() + " - Quantity: " + cart.getQuantity() + "</p>");
            }
        } else {
            out.println("<p>Cart is empty for user 1.</p>");
        }
        // Test CategoryDAO
        CategoryDAO categoryDAO = new CategoryDAO();
        List<Category> categories = categoryDAO.getAllCategories();
        for (Category category : categories) {
            out.println("<p>Category: " + category.getCategoryName()+"</p>");
        }

        // Test ProductDAO
        ProductDAO productDAO = new ProductDAO();
        List<Products> products = productDAO.getAllProducts();
        for (Products product : products) {
            out.println("<p>Product: " + product.getProductName() + " - Price: " + product.getPrice()+"</p>");
        }

        // Test OrderDetailDAO
        OrderDetailDAO orderDetailDAO = new OrderDetailDAO();
        List<OrderDetail> orderDetails = orderDetailDAO.getOrderDetailsByOrderId(1);
        for (OrderDetail detail : orderDetails) {
            out.println("<p>OrderDetail - ProductID: " + detail.getProductID() + ", Quantity: " + detail.getQuantity()+"</p>");
        }
    
    }
        

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
