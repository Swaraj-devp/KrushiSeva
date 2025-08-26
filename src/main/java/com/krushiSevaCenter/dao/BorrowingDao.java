package com.krushiSevaCenter.dao;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.krushiSevaCenter.entity.BillHistory;

@Repository
public interface BorrowingDao extends JpaRepository<BillHistory, Long> {

	List<BillHistory> findByBillId_Id(Long billId);
	
	 @Query("SELECT h FROM BillHistory h WHERE h.billId.id = :billId AND h.billDate = :date")
	    List<BillHistory> findByBillIdAndDate(@Param("billId") Long billId, @Param("date") LocalDate date);

	    @Query("SELECT h FROM BillHistory h JOIN h.billId b WHERE b.customerId.mobile_no = :mobileNo")
	    List<BillHistory> findByCustomerMobileNo(@Param("mobileNo") long mobileNo);
}
