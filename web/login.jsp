    <%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Login - E-Commerce Store</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #89f7fe, #66a6ff); /* blue-cyan gradient */
        }

        .header {
            background: linear-gradient(135deg, #6a11cb, #2575fc); /* purple → blue */
            color: white;
            padding: 15px;
            text-align: center;
            font-size: 22px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .nav {
            background: #00bcd4; /* teal */
            padding: 10px;
            text-align: center;
        }
        .nav a {
            color: white;
            text-decoration: none;
            margin: 0 15px;
            font-weight: bold;
        }
        .nav a:hover {
            color: #ffeb3b; /* yellow hover */
            text-decoration: underline;
        }

        .login-container {
            max-width: 400px;
            margin: 60px auto;
            background: rgba(255, 255, 255, 0.95); /* soft white */
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            backdrop-filter: blur(10px); /* glass effect */
        }

        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #2c3e50;
        }
        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            box-sizing: border-box;
            transition: border 0.3s ease, box-shadow 0.3s ease;
        }
        .form-group input:focus {
            border-color: #2575fc;
            box-shadow: 0 0 8px rgba(37,117,252,0.4);
            outline: none;
        }

        .btn {
            background: linear-gradient(135deg, #007bff, #00c6ff); /* blue gradient */
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            width: 100%;
            font-size: 16px;
            font-weight: bold;
            transition: background 0.3s ease, transform 0.2s ease;
        }
        .btn:hover {
            background: linear-gradient(135deg, #0056b3, #0088cc);
            transform: scale(1.03);
        }

        .error {
            color: #e74c3c;
            margin-top: 12px;
            font-weight: bold;
        }
        .success {
            color: #27ae60;
            margin-top: 12px;
            font-weight: bold;
        }

        .link {
            text-align: center;
            margin-top: 20px;
        }
        .link a {
            color: #2575fc;
            text-decoration: none;
            font-weight: bold;
        }
        .link a:hover {
            text-decoration: underline;
            color: #ff5722; /* orange hover */
        }

    </style>
</head>
<body>
    <div class="header">
        <h1>Login to Your Account</h1>
    </div>
    
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="products.jsp">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
        <a href="admin.jsp">Admin</a>
    </div>
    
    <div class="login-container">
        <h2 style="text-align: center; margin-bottom: 30px;">Login</h2>
        
        <% if(request.getParameter("error") != null) { %>
            <div class="error">Invalid email or password!</div>
        <% } %>
        
        <% if(request.getParameter("success") != null) { %>
            <div class="success">Registration successful! Please login.</div>
        <% } %>
        
        <form action="UserController" method="post">
            <input type="hidden" name="action" value="login">
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" required>
            </div>
            
            <button type="submit" class="btn">Login</button>
        </form>
        
        <div class="link">
            <p>Don't have an account? <a href="register.jsp">Register here</a></p>
        </div>
    </div>
</body>
</html>