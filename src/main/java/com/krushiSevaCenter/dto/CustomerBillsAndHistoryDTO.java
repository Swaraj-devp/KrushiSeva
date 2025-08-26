package com.krushiSevaCenter.dto;

import java.util.List;

import com.krushiSevaCenter.entity.CustomerBill;
import com.krushiSevaCenter.entity.CustomerHistory;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@AllArgsConstructor
@NoArgsConstructor
public class CustomerBillsAndHistoryDTO {
    private List<CustomerBill> bills;
    private List<CustomerHistory> histories;
}
