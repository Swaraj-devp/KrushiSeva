package com.krushiSevaCenter.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.krushiSevaCenter.dao.ManuFactureDao;
import com.krushiSevaCenter.entity.ManuFacture;
@Service
public class ManuFactureService {

    @Autowired
    private ManuFactureDao dao;

    public ManuFacture addmanufacture(ManuFacture m) {
        // Check if a manufacturer with the same short name already exists
        ManuFacture existingManufacturer = dao.findByShortName(m.getShortName());
        if (existingManufacturer != null) {
            throw new RuntimeException("Manufacturer with short name '" + m.getShortName() + "' already exists.");
        }

        try {
            ManuFacture entity = dao.save(m);
            return entity;
        } catch (Exception e) {
            e.printStackTrace();
            return null; // Consider throwing a custom exception for better error handling
        }
    }

    public List<ManuFacture> getAllShortNames() {
        return dao.findAll();
    }
    
    
    public boolean addManuFacture(ManuFacture manufacture) {
        try {
        	dao.save(manufacture);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    
    public List<ManuFacture> getAllManufactures() {
        return dao.findAll();
    }

   
    public boolean delete(int id) {
		try {
			dao.deleteById(id);
			return true;

		} catch (Exception e) {
			e.printStackTrace();

			return false;
		}

	}

    // Get Manufacture by ID
    public ManuFacture getById(int id) {
        return dao.findById(id).orElse(null);
    }

    // Update Manufacture
    public boolean updateManuFacture(ManuFacture manufacture) {
        try {
        	dao.save(manufacture);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}

