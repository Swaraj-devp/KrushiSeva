package com.krushiSevaCenter.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.krushiSevaCenter.dao.CustomerBillDao;
import com.krushiSevaCenter.entity.CustomerBill;

@Controller
public class CustomerBillController {

	
	 @Autowired
	    private CustomerBillDao customerBillRepository;

	    @GetMapping("/getLastBill")
	    public String getLastBill(Model model) {
	        CustomerBill lastBill = customerBillRepository.findLastCustomerBill();
	        if (lastBill != null) {
	            model.addAttribute("billNo", lastBill.getId()); 
	        } else {
	            model.addAttribute("billNo", "1"); 
	        }
	        return "customer/receipt"; 
	    }
	    
	    
	    
	    
}
