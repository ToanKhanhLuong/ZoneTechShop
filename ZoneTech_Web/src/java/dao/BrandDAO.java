package dao;

import dal.DBContext;
import entity.Brand;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BrandDAO extends DBContext {

    public List<Brand> getAllBrands() {
        List<Brand> brandList = new ArrayList<>();
        String query = "SELECT brand_id, name, description FROM Brand";
        
        try (PreparedStatement ps = connection.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                brandList.add(new Brand(
                    rs.getInt("brand_id"),
                    rs.getString("name"),
                    rs.getString("description")
                ));
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllBrands: " + e.getMessage());
        }
        return brandList;
    }

    // Test method
    public static void main(String[] args) {
        BrandDAO dao = new BrandDAO();
        List<Brand> brands = dao.getAllBrands();
        for (Brand brand : brands) {
            System.out.println(brand.getBrand_id() + ": " + brand.getName() + " - " + brand.getDescription());
        }
    }
} 