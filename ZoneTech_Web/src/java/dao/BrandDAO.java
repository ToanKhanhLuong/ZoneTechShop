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
    public Brand getBrandById(int brandId) {
        String query = "SELECT * FROM Brand WHERE brand_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, brandId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Brand(
                    rs.getInt("brand_id"),
                    rs.getString("name"),
                    rs.getString("description")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error in getBrandById: " + e.getMessage());
        }
        return null;
    }
     public boolean addBrand(Brand brand) {
        String query = "INSERT INTO Brand (name, description) VALUES (?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, brand.getName());
            ps.setString(2, brand.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addBrand: " + e.getMessage());
            return false;
        }
    }

    public boolean updateBrand(Brand brand) {
        String query = "UPDATE Brand SET name = ?, description = ? WHERE brand_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, brand.getName());
            ps.setString(2, brand.getDescription());
            ps.setInt(3, brand.getBrand_id());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateBrand: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteBrand(int brandId) {
        String query = "DELETE FROM Brand WHERE brand_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, brandId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteBrand: " + e.getMessage());
            return false;
        }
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