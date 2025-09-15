<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, com.ecommerce.util.DBConnection"%>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #fdfbfb, #ebedee); /* soft background */
        }

        .header {
            background: linear-gradient(135deg, #6a11cb, #2575fc); /* purple → blue */
            color: white;
            padding: 15px;
            text-align: center;
            font-size: 22px;
            font-weight: bold;
        }

        .nav {
            background: #00bcd4; /* teal */
            padding: 10px;
            text-align: center;
        }
        .nav a {
            color: white;
            margin: 0 15px;
            text-decoration: none;
            font-weight: bold;
        }
        .nav a:hover {
            color: #ffeb3b; /* yellow hover */
            text-decoration: underline;
        }

        .container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 20px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }

        .cart-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            border-radius: 8px;
            overflow: hidden;
        }
        .cart-table th,
        .cart-table td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }
        .cart-table th {
            background: linear-gradient(135deg, #ffecd2, #fcb69f); /* peach gradient */
            font-weight: bold;
            color: #2c3e50;
        }
        .cart-item img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
            border: 2px solid #ddd;
        }

        .quantity-controls {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        .quantity-controls button {
            background: linear-gradient(135deg, #007bff, #00c6ff); /* blue gradient */
            color: white;
            border: none;
            padding: 6px 12px;
            cursor: pointer;
            border-radius: 5px;
            font-weight: bold;
            transition: transform 0.2s ease, background 0.3s ease;
        }
        .quantity-controls button:hover {
            background: linear-gradient(135deg, #0056b3, #0088cc);
            transform: scale(1.1);
        }

        .remove-btn {
            background: linear-gradient(135deg, #dc3545, #ff6f61); /* red gradient */
            color: white;
            border: none;
            padding: 8px 14px;
            cursor: pointer;
            border-radius: 5px;
            font-weight: bold;
            transition: transform 0.2s ease, background 0.3s ease;
        }
        .remove-btn:hover {
            background: linear-gradient(135deg, #c82333, #e63946);
            transform: scale(1.05);
        }

        .cart-summary {
            background: local; 
            padding: 20px;
            margin-top: 20px;
            border-radius: 10px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            text-align: right;
        }

        .total-price {
            font-size: 24px;
            font-weight: bold;
            color: #e74c3c;
        }

    </style>
</head>
<body>
    <div class="header"><h1>Shopping Cart</h1></div>
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="products.jsp">Products</a>
        <a href="cart.jsp">Cart</a>
    </div>

    <div class="container">
        <table class="cart-table">
            <thead>
                <tr>
                    <th>Product</th><th>Name</th><th>Price</th><th>Quantity</th><th>Total</th><th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    double subtotal = 0;
                    try {
                        conn = DBConnection.getConnection();
                        String sql = "SELECT c.product_id, c.quantity, p.name, p.price, p.image " +
                                     "FROM cart c JOIN products p ON c.product_id = p.id";
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery(sql);

                        while(rs.next()) {
                            int pid = rs.getInt("product_id");
                            int qty = rs.getInt("quantity");
                            double price = rs.getDouble("price");
                            double total = qty * price;
                            subtotal += total;
                %>
                            <tr class="cart-item">
                                <td><img src="images/<%=rs.getString("image")%>" alt=""></td>
                                <td><%=rs.getString("name")%></td>
                                <td>₹<%=price%></td>
                                <td>
                                    <div class="quantity-controls">
                                        <form action="CartController" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="updateQuantity">
                                            <input type="hidden" name="productId" value="<%=pid%>">
                                            <input type="hidden" name="change" value="-1">
                                            <button type="submit">-</button>
                                        </form>
                                        <%=qty%>
                                        <form action="CartController" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="updateQuantity">
                                            <input type="hidden" name="productId" value="<%=pid%>">
                                            <input type="hidden" name="change" value="1">
                                            <button type="submit">+</button>
                                        </form>
                                    </div>
                                </td>
                                <td>₹<%=total%></td>
                                <td>
                                    <form action="CartController" method="post">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="<%=pid%>">
                                        <button type="submit" class="remove-btn">Remove</button>
                                    </form>
                                </td>
                            </tr>
                <%
                        }
                        rs.close();
                        stmt.close();
                    } catch(Exception e) {
                        e.printStackTrace();
                    } finally {
                        DBConnection.closeConnection(conn);
                    }
                %>
            </tbody>
        </table>

        <div class="cart-summary">
            <h3>Cart Summary</h3>
            <p class="total-price">Total: ₹<%=subtotal%></p>
            <a href="checkout.jsp">Proceed to Checkout</a>
        </div>
    </div>
</body>
</html>
