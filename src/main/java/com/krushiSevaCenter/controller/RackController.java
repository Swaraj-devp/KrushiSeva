package com.krushiSevaCenter.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.krushiSevaCenter.entity.Rack;
import com.krushiSevaCenter.service.RackService;


@Controller
@RequestMapping("/addForm")
public class RackController {
	
	
	@Autowired
	private RackService rackService;
	
	
	@GetMapping
	public String addForm () {
		return "rack/add" ;
	}
	
	@PostMapping
	public String addRack(@ModelAttribute Rack rack, Model model, RedirectAttributes ra) {
		boolean isAdded = rackService.addRack(rack);
		if (isAdded) {
			ra.addFlashAttribute("successMessage", "Rack Added successfully");
			return "redirect:/addForm/allRacks";
		} else {
			ra.addFlashAttribute("errorMessage", "Unable to Add Rack");
			return "redirect:/addForm";
		}
	}
	
	@GetMapping("/allRacks")
	public String allRacks(Model model) {
	    List<Rack> rackList = rackService.getAllRack();
	    System.out.println("Racks fetched: " + rackList); 
	    model.addAttribute("item", rackList);
	    return "rack/allRacks";
	}
	@RequestMapping("/delete")
	public String delete(@RequestParam int id, Model model,RedirectAttributes ra) {

		boolean isDeleted = rackService.delete(id);
		if (isDeleted) {
			ra.addFlashAttribute("successMessage", "Rack deleted  successfully");
			return "redirect:/addForm/allRacks";
		} else {
			ra.addFlashAttribute("errorMessage", "Unable to delete Rack");
			return "redirect:/addForm";
		}
	}
	
	@GetMapping("/select")
	public String getRackById(@RequestParam int id, Model model,RedirectAttributes ra) {
	    Optional<Rack> rackOptional = rackService.getById(id);
	    if (rackOptional.isPresent()) {
	    	model.addAttribute("rack", rackOptional.get());
	        return "rack/update";
	    } else {
	    	ra.addFlashAttribute("errorMessage", "Rack not found");
	    	return "redirect:/addForm/allRacks";
	    }
	}
	
	@PostMapping("/update") 
	public String updateRack(@ModelAttribute Rack rack, Model model,RedirectAttributes ra) {
		boolean isUpdated = rackService.updateRack(rack);
    if (isUpdated) {
    	ra.addFlashAttribute("successMessage", "Rack updated successfully!");
    	return "redirect:/addForm/allRacks";
    } else {
    	ra.addFlashAttribute("errorMessage", "Rack update failed!");
    }
    return "redirect:/addForm/allRacks";
}
}