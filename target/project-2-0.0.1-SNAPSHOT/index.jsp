<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="java.sql.*" %>

<%
    HttpSession sessionObj = request.getSession(false);
    String user = null;
    if (sessionObj != null) {
        user = (String) sessionObj.getAttribute("user");
    }

    String DB_URL  = "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "2804";

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>PICK SHOP</title>
  <link rel="stylesheet" href="./css/style.css" />
</head>
<body>
  <!-- Header -->
  <header class="header">
    <div class="container">
      <div class="logo">
        <h1>PICK SHOP</h1>
      </div>
      <nav class="nav">
        <a href="#" class="nav-link">Home</a>
        <a href="#" class="nav-link">Shop</a>
        <a href="#" class="nav-link">About</a>
        <a href="#" class="nav-link">Contact</a>
      </nav>
      <div class="header-actions">
        <button class="icon-btn">🛒</button>

        <% if (user == null) { %>
          <a href="login.html"><button class="icon-btn">Login</button></a>
          <a href="register.jsp"><button class="icon-btn">Register</button></a>
        <% } else { %>
          <a href="createItem.jsp"><button class="icon-btn">Create Item</button></a>
          <span style="margin-right: 10px">Welcome, <%= user %></span>
          <a href="LogoutServlet"><button class="icon-btn">Logout</button></a>
        <% } %>
      </div>
    </div>
  </header>

  <!-- Main -->
  <main>
    <!-- Hero Section -->
    <section class="hero">
      <div class="container">
        <div class="hero-content">
          <h2 class="hero-title">Discover Amazing Products</h2>
          <p class="hero-subtitle">Find the perfect items for your lifestyle</p>
          <button class="btn-primary">Shop Now</button>
        </div>
      </div>
    </section>

    <!-- Products Section -->
    <section class="products">
      <div class="container">
        <h2 class="section-title">Featured Products</h2>
        <div class="product-grid">

          <!-- Default Hardcoded Products -->
          <div class="product-card">
            <div class="product-image product1"></div>
            <div class="product-info">
              <h3 class="product-name">Wireless Headphones</h3>
              <p class="product-price">₹99.99</p>
              <button class="btn-secondary">Add to Cart</button>
            </div>
          </div>

          <div class="product-card">
            <div class="product-image product2"></div>
            <div class="product-info">
              <h3 class="product-name">Smart Watch</h3>
              <p class="product-price">₹79.99</p>
              <button class="btn-secondary">Add to Cart</button>
            </div>
          </div>

          <div class="product-card">
            <div class="product-image product3"></div>
            <div class="product-info">
              <h3 class="product-name">Gaming Keyboard</h3>
              <p class="product-price">₹129.99</p>
              <button class="btn-secondary">Add to Cart</button>
            </div>
          </div>

          <div class="product-card">
            <div class="product-image product4"></div>
            <div class="product-info">
              <h3 class="product-name">Bluetooth Speaker</h3>
              <p class="product-price">₹59.99</p>
              <button class="btn-secondary">Add to Cart</button>
            </div>
          </div>

          <div class="product-card">
            <div class="product-image product5"></div>
            <div class="product-info">
              <h3 class="product-name">Sports Shoes</h3>
              <p class="product-price">₹89.99</p>
              <button class="btn-secondary">Add to Cart</button>
            </div>
          </div>

          <div class="product-card">
            <div class="product-image product6"></div>
            <div class="product-info">
              <h3 class="product-name">Stylish Backpack</h3>
              <p class="product-price">₹69.99</p>
              <button class="btn-secondary">Add to Cart</button>
            </div>
          </div>

          <!-- Database Products -->
          <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
                String sql = "SELECT * FROM products";
                ps = con.prepareStatement(sql);
                rs = ps.executeQuery();

                while (rs.next()) {
                    String name = rs.getString("name");
                    double price = rs.getDouble("price");
                    String imageUrl = rs.getString("image_url");
          %>
                    <div class="product-card">
                      <div class="product-image"
                           style="background-image: url('<%= imageUrl %>'); background-size: cover; height: 200px; border-radius: 8px;">
                      </div>
                      <div class="product-info">
                        <h3 class="product-name"><%= name %></h3>
                        <p class="product-price">₹<%= price %></p>
                        <button class="btn-secondary">Add to Cart</button>
                      </div>
                    </div>
          <%
                } // end while
            } catch (Exception e) {
                e.printStackTrace(); // log stack trace on server
                out.println("<p>Error loading products.</p>"); // simple user message
            } finally {
                if (rs != null) {
                    try { rs.close(); } catch (Exception ignored) {}
                }
                if (ps != null) {
                    try { ps.close(); } catch (Exception ignored) {}
                }
                if (con != null) {
                    try { con.close(); } catch (Exception ignored) {}
                }
            }
          %>

        </div> <!-- end .product-grid -->
      </div>
    </section>
  </main>

  <!-- Footer -->
  <footer class="footer">
    <div class="container">
      <div class="footer-content">
        <div class="footer-section">
          <h4>About Us</h4>
          <p>Your trusted online shopping destination</p>
        </div>
        <div class="footer-section">
          <h4>Quick Links</h4>
          <ul>
            <li><a href="#">Privacy Policy</a></li>
            <li><a href="#">Terms of Service</a></li>
            <li><a href="#">Returns</a></li>
          </ul>
        </div>
        <div class="footer-section">
          <h4>Contact</h4>
          <p>Email: xyz@gmail.com</p>
          <p>Phone: 1234567890</p>
        </div>
      </div>
    </div>
  </footer>
</body>
</html>
