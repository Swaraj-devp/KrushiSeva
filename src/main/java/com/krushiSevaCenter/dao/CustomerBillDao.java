package com.krushiSevaCenter.dao;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.krushiSevaCenter.dto.BillRequestDto;
import com.krushiSevaCenter.entity.CustomerBill;
import com.krushiSevaCenter.entity.customer;

@Repository
public interface CustomerBillDao   extends CrudRepository<CustomerBill, Long>{
	
	@Override
	List<CustomerBill> findAll();
	
	 List<CustomerBill> findByNextPaymentStatus(LocalDate nextPaymentStatus);

	    long countByNextPaymentStatus(LocalDate nextPaymentStatus);
	    
	    long countByRemainingAmountGreaterThan(double remainingAmount);
	    
	    List<CustomerBill> findByRemainingAmountGreaterThan(double remainingAmount);

		void save(BillRequestDto dto);

		@Modifying
		@Transactional
		@Query("UPDATE CustomerBill cb SET cb.onlinePayment = :onlinePayment, cb.cashPayment = :cashPayment, cb.paidAmount = :paidAmount, cb.remainingAmount = :remainingAmount, cb.payStatus = :payStatus WHERE cb.id = :billId")
		void updatePayments(@Param("billId") Long billId, 
		                    @Param("onlinePayment") double onlinePayment, 
		                    @Param("cashPayment") double cashPayment, 
		                    @Param("paidAmount") double paidAmount, 
		                    @Param("remainingAmount") double remainingAmount, 
		                    @Param("payStatus") String payStatus);
		
		@Query("SELECT cb FROM CustomerBill cb WHERE cb.customerId.mobile_no = :mobileNo")
	    List<CustomerBill> findByCustomerId_MobileNo(@Param("mobileNo") long mobileNo);
		
		  @Query("SELECT b FROM CustomerBill b WHERE b.customerId.mobile_no = :mobile_no")
		    List<CustomerBill> findByCustomerMobileNo(@Param("mobile_no") long mobile_no);

		    @Query("SELECT b FROM CustomerBill b WHERE b.customerId.customer_ID = :customerId")
		    List<CustomerBill> findByCustomerId(@Param("customerId") int customerId);
		    
		    
		    List<CustomerBill> findByCustomerId(customer customerId);
		    
		    
		    @Query(value = "SELECT COUNT(*) FROM customerinvoice", nativeQuery = true)
		    Long findTotalRowCount();

		    
		    @Query(value = "SELECT * FROM customerinvoice ORDER BY id DESC LIMIT 1", nativeQuery = true)
		    CustomerBill findLastCustomerBill();
		
			
		    
		    
		    @Query("SELECT cb FROM CustomerBill cb WHERE cb.customerId.customer_name = :customerName AND cb.date = :date")
		    List<CustomerBill> findByCustomerId_Customer_nameAndDate(
		            @Param("customerName") String customerName,
		            @Param("date") LocalDate date
		    );
	}

	  
	


