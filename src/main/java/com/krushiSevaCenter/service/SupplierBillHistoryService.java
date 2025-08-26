package com.krushiSevaCenter.service;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.krushiSevaCenter.dao.PurchaseBillRepository;
import com.krushiSevaCenter.dao.SupplierHistoryDao;
import com.krushiSevaCenter.dto.SupplierBillsAndHistoryDTO;
import com.krushiSevaCenter.entity.PurchaseBill;
import com.krushiSevaCenter.entity.SupplierHistory;

@Service
public class SupplierBillHistoryService {

    @Autowired
    private SupplierHistoryDao supplierHistoryDao; // Updated variable name to match DAO

    @Autowired
    private PurchaseBillRepository purchaseBillRepository;

    public SupplierBillsAndHistoryDTO getBillsAndHistoryBySupplierAndDate(String supplierName, LocalDate date) {
        List<PurchaseBill> bills = purchaseBillRepository.findBySupplierId_NameAndDate(supplierName, date); // Adjusted method call according to entity structure
        List<SupplierHistory> histories = supplierHistoryDao.findBySupplierId_NameAndDate(supplierName, date); // Adjusted method call according to entity structure
        
        return new SupplierBillsAndHistoryDTO(bills, histories);
    }

    public List<SupplierHistory> getAllSupplierHistory() {
        return supplierHistoryDao.findAll(); // Updated variable name to match DAO
    }
}
