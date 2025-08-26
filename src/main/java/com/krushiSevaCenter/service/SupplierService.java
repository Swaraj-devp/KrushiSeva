package com.krushiSevaCenter.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.krushiSevaCenter.dao.SupplierDao;
import com.krushiSevaCenter.entity.Supplier;

@Service
public class SupplierService {

    @Autowired
    private SupplierDao supplierRepository;

    public List<Supplier> searchSuppliers(String name) {
        return supplierRepository.findByNameContainingIgnoreCase(name);
    }
    public String addSupplier(Supplier supplier) {
        try {
            Optional<Supplier> existingSupplier = supplierRepository.findByNameAndMobileNo(supplier.getName(), supplier.getMobileNo());
            if (existingSupplier.isPresent()) {
            	return "Supplier with the same name and mobile number already exists.";
            }
            supplierRepository.save(supplier);
            return "Supplier saved successfully.";
        } catch (Exception e) {
            e.printStackTrace(); // Log the exception for debugging
            return "An error occurred while saving the supplier.";
        }
    }

    
    public List<Supplier> getActiveSuppliers() {
        return supplierRepository.findByStatus("active");
    }
    public boolean deleteSupplier(long id) {
        try {
        	supplierRepository.deleteById(id);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public Supplier getSupplierById(long id) {
        return supplierRepository.findById(id).orElse(null);
    }
    
    public Supplier getSupplier(long id) {
        return supplierRepository.findById(id).orElse(null);
    }

    public boolean updateSupplier(Supplier supplier) {
        try {
        	supplierRepository.save(supplier);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
    
    
  
}
