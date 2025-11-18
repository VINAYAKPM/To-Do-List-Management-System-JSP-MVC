<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
    <%@page import="com.mvc.dao.AddTodoDAO"%>
<%@page import="com.mvc.beans.AddTodoBean"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
</head>
<body>
<%
    int id = Integer.parseInt(request.getParameter("id"));
AddTodoBean todoBean = new AddTodoBean();
todoBean.setId(id);

    boolean flag = AddTodoDAO.deleteAddTodo(todoBean);

    if (flag) {
        response.sendRedirect("listTodo.jsp");  // Success
    } else {
        response.sendRedirect("error.html"); // Failure
    }
%>
</body>
</html>