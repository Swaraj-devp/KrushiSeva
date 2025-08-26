package com.krushiSevaCenter.controller;

import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.krushiSevaCenter.entity.BillHistory;
import com.krushiSevaCenter.entity.CustomerBill;
import com.krushiSevaCenter.entity.CustomerHistory;
import com.krushiSevaCenter.entity.customer;
import com.krushiSevaCenter.service.AllDetailsService;

@Controller
@RequestMapping("/alldetails")
public class AllDetailsController {

    @Autowired
    private AllDetailsService service;

   
    @RequestMapping("/by-mobile")
    public String getCustomerByMobileNo(@RequestParam long mobile_no, Model model,RedirectAttributes ra) {
        customer customer = service.getByMobileNo(mobile_no);
        
        if (customer != null) {
            CustomerBill totalRemainingAmountBill = service.getTotalRemainingAmountByMobileNo(mobile_no);
            List<BillHistory> billHistories = service.getBillHistoriesByCustomerMobileNo(mobile_no);
            
            model.addAttribute("customer", customer);
            model.addAttribute("totalRemainingAmount", totalRemainingAmountBill.getRemainingAmount());
            model.addAttribute("billHistories", billHistories);
            
            return "alldetails/all";
        } else {
        	ra.addFlashAttribute("errorMessage", "Customer not found");
            return "redirect:/customers/all";
        }
    }
    
    
    
    @GetMapping("/details")
    public String getCustomerHistory(@RequestParam("Customer_ID") int customerId, Model model,RedirectAttributes ra) {
        customer customer = service.getCustomerById(customerId);

        if (customer != null) {
            List<CustomerBill> customerBills = service.getCustomerBills(customer);

            if (customerBills.isEmpty()) {
            	ra.addFlashAttribute("errorMessage", "No bills found for this customer.");
                return "redirect:/customers/all";
            }

           
            model.addAttribute("bills", customerBills);

            
            List<CustomerHistory> customerHistories = customerBills.stream()
                    .flatMap(bill -> service.getCustomerHistoryByBill(bill).stream())
                    .collect(Collectors.toList());

            if (customerHistories.isEmpty()) {
            	ra.addFlashAttribute("errorMessage", "No history records found for this customer.");
                return "redirect:/customers/all";
            }

            model.addAttribute("customer", customer);
            model.addAttribute("histories", customerHistories);

            return "alldetails/customerBorrowDetails";
        } else {
        	ra.addFlashAttribute("errorMessage", "Customer not found");
            return "redirect:/customers/all";
        }
    }


}