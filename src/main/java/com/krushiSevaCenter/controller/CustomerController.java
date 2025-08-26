package com.krushiSevaCenter.controller;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.krushiSevaCenter.dao.CustomerBillDao;
import com.krushiSevaCenter.dto.ProductInvoiceDTO;
import com.krushiSevaCenter.entity.CustomerBill;
import com.krushiSevaCenter.entity.customer;
import com.krushiSevaCenter.service.CustomerHistoryService;
import com.krushiSevaCenter.service.CustomerService;

@Controller
@RequestMapping("/customers")
public class CustomerController {

	@Autowired
    private CustomerService customerService;
	
	@Autowired
	private CustomerHistoryService   service;


	 @Autowired
	    private CustomerBillDao customerBillRepository;
	
	 @GetMapping("/addCustomerForm")
		public String addCustomerForm() {
			
			
			return "customer/add";
		}

	 @RequestMapping(method = RequestMethod.POST)
	    public String addCustomer(@ModelAttribute customer customer, Model model, RedirectAttributes ra) {
		 customer.setStatus("active");
		 customer.setRemainingAmount(0);
	        boolean isAdded = customerService.addCustomer(customer);
	        if (isAdded) {
	            ra.addFlashAttribute("successMessage", "Customer Added Successfully");
	            return "redirect:/customers/all";
	        } else {
	            ra.addFlashAttribute("errorMessage", "Customer already exists with the same name and mobile number");
	            return "redirect:/customers/addCustomerForm"; 
	        }
	    }
	
	  @GetMapping("/search")
	    public ResponseEntity<List<customer>> searchCustomersByName(@RequestParam String customerName) {
	        List<customer> customers = customerService.searchCustomersByName(customerName);
	        return ResponseEntity.ok(customers);
	    }
	
	

	  @RequestMapping("/all")
	  public String alldata(Model model) {
	      List<customer> customerList = customerService.getActiveCustomers();
	      model.addAttribute("customerList", customerList);
	      return "customer/all";
	  }
	
	@RequestMapping("/delete-customer")
	public String delete(@RequestParam int Customer_ID, Model model ,RedirectAttributes ra) {

		boolean isDeleted = customerService.delete(Customer_ID);
		if (isDeleted) {
			ra.addFlashAttribute("successMessage", "Customer deleted  successfully");
			return "redirect:/customers/all";
		} else {
			ra.addFlashAttribute("errorMessage", "Unable to delete Customer");
			return "redirect:/customers";
		}
	}

	@RequestMapping("/select-customer")
	public String getCustomerById(@RequestParam int Customer_ID, Model model ,RedirectAttributes ra) {
		customer customer = customerService.getById(Customer_ID);

		if (customer != null) {
			 model.addAttribute("customer", customer);
			 return "customer/update"; 
		} else {
			ra.addFlashAttribute("errorMessage", "customer not found");
			return "redirect:/customers";
		}
	}

	@RequestMapping(value = "/update", method = RequestMethod.POST)
	public String updateCustomer(@ModelAttribute customer customer, Model model ,RedirectAttributes ra) {
		boolean isUpdated = customerService.updateCustomer(customer);

		if (isUpdated) {
			ra.addFlashAttribute("successMessage", "customer updated successfully!");
			return "redirect:/customers/all"; 
		} else {
			ra.addFlashAttribute("errorMessage", "customer update failed!");
			return "redirect:/customers/all";
		}

		
	}
	
	@RequestMapping("/details")
	public String getDetails(@RequestParam int Customer_ID, Model model ,RedirectAttributes ra) {
		customer customer = customerService.getDetails(Customer_ID);

	    if (customer != null) {
	    	model.addAttribute("customer", customer);
	        return "customer/details"; 
	    } else {
	    	ra.addFlashAttribute("errorMessage", "customer not found");
	    	return "redirect:/customers/all";
	    }
	}
	
	@GetMapping( "/addReceiptForm" )
	public String addReceiptForm(Model model) {
		
		Long rowCount = customerBillRepository.findTotalRowCount();
		if (rowCount != null && rowCount > 0) {
		    model.addAttribute("billNo", rowCount + 1);
		} else {
		    model.addAttribute("billNo", "1");
		}

	       
		return "customer/receipt";
	}


  
    
    @GetMapping("/remaining-amount")
    public ResponseEntity<Map<String, Double>> getRemainingAmount(@RequestParam int customerId) {
        double remainingAmount = customerService.getTotalRemainingAmount(customerId);
        Map<String, Double> response = new HashMap<>();
        response.put("remainingAmount", remainingAmount);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/customer-invoice")
    public String showCustomerInvoicePage(Model model) {
       
        return "customer/customer-invoice";
    }


    @GetMapping("/customer-invoice/search")
    public String searchCustomerInvoices(
            @RequestParam("fromDate") @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate fromDate,
            @RequestParam("toDate") @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate toDate,
            Model model) {

        List<ProductInvoiceDTO> invoices = service.findInvoicesByDateRange(fromDate, toDate);
        model.addAttribute("invoices", invoices);
        model.addAttribute("fromDate", fromDate);
        model.addAttribute("toDate", toDate);
        return "customer/customer-invoice";
    }
  }
