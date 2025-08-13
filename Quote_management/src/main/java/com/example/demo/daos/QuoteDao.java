package com.example.demo.daos;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.entities.Quote;
import com.example.demo.repositories.QuoteRepo;
import com.example.demo.services.QuoteSer;

@Service		
public class QuoteDao implements QuoteSer {

	@Autowired
	QuoteRepo qrepo;
	
	@Override
	public void saveQuote(Quote q) {
		qrepo.save(q);
		
	}

	@Override
	public List<Quote> getAllQuote() {
		return (List<Quote>) qrepo.findAll();
	}

	@Override
	public Quote getQuote(int id) {
		Optional<Quote> q = qrepo.findById(id);
        return q.orElse(null);
	}

	@Override
	public void updateQuote(Quote q) {
		qrepo.save(q);
	}

	@Override
	public void deleteQuote(int id) {
		qrepo.deleteById(id);
		
	}

}
