package com.krushiSevaCenter.service;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.krushiSevaCenter.dao.CustomerBillDao;
import com.krushiSevaCenter.dao.CustomerHistoryDao;
import com.krushiSevaCenter.dto.CustomerBillsAndHistoryDTO;
import com.krushiSevaCenter.entity.CustomerBill;
import com.krushiSevaCenter.entity.CustomerHistory;

@Service
public class CustomerBillHistoryService {

    @Autowired
    private CustomerHistoryDao customerHistoryRepository;
    
    @Autowired
    private CustomerBillDao customerBillRepository;

    public List<CustomerHistory> getAllCustomerHistory() {
        return customerHistoryRepository.findAll();
    }
    
    public CustomerHistory getCustomerHistoryById(long id) {
        Optional<CustomerHistory> optionalHistory = customerHistoryRepository.findById(id);
        return optionalHistory.isPresent() ? optionalHistory.get() : null;
    }

   

    public CustomerBillsAndHistoryDTO getBillsAndHistoryByCustomerAndDate(String customerName, LocalDate date) {
        List<CustomerBill> bills = customerBillRepository.findByCustomerId_Customer_nameAndDate(customerName, date);
        List<CustomerHistory> histories = customerHistoryRepository.findByCustomerNameAndDate(customerName, date);
        
        return new CustomerBillsAndHistoryDTO(bills, histories);
    }
   
    public List<CustomerHistory> getCustomerHistoryByBillId(long billId) {
        return customerHistoryRepository.findAll().stream()
                .filter(history -> history.getBillId().getId() == billId)
                .collect(Collectors.toList());
    }
    
    
    public List<CustomerHistory> getCustomerHistoryByCustomerId(long customerId) {
        return customerHistoryRepository.findByCustomerId(customerId);
    }

}
