<%@ page import="java.util.*" %>
<%@ page import="com.mvc.dao.AddTodoDAO" %>
<%@ page import="com.mvc.beans.AddTodoBean" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    
<%
    List<AddTodoBean> todoList = null;
	//or List<AddTodoBean> todoList = AddTodoDAO.getAllTodos();  //This calls the DAO method	

    try {
        todoList = AddTodoDAO.getAllTodos();  //This calls the DAO method
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
    
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>List of Todos</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      margin: 0;
      padding: 0;
      background-color: #fff;
    }

    /* Header */
    .header {
      background-color: #ff5a33;
      color: white;
      padding: 15px;
      font-size: 20px;
      font-weight: bold;
      position: relative;
    }

    .header .logout {
      position: absolute;
      right: 20px;
      top: 15px;
    }

    .header .logout a {
      color: white;
      text-decoration: none;
      font-size: 14px;
    }

    .header .logout a:hover {
      text-decoration: underline;
    }

    /* Page Title */
    h2 {
      text-align: center;
      margin-top: 20px;
      color: #333;
    }

    /* Add Todo Button */
    .btn-add {
      display: inline-block;
      margin-left: 20px;
      margin-top: 10px;
      background-color: #28a745;
      color: white;
      padding: 8px 14px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      text-decoration: none;
      font-size: 14px;
    }

    .btn-add:hover {
      background-color: #218838;
    }

    /* Table Styling */
    table {
      width: 95%;
      margin: 20px auto;
      border-collapse: collapse;
      text-align: left;
    }

    th, td {
      border: 1px solid #ddd;
      padding: 10px;
    }

    th {
      background-color: #f8f9fa;
      font-weight: bold;
    }

    tr:nth-child(even) {
      background-color: #f9f9f9;
    }

    tr:hover {
      background-color: #f1f1f1;
    }
  </style>
</head>
<body>

  <div class="header">
    Todos
    <div class="logout">
      <a href="index.jsp">Logout</a>
    </div>
  </div>

  <h2>List of Todos</h2>

  <a href="addTodo.jsp" class="btn-add">Add Todo</a>

  <table>
    <tr>
      <th>Title</th>
      <th>Description</th>
      <th>Target Date</th>
      <th>Todo Status</th>
      <th>Actions</th>
    </tr>
    
     <%
      
          for (AddTodoBean todo : todoList) {
    %>
    
   <tr>
      <td><%= todo.getTitle() %></td>
      <td><%= todo.getDescription() %></td>
      <td><%= todo.getDate() %></td>
      <td><%= todo.getStatus() %></td>
      <td>
       <a href="listEdit.jsp?id=<%=todo.getId()%>&title=<%=todo.getTitle()%>&description=<%=todo.getDescription()%>&status=<%=todo.getStatus()%>&date=<%=todo.getDate()%>">Edit</a>

       <a href="listDelete.jsp?id=<%= todo.getId() %>">Delete</a>
      </td>
    </tr>
    <% } %>
  </table>
  </table>

</body>
</html>
    