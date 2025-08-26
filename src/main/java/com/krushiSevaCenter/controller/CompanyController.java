package com.krushiSevaCenter.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.krushiSevaCenter.entity.Company;
import com.krushiSevaCenter.service.CompanyService;

@Controller
@RequestMapping("/companies")
public class CompanyController {

    @Autowired
    private CompanyService service;

    @GetMapping("/addCompanyForm")
    public String addCompanyForm(RedirectAttributes ra) {
        if (service.isCompanyExists()) {
            ra.addFlashAttribute("errorMessage", "A company already exists. You cannot add another one.");
            return "redirect:/companies/all";
        }
        return "company/add";
    }


    @RequestMapping(method = RequestMethod.POST)
    public String addCompany(@ModelAttribute Company company, Model model ,RedirectAttributes ra) {
        boolean isAdded = service.addCompany(company);
        if (isAdded) {
        	ra.addFlashAttribute("successMessage", "Company Added successfully");
            return "redirect:/companies/all";
        } else {
        	ra.addFlashAttribute("errorMessage", "Unable to Add Company");
            return "redirect:/companies";
        }
    }
    
    
    @RequestMapping("/all")
    public String allData(Model model) {
        List<Company> companyList = service.getAllCompanies();
        model.addAttribute("companyList", companyList);
        return "company/all";
    }

    @RequestMapping("/delete-company")
    public String delete(@RequestParam int id, Model model ,RedirectAttributes ra) {
        boolean isDeleted = service.delete(id);
        if (isDeleted) {
        	ra.addFlashAttribute("successMessage", "Company deleted successfully");
            return "redirect:/companies/all";
        } else {
            model.addAttribute("errorMessage", "Unable to delete Company");
            return "redirect:/companies/all";
        }
    }

    @RequestMapping("/select-company")
    public String getCompanyById(@RequestParam int id, Model model,RedirectAttributes ra) {
        Company company = service.getById(id);
        if (company != null) {
            model.addAttribute("company", company);
            return "company/update";
        } else {
        	ra.addFlashAttribute("errorMessage", "Company not found");
            return "redirect:/companies";
        }
    }

    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String updateCompany(@ModelAttribute Company company, Model model,RedirectAttributes ra) {
        boolean isUpdated = service.updateCompany(company);
        if (isUpdated) {
        	ra.addFlashAttribute("successMessage", "Company updated successfully!");
            return "redirect:/companies/all";
        } else {
        	ra.addFlashAttribute("errorMessage", "Company update failed!");
        }
        return "redirect:/companies/all";
    }

    @RequestMapping("/details")
    public String getDetails(@RequestParam int id, Model model, RedirectAttributes ra) {
        Optional<Company> company = service.getDetails(id);
        
        if (company.isPresent()) {
            model.addAttribute("companydtls", company.get());  // Use company.get() to access the actual Company object
            return "company/details";
        } else {
            ra.addFlashAttribute("errorMessage", "Company not found");
            return "redirect:/companies";
        }
    }

}
