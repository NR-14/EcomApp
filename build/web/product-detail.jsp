<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.ResultSet"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Product Detail - E-Commerce Store</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            margin: 0;
            padding: 0;
            background: #f0f4f8;
            color: #333;
        }

        .header {
            background: linear-gradient(135deg, #007bff, #00c6ff);
            color: white;
            padding: 25px 0;
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            letter-spacing: 1px;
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
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }

        .nav a:hover {
            color: #00c6ff;
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 20px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }

        .product-detail {
            display: flex;
            gap: 40px;
            flex-wrap: wrap;
            align-items: flex-start;
        }

        .product-image {
            flex: 1;
            min-width: 300px;
            text-align: center;
        }

        .product-image img {
            width: 100%;
            max-width: 350px;
            height: auto;
            object-fit: contain;
            border-radius: 12px;
            border: 1px solid #ddd;
            padding: 15px;
            background: #fafafa;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .product-image img:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }

        .product-info {
            flex: 1;
            min-width: 300px;
        }

        .product-info h2 {
            font-size: 26px;
            color: #007bff;
            margin-bottom: 15px;
        }

        .product-info p {
            font-size: 16px;
            color: #555;
            margin-bottom: 15px;
        }

        .price {
            font-size: 22px;
            font-weight: bold;
            color: #e74c3c;
            margin-bottom: 20px;
        }

        .btn {
            display: inline-block;
            padding: 12px 28px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            margin-right: 10px;
        }

        .btn-view {
            background: linear-gradient(135deg, #17a2b8, #00c6ff);
            color: white;
        }

        .btn-view:hover {
            background: linear-gradient(135deg, #138496, #00bcd4);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
        }

        .btn-cart {
            background: linear-gradient(135deg, #28a745, #7bed9f);
            color: white;
        }

        .btn-cart:hover {
            background: linear-gradient(135deg, #218838, #2ecc71);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
        }

        @media(max-width: 768px){
            .product-detail {
                flex-direction: column;
                align-items: center;
            }

            .product-info, .product-image {
                min-width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="header">Product Detail</div>

    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="products.jsp">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
    </div>

    <div class="container">
        <%
            ResultSet product = (ResultSet) request.getAttribute("product");
            if(product != null) {
        %>
            <div class="product-detail">
                <div class="product-image">
                    <img src="images/<%=product.getString("image")%>" alt="<%=product.getString("name")%>">
                </div>
                <div class="product-info">
                    <h2><%=product.getString("name")%></h2>
                    <p><%=product.getString("description")%></p>
                    <p class="price">₹<%=product.getDouble("price")%></p>
                    <a href="CartController?action=add&productId=<%=product.getInt("id")%>" class="btn btn-cart">Add to Cart</a>
                    <a href="products.jsp" class="btn btn-view">Back to Products</a>
                </div>
            </div>
        <%
            } else {
        %>
            <p style="text-align:center; font-size:18px; color:#555;">Product not found.</p>
        <%
            }
        %>
    </div>
</body>
</html>
