<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
    <%@page import="com.mvc.dao.AddTodoDAO"%>
<%@page import="com.mvc.beans.AddTodoBean"%>
<%

String idStr = request.getParameter("id");
String title = request.getParameter("title");
String description = request.getParameter("description");
String status = request.getParameter("status");
String dateStr = request.getParameter("date");

if (idStr == null || title == null || dateStr == null || title.trim().isEmpty()) {
    out.println("<script>alert('Invalid input!'); window.location='listTodo.jsp';</script>");
    return;
}

int id = Integer.parseInt(idStr);
java.sql.Date sqlDate = java.sql.Date.valueOf(dateStr);

AddTodoBean todoBean = new AddTodoBean();
todoBean.setId(id);
todoBean.setTitle(title);
todoBean.setDescription(description);
todoBean.setStatus(status);
todoBean.setDate(sqlDate);

boolean result = AddTodoDAO.editTodo(todoBean);

if (result) {
    out.println("<script>alert('Todo updated successfully!'); window.location='listTodo.jsp';</script>");
} else {
    out.println("<script>alert('Error updating todo'); window.location='listTodo.jsp';</script>");
}
%>