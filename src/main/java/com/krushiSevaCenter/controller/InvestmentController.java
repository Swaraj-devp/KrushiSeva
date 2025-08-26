package com.krushiSevaCenter.controller;

import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.krushiSevaCenter.entity.PurchaseBill;
import com.krushiSevaCenter.service.InvestmentService;

@Controller
public class InvestmentController {

	
	@RequestMapping("/invest")
	public String investment() {
		
		return "purchaseBorrow/investment";
	}
	
    @Autowired
    private InvestmentService purchaseBillService;
    
    
  
    
    @GetMapping("/investments")
    public String getInvestments(@RequestParam(value = "period", defaultValue = "monthly") String period,
                                 Model model) {
        LocalDate endDate = LocalDate.now();
        LocalDate startDate = calculateStartDate(period);

        double total = 0.0;
        switch (period.toLowerCase()) {
            case "3monthly":
                total = purchaseBillService.getQuarterlyTotal(startDate, endDate);
                break;
            case "6monthly":
                total = purchaseBillService.getSixMonthlyTotal(startDate, endDate);
                break;
            case "yearly":
                total = purchaseBillService.getYearlyTotal(startDate, endDate);
                break;
            case "monthly":
            default:
                total = purchaseBillService.getMonthlyTotal(startDate, endDate);
                break;
        }

        model.addAttribute("total", total);
        model.addAttribute("period", period);
        return "purchaseBorrow/investment"; 
    }

    private LocalDate calculateStartDate(String period) {
        LocalDate endDate = LocalDate.now();
        switch (period.toLowerCase()) {
            case "3monthly":
                return endDate.minusMonths(3).withDayOfMonth(1);
            case "6monthly":
                return endDate.minusMonths(6).withDayOfMonth(1);
            case "yearly":
                return endDate.withDayOfYear(1);
            case "monthly":
            default:
                return endDate.withDayOfMonth(1);
        }
    }
    
    
  

    
    
    
    
}

