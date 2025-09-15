<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="com.ecommerce.util.DBConnection"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Manage Products - E-Commerce Store</title>
  <style>
    body { 
        font-family: Arial, sans-serif; 
        margin: 0; 
        padding: 0; 
        background: #eef2f7; 
    }

    .header { 
        background: #0069d9;   /* Primary Blue */
        color: white; 
        padding: 18px; 
        text-align: center; 
        font-size: 22px; 
        font-weight: bold;
    }

    .nav { 
        background: #0056b3;   /* Darker Blue */
        padding: 12px; 
        text-align: center; 
    }

    .nav a { 
        color: white; 
        text-decoration: none; 
        margin: 0 15px; 
        font-weight: 500; 
        transition: color 0.3s ease;
    }

    .nav a:hover { 
        color: #ffd43b;   /* Yellow hover highlight */
    }

    .container { 
        max-width: 850px; 
        margin: 25px auto; 
        padding: 20px; 
    }

    table { 
        width: 100%; 
        border-collapse: collapse; 
        background: white; 
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        border-radius: 8px;
        overflow: hidden;
    }

    th, td { 
        padding: 12px; 
        border: 1px solid #ddd; 
        text-align: left; 
    }

    th { 
        background: #f1f5f9; 
        color: #333;
        font-weight: 600;
    }
</style>

</head>
<body>
    <div class="header">
        <h1>Manage Products</h1>
    </div>
    <div class="nav">
        <a href="admin.jsp">Back to Dashboard</a>
        <a href="AdminController?action=logout">Logout</a>
    </div>
    <div class="container">
        <%
            HttpSession session = request.getSession();
            String adminUser = (String) session.getAttribute("adminUser");
            if (adminUser == null) {
                response.sendRedirect("admin.jsp");
            } else {
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;
                try {
                    conn = DBConnection.getConnection();
                    String sql = "SELECT id, name, price, description, stock, image FROM products";
                    stmt = conn.prepareStatement(sql);
                    rs = stmt.executeQuery();
        %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Description</th>
                    <th>Stock</th>
                    <th>Image</th>
                </tr>
            </thead>
            <tbody>
                <% while (rs.next()) { %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getDouble("price") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td><%= rs.getInt("stock") %></td>
                    <td><%= rs.getString("image") %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% 
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    DBConnection.closeConnection(conn);
                }
            }
        %>
    </div>
</body>
</html>