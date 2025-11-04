/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package QL_MyPham;

import connect.Cart;
import connect.CartDAO;
import connect.Order;
import connect.OrderDAO;
import connect.OrderDetail;
import connect.ProductDAO;
import connect.Products;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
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
@WebServlet(name = "Sv_BuyNow", urlPatterns = {"/Sv_BuyNow"})
public class Sv_BuyNow extends HttpServlet {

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
            out.println("<title>Servlet Sv_BuyNow</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet Sv_BuyNow at " + request.getContextPath() + "</h1>");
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
        processRequest(request, response);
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
        //processRequest(request, response);
        int userID = (int) request.getSession().getAttribute("userID");

        CartDAO cartDAO = new CartDAO();
        List<Cart> cartList = cartDAO.getCartByUserId(userID);

        if (cartList == null || cartList.isEmpty()) {
            response.sendRedirect("cart.jsp"); // 
            return;
        }

        ProductDAO productDAO = new ProductDAO();
        double total = 0;

        for (Cart cart : cartList) {
            Products p = productDAO.getProductById(cart.getProductID());
            total += p.getPrice() * cart.getQuantity();
        }

        Order order = new Order();
        order.setUserID(userID);
        order.setTotal(total);
        order.setStatus("Pending");

        OrderDAO orderDAO = new OrderDAO();
        int orderID = orderDAO.addOrderReturnID(order); //

        if (orderID > 0) {
            for (Cart cart : cartList) {
                Products p = productDAO.getProductById(cart.getProductID());

                OrderDetail detail = new OrderDetail();
                detail.setOrderID(orderID);
                detail.setProductID(cart.getProductID());
                detail.setQuantity(cart.getQuantity());
                detail.setPrice(p.getPrice());

                orderDAO.addOrderDetail(detail); 
            }

            cartDAO.clearCartByUser(userID);
            
            response.sendRedirect("order-success.jsp?orderID=" + orderID);
        } else {
            response.sendRedirect("Home.jsp");
        }
    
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
