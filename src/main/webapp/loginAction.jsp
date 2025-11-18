<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@page import="com.mvc.dao.signUpDAO"%>
<%@page import="com.mvc.beans.TodoBeans"%>
<%
String username = request.getParameter("username");
String password = request.getParameter("password");

boolean isValidUser = false;

// JDBC connection
String dbDriver = "com.mysql.cj.jdbc.Driver";
String dbURL = "jdbc:mysql://localhost:3306/todo";
String dbUser = "root";
String dbPass = "Vinayakpm123";

try {
    Class.forName(dbDriver);
    Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);

    PreparedStatement pst = con.prepareStatement(
        "SELECT * FROM login WHERE login_username=? AND login_password=?");
    pst.setString(1, username);
    pst.setString(2, password);

    ResultSet rs = pst.executeQuery();

    if (rs.next()) {
        isValidUser = true;
    }

    rs.close();
    pst.close();
    con.close();

} catch (Exception e) {
    e.printStackTrace();
}

if (isValidUser) {
    session.setAttribute("username", username);
    response.sendRedirect("listTodo.jsp");
} else {
    response.sendRedirect("error.jsp");
}
%>