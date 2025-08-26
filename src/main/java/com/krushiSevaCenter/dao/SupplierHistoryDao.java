package com.krushiSevaCenter.dao;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.krushiSevaCenter.entity.SupplierHistory;

public interface SupplierHistoryDao extends CrudRepository<SupplierHistory, Long> {

	@Override
	List<SupplierHistory> findAll();

	 List<SupplierHistory> findBySupplierId_NameAndDate(String supplierName, LocalDate date);}

