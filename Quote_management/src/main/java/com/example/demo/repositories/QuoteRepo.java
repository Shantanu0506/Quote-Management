package com.example.demo.repositories;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.example.demo.entities.Quote;

@Repository
public interface QuoteRepo extends CrudRepository<Quote, Integer> {

}
