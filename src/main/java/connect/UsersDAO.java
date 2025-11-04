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
public class UsersDAO {
    private Connection conn;

    public UsersDAO() {
        conn = DBConnection.getConnection();
    }

    // Lấy thông tin user theo ID
    public Users getUserById(int userID) {
    Users user = null;
    String sql = "SELECT * FROM users WHERE userID = ?";

    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, userID);
        try (ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                user = new Users();
                user.setUserID(rs.getInt("userID"));
                user.setUsername(rs.getString("username"));
                user.setPassword(rs.getString("password"));
                user.setFullName(rs.getString("fullName"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setAddress(rs.getString("address"));
                user.setRole(rs.getString("role"));
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return user;
    }
    
    //lấy list users
    public List<Users> getAllUsers() {
    List<Users> list = new ArrayList<>();
    String sql = "SELECT * FROM users";

    try (PreparedStatement stmt = conn.prepareStatement(sql);
         ResultSet rs = stmt.executeQuery()) {
        while (rs.next()) {
            Users user = new Users();
            user.setUserID(rs.getInt("userID"));
            user.setUsername(rs.getString("username"));
            user.setPassword(rs.getString("password"));
            user.setFullName(rs.getString("fullName"));
            user.setEmail(rs.getString("email"));
            user.setPhone(rs.getString("phone"));
            user.setAddress(rs.getString("address"));
            user.setRole(rs.getString("role"));
            list.add(user);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }

    return list;
}
    
    //Xoá users
    public void deleteUser(int userID) {
    String sql = "DELETE FROM users WHERE userID = ?";
    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, userID);
        stmt.executeUpdate();
    } catch (SQLException e) {
        e.printStackTrace();
    }
}

    // Đăng ký tài khoản mới
    public boolean registerUser(Users user) {
    String sql = "INSERT INTO users (username, password, email, fullName, phone, address, role) VALUES (?, ?, ?, ?, ?, ?, ?)";

    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
        String hashedPassword = HashPassword.hashPassword(user.getPassword());
        stmt.setString(1, user.getUsername());
        stmt.setString(2, hashedPassword);
        stmt.setString(3, user.getEmail());
        stmt.setString(4, user.getFullName());
        stmt.setString(5, user.getPhone());
        stmt.setString(6, user.getAddress());
        stmt.setString(7, user.getRole());
        return stmt.executeUpdate() > 0;
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
}

    // Kiểm tra đăng nhập
    public boolean checkLogin(String username, String password) {
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, username);
            stmt.setString(2, password);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    //Update information 
    public boolean updateUser(int userID, String fullName, String email, String phone, String address) {
        String sql = "UPDATE users SET fullName=?, email=?, phone=?, address=? WHERE userID=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, fullName);
            stmt.setString(2, email);
            stmt.setString(3, phone);
            stmt.setString(4, address);
            stmt.setInt(5, userID);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean updateUser(Users user) {
    String sql = "UPDATE users SET fullName = ?, email = ?, phone = ?, address = ?, role = ? WHERE userID = ?";
    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, user.getFullName());
        stmt.setString(2, user.getEmail());
        stmt.setString(3, user.getPhone());
        stmt.setString(4, user.getAddress());
        stmt.setString(5, user.getRole());
        stmt.setInt(6, user.getUserID());

        return stmt.executeUpdate() > 0;
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
}

    
}
