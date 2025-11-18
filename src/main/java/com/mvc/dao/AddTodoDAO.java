package com.mvc.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mvc.beans.AddTodoBean;

public class AddTodoDAO {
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

	public static boolean insertAddTodo(AddTodoBean addTodoBean) throws SQLException {
		getDbConnection();

		try {
			pst = con.prepareStatement("insert into new_todo(todo_title,todo_description,todo_status,todo_date)values(?,?,?,?)");
			pst.setString(1, addTodoBean.getTitle());
			pst.setString(2, addTodoBean.getDescription());
			pst.setString(3, addTodoBean.getStatus());
			pst.setDate(4, addTodoBean.getDate());
			
			pst.executeUpdate();
			flag = true;
		} catch (Exception ex) {
			ex.printStackTrace();
		} finally {
			DBDAO.dbClose();
		}
		return flag;
	
	}
	
	//--------------------------------------------- END --------------------------------------------------------
	
	
	//--------------------------------------------- START --------------------------------------------------------
	
	public static List<AddTodoBean> getAllTodos() throws SQLException {
	    List<AddTodoBean> todoList = new ArrayList<>();
	    getDbConnection();

	    try {
	        pst = con.prepareStatement("SELECT * FROM new_todo ORDER BY todo_date ASC");
	        rs = pst.executeQuery();  //he SQL runs on the DB. The DB returns a ResultSet containing all rows matching the query (here: all rows in new_todo, ordered by date).

	        while (rs.next()) {
	        	
	            AddTodoBean todo = new AddTodoBean();
	            
	            todo.setId(rs.getInt("todo_id"));
	            todo.setTitle(rs.getString("todo_title"));
	            todo.setDescription(rs.getString("todo_description"));
	            todo.setStatus(rs.getString("todo_status"));
	            todo.setDate(rs.getDate("todo_date"));
	            todoList.add(todo);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        DBDAO.dbClose();
	    }

	    return todoList;
	}


//--------------------------------------------- END --------------------------------------------------------

//--------------------------------------------- START --------------------------------------------------------
	public static boolean editTodo(AddTodoBean addTodoBean) throws Exception {
	    boolean flag = false;
	    Connection con = null;
	    PreparedStatement pst = null;

	    try {
	        con = getDbConnection();
	        pst = con.prepareStatement(
	            "UPDATE new_todo SET todo_title = ?, todo_description = ?, todo_status = ?, todo_date = ? WHERE todo_id = ?"
	        );

	        pst.setString(1, addTodoBean.getTitle());
	        pst.setString(2, addTodoBean.getDescription());
	        pst.setString(3, addTodoBean.getStatus());
	        pst.setDate(4, addTodoBean.getDate());
	        pst.setInt(5, addTodoBean.getId());

	        int rowsUpdated = pst.executeUpdate();
	        if (rowsUpdated > 0) {
	            flag = true;
	        }

	    } catch (SQLException sql) {
	        sql.printStackTrace();
	    } finally {
	        DBDAO.dbClose();
	    }

	    return flag;
	}

	// --------------END----------------------------------------------------------------

public static boolean deleteAddTodo(AddTodoBean addTodoBean) throws SQLException {
	 Connection con = null;
	    PreparedStatement pst = null;
	    boolean flag = false;

	    try {
	        con = getDbConnection();
	        pst = con.prepareStatement("DELETE FROM new_todo WHERE todo_id = ?");
	        pst.setInt(1, addTodoBean.getId());
	        pst.executeUpdate();
	        flag = true;
	    } catch (SQLException sql) {
	        sql.printStackTrace();
	    }

	    return flag;
	}
	

}
