package prj4;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CartItemDao extends BaseDao {
    /**
     * 添加购物车商品
     */
    public int CreateCartItemDao(String name, String price, String quantity, String image) throws SQLException {
        String sql = "INSERT INTO cartitem (name, price, quantity, image) VALUES (?, ?, ?, ?)";
        Connection conn = getConnection();
        PreparedStatement ps = null;
        ResultSet rs = null;
        int generatedId = 0;

        try {
            ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);
            ps.setString(1, name);
            ps.setString(2, price);
            ps.setString(3, quantity);
            ps.setString(4, image);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    generatedId = rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        } finally {
            closeDB(conn, ps, rs);
        }

        return generatedId;
    }

    /**
     * 查询所有购物车商品
     */
    public List<CartItem> findAllCartItems() {
        String sql = "SELECT * FROM cartitem";
        Connection conn = getConnection();
        PreparedStatement psmt = null;
        ResultSet rs = null;
        List<CartItem> list = new ArrayList<>();

        try {
            psmt = conn.prepareStatement(sql);
            rs = psmt.executeQuery();
            while (rs.next()) {
                CartItem cartItem = new CartItem();
                cartItem.setId(String.valueOf(rs.getInt("id")));
                cartItem.setName(rs.getString("name"));
                cartItem.setPrice(rs.getDouble("price"));
                cartItem.setQuantity(rs.getInt("quantity"));
                cartItem.setImagePath(rs.getString("image"));
                list.add(cartItem);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeDB(conn, psmt, rs);
        }
        return list;
    }

    /**
     * 删除购物车商品
     */
    public int DelectCartItems(String id) {
        String sql = "DELETE FROM cartitem WHERE id=?";
        Connection conn = getConnection();
        PreparedStatement ps = null;
        int result = 0;

        try {
            ps = conn.prepareStatement(sql);
            ps.setString(1, id);
            int rows = ps.executeUpdate();
            if (rows > 0) {
                result = 1;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeDB(conn, ps, null);
        }

        return result;
    }

    /**
     * 更新购物车商品
     */
    public int UpdateCartItems(String id, String name, double price, int quantity, String image) {
        String sql = "UPDATE cartitem SET name=?, price=?, quantity=?, image=? WHERE id=?";
        Connection conn = getConnection();
        PreparedStatement ps = null;
        int result = 0;

        try {
            ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.setInt(3, quantity);
            ps.setString(4, image);
            ps.setString(5, id);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                result = 1;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeDB(conn, ps, null);
        }

        return result;
    }

    /**
     * 搜索购物车商品
     */
    public List<CartItem> searchCartItems(String keyword) {
        List<CartItem> cartItems = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = getConnection();
            String sql = "SELECT * FROM cartitem WHERE name LIKE ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");
            rs = ps.executeQuery();

            while (rs.next()) {
                CartItem item = new CartItem();
                item.setId(String.valueOf(rs.getInt("id")));
                item.setName(rs.getString("name"));
                item.setPrice(rs.getDouble("price"));
                item.setQuantity(rs.getInt("quantity"));
                item.setImagePath(rs.getString("image"));
                cartItems.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeDB(conn, ps, rs);
        }

        return cartItems;
    }
}