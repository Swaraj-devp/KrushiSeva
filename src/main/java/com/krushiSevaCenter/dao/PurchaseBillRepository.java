package com.krushiSevaCenter.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import com.krushiSevaCenter.entity.PurchaseBill;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

@Repository
public interface PurchaseBillRepository extends JpaRepository<PurchaseBill, Long> {
	
    @Query("SELECT new map(SUM(pb.amount) as totalPurchases, pb.date as purchaseDate) " +
           "FROM PurchaseBill pb WHERE pb.date BETWEEN :startDate AND :endDate " +
           "GROUP BY pb.date")
    List<Map<String, Object>> getPurchaseData(@Param("startDate") LocalDate startDate, @Param("endDate") LocalDate endDate);

    List<PurchaseBill> findBySupplierId_NameAndDate(String supplierName, LocalDate date);



}
