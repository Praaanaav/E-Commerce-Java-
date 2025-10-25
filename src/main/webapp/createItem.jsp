<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> <% String user = (String) session.getAttribute("user");
if (user == null) { response.sendRedirect("login.html"); return; } %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Create New Item</title>
    <link rel="stylesheet" href="./css/style.css" />
  </head>
  <body>
    <header class="header">
      <div class="container">
        <div class="logo">
          <h1>PICK SHOP</h1>
        </div>
      </div>
    </header>

    <main class="container">
      <h2>Create New Product</h2>
      <form action="CreateItemServlet" method="post">
        <div class="form-group">
          <label for="name">Product Name:</label>
          <input type="text" id="name" name="name" required />
        </div>

        <div class="form-group">
          <label for="price">Price (₹):</label>
          <input type="number" id="price" name="price" step="0.01" required />
        </div>

        <div class="form-group">
          <label for="imageUrl">Image URL:</label>
          <input type="text" id="imageUrl" name="imageUrl" required />
        </div>

        <button type="submit"  class="btn-primary">Create Item</button>
      </form>
    </main>

    
  </body>
</html>
