package com.example.demo.entities;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class Quote {

	@Id
	@GeneratedValue(strategy=GenerationType.AUTO)
	private int id;
	private String author;
	private String content;
	private String category;
	public Quote() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Quote(int id, String author, String content, String category) {
		super();
		this.id = id;
		this.author = author;
		this.content = content;
		this.category = category;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getAuthor() {
		return author;
	}
	public void setAuthor(String author) {
		this.author = author;
	}
	public String getContent() {
		return content;
	}
	public void setContent(String content) {
		this.content = content;
	}
	public String getCategory() {
		return category;
	}
	public void setCategory(String category) {
		this.category = category;
	}
	@Override
	public String toString() {
		return "Quote [id=" + id + ", author=" + author + ", content=" + content + ", category=" + category + "]";
	}
	
	
	
}
