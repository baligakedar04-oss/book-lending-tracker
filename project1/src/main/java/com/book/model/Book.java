package com.book.model;

import java.sql.Date;

public class Book {
	private int id;
    private String title;
    private String borrower;
    private Date returndate;
	public Book() {
		// TODO Auto-generated constructor stub
	}
	public Book(int id, String title, String borrower, Date returndate) {
		this.id = id;
		this.title = title;
		this.borrower = borrower;
		this.returndate = returndate;
	}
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
	public String getBorrower() {
		return borrower;
	}
	public void setBorrower(String borrower) {
		this.borrower = borrower;
	}
	public Date getReturndate() {
		return returndate;
	}
	public void setReturndate(Date returndate) {
		this.returndate = returndate;
	}
    
    

}
