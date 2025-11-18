
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@page import="com.mvc.dao.signUpDAO"%>
<%@page import="com.mvc.beans.TodoBeans"%>

<%
String fname = request.getParameter("fname");
String lname = request.getParameter("lname");
String uname = request.getParameter("uname");
String password = request.getParameter("password");

TodoBeans todoBeans = new TodoBeans();



System.out.println("Received: " + fname);

todoBeans.setFirstName(fname);
todoBeans.setLastName(lname);
todoBeans.setUserName(uname);
todoBeans.setPassword(password);

boolean flag = signUpDAO.insertsignup(todoBeans);
if (flag) {
	response.sendRedirect("index.jsp");
} else {
	response.sendRedirect("error.jsp");
}
%>


<% System.out.println("Received form data: " + request.getParameter("fname")); %>