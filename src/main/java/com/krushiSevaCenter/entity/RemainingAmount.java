package com.krushiSevaCenter.entity;

import java.math.BigInteger;
import java.time.LocalDate;

import javax.annotation.Generated;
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

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Table(name = "RemainingTransactions")
@Entity
@Setter
@Getter
@AllArgsConstructor
@NoArgsConstructor
public class RemainingAmount {
	
	@GeneratedValue(strategy = GenerationType.AUTO)
	@Column(name = "id")
	@Id
	private BigInteger id;
	@ManyToOne
	@JsonDeserialize(using = CustomerDeserializer.class)
	@JsonBackReference
	@JoinColumn(name = "customer_id", referencedColumnName = "customer_ID")
	private customer customerId;

	@Column(name = "date")
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate date;

	@Column(name = "remainingAmount")
	private Long remainingAmount;

	@Column(name = "paidAmount")
	private Long paidAmount;


	@Column(name = "online_payment")
	private double onlinePayment;

	@Column(name = "cash_payment")
	private double cashPayment;

	


	

}
