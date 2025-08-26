package com.krushiSevaCenter.controller;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.util.Date;

import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@RequestMapping("/DBBackup")
@Controller
public class MySQLBackupController {

    private final String baseOutputDirectoryPath = "C:\\Krushi Backup";
    private final String mysqldumpPath = "C:\\Program Files\\MySQL\\MySQL Server 8.0\\bin\\mysqldump.exe";
    private final String dbName = "krushi";
    private final String dbUser = "root";
    private final String dbPass = "root";

    @GetMapping("/pageBackup")
    public String backupfile() {
        return "backupdata";
    }

    // This method now handles both view interactions and direct backup logic
    @GetMapping("/backup")
    public String backupDatabase(Model model, RedirectAttributes redirectAttributes) {
        String backupResult = performBackup();
        
        // Check if backup succeeded or failed and set success/error messages
        if ("success".equals(backupResult)) {
            redirectAttributes.addFlashAttribute("successMessage", "Backup Created Successfully!");
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Backup Failed: " + backupResult);
        }
        return "redirect:/DBBackup/pageBackup"; // Redirect to avoid multiple alerts
    }

    // Core backup logic for use in both manual and scheduled backups
    private String performBackup() {
        // Get the current date
        String currentDate = new SimpleDateFormat("yyyy-MM-dd").format(new Date());
        // Create a new directory path with the current date
        String dailyDirectoryPath = baseOutputDirectoryPath + File.separator + currentDate;
        // Create the backup file name with the date
        String outputFileName = "KrushiBackup_" + currentDate + ".sql";
        String outputFilePath = dailyDirectoryPath + File.separator + outputFileName;

        try {
            // Create directory if it doesn't exist
            Path directoryPath = Paths.get(dailyDirectoryPath);
            if (!Files.exists(directoryPath)) {
                Files.createDirectories(directoryPath);
            }

            ProcessBuilder processBuilder = new ProcessBuilder(
                    mysqldumpPath,
                    "-u", dbUser,
                    "-p" + dbPass,
                    "--databases", dbName
            );

            // Redirect output to file
            processBuilder.redirectOutput(ProcessBuilder.Redirect.to(new File(outputFilePath)));
            Process p = processBuilder.start();

            // Handle input stream
            InputStream inputStream = p.getInputStream();
            BufferedReader reader = new BufferedReader(new InputStreamReader(inputStream));
            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println(line); // Output lines of the process, if any
            }

            // Handle error stream
            InputStream errorStream = p.getErrorStream();
            BufferedReader errorReader = new BufferedReader(new InputStreamReader(errorStream));
            while ((line = errorReader.readLine()) != null) {
                System.out.println(line); // Output error messages, if any
            }

            int processComplete = p.waitFor();
            if (processComplete == 0) {
                return "success"; // Success flag
            } else {
                return "Backup process returned error code: " + processComplete;
            }
        } catch (IOException | InterruptedException e) {
            e.printStackTrace();
            return "Exception: " + e.getMessage(); // Return exception message
        }
    }

    // Schedule backup using cron (Runs every 5 minutes)
    @Scheduled(cron = "0 0/5 * * * *")
    public void ScheduledBackup() {
        String result = performBackup(); // Perform backup without interacting with model/view
        System.out.println("Scheduled Backup Result: " + result);
    }
}
