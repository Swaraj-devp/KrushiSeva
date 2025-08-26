package com.krushiSevaCenter.dto;

import java.util.List;
import com.krushiSevaCenter.entity.SupplierHistory;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import com.krushiSevaCenter.entity.PurchaseBill;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class SupplierBillsAndHistoryDTO {

    private List<PurchaseBill> bills;
    private List<SupplierHistory> histories;
}