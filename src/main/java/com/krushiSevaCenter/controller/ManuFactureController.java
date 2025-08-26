package com.krushiSevaCenter.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.krushiSevaCenter.entity.ManuFacture;
import com.krushiSevaCenter.service.ManuFactureService;
@Controller
@RequestMapping("/manufacture")
public class ManuFactureController {

    @Autowired
    private ManuFactureService service;

    @ResponseBody
    @RequestMapping(method = RequestMethod.POST)
    public ResponseEntity<?> addManufacturer(@ModelAttribute ManuFacture m, Model model) {
        try {
            ManuFacture addedManufacturer = service.addmanufacture(m);
            return ResponseEntity.ok(addedManufacturer);
        } catch (RuntimeException e) {
         
            return ResponseEntity.status(HttpStatus.CONFLICT).body("Manufacturer already exists.");
        }
    }
    
    
    @RequestMapping("/form")
    public String showfrom() {
    	
    	return "manufacture/add";
    }
    
 
        @PostMapping("/add")
        public String addManuFacture(@ModelAttribute ManuFacture m, RedirectAttributes ra) {
            boolean isAdded = service.addManuFacture(m);
            if (isAdded) {
                ra.addFlashAttribute("successMessage", "Manufacturer added successfully");
                return "redirect:/manufacture/all";
            } else {
                ra.addFlashAttribute("errorMessage", "Unable to add Manufacturer");
                return "redirect:/manufacture/add";
            }
        }

       
        @GetMapping("/all")
        public String getAllManufactures(Model model) {
            List<ManuFacture> manufactureList = service.getAllManufactures();
            model.addAttribute("manufactures", manufactureList);
            return "manufacture/all";
        }

       
        @RequestMapping("/delete")
    	public String delete(@RequestParam int id, Model model,RedirectAttributes ra) {

    		boolean isDeleted = service.delete(id);
    		if (isDeleted) {
    			ra.addFlashAttribute("successMessage", "Manufacture deleted  successfully");
    			return "redirect:/manufacture/all";
    		} else {
    			ra.addFlashAttribute("errorMessage", "Unable to delete Product");
    			return "redirect:/manufacture/all";
    		}
    	}
       
        @RequestMapping("/select")
        public String getManufactureById(@RequestParam int id, Model model, RedirectAttributes ra) {
            ManuFacture manufacture = service.getById(id);
            if (manufacture != null) {
                model.addAttribute("manuFacture", manufacture);
                return "manufacture/update";
            } else {
                ra.addFlashAttribute("errorMessage", "Manufacturer not found");
                return "redirect:/manufacture/all";
            }
        }

       
        @PostMapping("/update")
        public String updateManufacture(@ModelAttribute ManuFacture manufacture, RedirectAttributes ra) {
            boolean isUpdated = service.updateManuFacture(manufacture);
            if (isUpdated) {
                ra.addFlashAttribute("successMessage", "Manufacturer updated successfully");
                return "redirect:/manufacture/all";
            } else {
                ra.addFlashAttribute("errorMessage", "Manufacturer update failed");
                return "redirect:/manufacture/all";
            }
        }
   

    
}
