package com.krushiSevaCenter.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.krushiSevaCenter.entity.ManuFacture;
import com.krushiSevaCenter.entity.Product;
import com.krushiSevaCenter.entity.Rack;
import com.krushiSevaCenter.service.ManuFactureService;
import com.krushiSevaCenter.service.ProductQuantityService;
import com.krushiSevaCenter.service.ProductService;
import com.krushiSevaCenter.service.RackService;

@Controller
@RequestMapping("/products")
public class ProductController {

	@Autowired
	private ProductService productService;

	@Autowired
	private ProductQuantityService productQuantityService;

	@Autowired
	private RackService service;

	@Autowired
	private ManuFactureService mfrService;

	@PostMapping
	public String addProduct(@ModelAttribute Product p, Model model, RedirectAttributes ra) {
		boolean isAdded = productService.addProduct(p);
		if (isAdded) {
			ra.addFlashAttribute("successMessage", "Product Added successfully");
			return "redirect:/products/allProd";
		} else {
			ra.addFlashAttribute("errorMessage", "Unable to Add Product");
			return "redirect:/products";

		}

	}

	@RequestMapping("/allProd")
	public String alldata(Model model) {
		List<Product> productList = productService.getAllProducts();
		model.addAttribute("itemList", productList);
		return "products/all";
	}

	@RequestMapping("/delete")
	public String delete(@RequestParam long id, Model model, RedirectAttributes ra) {

		boolean isDeleted = productService.delete(id);
		if (isDeleted) {
			ra.addFlashAttribute("successMessage", "Product deleted  successfully");
			return "redirect:/products/allProd";
		} else {
			ra.addFlashAttribute("errorMessage", "Unable to delete Product");
			return "redirect:/products/allProd";
		}
	}

	@RequestMapping("/select")
	public String getProductById(@RequestParam long id, Model model, RedirectAttributes ra) {
		Product product = productService.getById(id);

		List<Rack> rack = service.getAllRack();
		model.addAttribute("racklist", rack);

		List<ManuFacture> shortNames = mfrService.getAllShortNames();
		model.addAttribute("shortnames", shortNames);
		if (product != null) {
			model.addAttribute("product", product);
			return "products/update";
		} else {
			ra.addFlashAttribute("errorMessage", "Product not found");
			return "redirect:/products/allProd";
		}
	}

	@RequestMapping(value = "/update", method = RequestMethod.POST)
	public String updateProduct(@ModelAttribute Product product, Model model, RedirectAttributes ra) {
		boolean isUpdated = productService.updateProduct(product);

		if (isUpdated) {
			ra.addFlashAttribute("successMessage", "Product updated successfully!");
			return "redirect:/products/allProd";
		} else {
			ra.addFlashAttribute("errorMessage", "Product update failed!");
		}

		return "redirect:/products/allProd";
	}

	@RequestMapping("/select-for-add-stock")
	public String getProductByIdForAddStock(@RequestParam int id, Model model, RedirectAttributes ra) {
		Product product = productService.getById(id);
		if (product != null) {
			model.addAttribute("product", product);
			return "products/updateStock";
		} else {
			ra.addFlashAttribute("errorMessage", "ProductStock not found");
			return "redirect:/products/allProd";
		}
	}

	@RequestMapping("/details")
	public String getDetails(@RequestParam long id, Model model, RedirectAttributes ra) {
		Product product = productService.getDetails(id);

		if (product != null) {
			model.addAttribute("product", product);
			return "products/details";
		} else {
			ra.addFlashAttribute("errorMessage", "Product not found");
			return "redirect:/products/allProd";
		}

	}

	@RequestMapping(value = "/updateStock", method = RequestMethod.POST)
	public String updateStock(@ModelAttribute Product product, Model model, RedirectAttributes ra) {
		boolean isUpdated = productService.updateStock(product);

		if (isUpdated) {
			ra.addFlashAttribute("successMessage", "Stock updated successfully!");
			return "redirect:/products/allProd";
		} else {
			ra.addFlashAttribute("errorMessage", "Stock update failed!");
		}

		return "redirect:/products/allProd";
	}

	@GetMapping("/search")
	public ResponseEntity<List<Product>> searchProductsByName(@RequestParam String productName) {
		List<Product> products = productService.searchProductsByName(productName);
		return ResponseEntity.ok(products);
	}

	@GetMapping("/checkAvailability")
	public ResponseEntity<Boolean> checkProductAvailability(@RequestParam long productId,
			@RequestParam long requiredQuantity) {
		boolean isAvailable = productQuantityService.checkProductAvailability(productId, requiredQuantity);
		return ResponseEntity.ok(isAvailable);
	}
}
