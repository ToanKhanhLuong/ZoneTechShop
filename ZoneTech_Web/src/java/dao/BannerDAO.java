package dao;

import dal.DBContext;
import entity.Banner;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BannerDAO extends DBContext {

    private Connection conn;

    // public BannerDAO() {
    // try {
    // this.conn = DBContext.getConnection();
    // } catch (Exception e) {
    // e.printStackTrace();
    // }
    // }
    public List<Banner> getAllBanners() {
        List<Banner> list = new ArrayList<>();
        String sql = "SELECT * FROM Banners";
        try (PreparedStatement ps = connection.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Banner b = new Banner();
                b.setBanner_id(rs.getInt("banner_id"));
                b.setName(rs.getString("name"));
                b.setImage_url(rs.getString("image_url"));
                b.setDescription(rs.getString("description"));
                b.setPosition(rs.getString("position"));
                b.setIs_active(rs.getBoolean("is_active"));
                b.setStart_date(rs.getTimestamp("start_date"));
                b.setEnd_date(rs.getTimestamp("end_date"));
                b.setCreated_at(rs.getTimestamp("created_at"));
                b.setUpdated_at(rs.getTimestamp("updated_at"));
                list.add(b);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Thêm mới banner
    public boolean addBanner(Banner banner) {
        String sql = "INSERT INTO Banners (name, image_url, description, position, is_active, start_date, end_date, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, GETDATE(), GETDATE())";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, banner.getName());
            ps.setString(2, banner.getImage_url());
            ps.setString(3, banner.getDescription());
            ps.setString(4, banner.getPosition());
            ps.setBoolean(5, banner.isIs_active());
            ps.setTimestamp(6, banner.getStart_date());
            ps.setTimestamp(7, banner.getEnd_date());
            int affected = ps.executeUpdate();
            return affected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Cập nhật banner
    public boolean updateBanner(Banner banner) {
        String sql = "UPDATE Banners SET name=?, image_url=?, description=?, position=?, is_active=?, start_date=?, end_date=?, updated_at=GETDATE() WHERE banner_id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, banner.getName());
            ps.setString(2, banner.getImage_url());
            ps.setString(3, banner.getDescription());
            ps.setString(4, banner.getPosition());
            ps.setBoolean(5, banner.isIs_active());
            ps.setTimestamp(6, banner.getStart_date());
            ps.setTimestamp(7, banner.getEnd_date());
            ps.setInt(8, banner.getBanner_id());
            int affected = ps.executeUpdate();
            return affected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Lấy banner theo id
    public Banner getBannerById(int id) {
        String sql = "SELECT * FROM Banners WHERE banner_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Banner b = new Banner();
                    b.setBanner_id(rs.getInt("banner_id"));
                    b.setName(rs.getString("name"));
                    b.setImage_url(rs.getString("image_url"));
                    b.setDescription(rs.getString("description"));
                    b.setPosition(rs.getString("position"));
                    b.setIs_active(rs.getBoolean("is_active"));
                    b.setStart_date(rs.getTimestamp("start_date"));
                    b.setEnd_date(rs.getTimestamp("end_date"));
                    b.setCreated_at(rs.getTimestamp("created_at"));
                    b.setUpdated_at(rs.getTimestamp("updated_at"));
                    return b;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Lấy banner theo position (chỉ lấy banner đang active và trong thời gian hiệu
    // lực)
    public Banner getBannerByPosition(int position) {
        String sql = "SELECT * FROM Banners WHERE position = ? AND is_active = 1 AND start_date <= GETDATE() AND end_date >= GETDATE() ORDER BY updated_at DESC, created_at DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, String.valueOf(position));
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Banner b = new Banner();
                    b.setBanner_id(rs.getInt("banner_id"));
                    b.setName(rs.getString("name"));
                    b.setImage_url(rs.getString("image_url"));
                    b.setDescription(rs.getString("description"));
                    b.setPosition(rs.getString("position"));
                    b.setIs_active(rs.getBoolean("is_active"));
                    b.setStart_date(rs.getTimestamp("start_date"));
                    b.setEnd_date(rs.getTimestamp("end_date"));
                    b.setCreated_at(rs.getTimestamp("created_at"));
                    b.setUpdated_at(rs.getTimestamp("updated_at"));
                    return b;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Xóa banner theo id (xóa cả các sản phẩm đã gán)
    public boolean deleteBanner(int id) {
        String deleteBannerProducts = "DELETE FROM Banner_Products WHERE banner_id = ?";
        String deleteBanner = "DELETE FROM Banners WHERE banner_id = ?";
        try (PreparedStatement ps1 = connection.prepareStatement(deleteBannerProducts); PreparedStatement ps2 = connection.prepareStatement(deleteBanner)) {
            // Xóa các liên kết sản phẩm trước
            ps1.setInt(1, id);
            ps1.executeUpdate();
            // Sau đó xóa banner
            ps2.setInt(1, id);
            int affected = ps2.executeUpdate();
            return affected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Thêm sản phẩm vào banner
    public void addProductToBanner(int bannerId, int productId) {
        String sql = "INSERT INTO Banner_Products (banner_id, product_id) VALUES (?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, bannerId);
            ps.setInt(2, productId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Xóa sản phẩm khỏi banner
    public void removeProductFromBanner(int bannerId, int productId) {
        String sql = "DELETE FROM Banner_Products WHERE banner_id = ? AND product_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, bannerId);
            ps.setInt(2, productId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Kiểm tra sản phẩm đã thuộc banner nào chưa
    public boolean isProductInAnyBanner(int productId) {
        String sql = "SELECT COUNT(*) FROM Banner_Products WHERE product_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Có thể bổ sung các hàm: getBannerById(), addBanner(), updateBanner(),
    // deleteBanner() sau
}
