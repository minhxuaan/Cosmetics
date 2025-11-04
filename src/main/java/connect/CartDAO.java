/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package connect;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author Admin
 */
public class CartDAO {
    private Connection conn;

    public CartDAO() {
        conn = DBConnection.getConnection();
    }

    // Lấy danh sách giỏ hàng của 1 user
    public List<Cart> getCartByUserId(int userID) {
        List<Cart> cartList = new ArrayList<>();
        String sql = "SELECT * FROM cart WHERE userID = ?";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userID);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Cart cart = new Cart();
                    cart.setCartID(rs.getInt("cartID"));
                    cart.setUserID(rs.getInt("userID"));
                    cart.setProductID(rs.getInt("productID"));
                    cart.setQuantity(rs.getInt("quantity"));
                    cartList.add(cart);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return cartList;
    }

    // Thêm sản phẩm vào giỏ hàng
    public boolean addToCart(Cart cart) {
        String sql = "INSERT INTO cart (userID, productID, quantity) VALUES (?, ?, ?)";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, cart.getUserID());
            stmt.setInt(2, cart.getProductID());
            stmt.setInt(3, cart.getQuantity());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Cập nhật số lượng sản phẩm trong giỏ hàng
    public boolean updateCart(Cart cart) {
        String sql = "UPDATE cart SET quantity = ? WHERE cartID = ?";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, cart.getQuantity());
            stmt.setInt(2, cart.getCartID());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Xóa sản phẩm khỏi giỏ hàng
    public boolean deleteCartItem(int cartID) {
        String sql = "DELETE FROM cart WHERE cartID = ?";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, cartID);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    //Update số lượng
    public Cart getCartById(int cartID) {
    String sql = "SELECT * FROM cart WHERE cartID = ?";
    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, cartID);
        try (ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                Cart cart = new Cart();
                cart.setCartID(rs.getInt("cartID"));
                cart.setUserID(rs.getInt("userID"));
                cart.setProductID(rs.getInt("productID"));
                cart.setQuantity(rs.getInt("quantity"));
                return cart;
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return null;
}
    // thêm sản phẩm vào giỏ
    public Cart getCartByUserAndProduct(int userID, int productID) {
    String sql = "SELECT * FROM cart WHERE userID = ? AND productID = ?";
    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, userID);
        stmt.setInt(2, productID);
        try (ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                Cart cart = new Cart();
                cart.setCartID(rs.getInt("cartID"));
                cart.setUserID(rs.getInt("userID"));
                cart.setProductID(rs.getInt("productID"));
                cart.setQuantity(rs.getInt("quantity"));
                return cart;
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return null;
}
    
    // Xóa toàn bộ sản phẩm khỏi giỏ hàng của 1 user
public boolean clearCartByUser(int userID) {
    String sql = "DELETE FROM cart WHERE userID = ?";

    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, userID);
        return stmt.executeUpdate() > 0;
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
}
}


