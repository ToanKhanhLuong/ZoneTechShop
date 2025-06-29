package dao;

import dal.DBContext;
import entity.Category;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAO extends DBContext {

    public List<Category> getAllCategories() {
        List<Category> categoryList = new ArrayList<>();
        String query = "SELECT category_id, name FROM Category";
        
        try (PreparedStatement ps = connection.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                categoryList.add(new Category(
                    rs.getInt("category_id"),
                    rs.getString("name")
                ));
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllCategories: " + e.getMessage());
        }
        return categoryList;
    }

    public Category getCategoryById(int id) {
        String query = "SELECT category_id, name FROM Category WHERE category_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Category(rs.getInt("category_id"), rs.getString("name"));
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getCategoryById: " + e.getMessage());
        }
        return null;
    }

    // You might want to add a main method for testing here later if needed
    public static void main(String[] args) {
//         Example of how to use it:
         CategoryDAO dao = new CategoryDAO();
         List<Category> categories = dao.getAllCategories();
         for (Category cat : categories) {
             System.out.println(cat.getCategory_id() + ": " + cat.getName());
         }
    }
}
