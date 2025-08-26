package com.krushiSevaCenter.service;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.krushiSevaCenter.dao.CustomerHistoryDao;
import com.krushiSevaCenter.dao.CustomerInvoiceRepository;
import com.krushiSevaCenter.dao.ProductDao;
import com.krushiSevaCenter.dao.PurchaseBillRepository;

@Service
public class ProfitLossService {

	@Autowired
	private ProductDao productDao;

	@Autowired
	private CustomerHistoryDao customerHistoryDao;

	@Autowired
	private CustomerInvoiceRepository customerInvoiceRepository;

	@Autowired
	private PurchaseBillRepository purchaseBillRepository;

	public List<Map<String, Object>> getSalesData(LocalDate startDate, LocalDate endDate) {
		return customerInvoiceRepository.getSalesData(startDate, endDate);
	}

	public List<Map<String, Object>> getPurchaseData(LocalDate startDate, LocalDate endDate) {
		return purchaseBillRepository.getPurchaseData(startDate, endDate);
	}

//	public List<Map<String, Object>> getPurchaseDataLast30Days() {
////	
//
//		List<Map<String, Object>> quantity = customerHistoryDao.findCustomerHistoriesForLast30Days();
//
////	
//
//		for (Map<String, Object> record : quantity) {
////			
//			long quantityy = (long) record.get("quantity");
//
//
//			System.out.println("Customer ID: " + ", Quantity: " + quantityy);
//		}
//
//		return quantity;
//	}
//
//
//
//	public List<Map<String, Object>> getAllPurchasePrices() {
//		List<Map<String, Object>> prices = productDao.findAllPurchasePrices();
//		if (prices != null && !prices.isEmpty()) {
//			System.out.println("Purchase Prices: " + prices);
//		} else {
//			System.out.println("No purchase prices found.");
//		}
//		return prices;

	public List<Map<String, Object>> getPurchaseDataLast30Days() {

		LocalDate endDate = LocalDate.now();
		LocalDate startDate = endDate.minusDays(29);

		List<Map<String, Object>> quantities = customerHistoryDao.findQuantitiesForLast30Days(startDate, endDate);

		for (Map<String, Object> record : quantities) {
			long quantity = (long) record.get("quantity");
			System.out.println("Product ID: " + record.get("productId") + ", Quantity: " + quantity);
		}

		return quantities;
	}

	public List<Map<String, Object>> getPurchaseDataLast90Days() {

		LocalDate endDate = LocalDate.now();
		LocalDate startDate = endDate.minusDays(89);

		List<Map<String, Object>> quantities = customerHistoryDao.findQuantitiesForLast30Days(startDate, endDate);

		for (Map<String, Object> record : quantities) {
			long quantity = (long) record.get("quantity");
			System.out.println("Product ID: " + record.get("productId") + ", Quantity: " + quantity);
		}

		return quantities;
	}

	public List<Map<String, Object>> getPurchaseDataLast1Year() {

		LocalDate endDate = LocalDate.now();
		LocalDate startDate = endDate.minusYears(1);

		List<Map<String, Object>> quantities = customerHistoryDao.findQuantitiesForLast30Days(startDate, endDate);

		for (Map<String, Object> record : quantities) {
			long quantity = (long) record.get("quantity");
			System.out.println("Product ID: " + record.get("productId") + ", Quantity: " + quantity);
		}

		return quantities;
	}

	public List<Map<String, Object>> getPurchaseDataLastAllTime() {

		LocalDate endDate = LocalDate.now();
		LocalDate startDate = LocalDate.of(2000, 1, 1);

		List<Map<String, Object>> quantities = customerHistoryDao.findQuantitiesForLast30Days(startDate, endDate);

		for (Map<String, Object> record : quantities) {
			long quantity = (long) record.get("quantity");
			System.out.println("Product ID: " + record.get("productId") + ", Quantity: " + quantity);
		}

		return quantities;
	}


	public List<Map<String, Object>> getAllPurchasePrices() {

		List<Map<String, Object>> prices = productDao.findAllPurchasePrices();


		if (prices != null && !prices.isEmpty()) {
			System.out.println("Purchase Prices: " + prices);
		} else {
			System.out.println("No purchase prices found.");
		}

		return prices;
	}

	public double calculateTotalPurchaseValue() {
		// Fetch data
		List<Map<String, Object>> quantities = getPurchaseDataLast30Days();
		List<Map<String, Object>> prices = getAllPurchasePrices();


		Map<Long, Double> priceMap = new HashMap<>();
		for (Map<String, Object> priceRecord : prices) {
			Long productId = (Long) priceRecord.get("productId");

			Number purchasePrice = (Number) priceRecord.get("purchasePrice");
			priceMap.put(productId, purchasePrice.doubleValue());
		}


		double totalValue = 0;

		for (Map<String, Object> quantityRecord : quantities) {
			Long productId = (Long) quantityRecord.get("productId");

			Number quantity = (Number) quantityRecord.get("quantity");

			Double purchasePrice = priceMap.get(productId);

			if (purchasePrice != null) {

				double value = purchasePrice * quantity.doubleValue();
				System.out.println("Product ID: " + productId + ", Quantity: " + quantity + ", Value: " + value);
				totalValue += value;
			} else {
				System.out.println("Purchase Price not found for product ID: " + productId);
			}
		}


		System.out.println("Total Purchase Value: " + totalValue);
		return totalValue;
	}


	public double calculateTotalPurchaseValue90days() {
		// Fetch data
		List<Map<String, Object>> quantities = getPurchaseDataLast90Days();
		List<Map<String, Object>> prices = getAllPurchasePrices();

		Map<Long, Double> priceMap = new HashMap<>();
		for (Map<String, Object> priceRecord : prices) {
			Long productId = (Long) priceRecord.get("productId");

			Number purchasePrice = (Number) priceRecord.get("purchasePrice");
			priceMap.put(productId, purchasePrice.doubleValue());
		}

		double totalValue = 0;

		for (Map<String, Object> quantityRecord : quantities) {
			Long productId = (Long) quantityRecord.get("productId");

			Number quantity = (Number) quantityRecord.get("quantity");

			Double purchasePrice = priceMap.get(productId);

			if (purchasePrice != null) {

				double value = purchasePrice * quantity.doubleValue();
				System.out.println("Product ID: " + productId + ", Quantity: " + quantity + ", Value: " + value);
				totalValue += value;
			} else {
				System.out.println("Purchase Price not found for product ID: " + productId);
			}
		}

		System.out.println("Total Purchase Value: " + totalValue);
		return totalValue;
	}

	public double calculateTotalPurchaseValue1Year() {
		// Fetch data
		List<Map<String, Object>> quantities = getPurchaseDataLast1Year();
		List<Map<String, Object>> prices = getAllPurchasePrices();

		Map<Long, Double> priceMap = new HashMap<>();
		for (Map<String, Object> priceRecord : prices) {
			Long productId = (Long) priceRecord.get("productId");

			Number purchasePrice = (Number) priceRecord.get("purchasePrice");
			priceMap.put(productId, purchasePrice.doubleValue());
		}

		double totalValue = 0;

		for (Map<String, Object> quantityRecord : quantities) {
			Long productId = (Long) quantityRecord.get("productId");

			Number quantity = (Number) quantityRecord.get("quantity");

			Double purchasePrice = priceMap.get(productId);

			if (purchasePrice != null) {

				double value = purchasePrice * quantity.doubleValue();
				System.out.println("Product ID: " + productId + ", Quantity: " + quantity + ", Value: " + value);
				totalValue += value;
			} else {
				System.out.println("Purchase Price not found for product ID: " + productId);
			}
		}

		System.out.println("Total Purchase Value: " + totalValue);
		return totalValue;
	}

	public double calculateTotalPurchaseValueAllTime()
	{
		// Fetch data
		List<Map<String, Object>> quantities = getPurchaseDataLastAllTime();
		List<Map<String, Object>> prices = getAllPurchasePrices();

		Map<Long, Double> priceMap = new HashMap<>();
		for (Map<String, Object> priceRecord : prices) {
			Long productId = (Long) priceRecord.get("productId");

			Number purchasePrice = (Number) priceRecord.get("purchasePrice");
			priceMap.put(productId, purchasePrice.doubleValue());
		}

		double totalValue = 0;

		for (Map<String, Object> quantityRecord : quantities) {
			Long productId = (Long) quantityRecord.get("productId");

			Number quantity = (Number) quantityRecord.get("quantity");

			Double purchasePrice = priceMap.get(productId);

			if (purchasePrice != null) {

				double value = purchasePrice * quantity.doubleValue();
				System.out.println("Product ID: " + productId + ", Quantity: " + quantity + ", Value: " + value);
				totalValue += value;
			} else {
				System.out.println("Purchase Price not found for product ID: " + productId);
			}
		}

		System.out.println("Total Purchase Value: " + totalValue);
		return totalValue;
	}

//Calculate Profit Loss


	public double calculateProfitLossLast30days() {
		double totalPurchaseValue = calculateTotalPurchaseValue(); // Get total purchase value
		double totalSalesValue = getTotalSalesForLast30Days(); // Get total sales value

		// Calculate net total
		double Total = totalSalesValue - totalPurchaseValue;

		// Print or return the net total as needed
		System.out.println("Net Total (Purchases - Sales): " + Total);
		return Total;
	}

	public double calculateProfitLossLast90days() {
		double totalPurchaseValue = calculateTotalPurchaseValue90days(); // Get total purchase value
		double totalSalesValue = getTotalSalesForLast90Days(); // Get total sales value

		// Calculate net total
		double Total = totalSalesValue - totalPurchaseValue;

		// Print or return the net total as needed
		System.out.println("Net Total (Purchases - Sales): " + Total);
		return Total;
	}

	public double calculateProfitLossLast1Year() {
		double totalPurchaseValue = calculateTotalPurchaseValue1Year(); // Get total purchase value
		double totalSalesValue = getTotalSalesForLast1Year(); // Get total sales value

		// Calculate net total
		double Total = totalSalesValue - totalPurchaseValue;

		// Print or return the net total as needed
		System.out.println("Net Total (Purchases - Sales): " + Total);
		return Total;
	}

	public double calculateProfitLossAllTime() {
		double totalPurchaseValue = calculateTotalPurchaseValueAllTime(); // Get total purchase value
		double totalSalesValue = getTotalSalesForAllTime(); // Get total sales value

		// Calculate net total
		double Total = totalSalesValue - totalPurchaseValue;

		// Print or return the net total as needed
		System.out.println("Net Total (Purchases - Sales): " + Total);
		return Total;
	}


		// Total Sales

		public double getTotalSalesForLast30Days() {

	        LocalDate endDate = LocalDate.now();
			LocalDate startDate = endDate.minusDays(29);


			List<Map<String, Object>> salesData = customerInvoiceRepository.getSalesData(startDate, endDate);

	        return salesData.stream()
	                .mapToDouble(sale -> {

	                    Number totalSaleObj = (Number) sale.get("totalSales");
	                    return totalSaleObj != null ? totalSaleObj.doubleValue() : 0.0;
	                })
	                .sum();

		}

		public double getTotalSalesForLast90Days() {

			LocalDate endDate = LocalDate.now();
			LocalDate startDate = endDate.minusDays(90);


			List<Map<String, Object>> salesData = customerInvoiceRepository.getSalesData(startDate, endDate);

			return salesData.stream().mapToDouble(sale -> {

				Number totalSaleObj = (Number) sale.get("totalSales");
				return totalSaleObj != null ? totalSaleObj.doubleValue() : 0.0;
			}).sum();
		}

		public double getTotalSalesForLast1Year() {

			LocalDate endDate = LocalDate.now();
			LocalDate startDate = endDate.minusYears(1);


			List<Map<String, Object>> salesData = customerInvoiceRepository.getSalesData(startDate, endDate);

			return salesData.stream().mapToDouble(sale -> {

				Number totalSaleObj = (Number) sale.get("totalSales");
				return totalSaleObj != null ? totalSaleObj.doubleValue() : 0.0;
			}).sum();
		}

		public double getTotalSalesForAllTime() {

			LocalDate endDate = LocalDate.now();
			LocalDate startDate = LocalDate.of(2000, 1, 1);

			List<Map<String, Object>> salesData = customerInvoiceRepository.getSalesData(startDate, endDate);

			return salesData.stream().mapToDouble(sale -> {

				Number totalSaleObj = (Number) sale.get("totalSales");
				return totalSaleObj != null ? totalSaleObj.doubleValue() : 0.0;
			}).sum();
		}

		public List<Map<String, Object>> getProfitLossData(LocalDate startDate, LocalDate endDate) {

			return null;
		}
	}