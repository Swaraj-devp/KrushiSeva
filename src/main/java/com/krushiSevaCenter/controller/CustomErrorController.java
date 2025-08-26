package com.krushiSevaCenter.controller;



import javax.servlet.http.HttpServletRequest;

import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class CustomErrorController implements ErrorController {

    @RequestMapping("/error")
    public String handleError(HttpServletRequest request,Model model) {
        Integer statusCode = (Integer) request.getAttribute("javax.servlet.error.status_code");
      
        if (statusCode == 404) {
        	model.addAttribute("errormsg","Login First");
            return "/login/login"; 
        }
        return "login/error";
    }
    

    public String getErrorPath() {
        return "/login/error";
    }
}
