package com.mvc.beans;
import java.sql.Date;

public class AddTodoBean {

	private String title;
	private String description;
	private String status;
	private Date date;
	private int id;
	
	public int getId() {
		return id; 
		}
	public void setId(int id) {
		this.id = id; 
		}
	
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public Date getDate() {
		return date;
	}
	public void setDate(Date date) {
		this.date = date;
	}
}