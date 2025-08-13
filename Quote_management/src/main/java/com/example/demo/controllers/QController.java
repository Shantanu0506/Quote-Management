package com.example.demo.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.demo.entities.Quote;
import com.example.demo.services.QuoteSer;

@Controller
public class QController {

	@Autowired
	QuoteSer qser;
	
	
	@GetMapping("/home")
	public String homePage() {
		return "index";
	}

	@PostMapping("/saveQuote")
	public String saveQuote(@ModelAttribute Quote q) {
		qser.saveQuote(q);
		return "redirect:/viewQuote";
	}
	
	
	@GetMapping("/viewQuote")
	public String viewQuote(Model m){
		List<Quote> li = qser.getAllQuote();
		m.addAttribute("quote", li);
		return "viewQuote";		
	}
	
	
	@GetMapping("/deleteQuote/{id}")
	public String deleteQuote(@PathVariable int id) {
		qser.deleteQuote(id);
		return "redirect:/viewQuote";
	}

	@GetMapping("/editQuote/{id}")
    public String editQuote(@PathVariable int id, Model m) {
        Quote q = qser.getQuote(id);
        m.addAttribute("quote", q);
        return "editQuote";
    }

	 @PostMapping("/updateQuote")
	    public String updateQuote(@ModelAttribute Quote q) {
	        qser.updateQuote(q);
	        return "redirect:/viewQuote";
	    }

}
