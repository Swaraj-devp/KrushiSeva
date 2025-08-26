package com.krushiSevaCenter.controller;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.krushiSevaCenter.dto.SupplierBillsAndHistoryDTO;
import com.krushiSevaCenter.entity.SupplierHistory;
import com.krushiSevaCenter.service.SupplierBillHistoryService;

@Controller
@RequestMapping("/supplierHistory")
public class SupplierBillHistoryController {

    @Autowired
    private SupplierBillHistoryService supplierHistoryService;

    @GetMapping("/bills/{supplierName}/{date}")
    public String fetchBillsForDate(@PathVariable String supplierName, @PathVariable String date, Model model) {
        LocalDate localDate = LocalDate.parse(date);
        SupplierBillsAndHistoryDTO billsAndHistory = supplierHistoryService.getBillsAndHistoryBySupplierAndDate(supplierName, localDate);

        model.addAttribute("bills", billsAndHistory.getBills());
        model.addAttribute("histories", billsAndHistory.getHistories());
        model.addAttribute("supplierName", supplierName);
        model.addAttribute("selectedDate", localDate);
        return "SupplierBill/view";
    }

    @GetMapping("/all")
    public String fetchAllSupplierHistory(Model model) {
        List<SupplierHistory> supplierHistoryList = supplierHistoryService.getAllSupplierHistory();

        Map<Object, Set<Object>> supplierHistoryGroupedBySupplier = supplierHistoryList.stream()
                .collect(Collectors.groupingBy(
                        history -> history.getSupplierId().getName(),
                        Collectors.mapping(
                                history -> history.getDate().format(DateTimeFormatter.ofPattern("yyyy-MM-dd")),
                                Collectors.toSet())
                ));

        model.addAttribute("supplierHistoryList", supplierHistoryGroupedBySupplier);
        return "SupplierBill/all";
    }
}
