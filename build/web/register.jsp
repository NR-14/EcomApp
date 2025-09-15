<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - E-Commerce Store</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            margin: 0;
            padding: 0;
            background: #f0f4f8;
        }

        /* Header */
        .header {
            background: linear-gradient(135deg, #007bff, #00c6ff);
            color: white;
            text-align: center;
            padding: 25px 0;
            font-size: 28px;
            font-weight: bold;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        /* Navigation */
        .nav {
            background: #222;
            text-align: center;
            padding: 12px 0;
        }
        .nav a {
            color: white;
            margin: 0 15px;
            font-weight: 600;
            transition: color 0.3s;
        }
        .nav a:hover { color: #00c6ff; }

        /* Register Form */
        .register-container {
            max-width: 450px;
            margin: 60px auto;
            background: white;
            padding: 35px 30px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }

        .register-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #007bff;
        }

        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: #333;
        }
        .form-group input {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            box-sizing: border-box;
            transition: all 0.3s ease;
        }
        .form-group input:focus {
            border-color: #007bff;
            box-shadow: 0 0 10px rgba(0,123,255,0.2);
            outline: none;
        }

        .btn {
            display: block;
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .btn:hover {
            background: linear-gradient(135deg, #218838, #17a673);
            transform: scale(1.03);
        }

        .error {
            color: #e74c3c;
            margin-bottom: 12px;
            font-weight: bold;
            text-align: center;
        }

        .link {
            text-align: center;
            margin-top: 20px;
        }
        .link a {
            color: #007bff;
            font-weight: 600;
        }
        .link a:hover {
            text-decoration: underline;
        }

        @media(max-width:500px){
            .register-container {
                margin: 30px 15px;
                padding: 25px 20px;
            }
        }
    </style>
</head>
<body>

    <div class="header">Create Your Account</div>

    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="products.jsp">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
        <a href="admin.jsp">Admin</a>
    </div>

    <div class="register-container">
        <h2>Register</h2>

        <% if(request.getParameter("error") != null) { %>
            <div class="error">Registration failed! Email might already exist.</div>
        <% } %>

        <form action="UserController" method="post">
            <input type="hidden" name="action" value="register">

            <div class="form-group">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" required>
            </div>

            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>

            <div class="form-group">
                <label for="phone">Phone Number</label>
                <input type="tel" id="phone" name="phone" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>

            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required>
            </div>

            <button type="submit" class="btn">Register</button>
        </form>

        <div class="link">
            <p>Already have an account? <a href="login.jsp">Login here</a></p>
        </div>
    </div>

    <script>
        document.querySelector('form').addEventListener('submit', function(e){
            let pwd = document.getElementById('password').value;
            let cpwd = document.getElementById('confirmPassword').value;
            if(pwd !== cpwd){
                e.preventDefault();
                alert('Passwords do not match!');
            }
        });
    </script>

</body>
</html>
