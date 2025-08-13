package com.example.demo.services;

import java.util.List;

import com.example.demo.entities.Quote;

public interface QuoteSer {

	void saveQuote(Quote q);

	List<Quote> getAllQuote();

	Quote getQuote(int id);

	void updateQuote(Quote q);

	void deleteQuote(int id);

}
