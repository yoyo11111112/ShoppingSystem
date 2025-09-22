package prj23;

import java.sql.*;

public class UserDAO {
    private static final String URL = "jdbc:mysql://localhost:3306/ty_db?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";  // 替换为你的数据库用户名
    private static final String PASSWORD = "123456";  // 替换为你的数据库密码

    // 检查邮箱是否已存在
    public boolean isEmailExists(String email) throws SQLException {
        System.out.println("[DEBUG] 检查邮箱: " + email);

        String sql = "SELECT email FROM users WHERE email = ?";
        System.out.println("[DEBUG] 执行SQL: " + sql);

        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email);
            System.out.println("[DEBUG] 设置参数: " + email);

            try (ResultSet rs = stmt.executeQuery()) {
                boolean exists = rs.next();
                System.out.println("[DEBUG] 查询结果: " + exists);
                return exists;
            } catch (SQLException e) {
                System.err.println("[ERROR] 查询邮箱时出错: " + e.getMessage());
                throw e;
            }
        }
    }

    // 插入用户数据
    public boolean insertUser(User user) throws SQLException {
        String sql = "INSERT INTO users (email, password, gender, city) VALUES (?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, user.getEmail());
            stmt.setString(2, user.getPassword());
            stmt.setString(3, user.getGender());
            stmt.setString(4, user.getCity());

            return stmt.executeUpdate() > 0;
        }
    }
}