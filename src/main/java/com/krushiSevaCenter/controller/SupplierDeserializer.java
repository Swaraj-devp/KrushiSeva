package com.krushiSevaCenter.controller;

import java.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.fasterxml.jackson.core.JsonParser;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.DeserializationContext;
import com.fasterxml.jackson.databind.JsonDeserializer;
import com.krushiSevaCenter.dao.SupplierDao;
import com.krushiSevaCenter.entity.Supplier;

@Component
public class SupplierDeserializer extends JsonDeserializer<Supplier> {

    @Autowired
    private SupplierDao supplierRepository;

    @Override
    public Supplier deserialize(JsonParser p, DeserializationContext ctxt) throws IOException, JsonProcessingException {
        String supplierId = p.getText();  // Get supplierId as a string
        
        // Check if supplierId is null or empty
        if (supplierId == null || supplierId.trim().isEmpty()) {
            return null;  // Return null or throw an exception based on your business logic
        }
        
        
        try {
            // Convert supplierId to an Integer or Long (depending on your type)
            Long id = Long.parseLong(supplierId);

            // Fetch Supplier from the repository
            return supplierRepository.findById(id)
                    .orElseThrow(() -> new RuntimeException("Supplier not found with id: " + id));

        } catch (NumberFormatException e) {
            throw new RuntimeException("Invalid supplierId: " + supplierId);  // Handle invalid ID format
        }
    }
}
