package com.ecommerce.controller;

import com.ecommerce.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

// Product model class (simple POJO)
class Product {
    private int id;
    private String name;
    private double price;
    private String description;
    private int stock;
    private String image; // optional

    public Product(int id, String name, double price, String description, int stock, String image) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.description = description;
        this.stock = stock;
        this.image = image;
    }

    // Getters
    public int getId() { return id; }
    public String getName() { return name; }
    public double getPrice() { return price; }
    public String getDescription() { return description; }
    public int getStock() { return stock; }
    public String getImage() { return image; }
}

public class ProductController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("view".equals(action)) {
            viewProduct(request, response);
        } else if ("search".equals(action)) {
            searchProducts(request, response);
        } else {
            response.sendRedirect("products.jsp?error=InvalidAction");
        }
    }

    // ================== VIEW PRODUCT ==================
    private void viewProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String productIdStr = request.getParameter("id");

        if (productIdStr == null || productIdStr.isEmpty()) {
            response.sendRedirect("products.jsp?error=ProductNotFound");
            return;
        }

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM products WHERE id = ?")) {

            stmt.setInt(1, Integer.parseInt(productIdStr));

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Product product = new Product(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getDouble("price"),
                            rs.getString("description"),
                            rs.getInt("stock"),
                            rs.getString("image")
                    );
                    request.setAttribute("product", product);
                    request.getRequestDispatcher("product-detail.jsp").forward(request, response);
                } else {
                    response.sendRedirect("products.jsp?error=ProductNotFound");
                }
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("products.jsp?error=InvalidProductId");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("products.jsp?error=ServerError");
        }
    }

    // ================== SEARCH PRODUCTS ==================
    private void searchProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String query = request.getParameter("query");

        if (query == null || query.trim().isEmpty()) {
            response.sendRedirect("products.jsp?error=EmptySearchQuery");
            return;
        }

        List<Product> products = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM products WHERE name LIKE ?")) {

            stmt.setString(1, "%" + query + "%");

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Product product = new Product(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getDouble("price"),
                            rs.getString("description"),
                            rs.getInt("stock"),
                            rs.getString("image")
                    );
                    products.add(product);
                }
            }

            request.setAttribute("products", products);
            request.getRequestDispatcher("products.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("products.jsp?error=SearchFailed");
        }
    }
}
