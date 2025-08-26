package com.krushiSevaCenter.controller;

import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.mvc.method.annotation.StreamingResponseBody;

import com.krushiSevaCenter.service.InvoiceService;
import com.krushiSevaCenter.service.InvoiceService2;

@RestController
@CrossOrigin(origins = "http://localhost:9292") // Allow cross-origin requests
@RequestMapping("/generate-invoice-2")
public class InvoiceController2 {

    @Autowired
    private InvoiceService2 invoiceService;  // Dependency injection for InvoiceService

    @PostMapping
    public ResponseEntity<StreamingResponseBody> generateInvoice(@RequestBody Map<String, Object> data) {
        try {
            // Generate PDF bytes
            byte[] pdfBytes = invoiceService.generateInvoice(data);
            // Create StreamingResponseBody to write PDF data
            StreamingResponseBody responseBody = outputStream -> outputStream.write(pdfBytes);
            
            // Log received data
            System.out.println("Received data: " + data);

            // Set headers for the response
            HttpHeaders headers = new HttpHeaders();
            headers.set(HttpHeaders.CONTENT_TYPE, "application/pdf");
            headers.set(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=invoice.pdf");

            // Return response with PDF
            return new ResponseEntity<>(responseBody, headers, HttpStatus.OK);
        } catch (Exception e) {
            e.printStackTrace(); // Log the error for debugging
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR); // Return 500 error
        }
    }
}
