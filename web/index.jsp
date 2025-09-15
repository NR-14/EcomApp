<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>E-Commerce Store</title>
    <style>
        /* Global Styles */
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #f9f9f9, #eef2f3);
            color: #333;
        }

        /* Header */
        .header {
            background: linear-gradient(135deg, #007bff, #00c6ff);
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            letter-spacing: 1px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }

        /* Navigation */
        .nav {
            background: #222;
            padding: 14px;
            text-align: center;
            box-shadow: 0 3px 6px rgba(0,0,0,0.15);
        }
        .nav a {
            color: #fff;
            text-decoration: none;
            margin: 0 20px;
            font-weight: 600;
            font-size: 16px;
            transition: color 0.3s ease, border-bottom 0.3s ease;
            padding-bottom: 5px;
        }
        .nav a:hover {
            color: #00c6ff;
            border-bottom: 2px solid #00c6ff;
        }

        /* Container */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 30px;
            color: #007bff;
            position: relative;
        }
        h2::after {
            content: '';
            display: block;
            width: 80px;
            height: 3px;
            background: #00c6ff;
            margin: 10px auto 0;
            border-radius: 5px;
        }

        /* Product Grid */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        /* Product Card */
        .product-card {
            border-radius: 12px;
            padding: 15px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            background: linear-gradient(135deg, #ffffff, #f0f9ff);
            transition: transform 0.3s ease, box-shadow 0.3s ease, background 0.3s ease;
        }
        .product-card:nth-child(2n) {
            background: linear-gradient(135deg, #fff5f5, #ffeaea);
        }
        .product-card:nth-child(3n) {
            background: linear-gradient(135deg, #f9f9ff, #f0f0ff);
        }
        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            background: linear-gradient(135deg, #e0f7ff, #ccefff);
        }

        .product-card img {
            width: 100%;
            height: 180px;
            object-fit: contain;
            border-radius: 10px;
            background: #f4f7fb;
            padding: 10px;
            transition: transform 0.4s ease;
        }
        .product-card:hover img {
            transform: scale(1.05) rotate(1deg);
        }

        /* Price */
        .price {
            font-size: 18px;
            font-weight: bold;
            margin: 12px 0;
            color: #e74c3c;
        }

        /* Button */
        .btn {
            display: inline-block;
            background: linear-gradient(135deg, #007bff, #00c6ff);
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: all 0.3s ease;
            box-shadow: 0 3px 10px rgba(0,123,255,0.3);
            font-size: 14px;
        }
        .btn:hover {
            background: linear-gradient(135deg, #0056b3, #0090ff);
            transform: scale(1.05);
        }

        /* View All Button Section */
        .view-all {
            text-align: center;
            margin-top: 30px;
        }

    </style>
</head>
<body>

    <!-- Header -->
    <div class="header">
        <h1>Welcome to Our Store</h1>
    </div>

    <!-- Navigation Bar -->
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="products.jsp">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
        <a href="admin.jsp">Admin</a>
    </div>

    <!-- Main Content -->
    <div class="container">
        <h2>Featured Products</h2>
        
        <div class="product-grid">
            <!-- Product 1 -->
            <div class="product-card">
                <img src="images/phone.jpeg" alt="Smartphone">
                <h3>Sample Product 1</h3>
                <p class="price">₹15999</p>
                <a href="ProductController?action=view&id=2" class="btn">View Details</a>
            </div>

            <!-- Product 2 -->
            <div class="product-card">
                <img src="images/laptop.jpeg" alt="Laptop">
                <h3>Sample Product 2</h3>
                <p class="price">₹45999</p>
                <a href="ProductController?action=view&id=1" class="btn">View Details</a>
            </div>

            <!-- Product 3 -->
            <div class="product-card">
                <img src="images/headphones.jpeg" alt="Headphones">
                <h3>Sample Product 3</h3>
                <p class="price">₹2799</p>
                <a href="ProductController?action=view&id=3" class="btn">View Details</a>
            </div>
        </div>

        <!-- View All Products -->
        <div class="view-all">
            <a href="products.jsp" class="btn">View All Products</a>
        </div>
    </div>

</body>
</html>
