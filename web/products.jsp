<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, com.ecommerce.util.DBConnection"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Products - E-Commerce Store</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            margin: 0;
            padding: 0;
            background: #f0f4f8;
        }

        .header {
            background: linear-gradient(135deg, #007bff, #00c6ff);
            color: white;
            padding: 25px 0;
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        .nav {
            background: #222;
            text-align: center;
            padding: 12px 0;
        }
        .nav a {
            color: white;
            margin: 0 15px;
            font-weight: 600;
            text-decoration: none;
            transition: color 0.3s;
        }
        .nav a:hover {
            color: #00c6ff;
        }

        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 15px;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #007bff;
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        .product-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }

        .product-card img {
            width: 150px;
            height: 150px;
            object-fit: contain;
            border-radius: 8px;
            margin-bottom: 12px;
            background: #f9f9f9;
            padding: 10px;
        }

        .product-card h3 {
            font-size: 16px;
            color: #2c3e50;
            margin: 10px 0 5px;
        }

        .product-card p {
            font-size: 14px;
            color: #555;
            margin: 5px 0;
        }

        .price {
            font-size: 16px;
            font-weight: bold;
            color: #e74c3c;
            margin: 8px 0;
        }

        .btn {
            display: inline-block;
            padding: 8px 18px;
            margin: 5px 3px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            color: white;
            transition: all 0.3s ease;
        }
        .btn-view {
            background: linear-gradient(135deg, #17a2b8, #00c6ff);
        }
        .btn-view:hover {
            background: linear-gradient(135deg, #138496, #00bcd4);
        }

        .btn-cart {
            background: linear-gradient(135deg, #28a745, #7bed9f);
        }
        .btn-cart:hover {
            background: linear-gradient(135deg, #218838, #2ecc71);
        }

        @media(max-width:500px){
            .product-card img {
                width: 120px;
                height: 120px;
            }
        }
    </style>
</head>
<body>

    <div class="header">Our Products</div>

    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="products.jsp">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
        <a href="admin.jsp">Admin</a>
    </div>

    <div class="container">
        <h2>All Products</h2>
        <div class="product-grid">
            <%
                Connection conn = null;
                try {
                    conn = DBConnection.getConnection();
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM products");
                    while(rs.next()) {
            %>
                        <div class="product-card">
                            <img src="images/<%=rs.getString("image")%>" alt="<%=rs.getString("name")%>">
                            <h3><%=rs.getString("name")%></h3>
                            <p><%=rs.getString("description")%></p>
                            <p class="price">₹<%=rs.getDouble("price")%></p>
                            <a href="ProductController?action=view&id=<%=rs.getInt("id")%>" class="btn btn-view">View</a>
                            <a href="CartController?action=add&productId=<%=rs.getInt("id")%>" class="btn btn-cart">Add to Cart</a>
                        </div>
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
        </div>
    </div>

</body>
</html>
