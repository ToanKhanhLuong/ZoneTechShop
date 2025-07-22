package control;

import dao.ProductDAO;
import dao.CategoryDAO;
import entity.Product;
import entity.Category;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;

@WebServlet(name = "ProductListControl", urlPatterns = {"/productList"})
public class ProductListControl extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        // Load all categories
        CategoryDAO categoryDAO = new CategoryDAO();
        List<Category> categoryList = categoryDAO.getAllCategories();
        request.setAttribute("categoryList", categoryList);
        
        // Load products for different categories
        ProductDAO productDAO = new ProductDAO();
        
        // Load PC GAMING products
        List<Product> pcGamingProducts = productDAO.getProductsByCategoryId(1);
        request.setAttribute("pcGamingProducts", pcGamingProducts);
        
        // Load PC VĂN PHÒNG products
        List<Product> pcVanPhongProducts = productDAO.getProductsByCategoryId(2);
        request.setAttribute("pcVanPhongProducts", pcVanPhongProducts);
        
        // Load LAPTOP GAMING products
        List<Product> laptopGamingProducts = productDAO.getProductsByCategoryId(5);
        request.setAttribute("laptopGamingProducts", laptopGamingProducts);
        
        // Load Gaming Gear products (category ID: 7)
        List<Product> gamingGearProducts = productDAO.getProductsByCategoryId(7);
        request.setAttribute("gamingGearProducts", gamingGearProducts);
        
        // Load Linh kiện điện tử products (category ID: 6)
        List<Product> linhKienProducts = productDAO.getProductsByCategoryId(6);
        request.setAttribute("linhKienProducts", linhKienProducts);
        
        // Load PC Workstation products (category ID: 3)
        List<Product> pcWorkstationProducts = productDAO.getProductsByCategoryId(3);
        request.setAttribute("pcWorkstationProducts", pcWorkstationProducts);
        
        // Load top 5 newest products
        List<Product> newestProducts = productDAO.getTop5NewestProducts();
        request.setAttribute("newestProducts", newestProducts);
        
        //Cookie của HomePage
        Cookie[] cookies = request.getCookies();
        List<Product> recentlyViewed = new ArrayList<>();

        System.out.println("=== PRODUCTLIST COOKIE DEBUG ===");
        System.out.println("Total cookies found: " + (cookies != null ? cookies.length : 0));
        
        if (cookies != null) {
            for (Cookie c : cookies) {
                System.out.println("Cookie name: " + c.getName() + ", value: " + c.getValue());
                if (c.getName().equals("viewedProducts")) {
                    String[] ids = c.getValue().split("-");
                    System.out.println("Found viewedProducts cookie with " + ids.length + " IDs");
                    
                    // Chỉ lấy 4 sản phẩm gần nhất
                    int count = 0;
                    int maxProducts = 4;
                    
                    for (String id : ids) {
                        if (count >= maxProducts) break; // Dừng sau khi đã lấy 4 sản phẩm
                        
                        System.out.println("Processing ID: " + id);
                        try {
                            Product p = productDAO.getProductById(Integer.parseInt(id));
                            if (p != null) {
                                System.out.println("Successfully loaded product: " + p.getName());
                                recentlyViewed.add(p);
                                count++;
                            } else {
                                System.out.println("Product ID " + id + " not found in DB");
                            }
                        } catch (NumberFormatException e) {
                            System.out.println("Invalid product ID format: " + id);
                        } catch (Exception e) {
                            System.out.println("Error loading product ID " + id + ": " + e.getMessage());
                        }
                    }
                }
            }
        }
        
        System.out.println("Recently viewed count: " + recentlyViewed.size());
        System.out.println("================================");
        
        request.setAttribute("recentlyViewed", recentlyViewed);

        // Debug logging
        System.out.println("Number of PC GAMING products loaded: " + pcGamingProducts.size());
        for (Product product : pcGamingProducts) {
            System.out.println("Product: " + product.getName() + ", Price: " + product.getPrice());
        }

        // Forward the request to HomePage.jsp
        request.getRequestDispatcher("HomePage.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Product List Control Servlet";
    }
}
