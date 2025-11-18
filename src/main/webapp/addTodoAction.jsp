<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
    <%@page import="com.mvc.dao.AddTodoDAO"%>
<%@page import="com.mvc.beans.AddTodoBean"%>
<%
    String title = request.getParameter("title");
    String description = request.getParameter("description");
    String status = request.getParameter("status");
    String dateStr = request.getParameter("date");  // coming as string (yyyy-mm-dd)
    
    if (title == null || dateStr == null || title.trim().isEmpty()) {
        out.println("<script>alert('Invalid input!'); window.location='addTodo.jsp';</script>");
        return;
    }

    // Convert String → java.sql.Date
    java.sql.Date sqlDate = java.sql.Date.valueOf(dateStr);

    // Create Bean
    AddTodoBean todoBean = new AddTodoBean();
    todoBean.setTitle(title);
    todoBean.setDescription(description);
    todoBean.setStatus(status);
    todoBean.setDate(sqlDate);

    // Create DAO
    
    AddTodoDAO dao = new AddTodoDAO();

    // Call DAO method ( it returns boolean, not int)
    boolean result = dao.insertAddTodo(todoBean);

    if (result) {
        out.println("<script>alert('To-Do added successfully!'); window.location='listTodo.jsp';</script>");
    } else {
        out.println("<script>alert('Error adding To-Do'); window.location='addTodo.jsp';</script>");
    }
%>