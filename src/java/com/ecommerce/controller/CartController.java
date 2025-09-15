package com.ecommerce.controller;

import com.ecommerce.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CartController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addToCart(request, response);
        } else {
            response.sendRedirect("products.jsp?error=InvalidAction");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("remove".equals(action)) {
            removeFromCart(request, response);
        } else if ("updateQuantity".equals(action)) {
            updateQuantity(request, response);
        } else {
            response.sendRedirect("cart.jsp?error=InvalidAction");
        }
    }

    // ================== HELPER ==================
    private Integer getUserId(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (userId == null) {
            response.sendRedirect("login.jsp?error=PleaseLogin");
            return null;
        }
        return userId;
    }

    // ================== ADD TO CART ==================
    private void addToCart(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Integer userId = getUserId(request, response);
        if (userId == null) return;

        String productId = request.getParameter("productId");

        try (Connection conn = DBConnection.getConnection()) {
            // Check if item exists
            String checkSql = "SELECT quantity FROM cart WHERE user_id = ? AND product_id = ?";
            try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                checkStmt.setInt(1, userId);
                checkStmt.setString(2, productId);

                try (ResultSet rs = checkStmt.executeQuery()) {
                    if (rs.next()) {
                        // Increase quantity
                        String updateSql = "UPDATE cart SET quantity = quantity + 1 WHERE user_id = ? AND product_id = ?";
                        try (PreparedStatement updateStmt = conn.prepareStatement(updateSql)) {
                            updateStmt.setInt(1, userId);
                            updateStmt.setString(2, productId);
                            updateStmt.executeUpdate();
                        }
                    } else {
                        // Insert new item
                        String insertSql = "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, 1)";
                        try (PreparedStatement insertStmt = conn.prepareStatement(insertSql)) {
                            insertStmt.setInt(1, userId);
                            insertStmt.setString(2, productId);
                            insertStmt.executeUpdate();
                        }
                    }
                }
            }
            response.sendRedirect("cart.jsp?success=ItemAdded");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("products.jsp?error=AddToCartFailed");
        }
    }

    // ================== REMOVE FROM CART ==================
    private void removeFromCart(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Integer userId = getUserId(request, response);
        if (userId == null) return;

        String productId = request.getParameter("productId");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("DELETE FROM cart WHERE user_id = ? AND product_id = ?")) {

            stmt.setInt(1, userId);
            stmt.setString(2, productId);
            stmt.executeUpdate();

            response.sendRedirect("cart.jsp?success=ItemRemoved");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=RemoveFailed");
        }
    }

    // ================== UPDATE QUANTITY ==================
    private void updateQuantity(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Integer userId = getUserId(request, response);
        if (userId == null) return;

        String productId = request.getParameter("productId");
        String changeStr = request.getParameter("change");

        try {
            int change = Integer.parseInt(changeStr);

            // Prevent negative or zero change
            if (change == 0) {
                response.sendRedirect("cart.jsp?error=InvalidQuantityChange");
                return;
            }

            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(
                         "UPDATE cart SET quantity = GREATEST(quantity + ?, 1) WHERE user_id = ? AND product_id = ?")) {

                stmt.setInt(1, change);
                stmt.setInt(2, userId);
                stmt.setString(3, productId);
                stmt.executeUpdate();

                response.sendRedirect("cart.jsp?success=QuantityUpdated");
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=InvalidNumber");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=UpdateFailed");
        }
    }
}
