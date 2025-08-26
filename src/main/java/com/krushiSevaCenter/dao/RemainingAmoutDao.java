package com.krushiSevaCenter.dao;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;

import com.krushiSevaCenter.entity.RemainingAmount;


public interface RemainingAmoutDao extends CrudRepository<RemainingAmount, Long> {

	@Override
    List<RemainingAmount> findAll();

	

	@Query("SELECT r FROM RemainingAmount r WHERE r.customerId.customer_ID = :customerId")
	List<RemainingAmount> findByCustomerId3(@Param("customerId") int i);

	
	@Query("SELECT r FROM RemainingAmount r WHERE r.customerId.customer_ID = :customerId")
	List<RemainingAmount> findByCustomerId(@Param("customerId") int customerId);




	void save(Optional<RemainingAmount> existingRecord);

	  @Query("SELECT ra FROM RemainingAmount ra WHERE ra.customerId.customer_ID = :customerId")
	    Optional<RemainingAmount> findByCustomerId2(@Param("customerId") int customerId);

}
