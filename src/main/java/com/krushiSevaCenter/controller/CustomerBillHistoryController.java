package com.krushiSevaCenter.controller;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.krushiSevaCenter.dto.CustomerBillsAndHistoryDTO;
import com.krushiSevaCenter.entity.CustomerHistory;
import com.krushiSevaCenter.service.CustomerBillHistoryService;

@Controller
@RequestMapping("/customerHistory")
public class CustomerBillHistoryController {

    @Autowired
    private CustomerBillHistoryService customerHistoryService;

   
   

    
    
    @GetMapping("/bills/{customerName}/{date}")
    public String fetchBillsForDate(@PathVariable String customerName, @PathVariable String date, Model model) {
        LocalDate localDate = LocalDate.parse(date);
        CustomerBillsAndHistoryDTO billsAndHistory = customerHistoryService.getBillsAndHistoryByCustomerAndDate(customerName, localDate);
        
        model.addAttribute("bills", billsAndHistory.getBills());
        model.addAttribute("histories", billsAndHistory.getHistories());
        model.addAttribute("customerName", customerName);
        model.addAttribute("selectedDate", localDate);
        return "customerBill/view"; 
    }
    
   
    @GetMapping("/all")
    public String fetchAllCustomerHistory(Model model) {
        
        List<CustomerHistory> customerHistoryList = customerHistoryService.getAllCustomerHistory();

        
        Map<Object, Set<Object>> customerHistoryGroupedByCustomer = customerHistoryList.stream()
                .collect(Collectors.groupingBy(
                        history -> history.getCustomerId().getCustomer_name(), 
                        Collectors.mapping(
                                history -> history.getDate().format(DateTimeFormatter.ofPattern("yyyy-MM-dd")), 
                                Collectors.toSet()) 
                ));

       
        model.addAttribute("customerHistoryList", customerHistoryGroupedByCustomer);
        return "customerBill/all"; 
    }
}
