<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
    <%@page import="com.mvc.dao.signUpDAO"%>
<%@page import="com.mvc.beans.TodoBeans"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>User Register Form</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #fff;
      margin: 0;
      padding: 0;
    }

    /* Header */
    .header {
      background-color: #ff5a33;
      color: white;
      padding: 15px;
      text-align: left;
      font-size: 24px;
      font-weight: bold;
      position: relative;
    }

    .header .links {
      position: absolute;
      right: 20px;
      top: 15px;
      font-size: 14px;
    }

    .header .links a {
      color: white;
      text-decoration: none;
      margin-left: 10px;
    }

    .header .links a:hover {
      text-decoration: underline;
    }

    /* Form Container */
    .container {
      width: 400px;
      margin: 40px auto;
      background: #fff;
      padding: 20px;
      border-radius: 6px;
    }

    .container h2 {
      margin-bottom: 15px;
      color: #000;
    }

    label {
      display: block;
      margin-bottom: 5px;
      font-weight: bold;
      color: #333;
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 8px;
      margin-bottom: 15px;
      border: 1px solid #ccc;
      border-radius: 4px;
      box-sizing: border-box;
    }

    input[type="submit"] {
      background-color: #007bff;
      color: white;
      border: none;
      padding: 8px 16px;
      border-radius: 4px;
      cursor: pointer;
    }

    input[type="submit"]:hover {
      background-color: #0056b3;
    }

    .success-box {
      background-color: #d8f3dc;
      border: 1px solid #95d5b2;
      border-radius: 4px;
      height: 25px;
      width: 100%;
      margin-bottom: 15px;
    }
  </style>
</head>
<body>

  <div class="header">
    User Register Form
    <div class="links">
      <a href="index.jsp">Login</a> | 
      <a href="signup.jsp">Signup</a>
    </div>
  </div>

  <div class="container">
    <div class="success-box"></div>
    
<form action="signupAction.jsp" method="post">
  <label for="fname">First Name:</label>
  <input type="text" id="fname" name="fname" placeholder="First Name" required>

  <label for="lname">Last Name:</label>
  <input type="text" id="lname" name="lname" placeholder="Last Name" required>

  <label for="uname">User Name:</label>
  <input type="text" id="uname" name="uname" placeholder="User Name" required>

  <label for="password">Password:</label>
  <input type="password" id="password" name="password" placeholder="Password" required>

  <input type="submit" value="Submit">
</form>
 
  </div>

</body>
</html>
