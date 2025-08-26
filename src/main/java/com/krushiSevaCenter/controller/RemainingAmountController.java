package com.krushiSevaCenter.controller;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.krushiSevaCenter.entity.RemainingAmount;
import com.krushiSevaCenter.entity.customer;
import com.krushiSevaCenter.service.BorrowingService;
import com.krushiSevaCenter.service.CustomerService;
import com.krushiSevaCenter.service.RemainingAmountService;

@Controller
@RequestMapping("/remaining")
public class RemainingAmountController {

	@Autowired
	private CustomerService customerService;

	@Autowired
	private RemainingAmountService remainingAmountService;

	@Autowired
	private BorrowingService borrowservice;

	@RequestMapping("/all")
	public String alldata(Model model) {
		List<customer> remainingAmount = customerService.findAll();
		model.addAttribute("remainingAmount", remainingAmount);
		return "borrow/payBorrowAmount";
	}

	@RequestMapping("/details")
	public String getDetails(@RequestParam long id, Model model) {
		List<RemainingAmount> bills = remainingAmountService.getByCustomerId(id);
		model.addAttribute("transactions", bills);

		if (bills != null) {

			double totalRemainingAmount = bills.stream().mapToDouble(RemainingAmount::getRemainingAmount).sum();

			double totalPaidAmount = bills.stream().mapToDouble(RemainingAmount::getPaidAmount).sum();

			model.addAttribute("totalPaidAmount", totalPaidAmount);
			model.addAttribute("totalRemainingAmount", totalRemainingAmount);
			return "borrow/transactionDtls";
		} else {
			model.addAttribute("errorMessage", "Bill not found");
			return "redirect:/all";
		}
	}

	@RequestMapping("/collectPayment")
	public String collectPayment(@RequestParam long customerId, Model model) {
		customer customer = customerService.getById((int) customerId);
		model.addAttribute("customer", customer);
		return "borrow/collectPayment";
	}

	@PostMapping("/processPayment")
	public String processPayment(@RequestParam("customer_ID") int customerId,
			@RequestParam("remainingAmount") Long remainingAmount, @RequestParam("paymentDate") String paymentDate,
			@RequestParam("onlinePayment") double onlinePayment, @RequestParam("cashPayment") double cashPayment,
			Model model, RedirectAttributes ra) {

		// Fetch the customer entity
		Optional<customer> customerRecord = customerService.findById(customerId);

		if (!customerRecord.isPresent()) {
			ra.addFlashAttribute("errorMessage", "No customer found for the given customer ID.");
			return "borrow/payBorrowAmount";
		}

		customer customerEntity = customerRecord.get();

		RemainingAmount newRecord = new RemainingAmount();
		double totalPayment = onlinePayment + cashPayment;

		newRecord.setCustomerId(customerEntity);
		newRecord.setDate(LocalDate.parse(paymentDate));
		newRecord.setRemainingAmount(remainingAmount - (long) totalPayment);
		newRecord.setPaidAmount((long) totalPayment);
		newRecord.setOnlinePayment(onlinePayment);
		newRecord.setCashPayment(cashPayment);

		remainingAmountService.save(newRecord);

		customerEntity.setRemainingAmount(customerEntity.getRemainingAmount() - (long) totalPayment);
		customerService.save(customerEntity);

		ra.addFlashAttribute("successMessage", "Payment successfully processed and new record added!");

		return "redirect:/remaining/all";
	}

}
