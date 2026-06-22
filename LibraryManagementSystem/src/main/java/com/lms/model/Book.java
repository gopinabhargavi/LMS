package com.lms.model;

public class Book {
	private int id;
    private String bookName;
    private String author;
    private String isbn;
    private String category;
    private int quantity;
    private String publisher;
    private String shelfNo;
    public Book() {
		// TODO Auto-generated constructor stub
	}
	public Book(int id, String bookName, String author, String isbn, String category, int quantity, String publisher,
			String shelfNo) {
		super();
		this.id = id;
		this.bookName = bookName;
		this.author = author;
		this.isbn = isbn;
		this.category = category;
		this.quantity = quantity;
		this.publisher = publisher;
		this.shelfNo = shelfNo;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getBookName() {
		return bookName;
	}
	public void setBookName(String bookName) {
		this.bookName = bookName;
	}
	public String getAuthor() {
		return author;
	}
	public void setAuthor(String author) {
		this.author = author;
	}
	public String getIsbn() {
		return isbn;
	}
	public void setIsbn(String isbn) {
		this.isbn = isbn;
	}
	public String getCategory() {
		return category;
	}
	public void setCategory(String category) {
		this.category = category;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	public String getPublisher() {
		return publisher;
	}
	public void setPublisher(String publisher) {
		this.publisher = publisher;
	}
	public String getShelfNo() {
		return shelfNo;
	}
	public void setShelfNo(String shelfNo) {
		this.shelfNo = shelfNo;
	}
	@Override
	public String toString() {
		return "Book [id=" + id + ", bookName=" + bookName + ", author=" + author + ", isbn=" + isbn + ", category="
				+ category + ", quantity=" + quantity + ", publisher=" + publisher + ", shelfNo=" + shelfNo + "]";
	}
    
}
