/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package connect;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author Admin
 */
public class OrderDetailDAO {
    private Connection conn;

    public OrderDetailDAO() {
        conn = DBConnection.getConnection();
    }

    public List<OrderDetail> getOrderDetailsByOrderId(int orderId) {
    List<OrderDetail> list = new ArrayList<>();
    String sql = "SELECT od.*, p.productName, p.image " +
                 "FROM OrderDetails od " +
                 "JOIN Products p ON od.productID = p.productID " +
                 "WHERE od.orderID = ?";
    try {
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, orderId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            OrderDetail detail = new OrderDetail();
            detail.setOrderDetailID(rs.getInt("orderDetailID"));
            detail.setOrderID(rs.getInt("orderID"));
            detail.setProductID(rs.getInt("productID"));
            detail.setQuantity(rs.getInt("quantity"));
            detail.setPrice(rs.getDouble("price"));

            // Gán thêm thông tin sản phẩm
            detail.setProductName(rs.getString("productName"));
            detail.setImage(rs.getString("image"));

            list.add(detail);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}



    // Thêm chi tiết đơn hàng mới
    public boolean insertOrderDetail(OrderDetail detail) {
        String sql = "INSERT INTO OrderDetails (orderID, productID, quantity, price) VALUES (?, ?, ?, ?)";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, detail.getOrderID());
            ps.setInt(2, detail.getProductID());
            ps.setInt(3, detail.getQuantity());
            ps.setDouble(4, detail.getPrice());
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Cập nhật số lượng sản phẩm trong chi tiết đơn hàng
    public boolean updateOrderDetail(OrderDetail detail) {
        String sql = "UPDATE OrderDetails SET quantity = ?, price = ? WHERE orderDetailID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, detail.getQuantity());
            ps.setDouble(2, detail.getPrice());
            ps.setInt(3, detail.getOrderDetailID());
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Xóa chi tiết đơn hàng
    public boolean deleteOrderDetail(int orderDetailID) {
        String sql = "DELETE FROM OrderDetails WHERE orderDetailID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, orderDetailID);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
