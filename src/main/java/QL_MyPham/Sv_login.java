/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package QL_MyPham;

import connect.CartUtils;
import connect.DBConnection;
import connect.Users;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.mindrot.jbcrypt.BCrypt;

/**
 *
 * @author Admin
 */
@WebServlet(name = "Sv_login", urlPatterns = {"/Login"})
public class Sv_login extends HttpServlet {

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
            out.println("<title>Servlet Sv_login</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet Sv_login at " + request.getContextPath() + "</h1>");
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
    String user = request.getParameter("name");
    String pass = request.getParameter("pass");
    String select = request.getParameter("select");

    HttpSession session = request.getSession();
    Connection con = null;
    try {
        con = DBConnection.getConnection();
        String sql = "SELECT userID, username, password, role, fullName, email, phone, address FROM Users WHERE username=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, user);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            int userID = rs.getInt("userID"); 
            String hashedPassword = rs.getString("password");
            String role = rs.getString("role");

            if (BCrypt.checkpw(pass, hashedPassword)) {
                if ((select.equalsIgnoreCase("Admin") && role.equalsIgnoreCase("admin")) ||
                    (select.equalsIgnoreCase("Customer") && role.equalsIgnoreCase("customer"))) {
                    
    Users u = new Users();
    u.setUserID(userID);
    u.setUsername(user);
    u.setRole(role);
    u.setFullName(rs.getString("fullName"));
    u.setEmail(rs.getString("email"));
    u.setPhone(rs.getString("phone"));
    u.setAddress(rs.getString("address"));

    session.setAttribute("user", u); 
    session.setAttribute("userID", userID);
    session.setAttribute("username", user);
    session.setAttribute("select", role.equalsIgnoreCase("admin") ? "Admin" : "Customer");

    
    CartUtils.updateCartSize(request);

    if (role.equalsIgnoreCase("admin")) {
        request.getRequestDispatcher("Admin_home.jsp").forward(request, response);
    } else {
        request.getRequestDispatcher("Home.jsp").forward(request, response);
    }
    return;
                }
            }
        }
        request.setAttribute("Error.", "Error. Something went wrong.");
        request.getRequestDispatcher("Login.jsp").forward(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("Error.", "Error. Something went wrong.");
        request.getRequestDispatcher("Login.jsp").forward(request, response);
    } finally {
        DBConnection.closeConnection(con);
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
