/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package connect;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Admin
 */
public class CartUtils {
     public static void updateCartSize(HttpServletRequest request) {
        HttpSession session = request.getSession();
        Users user = (Users) session.getAttribute("user");

        if (user != null) {
            CartDAO cartDAO = new CartDAO();
            int cartSize = cartDAO.getCartByUserId(user.getUserID()).size();
            session.setAttribute("cartSize", cartSize);
        } else {
            session.setAttribute("cartSize", 0);
        }
    }
}
