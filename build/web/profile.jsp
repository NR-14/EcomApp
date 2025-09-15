<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Profile - E-Commerce Store</title>
    <style>
        /* Global Styles */
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(120deg, #f0f4f8, #d9e2ec);
            color: #333;
        }

        a { text-decoration: none; }

        /* Header */
        .header {
            background: linear-gradient(135deg, #007bff, #00c6ff);
            color: white;
            padding: 25px 0;
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            letter-spacing: 1px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }

        /* Navigation */
        .nav {
            display: flex;
            justify-content: center;
            background: #222;
            padding: 12px 0;
        }
        .nav a {
            color: white;
            margin: 0 20px;
            font-weight: 600;
            transition: color 0.3s ease;
        }
        .nav a:hover { color: #00c6ff; }

        /* Container */
        .container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 20px;
        }

        /* Profile Layout */
        .profile-container {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
        }

        .profile-sidebar {
            flex: 1 1 250px;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        }

        .profile-content {
            flex: 2 1 700px;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        }

        /* Sidebar */
        .profile-picture {
            text-align: center;
            margin-bottom: 25px;
        }
        .profile-picture img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid #007bff;
            margin-bottom: 10px;
        }
        .profile-picture h4 { margin: 0; }

        .sidebar-menu {
            list-style: none;
            padding: 0;
        }
        .sidebar-menu li {
            margin-bottom: 12px;
        }
        .sidebar-menu a {
            display: block;
            padding: 12px 15px;
            border-radius: 8px;
            color: #333;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .sidebar-menu a:hover, .sidebar-menu a.active {
            background: #007bff;
            color: white;
            box-shadow: 0 3px 10px rgba(0,123,255,0.2);
        }

        /* Sections */
        .content-section { display: none; }
        .content-section.active { display: block; }

        .form-section h3 {
            margin-bottom: 20px;
            color: #007bff;
            font-size: 22px;
            border-bottom: 2px solid #00c6ff;
            padding-bottom: 8px;
        }

        /* Form */
        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            box-sizing: border-box;
            transition: all 0.3s ease;
        }
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
            border-color: #007bff;
            box-shadow: 0 0 8px rgba(0,123,255,0.2);
            outline: none;
        }

        .form-row { display: flex; gap: 20px; flex-wrap: wrap; }
        .form-row .form-group { flex: 1; }

        /* Buttons */
        .btn {
            display: inline-block;
            padding: 12px 25px;
            border-radius: 8px;
            border: none;
            font-weight: 600;
            color: white;
            cursor: pointer;
            background: linear-gradient(135deg, #28a745, #20c997);
            transition: all 0.3s ease;
        }
        .btn:hover { background: linear-gradient(135deg, #218838, #17a673); transform: scale(1.05); }
        .btn-secondary {
            background: #6c757d;
        }
        .btn-secondary:hover {
            background: #5a6268;
        }

        /* Table */
        .order-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        .order-table th, .order-table td {
            padding: 14px;
            text-align: left;
        }
        .order-table th {
            background: linear-gradient(135deg, #007bff, #00c6ff);
            color: white;
        }
        .order-table td { background: #f8f9fa; }
        .order-table tr:hover td { background: #e2f0ff; }

        /* Status badges */
        .status-badge {
            padding: 5px 10px;
            border-radius: 6px;
            font-weight: bold;
            font-size: 13px;
        }
        .status-pending { background: #ffc107; color: #212529; }
        .status-completed { background: #28a745; color: white; }
        .status-cancelled { background: #dc3545; color: white; }

        /* Address card */
        .address-card {
            border: 1px solid #ddd;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 15px;
            background: #fefefe;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }
        .address-card h4 { margin-top: 0; margin-bottom: 10px; }
        .address-card button { margin-right: 10px; }
    </style>
</head>
<body>

    <!-- Header -->
    <div class="header">My Profile</div>

    <!-- Navigation -->
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="products.jsp">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="profile.jsp">Profile</a>
        <a href="UserController?action=logout">Logout</a>
    </div>

    <div class="container">
        <% 
        String userName = (String) session.getAttribute("userName");
        if(userName == null) { response.sendRedirect("login.jsp"); return; } 
        %>

        <div class="profile-container">
            <!-- Sidebar -->
            <div class="profile-sidebar">
                <div class="profile-picture">
                    <img src="https://via.placeholder.com/120" alt="Profile Picture">
                    <h4><%= userName %></h4>
                </div>
                <ul class="sidebar-menu">
                    <li><a href="#profile-info" class="active" onclick="showSection(event,'profile-info')">Profile Information</a></li>
                    <li><a href="#order-history" onclick="showSection(event,'order-history')">Order History</a></li>
                    <li><a href="#change-password" onclick="showSection(event,'change-password')">Change Password</a></li>
                    <li><a href="#addresses" onclick="showSection(event,'addresses')">My Addresses</a></li>
                </ul>
            </div>

            <!-- Main Content -->
            <div class="profile-content">
                <!-- Profile Information -->
                <div id="profile-info" class="content-section active">
                    <div class="form-section">
                        <h3>Profile Information</h3>
                        <form action="UserController" method="post">
                            <input type="hidden" name="action" value="updateProfile">
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="firstName">First Name</label>
                                    <input type="text" id="firstName" name="firstName" value="John">
                                </div>
                                <div class="form-group">
                                    <label for="lastName">Last Name</label>
                                    <input type="text" id="lastName" name="lastName" value="Doe">
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="email">Email</label>
                                <input type="email" id="email" name="email" value="john.doe@email.com" readonly>
                            </div>
                            <div class="form-group">
                                <label for="phone">Phone</label>
                                <input type="tel" id="phone" name="phone" value="+91 9876543210">
                            </div>
                            <button type="submit" class="btn">Update Profile</button>
                        </form>
                    </div>
                </div>

                <!-- Order History -->
                <div id="order-history" class="content-section">
                    <div class="form-section">
                        <h3>Order History</h3>
                        <table class="order-table">
                            <thead>
                                <tr>
                                    <th>Order ID</th>
                                    <th>Date</th>
                                    <th>Items</th>
                                    <th>Total</th>
                                    <th>Status</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>#1001</td>
                                    <td>2024-01-15</td>
                                    <td>Gaming Laptop, Smartphone</td>
                                    <td>₹61,998</td>
                                    <td><span class="status-badge status-completed">Delivered</span></td>
                                    <td><a href="OrderController?action=view&id=1001" style="color:#007bff;">View Details</a></td>
                                </tr>
                                <tr>
                                    <td>#1002</td>
                                    <td>2024-01-10</td>
                                    <td>Wireless Headphones</td>
                                    <td>₹2,999</td>
                                    <td><span class="status-badge status-pending">Processing</span></td>
                                    <td><a href="OrderController?action=view&id=1002" style="color:#007bff;">View Details</a></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Change Password -->
                <div id="change-password" class="content-section">
                    <div class="form-section">
                        <h3>Change Password</h3>
                        <form action="UserController" method="post">
                            <input type="hidden" name="action" value="changePassword">
                            <div class="form-group">
                                <label for="currentPassword">Current Password</label>
                                <input type="password" id="currentPassword" name="currentPassword" required>
                            </div>
                            <div class="form-group">
                                <label for="newPassword">New Password</label>
                                <input type="password" id="newPassword" name="newPassword" required>
                            </div>
                            <div class="form-group">
                                <label for="confirmPassword">Confirm New Password</label>
                                <input type="password" id="confirmPassword" name="confirmPassword" required>
                            </div>
                            <button type="submit" class="btn">Change Password</button>
                        </form>
                    </div>
                </div>

                <!-- Addresses -->
                <div id="addresses" class="content-section">
                    <div class="form-section">
                        <h3>My Addresses</h3>
                        <div style="display:flex; justify-content:space-between; margin-bottom:15px;">
                            <span>Saved Addresses</span>
                            <button class="btn" onclick="showAddAddressForm()">Add New Address</button>
                        </div>
                        <div class="address-card">
                            <h4>Home</h4>
                            <p>123 Main Street<br>Gunupur, Odisha 765022<br>India</p>
                            <button class="btn btn-secondary">Edit</button>
                            <button class="btn" style="background:#dc3545;">Delete</button>
                        </div>
                        <div id="add-address-form" class="address-card" style="display:none;">
                            <h4>Add New Address</h4>
                            <form action="UserController" method="post">
                                <input type="hidden" name="action" value="addAddress">
                                <div class="form-group">
                                    <label for="addressName">Address Name</label>
                                    <input type="text" id="addressName" name="addressName" placeholder="Home, Office...">
                                </div>
                                <div class="form-group">
                                    <label for="street">Street Address</label>
                                    <input type="text" id="street" name="street">
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="city">City</label>
                                        <input type="text" id="city" name="city">
                                    </div>
                                    <div class="form-group">
                                        <label for="state">State</label>
                                        <input type="text" id="state" name="state">
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="pincode">Pin Code</label>
                                        <input type="text" id="pincode" name="pincode">
                                    </div>
                                    <div class="form-group">
                                        <label for="country">Country</label>
                                        <input type="text" id="country" name="country" value="India">
                                    </div>
                                </div>
                                <button type="submit" class="btn">Save Address</button>
                                <button type="button" class="btn btn-secondary" onclick="hideAddAddressForm()">Cancel</button>
                            </form>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <script>
        function showSection(event, id) {
            document.querySelectorAll('.content-section').forEach(s => s.classList.remove('active'));
            document.getElementById(id).classList.add('active');

            document.querySelectorAll('.sidebar-menu a').forEach(a => a.classList.remove('active'));
            event.target.classList.add('active');
        }
        function showAddAddressForm() { document.getElementBy
