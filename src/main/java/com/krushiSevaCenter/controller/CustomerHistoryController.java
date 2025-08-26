package com.krushiSevaCenter.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.krushiSevaCenter.dto.BillRequestDto;
import com.krushiSevaCenter.dto.ReturnPolicyDto;
import com.krushiSevaCenter.entity.Product;
import com.krushiSevaCenter.service.CustomerHistoryService;
import com.krushiSevaCenter.service.ProductService;

@Controller
@RequestMapping("/customer")
public class CustomerHistoryController {

	@Autowired
	private CustomerHistoryService   service;
	
	@Autowired
	private ProductService   proservice;
	
	

@PostMapping("/addBill")
public ResponseEntity<String> addCustomerHistory(@RequestBody BillRequestDto dto) {
   
    service.addBill(dto);
    return ResponseEntity.status(HttpStatus.CREATED).body("record added successfully");
}

	 @GetMapping("/returnpolicy")
	    public String showReturnForm(Model model) {
	        List<Product> products = proservice.getAllProducts();
	        model.addAttribute("productlist", products);
	        model.addAttribute("returnPolicyDto", new ReturnPolicyDto());
	        return "products/return";
	    }


    @PostMapping("/return")
    public String addProduct(@ModelAttribute ReturnPolicyDto dto, Model model,RedirectAttributes ra) {
       
            Product returnedProduct = service.productReturn(dto);
            if (returnedProduct != null) {
            	ra.addFlashAttribute("successMessage", "Product return successfully.");
            	return "redirect:/products/allProd";
            } else {
            	ra.addFlashAttribute("errorMessage", "Product not found.");
            	return "redirect:/products/allProd";
            }
        } 
    
    
    
    
    @GetMapping("/returnPolicySupplier")
    public String showReturn(Model model) {
        List<Product> products = proservice.getAllProducts();
        model.addAttribute("productlist", products);
        model.addAttribute("returnPolicyDto", new ReturnPolicyDto());
        return "supplier/return";
    }
    
    @PostMapping("/returnSupplier")
    public String minusProduct(@ModelAttribute ReturnPolicyDto dto, Model model,RedirectAttributes ra) {
       
        Product product = proservice.findProductById(dto.getProductId());
        
        if (product != null) {
           
            if (dto.getQuantity() > product.getOpeningStock()) {
            	ra.addFlashAttribute("errorMessage", "Product not available for entered quantity.");
                return "redirect:/suppliers/all";
            }

            
            Product returnedProduct = service.productReturntoSupplier(dto);
            if (returnedProduct != null) {
            	ra.addFlashAttribute("successMessage", "Product returned successfully to Supplier");
                return "redirect:/products/allProd";
            } else {
            	ra.addFlashAttribute("errorMessage", "Product return failed.");
                return "redirect:/customer/returnPolicySupplier";
            }
        } else {
        	ra.addFlashAttribute("errorMessage", "Product not found.");
            return "redirect:/customer/returnPolicySupplier";
        }
    }

    }





