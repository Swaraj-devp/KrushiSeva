package com.krushiSevaCenter.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.krushiSevaCenter.dao.BorrowingDao;
import com.krushiSevaCenter.dao.CustomerBillDao;
import com.krushiSevaCenter.dao.CustomerDao;
import com.krushiSevaCenter.dao.CustomerHistoryDao;
import com.krushiSevaCenter.entity.BillHistory;
import com.krushiSevaCenter.entity.CustomerBill;
import com.krushiSevaCenter.entity.CustomerHistory;
import com.krushiSevaCenter.entity.customer;

@Service
public class AllDetailsService {

    @Autowired
    private CustomerDao customerRepository;

    @Autowired
    private CustomerBillDao customerBillDao;

    @Autowired
    private BorrowingDao billHistoryDao;
    
    @Autowired
    private CustomerHistoryDao customerHistoryRepository;

    public customer getByMobileNo(long mobile_no) {
        return customerRepository.findByMobileNo(mobile_no);
    }

    public CustomerBill getTotalRemainingAmountByMobileNo(long mobile_no) {
        List<CustomerBill> bills = customerBillDao.findByCustomerMobileNo(mobile_no);
        
        double totalRemainingAmount = bills.stream().mapToDouble(CustomerBill::getRemainingAmount).sum();
        
        CustomerBill totalBill = new CustomerBill();
        totalBill.setRemainingAmount(totalRemainingAmount);
        
        return totalBill;
    }

    public List<BillHistory> getBillHistoriesByCustomerMobileNo(long mobileNo) {
        return billHistoryDao.findByCustomerMobileNo(mobileNo);
    }
    
   
	
	/*
	 * public customer getCustomerById(int customerId) { return
	 * customerRepository.findById(customerId).orElse(null); }
	 * 
	 * 
	 * public List<CustomerHistory> getCustomerHistory(customer customer) { return
	 * customerHistoryRepository.findByCustomerId(customer); }
	 */
    
    public customer getCustomerById(int customerId) {
        return customerRepository.findById(customerId).orElse(null);
    }

    public List<CustomerBill> getCustomerBills(customer customer) {
        return customerBillDao.findByCustomerId(customer);
    }

    public List<CustomerHistory> getCustomerHistoryByBill(CustomerBill bill) {
        return customerHistoryRepository.findByBillId(bill);
    }

}
