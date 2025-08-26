package com.krushiSevaCenter.dao;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.krushiSevaCenter.entity.CustomerBill;

@Repository
public interface CustomerInvoiceRepository extends JpaRepository<CustomerBill, Long> {

    @Query("SELECT new map(SUM(c.amount) as totalSales, c.date as salesDate) " +
           "FROM CustomerBill c WHERE c.date BETWEEN :startDate AND :endDate " +
           "GROUP BY c.date")
	List<Map<String, Object>> getSalesData(@Param("startDate") LocalDate startDate,
			@Param("endDate") LocalDate endDate);


    
//	@Query("SELECT new map(SUM(c.amount) as totalSales, c.date as salesDate) " + "FROM CustomerBill c "
//			+ "WHERE c.date BETWEEN :startDate AND :endDate " + "GROUP BY c.date")
//	List<Map<String, Object>> getSalesDataa(LocalDate startDate, LocalDate endDate);
   
}


