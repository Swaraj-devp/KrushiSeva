package com.krushiSevaCenter.controller;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Autowired
    private LoginInterceptor loginInterceptor;

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(loginInterceptor)
                .addPathPatterns("/addProductForm","/alldetails","/alldetails/details","/alldetails/by-mobile","/borrow","/borrow/details","/borrow/borrowupdate",
                		"/borrow/bill_History","/companies","/companies/all","/companies/addCompanyForm","/companies/delete-company","/companies/select-company","/companies/update","/companies/details"
                		,"/customers","/customers/addCustomerForm","/customers/all","/customers/delete-customer","/customers/select-customer","/customers/update","/customers/details","/customers/addReceiptForm","/customers/remaining-amount",
                		"/customers/customer-invoice/search","/customer","/customer/addBill","/customer/returnpolicy","/customer/return","/customer/returnPolicySupplier","/customer/returnSupplier","/invest","/investments","/generate-invoice",
                		"/home","/manufacture","/products","/products/allProd","/products/delete","/products/select-for-add-stock","/products/select","/products/details","/products/updateStock","/products/search","/products/checkAvailability","/products/profit-loss-data",
                		"/purchaseborrow","/purchaseborrow/details","/purchaseborrow/update","/purchaseborrow/bill_History","/purchasereceipt","/suppliers","/suppliers/search","/suppliers/add","/suppliers/addSupplierForm","/suppliers/all","/suppliers/delete-supplier","/suppliers/select-supplier",
                		"/suppliers/update","/suppliers/details","/generate-supplier")
                .excludePathPatterns("/", "/index", "/login","/reset-password","/process-reset-password");
    }
}