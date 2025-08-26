package com.krushiSevaCenter.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.krushiSevaCenter.dao.PurchaseBillDao;
import com.krushiSevaCenter.entity.PurchaseBill;

@Controller
public class PurchaseController {

	 @Autowired
	    private PurchaseBillDao purchaseBillRepository;
	
	@GetMapping( "/purchasereceipt" )
	public String addReceiptForm(Model model) {
		
		Long rowCount = purchaseBillRepository.findTotalRowCount();
		if (rowCount != null && rowCount > 0) {
		    model.addAttribute("billNo", rowCount + 1);
		} else {
		    model.addAttribute("billNo", "1");
		}

		return "supplier/receipt";
	}
}
