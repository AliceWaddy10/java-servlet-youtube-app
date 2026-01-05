package Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.CategoryBean;

public class CategoryRepository {

    // CREATE
    public int addCategory(CategoryBean obj) {
        int row = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("addCategory: connection is null");
            return 0;
        }

        // assumes `id` is AUTO_INCREMENT; we only insert name
        String sql = "INSERT INTO category (name) VALUES (?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, obj.getName());
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Category add SQL error: " + e.getMessage());
            e.printStackTrace();
        }

        return row;
    }

    // READ – one
    public CategoryBean getCategoryById(int id) {
        CategoryBean c = null;
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("getCategoryById: connection is null");
            return null;
        }

        String sql = "SELECT id, name FROM category WHERE id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    c = new CategoryBean();
                    c.setId(rs.getInt("id"));
                    c.setName(rs.getString("name"));
                }
            }
        } catch (SQLException e) {
            System.out.println("getCategoryById error: " + e.getMessage());
            e.printStackTrace();
        }

        return c;
    }

    // READ – all
    public List<CategoryBean> getAllCategories() {
        List<CategoryBean> list = new ArrayList<>();

        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("getAllCategories: connection is null");
            return list;
        }

        String sql = "SELECT id, name FROM category ORDER BY id ASC";

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                CategoryBean c = new CategoryBean();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                list.add(c);
            }
        } catch (SQLException e) {
            System.out.println("Get all categories error: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    // UPDATE
    public int updateCategory(CategoryBean obj) {
        int row = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("updateCategory: connection is null");
            return 0;
        }

        String sql = "UPDATE category SET name = ? WHERE id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, obj.getName());
            ps.setInt(2, obj.getId());
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Category update SQL error: " + e.getMessage());
            e.printStackTrace();
        }

        return row;
    }

    // DELETE
    public int deleteCategory(int id) {
        int row = 0;
        Connection con = DBConnection.getConnection();
        if (con == null) {
            System.out.println("deleteCategory: connection is null");
            return 0;
        }

        String sql = "DELETE FROM category WHERE id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            row = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Category delete SQL error: " + e.getMessage());
            e.printStackTrace();
        }

        return row;
    }
}
