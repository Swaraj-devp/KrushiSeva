package com.krushiSevaCenter.dto;

import java.time.LocalDate;

import com.krushiSevaCenter.entity.Product;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class ProductInvoiceDTO {
    private Product productId;
    private String productName;
    private long quantity;
    private LocalDate latestDate; 
}
