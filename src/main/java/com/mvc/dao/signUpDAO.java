package com.mvc.dao;
import java.sql.Connection;




	import java.sql.Connection;
	import java.sql.PreparedStatement;
	import java.sql.ResultSet;
	import java.sql.SQLException;
	import java.util.ArrayList;
	import java.util.List;

	import com.mvc.beans.TodoBeans;

	public class signUpDAO {
		static Connection con = null;
		static PreparedStatement pst = null;
		static ResultSet rs = null;
		static boolean flag = false;

		// --------------START------get connection---------------
		/*
		 * 
		 * 
		 */
		public static Connection getDbConnection() throws SQLException {

			try {
				DBDAO.connect();
				con = DBDAO.getDbCon();

			} catch (ClassNotFoundException ex) {
				ex.printStackTrace();
			} catch (SQLException e) {
				e.printStackTrace();
			}
			return con;

		}

		// ------------------END-------------database connection---------

		// --------------START------insert details-------------------------

		public static boolean insertsignup(TodoBeans todoBeans) throws SQLException {
			getDbConnection();

			try {
				pst = con.prepareStatement("insert into login(login_firstname,login_lastname,login_username,login_password)values(?,?,?,?)");
				pst.setString(1, todoBeans.getFirstName());
				pst.setString(2, todoBeans.getLastName());
				pst.setString(3, todoBeans.getUserName());
				pst.setString(4, todoBeans.getPassword());
				
				pst.executeUpdate();
				flag = true;
			} catch (Exception ex) {
				ex.printStackTrace();
			} finally {
				DBDAO.dbClose();
			}
			return flag;
		}

	}
