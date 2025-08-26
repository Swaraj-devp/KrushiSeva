package com.krushiSevaCenter.service;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.krushiSevaCenter.dao.PurchaseBillDao;
import com.krushiSevaCenter.entity.PurchaseBill;

@Service
public class InvestmentService {

	@Autowired
    private PurchaseBillDao purchaseBillRepository;
	
//
//    public double getMonthlyTotal(LocalDate startDate, LocalDate endDate) {
//        List<PurchaseBill> bills = purchaseBillRepository.findByDateBetween(startDate, endDate);
//        return bills.stream().mapToDouble(PurchaseBill::getAmount).sum();
//    }
//
//    public double getQuarterlyTotal(LocalDate startDate, LocalDate endDate) {
//        List<PurchaseBill> bills = purchaseBillRepository.findByDateBetween(startDate, endDate);
//        return bills.stream().mapToDouble(PurchaseBill::getAmount).sum();
//    }
//
//    public double getYearlyTotal(LocalDate startDate, LocalDate endDate) {
//        List<PurchaseBill> bills = purchaseBillRepository.findByDateBetween(startDate, endDate);
//        return bills.stream().mapToDouble(PurchaseBill::getAmount).sum();
//    }
	
	

	 public double getMonthlyTotal(LocalDate startDate, LocalDate endDate) {
	        List<PurchaseBill> bills = purchaseBillRepository.findByDateBetween(startDate, endDate);
	        return bills.stream().mapToDouble(PurchaseBill::getAmount).sum();
	    }

	    public double getQuarterlyTotal(LocalDate startDate, LocalDate endDate) {
	        List<PurchaseBill> bills = purchaseBillRepository.findByDateBetween(startDate, endDate);
	        return bills.stream().mapToDouble(PurchaseBill::getAmount).sum();
	    }

	    public double getSixMonthlyTotal(LocalDate startDate, LocalDate endDate) {
	        List<PurchaseBill> bills = purchaseBillRepository.findByDateBetween(startDate, endDate);
	        return bills.stream().mapToDouble(PurchaseBill::getAmount).sum();
	    }

	    public double getYearlyTotal(LocalDate startDate, LocalDate endDate) {
	        List<PurchaseBill> bills = purchaseBillRepository.findByDateBetween(startDate, endDate);
	        return bills.stream().mapToDouble(PurchaseBill::getAmount).sum();
	    }
	    
	    public PurchaseBill findById(long id) {
	        return purchaseBillRepository.findById(id).orElse(null);
	    }

	    
	   
}

