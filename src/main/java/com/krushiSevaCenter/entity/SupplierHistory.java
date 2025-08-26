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

import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.databind.annotation.JsonDeserialize;
import com.krushiSevaCenter.controller.CustomerDeserializer;
import com.krushiSevaCenter.controller.ProductDeserializer;
import com.krushiSevaCenter.controller.SupplierDeserializer;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "supplierhistory")
public class SupplierHistory {

	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	@Column(name = "id")
	private long id;

	@ManyToOne
	@JsonDeserialize(using = SupplierDeserializer.class)
	  @JsonBackReference("supplierHistory-supplier")
	@JoinColumn(name = "supplier_id", referencedColumnName = "id")
	private Supplier supplierId;

	@ManyToOne
	@JsonDeserialize(using = ProductDeserializer.class)
	@JsonBackReference("supplierHistory-product") 
	@JoinColumn(name = "product_id", referencedColumnName = "id")
	private Product productId;

	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column(name = "order_date")
	private LocalDate date;

	@Column(name = "amount")
	private double amount;

	@Column(name = "quantity")
	private Long quantity;

	@ManyToOne
	@JoinColumn(name = "purchase_id")
	private PurchaseBill purchaseId;
}
