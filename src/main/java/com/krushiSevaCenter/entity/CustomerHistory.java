package com.krushiSevaCenter.entity;

import java.time.LocalDate;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.databind.annotation.JsonDeserialize;
import com.krushiSevaCenter.controller.CustomerDeserializer;
import com.krushiSevaCenter.controller.ProductDeserializer;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Table(name = "customerhistory")
public class CustomerHistory {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    @Column(name = "id")
    private long id;

    @ManyToOne
    @JsonDeserialize(using = CustomerDeserializer.class)
    @JsonBackReference
    @JoinColumn(name = "customer_id", referencedColumnName = "customer_ID")
    private customer customerId; 
    @ManyToOne
    @JsonDeserialize(using = ProductDeserializer.class)
    @JoinColumn(name = "product_id", referencedColumnName = "id")
    private Product productId;  

    @Column(name = "date")
    private LocalDate date;

    @Column(name = "amount")
    private Double amount;

    @Column(name = "quantity")
    private long quantity;

    @ManyToOne
    @JoinColumn(name = "bill_id") 
    private CustomerBill billId; 
}
