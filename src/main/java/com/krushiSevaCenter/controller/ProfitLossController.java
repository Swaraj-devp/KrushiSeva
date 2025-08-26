package com.krushiSevaCenter.controller;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.krushiSevaCenter.service.ProfitLossService;

@Controller
public class ProfitLossController {

    @Autowired
    private ProfitLossService profitLossService;

    @Autowired
    private ObjectMapper objectMapper;

    @GetMapping("/profit-loss-data")
    public String getProfitLossData(
            @RequestParam(value = "period", defaultValue = "30days") String period,
            Model model) {

        LocalDate endDate = LocalDate.now(ZoneId.systemDefault());
        LocalDate startDate = getStartDate(period);

        List<Map<String, Object>> profitLossData = profitLossService.getProfitLossData(startDate, endDate);

        String profitLossDataJson = "";
        try {
            profitLossDataJson = objectMapper.writeValueAsString(profitLossData);
        } catch (Exception e) {
            e.printStackTrace(); 
        }

        model.addAttribute("profitLossDataJson", profitLossDataJson);
        model.addAttribute("selectedPeriod", period);

        return "customer/profitLossChart"; 
    }
    private LocalDate getStartDate(String period) {
        LocalDate endDate = LocalDate.now(ZoneId.systemDefault());
        switch (period) {
            case "30days":
                return endDate.minusDays(29);
            case "90days":
                return endDate.minusDays(89);
            case "1year":
                return endDate.minusYears(1);
            case "all":
                return LocalDate.of(2000, 1, 1); 
                default:
                throw new IllegalArgumentException("Invalid period: " + period);
        }
    }
  
}
