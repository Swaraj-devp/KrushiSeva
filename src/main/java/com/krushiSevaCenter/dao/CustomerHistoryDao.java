package com.krushiSevaCenter.dao;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.krushiSevaCenter.dto.ProductInvoiceDTO;
import com.krushiSevaCenter.entity.CustomerBill;
import com.krushiSevaCenter.entity.CustomerHistory;
import com.krushiSevaCenter.entity.customer;

@Repository
public interface CustomerHistoryDao extends CrudRepository<CustomerHistory, Long> {

	@Override
	List<CustomerHistory> findAll();

	@Query("SELECT new com.krushiSevaCenter.dto.ProductInvoiceDTO(ch.productId, p.productName, SUM(ch.quantity), MAX(ch.date)) "
			+ "FROM CustomerHistory ch " + "JOIN Product p ON ch.productId = p.id "
			+ "WHERE ch.date BETWEEN :fromDate AND :toDate " + "GROUP BY ch.productId, p.productName")
	List<ProductInvoiceDTO> findInvoicesByDateRange(@Param("fromDate") LocalDate fromDate,
			@Param("toDate") LocalDate toDate);

	List<CustomerHistory> findByCustomerId(long customerId);

	@Query("SELECT h FROM CustomerHistory h WHERE h.customerId = :customerId")
	List<CustomerHistory> findCustomerHistoryByCustomerId(@Param("customerId") Integer customerId);

	@Query("SELECT h FROM CustomerHistory h WHERE h.customerId.customer_ID = :customerId")
	List<CustomerHistory> findCustomerHistoryByCustomerId(@Param("customerId") int customerId);

	List<CustomerHistory> findByCustomerId(customer customer);

	@Query("SELECT c.customerId AS customerId, SUM(c.quantity) AS quantity " + "FROM CustomerHistory c "
			+ "WHERE c.date BETWEEN :startDate AND :endDate " + "GROUP BY c.id")
	List<Map<String, Object>> findQuantitiesForLast30Days(@Param("startDate") LocalDate startDate,
			@Param("endDate") LocalDate endDate);

	List<CustomerHistory> findByBillId(CustomerBill bill);
	
	
	 @Query("SELECT ch FROM CustomerHistory ch WHERE ch.customerId.customer_name = :customerName AND ch.date = :date")
	    List<CustomerHistory> findByCustomerNameAndDate(
	            @Param("customerName") String customerName, 
	            @Param("date") LocalDate date
	    );
	 

}