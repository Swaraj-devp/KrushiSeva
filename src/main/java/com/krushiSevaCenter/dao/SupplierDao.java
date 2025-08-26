package com.krushiSevaCenter.dao;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.krushiSevaCenter.entity.Supplier;

public interface SupplierDao extends CrudRepository<Supplier, Long> {
    @Override
    List<Supplier> findAll();
    
    List<Supplier> findByNameContainingIgnoreCase(String name);

	Optional<Supplier> findByNameAndMobileNo(String name, Long mobileNo);

	List<Supplier> findByStatus(String status);
}
