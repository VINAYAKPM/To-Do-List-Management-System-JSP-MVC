package com.mvc.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBDAO {
	private static Connection dbCon;

	private static String dbDriver;
	private static String dbURL;
	private static String userName;
	private static String passWord;
	
	// --------------START------database initialization---------------
	/**
	 *
	 * @author: vinayak
	 * @Date:
	 * @version : 1.0
	 * @purpose :Initialize database connection values
	 * @param :
	 *            Nothing
	 * @see : Nothing
	 * @return: Nothing
	 */

	private static void dbInit() {
		try {
			dbDriver = "com.mysql.cj.jdbc.Driver";  
			dbURL = "jdbc:mysql://localhost:3306/todo";
			userName = "root";
			passWord = "Vinayakpm123";
		} catch (Exception e) {
			e.printStackTrace();
		}

	}

	// --------------END------database initialization---------------
	
//======================================================================	
	/*
	 * 
	 * 
	 * 
	 * 
	 * 
	 */
	public static void connect() throws ClassNotFoundException, SQLException {
		dbInit();
		Connection conn = null;
		try {
			
			Class.forName(dbDriver);
			conn = DriverManager.getConnection(dbURL, userName, passWord);
			setDbCon(conn);
			
		}catch (ClassNotFoundException cnfe) {
			cnfe.printStackTrace();
		} catch (SQLException sql) {
			sql.printStackTrace();
		}
	}
//======================================================================	
	
	// --------------START----------set db connection ------------

	/**
	 *
	 * @author : Vinayak
	 * @date :
	 * @version: 1.0
	 * @purpose: Set Connection
	 * @param :
	 *            Connection
	 * @return : Nothing
	 */

	public static void setDbCon(Connection con) {
		dbCon = con;
	}
	// ------------------END-------------set connection---------
	// --------------START----------get db connection ------------
		/**
		 *
		 * @author : bini
		 * @date :
		 * @version: 1.0
		 * @purpose: Get Connection
		 * @param :
		 *            Nothing
		 * @return : Connection
		 */

		public static Connection getDbCon() {
			return dbCon;
		}
		// ------------------END-------------get connection--------- 
	
		// --------------START----------close connection ------------

		/**
		 *
		 * @author : bini
		 * @date :
		 * @version: 1.0
		 * @purpose: Close connection
		 * @param :
		 *            Nothing
		 * @throws :Exception
		 *             in case of closing connection
		 * @return : Nothing
		 */

		public static void dbClose() throws SQLException {
			dbCon.close();
		}

		// ------------------END-------------closing connection---------

	}














