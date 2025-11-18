<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login Form</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #f5f5f5;
      margin: 0;
      padding: 0;
    }

    /* Navbar */
    .navbar {
      background-color: #ff5733; /* Orange bar */
      color: white;
      padding: 15px 30px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .navbar a {
      color: white;
      text-decoration: none;
      margin-left: 15px;
      font-weight: bold;
      transition: 0.3s;
    }

    .navbar a:hover {
      text-decoration: underline;
    }

    /* Login Container */
    .container {
      width: 400px;
      background-color: white;
      margin: 80px auto;
      padding: 30px;
      border-radius: 6px;
      box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
    }

    h2 {
      margin-bottom: 25px;
      color: #333;
    }

    label {
      display: block;
      font-weight: bold;
      margin-bottom: 5px;
      color: #333;
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #ccc;
      border-radius: 4px;
      box-sizing: border-box;
    }

    button {
      background-color: #007bff;
      color: white;
      border: none;
      padding: 10px 15px;
      border-radius: 4px;
      cursor: pointer;
      font-size: 16px;
    }

    button:hover {
      background-color: #0056b3;
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <div class="navbar">
    <h3>Login Form</h3>
    <div>
      <a href="index.jsp">Login</a>
      <a href="signup.jsp">Signup</a>
    </div>
  </div>

  <!-- Login Form Box -->
  <div class="container">
    <h2>Login Form</h2>
    <form name="login" method="post" action="loginAction.jsp">
  <label for="username">User Name:</label>
  <input type="text" id="username" name="username" placeholder="User Name" required>

  <label for="password">Password:</label>
  <input type="password" id="password" name="password" placeholder="Password" required>

  <button type="submit">Submit</button>
</form>
  </div>

  <script>
    function loginUser(event) {
      event.preventDefault();
      const username = document.getElementById("username").value;
      const password = document.getElementById("password").value;

      if (username === "" || password === "") {
        alert("Please fill in all fields");
      } else {
        alert("Login Successful!");
        window.location.href = "listTodo.jsp";
      }
    }
  </script>

</body>
</html>
