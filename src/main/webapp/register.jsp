<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>User Registration</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background:#f4f6f9;
      display:flex;
      justify-content:center;
      align-items:center;
      height:100vh;
      margin:0;
    }
    .card {
      background:#fff;
      padding:28px 32px;
      border-radius:12px;
      box-shadow:0 10px 24px rgba(0,0,0,.15);
      width:360px;
    }
    
    input[type="text"],
    input[type="email"],
    input[type="number"],
    input[type="date"],
    input[type="password"] {
      width:100%;
      padding:10px;
      border:1px solid #ccc;
      border-radius:8px;
      font-size:14px;
      box-sizing:border-box;
    }
    button {
      width:100%;
      margin-top:16px;
      padding:12px;
      border:0;
      border-radius:8px;
      font-weight:700;
      cursor:pointer;
      background:green;
      color:#fff;
      font-size:15px;
    }
    
  </style>
</head>
<body>
  <div class="card">
    <h2>User Registration</h2>
    <form action="RegisterServlet" method="post">
      <label for="name">Name</label>
      <input id="name" name="name" type="text" placeholder="Enter full name" required />

      <label for="email">Email</label>
      <input id="email" name="email" type="email" placeholder="xyz@example.com" required />

      <label for="age">Age</label>
      <input id="age" name="age" type="number" min="1" max="120" required />

      <label for="password">Password</label>
      <input id="password" name="password" type="password" placeholder="Enter password" required />

      <label for="dob">Date of Birth</label>
      <input id="dob" name="dob" type="date" required />

      <button type="submit">Register</button>
    </form>
  </div>
</body>
</html>
