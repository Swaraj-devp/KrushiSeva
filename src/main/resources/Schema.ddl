	
   drop schema if exists `krushi`;
	CREATE SCHEMA `krushi`;
	
	USE `krushi`;

  CREATE TABLE `manufacture` (
  `id` int NOT NULL AUTO_INCREMENT,
  `mfr` varchar(255) DEFAULT NULL,
  `shortname` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `pincode` varchar(255) DEFAULT NULL,
  `telephoneno` bigint DEFAULT NULL,
  `mobile` bigint DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `webaddress` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
);



CREATE TABLE `productdtls` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `productname` varchar(255) DEFAULT NULL,
  `manufacture` int DEFAULT NULL,
  `itemtype` varchar(255) DEFAULT NULL,
  `packing` varchar(255) DEFAULT NULL,
  `batchno` varchar(255) DEFAULT NULL,
  `godown` varchar(255) DEFAULT NULL,
  `rack` varchar(255) DEFAULT NULL,
  `openingstock` varchar(255) DEFAULT NULL,
  `expirydate` date DEFAULT NULL,
  `hsncode` varchar(255) DEFAULT NULL,
  `purchasegst` varchar(255) DEFAULT NULL,
  `gst` varchar(255) DEFAULT NULL,
  `purchaseprice` varchar(255) DEFAULT NULL,
  `mrp` varchar(255) DEFAULT NULL,
  `cashprice` varchar(255) DEFAULT NULL,
  `creditprice` varchar(255) DEFAULT NULL,
  `wholesale` varchar(255) DEFAULT NULL,
  `creditwholesale` varchar(255) DEFAULT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `manufacture` (`manufacture`),
  CONSTRAINT `productdtls_ibfk_1` FOREIGN KEY (`manufacture`) REFERENCES `manufacture` (`id`)
);



 CREATE TABLE `companydtls` (
  `id` int NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `bstno` varchar(255) DEFAULT NULL,
  `callforservices` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `cstno` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gstno` varchar(255) DEFAULT NULL,
  `licsno1` varchar(255) DEFAULT NULL,
  `licsno2` varchar(255) DEFAULT NULL,
  `licsno3` varchar(255) DEFAULT NULL,
  `licsno4` varchar(255) DEFAULT NULL,
  `licsno5` varchar(255) DEFAULT NULL,
  `mobile_no` varchar(255) DEFAULT NULL,
  `pincode` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `telephone_no` varchar(255) DEFAULT NULL,
  `web_address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
);


  CREATE TABLE `customers` (
  `customer_ID` int NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(255) DEFAULT NULL,
  `area` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `taluka` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `group` varchar(255) DEFAULT NULL,
  `categories` varchar(255) DEFAULT NULL,
  `mobile_no` bigint DEFAULT NULL,
  `email_id` varchar(255) DEFAULT NULL,
  `gst_no` varchar(220) DEFAULT NULL,
  `aadhar_no` varchar(20) DEFAULT NULL,
  `pin_code` varchar(10) DEFAULT NULL,
  `opening_balance` varchar(255) DEFAULT NULL,
  `payment_type` varchar(50) DEFAULT NULL,
  `interest` varchar(255) DEFAULT NULL,
  `interest_type` varchar(50) DEFAULT NULL,
  `gst` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `birthday` date DEFAULT NULL,
  `remaining_amount` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`customer_ID`)
);

CREATE TABLE `remaining_transactions` (
  `id` bigint NOT NULL,
  `date` date DEFAULT NULL,
  `paid_amount` bigint DEFAULT NULL,
  `remaining_amount` bigint DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK5yku4vhcl8xhyw3k8xjxgm0f5` (`customer_id`),
  CONSTRAINT `FK5yku4vhcl8xhyw3k8xjxgm0f5` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_ID`)
);


CREATE TABLE `rackno` (
  `id` int NOT NULL,
  `rack` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
);
  
CREATE TABLE `customerinvoice` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `customer_id` bigint DEFAULT NULL,
  `amount` bigint DEFAULT NULL,
  `paid_amount` bigint DEFAULT NULL,
  `remaining_amount` bigint DEFAULT NULL,
  `online_payment` bigint DEFAULT NULL,
  `cash_payment` bigint DEFAULT NULL,
  `pay_status` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `nextpayment_status` date DEFAULT NULL,
  `sell_type` varchar(255) DEFAULT NULL,
  `payment_type` varchar(255) DEFAULT NULL,
  `bill_No` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
);



  
CREATE TABLE `customerhistory` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `product_id` bigint DEFAULT NULL,
  `date` date DEFAULT NULL,
  `amount` bigint DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `bill_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bill_id` (`bill_id`),
  KEY `customer_id` (`customer_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `customerhistory_ibfk_1` FOREIGN KEY (`bill_id`) REFERENCES `customerinvoice` (`id`),
  CONSTRAINT `customerhistory_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_ID`),
  CONSTRAINT `customerhistory_ibfk_3` FOREIGN KEY (`product_id`) REFERENCES `productdtls` (`id`)
);






CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`));




CREATE TABLE `billhistory` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `bill_id` bigint DEFAULT NULL,
  `online_paid` double DEFAULT NULL,
  `cash_paid` double DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `next_payment_status` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_bill_history_customer_bill` (`bill_id`),
  CONSTRAINT `fk_bill_history_customer_bill` FOREIGN KEY (`bill_id`) REFERENCES `customerinvoice` (`id`)
);

 
 
CREATE TABLE `supplier` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `contact` bigint DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `city` varchar(45) DEFAULT NULL,
  `pincode` bigint DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `mobile_no` bigint DEFAULT NULL,
  `adhar_card_no` bigint DEFAULT NULL,
  `opening_balance` bigint DEFAULT NULL,
  `credit` varchar(45) DEFAULT NULL,
  `gst_no` varchar(255) DEFAULT NULL,
  `gst_type` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE `purchasebill` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `supplier_id` bigint DEFAULT NULL,
  `order_number` bigint DEFAULT NULL,
  `amount` bigint DEFAULT NULL,
  `paid_amount` bigint DEFAULT NULL,
  `remaining_amount` bigint DEFAULT NULL,
  `online_payment` bigint DEFAULT NULL,
  `cash_payment` bigint DEFAULT NULL,
  `pay_status` varchar(45) DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `nextpayment_status` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `purchasebill_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`)
);


  CREATE TABLE `supplierhistory` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `supplier_id` bigint DEFAULT NULL,
  `product_id` bigint DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `amount` bigint DEFAULT NULL,
  `quantity` bigint DEFAULT NULL,
  `purchase_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_id` (`purchase_id`),
  KEY `FK2hysnxw7yb6i5411k8xc4mhw0` (`supplier_id`),
  KEY `FK1xdo192srwt3f1ofui1mt7yo3` (`product_id`),
  CONSTRAINT `FK1xdo192srwt3f1ofui1mt7yo3` FOREIGN KEY (`product_id`) REFERENCES `productdtls` (`id`),
  CONSTRAINT `FK2hysnxw7yb6i5411k8xc4mhw0` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`),
  CONSTRAINT `supplierhistory_ibfk_1` FOREIGN KEY (`purchase_id`) REFERENCES `purchasebill` (`id`)
) ;


CREATE TABLE `krushi`.`purchasebillhistory` (
  `id` BIGINT(255) NOT NULL AUTO_INCREMENT,
  `bill_id` BIGINT(255) NULL,
  `online_paid` BIGINT(255) NULL,
  `cash_paid` BIGINT(255) NULL,
  `bill_date` DATE NULL,
  `next_payment_status` DATE NULL,
  PRIMARY KEY (`id`));

