package com.krushiSevaCenter.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.krushiSevaCenter.entity.CustomerBill;
import com.krushiSevaCenter.entity.Product;
import com.krushiSevaCenter.entity.PurchaseBill;
import com.krushiSevaCenter.entity.User;
import com.krushiSevaCenter.service.MainDashboardService;
import com.krushiSevaCenter.service.ProfitLossService;

@Controller
public class MainDashboardController {

	@Autowired
	private MainDashboardService service;

	@Autowired
	private ProfitLossService profitLossService;

	@GetMapping("/home")
	public String getDashboardData(Model model, HttpServletRequest request) {
		HttpSession session = request.getSession();
		User user = (User) session.getAttribute("user");
		if (user == null) {
			return "redirect:/login";
		}

		// Existing service methods for dashboard data
		long count = service.countProductsExpiringInCurrentMonth();
		List<Product> expiringProducts = service.findProductsExpiringInCurrentMonth();

		long countLowStockProducts = service.countProductsOpeningStockLessThan(2);
		List<Product> lowStockProducts = service.findProductsOpeningStockLessThan(2);

		long countExpiredProducts = service.countExpiredProducts();
		List<Product> expiredProducts = service.findExpiredProducts();

		long countCustomersPaidToday = service.countCustomersPaidToday();
		List<CustomerBill> customersPaidToday = service.findCustomersPaidToday();

		long countBillsWithRemainingAmount = service.countBillsWithRemainingAmount();
		List<CustomerBill> billsWithRemainingAmount = service.findBillsWithRemainingAmount();

		long countPurchase = service.countPurchase();
		List<PurchaseBill> bills = service.listPurchase();

		long countSuppliersPaidToday = service.countSuppliersPaidToday();
		List<PurchaseBill> supplierPaidToday = service.findSuppliersPaidToday();

		model.addAttribute("count", count);
		model.addAttribute("expiringProducts", expiringProducts);

		model.addAttribute("countStockLessThanTwo", countLowStockProducts);
		model.addAttribute("productsWithStockLessThanTwo", lowStockProducts);

		model.addAttribute("countExpiredProducts", countExpiredProducts);
		model.addAttribute("expiredProducts", expiredProducts);

		model.addAttribute("countCustomersPaidToday", countCustomersPaidToday);
		model.addAttribute("customersPaidToday", customersPaidToday);

		model.addAttribute("countBillsWithRemainingAmount", countBillsWithRemainingAmount);
		model.addAttribute("billsWithRemainingAmount", billsWithRemainingAmount);

		model.addAttribute("countPurchase", countPurchase);
		model.addAttribute("bills", bills);

		model.addAttribute("countSuppliersPaidToday", countSuppliersPaidToday);
		model.addAttribute("supplierPaidToday", supplierPaidToday);

		double last30daysTotalSales = profitLossService.getTotalSalesForLast30Days();
		double last90daysTotalSales = profitLossService.getTotalSalesForLast90Days();
		double last1YearTotalSales = profitLossService.getTotalSalesForLast1Year();
		double allTiimeTotalSales = profitLossService.getTotalSalesForAllTime();

		model.addAttribute("last30daysTotalSales", last30daysTotalSales);
		model.addAttribute("last90daysTotalSales", last90daysTotalSales);
		model.addAttribute("last1YearTotalSales", last1YearTotalSales);
		model.addAttribute("allTiimeTotalSales", allTiimeTotalSales);

		model.addAttribute("last30daysTotalSalesToTable", last30daysTotalSales);

		// Purchase Data

		double getPurchaseDataLast30Days = profitLossService.calculateTotalPurchaseValue();
		double getPurchaseDataLast90Days = profitLossService.calculateTotalPurchaseValue90days();
		double getPurchaseDataLast1Year = profitLossService.calculateTotalPurchaseValue1Year();
		double getPurchaseDataLastAllTime = profitLossService.calculateTotalPurchaseValueAllTime();

		model.addAttribute("getPurchaseDataLast30Days", getPurchaseDataLast30Days);
		model.addAttribute("getPurchaseDataLast90Days", getPurchaseDataLast90Days);
		model.addAttribute("getPurchaseDataLast1Year", getPurchaseDataLast1Year);
		model.addAttribute("getPurchaseDataLastAllTime", getPurchaseDataLastAllTime);

		model.addAttribute("getPurchaseDataLast30DaysPurchase", getPurchaseDataLast30Days);

		// For Profit/Loss Data

		double get30daysProfitLossData = profitLossService.calculateProfitLossLast30days();
		double get90daysProfitLossData = profitLossService.calculateProfitLossLast90days();
		double get1YearProfitLossData = profitLossService.calculateProfitLossLast1Year();
		double getAllTimeProfitLossData = profitLossService.calculateProfitLossLast1Year();

		model.addAttribute("get30daysProfitLossData", get30daysProfitLossData);
		model.addAttribute("get90daysProfitLossData", get90daysProfitLossData);
		model.addAttribute("get1YearProfitLossData", get1YearProfitLossData);
		model.addAttribute("getAllTimeProfitLossData", getAllTimeProfitLossData);

		return "mainDashboard/index"; // This should map to your JSP page
	}

	@GetMapping("/demo")
	public String demo(Model model, HttpServletRequest request) {

		return "demo";
	}

//    private double calculateTotalProfitLoss(List<Map<String, Object>> profitLossData) {
//        return profitLossData.stream()
//				.mapToDouble(entry -> (Double) entry.get("totalSales"))
//                .sum();
//    }

}
