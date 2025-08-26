package com.krushiSevaCenter.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class MySQLRestoreController {

	@PostMapping("/restore")
	public String restoreBackup(@RequestParam("file") MultipartFile file,Model model, RedirectAttributes redirectAttributes) {
	    if (file.isEmpty()) {
	    	 model.addAttribute("errorMessage", "Please Select File To Upload !");
	    	 return "backupError";
	    }

	    // Load MySQL JDBC driver
	    try {
	        Class.forName("com.mysql.jdbc.Driver");
	    } catch (ClassNotFoundException e) {
	        e.printStackTrace();
	        System.out.println("Failed to load MySQL JDBC driver."); 
	    }

	    // Define database connection parameters
	    String url = "jdbc:mysql://localhost:3306/krushi";
	    String username = "root";
	    String password = "swaraj";

	    try {
	        // Create a database connection
	        Connection connection = DriverManager.getConnection(url, username, password);

	        // Create a statement object
	        Statement statement = connection.createStatement();

	        // Read the contents of the uploaded file
	        BufferedReader reader = new BufferedReader(new InputStreamReader(file.getInputStream()));
	        String line;
	        StringBuilder currentStatement = new StringBuilder();
	        while ((line = reader.readLine()) != null) {
	            // Skip empty lines and comments
	            if (line.trim().isEmpty() || line.trim().startsWith("--")) {
	                continue;
	            }
	            // Append line to the current statement
	            currentStatement.append(line).append(" ");

	            // If the line ends with a semicolon, execute the current statement
	            if (line.trim().endsWith(";")) {
	                // Execute the SQL statement
	                statement.executeUpdate(currentStatement.toString());

	                // Reset the current statement
	                currentStatement.setLength(0);
	            }
	        }

	        // Close resources
	        statement.close();
	        connection.close();

	       
	    } catch (IOException | SQLException e) {
	        e.printStackTrace();
	        model.addAttribute("errorMessage", "Backup Failed!");
	        System.out.println("Failed to restore backup. Exception: " + e.getMessage());
	        return "backupdata";
	      
	    }
	    model.addAttribute("successMessage", "Backup Restored successfully!");
	    System.out.println("Backup Restored successfully!");
	    return "backupdata";
	}

}
