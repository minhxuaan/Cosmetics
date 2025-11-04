/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package connect;
import java.sql.*;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
/**
 *
 * @author Admin
 */
public class OrderDAO {
    private Connection conn;

    public OrderDAO() {
        conn = DBConnection.getConnection();
    }

    // Lấy danh sách đơn hàng của 1 user
    public List<Order> getOrdersByUserId(int userID) {
        List<Order> orderList = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE userID = ?";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userID);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order();
                    order.setOrderID(rs.getInt("orderID"));
                    order.setUserID(rs.getInt("userID"));
                    order.setOrderDate(rs.getTimestamp("orderDate"));
                    order.setTotal(rs.getDouble("total"));
                    order.setStatus(rs.getString("status"));
                    orderList.add(order);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orderList;
    }
    
    //Lấy toàn bộ danh sách đơn hàng
    public List<Order> getAllOrders() {
    List<Order> orderList = new ArrayList<>();
    String sql = "SELECT * FROM orders ORDER BY orderDate DESC";

    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
        ResultSet rs = stmt.executeQuery();
        while (rs.next()) {
            Order order = new Order();
            order.setOrderID(rs.getInt("orderID"));
            order.setUserID(rs.getInt("userID"));
            order.setOrderDate(rs.getTimestamp("orderDate"));
            order.setTotal(rs.getDouble("total"));
            order.setStatus(rs.getString("status"));
            orderList.add(order);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }

    return orderList;
}
    // Thêm đơn hàng mới
    public boolean addOrder(Order order) {
        String sql = "INSERT INTO orders (userID, total, status) VALUES (?, ?, ?)";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, order.getUserID());
            stmt.setDouble(2, order.getTotal());
            stmt.setString(3, order.getStatus());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Cập nhật trạng thái đơn hàng
    public boolean updateOrderStatus(int orderID, String status) {
        String sql = "UPDATE orders SET status = ? WHERE orderID = ?";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, orderID);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Xóa đơn hàng
    public boolean deleteOrder(int orderID) {
        String sql = "DELETE FROM orders WHERE orderID = ?";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, orderID);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    //lấy ID vừa insert
    public int addOrderReturnID(Order order) {
    String sql = "INSERT INTO orders (userID, total, status) VALUES (?, ?, ?)";
    try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
        stmt.setInt(1, order.getUserID());
        stmt.setDouble(2, order.getTotal());
        stmt.setString(3, order.getStatus());

        int affected = stmt.executeUpdate();
        if (affected > 0) {
            ResultSet rs = stmt.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1); // lấy orderID
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return -1;
}
    
    
    public boolean addOrderDetail(OrderDetail detail) {
    String sql = "INSERT INTO OrderDetails (orderID, productID, quantity, price) VALUES (?, ?, ?, ?)";
    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, detail.getOrderID());
        stmt.setInt(2, detail.getProductID());
        stmt.setInt(3, detail.getQuantity());
        stmt.setDouble(4, detail.getPrice());
        return stmt.executeUpdate() > 0;
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
}
    
    //Thống kê theo tháng
    public Map<String, Double> getMonthlyRevenue() {
    Map<String, Double> revenueMap = new LinkedHashMap<>();

    // Danh sách tháng tiếng Anh
    String[] monthNames = {
        "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
    };

    // Gán mặc định 12 tháng với doanh thu = 0
    for (String monthName : monthNames) {
        revenueMap.put(monthName, 0.0);
    }

    String sql = "SELECT MONTH(orderDate) AS month, SUM(total) AS revenue FROM orders GROUP BY MONTH(orderDate)";

    try (PreparedStatement stmt = conn.prepareStatement(sql);
         ResultSet rs = stmt.executeQuery()) {
        while (rs.next()) {
            int month = rs.getInt("month"); // từ 1 đến 12
            double revenue = rs.getDouble("revenue");
            String monthLabel = monthNames[month - 1]; // tháng tiếng Anh
            revenueMap.put(monthLabel, revenue); // cập nhật lại
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }

    return revenueMap;
}

    //Thống kê theo năm
    public Map<String, Double> getYearlyRevenue() {
    Map<String, Double> revenueMap = new LinkedHashMap<>();
    String sql = "SELECT YEAR(orderDate) AS year, SUM(total) AS revenue " +
                 "FROM Orders " +
                 "GROUP BY YEAR(orderDate) " +
                 "ORDER BY YEAR(orderDate)";

    try (PreparedStatement stmt = conn.prepareStatement(sql);
         ResultSet rs = stmt.executeQuery()) {
        
        while (rs.next()) {
            String year = rs.getString("year");
            double revenue = rs.getDouble("revenue");
            revenueMap.put("Year " + year, revenue);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }

    return revenueMap;
}
}
