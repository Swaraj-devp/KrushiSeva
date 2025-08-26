package com.krushiSevaCenter.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.krushiSevaCenter.dto.SupplierRequestDto;
import com.krushiSevaCenter.entity.Supplier;
import com.krushiSevaCenter.service.SupplierHistoryService;
import com.krushiSevaCenter.service.SupplierService;

@Controller
@RequestMapping("/suppliers")
public class SupplierController {

    @Autowired
    private SupplierService supplierService;
    
    @Autowired
    private SupplierHistoryService supplierHistoryService;

    @GetMapping("/search")
    public ResponseEntity<List<Supplier>> searchSuppliers(@RequestParam String name) {
        List<Supplier> suppliers = supplierService.searchSuppliers(name);
        return ResponseEntity.ok(suppliers);
    }
    
    @PostMapping("/add")
    public ResponseEntity<String> addSupplierBill(@RequestBody SupplierRequestDto dto) {
        supplierHistoryService.addBill(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body("Record added successfully");
    }
    
    
    
    @GetMapping("/addSupplierForm")
    public String addCompanyForm() {
        return "supplier/add";
    }
    
    @RequestMapping(method = RequestMethod.POST)
    public String addSupplier(@ModelAttribute Supplier supplier, Model model, RedirectAttributes ra) {
        // Set default status to "active"
        supplier.setStatus("active");

        String isAdded = supplierService.addSupplier(supplier);
        if (isAdded.equals("Supplier saved successfully.")) {
            ra.addFlashAttribute("successMessage", "Supplier Added successfully");
            return "redirect:/suppliers/all";
        } else if (isAdded.equals("Supplier with the same name and mobile number already exists.")) {
            ra.addFlashAttribute("errorMessage", "Supplier Already Exist");
            return "redirect:/suppliers/addSupplierForm";
        } else {
            ra.addFlashAttribute("errorMessage", "Unable to Add Supplier");
            return "redirect:/suppliers/addSupplierForm";
        }
    }

    
    @RequestMapping("/all")
    public String getAllSuppliers(Model model) {
       
        List<Supplier> supplierList = supplierService.getActiveSuppliers();
        model.addAttribute("supplierList", supplierList);
        return "supplier/all";
    }

    
    @GetMapping("/delete-supplier")
    public String deleteSupplier(@RequestParam int id, Model model,RedirectAttributes ra) {
        boolean isDeleted = supplierService.deleteSupplier(id);
        if (isDeleted) {
        	ra.addFlashAttribute("successMessage", "Supplier deleted successfully");
            return "redirect:/suppliers/all";
        } else {
        	ra.addFlashAttribute("errorMessage", "Unable to delete supplier");
            return "redirect:/suppliers/all";
        }
    }

    @GetMapping("/select-supplier")
    public String getSupplierById(@RequestParam int id, Model model,RedirectAttributes ra) {
        Supplier supplier = supplierService.getSupplierById(id);
        if (supplier != null) {
            model.addAttribute("supplier", supplier);
            return "supplier/update";
        } else {
        	ra.addFlashAttribute("errorMessage", "Supplier not found");
            return "redirect:/suppliers/all";
        }
    }

    @PostMapping("/update")
    public String updateSupplier(@ModelAttribute Supplier supplier, Model model,RedirectAttributes ra) {
        boolean isUpdated = supplierService.updateSupplier(supplier);
        if (isUpdated) {
        	ra.addFlashAttribute("successMessage", "Supplier updated successfully!");
            return "redirect:/suppliers/all";
        } else {
        	ra.addFlashAttribute("errorMessage", "Supplier update failed!");
            return "redirect:/suppliers/all";
        }
    }
    
    @GetMapping("/details")
    public String getSupplierdetails(@RequestParam int id, Model model,RedirectAttributes ra) {
        Supplier supplier = supplierService.getSupplier(id);
        if (supplier != null) {
            model.addAttribute("supplier", supplier);
            return "supplier/details";
        } else {
        	ra.addFlashAttribute("errorMessage", "Supplier not found");
            return "redirect:/suppliers/all";
        }
    }

    
    


}
