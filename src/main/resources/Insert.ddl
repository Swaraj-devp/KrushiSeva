INSERT INTO `krushi`.`users` (`id`, `email`, `password`, `role`, `reset_token`) VALUES ('1', 'riya@gmail.com', '123', 'superuser', '');

INSERT INTO `manufacture` (`mfr`, `shortname`, `address`, `city`, `pincode`, `telephoneno`, `mobile`, `email`, `webaddress`)
VALUES 
('Manufacturer A', 'MFA', '123 Main St', 'City A', '123456', 1234567890, 9876543210, 'email@example.com', 'www.manufacturerA.com'),
('Manufacturer B', 'MFB', '456 Side St', 'City B', '654321', 1234567891, 9876543211, 'emailb@example.com', 'www.manufacturerB.com');



INSERT INTO `productdtls` (`productname`, `manufacture`, `itemtype`, `packing`, `batchno`, `godown`, `rack`, `openingstock`, `expirydate`, `hsncode`, `purchasegst`, `gst`, `purchaseprice`, `mrp`, `cashprice`, `creditprice`, `wholesale`, `creditwholesale`, `barcode`)
VALUES 
('Product A', 1, 'Item Type 1', 'Box', 'Batch001', 'Godown 1', 'Rack A', '100', '2024-12-31', '1234', '18%', '12%', '100', '150', '140', '135', '130', '125', 'Barcode001'),
('Product B', 2, 'Item Type 2', 'Packet', 'Batch002', 'Godown 2', 'Rack B', '200', '2025-06-30', '5678', '18%', '12%', '80', '120', '115', '110', '105', '100', 'Barcode002');


INSERT INTO `companydtls` (`id`, `address`, `bstno`, `callforservices`, `city`, `company_name`, `cstno`, `email`, `gstno`, `licsno1`, `licsno2`, `licsno3`, `licsno4`, `licsno5`, `mobile_no`, `pincode`, `state`, `telephone_no`, `web_address`)
VALUES 
(1, '789 Market St', 'BST001', '1800-123-456', 'City A', 'Company A', 'CST001', 'companya@example.com', 'GST001', 'LIC001', 'LIC002', 'LIC003', 'LIC004', 'LIC005', '9876543210', '123456', 'State A', '1234567890', 'www.companya.com');


INSERT INTO `customers` (`customer_name`, `area`, `address`, `taluka`, `district`, `state`, `group`, `categories`, `mobile_no`, `email_id`, `gst_no`, `aadhar_no`, `pin_code`, `opening_balance`, `payment_type`, `interest`, `interest_type`, `gst`, `status`, `birthday`, `remaining_amount`)
VALUES 
('Customer A', 'Area 1', '456 Street', 'Taluka 1', 'District 1', 'State A', 'Group 1', 'Category 1', 9876543210, 'customera@example.com', 'GST12345', '123456789012', '123456', '5000', 'Cash', '5%', 'Fixed', '18%', 'Active', '1980-01-01', '1000');


INSERT INTO `rackno` (`rack`)
VALUES 
('Rack A'), 
('Rack B');


INSERT INTO `supplier` (`name`, `contact`, `address`, `state`, `city`, `pincode`, `email`, `mobile_no`, `adhar_card_no`, `opening_balance`, `credit`, `gst_no`, `gst_type`)
VALUES 
('Supplier A', 9876543210, '789 Warehouse St', 'State B', 'City B', 654321, 'suppliera@example.com', 9876543211, 123456789012, 10000, '30 Days', 'GST123456', 'Regular');
